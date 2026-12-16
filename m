Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418415;
	b=HRDx4cw/p8v1w6MJvY6qS+ZF7qGO/id/lJgSoK43V3v235vcjHdYknTknSgTIVSg45tW
	 2caZpKsvIgst7njRNaHMZEQow5TDGrYxRPh4y7HEFQl6aVXlTtxnb54qkAyOs4GXs3zTp
	 jD/1hsc/hdfCiM2ZubpJgdeVW3Hkljl1IFc1XsNHW3jSKm7c9uHQAsHQYCiUkX0hfeMxI
	 ULSoBoM9xX37fzTEhivA8SjAUFCaZRzElBGRAlrB3awvvMyl/an5iXrZ4rozQ4gvb27rR
	 Mu//vif8zbHpC0K8syhzj4IocQ6Qg8Ys3y7L6o+diTzkyQJHCZoduYTnBl12OB0zxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GlIpZB89Gb/ITjXwJLcfjnxxjOkLtgEOTVhxxaY1UAQ=;
	b=FaQ8lm7MNRdGRlUgMQv+WU0ps/52sE3/UFRTOguFbLlibpzKWsE4XwOyqbQuPPbS1q47
	 1D18gqRfORM1R/tfNLsKZsOAJqQphV08JLoKPJD7ArStmhy0pkh4dXYYLaHPPcdx4A1V3
	 HG+A5XDFX8I8dnCI71xA2lmKbXsHW5xA8E8Qwg8eLR7q7zUNbPmVbuz62XbJpox7aJe5M
	 k85F4xVKF8U34Tsuwuehe1p9uaVZl1AwBiE6LypAAGa7EKd1uD/+tN9nS9UhIGuOYRjWI
	 cj6pF21Dch4j+mWXeUAYPrGOOoWcNeSnB+45X4HwC5hsqQZHuuK75GYflzs1TiAFE6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hqfln1v4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97715606A33A;
	Wed, 16 Dec 2026 10:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hqfln1v4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 664CB1F00936;
	Wed, 16 Dec 2026 10:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418415;
	bh=GlIpZB89Gb/ITjXwJLcfjnxxjOkLtgEOTVhxxaY1UAQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hqfln1v4LTn3FAOO6XryTG30si7A6lsM7GONQNpwO8JisdVNMCaSlPVnMW27NuX24
	 cXHh0EO/DtoidGiuY2HgsX+Dx7U7Aq3xVGvy926hbtS2vadVyTUKvoH5NfffqB5ZrV
	 c97D34JZfQ4ERgnd1n7Pdm4GT0mJn7lfpex31E0XYENJtvOtqcwYa8NUDmpbgruIzO
	 iNAJLT1OwHHQMlhuD/wof9VI4gwkcyxKR2Lnc3tAh1doHne8Pf4tB5IGTWngQ1ny61
	 twy6HTGWwurlkQBcgeuN5zs7bX7XdLnfF8nzFcMpirTjFZSbBGLm4Am+Ob5/z0YTrN
	 oPf1BRlcQiMVw==
Date: Wed, 16 Dec 2026 12:53:30 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: jgg@ziepe.ca, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jiri Pirko <jiri@nvidia.com>
Subject: Re: [for-next v6 4/5] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Message-ID: <20261216105330.GI32164@unreal>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
 <20261211092234.1169845-5-abhijit.gangurde@amd.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211092234.1169845-5-abhijit.gangurde@amd.com>

On Fri, Dec 11, 2026 at 02:52:33PM +0530, Abhijit Gangurde wrote:
> Userspace can now pass each enabled CQ ring to create_cq as a
> struct ib_uverbs_buffer_desc in a per-UDMA driver attribute, instead
> of only as a raw address in ionic_cq_req.
> 
> Register two optional UVERBS_ATTR_UMEM attributes,
> IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 and _1, on UVERBS_METHOD_CQ_CREATE
> through ibdev->driver_def. Support is advertised to userspace in the
> next patch, once the QP rings are handled as well.
> 
> For each UDMA index in udma_mask, ionic_cq_get_user_umem() pins the
> ring with ib_umem_get_attr() on the attribute for that index. The core
> resolves the descriptor, so the ring can be a virtual address or a
> dma-buf and the driver does not look inside it. req_cq->addr is not
> used when the attribute is present. Without the attribute the ring is
> pinned from req_cq->addr with DMA_FROM_DEVICE, as before.
> 
> A ring passed in the attribute must be exactly req_cq->size bytes, so
> the page table given to the device covers the ring and nothing else.
> Any other length is rejected with -EINVAL.
> 
> The ring page size is still chosen by ib_umem_find_best_pgoff() when
> the page table is built, so a dma-buf whose DMA segments are not page
> aligned is rejected with -EINVAL.
> 
> A ring passed as a virtual address descriptor is mapped
> DMA_BIDIRECTIONAL, because ib_umem_get_attr() derives the direction
> from the access flags. The core CQ helpers that map DMA_FROM_DEVICE
> only take UVERBS_ATTR_CREATE_CQ_BUF_UMEM, not a driver attribute.
> 
> An attribute for a UDMA index that is not in udma_mask is rejected
> with -EINVAL. The kernel admin CQ path passes no attribute bundle and
> is unchanged.
> 
> ionic_cq_req and ionic_cq_resp are not changed, so older providers
> continue to use the write command path.
> 
> Reviewed-by: Jiri Pirko <jiri@nvidia.com>
> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
> ---
>  MAINTAINERS                                   |  1 +
>  drivers/infiniband/hw/ionic/ionic_admin.c     |  2 +-
>  .../infiniband/hw/ionic/ionic_controlpath.c   | 57 ++++++++++++++++---
>  drivers/infiniband/hw/ionic/ionic_ibdev.c     | 17 ++++++
>  drivers/infiniband/hw/ionic/ionic_ibdev.h     |  2 +
>  include/uapi/rdma/ionic_user_ioctl_cmds.h     | 15 +++++
>  6 files changed, 85 insertions(+), 9 deletions(-)
>  create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h

<...>

> -	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
> -					req_cq->size, IB_ACCESS_LOCAL_WRITE);
> +	umem = ib_umem_get_attr(&dev->ibdev, attrs,
> +				ionic_cq_buf_attrs[udma_idx], req_cq->size,
> +				IB_ACCESS_LOCAL_WRITE);
>  	if (IS_ERR(umem))
>  		return PTR_ERR(umem);
>  
> +	if (!umem) {
> +		umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
> +						req_cq->addr, req_cq->size,
> +						IB_ACCESS_LOCAL_WRITE);

I see that you are passing slightly different parameters, and this, together
with the IS_ERR(), !umem dance, looks strange. Since
ib_umem_get_cq_buf_or_va() calls ib_umem_get_attr() internally, it would be
better to reorganize your data structures and control flow so that you only
need to call ib_umem_get_cq_buf_or_va().

Thanks
