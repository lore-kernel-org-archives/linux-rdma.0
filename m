Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979967;
	b=P81O4Bdh8ZRWpTT6njDbndWfYVXNvOgblyn2wAHSN1f+PhdSAAmbLv07jej80qawfzh3
	 7wHZ0IffQlGlUyIRinmH38+mI0au6dsFhIBKxxCilEX8K2hnxZaQVjS6Zzl+dXXa4RJEt
	 9wAbeFaiQIeZ/SaZMGqF9j5+/hln26Z7N34+7QTViUUU8SYyNYsYXHmJC6FLrQN8QBd7H
	 7NgVq5rd9x7K31noxmSGZ+xxp90fhsNZJnF37IbxT3ISClj+kUgxfP8MwG69tG3whqp6x
	 JbayuvE07gIBFSPoRqcAU66oR5JEnohDCIYDoI+gIGzksM+tFf8iPqkm/mbZ0WDp/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OtFOiNYOJlzK2aN29JLyP7gVF7o7Cz8inH3Q4Y83Wso=;
	b=XLvHGyT3AtkcwVglkXlPM98nMsIHXIxyf8AQ+PdSIDY8nSUs7Jv/Z509jlSP4Oj4KIXy
	 HVjarsmsCzYFXBDjL5+ncxRNqboi0OCwowmgoTngygauhPAYYTh0V9S5xgoV3ntAVLb7P
	 cbiydCtKyNf3C4BccvQtxXwo0xgvhm+w01tEdjVPekaScGxB7OPDJ0shznk7Q8+NcH8+B
	 vZqOIyALcKK3eXkBxkxlsUOWrcENV+PAyqNWws/bVOSx27IDW6aZ6+AwcIxb8U+PtJJjO
	 zyaaG54gnNr6RKqGBbFf95vR6KB+WROYRioKMwzQeetksoUD86VYoM/j2DSLN8ymhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YK9hP64S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7995606A680;
	Fri, 11 Dec 2026 09:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YK9hP64S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8861E1F0092B;
	Fri, 11 Dec 2026 09:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979967;
	bh=OtFOiNYOJlzK2aN29JLyP7gVF7o7Cz8inH3Q4Y83Wso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YK9hP64St2WA+wB5c5JzGb7R3wgz7u1kP7JA6bXA0Wjl9xncE8fQxJo34XhKwE4P+
	 WsxPg7T7r9rdHn/xsGDnJZD7HO0d8dvHSFfdwOpQTdW5VjUsFaDXrp0Tk4cDjTBrGf
	 N18hJPXcVPUrY0u6pIlNWQzInOQ0D++ZYBODX4Dfu+Dp8XK4jdvpH9mfkHHLhMMpc/
	 vRSvXx6w8iDQnEjUpS26jtywfj9ZheS2ORzQ6JnKtP9zyR3Cdy29WrxjFiUNXVtNbg
	 C+WBi16boROj3ux6mHTO89DmCMq4nDJvBH8wpnTMKYfVgdx30eElE6LQFJ/+gs4zYs
	 u3FgIl+pUHvJw==
Message-ID: <sashiko-outbox-262954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/17] drm/xe: Import DMA-bufs as a DMA address list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alistair Popple" <apopple@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, kvm@vger.kernel.org, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-17-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
 <20261211-dmabuf_shared_buf-v1-17-7bb2331c1de5@nvidia.com>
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
Date: Fri, 11 Dec 2026 09:06:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: xe_bo_move_dmabuf() passes P2P type when
  attach->peer2peer is false
--

commit ee1c1d68861d229346589dcc22139b67e1ed0f54
Author: Alistair Popple <apopple@nvidia.com>

drm/xe: Import DMA-bufs as a DMA address list

This commit switches Xe to map imported DMA-bufs as a DMA address list via
dma_buf_map_shared_buf(), falling back to dma_buf_map_sgt() when the
exporter returns -EOPNOTSUPP.  It also adds xe_res_first_bo_dma() to walk
either the DMA address list or the sg_table.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 14b71d9516598..0a447bd1fe236 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -856,37 +885,49 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_obje=
ct *ttm_bo,
>  			     struct ttm_resource *new_res)

[ ... ]

> +	/* Accept both as the exporter's buffer may be VRAM or system memory */
> +	shared_buf =3D dma_buf_map_shared_buf(attach,
> +					    DMA_SHARED_BUF_P2P_DMA_LIST |
> +					    DMA_SHARED_BUF_DMA_LIST,
> +					    DMA_BIDIRECTIONAL);

[Severity: Medium]
Should DMA_SHARED_BUF_P2P_DMA_LIST be gated on attach->peer2peer here?

Unlike dma_buf_map_sg_table(), which only adds DMA_SHARED_BUF_P2P_SGT when
attach->peer2peer is true, dma_buf_map_shared_buf() forwards types
unchanged to ops->map() when attach->peer2peer is false.

If a second Xe device without PCI P2P connectivity imports a multi-placement
BO that is pinned in VRAM (for example by __xe_pin_fb_vma()),
xe_dma_buf_attach() clears attach->peer2peer and xe_dma_buf_ranges() skips
migration to XE_PL_TT, returning VRAM ranges with a p2pdma provider.

With DMA_SHARED_BUF_P2P_DMA_LIST set, dma_shared_buf_map() enters
dma_shared_buf_map_p2p_dma_list() instead of returning -EOPNOTSUPP, failing
with -EINVAL in pci_p2pdma_map_type() (or mapping P2P MMIO onto a non-P2P
attachment if the bus supports P2P).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com?part=3D17
