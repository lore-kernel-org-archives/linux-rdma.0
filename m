Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406610;
	b=hkmOae3FNFrP6N1iumKTIknMAxgDNEx3oJLRSRTlWE7Q68rhZ4uKEdPACsR3/1Voyrga
	 3xasBz1t4srhMJTcQemAlKt3Y5/X1JYmKqvkKWpvqOGfreyApKBXiwjFpKSRUpEgImFJg
	 6N3cXqV5u+To4KOAPdcCtsEBIiohxyeJ3BQMS/hBzwngXYFQbNz5LOmzsgBakezjDABs3
	 DaynAAPaQw+X7avIRhES1MzeUv5rJsWXArFRiUSwgTX+uyiv6m0u9y0107Rv2eeKAc5iC
	 9aoQwsY6RfI8SquZTjGyjC9rOaEwR4ckezEpPVI5gZfAGv1IXw+2DKLyd+ukliBdW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HDJJCMDPsK/Vdhlppo99iV1Qdhn/W3X3sPmdGVm8D8Y=;
	b=fwgN+XzCvIZNdaxE0rJNcX93mc2kA5ERrugGNopVeYm6C6ENRFB9Kbc7536FkFFlbW7b
	 gwnSzvh616VDlKE/YXmmBnMqofSBTlIKvctFgE0HMYNesqqE5APaXChj2d7xU3+QyVaZ1
	 voKw5yXhuYohnyDS4sSMJ59UsZrIkttaovZf81tUqcV4T3BMxClWwmtbC6+u/jkeX2E3b
	 shrDq0tMSjSjyZJ9QSfod7qOM+6HSD3NTfd1Rpn1R0qzrK9IIOo8z7FyEjQhMmclCFsX2
	 fCnsfYoh+ORdXGb85yMYlSujzhy4dslR3IjoXyBOBwPAwpXD/HPsDP4T5myfMyebW/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WYbmOcIO;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6E3606A31D;
	Wed, 16 Dec 2026 07:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WYbmOcIO
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG208kp2334988;
	Wed, 16 Dec 2026 07:36:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HDJJCM
	DPsK/Vdhlppo99iV1Qdhn/W3X3sPmdGVm8D8Y=; b=WYbmOcIOoCP0h46saGkGSd
	g7Z/bVuwjZPhMGUl+528suyfc9A9FnY1tEXKENRBnUiT6g2Y0tHMjUf+WXG6GtOH
	cneNwicKD2uaBupyH8OWKkcBE+m/JAp+IAIR0plsil1wcDpuxAzF53e53WunbZzM
	ijdi3ChYaXh7QwTrsEQ69U1XfGtnWbe4cz+RIb36UTTlwfKH3NhqA7yVsdwJLm7D
	tXcwVdvi3v9xIX5cfflCZIh7y7fYtE1c+PRwHJHwoBvXrJnwkKQLCL/onPaFh1K0
	yXayvdCnUKdS8nhiiHBxhg3z3HgLVqxqEhNKtwQV+Bbr3EprPTkghUEnn4bbWe8w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwcmw5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:36:49 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG70Fiw2985633;
	Wed, 16 Dec 2026 07:36:48 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvf83qm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:36:48 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG7amtY30343788
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:36:48 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 07E0758059;
	Wed, 16 Dec 2026 07:36:48 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0032958043;
	Wed, 16 Dec 2026 07:36:46 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 07:36:46 +0000 (GMT)
Message-ID: <a968577c-3e50-4248-b7e1-d46aa0709486@linux.ibm.com>
Date: Wed, 16 Dec 2026 13:06:45 +0530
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
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
References: <20261216063236.83899-2-mjambigi@linux.ibm.com>
 <sashiko-outbox-272332@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <sashiko-outbox-272332@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b223f91 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=Uq-9NXYrBX_Ik1H2m7QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: J_JVL6cG_OVM0n4GFVUSh3ptih2HnjOa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX7fxDlzOmpJCr
 L2BCodz+N3xku2gt8InXVvmldfB/I0/bds7gEwSketrarDZ31KQJNz0/181+14lw39+oiGM/uVh
 EITsg/d6gJD8bGWgt3dxKrNiLA/vu08=
