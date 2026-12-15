Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298341;
	b=VAeNg8hiTwEUxLBvleXUwvWIqlS4kBA+b7205FnVGIWURo28MtbGLRuF6ZXh0DPhca40
	 1SL1y7UXh6BDaI667tXWIawAcWX9N5w5Y96ww/qJGVobXN27poiWSm8QagpHjYjr0oddg
	 0UhYlns7JSYTxiRsbKVHWUBKUN7qQgnh3JPvrgIuEIwYE3J4QWeqyk09bVBvYYPTnNiHK
	 HrnWNntW5NHrEjZiIQAPtvuJHRu/NPkSr5W1FieeqPeD/Lbp9nIIR2s9uGCE+GCp5SK/O
	 n0ihnUdD5cZJjGwzqQcsebL8sDqJfTIIZ14KuAs/I0XMntkPHLScDNIi55gkDtovGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298341;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xQrJ56MSyh6e+kGmQsdi52rcqlDgdWCWdB+o1hzvDcg=;
	b=NHlsZt0VaaKdNqp/YYholDxuA+m9ZN9/UEKE1/RVdNLslGYL6OnucrI2yy8QYg0Yavqj
	 ajVE/GpmE8H5x41mdsToEUp5i4LFNiGe3MDQAc+ZBrBAPb/HTJLyad1Ae84jPxNfPbnP+
	 /uprK+NO7tdvtfIhbOpUZizfi26NRZNTtytRP/h0AwKMqHwhQ61tNayc+j5vwsO04QciD
	 zOw6GCYP81ZiDgNNKklSRkfgrAUYCkvKMOK9z8gAbEK8IeCrpfbZXrd01xLmUAadmfTLz
	 lRaUmO9Tng48nfLzXNPLtdGpal+X3s9v86LKQrV9F8ikBBZFytMpeC0JkdASTVBG1bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLYrGv9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D92606A31D;
	Tue, 15 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLYrGv9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6F3A1F00936;
	Tue, 15 Dec 2026 01:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298340;
	bh=xQrJ56MSyh6e+kGmQsdi52rcqlDgdWCWdB+o1hzvDcg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CLYrGv9i0qq1lOE/iWQvi1KZnl7xOMGn88LdOEinsWYsJfXbC4HU+qmZK1s0XEEca
	 eX19SAkvSF800icj9bEirzQnx1HP/Tr+EWehjTkUYcv8JqmECBSPxPpvN0RcDE6raG
	 qA65pJ0xXigM2c4JpxOGSq9uqb10i2c0LSRt9/hHxcfgPa2gzURfzG6cm6IsTuyJTL
	 DgxhAQgIp61/yjl13KppQ1UXlQBJkeykcyS/llxzhvwg6qrRxqI9U1IhtJxUvia0p4
	 UboR3+cDBRRSvEgLakPlRHhfePtT/hynhoMUcYDms6NwRGtioU4gZPn8jw4qbJfBxr
	 Awo+wbfef1mbw==
