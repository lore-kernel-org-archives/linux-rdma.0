Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052407;
	b=ANurtBt08DRkMTSr79ffa+ncADWi50CkiODRntxIFvuxJ+/8ZuCIFSYf7C2LBTfRzlx1
	 WKhVxu2nQtTtZL3zie253kDsqLOGlmUF+1R0FMuNsdqsyhbtQ1Nbr1WT42adXKFM3bjt6
	 d8qRervgIdAEfxp3fIvtE2vpFCcLUnJqnEnI/5z5OituQ4FCviTJgLio/w5zW/zsok51v
	 8Hzs3eg0xrCY0wiW3jlFUrIqT5GryVbj1uAb+6TWjSyuF9C2lYiJ0g75u1q2cJcmU2+9N
	 ouadZvHmC8ZtiQPfKqlnVkGTRVj3TBczvxMSIN7EtvbuCXHmaJTQiDFR3mxGkFGRIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h/k+DhXSKc68JYP41cuoTJoQuFtNHjOwr/CjVEShH5g=;
	b=EaCVwNQ8SHwmdKlBhBx4fu2YeZ3uB/xn3BfAW1nAUiPLGPi8/tPMn/xs8mamranCPejY
	 ml9Fz25MPCqWgNyHXQssezpElLW3COWvSpGyQF9F0kCC43eZU5y4DdqHh2F1uMnJLM9uh
	 NhkuqpB6pyZCqUepQvVtz5vti7/KEgUJ2PS87NjZx+dpAnH/RSRm+Wd8AmUieGBoaq0Px
	 2KN5Vf+AXS3Mzr27BLZkw/Tg7c3ldP0LGzju3qILiQoBrxJYjrajxiasv6AttoJKvyQt8
	 H8CyxMxH46LFqudwqFH+33s2zWBBCwdUqbOwFdrl/LEKXsZjJLk/a2iui8yFG5oJ6tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK3fDCkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDAA606A31A;
	Sat, 12 Dec 2026 05:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK3fDCkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA4811F00936;
	Sat, 12 Dec 2026 05:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052406;
	bh=h/k+DhXSKc68JYP41cuoTJoQuFtNHjOwr/CjVEShH5g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JK3fDCkp8r3MV/G0xZtdMxFttG9+vPJ5Q2yLgG9hTdKytI03dGebyTG9xAzWuSse9
	 36IU/ccPmZH94IfYWmRwytkybn7L+tzoS5qURXAMtSQBhhPr2ULr3Xfg5EqofdEQqM
	 +G2QCvlydD78kZZiWXaNDHcfYiW+fxMfxfoCRCpZVgl67lePvTbHcQ/gCPMOM8VBx9
	 hXWCF8Xg55QyzdcbjwWrdi4WomTgGfOGM5LU1wE6I/KMJnjS9L7GzBxuaOClHFNPuS
	 dVP5hzoXrTeocznWTux6I1IrLZxtMahamSvAX0fDbHw5BkW86fiUrMmtF6eliXns1M
	 Gks3/EfRp/8kg==
Message-ID: <sashiko-outbox-265058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v5] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiyue Qiu" <zhiyueqiu@microsoft.com>
Cc: =?utf-8?b?bGludXgtcmRtYUB2Z2VyLmtlcm5lbC5vcmc=?= <linux-rdma@vger.kernel.org>,
 =?utf-8?b?bGludXgtaHlwZXJ2QHZnZXIua2VybmVsLm9yZw==?= <linux-hyperv@vger.kernel.org>
In-Reply-To: <DS4PR21MB5909E155F5458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com>
References: <DS4PR21MB5909E155F5458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com>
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
Date: Sat, 12 Dec 2026 05:13:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: mana: missing CDX dma_parms prerequisite causes probe
  WARN_ONs
--

commit 79b14254dfa41b3aaf0918f1ee781d2cf02124a1
Author: Zhiyue Qiu <zhiyueqiu@microsoft.com>

RDMA/mana_ib: Enable RDMA devices on the CDX bus

This commit enables MANA RDMA on the CDX bus by depending on the shared
GDMA core, matching the CDX auxiliary devices, using device memory
attributes for CDX doorbells, reporting the Microsoft vendor ID directly,
and moving CDX DMA mask and segment setup into mana_cdx_gd_probe().

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c b/drivers/net=
/ethernet/microsoft/mana/gdma_cdx.c
> index 0d01e3d2f0d96..73fe97d06b7ba 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_cdx.c

[ ... ]

> @@ -242,6 +217,28 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_=
dev)
>  	gc->dev =3D &cdx_dev->dev;
>  	gc->bus_ops =3D &mana_cdx_bus_ops;

[ ... ]

> +	dma_set_max_seg_size(gc->dev, UINT_MAX);
> +	dma_set_seg_boundary(gc->dev, DMA_BIT_MASK(32));

[Severity: Medium]
Can dma_set_max_seg_size() and dma_set_seg_boundary() succeed here when
cdx_device_add() still leaves cdx_dev->dev.dma_parms NULL in this tree?

Without the prerequisite CDX core patch ("cdx: Provide DMA parameters for
CDX devices") in the ancestry, both helpers hit WARN_ON_ONCE(!dev->dma_parm=
s)
and return without updating the segment limits, leaving user memory
registration at the 64 KiB fallback.

Enabling mana_cdx.rdma and mana_cdx.eth also causes mana_ib_probe() ->
ib_register_device() to hit WARN_ON(dma_device && !dma_device->dma_parms)
on every CDX probe, panicking systems with panic_on_warn=3D1 and breaking
git bisect if merged before the CDX prerequisite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DS4PR21MB5909E155F5=
458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com?part=3D1
