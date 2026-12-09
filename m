Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811377;
	b=w3F/wRcQIgkEuObMtEfGgRLpTnOSJq3CYBcZCwsaJP6jPusau3XFTFWvTaxCaWz34o+7
	 kNTj8rncyIKmYn+tw5uFurtshzE61uIZ6EAQKITYe3VRmkwdU5fCwp9IOuTcRlCf4oLOz
	 SLLgNRZsLbt78/49FjWaefACUTNZ3eUl6DnRpgkpSMKkRX7AebCmP8j62Fifswm3/5pmh
	 DyVBOd3PDplTdA0790Nlg1ZYGTfIeWGeD1h73eKGyF/Mk9x6Vdk3TlV4HdainrWmIvPiJ
	 xX2ERZ4QbYaKtGfv3sIw3CjJAcjXDOmSAVPps1KXpmEPZuMhUaUGLCrO0Y99ovJukOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xHR7u0dKoFzkLfQQDijhPfKZnTY8lpEH/ST39U+NGU8=;
	b=g1dkSx6+KXGm9jTTROLfOFF2F/tRbq4L27yvPicOL/EHyWsgwz/UiG1AwvkU0lM4c0n9
	 +xH5XH8u4oLfKe3bYWfat6BYDwSFt/80WrwT1TCcFWPsYLty+StEdajBqqrxAtC8ZepPz
	 S9YrwXNLau0pZANH89SG1faEeiR2RD0fdbxfndPCfbXPKKcHsSfXjzdtVquAUcZSuHkWX
	 LI7Y1W2Q80tDAyawHZ6oqvTeb0fuCeI1cKDByENjjbyYClD80kLopE+DSJHTfwV/fnE7h
	 swVDHU4NgetoJUi0f1Z5xu7lRVgPDwL1sZ1iaeh9hFLJLoU5OUbobNV1VrfnIuS1P+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=S1ci1SZg;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92032606A31D;
	Wed,  9 Dec 2026 10:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92032606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=S1ci1SZg
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980GlP3179524;
	Wed, 9 Dec 2026 10:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=xHR7u0
	dKoFzkLfQQDijhPfKZnTY8lpEH/ST39U+NGU8=; b=S1ci1SZgXAsBpw5y4AxA9d
	uNCrLv8iRHrnHSNlbvJ3qAT5HST9tNhFFQYJMe908fIIxqYYVpMeiRHnJ5uPtQkO
	hT0euWBij/zI+kKI1gvQVN/B9z60l1E4/rJivKNt7dpzUBMtZHEnmHRQifmJbyE4
	kxKbf0PrvHYq/LaUFyXk3Rbb61C+Vv9PwPzBfVCN+LoZj67KIKXb+NDtcI5HHa/2
	3hY1BQ0MAxE0FqUSWcVzFCHqHwmz2JBqhj2aFTUxWvi5DMNY1a2O9KpnhVlxd4XM
	J+Dficxhiu+cFOrgONybjCRfcr2RpHyRlhJ5rgDZ3nIHh8YipNiHSZXCpLmZRl5g
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qfj72-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:16:08 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YgKU2299881;
	Wed, 9 Dec 2026 10:16:08 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehebn9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 10:16:08 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9AG6D319530264
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 10:16:06 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BCD1258055;
	Wed,  9 Dec 2026 10:16:06 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CE5615803F;
	Wed,  9 Dec 2026 10:15:59 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 10:15:59 +0000 (GMT)
Message-ID: <ce9a4a39-a4e7-4975-8793-fc0f15afab1e@linux.ibm.com>
Date: Wed, 9 Dec 2026 15:45:57 +0530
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
To: Alexandra Winter <wintera@linux.ibm.com>, netdev-bot+sinfo@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com,
        hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org
