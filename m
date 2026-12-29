Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528629;
	b=kPeOjKwa1GiZfWviR26TGkrzNwvPYLFJY5OwkB8tGOOtNWK/PtvQvwWsWyu8Y4JiRtEV
	 gvsg+REqN22j164fAmsY6UnLYElakOZgg2IJGvS6cEKMdxXOukCRYjfcCkKUFXEaP2owO
	 obEVDEOviZc5eRfPPWBmBxpnyIcoiBtta4dtnELQm6B3ZSRdiClCHxBgd8gFpl2Crts21
	 cWwvK9o0AnWpO8ADr/uJF0BVaVByPw08meNVa3p+qzTgUMo1bT76dmwCJEqb2ZCf/pd5y
	 bUOlP0GjMNdA3eNMlp7RKg8cKr0IHifeHGJPK0Js7fSP87LK6MYuBWlly1WkyMum1eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528629;
	h=DMARC-Filter:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/bJh2UzpogYGAoD1Jv94LNy6btNTWVaFfVOWlJxCo8w=;
	b=N/BXV/f6gvcGHecXlU0pPd8NeuqGMSYgcFLK3rQNq72ZWI0JWtFwNxdN66Y+wr8oTFjo
	 H8NafsfTm1Z3FlG9TWUnWGmbkylns9dfIuvWGyRxCFu4RLNTuPFkDDNcMm1Th/oieTwvS
	 qQir7JWa1Siz9mDlIXNYRV+3uyrMAGKwirbw0zNAIxZnDmarbRbILjjUeluKQjyIYLN7P
	 9CEcDPxtRo1tXJ6jh/IvozPjEZFCupJX6e+p6wRIiBVfK6T5fyU1L3GJqbYRlflkldTmU
	 R1umyafg9v7Nxygl5iAWlm0ht06ffoiX+eak4g6viGu7k1fTXF0buI8i3uZKmBIvfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A116B606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 07:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A116B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jz4Gz6fxqz1K9WS;
	Tue, 29 Dec 2026 15:15:23 +0800 (CST)
Received: from dggpemr200015.china.huawei.com (unknown [7.185.36.242])
	by mail.maildlp.com (Postfix) with ESMTPS id 4141040563;
	Tue, 29 Dec 2026 15:17:04 +0800 (CST)
Received: from kwepemq100001.china.huawei.com (7.202.195.43) by
 dggpemr200015.china.huawei.com (7.185.36.242) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 15:17:04 +0800
Received: from [10.67.120.168] (10.67.120.168) by
 kwepemq100001.china.huawei.com (7.202.195.43) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 15:17:03 +0800
Message-ID: <463ec5d7-4fd2-bd02-f4c8-fc1d1681b188@hisilicon.com>
Date: Tue, 29 Dec 2026 15:17:02 +0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH v2 for-next] RDMA/hns: Fix hung task in drain QP flow
Content-Language: en-US
To: <sashiko-reviews@lists.linux.dev>, <linux-rdma@vger.kernel.org>
References: <20261226020124.2074876-1-huangjunxian6@hisilicon.com>
 <sashiko-outbox-288599@kernel.org>
From: Junxian Huang <huangjunxian6@hisilicon.com>
In-Reply-To: <sashiko-outbox-288599@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemq100001.china.huawei.com (7.202.195.43)



