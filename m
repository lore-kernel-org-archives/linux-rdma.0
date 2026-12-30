Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638664;
	b=J+k2Y+QAJSC0FqWTMkiwIwXiFZ1LfbeCyIwAqos+CgGom3nOmqdTtiypGbGfHxuPOxYg
	 wjwZsDRqPZfjKA1eYVlN+yrbirn3bXjhKqxIMqfWLrxB7hXDLBsGLdFzfzmOuTlUADZwc
	 CG7aRfHNB9ixwZe9yq0kawPOvCC00mxE3y7xWoNCuLw3YGakXBqf6UGcrDh52XuB8Sd9h
	 tU0wDqcXaHgnPqoWvp9VPstAYzxq82qcBADworedE6qtrTR1T7/FZ3ETi9kSGMkOF9Hv6
	 Noyg9wZJOHaOwiu6wu+thipEMy1jn+aucrpXBy5kk+MnRPEprtZc/tFPEQqGZnfrh8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638664;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Va27DTbdxDSkZRauqUHoftc4AlYvCc7NGc+DAAG9NQo=;
	b=p4l/eHSKPObPzPgKVp022StO9kBp+mnrwRSszx+LjFX2XJ9I7dwV/J2wV72Bmcb/rQKn
	 V2LXQ4kWQpTiZqarlNZKVL7csNopeJ8gDfsLxnKCHeNYUGTs+Q00VPFyAfsM+W+l+JVkT
	 o68QZDJSksmVtXR4MrkTWJcBMe72MQHG21kcjGoDRnCNeW/sT+C9IfJIwE/oWuz0ZTj2c
	 qODLmNFLA6fKZdyJhQKfDFTobJt7ILYvXCpqHD8jF5xyWDgaLr9ZTSzGs7fqatsqziFqV
	 j0RMECy2Mjf9UQctiWsU4qZCMS1hZ/5S2j71TMuD73Bb7UE5PxyilpnmMsjfwinDUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVvRUtXo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79546606A31F;
	Wed, 30 Dec 2026 13:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVvRUtXo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C561F000D9;
	Wed, 30 Dec 2026 13:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638664;
	bh=Va27DTbdxDSkZRauqUHoftc4AlYvCc7NGc+DAAG9NQo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nVvRUtXo2m3yioxG+7bxjm2rSPE9runiJahb1NTGzSXETq3U6X3L/kfRCKiNC82lz
	 1Nh9MtZi3hgdbUMz6EQBMkhJXKzwy5jodTZl00GQZ7FQvkdB/uoDkJzBH8Kw8narMp
	 r6CMybAhWF4GW8jyfPNtEFFgEd2HSRB/GxR2DJUA6H3RSAIwYMMa6D0/OUCEjxgALO
	 gwQNc6GK943Wgf1cAYk/3KdZib47impA2ZfVen2AeANQJC0TfOm9BAGwcJlgTSmiAN
	 LtheRWhPUEk14wrKypqRDEyMulVpUDZoTBF6vynz7mDKT1Z86Qb8EJlxmtMwKtwZ7R
	 i52UUDZOY4P5g==
Subject: Re: [PATCH net] net/mlx5e: Tie esw & accel blocking refs to a tc
 flow's lifetime
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cratiu@nvidia.com, dtatulea@nvidia.com, gal@nvidia.com,
 jianbol@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, parav@nvidia.com, roid@nvidia.com, saeedm@nvidia.com,
 shayd@nvidia.com
Date: Wed, 30 Dec 2026 13:51:02 +0000
Message-ID: <179863866294.2435140.1043033406133263439@kernel.org>
In-Reply-To: <20261228134858.1161490-1-tariqt@nvidia.com>
References: <20261228134858.1161490-1-tariqt@nvidia.com>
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

Critical: 0 (2) · High: 2 · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The eswitch user references that this patch ties to a TC flow's
  lifetime can still be discarded while the flow is offloaded.
- [High] The early release of exclusion references that this patch fixes
  for ordinary flows remains reachable through peer (duplicate) FDB…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but bulk
  cleanup can free TC flows that asynchronous workers still reference,…
- [Critical] This problem wasn't introduced by this patch, but TC flower
  callbacks can race with bulk cleanup on the same device and flow.
- [Medium] This problem wasn't introduced by this patch, but
  mlx5e_tc_nic_cleanup() destroys the mod_hdr table and…

--

net/mlx5e: Tie esw & accel blocking refs to a tc flow's lifetime

