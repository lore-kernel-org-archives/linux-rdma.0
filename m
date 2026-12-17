Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516736;
	b=BARi1MR6l6/O/XPEf6Yaq+/hpCDlTC5gm7gfPMe45/WOYDDHmpJcCPHOXWdSM9E+qoS5
	 0PwMIuQ3n3V9a5uKjXJVveVJglIzdvZrz37AfGmOLetbtp4JMvt14M+P7VZbiacLOeFMw
	 UekRZ0eKoEpWofZcGQ0nfIo0POQ9gbevTE66qPMRx1yYgKGqDjIeCNWigNMpmYzG3Y2sO
	 PQNjA/GlX7EEymFpaz8ICMvAw7/xWt8Vr9USx14mAEp0DIheTxgF7YZHhKQ18KcmNAbgp
	 r6CWBvvQ5m1NqgXyrvsw0pyDTlMnXMEKfiq4AMW8tScOyz1pOzNvoM9+Vjwwtc271Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516736;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=xT5fnrtGxbSZ/rocXTyYK2XF08F33zGuq3sRnt1/GpM=;
	b=Rqo8WmW87GPCn7gLZDVZPI3zLENpc0FQ+xz8mWja2p+3S9MDb54cUmj4N5RBsoAAi1Eo
	 lLzB0U25MP+hMH5jAxAjPUSbKabdfLqXsCpf9TBHc98rEk1HzWVrzInZ/eb4AdP72eYM8
	 PDln+CgZHL27+Y/yUVb7PrTzPF2YXCTh4j/xCYpXr0YEnOLymmAkoc9HfbAXfOz2x6MHB
	 GYhib5mIS2O+IHmaTiVHgvPREYWoecPjmnUfKDNlKN3BgAPEghUVKB3RntiptY4674XDT
	 Gov9j2dGkAvHnHEeNNusKgsxwipuNK0cze5k/8C4PY4VEJj7yrdmWPNmzFggJ+j+Ltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChCYV6bM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE23606A31D;
	Thu, 17 Dec 2026 14:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChCYV6bM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F9A1F00936;
	Thu, 17 Dec 2026 14:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516736;
	bh=xT5fnrtGxbSZ/rocXTyYK2XF08F33zGuq3sRnt1/GpM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ChCYV6bM7OoXf7qs50u6ViP7KS8yGD07xRxdIJkhQZwJ6QTxDHfeOOfJuWsnCOOb6
	 lUez9+GGr7/e1lEWGcq8gx1+j0c/JS/arDwUff99DcsiDX+idKq58SBuKVyrhv6qzp
	 r50anBH8nGhm4nrDiXTtzej2TIRasFZsHbV7ruGUdiBnSMv37lDnCoNfThkgLaqe8c
	 xzOwI+S42Y/1Ci609Evo0zvl5ZqmTp0MrSdry3m7Fu+umZ5cAZF3oyM7vVmKCBeWdr
	 aOdq2blB2Uxe7O4jljBiJjxEO9BAjV28S3iJUabw7fzPj8dLRG6MB3GpD5yt4ikqD/
	 EPik25e2oWc3A==
From: Leon Romanovsky <leon@kernel.org>
To: Selvin Xavier <selvin.xavier@broadcom.com>, 
 Kalesh AP <kalesh-anakkur.purayil@broadcom.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Yuansheng Yang <0xbeac@gmail.com>
Cc: linux-rdma@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261215164609.262618-1-0xbeac@gmail.com>
References: <20261215164609.262618-1-0xbeac@gmail.com>
Subject: Re: [PATCH v2] RDMA/bnxt_re: clear sq->swq pointer on error in
 bnxt_re_setup_qp_swqs()
Message-Id: <179751673226.721860.13081023191614871984.b4-ty@b4>
Date: Thu, 17 Dec 2026 16:12:12 +0200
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


On Wed, 16 Dec 2026 00:46:09 +0800, Yuansheng Yang wrote:
> In bnxt_re_setup_qp_swqs(), which only runs for kernel QPs
> (!qplqp->is_user; user QPs return early at the top of the function), if
> rq->swq allocation fails when !qplqp->srq after sq->swq has already been
> allocated, the error path frees sq->swq via kfree(sq->swq) without
> resetting sq->swq to NULL.
> 
> Both callers, bnxt_qplib_create_qp1() and bnxt_qplib_create_qp(), destroy
> the firmware QP and propagate the error back to bnxt_re_create_qp(),
> whose free_hwq unwind label calls bnxt_qplib_free_qp_res(). Because
> qp->sq.swq is still non-NULL, bnxt_qplib_free_qp_res() calls
> kfree(qp->sq.swq) a second time on the already-freed buffer.
> 
> [...]

Applied, thanks!

[1/1] RDMA/bnxt_re: clear sq->swq pointer on error in bnxt_re_setup_qp_swqs()
      https://git.kernel.org/rdma/rdma/c/1802db658a22c8

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

