Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452484;
	b=wnHHorUJ+uP7Y6G8XLh19Uw/lpR0al69IoNPQYl2PIhLWk5Nmqvcl0gHfubQq9lMSRk6
	 exRMymVHYqQ52dB1v9ow+sreQ23NBt3tA7mGRnrnrNTr2SW3C4vjsl96s/xCw7dAnvS4+
	 hgh0emCUy6KLA44e9PlnyroYJK+On5vpnAFHF0bkaSkdrpMosXf4K1+xQivA2WoGzLl8C
	 IyvoZs93fGmXr6H9JLt+FEu2LBSMbVtpKD7SA4VFBAUNUfyTqG4VkycJTkdOAA4y3AU9C
	 4t1+aCpNUTRxOARrpKXjBXHUYR/lh7mht5rJ+FmODbjvQ6vk9woWcn9YhMKKof3x0UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452484;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yaFxR2kNSTK/OMmPJPdvhbjSQnmuNlK+GB6MTV0GQpk=;
	b=XcYwBmjmfxk+b9rWRBrWDOqIlVQcWH12fbZTyUzEFYdBxYRd3u8fCUmzq0Ec15V0Yz+5
	 4GtpoIPuX+i2OZh2Cg+UG+pmKWfIkjq+riUyTZwvJnJILGrvVCEm68nYGoxTDUOIEtg+d
	 LTj5SGRICS00Gij4YxdtI31nibx9MX4kO7pIvPETIp/LxuoBnewWk17348BiRhkfsc+kB
	 HewnX0G6bkWghJA/vQekQMajuFQSLNBq99HmRbONrC8v+FIOhGnA1RqfTzSBEEB1UIDRs
	 SVZv9JNfJyjvpCwQ9tjtWw/VMhzV5pF03WhhqFy0f8ewSuPVSCwBARJjN+aRQtQkRjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmzdr27C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C7460A2617;
	Wed, 16 Dec 2026 20:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zmzdr27C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E041F01577;
	Wed, 16 Dec 2026 20:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452484;
	bh=yaFxR2kNSTK/OMmPJPdvhbjSQnmuNlK+GB6MTV0GQpk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Zmzdr27C419BhoKJmZinv97uEIQq/px6NV1nl1pVGEob6VY+Axafo4TbCzJNeSzgF
	 deynKE5bwPIO+CpVqH7FRuBP4M9mC+vsWca403LedypwNGRNr6IiC9Z2GjnYRnQtE9
	 z0gEL9eifpxqKy7RirGvgvVKJbXAveweq6NvVA4ng07kLBzXq2VtP0MLTB3RtWgHmy
	 m4lQnEphP7F3yd9+YoquthDIq4ngrAEXdL+tpNnJ6U4ZOGd0G5JUJkQO0VpU1dKhen
	 MwKByMPKphtEdIqFLXXk/aPNzclv255laGN8Lbhs7XY3byTcRVeMsj2ta/Ohq6car0
	 mrPsQbJVzo7TA==
Subject: Re: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
From: netdev-bot+sashiko@kernel.org
To: mkhalfella@purestorage.com
Cc: saeedm@nvidia.com, tariqt@nvidia.com, leon@kernel.org, mbloch@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Date: Wed, 16 Dec 2026 20:21:23 +0000
Message-ID: <179745248317.3136.496094221873462193@kernel.org>
In-Reply-To: <20261215195256.4123856-1-mkhalfella@purestorage.com>
References: <20261215195256.4123856-1-mkhalfella@purestorage.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When CONFIG_MLX5_EN_ARFS is enabled, mlx5e_init_nic_rx() sets
  MLX5E_RX_RES_FEATURE_ARFS from the Kconfig option alone.
- [Low] mlx5e_get_pf_num_tirs() now adds MLX5E_RX_RES_NUM_ARFS_TT (4)
  TIRs per channel to the PF reservation whenever CONFIG_MLX5_EN_ARFS is…
- [Low] mlx5e_rx_res_rss_set_rxfh() and
  mlx5e_rx_res_rss_set_hash_fields() call…
