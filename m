Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562155;
	b=3GXLwCC437McP2zss+vk7SUlCc8RzrZhb6t28lopZALB40zjmZDoPAfwTBR8CQUtaf4W
	 aSAAw5guQro4FnB3U22Jy8Ap7pPV/SZz74jsgWk2CDFMGVPJ1NLhiOwKE95crTBENSMLe
	 SxqMLPRSElcxicWTMVQuJ4hc/74qLVYWnLCd+EAqSx9YUftn7xV+5zrIPPGmnnkfw7eeb
	 Uh3l1P5vgfMRf+loyXGDtr9KsO/xGCDO6I/ZDHkxpiouFUNHkdWneIgLJxzJ5JB7TWd5R
	 VnVo3dXmOyIgvURaMo5mHLWgQD5WFKL4FVr4kvQVvgw1Ss8HTZ7/yl4mdy0LI72sUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dMq7WGfAd7bVdxtQXrgRJsMFBqob/s3u+TP7/Elgh0k=;
	b=22uSwKZQZquHoULzGshl+adPeek2tgNqUP+ihylCvGzj3N4TFfHgt41oOYimDih6gOv2
	 9rYXUQ35slmGQ3TJvSXHsAbct2P8GU0lNMSTt+KYWnqhnys4+pAeQnFZ6u3tcPWbs4qVd
	 oNdPGH3JSdzNe5DjvTIKA3zSJ+Rk9bQtLkWppwY/PSN8DENhSeRELg5odM5lKBgeDVtms
	 hPIFhfhcpIfMeTGbXBIac6GNC/56ZAkTdp9cM+ZekoXwmFEyv/jNgDkhtOS0kbgt+IcC4
	 W217wfoO7UBGaXhahlNKWp4n5Ycjqh+l+Np7MMSCDkv52c7eyAlSMshzlBkZFisy3cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC095bVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B70606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC095bVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00DB1F000D9;
	Fri, 18 Dec 2026 02:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562155;
	bh=dMq7WGfAd7bVdxtQXrgRJsMFBqob/s3u+TP7/Elgh0k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IC095bVjpZViyDFUkL+rAnP09mVR2eapuQS0Pcob2G98qQviZw/BMkvBxJAoFcZA/
	 8CDb4PIbQpyzigR/Y/chZvSIkuB7moXJrHvwuIwBnmKp5MBzJMcSJz3xV7gMY1Wzjn
	 OiP1mgYiayMP+hz9k394S4DL9t9q/XnARiKytT3cuuDgDeb0hO+LcUfWpBuotYALIn
	 Q6+rwaujPCOdw2kSjQ45B6yrqcQlmulcuf2AwNQvKJuJkwIJT/JPC68pFAuxtgZDmI
	 BJuUNOaXUmFMhQ4qBE4U2oD62B0kICVsNYMDBDRC/wMcsS4iRG+NOz+r0+kZKPw3av
	 McnEgIGSUrzSg==
Message-ID: <sashiko-outbox-276590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-rc 1/4] RDMA/hns: Fix hung task in drain QP flow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junxian Huang" <huangjunxian6@hisilicon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261218022341.2029344-2-huangjunxian6@hisilicon.com>
References: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
 <20261218022341.2029344-2-huangjunxian6@hisilicon.com>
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
Date: Fri, 18 Dec 2026 02:49:14 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] RDMA/hns: hns_roce_flush_drain_wr() races with active CQ poll
  causing UAF
- [High] RDMA/hns: sw_comp() ignores is_drained causing UAF and tail
  wraparound
- [High] RDMA/hns: software drain flush releases DMA buffers while HW QP
  is active
- [Medium] RDMA/hns: repeated drain QP stalls 60s per queue when
  is_drained is set
- [Medium] RDMA/hns: clear_qp() never resets wq->is_drained on QP reset
  and reuse
- [Medium] RDMA/hns: unlocked wq->head/wrid read in
  hns_roce_flush_drain_wr()
- [Medium] RDMA/hns: unbounded retry loop in hns_roce_v2_poll_one()
  under CQ lock
- [Low] RDMA/hns: unbatched per-WQE CQ lock loop in
  hns_roce_flush_drain_wr()
--

