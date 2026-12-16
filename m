Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461750;
	b=B8FVUpHcVCe6HSRnSLS+BjitEMPv5t1CgymWqbH/xA0EiEGwBAdjO3okFra1teqAFnNr
	 0NefSYvEHMaREOuWrKGtvMysmoeLP7QC02Bq2B+Hzncz/8eLytAaW6FKtgjXVnUpx4Hnj
	 EffJ4AvCLyM+jrm+XTeGwKMRb8XAdhwS/OHfRkdkbkOKjZ1YyC2DrVGuAm1XrvkyKnmi1
	 tKXmVpPTEO8Mhkmx8N0pn8Z/4WIe8lIbZAGTTKjjUCW9v5SjeLSihJgT5Nk8TFJdSLYVd
	 cGsOut0Z9CMmC3QS69iqbkiTi+R0eYWG/c6xlsfeZpcRii6I/tAZtpnJ5RmQkfJJwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461750;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FHSTt74SA2su3cdLXkJ2/7s5HrgRZIgaHumagDmIS/o=;
	b=GaFVv11iSUkllyYL2SKfB1SWODHR56DONB2t85CuJemMpS8a5frAkLqifFy1ZmWBLBIc
	 2KWnS2QUX7gbJ18lGZLJvPLuepQwuKuKqGqC4mH+e1qzqro+eHOoUqG8kK6twxqtuKIvF
	 xqnpzZG0kcjukLxlT1KO3MrpqBav4oDNzACDi0CUa+cDp8jogOlXTauC2cmHACDk3yXcm
	 7iq0Ah+PZWhm8xlE+G5/wViHD9k2QXrz1Ioux+AjclGPBhTVxu//emw5rex5AWJrPLO0w
	 NjHT9BhZM4EvYhn7qy1Vc6OLnTUxe1wN3aEXBff6zaYWDjvoWCDxHB7e2mIjOroheJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLPQ8kPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554BD606A31D;
	Wed, 16 Dec 2026 22:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLPQ8kPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44AF1F00936;
	Wed, 16 Dec 2026 22:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461750;
	bh=FHSTt74SA2su3cdLXkJ2/7s5HrgRZIgaHumagDmIS/o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dLPQ8kPjPJUhnNrPwFRZofUTRnGagE6hWCgWyai323HN8zClbAvnbZpGQbRYSK2KL
	 HSzwkCtJwWt3khYV+LjM3viSleCmCQ/o6na6FyYJTQm5v/trJCF8wd5ZN3EfA8yxED
	 qzit5/ckR4pU6mdh0IFN7GE3PBTYymwbm5ybhcNYDnYZqY2cJ3k3aDfsH25ycfQ5K8
	 FGwuqqJqBXGzGKA+ttehuZhj8Kt1uKf+9MGU/EYPWCeAelaIcmuAcALnYExP0MUC8M
	 0BIsHr5vWaXy9Oe5slnUfGOAsHJoVJF5SQo/i9N2sLZsIYDALHKQT2ZDNdi9X+rTIX
	 pNHKwdvQKstpQ==
Subject: Re: [PATCH net-next 3/4] net/mlx5: E-Switch, block only mode changes
 for postdecrypt_chain
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, cratiu@nvidia.com, jianbol@nvidia.com,
 borisp@nvidia.com, sd@queasysnail.net, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-doc@vger.kernel.org
Date: Wed, 16 Dec 2026 22:55:48 +0000
Message-ID: <179746174835.3136.12427649538056060074@kernel.org>
In-Reply-To: <20261214195423.1399212-4-acassen@corp.free.fr>
References: <20261214195423.1399212-4-acassen@corp.free.fr>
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

- [Medium] The patch adds a second counter, esw->mode_user_count, that
  blocks eswitch mode changes, but gives it none of the resets that the…

--

net/mlx5: E-Switch, block only mode changes for postdecrypt_chain

This commit adds a second eswitch counter, mode_user_count. TC filters
in postdecrypt_chain now increment it instead of user_count. The new
counter blocks only the eswitch mode change, so these filters can
coexist with IPsec packet offload.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 395702bb751f3..ea808987e0971 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -5045,7 +5045,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
>  	if (err)
>  		goto esw_release;
>  
> -	mlx5_esw_get(priv->mdev);
> +	mlx5_esw_get(priv->mdev, is_postdecrypt_chain_filter(priv, f));
>  
>  	rcu_read_lock();
>  	flow = rhashtable_lookup(tc_ht, &f->cookie, tc_ht_params);

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> index 22a8ddb644265..841895da5b0a4 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
> @@ -4636,6 +4636,13 @@ int mlx5_devlink_eswitch_mode_set(struct devlink *devlink, u16 mode,
>  	if (cur_mlx5_mode == mlx5_mode)
>  		goto unlock;
>  
> +	if (atomic64_read(&esw->mode_user_count) > 0) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Can't change mode, E-Switch is busy");
> +		err = -EBUSY;
> +		goto unlock;
> +	}
> +

[Severity: Medium]
Can mode_user_count end up holding a leaked count that nothing ever
clears?

Under drivers/net/ethernet/mellanox/mlx5/core/, the existing user_count
is zeroed whenever the eswitch FDB is rebuilt:

esw/legacy.c:esw_create_legacy_table() {
    ...
	atomic64_set(&esw->user_count, 0);
    ...
}

eswitch_offloads.c:esw_offloads_steering_init() {
    ...
	atomic64_set(&esw->user_count, 0);
    ...
}

mode_user_count has no matching reset. Also, struct mlx5_eswitch is
allocated once in mlx5_init_once() and survives both unload/load and
devlink reload.

One path that seems to leak the count is a suspend/resume cycle while a
postdecrypt_chain filter is installed:

mlx5_suspend()
  mlx5_unload_one(dev, true)
    mlx5_detach_device()
      mlx5e_suspend()
        mlx5e_detach_netdev()
          mlx5e_cleanup_nic_rx()
            mlx5e_tc_nic_cleanup()
              rhashtable_free_and_destroy(&tc->ht, _mlx5e_tc_del_flow, NULL);

This frees the offloaded flows without calling mlx5_esw_put(). The
netdev and the software TC filter stay in place.

On resume, mlx5e_tc_nic_init() creates an empty tc->ht. A later
mlx5e_delete_flower() for that filter, from the user or from netdev
teardown, then fails the lookup. It returns through errout before
reaching mlx5_esw_put():

	flow = rhashtable_lookup(tc_ht, &f->cookie, tc_ht_params);
	if (!flow || !same_flow_direction(flow, flags)) {
		err = -EINVAL;
		goto errout;
	}

Before this patch, the same get leaked into user_count. The next
eswitch enable (SR-IOV enable, or a resume with VFs) then zeroed it.

Now that the count goes to mode_user_count, won't this new check return
-EBUSY on every later devlink eswitch mode change? That would last until
the driver is unbound, since devlink reload doesn't clear it.

Could mode_user_count be reset wherever user_count is reset? Another
option would be for the NIC TC teardown to drop the per-flow count for
each flow it frees.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214195423.1399212-1-acassen%40corp.free.fr
