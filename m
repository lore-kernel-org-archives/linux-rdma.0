Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362229;
	b=Q1h6IFuulMWrlzUzfhuc9wCF5JFqKH4xZVs970dGEGu8EDATesYEiCAjOYMHipwbzm4D
	 oU/oj0rJk/E9Kr/5Yy+vCLoDHymz9+HkNrrGTxoqo0J+FYFdWoDh8jkBZv0CEUWdouKZT
	 M5vrxTn4NKRlpcthFghU8YkrhW4Jt4byZIpHtcK2bmqbOtt4ZeL31FM6VT/RhvFJCZYd/
	 Y7ALVSbvHzHYNa2Od2KOCubGr2DPRSaoJuzMBzeRC/24ilGfa0s80u2Kkf99jJk8pY7V+
	 Z6QtMtNvAZV6ZNaChVbOQiE013S8KF6vJ8YXhe0fBOXGsQ7vIpx37i7TbzYGX7nbgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=961KZ292bQf0pBnFHxMvsn+OmSLzlnES35lP0mXun+k=;
	b=dP9YrBNjkQEagsNtEC+w4S57eYLSryL+RkBSVeSAfkhvQ0SH3i8M2TmbrYEgZihXG8Ub
	 GoXEyg0z8SHZiSuCe+Ht32PR2DQ7j+IpyZPg1P9LXM0v8o7OrWoAdR+Ns3r1Z1B1ps/A8
	 lYlPi3xl+ew/448EvJYuOy1tbMah+mTB/xkZ8QH+yix6ThDvkvNUNEaZnkXNf/g0L3tSd
	 R74ELNr3w+2yrp/xfOu92L36ItOJL19Q5UknYtioUjvtsG3d6CxJ7+8Isum0UP/9HC+rk
	 wFCipB6zRWHLygvBul0n/gXIrhO85FIeay1kEdD7fwo1wHYiwgALPC42hfxDbkrxiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="oZ3lC/VS";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE20606A322;
	Fri,  4 Dec 2026 05:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE20606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=oZ3lC/VS
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B414bSn752517;
	Fri, 4 Dec 2026 05:30:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=961KZ2
	92bQf0pBnFHxMvsn+OmSLzlnES35lP0mXun+k=; b=oZ3lC/VSrEHtNv3BAU8uMf
	mvXWyIzbAIwXv1n5G7tw8jNGXObIx7aw1ehhNiCLssSCGCpBT7SOYEF3PVo5efK/
	IzPvR/yN4c6lOy1eQaeuPR7cBFGElXYzdgoMf+1RG5UMiQDy0a5U4Ze+GazHv72m
	vC559uccbVE/clhndX8d2IZvbYKT1yynUENQAewC8QUwnmGvXTcRj1XAkSHuXEUu
	/nkZhlnWpF7MNlM/c9KTr3H0rY7y+xFdYwta3hk98MRNHAFWCa4kaFyBN3fmeAbi
	qzosxGAdWrliF4eRjJooeZ2QboGdk2fnwQ0Y8/549DtWZLGOY7VKdvJ0TzZ4C2Pw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbgfd19j5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 05:30:20 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40nSOJ610005;
	Fri, 4 Dec 2026 05:30:20 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajshb1u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 05:30:20 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B45UIeY8913456
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 05:30:18 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9D0E85805E;
	Fri,  4 Dec 2026 05:30:16 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2E0805805F;
	Fri,  4 Dec 2026 05:30:10 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 05:30:09 +0000 (GMT)
Message-ID: <562f5658-21cc-443b-bd14-5a02761b72ba@linux.ibm.com>
Date: Fri, 4 Dec 2026 11:00:08 +0530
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
Subject: Re: [PATCH net] net/smc: unmap the sg table when a DMA map coalesces
 entries
