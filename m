Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450809;
	b=Y4ky7/tyxy+szwczizoZMJsJPTEXF9oCkJtIDzl61ZH6+RHUxOimAY0seG4P/NoFI4tn
	 aS67vNjkPT9jHzztcAWwKkmSWyVJoA42pVcvnGd+FEwGMHA77nhKjWn/mPj8k2iUCQ/97
	 XG6s6X04fln00XhSJ6SypRWK/gkK3CYPNZDPVgkbG0mrnzZ6b5u4j6Xr6jteot1UkWBw/
	 XUKOwCV9Y0DBjZ4teNz7r6gpDOpXvHq6ftPFMqtkHfEAigIcekizzgAk++epd5pe1StUp
	 r4b4cBJv4WpupqJzRlQUElLQrWZ3waxi7bN81eXrPtJpX0Y4X9babQF4uob0YGYwUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tWGSLsGpka/+GLQjic5LTxgfGiFZuRYdI86QIg65YnU=;
	b=HsipENGAxAM3z3rITiywZMfvS7iGXgsSM9h9nMeoSUihg4Shlz34GRzkFsSM6qKW3mVM
	 hnhPUGraiD9oE8ZHRW7q/Ta4zCgxqdW9Cgzh2XG2D5CXxkPZalagHOLJTzVF6zGuiu4nD
	 nny7d0r8Jb03P9MYenEC+ebn8iB9c2V8u+z92AGhfRTveq3pPKdCbFkhkO9cQ223cXPAJ
	 0P8Mq23VKJNWWHEyW1SAcG9pvJa2MhLUTkCQA81E6i3HdKkLQXG2LCq1DLzJeqPi0NMqd
	 v4nqWxR6gGX+nK2yfFfenILEC/C0JyfhCyB0PdOOmidUZHNWCPCIKLANtbPGYlvyxYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T13o/vq8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EC3606A31D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 19:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T13o/vq8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A128B1F00936;
	Wed, 16 Dec 2026 19:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450808;
	bh=tWGSLsGpka/+GLQjic5LTxgfGiFZuRYdI86QIg65YnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T13o/vq8yQ5G6HXRoP+RC9JdssbDLWqYMHHD0a0y0GwtS4Kq08FSwuYOMW/7EUuD/
	 rj/9wjRlszZ6GpphWdXT2gu6D7ny8y/sUPg0j42jKJVtubr3QnY2vb8FoDgu54/GsD
	 3liqaN947/fkf+0FWS7bdtiNMFB0gwk5TjYha4ajL5Am0Qaozord5i6CA+kEey8xM3
	 rK5ZH0X9FkjPY/Ds0Q9a8baK1KmRCn55OUyJQA/kSXTRuYsd7f0FyxSbWnQeRKrySQ
	 5BXbFTsHyouxT9ajg4j6uuq62mj2rMM8meIjwYhxLuanSmuWCp+YLt/y77g1WWKo0E
	 UbKMuALi2hJig==
Message-ID: <sashiko-outbox-273778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamed Khalfella" <mkhalfella@purestorage.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261215195256.4123856-1-mkhalfella@purestorage.com>
References: <20261215195256.4123856-1-mkhalfella@purestorage.com>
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
Date: Wed, 16 Dec 2026 19:53:28 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net/mlx5e: unconditional aRFS TIR allocation in
  mlx5e_init_nic_rx()
- [High] net/mlx5e: mlx5e_get_pf_num_tirs() over-accounts aRFS TIRs for
  reps
- [Medium] net/mlx5e: ignored errors from
  mlx5e_rx_res_arfs_tirs_update_hash()
- [Medium] net/mlx5e: unconditional aRFS TIRs amplify firmware commands
  and locks
- [Low] net/mlx5e: redundant aRFS TIR updates on unchanged RSS hash
  settings
--

commit 22213f525b49754c21871a6da139929cbb4ed322
Author: Mohamed Khalfella <mkhalfella@purestorage.com>

net/mlx5e: Hash aRFS-steered packets like RSS

