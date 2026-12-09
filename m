Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808194;
	b=Q35domrxUqrIwaZQEYtri8bq3jb8METX+3uJHvO3HlXaq4GJSdo+N+ta7yr9C/5cB2hL
	 4hfe+SV2MZA/tkT9l7sSt/IZFtY6bwCpRq/9uHslRl4ILoFHGXh0mHOy2QmLPsS0trj/S
	 l6WUY912ikgGaszSa35SSTaM6UJE0QHAM16fm6rnjRvfskYxy+FEw46lUkYaHcW2JvO//
	 vkNHT+reOS4MMqDEHSGi/3eablQDCjci/dKOgoKyUKxC5z+iWysxXwxV3v1bQChIH+Mu7
	 06TRJX0UTmVUihWrJGHLAF6YNxnKdN/bx7ibUcZG3B39/Ftj3dnfw6BxJ2Ylik//GxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+ARZUq3n9bErffD15ebEO68K+/FQa7IZ3qP31NUTgL8=;
	b=vMb7CBj0ibRy+yjkL13TwVKfotp4/O8GEcOWKj3tuiXIHUm9UFKNMQgtgEz1XrZIeIWo
	 4JqXCqp7mFd9kwHr6nAsyLqbdwo2WA/I6N2USZTznwEcPL+pc3HmsfZbjHSUb1mDJCkWB
	 MqJrlvFMqHxDpwQ9qPFnYnfWEktMfq54U4fvrFqKm6SyJym3qwXbp1nhxDQn0QGkUCl5x
	 ZwQYDeTogrVO3uSSTA6jkR40rLWDr82Ts0mBlM5D+fXK2KLfsoiy03gSBpgirNx5w3nEg
	 aa6BfjO+8dFYMExKFrssIydHQZ7loi2c9M8CVTBFN5m1+HIfLK4fCKgY2uQLnXo+Drg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NJ4lIUDk;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8E4606A31D;
	Wed,  9 Dec 2026 09:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NJ4lIUDk
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980Cmf3334453;
	Wed, 9 Dec 2026 09:23:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+ARZUq
	3n9bErffD15ebEO68K+/FQa7IZ3qP31NUTgL8=; b=NJ4lIUDkxrBWev8sDyEsMD
	w41ovF5hQ4qE3IkkD3DTAuR8vrF8mTm6uKoEWEG+04PqjN5+HAgWIH5EC0Fhaxmn
	pVUfAK3y3nlmwNKW8GorejhjeqzPLzrqmXBONQRY3t+HCXtLO1Z0wocPWWjpecRj
	7eL9CR2h68g4SePuhEUE7K7EUWP3NQscd3KYThrvbQtjbdmZysonI4b+8+Hjm9ow
	OJnGbMjKegfjcj9hxTWcSg5esbIhG3STrSaN3b90t+i8+wZQqHax5OlYsp6lXZ0y
	VBoazvTHcL46Z7Sc0twtHQ+SndfP9SS4vxjJA/hgakI17N9hp69sRnQ60rBmPaTQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43awk5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:23:13 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Ysu42619338;
	Wed, 9 Dec 2026 09:23:12 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee284npf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:23:12 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99NBWU46530834
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:23:12 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DF3DE5804E;
	Wed,  9 Dec 2026 09:23:11 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CEEF65803F;
	Wed,  9 Dec 2026 09:23:10 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:23:10 +0000 (GMT)
Message-ID: <723b86b6-59c1-4cf6-a40e-5594e9b946a8@linux.ibm.com>
Date: Wed, 9 Dec 2026 14:53:09 +0530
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
Subject: Re: [PATCH rdma-next] RDMA/rxe: serialize the request queue peek in
 get_req()
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261209083010.315263-1-mjambigi@linux.ibm.com>
 <sashiko-outbox-258321@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <sashiko-outbox-258321@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX8g4rn/1z3inx
 vN/d6D6dM4tij8++ndp5NOFI051UbiJz9jnqySllc6VLskSKLciiOefeFwwYm6Pu+Q5qKA8rk4Z
 XxuE6k7gKlXgS+AYYIdNtVuKCLBQ+rSTz6tDS0F/0xWevCzlU7sTi2duB3M4YYTaONtm6rODPcM
 KlyzSE8CRNqb9j+Mh26QdFiOAGleJaQvSZtEKVL89WPn1nfxIuQphD0P9rEvtDWGuu3vR/vtoA2
 uiCTUlr9aHLrB/uPE8PsDu+6W9Uzf0QWeFSyxnf8G19b1f6KzQz8mf0ZRf2C5lydvDtmEtgk/Sn
 qTAQN2GrY2lE4ZLf12Ar50ob+2g1uNsKJxaczFpAfIzqDwbVav0BXk9SpJdYIwyNNTym4EAqolv
 HyMipfB0dqhE5A5+p8A2Yfi5ma/xoVW2VYRkyNw0cqnzP8t7fAUA/MGxjeZkTzu3Qrgmi+scWCm
 QIJ3TWfcyPHWfOWe+mQ==
