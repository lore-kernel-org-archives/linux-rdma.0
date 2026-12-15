Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364481;
	b=058xzKcHdS8mOtZKQgLebSXfNuKik7FFUdTNElTplNizGiEMqNyNpggnEBEcruzfvMuv
	 G7JIhWGBv32blIRLy6FgO1Wh6Bmt9RH4qdL5vd3lfE6aLz5BunqXCLf+uEg+s0YjvcE7m
	 SN9dmEXZ/W5rH3u4wkFo0K0+kpcwlsmTLs+TVPAR7iWlUNMxEzQv/Z7zD/IP60XWH+UFz
	 4ePaPzPwb3/8YHaSPkCyYm6Cs1DrjDCh1NyfR+XsYeiNjQwyrXWqAiN0DpwQeiHkC/Sbh
	 gij4EcCeVaz4pquYXCXKmeJSaICf3lJnfBRuyOZT5EAoNA/PoBkFHmAghhg35hUv99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WYqmBh2Dy4gw6eIvHcQt9clNuDKfL7ZkFj1k3m4eRzU=;
	b=nD1BOCBSR2Gi+H6mE4dgPPkoM0JrZFNEwPx0VRDcJyr7paHJ0xtHIMBrWnSPBcLL9WVe
	 cJ+K3e+E5SoJWTxv8WO37fFbTBXiXNiIiQqG7kOG+RmdLi3SgfOFg6S1hF1CKqwPN4l8g
	 G8JPPPX71/hTuhklUfzqN5icsWZFyONh6ZJ+N4kaZlXwAVjnZ1iy4AeGAAshliEG3dife
	 hvBLkY0HsEw6vxr5KhGwDIaphtVySY6E9VnMNUJbLFomMBs8PHtSMk6sg8gtITa1kbjVv
	 8z9LPFUmY9pXLXJB4Iz6/I9B2gkbWpwljH7i1H7Jgp05l8ZnRR/wQzs0MhLPdydkBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl1UDJOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6D9606A32C
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bl1UDJOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5DE31F01564;
	Tue, 15 Dec 2026 19:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364480;
	bh=WYqmBh2Dy4gw6eIvHcQt9clNuDKfL7ZkFj1k3m4eRzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bl1UDJOFliYFPy4QMoADy3ha8WORjTUWIh/kp1LB3Dy9Y4j/22C0NZvIx8kHDRwgB
	 ZV+k/ZZrtAe3YH2qcP5CY2JAjM4ZOI2FREJyr1lQ8jcqDOIo3pa8TvKeS4+rXTIaVO
	 QCRwE4JXWyCTiQ5Vyo0DuwR6oE2HvlQ5itbCpORIDzeJA16aiIUF+TeKsrOAuFeuCD
	 gAN3bUilhXChxO9PoXZi8HR/A7nrE3r4unEYUBn9Z+D576CFhCcuGA+NfBhx6wbeey
	 QrOvQzaMOjSYLSh9ceSFpmz6zzMYYbXXO7rDEDej/NLcz9Mu6TDrWog6h0MJew18DI
	 eTJZGvfmFSlyw==
Message-ID: <sashiko-outbox-271397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/4] net/mlx5: E-Switch, block only mode
 changes for postdecrypt_chain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214195423.1399212-4-acassen@corp.free.fr>
References: <20261214195423.1399212-1-acassen@corp.free.fr>
 <20261214195423.1399212-4-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 19:54:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/mlx5: leak of esw->mode_user_count on suspend in
  _mlx5e_tc_del_flow()
- [Medium] net/mlx5: esw->mode_lock trylock contention breaks
  postdecrypt IPsec setup
--

commit f3aca2e6cb359749dc80bcf8e467ca5c7c4109e3
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5: E-Switch, block only mode changes for postdecrypt_chain

This commit adds esw->mode_user_count and counts postdecrypt_chain TC
filters there instead of esw->user_count, so they block E-Switch mode
changes without blocking IPsec table creation.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index 395702bb751f3..ea808987e0971 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -5045,7 +5045,7 @@ int mlx5e_configure_flower(struct net_device *dev, =
struct mlx5e_priv *priv,
>  	if (err)
>  		goto esw_release;
> =20
> -	mlx5_esw_get(priv->mdev);
> +	mlx5_esw_get(priv->mdev, is_postdecrypt_chain_filter(priv, f));
> =20
>  	rcu_read_lock();
>  	flow =3D rhashtable_lookup(tc_ht, &f->cookie, tc_ht_params);

[Severity: Medium]
Does moving postdecrypt_chain filters to mode_user_count still leave them
contending with IPsec table setup on esw->mode_lock?

RTM_NEWTFILTER runs without rtnl_lock while XFRM netlink operations only
serialize on xfrm_cfg_mutex, so both paths can run concurrently:

CPU0 (TC flower)                    CPU1 (XFRM SA/policy)
mlx5e_configure_flower()            rx_get() / tx_get()
  mlx5_esw_hold()
    down_read_trylock(&mode_lock)
  mlx5_esw_get(..., true)
  mlx5e_tc_add_flow()                 mlx5_eswitch_block_mode(..., true)
    ... (sleeping FW cmds) ...          mlx5_esw_try_lock()
                                          down_write_trylock(&mode_lock)
                                            <-- fails with -EINVAL

Because mlx5e_configure_flower() holds down_read(&esw->mode_lock) across
the firmware commands in mlx5e_tc_add_flow(), a concurrent IPsec table
setup fails in mlx5_esw_try_lock() with -EINVAL even though
esw->user_count is zero.

In the reverse direction, while IPsec setup or teardown holds
down_write(&esw->mode_lock) in mlx5_eswitch_block_mode() or
mlx5_eswitch_unblock_mode(), adding a postdecrypt_chain filter fails
down_read_trylock(&esw->mode_lock) in mlx5_esw_hold() with -EBUSY.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b=
/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> index 22a8ddb644265..841895da5b0a4 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> @@ -4636,6 +4636,13 @@ int mlx5_devlink_eswitch_mode_set(struct devlink *=
devlink, u16 mode,
>  	if (cur_mlx5_mode =3D=3D mlx5_mode)
>  		goto unlock;
> =20
> +	if (atomic64_read(&esw->mode_user_count) > 0) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Can't change mode, E-Switch is busy");
> +		err =3D -EBUSY;
> +		goto unlock;
> +	}
> +
>  	if (esw->offloads.num_block_mode) {
>  		NL_SET_ERR_MSG_MOD(extack,
>  				   "Can't change eswitch mode when IPsec SA and/or policies are conf=
igured");

[Severity: Medium]
Can esw->mode_user_count leak across PCI suspend/resume and permanently
block E-Switch mode changes here?

During PCI suspend with an offloaded postdecrypt_chain filter in NIC mode,
mlx5_suspend() -> mlx5_unload_one(dev, true) -> mlx5e_detach_netdev() ->
mlx5e_tc_nic_cleanup() tears down tc->ht via _mlx5e_tc_del_flow() without
unregistering the netdev.  _mlx5e_tc_del_flow() frees each flow without
calling mlx5_esw_put().

On resume, struct mlx5_eswitch persists while tc->ht is recreated empty,
and unlike esw->user_count (which is reset in esw_create_legacy_table()
and esw_offloads_steering_init()), esw->mode_user_count is never cleared.
Later filter deletion fails rhashtable_lookup() in mlx5e_delete_flower()
before reaching mlx5_esw_put(), so mlx5_devlink_eswitch_mode_set() keeps
returning -EBUSY until the PCI device is unbound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214195423.1399=
212-1-acassen@corp.free.fr?part=3D3