This commit adds per-channel, per-traffic-type aRFS TIRs that share each
channel's direct RQT while using the default RSS context's hash parameters,
and points aRFS flow rules at them so steered packets keep the same hardware
flow hash as on the RSS path.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/driver=
s/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> index 8520394705448..efba2d1bf53ec 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c

[ ... ]

> @@ -261,8 +328,15 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *r=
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
> +	for (tt =3D 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++)
> +		mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> +	return 0;
>  }

[Severity: Medium]
Should mlx5e_rx_res_rss_set_rxfh() and mlx5e_rx_res_rss_set_hash_fields()
propagate errors from mlx5e_rx_res_arfs_tirs_update_hash() instead of
returning 0?

mlx5e_rx_res_arfs_tirs_update_hash() returns -ENOMEM without logging a
warning when mlx5e_tir_builder_alloc(true) fails, and returns final_err on
mlx5e_tir_modify() failures.  Discarding that error reports success to
ethtool while leaving aRFS TIRs out of sync with rss[0], silently
reintroducing the RSS-vs-aRFS hash mismatch and rule expiration churn.  By
contrast, mlx5e_rss_set_hash_fields() reverts rss[0] and returns the error
when updating a companion TIR fails, and mlx5e_rx_res_packet_merge_set_para=
m()
propagates final_err.

[ ... ]

> @@ -292,7 +367,13 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx=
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
> +	mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> +	return 0;
>  }

[Severity: Low]
Can mlx5e_rx_res_rss_set_hash_fields() and mlx5e_rx_res_rss_set_rxfh() skip
mlx5e_rx_res_arfs_tirs_update_hash() when rss[0]'s effective hash settings
did not change?

mlx5e_rss_set_hash_fields() returns 0 immediately without issuing firmware
commands when rx_hash_fields is unchanged, and mlx5e_rss_set_rxfh() skips
TIR updates when hfunc is unchanged or when key is passed under
ETH_RSS_HASH_XOR.  Because these callers do not distinguish a no-op from a
real change, idempotent ethtool calls now run max_nch or 4 * max_nch
synchronous MODIFY_TIR firmware commands under priv->state_lock.

[ ... ]

