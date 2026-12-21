Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835467;
	b=AB1sDwu7h+nNIGECqYHGp2NFnBBj+/BHAoaX7Vj+b+8+v+b7xfxnYHl4sPzJNm1IobOM
	 eo1Hlp5HCpbIAyyfj1M0uSlQWTceoiLX4oqHJrW7SMBKbivSGRJkPL98ST4KdhS5cyzNi
	 MepO8yCJdQNzGWrVsnOeFMERv7n9Ey4g5J2ZvqAmczgNPTSex1toYLsX4tyKEMUkBfYoh
	 dlFs3Lo5kefEnmY4kmSEo4+Gvid4k+Q3mzqytlCFRbC7gSovugpXg7kFeDjWbK9Kvm1+V
	 29ER/HoH2ZiMDyjIAeOFPxCzvX5vDQ0LMuSv9UvKmpqUCkbHGxhVpqMm2ZUw839flng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VmxbdQ+Xybo8O6JFuhPsANXV6wisOc1FUp4qRWBy0AA=;
	b=a4h67Vv7WcdCJS1n47RvCeh+7Dg0SCw7rVa0mGC7Cy5JNdo68Uc5Yk7CTTMyE4EIjdrw
	 x/YAZFhmpoesGjEep5rD+V7WgsHTQ5Zb5OyY5kfyYwzgyq4+14v0fWZq35cSLxvyEI577
	 eCJnAwhNSVe2UO8OPK6ImOdghg1nJmEFAT1qGzd5BE7qG5RdE9/Ifey7ZaIKWZC77LhCi
	 J+zvgI268jolQiTct8M/1nHwL7ombhWMJyYquO7ir+mDfZ+iUNg6t54VVy3qNteTlTAGs
	 SnsHdTNXMDWudkgSnpXpaPkwQvnEYT/olGmW+QSltqpce4pHx06gcqN9pjMEBMK5MpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NE7utibR;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6167D606A333;
	Mon, 21 Dec 2026 06:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6167D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NE7utibR
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50GN6653840;
	Mon, 21 Dec 2026 06:44:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=VmxbdQ
	+Xybo8O6JFuhPsANXV6wisOc1FUp4qRWBy0AA=; b=NE7utibRph47+HI9SnqOUP
	ClMQZosmRx9VdWfkedAIM3sFU5pf5ClzlMMBnZElTmZGmIAA85rbdFstjEbW283E
	3elUgyUyNcjHwt5UpZWWFxHZN4rRQPFcM4H6eb9V/6kel1K6E8mlIXG+EY1H8jYM
	21a/uXdyQLvfgjPW+IYVtoZMHx+YMJ/5Tj+bUwc0cDR9UCPLLGTSrgpRuV6Fo7Pn
	bf2PvzvSFKUawHkSYlsRwzxjnA2+8R0afUsepypAshsWtLqSd7Pnl3GVUrT/WEA8
	gT9g6I+aN0dZjL6cCzzF0hqcPb6wmWza0QFsbs9n+o8crTy6lBU+K8HQ8MeKu+sw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4ydj1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:44:16 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4acRm1774504;
	Mon, 21 Dec 2026 06:44:15 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffuhsd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:44:15 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL6iEwt23593712
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 06:44:14 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF46258059;
	Mon, 21 Dec 2026 06:44:14 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 48C3958043;
	Mon, 21 Dec 2026 06:44:11 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 06:44:10 +0000 (GMT)
Message-ID: <e8363609-9903-4459-98fd-428909e487b5@linux.ibm.com>
Date: Mon, 21 Dec 2026 12:14:09 +0530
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
Subject: Re: [PATCH rdma-rc] RDMA/core: keep the GID table alive for GID entry
 references
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Jiri Pirko <jiri@resnulli.us>,
        Etienne AUJAMES <eaujames@ddn.com>, Parav Pandit <parav@nvidia.com>,
        zhenwei pi <zhenwei.pi@linux.dev>, Rosen Penev <rosenp@gmail.com>,
        linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261216105522.79998-2-mjambigi@linux.ibm.com>
 <20261220095639.GB21659@unreal>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261220095639.GB21659@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/xgUmjwgiptx
 JAeqzutvIa1rrEuRMJTjpY9sEbPuFsLqOj9YfiHFe/tcn/jVAU8uhSalWIiVy/O8RnqLlBtimKn
 9FEpZ/tV0Org2oErE/v5xAvzMuSDxOU=
