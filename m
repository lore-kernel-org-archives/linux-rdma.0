Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416399;
	b=t/f3eSLoFtlsaUvkjIOUrTqhUv1k8arxOBXRxIXAFxpnoUdwUGMnSKg/WhdUBtnkilL4
	 EHDxD6mnk/KSAk85yLWDdTj4GEvp/5lTIsQwzq8gdNjg6KUcQ6XWEZa7piQaOnN958VG/
	 mESXMyxR9dSaQafdvHUvOXkXvsMzoKGgpf/8Y9POk3RzlA+4fIIjoUPah1Bc9ebtCKdo2
	 3lIllA6tT3sUIDzMtjC6kP3OETj3ancVD3u6gAScwEtF5ln7C//SYBsEumUsBMSS6M2kY
	 Lp3r2sTzX+CwI7sDG4Sqa77KbxY2hegY5dsODixw1U0hhBBxIaXX033qFYGRgiUIbtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2PBgfLuG9qFKNFzvHXXbqQPwA045FDJQNSI7K+jUiJg=;
	b=R25RcOkwh7N+sHkrNcl83citQCYss7k+x98QUjv+lf5jFFmRxaZZjxp9aTE8showvfR+
	 tjzcI7uJr3ATLB4isjpAYp42aEbWWSi/QMvYgsCqbtaBTlhci2kQ7AM3+SkZHiKYdbbxI
	 RsKK7/+3QDvNS1nGp4Xv6UzPYewGzkcBEHLvQR+Na5jIpxNOcOtdIweOj8EkKbEw43pFZ
	 jROr5s5NXCmZqlPXprSAmeTT9LNQXe1Lj4jNfHtOAzKN3mx6qirUiQSVu5HUyYR99ppTO
	 G1hwwcdv+E8uUT6fizf3TFtKVYLd1eIiNQnk8oJ8LfYxy4cPG4n/qHC0hBrWVP+wRuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anoXD6Te;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD36606A322
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anoXD6Te
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF901F01562;
	Wed, 16 Dec 2026 10:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416399;
	bh=2PBgfLuG9qFKNFzvHXXbqQPwA045FDJQNSI7K+jUiJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=anoXD6Te6N9D8wUJwhpeKiL4ZtH0elTmpKJzsiNQqrte7fXHqU+DwFWJRXbQeTXAJ
	 oxVAA8fdcV/wyQss7JRrJC1M+J/517e7CnsIc3+AM7hCSqE4U9dbBD2cK1m4x75VAn
	 IE4XIHPJuWk7K0hzZo+23URbYNDtSYbBGaJFEG6Aech1CoLRdDFmmLUAi0T2qg/hmj
	 92fMb48u9+oqEDT6M+LnAyJjApft8+EChYq51XnsQZtwng5F2lwsewYMEvRpLwfwkb
	 1ItwuWXSLkt1s8lU4R6cOYf99CaO5AhhJXYEF7jtpCysIR7+5ypjA8wip+eA0TN0jU
	 P1tDpVbWOkKlw==
Message-ID: <sashiko-outbox-272735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net,v2] RDMA/ionic: sync the page table for the device
 after filling it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Fourier" <fourier.thomas@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkFNRCBQRU5TQU5ETyBSRE1BIERSSVZFUg==?= <linux-rdma@vger.kernel.org>
In-Reply-To: <20261216100808.174468-2-fourier.thomas@gmail.com>
References: <20261216100808.174468-2-fourier.thomas@gmail.com>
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
Date: Wed, 16 Dec 2026 10:19:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/ionic: ionic_pgtbl_unbuf() leaks DMA mappings and frees
  mapped buffers
--

commit b923898a17af84f30552b44e4a147c9b4fd5467d
Author: Thomas Fourier <fourier.thomas@gmail.com>

RDMA/ionic: sync the page table for the device after filling it

This commit moves the dma_map_single() call in ionic_pgtbl_init() after
populating buf->tbl_buf and removes dma_unmap_single() from
ionic_pgtbl_unbuf().

> diff --git a/drivers/infiniband/hw/ionic/ionic_pgtbl.c b/drivers/infiniba=
nd/hw/ionic/ionic_pgtbl.c
> index e74db73c92464..256f442340be8 100644
> --- a/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> +++ b/drivers/infiniband/hw/ionic/ionic_pgtbl.c

[ ... ]

> @@ -91,10 +70,6 @@ static int ionic_pgtbl_umem(struct ionic_tbl_buf *buf,=
 struct ib_umem *umem)
> =20
>  void ionic_pgtbl_unbuf(struct ionic_ibdev *dev, struct ionic_tbl_buf *bu=
f)
>  {
> -	if (buf->tbl_buf)
> -		dma_unmap_single(dev->lif_cfg.hwdev, buf->tbl_dma,
> -				 buf->tbl_size, DMA_TO_DEVICE);
> -
>  	kfree(buf->tbl_buf);
>  	memset(buf, 0, sizeof(*buf));
>  }

[Severity: High]
Does removing dma_unmap_single() here leak the DMA mapping for buf->tbl_dma
and pass still-mapped slab memory to kfree()?

ionic_pgtbl_unbuf() is the only teardown path for multi-page tables mapped =
in
ionic_pgtbl_init().  Repeated unprivileged MR registrations via
ionic_reg_user_mr() will leak IOMMU or SWIOTLB mappings until DMA allocatio=
ns
fail, while leaving active DMA mappings pointing to freed slab pages.

Because ionic_pgtbl_init() jumps to err_unbuf before a valid mapping exists,
restoring dma_unmap_single() in ionic_pgtbl_unbuf() also requires err_unbuf=
 to
kfree() and clear buf directly instead of calling ionic_pgtbl_unbuf().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216100808.1744=
68-2-fourier.thomas@gmail.com?part=3D1