commit fe7dac25c229e393a18f7c0eea49b5e4d961ffe4
Author: Junxian Huang <huangjunxian6@hisilicon.com>

RDMA/hns: Fix hung task in drain QP flow

This patch replaces the unbounded wait_for_completion() in the HNS v2 drain
QP flow with a 60-second timeout and adds a software flush fallback
(hns_roce_flush_drain_wr()) on timeouts and drain error paths.  It also
marks drained work queues with wq->is_drained so hns_roce_v2_poll_one()
skips late hardware CQEs.

> diff --git a/drivers/infiniband/hw/hns/hns_roce_device.h b/drivers/infini=
band/hw/hns/hns_roce_device.h
> index 5890ee69247c2..6f3b3460ae2ea 100644
> --- a/drivers/infiniband/hw/hns/hns_roce_device.h
> +++ b/drivers/infiniband/hw/hns/hns_roce_device.h
> @@ -357,6 +357,7 @@ struct hns_roce_wq {
>  	u32		tail;
>  	void __iomem	*db_reg;
>  	u32		ext_sge_cnt;
> +	bool is_drained;
>  };

[Severity: Medium]
Is wq->is_drained ever cleared back to false when a QP is reset and reused?

clear_qp() resets rq.head, rq.tail, sq.head, and sq.tail to 0 when a kernel
QP transitions to IB_QPS_RESET, and modify_qp_reset_to_init() does not clear
is_drained either.  If a QP has is_drained set (for example, by calling
ib_drain_qp() while in IB_QPS_RESET, where ib_modify_qp() to IB_QPS_ERR
returns -EINVAL and enters hns_roce_flush_drain_wr()) and is later brought
back to RTS, hns_roce_v2_poll_one() will drop every future hardware CQE,
leaking posted WRs and stalling the queue.

> diff --git a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c b/drivers/infinib=
and/hw/hns/hns_roce_hw_v2.c
> index a8f319a57f25a..a703256638e13 100644
> --- a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
> +++ b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
> @@ -915,18 +915,67 @@ static void hns_roce_drain_qp_done(struct ib_cq *cq=
, struct ib_wc *wc)
>  	complete(&cqe->done);
>  }
> =20
> +static void hns_roce_flush_drain_wr(struct ib_cq *ibcq,
> +				    struct hns_roce_qp *hr_qp,
> +				    struct hns_roce_wq *wq)
> +{
> +	struct hns_roce_cq *hr_cq =3D to_hr_cq(ibcq);
> +	struct ib_wc wc =3D {};
> +	unsigned long flags;
> +	u32 head;
> +
> +	wc.status =3D IB_WC_WR_FLUSH_ERR;
> +	wc.vendor_err =3D 0;
> +	wc.qp =3D &hr_qp->ibqp;
> +
> +	spin_lock_irqsave(&hr_cq->lock, flags);
> +	wq->is_drained =3D true;
> +	head =3D wq->head;
> +	spin_unlock_irqrestore(&hr_cq->lock, flags);

[Severity: Medium]
Can reading wq->head and wq->wrid[] without wq->lock race with concurrent
WR posting?

hns_roce_v2_post_send() and hns_roce_v2_post_recv() update wq->wrid[] and
wq->head under wq->lock without hr_cq->lock or a write barrier.  Because
CQ polling is not quiesced before hns_roce_flush_drain_wr(), an in-flight
completion callback such as nvme_rdma_recv_done() -> nvme_rdma_post_recv()
can still post concurrently.  On ARM64, this data race can observe the new
wq->head before the wq->wrid[] store is visible (invoking cqe->done() on a
stale pointer), or miss a newly posted WR whose CQE is then dropped because
wq->is_drained is set.  Taking wq->lock before hr_cq->lock (matching
hns_roce_wq_overflow()) would serialize this.

> +
> +	while (true) {
> +		struct ib_cqe *cqe;
> +
> +		spin_lock_irqsave(&hr_cq->lock, flags);
> +		if (wq->tail =3D=3D head) {
> +			spin_unlock_irqrestore(&hr_cq->lock, flags);
> +			return;
> +		}
> +		cqe =3D (struct ib_cqe *)wq->wrid[wq->tail & (wq->wqe_cnt - 1)];
> +		wq->tail++;
> +		spin_unlock_irqrestore(&hr_cq->lock, flags);

[Severity: High]
Does sw_comp() also need to check wq->is_drained?

When __hns_roce_hw_v2_uninit_instance() sets hr_dev->state to
HNS_ROCE_DEVICE_STATE_UNINIT and calls hns_roce_handle_device_err(),
hns_roce_v2_poll_cq() routes polling to hns_roce_v2_sw_poll_cq() ->
sw_comp(), which ignores wq->is_drained:

CPU0                                CPU1
__ib_process_cq()                   hns_roce_flush_drain_wr()
                                      spin_lock_irqsave(&hr_cq->lock)
                                      wq->is_drained =3D true
                                      head =3D wq->head
                                      ...
                                      spin_unlock_irqrestore(&hr_cq->lock)
                                      cqe0->done(ibcq, &wc)
  hns_roce_v2_poll_cq()
    spin_lock_irqsave(&hr_cq->lock)
    sw_comp() // ignores is_drained
      pops rdrain/sdrain into wcs[]
      wq->tail =3D head
    spin_unlock_irqrestore(&hr_cq->lock)
                                      spin_lock_irqsave(&hr_cq->lock)
                                      wq->tail =3D=3D head -> returns
                                      hns_roce_v2_drain_rq() returns
                                      // rdrain popped off stack
  wc->wr_cqe->done(cq, wc)  <-- stack use-after-return

This causes a stack use-after-return on rdrain/sdrain and a heap
use-after-free once the ULP frees its ib_cqe and QP objects.  In addition,
if wq->head advances after the snapshot and sw_comp() pushes wq->tail past
head, the exact check wq->tail =3D=3D head misses and loops for ~2^32
iterations, invoking cqe->done() on stale wrid[] entries.

> +
> +		if (cqe) {
> +			wc.wr_cqe =3D cqe;
> +			cqe->done(ibcq, &wc);
> +		}
> +	}
> +}

