Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838786;
	b=vo64mfK6Pm0yf+4bl8PwffYKKrG5e/GMHd5y/2cKZ3n7rpShHu3Xxng7PVZ5J6BPliBJ
	 SklIAH2GtuPMFUGyLLoUosnbDNYO4hXxTiPeIUN/1oqhHHrNvN4cIL3K2nIw8Hi6ih6/X
	 3Gd4YuDqFGRpedE0ZoTRNXB5cwh5QDxjVWHkOSryGdlmcBRgIfenQJM0Qeahq3VbRoFzr
	 c2/zDZ01Zfc0pSVTrmvGTMrJPqgQTko06XQp1Bo5fvxyhXTALw92ol6O/yvp3BNkW98kq
	 78eWH7WfRYLcIVYdz7S+qzm0Govl4v6fB5xuHM2FOTs9lhFaelnn+Rmd9do03LK/qQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GFk3lsG8/j5uAknY+xjUzat/iqaimbavUJB3AoiRlFk=;
	b=O7Mu6FQwsH72XEV7sOkciV7KKdCeoF/7pUuqo+i/17++X7AD00ipAg/bQZiNUVXOSeq5
	 lKQMbDd2JlqoWL+ybhWJJDaSZMEiM7x6SrcM1aX09a6A8juLu9YIXh/p1hBKP8iXfqppK
	 LxfJpl1wtvn+SgTW6YKEstY2KXmL+KEXqsDNaSfqIDqImjIbwXPCBpvJM9NQ1VjWv14Xy
	 CABKCTgeIt5J62B10om2v6Zd2aBoUQHurh3OnKmR9MNi7tm/JHtMpXcj7FI+69fInspqv
	 t8mASWt7qI56EDcqxyIyd970NDd3jFj/Wv/TlpLy9uADzKsqIXh1p/pa/vQoTN7LftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qqpDzKRO;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3461D606A688;
	Mon, 21 Dec 2026 07:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3461D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qqpDzKRO
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50JZD535484;
	Mon, 21 Dec 2026 07:39:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=GFk3ls
	G8/j5uAknY+xjUzat/iqaimbavUJB3AoiRlFk=; b=qqpDzKROJ1k2W1yuSkp5sD
	BalIR5Q0w17lZEtYEYlcvswVgqKdzdmpkc7s0g3QyPO0AO04Zvztt5qrmPxXjYxJ
	GXmlzofhf0UfcspUKzjmz3bcsCcUunz2NKPs6eK73IBEO6vrrquEH3XXnYuX1Rdc
	T0csqsBWRrq0LwW8LWiauhYKtvjw0FIvqQF7NURyvAfo3hNNyjKDzy7HT6v0xf5t
	nF0L26FkVjFUrJtV5hdQEaN+gIWV++92exXI21Ct4bxwlpRHR6TdupgW2HPnLoEH
	pS4sP3wVxUqrEjTa8fT83fmZhDWkNyFXi9F4zzREinr4tjqE1q/X8ZAehCDIpdhg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk7gjx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:39:40 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aXY72159683;
	Mon, 21 Dec 2026 07:39:40 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvbysa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:39:40 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7cimp30278348
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:38:44 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D5C835805D;
	Mon, 21 Dec 2026 07:39:38 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1C3C358043;
	Mon, 21 Dec 2026 07:39:32 +0000 (GMT)
Received: from [9.123.8.4] (unknown [9.123.8.4])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 07:39:31 +0000 (GMT)
Message-ID: <70c2afc3-835f-4980-99ab-d828a2e4c85e@linux.ibm.com>
Date: Mon, 21 Dec 2026 13:09:30 +0530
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
Subject: Re: [PATCH net-next v2] net/smc: validate smc_diag_req length before
 reading diag_ext
To: netdev-bot+sinfo@kernel.org
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond
 <sidraya@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Simon Horman <horms@kernel.org>,
        Ursula Braun <ubraun@linux.vnet.ibm.com>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        hidayath@linux.ibm.com, pasic@linux.ibm.com
References: <20261221072034.55411-2-mjambigi@linux.ibm.com>
 <179783793976.382735.8575654780486756271@kernel.org>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <179783793976.382735.8575654780486756271@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: BHQP-jha9zIBB5WuTJCJOka0wTYzOZ_r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfXyHdf4/JUsISk
 9MU5WleHWbeJd4PJR8fSosZeW22+0nnvf+VaIR5DyvPmaarzI9IENgtW4bkOQxOMC+p3QhlxwX6
 KGQa0i7ymxDi0TEJzIjsn9VGTQb5MbY=
X-Proofpoint-ORIG-GUID: zZFOZLt25Y2rvFKU7B1FwgozSiw_H-2L
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b28d7bd cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=jktpy0eOCVtK9KNTmasA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX+lKPbU4NPu9u
 odIk0avlqyiV+Z7lCm73tRq0tIRFwtWBEw/SfNpIA+pr3fyFEjXGEKAxTHCSPaKKQM6XOaokXZV
 NvlgAuvFmB0kiMmvG9MWL88KpNjwjsdLmL7nQ6209u7iupvU+RVU8ikuKhTi1C6vpCfMdLY9Ymq
 WB7SPsYL2hIvdVnBW9qO2O3aUsfF2jV1TyzGMsRADCsxHjqWmIM9BAHAO/pggIRcgH/CT2PHkrP
 vLdPk6HoAgBq5q2Ymfgol1coQqq0HIH/I5P/4Ri8FRA9wNO1Xtiap7p6vDgQ59uReDFYfigmUk+
 I8iqxg1rkxlqMmOmpeVJKtMxsdaFE3wFflVhjjTTzkqs/YTDGM4DpMN64n7w2y6T1Wxqn5HLB1N
 /9XtkTbj163PmDHtuFOg8iAltTk8sKnBB4SUcyD2sBfcvgDHYsD6x4zfys8j0bLK18vb34IMHt8
 QLAuvmBAIbBzXIiBygQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210020



On 21/12/26 12:55 pm, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Manual code inspection: SMC was the only sock_diag family that did not
reject a request shorter than its request struct in handler_dump(); it
relied on __sock_diag_cmd()'s 2-byte check alone, and the dump path then
reads req->diag_ext at offset 3.

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Triggered at runtime on an s390x test system: smc_diag.ko was built with
and without the patch, each was loaded in turn, and the same crafted
SOCK_DIAG_BY_FAMILY dump request carrying only 4 bytes (family, pad,
diag_ext) was sent:

- unpatched: the dump runs and NLMSG_DONE reports errno 0, i.e. diag_ext
    is read from the uninitialised skb tailroom;
- patched: the same request returns -EINVAL in NLMSG_DONE.

There is no stack trace or kernel message: it is an uninitialised read,
not a memory-safety fault, and the read stays inside the skb. No KMSAN
build was available, so the read itself is not instrumented; the
behavior change above is the evidence. smcss, which sends the full
struct, is unaffected.
