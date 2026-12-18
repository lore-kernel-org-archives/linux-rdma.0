Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620868;
	b=GUsSpZotx3pLzFvOGq/qj6yYFQo+32jZpuxiNaZ02fsKTbVo/h/7sbZD6wouKw0Xs6fm
	 5UZPg6uT96UQawAz8TEws2ABiCZAnM56zks9vps0YXTdeYzKfOCRS3rmZNG28yS0Yuzwi
	 VGCfbvAimcofWTIKGRKLyq6mGPAKkRhYnoDDLy/GINgmA2Lgm8ov1JXbtQyKKXF3yAc4m
	 AfJNatGa2F+G7T/mSvKgpZYDYQyRxQtI/EBencAEwTGpkBo+GyH0KfDd8Kwr88RoY/Amb
	 3E+UQrkC5nExn1f6HhLXo3nqpUatq5xSK4RJzGcBoBhcb9R/rE8gnYrK5uU/VNAFwyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Gj/Afd3TMh95Anp4mA6sToo16z056Qcr7Owz/5jz67c=;
	b=d0TcpMHra/KkXgj9Xa9NIzpw4jNfiXWbnunG2rbaKuIfp8XiQBwlZRvQqReei0V2k6bb
	 nBQFPOsCK1AyDKH5TtTjJfuqnY2OKbWcZ0nT4ZFL9K2IfqyOi97qQUR5CcEaBh8eufBwK
	 EgVryrzrbuvYO8SEz+pWDpyxI6e7tSY4xE+XY1mmEqcYVcSwSIpvazeMY6+Cpb0+mL9Ds
	 KnHFK/BKkuYpgZPj2PF3no3GL/5vbke+Coi046qiSz/cBSKlfCCBTYMeuvT/+ex8v05X0
	 0nby6+Gxu7MwRVtm7GHMebJaKo9DPRPfTPyQ++d0Jh4ZSL6UY5ylau5KVyeeXMPvNQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=SXct0llx;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5F9606A69F
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 19:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5F9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=SXct0llx
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a4e434818so910691eec.0
        for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 11:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797620861; x=1798225661; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gj/Afd3TMh95Anp4mA6sToo16z056Qcr7Owz/5jz67c=;
        b=SXct0llxut24iBvsjrfx3/ikeSnsr05LU91d308P3aLaGMuxJcHmwauEKUl4if6plI
         ACpVlNYL249ElF0sWyV8J5jGTYSaFXR3HJAOsndrQ2g9w7vaWHdEV7bKckRuQwnB2SD2
         z8ubbOZb36vQ92iEiGLS1MfcIVjqZH1ML+9qqsEdQBd3Ja/jYvTdeIsFV5dlBwOmpmVI
         zN3YRYWeiW/mNbrR2WQMIbk0pJtjarXqZSEMWzAri0OZxPCUbCcNE1NLiX3PF1+CWuwP
         QU5GKkA9zO/5RUhrxtfYzBwwsmR+hKdTfSYWm2ha/KpbI99db2ghdc/zh4SxO4CxpG+d
         lJSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620861; x=1798225661;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gj/Afd3TMh95Anp4mA6sToo16z056Qcr7Owz/5jz67c=;
        b=KE2iqEXZ7XUasIRThrG6aeEAT+V4jHZZOvbL2Zetg/se0UM3I86YMbt1KwR8Iq9wzL
         MSOTU1MMMj57fjaKuuiVeDv7u8xeUSegDGrbb/BaAyk3E9fmaAR40QWon72Q+WgDazzH
         KyOI3x5FCACExI20pJZuIiAzlO/YgB4s168fZmpuEYjH+VHKLnGNOWPRLzBRHbveL9Mv
         kmL/ddHm759Xp1gbYYtvRze7QQ4OlVcEMKYX8B9nwDXBbVrcA4QdWX2ErkcMo+BVfQcE
         r/Bwu8E6fIqbAWNU1pv7tqsWu41xY2uupiznhc5xdsncGuGG1UVO9bCxJEEE2jpVmtb7
         xZ9g==
X-Gm-Message-State: AB4q+uEIITyld4MJmysjKui8WchUr9t1GLoIoCgtQMqKZVlLvZaRjtBd
	O8mqH4B61tRP6OKulO2XOUjftRsT95h0P929h+DOXs16wICEKN0Mtrxdbaj2XLFrKpnabtyql5Y
	petbcAl0=
