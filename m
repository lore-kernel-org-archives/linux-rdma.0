Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791496;
	b=ZCn6FpcQQXNvZT2XIi5v0Zuxmf6c/taFh9ceeNQ+CqaXO/n2snVxJ7bKIOMuxU82SJeS
	 s8EaT+2vIyV7VCfx/n6ggADQyO570qTeTQOVuIIvIzT9v0ZAFjtx7Xv6wMwWCMs/YwiRm
	 2ImZpmIPCO/EGu5Gs54CI3jnNhCdUO5RQ6+/iFYFlp2Tfk7w0HZWpuDgJ7psK8hlSYOro
	 cRx7jaOLnynpYEAj2RH6K+68s/g49XdRiZax1EjGlaQtKEeB2eyBjPse/7wadAS8aIFLb
	 MrpGJJsfTjBsbxIVYChmFqkkGv3ROQWxR2gyM8aB8knvoI/thrJZDitbDQId6WmW4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/vn2j38S2Ln5g8DkaShNV6+8A5mxDhrPKQIrv2iKpmc=;
	b=XoCjhRsaMULAFGX4WkXfYoPcFSbckwr/AIWV+sVAGuTiby2CeJjkgaar1MPmPzxd64nj
	 pqPD+oFp0yO3988fygqfBAaC4w0GzZkNjm8cXsGek5QJI0LdjVh3jnMk/DMHkb5ax4cJM
	 SqKrCwkExzHxABem4yc1CUDlCtpjF6EUR0+7ctVp1ZR5IaGLQ0zcGUydak+yqMe9+Wdhf
	 NE22TqEiBgHCTOhqMKtvxxK32ud20yCsIEs55e24CZa33DEBX6B9S/N8I9kBwMsWUn5kj
	 brpY/XKGfEBdCu0JuM09kzS+jZ4dp7sG9jsYgf8cMbnO255H2KKbMgjSllPuRE2+UqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DiBLYvms;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112EA606A31F;
	Fri,  1 Jan 2027 08:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DiBLYvms
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 70170Jt33189811;
	Fri, 1 Jan 2027 08:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/vn2j3
	8S2Ln5g8DkaShNV6+8A5mxDhrPKQIrv2iKpmc=; b=DiBLYvmsdnvsepvys/UdGH
	mufzsxZElpMFSLfQ3c464k7ixiYK3B4/bWHvgTMqg824qdTbeHHGIcuAzc9qD6Vs
	blZcXg+KwhJLcb0Hog/d4xLipeyaORjJrypLfyLWEIErNsX1GfGhNHLlFa4icXMC
	pJyMeD3Kv5g/+2cbf07LDB8TVVwrDP9O+9dQOcrxr/LrVXQlZFRYhAJ+39vMY2hR
	M+9Srn+QSnlS/oQ6E5TypjhwRdTzSsK7FcCH8EzvmMOKs0rF33dlWhP/n5OVoUJO
	rG04vw82zLUk86f2LZCSh5dlGOQejIijwb8mAde17wcJDxo9UcjMvlf+zNj+5XJw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt5a4mnw0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 08:17:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 7016nUKf4088673;
	Fri, 1 Jan 2027 08:17:49 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jwqabjsuc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 01 Jan 2027 08:17:49 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 7018Hm7L45154788
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Jan 2027 08:17:48 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DEF7758056;
	Fri,  1 Jan 2027 08:17:47 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DC4AF58052;
	Fri,  1 Jan 2027 08:17:41 +0000 (GMT)
Received: from [9.43.66.96] (unknown [9.43.66.96])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  1 Jan 2027 08:17:41 +0000 (GMT)
Message-ID: <c0350d8f-c23f-4b5a-aa3f-7eeee64bb811@linux.ibm.com>
Date: Fri, 1 Jan 2027 13:47:40 +0530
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
Subject: Re: [PATCH net 0/4] net/smc: harden CDC cursor handling and buffer
 accounting
To: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet
 <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        "D . Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond
 <sidraya@linux.ibm.com>,
        Hidayath Khan <hidayath@linux.ibm.com>,
        Halil Pasic <pasic@linux.ibm.com>, Simon Horman <horms@kernel.org>,
        Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org
References: <20261231023849.1406171-1-hexlabsecurity@proton.me>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261231023849.1406171-1-hexlabsecurity@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAzMSBTYWx0ZWRfX5TUTUKn517VW
 Rbygmlrisj1iVzxeC3NGiOEXrS6ZzNBE6XyZ0P+63uoD9C7S1y0UCD4TDO9qOSX7U4X6vrTg76N
 uEaOAhwgO/5IESItUZs1D1FP/rNJXWd5rpj7vwaaz7dXAngYiKFF9PHPzrRl/LaN7qvt1doX+p3
 G+UJspJf5swp9B0G8UUP4siz1YT5T58KOj+dgrEQkcvCMBjd/ujB1gy3bj91z9ZM14/hojsgKUY
 +cKmX37S7fBsNTjV15Y9hR9iaswiTf+qXPk/J8Ma/XZnPQfTwyMYXxtx3Ak5yz5bWon9HyUVUue
 L0vnrW94dkMD7hp2Shk9QgrOzUl/j5K/HQOusys2xOjxUFz7FWaDGhbaepzDwus8rQQ1s40vq9X
 5qBUTDXvHUf8PKtJ6zoFQXlu7o2aPyQCnqLubvsx4/Da/4OiqpFEZlFFiM9utrsd3bCfEo0JLPP
 hsSqEjUGjlC2FRZU2ww==
