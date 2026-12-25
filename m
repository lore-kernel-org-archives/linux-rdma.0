Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175955;
	b=z3bVa59Dnk4q2S9pbaDTjA45960NgADdLZOlb9+uQdRoDwmfOTgmMTQI6Tcx2wnypFKg
	 XS8d7oam9Ki51JEep+RZyO/lBUL0TIhwNLXOAx6RPJ+4z9CyyFdWdtudzDnVs0tkCrB+6
	 j9i+ETVOh12Cz5r/0Kru0TESho1X0zN0Cl7K5tO8T5fVEsWItCI97IbRWqwaIsc/hsT5X
	 Ks4Yq7nMc/eKZ9shC+ptVFmx+SPwQUXNiQDJEh2qoYVHEAPrnVL88xwVTqmqttP/WGWdV
	 ll+W/lZafzopDt6yLt+NK69EHlhiZ4IXdqdKMycmhaaAeUD1oobLDVEIqnkQaRAT/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175955;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nXf4/qCSLkmsUmkG/Mx/SQ5hKKSHVMtx0WRKpoCiIWM=;
	b=IkD3PaXVGRqSWIzHA4Ksx60QiDEuJOqpw7jhe65EIPhaFHmjmgA0cvRerbTJcGngVD9d
	 NTo+EqO0Uws4g8T1vS9ooet3SbhKheS2EURnwlWlt1e+303L/a4+1Nt5Z6N3ul7Nuz5ud
	 vaMmB78yEFVpwG8yh3OY4fDfGDhFsjDKvz9qrUDliWfH3qq8ELj7I1IwRI1p3bhqAUXq5
	 bES0ul+4sghoXbgQgbHIYe+zbudf7IbVD0l39UhDU0mexYL0n1SPk44ikDPLDWmyjvnvT
	 NMHL3Im1PJPVZQov6P5tINMIHucrAJwPg6xVxGUMrGFMfO4/YIxYedUnGqmEvY1eiSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p+WWapQs;
	arc=none smtp.remote-ip=95.215.58.5
Received: from out-5.mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4832C606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 05:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4832C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p+WWapQs
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8criY+1Whh7UbJQSqAMgktyxtnB4ivDJYC51Z8nigJY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798175952; v=1; x=1798780752;
 b=p+WWapQsqD3znKhZ9kQ/tKLsiOPdWqmjDvIiV7YQmAIcZ5bE/tjlY8JL/4o6ID0dXuAYR5cs
 N7pin2nfWEBn5s1/5uKjQMJZIXWM8MhTxXsBoIHpwThW+SmghLTZfGd9FKp+oUKZfa6KHtyycF8
 mNWcvDE9n79QPtyV5ZnKgWP4=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fed18638f2de234b;
	Fri, 25 Dec 2026 05:19:12 +0000
X-Mizu-Trace-ID: fed18638f2de234b
X-Migadu-Flow: FLOW_OUT
Message-ID: <36e18e84-4226-44d3-a434-c6175f744414@linux.dev>
Date: Thu, 24 Dec 2026 21:19:05 -0800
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
Subject: Re: [PATCH v2 0/3] RDMA/rxe: Fix send-queue completion error statuses
To: Vangelis Tasoulas <vangelis@tasoulas.net>,
 Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>,
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
 <8c168c27-93c9-4e2d-91d1-51a693cb1d3c@tasoulas.net>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <8c168c27-93c9-4e2d-91d1-51a693cb1d3c@tasoulas.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/24 11:59, Vangelis Tasoulas 写道:
> Hi all,
> 
> Sashiko has reviewed v2 (patch 2 is clean; the patch 1 and patch 3 
> reviews are on the thread), but before I push a v3 series I would 
> appreciate a human view on patch 1 before I send the next version:

 From my perspective, the issues identified by Sashiko should be 
addressed before merging. Otherwise, if these issues remain unresolved 
and the commits are merged into the mainline, other AI tools may 
identify the same problems and submit fixes again, resulting in 
duplicated effort and wasted time.

I will continue to keep an eye on this patchset.
Thanks a lot.
Yanjun Zhu

