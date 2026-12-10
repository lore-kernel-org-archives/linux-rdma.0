Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883092;
	b=5WRoyjqGhFoo6JfmqjwaP7AUKBXuuU8BCtHXGD7myUGBIZAjVpO8U8RoAEj6kQIt22cr
	 RGk7+PaZz+6V/alFPvmc1jpLVqI3OEncZjk3IJVNWf7Krjo99zYJX/h2jGk2LBljfiv0I
	 jeu63MZ97bIACGnM5myBA0wGUADInwI2xyknJuMiZzIZTw2ty6koWeD/fbAKZoMZEoMzI
	 BgQTln7ONb7Izuwqa/L6/FYyL5H0NYAwswiDK1vfTIRH5EIOKgab/BQfKrEMO0W09oyDi
	 EELTG0/r4CK6LNghLJe733/wwzCPpYjZraaDuVaWSwAgwtRqN1W9M3Gtu0wZhdinvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZZLPD1RZAcy8G7sIVnDp369xtPeOFq19CftrjY1eABw=;
	b=0/YIoyGk9bIRghy3Mh/lpsL3ztuVoCeIO72EyKNftpsuTx3VIGuHKS8H4vJZIoGzNfj4
	 2hzfOz9Y2yI+Fu4kWn6aFJOXi2sAwtXNEAAfUZ9TJ6TzSGiF8nZr8JaxxIrb2MtxzZ4MA
	 KbfA60lydjxYYM/KJNRl16VvkEmUiFK7U8lB95Un2iz84FPVl87VzDYFAwN1MPk8Y5oU7
	 FtIR7iT14SzWhv0+3g5AKNlK1n9kzfn2XvmBhmh6w6L2S1zKKudQNfheQNF7rCSDN8m/N
	 11YRVJwHbRFuXFUkL1RO5yQrbjVoKcFH9vfYhhT0SFzYq4Sv7oj/VTuMIhFgmWbW9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D9BPxi1r;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E4D606A31A;
	Thu, 10 Dec 2026 06:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=D9BPxi1r
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KtJ073495389;
	Thu, 10 Dec 2026 06:11:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ZZLPD1
	RZAcy8G7sIVnDp369xtPeOFq19CftrjY1eABw=; b=D9BPxi1rawQXwz8EVGjsL7
	dBTiLsjYRWT5FK5m3RbFhkthXTISkhckbQoiUkN/kJN6Cz4wvxi4d1Wn0a3iHi3w
	/tMj2DoDbrNHGuZEH39IJABz2rhZfQZSROoiyoi6FP6ITsfbSyis5MnDYszTbUev
	3ZQ+PZjW+a/+mWewMJlXPBcjJqorg1vKWq9Y9k/4KOwIMn6pHhWzg84/KsynFG7r
	a8XdlVacLl6OVvC5rO0LmCMMKVjcemQhFcO8d8msl+wKl0s14CJLi93lmeXXVT0/
	ylQuFiE/A5sC++leD4nkYDy1+F0NB3vU/TAgis93ydvaticf06feTcD33qUlUWjA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qm95a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:11:25 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA21YOs656036;
	Thu, 10 Dec 2026 06:11:25 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84nwwy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:11:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6BONu45220348
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:11:24 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0A8C558056;
	Thu, 10 Dec 2026 06:11:24 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4C3C95803F;
	Thu, 10 Dec 2026 06:11:22 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:11:21 +0000 (GMT)
Message-ID: <a6e581f8-13ac-4976-9271-cc77d677dac5@linux.ibm.com>
Date: Thu, 10 Dec 2026 11:41:20 +0530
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
Subject: Re: [PATCH rdma-next v2] RDMA/cma: handle a concurrent device removal
 in rdma_resolve_addr()
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-rdma@vger.kernel.org, Leon Romanovsky <leon@kernel.org>,
        linux-kernel@vger.kernel.org,
        syzbot+6699995b421c8ec7d2fe@syzkaller.appspotmail.com
