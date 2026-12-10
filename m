Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889680;
	b=1lkArY2wQze7Z3+JWevuskf+QRJ69acboBT/jE8WfzDvm0/j8GSOngcmTZr1dV2g5AOE
	 W5thQ0NiD4R5tpapQFqD+3oi7GVYabUyOiFYZunK3voQMSNKIElqvyf0AF1jPtsPTCJtO
	 FUbN/QE8SruQSrdffb2wQ0zHfgwP0hAe5qVbnqoR2tPv48YwZy4IfBLTuVquGzvfYQfCP
	 OttD3j9jngQiOh+jA3yjzvHHNAIcMutarU3v3K+4B0AN4h2dZPoWp6xUQBTLjzAkYyLyI
	 q/d8ARnoIWvLj+ls9Yro1jAe5BYBuRZeETJXAurnWw380tc4ipJXh8ca9rnyZSZeCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RKHnP5iFDaW2iqnCGX23Ypv5XxdOwRfuKIoB1BKa1Hg=;
	b=pmG28IwtAXIJFPacnh9jEVAdAMCUz5RHSSNByo0iODHA8f+Hv7GTDR3HJkLEUm1wYHCW
	 8uuzrLE01FGXGxW3p7Mo0K4AOvSsmgxXEIg/SlQlxc9IsvKQ7XGbF9e+h9hI5NWlEto4Y
	 tl6/W2xcWngJXKssifwkKlt3TAbnPGXNvJizvWp8Kk9wEKxYb1XqXAjwCE5phO1VvmTNC
	 CljuksUuDoIw1YR6wvL7VlQQrbP/wHWCfs9W0POudZRGYuOhslQOVhG3xL6KAiv4JHzZM
	 0ZiH2y/inCACo5mxwOAiZEAF2ycpAyoPb/hx5J9KdY8tANcVXBwa5KJUbSpLGGl6ilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AlS4GTS8;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6001D606A31A;
	Thu, 10 Dec 2026 08:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6001D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AlS4GTS8
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6iBTl4141887;
	Thu, 10 Dec 2026 08:01:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=RKHnP5
	iFDaW2iqnCGX23Ypv5XxdOwRfuKIoB1BKa1Hg=; b=AlS4GTS8f/qPWw46YAfnOY
	ijMjTa5vyAO8w46H2ZiIs98XpoFuzfYBJKFWqOaBZ01xdCj0bHCx5FmI9dQWQuxo
	YKjG7jHpRvVCpoz7exXQKkmDaWqbG+qcuJU+0TPFIP9b81FDfBomsolfA/pmSd2W
	JhPPuvMf0ZAml+Yh8tMtgdT3UIpiUf+GOYIVFKiawaFCPcuBu1l2bRgLebP2NetP
	ZRxnKx7TG5MZqqadALTIqLFS50tmlKPDf/aM1Z1foEoZO9PaPPWoAVMAeRJo3Vxq
	8N/RwVOKCGKsi/PUxiM4a8eZ5cD1NSl1JD1XFtLNfagcpBMWAKVPZD8EC1zFCX3g
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab482u8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:01:09 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6ofxs656065;
	Thu, 10 Dec 2026 08:01:08 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84p805-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:01:08 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA815sc31785530
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 08:01:05 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B4CFD58059;
	Thu, 10 Dec 2026 08:01:05 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D06DC5805B;
	Thu, 10 Dec 2026 08:00:57 +0000 (GMT)
Received: from [9.123.7.33] (unknown [9.123.7.33])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 08:00:57 +0000 (GMT)
Message-ID: <f8a84a43-2446-44ca-9e41-43734af51b5b@linux.ibm.com>
Date: Thu, 10 Dec 2026 13:30:56 +0530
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
Subject: Re: [PATCH net v9 2/6] net/smc: bound the receive length to the RMB
To: Bryam Vargas <hexlabsecurity@proton.me>, netdev-bot+sashiko@kernel.org
Cc: Mahanta Jambigi <mjambigi@linux.ibm.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        "David S . Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>,
        "D . Wythe" <alibuda@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>,
        Ursula Braun
 <ubraun@linux.ibm.com>,
        Wenjia Zhang <wenjia@linux.ibm.com>,
        Stefan Raspl <raspl@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>,
        Tony Lu <tonylu@linux.alibaba.com>, Simon Horman <horms@kernel.org>,
        Guangguan Wang <guangguan.wang@linux.alibaba.com>,
        linux-rdma@vger.kernel.org, netdev@vger.kernel.org
References: <20261112-b4-disp-0287c16e-v9-2-e5e8fa688177@proton.me>
 <179483403531.3136.8089060655556532664@kernel.org>
 <20261128144844.1385070-1-hexlabsecurity@proton.me>
