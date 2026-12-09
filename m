Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809758;
	b=xFXvGawtvVwQfqCjfYtkYsBkP1HW88bNk9XC2jMlrWnj7qdlFakulXz5Za27pavXMvkw
	 qq0Ed7wW29pvvDOS7ENNfByw4+SEDbJGsdS0oKkEn8+YZXqGAFDVbs++/04ZjMxDp1ux3
	 kzL0HUA7gGS0CiH/o0PURMB07fvaNM+BUYa29cLVWTBb18CqL6xfducbVhEQr91DvDojy
	 BJ43++rucP1Co36qo2YaKG5wu6FUD6c2RgaOKxf4F3PkZu1JqIEoklKQzyJxovJAmpPAw
	 ir3yw2eWNRifkI1A05AZLO6naiVrhHm3HiAcX2ltEuCB6Oc5miv1qeahiRtB2irdiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PMRFeWHibvoMUIAz+tOYjfBb9J2LkOtxgSk9olaq7UQ=;
	b=g5jsE6QxkXPy7LIiJ/OsZumk5paoobiEiOu5PmC5Mus8P1pZciG5iEfDOnxPa25iKqLk
	 l+lMqS9Y3kJOghJX6iQuhjoyqjyWIEOBs2SrFmpWZuy2H62lSvzdstgiA1TMrcL9t4Yfb
	 QZqH4BBIF6wY0m6hmAJ9IEjhXtvt/Ut2OuWcoq4OnqENBmcrjlzWKJqnc5eokPDYnDk+g
	 SMLxYhIdcQ7f3OU/qb89p70djEZ8McudPfBbVRzN8pnVFR07s1Ry6Eff9CQ+AVP4yCKBH
	 dEFDYciKtDUzPx2zoaH6ZLb7OmTkwbA8XxzYTvvDu/pe1GhMrtrEjDI8PBWyyoS+Evw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tQYlFU6Y;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728C6606A32D;
	Wed,  9 Dec 2026 09:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=tQYlFU6Y
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980AL91532708;
	Wed, 9 Dec 2026 09:49:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=PMRFeW
	HibvoMUIAz+tOYjfBb9J2LkOtxgSk9olaq7UQ=; b=tQYlFU6YjfFjMFiFknJO8S
	P4IDaY7cNx1QQUZBPyHXF8m6Hq4pywgX8LLWMdsL9CjzeiHmWedeZkovf0Wk6TUI
	XY9DhVTXjn+zUPyPM2sz6btuLOt2tOZPqul/L/7O21bl0uhHQEbcAuUY7YgOROcs
	qyRiZix5B51WlTmBy6YINJuqGYb6OQ0Bpe41CPyiEQphvCVn0135SOnNotEDfB2T
	QcD8Jg43XY4qs6zT3k+NzTjDjqrBMLwCpNC3rtIwpCGcdU8rn/J9Tv435/lrKVmo
	PXcjdYU8aIQaz5zmpl+WAgjC/hc2pzMnwdnvCzMGTcw0bLU+E0mHQZnRdVPUtwgw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qtxt5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:49:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97You42300026;
	Wed, 9 Dec 2026 09:49:10 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehe80u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:49:10 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99n9WZ35783124
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:49:09 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DDC7A58060;
	Wed,  9 Dec 2026 09:49:08 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E3ACC5805F;
	Wed,  9 Dec 2026 09:49:04 +0000 (GMT)
Received: from [9.68.18.21] (unknown [9.68.18.21])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:49:04 +0000 (GMT)
Message-ID: <dfac46e9-a7b6-4a7f-8fe4-0de38650cfe7@linux.ibm.com>
Date: Wed, 9 Dec 2026 10:49:04 +0100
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
To: Mahanta Jambigi <mjambigi@linux.ibm.com>, netdev-bot+sinfo@kernel.org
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
Content-Language: en-US
From: Alexandra Winter <wintera@linux.ibm.com>
In-Reply-To: <5c2c45b5-6393-4fe1-9ac4-31a60105b648@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 9Qa1C9t2RzLeiFfYBLdzBSgdSpOAl0Iq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX2NMi16UZr9qH
 5hQfTpN9g5TtzL2EE9BMf6gbgsMd1rb6BO6uPMS4Iq+FHRb0D18Jtyw0XNppkmqAlZ4MsIP3tBC
 sO/vPzR9toE+Pbhad0XqG2E/RJOGxhXkpRe/dhLYdIWOD+USUTkXh1rGls5HbvY3IinE8xFfGgD
 nZDMnq1EACirlyqBJ9cdcYvWpQJ+AeKP7r49uQ1GFfkQ9fzLT0922CvaaZ5mCE28sfUscmqnAGM
 Njd3GNsM0nvhEHcH1oFIQGlLmGmL/ZugxN6uA/hHTLWsCezJdSiMz9u1ca42HeaGjZa6JbiKUX6
 TLadyNs8G8j8n/v3MVSP4b93LbQf8ZNn2Ht1sDnjBQKggQAIV/iD0fwypHjheIhtcXs4i4D7a6W
 LqOYYxgDxDXyw/Y+rUGLPvR3OvOSvoLeLu+yxbbhJjNXwKe4NwJsCVg6IUDFcKlyfWOcosp51/I
 +l9RePH/2IGpKOIOe3A==
X-Proofpoint-ORIG-GUID: m6w2JONLShWt24dUzfsJrjFyjfxy564a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX8mVPYIMK1KNc
 vt8fhatPEzscw1RGrwP/KaSBe273sQ6MwzWeScgGCeLabMcCAYVotliOqZnZnozO4bIYIDUNWXW
 /GzI/ZFsi0QEZ850mMyrR4P351qwk4E=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b192417 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=8U7CV02PLyqOQnGAeh8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034



On 09.12.26 10:34, Mahanta Jambigi wrote:
> 
> 
> On 20/11/26 5:13 pm, netdev-bot+sinfo@kernel.org wrote:
>> Hi!
>>
>> This is an automated message. This series looks like a fix, but its
>> commit messages seem to be missing some information:
>>
>>  - How the issue was discovered, e.g. hit in production, hit during
>>    development, syzbot report, manual code inspection, LLM or static
>>    analysis tool scan.
> 
> During a code review / static-analysis audit of net/smc/smc_diag.c,
> while reviewing the SOCK_DIAG request path. The short-request/diag_ext
> read was flagged as a potential read past the validated netlink message;
> it was not found by syzbot, and not observed in production. (The audit
> was LLM-assisted, in the same review pass that produced the SMC diag notes.)
> 
>>
>>  - Whether the issue was actually triggered, or is only theoretical
>>    (e.g. found by LLM and not proven at runtime). If it was triggered
>>    please include the symptoms, like the stack trace or kernel messages.
> 
> Theoretical; not triggered at runtime. No crash, WARN, stack trace or
> other symptom was observed.
> 
> 

Couldn't you craft a broken netlink message and prove with KCSAN or the
like that you are solving a real problem?

