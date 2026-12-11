Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980307;
	b=I5fBeG0ZNe2JLhVZM4pRzxW9hSgxQU6cefSBT8I9mtOKvBpcVN+dnEDkwdyVkXPl+Q5j
	 OMSoj1Wd0289qrqynMf7/SJBWEzgmcpsZg85HdeEHPkNBRuFxXnrqK9vZQs+CZsI3abTv
	 8wA3CqgrEq3OTZsBbQSg8KFL13niggimQLbHzKbEWXHKbvUiUkqVn1+dmJtucYK8f8NVx
	 9WVsAQjs7BmUm18qHL4TxaPVC1s4zaycDcf5N6IbprvtQfvInrjkYzcc9qB0qQaOWCOsM
	 UHByYWa8Wu5ED1fuJdu5Z9yA0qXfSf/QWm6tg0iKfFSSjEDeJ24bVYHyGGKs/gIfdXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q6/GbPNHIXtJqlJ7Q7jGmO0NcMlyga8aRfJCCe8huEA=;
	b=RqM1kTIzx0MO9SZRxIG2unHWwEm10NgyZmkfn4dHpTQoysTlyzSX/kFTGhQyhQRMvE6i
	 CiGYzJ7fFiG7nJh+VJHOJPfiTg2STcvNUycrvJIzO8rXKvCeXujH+wqSqTgPdhEe2BdEn
	 w20MIkvGE0n9vTLtCTYRWzxHKkizb4bLnPWApTs1bHYvx4Qqkl7TmT3nqW8OUxIjtErzF
	 cehgHZYMkVcYRJQNnvUpR9i7DXoDFmdtpwQcQ25EDrzndaDbxxE2Bh2x1k+lrl05jXeKQ
	 62tCDnuJAsYhWJsdposKftX53+M6mosbbxjNk86V5Eod9aUr5hPUo2oSUnfi9p/xtCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="axfK5MP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96491606A31A;
	Fri, 11 Dec 2026 09:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axfK5MP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCE201F0092B;
	Fri, 11 Dec 2026 09:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980307;
	bh=q6/GbPNHIXtJqlJ7Q7jGmO0NcMlyga8aRfJCCe8huEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axfK5MP/U2k3LLyBpdWUt0ldpW7RrMo33XpQa7O8G2LTrtplwEuRhn6sBVf5c5vvF
	 aq4CfbibcRoGVim5WqhzBzZewnTdTinb77LkQ6oo5Ra2c+WNIOOxtwPtM5PtbmH9+T
	 PDc0KlXpndpU9op7EceboDWtlXZW9bylWyY9lByWe5Y/2Roaep8CqJZ8qGBkOFBM5J
	 PlKCq2fTJyLlFU3FKlWw8L3rdO1hWt7lm6ZWvT7bnPa7SHNhRccG7f/ZPINu+r3oFA
	 zcfVXD+ajAuikek/eVX7hthEB0G9/bMRm/bkzuPjFHcAHryOtPda5eH4W7rkORKRdY
	 /0Ne5Ms4QMqfw==
Message-ID: <sashiko-outbox-262966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/17] drm/xe/dma-buf: Map with the dma_shared_buf
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-16-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-16-7bb2331c1de5@nvidia.com>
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
Date: Fri, 11 Dec 2026 09:11:46 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/xe: use-after-free of p2pdma_provider in xe_dma_buf_map()
  on unplug
- [High] drm/xe: xe_bo_pci_dev_remove_all() skips revoking pinned VRAM
  dma-bufs
- [High] drm/xe: dma-buf mapping drops SWIOTLB max mapping and SG
  segment size limits
- [High] drm/xe: DMA_SHARED_BUF_IOMMUFD bypasses RLIMIT_MEMLOCK for
  pinned system RAM
- [Medium] drm/xe: missing peer2peer check for pinned VRAM BOs in
  xe_dma_buf_ranges()
- [Medium] drm/xe: xe_dma_buf_attach() leaves peer2peer set without
  p2pdma provider
