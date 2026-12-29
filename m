Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564539;
	b=qPNUO0vmgzqSBcib17fTLWHgX96EWU7orJFnfpByiyeUpBHWpNQ8o1HuEVvQLl8tv2fG
	 utXYsFC3ry0LNZ7ETlZEZCaAAc9UXsmPJzweL0SpkQhHZP9dUara7KTir89TGK/5ZyzIt
	 6vNi75FKwAASyck1spTSFdQD3G3hdqZVdPD8vRSRm/oFD+UnGS1Sns8K/xCmyITD43roN
	 67fia1QkgapFhIleUOSl2AR74ZrjALbd4R8gfcKvoFb7Cd5OvANP5vUZ283kDlHm0i4H7
	 kEHdArardelqkhFjChENVVETSJuObday3Oszsd+sqXFangyYFEl241mX+qTj1gZ5RKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sz4KUgv4ZlAVoxOqayWAex5hzwQtC9trLi3UJ7k9FbM=;
	b=eJ25EJDRSiK3YKoaOWfj3/R5os2tMed9lJ2j8IYu9LZZZtTbjoLy4YR4Kdih2aO5TFgy
	 SEzScEro/4tiBLNamAKP4zRnSFksfnuPoPOiAdxjbzTroWVvZQAtiL7O3wPYGxTCo/byj
	 ZUHz2N2C+ScpkdTC43jBJDMgYqodpxd4LylYKJCcujH0hQRCuGdYNP74qJvqZdk8XJfis
	 2aw3tAV2vhWyOunplfYio2O4oMxjJLX77+sjjDQG31oSChGLnXagtl0G+7gddIIY6i2lL
	 wYVVxBF2zO3MlsU2tssCL8vnj0Ew+5W0xEFrDUZITKjCBb0kyDS7dFcZqFalW/nb8QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbvqfjDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17533606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 17:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbvqfjDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AFDE1F000D9;
	Tue, 29 Dec 2026 17:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564538;
	bh=sz4KUgv4ZlAVoxOqayWAex5hzwQtC9trLi3UJ7k9FbM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LbvqfjDlC4WDvMkUYm0JNIJB45sCOEF8+Z1LTu4rLsDZ8Qsm5WJuhUTndgVYelny/
	 usWRCQEmAbj/KgDQKrQYBNIyZ8HmFmJJebp3lLZXQfe4ah7LAyiu0nmRTrSUTp/k2l
	 VgyYS+wxVZfSrQKr4ctM/ednZDIbHQ+L3eYHLrPwt/KPcqb4gZcLfSIZ+2eVFY9eYm
	 L7obKQYxQm3oIXgcJrGY362ZJWcjpMLzeAweN986GBRzkjjxfYWJ4lUUCvNxMTUTWn
	 D11oy550PLoPQDxYDu3PZXKEDVkgSv6H1wrh/30pJCgy+/ZzfFaoHA1ABOoEdvab1S
	 39IurCKNkFTqQ==
Message-ID: <sashiko-outbox-291907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/irdma: Remove 4G DMA segment boundary
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229170456.303187-1-jmoroni@google.com>
References: <20261229170456.303187-1-jmoroni@google.com>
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
Date: Tue, 29 Dec 2026 17:15:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/irdma: unlocked write to shared PCI segment_boundary_mask
  during DMA
--

commit 01cc861050912f58f38eb3ab5ac6a25dc05e16e4
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Remove 4G DMA segment boundary

This commit sets the DMA segment boundary mask to ULONG_MAX in
irdma_ib_register_device() to prevent iommu_dma_map_sg() from padding
segments across 4G boundaries.

> diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/=
irdma/verbs.c
> index a306d178866ca..09f90369b587f 100644
> --- a/drivers/infiniband/hw/irdma/verbs.c
> +++ b/drivers/infiniband/hw/irdma/verbs.c
> @@ -6067,6 +6067,7 @@ int irdma_ib_register_device(struct irdma_device *i=
wdev)
>  	if (ret)
>  		goto error;
>  	dma_set_max_seg_size(iwdev->rf->hw.device, UINT_MAX);
> +	dma_set_seg_boundary(iwdev->rf->hw.device, ULONG_MAX);

[Severity: Low]
Can this race with active LAN DMA on dev->dma_parms->segment_boundary_mask?

iwdev->rf->hw.device is the shared parent PCI device owned by i40e, ice, or
idpf, whose TX/RX DMA may already be active when irdma registers.
dma_set_seg_boundary() and dma_get_seg_boundary() do plain unlocked accesse=
s,
so updating 0xffffffff to ULONG_MAX on 64-bit systems races with SWIOTLB:

CPU0                           CPU1
icrdma_probe()                 ice TX/RX DMA
  irdma_ib_register_device()     dma_map_single()
    dma_set_seg_boundary()         ...
                                   swiotlb_search_pool_area()
      segment_boundary_mask          dma_get_seg_boundary() <-- data race
        =3D ULONG_MAX

On 64-bit systems this produces a value-changing KCSAN data race and violat=
es
the DMA API contract that dma_parms be configured before DMA starts.  For
idpf, ig3rdma_vport_probe() also repeats this store per vport while sibling
vports may be running iommu_dma_map_sg().

Setting the segment boundary mask in the parent PCI drivers (i40e, ice, idp=
f)
during PCI probe would configure dma_parms before DMA starts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170456.3031=
87-1-jmoroni@google.com?part=3D1
