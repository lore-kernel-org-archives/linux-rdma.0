Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803653;
	b=gSAtkTB7AmKa2tMAu+ilX1Y6HMSQ5B381WzoERpfzbwSscjl+qLHE7YgZyyn0/2rxe0O
	 mEAUWYcBnH/vbC5xsQqjjCnrS4ugSFu7FPcDPRUbihZVJeZKNQjq73/+jIUkoxyPMS1+G
	 dJNih9T4lztqN1EspVG2rd5uzee136liGXmTOcuUqd8xsYyhdktcSmEB0/hVIw0PSz4DK
	 xirek/Tx8G322UMbkMJ3hvYr7IStfLNq2U2ZNZI01SV9wZp3gn9jrZB+/cDug6PpTcLBd
	 zhdlNTKLak3NqVmeqjPqGjHGrX945vFDEorknQ4BX+vhmNVAy/0akEgO3Vg0LDX/CXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5s6ul6sxxZt3/a2Dj3M8kCwYBEJRSRITaFMahn6nQOk=;
	b=PNmljXHgP564vdo8BZCfHDjNvoQdjX7Te+uzDaisuO5Zf5grJ/p6Zkljtx7XswYBbRsZ
	 j91ZjLYRszbeLsB8seZ1O9tYRrh6DYHehu9IjB2VYx79m9zzHek59ka7AcnmFYxK45X7X
	 /WLOe8sdmxCOaowvRl7WBy40kb0B0Ulxh4r3Tjz+JC0bwjFJK/lZk1r1HDiu3qEZVgGlu
	 CJugefl9nrc3eYa/65uFVTB6rDhgMxnWorMKcMRYrW1DrOm78ureVxzaCa0QbVRzDIveG
	 5BUWOtl8tGIkwZ38V46l9KHJaMXPYK17/zy6RuAVHx3ytRMZP2KqIG3+4eHUyJORPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=S7pIRN6t;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C75606A32F;
	Wed,  9 Dec 2026 08:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=S7pIRN6t
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980CgR1532794;
	Wed, 9 Dec 2026 08:07:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=5s6ul6
	sxxZt3/a2Dj3M8kCwYBEJRSRITaFMahn6nQOk=; b=S7pIRN6tFiZjJtEMydd9yX
	EECtscAHhAzi0UmG0XkOLXUCoKPyWAOJKT856fWiWPswwKJkIMafkeIw1M4vHzZF
	02UBzl67yCYbOfk27Tn8fKkYzAgEkBcGzyAbETHUVF9/VuWKMu0rMjzc+S5fWI1H
	Cp0WUN7Bwruuiuqt5RRuVbWy4oCSmWVo127FM9mlyBlhTYUpns6pKm0C0qaHN24N
	KZLIYvKvIMhyr4O58uQhr9lVbJvrAcmUg0sICL8C31ddALwK5Id9VhuiXPt5U/9g
	Wxbf2rtgFn8Ywp3eRVkunBWMvL51VmIpQzqbtbhR7PsLEXVh+koOvd07qwc90a4Q
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qtj3e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:07:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Ykas065260;
	Wed, 9 Dec 2026 08:07:31 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84htav-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:07:31 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B987Uqx65667412
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:07:30 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7AB8A58056;
	Wed,  9 Dec 2026 08:07:30 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8D9C158052;
	Wed,  9 Dec 2026 08:07:29 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 08:07:29 +0000 (GMT)
Message-ID: <69924ede-25f6-4f03-97be-d27a9a3d3076@linux.ibm.com>
Date: Wed, 9 Dec 2026 13:37:28 +0530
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
Subject: Re: [PATCH rdma-next] RDMA/cma: handle a concurrent device removal in
 rdma_resolve_addr()
To: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261208100505.2399032-1-mjambigi@linux.ibm.com>
 <sashiko-outbox-256176@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <sashiko-outbox-256176@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: p4yPWu16tPzv8NVl4Nd2nmR-yBEekYXO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX6CpZfyumhoJp
 Ftfsc3feTPKp74xX02Rz8IKYE2rDNvT3sE08lhZbUKWrofmdMOQe0RhZIKPsMiKhxr0VWuTJndQ
 GnPosN0AqRrnyYCmW3dfUgVpwtueydYpHjdH2viL5bGTLUrfQTiA2wv9uYFSHNvBtdjkulyN8fM
 zvuzslDiPoyOzb+xierp0P28vdZqpXugkjqbKSCCXPpll+HbWAhNTooSBWlc+AQZTd5tj+6hKYd
 cDPi74XrHB4h0d+y/pRcCd209MtaA/UIjMeBDi2xHLbhGFHLVgav8cOkiboLpGJGldD3HySt0Pe
 unpGFx4EX/40s58ymqc0kufNKFT3pqjjaSL9yRZfAWab9dWQFpNjFAGkrgijbxIebXHsBQAVxye
 +Nf9f24yiKvtXDLQFV6cNk8O/+6DwzLfNGwgjznqXWMA7be3Ody77hedv6566s2WyTVzFvyIrO+
 qGRgsHXQbN27kvmYGyw==
