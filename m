Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978882;
	b=VpmqfboV3cS71mPbugT2M8KeDF/GsdYyDSc4pq7u0K+3a8gh8QHgZ8uPT0pm907+z13A
	 27+WWYa1/wYeHE/6ausbgrCN0s4tVdKoTdcEfz37eAzUB7JEFgVlvY26UTIAe3CA6sAnA
	 xG5bHdhdt58gJInKA5v4KxEI4BOUBWsEYIJi1LdbGimPxIFnIUN0VSwANDdc0W9SLNfKB
	 B6Hfq8c3vZcnqchqbO6NBj7nTvSuML6mva2l/hXOPjZa+ToECO3OW0614yoUjSxZKKjPk
	 aBQIRoIe00ySdtIrna20HnC8oyDE1x6rv+RkYw62nrmXPBnAOnDiu8YbShf23j3wABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pD+Wqvd4o1FmiCP50RYdv4b0lFNwBG+T66oSdOJvMFE=;
	b=0ZSs1VmR3P6YSa8IQZSoYIT6JSqMt3S6BR/AceI1DKFqAxBoS8TK37Dus8b6hqPYc5kt
	 6FPy2Qc+NUtQ95QIlaIAuzL6qzxKCdwRjV9x8FovMa3XO6NYICB+yMFeW580wBQK2JICP
	 N8CHJ3rcT2wQukZxxPi/2NNrI35Jxrbqhm2uY4vJVDWHejr3bts9+Hygrmg91uCxFa2pa
	 /Tpa4jBW2nKTzsaEyFDVJnBVJ41KMRhn+1/Tju9RCxUeerZm+kOBPwz8/s5OkkEvNm2iz
	 AkTowlAx5kWdca+BMriwYTHIvmHsbLyGbPrIz3JzND3Y1dgaAfzlM7ceJ9itytfJJSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O5ws0L/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360A8606A68C;
	Fri, 11 Dec 2026 08:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5ws0L/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71301F0092B;
	Fri, 11 Dec 2026 08:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978882;
	bh=pD+Wqvd4o1FmiCP50RYdv4b0lFNwBG+T66oSdOJvMFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O5ws0L/+DjeKyiIc1KccWjobtQjohoHaryYD9dIbRstwBSnyJBAhk2A/fzBBmVoZ6
	 DaC+SKmKKfkZ5uzF20KO/wJfmOqdKetQvOkSKHNg+8s4+Me+TLWriDNGWdPVSdpoVg
	 db9H0E25zSTtqhqUCwLazOZbIOBrSW8fRQvRLl8Nu2KQSX9GsBkSt61+Das30aMBZc
	 Ikd4a06tz3qqNho+uBumttgRahMytaEGgJbbizGB+wklm4gutu9NeASuK4SltEd+aM
	 8rV4964y7IvxU0R6ytv/A0XDjC2pmywO/pJPlNxqm/iv3XMwYsuVn+MgpgV8qfLjN4
	 SYF5T1SJLL78A==
Message-ID: <sashiko-outbox-262907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/17] vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-15-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-15-7bb2331c1de5@nvidia.com>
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
Date: Fri, 11 Dec 2026 08:48:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vfio/pci: unused struct dma_buf_attachment forward declaration
--

commit 1b934be428107a66e0a23b68f800af2c48c0df15
Author: Alistair Popple <apopple@nvidia.com>

vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()

This commit removes the private vfio_pci_dma_buf_iommufd_map() interface
and its declaration now that iommufd maps VFIO DMA-buf ranges through
dma_buf_map_shared_buf().

> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index 2f3fa2787737a..f5e9c1dff152e 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -256,9 +256,6 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *=
vdev, unsigned int bar)
>  	return vdev->barmap[bar];
>  }
> =20
> -int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
> -				 struct phys_vec *phys);

[Severity: Low]
Can the forward declaration of struct dma_buf_attachment in
include/linux/vfio_pci_core.h also be removed?  Commit 96ce2aeb15bd
("vfio/pci: Add vfio_pci_dma_buf_iommufd_map()") added it solely for this
prototype, and nothing else in the header references it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D15