X-Gm-Gg: AZFdTZfmr/Dm4JIxF4q8Q58uOoyBHHGf7OqbOrjjn0fG34OzMqSHUGmKHtnAOvMI/jX
	o31XZKgdkR7MjMfkEiUbG42ytSmwF1CLIKx5rGVFVCggdpo22wEDw80NvK1Fch6FHNuOHHicKjh
	prMhFCaJv13zto4BTa13xk0YOmnICFm1/DqHLHI6x8l3nKMcC6DSiJlvDfDS8sj+4bQBUAGS/4m
	p8ZN3mAObapcjHoYVkNUfv0d/ThlXeKj4NVY/6Td7s6qsDAiQHkUl0aSkouahcFgLC2eQu+shg/
	6sTBFydxw2NwI5nnxXuaZd3TddJX/+St9AZXXuOdA3Lp3ilYArymDhtvRLtyG5r/zG/gLuXS8oA
	x9CWmhwFThVZLv0d0Nxpe8DJSCYJ8dFXCAuVOCA12dK3TFTMxI2DjZsJeNyTcv9BX50tj0rdmpH
	5Ygo4OIQmGO6++hcfv5MQi6vPTYFkK46+PlbKxe6O9Hfarck0lk/Abb/82jBclDy10HK3GhQQ1a
	W1Gn2yj3VcdQg/ejpL4GpwrJh+rXFgFK+WcGW3S7Ib4RstFhubei11B+da+JG+8B9t3ArZ8tyRP
	fD7A/yfjo9VHIvf1ki/Hqat9EyPoFVNA8QIBcFfBy+nZqMbtXbAJ6EYBKf0fpYUVC5f8Adw=
X-Received: by 2002:a05:7300:cd8f:b0:386:1901:d994 with SMTP id 5a478bee46e88-38a9207e8bdmr1280756eec.5.1797620860176;
        Fri, 18 Dec 2026 11:07:40 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm34616656eec.27.2026.12.18.11.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:07:39 -0800 (PST)
Date: Fri, 18 Dec 2026 11:07:38 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Subject: Re: [PATCH] net/mlx5e: Hash aRFS-steered packets like RSS
Message-ID: <20261218190738.GA3591-mkhalfella@purestorage.com>
References: <20261215195256.4123856-1-mkhalfella@purestorage.com>
 <sashiko-outbox-273778@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-273778@kernel.org>

On Wed 2026-12-16 19:53:28 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] net/mlx5e: unconditional aRFS TIR allocation in
>   mlx5e_init_nic_rx()
> - [High] net/mlx5e: mlx5e_get_pf_num_tirs() over-accounts aRFS TIRs for
>   reps
> - [Medium] net/mlx5e: ignored errors from
>   mlx5e_rx_res_arfs_tirs_update_hash()
> - [Medium] net/mlx5e: unconditional aRFS TIRs amplify firmware commands
>   and locks
> - [Low] net/mlx5e: redundant aRFS TIR updates on unchanged RSS hash
>   settings
> --
> 
> commit 22213f525b49754c21871a6da139929cbb4ed322
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> net/mlx5e: Hash aRFS-steered packets like RSS
> 
> This commit adds per-channel, per-traffic-type aRFS TIRs that share each
> channel's direct RQT while using the default RSS context's hash parameters,
> and points aRFS flow rules at them so steered packets keep the same hardware
> flow hash as on the RSS path.
> 
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> > index 8520394705448..efba2d1bf53ec 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rx_res.c
> 
> [ ... ]
> 
> > @@ -261,8 +328,15 @@ int mlx5e_rx_res_rss_set_rxfh(struct mlx5e_rx_res *res, u32 rss_idx,
> >  	if (!rss)
> >  		return -ENOENT;
> >  
> > -	return mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> > -				  res->rss_rqns, vhca_ids, res->rss_nch);
> > +	err = mlx5e_rss_set_rxfh(rss, indir, key, hfunc, symmetric,
> > +				 res->rss_rqns, vhca_ids, res->rss_nch);
> > +	if (err || rss_idx != 0 || !(key || hfunc || symmetric))
> > +		return err;
> > +
> > +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> > +	for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++)
> > +		mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> > +	return 0;
> >  }
> 
> [Severity: Medium]
> Should mlx5e_rx_res_rss_set_rxfh() and mlx5e_rx_res_rss_set_hash_fields()
> propagate errors from mlx5e_rx_res_arfs_tirs_update_hash() instead of
> returning 0?
> 
> mlx5e_rx_res_arfs_tirs_update_hash() returns -ENOMEM without logging a
> warning when mlx5e_tir_builder_alloc(true) fails, and returns final_err on
> mlx5e_tir_modify() failures.  Discarding that error reports success to
> ethtool while leaving aRFS TIRs out of sync with rss[0], silently
> reintroducing the RSS-vs-aRFS hash mismatch and rule expiration churn.  By
> contrast, mlx5e_rss_set_hash_fields() reverts rss[0] and returns the error
> when updating a companion TIR fails, and mlx5e_rx_res_packet_merge_set_param()
> propagates final_err.