> 
> For the Medium item raised by Sashiko, my interpretation of the spec 
> makes it a false positive - I responded to this item in the v1 thread 
> here: https://lore.kernel.org/linux-rdma/cc4c5f9e-5b68-49be-986e- 
> a122c838ab1b@tasoulas.net/.
> 
> For the second item (low severity) Sashiko suggests reading wqe->status 
> with READ_ONCE() in flush_send_queue(), for KCSAN pairing with the 
> WRITE_ONCE() in rxe_req_writeback_wqe(). For correctness the 
> smp_load_acquire() on state already orders visibility, and the status is 
> read once into a local used by both the check and the assignment. 
> However, READ_ONCE() appears exactly once in the whole rxe driver 
> (rxe_req.c sge_offset = READ_ONCE..., and this occurrence was introduced 
> as yet another sashiko-bot review here: https://lore.kernel.org/ 
> all/20260930184103.32EF51F00898@smtp.kernel.org/), so adding it here 
> would be a "style break" rather than following local practice.
> 
> Is READ_ONCE() expected here, or is the single fetch after the acquire 
> acceptable? I will take whichever the maintainers prefer in v3.
> 
> For patch 3, I consider removing it from v3, and follow up on this as an 
> independent patch after patch 1 and patch 2 in this series lands.
> 
> Last generic question: is there any way to push the patches for Sashiko 
> reviewing and addressing feedback before making global noise?
> 
> Thanks,
> Vangelis
> 
> 
> On 12/24/26 20:03, Vangelis Tasoulas via B4 Relay wrote:
>> This series fixes three send-queue completion behaviors in rdma_rxe to
>> match the IBTA spec 11.6.2 and Table 83.
>>
>> The flush fix is a prerequisite for the two status fixes: the send-queue
>> flush completed every drained WQE with IB_WC_WR_FLUSH_ERR, including the
>> WQE the error occurred in, overwriting the status rxe_requester() had
>> assigned it. It now keeps that WQE's own status and flushes all other
>> uncompleted WQEs.
>>
>> With that in place: return -EFAULT for an invalid MR lookup in
>> copy_data(), so the request path completes the work request with a
>> Local Protection Error (IB_WC_LOC_PROT_ERR) instead of a
>> Local QP Operation Error (IB_WC_LOC_QP_OP_ERR); and complete a SEND whose
>> data segments sum past the port's maximum message size with a
>> Local Length Error (IB_WC_LOC_LEN_ERR), which rxe_requester() previously
>> did not detect.
>>
>> To: Zhu Yanjun <zyjzyj2000@gmail.com>
>> To: Jason Gunthorpe <jgg@ziepe.ca>
>> To: Leon Romanovsky <leon@kernel.org>
>> To: Bob Pearson <rpearsonhpe@gmail.com>
>> Cc: linux-rdma@vger.kernel.org
>> Cc: Vangelis Tasoulas <vangelis@meta.com>
>> Cc: Wei Lin Guay <wguay@meta.com>
>> Cc: Dag Moxnes <dagmoxnes@meta.com>
>> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
>>
>> Changes in v2:
>> - Addressed Sashiko review comments from v1
>>    https://lore.kernel.org/linux-rdma/20261219190033.1659786-1- 
>> vangelis@tasoulas.net/
>> - Patch 1: keep only the first errored WQE's status by adding a
>>    seen_error latch - only the first errored WQE keeps its status;
>>    read state with smp_load_acquire(), read status once; Fix the comment.
>>    Add 'Fixes: 98e891b5e4d9' in the commit message.
>> - Patch 2: add 'Fixes: c1a411268a4b' in the commit message.
>> - Patch 3: move the length check after the fence check; gate the
>>    error check on RC/UC only as required by the IBTA spec; recompute
>>    the SGE sum in 64 bits and reject dma.resid past the sum.
>>
>> ---
>> Vangelis Tasoulas (3):
>>        RDMA/rxe: Respect WC statuses when flushing SEND WQEs
>>        RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
>>        RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR
>>
>>   drivers/infiniband/sw/rxe/rxe_comp.c | 37 ++++++++++++++++++++++++++ 
>> +++++-----
>>   drivers/infiniband/sw/rxe/rxe_mr.c   |  9 +++++++--
>>   drivers/infiniband/sw/rxe/rxe_req.c  | 31 ++++++++++++++++++++++++++ 
>> ++++
>>   3 files changed, 70 insertions(+), 7 deletions(-)
>> ---
>> base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
>> change-id: 20261224-b4-rxe-send-queue-errors-cf87bdd8be7f
>>
>> Best regards,
>> -- 
>> Vangelis Tasoulas <vangelis@tasoulas.net>
> 

