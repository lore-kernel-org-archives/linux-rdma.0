Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136202;
	b=Rm0IB8k3K/bwpidwOAFjd5j/wjz6ZO8j2bzYwxeP/drbMH6d79syHq7KftZKi3o9I76p
	 3caD+djywneoO0/VhZc4ysC6i5TnLtcehAVqAhjkny4VelwctgtEMwoR92wFGEMnOPCz9
	 OXfHr1wkz3VNforRJ8StFUIJA6D95nU9rrJqvhlkAK8VtI881fqXhcV+MzR9HTFiFfOcy
	 hjS4NFbXnW8R0Hibv8C9yCy2HACYHToOXXwHvX4ymX+JvpviNmmI2AGuXt2IAj4HSB447
	 Kjp8ydzXI587GED8/m3yoAOuk1flg/nd/JzYnZD0+t3SAREDehr9cyzNg2yR/D6fUfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TLOxQS6fYYZNgFqyQsdrA8Ta0jgKQ4Ovy/CgW7y1I7s=;
	b=O20X0rkUZkAGiobr/rn2HLGHSpxWo7ml+PMpaFnZ5Yjkfexr8VGuC8ckG/e+ZNwLXlIh
	 5u2/zgRs2yINke79Hfs1B2TwztyXnDIv+dMe5ZJQghCouSNQM+h/oqfO26z/1FxxhatRb
	 xHXfUxaDeXbakPrCopxbxpySKYFtDniGqYv2KnfWXdgt7sgp9gOOHOyZwaUv0vFKvjDCl
	 nBsiBz8e1TPa4cFOuXLpbdBTZzHSqfiGlBg+escQW+JMI1qdO/xGle65lMPARDzdg5FQg
	 g3xj2hAZCoM2bYsJLwQoor6lWmrW5cPNGxLv+fU/x9MBaUJ+Yqp4q2RJIPvjARXFL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=d9FJDpDL;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA21606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=d9FJDpDL
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so1905557f8f.0
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 10:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798136200; x=1798741000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TLOxQS6fYYZNgFqyQsdrA8Ta0jgKQ4Ovy/CgW7y1I7s=;
        b=d9FJDpDLXYTSzD/2GWernvrr0L5rwcTxq9ejSHHgdLhIv9wZv3ljrxvNoD8tFrBpOZ
         vjyFnli1lgm8JgVwCVMxPxWZ+oTp9OIpZxwjRmi5IfEETZz+Z8N8rdbpPU6JZWIRepPO
         KQbs30vsYcNAuMImiinCPBhtkiXewXBzGUPQdA9jYjvt9J5mQqDI3SgeN4FFafJvqYCw
         vpQRUPC+182xeI+BWdtxVpfbBlg+XrFOXNiUnGpa/sAKwpIek66cxvrq4AOM2JJZ1Zvx
         bbj55hL4CCBFh7IVhgGa26yIo/0gbGyxZ+YF+/ahct+fbgxIuVluZWScz1+9YiBwP9n4
         MPeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136200; x=1798741000;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLOxQS6fYYZNgFqyQsdrA8Ta0jgKQ4Ovy/CgW7y1I7s=;
        b=daKoaNWmiclUFgvr8SxZwZY9gax+7vLjv3K5tIqPNILTDZG/oQnSBVQ0D7cvyn/oAf
         WzeobKzpWnntbYmv50hMenDV/r8OVp2BFMIH+HR7Quglc+c66Xcz8a0H9/NVnx6Nc1s0
         seZhCzcVIdqjDxrC7VsXBZjP/YfgIZL5EBzXU7tMyuVDFBWEWIFFHnifqLLWaTdlXkax
         NXROKdWh+mX75VB+ineQu9vi8Ok33+UJHZdIY5gDT8+2Rd+uQz/k23MYPydgol1Ctn01
         0VOq73NoojsFu6YvwVRKU4BG5X2vom5/u4p3Ox56sDoWG2/b9N+mR142/tdUlQFeuQzR
         I7Rw==
X-Forwarded-Encrypted: i=1; AL+hErGL+1EPZD62tFRF1ye/osudAaigLlxmI2mWz6liDcTUcfu52WdNKO6MMJZjnG88Z2rMyVid8oqZUyi4@vger.kernel.org
X-Gm-Message-State: AB4q+uHoNjBf/hS3fRefuonJ3DzIpFMJsoII3pRpaRXmLaLSjsbZW7NY
	+A4RFnHeyufaZVGuCI5de9zfEDoPmfqmqVP+4ZhniSrfofaec26HFP/Q51U23qIwEOJ9nDM5pPv
	NcXv5