References: <20261120113708.3950966-1-mjambigi@linux.ibm.com>
 <179517500688.3291.13559881517966104725@kernel.org>
 <5c2c45b5-6393-4fe1-9ac4-31a60105b648@linux.ibm.com>
 <dfac46e9-a7b6-4a7f-8fe4-0de38650cfe7@linux.ibm.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <dfac46e9-a7b6-4a7f-8fe4-0de38650cfe7@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: sUR3qyTNkLALdaSQjBAiIcE2AXzG8kPV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXx+1C1wgV7KbV
 cvWqxJoSBWrOeolVfS77QVUe0023XlEAs3Uj8IOWnUC3cSKar5isS3oz0qhWV8zIQIIKOuJXITH
 dg8+vwJSD2oeoNF3Kay8lN9050UsjoEacbIu9zmR/biHaubPKWClxotnf97NvIvV5Sx1IJWgQ6f
 7mlx9OqznA/cEnBHl+S4/vWSzGGkf5qmZB1mBfwEw6IPlJJaIXf3z54m1NqWc1+nPsoJyj4d/qL
 g7qEctxa0TSpColJT4Z+WLNt27FSEDNpHrNRjGqDR86JqsDqRBYBjDhiYhnOjEQA0tT4j6NdqI4
 ZjUNP1Cz997cOD5Id7V98dtwvuzr4WipCIm5ymJZEj7yEkcBSD0n1PWzISMuYChwG6vcgSdpsJd
 zZnNSCR5K/NQp4D8BNpl4DMnP7oEZyMrsl8DU/OB9px/HcVSkMq47Q9kNg8lnWG3esz116c6Arm
 GFOo2MjlWUyYZVk7LWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX0xeY9PaDIRIr
 MtsB0SeNfb8BA4NIId/H9BjO5nDZL440eShos24fnfMdnGXbfhAoQs+sleo2wpopcHeeGrhEYFG
 AMgg5jL8suWaY54DCmzQ+bYS7foqwiY=
X-Proofpoint-GUID: uKJAXMg-FxNnTPrmSUXa5mszi6lU-jTX
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b192a69 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=k6c8M_-fM2IKiNeslX4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036



On 09/12/26 3:19 pm, Alexandra Winter wrote:
> 
> 
> On 09.12.26 10:34, Mahanta Jambigi wrote:
>>
>>
>> On 20/11/26 5:13 pm, netdev-bot+sinfo@kernel.org wrote:
>>> Hi!
>>>
>>> This is an automated message. This series looks like a fix, but its
>>> commit messages seem to be missing some information:
>>>
>>>  - How the issue was discovered, e.g. hit in production, hit during
>>>    development, syzbot report, manual code inspection, LLM or static
>>>    analysis tool scan.
>>
>> During a code review / static-analysis audit of net/smc/smc_diag.c,
>> while reviewing the SOCK_DIAG request path. The short-request/diag_ext
>> read was flagged as a potential read past the validated netlink message;
>> it was not found by syzbot, and not observed in production. (The audit
>> was LLM-assisted, in the same review pass that produced the SMC diag notes.)
>>
>>>
>>>  - Whether the issue was actually triggered, or is only theoretical
>>>    (e.g. found by LLM and not proven at runtime). If it was triggered
>>>    please include the symptoms, like the stack trace or kernel messages.
>>
>> Theoretical; not triggered at runtime. No crash, WARN, stack trace or
>> other symptom was observed.
>>
>>
> 
> Couldn't you craft a broken netlink message and prove with KCSAN or the
> like that you are solving a real problem?

KCSAN would not report this: it is a data-race detector, and this is a
missing length validation, not a race. The matching detector is *KMSAN*,
which is not available on the s390x test setup I used.

The path is reachable from the code: __sock_diag_cmd() only requires
nlmsg_len >= sizeof(struct sock_diag_req) (2 bytes), so a
SOCK_DIAG_BY_FAMILY + NLM_F_DUMP request for AF_SMC with nlmsg_len = 18
is accepted; smc_diag_dump() then reads req->diag_ext at payload offset
3 from the skb trailing bytes or tailroom.
