Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001060;
	b=dOhGc+OAvMKytw1cGEguBx7AZKgH8J8CfFmTJelR7B7wKaUcK3Vz+SX3/YJ/ApEg8w6g
	 37l3Ahvl7LWThnssYtYKvn2RNo3ptrH2A8nIbcSxFIW/RxzgOZhg3AKXwv2aQGlgkacFH
	 hHShE3EbsyDIOGQy+zWwNQ/9f7wmgjiyKVUkW2v73oFDl6ee+cu7IaR6ZCikm95TUcBoe
	 C6lq7rQct14+Cocd71TE/JjAF1dWXvqD5GVbL3GUmNvVEs8t7Ms4no/vre3yrZ2ucke3/
	 dOm9+5h79M6tPtzA5AUg5jN8BwwZYExEQVeei/Pr8iIZWxEgotzzCEA08YYMRBh71rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001060;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hpbR6lJiDebmr2z/X1nj6h2dZSRJDJqm1NQLnPdWVXw=;
	b=A1QNo31PTEJxe2fR5dc8uUq4KTFgHkBcsvUBsUn7te+GOnFe47dKiXzeXlOk6264Fn+W
	 pMFDxVarLEPhmusVMTAX2IbcYZ+5l0kp3AFpVhtOW627Rq9j3n+MlpBSKKDeoK0ESYEnE
	 0wTDaGHGiP6KVer5OqOzpedSfYe7qlPJbws/ewRizLxCoz4n0stfXyQVYGY9RlUrDwUro
	 VAsNzD/OF36VlRDNeImxD4BUWjKVWoUUmGcLbnGwk8L0yC1HGJAiHp52tdesiqxEBWLbL
	 D4yrexnizEw+DO9t7QjJ+OulOuHCanCOZ4stYp9k5mFUcex3MEIqRjTw0zUpxuFEpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BuvKxqRb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1ADDE606A325;
	Fri, 11 Dec 2026 14:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADDE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BuvKxqRb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 75D931476;
	Fri, 11 Dec 2026 06:57:35 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 82FD23F632;
	Fri, 11 Dec 2026 06:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797001058; bh=d+rYLpEMUrWKty2ee1Gfh9EVB/QeWA/+R64pDAsQheU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=BuvKxqRb+Urvhr+JXiddK6ak5HmeD1wi6DxAyjxZSW/5LZJ1/tGHoTRYB7s7hksgO
	 cyaaCoPhfR7CMWJZfGcXENooo1EDsNR6dqcsmWASSFwHLiRA27NeBFbd1LbWV1clcS
	 dtgwGZ+BsRB1QcnVxWz2EU+yftB9hdgHtiPuzs6s=
Message-ID: <b83bafe1-0ed8-48c5-b498-e1710fda766d@arm.com>
Date: Fri, 11 Dec 2026 14:57:30 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/17] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>,
 Karol Wachowski <karol.wachowski@linux.intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alex Williamson <alex@shazbot.org>, Kevin Tian <kevin.tian@intel.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, intel-xe@lists.freedesktop.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-hardening@vger.kernel.org, kvm@vger.kernel.org, iommu@lists.linux.dev,
 Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>,
 Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com,
 Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling
 <felix.kuehling@amd.com>, jhubbard@nvidia.com,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com,
 Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-3-7bb2331c1de5@nvidia.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261211-dmabuf_shared_buf-v1-3-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 8:31 am, Alistair Popple wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
> 
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
> 
> Add dma-shared-buf as a library of mapping helpers for exporters to
> call. An exporter passes the physical ranges of its memory to the helper
> for the type of mapping the importer wants. The helper maps the ranges
> and returns a struct dma_shared_buf holding the result, which is opaque
> to both exporters and importers. The exporter returns that for the
> importer and frees it with dma_shared_buf_unmap() once the importer is
> done. The mapping types are separate bits so that an importer can pass a
> mask of the ones it accepts.
> 
> System memory and MMIO are separate types so that an importer can
> explicitly opt in to supporting MMIO. The first two types are lists of
> DMA addresses for the importing device. dma_shared_buf_map_dma_list()
> maps system memory and dma_shared_buf_map_p2p_dma_list() maps PCI MMIO
> using the PCI peer-to-peer core, and the importer reads either as a
> struct dma_addr_list with dma_shared_buf_dma_list().
> 
> This allows dma-buf exporters to use common logic to create mappings
> instead of open-coding them which is hard to get right, especially for
> P2P cases with complex routing and IOMMU requirements.