- [Medium] drm/xe: xe_dma_buf_attach() omits p2pdma provider check for
  peer2peer
- [Medium] drm/xe: xe_dma_buf_ranges() hits XE_WARN_ON on VRAM-pinned BO
  without P2P
- [Medium] drm/xe: kvmalloc fallback and IOMMU overallocation in
  xe_dma_buf_map()
- [Low] drm/xe: xe_dma_buf_unmap() issues per-range
  arch_sync_dma_flush()
--

commit e6b3a64a5e56feceb2293ef1095769308e6e5ee6
Author: Alistair Popple <apopple@nvidia.com>

drm/xe/dma-buf: Map with the dma_shared_buf helpers

This commit switches Xe's dma-buf exporter to map system memory and VRAM
buffers through dma_shared_buf_map() and dma_shared_buf_unmap(), replacing
the driver's custom sg_table and dma_map_resource() paths.  It also
initializes PCI P2PDMA during VRAM probe to obtain a provider for the VRAM
BAR and enables DMA_SHARED_BUF_IOMMUFD mappings.

> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_=
buf.c
> index 97299ca8f8316..9c794e2b2699c 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c

[ ... ]

> @@ -138,49 +144,60 @@ static struct sg_table *xe_dma_buf_map(struct dma_b=
uf_attachment *attach,
> =20
>  	switch (bo->ttm.resource->mem_type) {
>  	case XE_PL_TT:
> -		sgt =3D drm_prime_pages_to_sg(obj->dev,
> -					    bo->ttm.ttm->pages,
> -					    obj->size >> PAGE_SHIFT);
> -		if (IS_ERR(sgt))
> -			return sgt;
> -
> -		if (dma_map_sgtable(attach->dev, sgt, dir,
> -				    DMA_ATTR_SKIP_CPU_SYNC))
> -			goto error_free;
> -		break;
> -
> +		*provider =3D NULL;
> +		return dma_shared_buf_ranges_from_pages(bo->ttm.ttm->pages,
> +							obj->size >> PAGE_SHIFT,
> +							nr_ranges);

[Severity: High]
Can this regression break dma-buf mappings under SWIOTLB and produce
oversized scatterlist segments for legacy importers?

Previously, drm_prime_pages_to_sg() clamped contiguous runs to
dma_max_mapping_size(), dma_map_sgtable() enforced dma_get_max_seg_size()
and dma_get_seg_boundary() in __finalise_sg(), and
xe_ttm_vram_mgr_alloc_sgt() capped VRAM segments at SZ_2G.

dma_shared_buf_ranges_from_pages() merges adjacent pages with no maximum
length and xe_ttm_vram_mgr_alloc_ranges() drops the SZ_2G clamp.  On
direct-DMA paths, dma_shared_buf_map_addrs() passes unsplit ranges directly
to dma_map_phys(), which fails in swiotlb_find_slots() whenever a
contiguous run exceeds 256 KiB.

For legacy dma_buf_map_sgt() importers, dma_addr_list_to_sgt() splits
entries only at MAX_SG_ENT_SZ (~4 GiB) without checking
dma_get_max_seg_size() or dma_get_seg_boundary(), handing hardware
oversized sg_dma_len() entries.

>  	case XE_PL_VRAM0:
>  	case XE_PL_VRAM1:
> -		r =3D xe_ttm_vram_mgr_alloc_sgt(xe_bo_device(bo),
> -					      bo->ttm.resource, 0,
> -					      bo->ttm.base.size, attach->dev,
> -					      dir, &sgt);
> -		if (r)
> -			return ERR_PTR(r);
> -		break;
> +		*provider =3D xe_vram_p2pdma_provider(xe_bo_device(bo));
> +		/*
> +		 * Buffer is only in VRAM when peer2peer is possible which is
> +		 * checked during attach.
> +		 */
> +		if (XE_WARN_ON(!*provider))
> +			return ERR_PTR(-EINVAL);

[Severity: Medium]
Can a VRAM-pinned buffer hit XE_WARN_ON(!*provider) when CONFIG_PCI_P2PDMA
is disabled?

A discrete GPU buffer with XE_BO_FLAG_VRAM0 | XE_BO_FLAG_SYSTEM can be
pinned in XE_PL_VRAM0 for display scanout in __xe_pin_fb_vma().  Because
xe_bo_can_migrate() ignores pin state, xe_dma_buf_attach() succeeds with
attach->peer2peer =3D=3D false, and a dynamic importer bypasses
xe_dma_buf_pin() because dma_buf_pin_on_map() returns false.

xe_dma_buf_ranges() then skips migration because xe_bo_is_pinned(bo) is
true, enters case XE_PL_VRAM0, gets NULL from xe_vram_p2pdma_provider(),
and triggers XE_WARN_ON(!*provider) (panicking when panic_on_warn=3D1).

[Severity: Medium]
Does xe_dma_buf_attach() leave attach->peer2peer enabled when P2P mapping
cannot actually succeed?

xe_dma_buf_attach() only clears attach->peer2peer when
pci_p2pdma_distance() < 0, which can still return a non-negative distance
for a non-PCI child of a PCI device (via find_parent_pci_dev()) or when
pdev->non_mappable_bars is set.  dma_shared_buf_map_addrs() then calls
pci_p2pdma_map_type(), which rejects !pdev->p2pdma and !dev_is_pci(dev).

Checking xe_vram_p2pdma_provider() and dev_is_pci(attach->dev) in
xe_dma_buf_attach() would let migratable buffers fall back to XE_PL_TT and
reject VRAM-only buffers at attach time instead of failing with -EINVAL or
warning at map time.

> +		return xe_ttm_vram_mgr_alloc_ranges(xe_bo_device(bo),
> +						    bo->ttm.resource,
> +						    nr_ranges);

[Severity: Medium]
Does this return VRAM ranges and a non-NULL provider even when
attach->peer2peer is false?

When a dynamic importer attaches with attach->peer2peer =3D=3D false to a
migratable BO pinned in XE_PL_VRAM0 (such as a scanout framebuffer),
xe_dma_buf_ranges() skips migration because xe_bo_is_pinned(bo) is true and
enters case XE_PL_VRAM0.  With CONFIG_PCI_P2PDMA=3Dy,
xe_vram_p2pdma_provider() returns a valid provider and dma_shared_buf_map()
can map VRAM P2P or IOMMUFD ranges for a non-P2P attachment.

xe_dma_buf_ranges() should reject !attach->peer2peer in the VRAM branch
without warning.

>  	default:
>  		return ERR_PTR(-EINVAL);
>  	}
> +}
> +
> +static struct dma_shared_buf *
> +xe_dma_buf_map(struct dma_buf_attachment *attach, unsigned int types,
> +	       enum dma_data_direction dir)
> +{
> +	struct dma_shared_buf *shared_buf;
> +	struct p2pdma_provider *provider;
> +	struct phys_vec *ranges;
> +	size_t nr_ranges;
> =20
> -	return sgt;
> +	ranges =3D xe_dma_buf_ranges(attach, &provider, &nr_ranges);
> +	if (IS_ERR(ranges))
> +		return ERR_CAST(ranges);
> =20
> -error_free:
> -	sg_free_table(sgt);
> -	kfree(sgt);
> -	return ERR_PTR(-EBUSY);
> +	/*
> +	 * dma_shared_buf_map() maps VRAM as one of the P2P types and system
> +	 * memory as one of the system memory types. DMA_SHARED_BUF_IOMMUFD
> +	 * can be mapped for both.
> +	 */
> +	types &=3D DMA_SHARED_BUF_DMA_LIST | DMA_SHARED_BUF_SGT |
> +		 DMA_SHARED_BUF_P2P_DMA_LIST | DMA_SHARED_BUF_P2P_SGT |
> +		 DMA_SHARED_BUF_IOMMUFD;

[Severity: High]
Does enabling DMA_SHARED_BUF_IOMMUFD for system-memory BOs allow an
unprivileged local user to bypass RLIMIT_MEMLOCK?

With CONFIG_IOMMUFD_VFIO_CONTAINER=3Dy, any local user can open
world-writable /dev/vfio/vfio and call IOMMU_IOAS_ALLOC and
IOMMU_IOAS_MAP_FILE on an exported Xe dma-buf.  iopt_alloc_dmabuf_pages()
sets IOPT_PAGES_ACCOUNT_NONE, so iopt_map_dmabuf() pins the BO via
dma_buf_pin() -> xe_dma_buf_pin() -> ttm_bo_pin() with no RLIMIT_MEMLOCK
accounting.

Unlike vfio-pci (which only exports PCI MMIO BARs), Xe exports XE_PL_TT
system RAM, allowing an unprivileged user to permanently pin up to TTM's
50% system memory limit out of reach of xe->mem.shrinker and risk host OOM.

> +	shared_buf =3D dma_shared_buf_map(attach->dev, dir, types, provider,
> +					ranges, nr_ranges,
> +					DMA_ATTR_SKIP_CPU_SYNC);

[Severity: High]
Can dma_shared_buf_map() hit a use-after-free on provider during PCI device
removal or slot reset?

xe_vram_p2pdma_provider() calls pcim_p2pdma_provider(), which returns an
unreferenced interior pointer into devm-allocated struct pci_p2pdma.
Neither xe_dma_buf_map() nor xe_dma_buf_ranges() enters drm_dev_enter() or
an RCU read section, and both sleep in GFP_KERNEL allocations before
dma_shared_buf_map_addrs() dereferences provider:

CPU0                                 CPU1
xe_pci_remove()                      xe_dma_buf_map()
  xe_device_remove()                   xe_dma_buf_ranges()
    drm_dev_unplug(&xe->drm)             xe_vram_p2pdma_provider()
    xe_bo_pci_dev_remove_all()             -> &p2p->mem[LMEM_BAR]
  devres_release_all()                 xe_ttm_vram_mgr_alloc_ranges()
    pci_p2pdma_release()                 (sleeps in kvmalloc_array)
    devm_kfree(p2p)                  dma_shared_buf_map()
                                       dma_shared_buf_map_addrs()
                                         provider->owner  <-- use-after-free

Neither drm_dev_unplug() nor synchronize_rcu() in pci_p2pdma_release()
waits for xe_dma_buf_map(), so dma_shared_buf_map_addrs() can dereference
freed provider->owner and provider->bus_offset.  Any VRAM map after unbind
also hits WARN_ON(!p2p) in pcim_p2pdma_provider() and XE_WARN_ON(!*provider=
).

> +
> +	kvfree(ranges);

[Severity: Medium]
Does the switch to kvmalloc_array() and dma_shared_buf_map_addrs()
introduce vmalloc fallbacks and retained IOMMU overallocation on large or
fragmented buffers?

Previously, drm_prime_pages_to_sg() and xe_ttm_vram_mgr_alloc_sgt() used
order-0 chained scatterlist allocations.  Now every xe_dma_buf_map()
allocates a contiguous phys_vec array via kvmalloc_array() (dropping
__GFP_DIRECT_RECLAIM above PAGE_SIZE, i.e. more than 256 ranges) and frees
it with kvfree(), which can fall back to vmalloc and trigger lazy vmap
purge TLB shootdown IPIs on dynamic map/unmap cycles.

In addition, dma_shared_buf_map_addrs() allocates addrs for all nr_ranges
via kvzalloc() before calling dma_iova_try_alloc().  When IOVA coalescing
succeeds and collapses addrs->nr_ranges to 1, the full nr_ranges-sized
allocation is retained for the lifetime of the mapping.

> +	return shared_buf;
>  }
> =20
>  static void xe_dma_buf_unmap(struct dma_buf_attachment *attach,
> -			     struct sg_table *sgt,
> -			     enum dma_data_direction dir)
> +			     struct dma_shared_buf *shared_buf)
>  {
> -	if (sg_page(sgt->sgl)) {
> -		dma_unmap_sgtable(attach->dev, sgt, dir, 0);
> -		sg_free_table(sgt);
> -		kfree(sgt);
> -	} else {
> -		xe_ttm_vram_mgr_free_sgt(attach->dev, dir, sgt);
> -	}
> +	dma_shared_buf_unmap(shared_buf, false);

[Severity: Low]
Does this regress direct-DMA unmap performance on arm64 by issuing a
full-system barrier per range?

Previously, dma_unmap_sgtable() routed direct-DMA unmaps through
dma_direct_unmap_sg(), which called arch_sync_dma_flush() once after the
loop.  dma_shared_buf_unmap_addrs() instead loops over addrs->nr_ranges
calling dma_unmap_phys(), which hardcodes flush =3D true and executes dsb(s=
y)
on every range for non-coherent direct-DMA importers on arm64.

> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index dcedd8cfd731e..c41d7e9baaad9 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c

[ ... ]

> @@ -320,6 +321,11 @@ int xe_vram_probe(struct xe_device *xe)
>  		return err;
>  	drm_info(&xe->drm, "VISIBLE VRAM: %pa, %pa\n", &lmem_bar.io_start, &lme=
m_bar.io_size);
> =20
> +	/* Required to export VRAM to other devices for peer to peer DMA */
> +	err =3D pcim_p2pdma_init(to_pci_dev(xe->drm.dev));
> +	if (err && err !=3D -EOPNOTSUPP)
> +		return err;

[Severity: Medium]
When pcim_p2pdma_init() returns -EOPNOTSUPP (for example because
pdev->non_mappable_bars is set under CONFIG_PCI_P2PDMA=3Dy), why does
xe_dma_buf_attach() still leave attach->peer2peer set?

Because pci_p2pdma_distance() does not check pdev->non_mappable_bars,
unpinned migratable SYSTEM | VRAM buffers stay in VRAM instead of migrating
to XE_PL_TT and then fail with XE_WARN_ON(!*provider) and -EINVAL in
xe_dma_buf_ranges().  This also leaves the !xe_vram_p2pdma_provider(xe)
check in xe_ttm_vram_mgr_alloc_ranges() unreachable.

[ ... ]

> @@ -355,6 +361,21 @@ int xe_vram_probe(struct xe_device *xe)
>  	return devm_add_action_or_reset(xe->drm.dev, vram_fini, xe);
>  }
> =20
> +/**
> + * xe_vram_p2pdma_provider - Get the p2pdma provider of the VRAM BAR
> + * @xe: xe device
> + *
> + * Return: the provider, or NULL if the device has no VRAM BAR or the BAR
> + * cannot be used for PCI peer-to-peer DMA
> + */
> +struct p2pdma_provider *xe_vram_p2pdma_provider(struct xe_device *xe)
> +{
> +	if (!IS_DGFX(xe))
> +		return NULL;
> +
> +	return pcim_p2pdma_provider(to_pci_dev(xe->drm.dev), LMEM_BAR);
> +}

[Severity: High]
Does xe_bo_pci_dev_remove_all() revoke active P2P mappings for pinned VRAM
dma-bufs before xe_pci_remove() completes?

pcim_p2pdma_provider() requires all MMIO DMA mappings created from the
provider to be cleaned up before driver remove() returns.  During
xe_device_remove(), ttm_resource_manager_evict_all() skips pinned VRAM BOs,
and xe_bo_pci_dev_remove_pinned() calls xe_bo_dma_unmap_pinned(), which
does nothing when ttm_bo->ttm is NULL and never calls
dma_buf_invalidate_mappings().

Active peer-to-peer DMA mappings targeting LMEM_BAR therefore remain live
after xe_pci_remove() and pci_p2pdma_release(), allowing peer devices to
issue DMA to a removed or reassigned BAR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D16
