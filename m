Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597203;
	b=GN8GkjCsjt/z5xS8a10h1nYTSSPE2c9mXiR982lWYozu9QwhIbPk6DDKqs39COEhoH30
	 bBg/Wn/y8EKGUsC352HzrrXoIaaQAeix+X4rTUjGwVn4x7dHOT7GN+CqUJJiu7A37Thoe
	 tkngveC9IEsS9YGBq8nse18WlqP3mqreHepccqQpg1eICQwObxEn6DcDIjqTsk/NcnnR3
	 8rFOFFUNZmfnlwvf+lNro2CH+dbkGgcIlg/YpW9LAhdnFwI+CFV6Z6aHxraVChLz12FAc
	 81D3TGQC8/As4HGcH6lq1n/E79nJBhUnavLXh6Xic8keQ4tBZVk54GVkBWWFo1wdRTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597203;
	h=DMARC-Filter:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=74T4HffkIEht/eQct9aH3V+QOZk3Avug9F2qZIOFSIY=;
	b=uCafHOhLumTeVS53rXoTGpvbL8WR7n7Kg2ZqdV3t/zjJbPRkvKflB7B8mIFbGGiAnVN5
	 v2m8jp28llLNDTh9onLQTwirOO6ItqsQ6JmYi6QlPTCwz98xiVL7EBouycVRmTGo0RW4G
	 GeAgKs8yZtJ6nOnebBnMA8a2+N/NlQ9cZ3CScnXRSU2+gsjJXBHmkXqZ2Bc3eUJELfBLA
	 CnpFuN74zIcif+XGMgOb7cpWJFgTEDVldoJfKMvYfSQIh+ScCNfvfXcwdPnQY4lULj5bG
	 cNMIUfOfZ7AMZ2nHzuBdjEJnWs0inQ3ID2wVjRAJbqXCI+VoRoXrTHwQIQbwioJHoSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3BA606A68B
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 12:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE3BA606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jrRpq0T0rzLlVY;
	Fri, 18 Dec 2026 20:31:31 +0800 (CST)
Received: from dggpemr500006.china.huawei.com (unknown [7.185.36.185])
	by mail.maildlp.com (Postfix) with ESMTPS id 3FA9240563;
	Fri, 18 Dec 2026 20:33:11 +0800 (CST)