X-Proofpoint-GUID: Jr30CAySlQj7ZVx3_-buSLF_JIrQJdb3
X-Proofpoint-ORIG-GUID: 9OmHzApkB6yUnjduxl1Hu5TDHoxDG76G
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28cac0 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=8q9OhEQ5L1nY5iXMWTsA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX2EMR8u4pUaE6
 49D/Mq1q8r3p+xUsLK6wPsyudZ4zLI8nuxaLFoH0bfDrZXg8zo/2bWyz2wJHDEW4FeQYPpqzOQX
 xns7yqz9ze8fL7U1WnisJDVT4yoLMUOdq03OcPUqT9qik7pdmpJvgETCdHfyHqFHZez7nTbla54
 7+hlW2v79EDB54eoK1WF3v0dc6BjNNpXaFojhnQzSTxfj2CALxFH4P8lR6yQspxSDGNwL9Dvzuw
 7A/Bk3PxYLUOkPnFyIOYV290+zQxDwmG74EJl63fp2oYP0Bk4srVGGCgT5ZweHZLgchlrdYQYD6
 Brz1XX3e0TH9kR9QhuFfjAgHRJExEXaJhYEDjrCMEqj6wDht7MdeuF5HQmhsggR0TeYT+Lj0hCm
 X8JIDaht9iQ3Mi5Dwias3Av+eT/r7aTKBmCvNIGj6KDco7ccMwTL9NReZZtKk3TPwpKb80CTB+n
 z5LufGkFaWsBOH50IwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017



On 20/12/26 3:26 pm, Leon Romanovsky wrote:
> On Wed, Dec 16, 2026 at 04:25:23PM +0530, Mahanta Jambigi wrote:
>> free_gid_work() re-derives the GID table from
>> device->port_data[port].cache.gid. A client can hold a GID attribute
>> reference (rdma_get_gid_attr()/rdma_hold_gid_attr()) past device
>> unregistration; release_gid_table() warns about the entry and frees the
>> table, and gid_table_release_one() then clears cache.gid. When the
>> client later drops its reference, the delayed free_gid_work() runs
>> without a table and dereferences NULL in mutex_lock(), panicking the
>> kernel.
>>
>> Give the table a reference count, store it in the GID entry and take a
>> reference for every entry. release_gid_table() drops the owner reference
>> and the table is freed when the last entry is freed, after the table
>> lock is dropped in the work path. The release-time leak scan runs under
>> table->lock so it cannot race a concurrent entry free, and the work uses
>> entry->table instead of looking it up through port_data. The dev_dbg()
>> in the free path is dropped: it dereferences the device, which may
>> already be freed when the delayed free runs.
>>
>> Found by code inspection; reproduced by holding a GID attribute
>> reference across device removal: the release reports the GID entry ref
>> leak and the delayed free oopses in mutex_lock().
> 
> So WARN_ON() did its job and caught a bug in the caller?

In that reproducer, yes: the test module holds the attribute across
unregister on purpose. The patch does not silence the warning, it still
fires. What changes is that the table then lives as long as the leaked
reference, so a caller that never drops it leaks the table instead of
oopsing. I agree that is masking the consequence of caller misuse, and I
do not want that either.

> 
> You're adding code that masks bugs in the caller, as your reproducer
> demonstrated.

The reference I was targeting is the core's own: del_gid() queues the
entry free through the kref, and the table can be released while that
work is still pending, so free_gid_work() runs against a freed table
with no caller involved. The original oops came from a syzbot rxe run,
not from the synthetic holder, though I have not proven that the held
reference there was the pending work rather than a client.

Two ways forward:

1. Drop this patch and chase the caller from the original oops instead.
2. Rework it to drain the pending entry work before releasing the table,
so the internal case is fixed and a genuine caller leak still fails loudly.

Which do you prefer?
