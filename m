Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711693;
	b=MwLpPJq3Mxz59tLxpYY4Tj0XUT4PuuAR48TZAUxAJADF3f6/JqssW4xqHeKH+UsNLjqr
	 cDLG7BZD9ShlkZ/toWG/ZlT+I/a5j5ybAVBPowIJIxiQkd7cSpTsgDRQYNMhJ25gIwLc7
	 C7+SsFGa0LK7CXIbNSu84IFvCxsMbE1u5in9z9r2gXUFLySADU+NflO0a1pIThKeoX33D
	 lG/c3d6dJkE6zk/BtKR5XIQwzmQlGz1bojnsEL34RRUQQY0KQgNRdfF0+41Z2Er2lh7wc
	 NxiyKHFv4oTva2NZV3dKn//FkqQiaSjDf0tqqBj91EbPBOJNybe9KHu1G0zooKkNPHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qmAEwSohyNyDcRCm/qYI/jc9oOLz5tCCTY8eE2XmR/w=;
	b=NBJf6HTnuOVGEWdq9om7rvdxQu3eH5y5iGdA5GP3C/k/AbYFfsHjkHtW/FFzBuj9G+3i
	 n+WB1yMm1plmhMjI3P0dOxxDRHA7Pneq1EvM5fjOd1gvnIIT5DwfLdyEH8k770KF1SVo2
	 QjqB8jfMTF2+w0UTLISUVgxB+8fEH1Qdy59C7Fo2pkzEWYNTHMjx1dNg3Bic1Ikh2Yjcu
	 l8B7flBIc90Roa9gFhttYhivHVHcFisEdrd51SUx6HTzCSF5KhlNtx6MGssV7e0iKfu63
	 VjP/DOlIyJS2uLwhAcHpRoUuK3llUYMrqq8wMMP7Icnre6ANp9t7KYRE0Pd1/HEbZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR3FALcF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA7E606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 10:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CR3FALcF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3131F000DA;
	Thu, 31 Dec 2026 10:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711692;
	bh=qmAEwSohyNyDcRCm/qYI/jc9oOLz5tCCTY8eE2XmR/w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CR3FALcFcmoti/581pwkB7xRARDsWw/Xdn05MgwCVsZC9KlS4TH//qvY8TZpukIQp
	 7CVePHd/yQJqeaQzjEJZNkk1ALBDO+i2l4/TdjHznlTqCSLu28KM3sg11EATZ4Dosg
	 fPEf+f3lahedIC0b/7sUM2ccJ18YHUqU4Bto0iybAwADJZK2D2GuhCBqX+/x7H/vSW
	 V7h3JeMooNFFq58wG2pBXj5oey7Hj5R1Slk6Tnn4fhR5cEXYoJserYh5xC3DmErw7D
	 ykx0JgS5kg36nCFga+9zCdb/2bH9cMGC/U5sM9/PPAnxsAMvah0Zcsr67Fw9Y8EPZU
	 NfXSNGq8Y2Wzw==
Message-ID: <sashiko-outbox-293851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 for-next] RDMA/hns: Fix hung task in drain QP flow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junxian Huang" <huangjunxian6@hisilicon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261231094531.823268-1-huangjunxian6@hisilicon.com>
References: <20261231094531.823268-1-huangjunxian6@hisilicon.com>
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
Date: Thu, 31 Dec 2026 10:08:12 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] RDMA/hns: hns_roce_flush_drain_wr() flushes WRs while HW QP DMA
  may be active
- [High] RDMA/hns: hns_roce_flush_drain_wr() flushes completed
  unsignaled WRs and CQEs
- [High] RDMA/hns: unquiesced IB_POLL_DIRECT and sw_comp() cause drain
  UAF
- [Medium] RDMA/hns: unbounded IRQ-off retry loop in
  hns_roce_v2_poll_one()
- [Medium] RDMA/hns: hns_roce_flush_drain_wr() stalls shared CQ and
  holds BH off
- [Medium] RDMA/hns: RST_DOWN TOCTOU in drain triggers premature SW
  flush
- [Medium] RDMA/hns: concurrent irq_poll_disable() on shared softirq CQ
  risks livelock
- [Medium] RDMA/hns: exact wq->tail =3D=3D head check risks 2^32 loop in SW
  flush
- [Medium] RDMA/hns: unlocked wq->head and wrid read in
  hns_roce_flush_drain_wr()
--

commit 824c04c14d7f204e3edc6f27930a35a6ac2bd670
Author: Junxian Huang <huangjunxian6@hisilicon.com>

