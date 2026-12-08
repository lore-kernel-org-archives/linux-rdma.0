Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743037;
	b=PFDnH7fIvKRgQMTMHOEenoXt2w1vdhTppwcNM7IoxJEjdmA2WPQXIeJDRErf/7fGIu9G
	 aDQkjavR9jwCAJuZr6E6KeVgfxcb28LIrP4+1MQ61wUFoEcSVEWCvlM6xHZM3+fYS6+PC
	 5JlCxGqDkCR4qX8JHHxewm5QqCT+3CvtE4KLxFAh0lCwxjfYbBKmiisymlZuGLc0S6AaS
	 ttXZsxM7OKGsfmIqeA++fyHjdXMhWuQHUo3M4A1EexoloFK3RpMB970qDJExQDILCz1Uz
	 o0BWLeHeipxemZeSJhOFLYmK56Sc2D+iEnBsQeX8Dwhu6OVv1Cnnp1WYtSSl+LXG/ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Yw9xDLz8+HLOCn18UibBiTeVwPWC/AOT9p2yHm9Bxw=;
	b=U4tuJ4S2yEBxz+A1QdUWtrExX5QVUdAwp6LyuFvEf+TfGTY3EuSRABilsibmDiAHwICH
	 cDJUUP3L+tnKSRaKK8P/KwSiVD11Jt2h1czy7+kaBswk/pCb2oYRcB5xVi9HDd9EjGsp2
	 qMQpZ2iakvKg6/KnQwTUqH7vamCBgFteS+FCL88/Hp5B3hN0ex3k93DJpKD960jC/brau
	 G+li95agC71+ZiSOoUHqg6awzzPvxhgO7f4UtCX/MY/36GQaEuLxSC3/eQRXW/gCujWgv
	 2Ic9YgEgnAsOJz2MqeRsLwUNwzBC6cUCDcHTkwcOc5ic+ungn2r1bpreoIvtrcBQdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGQ5HUY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC07606A338;
	Tue,  8 Dec 2026 15:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGQ5HUY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59031F00936;
	Tue,  8 Dec 2026 15:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743036;
	bh=3Yw9xDLz8+HLOCn18UibBiTeVwPWC/AOT9p2yHm9Bxw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jGQ5HUY8dWPofhHpk3voB+l3O7LWgWbsbOd/7BGpuxqr96mvL/bggh9fpOhWD1Wgh
	 oICX6qITGAkma7nNRNNNgKt9rGnns6tJtPPdv4h+lJ3VvWntgWKzGcxhjS2Z0G5xSY
	 xuPiTMe7l7GStBc+Xxx8fzF9lB39CieEwKUTDPoKoJCwDlc5yQiSY9YdwGXFv524sU
	 lQTd4h83qF4N13qd1UOEd1rBVSXs1pWI6pmYd9cijpqlotgByjxDhbH++uw/BzKFnl
	 tMsKcsGkOLJMvQgmwFeF5r1A2VtUXUgx0Nv4wZIg5cKhNLwd/jW70v3Z1p0+8HUj52
	 ggM7l356O1fgw==
Message-ID: <sashiko-outbox-256869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 4/5] net: mana: support concurrent HWC
 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.4@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
 <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.4@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 15:17:16 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: mana: HWC timeout increase does not extend in-flight
  command deadlines
- [High] net: mana: mana_gd_send_teardown_request() returns 0 without PF
  retirement cap
- [High] net: mana: HWC expiry discards replies and fakes teardown
  without PF contract
- [Medium] net: mana: non-exclusive wait_event() thundering herd in
  mana_hwc_send_request()
- [Medium] net: mana: false sharing between hwc_lock and gc->mana in
  struct gdma_context
- [Medium] net: mana: mana_serv_reset() stalls global rtnl_lock() for
  HWC timeout
- [Low] net: mana: unreachable zero hwc_timeout check in
  mana_hwc_submit_request()
--

commit f9a61e79d66608ea53886b541f1b26778a472a26
Author: Long Li <longli@microsoft.com>

