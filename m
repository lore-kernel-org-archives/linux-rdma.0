Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473240;
	b=eNfuDICVxgt3RVSIEx1WCxXQt4JkkwPjccjIgjzXNXalOaNFphJsdn9qJIBt0+f6e1fm
	 AshDy9mO02KPXV24KyF1zp/meEXjSBWOMRriWQAK0qrR8C89mEqkFa1vcX5RMHFH5Iv/g
	 X6Bt/AYWx0hCejerbnRXtt95nqn6kf89z+zG6DOXwBGrhb3Q7QKXwcDRbKDmARr7jY/XM
	 YU26mjjA8c/nggT65kieAAwW1bpkTJriIUEqw/OigozmxvpUdWmn6bfuwbu0BngvUGvIX
	 U6Wouann8TgU9Z/wxIwcjKP6D04KmSpbeCck+NEAfcN1J5TyMheSIqrCZyBt51h9L5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6YH39ABzkdY/UrMe698InsMknjnVTSJBkJqF1mNGk6w=;
	b=KTEyer0H9Q1SJt4Kwajgd0j5rQubScDDqpfn0MGVEjPv4gc17A4iOtiDMgaUncH8NTnj
	 193WpAIRNRIWRV3m5qif1w6jp/YBo23llIHZLgK0Ng2Wes5T9RQ0p5NLZkGTtZP7wYQXg
	 CVtjAOM1e8CZrGd0JRCs7mIp91qFPeIdqmBC5zM29wJ8Knvr7B0JdyeVKkHyiw/orZuSd
	 OD8/O4Yyxf6G1U0UN1WdNNl8UGzDCnJKNtonHWBg4bZnbn4bh5obio4ymApHNmidao/Nq
	 PTY8Cht3elyuw84C/xPZl7ve7eIJJ8n73lNXpw0x8mwohLZmN91+Rv6wDgLuyP6SNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnSwAtOy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B704606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 15:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnSwAtOy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE57D1F000D9;
	Mon, 28 Dec 2026 15:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473240;
	bh=6YH39ABzkdY/UrMe698InsMknjnVTSJBkJqF1mNGk6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XnSwAtOy53uJE5mNRczjEA++frSdF/uxtc/s9Wx/MiCDktLKpmKsQOOJve9BMaDXz
	 TTjyrpwF/oRCvqUzo0gqe/BpfQFHjTUTsHVUQSVpZc78m7WHca6j80pJUU0EOKcJ/9
	 c3Pze1/aEV1jvXUBxJE9yg82+64fQNhxk3zFp7DdG+PeUfo2GDIe0LhAA88xoyIoNU
	 wK9Sq0cb/nBP49GOTApFCUB26M4hT9glrKMJ2hsmGxhiDHEytxBJCQAGOA4VEjUR27
	 FPcqoOv0I/gxnJPMDcAkmhwoOS7XZOhlbvwZCkogB4+fv6fzDoRPX0FTCWfZZkotqf
	 QwUR+4Bk/ywhw==
Message-ID: <sashiko-outbox-290590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/cma: Skip P_Key lookup for iWARP in
 cma_bind_loopback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <5BBAE24F232BD8A2+20261228154034.1072694-1-peiyang_he@smail.nju.edu.cn>
References: <5BBAE24F232BD8A2+20261228154034.1072694-1-peiyang_he@smail.nju.edu.cn>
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
Date: Mon, 28 Dec 2026 15:53:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/cma: stale P_Key left in dev_addr on iWARP loopback bind
--

commit b8b11e7b591b3c6e5ebd6bd9c45e2ebb0c64cdba
Author: Peiyang He <peiyang_he@smail.nju.edu.cn>

RDMA/cma: Skip P_Key lookup for iWARP in cma_bind_loopback

This patch skips the P_Key lookup and assignment in cma_bind_loopback()
when the selected port uses iWARP, avoiding -EINVAL from
ib_get_cached_pkey() on devices without a P_Key table.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index a8723848dc839..1d738f63edb54 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c

[ ... ]

> @@ -3484,16 +3483,20 @@ static int cma_bind_loopback(struct rdma_id_priva=
te *id_priv)
>  	if (ret)
>  		goto out;
> =20
> -	ret =3D ib_get_cached_pkey(cma_dev->device, p, 0, &pkey);
> -	if (ret)
> -		goto out;
> +	if (!rdma_protocol_iwarp(cma_dev->device, p)) {
> +		u16 pkey;
> +
> +		ret =3D ib_get_cached_pkey(cma_dev->device, p, 0, &pkey);
> +		if (ret)
> +			goto out;
> +		ib_addr_set_pkey(&id_priv->id.route.addr.dev_addr, pkey);
> +	}
> =20
>  	id_priv->id.route.addr.dev_addr.dev_type =3D
>  		(rdma_protocol_ib(cma_dev->device, p)) ?
>  		ARPHRD_INFINIBAND : ARPHRD_ETHER;
> =20
>  	rdma_addr_set_sgid(&id_priv->id.route.addr.dev_addr, &gid);
> -	ib_addr_set_pkey(&id_priv->id.route.addr.dev_addr, pkey);

[Severity: Low]
Can skipping ib_addr_set_pkey() leave a stale P_Key in
dev_addr.broadcast[8..9]?

If a caller first invokes rdma_bind_addr() with an AF_IB address carrying
a non-zero sib_pkey, cma_translate_ib() writes it into dev_addr before
cma_acquire_dev_by_src_ip() fails and returns the cm_id to RDMA_CM_IDLE
without clearing dev_addr.

A later loopback rdma_resolve_addr() on an iWARP device then leaves those
stale bytes intact, and ucma_query_device_addr() unconditionally reads
ib_addr_get_pkey() into resp->pkey for RDMA_USER_CM_QUERY_ADDR and
RDMA_USER_CM_QUERY_GID.

Initializing pkey to 0 and calling ib_addr_set_pkey() unconditionally
would clear any stale value.  Because ucma_query_device_addr() reads this
field regardless of transport, the commit message claim that iWARP paths
never read it is also inaccurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5BBAE24F232BD8A2+20=
261228154034.1072694-1-peiyang_he@smail.nju.edu.cn?part=3D1
