Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140031;
	b=ct2oYIXVwHbdmgLuWLQx59lP0BIoLAvv+Wg216vAgVszKJzFewvXZuuDCaQpOZBqzpEF
	 XWTijlWaJJIUYSdE+sclmxylbFYjL8wMqt279bxCF1XvEFBrBmutq4Bfq1SOfhWi1LaaA
	 WbfQ4hS3oSL/C3DGuMIsSy7316vBumV9+LTs/vydKlbQzpmgmJBlmk/qV+Nbz8CjqLfo2
	 R/bP+BinOY9boJtSR6FEjct1vLuJ5AY8LMceRCYPwTqs6L7kjM9ZJ0+qtmFB5Rrpz23TQ
	 nFYloySNvTuz3XXZiWdVkU53c24ShoNZkT0aFyExJ1MBqhYiCeHNzUd0bNPECzMM5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ADB0Bzn06lnxl+fdDTJpC842vvUEQVOrrqVuNDryamw=;
	b=xLq57nChju8yZKI1KQcKhTFHZe035qX8inbb4ivmqhw7YcnN0NCVVc6cOBBEn8HXj9Ch
	 nF/R+kYcy/gwyI47xAipe0ueQjq2JDmUhLB+nSB5pNFdVUJxlPAuwoNI+L+v80tIbeAKl
	 nXc5BiKL/yQ6lItRiViBm6ZPe2CqpvO69YcnBCJa64YmrxdsVMvTAOXJuQ/yU5LxlOLMQ
	 i2LK3U/uS8cn46aHwkezxredhuyYRQOLaxXzDJWRz0ZZR/5I94FErGGNIEi7x1zZ6JbuF
	 6wdOYEr+c2IORAFd8AQ16JU0LfSBVHIQ0jxKdQK0xbETw4HcXljRyFYE3++zZ9fWBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxS1gqz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C586606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 05:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxS1gqz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A66E1F01562;
	Sun, 13 Dec 2026 05:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140030;
	bh=ADB0Bzn06lnxl+fdDTJpC842vvUEQVOrrqVuNDryamw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UxS1gqz94isI7KMUlwSHC2xyDUUZF5EJ9rYSLkIiTqJZvCD7K6XSvVFL6vTMrspXL
	 4SE1LcFcnkCkMFdiTHwy2kXXMpnpuQB25quT082jPo1PzbGvhIBgQ3Xuq32ySVNmii
	 EX6VQ9FESpyFIZnGzllbt0eQK6K0pLrcBeu5DIxDmRxGuZjfSF/XYhKIJ405KdGDaT
	 /Y5wtgn28wuua+71o/ANiN+me7+GP/w7zpJHJCN2/vbVGGUgGGN4fxLxwOZEidefR/
	 ZCS8LydBn/xfnwUC2l+mnQ86jGaR8kOIqbiPeMQFGbepfikpjqFuTor+y2bsQTnAZA
	 r4bDZpOkbzGMQ==
Message-ID: <sashiko-outbox-266314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net/mlx5: Destroy the completion EQ if
 xa_store() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261213052802.918043-1-fuwh1120@163.com>
References: <20261213052802.918043-1-fuwh1120@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 05:33:50 +0000

> If xa_store() fails, the completion EQ is not added to table->comp_eqs.
> Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
> firmware and leaking its buffer.
>=20
> Call destroy_unmap_eq() under a common destroy_eq label if either
> mlx5_eq_enable() or xa_store() fails.
>=20
> Found it by a self-developed static analysis tool and compile-test passed.
>=20
> Fixes: 273c697fdedc ("net/mlx5: Use xarray to store and manage completion=
 EQs")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052802.9180=
43-1-fuwh1120@163.com?part=3D1
