Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777560;
	b=tj1y9OE97waoWKXqYT5hE+kA6dBzU8U7MRoK1SR/iRz2ct3A98I6zQoUerKTbPmhAfzZ
	 neI8pV4n7IK0AcNtBwuvPiDtEF8BoIrBV0SCYmeyv+knUk7R5IVAHb0WRROCvm2i4KZjp
	 3f/kSx8Og2qQNAxkNLmqc9FE3qV8qUEU1XpVsbTh+coHXEoHg2HZN5q/9B5MKfLWisOGZ
	 8qIBsbiIHt0gtiex0Tv8G6cmqyKZfbmN1W8cxj42GNvPmx+/0I8P2+p8JYRKxJsQi4HcR
	 eKqzqTnRc5dl2X8ejMfxlJcQwbIGZDejcZhns7ggdvsOnGPhR+PHhcz51hXLxZBhW4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777560;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RLGePSuvpaNs8l+uwTaRVV0v3x4ZpTsnJgkni7o+EXg=;
	b=DDvS4EzX0b9undi7uEOw5FkoJpTYLRFhH8QzeC79mwnTPXryauqIpu0+OEJX1UBNtz+4
	 WjLxdvvtp4WGndGaNOfTMIY/hNnuHR7mSySUMGIHK00ZvuZt/5jfTtdv5acURHUm0MTgN
	 Y5UPTsoDzlAcFxPM/FLsi1p2SJAFFxXtAbZLrCSJLrjrkcizuQ1rkKgw//ALmHfqD+Wvc
	 cZVd9e/SmzEL/4OVJg4wtZcq1fKGgpfzPwGZns89AvFoqtBNfnkAqf9IXbnttMxkktjoG
	 GoigQ69ZSnIyT+X8f/jROa5vTTwslS5XG4aZZbSuJBS1J7OHsfWjM0I05M+GKU/rqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3oe94ro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3A8606A31A;
	Sun, 20 Dec 2026 14:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3oe94ro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7C31F000D9;
	Sun, 20 Dec 2026 14:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777560;
	bh=RLGePSuvpaNs8l+uwTaRVV0v3x4ZpTsnJgkni7o+EXg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c3oe94ronP4CBcpMpXtAVnBDMn5HvUS7z4DP8irIbTJy847ZRuzfkobTm4IQqeefT
	 nOHZRhXnJFAxiJKXg7jcLsRDTaV3NM3hBkRzH5K3l++a33IFydZ9bgUTpeRpit2sYz
	 jHD6u7rP8pc+clkChg1FaAnCBEoEHWrfpC9SY93NdYiHjqFy6ZBj7a2JCMj53gXbeK
	 DP/Ls/1Gzus0QIas2Zb7rCqEWdC5YTNK+dgV7IKIGJrPUyl1YORFAA8YgOTvl79R/9
	 PtDQqRyXHShtmdFyVc7g/XGTiLhbgLrvWrA3S6K5h7jB7hvyLNdURQ54eOAmEqXtiC
	 57iF8O+OLavlw==
Date: Sun, 20 Dec 2026 16:39:16 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: jgg@ziepe.ca, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jiri Pirko <jiri@nvidia.com>
Subject: Re: [for-next v6 4/5] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Message-ID: <20261220143916.GH21659@unreal>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
 <20261211092234.1169845-5-abhijit.gangurde@amd.com>
 <20261216105330.GI32164@unreal>
 <5ec28079-5cb4-01b3-4b40-f5752f075660@amd.com>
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
In-Reply-To: <5ec28079-5cb4-01b3-4b40-f5752f075660@amd.com>