- [Low] The commit message describes a long-standing, user-visible
  defect: aRFS rules for steered mlx5e flows are repeatedly expired and…

--

net/mlx5e: Hash aRFS-steered packets like RSS

This commit adds aRFS TIRs, one per channel and per aRFS traffic type.
Each one points to the channel's direct RQT but hashes like the default
RSS context. aRFS rules now point at these TIRs, so steered packets keep
the same skb->hash they had on the RSS path. The new TIRs follow changes
to the RSS key, hash function, symmetric setting and hash fields, and to
LRO, and they are counted in mlx5e_get_pf_num_tirs().

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> index 8520394705448..efba2d1bf53ec 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c

[ ... ]

> @@ -261,8 +328,15 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
>  	if (!rss)
>  		return -ENOENT;
>  
> -	return mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> -				  res->rss_rqns, vhca_ids, res->rss_nch);
> +	err = mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> +				 res->rss_rqns, vhca_ids, res->rss_nch);
> +	if (err || rss_idx != 0 || !(key || hfunc || symmetric))
> +		return err;
> +
> +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> +	for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++)
> +		mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> +	return 0;
>  }

[ ... ]

> @@ -292,7 +367,13 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
>  	if (!rss)
>  		return -ENOENT;
>  
> -	return mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> +	err = mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> +	if (err || rss_idx != 0)
> +		return err;
> +
> +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> +	mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> +	return 0;
>  }

[Severity: Low]
Should the return value of mlx5e_rx_res_arfs_tirs_update_hash() be passed
back to the caller here and in mlx5e_rx_res_rss_set_rxfh() above?

Both callers ignore it and return 0. As a result, ethtool -X and ethtool
-N rx-flow-hash report success even when the aRFS TIRs were not updated.

mlx5e_rx_res_arfs_tirs_update_hash() can fail in two ways. The first is
a builder allocation failure:

    builder = mlx5e_tir_builder_alloc(true);
    if (!builder)
        return -ENOMEM;

This returns without a warning, and no aRFS TIR is updated.

The second is an mlx5e_tir_modify() failure on one channel. The loop
keeps going, so some channels end up with the new key, hfunc, symmetric
setting or fields, and others keep the old ones.

In mlx5e_rx_res_rss_set_hash_fields(), mlx5e_rss_set_hash_fields() has
already committed rss->rx_hash_fields[tt] and the indirect (and inner)
TIRs. Nothing rolls those back if the aRFS update fails.

Would the affected channels then hash differently from the RSS TIRs? That
would bring back the skb->hash mismatch and the rule add/expire churn this
patch is meant to fix.

The existing mlx5e_rss_set_rxfh() also ignores the return value of
mlx5e_rss_update_tirs(), so this matches the local convention. The new
comment, however, says the TIRs are kept in sync.

[ ... ]

