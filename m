Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514675;
	b=LfjkajQzpH1SpbKu8Xr2qqOdzbiu8I9h0u1LVnZyseoYvvSpmZD7Y8SyLIZF44M1iSVN
	 PaweFTgCCtxIVxbHi1jBlcDMGtgMCkGSB/EA5zZjMtzqfK5cJuwqsD8zjmXRU/OT1mZx7
	 7/dVNkL4UWsyQoAjf9YDjWxtViuFIi5Zkz3lbuGJjwfZAxKome0bDPfpTvJKtu93xPTGH
	 5wDMlvTU21Qa19j/OxUbG3imMloyAf3B/koXFGHl6zh5JEq+lwxu9wd8YxlCdxnqEy9zb
	 3QcQgGYPKEZbNsNiZdgwYuusR3rUTklb7qdo0dofQUqKx/x6mb2WC/oQY3VWEr859zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514675;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YhJOJj34cpD8XzNqoluMj47U1Gyj2WnkJMn+BumPnYk=;
	b=hl7BNtJpTJiWfLR2I0YcbTKnOHlN+y4yYZ5yWs7iZwDyKq65iJTCaJi/eo0mmDt5by+t
	 zzZcjBLwZUQSA9xsix36fU5oWE38uZ1FdUuLJMzXram1J1i7wrHYDvmlnQ6+iqvdmzIb7
	 I8sAVOfNyqtKOyaYaNOmssRA8gjSfJayR+OXcEa7VRXlsYJt5qyCxxfcGzJuv3Oh9YhvG
	 0mKUa+D5ij7Cd/oEjR0gi+GEBLRf4C0+KgAcRQSqsxWS3PC2yvmHla4sbK/y8AuTiRIvV
	 PeTveQvZYicBZd2Tg8U+k3BCouZLeJBbJYmdli9bSayeiujOCFE04SPAgJMZs+1wE4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYUUlAPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7A7606A31D;
	Thu, 17 Dec 2026 13:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYUUlAPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2891F00936;
	Thu, 17 Dec 2026 13:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514675;
	bh=YhJOJj34cpD8XzNqoluMj47U1Gyj2WnkJMn+BumPnYk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SYUUlAPNLuswXf8XQgtd2HbkfBSxsJGjKCSV+VC4IwJhqlZlJWwWJ9hjI37B8XhCr
	 gu0sQ/zWuP7ONDczH8jDEP99t/vyikSc02DGEg87RXgklVukeTV+IWffpyy/zWXnsL
	 NbDvo9PdDlmULj81qIJxYGUt/VS/YsTn4z0QQyz5vmjI0CMXQSL/DbXexW9dbczOjg
	 ooQ4MlF2demuTVKPjp/8qxxyaOZZcxso1egMGN6aLNROVdt/RhtsqpjdyOzN+fU1LH
	 Qqek+HHN2EMfdPxwCVB1WIobjH2y9dVq3J1ypVXQJTgOXscGd46DQj49dsoF7d2UFE
	 yC+ba5LMlRP2g==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, 
 Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261215111019.27806-2-mjambigi@linux.ibm.com>
References: <20261215111019.27806-2-mjambigi@linux.ibm.com>
Subject: Re: [PATCH rdma-rc] RDMA/uverbs: fix WQ lookup leak in modify_wq
 error paths
Message-Id: <179751467079.714222.10706007131503241210.b4-ty@b4>
Date: Thu, 17 Dec 2026 15:37:50 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Tue, 15 Dec 2026 16:40:20 +0530, Mahanta Jambigi wrote:
> ib_uverbs_ex_modify_wq() takes a reference on the WQ with
> uobj_get_obj_read(), but an out-of-range curr_wq_state or wq_state
> returns -EINVAL without dropping it. The leaked reference keeps the WQ
> use count elevated, so a later destroy_wq fails with -EBUSY, and at file
> close WARN_ON(uverbs_try_lock_object()) in the ufile cleanup path trips.
> 
> The bug is reachable only on mlx4, mlx5 and mana, the drivers that
> implement modify_wq. This was found by code inspection, not from a
> reported crash; reproduced on mlx5, where destroy_wq returns -EBUSY
> before the change and succeeds after it.
> 
> [...]

Applied, thanks!

[1/1] RDMA/uverbs: fix WQ lookup leak in modify_wq error paths
      https://git.kernel.org/rdma/rdma/c/7fcbcb42ffa924

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