On Thu, Dec 17, 2026 at 09:49:59AM +0530, Abhijit Gangurde wrote:
> 
> On 12/16/26 16:23, Leon Romanovsky wrote:
> > On Fri, Dec 11, 2026 at 02:52:33PM +0530, Abhijit Gangurde wrote:
> > > Userspace can now pass each enabled CQ ring to create_cq as a
> > > struct ib_uverbs_buffer_desc in a per-UDMA driver attribute, instead
> > > of only as a raw address in ionic_cq_req.
> > > 
> > > Register two optional UVERBS_ATTR_UMEM attributes,
> > > IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 and _1, on UVERBS_METHOD_CQ_CREATE
> > > through ibdev->driver_def. Support is advertised to userspace in the
> > > next patch, once the QP rings are handled as well.
> > > 
> > > For each UDMA index in udma_mask, ionic_cq_get_user_umem() pins the
> > > ring with ib_umem_get_attr() on the attribute for that index. The core
> > > resolves the descriptor, so the ring can be a virtual address or a
> > > dma-buf and the driver does not look inside it. req_cq->addr is not
> > > used when the attribute is present. Without the attribute the ring is
> > > pinned from req_cq->addr with DMA_FROM_DEVICE, as before.
> > > 
> > > A ring passed in the attribute must be exactly req_cq->size bytes, so
> > > the page table given to the device covers the ring and nothing else.
> > > Any other length is rejected with -EINVAL.
> > > 
> > > The ring page size is still chosen by ib_umem_find_best_pgoff() when
> > > the page table is built, so a dma-buf whose DMA segments are not page
> > > aligned is rejected with -EINVAL.
> > > 
> > > A ring passed as a virtual address descriptor is mapped
> > > DMA_BIDIRECTIONAL, because ib_umem_get_attr() derives the direction
> > > from the access flags. The core CQ helpers that map DMA_FROM_DEVICE
> > > only take UVERBS_ATTR_CREATE_CQ_BUF_UMEM, not a driver attribute.
> > > 
> > > An attribute for a UDMA index that is not in udma_mask is rejected
> > > with -EINVAL. The kernel admin CQ path passes no attribute bundle and
> > > is unchanged.
> > > 
> > > ionic_cq_req and ionic_cq_resp are not changed, so older providers
> > > continue to use the write command path.
> > > 
> > > Reviewed-by: Jiri Pirko <jiri@nvidia.com>
> > > Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
> > > ---
> > >   MAINTAINERS                                   |  1 +
> > >   drivers/infiniband/hw/ionic/ionic_admin.c     |  2 +-
> > >   .../infiniband/hw/ionic/ionic_controlpath.c   | 57 ++++++++++++++++---
> > >   drivers/infiniband/hw/ionic/ionic_ibdev.c     | 17 ++++++
> > >   drivers/infiniband/hw/ionic/ionic_ibdev.h     |  2 +
> > >   include/uapi/rdma/ionic_user_ioctl_cmds.h     | 15 +++++
> > >   6 files changed, 85 insertions(+), 9 deletions(-)
> > >   create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h
> > <...>
> > 
> > > -	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
> > > -					req_cq->size, IB_ACCESS_LOCAL_WRITE);
> > > +	umem = ib_umem_get_attr(&dev->ibdev, attrs,
> > > +				ionic_cq_buf_attrs[udma_idx], req_cq->size,
> > > +				IB_ACCESS_LOCAL_WRITE);
> > >   	if (IS_ERR(umem))
> > >   		return PTR_ERR(umem);
> > > +	if (!umem) {
> > > +		umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
> > > +						req_cq->addr, req_cq->size,
> > > +						IB_ACCESS_LOCAL_WRITE);
> > I see that you are passing slightly different parameters, and this, together
> > with the IS_ERR(), !umem dance, looks strange. Since
> > ib_umem_get_cq_buf_or_va() calls ib_umem_get_attr() internally, it would be
> > better to reorganize your data structures and control flow so that you only
> > need to call ib_umem_get_cq_buf_or_va().
> > 
> > Thanks
> 
> ib_umem_get_cq_buf_or_va() is tied to UVERBS_ATTR_CREATE_CQ_BUF_UMEM, which
> is a single buffer. An ionic CQ can have two rings, each with its own driver
> attribute, so I can't pass attrs to it. The second call is only there to
> keep DMA_FROM_DEVICE on the legacy VA path.
> 
> Would a core helper taking an attr id with DMA_FROM_DEVICE be acceptable?
> Otherwise I can use ib_umem_get_attr_or_va() and accept DMA_BIDIRECTIONAL
> for CQ rings.

I think it is fine for the legacy path to set DMA_BIDIRECTIONAL. This is how
things worked for centuries before the hardening series.
https://patch.msgid.link/20260915140933.40580-8-yishaih@nvidia.com

Thanks

> 
> Thanks,
> Abhijit
> 
> 
> 