X-Proofpoint-GUID: ob45DI_wU7SsK5qcrgEB9tAzUycKGC9V
X-Proofpoint-ORIG-GUID: ob45DI_wU7SsK5qcrgEB9tAzUycKGC9V
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b191e01 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=edf1wS77AAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=hSkVLCK3AAAA:8 a=RmliCdtbJHgG4amcxqMA:9
 a=QEXdDO2ut3YA:10 a=DcSpbTIhAlouE1Uv7lRv:22 a=cQPPKAXgyycSBL8etih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX/kyPx7hWPFdd
 l7CBjOpbYfpvDyL9alZp9+/qA63clM/Mjl6g+6Iz1rNgc/1rhb15p8L/sHo6fsIXJb94D2kFFRv
 c5kg2Q6Lukgxn8e4isACWlA8OG8CsAc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032



On 09/12/26 2:32 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] RDMA/rxe: get_req() adds repeated req_pkts.lock irqsave
>   acquisitions
> - [Low] RDMA/rxe: mismatched syzbot extids in Reported-by and Closes
>   trailers
> --
> 
> commit fb34cfedb6da7220816fd0757a133c43242841b2
> Author: Mahanta Jambigi <mjambigi@linux.ibm.com>
> 
>> RDMA/rxe: serialize the request queue peek in get_req()
>>
>> rxe_resp_queue_pkt() links request packets with skb_queue_tail() under
>> qp->req_pkts.lock, while get_req() peeks the same queue with skb_peek()
>> without the lock. syzbot reported a KCSAN data race on qp->req_pkts.next
>> between the producer and the consumer:
>>
>>     KCSAN: data-race in rxe_receiver / skb_queue_tail
>>
>>     write: skb_queue_tail <- rxe_resp_queue_pkt <- rxe_rcv
>>     read:  skb_peek <- get_req <- rxe_receiver
>>
>> Take qp->req_pkts.lock around the peek. The lock serializes the access
>> and also publishes the skb and its rxe_pkt_info, which are initialized
>> before the packet is queued.
>>
>> The queue lock is the one skb_queue_tail() and skb_dequeue() already
>> take, so get_req() adds one lock/unlock per request on the receive path.
>> A lockless load of qp->req_pkts.next would still race with the locked
>> insert and would need producer-side release publication.
>>
>> I reproduced it with a KCSAN kernel on rdma/for-next (based on v7.4-rc2)
>> and rxe SEND traffic: the unfixed kernel reports the race across roughly
>> 2.9M messages, while the fixed kernel reports none and unrelated KCSAN
>> reports still fire.
>>
>> Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
>> Closes: https://syzkaller.appspot.com/bug?extid=6399057c18cbdc3e3605
>> Fixes: 8700e3e7c485 ("Soft RoCE driver")
>> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> 
> [Severity: Low]
> Do the Reported-by and Closes trailers refer to two different syzbot
> reports?  Reported-by has extid 96410bbea3c2f06f292f, while Closes has
> 6399057c18cbdc3e3605, which could close an unrelated bug or leave the
> intended one open when this patch is merged.

The two hashes are different identifiers for the same report. The
syzbot page for extid 6399057c18cbdc3e3605 gives exactly
Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com;
the Reported-by hash is not the extid. No trailer needs to change.

> 
>> diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
>> index 1b7f317372259..3b312a9b15639 100644
>> --- a/drivers/infiniband/sw/rxe/rxe_resp.c
>> +++ b/drivers/infiniband/sw/rxe/rxe_resp.c
>> @@ -58,8 +58,11 @@ static inline enum resp_states get_req(struct rxe_qp *qp,
>>  				       struct rxe_pkt_info **pkt_p)
>>  {
>>  	struct sk_buff *skb;
>> +	unsigned long flags;
>>  
>> +	spin_lock_irqsave(&qp->req_pkts.lock, flags);
>>  	skb = skb_peek(&qp->req_pkts);
>> +	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
>>  	if (!skb)
>>  		return RESPST_EXIT;
>>  
> 
> [Severity: Medium]
> Does locking qp->req_pkts.lock in get_req() add more than one
> lock/unlock per request on the receive path?
> 
> For multi-packet RDMA reads, read_reply() sends one MTU chunk and
> returns RESPST_DONE while leaving the request skb queued.  do_task()
> then loops back into rxe_receiver() -> get_req(), taking
> qp->req_pkts.lock with IRQs disabled on every chunk.
> 
> Even for single-packet requests, cleanup() still acquires the same lock
> in skb_dequeue(), and do_task() runs a trailing get_req() to see the
> empty queue.  Each extra acquisition contends with RX softirq enqueues
> in rxe_resp_queue_pkt().
> 
> Dequeuing the skb once in get_req() via skb_dequeue() (as
> rxe_completer() does in COMPST_GET_ACK) and caching it in qp->resp
> until cleanup() or drain_req_pkts() would fix the race with a single
> lock acquisition per request.

On the lock frequency: correct, get_req() is called once per MTU chunk
for a multi-packet read (read_reply() returns RESPST_DONE with the skb
still queued), and there is also cleanup()'s skb_dequeue() and the
trailing empty get_req(). The commit message's "one lock/unlock per
request" should have said "per get_req() call".

I kept the lock as the minimal fix: it is the queue's own leaf
spinlock, already taken by skb_queue_tail()/skb_dequeue(), and the
critical section is a single skb_peek(). Dequeuing once and caching
the skb in qp->resp would reduce the acquisitions but changes skb
ownership and the cleanup/drain/replay paths, so it belongs in a
separate change rather than this race fix.