References: <20261209080848.3230692-1-mjambigi@linux.ibm.com>
 <20261209190633.GA1869222@nvidia.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261209190633.GA1869222@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ROa98eA6Jpihxr-qugYjg9if8sqDAdGC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX7GXaeTR4u3qz
 OMt+j7i5QGY5dWIe9ljKurSKUg0P7qFy2JRAnD/uxxuswvkWiSyDuGll7bRA9J65jKfZNgPBRTV
 RzkcZjDfNxjuXQPbdiadh4PCqUAJlxm9ecCgiNDHERgD7YwAINYDJksD2cFzpAdsgpuDi9uEfPe
 hIL6LEyilLv+U941sxvk3urEYGCG0G8G96Sy9SsOp/UBBmA+Gr2KVrFzgG6NUaJdMhaD3KlIB0h
 K5izrFXsFQTPMSASw/AdNqjIyI9ceH77WOhJzkgEVvKgHdMGW11Fr+lRN1SnQDe2aTAG7SEw8bD
 9kV/84xqbGdDmvFuoDvc0YpYT3j4WaEp5j8cnUrQdGxE6B4LYNrTOXoG3Lx3IXKEMTnOBFVhPy9
 WygBUgqmqXrIOl+6JhY8MFLM11c2+y5pqtjZNwKfpHD2ICoq3gHp1hdSJ6d1fuPpe71JF86tzmg
 8uU7EYPeATjCth52sqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX7ltpaJcbAoAE
 Vg10lLfqC/3IBZ6yNSaQg9+e9YzWHNjm6bWpo7VqWQ0COxVYvkIlxB93Z8ReHA5BCqLIjhaCJ7c
 RsiXjsAS6O6BwVU+/EtYLK5cXFWwVJI=
X-Proofpoint-GUID: ROa98eA6Jpihxr-qugYjg9if8sqDAdGC
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a428d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=sQUwP4irhUWqEsauDSQA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100023



On 10/12/26 12:36 am, Jason Gunthorpe wrote:
> On Wed, Dec 09, 2026 at 09:08:48AM +0100, Mahanta Jambigi wrote:
>> resolve_prepare_src() calls cma_bind_addr(), which attaches the ID to
>> the device's id_list when a non-wildcard source address is given. A
>> concurrent device removal can move the state from RDMA_CM_ADDR_BOUND to
>> RDMA_CM_DEVICE_REMOVAL before the second cma_comp_exch() runs, so the
>> WARN_ON() fires and rdma_resolve_addr() returns -EINVAL.
>>
>> The removal path sets RDMA_CM_DEVICE_REMOVAL before it delivers
>> RDMA_CM_EVENT_DEVICE_REMOVAL, and cma_cancel_operation() is a no-op for
>> the captured ADDR_BOUND state. Recognize the removal and return -ENODEV
>> without warning. Keep the warning, now once, for any other state. A
>> concurrent destroy is not handled: it means the ID is being freed and
>> the ULP has raced rdma_destroy_id() against the call.
>>
>> The warning fires in rdma_resolve_addr() through
>> rds_ib_conn_path_connect() when RDS resolves an address while the device
>> is removed; the stack below is from the syzbot report (sample crash
>> 36aad21d50d1):
> 
> Well, that doesn't seem right.
> 
> A ULP sitting on top of a kernel IB device is not allowed to continue
> operating the kernel IB device after it has been told to unplug
> itself. There are various ordering things that should ensure RDS is
> told to unplug before CM is.
> 
> That you get a WARN_ON for doing this wrong thing seems entirely
> correct, no?

Yes, and I withdraw the patch. The WARN is correct.

> 
> Do you have a justification why RDS should be doing this?

No. The ULP must be quiesced before the CM client is removed; there is
no justification for resolving an address after the removal
notification.

> 
>>     resolve_prepare_src [drivers/infiniband/core/cma.c:4120] [inline]
>>     rdma_resolve_addr+0x3f1/0x20e0 [drivers/infiniband/core/cma.c:4146]
>>     rds_ib_conn_path_connect+0x415/0x5d0 [net/rds/ib_cm.c:1044]
>>     rds_connect_worker+0x1b4/0x2d0 [net/rds/threads.c:176]
>>     process_one_work+0xac7/0x1b10 [kernel/workqueue.c:3495]
>>     worker_thread+0x5ef/0xe50 [kernel/workqueue.c:3659]
> 
> It looks like it is missing some work cleanup in its ULP removal
> callback, no?

Yes, that is exactly it. Client removal is LIFO, so rds_ib's remove runs
before cma's. rds_ib_remove_one() -> rds_ib_dev_shutdown() only queues
cp_down_w via rds_conn_path_drop(cp, true); the shutdown worker is what
calls cancel_delayed_work_sync(&cp->cp_conn_w), and the remove callback
does not flush it. The connect worker can therefore still be inside
rdma_resolve_addr() when cma's remove runs next. The remove callback is
not the fence ib_client requires.

I'll take the fix to RDS: quiesce the path (flush cp_down_w / the
ordered cp_wq) in the per-device remove callback, with the connection
lifetime handled. I'll carry the syzbot Reported-by/Closes on the RDS
patch.
