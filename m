Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097512;
	b=LnP+CgNhKtXDq4HTLhnLTLFbaFkSKkXryar6sQppyY3F4Efqe31/nF3A7jac4Ueklc5z
	 qkAkMS6yFvH4Lbzth85l5Ubb7B77F/BSuvuRMxmEVuIWJBgg93+5Cs2KsKCBu0hVYr3UH
	 +4VarhKvRNavdf3tRX+rLBSRLWk77vSN5I9Tfy7GwdldEluSmKwCxsHPAwnBU/6HzFFP4
	 Ue5z7TQRIgHV1z+cLQRukFSwzbH1UmH10asJZ0/n+Mv+uPx/Le+zm7he92Gs1JPw55pS4
	 +2MvY5Kql9tb432V7a6sTRQ10YkRlsZkV+nDtfEccqqdXzTFuhEUHt0QyEVYmAQBgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lAoq3eTOjkR2Wdz8XF+fTKHKTjSEoKlNPtLHsMNoMFc=;
	b=xfjz8/MLMB2z/rGCIbHXcLinA45rymAlRdg7GcJj7IhBgFarylRj0SiHwsYg7vuf59eY
	 73gNBzm8/hLr9iMId8Wx7ez/L/y8WIyD8xOrHjj7taZHJSmfEnDAwP0lvkvxb6Cxyqpru
	 fVLfbUz86YyBqIjmZ49qKdu5udSxRXaW/fIxNBdCuDB0ONjvlPCrLo/z/eqIOE03Ut1D3
	 peZQaZb2zbq+7UPAb91M8Jez5GGrN40t3sYrTibzUJaKCGUbG9ODzY2K6jdh9ULVAmR6Z
	 TqaNboqPFhJzQ1sQInYF0lWofCop+9+144Typ5PX2jK6bHRCHceD8oHiPyKK97AYFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g4Z2lk21;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340BE606A31A;
	Thu, 24 Dec 2026 07:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g4Z2lk21
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UIKj1461803;
	Thu, 24 Dec 2026 07:31:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=lAoq3e
	TOjkR2Wdz8XF+fTKHKTjSEoKlNPtLHsMNoMFc=; b=g4Z2lk21Y8Rjy7S2/UF5IA
	+Eqj1rZ9Q9/S+WcYgGQ/SW+GxLu0OKGupFCtZP07Aj5lTVbO1lnHEmTqzOtFU21n
	4mhI6fWOHEJz2XEWAIhm1V1ZXk8gzL/tKTlHkht5heq9TnxfUlMLopJLkM+fxwCg
	RpNKIR/kRTuTE6v+WeqZxgRzyTkVA1qrPjbPZPeWYhivSbL3svhUT9W/izhRGMxW
	FlcS3uKNpIGKlJU7uWEdNsBSceMf//JERE6dd2mQcnCHWfq9pkoXcNmfcXbx1unG
	kwwaHxXR/wjoEJNJI6gnOK1XXWNPqio8XGVdBf1CnS0W+VpDeecxWEX4afmOVKrg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkn4aq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:31:50 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YOAb3366444;
	Thu, 24 Dec 2026 07:31:49 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g5vh2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:31:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO7Vn3X37356278
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 07:31:49 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11A2058055;
	Thu, 24 Dec 2026 07:31:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A36715804B;
	Thu, 24 Dec 2026 07:31:44 +0000 (GMT)
Received: from [9.43.108.104] (unknown [9.43.108.104])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 07:31:44 +0000 (GMT)
Message-ID: <b18c2157-0d21-404a-a499-b386b87cabce@linux.ibm.com>
Date: Thu, 24 Dec 2026 13:01:43 +0530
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
Subject: Re: [PATCH net v2] net/smc: update link references in
 smc_cdc_msg_validate()
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
        "D . Wythe"
 <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: KfST_xWnQ9eErYi0sokdpQdTwWOwxEga
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfXz7kGIft0Z/9B
 m2EvhJjhh27eZk4mWXrd0g0iCgrwKJUQfOiGDF7ydQRhpGsyskCO5JJ7DuhW+YZfgWD3sxM2xw/
 4ILqQ57UQs9unHofOtvZ1UVmnyjonzA=
X-Proofpoint-ORIG-GUID: RUJC4_vD72f0LrYmxEsb54rOvEOpXD28
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2cca67 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=V4zo2IF0AAAA:8
 a=VnNF1IyMAAAA:8 a=fYYcvnS7poEBGmfm-38A:9 a=QEXdDO2ut3YA:10 a=j5178LSCylkA:10
 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX8L7p1ni6fInJ
 Fbr1mUCr5AKBchrzTgaVewR1XhN4QNADg/8jthkE4NbW6sk1e76fOUu65DH9zMVuRnEWti7nZHO
 Na92+QA+oHilrAsTnps8GxCgITlgGOlTIk4ukBGrevOrEakwHuLLm0cmVc1fKElAQPOmvorQzB9
 wzs409Rwz294BEa0IrE3RCnooEbbGV0Uae54BOYGB2KjT6rJDAl9mr8Zl3CIlR109ks1P6bdRVT
 uuWeyR29WPIs6nYkacji3BQq94Bd47+B5k4T8dgvd5B5QQairuy7IXsYU/lyM99RhW3OmXsjm9P
 i0EVDssSAFff4EbNpYUbDZuAZKmbl5LU2dCCDHg9HhrMrzJ+B/qrH9GpZRHTf2VN3WEqe1Wp2dv
 nDfRDiwzFZP52PonUtpbUYLsb2TXrHzNPdEWBrqDUF91+XrI+0SzYo/S4KzPghNWY6/WVd0scQT
 L0o1BwDXehv3FZZzAgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029

> Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link access and clear")
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

LGTM.
Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