> @@ -516,12 +666,18 @@ mlx5e_rx_res_create(struct mlx5_core_dev *mdev, enum mlx5e_rx_res_features featu
>  	if (err)
>  		goto err_rss_destroy;
>  
> -	err = mlx5e_rx_res_ptp_init(res);
> +	err = mlx5e_rx_res_arfs_tirs_init(res);
>  	if (err)
>  		goto err_channels_destroy;

[Severity: Medium]
Should a failure to create these optional aRFS TIRs make
mlx5e_rx_res_create() fail?

mlx5e_init_nic_rx() sets MLX5E_RX_RES_FEATURE_ARFS based only on the
Kconfig option:

    if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
        features |= MLX5E_RX_RES_FEATURE_ARFS;

So mlx5e_rx_res_arfs_tirs_init() creates 4 * max_nch extra TIRs up front,
which is up to 1024 with MLX5E_MAX_NUM_CHANNELS = 256. This happens
whether or not the device can do aRFS.

mlx5e_build_nic_netdev() only adds NETIF_F_NTUPLE to hw_features when
flow_modify_en, modify_root, identified_miss_table_mode and
flow_table_modify are all supported. NTUPLE is also off by default, and
it is removed from hw_features again if aRFS table creation fails.

In addition, mlx5e_get_max_num_channels() does not limit the NIC
profile's max_nch by log_max_tir.

Suppose one of these CREATE_TIR commands fails, for example because a VF
or SF hits its TIR limit, or because of a firmware error:

mlx5e_init_nic_rx()
  mlx5e_rx_res_create()
    mlx5e_rx_res_arfs_tirs_init()
      mlx5e_tir_init() fails
    goto err_channels_destroy

The NIC netdev then fails to come up, where it loaded fine before this
patch.

mlx5e_rx_res_get_tirn_arfs() already falls back to the direct TIR when
the feature bit is clear. Could init clear MLX5E_RX_RES_FEATURE_ARFS and
continue instead? Alternatively, could the feature be set only when the
flow table caps allow NTUPLE?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
> index 6baffc76de3a0..f66419411a57d 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c

[ ... ]

> @@ -588,7 +600,9 @@ static struct mlx5_flow_handle *arfs_add_rule(struct mlx5e_priv *priv,
>  		       16);
>  	}
>  	dest.type = MLX5_FLOW_DESTINATION_TYPE_TIR;
> -	dest.tir_num = mlx5e_rx_res_get_tirn_direct(priv->rx_res, arfs_rule->rxq);
> +	tt = arfs_get_tt(arfs_table - arfs->arfs_tables);
> +	dest.tir_num = mlx5e_rx_res_get_tirn_arfs(priv->rx_res,
> +						  arfs_rule->rxq, tt);

[Severity: Low]
This isn't a bug, but the commit message describes a long-standing,
user-visible defect: aRFS rules point at the direct TIR, which hashes
with INVERTED_XOR8 and no hash fields. The patch has no Fixes: tag.

Is this meant for net or net-next? If it is a fix, should it carry a
Fixes: tag for the commit that first pointed aRFS rules at the direct
TIR?

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 30f1eaba06a11..0d06c2ab9fd7c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c

[ ... ]

> @@ -6375,11 +6377,17 @@ mlx5e_calc_max_nch(struct mlx5_core_dev *mdev, struct net_device *netdev,
>  
>  int mlx5e_get_pf_num_tirs(struct mlx5_core_dev *mdev)
>  {
> -	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering)
> -	 * and 1 set of direct TIRS
> +	int nch = mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> +	int tirs_per_ch = 1;
> +
> +	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering).
> +	 * Per channel: 1 direct TIR and, with aRFS, 1 aRFS TIR per aRFS
> +	 * traffic type.
>  	 */
> -	return 2 * MLX5E_NUM_INDIR_TIRS
> -		+ mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> +	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
> +		tirs_per_ch += MLX5E_RX_RES_NUM_ARFS_TT;
> +
> +	return 2 * MLX5E_NUM_INDIR_TIRS + tirs_per_ch * nch;
>  }

[Severity: Low]
Does this reserve aRFS TIRs in the only mode where this budget is read,
even though none are created there?

The only user of mlx5e_get_pf_num_tirs() is mlx5e_rep_max_nch_limit():

    return (max_tir_num - mlx5e_get_pf_num_tirs(mdev)
        - (num_vports * REP_NUM_INDIR_TIRS)) / num_vports;

That function only runs when representors exist, which means switchdev
mode.

In switchdev mode the PF runs the uplink rep profile.
mlx5e_init_ul_rep_rx()->mlx5e_init_rep_rx() creates the rx_res with
features set to 0:

    priv->rx_res = mlx5e_rx_res_create(priv->mdev, 0, priv->max_nch,

So MLX5E_RX_RES_FEATURE_ARFS is never set, and no aRFS TIRs are created.
NTUPLE is also disabled in switchdev mode.

The budget therefore reserves up to 4 * nch TIRs that never exist. When
the TIR budget is the limiting factor, each representor's channel limit
drops by roughly 4 * nch / num_vports.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215195256.4123856-1-mkhalfella%40purestorage.com
