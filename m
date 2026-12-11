Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969933;
	b=40xXR2xoW2/TYgic8Lo0C9dOqrGuMEHBM5NkK1wXcb6Wc2sMmVTDOKKbVyOuuMEHlS5r
	 mgk6+OTte/+gWiEFFsrP+kpqeapUxfV8X5DvTi0yoyVQ9IjU9wfSg23mFkRhVrT+d1Wnv
	 lP+56NfTF+s5DgObGKx6/LFpCi/46s6vqRZl6mJ/eJqd4rn57eJPjPD0TwXyInL5X8e3s
	 F3rwRfBlXhrx9fLG3oDZfNV6gHubBzMENtLD9arnlhPGW/o2yAjL1YOnpZe2xUCwps3Vj
	 ZbJC0ywUrQ8qLb1P7WLYVq+xG/Sb3y8AwHiCW6DLgqULQdz6iBTzXEg3LyIIYvdxQkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969933;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wRoRS/Sd1sFuu6KHtt/hlT8sZxSQHaifnEJ5eghydkE=;
	b=EpB9EFyR5HHgRUI78eKK5GzbfZKrgLMb8V039r5G6GqA3eb5RDjfzqsV3aHvoTwMReXw
	 UvRavUD3af8kOFZ+n26NBbSes9G4PF1Isd96XQp2BoZyGBBP9zfO87qtKeJpaOL18hAyd
	 D3f58vh5bOxCenDATu2JL2b8jD+wvxULFrgOBN7oaai7z4bZzWRdLVs2vYKi/cM/JXqlN
	 wbtoERHpEIKWbqXxMXZjUtP0poBsd77jr0xzSPcD/PAQZ7lwimFcyfXrCghwN4dUR37LT
	 CBa6RPsAfEeL9BrAIfbn4Fl83ySsGmYon5QDMJ+Hg3iuHCh9vd+MI6m/+55zau0pN1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DniCRRuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D90606A680;
	Fri, 11 Dec 2026 06:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DniCRRuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66731F0092B;
	Fri, 11 Dec 2026 06:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969933;
	bh=wRoRS/Sd1sFuu6KHtt/hlT8sZxSQHaifnEJ5eghydkE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DniCRRuH8oudNTvWkfkNiyl/KTVZ1VyUkmcV0GHvImsGysWgQgy1hZUiffqbIYpeg
	 uq78QY7go1B0NVwi2YTjEiVV9DrjakkmWqWFHrpfzsgv+PTuVbHxlfdQbU+H+H0W1l
	 MX/HeMIAlSm/knlVSny8vlMOgp6PgxLAajp2RTlFIG/+IeABaoCGKA5I8FJDqeNvqb
	 DyjWrPauLlwW7kDxPEXXPlpa+P5C/FLCSF1QawmX2TRwcwAmqJQzoCgC9UzONJ5PTI
	 p+LoblLlPC43zf656n/C1EjFKykgwQDiwIAbE6TZdu6hLDeSZBrpK0Gx08gjszLik2
	 dc7YqkrC34SAA==
Subject:
 Re: [PATCH net-next v14 4/5] net: mana: support concurrent HWC requests
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@google.com,
 andrew+netdev@lunn.ch, jgg@ziepe.ca, leon@kernel.org, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, ernis@linux.microsoft.com, stephen@networkplumber.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 gargaditya@linux.microsoft.com, kees+treewide@kernel.org, kees@kernel.org,
 mawasthi@linux.microsoft.com, weh@microsoft.com, edumazet@kernel.org
Date: Fri, 11 Dec 2026 06:18:51 +0000
Message-ID: <179696993125.3148.11714177676022013089@kernel.org>
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.4@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.4@linux.microsoft.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mana_gd_send_teardown_request() returns 0 (success) when a
  DESTROY_MR, DESTROY_PD or DESTROY_DM request times out, so callers…
- [Medium] net: mana: mana_serv_reset() stalls global rtnl_lock() for HWC
  timeout
- [Low] The `!hwc->hwc_timeout` check in mana_hwc_submit_request()
  (hw_channel.c:1211) is dead code after this patch.

--

net: mana: support concurrent HWC requests

This patch replaces the HWC semaphore with a slot bitmap and an admission
wait queue, so several HWC requests can be outstanding while only SQ posts
are serialized. It adds per-command deadlines and an HWC_TIMED_OUT state.
It also adds mana_gd_send_teardown_request(), which reports success for
destroy commands whose response timed out.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index a98e58b83f9c7..bf0d2ba43a186 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -1039,11 +1115,129 @@ void mana_hwc_free_retained_channel(struct gdma_context *gc)

