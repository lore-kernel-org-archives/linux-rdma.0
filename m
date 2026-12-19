Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717845;
	b=aKT4XkvtUzah3mlZ2mxhmfd9Pyd3zFV4LDwxVPMt/jvBvcAym+WZKD5XpBbk+fPWpNC2
	 mbjFd64J/+TIcJ6n6qz12ux+62UfECjESObV+Z/1KGJinRf3yYvf5iWXnDZZE7Y3o9cM8
	 VOK/gsH0fP5eK2GlrsJVPR1cOw7JPCb2qOU7dB5LifM8MYA2HLDDjiR+phVvuHEb7r95D
	 KBQqKs16C67GGFXjWjJI4BmAVBaHAK++g2etpu5nHO13m9K5HBs9wVdVRdi0eMPVj5+Lt
	 /E1FhiPsWXc3z+79Mf0DyP9ltYD1zS9KXag3hxe2rLJadXNO+VXzrEoHqwUhrzqE89g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cB8hVSvkfMrdTKiwNwQMXiXsZOWCJOsT9eZ0vcxQy6Q=;
	b=aQigWGrjXuX/0hsAxT5A0ri0Z6rOW/4fRS0HrogaTYFMqC3FbMSj+8I8a7DeKugQfbR1
	 cNPWV3+qza3IoRVc7bWWJy678Azz2thlPfmDQ7srLcmlWyU6xfszVnEaDdve/XyH6/j4H
	 vuISuYGmEdu7V62wu9nrnd8oA42Ztc79/7dJ19/zMx+HRP2C7SXTcVYXAAbeHiCuT8LhA
	 mEbT8IJAX7+eyTyGtOY84wPN99iyTmtxu91vnywIlgVs2im5TLDwRPYWuhL37dME5lQnt
	 q7k+yZiVOT8CgEFSoh+L2+EPXN1Z8ZmtvvLoxqJDvNGlibA+XsK5MDexEtGr6OL4VFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WODA5kl4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AAD606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 22:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WODA5kl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3258E1F000D9;
	Sat, 19 Dec 2026 22:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717845;
	bh=cB8hVSvkfMrdTKiwNwQMXiXsZOWCJOsT9eZ0vcxQy6Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WODA5kl4FdZowGmd41hYag3+rxGmAzbPRp+2/eqAc7HMcuTfRQnXc3nSAQ4WBrWCm
	 y6sKALRNrBfJQi96cTf9m09fHyKiEU546dns1KsMYJj8nrcfXIIUVJ2L5n17MmIwYi
	 iT4cfsfQyZCgeeTRaIr5u51XLOzz93lUAfdqjTwqOhbDlXdxVRSds+Qai2DGc1ni4s
	 eAr/q7lyO3UzDPDy44V6WnvMBu0hrZ3P5+mmjwHzWzPGbamv2RmohOSb+CfL/yBK6W
	 DzWs9fsYI2ed7cr2WYlmujEOhHODRxsfMqjgoc3hzeg2UER2aO0q2tG4D35OKxyGDG
	 86KYkaYFXgWBg==
Message-ID: <sashiko-outbox-279853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5e: Hash aRFS-steered packets like
 RSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218220314.1472481-1-mkhalfella@purestorage.com>
References: <20261218220314.1472481-1-mkhalfella@purestorage.com>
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
Date: Sat, 19 Dec 2026 22:04:04 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net/mlx5e: optional aRFS TIRs allocated before mandatory PTP
  TIR
- [Medium] net/mlx5e: missing rss[0] rollback on aRFS TIR hash update
  failure
- [Medium] net/mlx5e: eager aRFS TIR allocation amplifies FW cmds and
  drains TIR pool
- [Low] net/mlx5e: redundant aRFS TIR updates on unchanged RSS hash
  settings
- [Low] net/mlx5e: unused aRFS TIRs retained after
  mlx5e_arfs_create_tables() failure
--

commit b1afb41e7b69c8534f6b96ca5c0680887e9eb613
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

net/mlx5e: Hash aRFS-steered packets like RSS

This commit adds per-channel, per-traffic-type aRFS TIRs configured with
the default RSS context's hash parameters and points aRFS rules at them
so steered packets receive the same hardware hash as on the RSS path.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/driver=
s/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> index 8520394705448..9c9c53f05ffa3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c

[ ... ]

> @@ -261,8 +332,17 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *r=
es, u32 rss_idx,
>  	if (!rss)
>  		return -ENOENT;
> =20
> -	return mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> -				  res->rss_rqns, vhca_ids, res->rss_nch);
> +	err =3D mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> +				 res->rss_rqns, vhca_ids, res->rss_nch);
> +	if (err || rss_idx !=3D 0 || !(key || hfunc || symmetric))
> +		return err;
> +
> +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> +	for (tt =3D 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++) {
> +		err =3D mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> +		final_err =3D final_err ? : err;
> +	}
> +	return final_err;
>  }

[ ... ]

> @@ -292,7 +373,12 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx=
_res *res, u32 rss_idx,
>  	if (!rss)
>  		return -ENOENT;
> =20
> -	return mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> +	err =3D mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> +	if (err || rss_idx !=3D 0)
> +		return err;
> +
> +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> +	return mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
>  }

[Severity: Medium]
Does returning an error from mlx5e_rx_res_arfs_tirs_update_hash() here
leave res->rss[0] and ethtool core state out of sync?

Both mlx5e_rss_set_rxfh() and mlx5e_rss_set_hash_fields() have already
committed their changes to res->rss[0] before the aRFS TIR updates run.
If mlx5e_tir_builder_alloc() returns -ENOMEM or mlx5e_tir_modify() fails,
returning the error without rolling back res->rss[0] causes
ethnl_rss_set() and ethtool_set_rxfh() to skip updating
dev->ethtool->rss_indir_user_size and suppress ETHTOOL_MSG_RSS_NTF.

