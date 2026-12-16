Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416583;
	b=sS/ux8qPi/APCKpUW+6V9pJw6z/3sG/ztP7UTsZIn7Dj3/TamzhnPIAV0NhrIEUGWoH+
	 +uLzsNXQ+/WCqy8+scf49oKpGgf7EGDAFzJfibYt0LMKdWChutHevqIxyxEilxIBZDR40
	 Ym9Tq1pf613V+YOj3jGuRDF3Yn0mRgGKvmM91Dy4XyGWbky0pkSNTO2WdII6iCJ+w7DOX
	 RM6z6c9Y+TwJsbzLmJVfyZMbT+SWwHIKB05Xq/yTVSSahslZfgd1QSfGUjNZbL8Cql8dX
	 24mJT+3cdfPBVkOhJTA/DMWbwhQvZDaOseczNvk9vHyvyXh9EFn94etthS/sD1ZFzOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7hdLwzfCKGZL168zg4hrs9C0z+RIG/LfgcBg/2qMJL8=;
	b=pPG2afOHJJ2eQ/N5wi7NJ1KeRGzpFzApGPPDol0d9qxMGgf+IoZcvs8dt4BwJOlkbu0u
	 QU1aYhJZHlZrjEOVknyaFXwjRNjWkSBKSkQQeXbzaTTeLFfQJYK6YiITzW2/ZlOau/c+w
	 3O8iA5IPjGCPUX/LZjeG1DEY/o0RM3w3r3EQJAsufcdNAB/4e734FgnAIL+8v/IlIwfVy
	 KZzSXp+vOzC+NpEcWiQARiwrsbQeb0CnP94Yu2oQSRDNZca4lGFIAUsnXylhKGJ7raTRy
	 mzoNlliyq19bs7FHQ/cuewiUEcCCKAsk8MIZNX7Mfy31emcUcO0bDHTvHTed6ihVKdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ6o+KXo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC93606A322;
	Wed, 16 Dec 2026 10:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ6o+KXo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7694C1F01565;
	Wed, 16 Dec 2026 10:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416583;
	bh=7hdLwzfCKGZL168zg4hrs9C0z+RIG/LfgcBg/2qMJL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WJ6o+KXoTWSZ3h54McdTZdbXxC9U1cAy4tqqNwV5l6h9yO/ASf/o6kmXgZI2oW0f4
	 tsX6uQNkgyK7EQKUkSpqqAjS3puafqDGWhwYI8achlfuf6sj5Yh8up77SVpgO7e8qB
	 X2UyHvfky5pczaYXH+9OqJtG04LWJnLhQPY22GCufgaSAJs/y+qKEQoUsNrtfR+Tga
	 e3yvjQ+p96uGAb7JTBntPCsB+Uu+oHKFdYI4Wgp5n/3vSLhO2ik7AwlbaM+kDgUPVt
	 IoH3caDxg7nNZqKl4cpSqxMndnNmXh2qN+84vuCmgxLjh7q1pRAu989cEqKtDQbIBC
	 3fFd9lB3SVNPA==
Message-ID: <sashiko-outbox-272741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v16 4/4] net: mana: add dynamic HWC queue depth
 with reinit path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.4@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
 <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.4@linux.microsoft.com>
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
Date: Wed, 16 Dec 2026 10:23:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: mana: mana_hwc_depth_fits() caps depth at 8 and demotes
  >8 to 1
- [Medium] net: mana: redundant synchronize_rcu() waits on HWC rebuild
  path
- [Medium] net: mana: inverted MAX_REQUEST and MAX_RESPONSE HWC message
  limits
--

commit 511773b4ddd86a9a4220b0466675daa93283c08e
Author: Long Li <longli@microsoft.com>

net: mana: add dynamic HWC queue depth with reinit path

