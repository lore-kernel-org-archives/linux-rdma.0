Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687738;
	b=TJYF+XbO4uwrsTCdiPuqmlwfvl0ME/yHpcOMtaqKQv013jdmglqvlTzxNuxtxogwkvnL
	 6aX3nOziYnBThYGcZRn0c/ZIFg06X4pxODjqENArlaIg5VrXo/YVGBKpRAAM6ztUOhCJW
	 JogFpqTA+etPbMP1UWwBIclINmtxVuVtYTu+w2bDzalHQ/CLNb6qpU4UrC+g8M/ghB4ev
	 EjGB415zGu+SkYYOWqritXLcMzyrw/UI8Sr7DHLOkrL+Zz5am4mbkceLr7xrVPZU+cqO2
	 fDP8x3xWXqOfTWEDGkhtnhYIFvo+LAqZNkQTOSGfslO7PvtzFiCvknKs7UrG6x3IuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NVFe9tKPrABAhi/ebUyGB235QASm0wU8Zs2X5R8h2wk=;
	b=kpBRbV2EjNy71Vx8BqHbK2T30N13BNzTF85mx7KdQ7k3ZafinS580Ga/7fVqCEqmqS6i
	 yjBi3Gl4fo7beV+qNysOODYb+TIRAG1v97gZFHfS2HLb6nzp8HMItsOYWtu7cSdhOPawL
	 dfquBnKSHAm4HJgOihDEw2KjCCU1hkQyGypgNcijzCnxpgsoAVFKPsCEX77/QYE8LoEKs
	 9Wqi4H7sjQigi5evAIbeSy8wHJbqJi7W3gMdMF3fliCJc5X5rrXsKuLq/t7ovj1NFASCI
	 hFuicOhIqyz8voBC+EbY7z9cR+H/SngW/lwVclhLOHQK8baqKrAPpVZzsEUXMhlAXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSaXhTWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE06606A33A;
	Sat, 19 Dec 2026 13:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSaXhTWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DC11F000DB;
	Sat, 19 Dec 2026 13:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687738;
	bh=NVFe9tKPrABAhi/ebUyGB235QASm0wU8Zs2X5R8h2wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fSaXhTWOOqioA+GJ2l6ulStY6unMW/LOh8LCii214KKC2g82OQDERrEip8wBF8IR2
	 ymt8KZOLqWz3xnWgXOkvEC3QnYLy3hcE+dSEBX5rmGph9eBkASkPj25ZCm9oh3puKC
	 pimmFFp5ckpC++sQ+3w2n3UJnwIhiRlMOC8R9wU1dyXMfZDfPH73mU/ZbA7AYABLSg
	 /ppcaXkib/SEKhiDBvYGyc5H7HkUMjsYZy5RCbSjV5t2ZUg5zNYG/cAEMXnDKdMDGW
	 aK47bBpjJV+fmM9622WqlQlcox5s6mq1c5lIt6oyJehrJVR9orVEzjwoAlSs06gG+r
	 asnlxtsdELdww==
Message-ID: <sashiko-outbox-279491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 05/15] xsk: Back a queue's page pools with
 UMEM chunks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-6-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
 <20261218133846.1145413-6-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 13:42:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xsk: xsk_mp_bind() leaves XDP_RING_NEED_WAKEUP set on error
- [Medium] xsk: unconditional synchronize_net() in xsk_mp_stop() stalls
  RTNL per queue
- [Medium] xsk: xsk_mp_take_fill() overfills page_pool cache to
  PP_ALLOC_CACHE_SIZE
- [Low] xsk: XDP_UMEM_EXPLICIT_RETURN leaves UAPI bit 3 gap for internal
  flag
--

commit c77df38436421abdda1512d45f6452758b5ab04d
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

xsk: Back a queue's page pools with UMEM chunks

This commit adds XDP_UMEM_EXPLICIT_RETURN and an AF_XDP page pool memory
provider so bound RX queues can draw buffers directly from UMEM chunks via
the FILL ring.  It also prevents detaching the native XDP program while the
provider is active and reports the provider in page pool netlink dumps.

[ ... ]

> diff --git a/include/uapi/linux/if_xdp.h b/include/uapi/linux/if_xdp.h
> index 50d67df78911f..60f01759a1d4c 100644
> --- a/include/uapi/linux/if_xdp.h
> +++ b/include/uapi/linux/if_xdp.h
> @@ -45,6 +45,14 @@
>   */
>  #define XDP_UMEM_TX_METADATA_LEN	(1 << 2)
> =20
> +/* With explicit return, the kernel and the driver decide where packets
> + * land in a chunk, how many share it and the headroom: userspace only
> + * supplies chunks on FILL. An RX descriptor does not give its chunk
> + * back, and a packet may span chunks. Needs aligned page-sized chunks
> + * and no headroom.
> + */
> +#define XDP_UMEM_EXPLICIT_RETURN	(1 << 4)
> +

[Severity: Low]
Why does XDP_UMEM_EXPLICIT_RETURN skip bit 3 and use (1 << 4)?

Bit 3 is skipped because kernel-internal XDP_UMEM_SG_FLAG in
include/net/xdp_sock.h is BIT(3) and shares u8 umem->flags with mr->flags
(copied directly in xdp_umem_reg()).  Leaving an undocumented gap in the
permanent UAPI wastes bit 3 and risks a silent collision if a future UAPI
flag claims (1 << 3) without a BUILD_BUG_ON check.

