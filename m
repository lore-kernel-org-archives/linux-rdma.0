Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417822;
	b=oRujNpirqy5bq2hcDWsAPCIRgeRs9228LNtzVMHVL/DMTQwLNH/L6GZEsAAqW6goS6VX
	 K6+PMswyPYEkoexByHVm83iJ2/LhPuapiPYe/g7ol7vs/SIw/TWmz481/lErLGkKuPglo
	 TxDszmTKb5c2E5KWwQY0ShvafKIREeHlTtopbU2t5kW8zlCuLNHjYqKwNK7jHS/I3KSQh
	 rc35CiJjS0xGhgMVgCIf3+i0Vq7SWQz9krNdEwWdV8k9YHFUPvEC8fAo3Ua5kXCuVdrcI
	 J+cjFYiivjxHY3YHgx4b/asNI1y6O3m0NAkR2UEFXbERIcpfFKVb1U1RI1eW/d5N0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417822;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rItvZWfl8CPmfRFf+59FVUa82R835Pfgt3HKXDq8ygA=;
	b=eyQqvSkVaou2iWCx/PINO/V+BMLeU5TVLv98R6F8sxqIh/Ola/eOuzU3okijNK7xSa3V
	 wXZbZ7TVeukxKptmh56ylNuEA8286uIX2reFGGQ+komZmwuiCuEeOK/08Bes8OHbovKtv
	 m2CsUWMZ9K1S1A+RZ1DyKMaXrtlHwIXZVceUucrO63EUoE3KCeoQRt5kyhTnwNbEPfF5R
	 VgHxmpHksq51tciW/0zW3rsOfWSrvQ7Es/Y3oOJojfLh35tnySynfa8IOGJ0eJ+hjN9Rp
	 ObtK7jquUy5LT8/cTQQGXFMW1HoAv5q+zBqxSjlvtBq4PZutzyjd5ePOukgRRQQoUXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InF+WFUy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C7B606A338;
	Wed, 16 Dec 2026 10:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InF+WFUy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87BD81F00936;
	Wed, 16 Dec 2026 10:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417821;
	bh=rItvZWfl8CPmfRFf+59FVUa82R835Pfgt3HKXDq8ygA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=InF+WFUy1ON+KJO/rIBe5gFacHg/guN/mFclB1v6fA27y5kn+PetkzeAb0CarVY+U
	 A19p3+CyiMM9pzcDTTbQU4FZ0thYenl1n1h3ImY4PiVEjhyVkppjwgGerS5LbE4Jac
	 oDfFYaS1imoeDMjBJqUatQs/1b2Kqw5xHUmtJjQrpBMKzz5Uue7mfTjvYq7WkiA6mY
	 aNJCeNVOEbv4CxRZrXQSc4s7rhbfMmSXsuIv1yEIudDAhOs10mFU+ickJ9dHMVzV1u
	 zfK+dmztH4T5mCB/2e+4TLiYAaP7RKsNI0tI1MyNUUcwtxtbVhtLaSx7pExzfKYvLw
	 duTt3D5YzC3JA==
Subject:
 Re: [PATCH net-next v16 3/4] net: mana: support concurrent HWC requests
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, jgg@ziepe.ca, leon@kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 shradhagupta@linux.microsoft.com, horms@kernel.org, ernis@linux.microsoft.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, weh@microsoft.com
Date: Wed, 16 Dec 2026 10:43:40 +0000
Message-ID: <179741782007.3136.4095936945373520615@kernel.org>
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.3@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.3@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On a timeout, mana_hwc_send_request() no longer drops the
  reference held by resp_pending (hw_channel.c ~1305-1324).
- [Medium] mana_hwc_get_msg_index() used to block until a slot was free
  (down(&hwc->sema)).
- [Low] Quarantining timed-out slots fixes a real bug that predates this
  patch, but the commit message does not say so.
- [Low] mana_gd_verify_vf_version() (gdma_main.c:1567-1578) logs "set the
  hwc timeout to %u" with the value the device returned.
- [Low] In mana_hwc_get_msg_index(), when a waiter's own timer expires it
  picks -EBUSY or -ETIMEDOUT only from hwc->abandoned_msgs at that…

Pre-existing issues:
- [Low] The newly exported mana_hwc_get_max_req_size() returns
  hwc->max_req_msg_size, the RQ-side buffer size, as the send limit.

--

net: mana: support concurrent HWC requests

This patch replaces the HWC message slot semaphore with a FIFO waiter
list that hands freed slots directly to queued waiters. It adds
gc->hwc_lock and active sender tracking so HWC publication and teardown
can drain concurrent senders, along with helpers for timeout
cancellation, reconfiguration and max request size queries. Timed-out
message slots are now quarantined until a late response arrives or the
channel is torn down.

> Replace the single semaphore with a FIFO waiter list on
> inflight_msg_res.lock that hands freed message slots directly to the
> oldest queued waiter, preventing newly arriving callers from barging
> ahead of sleeping waiters or starving them under contention. Channel
> stop returns -ENODEV, reset-cancelled timeouts return -ETIMEDOUT,
> timeout reductions wake queued waiters so their remaining wait is
> clamped promptly, and healthy full-pool contention returns -EBUSY while
> abandoned timed-out slots keep their message IDs quarantined until a
> late response arrives or the channel is torn down.

