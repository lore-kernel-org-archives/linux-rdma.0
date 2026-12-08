Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722548;
	b=qapA8aOvPgh54o5Pa7EOxnf6YDkJjIdT/VNPAeMPKZbnYMwvKK7984IE+5dPr5b+dg3X
	 +2rvKAcupZeyDRMD6N/DkSiVdbqnC2iGIGUa3HlWsrBBFh7VCaktI1GHGLOjnXD+WEJOX
	 TdNbqBqkcb3DQE9+zs9Xz4Jpc0OXBuFzMkspT6VLrZXFldKEiFzng1LPa6A4RcB04hVGw
	 k2Q8XsIInMYoOI/dJbD6dL4kiLrjSfrBUNXLGU/C1y9kLelEHXaPh97/oSxtVNzOH3CFg
	 3QMDoYJWXQ+SS6lER332yuCCUQzVffk/qUK7zFjwI+YzAYL2HZdfCj5I+1pDyQoPlLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oAWf1naSRtEz9gqdX0XiBujunnP9v8GCzpe7cvkqKTE=;
	b=qMccI8kCapIlm8XsqgSS3PpdhKwc2VBtEHNeCcE8slqzZqoCIi8dO74ZZb7JM4cCsmmg
	 Ndh/6P78MasnvsrWnV5veVPJ+7bjkRxyJ1r8zrQkcMgGsnxxx7no6Z5Xt2ri36D8K4ii1
	 Fcqoz8Gi3Nnhmj3/BLEzsDnY1Xt/Lidl+/bGDqEbfBv6+TIC8mn52P9u+WRKYt0efm4b6
	 F10M4bdJa2KpUifD/osVmOSwQxqWhOeR0EIawVTXTFyzpON1regi1c+zaH7xS7kdmlxYD
	 jCBZ5GeP/3ZOoYblfJd/wrgl0RgAU7SRuEUSBlcTpGfIRrzghJuW8Q1vhJE7QOO3UzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Aeg0SaF0;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E673606A31D;
	Tue,  8 Dec 2026 09:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E673606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Aeg0SaF0
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83axcC3963775;
	Tue, 8 Dec 2026 09:35:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=oAWf1n
	aSRtEz9gqdX0XiBujunnP9v8GCzpe7cvkqKTE=; b=Aeg0SaF0vgBXjc3mphh+ou
	rtkV3Hv8fBE/TDLPjvvY7QElJlUPdgRWHzh6l6T+uY8WSVz9pPwhqIsye34SdkGa
	6/hWCIh9qiw3GVML0i4SvVBXd9544dGEylsXeGB2GM2/NbOfaeJSx+UMK5n3/OuX
	+cWiYk7Dnx4r87OiULUEMPXmvOX1jsn5IUb2Y/+pepMF836ROJuvGrsTYx8WsyQJ
	iodXVZ0RqqhrvnGOA05ewhd0X4Jl55nBLQvXv8EnltxGF1UZEe3gOUsa9qfl9Q7J
	F5PfoB3ydxb31X7hK7HtBaRivAvy7TevqmUlQp7n/v4f8I619Apg83To+dERjMfg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qa62e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:35:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88w4OH2906834;
	Tue, 8 Dec 2026 09:35:39 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpt0d8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:35:39 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89ZcTs26542654
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:35:38 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6CB1F58068;
	Tue,  8 Dec 2026 09:35:38 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E3E575805F;
	Tue,  8 Dec 2026 09:35:31 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 09:35:31 +0000 (GMT)
