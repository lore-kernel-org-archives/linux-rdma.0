Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425087;
	b=YOQnQR4TrerEFxm0X9VQkc1uRAmjdxYFnBE9V+YkLR/odl82qXQJzCgLLED52vUcjU8N
	 QMu09WQCuGWmW71H0betgFvhrgKnyDliuMr1DkMhptktrywaTKb6ACaeGgb2jviEobMZm
	 rcjKOxIq46RbATJy8GTNGpxJ/hugjFgO+yw315wlJEsv/lcUbHo4CUhweZtTmvqkamZZP
	 Pc7ablQtuucsqTkF6GDpBqGS5DD18IilcsBDMvb0UrDJOMQa2VpTHNlSx/AC883CfjpXP
	 x4P2NfzjrcnBYFIliU0tfcluDvFIExNfEVA5nU6m+E6uZA3fSNhqn9IdlSsAWDa5gQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425087;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rc+72stnV8OpCIXaKldclVLag0lke6mOBEMEejOhucY=;
	b=JaRQfX6mvzGPvd0NIhFekpPWCcnLr9EaAa6itjsUql0OvQHwm+FELe0f7ZTOQp99tR25
	 U0Yw+H5iCJWMiUxli30p78Sdxe1aVIt5XsKOOdCRV6Zw7DQ+6PI2tAHvH19ZyqRwJzfoP
	 gsdw3UBDDdJ6mWvIwRn/GNW/MgYZmuOIlQ/MoIQIRQE4ehj0/Z5HCNJ4vjkDJ/3JsRunA
	 cKbuU2YhHOvFiexecCSxpfdWz0p2gx+Osev23fjCCjuG8Za6QmvxjatFP4rH8uqi83xF5
	 2i/mXb99FbDeMUh/p5Ap20FaqCG6mKivw9lPXHhOHk4f4kfXIIrgqyDilyKL24Kgq8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fyB/WzYC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A081C606A31D;
	Wed, 16 Dec 2026 12:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyB/WzYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A55B1F00936;
	Wed, 16 Dec 2026 12:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425087;
	bh=rc+72stnV8OpCIXaKldclVLag0lke6mOBEMEejOhucY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fyB/WzYCDMS6DPs5+IsxcNFZExlC1rR+J983pLbCdQKseC9wOXJ7mZ87kIxphdXYV
	 RS7MxIkLQmlqGt9MaCx6kd4Lov4v00nFx8KJAtb0CTbrHonOsS0r13M72JBAfiFPew
	 z5HVo/0WmZ+c7xadbttfRnVodLHPP3e85+FqwGOj7lXdQpbE5YzsIBV7aXrD0pp63t
	 kg94XnbLOqrcy5t9m/wiytGgSkaSIKKbQCoENNhdPP3LehuL9eWSN6eF4ctZwWVKIk
	 IAmzK2a1oeiB+naPmRLOFM1WHjgtZU3ZPucZ65wt9QzUVd/1ms3ue2/04/dQ59tbv7
	 +3LEKRGAJivGg==
Subject:
 Re: [PATCH net-next] net/mlx5e: TC, Fix CT label mapping leak in NIC flows
From: netdev-bot+sashiko@kernel.org
To: fuwh1120@163.com
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Wed, 16 Dec 2026 12:44:46 +0000
Message-ID: <179742508617.3136.9969249478692904010@kernel.org>
In-Reply-To: <20261213054248.926697-1-fuwh1120@163.com>
References: <20261213054248.926697-1-fuwh1120@163.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch adds `mlx5_tc_ct_match_del(get_ct_priv(priv),
  &attr->ct_attr)` to mlx5e_tc_del_nic_flow()…

--

net/mlx5e: TC, Fix CT label mapping leak in NIC flows

This commit adds a call to mlx5_tc_ct_match_del() in
mlx5e_tc_del_nic_flow(). The call drops the CT label mapping reference
that mlx5_tc_ct_match_add() takes, both when a NIC flow is deleted and
when flow setup fails. It follows what mlx5e_tc_del_fdb_flow() already
does.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 707af8f014e87..cc338fba3da74 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1459,6 +1459,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
>  		mlx5e_hairpin_flow_del(priv, flow);
>  
>  	free_flow_post_acts(flow);
> +	mlx5_tc_ct_match_del(get_ct_priv(priv), &attr->ct_attr);

[Severity: High]

Is the label mapping still leaked when the eswitch moves from legacy to
switchdev?

mlx5_tc_ct_match_add() took the reference on tc->ct->labels_mapping,
because the NIC flow was added in legacy mode. get_ct_priv() chooses the
ct_priv from the eswitch mode at the time it is called, not the mode at
add time:

get_ct_priv() {
	if (is_mdev_switchdev_mode(priv->mdev)) {
		uplink_rpriv = mlx5_eswitch_get_uplink_priv(esw, REP_ETH);
		uplink_priv = &uplink_rpriv->uplink_priv;

		return uplink_priv->ct_priv;
	}

	return tc->ct;
}

On a legacy to switchdev change, the NIC flows appear to be torn down
after the mode has already flipped:

mlx5_devlink_eswitch_mode_set()
  mlx5_eswitch_disable_locked()          <- NIC flows left alone
  esw_offloads_start()
    esw_mode_change(esw, MLX5_ESWITCH_OFFLOADS)  <- esw->mode = OFFLOADS
    mlx5_eswitch_enable_locked()
      esw_offloads_enable()
        ...
          mlx5e_vport_rep_load()
            rep->rep_data[REP_ETH].priv = rpriv;  <- freshly kvzalloc'd
            mlx5e_vport_uplink_rep_load()
              mlx5e_netdev_change_profile()
                mlx5e_detach_netdev()
                  mlx5e_cleanup_nic_rx()
                    mlx5e_tc_nic_cleanup()
                      rhashtable_free_and_destroy()
                        _mlx5e_tc_del_flow()
                          mlx5e_tc_del_nic_flow()

At that point is_mdev_switchdev_mode() returns true. uplink_priv->ct_priv
in the zeroed rpriv is still NULL, since it is only set later in
mlx5e_tc_esw_init(). mlx5_tc_ct_match_del() then returns early on !priv,
and mapping_remove() is never called.

Next, mlx5e_tc_nic_cleanup() calls mlx5_tc_ct_clean(tc->ct). Calling
mapping_destroy() on labels_mapping does not free live mapping items, so
each item and its stored label data would leak. labels_mapping is created
with mapping_create_for_id(..., MAPPING_TYPE_LABELS, ..., true), so the
ctx can be shared with other ports that have the same system image GUID.
The stale id could therefore stay in the shared ctx.

The FDB path this patch copies does not hit the problem when going from
switchdev to legacy. There, mlx5_eswitch_disable_locked() unloads the reps
while esw->mode is still OFFLOADS, before esw_offloads_stop() changes it.

Could this use the ct_priv that was used at add time? Two options would be
tc->ct directly for NIC flows, or a ct_priv stored in the flow attr.

>  	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);

This is a pre-existing issue, not one introduced by this patch. The
mlx5_tc_ct_delete_flow() call just below does the same mode-dependent
lookup. On this teardown path it would also get a NULL priv for NIC flows
that have a CT action.

>  
>  	mlx5e_tc_free_parse_attr(attr);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213054248.926697-1-fuwh1120%40163.com