> +static int mlx5e_rx_res_arfs_tirs_init(struct mlx5e_rx_res *res)
> +{

[ ... ]

> +	for (ix =3D 0; ix < res->max_nch; ix++) {
> +		u32 rqtn =3D mlx5e_rqt_get_rqtn(&res->channels[ix].direct_rqt);
> +		struct mlx5e_tir *tirs =3D res->channels[ix].arfs_tir;
> +
> +		for (tt =3D 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++) {
> +			mlx5e_tir_builder_build_rqt(builder, tdn, rqtn,
> +						    inner_ft_support);
> +			mlx5e_tir_builder_build_packet_merge(builder, merge);
> +			mlx5e_tir_builder_build_self_lb_block(builder,
> +							      self_lb_blk,
> +							      self_lb_blk);
> +			mlx5e_rx_res_arfs_build_rss(res, builder, tt);
> +
> +			err =3D mlx5e_tir_init(&tirs[tt], builder, res->mdev,
> +					     true);

[Severity: Medium]
Should these 4 * max_nch aRFS TIRs be created only when NETIF_F_NTUPLE is
enabled rather than unconditionally at probe time?

NETIF_F_NTUPLE is off by default in netdev->features, yet every PF, VF, and
SF now issues 4 * max_nch extra synchronous CREATE_TIR and DESTROY_TIR
firmware commands on probe, teardown, and suspend/resume (for example,
16,384 extra commands across 64 SFs with 64 channels).

At runtime, maintaining these TIRs adds 4 * max_nch synchronous MODIFY_TIR
commands under down_write(&res->pkt_merge_param_sem) in
mlx5e_rx_res_packet_merge_set_param() (stalling concurrent kTLS RX TIR
creation in mlx5e_rx_res_tls_tir_create()), turns RSS updates under
priv->state_lock from O(1) into O(max_nch), and registering them on
td.tirs_list multiplies mlx5e_modify_tirs_lb() commands under td.list_lock
by 5x per channel.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/=
net/ethernet/mellanox/mlx5/core/en_main.c
> index cd009097b6d4e..f9b72486a1cb6 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -6313,6 +6313,8 @@ static int mlx5e_init_nic_rx(struct mlx5e_priv *pri=
v)
>  		features |=3D MLX5E_RX_RES_FEATURE_INNER_FT;
>  	if (mlx5_get_sd(priv->mdev))
>  		features |=3D MLX5E_RX_RES_FEATURE_MULTI_VHCA;
> +	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
> +		features |=3D MLX5E_RX_RES_FEATURE_ARFS;
> =20
>  	priv->rx_res =3D mlx5e_rx_res_create(priv->mdev, features, priv->max_nc=
h, priv->drop_rq.rqn,
>  					   &priv->channels.params.packet_merge,

[Severity: High]
Can unconditionally setting MLX5E_RX_RES_FEATURE_ARFS here break NIC probe
and resume on devices with limited hardware TIRs or without aRFS flow-table
support?

mlx5e_build_nic_netdev() only advertises NETIF_F_NTUPLE when the four NIC
receive flow-table capabilities are present, and mlx5e_create_flow_steering=
()
gates aRFS on mlx5e_fs_has_arfs(priv->netdev) and degrades by clearing
NETIF_F_NTUPLE on error.  Enabling MLX5E_RX_RES_FEATURE_ARFS on
IS_ENABLED(CONFIG_MLX5_EN_ARFS) alone allocates 4 * max_nch unusable TIRs
when those capabilities are absent.

Because mlx5e_get_max_num_channels() does not cap channels by log_max_tir,
NIC TIR demand rises from 21 + max_nch to 21 + 5 * max_nch (341 at 64
channels, exceeding log_max_tir =3D 8, and 661 at 128 channels, exceeding
log_max_tir =3D 9).  Since mlx5e_rx_res_create() treats
mlx5e_rx_res_arfs_tirs_init() failure as fatal instead of falling back to
direct TIRs, TIR exhaustion aborts device initialization.

[ ... ]

> @@ -6560,11 +6562,17 @@ mlx5e_calc_max_nch(struct mlx5_core_dev *mdev, st=
ruct net_device *netdev,
> =20
>  int mlx5e_get_pf_num_tirs(struct mlx5_core_dev *mdev)
>  {
> -	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering)
> -	 * and 1 set of direct TIRS
> +	int nch =3D mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> +	int tirs_per_ch =3D 1;
> +
> +	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering).
> +	 * Per channel: 1 direct TIR and, with aRFS, 1 aRFS TIR per aRFS
> +	 * traffic type.
>  	 */
> -	return 2 * MLX5E_NUM_INDIR_TIRS
> -		+ mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> +	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
> +		tirs_per_ch +=3D MLX5E_RX_RES_NUM_ARFS_TT;
> +
> +	return 2 * MLX5E_NUM_INDIR_TIRS + tirs_per_ch * nch;
>  }

[Severity: High]
Does adding aRFS TIRs to mlx5e_get_pf_num_tirs() over-account PF TIRs in
switchdev mode and break VF/SF representor creation?

The sole caller of mlx5e_get_pf_num_tirs() is mlx5e_rep_max_nch_limit(),
which subtracts it from 1 << log_max_tir to size representor channels.  In
switchdev mode, the PF switches to mlx5e_uplink_rep_profile and calls
mlx5e_rx_res_create() with features =3D 0 via mlx5e_init_rep_rx(), so it
allocates no aRFS TIRs.

Deducting up to 4 * nch nonexistent TIRs can drive mlx5e_rep_max_nch_limit()
to zero or negative (for example, log_max_tir =3D 10 with nch =3D 256 gives
1024 - 1300 =3D -276).  mlx5e_profile_max_num_channels() propagates that va=
lue
unclamped to mlx5e_get_max_num_rxqs() and mlx5e_get_max_num_txqs(), wrapping
negative counts to near UINT_MAX so alloc_etherdev_mqs() fails with -EINVAL
and blocks representor creation; even when positive, it shrinks representor
max channels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215195256.4123=
856-1-mkhalfella@purestorage.com?part=3D1