On 2026/12/26 10:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [High] RDMA/hns: hns_roce_flush_drain_wr() flushes completed
>   unsignaled WRs and CQEs
> - [High] RDMA/hns: IB_POLL_DIRECT race and sw_comp() cause stack UAF
>   during drain
> - [High] RDMA/hns: hns_roce_flush_drain_wr() flushes WRs while HW QP is
>   active
> - [Medium] RDMA/hns: direct cqe->done() call bypasses RDMA core CQ poll
>   context
> - [Medium] RDMA/hns: hns_roce_flush_drain_wr() invokes softirq CQ
>   callbacks with BH on
> - [Medium] RDMA/hns: concurrent irq_poll_disable() on shared CQ risks
>   poller livelock
> - [Medium] RDMA/hns: disable_work_sync() fails to serialize shared
>   workqueue CQ flush
> - [Medium] RDMA/hns: exact wq->tail == head check risks 2^32 loop in SW
>   drain flush
> - [Medium] RDMA/hns: unlocked wq->head and wrid read in
>   hns_roce_flush_drain_wr()
> --
> 
> commit ab770b45f2c12b0ac1e67788e14233c471780a85
> Author: Junxian Huang <huangjunxian6@hisilicon.com>
> 
> RDMA/hns: Fix hung task in drain QP flow
> 
> This commit replaces wait_for_completion() with
> wait_for_completion_timeout() in the drain QP flow and adds a software
> flush fallback on timeout and error paths, skipping late hardware CQEs in
> hns_roce_v2_poll_one().
> 
>> diff --git a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
>> index a8f319a57f25a..8280f6ec3cfda 100644
>> --- a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
>> +++ b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
>> @@ -915,18 +915,117 @@ static void hns_roce_drain_qp_done(struct ib_cq *cq, struct ib_wc *wc)
>>  	complete(&cqe->done);
>>  }
>>  
>> +static void hns_roce_sw_flush_poll_stop(struct ib_cq *ibcq)
>> +{
>> +	if (ibcq->poll_ctx == IB_POLL_DIRECT)
>> +		return;
>> +
>> +	switch (ibcq->poll_ctx) {
>> +	case IB_POLL_SOFTIRQ:
>> +		irq_poll_disable(&ibcq->iop);
>> +		break;
> 
> [Severity: Medium]
> Can concurrent calls to irq_poll_disable(&ibcq->iop) on a shared
> IB_POLL_SOFTIRQ CQ livelock one of the drainers?
> 
> ULPs such as nvme-rdma obtain shared IB_POLL_SOFTIRQ CQs from
> ib_cq_pool_get(), so two QPs on the same CQ can enter
> hns_roce_sw_flush_poll_stop() at the same time.  irq_poll_disable() uses a
> single non-counted IRQ_POLL_F_DISABLE bit that is cleared once the first
> caller acquires IRQ_POLL_F_SCHED:
> 
> CPU0 (draining QP1)               CPU1 (draining QP2)
> irq_poll_disable(&ibcq->iop)      irq_poll_disable(&ibcq->iop)
>   set IRQ_POLL_F_DISABLE            set IRQ_POLL_F_DISABLE
>   test_and_set IRQ_POLL_F_SCHED
>   clear IRQ_POLL_F_DISABLE
>                                     loops in msleep(1) (DISABLE is 0)
>   ...
>   hns_roce_sw_flush_poll_start()
>     irq_poll_enable(&ibcq->iop)
>     ibcq->comp_handler()
>       irq_poll_sched(&ibcq->iop)    <-- re-queued while healthy QPs run
> 
> With IRQ_POLL_F_DISABLE cleared, active traffic on healthy QPs sharing the
> CQ keeps iop scheduled and stalls CPU1 in msleep(1) until that traffic
> stops.

Indeed, CPU1 may wait longer if the poller is busy, but this path
is only reached on timeout or error, and I don't think a bit more
waiting in these cases makes any significant difference.
So I prefer to keep it as is.

> 
>> +	case IB_POLL_WORKQUEUE:
>> +	case IB_POLL_UNBOUND_WORKQUEUE:
>> +		disable_work_sync(&ibcq->work);
>> +		break;
> 
> [Severity: Medium]
> Does disable_work_sync(&ibcq->work) serialize concurrent drainers on a
> shared IB_POLL_WORKQUEUE or IB_POLL_UNBOUND_WORKQUEUE CQ?
> 
> disable_work_sync() increments a disable depth counter rather than
> providing mutual exclusion.  When two QPs sharing a CQ from
> ib_cq_pool_get() (for example in nvmet-rdma) enter
> hns_roce_flush_drain_wr() concurrently, the second caller increments the
> disable count and returns immediately, allowing both threads to invoke
> cqe->done(ibcq, &wc) concurrently on the same ib_cq

Yes, but since the two flushes work on different WQs, I think it's
fine.

> and breaking RDMA core's single-poller guarantee.
> 
> [ ... ]
> 
>> +	spin_lock_irqsave(&hr_cq->lock, flags);
>> +	wq->is_drained = true;
>> +	head = wq->head;
>> +	spin_unlock_irqrestore(&hr_cq->lock, flags);
> 
> [Severity: Medium]
> Is reading wq->head and wq->wrid[] under only hr_cq->lock safe against
> concurrent WR posting?
> 
> hns_roce_v2_post_send(), hns_roce_v2_post_recv(), and
> hns_roce_push_drain_wr() update wq->wrid[] and wq->head under wq->lock
> without hr_cq->lock, and without a write barrier between the two stores on
> RQ (and on SQ when HNS_ROCE_QP_CAP_OWNER_DB is unset).  ULPs such as
> ib_srp (from srp_recv_done() on a separate recv_cq) and nvme-rdma (from
> nvme_rdma_queue_rq()) can still post WRs concurrently during ib_drain_qp().
> 
> On weakly ordered architectures this allows hns_roce_flush_drain_wr() to
> observe an incremented wq->head before wq->wrid[] is visible and invoke
> cqe->done() on a stale pointer.  Even without reordering, a concurrent post
> that succeeds after head is snapshotted is neither flushed here nor polled
> later once wq->is_drained is set, losing its completion.  Acquiring
> wq->lock before hr_cq->lock when setting wq->is_drained and snapshotting
> wq->head matches the existing lock order in hns_roce_wq_overflow().
> 

Same as v1. ib_drain_qp() doesn't guarantee concurrent posting.

>> +	while (true) {
>> +		struct ib_cqe *cqe;
>> +
>> +		spin_lock_irqsave(&hr_cq->lock, flags);
>> +		if (wq->tail == head) {
>> +			spin_unlock_irqrestore(&hr_cq->lock, flags);
>> +			break;
>> +		}
> 
> [Severity: Medium]
> Can the exact wq->tail == head check miss termination and wrap across 2^32
> iterations?
> 
> Because hr_cq->lock is dropped around cqe->done() and consumed wq->wrid[]
> slots are never cleared, anything that leaves wq->tail ahead of the
> snapshotted head causes ~2^32 iterations invoking cqe->done() on stale
> pointers.  That can happen if a buggy hardware CQE wqe_idx pushes wq->tail
> past wq->head via the unchecked modulo update in hns_roce_v2_poll_one(), or
> if sw_comp() advances wq->tail past head on an unguarded IB_POLL_DIRECT CQ.

The only way for wq->tail to pass wq->head is a buggy hardware CQE,
I don't think it's reachable.

> 
> Checking (s32)(head - wq->tail) <= 0, bounding iterations by wq->wqe_cnt,
> and clearing consumed wq->wrid[] entries would prevent wraparound.
> 
>> +		cqe = (struct ib_cqe *)wq->wrid[wq->tail & (wq->wqe_cnt - 1)];
>> +		wq->tail++;
>> +		spin_unlock_irqrestore(&hr_cq->lock, flags);
>> +
>> +		if (cqe) {
>> +			wc.wr_cqe = cqe;
>> +			cqe->done(ibcq, &wc);
>> +		}
>> +	}
> 
> [Severity: High]
> Can this loop flush already-completed unsignaled SQ WRs and discard valid
> unread hardware CQEs?

In a normal situation, when a QP goes to err state, HW flushes
all WRs including the unsignaled ones. The SW flush does the
same as the normal HW flush.

> 
> On IB_SIGNAL_REQ_WR QPs, hardware retires unsignaled SQ WRs without
> generating CQEs, so wq->tail lags behind until a later signaled CQE is
> polled in hns_roce_v2_poll_one().  ULPs such as xprtrdma (frwr_send() ->
> frwr_unmap_sync() / frwr_unmap_async()) and nvme-rdma overwrite and reuse
> wr_cqe objects on later SQ slots once the reply arrives, without waiting
> for sq.tail to advance.  Walking every slot from wq->tail to head invokes
> cqe->done() on those already-retired slots, causing double completions,
> premature wakeups, and use-after-free when frwr_unmap_sync() frees or
> reuses mr before the later slot is flushed.
> 
> In addition, when hns_roce_flush_drain_wr() runs on a drain error or
> timeout while valid IB_WC_SUCCESS CQEs are still unread in the CQ ring,
> setting wq->is_drained = true causes hns_roce_v2_poll_one() to drop them
> and falsely reports those WRs as IB_WC_WR_FLUSH_ERR.
> 
> [Severity: Medium]
> Does calling cqe->done() directly here violate the IB_POLL_SOFTIRQ
> execution-context contract?
> 
> hns_roce_flush_drain_wr() runs in process context with bottom halves
> enabled, whereas RDMA core dispatches IB_POLL_SOFTIRQ completions through
> ib_poll_handler() in softirq context with BH disabled.  Any ULP callback
> relying on BH-disabled execution (for example plain spin_lock() paired with
> spin_lock_bh()) risks lockdep softirq-unsafe warnings or same-CPU softirq
> deadlocks.

Will disable BH before calling cqe->done() for a softirq cq in v3.

> 
>> +	hns_roce_sw_flush_poll_start(ibcq);
>> +}
> 
> [Severity: Medium]
> Should software flush completions be delivered through
> hns_roce_v2_poll_cq() instead of reaching into struct ib_cq poller
> internals and invoking cqe->done() directly?
> 
> RDMA core owns ibcq->iop and ibcq->work and dispatches wc->wr_cqe->done()
> exclusively through __ib_process_cq() along with CQ polling tracepoints,
> and hns_roce_hw_v2.c already synthesizes IB_WC_WR_FLUSH_ERR completions in
> sw_comp() / hns_roce_v2_sw_poll_cq().  Bypassing __ib_process_cq()
> duplicates that path, skips CQ tracing, and leads to the poll-context and
> serialization mismatches across IB_POLL_SOFTIRQ, IB_POLL_WORKQUEUE, and
> IB_POLL_DIRECT CQs.

This is an abnoromal path and isn't expected to be triggered
very often. I prefer to keep it simple.

> 
> [ ... ]
> 
>>  	if (ibcq->poll_ctx == IB_POLL_DIRECT) {
>> -		while (wait_for_completion_timeout(&drain->done, TIMEOUT) <= 0)
>> +		unsigned long end = jiffies + DRAIN_QP_TMO;
>> +
>> +		while (wait_for_completion_timeout(&drain->done, TIMEOUT) <= 0) {
>> +			if (time_after(jiffies, end)) {
>> +				ibdev_err_ratelimited(&hr_dev->ib_dev,
>> +						      "Drain qp timeout!\n");
>> +				hns_roce_flush_drain_wr(ibcq, hr_qp, wq);
>> +				return;
>> +			}
>>  			ib_process_cq_direct(ibcq, -1);
>> +		}
>>  		return;
>>  	}
> 
> [Severity: High]
> Can a concurrent ib_process_cq_direct() cause a stack use-after-return on
> rdrain or sdrain after a drain timeout?
> 
> hns_roce_sw_flush_poll_stop() is a no-op for IB_POLL_DIRECT CQs, and
> sw_comp() does not check wq->is_drained when hr_dev->state is
> HNS_ROCE_DEVICE_STATE_UNINIT.  ULPs such as nvme-rdma (nvme_rdma_poll())
> call ib_process_cq_direct() concurrently with ib_drain_qp():
> 
> CPU0 (drain timeout)              CPU1 (nvme_rdma_poll)
>                                   ib_process_cq_direct()
>                                     __ib_process_cq()
>                                       hns_roce_v2_poll_cq()
>                                         polls rdrain into wcs[],
>                                         advances wq->tail == head,
>                                         unlocks hr_cq->lock
> hns_roce_flush_drain_wr()
>   wq->is_drained = true
>   sees wq->tail == head, returns
> hns_roce_v2_drain_rq() returns    (rdrain popped off stack)
>                                       wc->wr_cqe->done()
>                                         complete(&cqe->done)  <-- stack UAF
> 
> Because __ib_process_cq() invokes wc->wr_cqe->done() after
> hns_roce_v2_poll_cq() releases hr_cq->lock, CPU1 can write into the popped
> stack frame of hns_roce_v2_drain_rq() / hns_roce_v2_drain_sq() and into ULP
> ib_cqe objects already freed after ib_drain_qp() returns.
> 
> [ ... ]
> 
>> +	if (hr_qp->rq.is_drained) {
>> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
>> +		return;
>> +	}
>> +
>>  	ret = ib_modify_qp(ibqp, &attr, IB_QP_STATE);
>>  	if (ret && hr_dev->state < HNS_ROCE_DEVICE_STATE_RST_DOWN) {
>>  		ibdev_err_ratelimited(&hr_dev->ib_dev,
>>  				      "failed to modify qp during drain rq, ret = %d.\n",
>>  				      ret);
>> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
>>  		return;
>>  	}
> 
> [Severity: High]
> Is it safe to synthesize IB_WC_WR_FLUSH_ERR completions when
> ib_modify_qp(IB_QPS_ERR) fails on a live device (and similarly on
> post_recv/post_send failure, in hns_roce_v2_drain_sq(), and on DRAIN_QP_TMO
> timeout)?
> 
> When hns_roce_v2_modify_qp() fails (for example -ENOMEM from
> kvzalloc_obj()), the hardware QPC stays active in RTR/RTS; on
> post_recv/post_send failure or timeout, in-flight hardware DMA may also
> still be running.  Skipping late CQEs in hns_roce_v2_poll_one() only
> suppresses software callbacks and does not stop NIC DMA.

Same as v1, the common __ib_drain_sq/rq() do the same thing.

> 
> ULP callbacks such as isert_rdma_read_done() and iser_dataout_comp()
> immediately unmap DMA and free buffers before rdma_destroy_qp(), risking
> DMA use-after-free, memory corruption, or IOMMU faults.  Latching
> wq->is_drained = true after a failed ib_modify_qp() also causes any later
> ib_drain_qp() retry to take the early is_drained return and never
> transition the QP to IB_QPS_ERR.

Will move the is_drained check after ib_modify_qp() in v3

Junxian

> 
