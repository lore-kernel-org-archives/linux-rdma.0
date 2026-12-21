Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838558;
	b=fS20Q3j5c+siALsbznyPMT5PuLVy/Am1U4z7ttJvcjyIyHm1ElrNY3gQbKaZFTlOXuUb
	 FxfXUkKRsvtMVjbzD+d8rrbxtFml+pJmQ0v4kg1QYCy8NXfYir6Pyj8wZ74mwQMqtpgQX
	 KvmAYxUNQ057qAV9kogTs2dMW4DJ6d9AS+/tpOrW63IK3KIfKXT+fWiyB76/uda9BPWx2
	 /2alEFtxpt7aXmCcgcFHN0UdoqOpYmsSt2ezmxFxn/w8PY2kONlzSIE1Dtdb8vBo9AUHd
	 wG5PDplWEQt4RAqsnyjhkh9jF8jGCqiK1zk0nLqFZWatusJ/Jie1RQ1kq+9kNXzbPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HUmp64y73WyzPdXqShVcCRmT+QcPPf1gl8LEdT1kZrk=;
	b=QL1jd1ssk00yAu9kp71T5LAdD8qKDPsE9g4WaU/mOuhG3Q88cBzSkzOj1bNN74oZipPI
	 IW3mTeEYlxZff0WKS8OT9t/5tKdoHZ+YSfVp92WNb4B/bHA+m4zPNuIsco/Dn49a4tLPp
	 eauTNpjFcgvjRNj7dEdhHPdEVpotoGv/ZVapTkG30CSsPDvKgtOdTYN++pi4Y1uRmgUB3
	 FyABuygDvtIJz2aXPpvkC/DNmJ/ArbpcW6rcjKDin0joj27KOpeLHy8NS8CuPHnFHuJVR
	 LcXCQvVBg1LzW+H+vgwmpgvDDLs7UHj8qHSKu7z55ZDZ8hniaqMFzJh+dqHgCkONCYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ekDxtS8Q;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C83D606A31A;
	Mon, 21 Dec 2026 07:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C83D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ekDxtS8Q
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50NaE3096453;
	Mon, 21 Dec 2026 07:35:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HUmp64
	y73WyzPdXqShVcCRmT+QcPPf1gl8LEdT1kZrk=; b=ekDxtS8Qqu4Ec+WD3mqyWx
	ayrftaiL+BJScZ+PNgk2DuVTBYKj0ywShDj0jAthkza6hbUksGOE76BGqczboCdI
	AI497SK3u0BfVyor3BnzU8t4Cr8IWZGGqt/TdjZZKPfn7v49D+cqJbQ90ZWNpCoY
	RvxK4auLng2eMMthwGLWTHfEoA3yCazV5O2uju5X4h4veAkKkhcjy51KQuHed2KV
	EI3FzZzYj+D7nWu+6QSK7hULEPNCR+pcx0PuO4BGYYoIBImR8IVN2yBARGKwpcWx
	VZHO2tBlQ+m5iKJR1MIVtbdmmHMOD8Zi5Md8amb9XVGppbgFRooiP9AWbW3jCqOw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpkykeh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:35:44 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4adfD2159709;
	Mon, 21 Dec 2026 07:35:43 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvbydc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:35:43 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7ZgaR9831276
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:35:42 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F35358059;
	Mon, 21 Dec 2026 07:35:42 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B650758043;
	Mon, 21 Dec 2026 07:35:34 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 07:35:34 +0000 (GMT)
Message-ID: <7f516ec3-44a4-42a1-acbc-abfabfe78482@linux.ibm.com>
Date: Mon, 21 Dec 2026 13:05:32 +0530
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
Subject: Re: [PATCH net-next] net/smc: make the SMC-R LLC wait timeouts
 configurable
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, corbet@lwn.net,
        alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
        sidraya@linux.ibm.com, horms@kernel.org, skhan@linuxfoundation.org,
        rdunlap@infradead.org, tonylu@linux.alibaba.com,
        guwen@linux.alibaba.com, netdev@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, hidayath@linux.ibm.com,
        pasic@linux.ibm.com
References: <20261215053429.28527-2-mjambigi@linux.ibm.com>
 <179753967588.3147.1967061826145017153@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <179753967588.3147.1967061826145017153@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX0y5ngITm+0TN
 ka5Obl/wpxCUkdCxOgkVS3iisMCIxZ33BYze+3NRV+mMz12bxyGE7Lw1QXW6anxxjJLGd0tnGsW
 UXdfKp51PYuMj/1I8R9aAzPOIijad53B2jYUT1Ac1eZin2WjZ2jcgukXYY8fzGaEClFgDA2u9b7
 KCJJKAKPo6DMj4DqJporAyx+V3dhyz9XWpcs8SzGB/ZUfIG02djBIjpMpzjvdYgTD8kdshuvUlQ
 vniMfCeGrkr2tHzL2/L3lsdGxRuNVkup2xlhDRXGHQwQ40PB90t1mnTWmeGruFcGfdvGJKwtUhO
 r9U/i37q3yyo+Mgf8eN1eVoKLVTGZ3wFHC0vS4aAxoRuWqE9S+dmJpZPu2mHeMQKyRZXiEzgUc/
 C0C0YC6VQCoChZvMdaPIo8s6h3k4u9QQo5HvtiVnvL8hbCfewY25GRhdK28FepIqodxnu12NPAq
 GhKbpW8nCWB1Tvv71pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfXwqE1AZyCk6MI
 0SV2vyuPIvFJ4p3b21tmwpP5Za7gRzHJC9G7547QUHzTo/UGtAyHxAVdN1THDPnzkB2atYoj0P9
 AmDiSNjVCjOgB/rpFcuXtAzWNv0bWAs=
X-Proofpoint-GUID: AqpwOEFxnfVV7FF0rNAijCE4BpqXEtsN
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b28d6d1 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=26L_UxVmHum54WlV00AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: K9bu9ttxJdzLjXndwfKpNoLf-adxqkxj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210020



On 18/12/26 2:04 am, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] net/smc: mid-CLC CONFIRM_RKEY breaks connections when
>   llc_wait_time >= 6s
> - [Medium] The patch makes every LLC wait configurable up to 30 s and
>   caps only the flow wait in smc_llc_flow_initiate() at 90 s.
> - [Low] The new field comments in struct smc_link_group
>   (net/smc/smc_core.h) describe the wrong role for each timeout: -…
> - [Low] The new smcr_llc_wait_time doc says "The link-group flow wait
>   uses ten times this value but is capped at 90 seconds", as if there…

Thanks, all four are in the LLC-wait scaling that v2 drops.

High (CONFIRM RKEY vs CLC_WAIT_TIME on a reused LGR): v2 does not scale
any connect-time LLC wait. The only timeout made configurable is the
TEST_LINK response wait, which runs from the periodic testlink worker,
not during the CLC handshake, so the CLC_WAIT_TIME interaction is gone.
You are right that the v1 sentence only held for first contact.

Medium (global mutex hold times, per-netns sysctl vs global mutex):
falls away with the scaling. v2 holds no mutex across the new wait and
does not lengthen the smc_{client,server}_lgr_pending hold times.

Low (swapped llc_wait_first_time/llc_wait_time comments) and Low (1x
link-down flow wait not documented): both are in code and text that v2
no longer adds.

v2 will be posted separately.


