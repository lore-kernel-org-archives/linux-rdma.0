Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182133;
	b=RmvD6PNd083geB4ds2eO95Baxnrf4s0+3MhalTeRJWnyy6ZaMfKjkUuTu2LyzKcmiRNi
	 zKFuRi+6Qw/SWg7+iNX9cd9S26qK/ByucOv1wcPRg8VbSU8+v9v4HnHwOaCaFu9gEthmb
	 YI4IzTHlybhjeX6tqyBLK2ziHRyhfWwfuORtKKgyjGtgKX4V2kl7f1Vd07ANM0BXrdA25
	 ICHkDiYz572PLAJT3OrQST8L0enQqvqvpD3qr3olr2mXux0FYyv9HwBhKRzZpm0aSOyWB
	 o6T7SlJEfFXQmLbh9PVcoWpPtRCWCcRqt6o8Jqjmd6neBH40oiQRTmgHdsO8vLlabNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rdIEWd9Nq7EKb6boBPfdWXlawTg15iDIk7l/lddNyjI=;
	b=UJdM54iIAPg2Gk/JYZv8AfSUVtMpGf6hyYhOfSMgb6xPfoFPTa+tIZNkvmgIh0RIyq8R
	 FAgvIO56krm7P/z2Y0Qh5c1dmdK2Bka6eEpOnJYaXt6R0Dl2g9w1w+a9/z2RAKp3y4EY3
	 TDDKYRuPVUCCv2A/kTqc7EK28COnrd3OHcZsjRx9WxApRFXGYV5IHDRKiEqnR+tL0BwBt
	 iGMuxb0tbd750QApGPs3q+1uC/LJBuYMuHudQggcyTOsrTVSCGqcEm/+ju8rAgCuFraLR
	 VA7BAaihA15g/wW/SUEQM1r9ljD2feDouASbonXCUxHy8DR9FmkHQvMEHsgnVF764+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBwgU3hs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED120606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBwgU3hs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C2C1F000C1;
	Wed,  2 Dec 2026 03:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182132;
	bh=rdIEWd9Nq7EKb6boBPfdWXlawTg15iDIk7l/lddNyjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBwgU3hsKjpcHYPP+Ktj0URCyDelo4kFt6jqrzVLlW8WWxpmf1mah9pV3t5mqGARG
	 qFWfKgGyCon3dmq2osLZ2SezJEZnAu3iss68MP0F7AuNpIRR+zTiQqOx1YoXg0MCfM
	 FGHVqDUYRevBz8hDnrPO+MDVOdqO9qUBCcFwrj67zcemkGT1yuB2a++IbgyFEKis8N
	 fGcqwAAOb4y2h9UwwCc6u8kfBfOCxjpi4Ur8DivlL9ek5K+Zb2xX/EImHR+v5VnVKr
	 TP9+TTc7ISVfdrL8JdSaJiNKMpYx+qbYB2zTsM9S5c1EFvj4oweGmkmI+2OnpEgPFP
	 RQ0N8+f4wuS4A==
Message-ID: <sashiko-outbox-244781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/5] RDMA/mlx5: Use PAGE_SIZE_MIN/MAX in
 build-time page size checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202032044.1705331-3-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <20261202032044.1705331-3-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 03:28:52 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] RDMA/mlx5: undeclared BFREGS_IN_PAGE_MAX/MIN macros in
  calc_total_bfregs()
- [High] RDMA/mlx5: undeclared PAGE_SIZE_MIN identifier in
  mlx5r_umr_alloc_xlt()
- [Low] RDMA/mlx5: calc_total_bfregs() checks MLX5_MAX_BFREGS against
  _MIN not _MAX
--

commit 399f50a48d3694fc2576c7a4627f236f127ee561
Author: Eric Curtin <eric.curtin@docker.com>

RDMA/mlx5: Use PAGE_SIZE_MIN/MAX in build-time page size checks

This commit replaces PAGE_SIZE and MLX5_NON_FP_BFREGS_IN_PAGE in build-time
assertions with min/max page size variants to support boot-time page size
selection.

> diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/ml=
x5/main.c
> index 2ab38068db838..6e7bbd1317a46 100644
> --- a/drivers/infiniband/hw/mlx5/main.c
> +++ b/drivers/infiniband/hw/mlx5/main.c
> @@ -1910,8 +1910,8 @@ static int calc_total_bfregs(struct mlx5_ib_dev *de=
v, bool lib_uar_4k,
>  	if (req->total_num_bfregs =3D=3D 0)
>  		return -EINVAL;
> =20
> -	BUILD_BUG_ON(MLX5_MAX_BFREGS % MLX5_NON_FP_BFREGS_IN_PAGE);
> -	BUILD_BUG_ON(MLX5_MAX_BFREGS < MLX5_NON_FP_BFREGS_IN_PAGE);
> +	BUILD_BUG_ON(MLX5_MAX_BFREGS % MLX5_NON_FP_BFREGS_IN_PAGE_MAX);
> +	BUILD_BUG_ON(MLX5_MAX_BFREGS < MLX5_NON_FP_BFREGS_IN_PAGE_MIN);

[Severity: High]
Where are MLX5_NON_FP_BFREGS_IN_PAGE_MAX and MLX5_NON_FP_BFREGS_IN_PAGE_MIN
defined?  Neither identifier exists in the tree, so building mlx5_ib fails
with undeclared identifier errors.  In addition, include/linux/mlx5/device.h
still defines MLX5_UARS_IN_PAGE and MLX5_NON_FP_BFREGS_IN_PAGE as enum
constants initialized from PAGE_SIZE, which fails to compile when PAGE_SIZE
is not an integer constant expression.

[Severity: Low]
Should the second check compare MLX5_MAX_BFREGS against
MLX5_NON_FP_BFREGS_IN_PAGE_MAX instead of MLX5_NON_FP_BFREGS_IN_PAGE_MIN?
To guarantee that MLX5_MAX_BFREGS can hold at least one page of non-fast-pa=
th
bfregs across all boot-time page sizes, it needs to be checked against the
largest possible per-page count rather than the smallest.

> diff --git a/drivers/infiniband/hw/mlx5/umr.c b/drivers/infiniband/hw/mlx=
5/umr.c
> index 711075e3d9ea0..1401040526c87 100644
> --- a/drivers/infiniband/hw/mlx5/umr.c
> +++ b/drivers/infiniband/hw/mlx5/umr.c
> @@ -500,7 +500,7 @@ static void *mlx5r_umr_alloc_xlt(size_t *nents, size_=
t ent_size, gfp_t gfp_mask)
>  	size_t size;
>  	void *res =3D NULL;
> =20
> -	static_assert(PAGE_SIZE % MLX5_UMR_FLEX_ALIGNMENT =3D=3D 0);
> +	static_assert(PAGE_SIZE_MIN % MLX5_UMR_FLEX_ALIGNMENT =3D=3D 0);

[Severity: High]
Does this break the build because PAGE_SIZE_MIN is undeclared?  PAGE_SIZE_M=
IN
is not defined anywhere in the tree, causing drivers/infiniband/hw/mlx5/umr=
.c
to fail to compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202032044.1705=
331-1-ericcurtin17@gmail.com?part=3D2
