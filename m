Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661041;
	b=DSylplRke56dUUD3UW4K6KKd+D6AWNihi2U3eps0Si/Xm7GkO1z0Dg4ifYh1IamQuOhu
	 jAAn/foXrkz5qnsbHrdU/+0Sr6xZAdQvS0dxPa4gWusB3tkl+ci1VopVn+f+SvR8a9hYo
	 4njmE2SirkEAI8lIx5XNEJOWmWaMquuF/0p0Etjja0vh+MzlwA8N50fWjjM4+ewwvtt43
	 kUuMsztdSXPdCPDRTZoIDPbCfNX+5EGEY6aKzs07Zb63ZhDLO4BluqXdaAg7dYgua4gR0
	 v5Ci4GleSN/l3Cas8WvcvRTJSg8MGN0O3UTC0Z0CaywVYHizg44+ByAc6eSWW83gJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Kt7Ggn4/h+M+bnQgG/01A1d9dYpRXs3VACIOYvc29I=;
	b=VdvDpdqfgdMgp7eV/rFsHelOrNrxT1bTAszqullWqcaLL/Zge+BeEhX9x9vyPeBwqk67
	 RJfvrELD4NYHePq1bBe+nkXK+C3Ira9ajU+uF0YCO07AMFUL4+WQ+bQEtwB0JehIzns33
	 Prm6xRCXlBWQX8POOG5nJ9P68I8W28/w3luvVwfxv+OvhrCXRmiB1sMS84TRjr3cP4hTM
	 yHA7TQlCjYpiZUBzJkezDDbVQwQWBHv7D+XLo0b6vE/Hau5JotS2/kf/Y/m7ZX3ZoGHQc
	 CJxQQNWCsM/fMNgGGLK3q6oTFA+DVCKZYfmjWhv5J3hIKBueiqJMQTAHdVIjWMP44dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUg8DGGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD93606A32D
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 06:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUg8DGGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95231F000D9;
	Sat, 19 Dec 2026 06:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797661041;
	bh=3Kt7Ggn4/h+M+bnQgG/01A1d9dYpRXs3VACIOYvc29I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lUg8DGGQrIf7KpJk6L2eT4pD4oOCwjOe9y12+9Ku1EXx2mXyPqmBbnk1fh8uIk6Vz
	 3WFkYQN72I+mr9n5nOHTij+zrMjQKCjEIqYvUEFmJQLiNFXI4a5c1yxJVuDgJYkfRQ
	 xVVvxByzk5bSpEhRwB3LRzCy8D6krVy2QolbAYCHeQ9kAaMuCblvWGWr9otdyRV6cY
	 /sKNlzs86p/0n0tIbotKC9Vk/gMqtl1kjzEoO6XH5Zwp8CRHr+pSfxKTJK9/GRDDjp
	 y16iwn6qzI4n4QMD3NiXN1Vr0qA8OMtfqmZjrOIh/RIGfxhsLvamCymsxI4gqjDyLw
	 p3e7E2/DrL9YA==
Message-ID: <sashiko-outbox-279095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V2 3/3] net/mlx5: qos: Make locking consistent with
 devlink_shd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218061616.2263829-4-tariqt@nvidia.com>
References: <20261218061616.2263829-1-tariqt@nvidia.com>
 <20261218061616.2263829-4-tariqt@nvidia.com>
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
Date: Sat, 19 Dec 2026 06:17:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5: mlx5_esw_validate_cross_esw_scheduling() skips
  parent checks
--

commit 591827241f1138acafaefe14ebb49f9d23c951ee
Author: Cosmin Ratiu <cratiu@nvidia.com>

net/mlx5: qos: Make locking consistent with devlink_shd()

This commit switches E-Switch QoS locking and cross-E-Switch device
matching from mdev->shd to devlink_shd() so that subfunctions share the
same devlink lock and shared device identity as their parent PF.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c b/drivers/=
net/ethernet/mellanox/mlx5/core/esw/qos.c
> index 0d20f51b97021..44f508fd25375 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c

[ ... ]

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
Does mlx5_esw_validate_cross_esw_scheduling() also need to check
esw_cross_esw_sched and active LAG membership on parent->esw->dev?

Now that esw_qos_shd() matches an SF with its parent PF, assigning a PF
vport leaf to a rate node on a switchdev SF passes validation because
both checks only inspect esw->dev.  The SF does not participate in PF
LAG and may not advertise esw_cross_esw_sched.

esw_qos_vport_create_sched_element() submits the element with
eswitch_owner_vhca_id_valid set to parent->esw->dev after
esw_qos_vport_update() tears down the active element.  This either fails
in firmware (disrupting live QoS) or programs the parent's local vport.

Validating esw_cross_esw_sched and shared active LAG membership on both
esw->dev and parent->esw->dev would reject this before teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218061616.2263=
829-1-tariqt@nvidia.com?part=3D3