Do we also need corresponding sync abstractions for 
{begin,end}_cpu_access? Other than that, and the minor question of 
whether it might be worth having another dedicated struct to encapsulate 
a phys_vec list and any common attributes of the backing memory, for 
ease of passing those around, the general shape of this looks pretty 
resaonable to me.

Cheers,
Robin.

> The exporter remains the one doing the mapping and owns the result, so
> it decides what types it supports for each importer. However the
> definition of the shared dma-shared-buf object is private to prevent
> exporters accessing private importer context and vice-versa.
> 
> Signed-off-by: Alistair Popple <apopple@nvidia.com>
> 
> ---
> 
> This is supposed to be used as a library for dma-buf exporters/importers
> so could be moved. I don't love the name so happy for suggestions or
> alternatives.
> ---
>   MAINTAINERS                      |  11 ++
>   drivers/dma-buf/Makefile         |   3 +-
>   drivers/dma-buf/dma-shared-buf.c | 338 +++++++++++++++++++++++++++++++++++++++
>   include/linux/dma-shared-buf.h   |  85 ++++++++++
>   4 files changed, 436 insertions(+), 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 84cb98ef4c49..51f98d9a2992 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7954,6 +7954,17 @@ F:	include/linux/dma-heap.h
>   F:	include/uapi/linux/dma-heap.h
>   F:	tools/testing/selftests/dmabuf-heaps/
>   
> +DMA-BUF SHARED BUFFER HELPERS
> +M:	Alistair Popple <apopple@nvidia.com>
> +L:	dri-devel@lists.freedesktop.org
> +L:	linux-media@vger.kernel.org
> +L:	linaro-mm-sig@lists.linaro.org (moderated for non-subscribers)
> +S:	Maintained
> +T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
> +F:	drivers/dma-buf/dma-shared-buf-priv.h
> +F:	drivers/dma-buf/dma-shared-buf.c
> +F:	include/linux/dma-shared-buf.h
> +
>   DMC FREQUENCY DRIVER FOR SAMSUNG EXYNOS5422
>   M:	Lukasz Luba <lukasz.luba@arm.com>
>   L:	linux-pm@vger.kernel.org
> diff --git a/drivers/dma-buf/Makefile b/drivers/dma-buf/Makefile
> index 523731b0f83e..ea24bd1bd75c 100644
> --- a/drivers/dma-buf/Makefile
> +++ b/drivers/dma-buf/Makefile
> @@ -1,6 +1,7 @@
>   # SPDX-License-Identifier: GPL-2.0-only
>   obj-y := dma-buf.o dma-fence.o dma-fence-array.o dma-fence-chain.o \
> -	 dma-fence-unwrap.o dma-resv.o dma-buf-mapping.o dma-buf-io.o
> +	 dma-fence-unwrap.o dma-resv.o dma-buf-mapping.o dma-buf-io.o \
> +	 dma-shared-buf.o
>   obj-$(CONFIG_DMABUF_HEAPS)	+= dma-heap.o
>   obj-$(CONFIG_DMABUF_HEAPS)	+= heaps/
>   obj-$(CONFIG_SYNC_FILE)		+= sync_file.o
> diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
> new file mode 100644
> index 000000000000..e89c724753eb
> --- /dev/null
> +++ b/drivers/dma-buf/dma-shared-buf.c
> @@ -0,0 +1,338 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Helpers for exporters to map a buffer described as a list of physical
> + * ranges, and for importers to access the result.
> + */
> +#include <linux/dma-shared-buf.h>
> +#include <linux/export.h>
> +#include <linux/overflow.h>
> +#include <linux/pci-p2pdma.h>
> +#include <linux/slab.h>
> +
> +/**
> + * struct dma_shared_buf - A buffer mapped for an importer
> + * @type: What type the buffer was mapped as
> + * @dev: The importing device
> + * @dir: Direction of the DMA transfer
> + * @addrs: The DMA addresses the memory was mapped to, used by the DMA list
> + *         types
> + *
> + * Represents a mapping for use with the dma-shared-buf API. Allocated by an
> + * exporter when a mapping is created for a specific @type and freed by the
> + * exporter when the mapping is destroyed. Generally allocated from the map()
> + * callback and returned to the importer to obtain the mapping results using
> + * the @type helper.
> + *
> + * Defined here to keep its contents private to the dma-shared-buf API.
> + */
> +struct dma_shared_buf {
> +	enum dma_shared_buf_type type;
> +	struct device *dev;
> +	enum dma_data_direction dir;
> +	struct dma_addr_list *addrs;
> +};
> +
> +/**
> + * dma_shared_buf_type - The type a mapping was mapped as
> + * @shared_buf: The mapping
> + *
> + * Used by importers to determine what type the exporter mapped and therefore
> + * which helper to access the result with.
> + *
> + * Returns: the type.
> + */
> +enum dma_shared_buf_type
> +dma_shared_buf_type(const struct dma_shared_buf *shared_buf)
> +{
> +	return shared_buf->type;
> +}
> +EXPORT_SYMBOL_NS_GPL(dma_shared_buf_type, "DMA_BUF");
> +
> +/*
> + * Used to allocate and initialise a shared buffer with importing device
> + * fields.
> + */
> +static struct dma_shared_buf *
> +dma_shared_buf_alloc(enum dma_shared_buf_type type, struct device *dev,
> +		     enum dma_data_direction dir)
> +{
> +	struct dma_shared_buf *shared_buf;
> +
> +	shared_buf = kzalloc_obj(*shared_buf);
> +	if (!shared_buf)
> +		return ERR_PTR(-ENOMEM);
> +
> +	shared_buf->type = type;
> +	shared_buf->dev = dev;
> +	shared_buf->dir = dir;
> +	return shared_buf;
> +}
> +
> +/* The total length of @ranges */
> +static int phys_vec_size(const struct phys_vec *ranges, size_t nr_ranges,
> +			 size_t *size)
> +{
> +	size_t i;
> +
> +	*size = 0;
> +	for (i = 0; i < nr_ranges; i++)
> +		if (check_add_overflow(*size, ranges[i].len, size))
> +			return -EOVERFLOW;
> +	return 0;
> +}
> +
> +/*
> + * Map ranges for the importing device. Ranges with a p2pdma @provider go where
> + * the P2P core directs them. Mapped through the host bridge like system memory
> + * with DMA_ATTR_MMIO except for bus addresses which don't need mapping. Ranges
> + * are linked into a single IOVA when the device has one or mapped one by one
> + * otherwise.
> + */
> +static int dma_shared_buf_map_addrs(struct dma_shared_buf *shared_buf,
> +				    struct p2pdma_provider *provider,
> +				    const struct phys_vec *ranges,
> +				    size_t nr_ranges, unsigned long attrs)
> +{
> +	enum dma_data_direction dir = shared_buf->dir;
> +	struct device *dev = shared_buf->dev;
> +	struct dma_addr_list *addrs;
> +	size_t mapped = 0;
> +	size_t size;
> +	size_t i;
> +	int ret;
> +
> +	if (WARN_ON(!nr_ranges || nr_ranges > UINT_MAX))
> +		return -EINVAL;
> +
> +	ret = phys_vec_size(ranges, nr_ranges, &size);
> +	if (ret)
> +		return ret;
> +
> +	addrs = kvzalloc(struct_size(addrs, ranges, nr_ranges), GFP_KERNEL);
> +	if (!addrs)
> +		return -ENOMEM;
> +	addrs->size = size;
> +	addrs->nr_ranges = nr_ranges;
> +	addrs->attrs = attrs;
> +
> +	if (provider) {
> +		switch (pci_p2pdma_map_type(provider, dev)) {
> +		case PCI_P2PDMA_MAP_BUS_ADDR:
> +			for (i = 0; i < nr_ranges; i++) {
> +				addrs->ranges[i].addr =
> +					pci_p2pdma_bus_addr_map(provider,
> +								ranges[i].paddr);
> +				addrs->ranges[i].len = ranges[i].len;
> +			}
> +			addrs->bus_addr = true;
> +			goto out;
> +		case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
> +			addrs->attrs |= DMA_ATTR_MMIO;
> +			break;
> +		default:
> +			ret = -EINVAL;
> +			goto err_free;
> +		}
> +	}
> +
> +	if (dma_iova_try_alloc(dev, &addrs->state, 0, size)) {
> +		for (i = 0; i < nr_ranges; i++) {
> +			ret = dma_iova_link(dev, &addrs->state,
> +					    ranges[i].paddr, mapped,
> +					    ranges[i].len, dir, addrs->attrs);
> +			if (ret)
> +				goto err_iova;
> +			mapped += ranges[i].len;
> +		}
> +		ret = dma_iova_sync(dev, &addrs->state, 0, mapped);
> +		if (ret)
> +			goto err_iova;
> +		addrs->ranges[0].addr = addrs->state.addr;
> +		addrs->ranges[0].len = mapped;
> +		addrs->nr_ranges = 1;
> +		goto out;
> +	}
> +
> +	for (i = 0; i < nr_ranges; i++) {
> +		dma_addr_t addr = dma_map_phys(dev, ranges[i].paddr,
> +					       ranges[i].len, dir,
> +					       addrs->attrs);
> +
> +		ret = dma_mapping_error(dev, addr);
> +		if (ret)
> +			goto err_unmap;
> +		addrs->ranges[i].addr = addr;
> +		addrs->ranges[i].len = ranges[i].len;
> +	}
> +out:
> +	shared_buf->addrs = addrs;
> +	return 0;
> +
> +err_unmap:
> +	while (i--)
> +		dma_unmap_phys(dev, addrs->ranges[i].addr, addrs->ranges[i].len,
> +			       dir, addrs->attrs);
> +	goto err_free;
> +err_iova:
> +	dma_iova_destroy(dev, &addrs->state, mapped, dir, addrs->attrs);
> +err_free:
> +	kvfree(addrs);
> +	return ret;
> +}
> +
> +static void dma_shared_buf_unmap_addrs(struct dma_shared_buf *shared_buf,
> +				       bool skip_cpu_sync)
> +{
> +	enum dma_data_direction dir = shared_buf->dir;
> +	struct dma_addr_list *addrs = shared_buf->addrs;
> +	struct device *dev = shared_buf->dev;
> +	unsigned long attrs = addrs->attrs;
> +	unsigned int i;
> +
> +	if (skip_cpu_sync)
> +		attrs |= DMA_ATTR_SKIP_CPU_SYNC;
> +	else
> +		attrs &= ~DMA_ATTR_SKIP_CPU_SYNC;
> +
> +	if (addrs->bus_addr) {
> +		; /* Bus addresses don't need unmapping */
> +	} else if (dma_use_iova(&addrs->state)) {
> +		dma_iova_destroy(dev, &addrs->state, addrs->size, dir, attrs);
> +	} else {
> +		for (i = 0; i < addrs->nr_ranges; i++)
> +			dma_unmap_phys(dev, addrs->ranges[i].addr,
> +				       addrs->ranges[i].len, dir, attrs);
> +	}
> +	kvfree(addrs);
> +	shared_buf->addrs = NULL;
> +}
> +
> +/* Allocate a mapping of @type holding the DMA addresses of @ranges */
> +static struct dma_shared_buf *
> +dma_shared_buf_map_list(enum dma_shared_buf_type type, struct device *dev,
> +			enum dma_data_direction dir,
> +			struct p2pdma_provider *provider,
> +			const struct phys_vec *ranges, size_t nr_ranges,
> +			unsigned long attrs)
> +{
> +	struct dma_shared_buf *shared_buf;
> +	int ret;
> +
> +	shared_buf = dma_shared_buf_alloc(type, dev, dir);
> +	if (IS_ERR(shared_buf))
> +		return shared_buf;
> +
> +	ret = dma_shared_buf_map_addrs(shared_buf, provider, ranges, nr_ranges,
> +				       attrs);
> +	if (ret) {
> +		kfree(shared_buf);
> +		return ERR_PTR(ret);
> +	}
> +	return shared_buf;
> +}
> +
> +/**
> + * dma_shared_buf_map_dma_list - Map system memory to a list of DMA addresses
> + * @dev: The importing device
> + * @dir: Direction of the DMA transfer
> + * @ranges: The physical ranges of the memory, in order
> + * @nr_ranges: Number of entries in @ranges
> + * @attrs: DMA attributes to map with, eg. DMA_ATTR_SKIP_CPU_SYNC when the
> + *         exporter looks after CPU cache synchronisation itself
> + *
> + * Called by an exporter to allocate and map the dma-shared-buf to the provided
> + * ranges when the importer accepts a DMA_SHARED_BUF_DMA_LIST. Freed by the
> + * exporter with dma_shared_buf_unmap(). The importer reads the DMA addresses
> + * to program into hardware from the mapping with dma_shared_buf_dma_list().
> + *
> + * Only for system memory. Buffers exported as PCI MMIO use one of the P2P
> + * types instead if the importer accepts one.
> + *
> + * Returns: the mapping to return to an importer or an ERR_PTR on error.
> + */
> +struct dma_shared_buf *
> +dma_shared_buf_map_dma_list(struct device *dev, enum dma_data_direction dir,
> +			    const struct phys_vec *ranges, size_t nr_ranges,
> +			    unsigned long attrs)
> +{
> +	return dma_shared_buf_map_list(DMA_SHARED_BUF_DMA_LIST, dev, dir, NULL,
> +				       ranges, nr_ranges, attrs);
> +}
> +EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_dma_list, "DMA_BUF");
> +
> +/**
> + * dma_shared_buf_map_p2p_dma_list - Map PCI MMIO to a list of DMA addresses
> + * @dev: The importing device
> + * @dir: Direction of the DMA transfer
> + * @provider: The p2pdma provider of all of @ranges
> + * @ranges: The physical ranges of the MMIO, in order
> + * @nr_ranges: Number of entries in @ranges
> + *
> + * The P2P version of a DMA_SHARED_BUF_DMA_LIST. Exporters call this when the
> + * importer can accept a DMA_SHARED_BUF_P2P_DMA_LIST type for peer to peer DMA.
> + * The PCI P2P core decides based on @provider and importing @dev whether to
> + * route via host bridge or directly.
> + *
> + * Only for MMIO. An exporter buffer in system memory must map via one of the
> + * system memory types.
> + *
> + * Returns: the mapping to return to an importer or an ERR_PTR on error.
> + */
> +struct dma_shared_buf *
> +dma_shared_buf_map_p2p_dma_list(struct device *dev, enum dma_data_direction dir,
> +				struct p2pdma_provider *provider,
> +				const struct phys_vec *ranges, size_t nr_ranges)
> +{
> +	if (WARN_ON(!provider))
> +		return ERR_PTR(-EINVAL);
> +
> +	return dma_shared_buf_map_list(DMA_SHARED_BUF_P2P_DMA_LIST, dev, dir,
> +				       provider, ranges, nr_ranges, 0);
> +}
> +EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_dma_list, "DMA_BUF");
> +
> +/**
> + * dma_shared_buf_unmap - Unmap and free a mapping
> + * @shared_buf: The mapping to unmap
> + * @skip_cpu_sync: True to unmap with DMA_ATTR_SKIP_CPU_SYNC, false to have the
> + *                 DMA API synchronise the CPU caches or bounce buffers
> + *
> + * Called by an exporter from its unmap() callback to unmap and free a mapping
> + * returned by one of the dma_shared_buf_map helpers. Only affects the DMA list
> + * and sg_table types. Exporters which map with DMA_ATTR_SKIP_CPU_SYNC and
> + * synchronise with begin_cpu_access() and end_cpu_access() instead should pass
> + * true.
> + */
> +void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf, bool skip_cpu_sync)
> +{
> +	switch (shared_buf->type) {
> +	case DMA_SHARED_BUF_DMA_LIST:
> +	case DMA_SHARED_BUF_P2P_DMA_LIST:
> +		dma_shared_buf_unmap_addrs(shared_buf, skip_cpu_sync);
> +		break;
> +	}
> +	kfree(shared_buf);
> +}
> +EXPORT_SYMBOL_NS_GPL(dma_shared_buf_unmap, "DMA_BUF");
> +
> +/**
> + * dma_shared_buf_dma_list - Get the DMA address list of a mapping
> + * @shared_buf: A DMA_SHARED_BUF_DMA_LIST or DMA_SHARED_BUF_P2P_DMA_LIST
> + *              mapping returned by dma_buf_map_shared_buf()
> + *
> + * Used by importers to obtain the DMA addresses to program into hardware. The
> + * addresses are in the DMA address space of the importing device and are
> + * valid until @shared_buf is unmapped.
> + *
> + * Returns: the list of DMA addresses.
> + */
> +const struct dma_addr_list *
> +dma_shared_buf_dma_list(const struct dma_shared_buf *shared_buf)
> +{
> +	if (WARN_ON(shared_buf->type != DMA_SHARED_BUF_DMA_LIST &&
> +		    shared_buf->type != DMA_SHARED_BUF_P2P_DMA_LIST))
> +		return NULL;
> +
> +	return shared_buf->addrs;
> +}
> +EXPORT_SYMBOL_NS_GPL(dma_shared_buf_dma_list, "DMA_BUF");
> diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
> new file mode 100644
> index 000000000000..69ed6d09ee4e
> --- /dev/null
> +++ b/include/linux/dma-shared-buf.h
> @@ -0,0 +1,85 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Helpers for exporters to map a buffer described as a list of physical
> + * ranges, and for importers to access the result.
> + */
> +#ifndef _LINUX_DMA_SHARED_BUF_H
> +#define _LINUX_DMA_SHARED_BUF_H
> +
> +#include <linux/bits.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/types.h>
> +
> +struct device;
> +struct dma_shared_buf;
> +struct p2pdma_provider;
> +
> +/**
> + * struct dma_addr_list - A list of DMA address ranges for a device
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @bus_addr: True when @ranges are PCI bus addresses
> + * @state: IOVA state, used when the ranges were linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @ranges: The DMA addresses of the buffer, in order
> + *
> + * Represents a buffer mapped for an importing device. Created by
> + * dma_shared_buf_map_dma_list() and dma_shared_buf_map_p2p_dma_list() and
> + * obtained by importers with dma_shared_buf_dma_list(). Importers only use
> + * @size, @nr_ranges and @ranges. The other fields are private to the
> + * dma-shared-buf API.
> + */
> +struct dma_addr_list {
> +	size_t size;
> +	unsigned int nr_ranges;
> +	bool bus_addr;
> +	struct dma_iova_state state;
> +	unsigned long attrs;
> +	struct dma_vec ranges[] __counted_by(nr_ranges);
> +};
> +
> +/**
> + * enum dma_shared_buf_type - The types a buffer can be mapped as
> + * @DMA_SHARED_BUF_DMA_LIST: System memory mapped as a struct dma_addr_list
> + *                            for the importing device. Mapped by exporters
> + *                            with dma_shared_buf_map_dma_list() and accessed
> + *                            by importers with dma_shared_buf_dma_list().
> + * @DMA_SHARED_BUF_P2P_DMA_LIST: The P2P version of DMA_SHARED_BUF_DMA_LIST
> + *                                for PCI MMIO. Mapped by exporters with
> + *                                dma_shared_buf_map_p2p_dma_list() and
> + *                                accessed by importers with
> + *                                dma_shared_buf_dma_list().
> + *
> + * Each type is a separate bit so importers can pass a mask of the types they
> + * accept to dma_buf_map_shared_buf(). The exporter maps one of the accepted
> + * types in its map() callback, or fails if it can't map any of them, and the
> + * importer determines which type was mapped with dma_shared_buf_type().
> + *
> + * A buffer is either system memory or PCI MMIO when it is mapped, so an
> + * importer able to handle both must accept both a system memory type and its
> + * P2P version.
> + */
> +enum dma_shared_buf_type {
> +	DMA_SHARED_BUF_DMA_LIST		= BIT(0),
> +	DMA_SHARED_BUF_P2P_DMA_LIST	= BIT(2),
> +};
> +
> +/* Helpers for exporters to map a buffer from their map() callback */
> +struct dma_shared_buf *
> +dma_shared_buf_map_dma_list(struct device *dev, enum dma_data_direction dir,
> +			    const struct phys_vec *ranges, size_t nr_ranges,
> +			    unsigned long attrs);
> +struct dma_shared_buf *
> +dma_shared_buf_map_p2p_dma_list(struct device *dev, enum dma_data_direction dir,
> +				struct p2pdma_provider *provider,
> +				const struct phys_vec *ranges, size_t nr_ranges);
> +void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf,
> +			  bool skip_cpu_sync);
> +
> +/* Helpers for importers to access what dma_buf_map_shared_buf() returned */
> +enum dma_shared_buf_type
> +dma_shared_buf_type(const struct dma_shared_buf *shared_buf);
> +const struct dma_addr_list *
> +dma_shared_buf_dma_list(const struct dma_shared_buf *shared_buf);
> +
> +#endif /* _LINUX_DMA_SHARED_BUF_H */
> 

