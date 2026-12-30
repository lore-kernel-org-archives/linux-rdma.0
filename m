Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637419;
	b=Cv/e414XOtF28MFfXz7AFCyWCr/eWRKw399Jd/HDC1B5U8uoPW5cGHhVWCWUxnvnj/R/
	 /wBSWsZvdHnRWACT39UD0YqMffHx/V7Qcvk2wTxnPLcbD54kCKuek2f07tR5HyaL8Xhil
	 SbuS5qWJGAlkBWkith642oNx/fyOBufBNQdCIV04eWTD6uailoxTu+riXnzY6KbRtYBVk
	 uke+xggzn1yhu6ySfdvFSYfhSvI33vd0b33U6zrysbNPMzYu2JgL2HpSk3JNz5tQoscqA
	 GxTC+Ruml6tOOzTindQUSRMZF5eDorzZEU29G9GPLoQstWLs31RFwcp7rrA/4QkS1Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637419;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Nln0oKT8ZwzdLk72ZS8kRWsXizLREo1HYa1M8FR6AHg=;
	b=0859z/oVbv4YaxC3KL3CJJa+HCv97LoXiEWcJq51JoWMyknBz6YEmFy/82mO6iTd/mih
	 ZZyjCuPFTb1qTtva0f8XXeyeHyLFe9PcTa3tJ51bTsafmKJTRL2UNiJuQQcG7UK7El2Gz
	 QRBE7bIcvQetzfiuY6WXk7VJmJ4gI4I9a1FzCmGW/rObk14L3OLQRDPTpIxuaVFxPz5La
	 Y4CGKpXqbWRzhkiHbUj06nUqyfjNAaprleOalGfVEf+nwuelCPHWC+N39Hh+yRKZ5c6hZ
	 T5G+dCGhdGTaNkL+8wgDMdMLBCpBVB7fr7/5FsGq2rT/zOgwtYUnxXbXXSEP2ocwipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Is7yBOdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9DC606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 13:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Is7yBOdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690571F000DA;
	Wed, 30 Dec 2026 13:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637419;
	bh=Nln0oKT8ZwzdLk72ZS8kRWsXizLREo1HYa1M8FR6AHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Is7yBOdhxUYceOBhMZ0qwL5XlZHOl2YA7PA/9zJe51yyeCK0d/szMhAdMThbxiwrJ
	 MONG3Uk473nHUYf6ZEC6y4w52hmflofyMnvY6UbOYBo1HKYuhbz9UTqtaZ7cVCdJrM
	 gHxPsx66byhM2RLpLttMWs1YWhYTGRLo+s7sE0qsSxLgk/0Aj8eQ6T8zNsaA7Hirlt
	 6Inicr8Vuh2jNDAtgbx3+xQ7xf+gRp93VFIkrnHH1YYs4j89JFc0VK96+W3ITFVuHy
	 H5S3jOD+e2H+F3U8yd/ZA6cT7vdok5q87wgkbfEV0p01IOS2rvTCPH17cF3nRjj9IX
	 5uTVGNEe3TwjQ==
Date: Wed, 30 Dec 2026 15:30:15 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jacob Moroni <jmoroni@google.com>
Cc: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-next] RDMA/irdma: Remove 4G DMA segment boundary
Message-ID: <20261230133015.GL20225@unreal>
References: <20261229170456.303187-1-jmoroni@google.com>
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
In-Reply-To: <20261229170456.303187-1-jmoroni@google.com>

On Tue, Dec 29, 2026 at 05:04:56PM +0000, Jacob Moroni wrote:
> The PCI core sets a default 4G DMA segment boundary for every device.
> irdma sets the max segment size to UINT_MAX but leaves the boundary at
> the 4G default, even though it does not require it.
> 
> The issue is that behind a translating IOMMU, iommu_dma_map_sg() pads
> segments so that none of them crosses a 4G aligned address. With
> segments of almost 4G, the padded length may not fit in the 32 bit SG
> length, in which case the mapping fails with -EINVAL since commit
> 1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows"). Before
> that commit, the length wrapped silently.
> 
> As a result, MR registration can fail if the memory has large
> physically contiguous ranges, such as adjacent 1G hugetlb pages. When
> the padding does fit, it leaves a gap in the IOVA range, so
> ib_umem_is_contiguous() returns false and the MR uses PBLEs when it
> would otherwise not need any.
> 
> Fix this by setting the segment boundary mask to ULONG_MAX so that
> the IOVA range is never padded.
> 
> Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
> Signed-off-by: Jacob Moroni <jmoroni@google.com>
> ---
> The mask is set on the PCI device shared with ice/idpf/i40e. They do
> not map SG lists, so it only applies to them when a buffer is bounced
> through swiotlb or with some arch specific IOMMUs. This could also be
> set in those drivers at probe; it is done here next to the existing
> max segment size setting so it only applies when RDMA is in use.
> 
>  drivers/infiniband/hw/irdma/verbs.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
> index a306d178866c..09f90369b587 100644
> --- a/drivers/infiniband/hw/irdma/verbs.c
> +++ b/drivers/infiniband/hw/irdma/verbs.c
> @@ -6067,6 +6067,7 @@ int irdma_ib_register_device(struct irdma_device *iwdev)
>  	if (ret)
>  		goto error;
>  	dma_set_max_seg_size(iwdev->rf->hw.device, UINT_MAX);
> +	dma_set_seg_boundary(iwdev->rf->hw.device, ULONG_MAX);

I think Sashiko is right, and these two lines should be set in their
respective PCI driver.

Thanks

>  	ret = ib_register_device(&iwdev->ibdev, "irdma%d", iwdev->rf->hw.device);
>  	if (ret)
>  		goto error;
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 
