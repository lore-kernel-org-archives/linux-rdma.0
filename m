Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604839;
	b=kByiE3Pe62pR8kRD+Z8XAaMp+tpY2raYGPkOMKgjpH3cw0BTUp2eZ9dkj6QRm+Cd2CDG
	 2841PlgNxrQ2poJZIwG4tsmsrAqzcs48aghuqJinp8Bm41lQPY01Fr3+diz84LE67GDqt
	 ol+miDeyO5dHfrALCxTM8OuL8++wiYwThQgpCGVV4Yd1JKGLf4UqJaSqNKJ0nzMDU32oK
	 r2EdmbPAsNLdPayXOkOuMDQ23oYF75TanZkWCNfhjbKz5UPk/T9z8RvO0evx2CqLF2837
	 XnEfBEuxd1Vp1xu3Z17b7jJyGowNmWTOIozMA2NW9PH+jMYLyuxciAsOfteo8JlmAqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JbWd3dJdl/vE9aYlYJPKOYVFjbUddO3wXu43p4Ggky0=;
	b=HahlzZ/pcrHbwrczWh/b0S09G4Ru17xdgogxrgorgjRWPFslqykKau66IAZOOtc4r9rN
	 Cshg7+mG8Vz4ZuHa1bFA9mInjFc8lrwrOBww85czCngwIEFgnBbvTEMhzHuzcy9Q+JbLl
	 MAK60Wc3Og/c0eBGFKvPHnqbp9O44NW6L4GygjGxOgfX02ntvZiQ4l95kzEMM/b9Q80xj
	 VD9YypWW1JY4d747IEMV5Ax4GNodJS17BGmaYckpGxwsTr6uzGw+tlMhmkoOqM3wuTaLe
	 L7atJy08RNVhwTEbJcOFFiiRhnju6HUNQeThmpg4tEpsQagMKfQd7Pr1+7+GC+yZoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC5uduKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F72606A334;
	Fri, 18 Dec 2026 14:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC5uduKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FEA1F000DB;
	Fri, 18 Dec 2026 14:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604839;
	bh=JbWd3dJdl/vE9aYlYJPKOYVFjbUddO3wXu43p4Ggky0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CC5uduKAM1Wc/B3gZZUXgR+ztG6FFiMW9LzgjsPSMRms9rootxXgZ7qITaF1hnXXM
	 rSMGrwbyFFA+NxpbilSIKWJX0Etu/fkgDL3daCnstVyxM/GmT03IsbndOIJpYxF7/F
	 urIaIC5mBNOVBmknKo+KvWybMtCZigZn1JFSGre9UNtbnknva720Vv+ALfL4/OCOo6
	 5LdujTcXfVxxx6uKEjvxDrGowwatA70JQ90wozHVRR2nzPR3a83ZU4TyG4jHTv2G/1
	 eEuRi+ppeA129G9GWBIErhk60hhe1lKYoKr1jAry13oOe1JJ2sjMmR3FfF166X6+xF
	 vwLylCa7F+gxA==
Message-ID: <sashiko-outbox-277948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v17 4/4] net: mana: add dynamic HWC queue depth
 with reinit path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.4@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.0@linux.microsoft.com>
 <hwc-v17.47d894491436d81db492091cf21791e8.4@linux.microsoft.com>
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
Date: Fri, 18 Dec 2026 14:40:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: mana: mana_hwc_depth_fits() caps depth at 8 and demotes
  >8 to 1
- [Medium] net: mana: redundant SMC rebuild and synchronize_rcu() on
  fixed 4 KiB rings
- [Medium] net: mana: invert MAX_REQUEST and MAX_RESPONSE HWC message
  size limits
--

commit 06620b4000453a35f84bab41ece66f8213d4d301
Author: Long Li <longli@microsoft.com>

net: mana: add dynamic HWC queue depth with reinit path

This commit adds a reinitialization path in mana_hwc_create_channel() to
rebuild the HWC at a PF-reported queue depth above the depth-1 bootstrap,
along with doorbell validation, EQ IRQ registration ordering, and
PF-reported message size limit enforcement.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index f4ef75a1eb371..16927aa978bbc 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -73,12 +76,29 @@ static void mana_hwc_release_slot_locked(struct hw_ch=
annel_context *hwc,
>  	bitmap_clear(r->map, msg_id, 1);
>  }
> =20
> -static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *m=
sg_id)
> +static u32 mana_hwc_tx_msg_limit(const struct hw_channel_context *hwc)
> +{
> +	/* Per the MANA HWC firmware init contract (matching
> +	 * mana_hwc_init_queues()), HWC_INIT_DATA_MAX_RESPONSE reports the VF
> +	 * send (SQ) buffer limit and HWC_INIT_DATA_MAX_REQUEST reports the VF
> +	 * receive (RQ) buffer limit.
> +	 */
> +	return min(hwc->tx_msg_size_limit, hwc->max_resp_msg_size);
> +}
> +
> +static u32 mana_hwc_rx_msg_limit(const struct hw_channel_context *hwc)
> +{
> +	return min(hwc->rx_msg_size_limit, hwc->max_req_msg_size);
> +}