[Severity: Low]
Does this loop need to acquire and release hr_cq->lock for every individual
WQE?

On a shared CQ, toggling IRQs and bouncing hr_cq->lock once per WQE
(including NULL wrid slots) contends with healthy QPs sharing the CQ;
pulling a small local batch per lock acquisition would avoid that overhead.

[ ... ]

> @@ -963,8 +1012,12 @@ static void handle_drain_completion(struct ib_cq *i=
bcq,
>  		ibcq->comp_handler(ibcq, ibcq->cq_context);
> =20
>  waiting_done:
> -	if (ibcq->comp_handler)
> -		wait_for_completion(&drain->done);
> +	if (ibcq->comp_handler) {
> +		if (!wait_for_completion_timeout(&drain->done, DRAIN_QP_TMO)) {
> +			ibdev_err_ratelimited(&hr_dev->ib_dev, "Drain qp timeout!\n");
> +			hns_roce_flush_drain_wr(ibcq, hr_qp, wq);
> +		}
> +	}
>  }

[Severity: High]
Can hns_roce_flush_drain_wr() run while __ib_process_cq() is still invoking
callbacks from cq->wc[]?

Neither handle_drain_completion() on timeout nor the drain error paths
quiesce active CQ polling (irq_poll_disable(&ibcq->iop) or
cancel_work_sync(&ibcq->work)) before calling hns_roce_flush_drain_wr().
__ib_process_cq() polls CQEs and advances wq->tail under hr_cq->lock, then
releases hr_cq->lock before calling wc->wr_cqe->done():

CPU0                                CPU1
__ib_process_cq()                   handle_drain_completion()
  __poll_cq()                         wait_for_completion_timeout() =3D=3D 0
    spin_lock_irqsave(&hr_cq->lock)
    polls ULP WRs + rdrain into wc[]
    wq->tail =3D head
    spin_unlock_irqrestore(&hr_cq->lock)
                                      hns_roce_flush_drain_wr()
                                        spin_lock_irqsave(&hr_cq->lock)
                                        wq->is_drained =3D true
                                        wq->tail =3D=3D head -> returns
                                      hns_roce_v2_drain_rq() returns
                                      // rdrain popped off stack
                                      ULP frees QP and ib_cqe objects
  wc->wr_cqe->done(cq, wc)  <-- stack use-after-return / heap use-after-free