[Severity: Low]
This isn't a bug, but the quarantine looks like a fix for an existing
problem, and the message only describes it as a mechanism.

In the parent commit ("net: mana: give each HWC message slot its own
completion state"), the timeout path in mana_hwc_send_request() did:

	drop_resp = ctx->resp_pending;
	ctx->resp_pending = false;
	...
	if (drop_resp)
		hwc_ctx_put(hwc, ctx);

That freed the slot right away. With a single slot, the next request
reuses msg_id 0 and sets resp_pending again. When the late reply to the
earlier request arrives, mana_hwc_handle_resp() sees the bit set,
resp_pending true and responded false. It copies the stale response
into the new caller's buffer and completes it.

Could the commit message call this out as a fix, perhaps with a Fixes:
tag? Alternatively, could it be split into its own patch so it can be
picked up separately from the larger redesign?

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
> index e221dbe8f5b13..9e6c8b41ebb79 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c

[ ... ]

> @@ -1525,12 +1565,16 @@ int mana_gd_verify_vf_version(struct gdma_context *gc)
>  			   &gc->pf_cap_flags1);
>  
>  	if (resp.pf_cap_flags1 & GDMA_DRV_CAP_FLAG_1_HWC_TIMEOUT_RECONFIG) {
> -		err = mana_gd_query_hwc_timeout(gc, &hwc->hwc_timeout);
> +		u32 timeout = mana_hwc_get_timeout(gc);
> +
> +		err = mana_gd_query_hwc_timeout(gc, &timeout);
>  		if (err) {
> -			dev_err(gc->dev, "Failed to set the hwc timeout %d\n", err);
> +			dev_err(gc->dev, "Failed to set the hwc timeout %d\n",
> +				err);
>  			return err;
>  		}
> -		dev_dbg(gc->dev, "set the hwc timeout to %u\n", hwc->hwc_timeout);
> +		mana_hwc_set_timeout(gc, timeout);
> +		dev_dbg(gc->dev, "set the hwc timeout to %u\n", timeout);

[Severity: Low]
Does this debug message still match what was applied?

mana_hwc_set_timeout() does nothing in three cases:

  - timeout is 0
  - gc->hwc.driver_data is NULL
  - the current timeout is already 0 (the early return in
    mana_hwc_update_timeout_locked())

In each of these, the message reports a timeout that was never set.
Before the patch, mana_gd_query_hwc_timeout() wrote straight into
hwc->hwc_timeout, so the log matched the real state.

>  	}
>  	return 0;
>  }
> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index 5fe853d04f362..aa1ca5fa278d8 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> +static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
> +{

[ ... ]

> +	rem = msecs_to_jiffies(hwc->hwc_timeout);
> +	INIT_LIST_HEAD(&waiter.list);
> +	waiter.task = current;
> +	waiter.msg_id = 0;
> +	waiter.assigned = false;
> +	list_add_tail(&waiter.list, &hwc->slot_waiters);
> +
> +	for (;;) {
> +		rem = min(rem, msecs_to_jiffies(hwc->hwc_timeout));
> +		__set_current_state(TASK_UNINTERRUPTIBLE);
> +		spin_unlock_irqrestore(&r->lock, flags);
> +
> +		rem = schedule_timeout(rem);

[ ... ]

> +		if (!rem) {
> +			list_del_init(&waiter.list);
> +			err = hwc->abandoned_msgs ? -ETIMEDOUT : -EBUSY;
> +			goto unlock;
> +		}
> +	}

[Severity: Medium]
Can requests to a healthy device now fail here under contention?

The old down(&hwc->sema) waited until a slot was free. Now each waiter
gets a budget of hwc_timeout that starts when it enqueues and ignores
its position in the queue.

HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH is 1, and
mana_hwc_release_slot_locked() hands the slot out in strict FIFO order.
So a waiter at position N returns -EBUSY whenever the requests ahead of
it together take longer than hwc_timeout. That happens even if each of
them completes well within its own timeout, and the waiter's request is
never posted.

mana_gd_send_request() passes -EBUSY straight back, and no caller
retries. Destroy paths such as mana_gd_destroy_dma_region() turn it into
-EPROTO and only log, so the device-side object is leaked.

The window shrinks a lot when hwc_timeout is lowered, either through
HWC_DATA_CFG_HWC_TIMEOUT or by the 1 ms clamp after an earlier timeout.
The clamp stays in place after the late reply brings abandoned_msgs back
to 0. From then on, every waiter behind an in-flight request gets about
one jiffy before it fails with -EBUSY.

The commit message says -EBUSY is intended, but no caller was changed to
handle it. Should the callers handle -EBUSY, or should the wait budget
take queue position into account?

[Severity: Low]
Can the choice between -EBUSY and -ETIMEDOUT here race with the slot
holder?

The holder increments abandoned_msgs in mana_hwc_send_request() only
after its own wait_for_completion_timeout() expires. That wait starts
after the WQE is posted. This waiter's rem was computed at enqueue from
the same hwc_timeout.

A waiter that enqueues before the holder starts waiting, or in the same
jiffy, can expire first. On an unresponsive HWC it sees
abandoned_msgs == 0 and returns -EBUSY, and the holder returns
-ETIMEDOUT just afterwards.

Callers that act on -ETIMEDOUT miss it for that request. Examples are
mana_gf_stats_work_handler() scheduling a reset, the -ETIMEDOUT handling
in mana_serv_reset() and mana_gd_probe(), and mana_need_log(). The next
request gets the right error, so recovery is delayed rather than lost.

[ ... ]

> +u32 mana_hwc_get_max_req_size(struct gdma_context *gc)
> +{
> +	struct hw_channel_context *hwc;
> +	unsigned long flags;
> +	u32 max_req_size = 0;
> +
> +	spin_lock_irqsave(&gc->hwc_lock, flags);
> +	hwc = gc->hwc.driver_data;
> +	if (hwc)
> +		max_req_size = hwc->max_req_msg_size;

[Severity: Low]
This is a pre-existing issue, but the newly exported helper keeps the
old semantics. It reports hwc->max_req_msg_size, which sizes the RQ
buffers, as the request limit.

The send path checks req_len against tx_wr->buf_len in
mana_hwc_post_tx_wqe(). The SQ buffers are sized from max_resp_msg_size
in mana_hwc_init_queues():

	err = mana_hwc_create_wq(hwc, GDMA_SQ, q_depth, max_resp_msg_size,
				 hwc->cq, &hwc->txq);

Nothing breaks at this commit. mana_hwc_create_channel() uses
HW_CHANNEL_MAX_REQUEST_SIZE and HW_CHANNEL_MAX_RESPONSE_SIZE, which are
both 0x1000, so the two limits agree.

Later in the series, "net: mana: add dynamic HWC queue depth with reinit
path" changes the helper to return mana_hwc_tx_msg_limit(hwc), which
fixes the mismatch.

Callers such as mana_ib_gd_create_dma_region() now size their request
buffers from this helper. Would it make sense to report the SQ-side
limit from the start?

> +	spin_unlock_irqrestore(&gc->hwc_lock, flags);
> +
> +	return max_req_size;
>  }
> +EXPORT_SYMBOL_NS(mana_hwc_get_max_req_size, "NET_MANA");

[ ... ]

> @@ -1032,9 +1310,15 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
>  		if (!ctx->responded) {
>  			ctx->output_buf = NULL;
>  			ctx->output_buflen = 0;
> +			ctx->error = -ETIMEDOUT;
>  			ctx->responded = true;
> -			drop_resp = ctx->resp_pending;
> -			ctx->resp_pending = false;
> +			if (ctx->resp_pending)
> +				hwc->abandoned_msgs++;
> +			/* Reduce further waiting if HWC no response */
> +			if (hwc->hwc_timeout > 1) {
> +				WRITE_ONCE(hwc->hwc_timeout, 1);
> +				mana_hwc_wake_slot_waiters_locked(hwc);
> +			}
>  			timed_out = true;
>  		}
>  		spin_unlock_irqrestore(&r->lock, flags);
> @@ -1045,13 +1329,6 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
>  					"Command 0x%x timed out: %u ms\n",
>  					command, timeout);
>  
> -			/* Reduce further waiting if HWC no response */
> -			if (READ_ONCE(hwc->hwc_timeout) > 1)
> -				WRITE_ONCE(hwc->hwc_timeout, 1);
> -
> -			if (drop_resp)
> -				hwc_ctx_put(hwc, ctx);
> -
>  			err = -ETIMEDOUT;
>  			goto out;
>  		}

