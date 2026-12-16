Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414448;
	b=p74PGabTooMBOWEtG89ryzh+iQQ0am2ONk3HBefUMJTNqm54ECRGqLIIrB/X8J0i25Lh
	 q0WB5tpao6KcIEFsH1oGMX0bUj+SAHSdgNitcSDLCc33etG0ohL8crJUA/OT4a8uvBMLd
	 q8YjQFzfxXKpxHlrZa+rloPKV354+dxVrcku2k3RbEjqqoPXOGxDb9SnE3+NcgrJeX3r2
	 J4mzPua+W0bGA2Pb7JXXym6xWmhcRgsVwLIMvJW9CATBlU5bWbiq1U2peADf/2UQzGoK/
	 dX2Ex73Qq88k7MuZHOv0JQKH1lyxu999A7uLKSvVu1sD1AViSm7nvu7yVaafV03/WaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RUExTBHvDGccI8EYazishNZk1hoRIC3UBtTNIdrx2I4=;
	b=EmWqVTTabjDwrJnF6KCcm2k9cXUh6FnYBlRsbtHv7Gp/sB9c6e3JYbkemRknHMX8qigr
	 ZH1jnuE03sQNunq8O6GZz5KGVMIr3JtYb1xyNFNF3kGslRSNjkc5fkQrLJJFkR2O25x+S
	 m+hdRK7Zd6ZsGk4dCgWtKzHB9+Exi7OmA3NvCPwc5Eqe7yFRPvxv2ESWSfq75rNFTDXpG
	 Z0WNi3jj0vrLLuXzPG/6k75iJE7GBF0klrrNrVZ21Y0295AmihrBczfB35qIGJ0e8dFv7
	 dQ0hvj9UgZz+EtE7Kb2ffd6UJtaAiG19dJ1FHZ/QGxlS8oXpAqf7km6LYW6PtziBGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD29WS3c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7818606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 09:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD29WS3c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7F91F00936;
	Wed, 16 Dec 2026 09:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414448;
	bh=RUExTBHvDGccI8EYazishNZk1hoRIC3UBtTNIdrx2I4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gD29WS3c2JNml3X1PPfVo5X66U7lCi5WJ52sz2Bz1zs2I0wqrse46YmWCNslbmCqJ
	 86dQgCG8rjz9tY93K0Q5diUaG7UagowMn+sWrP4LFY2S2F984XL48+YcSsOVb4OZ1O
	 dJQJA8KdzaZUCmn9/N1+v0gUlsDW4EyHpj4528kMedvfAq8cx8g+d8uWaTCm3P1Coo
	 0f/9M47IVgQYMfFVnRYan8JVBb1I7xQXoh8oJtgQ/7+o3gC+ikDB+2++LXxD8Gu4n+
	 yJ5U7/l22ucEuXjrelQhm1vKEGGuvEQ5WP9zGA8ZAq4OnJu6lcF5so7PHL8Y2oOrJl
	 RAL4v92QpIehg==
Message-ID: <sashiko-outbox-272665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/ocrdma: Destroy the EQ when
 request_irq() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Serhat Kumral" <serhatkumral1@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216093740.33240-1-serhatkumral1@gmail.com>
References: <20261216093740.33240-1-serhatkumral1@gmail.com>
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
Date: Wed, 16 Dec 2026 09:47:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/ocrdma: EQ disarm in ocrdma_create_eqs() omits
  clear_int=3Dtrue
--

commit 6efc8fe2ad131f67edf8053413c5424dd6071968
Author: Serhat Kumral <serhatkumral1@gmail.com>

RDMA/ocrdma: Destroy the EQ when request_irq() fails

This commit disarms the EQ doorbell and destroys the newly created EQ on
the request_irq() error path in ocrdma_create_eqs() so its hardware EQ
and DMA memory are not leaked.

> diff --git a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c b/drivers/infiniban=
d/hw/ocrdma/ocrdma_hw.c
> index 35049d3497b1f..7306a105fbf4a 100644
> --- a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
> +++ b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
> @@ -3101,8 +3101,11 @@ static int ocrdma_create_eqs(struct ocrdma_dev *de=
v)
>  		status =3D request_irq(irq, ocrdma_irq_handler, flags,
>  				     dev->eq_tbl[i].irq_name,
>  				     &dev->eq_tbl[i]);
> -		if (status)
> +		if (status) {
> +			ocrdma_ring_eq_db(dev, dev->eq_tbl[i].q.id, false, false, 0);
> +			_ocrdma_destroy_eq(dev, &dev->eq_tbl[i]);
>  			goto done;
> +		}

[Severity: Low]
Does ocrdma_ring_eq_db() with arm=3Dfalse and clear_int=3Dfalse actually
disarm the EQ?

ocrdma_create_eq() arms the EQ via ocrdma_ring_eq_db(..., true, true, 0).
Passing arm=3Dfalse, clear_int=3Dfalse, and num_eqe=3D0 leaves
OCRDMA_EQ_CLR_SHIFT (bit 9), OCRDMA_REARM_SHIFT, and num_eqe all zero,
which is a no-op on Emulex SLI-4 hardware.

The sibling be2net driver sharing the same doorbell BAR passes
clear_int=3Dtrue with arm=3Dfalse in be_eq_clean() to leave an EQ disarmed.
Passing clear_int=3Dtrue here would match that behavior (the same call in
ocrdma_destroy_eq() has the same pre-existing issue).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216093740.3324=
0-1-serhatkumral1@gmail.com?part=3D1
