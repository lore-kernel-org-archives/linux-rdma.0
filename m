Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283835;
	b=WOHSUiCVMJ7xrfQsg8SLEFpoCLN5DZL6DXhgTa5Aeg2hhFXgb7P6ECBjDnHV2k+ZfejE
	 6Tc6eOrzMHfOt1Nyk5BbNCTIXVg0V/DZUPDCJ97WJ98Ft4LR6ijI1M69zkIw/OgcEXOL9
	 shv1ZsGWpSbFAc8Hun+KZrvnkILNek9JZRgrNgHCj+cyzilm2CAwm3pl57EUCp6TSH3BR
	 V/H/AqGoBd1KvC7HBxbT9PxhV6HzwuxBWYr60PS/eWSiiEh5QmDwUDs+kcIRCY/+rKzuF
	 RA5PNoGCcFgFY9vMP1qun5ls3T01ro6IVBPUWi4WEKCIQyFhLgaNobTd6C8EJPN6aRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283835;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hsd/B+m52dS1Jl1hA8MMHdFh5mGGIrN5rL4cs0ePqO8=;
	b=cTTfmQfpMMSP5Qtl/E0t/FEHPflDLKvQy0zwS/acaDypAg0HxVCQFGGmBhQSyS4RSSqB
	 2+HMNPcVOjtyzbfzbWZ4HLhm4orkWIN+xjAXARNbBGDZYPRAfvpVD5N8V6D+JhLeMBx2o
	 y4pjVM9DLqHi4j7Pb9hqsAi854lJ61TIvBjyQSyGvpQiJHBsfzFYs0tWppPUuVPPOyO9u
	 xK2jOvj04ddJ9DSUX85VNGh00GuB5Gj/6RZffuptfasa9YAS5kU5SY7BpS9fYdn+VJZk/
	 RoD68o0Xq8f6iHjGChse92N4SFa0BTCX1Eo6EZgJsvKryXrwkg3fr09qVP6nC8IRtdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gq/w488t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7C9606A31D;
	Mon, 14 Dec 2026 21:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq/w488t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B06D1F00936;
	Mon, 14 Dec 2026 21:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283835;
	bh=Hsd/B+m52dS1Jl1hA8MMHdFh5mGGIrN5rL4cs0ePqO8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gq/w488ti6I8CRLzVZmwBC52e3HcpXVoG5aZ1oQK4d04ETD1UWcKOc/Vreg6lk+lW
	 bLpKdLeSfuMBQcLTxYKyB2jQcMwiiIcPNKtER0abat7fqfXr/d82NGuEKeq4/UhTSz
	 TlpUpPIH+cnwXcJATaj+6VB+o3R6xmNwUJLWkPqWqskqgOI3qloEubVd9V1XED++oo
	 ZkIfhKiTGX+vVLtnYoOVcRLH2KC4Pc4idqN+B1HoQDniA0i9M7dEFjOJRckLxRg2j4
	 8hhQWT2gRZMP78G8F0coCdS2crwJxpT6OfmNE/NQVNooBIebboXU9tgq5DISrU/GxJ
	 jb7VHoVABvNig==
Subject: Re: [PATCH net-next V6 RESEND 4/7] net/mlx5e: psp: Decapsulate RX PSP
 packets in HW
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf@fomichev.me, sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com,
 witu@nvidia.com
Date: Mon, 14 Dec 2026 21:30:33 +0000
Message-ID: <179728383304.3136.14225356289982053606@kernel.org>
In-Reply-To: <20261210195717.2766996-5-tariqt@nvidia.com>
References: <20261210195717.2766996-5-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes mlx5e_fix_features()
  (drivers/net/ethernet/mellanox/mlx5/core/en_main.c) clear NETIF_F_LRO…

--

net/mlx5e: psp: Decapsulate RX PSP packets in HW

This commit adds a PSP decap steering table between the PSP check and rx
tables, so that ingress PSP packets without header extensions are
decapsulated in HW and can benefit from HW-GRO. When HW decap is
supported, it also makes PSP and legacy HW LRO mutually exclusive.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 8be8810659596..ac3c402d6412a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -4718,6 +4718,11 @@ static netdev_features_t mlx5e_fix_features(struct net_device *netdev,
>  		}
>  	}
>  
> +	if (mlx5e_psp_rx_decap_is_active(priv) && (features & NETIF_F_LRO)) {
> +		netdev_warn(netdev, "LRO is incompatible with PSP\n");
> +		features &= ~NETIF_F_LRO;
> +	}
> +

[Severity: Medium]
Once PSP is disabled, does anything re-run feature negotiation so that a
pending LRO request gets applied?

Consider this sequence on a device that supports HW decap:

1. PSP is enabled, so priv->psp->fs->decap.ft is set.
2. "ethtool -K <dev> lro on" is run. mlx5e_fix_features() drops
   NETIF_F_LRO and prints "LRO is incompatible with PSP". LRO stays set
   in dev->wanted_features.
3. PSP is disabled.

The disable path in drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
looks like this:

mlx5e_psp_set_config() {
    ...
	netdev_lock(priv->netdev);
	if (!psp_enabled && enable_psp)
		err = accel_psp_fs_create(priv, extack);
	else if (psp_enabled && !enable_psp)
		accel_psp_fs_destroy(priv);
	netdev_unlock(priv->netdev);
	return err;
}

accel_psp_fs_destroy()->accel_psp_fs_rx_destroy() clears decap.ft, so
mlx5e_psp_rx_decap_is_active() now returns false. However,
netdev_update_features() is not called, so LRO stays off.

LRO only comes back after some unrelated re-evaluation, such as an MTU,
XDP, pflags or hwtstamp change. Sending "lro on" again does nothing
because wanted_features has not changed. The user has to turn LRO off and
then back on.

The existing priv->xsk.refcnt exclusion in mlx5e_fix_features() has the
same one-way behavior. Also, the PSP set_config path seems to run without
rtnl_lock, which netdev_update_features() needs. So the re-evaluation may
need to happen somewhere other than mlx5e_psp_set_config().

Could the PSP disable path trigger a feature update, or could the
interaction be documented so that users know to toggle LRO again?

>  	if (MLX5E_GET_PFLAG(params, MLX5E_PFLAG_RX_CQE_COMPRESS)) {
>  		features &= ~NETIF_F_RXHASH;
>  		if (netdev->features & NETIF_F_RXHASH)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210195717.2766996-1-tariqt%40nvidia.com