Received: from kwepemq100001.china.huawei.com (7.202.195.43) by
 dggpemr500006.china.huawei.com (7.185.36.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 20:33:11 +0800
Received: from [10.67.120.168] (10.67.120.168) by
 kwepemq100001.china.huawei.com (7.202.195.43) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 20:33:10 +0800
Message-ID: <625299c9-e388-4a64-03a5-93b3c1b560de@hisilicon.com>
Date: Fri, 18 Dec 2026 20:33:09 +0800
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
Subject: Re: [PATCH for-rc 1/4] RDMA/hns: Fix hung task in drain QP flow
Content-Language: en-US
To: <sashiko-reviews@lists.linux.dev>, <linux-rdma@vger.kernel.org>
References: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
 <20261218022341.2029344-2-huangjunxian6@hisilicon.com>
 <sashiko-outbox-276590@kernel.org>
From: Junxian Huang <huangjunxian6@hisilicon.com>
In-Reply-To: <sashiko-outbox-276590@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemq100001.china.huawei.com (7.202.195.43)



On 2026/12/18 10:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issues to consider:
> - [High] RDMA/hns: hns_roce_flush_drain_wr() races with active CQ poll
>   causing UAF
> - [High] RDMA/hns: sw_comp() ignores is_drained causing UAF and tail
>   wraparound
> - [High] RDMA/hns: software drain flush releases DMA buffers while HW QP
>   is active
> - [Medium] RDMA/hns: repeated drain QP stalls 60s per queue when
>   is_drained is set
> - [Medium] RDMA/hns: clear_qp() never resets wq->is_drained on QP reset
>   and reuse
> - [Medium] RDMA/hns: unlocked wq->head/wrid read in
>   hns_roce_flush_drain_wr()
> - [Medium] RDMA/hns: unbounded retry loop in hns_roce_v2_poll_one()
>   under CQ lock
> - [Low] RDMA/hns: unbatched per-WQE CQ lock loop in
>   hns_roce_flush_drain_wr()
> --
> 
> commit fe7dac25c229e393a18f7c0eea49b5e4d961ffe4
> Author: Junxian Huang <huangjunxian6@hisilicon.com>
> 
> RDMA/hns: Fix hung task in drain QP flow
> 
> This patch replaces the unbounded wait_for_completion() in the HNS v2 drain
> QP flow with a 60-second timeout and adds a software flush fallback
> (hns_roce_flush_drain_wr()) on timeouts and drain error paths.  It also
> marks drained work queues with wq->is_drained so hns_roce_v2_poll_one()
> skips late hardware CQEs.
> 
>> diff --git a/drivers/infiniband/hw/hns/hns_roce_device.h b/drivers/infiniband/hw/hns/hns_roce_device.h
>> index 5890ee69247c2..6f3b3460ae2ea 100644
>> --- a/drivers/infiniband/hw/hns/hns_roce_device.h
>> +++ b/drivers/infiniband/hw/hns/hns_roce_device.h
>> @@ -357,6 +357,7 @@ struct hns_roce_wq {
>>  	u32		tail;
>>  	void __iomem	*db_reg;
>>  	u32		ext_sge_cnt;
>> +	bool is_drained;
>>  };
> 
> [Severity: Medium]
> Is wq->is_drained ever cleared back to false when a QP is reset and reused?

I looked up all in-tree users of ib_drain_qp() and none of them
reuses a QP after draining it. So I prefer to keep it as is.

> 
> clear_qp() resets rq.head, rq.tail, sq.head, and sq.tail to 0 when a kernel
> QP transitions to IB_QPS_RESET, and modify_qp_reset_to_init() does not clear
> is_drained either.  If a QP has is_drained set (for example, by calling
> ib_drain_qp() while in IB_QPS_RESET, where ib_modify_qp() to IB_QPS_ERR
> returns -EINVAL and enters hns_roce_flush_drain_wr()) and is later brought
> back to RTS, hns_roce_v2_poll_one() will drop every future hardware CQE,
> leaking posted WRs and stalling the queue.
> 
>> diff --git a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
>> index a8f319a57f25a..a703256638e13 100644
>> --- a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
>> +++ b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
>> @@ -915,18 +915,67 @@ static void hns_roce_drain_qp_done(struct ib_cq *cq, struct ib_wc *wc)
>>  	complete(&cqe->done);
>>  }
>>  
>> +static void hns_roce_flush_drain_wr(struct ib_cq *ibcq,
>> +				    struct hns_roce_qp *hr_qp,
>> +				    struct hns_roce_wq *wq)
>> +{
>> +	struct hns_roce_cq *hr_cq = to_hr_cq(ibcq);
>> +	struct ib_wc wc = {};
>> +	unsigned long flags;
>> +	u32 head;
>> +
>> +	wc.status = IB_WC_WR_FLUSH_ERR;
>> +	wc.vendor_err = 0;
>> +	wc.qp = &hr_qp->ibqp;
>> +
>> +	spin_lock_irqsave(&hr_cq->lock, flags);
>> +	wq->is_drained = true;
>> +	head = wq->head;
>> +	spin_unlock_irqrestore(&hr_cq->lock, flags);
> 
> [Severity: Medium]
> Can reading wq->head and wq->wrid[] without wq->lock race with concurrent
> WR posting?

ib_drain_qp() doesn't guarantee concurrent posting, so I don't think
we need to handle this in this patch.

> 
> hns_roce_v2_post_send() and hns_roce_v2_post_recv() update wq->wrid[] and
> wq->head under wq->lock without hr_cq->lock or a write barrier.  Because
> CQ polling is not quiesced before hns_roce_flush_drain_wr(), an in-flight
> completion callback such as nvme_rdma_recv_done() -> nvme_rdma_post_recv()
> can still post concurrently.  On ARM64, this data race can observe the new
> wq->head before the wq->wrid[] store is visible (invoking cqe->done() on a
> stale pointer), or miss a newly posted WR whose CQE is then dropped because
> wq->is_drained is set.  Taking wq->lock before hr_cq->lock (matching
> hns_roce_wq_overflow()) would serialize this.
> 
>> +
>> +	while (true) {
>> +		struct ib_cqe *cqe;
>> +
>> +		spin_lock_irqsave(&hr_cq->lock, flags);
>> +		if (wq->tail == head) {
>> +			spin_unlock_irqrestore(&hr_cq->lock, flags);
>> +			return;
>> +		}
>> +		cqe = (struct ib_cqe *)wq->wrid[wq->tail & (wq->wqe_cnt - 1)];
>> +		wq->tail++;
>> +		spin_unlock_irqrestore(&hr_cq->lock, flags);
> 
> [Severity: High]
> Does sw_comp() also need to check wq->is_drained?
> 
> When __hns_roce_hw_v2_uninit_instance() sets hr_dev->state to
> HNS_ROCE_DEVICE_STATE_UNINIT and calls hns_roce_handle_device_err(),
> hns_roce_v2_poll_cq() routes polling to hns_roce_v2_sw_poll_cq() ->
> sw_comp(), which ignores wq->is_drained:
> 
> CPU0                                CPU1
> __ib_process_cq()                   hns_roce_flush_drain_wr()
>                                       spin_lock_irqsave(&hr_cq->lock)
>                                       wq->is_drained = true
>                                       head = wq->head
>                                       ...
>                                       spin_unlock_irqrestore(&hr_cq->lock)
>                                       cqe0->done(ibcq, &wc)
>   hns_roce_v2_poll_cq()
>     spin_lock_irqsave(&hr_cq->lock)
>     sw_comp() // ignores is_drained
>       pops rdrain/sdrain into wcs[]
>       wq->tail = head

Both sw_comp() and hns_roce_flush_drain_wr() update wq->tail
under the cq lock, so a WR is never completed twice. This
problem doesn't exist.

>     spin_unlock_irqrestore(&hr_cq->lock)
>                                       spin_lock_irqsave(&hr_cq->lock)
>                                       wq->tail == head -> returns
>                                       hns_roce_v2_drain_rq() returns
>                                       // rdrain popped off stack
>   wc->wr_cqe->done(cq, wc)  <-- stack use-after-return
> 
> This causes a stack use-after-return on rdrain/sdrain and a heap
> use-after-free once the ULP frees its ib_cqe and QP objects.  In addition,
> if wq->head advances after the snapshot and sw_comp() pushes wq->tail past
> head, the exact check wq->tail == head misses and loops for ~2^32
> iterations, invoking cqe->done() on stale wrid[] entries.
> 
>> +
>> +		if (cqe) {
>> +			wc.wr_cqe = cqe;
>> +			cqe->done(ibcq, &wc);
>> +		}
>> +	}
>> +}
> 
> [Severity: Low]
> Does this loop need to acquire and release hr_cq->lock for every individual
> WQE?
> 
> On a shared CQ, toggling IRQs and bouncing hr_cq->lock once per WQE
> (including NULL wrid slots) contends with healthy QPs sharing the CQ;
> pulling a small local batch per lock acquisition would avoid that overhead.

