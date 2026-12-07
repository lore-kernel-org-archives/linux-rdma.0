Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671223;
	b=WhUH4nn78N+EL9/2xr3oQX1QYM8Cth8SD5C46hv6lAboX1oRJyiyYaOtTqKxHnOQS+q4
	 GWmC8qakPtvGbzPwv6Csj8G5FNHA9/n9zRRNMSXg+s2CoKOO3ZbcEQIVoM4OHM4dK3zMk
	 UqxWrVNWWg1R4NnCgo3ZJ6/u2/CJyV1uQ1xKQBfuA4knTLbXACqFSncaUVG/pj2OSoIvH
	 2Rf8KQAPw/WqT9gEF0U+BIbSw/bLyzyrm8XvSav9sAC2z9oIR7bvNNI/x61ksbJuOZbrl
	 MqPU4XpxjcJhhHE9ey2Fqa0NQiNuMnMSgVG5KVZNPABLE3xxICaXXgyS1VpJqpWiEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671223;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8F5ofoIr23qFV8dOKHnheE99WBcPRtkAPUv3+MEJwVs=;
	b=vr05YUaDoHfbFn/1UdXMi0dsmTw65e5TP2KrIkVXAdGmXONjmi5rpfF9T9ijV8M5vP1t
	 KBBQcZBRu5zlIUgAMJaynE8ak5A/5NNgzfbtt5NciHgm1hJX2qF5MxTKgfrx8zVaE7f+M
	 wBzQiFb/dHmO6Zo8ghIyyb93SnaLvvT93v+0Nkv3OU9KP2TldwFvxG5OSfjbfw3KeQmOr
	 WtT5/tVEpwqVV/djTbkTzoLeNDMM51s44mBIEYw4LsaAGUuUEzvYrOg5r4l7NOHIHLqPV
	 GVBhmqGrJS6Ij5QXVhYrspMUK8tFMQcFiW1KLUsbU+roPa5w2KBAAGeKg1Csf8k9/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Cgjyl91I;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31E65606A330;
	Mon,  7 Dec 2026 19:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E65606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Cgjyl91I
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6916D1476;
	Mon,  7 Dec 2026 11:20:19 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 36D563F7B4;
	Mon,  7 Dec 2026 11:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796671222; bh=C2Na7JjOtDkXuXgxagsvCTrPuMwv5KnjwkRVnil5V/c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Cgjyl91IwrTxfxCDcQisaT3qsPLWtZhFVf6Fb0NcV4RKejqNIvxvqyVDESNIWfmcE
	 HbcRzyTVo7bNUvItEPx9vrYxwM4mZDUmpIMh3kLNv8UCY2yUYQb/i212XRaW7H4eGU
	 6heHTOzdwNETo+x+l3CN0BQYDUtgx+sbr32j6r8g=
Message-ID: <745926e2-3a17-4695-9590-b1c94095f273@arm.com>
Date: Mon, 7 Dec 2026 19:20:13 +0000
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
Subject: Re: [PATCH RFC 03/16] dma-shared-buf: Add dma_shared_buf_iommu_map()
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
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-3-b672717c7fc9@nvidia.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-3-b672717c7fc9@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 7:06 am, Alistair Popple wrote:
> dma_shared_buf_map() maps a dma_shared_buf for a device through the DMA
> API. However a caller such as iommufd manages IOMMU domains itself and
> has no device to map for. It needs the memory a dma_shared_buf describes
> programmed into a domain at an IOVA of its choosing.
> 
> Add dma_shared_buf_iommu_map() to map a window of a dma_shared_buf into
> an IOMMU domain. The window is mapped IOMMU_MMIO when the dma_shared_buf
> has a p2pdma provider. Nothing is left mapped if it fails. There is no
> matching unmap function as nothing is kept for the mapping, so the
> caller undoes it with iommu_unmap().

It would probably be worth making the guts of this into a general IOMMU 
API function to map an array of phys_vec, much like iommu_map_sg(). We 
already have a couple of other places that call iommu_map() in a loop 
over an array of addresses that should be easy enough to convert to 
phys_vecs to benefit.

Thanks,
Robin.