RDMA/hns: Fix hung task in drain QP flow

This commit replaces wait_for_completion() with
wait_for_completion_timeout() in the HNS v2 QP drain path, adds a software
flush fallback on drain timeouts and error paths, and skips late hardware
CQEs for drained work queues during CQ polling.

> diff --git a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c b/drivers/infinib=
and/hw/hns/hns_roce_hw_v2.c
> index a8f319a57f25a..a3a135af1e943 100644
> --- a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
> +++ b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
> @@ -915,18 +915,126 @@ static void hns_roce_drain_qp_done(struct ib_cq *c=
q, struct ib_wc *wc)
>  	complete(&cqe->done);
>  }
> =20
> +static void hns_roce_sw_flush_poll_stop(struct ib_cq *ibcq)
> +{
> +	if (ibcq->poll_ctx =3D=3D IB_POLL_DIRECT)
> +		return;

[Severity: High]
Can a concurrent ib_process_cq_direct() caller race with
hns_roce_flush_drain_wr() and trigger a stack use-after-return on the
drain completion?

For IB_POLL_DIRECT CQs (such as nvme-rdma polling queues, where
nvme_rdma_poll() can run concurrently with nvme_rdma_stop_queue() ->
ib_drain_qp()), hns_roce_sw_flush_poll_stop() returns immediately without
quiescing direct pollers.  In addition, sw_comp() in the
HNS_ROCE_DEVICE_STATE_UNINIT poll path does not check wq->is_drained.

Because __ib_process_cq() drops hr_cq->lock inside hns_roce_v2_poll_cq()
before iterating its local wcs[] batch to invoke wc->wr_cqe->done(), a
concurrent poller can dequeue the stack-allocated drain cqe and invoke
complete(&cqe->done) after the drain function has returned:

CPU0                              CPU1
hns_roce_v2_drain_rq()
  ...
                                  ib_process_cq_direct()
                                    __ib_process_cq()
                                      hns_roce_v2_poll_cq()
                                        dequeues &rdrain.cqe into wcs[]
                                        advances wq->tail to head
                                        unlocks hr_cq->lock
  handle_drain_completion()
    timeout -> hns_roce_flush_drain_wr()
      poll_stop() is a no-op
      sees wq->tail =3D=3D head
  returns (pops rdrain off stack)
                                      wc->wr_cqe->done()
                                        complete(&cqe->done)
                                          <-- use-after-free

The same race also applies to ULP wr_cqe objects freed after ib_drain_qp()
returns.

> +
> +	switch (ibcq->poll_ctx) {
> +	case IB_POLL_SOFTIRQ:
> +		irq_poll_disable(&ibcq->iop);
> +		break;

[Severity: Medium]
Could concurrent calls to hns_roce_sw_flush_poll_stop() on a shared
IB_POLL_SOFTIRQ CQ livelock in irq_poll_disable()?

ULPs such as nvme-rdma allocate shared IB_POLL_SOFTIRQ CQs via
ib_cq_pool_get(), so two QPs sharing the same ibcq->iop can enter
irq_poll_disable() at the same time without per-CQ serialization.
irq_poll_disable() is not reentrant: it sets IRQ_POLL_F_DISABLE once
before its msleep(1) loop and clears it as soon as the first caller
acquires IRQ_POLL_F_SCHED.

CPU0 (draining QP1)               CPU1 (draining QP2)
irq_poll_disable(&ibcq->iop)
  set_bit(IRQ_POLL_F_DISABLE)
                                  irq_poll_disable(&ibcq->iop)
                                    set_bit(IRQ_POLL_F_DISABLE)
  acquires IRQ_POLL_F_SCHED
  clear_bit(IRQ_POLL_F_DISABLE)
                                    loops in msleep(1) with
                                    IRQ_POLL_F_DISABLE cleared
hns_roce_sw_flush_poll_start()
  irq_poll_enable(&ibcq->iop)
  comp_handler() -> irq_poll_sched()
<softirq>
  irq_poll_softirq()
    work >=3D weight, DISABLE is 0
    re-queues iop indefinitely      <-- livelocks in irq_poll_disable()

Once IRQ_POLL_F_DISABLE is cleared, sustained full-budget traffic on
healthy QPs sharing the CQ keeps irq_poll_softirq() re-queuing iop
without ever clearing IRQ_POLL_F_SCHED, stalling CPU1 indefinitely.
Serializing the software flush per CQ (for example with a per-CQ mutex)
would avoid concurrent irq_poll_disable() calls.

[ ... ]

> +	/* Completion callbacks are invoked in the CQ poll context, so the
> +	 * poller must be stopped before flushing the WRs to avoid racing
> +	 * with the poller.
> +	 */
> +	hns_roce_sw_flush_poll_stop(ibcq);
> +
> +	/* Softirq CQ completions are normally invoked with BH disabled, so
> +	 * keep the same context when delivering the flush completions.
> +	 */
> +	if (ibcq->poll_ctx =3D=3D IB_POLL_SOFTIRQ)
> +		local_bh_disable();

[Severity: Medium]
Does stopping the CQ poller and holding local_bh_disable() across the
entire flush loop stall healthy QPs sharing the CQ?

On shared CQs allocated via ib_cq_pool_get() (used by nvme-rdma and
nvmet-rdma), a single QP hitting a drain error such as -ENOMEM from
hns_roce_wq_overflow() disables polling for every healthy sibling QP on
that CQ while flushing up to wq->wqe_cnt WRs.  Healthy sibling QPs keep
generating CQEs into the halted CQ, risking CQ overflow, and on
IB_POLL_SOFTIRQ CQs holding local_bh_disable() across the full loop
starves softirqs and preemption.

In addition, the loop below acquires and releases hr_cq->lock with IRQs
disabled once per WR slot, including NULL wrid entries, even though the
CQ poller is already stopped and wq->is_drained is set.

> +
> +	spin_lock_irqsave(&hr_cq->lock, flags);
> +	wq->is_drained =3D true;
> +	head =3D wq->head;
> +	spin_unlock_irqrestore(&hr_cq->lock, flags);

[Severity: Medium]
Is snapshotting wq->head and reading wq->wrid[] without wq->lock safe
against concurrent WR posting?

All writers to wq->wrid[] and wq->head (hns_roce_v2_post_send(),
hns_roce_v2_post_recv(), and hns_roce_push_drain_wr()) hold wq->lock, not
hr_cq->lock, and hns_roce_v2_post_recv() has no write barrier between
storing wq->wrid[] and advancing wq->head.  In-tree ULPs such as ib_srp
(via srp_recv_done() -> srp_post_send() while srp_destroy_qp() drains SQ)
and nvme-rdma can still post WRs while drain runs.

On weakly ordered ARM64 systems, hns_roce_flush_drain_wr() can observe
the updated wq->head before the new wq->wrid[] store is visible and
invoke cqe->done() on a stale pointer from a previous ring cycle.  Even
without reordering, a concurrent post after head is snapshotted and
wq->is_drained is set is neither flushed nor polled later, leaking the
WR.  Acquiring wq->lock before hr_cq->lock when setting wq->is_drained
and reading wq->head matches the lock order in hns_roce_wq_overflow().

> +
> +	while (true) {
> +		struct ib_cqe *cqe;
> +
> +		spin_lock_irqsave(&hr_cq->lock, flags);
> +		if (wq->tail =3D=3D head) {
> +			spin_unlock_irqrestore(&hr_cq->lock, flags);
> +			break;
> +		}

[Severity: Medium]
Can the exact wq->tail =3D=3D head check miss termination and wrap across
2^32 iterations?

Because hr_cq->lock is dropped around cqe->done(), wq->tail can advance
past the snapshotted head on an IB_POLL_DIRECT CQ if a concurrent WR post
advances wq->head, the device transitions to HNS_ROCE_DEVICE_STATE_UNINIT,
and a concurrent ib_process_cq_direct() enters sw_comp() (which ignores
wq->is_drained and advances wq->tail to the live wq->head).

Once wq->tail > head, wq->tail =3D=3D head is false and the loop spins acro=
ss
2^32 iterations, calling cqe->done() repeatedly on uncleared stale
wq->wrid[] pointers.  Checking (s32)(head - wq->tail) <=3D 0 (or bounding
iterations by wq->wqe_cnt and checking wq->is_drained in sw_comp())
prevents the wraparound.

> +		cqe =3D (struct ib_cqe *)wq->wrid[wq->tail & (wq->wqe_cnt - 1)];
> +		wq->tail++;
> +		spin_unlock_irqrestore(&hr_cq->lock, flags);
> +
> +		if (cqe) {
> +			wc.wr_cqe =3D cqe;
> +			cqe->done(ibcq, &wc);
> +		}
> +	}

[Severity: High]
Will walking from software wq->tail to head invoke cqe->done() on
already-completed unsignaled SQ WRs?

On IB_SIGNAL_REQ_WR QPs, hardware retires unsignaled SQ WRs without
generating CQEs, so software sq.tail lags behind until a later signaled
CQE is polled in hns_roce_v2_poll_one().  ULPs such as NFSoRDMA
(frwr_send() -> frwr_unmap_async()) and nvme-rdma observe completion via
RQ replies and reuse or overwrite struct ib_cqe before sq.tail advances;
flushing every slot from lagging sq.tail invokes cqe->done() on stale or
reused entries, causing double completions, premature wakeups, or
use-after-free.

In addition, stopping the poller and setting wq->is_drained before
draining unread hardware CQEs causes valid IB_WC_SUCCESS completions
already in the CQ ring to be discarded later and falsely reported here as
IB_WC_WR_FLUSH_ERR.

[ ... ]

> @@ -983,6 +1095,12 @@ static void hns_roce_v2_drain_rq(struct ib_qp *ibqp)
>  		ibdev_err_ratelimited(&hr_dev->ib_dev,
>  				      "failed to modify qp during drain rq, ret =3D %d.\n",
>  				      ret);
> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
> +		return;
> +	}

[Severity: High]
Does calling hns_roce_flush_drain_wr() here trigger DMA use-after-free
while the hardware QP is still active?

If ib_modify_qp() to IB_QPS_ERR fails (for instance on -ENOMEM in
hns_roce_v2_modify_qp() or a firmware error) while hr_dev->state <
HNS_ROCE_DEVICE_STATE_RST_DOWN, the hardware QPC stays in RTR/RTS and
continues executing posted WQEs.  Synthesizing IB_WC_WR_FLUSH_ERR
completions invokes ULP callbacks such as isert_rdma_read_done(), which
immediately unmap DMA and free backing buffers before ib_destroy_qp(),
leaving the HCA performing DMA on freed host pages; setting
wq->is_drained only suppresses later software CQEs, not hardware DMA.

The same problem exists on the matching error path in
hns_roce_v2_drain_sq(), on post_recv/post_send failure while hardware is
still flushing asynchronously, and on the DRAIN_QP_TMO timeout paths in
handle_drain_completion() when hardware is merely slow and the QP has not
been reset.

[ ... ]

> @@ -998,10 +1116,11 @@ static void hns_roce_v2_drain_rq(struct ib_qp *ibq=
p)
>  		ibdev_err_ratelimited(&hr_dev->ib_dev,
>  				      "failed to post recv for drain rq, ret =3D %d.\n",
>  				      ret);
> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
>  		return;
>  	}