The cq lock has to be released before calling cqe->done()
as the callback may sleep. Since this path isn't reached
often, I prefer to keep it simple.

> 
> [ ... ]
> 
>> @@ -963,8 +1012,12 @@ static void handle_drain_completion(struct ib_cq *ibcq,
>>  		ibcq->comp_handler(ibcq, ibcq->cq_context);
>>  
>>  waiting_done:
>> -	if (ibcq->comp_handler)
>> -		wait_for_completion(&drain->done);
>> +	if (ibcq->comp_handler) {
>> +		if (!wait_for_completion_timeout(&drain->done, DRAIN_QP_TMO)) {
>> +			ibdev_err_ratelimited(&hr_dev->ib_dev, "Drain qp timeout!\n");
>> +			hns_roce_flush_drain_wr(ibcq, hr_qp, wq);
>> +		}
>> +	}
>>  }
> 
> [Severity: High]
> Can hns_roce_flush_drain_wr() run while __ib_process_cq() is still invoking
> callbacks from cq->wc[]?
> 
> Neither handle_drain_completion() on timeout nor the drain error paths
> quiesce active CQ polling (irq_poll_disable(&ibcq->iop) or
> cancel_work_sync(&ibcq->work)) before calling hns_roce_flush_drain_wr().
> __ib_process_cq() polls CQEs and advances wq->tail under hr_cq->lock, then
> releases hr_cq->lock before calling wc->wr_cqe->done():
> 
> CPU0                                CPU1
> __ib_process_cq()                   handle_drain_completion()
>   __poll_cq()                         wait_for_completion_timeout() == 0
>     spin_lock_irqsave(&hr_cq->lock)
>     polls ULP WRs + rdrain into wc[]
>     wq->tail = head
>     spin_unlock_irqrestore(&hr_cq->lock)
>                                       hns_roce_flush_drain_wr()
>                                         spin_lock_irqsave(&hr_cq->lock)
>                                         wq->is_drained = true
>                                         wq->tail == head -> returns
>                                       hns_roce_v2_drain_rq() returns
>                                       // rdrain popped off stack
>                                       ULP frees QP and ib_cqe objects
>   wc->wr_cqe->done(cq, wc)  <-- stack use-after-return / heap use-after-free
> 
> Even when wq->tail != head, invoking cqe->done() in process context while
> __ib_process_cq() is still executing earlier entries in cq->wc[] breaks the
> single-threaded in-order per-CQ contract, causing concurrent/out-of-order
> callback corruption (such as corrupting buf->rb_sc_tail in
> rpcrdma_sendctx_put_locked() or racing on rdma->sc_pending_recvs-- in
> svc_rdma_wc_receive()).