[ ... ]

> +static int mana_hwc_submit_request(struct hw_channel_context *hwc,
> +				   struct hwc_caller_ctx *ctx,
> +				   struct hwc_work_request *tx_wr)
> +{
> +	struct gdma_resource *r = &hwc->inflight_msg_res;
> +	ktime_t start;
> +	int err;
> +
> +	guard(spinlock_irqsave)(&r->lock);
> +	if (hwc->state == HWC_STOPPED || !hwc->hwc_timeout)
> +		return -ENODEV;

[Severity: Low]
Can hwc->hwc_timeout still be zero at this point?

This patch removes the only intentional zero writer, the
hwc->hwc_timeout = 0 in mana_serv_reset(). The remaining writers all
filter out zero:

  mana_hwc_init_event_handler(), HWC_DATA_CFG_HWC_TIMEOUT:
	if (val) {
		guard(spinlock)(&hwc->inflight_msg_res.lock);
		hwc->hwc_timeout = val;

  mana_gd_query_hwc_timeout():
	if (hwc->timeout_query && resp.timeout_ms)
		hwc->hwc_timeout = resp.timeout_ms;

  mana_hwc_create_channel():
	WRITE_ONCE(hwc->hwc_timeout, HW_CHANNEL_WAIT_RESOURCE_TIMEOUT_MS);

So the !hwc->hwc_timeout test looks unreachable. The reader still treats
zero as "channel closed", while every writer now ignores a PF-supplied
zero.

Should this check be dropped, or should the meaning of zero be made
consistent between the writers and this reader? This is still present at
the end of the series.

> +
> +	/* Check pending timers before ringing another doorbell, even if
> +	 * their senders haven't been scheduled since the deadlines passed.
> +	 */
> +	mana_hwc_check_timeouts(hwc, ktime_get());
> +	if (hwc->state == HWC_TIMED_OUT)
> +		return HWC_DMA_RETIRED;
> +
> +	start = ktime_get();
> +	err = mana_hwc_post_tx_wqe(hwc->txq, tx_wr, hwc->dest_vrq_id,
> +				   hwc->dest_vrcq_id, false);
> +	if (err)
> +		return err;
> +
> +	ctx->timeout_ms = hwc->hwc_timeout;
> +	ctx->earliest_expiry = ktime_add_ms(start, ctx->timeout_ms);
> +	ctx->posted_at = ktime_get();

[ ... ]

> @@ -1058,108 +1252,88 @@ static int mana_hwc_response_status(struct hw_channel_context *hwc,

[ ... ]

> -	mana_hwc_put_msg_index(hwc, msg_id);
> +	if (err == -ETIMEDOUT) {
> +		dev_err(hwc->dev, "Command 0x%x timed out: %u ms\n",
> +			command, ctx->timeout_ms);
> +		/* A posted destroy's own target predates its timeout, even
> +		 * when an overlapping post precludes retiring the whole HWC.
> +		 */
> +		return HWC_DMA_RETIRED;
> +	}
> +	return mana_hwc_response_result(hwc, command, err, status);
>  }

[ ... ]

> +out:
> +	if (err == HWC_DMA_RETIRED)
> +		return teardown ? 0 : -ETIMEDOUT;
> +	return err;
>  }

[Severity: High]
Can a timed-out DESTROY_MR now lead to ib_umem_release() on pages the
device may still map?

In mana_hwc_wait_for_response(), every -ETIMEDOUT becomes
HWC_DMA_RETIRED. That includes uncovered timeouts, where
mana_hwc_expire() did not move the channel to HWC_TIMED_OUT because of an
overlapping post. mana_hwc_send_request() then returns 0 to teardown
callers.

Once the channel is HWC_TIMED_OUT, mana_hwc_try_get_msg_index() and
mana_hwc_submit_request() also return HWC_DMA_RETIRED without posting.
A teardown request therefore returns 0 even though nothing was sent to
the PF.

The RDMA destroy paths were switched to this variant. For example,
mana_ib_dereg_mr()->mana_ib_gd_destroy_mr()->mana_gd_send_teardown_request():

drivers/infiniband/hw/mana/mr.c:mana_ib_dereg_mr() {
    ...
	err = mana_ib_gd_destroy_mr(dev, mr->mr_handle);
	if (err)
		return err;

	if (mr->umem)
		ib_umem_release(mr->umem);

	kfree(mr);
    ...
}

mana_ib_dealloc_dm() similarly does kfree(dm), and the PD destroy path
reports success. Before this patch, a timed-out destroy returned
-ETIMEDOUT and the umem stayed pinned. That leaked memory but was safe
from device DMA.

The only evidence of revocation is the VF-local timer, posted_at plus
ctx->timeout_ms. The PF behaviour described in the commit message is not
tied to any capability bit. Without
GDMA_DRV_CAP_FLAG_1_HWC_TIMEOUT_RECONFIG, the local
HW_CHANNEL_WAIT_RESOURCE_TIMEOUT_MS default is used.

The VF deadline can also expire before any deadline the PF measures:

- posted_at is sampled right after a posted MMIO doorbell write, which
  may reach the device later.

- mana_hwc_handle_resp() calls mana_hwc_check_timeouts(hwc, ktime_get())
  when the IRQ is serviced. A reply the PF delivered in time but that is
  serviced late (IRQ latency, vCPU preemption) is dropped as a timeout.
  At depth 1 that timeout is always covered, so the channel moves to
  HWC_TIMED_OUT.

- ctx->timeout_ms is copied from hwc->hwc_timeout at submission. A later
  HWC_DATA_CFG_HWC_TIMEOUT event that raises the interval does not extend
  commands already posted.

If the MR is still live in hardware, could device DMA or a remote RDMA
write through the old rkey land in pages that were unpinned and reused?

Would it be safer to keep returning an error from these destroy paths
when no PF reply was received? This is still present at the end of the
series.

[ ... ]

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> --- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> @@ -93,15 +91,15 @@ static bool mana_serv_reset(struct pci_dev *pdev)
>  		return false;
>  
>  	gc = pci_get_drvdata(pdev);
> -	hwc = gc->hwc.driver_data;
> -	if (!hwc) {
> +	if (!gc->hwc.driver_data) {
>  		dev_err(&pdev->dev, "MANA service: no HWC\n");
>  		clear_bit(GC_IN_SERVICE, &gc->flags);
>  		return false;
>  	}
>  
> -	/* HWC is not responding in this case, so don't wait */
> -	hwc->hwc_timeout = 0;
> +	/* A service notification is not a DMA fence. Keep the normal HWC
> +	 * response window for cleanup, including when all slots are in use.
> +	 */
>  
>  	dev_info(&pdev->dev, "MANA reset cycle start\n");
>  

[Severity: Medium]
Does dropping hwc->hwc_timeout = 0 here mean a servicing reset now
holds rtnl_lock() for the whole HWC response window?

Take an Ethernet-only device. mana_serv_reset() calls
mana_gd_suspend(), and mana_rdma_remove() sends nothing there because
the device has no GDMA_DEVICE_MANA_IB. mana_remove() then takes
rtnl_lock() and calls mana_detach()->mana_dealloc_queues().

The first HWC command on that path is mana_disable_vport_rx() on a VF,
or mana_pf_deregister_filter() on a PF. The HWC is not answering
during the reset, so that command sleeps in
mana_hwc_wait_for_response() until posted_at plus ctx->timeout_ms.
The timeout is HW_CHANNEL_WAIT_RESOURCE_TIMEOUT_MS by default. It can
be larger if the PF set it through GDMA_QUERY_HWC_TIMEOUT or
HWC_DATA_CFG_HWC_TIMEOUT.

Before this patch, the zero timeout made that command fail at once.
Now every ip, ethtool, tc, netlink or netns teardown operation on the
system waits behind rtnl_lock() for that full window. Once the timeout
moves the channel to HWC_TIMED_OUT, later commands fail without
waiting. Each device still pays one full window under rtnl, though.

Several MANA functions can get GDMA_EQE_HWC_RESET_REQUEST together.
Their service works then serialize on rtnl_lock(), so the stall grows
with the number of devices. It could also trip hung_task warnings.

I understand the full window has to pass before client DMA can be
treated as retired. Nothing in the commit message says the wait has
to happen under rtnl_lock(). On RDMA-capable devices,
mana_rdma_remove() already absorbs the timeout before rtnl is taken.

Could mana_serv_reset() probe or fence the HWC before
mana_gd_suspend(), so the channel reaches HWC_TIMED_OUT outside
rtnl_lock()? Or is the stall under rtnl intended? This is still
present at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0%40linux.microsoft.com