X-Proofpoint-ORIG-GUID: p4yPWu16tPzv8NVl4Nd2nmR-yBEekYXO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfXxyqU7jmrqd8i
 lAlVGU4BTeiN9TyhiTAYcPi6Mh1VO3b0HHgtFBUVRzkipFatNcVYR+4OBDmvsgQ45VU/LDE5V5V
 FGnhOx9pCmKmmt7hWAcE5B5dRxD/BB0=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b190c44 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=iHGTVQYoo_5Z3R3qebUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028



On 08/12/26 3:52 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] RDMA/cma: resolve_prepare_src() masks UAF by accepting
>   RDMA_CM_DESTROYING
> --
> 
> commit 132b985dcebb758fb59bba1ffc8263898ecd4b56
> Author: Mahanta Jambigi <mjambigi@linux.ibm.com>
> 
> RDMA/cma: handle a concurrent device removal in rdma_resolve_addr()
> 
> This commit updates resolve_prepare_src() to check for RDMA_CM_DEVICE_REMOVAL
> and RDMA_CM_DESTROYING when transitioning from RDMA_CM_ADDR_BOUND to
> RDMA_CM_ADDR_QUERY fails after cma_bind_addr(), returning -ENODEV instead of
> warning and returning -EINVAL.
> 
>> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
>> index 337a49d1acf72..341017fb6f94e 100644
>> --- a/drivers/infiniband/core/cma.c
>> +++ b/drivers/infiniband/core/cma.c
>> @@ -4117,9 +4117,23 @@ static int resolve_prepare_src(struct rdma_id_private *id_priv,
>>  		ret = cma_bind_addr(&id_priv->id, src_addr, dst_addr);
>>  		if (ret)
>>  			return ret;
>> -		if (WARN_ON(!cma_comp_exch(id_priv, RDMA_CM_ADDR_BOUND,
>> -					   RDMA_CM_ADDR_QUERY)))
>> +		if (!cma_comp_exch(id_priv, RDMA_CM_ADDR_BOUND,
>> +				   RDMA_CM_ADDR_QUERY)) {
>> +			/*
>> +			 * The device may be removed concurrently while
>> +			 * cma_bind_addr() attaches this ID to it.
>> +			 * cma_send_device_removal_put() has then moved the state
>> +			 * away from RDMA_CM_ADDR_BOUND; report the removal instead
>> +			 * of warning.
>> +			 */
>> +			if (cma_comp_exch(id_priv, RDMA_CM_DEVICE_REMOVAL,
>> +					  RDMA_CM_DEVICE_REMOVAL) ||
>> +			    cma_comp_exch(id_priv, RDMA_CM_DESTROYING,
>> +					  RDMA_CM_DESTROYING))
>> +				return -ENODEV;
>> +			WARN_ON_ONCE(1);
>>  			return -EINVAL;
>> +		}
> 
> [Severity: Medium]
> Should RDMA_CM_DESTROYING be exempted from WARN_ON_ONCE(1) here?
> 
> destroy_id_handler_unlock() is the only place that sets RDMA_CM_DESTROYING,
> and it immediately calls _destroy_id(), which drops the reference via
> cma_id_put() and frees id_priv with kfree().  Neither rdma_resolve_addr() nor
> resolve_prepare_src() holds a cma_id_get() reference or handler_mutex.
> 
> CPU0                              CPU1
> rdma_resolve_addr()
>   resolve_prepare_src()
>     cma_bind_addr()
>                                   destroy_id_handler_unlock()
>                                     id_priv->state = RDMA_CM_DESTROYING
>                                     _destroy_id()
>                                       cma_id_put(id_priv)
>                                       kfree(id_priv)
>     cma_comp_exch(id_priv, ...)   <-- use-after-free
> 
> Unlike RDMA_CM_DEVICE_REMOVAL, which cma_send_device_removal_put() sets
> without transitioning to RDMA_CM_DESTROYING, observing RDMA_CM_DESTROYING
> means id_priv is already being freed.  Silently returning -ENODEV masks that
> use-after-free and can cause callers that clean up on error to double destroy.
> 
> Only RDMA_CM_DEVICE_REMOVAL should be exempted from the warning.

Yes, this is correct. Observing RDMA_CM_DESTROYING means
destroy_id_handler_unlock() is already on the path that drops the
creation reference and frees id_priv, and rdma_resolve_addr() /
resolve_prepare_src() hold neither a cma_id_get() nor handler_mutex.
Returning -ENODEV there would only hide a ULP that called
rdma_destroy_id() concurrently, and the state read itself has no
lifetime guarantee.

v2 handles only RDMA_CM_DEVICE_REMOVAL: it returns -ENODEV for that
state and keeps a one-time warning and -EINVAL for every other state,
including DESTROYING. The state is read with READ_ONCE() instead of a
compare-exchange with equal arguments.

I also re-ran the syzbot C reproducer on v2 with the temporary
msleep(200) window: it completes without a warning, and a kretprobe on
rdma_resolve_addr() shows -ENODEV.