Subject: Re: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 joe@dama.to, acassen@corp.free.fr, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 01:32:19 +0000
Message-ID: <179729833935.3136.17273923081272219553@kernel.org>
In-Reply-To: <20261211103028.119482-1-antonio@mandelbit.com>
References: <20261211103028.119482-1-antonio@mandelbit.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In mlx5e_mpwrq_linear_prefetch()
  (drivers/net/ethernet/mellanox/mlx5/core/en_rx.c), net_prefetch(va +…
- [Low] The commit message lists only gains.
- [Low] The new helper mlx5e_mpwrq_linear_prefetch() downcasts a
  netmem_ref in driver code with…

--

net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path

This adds mlx5e_mpwrq_linear_prefetch(), called from
mlx5e_skb_from_cqe_mpwrq_linear(). It works on the stride
MLX5E_RX_PREFETCH_DIST (4) strides ahead in the linear striding RQ path,
and prefetches that packet's headers, its page and its expected
skb_shared_info line. The goal is to hide DRAM misses on systems without
cache injection.

> AMD Ryzen 9 9950X, ConnectX-5 Ex, one RX queue on a dedicated CPU,
> MTU 1500, mean of 3 runs:

[ ... ]

>   XDP_DROP reading the packet,
>     NAPI CPU cycles/packet             409          280   -32%
>   XDP_TX, NAPI CPU cycles/packet       829          554   -33%

[Severity: Low]
This isn't a bug, but could the commit message also list the known
trade-offs? Right now they are only in the notes after the --- line, and
git am drops those notes:

- Dragos measured a 6% / 10% regression on ConnectX-8 for XDP_DROP
  programs that don't touch the packet.
- The prefetches are issued before the stride ahead is synced for the CPU.
  At low rates, when the device hasn't written that stride yet, they are
  wasted.
- The first MLX5E_RX_PREFETCH_DIST strides of each WQE get no prefetch.
- Clang x86 builds see no benefit unless Martin Ankerl's separate
  prefetch() fix is applied.

Someone bisecting a drop-only XDP regression, or a missing gain on a
clang-built kernel, won't find any of this in git history. A code comment
on the prefetch-before-sync ordering might also help.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> index 3f6b11da486b2..1b5118d152185 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> @@ -2099,6 +2099,36 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
>  	return skb;
>  }
>  
> +#define MLX5E_RX_PREFETCH_DIST	4
> +
> +/* A packet that fits the MTU takes one stride of a linear MPWQE, and the
> + * device fills the strides in order: prefetch the packet
> + * MLX5E_RX_PREFETCH_DIST strides ahead, and the line its skb_shared_info
> + * will use if it has the length of the current one, as in a bulk flow.
> + */
> +static void mlx5e_mpwrq_linear_prefetch(struct mlx5e_rq *rq,
> +					struct mlx5e_mpw_info *wi,
> +					u32 head_offset, u32 page_idx,
> +					u16 cqe_bcnt)
> +{
> +	struct mlx5e_frag_page *frag_page;
> +	void *va;
> +
> +	head_offset += MLX5E_RX_PREFETCH_DIST << rq->mpwqe.log_stride_sz;
> +	page_idx += head_offset >> rq->mpwqe.page_shift;
> +	if (page_idx >= rq->mpwqe.pages_per_wqe)
> +		return;
> +
> +	head_offset &= (1 << rq->mpwqe.page_shift) - 1;
> +	frag_page = &wi->alloc_units.frag_pages[page_idx];
> +	va = netmem_address(frag_page->netmem) + head_offset;
> +	prefetch(netmem_to_page(frag_page->netmem));

[Severity: Low]
This isn't a bug, but does this netmem_to_page() downcast follow the
netmem_ref kernel-doc in include/net/netmem.h?

 * netmem_ref rather than struct page or struct net_iov. Downcasting
 * netmem_ref via netmem_to_page() or netmem_to_net_iov() in callers is
 * not allowed unless a code path strictly requires a specific backing
 * type (e.g., kmap_local_page()). In such cases, add a netmem helper here

The linear MPWQE path already uses netmem_address() on the same netmem, so
it is page-backed only and the WARN_ON_ONCE() in netmem_to_page() can't
fire. This would also be the only netmem_to_page() call in en_rx.c.

Would __netmem_to_page() work better here, since netmem.h documents it for
netmem that is always page-backed? Another option is a small prefetch
helper in netmem.h.

> +	net_prefetch(va + rq->buff.headroom);
> +	/* with XDP the packet may not become an skb */
> +	if (!rcu_access_pointer(rq->xdp_prog))
> +		prefetchw(va + SKB_DATA_ALIGN(rq->buff.headroom + cqe_bcnt));

[Severity: High]
Can these prefetches load stale packet data into the cache on platforms
without coherent DMA?

At this point the device still owns the stride MLX5E_RX_PREFETCH_DIST
ahead. The device may not have written it yet, and no dma_sync_*_for_cpu()
has been done for it. The patch notes say such prefetches are wasted. That
is only true if DMA is coherent or if sync_for_cpu invalidates the range.

On MIPS, arch_sync_dma_for_cpu() invalidates only when
cpu_needs_post_dma_flush() is true:

arch/mips/mm/dma-noncoherent.c:arch_sync_dma_for_cpu() {
    ...
	if (cpu_needs_post_dma_flush())
		dma_sync_phys(paddr, size, dir, false);
    ...
}

On other non-coherent MIPS cores this does nothing. The code assumes the
CPU never fills lines of a buffer the device owns. On MIPS, prefetch() maps
to __builtin_prefetch and emits a real pref instruction. MLX5_CORE only
depends on PCI, so it can be built for these platforms.

The sequence would be:

  mlx5e_skb_from_cqe_mpwrq_linear() for stride N
    mlx5e_mpwrq_linear_prefetch()
      net_prefetch() / prefetchw() on stride N+4
        -> old DRAM contents loaded into the cache

  device DMA-writes the new packet into stride N+4 (cache not updated)

  mlx5e_skb_from_cqe_mpwrq_linear() for stride N+4
    dma_sync_single_range_for_cpu()   <- no-op on these cores
    net_prefetch(data), XDP program, eth_type_trans() ...
      -> read the stale cached header lines

Before this patch, the CPU touched packet memory in this path only after
that stride's sync_for_cpu. Pre-v6 ARM, where dmac_unmap_area is a no-op,
looks similar.

Could these data prefetches be skipped when !dev_is_dma_coherent(rq->pdev)?
Another option is to prefetch only strides whose CQE has already been seen.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211103028.119482-1-antonio%40mandelbit.com
