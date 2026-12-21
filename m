Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885553;
	b=fcQ/LY54V8fhwNd1fXO4n6zXwupzKCid6shLP2J+tXnp1w7zr/gtiKZLnp8ywbW605xx
	 ZEs0nixuM6HQ4cA1c6r7iI+lZjcoEchmeNR3z6Onlel+aUuXAYAkLPNvX9N29LViwxTl4
	 xnvgkkps7TU3zJU6e0Vj1QyTFMiE341tCHil8QhsW2bOLjpLybFCJcPHTy/7nIjokOQ06
	 tCaI+H4gGmVjRzk/Imt2kEVZgtzCr9TPOi76fSY8MrkNoYU5lfB9GtMG9qzr/z23v8NEv
	 aBkoil3+Zr5RWEFkD8kVfqRZh4Iw+l8ha5YgZ9cmrlCRtFAwmtqRU/XsAEgZy6kEptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885553;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S5MkDNdXC+SuMTAma8MV3DzA97EAirn/bExHGwKqsHE=;
	b=ubVDa4Vzi5VUq8gPAX8Pp6wGi5+9YVuAHY/SN1wDwjCp0uFOV/gz0wn3miZMo2J/CzDN
	 b1kLmEBGbr3wK6zAnQevJ9S1spV78Xjf4UOQkpR9D/Oyux/WAVawZTPKkumDvkSdPeujH
	 i+/Bh9O5sNf7aEdi28Qrvwf0Vj5nuQvHI3cpaEB7RHx0MXkSDRpe/RbkWganSCG0qzSev
	 tMPw4TW58Z3/8jopb2+xtHRqwwRXwQlHfazn0DaIMU09kTD7qrNY9Ie6gUKlzr+cejWpW
	 XBktaconUykjEiU+KytMpDwzE48giQI4yha5UwuRQbNGkgQ56aI5W+dfOmA+EAA/S6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqamWDih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264DD606A688;
	Mon, 21 Dec 2026 20:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqamWDih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B091F000D9;
	Mon, 21 Dec 2026 20:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885553;
	bh=S5MkDNdXC+SuMTAma8MV3DzA97EAirn/bExHGwKqsHE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UqamWDihxtxVs7qXLB0rll975kftFrEiOYVdEOkl9dGEnPCLtPDEmEyJui40ZmElF
	 55lmmhXFVs0ZJH8UalVmMWlVdnLkHjk6/s/Rw0lNMlCXq0g/FONu2q4VYd1zCo1pfa
	 21pVZKmoPrKpP3eI78SCDfuh0gGWZGVI9KfZuL8b/DlEEzrefiqpYZUhRUACHzH58a
	 aFK8KkWdIERPIifhlwx2N4bKJxvy8feF7O7MKwOEbaonunsCTxihmJlJF0uM5xiXYC
	 DvnTy+2oBMOdQn8kfeWZzpDONyIZ3WPSJ5QELlu6d0tRgD3i7jVYVXwPF4hfR6SSVp
	 FRS2F+4glN5bA==
Subject: Re: [PATCH net-next v3 09/15] eth: fbnic: Receive into AF_XDP memory
 providers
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
Date: Mon, 21 Dec 2026 20:39:09 +0000
Message-ID: <179788554971.3133.4930149003914901422@kernel.org>
In-Reply-To: <20261218133846.1145413-10-bjorn@kernel.org>
References: <20261218133846.1145413-10-bjorn@kernel.org>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] eth: fbnic: stale real_num_rx_queues causes AF_XDP provider UAF
- [Medium] eth: fbnic: netpoll zero-budget poll refills AF_XDP BDQs out
  of context
- [Low] The header path in fbnic_pkt_prepare()
  (drivers/net/ethernet/meta/fbnic/fbnic_txrx.c) still syncs the head…
- [Low] Claimed problem: on a queue with an AF_XDP memory provider and no
  XDP program, fbnic_run_xdp() jumps to xdp_pass and calls…
- [Low] In fbnic_alloc_qt_page_pools()
  (drivers/net/ethernet/meta/fbnic/fbnic_txrx.c), the patch extends a…

--

eth: fbnic: Receive into AF_XDP memory providers

This lets the fbnic header page pool take an AF_XDP memory provider and
handles RX heads as netmem. On such a queue the payload ring shares that
pool. The pool is sized to the pages the rings may post, and BDQ growth
is refused while the device is down and a queue has an AF_XDP provider.

> diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
> index 3def512054627..501a5fd5b14f1 100644
> --- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
> +++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c

[ ... ]

