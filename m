Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300811;
	b=1IXjuVeqtLLtAMNWMVGuoLEZJ3vMN+XvPva5aVA2JS4yv7ZjR6knG9+Y3GeZDAY+8F4+
	 lu3Bv2TbwT9D1ZQyf76yJpfmpTFsnE3PM3NJ2pIw16JvM0+HDxyFC38K9FcszpXzdUMnk
	 JOSHxnLZJ2AthG3oF3M1qQ3vMrRqqrypBUruH3PpmF4Yes7q0GdJ2yMIp18WV1XwNRU0o
	 CWbSJzgzpYSenhthIEXrRcY+GCc89l/iRGsX2CqRPFB9MpjWAwYjoQ4hBEFkFXyKEUvtr
	 3pw1zvtyhsN35ZhljA6QFZU7ZkxuT/g/ypL0TVd86Dbv/0nqmVAa87mIypiBh207DJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TXjw0Hv9DiyJ9KrTONRZePTIB+XU1TvpzOT0D3P3ZxA=;
	b=HNS1NIsImNmd8jA7FCfO7GAYqb9/LYiFuy9ggASrwYfq9DxnQkkJZaY0TuhDVVrkvQGy
	 9i0TCfvdTE5xMT/uT2+EpJclfFQQFoANcdmVmT0PfleEeIq6Nt6BEcbrIfQYvN4sjmo4t
	 ESZTApJrn+p54BgbZwYxyxzvISanhunSOeq+gG+tInQjR+fueK/4Wx6xwHNij9/5waQQ6
	 SlisWKr//gevQl0+Hxu6MC4KWaTVbeFjKyJgFiN6gDuo7RzOlsVk8cZgLPDOFCmpecOBK
	 YCsoQ5sIphNnWzkNE1E/2sEMNeuHF6Y6Ld6G0/h2Q2nIxL/3FK7Nic3yuBXyKoRdX4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gd6EVHnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEAF606A32D
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 12:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gd6EVHnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CFE1F00893;
	Thu,  3 Dec 2026 12:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300810;
	bh=TXjw0Hv9DiyJ9KrTONRZePTIB+XU1TvpzOT0D3P3ZxA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gd6EVHnjHGtbtLphYgEd/MpZbN6u9cgwAmUXc5f3TTydrJzJEgocPYLaSDUSkEZqh
	 wYuDwNwqqy/1wEtOrbVNb4GyFJjSfL/AatHk+xOWwcxPCLR6UDyRF1ZOxaqySP8cZ2
	 RUCBqQR6JBWl0+u34euHUGmAdauqs0mOhDdTIVgJSeg/KrmhMNUgigAyUWCMi7I4OS
	 XXEUBha9oyo7mek4xUE23+BaS0AWUWIou4fRxL/RlNBpNO39N+zcEi2G83qe5c5DS0
	 GUDlWm3PazJ57tHQdCJ8M330CjFAGM7Q+mdXfzz+q1viuK8IrDli6nqcrOV9rVWAnL
	 T4xOcHpCsUpqw==
Message-ID: <sashiko-outbox-247721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/cxgb4: program the upper 32 bits of the
 fast-reg MR length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showrya M N" <showrya@chelsio.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261203214018.40717-1-showrya@chelsio.com>
References: <20261203185637.27223-1-showrya@chelsio.com>
 <20261203214018.40717-1-showrya@chelsio.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:26:50 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/cxgb4: build_memreg() omits T5 8 GiB MR limit when
  setting len_hi
--

commit 601ccce55408925f0a6e4b1599dc46426fab8ed8
Author: Potnuri Bharat Teja <bharat@chelsio.com>

RDMA/cxgb4: program the upper 32 bits of the fast-reg MR length

This commit updates build_tpte_memreg() and build_memreg() to program both
the upper and lower 32 bits of mhp->ibmr.length into len_hi and len_lo
instead of hardcoding len_hi to 0.

> diff --git a/drivers/infiniband/hw/cxgb4/qp.c b/drivers/infiniband/hw/cxg=
b4/qp.c
> index e295f79e0cd3e..cff7f4b4519e4 100644
> --- a/drivers/infiniband/hw/cxgb4/qp.c
> +++ b/drivers/infiniband/hw/cxgb4/qp.c

[ ... ]

> @@ -831,8 +831,8 @@ static int build_memreg(struct t4_sq *sq, union t4_wr=
 *wqe,
>  	wqe->fr.pgsz_shift =3D ilog2(wr->mr->page_size) - 12;
>  	wqe->fr.addr_type =3D FW_RI_VA_BASED_TO;
>  	wqe->fr.mem_perms =3D c4iw_ib_to_tpt_access(wr->access);
> -	wqe->fr.len_hi =3D 0;
> -	wqe->fr.len_lo =3D cpu_to_be32(mhp->ibmr.length);
> +	wqe->fr.len_hi =3D cpu_to_be32(upper_32_bits(mhp->ibmr.length));
> +	wqe->fr.len_lo =3D cpu_to_be32(lower_32_bits(mhp->ibmr.length));

[Severity: Medium]
Should build_memreg() also enforce the T4/T5 < 8 GiB MR limit before
programming len_hi?

Commit 2550a88d956f ("RDMA/cxgb4: Limit MRs to < 8GB for T4/T5 devices")
added mr_exceeds_hw_limits() in mem.c because T4/T5 hardware cannot handle
MRs of 8 GiB or more, and c4iw_reg_user_mr() checks it before calling
write_tpt_entry().

On T5 with DSGL enabled, c4iw_query_device() advertises up to 128 fast-reg
pages and 128 MiB pages, allowing 8 GiB to 16 GiB fast-reg MRs.  Neither
c4iw_map_mr_sg() nor c4iw_post_send() checks mr_exceeds_hw_limits(), so
build_memreg() now programs >=3D 8 GiB MRs into T5 hardware.

Exposing mr_exceeds_hw_limits() and returning -EINVAL when it triggers in
build_memreg() (or c4iw_map_mr_sg()) would keep fast-reg MRs within the
hardware limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203214018.4071=
7-1-showrya@chelsio.com?part=3D1
