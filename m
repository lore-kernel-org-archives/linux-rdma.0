Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833554;
	b=QiKHTOxxTMccSst3hXOP8lhRa5n0E4g4HKf2GM4SOsd1v2hR1i9RDDcm7Dko/Fnweb7B
	 ATHyWfQ5umWf0rSdYPRx5ila3P8leyXkl+4CeHMngFtTNtQKZ59k17brs0RM05EwHKAYi
	 jLDfAT5HvaRLvBLr4nHSa+UZ4/8VZC9d2ngnaIkt2Kl7gktWCmU6aFaELirIocme7Eae0
	 vnpwrloXxwUTIX9ymfxt1uu2e+jVhRb8XR6RZcxzAoX09ZdNaAIYYXeumRgE/JCvw1Q9f
	 2PC3QtSuaaG9ImWW7MAjaTJ00O8ADxknMIlzEWBdPa63KSA9IfBtQBqKjQ8G2xG8+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833554;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DvmXDU+MyuG8mGCe7ldziGNn7jjzYvBnfh73sFEfxYM=;
	b=2E/LzTA00MYBzzYsjMn9kDeicDwribgYow2mkfj5lSYBqiMUcBJCvq0tNPJJ/OnfUVNa
	 2Hnoo0M4hBwuu+VMeCu/B/8DM4O+w3gNjp6EcY3iRWcnyWZ14tretvtvjywHcRxA/3qn4
	 XjbtWmS/pR73LombBOG6AC1aRtVNtuHsR7ClzYss338TzP3MxEDpAKnEgvzWSXLIdj6iJ
	 slVEyXqQFewGCIwyAnvudICnqDSkz25zWUOoEU32jwuSKXM8rRxYbEZkqbTABczqZRepv
	 bhnfkMblLwu1WJwpwr+z4adNxpuv8VCSYpeDzBPUjCdzJagousM/ogmCeUTssD1fBlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4uqIUfM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6F0606A338;
	Mon, 21 Dec 2026 06:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N4uqIUfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E251F000D9;
	Mon, 21 Dec 2026 06:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797833554;
	bh=DvmXDU+MyuG8mGCe7ldziGNn7jjzYvBnfh73sFEfxYM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N4uqIUfMgValYt42APXgMh/rFjsXDCt/WymilK7EpqKK99dq2GM842lURZ+bYQy1n
	 l/SpYRvsMvv+GyWhRjAlS5Q64E4XYiELRdXq+wNtkdP07jEMVj2/6zSf4tRM3LX4oK
	 2WojrmvP9h9lYqIMpXIdb6vNojiEOPkUoLXkWMO8vIz4fYLWPtam65pyEYtkVUVfqK
	 RJ9ENAAsZlpDrPsyXwKRGZfxofPIKSqE6BM7YxybJAjHNT7sfQPPoCQZAEuC4Sw11C
	 H1Fvxa16CXF1RG3YmZlQYtbnZYprsVOChjW5jga3N2Lx5RLzkyX+l2a/nmoBkBU6c8
	 Q/fzg2rktDG/Q==
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, ast@kernel.org, borisp@nvidia.com, bpf@vger.kernel.org,
 daniel@iogearbox.net, dtatulea@nvidia.com, gal@nvidia.com, hawk@kernel.org,
 john.fastabend@gmail.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, nils.juenemann@gmail.com, noren@nvidia.com,
 saeedm@mellanox.com, saeedm@nvidia.com, sdf@fomichev.me, tariqt@mellanox.com,
 witu@nvidia.com
Date: Mon, 21 Dec 2026 06:12:32 +0000
Message-ID: <179783355229.3147.13616353799571041506@kernel.org>
In-Reply-To: <20261218060934.2262413-1-tariqt@nvidia.com>
References: <20261218060934.2262413-1-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [High] The new re-check in the preactivate hook opens a window in which
  the resync paths see the smaller, not-yet-committed channel array.
- [Medium] mlx5e_ktls_rx_check_channels() (en_ethtool.c:503-514) refuses
  any reduction of the channel count while even one kTLS RX offload…
- [Low] The commit message understates what this fix closes.
- [Low] num_rx_ctx is stored in priv->tls, but the kTLS RX contexts it
  counts can outlive priv->tls.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the kTLS RX
  resync paths can use freed channels after any channel switch.

