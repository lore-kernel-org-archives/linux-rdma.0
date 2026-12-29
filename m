Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798565168;
	b=eWvRNgkWfTjdXdNa9pcbFfvOyZ3kualHuD8LU8BLJkhVAQphTavyK0c7D0fGDxCj0vGN
	 w5v/eS9FJ/g3m1u4sssSJpCc1Ns5BqW4tJ8796/24zjiLJ4V/eyGWdo0yzSv7D/bqjw0b
	 sTXS0bNqnnvDLoAg1IQMFjaK7N/0rgNApXXrfIPzd4B4ydcGwii8pbt1WPP7g0Eyik2tR
	 lPy2f9xyMZ50JHPOULV/qsI6gF6VaWXVfy9UTatBcoqHbQafWdf9AtWqx36OiYyzpmCBY
	 13KTQRV6ZWEPxQJkbXLfOPN3WHl3AOFTxIwqxOqTnCKmsYqH5R2aM+9/B3oT+hmfCgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
	b=v2HIPWT9CD5unQfqEA5REkP9n+Eq9+3KTIMSQgiOtlpkwkX7bNlbzZFz5vM6QaBCpIVK
	 vcHXkEU12U+1RJgeL2wC6hAmgZlQxyEFqJhErxFV4vp7kBWPfQKWKPf/MzIOLDKJv2mus
	 JwTPeel9MCMek4y7nsT0l52C+Uxu1IO9FXLS/PftPowIeiFqUNdaCsc3oAzuOSlerprsc
	 kaMl/awrYvM3kBPSmCUeldKdSCtQh51COtwFhGozABXaCwagvjPr+bNO+h4JYtQsiv7zd
	 XPkQ9CtfT/GVwny8pYeaVvHYiKDN85nCBgnhvaHuTNy2ypPN8/pDaWN1N+ZYp7btVLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RSqprTnR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5AF606A335
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 17:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A5AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RSqprTnR
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-52c797a57bcso1362215fac.1
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 09:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798565167; cv=none;
        d=google.com; s=arc-20260327;
        b=b2WwCJ4pDb9AG7Q4DHqlAS4GKsL1NYL6zJARvcl2dFalzhxOxvz1m7eYieNhc7Z3g0
         7V/fNrRsb9lvxPqKWsSScqjrDgMzGYy8LVfPa+lcFdkX04PYaUBpV8ybEjYO1bOjcE1A
         4HEPRQZZWDYXrD7fFsXOeZbfGkV9AUI8/H2MsfOvbJenvG6oTGhlpC/zMAnFUj9VWnth
         1SO5NAZqBWAcPoUzpvOC6d2gFX1f/3zgLyJ9/STLgApobcqJcBQZ7NtHmlmvyuGrpLlH
         4Y/tt04cssB9OxISgfVkPGu360joNNQ8Lh5JPz6wiH532knLX2Mm13ckCVEjkeDGmt09
         fzkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
        fh=Je+XfjZZELYMeUFG782y9M4oZFPTVtwBgMoamcbwTg0=;
        b=Rek38xj6bQuNgvG5Uc1qzjtuF7Iuq/ttxGaH+PuqWHZk5dVMqIFGadKJT3MPRXuyp7
         u9gD6QyBCNqKVc7M+ycrWPTnRdlkpiOT8lgQLACWRZqmeHe689Oo8uMZtdpzUe0pYuSP
         G42/MhPHGxpzDV1UNyK+8uflUEi7adIaeGfNOHIIQSlbXH5MRk6bU6DRi9ADhCf6RMqK
         oMkIE9HCDjgWqptO5ue5KGJ9rwzaQ/s0GvUFzeRaovFGQ2EnjjxG+rHLlVYvwOPIh+U7
         afMnRHgpPkQ+tzxUdTV9fOMghDdM95lIIIrb6t2o0gDXZMCrX60ediB3WlZo4zCePg1e
         kb+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798565167; x=1799169967; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
        b=RSqprTnRnnOGXwFsXNaB4fP4rMOcb7SSmvlU/3n0ZyUyKO+Z3lakpt6CkJGw8E1391
         NMbA1Rui9yay4CBbBz8gBfoxpB63UdPkoHpnRci4Vl2SZhX2CR1LYlyf3vIpbTo8cSjD
         IGhafffQfQYQylWqrTf5ZgHkulqAXJKhTNbM2eFIv/h5+1u+mAazamn5GkCLeEK0ihJi
         d/2wBEqKxn/oUuhN1zTLP2BAyQBV08itdalMQ12j8dlVcycC2RMd69h3CTHpPsHJjJ+Z
         xGQdbwKpfWSiLvJYskTivTsCBC/gRCzmRfhxcs2Wd7lU13p575faHM7cwvE8WfV4YFIv
         zRpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565167; x=1799169967;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tPH3k/3W8xykRZ4x2zkB0N+0QtdvUAXZhmClpemUYf4=;
        b=1aWq2SZa/mNsh2jIVDodq0Pv2N/cuFU0wAylleW62Vzr4dfAC4SLYIR2Jt0X5hnchx
         +vPuHB6qLrcNjyS2kXob6bvuGuOGDm6JkPRRCCaNiExAOAmRBPpefTBKMxRLKYmJfq09
         O8p5exnWrKcTC5Y5maBbhjmhwJNP7l65F2UPQw4UCTEE65gx5YhgYAUjyaYQjMUtX93e
         QgfWVafMoKHDOAF0lRdlx0wBl1YKU371O7LEwuR0xFuwVYxXFOZPfxOasDU8+SiX1v6Z
         MTUjTFjKe31oDluJxIzm1lMTxTdc4hcIBibqRtkQ84KtKJ+jk/Akl8b7TE1BsKpifvyo
         HxMg==