Agreed, I will make the change in v2 such that it propagates the error from
mlx5e_rx_res_arfs_tirs_update_hash() in both mlx5e_rx_res_rss_set_rxfh()
and mlx5e_rx_res_rss_set_hash_fields(), and adds a warning when the TIR
builder cannot be allocated. That is said, I will not update the code to
revert rss[0] changes when aRFS update fails. A revert issues the same
MODIFY_TIR commands to the same firmware. The failure that makes update
fail could make the revert fail too.


> 
> [ ... ]
> 
> > @@ -292,7 +367,13 @@ int mlx5e_rx_res_rss_set_hash_fields(struct mlx5e_rx_res *res, u32 rss_idx,
> >  	if (!rss)
> >  		return -ENOENT;
> >  
> > -	return mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> > +	err = mlx5e_rss_set_hash_fields(rss, tt, rx_hash_fields);
> > +	if (err || rss_idx != 0)
> > +		return err;
> > +
> > +	/* aRFS TIRs hash like rss[0]; keep them in sync. */
> > +	mlx5e_rx_res_arfs_tirs_update_hash(res, tt);
> > +	return 0;
> >  }
> 
> [Severity: Low]
> Can mlx5e_rx_res_rss_set_hash_fields() and mlx5e_rx_res_rss_set_rxfh() skip
> mlx5e_rx_res_arfs_tirs_update_hash() when rss[0]'s effective hash settings
> did not change?
> 
> mlx5e_rss_set_hash_fields() returns 0 immediately without issuing firmware
> commands when rx_hash_fields is unchanged, and mlx5e_rss_set_rxfh() skips
> TIR updates when hfunc is unchanged or when key is passed under
> ETH_RSS_HASH_XOR.  Because these callers do not distinguish a no-op from a
> real change, idempotent ethtool calls now run max_nch or 4 * max_nch
> synchronous MODIFY_TIR firmware commands under priv->state_lock.

These are admin-triggered paths, and the ethtool netlink core already
drops no-op requests before they reach the driver. The aRFS TIRs are
simply refreshed whenever the key, hash, symmetric settings, or hash
fields are set. I would rather not add separate change tracking for
them.