Moving XDP_UMEM_SG_FLAG to a bool in struct xdp_umem (which has padding
after bool zc) would let XDP_UMEM_EXPLICIT_RETURN use (1 << 3) cleanly.

[ ... ]

> diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
> new file mode 100644
> index 0000000000000..477933eadef87
> --- /dev/null
> +++ b/net/xdp/xsk_mp.c
> @@ -0,0 +1,478 @@

[ ... ]

> +static u32 xsk_mp_take_fill(struct xsk_mp *mp, struct page_pool *pp,
> +			    struct xsk_queue *fq)
> +{

[ ... ]

> +	/* One cache worth, bounding NAPI work */
> +	entries =3D fq ? xskq_cons_nb_entries(fq, PP_ALLOC_CACHE_SIZE) : 0;

[ ... ]

> +static u32 xsk_mp_take_released(struct xsk_mp *mp, struct page_pool *pp,
> +				u32 n)
> +{
> +	struct llist_node *node;
> +	struct net_iov *niov;
> +
> +	/* The page pool cache has 8 entries with 64K pages */
> +	while (n < min(XSK_MP_RESERVE, PP_ALLOC_CACHE_SIZE)) {

[Severity: Medium]
Should xsk_mp_take_fill() and xsk_mp_take_released() cap refills at
PP_ALLOC_CACHE_REFILL instead of PP_ALLOC_CACHE_SIZE?

Page pool refills are expected to fill only half of pp->alloc.cache
(PP_ALLOC_CACHE_REFILL), leaving room for lockless in-NAPI XDP_DROP
recycling.  Filling up to PP_ALLOC_CACHE_SIZE (and
min(XSK_MP_RESERVE, PP_ALLOC_CACHE_SIZE) on 16K and 64K page kernels where
PP_ALLOC_CACHE_SIZE is 32 or 8) leaves only one free slot after
xsk_mp_alloc_netmems() returns a chunk.

When the XDP program drops packets (or returns XDP_PASS/XDP_TX, which are
turned into drops), page_pool_recycle_in_cache() hits cache_full after a
single recycled chunk and falls back to spinlocked
page_pool_recycle_in_ring().

[ ... ]

> +static void xsk_mp_stop(struct xsk_mp *mp)
> +{
> +	struct xsk_queue *fq =3D mp->fq;
> +
> +	WRITE_ONCE(mp->rxq, NULL);
> +	WRITE_ONCE(mp->fq, NULL);
> +	/* Wait for wakeups that found the provider or the queue */
> +	synchronize_net();
> +	if (fq)
> +		xp_dma_unmap(mp->pool, XSK_MP_DMA_ATTR);
> +}
> +
> +/* Device unregister, after the queue stopped */
> +static void xsk_mp_uninstall(void *mp_priv, struct netdev_rx_queue *rxq)
> +{
> +	memset(&rxq->mp_params, 0, sizeof(rxq->mp_params));
> +	xsk_mp_stop(mp_priv);
> +}

[Severity: Medium]
Will this unconditional synchronize_net() in xsk_mp_stop() stall rtnl_lock()
once per queue during multi-queue teardown?

On device unregister, unregister_netdevice_many_notify() already runs a
batched synchronize_net(), then dev_memory_provider_uninstall() loops over
all RX queues under rtnl_lock() and calls xsk_mp_uninstall() ->
xsk_mp_stop() per bound queue.  Immediately afterward, xsk_notifier() runs
xp_clear_dev() / xp_clear_dev_all() -> xsk_mp_unbind() -> xsk_mp_detach() ->
xsk_mp_stop(), running a second per-queue synchronize_net() under
rtnl_lock() even though mp->rxq and mp->fq are already NULL.

Closing sockets across Q queues also serializes Q synchronize_net() grace
periods under rtnl_lock() in xp_release_deferred().  On 64- to 256-queue
NICs, this stalls system-wide RTNL operations for seconds.

Deferring xsk_mp_free() with call_rcu() and avoiding synchronize_net() under
rtnl_lock() when already stopped would prevent these O(Q) RTNL stalls.

[ ... ]

> +	/* Until the first refill of the NAPI: the queue may need FILL to
> +	 * start. Set before the NAPI runs, which owns the flags after that.
> +	 */
> +	xsk_set_rx_need_wakeup(pool);
> +
> +	/* The core keeps provider buffers to the socket once the queue runs */
> +	static_branch_inc(&xsk_mp_key);
> +	mp->rxq =3D __netif_get_rx_queue(dev, queue_id);
> +	pool->mp =3D mp;
> +	p.mp_priv =3D mp;
> +	/* The chunks back whole packets, which go only to this socket */
> +	p.xsk =3D 1;
> +	err =3D netif_mp_open_rxq(dev, queue_id, &p, NULL);
> +	if (err) {
> +		xsk_mp_detach(pool);
> +		return err;
> +	}

[Severity: Medium]
Does this error path leave XDP_RING_NEED_WAKEUP set in
pool->fq->ring->flags?

If netif_mp_open_rxq() fails (for example, -ENOSPC from xsk_mp_init()),
xsk_mp_bind() returns without clearing XDP_RING_NEED_WAKEUP, and xsk_bind()
destroys xs->pool while leaving the socket in XSK_READY state with
xs->fq_tmp intact.  If userspace rebinds that socket with a new pool whose
cached_rx_need_wakeup starts at 0, xsk_clear_rx_need_wakeup() returns early
and never clears the stale flag, causing spurious wakeups.

Calling xsk_clear_rx_need_wakeup(pool) before xsk_mp_detach(pool) would
restore the ring flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org?part=3D5
