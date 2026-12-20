Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727510;
	b=FBy9m1Wpc/cc1j4VKBb5sB6FXB5FpUU4+6ky+3noTW4a4H+dqvlr3uY7hglayuShkp3M
	 j+iCpIlbvp4dLFu2LFOCPdXj8SVQRFk7F/sKCbmgIQwsSWVf+GQrZdxmQDFQoT1CNOJ/0
	 +rEhlVKQJG4EJFAdrqXr0hIMYG6SxvycQvtHPmeq6+nGXZtYbeBYHosE5hrxZ9+6cqnc/
	 qw7dOghquyUTkW40RjqG/tkR+UElEKP/CeIGRGoNyxIHkwJjFyEELy/cS91Wq9mszYYCN
	 cb/inGoxb0cfLbDvHPxgbP6D8IQIyXgRtF1MAZ0V41RSV4TG9Gt/B2XHDbt/06rjsrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727510;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WsWg3tV8pvo1qnY8MLriAWmqPA4xi4YGz6KrL3aLuuM=;
	b=Xg9PLqWLiG2gkzold0qtLdCbQzqfxjKPXpfBODdAU5AGrsUzzF4AOVplM0t4tzecs5kW
	 lS7jGpwiI1RZ6MGkbJu34YJ67sX5wHV+sAdGD2bDI2qYGm/REx5sccgBpTNiIAGQFBhLJ
	 t2njRhMGf65L+D9ySKzXxFh8JNCCJZaShord0gMTMPAjPrOSDvHjK0nP70Kh7QzAvITyL
	 dwzyDqDXldJVafWa2ymTwq7s8KFuNSajkRvAayvwgSQbIYrSwVoy8gk2h2VC5yLuy/p2L
	 OWv5X4OrdckiiXAVXtKJSJ5x+Q402cUnXza2w35YBf8iZPmeesbrcFA4SMv8oCMwX/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIhkHN5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7053E606A339;
	Sun, 20 Dec 2026 00:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIhkHN5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238E71F000DA;
	Sun, 20 Dec 2026 00:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727510;
	bh=WsWg3tV8pvo1qnY8MLriAWmqPA4xi4YGz6KrL3aLuuM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RIhkHN5KQgAgjrjN1WE+odf7K6I5nG5MfA6HP4+obzlybmsRdQMEDlvw5xSRmkfDk
	 mpIGA/cPNYXGlD/lOzousz4wa3efqRVcRcRyoKu0dsdS0D11pYp7qbIES5CpW4mzPR
	 7WeCLSFqoGiuSzxSIdjtvJDbvGQaqWEc8T8i84E0MTGyjVj1M/WY6XwZiZAp2SppXj
	 GCZXm5MHrEGyHefEnZeaULdg4mRqtxJypflm6fB6TKz358anIy2s51Vb4Mdl6crZrp
	 Mue73fa/zQ39R50AdUTrhFO7Z9XCC1F94/RHpQiTQCxpwIBiBQMPGt6W2DWAQjTUmR
	 FsiQjcCiWBdrA==
Subject:
 Re: [PATCH net-next v17 3/4] net: mana: support concurrent HWC requests
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, jgg@ziepe.ca, leon@kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 shradhagupta@linux.microsoft.com, horms@kernel.org, ernis@linux.microsoft.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, weh@microsoft.com
Date: Sun, 20 Dec 2026 00:45:08 +0000
Message-ID: <179772750869.3147.12933934920491274036@kernel.org>
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.3@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.3@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A timed-out HWC message slot is now held indefinitely, and
  only a late device reply can free it.
- [Low] A device-supplied HWC timeout of 0 is now ignored, and the commit
  message does not mention it.
- [Low] mana_need_log() (drivers/net/ethernet/microsoft/mana/gdma_main.c)
  suppresses an error only when err == -ETIMEDOUT and…
- [Low] A device reset request is dropped while the HWC is live but not
  yet published.

--

net: mana: support concurrent HWC requests