> 
> [ ... ]
> 
> > +static int mlx5e_rx_res_arfs_tirs_init(struct mlx5e_rx_res *res)
> > +{
> 
> [ ... ]
> 
> > +	for (ix = 0; ix < res->max_nch; ix++) {
> > +		u32 rqtn = mlx5e_rqt_get_rqtn(&res->channels[ix].direct_rqt);
> > +		struct mlx5e_tir *tirs = res->channels[ix].arfs_tir;
> > +
> > +		for (tt = 0; tt < MLX5E_RX_RES_NUM_ARFS_TT; tt++) {
> > +			mlx5e_tir_builder_build_rqt(builder, tdn, rqtn,
> > +						    inner_ft_support);
> > +			mlx5e_tir_builder_build_packet_merge(builder, merge);
> > +			mlx5e_tir_builder_build_self_lb_block(builder,
> > +							      self_lb_blk,
> > +							      self_lb_blk);
> > +			mlx5e_rx_res_arfs_build_rss(res, builder, tt);
> > +
> > +			err = mlx5e_tir_init(&tirs[tt], builder, res->mdev,
> > +					     true);
> 
> [Severity: Medium]
> Should these 4 * max_nch aRFS TIRs be created only when NETIF_F_NTUPLE is
> enabled rather than unconditionally at probe time?
> 
> NETIF_F_NTUPLE is off by default in netdev->features, yet every PF, VF, and
> SF now issues 4 * max_nch extra synchronous CREATE_TIR and DESTROY_TIR
> firmware commands on probe, teardown, and suspend/resume (for example,
> 16,384 extra commands across 64 SFs with 64 channels).
> 
> At runtime, maintaining these TIRs adds 4 * max_nch synchronous MODIFY_TIR
> commands under down_write(&res->pkt_merge_param_sem) in
> mlx5e_rx_res_packet_merge_set_param() (stalling concurrent kTLS RX TIR
> creation in mlx5e_rx_res_tls_tir_create()), turns RSS updates under
> priv->state_lock from O(1) into O(max_nch), and registering them on
> td.tirs_list multiplies mlx5e_modify_tirs_lb() commands under td.list_lock
> by 5x per channel.

I will change it to create the aRFS TIRs only when the device can do
aRFS (mlx5e_fs_has_arfs()), and to not treat a failure to create them
as fatal: aRFS rules will then use the direct TIRs as before.

They will still be created on aRFS-capable devices while ntuple is off.
I'd like to keep them tied to the capability. Creating and destroying
them from set_feature_arfs() means ordering that against the aRFS work
items and the RSS and packet merge updates, which is more code and
more states to get wrong.


> 
> [ ... ]
> 
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> > index cd009097b6d4e..f9b72486a1cb6 100644
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> > @@ -6313,6 +6313,8 @@ static int mlx5e_init_nic_rx(struct mlx5e_priv *priv)
> >  		features |= MLX5E_RX_RES_FEATURE_INNER_FT;
> >  	if (mlx5_get_sd(priv->mdev))
> >  		features |= MLX5E_RX_RES_FEATURE_MULTI_VHCA;
> > +	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
> > +		features |= MLX5E_RX_RES_FEATURE_ARFS;
> >  
> >  	priv->rx_res = mlx5e_rx_res_create(priv->mdev, features, priv->max_nch, priv->drop_rq.rqn,
> >  					   &priv->channels.params.packet_merge,
> 
> [Severity: High]
> Can unconditionally setting MLX5E_RX_RES_FEATURE_ARFS here break NIC probe
> and resume on devices with limited hardware TIRs or without aRFS flow-table
> support?
> 
> mlx5e_build_nic_netdev() only advertises NETIF_F_NTUPLE when the four NIC
> receive flow-table capabilities are present, and mlx5e_create_flow_steering()
> gates aRFS on mlx5e_fs_has_arfs(priv->netdev) and degrades by clearing
> NETIF_F_NTUPLE on error.  Enabling MLX5E_RX_RES_FEATURE_ARFS on
> IS_ENABLED(CONFIG_MLX5_EN_ARFS) alone allocates 4 * max_nch unusable TIRs
> when those capabilities are absent.
> 
> Because mlx5e_get_max_num_channels() does not cap channels by log_max_tir,
> NIC TIR demand rises from 21 + max_nch to 21 + 5 * max_nch (341 at 64
> channels, exceeding log_max_tir = 8, and 661 at 128 channels, exceeding
> log_max_tir = 9).  Since mlx5e_rx_res_create() treats
> mlx5e_rx_res_arfs_tirs_init() failure as fatal instead of falling back to
> direct TIRs, TIR exhaustion aborts device initialization.


Agreed. I will change it to set MLX5E_RX_RES_FEATURE_ARFS only when
mlx5e_fs_has_arfs() is true, so devices without the flow table
capabilities do not get the aRFS TIRs, and to not treat a failure to
create them as fatal: mlx5e_rx_res_create() will warn and continue, and
aRFS rules will then use the direct TIRs as before.

> 
> [ ... ]
> 
> > @@ -6560,11 +6562,17 @@ mlx5e_calc_max_nch(struct mlx5_core_dev *mdev, struct net_device *netdev,
> >  
> >  int mlx5e_get_pf_num_tirs(struct mlx5_core_dev *mdev)
> >  {
> > -	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering)
> > -	 * and 1 set of direct TIRS
> > +	int nch = mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> > +	int tirs_per_ch = 1;
> > +
> > +	/* Indirect TIRS: 2 sets of TTCs (inner + outer steering).
> > +	 * Per channel: 1 direct TIR and, with aRFS, 1 aRFS TIR per aRFS
> > +	 * traffic type.
> >  	 */
> > -	return 2 * MLX5E_NUM_INDIR_TIRS
> > -		+ mlx5e_profile_max_num_channels(mdev, &mlx5e_nic_profile);
> > +	if (IS_ENABLED(CONFIG_MLX5_EN_ARFS))
> > +		tirs_per_ch += MLX5E_RX_RES_NUM_ARFS_TT;
> > +
> > +	return 2 * MLX5E_NUM_INDIR_TIRS + tirs_per_ch * nch;
> >  }
> 
> [Severity: High]
> Does adding aRFS TIRs to mlx5e_get_pf_num_tirs() over-account PF TIRs in
> switchdev mode and break VF/SF representor creation?
> 
> The sole caller of mlx5e_get_pf_num_tirs() is mlx5e_rep_max_nch_limit(),
> which subtracts it from 1 << log_max_tir to size representor channels.  In
> switchdev mode, the PF switches to mlx5e_uplink_rep_profile and calls
> mlx5e_rx_res_create() with features = 0 via mlx5e_init_rep_rx(), so it
> allocates no aRFS TIRs.
> 
> Deducting up to 4 * nch nonexistent TIRs can drive mlx5e_rep_max_nch_limit()
> to zero or negative (for example, log_max_tir = 10 with nch = 256 gives
> 1024 - 1300 = -276).  mlx5e_profile_max_num_channels() propagates that value
> unclamped to mlx5e_get_max_num_rxqs() and mlx5e_get_max_num_txqs(), wrapping
> negative counts to near UINT_MAX so alloc_etherdev_mqs() fails with -EINVAL
> and blocks representor creation; even when positive, it shrinks representor
> max channels.

Okay, mlx4e_get_pf_num_tirs() is only used to size representor
channels in switchdev mode, where the PF runs the uplink representor
profile and creates no aRFS TIRs. I will drop this hunk in v2 and leave
mlx5e_get_pf_num_tirs() unchanged.