This commit moves acquisition of the eswitch user reference and the
accel-blocking reference into mlx5e_alloc_flow(), and their release into
mlx5e_tc_del_flow(), so that bulk cleanup drops them and normal deletion
holds them until the hardware resources are gone. It applies to non-peer
flows only, and also fixes a leak on the clean_flow path in
mlx5e_add_fdb_flow().

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 3635579717327..209b38d1139f2 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -2161,13 +2164,15 @@ static void mlx5e_tc_del_fdb_peers_flow(struct mlx5e_tc_flow *flow)
>  static void mlx5e_tc_del_flow(struct mlx5e_priv *priv,
>  			      struct mlx5e_tc_flow *flow)
>  {
> +	bool peer = flow_flag_test(flow, PEER);
> +
>  	if (mlx5e_is_eswitch_flow(flow)) {
>  		struct mlx5_devcom_comp_dev *devcom = flow->priv->mdev->priv.eswitch->devcom;
>  
> -		if (flow_flag_test(flow, PEER) ||
> +		if (peer ||
>  		    !mlx5_devcom_for_each_peer_begin(devcom)) {
>  			mlx5e_tc_del_fdb_flow(priv, flow);
> -			return;
> +			goto out;
>  		}

[Severity: Critical]
This is a pre-existing issue, and the commit message notes it as out of
scope, but can bulk cleanup free a flow that a FIB or neighbour worker still
references?

In en_tc.c, _mlx5e_tc_del_flow() ignores flow->refcnt and does not wait for
an RCU grace period:

	mlx5e_tc_del_flow(priv, flow);
	kfree(flow);

mlx5e_cleanup_rep_tx() in en_rep.c runs this over the whole table before the
sources of asynchronous references are stopped:

	mlx5e_tc_ht_cleanup(&rpriv->tc_ht);

	if (rpriv->rep->vport == MLX5_VPORT_UPLINK)
		mlx5e_cleanup_uplink_rep_tx(rpriv);

	mlx5e_rep_neigh_cleanup(rpriv);

The FIB notifier is unregistered only later, in mlx5e_tc_tun_cleanup(). The
netevent notifier and neigh_stats_work are stopped only in
mlx5e_rep_neigh_cleanup().

The earlier flush_workqueue(priv->wq) in mlx5e_detach_netdev() doesn't seem
to cover this. The notifiers can queue new work after it, and
neigh_stats_work runs on fc_stats->wq.

For example, if a FIB event is queued after that flush, while decap flows are
still in the uplink representor's tc_ht:

worker: mlx5e_tc_fib_event_work()
  mutex_lock(&esw->offloads.encap_tbl_lock)
  takes flow references

cleanup: _mlx5e_tc_del_flow()
  mlx5e_tc_del_flow() blocks on encap_tbl_lock

worker:
  mutex_unlock(&esw->offloads.encap_tbl_lock)

cleanup:
  finishes the teardown
  kfree(flow)

worker:
  mlx5e_put_flow_list()
    reads flow->tmp_list and decrements flow->refcnt in freed memory

The worker holds RTNL here, but profile cleanup runs without it.

Could the notifiers and workers be stopped before the flow table is
destroyed, or could bulk cleanup drop its own reference and wait for the
remaining holders?

>  
>  		mlx5e_tc_del_fdb_peers_flow(flow);
> @@ -2176,6 +2181,11 @@ static void mlx5e_tc_del_flow(struct mlx5e_priv *priv,
>  	} else {
>  		mlx5e_tc_del_nic_flow(priv, flow);
>  	}

[Severity: Medium]
This isn't a bug introduced by this patch, but are the mod_hdr table lock and
tc->hairpin_tbl_lock already destroyed when bulk cleanup gets here?

mlx5e_tc_nic_cleanup() in en_tc.c does:

	mlx5e_mod_hdr_tbl_destroy(&tc->mod_hdr);
	mutex_destroy(&tc->hairpin_tbl_lock);

	rhashtable_free_and_destroy(&tc->ht, _mlx5e_tc_del_flow, NULL);

If a NIC-mode device is suspended with a modify-header flow still offloaded,
the WARN_ON(!hash_empty(tbl->hlist)) in mlx5e_mod_hdr_tbl_destroy()
(en/mod_hdr.c) fires.

The deletion that follows then takes the destroyed lock:

mlx5e_tc_del_nic_flow()
  mlx5e_tc_detach_mod_hdr()
    mlx5e_mod_hdr_detach()
      refcount_dec_and_mutex_lock(&mh->refcnt, &tbl->lock)

A remaining hairpin flow does the same with hairpin_tbl_lock in
mlx5e_hairpin_put(). With CONFIG_DEBUG_MUTEXES this gives a further warning.

Should both destroy calls move after rhashtable_free_and_destroy()?

> +out:
> +	if (!peer) {
> +		mlx5e_tc_unblock_accel_offload(flow);
> +		mlx5_esw_put(flow->priv->mdev);
> +	}
>  }

[Severity: High]
Can these references still be released while a peer flow's hardware resources
exist?

Peer flows take no reservation in mlx5e_alloc_flow(), so they depend on the
origin flow's references. mlx5e_tc_del_fdb_peer_flow() in en_tc.c unlinks the
peer unconditionally, but destroys it only on the last put:

	if (refcount_dec_and_test(&peer_flow->refcnt)) {
		mlx5e_tc_del_fdb_flow(peer_flow->priv, peer_flow);
		kfree(peer_flow);
	}

mlx5e_take_tmp_flow() in en/tc_tun_encap.c takes references on every flow
attached to an encap or route entry, including peer flows.

If a neigh-update, neigh-stats or FIB worker holds such a reference when the
origin is deleted, for example with an encap flow under LAG:

mlx5e_tc_del_flow(origin)
  mlx5e_tc_del_fdb_peers_flow()
    peer unlinked, refcnt 2 -> 1, rules stay in hardware
  mlx5e_tc_del_fdb_flow(origin)
  mlx5e_tc_unblock_accel_offload(origin)
  mlx5_esw_put()

user_count and num_block_accel can then reach 0 with the peer's rules and
encap attachment still installed, so mlx5_esw_try_lock() can succeed.

These workers hold RTNL until they drop the peer reference, so the window is
bounded. It still looks like the early release that the commit message
describes for ordinary flows.

Would it work for each peer flow to pin its origin, or to hold its own
reservation until the peer is finally destroyed?

[ ... ]

> @@ -4516,11 +4527,22 @@ mlx5e_alloc_flow(struct mlx5e_priv *priv, int attr_size,
>  	init_completion(&flow->init_done);
>  	init_completion(&flow->del_hw_done);
>  
> +	parse_attr->filter_dev = filter_dev;
> +	/* Non-peer flows own the reservations until final destruction. */
> +	if (!flow_flag_test(flow, PEER)) {
> +		err = mlx5e_tc_block_accel_offload(flow, filter_dev);
> +		if (err)
> +			goto err_free_attr;
> +		mlx5_esw_get(priv->mdev);
> +	}

[Severity: High]
Does the flow really own the eswitch user reference until final destruction?

The counter is still reset unconditionally in two places, both of which
predate this patch:

esw/legacy.c:esw_create_legacy_table()
	atomic64_set(&esw->user_count, 0);

eswitch_offloads.c:esw_offloads_steering_init()
	atomic64_set(&esw->user_count, 0);

The legacy reset looks reachable with live flows. On an eswitch-manager PF in
legacy mode with no VFs, add a flower rule on the PF netdev so that
user_count is 1, then enable SR-IOV:

mlx5_device_enable_sriov()
  mlx5_eswitch_enable()
    mlx5_eswitch_enable_locked()
      esw_legacy_enable()
        esw_create_legacy_table()
          user_count = 0

Nothing on that path checks user_count, takes esw->mode_lock or removes the
flows.

A later switch to switchdev mode then passes this check in
mlx5_esw_try_lock() (eswitch.c) while the flow is still offloaded:

	if (esw->eswitch_operation_in_progress ||
	    atomic64_read(&esw->user_count) > 0) {

The imbalance also persists. A new flow raises the count to 1, and deleting
the older flow drops it back to 0 while the new one is live. The
atomic64_dec_if_positive() in mlx5_esw_put() hides this.

Could user_count be initialized once at eswitch init, with both resets
removed and a warning on underflow in mlx5_esw_put()?

> +
>  	*__flow = flow;
>  	*__parse_attr = parse_attr;
>  
>  	return 0;

[ ... ]

> @@ -4989,8 +5004,6 @@ int mlx5e_delete_flower(struct net_device *dev, struct mlx5e_priv *priv,
>  	trace_mlx5e_delete_flower(f);
>  	mlx5e_flow_put(priv, flow);
>  
> -	mlx5e_tc_unblock_accel_offload(dev, priv);
> -	mlx5_esw_put(priv->mdev);
>  	return 0;

[Severity: Critical]
This is a pre-existing issue, but can mlx5e_delete_flower() race with bulk
cleanup so that both sides tear down and free the same flow?

mlx5e_setup_tc_block_cb() in en_tc.c checks for the device once, and holds
nothing that keeps it attached:

	if (!priv->netdev || !netif_device_present(priv->netdev))
		return -EOPNOTSUPP;

The driver sets unlocked_driver_cb and cls_flower is
TCF_PROTO_OPS_DOIT_UNLOCKED, so the callback can run without RTNL.
mlx5e_nic_disable() in en_main.c detaches the netdev under RTNL, but doesn't
wait for callbacks that already passed the check.

If a TC delete runs concurrently with suspend:

CPU0
mlx5e_setup_tc_block_cb()
  netif_device_present() is true

CPU1
_mlx5e_suspend()
  mlx5e_detach_netdev()
    mlx5e_nic_disable()
      netif_device_detach()
    mlx5e_cleanup_nic_rx()
      mlx5e_tc_nic_cleanup()
        rhashtable_free_and_destroy()
          caches the next entry, then sleeps in the free callback

CPU0
mlx5e_delete_flower()
  sets DELETED and unlinks that next flow
  mlx5e_flow_put() tears it down and frees it

CPU1
  _mlx5e_tc_del_flow() on the cached entry

_mlx5e_tc_del_flow() checks neither DELETED nor the refcount, and
rhashtable_free_and_destroy() is documented as requiring that no writes
happen in parallel.

With this patch, the second teardown would also release num_block_accel and
user_count again. That either triggers the WARN_ON_ONCE() in
mlx5e_tc_unblock_accel_offload() or drops another flow's reservation.

A delete that has already unlinked its flow could also still be using
tc->chains while mlx5e_tc_nic_cleanup() destroys it.

Is there something that waits for in-flight callbacks after the detach and
before the TC tables are destroyed? If not, could that be added?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228134858.1161490-1-tariqt%40nvidia.com
