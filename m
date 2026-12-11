Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979636;
	b=KoUuSsADayb0CGsJ140Bb1+XPRoRXq6Y4pueQqlf/iC5z4VUhWL+agLnkikro/cWNu4L
	 hgqOU2XkUfEGLjaGyXMED2ri6UlbvAixS3bvdN9cT7pSu5DKZEvMMX44Fp4AD8l//F707
	 rycDcwRJaugCm5AvfpKN0wLCmiiMxlZuYy1L/ethLHNT6jvxhLsX/LK48F95XkISJTtR2
	 YasuiTashitgcLTJSHDJwwFjfIQOpy0SwdhHt+cW1AB8PLFUgYULthf2rKwMyDalpSu/I
	 kw1edfv5XZRzzbAGQ8TBpIqZSj3XLqa6T2q+xfah5sINot8BZXT9aulKxfB/B0bV3oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wh9Z4jfVPp0I9/TOHLHqJBYKNV7RTTixkar9OVSk5V0=;
	b=PX3kJ2PrmRqsh7x3e/vPdGK0EPdJnMRTNcgWF8uagfgoCZrsQ/35YWwhbabdZci37S2F
	 UbVFIDpWBHmPNqL+Qqnfo6swUqX6Eilqgx0Ac5bQFeOlspUxO7KLYqYeO/gr/wCWqugSY
	 gN+O1Z5sLg2TfCzUZNmfw8mkxRuEAskc7XFgMF1OGX/onD433Ie0l5yhr8WUXQLt4Ze1H
	 pQiukeNuMyzKdWXwPOaZUx7lqJsDoVqUEOEj1QRrJItiAaDOBkX1mm8Vd2pPHMW2nXQ8x
	 ekpAtZGN8z0j2652kUiLjAKsEfQMCo5KE02fcqnqvusG6np8+NzZMh7z3b3TakVTEDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2IbOKaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4F0606A680;
	Fri, 11 Dec 2026 09:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2IbOKaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85B3E1F0093B;
	Fri, 11 Dec 2026 09:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979635;
	bh=wh9Z4jfVPp0I9/TOHLHqJBYKNV7RTTixkar9OVSk5V0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S2IbOKaDlnMxCieUhVDl6UrYU/nbNRt5rR7wcDQiV4OXtk+U8JXF8YyJrev//tks8
	 iPOu459qSRYuhs6QLDnHGpZAdPbQhXtbrqCrHrHXI0HqjQ9kp6tDXm9arY/jN7fN75
	 YHtxIpkUP0Dtj7knUEyXMkFD+Mt8O1omI1+JngvQi970YTpC0z4dgHp1q3W+jVRzjR
	 S+P2yeWdjo75uqBP+NMZX1MKysND01NeYa/sfWw/mKPT1Cj6H1dhdOUMPWAo6MrttZ
	 //XVOcAGTFwFGpXWfJDXVjvngwLI82L10/gEY7u5GaoZXGDGYE77fgdV4HAWpEDyyv
	 SabIXeHlJZNDw==
Message-ID: <sashiko-outbox-262943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/17] iommufd: Map DMA-bufs with
 dma_buf_map_shared_buf()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-14-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-14-7bb2331c1de5@nvidia.com>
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
Date: Fri, 11 Dec 2026 09:00:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iommufd: iopt_area_fill_domain_dmabuf() ignores
  disable_large_pages
- [Low] iommufd: data race on priv->revoked in
  iommufd_test_dma_buf_attach()
--

commit 336169ca1d487b6d3793e6be0f3fd65121f57702
Author: Alistair Popple <apopple@nvidia.com>

iommufd: Map DMA-bufs with dma_buf_map_shared_buf()

This commit switches iommufd from the private vfio DMA-buf mapping interface
to dma_buf_map_shared_buf() with DMA_SHARED_BUF_IOMMUFD, keeping the mapping
to fill attached domains directly from its physical ranges.  It also updates
the iommufd selftest exporter to implement the new map and unmap callbacks.

> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
> index fcdbde007a9ab..c449f7e7aa002 100644
> --- a/drivers/iommu/iommufd/pages.c
> +++ b/drivers/iommu/iommufd/pages.c

[ ... ]

> @@ -250,6 +250,95 @@ static void iopt_area_unmap_domain_range(struct iopt=
_area *area,
>  				   start_iova + 1);
>  }
> =20
> +/*
> + * Map the whole area into @domain using the physical ranges of the dmab=
uf.
> + * The caller must hold the pages mutex to prevent the ranges being revo=
ked.
> + */
> +static int iopt_area_fill_domain_dmabuf(struct iopt_area *area,
> +					struct iopt_pages *pages,
> +					struct iommu_domain *domain)
> +{

[ ... ]

> +	/* Seek to the range holding offset, then map up to size bytes */
> +	for (i =3D 0, vec =3D phys->ranges; i < phys->nr_ranges && size;
> +	     i++, vec++) {
> +		size_t len;
> +
> +		if (offset >=3D vec->len) {
> +			offset -=3D vec->len;
> +			continue;
> +		}
> +
> +		len =3D min(size, vec->len - offset);
> +		rc =3D iommu_map(domain, iova, vec->paddr + offset, len,
> +			       iommu_prot, GFP_KERNEL_ACCOUNT);
> +		if (rc)
> +			goto err_unmap;

[Severity: Medium]
Does iopt_area_fill_domain_dmabuf() miss checking
area->iopt->disable_large_pages?

Previously DMA-buf areas went through batch_to_domain(), which called
batch_iommu_map_small() when disable_large_pages was set.  Calling
iommu_map() for the full range installs huge IOPTEs even when userspace
sets IOMMU_OPTION_HUGE_PAGES to 0, breaking PAGE_SIZE mapping granularity.

Using batch_iommu_map_small() when area->iopt->disable_large_pages is set
would match batch_to_domain().

[ ... ]

> diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/sel=
ftest.c
> index 25387969ab753..dd69630b70cf9 100644
> --- a/drivers/iommu/iommufd/selftest.c
> +++ b/drivers/iommu/iommufd/selftest.c
> @@ -1959,9 +1959,14 @@ struct iommufd_test_dma_buf {
>  	bool revoked;
>  };
> =20
> +/* Fail attach for a revoked buffer in the same way as vfio */
>  static int iommufd_test_dma_buf_attach(struct dma_buf *dmabuf,
>  				       struct dma_buf_attachment *attachment)
>  {
> +	struct iommufd_test_dma_buf *priv =3D dmabuf->priv;
> +
> +	if (priv->revoked)
> +		return -ENODEV;
>  	return 0;
>  }

[Severity: Low]
Can this plain read of priv->revoked race with iommufd_test_dmabuf_revoke()?

dma_buf_dynamic_attach() calls dmabuf->ops->attach() before taking
dmabuf->resv, while iommufd_test_dmabuf_revoke() writes priv->revoked
under dmabuf->resv:

CPU0                                    CPU1
----                                    ----
iopt_map_dmabuf()                       iommufd_test_dmabuf_revoke()
  dma_buf_dynamic_attach()                dma_resv_lock(dmabuf->resv, NULL)
    iommufd_test_dma_buf_attach()         priv->revoked =3D revoked
      if (priv->revoked)  <-- data race
                                          dma_resv_unlock(dmabuf->resv)

Concurrent IOMMU_IOAS_MAP_FILE and IOMMU_TEST_OP_DMABUF_REVOKE ioctls on
the same test DMA-buf fd trigger KCSAN data-race warnings.  Pairing
READ_ONCE(priv->revoked) here with WRITE_ONCE(priv->revoked, revoked) in
iommufd_test_dmabuf_revoke() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D14
