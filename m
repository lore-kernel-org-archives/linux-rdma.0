Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417823;
	b=0WImQBUaILi659X7xur8i2LQZUr3exOXKP8iFBDYX+2j+0b2/yHf5XyUxOHIeqnKcp1U
	 M6hN3EVar6bXp6jc0FIY+I8hRJ2+sIL/oWk+mzEBReat31gnRT8NPbLBPQtThAndmlZsg
	 6krGHzaIvihIDjqgCHJWMsWeQMOW/T8g48ugC1JNGfcwQ45M4QdXxqMog9V2oJS4IhqfL
	 SZJ13LuIa7GabnGYFFfnCoOEfpDWLgof1J2nE6RWkn2LlU+ZXiroMp3Vn+P92K76hk+1Y
	 /a3jXXB7auGPUp9IbNtlSoJgLUYuVgee/axX7INfw/d8DJbBeSi39MujnfeMsSDhaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417823;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VeHphAhNDd2rHtaIhQ1RysfKTVhe+sOvrvUwqsGML0w=;
	b=jWjTBNkraq/AZVS/NFSZhoXMDt6jv5Q/Zwx5lDTFyzYUjkP6qo3qbJq+wW1/kQq91NIL
	 ApXRkCr4Wl3dzs3QcGa/ovJ3n+n6TEzd1EsV7+iMPXBe8HmRlaO5PZeuWOxJbAMn9Prj9
	 Yg7ermQ1da4Ewqqy3nmsW+WSd/MKp7lJaADvzT1UqCJ7EBum7R3gJlMFQDb30x5QcQoOZ
	 i9uWpYsqJSQpIkqZm5n8lBfx+CQ0Mf2ccvrXpc1SUSD+2tjIU2WqGp2vzRPWOzst4Plis
	 w6UGlShkVIawd1uUohK9ZP/wiCcUSb8qrYshHfGgfPl/EcViXZqpcEidynys6rwy4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wi0wKoR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2DE606A68D;
	Wed, 16 Dec 2026 10:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wi0wKoR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753241F0156B;
	Wed, 16 Dec 2026 10:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417823;
	bh=VeHphAhNDd2rHtaIhQ1RysfKTVhe+sOvrvUwqsGML0w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Wi0wKoR2Ei2zTUS+jhDn3K9LNSeLpY/xWoB+pIPE/mgJfw48niKUGcz49mUBR5WVk
	 VUKKto4kPs6065T+mT11AnNCNhId79k0JD63Z2yVNZ338u68lqaj8074YN+h5ePGLM
	 455JbSKE366ZqNtc7/B/gatt9p6lFgEGiQQ2BZYs6zukNzM9RncOWYurstvxrZN5/U
	 6BDOd3dbpw/exmhPnFRrGnNE6w6MurQPe+UXJjwhs89ktiik6APskFT9MKZAuEtTBs
	 78s/5l6Vy4/uI7iVMtgBy0ReuFwDg8RR/WbuV/ENpMLYN54qbi49aSSzyTPAsyLPGY
	 ljttd1qgAN3sw==
Subject: Re: [PATCH net-next v16 4/4] net: mana: add dynamic HWC queue depth
 with reinit path
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, jgg@ziepe.ca, leon@kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 shradhagupta@linux.microsoft.com, horms@kernel.org, ernis@linux.microsoft.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, weh@microsoft.com
Date: Wed, 16 Dec 2026 10:43:41 +0000
Message-ID: <179741782199.3136.17674351232092291332@kernel.org>
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.4@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.4@linux.microsoft.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch starts enforcing the PF-reported
  HWC_INIT_DATA_MAX_REQUEST and HWC_INIT_DATA_MAX_RESPONSE values, which…
- [Low] The patch fixes real bugs in the existing depth-1 bootstrap path,
  which runs on every probe and resume.