X-Proofpoint-GUID: -GNa2KH7txbVHvFKkssc8gJP2I1cH2Yc
X-Authority-Analysis: v=2.4 cv=epNKXYpX c=1 sm=1 tr=0 ts=6b37612f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=5hw-IIMhVUXuU2u4QbcA:9 a=QEXdDO2ut3YA:10
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: 0OBh1rzqfithZ00a7rStIXEllSunX6i0
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAzMSBTYWx0ZWRfXw/7da4DulgQ8
 OgC2PLaPmVmgqOkDt8xNrs01IVFGCyHJoaXrKkONkJAFTeY1NSX3awAYcjets0kyIqZPQ54F3WI
 68JwOsnmq2jXGPxmnwXlZ0sFM5yBg9w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 clxscore=1011 adultscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010031

Hi Bryam,

You're right. My series duplicates substantial parts of your CDC-bounds
and failover-switch series, including the cursor helpers, writespace and
RDMA bounds, and the failover catch-up. I should have cited and built on
your work instead of posting a parallel implementation. *Sorry about
that.*

I'm withdrawing this series; Since you're already
working in this area, please go ahead and address all the related CDC
cursor and failover issues in your series. I'll continue my local work,
but I won't post a competing series or duplicate your fixes. Any
follow-up from me will be limited to the new consumer/producer
validation and will build on your work with proper attribution.

You're also right about old-link completions in 4/4. The cursor-range
checks do not exclude a completion from before the switch. That needs
the generation handling from your 2/8, not the checks in my current
patch.

Mahanta

On 31/12/26 8:08 am, Bryam Vargas wrote:
> On Thu, 24 Dec 2026 12:36:23 +0530, Mahanta Jambigi wrote:
>> Mahanta Jambigi (4):
>>   net/smc: validate the peer consumer cursor in CDC messages
>>   net/smc: validate the peer producer cursor and receive length
>>   net/smc: keep RDMA writes inside the send buffer and peer RMBE
>>   net/smc: bound the link failover cursor advance
> 
> Mahanta,
> 
> Two series of mine, already on the list, fix much of what this series
> fixes, and parts of it are code from them. It has neither my name nor
> a link to them. You were on the To: line of both:
> 
> [1] [PATCH net v9 0/6] net/smc: bound wire-controlled CDC cursors
>     against the local buffers, 12 Nov
> [2] [PATCH net v4 0/8] net/smc: fix the failover cursor switch and
>     wrap rollover, 6 Dec (v1 was 14 Nov)
> 
> Your 3/4 is my [1] 4/6 and 5/6. The code is the same, with min3()
> written as two min_t() calls, and its two comments are word for word
> those of 5/6 ("The cursor wraps do not decide that: the peer's cursor
> comes off the wire, and after a link failover prod can be behind
> it.").
> 
> 1/4 has smc_curs_advance() from [2] 4/8, comment included. Its
> smc_curs_signed_diff() is smc_curs_sdiff() from [2] 2/8 with a new
> name. Before your series, both helpers were only in [2]; net has
> neither. The writespace bound that 1/4 adds in smc_tx_sendmsg() is
> [1] 3/6.
> 
> In smc_switch_cursor(), 4/4 does what [2] 3/8 and 4/8 do: it works on
> copies, stores each cursor once, takes the catch-up from the signed
> distance and caps it at tx_curs_prep. Its subject is that of
> [1] 6/6 without "to the send buffer". On 10 Dec Sidraya asked me to
> drop 6/6 because [2] 3/8 and 4/8 replace it [3].
> 
> The consumer cursor check in 1/4 and most of 2/4 are new, and yours.
> 
>> SMC-D DMB no-copy and SMC-R link failover were not exercised.
> 
> [2] was run on a failover rig: soft-RoCE on veth, data in flight on
> the failing link, old-link completions held and handed back after the
> switch, and two failovers in a row. The runs are in its covers, v2 to
> v4. [2] 1/8 to 6/8 have Sidraya's Reviewed-by.
> 
> One difference I found by reading (I haven't run your series):
> smc_cdc_tx_handler() in 4/4 doesn't check whether a completion is
> from before the last switch. [2] 2/8 tags each CDC pend with a switch
> generation for that. Both AI reviews of 4/4 report the same gap.
> 
> [1] and [2] were posted first. So [1] 2/6 to 5/6 and [2] should go
> in, with your new checks on top and without the code that your series
> takes from them. 1/6 is in net as fa3fe4f8b22e (same code, posted
> alone, new subject). Both series are marked changes requested, so
> each needs a new version first. For [2], Sidraya asked me to address
> the AI review of 7/8 and 8/8.
> 
> Netdev maintainers: until the overlap is settled, please do not apply
> this series as it is.
> 
> [1] https://lore.kernel.org/netdev/20261112-b4-disp-0287c16e-v9-0-e5e8fa688177@proton.me/
> [2] https://lore.kernel.org/netdev/20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me/
> [3] https://lore.kernel.org/netdev/48144d1f-e575-4e81-a5b7-b5f4eccaf582@linux.ibm.com/
> 
> Thanks,
> Bryam
> 