This commit adds a reinitialization path to mana_hwc_create_channel() so
the HWC can rebuild at a PF-reported queue depth above the depth-1
bootstrap value when it fits in the 4 KiB descriptor rings, while
enforcing PF-reported message size limits and hardening doorbell and EQ
IRQ initialization.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index aa1ca5fa278d8..750e0cdfefc86 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -71,10 +74,27 @@ static void mana_hwc_release_slot_locked(struct hw_ch=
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
> +
> +static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u32 re=
q_len,
> +				  u32 resp_len, u16 *msg_id)
>  {
>  	struct gdma_resource *r =3D &hwc->inflight_msg_res;
>  	struct hwc_slot_waiter waiter;
> +	u32 tx_limit, rx_limit;
>  	unsigned long rem, flags;
>  	u32 index;
>  	int err;
> @@ -91,6 +111,16 @@ static int mana_hwc_get_msg_index(struct hw_channel_c=
ontext *hwc, u16 *msg_id)
>  		goto unlock;
>  	}
> =20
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
Are HWC_INIT_DATA_MAX_REQUEST and HWC_INIT_DATA_MAX_RESPONSE mapped to the
wrong directions here?

The VF only transmits requests (req_len) on hwc->txq and receives responses
(resp_len) on hwc->rxq, and existing callers like mana_gd_create_dma_region=
()
and mana_ib_gd_create_dma_region() read mana_hwc_get_max_req_size() as the
maximum outgoing request size.  Previously the RQ/SQ pairing in
mana_hwc_init_queues() was inert because both bootstrap constants are 4096
and PF values were ignored.

With this patch, mana_hwc_finish_channel() assigns HWC_INIT_DATA_MAX_REQUEST
to rx_msg_size_limit and HWC_INIT_DATA_MAX_RESPONSE to tx_msg_size_limit,
and mana_hwc_get_max_req_size() now returns mana_hwc_tx_msg_limit().  If a
PF advertises asymmetric limits with standard VF-request / PF-response
semantics, mana_hwc_get_msg_index() will reject valid outgoing requests with
-EMSGSIZE and fail to bound resp_len by HWC_INIT_DATA_MAX_RESPONSE.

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
Does checking SZ_4K / GDMA_MAX_SQE_SIZE artificially cap the rebuilt queue
depth at 8 and defeat the dynamic depth optimization?

HWC only posts single-SGE WQEs (64-byte SQEs and 32-byte RQEs), not the
generic 512-byte GDMA_MAX_SQE_SIZE or 256-byte GDMA_MAX_RQE_SIZE used here
and in mana_hwc_create_wq().  The actual 4 KiB ring bottleneck is the shared
CQ at SZ_4K / (2 * GDMA_CQE_SIZE), which fits 32 inflight message pairs.

In addition, mana_hwc_prepare_channel() skips the rebuild whenever the PF
reports a depth above 8 or message limits differing from 4096, demoting the
channel all the way back to bootstrap depth 1 instead of clamping to the
maximum fitting depth.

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

[Severity: Medium]
Does mana_hwc_rebuild_channel() introduce two back-to-back synchronize_rcu()
stalls and a redundant SMC teardown/setup cycle on every normal probe and
resume?

mana_hwc_teardown_queues() calls synchronize_rcu() after unpublishing
gc->cq_table and detaching hwc->cq->gdma_cq, then calls
mana_hwc_destroy_cq() -> mana_gd_destroy_queue() -> mana_gd_deregister_irq(=
),
which executes a second synchronize_rcu() (four total if the rebuild fails
and falls back to bootstrap).  Because mana_driver probes synchronously,
these stalls scale linearly across N SR-IOV devices during boot and resume.

Unlinking gc->cq_table, child_cq[], and gic->eq_list before a single
synchronize_rcu() would halve the RCU waits, or resizing only the host-side
buffers and tables while the 4 KiB hardware rings remain unchanged and unus=
ed
would avoid the SMC teardown and RCU stalls altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v16.5fbcc46c021=
fbab95eb9a0844e9c7f63.0@linux.microsoft.com?part=3D4
