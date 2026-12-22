Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975860;
	b=kBgtGz4FDpw6r/K8RaqUK7PvSyMVTh9L44Sv9ZIcf9LC8X/w0eXH791ZG5WgMaRMFr9b
	 jz4hkG+E8Rspw038zComc/F4jwnpjQWJetUJ5KknactpBIh2ewnLwbBWpRS8t5v1/suQ1
	 C+txdreBGwnCk+lXbSgJyimd15g2s+z6sSlEKHXCiYat8T1PhHMwoUHzh7Mir1izU0E8T
	 vXSZY4zaROg8cV8Y6MYuNh0KjuHjWe4WqdGv2O4v8q+9OgV6kJWDdOaz0EoLvzQ5JFdtq
	 9RrGOIMxRcUNiCK85A+QQo5yEU632tpPt6pQLVPUEUudycFqP088Cy/l2l9CXb6lGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975860;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dMO42kGrnFlZ3Xh5JpKK4HIr8cO91FFfnstYjJUpGoU=;
	b=ZrCshfRaF5UPOIVTxHmJvRZP6xFjYjqUkhFrcseusW+7HJN3Ym0AXH/of2T+PY+Ewk12
	 LliWNqP7A3jlg6UH/QMW/Fn15LpcKfp4hOYOYfvWM7y4RTAtb3Bka/nBWkWBNU1UvbyDH
	 bxkx2ENzg3SCVoRDyuLXX0mMsEDi5fLiaJC6MYHPXILM1aWsf0VRLB8hpb1j8ZWzVQ7cy
	 d/2WmKMVcZyIohqWB/LTeNDvduIy6GZnPTRDGVJSTk+OZLSviNki2uIlKytsNcS8jqCHc
	 Lq98e6KlbUYGC6HzilRuYOsJQciQ8/XSnm65sA1iIa/jeShwZt+LaHAU1J9zI3myVOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrtQ8QT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637EE606A31A;
	Tue, 22 Dec 2026 21:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrtQ8QT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CC4A1F000D9;
	Tue, 22 Dec 2026 21:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975860;
	bh=dMO42kGrnFlZ3Xh5JpKK4HIr8cO91FFfnstYjJUpGoU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DrtQ8QT71yRzlyylm3XR4SblyUV/HnbnGNpp0Ukb7x1zQuxKf1MDcT7qcDmO/TnMn
	 WOsHrZSieHpfMmx+vHkU8qQvQfyoR25skaA9SBMj7t7E1Lji68JSf2EmnmNSRHM1p4
	 jFpIjsPq/tYhYr9GZv3Li4wVqkCnEtj/5iLpy4aeTCWHx1au7vM6+YblOUtXXc2X0M
	 B5pYXPvwQUJzb/5b9Ir8GnjuhJV+v5Nzhd0sHvkeJ/4Uv5wHVbbqQcs075u2VFg/uV
	 tfGyfPB/FSu+dvmGkhIbddjqd+xLjRhOBeMpaV/aOXs0B5ERyK3bnhjmFHejaUMDGH
	 o1obT/q/8sOxw==
Subject: Re: [PATCH net 2/2] net/mlx5e: Fix features that should survive a
 profile change
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, bpoirier@nvidia.com, cratiu@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, roid@nvidia.com,
 saeedm@nvidia.com
Date: Tue, 22 Dec 2026 21:44:18 +0000
Message-ID: <179797585873.179043.7900298962082861973@kernel.org>
In-Reply-To: <20261221094359.3187621-3-tariqt@nvidia.com>
References: <20261221094359.3187621-3-tariqt@nvidia.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The patch suppresses the 'Disabling HW_GRO, not supported in
  switchdev mode' warning in mlx5e_fix_uplink_rep_features().

Pre-existing issues:
- [Low] Concern: RXFCS has two pieces of hardware state.

--

net/mlx5e: Fix features that should survive a profile change

