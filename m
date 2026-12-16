Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398578;
	b=zAHG3FAdLILJtGOf76NGBiW8wdGm3lct/EV0yLpGvPd242XktraZN+oGOLNRpKMaHC45
	 IcYU79r+GA0tvdntSl7y6hiku+k7RDB3ZHMnQbVpimm4dMFCNg3QMMPia+V+JQKxu/YCc
	 Apl2ZaisgX/2BehGsD/wlvJHdYyr/80iHV7YM1gRQma7+BooU8VQ23vbL7GmLgjGPavOR
	 JlnW7BL/IR0XQMjTuopGRO/ClavPI6Ie4BHBsZD0rwqdP9lQ1KCQCepXUz0CzhxuEhlPp
	 GyIP+fooQj/YDkwLiQ5e1wlYiVr/JiQXuoI6aYQxtcysRDIC/tEPaL2WI5YQM0utcNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=63AXymBQp6oTXu8I0sNT9PW2rMwsKgY0cG5ysD5Qygo=;
	b=jebrHoVOpx0PCqKUdnyL6TL2Vngmeod4nj08IZ+fdxnDctpAZDvQFx28M63mMAvE/50Y
	 XSVXc6qqm625qYk3GzdCa5OxaZrO8D1J32j4K5Z0VCMc2dPLdf2uz5QHoh83j7aN7HSTL
	 Cpcckfm8a4u9A1IZFZImU9vykm78OmWeyHs9N2y/qQxzkw9onoDNZiBmk8+mkvYQD0nJR
	 Z8DYpB/R4LDyyTPXgtk+8cd74RiRkJGTu88gLaH5eueyJNmsOmF+ZVj0iGY8sG33Lnkke
	 7kXANCp+pcxr6OMKgmBXOAqO8akm6HVf/9tTFUy+LkO60uz9AcCDKh1unjjAT2xUnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aYmrF49J;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879B7606A31D;
	Wed, 16 Dec 2026 05:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aYmrF49J
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20Of12395883;
	Wed, 16 Dec 2026 05:22:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=63AXym
	BQp6oTXu8I0sNT9PW2rMwsKgY0cG5ysD5Qygo=; b=aYmrF49JrXNGDJa6ZgBsJr
	WrF/JgkfOSRvPsuI5HnoHbfnU+uLjwVo62zQvsH3PbbWXaL35zU6MX9uSxDM2nX4
	BiMPm1fTDhvHcVm9LDwoO5OyZvRKzLeSC7yeM8ukMcagopq05KpCaSexN8C3mmz8
	5XutYrXOdc/EaHYyFkp22l9Fr1xhlI1ejnzPX2ZxZc3sm2PTdZHHuMqhAZg+pExl
	fcSDGlV2BiZtatMtRwYfv0/Fyvi0giiqlFzALtATOQ4CbKwkMuCwMB6urP3PsxLe
	LQDxtZLCzor+yovbqLcLt11m7rdzVabw6861a9YFqdJ0rjt03ULgYEFcegGW2EkA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmknfd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 05:22:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nXbC2257625;
	Wed, 16 Dec 2026 05:22:53 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jkdcb9d35-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 05:22:53 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG5MrJE36045562
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 05:22:53 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1EE5858059;
	Wed, 16 Dec 2026 05:22:53 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB03658043;
	Wed, 16 Dec 2026 05:22:51 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 05:22:51 +0000 (GMT)
Message-ID: <367f96df-cf4b-4f64-8132-e62174609631@linux.ibm.com>
Date: Wed, 16 Dec 2026 10:52:50 +0530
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
Subject: Re: [PATCH rdma-next] RDMA/rxe: serialize the request queue peek in
 get_req()
To: Leon Romanovsky <leon@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
References: <20261209083010.315263-1-mjambigi@linux.ibm.com>
 <sashiko-outbox-258321@kernel.org>
 <723b86b6-59c1-4cf6-a40e-5594e9b946a8@linux.ibm.com>
 <20261215192548.GF32164@unreal>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261215192548.GF32164@unreal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b22202e cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=4oujgZHn7FTNyxmC4QIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Y2HcGSf1Kh4A:10
X-Proofpoint-ORIG-GUID: NU8YoYD4XoZkcoLrumgbxMIg684vcAkE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxOSBTYWx0ZWRfXwp/zMyoWHAbc
 +N9joNs4nCtJxKr5mO7S8KfHrNWXBe/cTFXcqYmvCF5YsS4biC5J7p4q4/vJccrqnN5fQ4oLwAs
 txt0e1xL6J7c/p1z6aogWfJ4s/ymBXE=
X-Proofpoint-GUID: NU8YoYD4XoZkcoLrumgbxMIg684vcAkE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxOSBTYWx0ZWRfXxHetGQl32LQi
 PWD6opYKiNuIRhH35TsF+F93x5hWy7OmhgcaNW4RO+H7bJ74ij/SIVw4eFF+0ONesZk99//GuDv
 M7jf/sTyWU2ks2w+bGI/LpHuQ7b/o8F7vS2F6MoZPAjHd4IOpKICDEqdarO0zEyKcWfQywb5K05
 McqI3ke631G7raPONWhmfhN82Td5AT6K/zuo6ieF/6+rK8fgwzMEbhWx7huh3hHyE7A3OEdaxT9
 aLIsNfHhvCeEJ5YlmVen/tlMhAgbqgxoumKWvOSvgNvuuv6Y35PyuKgA8ExDnF+wt1EzoArrebL
 n2gkF93yXFxIrC0tin/WAojIvjUNK8u5iHUOkD/018+GTplPAA6e7uCxxloy4zoHAIgZOXRKSup
 z+y8F6IUK7bq+qP+6ty/oHTY9K43TuR89IpAE90Yj9TP0F2Ae3tQM3ZcjsFIyVf4C1jHt9uThWH
 RBqf9z7wu3ySPr7Kdmw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160019


> There is same patch in the ML.
> https://lore.kernel.org/all/20261209131052.1265957-1-omermetekaya0@gmail.com/

Thanks, Leon. Same one-line fix — please drop mine; Ömer's version is
fine and I see it's applied. Nothing further from me.