net: mana: support concurrent HWC requests

This commit replaces the single-wait semaphore in the MANA HWC with slot
tracking and submission-serialized SQ posting so multiple HWC requests can
wait concurrently. It also adds sender draining for channel teardown,
deadline-based HWC timeout handling, and a mana_gd_send_teardown_request()
helper for local teardown after a timeout.

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net=
/ethernet/microsoft/mana/gdma_pci.c
> index e002ecebf8cb9..d923c04614584 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c

[ ... ]

> @@ -93,15 +91,15 @@ static bool mana_serv_reset(struct pci_dev *pdev)
>  		return false;
> =20
>  	gc =3D pci_get_drvdata(pdev);
> -	hwc =3D gc->hwc.driver_data;
> -	if (!hwc) {
> +	if (!gc->hwc.driver_data) {
>  		dev_err(&pdev->dev, "MANA service: no HWC\n");
>  		clear_bit(GC_IN_SERVICE, &gc->flags);
>  		return false;
>  	}
> =20
> -	/* HWC is not responding in this case, so don't wait */
> -	hwc->hwc_timeout =3D 0;
> +	/* A service notification is not a DMA fence. Keep the normal HWC
> +	 * response window for cleanup, including when all slots are in use.
> +	 */
> =20
>  	dev_info(&pdev->dev, "MANA reset cycle start\n");

[Severity: Medium]
Does removing the zero timeout here stall global rtnl_lock() for the full
HWC timeout during a reset?

On Ethernet-only devices where mana_rdma_remove() sends no HWC requests,
mana_serv_reset() -> mana_gd_suspend() -> mana_remove() acquires
rtnl_lock() before issuing the first HWC command (mana_disable_vport_rx()
on VF or mana_pf_deregister_filter() on PF). When the HWC is unresponsive,
mana_hwc_wait_for_response() then sleeps for the full hwc->hwc_timeout
(default 30 s) while holding rtnl_lock(), blocking unrelated networking
control-plane operations and serializing concurrent resets of multiple
MANA devices behind rtnl_lock().

Probing or fencing the HWC before taking rtnl_lock() in mana_serv_reset()
or mana_remove() would preserve the full response wait without holding the
global lock.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index a98e58b83f9c7..bf0d2ba43a186 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -90,40 +149,36 @@ static void mana_hwc_handle_resp(struct hw_channel_c=
ontext *hwc, u32 resp_len,
>  				 struct hwc_work_request *rx_req, u16 msg_id)
>  {
>  	const struct gdma_resp_hdr *resp_msg =3D rx_req->buf_va;
> +	struct gdma_resource *r =3D &hwc->inflight_msg_res;
>  	struct hwc_caller_ctx *ctx;
> -	int err;
> =20
> -	if (!test_bit(msg_id, hwc->inflight_msg_res.map)) {
> +	spin_lock(&r->lock);
> +	if (!test_bit(msg_id, r->map)) {
>  		dev_err(hwc->dev, "hwc_rx: invalid msg_id =3D %u\n", msg_id);
> -		mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
> -		return;
> +		goto repost;
>  	}
> =20
> -	ctx =3D hwc->caller_ctx + msg_id;
> -
> -	spin_lock(&ctx->lock);
> -	if (!ctx->output_buf) {
> -		spin_unlock(&ctx->lock);
> -		mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
> -		return;
> -	}
> -
> -	err =3D mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
> -	if (!err) {
> -		ctx->status_code =3D resp_msg->status;
> -		memcpy(ctx->output_buf, resp_msg, resp_len);
> +	ctx =3D &hwc->caller_ctx[msg_id];
> +	if (!ctx->pending)
> +		goto repost;
> +
> +	/* A peer's timeout may cover this reply before its waiter runs. */
> +	mana_hwc_check_timeouts(hwc, ktime_get());
> +	ctx->pending =3D false;
> +	if (ctx->error =3D=3D -EINPROGRESS) {
> +		ctx->error =3D mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
> +		if (!ctx->error) {
> +			ctx->status_code =3D resp_msg->status;
> +			memcpy(ctx->output_buf, resp_msg, resp_len);
> +		}
> +		complete(&ctx->comp_event);
>  	}

[Severity: High]
Can checking host-clock timeouts before accepting a delivered reply discard
a valid GDMA_CREATE_MR response and cause a DMA use-after-free?

When IRQ or vCPU scheduling latency pushes ktime_get() past
ctx->posted_at + ctx->timeout_ms, mana_hwc_check_timeouts() expires the
slot and moves hwc->state to HWC_TIMED_OUT, dropping the reply already in
rx_req->buf_va (and mana_hwc_wait_for_response() can likewise expire on
ktime_get() before an already-written CQE is polled). On a PF using the
30 s default without a negotiated DMA-revocation guarantee,
mana_ib_reg_user_mr() then unwinds through err_dma_region, ignores
mana_gd_destroy_dma_region() failing on the timed-out channel, and calls
ib_umem_release(mr->umem) while the PF may still hold the newly created MR.

[ ... ]

> @@ -227,7 +282,11 @@ static void mana_hwc_init_event_handler(void *ctx, s=
truct gdma_queue *q_self,
> =20
>  		switch (type) {
>  		case HWC_DATA_CFG_HWC_TIMEOUT:
> -			hwc->hwc_timeout =3D val;
> +			if (val) {
> +				guard(spinlock)(&hwc->inflight_msg_res.lock);
> +				hwc->hwc_timeout =3D val;
> +				hwc->timeout_query =3D false;
> +			}
>  			break;

[Severity: High]
Should a runtime HWC_DATA_CFG_HWC_TIMEOUT increase also extend
ctx->timeout_ms and ctx->earliest_expiry for commands already in flight?

mana_hwc_submit_request() snapshots ctx->timeout_ms and
ctx->earliest_expiry once at submission, and mana_hwc_wait_for_response()
computes deadline once before its wait loop. If the PF raises hwc_timeout
(for example during servicing) while a command is in flight, that command
still expires against the older shorter timeout, latching hwc->state to
HWC_TIMED_OUT and aborting both newer commands submitted under the
extended timeout and subsequent teardowns with HWC_DMA_RETIRED.

Because mana_gd_send_teardown_request() maps HWC_DMA_RETIRED to 0,
mana_ib_dereg_mr() can then call ib_umem_release(mr->umem) and unpin user
DMA pages while the PF is still within its extended response window and
has not revoked MRs or retired client DMA.

[ ... ]

> +static int mana_hwc_submit_request(struct hw_channel_context *hwc,
> +				   struct hwc_caller_ctx *ctx,
> +				   struct hwc_work_request *tx_wr)
> +{
> +	struct gdma_resource *r =3D &hwc->inflight_msg_res;
> +	ktime_t start;
> +	int err;
> +
> +	guard(spinlock_irqsave)(&r->lock);
> +	if (hwc->state =3D=3D HWC_STOPPED || !hwc->hwc_timeout)
> +		return -ENODEV;

[Severity: Low]
Can !hwc->hwc_timeout ever be true here? mana_hwc_create_channel()
initializes hwc->hwc_timeout to HW_CHANNEL_WAIT_RESOURCE_TIMEOUT_MS, this
patch removes the zero writes in mana_serv_reset() and
mana_hwc_destroy_channel(), and both remaining writers
(mana_hwc_init_event_handler() and mana_gd_query_hwc_timeout()) ignore
zero values.

[ ... ]

>  int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
> -			  const void *req, u32 resp_len, void *resp)
> +			  const void *req, u32 resp_len, void *resp,
> +			  bool teardown)
>  {
> +	struct gdma_resource *r =3D &hwc->inflight_msg_res;
>  	struct hwc_work_request *tx_wr;
> -	struct hwc_wq *txq =3D hwc->txq;
>  	struct gdma_req_hdr *req_msg;
>  	struct hwc_caller_ctx *ctx;
>  	unsigned long flags;
> -	u32 dest_vrcq;
> -	u32 dest_vrq;
>  	u32 command;
> -	u32 status;
> -	u16 msg_id;
>  	int err;
> =20
> -	err =3D mana_hwc_get_msg_index(hwc, &msg_id);
> +	wait_event(hwc->admission_waitq,
> +		   (err =3D mana_hwc_try_get_msg_index(hwc, resp, resp_len,
> +						    &ctx)) !=3D -EBUSY);

[Severity: Medium]
Does replacing the semaphore with non-exclusive wait_event() cause a
thundering herd when concurrent callers exceed the HWC queue depth?

wait_event() queues non-exclusive waiters, so wake_up(&hwc->admission_waitq)
in mana_hwc_put_slot() (called under IRQ-disabled r->lock) wakes every
waiting sender for a single freed slot. Only one caller acquires the slot
while the remaining N - 1 contend on r->lock, observe -EBUSY, and sleep
again, turning N concurrent callers into O(N^2) wakeups and losing FIFO
fairness. Using wait_event_state_exclusive(..., TASK_UNINTERRUPTIBLE)
paired with wake_up() on slot release and the existing wake_up_all() on
shutdown or timeout avoids the storm.

Also, in mana_hwc_handle_resp(), complete(&ctx->comp_event) and
mana_hwc_put_slot() now run under r->lock before mana_hwc_post_rx_wqe()
rings the MMIO doorbell, so woken CPUs spin on r->lock while hardirq
performs the PCIe write.

[ ... ]

> +out:
> +	if (err =3D=3D HWC_DMA_RETIRED)
> +		return teardown ? 0 : -ETIMEDOUT;
> +	return err;
>  }

[Severity: High]
Is it safe to return 0 to teardown callers on HWC_DMA_RETIRED without a
negotiated PF DMA-retirement capability?

No capability in mana_gd_verify_vf_version() negotiates that VF-side
timeout expiry revokes PF MRs or drains client DMA
(GDMA_DRV_CAP_FLAG_1_HWC_TIMEOUT_RECONFIG only advertises timeout
reconfiguration, and without it the VF relies on the hardcoded 30 s
HW_CHANNEL_WAIT_RESOURCE_TIMEOUT_MS default). Returning synthetic 0 here
(both on per-command -ETIMEDOUT in mana_hwc_wait_for_response() and on
unposted requests once hwc->state =3D=3D HWC_TIMED_OUT) lets
mana_ib_dereg_mr() call ib_umem_release(mr->umem) and unpin user DMA pages
while the PF may still have the MR programmed, risking DMA use-after-free.

> diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
> index 0f3f38f4c52ac..849c68a1bc9bd 100644
> --- a/include/net/mana/gdma.h
> +++ b/include/net/mana/gdma.h
> @@ -548,6 +548,12 @@ struct gdma_context {
>  	/* Hardware communication channel (HWC) */
>  	struct gdma_dev		hwc;
> =20
> +	/* Sender drain; the final wakeup runs under hwc_lock. */
> +	wait_queue_head_t	hwc_drain_waitq;
> +
> +	/* Protects HWC publication and active sender references. */
> +	spinlock_t		hwc_lock;
> +
>  	/* Azure network adapter */
>  	struct gdma_dev		mana;

[Severity: Medium]
Does placing hwc_lock immediately before gc->mana introduce cacheline
false sharing with the Ethernet data path?

struct gdma_context is page-aligned via vzalloc(), putting hwc_lock and
the read-mostly gc->mana.{gdma_context, doorbell, gpa_mkey} fields on the
same 64-byte cacheline. Every HWC request in mana_gd_send() acquires and
releases hwc_lock twice, invalidating that cacheline across CPUs reading
gc->mana per packet in mana_map_skb() and mana_start_xmit(). Moving
hwc_drain_waitq and hwc_lock onto a separate cacheline away from gc->mana
would avoid the contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v14.a50d19af5d5=
945c699eae0cbc4b94128.0@linux.microsoft.com?part=3D4
