Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416582;
	b=0DVBWZT64e8dLegDYwTQj4T367dq1Fmqt5skLLJPO2y+KZY20naAf6/LXkiCBZ6n/qR1
	 YXMaD0OMUPDnnGvyVZQyv7QO5II8Rt1CoxLIU4rO3i153Sww6QRoT+RPAsZu+YNtX3MjJ
	 wi11aRAOB5yglYPQwjn0hlNEKBL8gZfLne1ePWPC9P1LRUc4mvGbE7Lya05jtiAJdWo8M
	 Ht+2TyyNaoHP9SfLulelhDKEQ0Anrf9frVtAA1EswIHDpLwhNhy4IXMBrefYiQRLvHhp+
	 dAbv/z9nJp7dW36ij5Fw0qiRRp1ki74hJh84XKfkEmoWeTnJDKl1j3FW4pZHk1ZSyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6IfPKG0nlxz7b8+7YSdugwMXVYN+g9Yz24OwBIGuM5E=;
	b=HQBWo78rvAVeS3UIB/H87PQEgZznZbnWMSHbCkGj9l19v3J7YD/kDSx1z5vv8BtAZYX+
	 SI7nVxFz8j1QUCH0FeQjKRqoTAgIiHUNCj1rVLOVrsoZ5TzqF1sWX38iSdtpBITnaeGhC
	 egUS9ENlHFF6X1Q3y4gNAVTwhh9GQ5V04Fg6GrPtgTgbaVcBXGs/B5Im+jCDL93xIgFj/
	 JF4kaJvrcBp9u45g51a8RFzRt+OfLUbGRQImvX/cxAATg9RROpHbxrxgPbiMfwPz12YFC
	 KsNVecp9byA014BeYN3PofYCVrBd3Sl3zVy5D+FkbkPPWftkKJ7UhCOOk11uh165SUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gt2Cev9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CB5606A31F;
	Wed, 16 Dec 2026 10:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gt2Cev9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9821F00936;
	Wed, 16 Dec 2026 10:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416581;
	bh=6IfPKG0nlxz7b8+7YSdugwMXVYN+g9Yz24OwBIGuM5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gt2Cev9YorsTs6MkX7sevEAz4tv7KDTVk4T1Pre7NHfkJrty5VjWgyTkyeENWodMt
	 /lIas3yireCbTTURSlyHUqlXZDbC6kIiydyzCn4Dx1lKURmA7a2N+kJzLNSBCGQp1j
	 nYW3Y5sGjDEnSEcPFr1Feelon2jrnNZZFOZ8YOv/0qDGNjZpq0m1g4jz5LS6d24TMq
	 o7ML70997v2jrE9SnNfyvY8bzumw/GD6OfIO3DUJ9hVvrvHoUOQStAvi/B8cEUBPTd
	 Pf1wUsChQVpHHt51AtBg2wjBqh08RghKhMfDc8mv/SqA61O+r9rA+B41NUFFPgDNsS
	 A5C2rDAxyRSWw==
Message-ID: <sashiko-outbox-272738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v16 1/4] net: mana: track when the HWC has been
 handed to the PF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.1@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
 <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.1@linux.microsoft.com>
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
Date: Wed, 16 Dec 2026 10:23:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: mana: missing Fixes trailers on standalone HWC bug-fix
  commit
--

commit 0db9d8a2a05bf68d71627473b886fcfd6afea093
Author: Long Li <longli@microsoft.com>

> net: mana: track when the HWC has been handed to the PF
>
> mana_hwc_destroy_channel() currently uses gc->max_num_cqs > 0 to decide
> whether to send SMC_MSG_TYPE_DESTROY_HWC. That conflates PF ownership of
> the HWC with whether the VF happened to receive the
> HWC_INIT_DATA_MAX_NUM_CQS event: if establishing the HWC times out or
> fails before that event arrives, the PF already owns the HWC buffers and
> doorbells, yet teardown skips SMC_MSG_TYPE_DESTROY_HWC. Conversely, the
> device-reported max_num_cqs and cq_id are written directly to live GDMA
> state during IRQ handling before gc->cq_table is allocated.
>
> Report from mana_smc_setup_hwc() whether the PF may own the HWC (set
> once the setup request is written to the SMC aperture and cleared only
> on a validated synchronous non-zero status rejection from the PF), store
> that in hwc->setup_active, and tear down the PF HWC whenever
> setup_active is set. Stage hwc_init_max_num_cqs and hwc_init_cq_id in
> hw_channel_context, validate them before allocating gc->cq_table, and
> publish gc->max_num_cqs and gc->cq_table with smp_store_release() paired
> with smp_load_acquire() in the EQ completion and throttle readers.
>
> During teardown, unpublish gc->cq_table, detach the HWC CQ from its
> parent EQ, and wait for an RCU grace period before freeing gc->cq_table
> or destroying the HWC queues so all EQ completion and throttle readers
> drain even if EQ IRQ deregistration returns early. Destroy the EQ before
> freeing the HWC CQ, comp_buf, and remaining HWC queues, and clear
> queue->cq.parent on detach so destroying the CQ after its parent EQ does
> not dereference the freed EQ.
>
> Signed-off-by: Long Li <longli@microsoft.com>
> Signed-off-by: Wei Hu <weh@microsoft.com>

[Severity: Low]
This looks like a standalone bug fix for HWC teardown DMA lifetime, EQ IRQ
teardown use-after-free ordering, and NULL gc->cq_table dereferences before
publication.  Should this include:

  Fixes: 62ea8b77ed3b ("net: mana: Improve the HWC error handling")
  Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network=
 Adapter (MANA)")
  Fixes: 684603842b78 ("net: mana: Add support to process throttled EQEs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v16.5fbcc46c021=
fbab95eb9a0844e9c7f63.0@linux.microsoft.com?part=3D1
