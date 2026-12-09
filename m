Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828750;
	b=c81wYed63XT/B9kYx3cu3708ve6xYNDSRtRSNiizm3e2MKZn7RH4CwnpnebZ8vhrp3ub
	 D5ncw5+Ey7uAzK3iqCUGUbYOJGjpACrIkmCHHevIv9ibfi6OcDISgFrtXCOnxLYJeZob8
	 PzIS++m7fqqe97HEJg1WSh25WT8hhyRFKUrtpDYx4w4rlPDedWqzjpVlLxtOfJ6rEZXgI
	 PJDrpwRQnAZuPqkCrAjJTm5rlwANrhx8YYxbqwbHloUCkWdqsJMqQXoFaNVEh4/rqjMEu
	 TN0N/60NMj3Sg7o8Q5ctgvIBQOlsxHJFMEvlXbpqReTA3jBA23gQ6wUTcllIhlFEFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lIii2eoIJdp0334HKJI3AWJu+L4xCWkHAW8I+TfarbA=;
	b=5HZ3FsYcxZ/EPYJdYRrhFBxdh/oE1ZjtSHuiFeK0q7jgYB4uI73vMhCm/ngzBjfcgPwM
	 Ei+A+hltvMGpWoNCF/6ENU5j5x0hqfYq27oXqkobu1vPtaJ5GCH01cqm+UFXkKhHdrPOM
	 MOPNSXZU7l7Ek+iFZXcOtM59vwl0F2ZkhJGcOaGVgW/ZesyVgSU5E9ENxyEA98XfzDmnd
	 zt60R46hYSloLD8hHRT4QUMmUYGyvb8dlEgjqIIc8Fr5Q5VZ51gMmcGFX/xWsaFFAKJef
	 jBs8e2VRx0jEKnQutKfiOZnK/CfvMmu1xLZ674oA1NMKZIaPhaDR0fbUQZWHxZWHhxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhQnUINo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B57606A32D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 15:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhQnUINo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5D11F0092B;
	Wed,  9 Dec 2026 15:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828750;
	bh=lIii2eoIJdp0334HKJI3AWJu+L4xCWkHAW8I+TfarbA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HhQnUINoqR4elZh4qFAJM8RnxtJwENLr8eXYR0Z3lM+uQrmnyfnqtm8hwKC11ipww
	 ck3WtbGGuq/jKOuT6snatTjI9ClvmKXFelPPejHqtOnkSIoyMtrEgtRBbh/fiiTGUo
	 vLiXeANzkvtyYs4xl2VQL0B03YRlqM9Bn8V3qqPmkUZgaGUmsXMKvSoBfH0NS016Jl
	 KwuajivIuyoDxfCGX9Lqto8XJEPMdypC27+VEQXD1dWUI8DW9o6D6QOE//PmoT1bMS
	 Yj4SLheCL18JtqhIlat2GG7RRCE2rSl7q2vXkk8HCgVqtkPkqW8n/oAD4keEYnabqa
	 z0PNptKGchGiQ==
Message-ID: <sashiko-outbox-258990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] RDMA/ionic: sync the page table for the device
 after filling it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Fourier" <fourier.thomas@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkFNRCBQRU5TQU5ETyBSRE1BIERSSVZFUg==?= <linux-rdma@vger.kernel.org>
In-Reply-To: <20261209145029.96219-2-fourier.thomas@gmail.com>
References: <20261209145029.96219-2-fourier.thomas@gmail.com>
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
Date: Wed, 09 Dec 2026 15:05:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/ionic: ionic_pgtbl_init() maps uninitialized buffer
  before filling
--

commit 90cb8b5a2eb7a1c060422e1a9583c5e4ab281c90
Author: Thomas Fourier <fourier.thomas@gmail.com>

RDMA/ionic: sync the page table for the device after filling it

This commit adds a dma_sync_single_for_device() call in ionic_pgtbl_init()
after populating buf->tbl_buf.

> diff --git a/drivers/infiniband/hw/ionic/ionic_pgtbl.c b/drivers/infiniba=
nd/hw/ionic/ionic_pgtbl.c
> index e74db73c92464..86dd621223e59 100644
> --- a/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> +++ b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> @@ -135,6 +135,10 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
>  	if (rc)
>  		goto err_unbuf;
> =20
> +	if (buf->tbl_buf)
> +		dma_sync_single_for_device(dev->lif_cfg.hwdev, buf->tbl_dma,
> +					   buf->tbl_size, DMA_TO_DEVICE);
> +
>  	return 0;
> =20
>  err_unbuf:

[Severity: Medium]
Should buf->tbl_buf be populated before calling dma_map_single() instead of
adding a trailing dma_sync_single_for_device()?

ionic_tbl_buf_alloc() allocates buf->tbl_buf with kmalloc() and maps it
DMA_TO_DEVICE before ionic_pgtbl_umem() or ionic_pgtbl_page() fills it.
That modifies a device-owned mapping, triggers KMSAN uninit checks in
dma_map_single(), and doubles SWIOTLB bounces and cache cleans.

On ionic_alloc_mr() with max_sg > 1, ionic_pgtbl_page() also only writes
entry 0, leaving the remaining entries uninitialized during both the map
and this sync.

Since neither ionic_pgtbl_umem() nor ionic_pgtbl_page() reads buf->tbl_dma
when buf->tbl_buf is set, allocating with kcalloc() and calling
dma_map_single() once after filling buf->tbl_buf would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209145029.9621=
9-2-fourier.thomas@gmail.com?part=3D1