This patch lets multiple callers submit HWC requests concurrently. It
replaces the HWC semaphore with a FIFO waiter list on
inflight_msg_res.lock and drains active senders during channel teardown.
It also delays publishing gc->hwc.driver_data until the HWC test passes,
and adds locked helpers for timeout cancel/update and max request size.

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
> index 98a7511e5fac4..dac1ded811d19 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
> @@ -145,6 +145,8 @@ int mana_gd_init_registers(struct gdma_context *gc)
>  bool mana_need_log(struct gdma_context *gc, int err)
>  {
>  	struct hw_channel_context *hwc;
> +	bool need_log = true;
> +	unsigned long flags;
>  
>  	if (err != -ETIMEDOUT)
>  		return true;
> @@ -152,11 +154,13 @@ bool mana_need_log(struct gdma_context *gc, int err)
>  	if (!gc)
>  		return true;
>  
> +	spin_lock_irqsave(&gc->hwc_lock, flags);
>  	hwc = gc->hwc.driver_data;
> -	if (hwc && hwc->hwc_timeout == 0)
> -		return false;
> +	if (hwc && READ_ONCE(hwc->hwc_timeout) == 0)
> +		need_log = false;
> +	spin_unlock_irqrestore(&gc->hwc_lock, flags);
>  
> -	return true;
> +	return need_log;
>  }

[Severity: Low]
Does this log suppression rule still match the new teardown ordering?

mana_need_log() returns false only for -ETIMEDOUT while
gc->hwc.driver_data still points at an HWC with hwc_timeout == 0.
mana_serv_reset()->mana_hwc_cancel_timeout() creates exactly that state.

With this patch, mana_hwc_destroy_channel() clears gc->hwc.driver_data
first. mana_hwc_stop_channel() then makes queued and in-flight senders
return -ENODEV. That -ENODEV comes from mana_hwc_get_msg_index(), from the
channel_up recheck in mana_hwc_send_request(), and from the
ctx->error = -ENODEV completion. Any later caller gets -ENODEV from the new
!hwc check in mana_gd_send_request().

mana_need_log() always returns true for -ENODEV. It also returns true for
-ETIMEDOUT once driver_data is NULL.

Suppose a sender is still active during
mana_serv_reset()->mana_gd_suspend()->mana_gd_cleanup(). Would callers
such as mana_gd_destroy_dma_region() or mana_gd_test_eq_common() then
print dev_err() lines during the reset that mana_hwc_cancel_timeout() is
meant to keep quiet? This only affects log output.

