Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190288;
	b=tRTo9qokz31cLau9vSoBPxWzwsTHcjk+nzbsrfhuhUQHPyzzZ3jij5RnuzPtRj/Zozhq
	 pFB6yWhyTTO14qKPelUXxnzTytEHgPXXjIIYRF4zIUKyZwAmplEVF45C7eKpdJog9rADo
	 F0HgAFJIAMXXp/Pl4SebTJu2/6fw6pO4SQZ0g+euDUxeN37sN4exypR7DNKX44aQGIujm
	 o3mrBj657ReOzdAczvYJ76Wz107n2SgBi6D1fjZLUtx1eh4i3RvEvG8TsJSSihJOMmS/O
	 HDMCFGysbg70vanP1Ut0suxuo8h8pGRR/+BM5TtD35Xo8OwJTFZZtHccjnwjwzpyTtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/SlKX7sAXA5oEdPfxdjNh8tzx0g4f1BwQm4LfWhEJxI=;
	b=rwva+3Vvb1qnnAzYDimWSnwfIATbB/9TKTvOK91j7e8mHagELx5xyqydWQszXogyEb7a
	 DErZuJXn8r3E8kwkHi2rth5kDVnym55LhECSs4tlMGuKNs3hflS5X2fCrzezfMlG5i+Ti
	 GNkqhUOsKKvLC3J32S/Ipw78rFg50zCtFEXk7vSYO8AmE1e9JfugdolmK5vnfWUKfJ+ga
	 JPmGXmJ+JbSdU1aH9vNQHkYiq+i9LPgtmDcW41Rb8zbAHfQaGey1oMA2LJ42NQlPPVehj
	 bHH+2lvsHT0OKIXtZqwaTnRmfGMA22y24sPYJXNxz3KlPHaYMI6ZQQvtt5xC9XoPuEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="pJ+TFI/x";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D4A606A680;
	Wed,  2 Dec 2026 05:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D4A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pJ+TFI/x
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B234aDV1933330;
	Wed, 2 Dec 2026 05:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/SlKX7
	sAXA5oEdPfxdjNh8tzx0g4f1BwQm4LfWhEJxI=; b=pJ+TFI/xnUfh7TvB0+3+s/
	9hSnAjowdM+lAtt4guWMaIazlGAyo63TohiQMKCv/UGVIHiXlJaOFByqIpcyWVBp
	sE4Dy9E9gMtwOCZUcnCXQCzJuy8qMk3ukawnJf53ranLAmrZ5vbhK5FuirwdmkC1
	yVArpu2225xNPep+45CKeoRqOYVn/N9prT11JmhI1K0BnZhw/Ax5UwRhGDwy9eJu
	qnombEBfVJfu7DT187PIlVPAN2k+X3fRjS9x4VbFLCBhEiihmJ18fHf3X9++/JIj
	CQlz+nQ2adPSZEbUOEmPfqiq4ryN+MlCNG3OLUh32XqCX/LtYIdiJqoblNTwm6tA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt88tx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 05:44:42 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2348fF2443159;
	Wed, 2 Dec 2026 05:44:41 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnkudd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 05:44:41 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B25iehi9699984
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 05:44:40 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7CA8158056;
	Wed,  2 Dec 2026 05:44:40 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 339EC58052;
	Wed,  2 Dec 2026 05:44:35 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 05:44:34 +0000 (GMT)
Message-ID: <bc163edd-c8e2-4fb9-97c6-1a903b47089f@linux.ibm.com>
Date: Wed, 2 Dec 2026 11:14:33 +0530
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
Subject: Re: [PATCH net] net/smc: abort old connection when peer reuses RMB
 element
To: Andrew Stellman <bugs@stellman-greene.com>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Willem de Bruijn <willemb@google.com>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org
References: <20261129001734.78551-1-bugs@stellman-greene.com>
 <de75d515-59fb-4be4-b523-3ac3d44ce62c@linux.ibm.com>
 <20261201133314.21489-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <20261201133314.21489-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 11BSa7w6M1V22uG9tEj2nVDnm-sGxRHs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX28HhmSDxeUCY
 fXhD9cgqCFgRSHN83gn8xKwLz7icToja02qRP/3dzelNEeDDp7S5sPhqbeGHojcYjJhnhenvaJr
 8ArnRJbsJPXg2Cq6P8jAf0WJnsyaQwvAxxm5jnWX1tbZ3HKVSMYLTy+kKxNjjBck+94JsqDcVQ9
 EbQkjkxshTxoP0UWb8CWiCWoekOXYgTV7ntSpnvoOopTT0dWHMJrdPChTlWojbozH0KVIbJ7OC1
 T8fBoinAyvnBuDDNLXFDYNX3Mmu/5QlRlPm+qOnsMofMfBQZLVrhvbHxWePSlBQHruB7Ux/tP4G
 OUqdVeGhsFvD2XU2QAxk5SC24uyWWKbJOpfiRA26wTr+0P3Yz2WhWMaYYReEMHXBGp8e+UjFpx6
 qzY0tEiqQnH1naT8UjkexdX++30BZ2ZoZ1uK60aUfenT0LiVhxFZP7TKH4Mu3hq5jkD9+UqqDLu
 iYU9uzqOGaBB+FGkX/Q==
X-Proofpoint-GUID: T65XTZfPr_eFONYGYJTz-e9k0H3rFNfl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMSBTYWx0ZWRfX+jSyre4l2/F7
 JRTfWriPRLlDDKKWk/DB7vwrCB6X82eqFDtI/7oludkmZLZegcP0oXvaUmrHSul9b8cQvy0Hdel
 kltU1e4Dtsy43vq8Do1SNSkliAoVItk=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0fb04a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=Ri3cWVyAqSr1hsBQof8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020021



On 01/12/26 7:03 pm, Andrew Stellman wrote:
> On Tue, Dec 01, 2026 at 02:09:51PM +0530, Mahanta Jambigi wrote:
>> Can two handshakes deadlock here?
> 
> Thanks for the careful review. I agree with all of it, and I'd like to
> withdraw this version.
> 
> A follow-up test on my side also found that a connection killed this
> way keeps its send buffer and RMB marked as in use on the link group,
> the leak Sashiko flagged. Together with the deadlock you describe and
> the stall behind smc_client_lgr_pending, I don't have a safe small fix
> for this version.
> 
> I'll wait for "net/smc: fix sock reference leak on abort_work cancel"
> to land and then look at the asynchronous approach. When I send that,

This patch is merged into net-next tree.
https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git/commit/?id=34d30f9e1f2d8cb25c12ae48572143411a6d278b