Will fix by stopping the poller before the flush.

> 
>> @@ -983,6 +1036,7 @@ static void hns_roce_v2_drain_rq(struct ib_qp *ibqp)
>>  		ibdev_err_ratelimited(&hr_dev->ib_dev,
>>  				      "failed to modify qp during drain rq, ret = %d.\n",
>>  				      ret);
>> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
>>  		return;
>>  	}
> 
> [Severity: High]
> Is it safe to flush WRs in software here while the hardware QP may still be
> active?
> 
> Kernel ULPs rely on ib_drain_qp() as the barrier guaranteeing hardware DMA
> has stopped before unmapping and freeing buffers.  While hr_dev->state <
> HNS_ROCE_DEVICE_STATE_RST_DOWN, calling hns_roce_flush_drain_wr() when
> ib_modify_qp(IB_QPS_ERR) fails (for example, -ENOMEM in
> hns_roce_v2_modify_qp()), when post_recv/post_send fails, or on a timeout
> during slow polling completes all WRs without transitioning the hardware QP
> to IB_QPS_RESET or quiescing in-flight DMA.  Skipping late CQEs in
> hns_roce_v2_poll_one() only suppresses software callbacks, leaving the HCA
> able to DMA into or out of freed ULP memory.

This is not introduced by this patch. The common __ib_drain_sq/rq()
do the same thing.

> 
> [ ... ]
> 
>> @@ -1040,10 +1096,11 @@ static void hns_roce_v2_drain_sq(struct ib_qp *ibqp)
>>  		ibdev_err_ratelimited(&hr_dev->ib_dev,
>>  				      "failed to post send for drain sq, ret = %d.\n",
>>  				      ret);
>> +		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->sq);
>>  		return;
>>  	}
>>  
>> -	handle_drain_completion(cq, &sdrain, hr_dev);
>> +	handle_drain_completion(cq, &sdrain, hr_dev, hr_qp, &hr_qp->sq);
>>  }
> 
> [Severity: Medium]
> What happens if a ULP calls ib_drain_qp() a second time on a QP whose
> wq->is_drained is already set?
> 
> ULPs such as iSER call ib_drain_qp() more than once on the same QP
> (isert_wait_conn() and then isert_free_conn()).  Neither
> hns_roce_v2_drain_sq() nor hns_roce_v2_drain_rq() checks wq->is_drained
> before posting a new drain WR, so hns_roce_v2_poll_one() discards the
> hardware flush CQE for the new drain WR and handle_drain_completion() sleeps
> in TASK_UNINTERRUPTIBLE for the full 60-second DRAIN_QP_TMO per queue (120
> seconds total) even when hardware is healthy.

Will fix in v2.

> 
> [ ... ]
> 
>> @@ -4228,6 +4285,7 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq *hr_cq,
>>  	u16 wqe_idx;
>>  	int ret;
>>  
>> +retry:
>>  	cqe = get_sw_cqe_v2(hr_cq, hr_cq->cons_index);
>>  	if (!cqe)
>>  		return -EAGAIN;
>> @@ -4247,6 +4305,9 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq *hr_cq,
>>  
>>  	is_send = !hr_reg_read(cqe, CQE_S_R);
>>  	if (is_send) {
>> +		if (unlikely(qp->sq.is_drained))
>> +			goto retry;
>> +
>>  		wq = &qp->sq;
> 
> [Severity: Medium]
> Can this retry loop hold hr_cq->lock with IRQs disabled for an unbounded
> number of CQEs?
> 
> hns_roce_v2_poll_cq() relies on num_entries (such as IB_POLL_BATCH, 16) to
> bound work per call, but jumping back to retry neither accounts for skipped
> CQEs nor drops hr_cq->lock.  On a deep or shared CQ (such as 4096 entries
> from ib_cq_pool_get()), a burst of late hardware CQEs for a drained QP will
> spin inside hns_roce_v2_poll_one() with IRQs disabled, starving healthy QPs
> sharing the CQ and risking softlockups.

I don't think this process can take this much time to trigger
a softlockup as it is bounded by the CQ depth. And same as above,
this path isn't reached often, I prefer to keep it simple.

Junxian

> 
