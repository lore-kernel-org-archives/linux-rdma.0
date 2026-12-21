Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834268;
	b=eszLalqwlqcOu0agb6ZlQjuYncffBj/81/HSUiYk9HWgaRc0hGU6CHDqNCu+l6ZwuvsT
	 r55a7Ln9kLFlIIsYfMcILcDN2/UMgySzsQw8FaXnJkA+nSU+NoPylHKQ6z1S7WR5Vzlav
	 y2yu4rCtLEE7Dl4QSqSElqQhg++WNjvxNRoRn3UyG5t5UQtRfzIlATEhF13ZOMTLIoCBJ
	 PgATBJLMpoTjahGZVWC0N+0ltKxXFwGm61MpaGnYg5JRDCZwQOaO4oVh4fBp+4tuPP5UW
	 hbHJD2n7I4a7QlrBdcCXfItGu3+KjsI07IxiI1fSuFydJiL+MjG2nmoSqWu/F/ZYAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A5j7N2mJt0W/CAnLFc6zniPlPAJtldXO6fGxBd3NSs8=;
	b=s80qTefFeOY+lUOSZf1W94LoCBZnI1O/gFsQYKFuGnLyc6opjxEm+S+BCOQQkip8Ll0p
	 wi1MdoQKrhoJqy4N6wNspqmWSR7+csE/mAgvmMeZZHgHhNJ8HtJ3061n7f2YziznM8+2D
	 j14gyFMXgObkrCgr5fiBty0466FE4yLt1w5mk8kOPhmLq6OnPcT1Bf25FpoHUWR2Ckl3A
	 15cYPlinmTjkkuwAQUElItCGbneMW7H1H9GWK+hP1xMQjQkYo/7/BxZotXOOvOGFoMIps
	 bTXIFLzCgrp3WQu8YXBM54ir023+4BZbYSZf7H4WQCo2MB1awYpEWFKLeO8HPyybjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Vd9TDb8t;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A83D606A31A;
	Mon, 21 Dec 2026 06:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A83D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Vd9TDb8t
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50TCe581106;
	Mon, 21 Dec 2026 06:24:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=A5j7N2
	mJt0W/CAnLFc6zniPlPAJtldXO6fGxBd3NSs8=; b=Vd9TDb8tYse4eryA2VTaTa
	np1GEY4LRtB5pelr7hYZNA6WfGztXdMA8nTrzsg2tHTvfVtxGJjDc/1rHCShtQBi
	RfmXHM1CBjqsx1Ui4uDEfyWvsYtKu8y9Ho5OgjOZWDiId2R8nSAbZwC1AqtiAXbr
	WNGJNjuHN5JV8+5vjJLWoi9T7B3twigqjGmWJPRaW2tjTMm2cZ97TMzESRo7wW32
	iMUoJxdgQv9s3WhGWX6LKhZNmYWiAgX+YtRb96g8734BkhFV15qn6bvM0E4vlzoq
	p5y8EKJAe4KXnZXuUpWkxJpevOn1eU2zeFIuJ7Ybnph62qGtP7Cq01RbOSqftnEg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uemjqj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:24:25 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aYuX4012600;
	Mon, 21 Dec 2026 06:24:24 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgum6a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:24:24 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL6ONcs5046810
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 06:24:24 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A2AAE5805D;
	Mon, 21 Dec 2026 06:24:23 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D32C58043;
	Mon, 21 Dec 2026 06:24:22 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 06:24:21 +0000 (GMT)
Message-ID: <d09f91a7-64f6-438d-9003-ea4399924fb6@linux.ibm.com>
Date: Mon, 21 Dec 2026 11:54:20 +0530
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
Subject: Re: [PATCH rdma-rc] RDMA/counter: fix a double unbind of a QP counter
To: Leon Romanovsky <leon@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261216063236.83899-2-mjambigi@linux.ibm.com>
 <sashiko-outbox-272332@kernel.org>
 <a968577c-3e50-4248-b7e1-d46aa0709486@linux.ibm.com>
 <20261217143745.GA32164@unreal>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261217143745.GA32164@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX0AXgB6NW3W3c
 4M6PIXk6erv96x2TbIGjTI3BRDZU76P+Vn9sQmaF7RZxMYogGP0EDWJMoeX3b+mO0/aPBIxBK6q
 ta2CtCZK6rBwRbyzjGRt6GfX3P1HQ+Q0OQRsviLaO3LPosnqcgH4VZyPcybwrrAEvi84hjig+pv
 gPuvp4CWmTDKmmSArMFFSmF8C7i31nxHYx5EgtZ4FVvLiR59O/g+sWSEZc9KRqwCer8jHzChP15
 TgyB1+8CW91u1E4XIovOWZz0Lwh+5E/TMI8+xWxEDGLnASm+lbIqbB20s2kG55QzZLJmAnB3OIv
 uNBsL2wtqq1XKXv9QfliY30H6lnz2tWEhWsRUaR9YrpfG1aaCM4DzaSfSKMfeFD5/hBeSeNf1J+
 X8A1F81LsanLF2OMPiLqAYfuJVbxME5ZBpLl5HrLYLr7Vxm55QOT8Mcp+aqo/dBrH7y6hMQRpcp
 5ZvVQ89TGveFaPrXpiQ==
X-Proofpoint-ORIG-GUID: -KsKbiKF4ydh-3YZ3WpOg2hrK-lGBQFH
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b28c619 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=6nXZiQt4MeirdwYIiIEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX8I375fhRTJFS
 1tDf5kAyZBeqRrqhNZ4N9o6odE64kF1SOVGJ0c0xOcweGw4systPQesiq12ZYfZSbL/h79dt1SQ
 HCmPBtWQYRrgpYO//w5vpOs/sfJBb4w=