[Severity: Medium]
What happens if the device never answers the timed-out request?

resp_pending stays set here, so the hwc_ctx_put() at the out: label only
drops refcnt from 2 to 1. mana_hwc_put_msg_index() never runs for this
msg_id. After that, only a late reply in mana_hwc_handle_resp() or
channel teardown can release the slot.

mana_hwc_stop_channel() skips the slot too, because responded is
already true:

	if (ctx->resp_pending && !ctx->responded) {

With HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH at 1, that one slot is the
whole pool. Every later mana_hwc_get_msg_index() caller queues, waits
out its timeout and returns -ETIMEDOUT because abandoned_msgs is
non-zero, without posting anything. This holds even if firmware raises
the timeout again through HWC_DATA_CFG_HWC_TIMEOUT or
mana_hwc_set_timeout().

On PCI, mana_gf_stats_work_handler() sees the -ETIMEDOUT and schedules a
reset within a couple of seconds. On CDX, bus_ops has no
schedule_serv_work, so mana_schedule_serv_work() returns -EOPNOTSUPP.
There the channel seems to stay unusable until the driver is unloaded.

Before this patch, the slot was recycled on timeout, so later commands
could still reach the device. Is it intended that one lost reply takes
the whole channel offline at depth 1? Should there be a bound or a
reclaim path for a late reply that never arrives?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0%40linux.microsoft.com