[ ... ]

> +	tx_limit =3D mana_hwc_tx_msg_limit(hwc);
> +	rx_limit =3D mana_hwc_rx_msg_limit(hwc);
> +	if (req_len > tx_limit || resp_len > rx_limit) {
> +		spin_unlock_irqrestore(&r->lock, flags);
> +		dev_err(hwc->dev,
> +			"HWC: message sizes req=3D%u/%u resp=3D%u/%u exceed limits\n",
> +			req_len, tx_limit, resp_len, rx_limit);
> +		return -EMSGSIZE;
> +	}

[Severity: Medium]
Are HWC_INIT_DATA_MAX_REQUEST and HWC_INIT_DATA_MAX_RESPONSE inverted here?

The HWC transport only sends requests from the VF on hwc->txq (GDMA_SQ) and
receives responses on hwc->rxq (GDMA_RQ).  Before this patch,
mana_hwc_init_queues() only received identical 4 KiB constants and ignored
the PF-reported values, while mana_gd_create_dma_region() and
mana_ib_gd_create_dma_region() read hwc->max_req_msg_size as the outgoing
request limit.

With mana_hwc_finish_channel() now mapping HWC_INIT_DATA_MAX_RESPONSE to
tx_msg_size_limit and HWC_INIT_DATA_MAX_REQUEST to rx_msg_size_limit, a PF
advertising asymmetric limits causes mana_hwc_get_msg_index() to reject
valid requests with -EMSGSIZE and mana_hwc_get_max_req_size() to return the
response limit to DMA region callers.

[ ... ]

> +static bool mana_hwc_depth_fits(u32 depth)
> +{
> +	/* ESTABLISH_HWC passes ring base addresses without sizes, so every HWC
> +	 * descriptor ring must remain within its fixed 4 KiB wrap point when
> +	 * sized with worst-case WQE/CQE/EQE slots.
> +	 */
> +	return depth > 0 &&
> +	       depth <=3D SZ_4K / GDMA_MAX_SQE_SIZE &&
> +	       depth <=3D SZ_4K / GDMA_MAX_RQE_SIZE &&
> +	       depth <=3D SZ_4K / (2 * GDMA_CQE_SIZE) &&
> +	       depth <=3D SZ_4K / (2 * GDMA_EQE_SIZE);
> +}

[Severity: Medium]
Does mana_hwc_depth_fits() cap the HWC depth at 8 unnecessarily, and should
mana_hwc_prepare_channel() clamp larger depths instead of falling back to 1?

HWC always posts single-SGE WQEs (64 bytes on SQ with hwc_tx_oob, 32 bytes
on RQ), so sizing the rings with generic 512-byte GDMA_MAX_SQE_SIZE in
mana_hwc_create_wq() and mana_hwc_depth_fits() limits 4 KiB rings to 8
entries when the shared CQ can hold 32 concurrent requests.

In addition, when the PF advertises a depth above 8 or non-4 KiB message
limits, mana_hwc_prepare_channel() skips the rebuild and stays at bootstrap
depth 1, serializing control-plane RPCs such as RDMA DMA region creation.
Since mana_smc_setup_hwc() does not pass a queue depth to the PF, clamping
to the maximum fitting depth and applying the runtime min() size limits
would preserve HWC concurrency.

[ ... ]

> +static int mana_hwc_rebuild_channel(struct gdma_context *gc,
> +				    struct hw_channel_context *hwc,
> +				    u16 q_depth,
> +				    struct mana_hwc_init_report *report)
> +{
> +	u32 saved_timeout;
> +	int cleanup_err;
> +	int err;
> +
> +	err =3D mana_hwc_teardown_queues(gc, hwc);
> +	if (err)
> +		return err;
> +
> +	/* Snapshot the bootstrap timeout after fencing the bootstrap EQ so a
> +	 * late HWC_DATA_CFG_HWC_TIMEOUT update is not lost on fallback.
> +	 */
> +	saved_timeout =3D READ_ONCE(hwc->hwc_timeout);
> +
> +	err =3D mana_hwc_build_channel(gc, hwc, q_depth, report);

[Severity: Medium]
Can the host-side HWC structures be resized in place instead of running a
full SMC teardown, synchronize_rcu(), and second SMC setup on every
multi-depth bring-up?

Because mana_hwc_depth_fits() keeps all four hardware rings at 4 KiB and
mana_smc_setup_hwc() does not send a queue depth, mana_hwc_rebuild_channel()
tears down and reallocates identical rings, runs an unconditional
synchronize_rcu() in mana_gd_deregister_eq_irq(), and allocates and frees
gc->cq_table twice on every probe, resume, and reset.  On hosts with many
MANA devices or SR-IOV VFs, this adds linear probe and resume latency.

Since no WQEs are posted before mana_hwc_test_channel() and
mana_gd_process_eqe() gates CQ dispatch on gc->cq_table, deferring cq_table
publication and resizing only the host buffers (inflight_msg_res,
caller_ctx, comp_buf, and msg_buf) would avoid the redundant firmware
round-trips and RCU stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v17.47d89449143=
6d81db492091cf21791e8.0@linux.microsoft.com?part=3D4