Pre-existing issues:
- [High] mana_hwc_teardown_queues() frees the HWC rings even when
  mana_smc_teardown_hwc() (SMC DESTROY_HWC) fails, and it clears…

--

net: mana: add dynamic HWC queue depth with reinit path

This patch bootstraps the HWC at depth 1. If the PF reports a larger depth
that fits in the 4 KiB rings, it tears down the bootstrap queues and
rebuilds the channel at that depth, falling back to depth 1 on failure.
It also validates PF-supplied doorbell IDs, gates init EQEs on an
in-progress flag, defers HWC EQ IRQ registration, and enforces
PF-reported HWC message size limits.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index aa1ca5fa278d8..750e0cdfefc86 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -71,10 +74,27 @@ static void mana_hwc_release_slot_locked(struct hw_channel_context *hwc,
>  	bitmap_clear(r->map, msg_id, 1);
>  }
>  
> -static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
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

> @@ -91,6 +111,16 @@ static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
>  		goto unlock;
>  	}
>  
> +	tx_limit = mana_hwc_tx_msg_limit(hwc);
> +	rx_limit = mana_hwc_rx_msg_limit(hwc);
> +	if (req_len > tx_limit || resp_len > rx_limit) {
> +		spin_unlock_irqrestore(&r->lock, flags);
> +		dev_err(hwc->dev,
> +			"HWC: message sizes req=%u/%u resp=%u/%u exceed limits\n",
> +			req_len, tx_limit, resp_len, rx_limit);
> +		return -EMSGSIZE;
> +	}

[Severity: Medium]
Is the crosswise mapping of the PF-reported limits documented somewhere?

Before this patch, HWC_INIT_DATA_MAX_REQUEST and HWC_INIT_DATA_MAX_RESPONSE
were read but never used, and both bootstrap constants are 0x1000. The
mapping now rests on the parameter names in mana_hwc_init_queues():

  - mana_hwc_tx_msg_limit() bounds outgoing requests by MAX_RESPONSE.
  - mana_hwc_rx_msg_limit() bounds responses by MAX_REQUEST.
  - mana_hwc_get_max_req_size() now returns the MAX_RESPONSE-derived
    value.

mana_hwc_get_max_req_size() is used by mana_gd_create_dma_region(), which
returns -EINVAL when req_msg_size exceeds it. mana_ib also uses it to
chunk page lists.

Suppose MAX_REQUEST literally means the largest request the PF accepts.
Then a PF that reports asymmetric values would see valid requests
rejected with -EMSGSIZE, or would be sent requests larger than it
accepts.

A PF that reports a value below 4 KiB would also shrink request bounds
that worked before this patch. For example, GDMA_CREATE_DMA_REGION for
large rings or mana_ib MR registration could start failing.

Can the firmware contract for these two fields be confirmed? Or should
the limits only be enforced when they are at least the bootstrap sizes?

[ ... ]

