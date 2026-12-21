Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885550;
	b=KGTXTCNfxLUytT7wM0nM+UmfO5LsRLQaGh33bI+eQRag+tmRvSp5R9v1EnETXOxibBqn
	 BJkDTlzPe6adcMQRiOoj+pRzTVVryezCmDI/HcAKkI4LWB1ANc0DTnoFl3Q6vq+N0cMrw
	 VED4OgMsQ08ycEaJWSWmQK7eQ3xG8wlM27mlPe7XjEZlDrawPTC8Cwa6NZTuT+C5bh+8J
	 ef5P+7YoCJAUwH2HhlKhHBELq6DVA+hUb4niRxe6SjEDfCp8lRzb6HX4jsd/NAwtZodKJ
	 RO1LL9ZRd5Wmpk+yOs2tEAcyPYCYLmIjq9O09Ji12vmKhau2fZmbyuP5550AkjjBZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885550;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xTEIHSMNK0aSG758Lylo4L/59km84kArA5LsTUWq0SA=;
	b=WaALXOOSUAh6w0ZpDg2Xa1FOnCTX3RFMCykmU00kXgSOg6atNtD2SHNCWvVG9T247RcK
	 HQ90Ng7huRYTy/mAmDDd/J3YT8M8K1n8SlLG73Tx9jh7R0juRz7A/JZE78qVULC2spWFQ
	 PFxjj7sBKu/96lZOsim8EyhkDrWHiSvGzJV4FWZvBKZQfdJlP0t7n2l6ZX+HuY39SMcBV
	 UKP5Gev9VfOTTc+AH2Wv6Rj//QpwJs3ZQKvq3eCG2A46WNyWEiw2SB0FmXkkC4t7w3cAb
	 DnDVVMO99B5WsZMmH3e++Hq0Ob7+VA8t4ddyVUou/y1AevDOg8CbHu6wHAqPo2AhqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oD22fOVJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAC3606A338;
	Mon, 21 Dec 2026 20:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oD22fOVJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0ACF1F000D9;
	Mon, 21 Dec 2026 20:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885549;
	bh=xTEIHSMNK0aSG758Lylo4L/59km84kArA5LsTUWq0SA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oD22fOVJqol9ZjNI387DpHKNdr6w6g13943I/mpL4dmDUVhiz3K+WMWrYG2jDCCiE
	 C1+7BjqdimTIsqmsqTDRjSHL2nGIBGLNyg91JbX9NJvb2iCZfQ7TFJ9aLOFvbeN5i/
	 W3FnWowgvLL1csw0jp8SQuCQKPE4NxWVwCWxvL1ceLfb2ypmWoJm5OwFTxC6u6NmO5
	 OzdDpcX8GATOXswlHALwzmeJ/Zua8IWBT+EwHDAu5TpJa3sZBusemoqZppP5dtbeOy
	 FG46C/XOt/3jXQWMrdgXD+bBqt0KeHySVr1B/V9q6Kn/Oy/1Gfa4RTFViFvZMa6rLF
	 mxztN8jf0IkQg==
Subject: Re: [PATCH net-next v3 07/15] xsk: Receive with explicit chunk return
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, donald.hunter@gmail.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, corbet@lwn.net,
 saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, alexanderduyck@fb.com, daniel@iogearbox.net,
 razor@blackwall.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 ast@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stuclar@meta.com, ripatel@wii.dev, horms@kernel.org,
 sdf@fomichev.me, almasrymina@google.com, dtatulea@nvidia.com,
 skhan@linuxfoundation.org, rdunlap@infradead.org, kernel-team@meta.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mike.marciniszyn@gmail.com, dw@davidwei.uk, cuitao@kylinos.cn,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 20:39:06 +0000
Message-ID: <179788554652.3133.4550513923982764833@kernel.org>
In-Reply-To: <20261218133846.1145413-8-bjorn@kernel.org>
References: <20261218133846.1145413-8-bjorn@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] xsk: holding RTNL across synchronize_net() in xsk_mp_release()
- [Medium] net: missing release barrier publishing rxq->napi in
  netif_queue_set_napi()
