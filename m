Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883551;
	b=MBD3Rhx91gTBpXjf+xv/l1KJP/ZvO2mqV4JaGyJ6z9/iKx3PuqwCGcaP2e2c9xiHXluR
	 ZwDKQX6UujmRxFKErp06tvGDrkQD6aLBlOin2ff6goMPJcwBVHMnoHenn3az9ZZgjPo1h
	 4Ng1ogXbutyECkWO1tyrIRQEfQFaM0wB7HohfLR06R1WSz7ZguvXsTv8L1J920vGnwHUA
	 ybL9craVSTIsb8pwiqC6tMG6pF7th9e8SM7SWTrFuaB6f6q2Q3tVdrysS07jc2YNrMjsP
	 1/ATyGsUnrbjhoHPkuUg+GVeby5FI6gW4ohsqILpEtUQu0VI+9Y4RGu6YDttZ0encGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EyCfXQd9YTRun3HD+/mPO4EMcGLdMgL4JLWh6WrNHf8=;
	b=bZyU39syeuPxXoyujfv7wg2kL4lsfAqwfoaOvaLiYGdqHzuUNKZX2igU7+JSTI+G6QIV
	 Oz/ZzNgRbabecZ1kARayy9CRlTWMLdO+N05i2mTkm9bRxSIpOxQiubLJwrmQ/3tXUCbFM
	 bzbHHZsoNblmQhR7zWke/jlI8+SQEUewrU0H305jI12Macl7qN/K3+EiZyCEardeugzYb
	 vfI/wwKPPEewp+vjxDBfZmWxJ3r4r/W5swocFcnGTA5ujPqTm3uTOQhqnTVQcgJnAdw2+
	 5uiS2R0PeoVTg5sYrqRZKJRVXYn9HPbp6tKOqbCQ9V1ph9u3E/zBTGFwshiIqltSovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l+lNqByc;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CA9606A31D;
	Thu, 10 Dec 2026 06:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59CA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=l+lNqByc
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KpDUB3494981;
	Thu, 10 Dec 2026 06:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=EyCfXQ
	d9YTRun3HD+/mPO4EMcGLdMgL4JLWh6WrNHf8=; b=l+lNqBycOjoRPT2YiP6obP
	0LtFIi1r4iRxqFHZMrU4Og532JLm45kmT7K0mYrpqm1rPixlGgt/SBSAYn/mwpVX
	jzz1hhO9u6YlZFLqSE3jCfabD+EH7XdQOahDZEtuP9Z5MuzhlKvHcn7DHkxjgxuE
	iVt4JxTiBZ7X1OyL62f4atzUeNeQ/VPtFwRx2d7ziJHDIIO1tz05m3bXqS6ZHEAu
	wJGriukofpgM4zQyzmn/eULRP+JDHglH+l84m+JbpW0rHiaXqmXUIXSVG6J0HyoD
	5zwIiryAGmvru+rAe26S4XFegNyYBbL12MplPEpSkyGAqVTripSF76uNJ46An7aQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qma05-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:19:03 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1vwF03210508;
	Thu, 10 Dec 2026 06:19:03 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee288j4j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:19:03 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6J2k728377708
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:19:02 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 199B358066;
	Thu, 10 Dec 2026 06:19:02 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CEC5F58069;
	Thu, 10 Dec 2026 06:18:56 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:18:56 +0000 (GMT)
Message-ID: <361691bd-3714-4c17-be72-a2f364d52aed@linux.ibm.com>
Date: Thu, 10 Dec 2026 11:48:55 +0530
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
To: Mahanta Jambigi <mjambigi@linux.ibm.com>, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
        pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org
References: <20261120113708.3950966-1-mjambigi@linux.ibm.com>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261120113708.3950966-1-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: ZX_Co9x-yIwJgDVWN2T9j96U4C1VMYnU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfXwm5QdwiWd3Ck
 CR5Y85wbmuQ3UMCmSE6pvXbrMVsIWGqRXQQWFXKts4z2dpwTDnQrDH5cA7SERGhpYdPJ8UGbA1j
 W+dVZGrSqbOxC3IDTO5fsi7e/BI0c5o7xj+lrg+JLlNcg1FsEgeX2saIuHmplGdkmqd93QPkjno
 aanF/rqOFz0mbWkTUd5IlIGWgtAwOOVcEli5w/m4Jp261w6cI48GdhzGL4R65PJNNH+rDOpRZHt
 y1ikda0CulNwqDy1NGojzgRfpXIZ3sGlZasDSeCHCL4vABmsBapGe4PHfm+XheLKT4j8fjECyc6
 4IRw0FrLaLodGaTl565Map6ROkGsy4qf0q8YYK8FYdqC0N4kRcjt6nWiCssNHIwQDxD69h7XBqN
 DnXpb70pE6EUXlZ5fxLCUYef3XgmrZiLZQq4ERWL/t9evLptTGK548u8StAUT8qiHsKkBsn/WHH
 xA1rPJmi+r3pEGbLEIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX3WhO1+c9+Ske
 SHmlPmswhwOXSqq3CNwTEWr8Vp3Hpq3TZm6KPWaze2OXhVpll+r/OB2f+h8/1qX1/8j+GtVTgfe
 zBtN8E7aWEDOb8FyCXndablPeq2Jarc=
X-Proofpoint-GUID: LnsoxHWD6GMIs8sgEXRzIBazEk6YPbMD
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a4458 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=3Ibvqikjwy1ploBXsMoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100023



On 20/11/26 5:07 pm, Mahanta Jambigi wrote:
> __sock_diag_cmd() only validates nlmsg_len against sizeof(struct
> sock_diag_req) (2 bytes). smc_diag_handler_dump() schedules a dump
> without a further check, so the dump path reads diag_ext at offset 3 of
> struct smc_diag_req from uninitialised skb tailroom. Add the missing
> nlmsg_len guard, matching every other sock_diag handler.
> 
> Fixes: f16a7dd5cf27 ("smc: netlink interface for SMC sockets")
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> ---
>  net/smc/smc_diag.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
> index 15485a08d9a0..ed578279dcd0 100644
> --- a/net/smc/smc_diag.c
> +++ b/net/smc/smc_diag.c
> @@ -245,6 +245,9 @@ static int smc_diag_handler_dump(struct sk_buff *skb, struct nlmsghdr *h)
>  {
>  	struct net *net = sock_net(skb->sk);
> 
> +	if (nlmsg_len(h) < sizeof(struct smc_diag_req))
> +		return -EINVAL;
> +
>  	if (h->nlmsg_type == SOCK_DIAG_BY_FAMILY &&
>  	    h->nlmsg_flags & NLM_F_DUMP) {
>  		{

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>