X-Gm-Gg: AZFdTZfxR4Rci809F6kK/asUMSZrw6AlhIyn6K7ml2vAC5Fgu9tbSZ58HSiw09PjzPT
	IOcqoGAyykHqWwXbK7z8tdqq099gzdzAI+p6jv/MtLHomZmCwiv58/ihkYg7MRWALXiw+aII5xf
	Az9AKXBvY/FIkZT6stbCxEXAHKxPPFUmMfYh5aZ4Xz8kJIlDJWPdHmmEWa+1/c7g/P2riM9RwTE
	+YSDl8DV06K8grADFgQg6bVCIUxH9taE/09hHf4n6+b/kdzZhT7wg5B9YgzXnHTlWGkW/cMIWm9
	MEE6O2zcvuyWzriXMx7p9jI9k1GE5wvdhqJEvcjugBUp/Izpexj+u4XxIm4Wh2ncKaaJviQ/TLk
	YkqZB+erPBjcUSgM+8UjHlBUbNdiU59MzNCVE5u64+btJd3bW03XZGRhAO1ljYMfSCGiK0A9lWy
	APfbHH2vKntVcmyub9W0o72Mn9cwoIwBm/K+QRRU1riVbmTHFoSaH9etYJlzKlXnJSnUKF4gOKL
	rVIFRH0bzfqldgwQLO2uK2/uyuAcWx4gGS+WoRBjY9lmkY412A/C1jB0IU2shFbdTb+4KSnmi2m
	RyF/bWfWVPjyAcLCJ0M75UIzhhz4vjSVik/wRHT5K6Ogn6Uqtk8eHm1Qm8WI1eZcmGkVxiM7RUZ
	UoDjY
X-Received: by 2002:a05:6000:41de:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4effb7a2484mr18731034f8f.3.1798136199098;
        Thu, 24 Dec 2026 10:16:39 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm38693000f8f.57.2026.12.24.10.16.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:16:38 -0800 (PST)
Message-ID: <cc4c5f9e-5b68-49be-986e-a122c838ab1b@tasoulas.net>
Date: Thu, 24 Dec 2026 20:16:37 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] RDMA/rxe: Respect WC statuses when flushing SEND WQEs
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-2-vangelis@tasoulas.net>
 <sashiko-outbox-279779@kernel.org>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <sashiko-outbox-279779@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Addressed with a changelog in v2: 
https://lore.kernel.org/linux-rdma/20261224-b4-rxe-send-queue-errors-v2-1-1f7e227d54ba@tasoulas.net/. 
Clarifications inline.

On 12/19/26 21:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] RDMA/rxe: out-of-order error after WR_FLUSH_ERR in
>    flush_send_queue()

This is a false positive - see below for reasoning

> - [Low] RDMA/rxe: plain double-fetch reads of user SQ ring in
>    flush_send_queue()

addressed in v2

> - [Low] RDMA/rxe: commit message and comment contradict
>    flush_send_queue()

addressed in v2

> - [Low] RDMA/rxe: missing Fixes trailer for commit 98e891b5e4d9
> --

addressed in v2

