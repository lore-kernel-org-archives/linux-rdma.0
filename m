Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880632;
	b=bLOGdJkMauPSn80qxmMmreuO/TRNMDSd26qt/Sx7DgMNOgtKRYajVZXlnPe8u111b9QE
	 LCxjktRASIrtchZjGJ1vcRPzkojIzKAVuEv3z6MKAGTZcrdnsPmwyfi09iYUPRstW951H
	 O8v1pTxbgXX0HO5qv3kocZLIXZrJiwo2/udLOWE2OrnxAtxXr7gg8sEp50U5UneUod80b
	 H0aGQS1igCVAGioDFY/PBM+4sjuemtNIBVQjPryE08ig8ReNEQoYRxHVCJopDGm26dFju
	 zhTUwdCz7gSUW+hk/NNJKdA82AzYZpWPwZUPYaCMcGBr5g04S7JaDJGBL0ZrxzA/vFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ng/Cws5MyFQSoZ7akGnVs+HV4p45eCbrMLRxVho+//E=;
	b=ektGB5O6MpTZ0z1B534Jn7Z2C0p5vvRMdA7lq3YVetRA6XLEX2jzrPiB5olQh/eOp5yg
	 5JHlai+S/gOajC2nVBMoFZAHjTXIV5GgSywssuROU+/Q8ZNN1bWKmQH+OoxgrjfrAe9V3
	 jXdx455Pyf4PnWA+ztFMhK0/iB0v3SRj6WxvQ3ftAVvE2b5dQx//qEKUJ/yauC5wFK2RF
	 aR8hakPns2UOBllZ4vRtHQjRKvgUxBvXMNp6Dqp6I0l2p5GgG3xwSxmVjeorLv+w5vO9P
	 Ca+Z4KW0nkgLcRr79iTPWmyBsQCDnFkvoVrIzQhmdl9XvxKF6FVUtmGQy154hTdo2ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ufsh+8Is;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769CF606A33C
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 19:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ufsh+8Is
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038F81F000DA;
	Mon, 21 Dec 2026 19:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880632;
	bh=ng/Cws5MyFQSoZ7akGnVs+HV4p45eCbrMLRxVho+//E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ufsh+8IsSWMJ7kVFoAAPny703LBFMjW8RxQdE0vSQLVaxdOVVdfwlqpny5bmwUvte
	 PXVJ9oN3L+vwexqWhNiPMshotVqqJ6ubPPnl9532HA0fMrsu5QrYnu3xPpZkNA4WGI
	 0NgcYLgbKWMkWXnTmyf/IVjMatmJ6YfyATbR2fK2DmhWGkPx+s0ySBJVpnJm8ErVB9
	 sv+Pr3MP8ldkg69/mGUVEvJ7gM9zqN2H8W0D49ozGxbdDBIIWhFmiMEE02xInf/SOL
	 hcmhK2+Rgyz6vmUTSuGrIMbwhX4mm7DkD5Hgjiec+0b45RO18NFi87nlnAxyct4nnC
	 Ui0u4sQASs+WA==
Message-ID: <sashiko-outbox-282786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] RDMA/efa: Use __GFP_RETRY_MAYFAIL for
 ring allocations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221171316.1184659-779-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-779-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:17:11 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [Critical] RDMA/efa: unsafe streaming DMA mapping in
  efa_zalloc_mapped() [1]
--

commit d00eb3b48728c4aba89de252d844055a785c6927
Author: Michael Margolin <mrgolin@amazon.com>

RDMA/efa: Use __GFP_RETRY_MAYFAIL for ring allocations

This commit adds __GFP_RETRY_MAYFAIL to the alloc_pages_exact() call in
efa_zalloc_mapped() so high-order RQ and CQ ring allocations retry reclaim
and compaction before failing.

Link: https://patch.msgid.link/r/20260917105101.9365-1-mrgolin@amazon.com

> diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/h=
w/efa/efa_verbs.c
> index 2d28d68efe776..0b0396e190f22 100644
> --- a/drivers/infiniband/hw/efa/efa_verbs.c
> +++ b/drivers/infiniband/hw/efa/efa_verbs.c
> @@ -190,7 +190,7 @@ static void *efa_zalloc_mapped(struct efa_dev *dev, d=
ma_addr_t *dma_addr,
>  {
>  	void *addr;
> =20
> -	addr =3D alloc_pages_exact(size, GFP_KERNEL | __GFP_ZERO);
> +	addr =3D alloc_pages_exact(size, GFP_KERNEL | __GFP_ZERO | __GFP_RETRY_=
MAYFAIL);
>  	if (!addr)
>  		return NULL;
> =20

[Severity: Critical]
This problem wasn't introduced by this patch, but should efa_zalloc_mapped()
[1] use dma_alloc_coherent() instead of pairing alloc_pages_exact()
with dma_map_single()?

efa_create_qp() and efa_create_user_cq() use this helper for long-lived
shared rings without calling dma_sync_single_for_cpu() or
dma_sync_single_for_device().

On systems with bounce buffering, strict DMA coherency, or Confidential VMs,
the CPU and device can see divergent or encrypted ring data, causing corrupt
descriptors, missed completions, and dropped traffic.

[1] https://sashiko.dev/#/bug/linux-7f326d2e-9ea0-4111-aa0c-5719e4e51469

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-779-sashal@kernel.org?part=3D1