To: dust.li@linux.alibaba.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
        alibuda@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261203125008.2061833-1-mjambigi@linux.ibm.com>
 <axIojJfevGEol4BB@linux.alibaba.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <axIojJfevGEol4BB@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMCBTYWx0ZWRfX3I8L6D28fqB3
 TGHHLgz5W4pUhsX1Ee0Py+vI3bdCJCNbbY4yYV0zC9J5+5W8KiYhPTOjNQS7UntNfLv/aUJ+o0Y
 lI6nyzKrhRTIdGBdftbKvOCnjpXvZIDiNsXuFe06yU6nRGnQn7QtiOXHIjQIepXXTti56Byq5F9
 xRQ/g2nSqle1JhFUCn4noRAtLiz0/qq89fKbfIg9KMv91zmVh609m3uV5vR97i9ImesD5uoGUzl
 kQZTY+EyEsk/TjzENXBEBdsAac1bSUyEi00VtQ6Im+gaht15/0IZxy2SzgBGI28fKE+rdJFAA6k
 XXFaUpou2qWP20oMuzEvYsy7sL8h6WuZi20FRpE9wYjCgmE3LTNF7+PIcRQMZt6H+oEqgS6fDvD
 IDWyoAEt3qqszRHCLI9epPpiBX1lXCrfmxv60z1tAlhmo0aJy8O3pmTwKBcjvJ4mf7LgTYPViFl
 JwzBCq70Dm2AxckPORQ==
X-Proofpoint-GUID: z7N1tElvuavOKwyX-KP753bfuwFGC-HK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMCBTYWx0ZWRfX0I4yknZWrF8q
 xlpW+wTtflDvqq5APKViR8lI6b1s7XWNes/yDKrnmiwO+X6tARF3Y1aHHUsLLOQkAQ/Wuml6vsx
 +w9mTRnluvjWhWjlRXQ4YfbRly2XQOc=
X-Proofpoint-ORIG-GUID: bB6PnQbTY21xa7Gb-6KxMOtQ1395R9ob
X-Authority-Analysis: v=2.4 cv=I9zw19gg c=1 sm=1 tr=0 ts=6b124fed cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=srFOc1gOPoj_jx7FdNoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040020



On 04/12/26 8:12 am, Dust Li wrote:
> On 2026-12-03 13:50:08, Mahanta Jambigi wrote:
>> When a device coalesces the entries of a virtually contiguous buffer,
>> ib_dma_map_sg() maps fewer entries than requested and
>> smcr_buf_map_link() gives up with -EAGAIN. The error path frees the sg
>> table without unmapping it, so the DMA mapping is leaked.
>>
>> Take the existing buf_unmap path, which unmaps the sg table before
>> freeing it.
>>
>> Fixes: b8d199451c99 ("net/smc: Allow virtually contiguous sndbufs or RMBs for SMC-R")
>> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
>> ---
>> net/smc/smc_core.c | 2 +-
>> 1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
>> index a3164201c142..0561ef81102d 100644
>> --- a/net/smc/smc_core.c
>> +++ b/net/smc/smc_core.c
>> @@ -2226,7 +2226,7 @@ static int smcr_buf_map_link(struct smc_buf_desc *buf_desc, bool is_rmb,
>> 	/* SMC protocol depends on mapping to one DMA address only */
>> 	if (rc != nents) {
>> 		rc = -EAGAIN;
>> -		goto free_table;
>> +		goto buf_unmap;
>> 	}
> 
> Good catch! I think we should handle the error inside
> smc_ib_buf_map_sg() and clean up on failure so callers don't have to
> worry about those details.

Agreed, thanks. v2 moves the cleanup into smc_ib_buf_map_sg(): it
unmaps when ib_dma_map_sg() maps fewer entries than orig_nents and
returns -EAGAIN (or -ENOMEM when nothing was mapped), and returns 0 on
success. smcr_buf_map_link() now only frees the sg table on failure.

The helper's success return changes from the mapped count to 0; the
only caller is smcr_buf_map_link(), which keeps -EAGAIN for the rest of
the tree.