--

net/mlx5e: kTLS, Prevent RX offload from using removed channels

With this patch, mlx5e_ktls_add_rx() refuses the offload when the
socket's RX queue is beyond the current channel count. It also looks up
the channel under RCU after checking MLX5E_STATE_CHANNELS_ACTIVE.

The patch adds a device-wide count of active kTLS RX contexts. While any
context exists, ethtool -L cannot reduce the number of channels, and
this is checked again in the preactivate hook of the channel switch.

Closes: https://lore.kernel.org/netdev/20260627210635.89769-1-nils.juenemann@gmail.com/

> - The RX queue of a socket is the one of its last packet. After
>   "ethtool -L" removes channels, a socket whose last packet came from
>   one of them still reports it, and turning on kTLS RX offload for it
>   dereferences a channel that no longer exists.

[ ... ]

> The NULL dereference was reproduced on ConnectX-7 by reducing the
> channels between the TCP connection setup and the kTLS RX setsockopt,
> and this patch was verified to fix it.

[Severity: Low]
Is this description complete? mlx5e_open_channels() allocates
priv->channels.c with exactly chs->num entries:

    chs->c = kzalloc_objs(struct mlx5e_channel *, chs->num);

So an rxq at or beyond chs->num reads past the end of the array instead
of finding a NULL entry. post_rx_param_wqes() then takes sq->lock and
posts WQEs through that pointer.

The early rxq check in mlx5e_ktls_add_rx() also guards
priv->channel_stats[rxq] and mlx5e_rx_res_tls_tir_create(). The message
doesn't mention either of these.