X-Gm-Message-State: AB4q+uFEAHz8PD+N6eIMwDiDlBGglwre261Zs7gMESE8pGr8qJXjzCzG
	vPJb0NRhcmvicC0gOiWg2MRtg17KARKGc/OnpPzPUj1U3pmTFhhB6h77zNf/FnRkZ1BnollR8a5
	SRmyGlfHDmaizhHJx7eqvJ5O38lWG4ysaa/5RWlgvOto9fWMqGR+9NIbyrFs=
X-Gm-Gg: AZFdTZeTzJoprBF1PabBffmWrph+71OCIBW5VgwHMEtUDsD0q4nVy2nnaOObR1dqXwT
	ZGWJGhLvJfauWgCTPwreW0IW94laQjxAOQWaqYB+akjM3ekhtouKA2n38alwzoO+IUnF36Xs7Bg
	J+7QI5d7+VXUwZyrfHhCnTG9TuixNSvhK9wgDF0k7xgIx+l+kiNb1BgINDD4RwbgAc9UXGMx0gB
	wHSSaXenmNWJ2aBhZyVtU8BPvaYdt9Q7vVQ/cqI9b8nam5kcHTvG5v63mrJORziaQUJo26S1WlF
	Bn9jeTq0x8J0x0OYMqTxQwC/kui2UmWcahjwXRDXiKK/zmnjlAum91qWmCnGCRD0yd/RdAk3T0e
	mpGY7012QEJx6qxL4xozKS3BFu16bUL6j2VXih3eekdCmAb7CGmcJvdcaDjaTCJmBhEHHzHDXk/
	vP9vfmb7Z9MFVPCjT3c7P3Szr5qBqWwLPWTOqrXmLVN0XpavX0Ks+ll5N7
X-Received: by 2002:a05:6870:c2b5:b0:507:c7:6ef0 with SMTP id
 586e51a60fabf-51a72c80cbdmr19314505fac.5.1798565166769; Tue, 29 Dec 2026
 09:26:06 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229170456.303187-1-jmoroni@google.com> <sashiko-outbox-291907@kernel.org>
In-Reply-To: <sashiko-outbox-291907@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 12:25:55 -0500
X-Gm-Features: Aa3M54p93g_d729Hc-wuclykpoikwQO9FUBDX4XUTLtslXhGKRrk4Lq20mLnBNM
Message-ID: <CAHYDg1Seg5S3s+8-GcdSP-a0h9beBMiyZH1zrNgW4Fo2CnM_HA@mail.gmail.com>
Subject: Re: [PATCH rdma-next] RDMA/irdma: Remove 4G DMA segment boundary
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: Low]
> Can this race with active LAN DMA on dev->dma_parms->segment_boundary_mask?

Yes, the store is unmarked and the netdev can already be doing DMA at
this point. I don't think it can cause a problem though:

- It only changes once per PCI device, before the first ib_register_device()
  call. Later vports and rebinds store the same value.
- A single read sees either the old or the new mask, and both are
  valid. ice/idpf/i40e only do single buffer mappings, which read it
  at most once (and only when bouncing through swiotlb).
- The only code that reads the mask more than once per mapping is the SG
  path in iommu-dma. On these devices, only irdma maps SG lists, and it can't
  do that before the device is registered.

This is also the same thing irdma already does with dma_set_max_seg_size()
on the line above, and what bnxt_re, cxgb4, ocrdma, qedr and hns do on their
netdev's PCI device.

I kept it in irdma so that it only applies when RDMA is in use, but I
can move it to ice/idpf/i40e probe instead if that is preferred.

Thanks,
Jake