[ ... ]

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index aedb1dcba7db3..f4ef75a1eb371 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -238,7 +374,15 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
>  
>  		switch (type) {
>  		case HWC_DATA_CFG_HWC_TIMEOUT:
> -			hwc->hwc_timeout = val;
> +			if (val) {
> +				struct gdma_resource *r =
> +					&hwc->inflight_msg_res;
> +				unsigned long flags;
> +
> +				spin_lock_irqsave(&r->lock, flags);
> +				mana_hwc_update_timeout_locked(hwc, val);
> +				spin_unlock_irqrestore(&r->lock, flags);
> +			}
>  			break;

[Severity: Low]
Is it intended that a device-supplied timeout of 0 is now ignored?

Before this patch, a HWC_DATA_CFG_HWC_TIMEOUT value of 0 was stored
directly. mana_gd_verify_vf_version() also wrote a
mana_gd_query_hwc_timeout() result of 0 straight into hwc->hwc_timeout.

Now the event handler skips val == 0. mana_hwc_set_timeout() also returns
early:

	if (!timeout)
		return false;

On top of that, mana_hwc_update_timeout_locked() refuses every update once
hwc_timeout is 0:

	if (!old_timeout)
		return false;

The commit message only says mana_hwc_set_timeout() now reports whether it
updated, "so callers do not log a spurious timeout update when the channel
is absent or already cancelled". Could it also mention that a zero timeout
from the device is now dropped, when that value used to put the channel
into fail-fast mode?

[ ... ]

> @@ -862,96 +1107,134 @@ int mana_hwc_create_channel(struct gdma_context *gc)
>  		goto out;
>  	}
>  
> -	err = mana_hwc_establish_channel(gc, &q_depth_max, &max_req_msg_size,
> -					 &max_resp_msg_size);
> +	err = mana_hwc_establish_channel(gc, hwc, &q_depth_max,
> +					 &max_req_msg_size, &max_resp_msg_size);
>  	if (err) {
>  		dev_err(hwc->dev, "Failed to establish HWC: %d\n", err);
>  		goto out;
>  	}
>  
> -	err = mana_hwc_test_channel(gc->hwc.driver_data,
> -				    HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
> +	err = mana_hwc_test_channel(hwc, HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
>  				    max_req_msg_size, max_resp_msg_size);
>  	if (err) {
>  		dev_err(hwc->dev, "Failed to test HWC: %d\n", err);
>  		goto out;
>  	}
>  
> +	spin_lock_irqsave(&gc->hwc_lock, flags);
> +	gd->driver_data = hwc;
> +	spin_unlock_irqrestore(&gc->hwc_lock, flags);
> +
>  	return 0;

[Severity: Low]
What happens to a device reset request that arrives before this
publication?

The HWC EQ is live from mana_hwc_init_queues() and
mana_hwc_establish_channel() onwards. gc->hwc.driver_data stays NULL until
the test passes. GC_PROBE_SUCCEEDED may already be set, for example on
mana_gd_resume()->mana_gd_setup(). In that case a GDMA_EQE_HWC_RESET_REQUEST
or GDMA_EQE_HWC_FPGA_RECONFIG makes mana_gd_process_eqe() call
mana_schedule_serv_work(). mana_serv_reset() then does:

	if (!mana_hwc_cancel_timeout(gc)) {
		dev_err(&pdev->dev, "MANA service: no HWC\n");
		goto out;
	}

That path clears GC_IN_SERVICE and drops the reset request.

Meanwhile nothing cancels the private HWC's mana_gd_test_eq_hwc() request.
It waits the full HW_CHANNEL_WAIT_RESOURCE_TIMEOUT_MS before
mana_gd_setup() fails. The resume path does not do the rescan that
mana_serv_reset() would have done, so the device could stay down.

The probe path defers this case through the GC_PROBE_SUCCEEDED handshake,
but nothing defers it here. Later in the series the window gets longer,
because the bootstrap build, rebuild and test all run before publication.

[ ... ]

> @@ -1037,9 +1332,14 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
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
> +			if (hwc->hwc_timeout > 1)
> +				WRITE_ONCE(hwc->hwc_timeout, 1);
> +			mana_hwc_wake_slot_waiters_locked(hwc);
>  			timed_out = true;
>  		}
>  		spin_unlock_irqrestore(&r->lock, flags);
> @@ -1050,13 +1350,6 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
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
Can this timed-out slot ever be reclaimed if the device never replies to
this msg_id?

resp_pending stays set and the response reference is not dropped. The
final hwc_ctx_put() at out: only takes refcnt from 2 to 1, so the bitmap
bit for msg_id stays set.

Outside of full channel teardown, the only code that frees the slot is
in mana_hwc_handle_resp():

	} else if (ctx->error == -ETIMEDOUT) {
		WARN_ON_ONCE(!hwc->abandoned_msgs);
		if (hwc->abandoned_msgs)
			hwc->abandoned_msgs--;
	}

That branch needs a late reply for this exact msg_id.

At this commit HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH is 1, so the pool has a
single slot. Depth 1 also remains the fallback after "net: mana: add
dynamic HWC queue depth with reinit path" later in the series.

If the reply never arrives, every later mana_hwc_get_msg_index() call
queues and sees abandoned_msgs != 0. It waits msecs_to_jiffies(hwc_timeout),
which is about 1 ms after the clamp above, and then returns -ETIMEDOUT:

		if (timed_wait && !rem && hwc->abandoned_msgs) {
			list_del_init(&waiter.list);
			err = -ETIMEDOUT;
			goto unlock;
		}

Wouldn't every mana/mana_ib control-path command then fail without being
sent, including the destroy commands during teardown? That would last
until a service reset or PM cycle rebuilds the channel. A later
HWC_DATA_CFG_HWC_TIMEOUT reconfig can't help either, because no request can
get a slot.

The previous patch in the series, "net: mana: give each HWC message slot
its own completion state", cleared resp_pending and called hwc_ctx_put()
on timeout, which freed the slot. That carried the risk of a late reply
matching a reused msg_id.

The commit message says waiters "fail with -ETIMEDOUT if slots remain
quarantined". It does not say that the timeout path no longer frees
abandoned slots. Should there be a fallback for a reply that never
arrives? For example, the driver could give up on the slot after some
bound, or escalate to device recovery.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v17.47d894491436d81db492091cf21791e8.0%40linux.microsoft.com