> 
> commit ed64e4a6264daabb3ed36c6c8fb20e8c286e0e7e
> Author: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
>> RDMA/rxe: Respect WC statuses when flushing SEND WQEs
>>
>> flush_send_wqe() completes every SEND WQE it drains with
>> IB_WC_WR_FLUSH_ERR, including the WQE the error actually occurred
>> in. By the time the flush runs, rxe_requester() has already
>> given that WQE its own status but the flush overwrites it.
>>
>> The IBTA spec requires the work request in which a send-queue error
>> occurred to be completed with that error, and only the requests
>> behind it to flush with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2,
>> Table 83, C10-142). Keep the status of the first WQE in flush order
>> that carries one, and flush the rest.
>>
>> Tested in this patch series: a verbs test that posts
>> a failing SEND WQE (bad LKEY) followed by a second good SEND WQE, now
>> sees the failing WQE complete with the status (IB_WC_LOC_PROT_ERR) the
>> request path gave it rather than IB_WC_WR_FLUSH_ERR, and the QP moves
>> to the error state. The second SEND WQE is flushed with the expected
>> IB_WC_WR_FLUSH_ERR status.
>>
>> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
> [Severity: Low]
> This fixes a regression introduced by commit 98e891b5e4d9 ("RDMA/rxe: Remove
> qp->req.state"), which changed rxe_requester() to transition qp->attr.qp_state
> to IB_QPS_ERR directly on error so rxe_completer() began entering
> flush_send_queue() before get_wqe() could report the error status.  Should
> this include:
> 
>    Fixes: 98e891b5e4d9 ("RDMA/rxe: Remove qp->req.state")
> 
>> diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw/rxe/rxe_comp.c
>> index 2021e7301c8a9..744baa3154393 100644
>> --- a/drivers/infiniband/sw/rxe/rxe_comp.c
>> +++ b/drivers/infiniband/sw/rxe/rxe_comp.c
> 
> [ ... ]
> 
>> @@ -664,7 +665,21 @@ static void flush_send_queue(struct rxe_qp *qp, bool notify)
>>   
>>   	while ((wqe = queue_head(q, q->type))) {
>>   		if (notify) {
>> -			err = flush_send_wqe(qp, wqe);
>> +			enum ib_wc_status status = IB_WC_WR_FLUSH_ERR;
>> +
>> +			/* The wqe the error occurred in keeps the status
>> +			 * the requester wrote it; the wqes behind it flush
>> +			 * with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2, Table 83).
>> +			 * Only the requester sets wqe_state_error, and only
>> +			 * after writing the status, so status is trusted
>> +			 * only when state is wqe_state_error.
>> +			 */
>> +			if (wqe->state == wqe_state_error &&
>> +			    wqe->status != IB_WC_SUCCESS) {
>> +				status = wqe->status;
>> +			}
>> +
>> +			err = flush_send_wqe(qp, wqe, status);
> 
> [Severity: Medium]
> Can flush_send_queue() emit a non-flush error completion after an earlier
> IB_WC_WR_FLUSH_ERR on a pipelined RC QP?

My interpretation from the spec is yes, this is allowed for requester
class B faults that can be associated with particular WQEs: "the 
requester shall complete the current WQE in error, transition the Send 
Queue to the error state and mark any subsequent WQEs posted to the Send 
Queue as flushed" (C9-214), and "In the case of local send queue errors, 
any and all Work Requests on the Send Queue in which the error occurred 
are completed in error" (C10-142).

C9-215 requires that "While the Send Queue is in the error state, it 
must silently discard any acknowledge messages that arrive". So in the 
example Sashiko raised, "WQE 0 is still in flight in wqe_state_pending 
and rxe_requester() hits a local error on WQE 1", WQE 0 cannot complete 
in SUCCESS if the ACK hasn't arrived by the time the QP transitioned to 
the error state; the flush error of 11.6.2 is the one that applies to 
it: "A Work Request was in process or outstanding when the QP 
transitioned into the Error State".

> 
> When WQE 0 is still in flight in wqe_state_pending and rxe_requester() hits a
> local error on WQE 1 (such as a bad LKEY), rxe_requester() marks WQE 1
> wqe_state_error and calls rxe_qp_error(qp) immediately.  In the same
> rxe_sender() call, rxe_completer() sees IB_QPS_ERR and enters
> flush_send_queue(), bypassing get_wqe() and COMPST_ERROR.
> 
> Because flush_send_queue() checks each slot independently from the consumer
> head, WQE 0 completes with IB_WC_WR_FLUSH_ERR followed by WQE 1 completing
> with IB_WC_LOC_PROT_ERR.  That violates the IBTA 11.6.2 completion ordering
> for consumers that treat IB_WC_WR_FLUSH_ERR as terminal.

The status of each WQE is determined per WQE: the errored WQE by the 
error that occurred in it, and every other WQE still uncompleted at the 
QP transition by the flush definition in 11.6.2. 11.6.2 defines 
statuses; it does not order them, and nothing in it makes 
IB_WC_WR_FLUSH_ERR terminal or requires error statuses to precede flush 
statuses.

> 
> [Severity: Low]
> Is there a data race and double-fetch on wqe->state and wqe->status for user
> QPs?
> 
> For user QPs, rxe_init_sq() maps qp->sq.queue->buf read-write into userspace,
> so qp->state_lock does not serialize against userspace writes.  The plain load
> of wqe->state lacks smp_load_acquire(), and reading wqe->status twice lets
> userspace change it to IB_WC_SUCCESS between the check and the assignment.
> 
> Reading wqe->state with smp_load_acquire() and wqe->status once with
> READ_ONCE() into a local variable (or storing the failing status in
> kernel-private QP state) would avoid the double-fetch.
> 
> [Severity: Low]
> Do the commit message and this comment match the implementation?
> 
> The commit message says to keep the status of the first WQE in flush order
> that carries one and flush the rest, but the loop does not track whether an
> error WQE has already been seen.
> 
> The comment also says only the requester sets wqe_state_error so wqe->status
> is trusted, which does not hold when qp->sq.queue->buf is mmap'd writable
> into userspace.
> 