> @@ -290,12 +320,28 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
>  
>  	switch (event->type) {
>  	case GDMA_EQE_HWC_INIT_EQ_ID_DB:
> +		if (!READ_ONCE(hwc->hwc_init_in_progress))
> +			break;
> +
>  		eq_db.as_uint32 = event->details[0];
> +		if (!mana_gd_is_valid_doorbell(gd->gdma_context,
> +					       eq_db.doorbell)) {
> +			dev_err(hwc->dev, "HWC: invalid doorbell ID %u\n",
> +				eq_db.doorbell);
> +			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
> +			WRITE_ONCE(hwc->hwc_init_in_progress, false);
> +			complete(&hwc->hwc_init_eqe_comp);
> +			break;
> +		}
> +
>  		hwc->cq->gdma_eq->id = eq_db.eq_id;
> -		gd->doorbell = eq_db.doorbell;
> +		WRITE_ONCE(gd->doorbell, eq_db.doorbell);
>  		break;

[Severity: Low]
The commit message describes this as hardening for the new reinit path.
The issues it fixes also exist in the current depth-1 bootstrap path,
which runs on every probe and resume. Would it make sense to split these
fixes out with Fixes: tags so they can go to stable?

Before this patch, the PF-supplied doorbell was stored without any BAR0
bounds check:

    gd->doorbell = eq_db.doorbell;

mana_gd_ring_doorbell() then does an unchecked writeq() to:

    addr = gc->db_page_base + gc->db_page_size * db_index;

The other doorbell source, mana_gd_register_device(), already had this
bounds check.

GDMA_EQE_HWC_INIT_* events were also accepted at any time. A late or
spurious init EQE could overwrite the SQ/RQ ids, pdid, dest_vrq_id,
dest_vrcq_id, eq->id and the doorbell of a live channel.

Also, mana_gd_create_eq() in gdma_main.c used to register the EQ on
gic->eq_list before it initialized the head:

    err = mana_gd_register_irq(queue, spec);
    ...
    queue->eq.callback = spec->eq.callback;
    queue->eq.context = spec->eq.context;
    queue->head |= INITIALIZED_OWNER_BIT(log2_num_entries);

With head still 0, the owner-bit check in mana_gd_process_eq_events()
treats zeroed EQEs as valid. In that window, an interrupt on a shared
vector could consume a bogus EQE and ring a doorbell with eq->id still
set to INVALID_QUEUE_ID.

As things stand, stable kernels can only get these fixes by taking the
whole queue-depth feature.

[ ... ]

> @@ -990,11 +1088,13 @@ static void mana_hwc_stop_channel(struct hw_channel_context *hwc)
>  	spin_unlock_irqrestore(&r->lock, flags);
>  }
>  
> -static void mana_hwc_teardown_channel(struct gdma_context *gc,
> -				      struct hw_channel_context *hwc)
> +static int mana_hwc_teardown_queues(struct gdma_context *gc,
> +				    struct hw_channel_context *hwc)
>  {
>  	struct gdma_queue **cq_table;
> -	int err;
> +	int err = 0;
> +
> +	WRITE_ONCE(hwc->hwc_init_in_progress, false);
>  
>  	if (hwc->setup_active) {
>  		err = mana_smc_teardown_hwc(&gc->shm_channel, false);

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
> +	err = mana_hwc_teardown_queues(gc, hwc);
> +	if (err)
> +		return err;

[Severity: High]
This isn't a bug introduced by this patch, but this patch makes it much
easier to hit. When mana_smc_teardown_hwc() fails, does
mana_hwc_teardown_queues() still free the ring memory the device may
still be using?

mana_hwc_teardown_queues() {
	if (hwc->setup_active) {
		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
		hwc->setup_active = false;
		if (err)
			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
	}
	...
	if (hwc->cq) {
		mana_hwc_destroy_cq(gc, hwc->cq);
	...
	if (hwc->txq) {
		mana_hwc_destroy_wq(hwc, hwc->txq);
	...
}

mana_smc_teardown_hwc() in shm_channel.c notes that waiting for the
response is required:

    * For teardown, waiting for response is required to ensure hardware
    * invalidates MST entries before software frees memory.

If DESTROY_HWC times out or returns an invalid response, the EQ/CQ/RQ/SQ
coherent DMA rings and message buffers are freed anyway. Can the device
then DMA EQEs or CQEs into pages already returned to the allocator?

Clearing setup_active also means the later mana_hwc_teardown_channel()
call from the mana_hwc_create_channel() error path skips SMC teardown
entirely. DESTROY_HWC is never retried.

Previously this path only ran at removal or after an init failure. With
mana_hwc_rebuild_channel(), it now runs during normal probe on a live,
PF-owned channel whenever the PF reports a depth greater than 1. The
"if (err) return err;" check here runs only after the memory has already
been freed.

Should the rings stay allocated, or be leaked deliberately, when
mana_smc_teardown_hwc() fails?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0%40linux.microsoft.com