- [Low] The patch adds a lockless RCU reader of netdev_rx_queue.napi in
  xsk_mp_wakeup().

--

xsk: Receive with explicit chunk return

This patch lets UMEM registration accept XDP_UMEM_EXPLICIT_RETURN for
aligned, page-sized chunks with no headroom. Binding a socket with such
a UMEM installs the memory provider on the queue. Only the first socket
with an RX ring receives, and wakeups schedule the queue NAPI through
rxq->napi without the instance lock.

> diff --git a/include/net/netdev_rx_queue.h b/include/net/netdev_rx_queue.h
> index 9415a94d333dd..c5cc9d10f0c2d 100644
> --- a/include/net/netdev_rx_queue.h
> +++ b/include/net/netdev_rx_queue.h
> @@ -28,6 +28,11 @@ struct netdev_rx_queue {
>  #ifdef CONFIG_XDP_SOCKETS
>  	struct xsk_buff_pool            *pool;
>  #endif
> +	/* Readers without the instance lock, such as AF_XDP wakeups, use
> +	 * READ_ONCE() under RCU. Drivers clear it before netif_napi_del(),
> +	 * and wait for a grace period before they free the NAPI, as they
> +	 * already must for napi_by_id(), so the NAPI stays valid for them.
> +	 */

[Severity: Low]
Does every driver with queue_mgmt_ops follow this rule? The commit
message says the same thing:

  "Drivers clear it before netif_napi_del() and free the NAPI only after
  a grace period, as napi_by_id() already needs."

In queue reset modes 2 and 3, netdevsim seems to do it the other way
around:

drivers/net/netdevsim/netdev.c:nsim_queue_start() {
    ...
	if (ns->rq_reset_mode == 2) {
		netif_napi_del_locked(&ns->rq[idx]->napi);
		netif_napi_add_config_locked(dev, &qmem->rq->napi, nsim_poll,
					     idx);
	} else if (ns->rq_reset_mode == 3) {
		netif_napi_add_config_locked(dev, &qmem->rq->napi, nsim_poll,
					     idx);
		netif_napi_del_locked(&ns->rq[idx]->napi);
	}

	ns->rq[idx] = qmem->rq;
	netif_queue_set_napi(dev, idx, NETDEV_QUEUE_TYPE_RX, &ns->rq[idx]->napi);
    ...
}

nsim_queue_stop() never clears rxq->napi. That means the old NAPI is
deleted while rxq->napi still points at it. The grace period inside
netif_napi_del_locked() then ends before the pointer is replaced.

After that, nsim_queue_mem_free()->nsim_queue_free() frees the old rq,
including its embedded NAPI, with no further grace period. A lockless
reader such as xsk_mp_wakeup() could load rxq->napi between the delete
and netif_queue_set_napi(). Its napi_schedule() would then run on freed
memory.

This doesn't look reachable today. xsk_mp_bind() requires
NETDEV_XDP_ACT_REDIRECT, and netdevsim only advertises
NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_HW_OFFLOAD. The drivers that can
bind the provider (bnxt, gve, mlx5, fbnic) appear to follow the rule.

Could the comment and the commit message say which drivers the rule
covers? Alternatively, netdevsim could clear rxq->napi in
nsim_queue_stop() before the old NAPI is deleted and freed.

>  	struct napi_struct		*napi;
>  	struct netdev_queue_config	qcfg;
>  	struct pp_memory_provider_params mp_params;

[ ... ]

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -1645,6 +1660,29 @@ static void xsk_delete_from_maps(struct xdp_sock *xs)
>  	}
>  }
>  
> +/* The pool, and with it the provider, may outlive the socket, see
> + * xp_put_pool()
> + */
> +static void xsk_mp_release(struct xdp_sock *xs)
> +{
> +	struct xsk_buff_pool *pool = READ_ONCE(xs->pool);
> +	struct net_device *dev;
> +
> +	/* Only a socket with an RX ring may be the receiver */
> +	if (!xs->rx || !pool || !READ_ONCE(pool->mp))
> +		return;
> +
> +	rtnl_lock();
> +	dev = pool->netdev;
> +	if (dev) {
> +		netdev_lock_ops(dev);
> +		if (pool->mp)
> +			xsk_mp_del_sock(pool->mp, xs);
> +		netdev_unlock_ops(dev);
> +	}
> +	rtnl_unlock();
> +}
> +
>  static int xsk_release(struct socket *sock)
>  {
>  	struct sock *sk = sock->sk;

[Severity: Medium]
Is WRITE_ONCE() enough here, now that rxq->napi has a lockless reader
that dereferences it?

xsk_mp_wakeup() loads rxq->napi with READ_ONCE() under
rcu_read_lock() and passes it straight to napi_schedule(). That reads
and updates napi->state and links napi->poll_list into the per-CPU
poll list.

The comment added to struct netdev_rx_queue says when the NAPI may be
freed. It does not say what orders the NAPI's initialization before
the pointer becomes visible. WRITE_ONCE() only keeps the compiler from
tearing the store; it does not order earlier stores before it.

netif_napi_add_weight_locked() sets NAPI_STATE_SCHED,
NAPI_STATE_NPSVC and NAPI_STATE_DISABLED with plain set_bit(). The
release in list_add_rcu() inside netif_napi_dev_list_add() orders
those stores before the dev->napi_list update. It does not order them
before a later store to rxq->napi.

Drivers then publish the NAPI with netif_queue_set_napi(), some of
them before napi_enable(), as bnxt_init_one_rx_ring() does. On arm64,
powerpc or riscv a waker could see the new pointer while napi->state
still reads stale, which is zero for a freshly allocated NAPI.
napi_schedule_prep() would then succeed and queue a NAPI that is not
set up yet.

A similar question applies to driver state set just before the
publish. One example is MLX5E_RQ_STATE_ENABLED, set in
mlx5e_activate_rq() just before mlx5e_activate_channel() calls
netif_queue_set_napi(). If a wakeup schedules the NAPI before that bit
is visible, can the refill it asked for be lost?

The window is narrow and needs CAP_NET_ADMIN to set up. Still, this
patch is what turns the pointer into a lockless publication.

Would smp_store_release() in netif_queue_set_napi() be enough here,
pairing with the address dependency after the READ_ONCE() in
xsk_mp_wakeup()? Alternatively, rxq->napi could become __rcu, using
rcu_assign_pointer() and rcu_dereference(), though that touches every
reader of the field. Either way, could the comment in struct
netdev_rx_queue state the ordering rule too?

[Severity: Medium]
Does this need to wait out the grace period with RTNL and the instance
lock held?

xsk_mp_release() takes rtnl_lock() and netdev_lock_ops(dev) and then
calls xsk_mp_del_sock(). That function clears mp->xs and calls
synchronize_net(). With RTNL held, synchronize_net() takes the
expedited path:

net/core/dev.c:synchronize_net() {
	might_sleep();
	if (from_cleanup_net() || rtnl_is_locked())
		synchronize_rcu_expedited();
	else
		synchronize_rcu();
}

So every close of a receiving socket on an explicit-return UMEM sends
expedited grace period IPIs to all CPUs. Meanwhile every other RTNL
user on the host, and every ops-locked operation on this device, waits.

Right after the locks are dropped, xsk_release() calls
xsk_unbind_dev(), which calls synchronize_net() again. Each close
therefore pays for two grace periods back to back.

An application with one socket per queue pays this once per queue on
exit, serialized on RTNL. With 64 or 128 queues the stall adds up.
Before this patch, xsk_release() never took RTNL and waited for a
single normal grace period.

Once mp->xs is NULL, mp->rx_taken stays set, so xsk_mp_add_sock() can
never install another receiver. Could xsk_mp_del_sock() only clear
mp->xs under the locks? The wait could then be left to the
synchronize_net() in xsk_unbind_dev(), which runs after that store and
before xskq_destroy(xs->rx).

Two cases would still need checking. A socket that the netdev notifier
already unbound may skip that grace period. And mp->owed = 0 belongs
to the queue owner. Is mp->owed read at all once mp->xs is NULL?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218133846.1145413-1-bjorn%40kernel.org