Content-Language: en-GB
From: Hidayath Khan <hidayath@linux.ibm.com>
In-Reply-To: <20261128144844.1385070-1-hexlabsecurity@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMSBTYWx0ZWRfXzbBdkuWIxdK9
 2SZ5d0BxXIuX7P3334BfbqeVGBPCcl9h8gVHgAqc099UKKz3z6I3u57aq2ZTAzibE0A/JwcK65f
 2ccqd2+x7WF1EM5rEHXtRle7H+4c/w6m1lHitdZR8znPJonT/oVZc5avhhKHJgYgNZ9nvUhXKEK
 GuOzQ83g4jjTlkyxixfQ9DQRPW2K5K1LRKgQM3zzWNM0r0DKpjw7iYhYqScFC5AwS2GzHF1uWN3
 obfuXlN/FWjy2GvZr3Um+ncZ4SWlzzkih/AnySHaLzUVLLpQXkoPl2rPqscsFXiWJjgxlyCc3EC
 HUHeIYksIE2w6UdI5zYajLSk52Nn4XIegRrvvb/+Ay4neYdCagqjb7GTqP51rLSt2zAS2jScu8L
 bGiPf+7gf/LzqHPcQAkuJPM5AtcvlT0Xv0z5LK/+3xjzK/GLokI3P70ag4XuRFlLpK210jkh+ek
 DK/wiVTcGeOVeDUrdyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMSBTYWx0ZWRfX0yaEn8UM+VUG
 +FvaapHrfxK7KzL3nm+IVU8JseioZZvOf0eIZrDRIpAOeNe5BQmMw+DUNRMt8gQdhrT+iv3+joo
 6ENl7TN9YxL2FkK5yB0EBYpgv2WNS0A=
X-Proofpoint-GUID: z_Jbco2IuZVs4qkWE1s3MHsdwHP61Z5u
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1a5c45 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=VnNF1IyMAAAA:8 a=g0I8h13miWKgdk0G1GAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iJe2RAfbM_4aafY1iEn-ekc6zQom2u7P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100031


On 28/11/26 8:18 pm, Bryam Vargas wrote:
> On Mon, 16 Nov 2026 13:00:35 +0000, netdev-bot+sashiko@kernel.org wrote:
>> - [High] The patch relies on spliced bytes being counted exactly once: in
>>    bytes_to_rcv until they are handed to the pipe, then in splice_pending...
> Both cases hold by inspection and neither is new: the review of v8 [1]
> described both. They are the error exit of the chunk loop in
> smc_rx_recvmsg() and the debit after the loop; 2/6 changes only the
> comment on that debit. The failed second chunk dates from 9014db202cb7;
> the short count needs a vmalloc'ed RMB, so b8d199451c99.
>
> The bound doesn't rely on the single count: min(bytes_to_rcv, rmb_len -
> splice_pending) keeps the read that follows either case inside the RMB,
> double count included (by inspection). The commit message says the
> splice_pending change is only for a reader that runs between the cursor
> update and the drop in smc_rx_pipe_buf_release(), and the changelog in
> the cover says the failed second chunk is a different bug, not fixed
> here.
>
> What goes wrong after that is the same as on unpatched. After case 1
> the read returns stale bytes from past the producer cursor and cons
> ends past it; I haven't worked out what the peer's writes do then.
> After case 2 splice() has reported bytes the pipe never got, and the rx
> window the peer sees stays short by that many.
>
> Hidayath Khan's "net/smc: do not credit bytes that splice() did not
> take" [2] covers this accounting: the patch handles the short count,
> your case 2, and its review raised the failed second chunk, case 1,
> which Hidayath agreed to fix in v2. The same review raised the
> splice_pending drop that 2/6 moves; his reply announced a separate
> patch for it.
>
>> Pre-existing issues:
>> - [High] This problem wasn't introduced by this patch, but spliced pipe
>>    buffers keep pointing into an RMB that has already been handed back...
> By inspection, yes: nothing holds the RMB slot while a pipe buffer
> points into it, and smc_conn_free() doesn't look at splice_pending.
I'm working on this one. The fix I have in mind is the one Dust Li
suggested when we discussed his lifetime model in September [1]:
give the buffer descriptor a kref, so a slot goes back to the pool
only after the last user -- the connection, a splice pipe buffer,
an in-flight reader -- has dropped its reference.

I'll send it as an RFC first.

[1] https://lore.kernel.org/all/aqGEJRP_hZotdoNu@linux.alibaba.com/

Thanks,
Hidayath
> The conn->freed test isn't from this series, and 2/6 only moves the
> splice_pending drop that follows it.
>
> [1] https://lore.kernel.org/all/179364387064.3131.5492897013975868107@kernel.org/
> [2] https://lore.kernel.org/all/20260820085543.967490-1-hidayath@linux.ibm.com/
>
> Thanks,
> Bryam
