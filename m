Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837543;
	b=iJq0Bjvf1qogeAl7pCIgGimxJj3118UPYD+JDy46sq0wbyCJZ6lm4CL4z+pKGkWINfLA
	 Dl8Bje3Us0/V8SxShFzuX8DjWG2bHihqit01GgpgdrAV0G9elF6hMmP6CBu4TWX0gy68e
	 H9NfT5rjf6eYwoFY0nbU7I7xzVfZzkc08JLELgX1zfvE5Iw3XY7H7ITqqpsvgupkCF8+7
	 RaKQdLHVu8StG4/1spUso7qNDCIwyBQ+zkaYOu04iLS8e9SMEaYmJuhTSQF6v56/kKggF
	 QSxhRUQjAPNR9XjRQM1BxcvJomak2D7k09KnXlkYbrvLIUbgGNFs3NRWtq/qZRr4pKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gg5rMzk/q8maqogXQd+Tat7zoOquYRZ85LX+qOpb8nI=;
	b=bt2QFItEnJPEqO9KriYk5PmrAGiC97rKJtZYEo/pqYZPsFd77hDLArkIykx22f9YLunD
	 IAuY6qJjAJT8wB6KrS+n+7mm6HCzNC4qLB5fkI1GDGgMaVW8M/Xq9hVTGsQ+ivHwB/frz
	 MHN+2+8PzcTvhlF3T7Er3cHXbpdQWdIixDbzriE7pIc93so7kg+zA8wGDyecRl6YXovFS
	 jOvm0/xhlIzY6WJwhH0PWa+0XJxxA6apRC6mcCnt2zAi+4oynYrAqZ5PKVDg2E+Hmp33g
	 4k74/edufGZlX+0DxI3B+xxvGxjJNXZ0RV0+F00L99+0hDDrrD60GxATLkufTEqSIpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QIFWAEVH;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4BB606A31A;
	Mon, 21 Dec 2026 07:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QIFWAEVH
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50OVx653984;
	Mon, 21 Dec 2026 07:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Gg5rMz
	k/q8maqogXQd+Tat7zoOquYRZ85LX+qOpb8nI=; b=QIFWAEVH5050C9pDxOS2Rr
	aV1WFfnwP/bKdZl7/5IHOyjCIdhz2JsuuqfnJt02YtwOBWrOe9Oaoneo8u64M946
	GO577hRxbKBMuI1HvyEXfX0bZr0bdm7j3S01jRsoh5EHQNeEa+l8WCxREeq2kiVT
	KS3vfujo5jZSc15r6QTjGkQWNYJvn7PXpB+7ixlyzTrYN48GyFnoX3nGtRNGGK62
	NlnVEowJAitdI4Gb+vAk0bBouzTCZXmqaOKWY/9WaOHpbWfLBXitV8fhABztWqOO
	/rqqj9an+0Cunyadykoyk1OvaBjQZaIPu/kt2/gqbkCa03kJzqUKY+PYRuZ0sFZA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4yh7y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:18:53 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aUon2882548;
	Mon, 21 Dec 2026 07:18:52 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xybjes-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:18:52 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7Htf126280478
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:17:56 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5AC7158059;
	Mon, 21 Dec 2026 07:18:50 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6973D5805F;
	Mon, 21 Dec 2026 07:18:44 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 07:18:44 +0000 (GMT)
Message-ID: <1bcd9208-ace2-412e-9e22-9812b0ae2cdf@linux.ibm.com>
Date: Mon, 21 Dec 2026 12:48:42 +0530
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
Subject: Re: [PATCH net-next] net/smc: validate smc_diag_req length before
 reading diag_ext
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com,
        hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org
References: <20261120113708.3950966-1-mjambigi@linux.ibm.com>
 <20261217165951.3da812f7@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261217165951.3da812f7@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXzzrACWyR4RKH
 NlKoH4UKS9ZHbagNvj6OJeaT+yN9Tlo6e4Vdh/0bcZbDpFz9AWYmjPIZtWDQKpCaggrh5zlcerp
 hYFut0bNqZcAlhnlBhPt3z6M8zVtMk4=
X-Proofpoint-GUID: _fkUWu-4NtvI1I5wOScKYXyGg_FTL-E_
X-Proofpoint-ORIG-GUID: fuvKGdoEP-f7_-uTVw_Nbi6HleYXazME
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28d2de cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=BCVp5HZkJyts_Nf5aswA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX/ETTU7q+cpy6
 5zTBTOBbGonDyhRfqVokBD8tB3KaeBNqddu6KmlBpfU1aCj+o0BNvjA3vN+FlB5ILXWSnhAd+rm
 gCmg1ae0aSA5Mm+khmUnpdSmHuKcVA4O62v7E3fFlSyUrpqVcn1u3WXkxXym7wudqQi8opo/nZ+
 8URkh9q5pNAyUh5eIkyhtOmBj7pC3kizFeqso4NR03gFM+P/1QPMBlOzCD2+XLWAoKJAMqZOhxY
 2JvfYQJ9/KdONBHE/IgtVM7hiJH+IonG/gSEgM5Q4O+/GYSFeNWQomlCTIUiZm0PmTDHURl4aQY
 n2pwxYQJnC4IW+GC29nE4LL0o/sM+40KsXneapf+XJ7SXdiZg8mGfjAcHR1kk4jksesQI1NxuW5
 DLgTMctynVp5VwPhmWaXQKb7ryVE9jLXZvi5qZ1ided09JgE88GqK5EQRp1LfG1yWwzaGLjGWOD
 T7Mg+IsccX1wzt79rng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019



On 18/12/26 6:29 am, Jakub Kicinski wrote:
> On Fri, 20 Nov 2026 12:37:08 +0100 Mahanta Jambigi wrote:
>> __sock_diag_cmd() only validates nlmsg_len against sizeof(struct
>> sock_diag_req) (2 bytes). smc_diag_handler_dump() schedules a dump
>> without a further check, so the dump path reads diag_ext at offset 3 of
>> struct smc_diag_req from uninitialised skb tailroom. Add the missing
>> nlmsg_len guard, matching every other sock_diag handler.
>>
>> Fixes: f16a7dd5cf27 ("smc: netlink interface for SMC sockets")
>> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
>> ---
>>  net/smc/smc_diag.c | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
>> index 15485a08d9a0..ed578279dcd0 100644
>> --- a/net/smc/smc_diag.c
>> +++ b/net/smc/smc_diag.c
>> @@ -245,6 +245,9 @@ static int smc_diag_handler_dump(struct sk_buff *skb, struct nlmsghdr *h)
>>  {
>>  	struct net *net = sock_net(skb->sk);
>>
>> +	if (nlmsg_len(h) < sizeof(struct smc_diag_req))
>> +		return -EINVAL;
> 
> Apologies for a (very) late review but I think it'd be more idiomatic
> to switch the code which actually accesses the data from nlmsg_data()
> to nlmsg_payload() ?

Agreed, thanks. v2 takes the request where it is used:

	const struct smc_diag_req *req;

	req = nlmsg_payload(cb->nlh, sizeof(*req));
	if (!req)
		return -EINVAL;

in smc_diag_dump(), and passes it down to __smc_diag_dump() instead of
re-deriving it with nlmsg_data() in smc_diag_dump_proto(). The separate
length check in smc_diag_handler_dump() is dropped.