X-Proofpoint-GUID: -KsKbiKF4ydh-3YZ3WpOg2hrK-lGBQFH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016



On 17/12/26 8:07 pm, Leon Romanovsky wrote:
> On Wed, Dec 16, 2026 at 01:06:45PM +0530, Mahanta Jambigi wrote:
>>
>>
>> On 16/12/26 12:16 pm, sashiko-bot@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue to consider:
>>> - [Low] RDMA/counter: KCSAN data races on qp->counter and
>>>   port_counter->mode.mode
>>> --
>>>
>>> commit 24705141e1face98dc1e3a9e06ffab6558944882
>>> Author: Mahanta Jambigi <mjambigi@linux.ibm.com>
>>>
>>> RDMA/counter: fix a double unbind of a QP counter
>>>
>>> This patch looks up the counter by id in rdma_counter_unbind_qpn() and
>>> revalidates qp->counter under counter->lock in __rdma_counter_unbind_qp()
>>> before running the driver unbind and dropping the binding reference.
>>>
>>>> diff --git a/drivers/infiniband/core/counters.c b/drivers/infiniband/core/counters.c
>>>> index a2c85840c501a..0d148e11190f4 100644
>>>> --- a/drivers/infiniband/core/counters.c
>>>> +++ b/drivers/infiniband/core/counters.c
>>>
>>> [ ... ]
>>>
>>>> @@ -616,15 +628,25 @@ int rdma_counter_unbind_qpn(struct ib_device *dev, u32 port,
>>>>  		goto out;
>>>>  	}
>>>>  
>>>> +	counter = rdma_get_counter_by_id(dev, counter_id);
>>>> +	if (!counter) {
>>>> +		ret = -EINVAL;
>>>> +		goto out;
>>>> +	}
>>>> +
>>>>  	port_counter = &dev->port_data[port].port_counter;
>>>> -	if (!qp->counter || qp->counter->id != counter_id ||
>>>> +	if (qp->counter != counter ||
>>>>  	    port_counter->mode.mode != RDMA_COUNTER_MODE_MANUAL) {
>>>>  		ret = -EINVAL;
>>>> -		goto out;
>>>> +		goto out_counter;
>>>>  	}
>>>
>>> [Severity: Low]
>>> Does this unlocked read of qp->counter trigger a KCSAN data race when two
>>> STAT_DEL requests run concurrently? While one request checks qp->counter
>>> here without counter->lock, the other can be clearing qp->counter with a
>>> plain store in the driver's counter_unbind_qp() callback.
>>>
>>> The new qp->counter != counter check in __rdma_counter_unbind_qp() also
>>> races with a concurrent bind to a different counter under that second
>>> counter's lock, and port_counter->mode.mode is read here without
>>> port_counter->lock while paths like rdma_counter_set_auto_mode() update it.
>>>
>>> Using READ_ONCE()/WRITE_ONCE() for qp->counter (and reading
>>> port_counter->mode.mode under port_counter->lock or with READ_ONCE())
>>> would avoid these data races.
>>
>> Subject: Re: [PATCH rdma-rc] RDMA/counter: fix a double unbind of a QP
>> counter
>>
>> Hi,
>>
>> Thanks for the review. These are hint reads, not the authoritative check
>> for the unbind.
>>
>> The same-counter case is serialized by `counter->lock`:
>> `__rdma_counter_unbind_qp()` revalidates `qp->counter == counter` under
>> that lock, and the driver re-reads `qp->counter` under its own lock
>> (`mqp->mutex` in mlx5). A stale value observed before the lock either
>> returns `-EINVAL` or makes the driver call re-check the pointer, so the
>> race cannot corrupt the refcount.
>>
>> The remaining case — a concurrent bind to a different counter writing
>> `qp->counter` under that counter's lock — is the separate bind-vs-unbind
>> gap. This patch only serializes unbind-vs-unbind for the same counter
>> and does not claim to close that one.
>>
>> `port_counter->mode.mode` is a policy check: a concurrent mode change
>> only decides whether this manual-mode request is accepted, and it was
>> read unlocked before this patch as well.
>>
>> All three accesses predate the change: the old code read `qp->counter`
>> twice and `mode.mode` unlocked in `rdma_counter_unbind_qpn()`, and
>> `__rdma_counter_unbind_qp()` read `qp->counter` before taking the lock.
>> The patch passes the counter in and moves the recheck under
>> `counter->lock`; it does not add a new race class.
>>
>> `READ_ONCE()`/`WRITE_ONCE()` would be reasonable hygiene, but the stores
>> are in mlx5 and ionic, so it would spread this stable fix across
>> drivers. I can send a separate cleanup adding the annotations (or
>> `data_race()` for the hint reads) if wanted.
> 
> I’d prefer a correct solution backed by an actual stack trace in the
> commit message.
> 
> Let’s drop this patch for now.

Hi Leon,

Dropping it for now.

The reproducer does hit it — two STAT_DELs racing a delayed mlx5 unbind:

  refcount_t: underflow; use-after-free.
  kernel BUG at lib/refcount.c:37!
  ...
   rdma_counter_unbind_qp+0xc6/0xe0 [ib_core]
   rdma_counter_unbind_qpn+0x13a/0x170 [ib_core]

I will rework it around that trace and put the full splat in the commit
message. If the fix approach itself is what you are not happy with
(re-validate the binding under counter->lock, only the winner drops the
reference), tell me what you would prefer and I will redo it that way.

Thanks,
Mahanta