Message-ID: <3d481d9d-0f2c-434f-9273-5d1794ce4226@linux.ibm.com>
Date: Tue, 8 Dec 2026 15:05:30 +0530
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
To: Mahanta Jambigi <mjambigi@linux.ibm.com>, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
        pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261204055639.228261-1-mjambigi@linux.ibm.com>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261204055639.228261-1-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: QsmB429h3Y083sk7OkPHSdmGwqbyZOnu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX+EWZ8+I/yv2E
 XKemhiS2ttfytN3cacem6dgHMAa4yyhwGfWbI+TO5RZP/QSnS+EVaR67p0jOdAyt+O+C7gMaRHk
 U1iQqrcXL6jc+kqJPwi/AbK/7nPKmgwW5SRWzPeEDXmaGWRc/HaOCqYrZiOUsEthQ/1/I+58CUR
 nlF1kMTQwTgyFBjSxrBS0VSy6rK+K/GXotdfQTodECupzNhVhZW0PyT5qp9IQLycbi0FyH+7kBq
 W88O5bfz0tsi1Qats6lXNjZ8ZfZ7iUAt4yeALpVk5yDZMtqoboNbyVEnWg/hkmvdeGuyHzOOu1v
 dLmvN6ZbgGXASaZLBCozq2TxEFW5OJfPNlRmWZQjPYxXJ8PKUyo/g78B1mdH8q+cYftA0uP0xog
 yNuBB9cKpKf9Pj/sFiXy2O+jZ2eoJCfLb4YAHzkohNavRL7ggmhTVSYsCKu6gfsJe/yf0gyucAT
 yFmOmTaOwDEl7Zi3OpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX7kwDjXI40eT+
 idQyH3yjJZL1fNKS34HFsQkSOLEzsFTQqHnDZyAtN8JcwgiUxSk6oCWJew98oyPDj5FyzEu61xz
 eIVTB6uMcTu9mhsIDzpIaRzoX6zL5mo=
X-Proofpoint-GUID: JhHU_EyQZ4KdjzxdFj1WRtWPpTp7LHh0
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17cf6c cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=0aXr2hZbusftLoK0jU0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030



On 04/12/26 11:26 am, Mahanta Jambigi wrote:
> When a device coalesces the entries of a virtually contiguous buffer,
> ib_dma_map_sg() maps fewer entries than requested. smcr_buf_map_link()
> fails the link with -EAGAIN but only frees the sg table, leaving the DMA
> mapping behind.
> 
> Unmap the partial mapping in smc_ib_buf_map_sg() and return 0 or an
> error, so the caller only has to free the table on failure.
> 
> Fixes: b8d199451c99 ("net/smc: Allow virtually contiguous sndbufs or RMBs for SMC-R")
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> ---
> Changes in v2:
> - Unmap a coalesced DMA map inside smc_ib_buf_map_sg(), which now
>   returns 0 or an error, so smcr_buf_map_link() only frees the sg
>   table on failure.  This follows Dust Li's review.
> 
>  net/smc/smc_core.c |  3 +--
>  net/smc/smc_ib.c   | 14 +++++++++-----
>  2 files changed, 10 insertions(+), 7 deletions(-)
> 
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index a3164201c142..555fae1f33d6 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -2223,8 +2223,7 @@ static int smcr_buf_map_link(struct smc_buf_desc *buf_desc, bool is_rmb,
>  	/* map sg table to DMA address */
>  	rc = smc_ib_buf_map_sg(lnk, buf_desc,
>  			       is_rmb ? DMA_FROM_DEVICE : DMA_TO_DEVICE);
> -	/* SMC protocol depends on mapping to one DMA address only */
> -	if (rc != nents) {
> +	if (rc) {
>  		rc = -EAGAIN;
>  		goto free_table;
>  	}
> diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
> index daaa8a72da90..41cfa1b7a353 100644
> --- a/net/smc/smc_ib.c
> +++ b/net/smc/smc_ib.c
> @@ -818,16 +818,20 @@ int smc_ib_buf_map_sg(struct smc_link *lnk,
>  		      struct smc_buf_desc *buf_slot,
>  		      enum dma_data_direction data_direction)
>  {
> +	struct scatterlist *sgl = buf_slot->sgt[lnk->link_idx].sgl;
> +	int nents = buf_slot->sgt[lnk->link_idx].orig_nents;
>  	int mapped_nents;
>  
> -	mapped_nents = ib_dma_map_sg(lnk->smcibdev->ibdev,
> -				     buf_slot->sgt[lnk->link_idx].sgl,
> -				     buf_slot->sgt[lnk->link_idx].orig_nents,
> +	mapped_nents = ib_dma_map_sg(lnk->smcibdev->ibdev, sgl, nents,
>  				     data_direction);
>  	if (!mapped_nents)
>  		return -ENOMEM;
> -
> -	return mapped_nents;
> +	/* SMC protocol depends on mapping to one DMA address only */
> +	if (mapped_nents != nents) {
> +		smc_ib_buf_unmap_sg(lnk, buf_slot, data_direction);
> +		return -EAGAIN;
> +	}
> +	return 0;
>  }
>  
>  void smc_ib_buf_unmap_sg(struct smc_link *lnk,

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>

Thanks,
Sidraya