> @@ -1020,15 +1019,17 @@ static void fbnic_pkt_prepare(struct fbnic_napi_vector *nv, u64 rcd,
>  	hdr_pg_start += fbnic_rcd_bd_page_offset(&qt->sub0, rcd);
>  
>  	/* Sync DMA buffer */
> -	dma_sync_single_range_for_cpu(nv->dev, page_pool_get_dma_addr(page),
> +	dma_sync_single_range_for_cpu(nv->dev,
> +				      page_pool_get_dma_addr_netmem(netmem),
>  				      hdr_pg_start, frame_sz,
>  				      DMA_BIDIRECTIONAL);

[Severity: Low]
Now that PP_FLAG_ALLOW_XSK_NETMEM is set on the sub0 pool, the head in
fbnic_pkt_prepare() can be an AF_XDP provider net_iov. The comment this
patch removes from fbnic_page_pool_get_head() said sub0 was always fed
system pages. Should this sync now go through the page pool instead?

Documentation/networking/netmem.rst says:

  6. The driver must use page_pool_dma_sync_netmem_for_cpu() in lieu of
     dma_sync_single_range_for_cpu().

The payload path in fbnic_add_rx_frag() already follows this. For an
AF_XDP queue it uses the same pool as sub0:

	page_pool_dma_sync_netmem_for_cpu(qt->sub1.page_pool, netmem,
					  pg_off, truesize);

This seems to behave the same today, because the xsk provider leaves
pool->dma_sync_for_cpu set and requires the same device. Would something
like this keep both rings of the pool consistent?

	page_pool_dma_sync_netmem_for_cpu(qt->sub0.page_pool, netmem,
					  hdr_pg_start, frame_sz);

[ ... ]

> @@ -1612,7 +1610,8 @@ fbnic_alloc_qt_page_pools(struct fbnic_net *fbn, struct fbnic_q_triad *qt,
>  	struct page_pool_params pp_params = {
>  		.order = 0,
>  		.flags = PP_FLAG_DMA_MAP |
> -			 PP_FLAG_DMA_SYNC_DEV,
> +			 PP_FLAG_DMA_SYNC_DEV |
> +			 PP_FLAG_ALLOW_XSK_NETMEM,

[Severity: Medium]
This flag commits fbnic to refilling the rings only from NAPI softirq
context or with the netdev instance lock held, as documented for
PP_FLAG_ALLOW_XSK_NETMEM in include/net/page_pool/types.h. Does the
netpoll path keep to that?

fbnic does not set IFF_DISABLE_NETPOLL, so with netconsole attached,
netpoll_send_skb() -> netpoll_poll_dev() -> poll_one_napi() can call
fbnic_poll(napi, 0) with interrupts disabled from process or hardirq
context, and without netdev->lock.

fbnic_clean_twq() already skips its page pool work for a zero budget,
but fbnic_poll() still calls fbnic_clean_rcq() with budget 0. That
skips the completion loop, but then still refills both rings:

	fbnic_fill_bdq(&qt->sub0);
	...
	fbnic_fill_bdq(&qt->sub1);

When a BDQ has free slots and the pool cache is empty, which is normal
once the AF_XDP FILL ring has run dry, fbnic_fill_bdq() ends up in
page_pool_dev_alloc_netmems() -> xsk_mp_alloc_netmems(). There napi is
in_softirq() && !in_hardirq(), which is false here, and netdev->lock is
not held, so the lockdep_assert_once() in xsk_mp_alloc_netmems() fires.
That function also skips its rx_need_wakeup update on this path, so
the flag userspace sees can be left stale.

netpoll_poll_lock() still serializes this against the regular NAPI
poll, so this looks like a lockdep splat and wrong wakeup accounting
rather than corruption. Would it be enough to skip
fbnic_clean_rcq(), or at least the BDQ refills, when fbnic_poll() runs
with a zero budget?

[Severity: Low]
With this flag, heads on an AF_XDP queue are XSK UMEM buffers, and
xdp_build_skb_from_buff() returns NULL for them on purpose:

	if (xdp_buff_is_xsk_umem(xdp))
		return NULL;

Suppose fbnic_run_xdp() took its no-program path on such a queue:

	xdp_prog = READ_ONCE(fbn->xdp_prog);
	if (!xdp_prog)
		goto xdp_pass;

Then fbnic_clean_rcq() would count the NULL skb as an allocation failure:

	if (!skb)
		alloc_failed++;

That count then shows up as the qstats alloc-fail counter through
fbnic_get_queue_stats_rx().

As far as I can tell, the core rules stop this from happening:

  - xsk_mp_bind() requires dev_xdp_drv_prog_held().
  - dev_xdp_attach() returns -EBUSY on a detach while dev_has_xsk_mp().
  - With a program attached, bpf_prog_run_xdp() turns XDP_PASS on UMEM
    buffers into XDP_DROP.

Is it right that fbnic depends on these rules so that it never builds an
skb from a UMEM head? Or is there a path where fbn->xdp_prog can be NULL
while the provider is still bound and NAPI is still running?

> @@ -1632,8 +1631,14 @@ fbnic_alloc_qt_page_pools(struct fbnic_net *fbn, struct fbnic_q_triad *qt,
>  	 * NAPI_POLL_WEIGHT possibly make more sense? The question is how
>  	 * may pages do we need to hold in reserve to get the best return
>  	 * without hogging too much system memory.
> +	 *
> +	 * An AF_XDP memory provider checks the size against its chunks, so it
> +	 * must see every page that the rings may post.
>  	 */
> -	if (pp_params.pool_size > 32768)
> +	if (netif_rxq_has_xsk_mp(fbn->netdev, rxq_idx))
> +		pp_params.pool_size = fbnic_bdq_pages(fbn->hpq_size,
> +						      fbn->ppq_size);
> +	else if (pp_params.pool_size > 32768)
>  		pp_params.pool_size = 32768;

[Severity: High]
With PP_FLAG_ALLOW_XSK_NETMEM set, an AF_XDP provider can now back an
fbnic queue. Can that provider end up on a queue index above
dev->real_num_rx_queues?

While the device is down, fbnic can leave real_num_rx_queues larger
than fbn->num_rx_queues. fbnic_netdev_alloc() allocates the netdev
with FBNIC_MAX_RXQS queues and calls fbnic_reset_queues() with
default_queues, but never calls netif_set_real_num_queues().
fbnic_set_channels() on a down device also only updates
fbn->num_rx_queues.

xsk_mp_bind() and netif_mp_open_rxq() check queue_id only against
dev->real_num_rx_queues. So with a native program attached and the
device down, a provider can be bound to a queue_id with
fbn->num_rx_queues <= queue_id < real_num_rx_queues. The temporary pool
built by fbnic_queue_mem_alloc() through fbnic_alloc_qt_page_pools()
accepts it, and dev->_rx[queue_id].mp_params is installed. The next
fbnic_open() -> __fbnic_open() -> fbnic_set_netif_queues() then shrinks
real_num_rx_queues to fbn->num_rx_queues without looking at that queue.

When the socket is closed, xsk_mp_unbind() calls netif_mp_close_rxq(),
which returns -EINVAL from this check and leaves mp_params in place:

	if (WARN_ON_ONCE(rxq_idx >= dev->real_num_rx_queues))
		return -EINVAL;

xsk_mp_unbind() still goes on to xsk_mp_detach() -> xsk_mp_put(), which
frees the struct xsk_mp. If the channel count is later grown past
queue_id, page_pool_create() from fbnic_alloc_qt_page_pools() reaches
page_pool_init(), which takes the stale mp_priv from
__netif_get_rx_queue() without a real_num_rx_queues check, and
xsk_mp_init() reads and refcounts the freed object.

Even before the close, the hidden provider defeats the new checks.
dev_has_xsk_mp() scans only below real_num_rx_queues, so
dev_xdp_attach() lets the native program be detached, and the BDQ
growth check in fbnic_set_ringparam() does not fire. In
fbnic_set_channels() and __fbnic_open(), fbnic_alloc_resources() also
runs before fbnic_set_netif_queues() raises real_num_rx_queues, so
netif_rxq_has_xsk_mp() returns false here for such a queue and
pool_size is not the fbnic_bdq_pages() value, while page_pool_init()
still attaches the provider.

Part of this sits in the core, but this patch is what makes it
reachable on fbnic. Should fbnic keep real_num_rx_queues in sync with
fbn->num_rx_queues while down, or refuse to drop below a queue with a
bound provider? Or should netif_mp_close_rxq() and the bind path cope
with queues above real_num_rx_queues?

[Severity: Low]
This isn't a bug, but the comment block extended here still starts with:

	/* Page pool cannot exceed a size of 32768. This doesn't limit the
	 * pages on the ring but the number we can have cached waiting on
	 * the next use.

The new branch skips that cap. It also uses pool_size as the number of
pages the rings may post. On 4K pages, with hpq_size and ppq_size both at
FBNIC_QUEUE_SIZE_MAX, fbnic_bdq_pages() returns 131072.

page_pool_init() doesn't reject sizes above 32768 either. It just uses
min(pool_size, 16384) for the ptr_ring. The page_pool_params kernel-doc
in include/net/page_pool/types.h still describes @pool_size as "size of
the ptr_ring".

Could the start of this comment be updated? Otherwise a later reader might
restore the 32768 cap for AF_XDP queues, which would break the chunk
check in xsk_mp_init().

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218133846.1145413-1-bjorn%40kernel.org