When an ethtool request updates indir alongside key, hfunc, or symmetric,
res->rss[0] keeps the new indirection table while
netif_is_rxfh_configured() sees the stale state, and the failed aRFS TIRs
hash differently from res->rss[0].  In mlx5e_rx_res_rss_set_hash_fields(),
ethnl_set_rss_fields() similarly aborts mid-request while res->rss[0]
remains updated.

[Severity: Low]
Can no-op RSS reconfiguration calls trigger up to 4 * res->max_nch
redundant MODIFY_TIR commands here?

mlx5e_rss_set_hash_fields() returns 0 immediately when rx_hash_fields is
unchanged, and mlx5e_rss_set_rxfh() skips mlx5e_rss_update_tirs() when
hfunc is unchanged or a key is supplied under ETH_RSS_HASH_XOR.  Because
neither helper reports whether the hash configuration actually changed,
both callers still run mlx5e_rx_res_arfs_tirs_update_hash() under
priv->state_lock and dev->ethtool->rss_lock.

Ethtool ioctls do not filter unchanged requests, and netlink
rss_set_prep_hkey() leaves rxfh.key non-NULL when an unchanged key is
passed alongside an indirection table update.  Tracking whether
res->rss[0]'s hash state actually changed would avoid these extra
synchronous firmware commands.

[ ... ]

> @@ -516,13 +671,25 @@ mlx5e_rx_res_create(struct mlx5_core_dev *mdev, enu=
m mlx5e_rx_res_features featu
>  	if (err)
>  		goto err_rss_destroy;
> =20
> +	/* aRFS TIRs are optional: without them aRFS rules use the direct
> +	 * TIRs, as before.
> +	 */
> +	err =3D mlx5e_rx_res_arfs_tirs_init(res);
> +	if (err) {
> +		mlx5_core_warn(mdev,
> +			       "Failed to create aRFS TIRs, err =3D %d; aRFS will use direct =
TIRs\n",
> +			       err);
> +		res->features &=3D ~MLX5E_RX_RES_FEATURE_ARFS;
> +	}
> +
>  	err =3D mlx5e_rx_res_ptp_init(res);
>  	if (err)
> -		goto err_channels_destroy;
> +		goto err_arfs_tirs_destroy;

[Severity: Medium]
Can allocating the optional aRFS TIRs before mlx5e_rx_res_ptp_init()
cause NIC initialization to fail when the TIR pool is tight?

mlx5e_get_max_num_channels() does not bound max_nch by log_max_tir, so
mlx5e_rx_res_arfs_tirs_init() can allocate up to 4 * res->max_nch
hardware TIRs.  If those consume the last free TIR slots, mandatory
mlx5e_rx_res_ptp_init() fails and aborts mlx5e_rx_res_create() instead of
keeping PTP and falling back to direct TIRs for aRFS.

Neither init step depends on the other, so calling
mlx5e_rx_res_ptp_init() before mlx5e_rx_res_arfs_tirs_init() (and
destroying them in reverse order in mlx5e_rx_res_destroy()) would
preserve mandatory RX resources.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/=
net/ethernet/mellanox/mlx5/core/en_main.c
> index fdfa7c5f7f513..27f390cd940a1 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -6318,6 +6318,8 @@ static int mlx5e_init_nic_rx(struct mlx5e_priv *pri=
v)
>  		features |=3D MLX5E_RX_RES_FEATURE_INNER_FT;
>  	if (mlx5_get_sd(priv->mdev))
>  		features |=3D MLX5E_RX_RES_FEATURE_MULTI_VHCA;
> +	if (mlx5e_fs_has_arfs(priv->netdev))
> +		features |=3D MLX5E_RX_RES_FEATURE_ARFS;
> =20
>  	priv->rx_res =3D mlx5e_rx_res_create(priv->mdev, features, priv->max_nc=
h, priv->drop_rq.rqn,
>  					   &priv->channels.params.packet_merge,

[Severity: Medium]
Should aRFS TIRs be allocated lazily when NETIF_F_NTUPLE is enabled
rather than eagerly at probe time for all max_nch channels?

mlx5e_build_nic_netdev() adds NETIF_F_NTUPLE only to hw_features, so aRFS
is disabled by default on every PF, VF, and SF.  Checking
mlx5e_fs_has_arfs() here still issues up to 4 * max_nch (1,024)
synchronous CREATE_TIR commands during probe and resume and holds those
slots in the shared log_max_tir pool, reducing headroom for dynamic
consumers such as kTLS RX TIRs.

Those unused TIRs also amplify lock-held firmware traffic while aRFS is
off: mlx5e_rx_res_packet_merge_set_param() runs 4 * max_nch extra
synchronous MODIFY_TIR commands under down_write(&res->pkt_merge_param_sem)
(blocking mlx5e_rx_res_tls_tir_create()), and RSS and loopback updates
similarly expand under priv->state_lock and td.list_lock.

[Severity: Low]
Are the aRFS TIRs left allocated if mlx5e_arfs_create_tables() fails
later in mlx5e_init_nic_rx()?

When mlx5e_arfs_create_tables() fails inside mlx5e_create_flow_steering(),
the driver clears NETIF_F_NTUPLE from netdev->hw_features and continues
probe returning 0.  Nothing notifies priv->rx_res to destroy the aRFS
TIRs or clear MLX5E_RX_RES_FEATURE_ARFS, so all 4 * priv->max_nch
hardware TIRs remain allocated and on td.tirs_list until teardown even
though aRFS can never be enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218220314.1472=
481-1-mkhalfella@purestorage.com?part=3D1
