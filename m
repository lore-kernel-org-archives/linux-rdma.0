Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104575;
	b=leFoajlRNxdY08O/0a7+VEf6zG4BqgxJbeFqTvNJ5LodleVUKhGAqazMnqab0BvHWMyw
	 mplDveR+2uw9NtiKgxc66DRaaD5mnqeX2jaECl2qjthr3HJIVS9VF6TZLHrvk8Jj+N5LA
	 onaQ+OEjL10dKLSksa6Ki1N5hcCUQACuReO19trFU4S63u7dHla/SP/925/YcWxqwLZ1B
	 KCP6oWchlgbjVSUci0NYktqewrSyHRlDgxpZIW/xKqD1cu/ggIUiqG+7oG6iZNdUSxVpW
	 +mYB0ySBYk/a4zzhx/uAkQ7ea7AjwyiFPGWiskPcxrBzSicv4sSnCq0of3VtizXoVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2+VUHw0Abwis8x8JPvZXPP6hfyb3Ck+lSslvjL3/kpY=;
	b=v/JSIHB2LlfazHt9jnmfnqJlRSQKkzV07K+N4EdYe/wXKLO3/O3MKELBDs6Ms4vzG/Yh
	 V9cjvDxCZeOL61c005yKpgoFR8G/gZqov8l0w8wi2WQGs7Gy4/u87bqMVo1TRozol3SlK
	 xKEQqHbWacH5rn7Ico8tsFSwPKDTeo0H799DbCaqfBT+NUIHN0cTCTI8lnnWs4nOuK9Qv
	 pVX7JYYSpc0ilB95KFVLBE3+wUrcO2S/XYiGUAbp44UYyyupCJwJArSkuz2yvNq4CYQnL
	 B+dxRp9wo+SqY/WsEsnl00vokVlI34QiCnTCkcIAbDZMCWJN7g/pKeTT3mE6qqvMgZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Iv8mGlsP;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439A8606A31A;
	Tue,  1 Dec 2026 05:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Iv8mGlsP
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Yk783200854;
	Tue, 1 Dec 2026 05:56:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=2+VUHw
	0Abwis8x8JPvZXPP6hfyb3Ck+lSslvjL3/kpY=; b=Iv8mGlsPzRAI7uXvXC/eT+
	ScZ75iP/V99Sfvmu8jW+u6IKOVxmuRh8Xyn0wf6cFYsPinyVWrVrTZS7Mr83fdE7
	ZjPEtFpp8r6BWLcc0pbv6FbB96GDqI7PwWpHLa55XSUKXH1C/bnxEdgIYxWrg4dr
	5L1rtprgca3Nu+oT+p2y/J1YkPVMmA3Ct4zpNrhXL1rIzi5zSnrozkTs0vSw8x3i
	5/WiqaTHASmd1YdC88yNVpg1Kp2ih3kqHF1HYbDnSxLFdEFLX8CXPgCJP3LCKhf3
	CkslnQ/ehi8+MyrfCbEwIZxCL8c8lQ5U2y/ZhcLggSsJ/KEbMlSs/rLyfIs3kL9A
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt38xd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 05:56:08 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12JI62185993;
	Tue, 1 Dec 2026 05:56:07 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvg1br-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 05:56:07 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B15tDKJ12321330
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 05:55:14 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B97A15805F;
	Tue,  1 Dec 2026 05:56:05 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C82375805A;
	Tue,  1 Dec 2026 05:55:59 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 05:55:59 +0000 (GMT)
Message-ID: <82eb459d-bf06-4f20-acab-398bb2e00562@linux.ibm.com>
Date: Tue, 1 Dec 2026 11:25:58 +0530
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
Subject: Re: [PATCH net] net/smc: fix sock reference leak on abort_work cancel
To: Paolo Abeni <pabeni@redhat.com>, netdev-bot+sinfo@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
        sidraya@linux.ibm.com, hidayath@linux.ibm.com, pasic@linux.ibm.com,
        horms@kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261124073602.2341904-1-mjambigi@linux.ibm.com>
 <179550622759.3294.11500155506194750683@kernel.org>
 <73a9742e-1f4f-4ede-a389-eb1601525927@redhat.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <73a9742e-1f4f-4ede-a389-eb1601525927@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: NaTuyPFFg51rC1krotqxvYX2Zyx7kV5U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMiBTYWx0ZWRfXwpPHbR7bfs/k
 Z8GEMRBQtyQo8O36ZQj4ugYnOWNhRE2uW9n8Hl4Zs+cnf19a8Esr5Nzb4MfJpjU0TjJKIS8kopM
 tEMi7k/9FsZ/RxLE37NLb8Ga5UP9avLdSGzA1d6fbDivW98vXQ3jkEg8vzvzZE06QqqeOynlqU5
 4z1Jro7IcdjSro+uiaegI6iZj+RY5fCMHj7K1bVsZtKB+bTrhFTasYJU8t4NoFnmYBBONdBFwyg
 npWg9CZ4EuQpD03DOjkf89N4N49nkUjZLzDRJRQwv6YJvYIn/rADQUNOWCtzSD7QqkNVqieliFE
 07uXvQ6m1kyIqmyzz9wlID2xxwr++NWXD9TUhcDn/aC/KHTgN0smtdYuwx2LFvAatzvlQLyPugA
 g3/g7XdCt9HeMNjwCZhwjL8N2CfMyTaHaIccEC/IjIHnSdvrOnpcVOA3eY+aaRtPx2xKoIuaKh2
 DplUpQh9MtwtBb8D0ww==
X-Proofpoint-GUID: SbdA2mSX6AJ2pqDA_UqXlFqUkJMfzk9-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMiBTYWx0ZWRfXzvvxiL7/1ri/
 PnueFeCwYcqyxUgHe3TIvHcwbw+1L/dmcX23V4LfwlD8RQoFAYSAR/ZFdJQtaCJGwL7p3EqKtNW
 RgVzFrQ+GeZ1E82c25p1xKmlxQ/vwao=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0e6178 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VOtln3v40JiCmP7GFHIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010022



On 30/11/26 10:58 pm, Paolo Abeni wrote:
> On 11/24/26 08:43, netdev-bot+sinfo@kernel.org wrote:
>> This is an automated message. This series looks like a fix, but its
>> commit messages seem to be missing some information:
>>
>>   - How the issue was discovered, e.g. hit in production, hit during
>>     development, syzbot report, manual code inspection, LLM or static
>>     analysis tool scan.
>>
>>   - Whether the issue was actually triggered, or is only theoretical
>>     (e.g. found by LLM and not proven at runtime). If it was triggered
>>     please include the symptoms, like the stack trace or kernel messages.
> You need to answer here: this patch could be net-next material depending
> on your answer. Lacking that we will opt for the most conservative
> assumption (net-next).

Sorry I missed these earlier; I've now responded to them.
