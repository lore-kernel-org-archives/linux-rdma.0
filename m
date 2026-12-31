Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752883;
	b=jeXpruCwwvEQHSFAxcPu1DqwNybXiAcLOD7IKqkHuGvMwLrkAqQJsFv1FlATlrtHL0/7
	 QQRZW+X4d2+qFIWDExxK2/8CeEAtkSW78eniylYDCw3UW+oAUwm/+vhsL30pOWIT6i5hu
	 m/giLt5A/65l5hT5N0jVKg5FSuUsMXrf63bT9h5Q+nXyjXsiInDOGpVlgVd5um0elZmmB
	 Ia/UpWcmHVCvU1zh+6rktqzObeQfdsDATxpgQipYlXi/8LLglRXqYFjfAL+9kT1m+zMOX
	 O9werFJkWX/5v0A6K6Fn5hmkkmv4IXXRjgWcCJDoLDv/azEh326yejcG2QqPzTMmnHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3CL0tOsZQ0B4gVuUDpo8k7fdQswKVD0ZQSsDfe/93Qc=;
	b=HWWID0PLG8nFc/dfEPYue/MhLQmGa6wNHoJZ0mxhlsPtnnFlerhtyZLwWWH/O0Wdp5XP
	 eq7gwlozsZT7fz0ub7Fl8Ab/RVtdfgGfWmi4VcZlaMFW+s6yflifJuNo/Dpe6rzK+hFAI
	 1H6SAj66qx7nmbxN13lJkp5OFVpZUd9N9k8eMWEvz+5E6T1/4rjr70JvbTZtrJjJeVyJ7
	 FwzY5qManh2+bi2eYsMeLGOrZVgGblnx11nbc0zG6m1KCqgLXPOs74lcwl7aUsPkI57JI
	 ry67kKxH3bwdUJa1NVZJoBZ+ZS8LpvUadCFV7/h1KfRMGNuQHu0/V5tmR7FB4h5QZfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwwsFIUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C639606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 21:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwwsFIUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D7C1F000CA;
	Thu, 31 Dec 2026 21:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798752882;
	bh=3CL0tOsZQ0B4gVuUDpo8k7fdQswKVD0ZQSsDfe/93Qc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gwwsFIUF1OHcMhMtOZVWli2BYFReWZxMBlmUMpmqzET5FG/3l+yaz4+gsLWV+p1By
	 IOvyY1oNQfQd+z1wff2uEjX0g5ul4WEEhUAKSlQfZddg+/+3MXdqfbCP6sAfLfv6rD
	 nVXTcnbrozaevxGNGNUhBZUOfPRuIIo3vUYXHrMjpSViRF2w7ap5QnPLEqzSrsdEcz
	 dCXpIxlrajnReSldgJknpW1SbwHrZYGJYJAEiP/xPKwDwBPtH4NLr3aO/wtnB3NsHo
	 v3FyZk9KqIOh+4Xm3QD2wG87VfdPg2aIREt1jaTjJBiFNHIwnS4yO2djKgDAnmTY3y
	 7Ck1cuKHd3wEg==
Message-ID: <sashiko-outbox-294280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V3 3/3] net/mlx5: qos: Make locking consistent with
 devlink_shd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230213327.2076142-4-tariqt@nvidia.com>
References: <20261230213327.2076142-1-tariqt@nvidia.com>
 <20261230213327.2076142-4-tariqt@nvidia.com>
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
Date: Thu, 31 Dec 2026 21:34:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5: mlx5_esw_validate_cross_esw_scheduling() skips
  parent and LAG checks
--

commit 2108ffbc290bcbbb202b225ef3cc1edf1468e923
Author: Cosmin Ratiu <cratiu@nvidia.com>

net/mlx5: qos: Make locking consistent with devlink_shd()

This commit switches E-Switch QoS locking and cross-E-Switch scheduling
validation from mdev->shd to devlink_shd(), so that SFs use the same
shared devlink instance as PFs.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c b/drivers/=
net/ethernet/mellanox/mlx5/core/esw/qos.c
> index 0d20f51b97021..44f508fd25375 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c

[ ... ]

> @@ -1834,6 +1849,8 @@ mlx5_esw_validate_cross_esw_scheduling(struct mlx5_=
eswitch *esw,
>  				       struct mlx5_esw_sched_node *parent,
>  				       struct netlink_ext_ack *extack)
>  {
> +	struct devlink *shd;
> +
>  	if (!parent || esw =3D=3D parent->esw)
>  		return 0;
> =20
> @@ -1842,7 +1859,9 @@ mlx5_esw_validate_cross_esw_scheduling(struct mlx5_=
eswitch *esw,
>  				   "Cross E-Switch scheduling is not supported");
>  		return -EOPNOTSUPP;
>  	}
> -	if (!esw->dev->shd || esw->dev->shd !=3D parent->esw->dev->shd) {
> +
> +	shd =3D esw_qos_shd(esw->dev);
> +	if (!shd || shd !=3D esw_qos_shd(parent->esw->dev)) {
>  		NL_SET_ERR_MSG_MOD(extack,
>  				   "Cannot add vport to a parent belonging to a different device");
>  		return -EOPNOTSUPP;

[Severity: Medium]
Should mlx5_esw_validate_cross_esw_scheduling() also check
esw_cross_esw_sched on parent->esw->dev and verify that both devices belong
to the same active LAG?

Because SF devlink instances inherit their parent PF's shared devlink,
esw_qos_shd() now matches a PF and an SF as the same device.  Yet
esw_cross_esw_sched and mlx5_lag_is_active() are checked only on esw->dev,
while PFs and SFs are in separate LAG domains (or SFs have no LAG at all).

Assigning a vport from a LAG-active PF to a rate node on a switchdev-mode SF
now passes validation, and esw_qos_vport_create_sched_element() submits the
scheduling element to parent->esw->dev with eswitch_owner_vhca_id_valid set.

On a vport with active QoS, esw_qos_vport_update() tears down the active
element before attempting creation on parent->esw->dev, transiently
disrupting live QoS when firmware rejects the command (or misprogramming
parent->esw->dev's local vport_number if firmware ignores the flag).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230213327.2076=
142-1-tariqt@nvidia.com?part=3D3
