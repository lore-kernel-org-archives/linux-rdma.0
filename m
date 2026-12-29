Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544473;
	b=OKunp5Q6qv4ynYEmJS4CoSKse16mahWr7J+QGfJl1A0jp41Bg7xskcFGdStrsfUdPhJL
	 qa1akDF7NRZwcDV98n7n/HMljKseZxa8XQGjDNE8+yECjw+MWzVq8ZG0cGLrOStyig9b/
	 jlqSX1H5tR68Zqnk55GixgnC+674XS9q2EcenNBJZIRcMJb3fEGWAuRYTanOu0/WahJG3
	 xE1uHoDy53+vY2+igKCJZJiiwqXFiT6sHBgTmG7BTsaS7g0xxQYGEPkAyBsgzjK36pVAi
	 QGBIU8izyhee0J5yf7dwfcaMbjZT1AWOezoZCng5Wxpq/6B8a3+jw30iUK2NkheLVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D4yW7+sztAwZmRHR7w1RIVD/cDZ0RxP2Sft2v3dDVUQ=;
	b=21UhNFtEbmNxig/oaGjtEfWFwdzVHUH37LXk+ReGq+T4T4eDQERP46E2xAIpNHwWr4Ja
	 lBlB+YDKeadLaZXIVQUttTG4vVk/VhlPIGgMEYak8viQSHxlAbSJH4rOcNoY5eI3+WU6/
	 VkSUsLuuiQbXlXW4ZmX4Cs+ffid4k56xuFNs7qxv1be2pzCAIbaOCnTANqmf0760+U+cb
	 J2MsASAdA21n9djP9TUcQsS2MvzE/5nxxE9RpzZ1V0U7Jga2mepOEeskvXeA9vVFC98QX
	 gi7kIcJyHN4MR93Ck1xIx42Smzrc3KSbbrCyB69RaVI2QaKFrP6K4wC1SxtIAoRJRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baieh1DO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7F0606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baieh1DO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC5091F000DB;
	Tue, 29 Dec 2026 11:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544473;
	bh=D4yW7+sztAwZmRHR7w1RIVD/cDZ0RxP2Sft2v3dDVUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Baieh1DOrNQOYmaZKNaPXRIs2xdEz2366FMfI0cDi6UNvovmueg4HzoYU+EaCcc/i
	 kY6GUmiz/QZ5mEv6gAeB1QWs4KkmUEzFPkkjIUdziKBnWbrFjRz3fx7qFi6oL38liM
	 Do4zxtXet31cbKK3e/Yu8yXOaDSV7DTsd1k3lMaAWmmcv7TeefocsDyqQab321rtlt
	 dhwT6kx89Go2YBb/cUGA11WrZAvVwI4xSc0d9uWOIxT2HMyrTs/OaPICA4hD2GC7Yc
	 KeA6Q02r5wu6R8z/nkuzcZSlw602PcceDDKg8EYxQswuaHNc703WCVr/VrP5gsPDrF
	 NWaNBrWpL8c8g==
Message-ID: <sashiko-outbox-291434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/ionic: Reject polling of user CQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229113145.3637415-2-shawnq1@163.com>
References: <20261229113145.3637415-2-shawnq1@163.com>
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
Date: Tue, 29 Dec 2026 11:41:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/ionic: commit message and Fixes tag claim unreachable
  uverbs POLL_CQ oops
--

commit 17b42ef2ed2261f956046f73ee4fcbd1aec3d5ec
Author: Shawn Shao <shawnq1@163.com>

> RDMA/ionic: Reject polling of user CQs
>
> Ionic user CQs use a userspace completion ring and leave cq->q.ptr NULL. =
The
> legacy uverbs POLL_CQ handler still dispatches to ionic_poll_cq(), which
> reaches ionic_next_cqe() and dereferences that pointer. Polling a user CQ
> through this command triggers a kernel NULL dereference and oops. Systems
> configured to panic on oops can be brought down.
>
> Return -EOPNOTSUPP before accessing the ring when it has no kernel mappin=
g.
> Kernel-created CQs continue through the existing polling path.
>
> Fixes: b83c62055b6f ("RDMA/ionic: Register device ops for datapath")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

> diff --git a/drivers/infiniband/hw/ionic/ionic_datapath.c b/drivers/infin=
iband/hw/ionic/ionic_datapath.c
> index 75f82c21cc037..4f23d9c59de06 100644
> --- a/drivers/infiniband/hw/ionic/ionic_datapath.c
> +++ b/drivers/infiniband/hw/ionic/ionic_datapath.c
> @@ -481,6 +481,10 @@ static int ionic_poll_vcq_cq(struct ionic_ibdev *dev,
>  	if (nwc < 1)
>  		return 0;
> =20
> +	/* User CQs are not mapped into the kernel. */
> +	if (!cq->q.ptr)
> +		return -EOPNOTSUPP;
> +
>  	spin_lock_irqsave(&cq->lock, irqflags);
> =20
>  	/* poll already indicated work completions for send queue */

[Severity: Medium]
Can legacy uverbs POLL_CQ actually reach ionic_poll_cq() on a user CQ?

_ib_alloc_device() omits IB_USER_VERBS_CMD_POLL_CQ from uverbs_cmd_mask,
and ionic never sets it.  uapi_finalize_disable() drops disabled write
commands and uapi_finalize() routes them to ib_uverbs_notsupp(), returning
-EOPNOTSUPP before ib_uverbs_poll_cq() or ionic_poll_cq() is ever called.

Kernel-created CQs always allocate a non-NULL cq->q.ptr in
ionic_create_cq_common(), so the claimed NULL pointer dereference is
unreachable and this check is dead code on the polling path.

Carrying Fixes: b83c62055b6f ("RDMA/ionic: Register device ops for
datapath") also queues a non-bug change for automated stable backporting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229113145.3637=
415-2-shawnq1@163.com?part=3D1