There is also another trigger. sk_rx_queue_get() returns the queue of
whichever device last delivered a packet. get_netdev_for_sock() in
net/tls/tls_device.c picks the offload device from the egress path:

    dst = __sk_dst_get(sk);
    dev = dst ? dst_dev_rcu(dst) : NULL;
    if (likely(dev)) {
        lowest_dev = netdev_sk_get_lowest_dev(dev, sk);

With asymmetric routing, or LAG slaves that have different queue counts,
an out-of-range rxq could reach mlx5e_ktls_add_rx() without any channel
being removed. Any process that can call setsockopt(SOL_TLS, TLS_RX)
could trigger this.

The code change covers these cases. Could the commit message describe
the out-of-bounds read and these other triggers, so that stable and
security triage can assess the fix correctly?

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h
> index 07a04a142a2ea..2847044bcdc1f 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h

[ ... ]

> @@ -94,6 +95,11 @@ struct mlx5e_tls {
>  int mlx5e_ktls_init(struct mlx5e_priv *priv);
>  void mlx5e_ktls_cleanup(struct mlx5e_priv *priv);
>  
> +static inline bool mlx5e_ktls_rx_has_ctx(struct mlx5e_priv *priv)
> +{
> +	return priv->tls && atomic_read(&priv->tls->num_rx_ctx);
> +}
> +

[Severity: Medium]
This is a single device-wide counter. While it is non-zero,
mlx5e_ktls_rx_check_channels() refuses any channel reduction, whatever
queue the contexts use. Is that intended?

mlx5e_ktls_add_rx() increments the counter for every offloaded socket.
That path is reached from setsockopt(SOL_TLS, TLS_RX) with no capability
check once NETIF_F_HW_TLS_RX is enabled. On a server doing kTLS RX
offload, remote clients create contexts just by connecting.

Turning off tls-hw-rx-offload doesn't remove existing contexts either.
tls_dev_event() only tears them down on NETDEV_DOWN.

So one idle offloaded TLS socket held by an unprivileged user, or normal
server traffic, can block ethtool -L reductions indefinitely. The admin
is then left with downing the interface or killing connections.

The HTB and MQPRIO checks cited as precedent cover admin-configured
states. Would a per-queue check be more suitable here, refusing only
when some context has rxq >= new_count? The core already checks per
queue for AF_XDP pools, memory providers and RSS contexts.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
> index bca45679e2016..a4ef4143bd8c7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
> @@ -630,6 +630,21 @@ static int mlx5e_ktls_sk_get_rxq(struct sock *sk)
>  	return rxq;
>  }
>  
> +/* Call under rcu_read_lock(): the channels are replaced or freed only
> + * after MLX5E_STATE_CHANNELS_ACTIVE is cleared and RCU is synchronized.
> + */
> +static struct mlx5e_channel *mlx5e_ktls_rx_get_channel(struct mlx5e_priv *priv,
> +						       u32 rxq)
> +{
> +	if (!test_bit(MLX5E_STATE_CHANNELS_ACTIVE, &priv->state))
> +		return NULL;
> +
> +	if (unlikely(rxq >= priv->channels.num))
> +		return NULL;
> +
> +	return priv->channels.c[rxq];
> +}

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. The
resync paths have the same hazard but don't use this helper. Can they
use freed channels after a channel switch?

resync_handle_work() runs on rx_wq with no RCU, no CHANNELS_ACTIVE
check and no bound check:

    c = resync->priv->channels.c[priv_rx->rxq];
    sq = c->async_icosq;

    if (resync_post_get_progress_params(sq, priv_rx)) {

resync_post_get_progress_params() then does a sleeping allocation and
dma_map_single() before it takes the lock:

    buf = kzalloc_obj(*buf);
    ...
    spin_lock_bh(&sq->lock);

Meanwhile, this patch still allows several channel changes: an MTU
change, a ring resize, XDP attach, and ethtool -L growth. These go
through mlx5e_safe_switch_params() -> mlx5e_close_channels(old_chs).
That frees each channel, including its async ICOSQ, and then kfree()s
chs->c. Nothing on that path flushes rx_wq or waits for the resync
worker.

mlx5e_ktls_rx_resync() does run under rcu_read_lock() taken in
tls_device_resync_rx(). It never checks CHANNELS_ACTIVE, though, so it
can start after the synchronize_net() in
mlx5e_deactivate_priv_channels() and still read the old channel:

    c = priv->channels.c[priv_rx->rxq];

    resync_handle_seq_match(priv_rx, c);

resync_handle_seq_match() then takes ktls_resync->lock and links priv_rx
into that channel's list.

Should resync_handle_work() and mlx5e_ktls_rx_resync() follow the same
RCU, CHANNELS_ACTIVE and bound protocol? The worker would also need to
be flushed or synchronized before the old channels are freed.

[ ... ]

> @@ -732,6 +771,7 @@ void mlx5e_ktls_del_rx(struct net_device *netdev, struct tls_context *tls_ctx)
>  		mlx5e_ktls_priv_rx_put(priv_rx);
>  
>  	atomic64_inc(&priv_rx->sw_stats->rx_tls_del);
> +	atomic_dec(&priv->tls->num_rx_ctx);

[Severity: Low]
Can this decrement hit a different priv->tls from the one that
mlx5e_ktls_add_rx() incremented?

Switching the eswitch to switchdev goes through
mlx5e_vport_uplink_rep_load() -> mlx5e_netdev_change_profile(). That
keeps the netdev registered and does:

    mlx5e_detach_netdev(priv);
    priv->profile->cleanup(priv);
    mlx5e_priv_cleanup(priv);

mlx5e_detach_netdev() -> mlx5e_nic_disable() -> mlx5e_close() sends no
NETDEV_DOWN. So tls_device_down() doesn't run and the kTLS RX contexts
survive. profile->cleanup() -> mlx5e_ktls_cleanup() then frees
priv->tls:

    kfree(priv->tls);
    priv->tls = NULL;

Switching back to legacy allocates a fresh priv->tls with
num_rx_ctx == 0. When a surviving socket closes, mlx5e_ktls_del_rx()
drives num_rx_ctx negative.

mlx5e_ktls_rx_has_ctx() treats any non-zero value as true. From then on,
every channel reduction fails with -EBUSY until the driver is reloaded.

This del_rx path already has pre-existing problems in this scenario:
- sw_stats points into the freed priv->tls.
- The dek is destroyed in the wrong pool.
- priv->tls is NULL while in switchdev mode.

The new counter still adds a lasting imbalance, because it isn't tied to
the lifetime of the contexts it counts.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c b/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
> index 1f534051cdfe4..51c8a3f5d23e6 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c

[ ... ]

> @@ -499,6 +500,36 @@ static void mlx5e_get_channels(struct net_device *dev,
>  	mlx5e_ethtool_get_channels(priv, ch);
>  }
>  
> +/* kTLS RX offload contexts keep using the channel of their queue. */
> +static int mlx5e_ktls_rx_check_channels(struct mlx5e_priv *priv,
> +					unsigned int old_count,
> +					unsigned int new_count)
> +{
> +	if (new_count >= old_count || !mlx5e_ktls_rx_has_ctx(priv))
> +		return 0;

[Severity: High]
This rule is only enforced on the ethtool set_channels path. Can the
channel count still shrink under active kTLS RX contexts through
mlx5e_attach_netdev()?

mlx5e_attach_netdev() recomputes max_nch and silently lowers
num_channels. Only MQPRIO gets special handling:

    /* max number of channels may have changed */
    max_nch = mlx5e_calc_max_nch(priv->mdev, priv->netdev, profile);
    ...
    if (priv->channels.params.num_channels > max_nch) {
        ...
        priv->channels.params.num_channels = max_nch;

On suspend/resume, devlink reload or FW recovery, the path is
_mlx5e_suspend() -> mlx5e_detach_netdev() -> mlx5e_nic_disable(). This
closes the channels with mlx5e_close() rather than dev_close(), so no
NETDEV_DOWN is sent. tls_device_down() doesn't run, and the kTLS RX
contexts stay bound to the netdev with their old rxq.

priv->tls and num_rx_ctx also survive, because mlx5e_ktls_cleanup() only
runs from profile->cleanup.

_mlx5e_resume() -> mlx5e_attach_netdev() can then open fewer channels.
mlx5e_ktls_rx_resync() and resync_handle_work() still index with the
stored rxq and no bound check:

    c = priv->channels.c[priv_rx->rxq];

mlx5e_ktls_rx_resync() is reached from the TLS strparser via
tls_device_rx_resync_new_rec() -> tls_device_resync_rx() whenever an
async resync request is pending. Wouldn't that read past the end of
chs->c, then take spinlocks and call list_add_tail() through the pointer
it got?

The commit message says this patch handles "Removing channels while
kTLS RX offload contexts are active leaves their stored queue beyond the
channels, for the resync paths". This path seems to leave that case
reachable.

> +
> +	netdev_err(priv->netdev, "%s: kTLS RX offloaded connections exist, cannot reduce the number of channels\n",
> +		   __func__);
> +	return -EBUSY;
> +}
> +
> +static int mlx5e_set_channels_preactivate(struct mlx5e_priv *priv,
> +					  void *context)
> +{
> +	u16 old_count = *(u16 *)context;
> +	int err;
> +
> +	/* The old channels are deactivated and synchronized with RCU, so no
> +	 * kTLS RX offload context that uses them is being added.
> +	 */
> +	err = mlx5e_ktls_rx_check_channels(priv, old_count,
> +					   priv->channels.params.num_channels);
> +	if (err)
> +		return err;

[Severity: High]
Does rejecting the change at this point open a window in which the
resync paths see the smaller, uncommitted channel array?

mlx5e_ktls_add_rx() doesn't take state_lock. So while
mlx5e_open_channels(new_chs) runs, a context can be added on a high
queue (rxq >= new count). mlx5e_switch_priv_channels() then does:

    mlx5e_deactivate_priv_channels(priv);

    priv->channels = *new_chs;
    ...
    err = preactivate(priv, context);
    if (err) {
        priv->channels = *old_chs;
        goto out;
    }

Between the assignment and the rollback, priv->channels describes
new_chs. On the error return, mlx5e_safe_switch_params() calls
mlx5e_close_channels(new_chs) at err_close. There is no RCU sync and no
rx_wq flush.

resync_handle_work() and mlx5e_ktls_rx_resync() index
priv->channels.c[priv_rx->rxq] without checking CHANNELS_ACTIVE or the
bound. During this window, could either of these happen?

- With rxq >= new_chs->num, they read new_chs->c[rxq] past the end of
  the array.
- With rxq < new_chs->num, they pick up a new channel that err_close
  frees right away. resync_handle_work() may still be sleeping in
  kzalloc_obj() before it takes sq->lock.

The netdev_err() in the hook and the sleeping allocation in
resync_post_get_progress_params() both widen this window.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218060934.2262413-1-tariqt%40nvidia.com