> Signed-off-by: Alistair Popple <apopple@nvidia.com>
> ---
>   drivers/dma-buf/dma-shared-buf.c | 71 ++++++++++++++++++++++++++++++++++++++++
>   include/linux/dma-shared-buf.h   |  4 +++
>   2 files changed, 75 insertions(+)
> 
> diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
> index 75ab08828ee8..d5d179b771f2 100644
> --- a/drivers/dma-buf/dma-shared-buf.c
> +++ b/drivers/dma-buf/dma-shared-buf.c
> @@ -4,6 +4,7 @@
>    * be mapped for whichever device needs to access it.
>    */
>   #include <linux/dma-shared-buf.h>
> +#include <linux/iommu.h>
>   #include <linux/overflow.h>
>   #include <linux/pci-p2pdma.h>
>   #include <linux/slab.h>
> @@ -136,3 +137,73 @@ void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
>   	}
>   	kvfree(addrs);
>   }
> +
> +/**
> + * dma_shared_buf_iommu_map - Map a window of a dma_shared_buf into an IOMMU
> + *                            domain
> + * @shared_buf: The memory to map
> + * @domain: The domain to program
> + * @iova: Where in @domain the window starts
> + * @offset: Where in @shared_buf the window starts
> + * @size: Length of the window
> + * @prot: IOMMU_READ/IOMMU_WRITE/... for the mapping. IOMMU_MMIO is added
> + *        and IOMMU_CACHE removed when @shared_buf is MMIO.
> + * @gfp: Allocation flags for the page tables
> + *
> + * For a caller managing an IOMMU domain itself rather than mapping for a
> + * device. Nothing is left mapped on failure and nothing of @shared_buf is
> + * referenced once this returns. The caller undoes the mapping with
> + * iommu_unmap().
> + *
> + * Returns: 0 on success, -EINVAL if the window is outside @shared_buf, or the
> + * error from iommu_map().
> + */
> +int dma_shared_buf_iommu_map(const struct dma_shared_buf *shared_buf,
> +			     struct iommu_domain *domain, unsigned long iova,
> +			     size_t offset, size_t size, int prot, gfp_t gfp)
> +{
> +	unsigned long start_iova = iova;
> +	const struct phys_vec *vec;
> +	size_t i;
> +	int ret;
> +
> +	if (offset >= shared_buf->size || size > shared_buf->size - offset)
> +		return -EINVAL;
> +
> +	if (shared_buf->provider) {
> +		prot &= ~IOMMU_CACHE;
> +		prot |= IOMMU_MMIO;
> +	}
> +
> +	/* Seek to the range holding @offset, then map up to @size bytes */
> +	for (i = 0, vec = shared_buf->ranges; i < shared_buf->nr_ranges;
> +	     i++, vec++) {
> +		size_t len;
> +
> +		if (offset >= vec->len) {
> +			offset -= vec->len;
> +			continue;
> +		}
> +		if (!size)
> +			break;
> +
> +		len = min(size, vec->len - offset);
> +		ret = iommu_map(domain, iova, vec->paddr + offset, len, prot,
> +				gfp);
> +		if (ret)
> +			goto err_unmap;
> +		iova += len;
> +		size -= len;
> +		offset = 0;
> +	}
> +	if (WARN_ON(size)) {
> +		ret = -EINVAL;
> +		goto err_unmap;
> +	}
> +	return 0;
> +
> +err_unmap:
> +	if (iova != start_iova)
> +		iommu_unmap(domain, start_iova, iova - start_iova);
> +	return ret;
> +}
> diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
> index 53f506e0cc85..2a3f6297d23f 100644
> --- a/include/linux/dma-shared-buf.h
> +++ b/include/linux/dma-shared-buf.h
> @@ -9,6 +9,7 @@
>   #include <linux/dma-mapping.h>
>   #include <linux/types.h>
>   
> +struct iommu_domain;
>   struct p2pdma_provider;
>   
>   /**
> @@ -73,5 +74,8 @@ dma_shared_buf_map(struct device *dev, const struct dma_shared_buf *shared_buf,
>   		   enum dma_data_direction dir);
>   void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
>   			  enum dma_data_direction dir);
> +int dma_shared_buf_iommu_map(const struct dma_shared_buf *shared_buf,
> +			     struct iommu_domain *domain, unsigned long iova,
> +			     size_t offset, size_t size, int prot, gfp_t gfp);
>   
>   #endif /* _LINUX_DMA_SHARED_BUF_H */
> 