[Severity: Medium]
What happens if HNS_ROCE_DEVICE_STATE_RST_DOWN is set concurrently here?

hns_roce_hw_v2_reset_notify_down() sets hr_dev->state to
HNS_ROCE_DEVICE_STATE_RST_DOWN without synchronization against drain.  If
that transition happens after the state check above and before
check_recv_valid(), hns_roce_v2_post_recv() returns -EIO and this branch
calls hns_roce_flush_drain_wr() instead of falling back to
hns_roce_push_drain_wr() and handle_drain_completion().

As noted in hns_roce_v2_poll_cq(), valid unread hardware CQEs may still
exist during RST_DOWN until the device reaches UNINIT, so flushing early
here reports already-completed WRs as IB_WC_WR_FLUSH_ERR and drops their
hardware CQEs.  The same race exists in hns_roce_v2_drain_sq().

[ ... ]

> @@ -4228,6 +4354,7 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq =
*hr_cq,
>  	u16 wqe_idx;
>  	int ret;
> =20
> +retry:
>  	cqe =3D get_sw_cqe_v2(hr_cq, hr_cq->cons_index);
>  	if (!cqe)
>  		return -EAGAIN;
> @@ -4247,6 +4374,9 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq =
*hr_cq,
> =20
>  	is_send =3D !hr_reg_read(cqe, CQE_S_R);
>  	if (is_send) {
> +		if (unlikely(qp->sq.is_drained))
> +			goto retry;

[Severity: Medium]
Can jumping back to retry without counting skipped CQEs against
num_entries spin unboundedly with IRQs disabled?

hns_roce_v2_poll_cq() holds hr_cq->lock with hard IRQs disabled across
the loop and only calls update_cq_db() after it exits.  If a drained QP
leaves a large backlog of late hardware CQEs in a deep or shared CQ (for
example a 4096-entry pooled CQ), a single poll call can spin through all
skipped CQEs via goto retry (here and in the RQ branch below), bypassing
IB_POLL_BATCH and IB_POLL_BUDGET_IRQ, starving interrupts, and deferring
the CQ consumer doorbell update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231094531.8232=
68-1-huangjunxian6@hisilicon.com?part=3D1
