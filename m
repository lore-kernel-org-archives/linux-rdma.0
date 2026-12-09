Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808861;
	b=ZclSrnQ9+2wV/rosxorfsb/VVFJ0R/WL6CONC91PY3AlPMpKgtBoFawSbOvPt3lQokJu
	 vHALWXF7sPCv1xy6Kdubs5WE/YcwmcyvyKADes1RNU2Bvs9Fl+1vGFOOXGXPQMQ1a56ok
	 m7iYWozaA0xHMIb6tZnhXd5blcr2IIhDQi2nOcUyRB3Gi4ylRJLVMSSqYSwBo+iqFPQlO
	 PXbl17gTUtW3LkI2T5a8LKKOcguPRdT54pbxvftLREgq0gaoLqac2OY4ogiNrP3VaJPT1
	 PAi7cTW0FWBkypb7tugMCYEdU/5885xsQmbD9p24n2SnJVFUDnM+HPp3XF510/iF4Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=epuKQJvZL7oeHhEXfjU6csiW0tLgs6ArkHtyJ5F02Es=;
	b=aYw4/YowpjrrPy+4jYElTvyHT0f0QoCBLhhJwo/voThRWVv1NW0SrNxDvfM5eULwHg9Y
	 p6jCHYbLtw65s331v+JlR9L2w1zCzyL5b/NZU5OBu1KBo6LIEgW7u9f12Pri1yayE5m5g
	 llk2hDqHSUeTii11uy/IWXAHCY0HXZsDfYizE1Z/1Gu9MdKogKm9yjGjBF7/Vm2WiJe40
	 19A462muFpigUvCqxVInZnyN2immfFrQVfbLSTc8dSo8n8sz3salNVcY/eJkqdJcCcdm1
	 wRogf6NHuvi7SgS5lKIbg47V4h5EqrNfTfHv8hPuKnFCf/djJ7luQsLIwycPZD44S0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ltsjcC10;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EBF606A31D;
	Wed,  9 Dec 2026 09:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ltsjcC10
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980J5v3181044;
	Wed, 9 Dec 2026 09:34:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=epuKQJ
	vZL7oeHhEXfjU6csiW0tLgs6ArkHtyJ5F02Es=; b=ltsjcC10IHO9kZE0JUZVfm
	lAeMc3dn7FTmQ6vAUZGdKIAePThrU+ioKjTTy/4ko+34IvcoqiYgcsabHfZK863r
	r2tUzctZr6UbJgempX3AfP54Lbym6rzJvA31Ulj9xE7YogIXCJfKNn51sJwlBLj9
	p9HSdJkSFORLFTDKvW2Sl7C4aBjauXj7PJIIY65U5siSfdCRnI0HfrIBY+zQqp8o
	1h4JosOvftG5LGoe9aIk+ya9SwCp+gGPf6/4g/nmbnfVllUonzcJeYzYMa0eVjSR
	gg2fPcd21WHhjPcp9cwbdgQWiypTEBcFVTi4D8kAoa2kuue9bUrfS7tc0AEx8wtg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uewmu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:34:13 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YqNX456093;
	Wed, 9 Dec 2026 09:34:12 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j68ru3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:34:12 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99YBSe9438046
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:34:11 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9AEFC58055;
	Wed,  9 Dec 2026 09:34:11 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 732C95804E;
	Wed,  9 Dec 2026 09:34:04 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:34:04 +0000 (GMT)
Message-ID: <5c2c45b5-6393-4fe1-9ac4-31a60105b648@linux.ibm.com>
Date: Wed, 9 Dec 2026 15:04:02 +0530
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
To: netdev-bot+sinfo@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com,
        hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org
References: <20261120113708.3950966-1-mjambigi@linux.ibm.com>
 <179517500688.3291.13559881517966104725@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <179517500688.3291.13559881517966104725@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX4bWO6NtcyOLU
 wI2CHCdacEL9LKxecWG8ZqorML6ZbqvWKETKF5bGsUgFnzsoN+4HlN/XNmy1PnlTA78c0eom/RT
 ykBTrVJF68z1cBkMfFiPUTmkpbzosVRLkwc0Bpj3BsbIYK0Cn0093Oaxwrazk7OIxOYTuVyyaNI
 lTuhXbKJgAI/LXv5i6063TDVdx85Y8nGSYEmVe3Q48QDIKXQ8qafImBR9NWnt3fPuWB6Qo9o9to
 mSEteS5VBBfPq1vHiI9/k5/Mj92mQkOlC2O4g4MvjTSTjZavilU+kAlxfeRycie1jWlvJoyTE/s
 b1DGv9n2MhX5SN2j8JPxo36ie/eldFX75lUTiaeTYJu+Oosy4q3lHhjm1AFFz4mrBSedAtg9t+G
 A8C8NCS52YqZjkJZAg2ohX57d0XXIc0qwLGHPN9/Jj6VWDnK5T0YHcoZc0CeU3/vMIvLagSDURf
 nuRvqteF1nd2looZ6MA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b192095 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=FduPDl0pxOQpwSqxSNkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: MUfjhJ123m4iYXINBHjDyky05oURjNWl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX2w/xKrom1baJ
 PGwBchw2WePblve+yMUYY0NGbxEi12LURiRADLho/spcjDINFouFxFCRk3JNX2qX8S/PU6SnQGd
 CVVaqfvx925XgMN9hN0+KzSiu1NlqVg=
X-Proofpoint-ORIG-GUID: O-ph2TO_tipAZV3U8WgzL83FckAUu21o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034



On 20/11/26 5:13 pm, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

During a code review / static-analysis audit of net/smc/smc_diag.c,
while reviewing the SOCK_DIAG request path. The short-request/diag_ext
read was flagged as a potential read past the validated netlink message;
it was not found by syzbot, and not observed in production. (The audit
was LLM-assisted, in the same review pass that produced the SMC diag notes.)

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Theoretical; not triggered at runtime. No crash, WARN, stack trace or
other symptom was observed.