X-Proofpoint-GUID: J_JVL6cG_OVM0n4GFVUSh3ptih2HnjOa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfXzzaZrtDb56cT
 U22Ijp5hKN/5s0QaDDjuOOAskqhfCW03yCi81oNEW83JI4mLixFJDngAVSKxlkyM05bvWyX99HP
 Un3cxwHBe3yYWOI/ylMtuX5RnPTMMmAb3SJdElksPmkr22iYGB4I/TBr+nsOOQP/uOsxZwycZfg
 DQMPcjJunZD9+iVHTBlJ/TGuZ4S4CCGtX/hsU08J5VmHfBmbSL4toiJPsML6UwSCcqNBeEap157
 wemx5Yv0MtQVoHLiyazL6uZpuhNEc0hkwB8tqI13dcz/jMxa4faUGsfB9N2wr/LcxVxx1UN0s3u
 kcuFqwVyn829mAY8TmQI3QQ9YpgReA9fZksUBrvnhuUUJMEFAepLNK+YkY9+ukO2oK9TCKihPdA
 PBZNLHZQR9d/r8jdJGWR8sBNahGUI5O4UbWfhp5uv6zz+MgckOqer2xH9KVaUSeIufePnAL0z9f
 zIRijGwvVxH0LARC0aA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160029



On 16/12/26 12:16 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] RDMA/counter: KCSAN data races on qp->counter and
>   port_counter->mode.mode
> --
> 
> commit 24705141e1face98dc1e3a9e06ffab6558944882
> Author: Mahanta Jambigi <mjambigi@linux.ibm.com>
> 
> RDMA/counter: fix a double unbind of a QP counter
> 
> This patch looks up the counter by id in rdma_counter_unbind_qpn() and
> revalidates qp->counter under counter->lock in __rdma_counter_unbind_qp()
> before running the driver unbind and dropping the binding reference.
> 
>> diff --git a/drivers/infiniband/core/counters.c b/drivers/infiniband/core/counters.c
>> index a2c85840c501a..0d148e11190f4 100644
>> --- a/drivers/infiniband/core/counters.c
>> +++ b/drivers/infiniband/core/counters.c
> 
> [ ... ]
> 
>> @@ -616,15 +628,25 @@ int rdma_counter_unbind_qpn(struct ib_device *dev, u32 port,
>>  		goto out;
>>  	}
>>  
>> +	counter = rdma_get_counter_by_id(dev, counter_id);
>> +	if (!counter) {
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>>  	port_counter = &dev->port_data[port].port_counter;
>> -	if (!qp->counter || qp->counter->id != counter_id ||
>> +	if (qp->counter != counter ||
>>  	    port_counter->mode.mode != RDMA_COUNTER_MODE_MANUAL) {
>>  		ret = -EINVAL;
>> -		goto out;
>> +		goto out_counter;
>>  	}
> 
> [Severity: Low]
> Does this unlocked read of qp->counter trigger a KCSAN data race when two
> STAT_DEL requests run concurrently? While one request checks qp->counter
> here without counter->lock, the other can be clearing qp->counter with a
> plain store in the driver's counter_unbind_qp() callback.
> 
> The new qp->counter != counter check in __rdma_counter_unbind_qp() also
> races with a concurrent bind to a different counter under that second
> counter's lock, and port_counter->mode.mode is read here without
> port_counter->lock while paths like rdma_counter_set_auto_mode() update it.
> 
> Using READ_ONCE()/WRITE_ONCE() for qp->counter (and reading
> port_counter->mode.mode under port_counter->lock or with READ_ONCE())
> would avoid these data races.

Subject: Re: [PATCH rdma-rc] RDMA/counter: fix a double unbind of a QP
counter

Hi,

Thanks for the review. These are hint reads, not the authoritative check
for the unbind.

The same-counter case is serialized by `counter->lock`:
`__rdma_counter_unbind_qp()` revalidates `qp->counter == counter` under
that lock, and the driver re-reads `qp->counter` under its own lock
(`mqp->mutex` in mlx5). A stale value observed before the lock either
returns `-EINVAL` or makes the driver call re-check the pointer, so the
race cannot corrupt the refcount.

The remaining case — a concurrent bind to a different counter writing
`qp->counter` under that counter's lock — is the separate bind-vs-unbind
gap. This patch only serializes unbind-vs-unbind for the same counter
and does not claim to close that one.

`port_counter->mode.mode` is a policy check: a concurrent mode change
only decides whether this manual-mode request is accepted, and it was
read unlocked before this patch as well.

All three accesses predate the change: the old code read `qp->counter`
twice and `mode.mode` unlocked in `rdma_counter_unbind_qpn()`, and
`__rdma_counter_unbind_qp()` read `qp->counter` before taking the lock.
The patch passes the counter in and moves the recheck under
`counter->lock`; it does not add a new race class.

`READ_ONCE()`/`WRITE_ONCE()` would be reasonable hygiene, but the stores
are in mlx5 and ionic, so it would spread this stable fix across
drivers. I can send a separate cleanup adding the annotations (or
`data_race()` for the hint reads) if wanted.
