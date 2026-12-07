Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627557;
	b=1zPub6uX/wggB22am1x5+qbVWn1V40U/9DOmZYN7JVJEHfUXeo6fp412JF5OlhcOOVCG
	 +zJ57a9EdbnxkwaPfFncMnSi9fz+u5WUn0kib21Sk+PstvCkNL4WidTHc+1vT+wi21Twf
	 xNmJ/nrzIzscYbdDHFJiXZc4fvRgwzjz9YDlpHI+z3s4hgXIzmIqrierJNISLes15eaBr
	 OJgqyDW+nUhvo8BHvss1LRl+j26v5+kj1TgSILlD+hioAHUfelIkQ6reIusFtQpZr5CXw
	 Ag4wvbkq0weBLGxahTTffmowoTRidGkGndQj6EVQkumTF0VrHe/RMrJ/JxHGrbY7FPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zZN9n0zSzGplhPOOp9dVtSA1xRXqKeHqe7KVnSUxKPQ=;
	b=mlMaWcIJTr54vvlx4wsyGMsOfBvuVkIXU0uSD7neq6dQdK+KYPYwcBuNFl/dR16r27IF
	 V/nzkxUJPA+gsKYMkdL0ZEyrwYWROaoTENWcjs7bqaFMYIkvN8iUODPpWL+UDO2CHbSNO
	 a8fUjKvIDtiL9KoR7hOHtK637C2eE1w0y3FBG/eAa7YyeNM+1f6Y3x7qT/VQBzT7vJ6Xa
	 b/e9HsMgOW+F6HaGBeAJ2yd6BWZc4TTHsEYCvz34fevmA4NoLWFGZ/GI8VBP2S2t4giA2
	 tHE7tsDCfIjI5/Hgt1HFKlkDCmWE7aHOW9Utg2mQOtoebrI0iUPD65rc0UEfwQiFk6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=II8i5gya;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357B2606A330;
	Mon,  7 Dec 2026 07:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357B2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=II8i5gya
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770GBT209504;
	Mon, 7 Dec 2026 07:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=zZN9n0
	zSzGplhPOOp9dVtSA1xRXqKeHqe7KVnSUxKPQ=; b=II8i5gya/HkrFA6TbvBaQw
	YJ6NTQb/Ub4/3koKX1Motb4dJIH63hUyU7pEt8uT+eJAxA4nYJCubpOxsGMljc4L
	zS+sYbX5qfMifcaKYpo3U5U029WsY6mpTCS9Uo5UF/0kHz3BwePrzyDhgTUtpJnL
	5kwQCH4aiE+zUPm+UfdMpfY39eL+YNKnqqH5xKdP2NTh8k98i77W3TCu+lynzP/k
	tSDzuVyn51gNE9PL8Bj/7DXs/9rfpF+TF4wcRlEuuFEwBT54cNIR7d8bRlZs3jOs
	EiwHNpBkoODIOlQo3oCYBku+R5PLUjn+MuF/O00ckQMai2Y2RdauLuIuSYUZCJqQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7cs11-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 07:12:29 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nLaK997351;
	Mon, 7 Dec 2026 07:12:28 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gux11-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 07:12:28 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B77CQTa22610552
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 07:12:27 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BC5065805E;
	Mon,  7 Dec 2026 07:12:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ED4AB58056;
	Mon,  7 Dec 2026 07:12:20 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 07:12:20 +0000 (GMT)
Message-ID: <e62c8a0a-787d-4791-b5c9-acad50e57f3d@linux.ibm.com>
Date: Mon, 7 Dec 2026 12:41:39 +0530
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
Subject: Re: [PATCH net v2] net/smc: unmap the sg table when a DMA map
 coalesces entries
To: netdev-bot+sinfo@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com,
        hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261204055639.228261-1-mjambigi@linux.ibm.com>
 <179636416694.3305.5473995478225734389@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <179636416694.3305.5473995478225734389@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfX58kZpl7Utpmu
 Ulm+rx70kP97nJU+ZWOW0CwT4EVGF7mzeGx0iBu+sU9t9lVn7OFBVanQgfJUBnUbbphCi32DsEa
 qDtETSGl45gPPv5Layu8pt02kEazwOJnksuxC+sa7MnsRVwoo41H3P7JsgpEjSQ9FRMvOLp2QaW
 19EElLplJT9mTQM9BwoINMmW9Nl21Jon9g48POoc0snXDejFXkN/hkf4+VejHDrYTy61HtbI5vA
 0yMV5tDYzDEIeHItafEXxuSESns+Kip7zXDwtkYnlOu5NNVVFDDk47KMTX5mIEGZtjqtcCABXdf
 qbq5uZvAZz2XHU/9NOjZX5ZNOIgNe5c0/uly4LX8c3nPX/lHCJ0EMUP8W2uzlfWhBHh1A4wCq1Y
 uFvKxBw9f3YgYR7CFqL+5aJPF9Zbok0DMBipIfpZBej30Zme+4F28Es84RnEaYLmjBfl6GtASfY
 a1Lt7NrU644mK2zQgnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNyBTYWx0ZWRfXxrO5ARAZA9t4
 ATtL4P93s6K4bcOwtnPDZMjRqT6k61bJ793lerJQt4jkKntxxYrGCZBIknRuEud1DSnwungc2iJ
 SPe+zD8bxCIzkQw2nMdLvjeK3VEDSao=
X-Proofpoint-GUID: ow7lkSDPD3Up8jeEbmSrkNC8ZlzDLOM_
X-Proofpoint-ORIG-GUID: doE2wxc5SN6aySUPlMapZ74QVXVRQECv
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b165c5d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=Q2Jfcf541RPKcTv7V14A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070017



On 04/12/26 11:32 am, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

By manual code inspection while auditing the SMC-R buffer descriptor
mapping/unmapping lifetime. The asymmetry is in smcr_buf_map_link():
when ib_dma_map_sg() returns fewer entries than requested, the error
path frees the sg table but never calls smc_ib_buf_unmap_sg().

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It has not been observed at runtime. The failing branch requires the
device to coalesce a virtually contiguous sndbuf/RMB so that
ib_dma_map_sg() returns fewer entries than orig_nents, which is device
and configuration dependent.