Even when wq->tail !=3D head, invoking cqe->done() in process context while
__ib_process_cq() is still executing earlier entries in cq->wc[] breaks the
single-threaded in-order per-CQ contract, causing concurrent/out-of-order
callback corruption (such as corrupting buf->rb_sc_tail in
rpcrdma_sendctx_put_locked() or racing on rdma->sc_pending_recvs-- in
svc_rdma_wc_receive()).

> @@ -983,6 +1036,7 @@ static void hns_roce_v2_drain_rq(struct ib_qp *ibqp)
>  		ibdev_err_ratelimited(&hr_dev->ib_dev,
>  				      "failed to modify qp during drain rq, ret =3D %d.\n",
>  				      ret);
> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
>  		return;
>  	}

[Severity: High]
Is it safe to flush WRs in software here while the hardware QP may still be
active?

Kernel ULPs rely on ib_drain_qp() as the barrier guaranteeing hardware DMA
has stopped before unmapping and freeing buffers.  While hr_dev->state <
HNS_ROCE_DEVICE_STATE_RST_DOWN, calling hns_roce_flush_drain_wr() when
ib_modify_qp(IB_QPS_ERR) fails (for example, -ENOMEM in
hns_roce_v2_modify_qp()), when post_recv/post_send fails, or on a timeout
during slow polling completes all WRs without transitioning the hardware QP
to IB_QPS_RESET or quiescing in-flight DMA.  Skipping late CQEs in
hns_roce_v2_poll_one() only suppresses software callbacks, leaving the HCA
able to DMA into or out of freed ULP memory.

[ ... ]

> @@ -1040,10 +1096,11 @@ static void hns_roce_v2_drain_sq(struct ib_qp *ib=
qp)
>  		ibdev_err_ratelimited(&hr_dev->ib_dev,
>  				      "failed to post send for drain sq, ret =3D %d.\n",
>  				      ret);
> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->sq);
>  		return;
>  	}
> =20
> -	handle_drain_completion(cq, &sdrain, hr_dev);
> +	handle_drain_completion(cq, &sdrain, hr_dev, hr_qp, &hr_qp->sq);
>  }

[Severity: Medium]
What happens if a ULP calls ib_drain_qp() a second time on a QP whose
wq->is_drained is already set?

ULPs such as iSER call ib_drain_qp() more than once on the same QP
(isert_wait_conn() and then isert_free_conn()).  Neither
hns_roce_v2_drain_sq() nor hns_roce_v2_drain_rq() checks wq->is_drained
before posting a new drain WR, so hns_roce_v2_poll_one() discards the
hardware flush CQE for the new drain WR and handle_drain_completion() sleeps
in TASK_UNINTERRUPTIBLE for the full 60-second DRAIN_QP_TMO per queue (120
seconds total) even when hardware is healthy.

[ ... ]

> @@ -4228,6 +4285,7 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq =
*hr_cq,
>  	u16 wqe_idx;
>  	int ret;
> =20
> +retry:
>  	cqe =3D get_sw_cqe_v2(hr_cq, hr_cq->cons_index);
>  	if (!cqe)
>  		return -EAGAIN;
> @@ -4247,6 +4305,9 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq =
*hr_cq,
> =20
>  	is_send =3D !hr_reg_read(cqe, CQE_S_R);
>  	if (is_send) {
> +		if (unlikely(qp->sq.is_drained))
> +			goto retry;
> +
>  		wq =3D &qp->sq;

[Severity: Medium]
Can this retry loop hold hr_cq->lock with IRQs disabled for an unbounded
number of CQEs?

hns_roce_v2_poll_cq() relies on num_entries (such as IB_POLL_BATCH, 16) to
bound work per call, but jumping back to retry neither accounts for skipped
CQEs nor drops hr_cq->lock.  On a deep or shared CQ (such as 4096 entries
from ib_cq_pool_get()), a burst of late hardware CQEs for a drained QP will
spin inside hns_roce_v2_poll_one() with IRQs disabled, starving healthy QPs
sharing the CQ and risking softlockups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218022341.2029=
344-1-huangjunxian6@hisilicon.com?part=3D1
