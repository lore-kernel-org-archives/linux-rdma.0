Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979147;
	b=vgZ39AqHIrOhgM3Ya8FgjsKkMc6HVvgrErT0W5bdIXarXax7RA4hfUEQxKLN3vtkiQwP
	 BuklJ/HuF4Wmxo3rLMNUfhAGR6YdThJ+Sb31JUWX54bjkUFrhA7IjZbPI5/D8cF+Pk6Fm
	 ccsnNL7xSoa8gQN0aA6gfrPfeIkQlr+U7iiJSyp+6jbp0EBxm5e/ZFKNnTQdDbzfy0SkH
	 zRpTCO5IKYW7Ja+bXOse1B13yl4EldMZ9UpAVs909nRw4pWGAJlkhDdNpzSekxjXIUbl/
	 bIjX8CLEv8lezKDsY6li1PqYsvjzFOJ6XG4RtF/JFEZ1uzI+ExLeMXQRHfyROMBkTPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y0RGHXkXKkS813OKSDTmvBR4i34cC9ggvrjSyhLGKXY=;
	b=glx9gJUKnPCTqAhhwg+vICZuMBbR2XMmSNBkw2u00bso/cKBD6g4D/3J6e4w2atR8vFu
	 ETQCIscvqyhc4sEIPAoDS5iXfl3zo0YPw98c1JG9xvCk3ZSUZ2e10v74CduOdHX/pK1sJ
	 2vIaPJgGyAf+nRonfqNn3d7sc8P1JSPVWxzkvrrZv5DwOSa0B8JgFEWBM/tbdZiiMuixm
	 x5PL9YBt5hicF9B2/79oVEVkYGSYZMG2KN/Cme+AIOiUj5nJ8iQ8p93rFNYdUSeafxHiq
	 x9zRbmI1zR44+NUKlnCK2jPgP3zvZt3UxhgaLvgDj41ddSqwYUahlXibFbp+QZdWQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N5IVC/In";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF60606A696;
	Fri, 11 Dec 2026 08:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5IVC/In
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724B11F0093B;
	Fri, 11 Dec 2026 08:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979146;
	bh=y0RGHXkXKkS813OKSDTmvBR4i34cC9ggvrjSyhLGKXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5IVC/InPjDuEyiyayEbS2YSPxgqDFyvbrQKweZNReCdtLS2Hp8M29VfIMKlTUa9+
	 JBGxNJQmxLZu+jYqhTEJr0ltOTeymQx7p44dDGlYdpQfu4UTK6LVDaS+J/Vd3esLZS
	 ZANlu0j9uu5fj9KJkdp0/+nDAjduhnl2xYFi3TYpEw21lIIbNqSkyN/b9pR7HpC9Ta
	 Ai0vHHbK2VxyempK7Kj5fVNHkHzjnGk+XvVijVtQB4RnMs+QXMGQGTO9pyBTb11qzF
	 OstBZbLTXjRTg7VIfCLE9Xcob1f+WMdhiWKBYrkmUQy1MhD0Qk4oYf+5ya8XFO0IyF
	 SlupcsRN2LbGg==
Message-ID: <sashiko-outbox-262925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/17] dma-shared-buf: Add struct dma_shared_buf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-3-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-3-7bb2331c1de5@nvidia.com>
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
Date: Fri, 11 Dec 2026 08:52:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-shared-buf: over-allocates dma_addr_list in
  dma_shared_buf_map_addrs()
--

commit 268cd22de4956e5ace5715308601c627a7c82780
Author: Alistair Popple <apopple@nvidia.com>

dma-shared-buf: Add struct dma_shared_buf

This commit introduces the dma-shared-buf helper library to map physical
memory ranges (system memory or PCI P2P MMIO) into an opaque
dma_shared_buf holding a dma_addr_list for dma-buf importers.

> diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-share=
d-buf.c
> new file mode 100644
> index 0000000000000..e89c724753ebd
> --- /dev/null
> +++ b/drivers/dma-buf/dma-shared-buf.c
> @@ -0,0 +1,338 @@

[ ... ]

> +static int dma_shared_buf_map_addrs(struct dma_shared_buf *shared_buf,
> +				    struct p2pdma_provider *provider,
> +				    const struct phys_vec *ranges,
> +				    size_t nr_ranges, unsigned long attrs)
> +{

[ ... ]

> +	addrs =3D kvzalloc(struct_size(addrs, ranges, nr_ranges), GFP_KERNEL);
> +	if (!addrs)
> +		return -ENOMEM;
> +	addrs->size =3D size;
> +	addrs->nr_ranges =3D nr_ranges;
> +	addrs->attrs =3D attrs;
> +
> +	if (provider) {
> +		switch (pci_p2pdma_map_type(provider, dev)) {
> +		case PCI_P2PDMA_MAP_BUS_ADDR:
> +			for (i =3D 0; i < nr_ranges; i++) {
> +				addrs->ranges[i].addr =3D
> +					pci_p2pdma_bus_addr_map(provider,
> +								ranges[i].paddr);
> +				addrs->ranges[i].len =3D ranges[i].len;
> +			}
> +			addrs->bus_addr =3D true;
> +			goto out;
> +		case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
> +			addrs->attrs |=3D DMA_ATTR_MMIO;
> +			break;
> +		default:
> +			ret =3D -EINVAL;
> +			goto err_free;
> +		}
> +	}
> +
> +	if (dma_iova_try_alloc(dev, &addrs->state, 0, size)) {
> +		for (i =3D 0; i < nr_ranges; i++) {
> +			ret =3D dma_iova_link(dev, &addrs->state,
> +					    ranges[i].paddr, mapped,
> +					    ranges[i].len, dir, addrs->attrs);
> +			if (ret)
> +				goto err_iova;
> +			mapped +=3D ranges[i].len;
> +		}
> +		ret =3D dma_iova_sync(dev, &addrs->state, 0, mapped);
> +		if (ret)
> +			goto err_iova;
> +		addrs->ranges[0].addr =3D addrs->state.addr;
> +		addrs->ranges[0].len =3D mapped;
> +		addrs->nr_ranges =3D 1;
> +		goto out;
> +	}

[Severity: Medium]
Does this over-allocate addrs on the IOMMU path?  When dma_iova_try_alloc()
succeeds, all nr_ranges segments coalesce into a single IOVA entry
(addrs->nr_ranges =3D 1), while the full nr_ranges allocation stays pinned
until dma_shared_buf_unmap() frees it.

For a fragmented 1 GiB buffer of 4 KiB pages (262,144 ranges), this falls
back to vmalloc and pins ~4 MiB of unused memory per mapping when only one
range entry is needed.  Unsupported pci_p2pdma_map_type() results also
allocate and zero addrs only to free it immediately.

Checking pci_p2pdma_map_type() and calling dma_iova_try_alloc() with a local
struct dma_iova_state before kvzalloc() (as dma_buf_phys_vec_to_sgt() does)
would size addrs to 1 entry on the IOVA path and skip allocation when P2P
routing is unsupported.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D3