This commit adds mlx5e_sync_features_with_params(). It aligns the active
LRO, GRO_HW, RXFCS and HW_VLAN_CTAG_RX bits with priv->channels.params
after a profile rebuild, so that the feature handlers replay the wanted
settings. mlx5e_update_features() then calls netdev_change_features() when
the alignment changed the mask, and netdev_update_features() otherwise.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 30f1eaba06a11..6600ae9cd74a7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -6557,14 +6557,41 @@ mlx5e_create_netdev(struct mlx5_core_dev *mdev, const struct mlx5e_profile *prof
>  	return NULL;
>  }
>  
> +/* Adjust active feature bits to force feature handlers to restore settings
> + * lost when profile parameters are rebuilt.
> + */
> +static void mlx5e_sync_features_with_params(struct net_device *netdev)
> +{
> +	struct mlx5e_priv *priv = netdev_priv(netdev);
> +	struct mlx5e_params *params = &priv->channels.params;
> +
> +	if (params->packet_merge.type != MLX5E_PACKET_MERGE_LRO)
> +		netdev->features &= ~NETIF_F_LRO;
> +	if (params->packet_merge.type != MLX5E_PACKET_MERGE_SHAMPO)
> +		netdev->features &= ~NETIF_F_GRO_HW;

[Severity: Low]

Can the "Disabling HW_GRO, not supported in switchdev mode" warning still
fire?

On a legacy -> switchdev transition with HW GRO enabled,
mlx5e_build_rep_params() leaves packet_merge.type set to something other
than MLX5E_PACKET_MERGE_SHAMPO. This line then clears NETIF_F_GRO_HW from
netdev->features before netdev_change_features() reaches
mlx5e_fix_uplink_rep_features():

	features &= ~NETIF_F_GRO_HW;
	if (netdev->features & NETIF_F_GRO_HW)
		netdev_warn(netdev, "Disabling HW_GRO, not supported in switchdev mode\n");

On this path the condition is now always false. The warning no longer
tells the user that HW GRO was dropped, even though wanted_features still
requests it.

> +	if (!params->scatter_fcs_en)
> +		netdev->features &= ~NETIF_F_RXFCS;

[Severity: Low]

This is a pre-existing issue and was not introduced by this patch. RXFCS
also has port-level state that params do not model.

The PCMR rx_ts_over_crc bit is written only by mlx5e_set_rx_port_ts(),
which runs as the preactivate step of set_feature_rx_fcs(). The RXALL
fcs_chk setting is written only by set_feature_rx_all() via
mlx5_set_port_fcs().

On _mlx5e_resume() -> mlx5e_attach_netdev() -> mlx5e_update_features(),
params survive with scatter_fcs_en true. NETIF_F_RXFCS therefore stays set
and there is no feature delta, so neither handler is called.

If the resume follows a firmware or PCI reset that puts PCMR back to its
defaults, could the port registers stop matching the advertised features?
The source does not show whether PCMR is actually reset on this path, so
this may not be reachable. The old netdev_update_features() call behaved
the same way on resume.

> +	if (params->vlan_strip_disable)
> +		netdev->features &= ~NETIF_F_HW_VLAN_CTAG_RX;
> +	else
> +		netdev->features |= NETIF_F_HW_VLAN_CTAG_RX;
> +}

[Severity: High]

Does this cover all the RX features whose hardware state is rebuilt on a
profile change?

NETIF_F_HW_VLAN_CTAG_FILTER and NETIF_F_NTUPLE keep their state in
priv->fs, not in priv->channels.params. priv->fs is recreated on every NIC
profile init:

mlx5e_nic_init()
    fs = mlx5e_fs_init(priv->profile, mdev, false, priv->dfs_root);
        mlx5e_fs_vlan_alloc()
            fs->vlan = kvzalloc_obj(*fs->vlan);

That resets cvlan_filter_disabled to false. The rebuilt VLAN table only
gets the catch-all rule when that flag is set:

mlx5e_fs_add_vlan_rules() {
    ...
	if (fs->vlan->cvlan_filter_disabled)
		mlx5e_fs_add_any_vid_rules(fs);
    ...
}

Consider "ethtool -K ethX rx-vlan-filter off" in legacy mode, followed by
legacy -> switchdev -> legacy. The bit stays clear in both
netdev->features and wanted_features, so set_feature_cvlan_filter() is
never called after the rebuild.

The hardware then filters by VID with no VIDs programmed. Because the
netdev does not advertise CTAG_FILTER, 8021q never calls
ndo_vlan_rx_add_vid.

Would C-tagged traffic outside promisc mode then be dropped while ethtool
still reports rx-vlan-filter off? This looks like the same pattern as the
C-tag stripping case handled above with the |= NETIF_F_HW_VLAN_CTAG_RX.

NETIF_F_NTUPLE has a similar gap. mlx5e_create_flow_steering() recreates
the aRFS tables, but it builds the TTC with RSS TIR destinations.
mlx5e_arfs_enable() is only called from set_feature_arfs() and
mlx5e_ethtool_set_channels().

The commit message mentions a failed switchdev transition for HW GRO. On
that rollback path NTUPLE stays set in netdev->features, so
set_feature_arfs() is not replayed when the NIC profile is restored.
MLX5E_ARFS_STATE_ENABLED is then never set on the new tables, and
mlx5e_rx_flow_steer() rejects every request:

	if (!test_bit(MLX5E_ARFS_STATE_ENABLED, &arfs->state)) {
		spin_unlock_bh(&arfs->arfs_lock);
		return -EPERM;
	}

Detach/attach on resume looks like it behaves the same way.

Should these two features also be aligned with the rebuilt flow steering
state, so that set_feature_cvlan_filter() and set_feature_arfs() get
replayed?

> +
>  static void mlx5e_update_features(struct net_device *netdev)
>  {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221094359.3187621-1-tariqt%40nvidia.com
