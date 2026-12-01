Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116168;
	b=XhQcRGNTmWelAUAXQMrx4mNEKcP87ghC3ADkIxVuE9pM0hL8D1HlmOKfFR50s5mCloap
	 wFuxP3E6qgFm7neZ+AWFzt8JXKClwhMem58VoNsROUjWZIDbXaVuAU6Pdino+as6JUJkD
	 Yrfqn1geHPanPN1DQy7JTSd8J83j1je5o1qmTp2D5Ml1dOtnXm2JID2yDpZDwV8JC9wuF
	 tuzz/+MFYDv2gcOlJBFYLjKrOEBtvIMnYX5Ubm6zU3kL/BagMi395RCC6sgwNl/vW/Bda
	 Gy3RFLk4zbQAG4+PBdQAZ7NBtcLPff3tmslNjJI5DUMSlpGeVOoiKiLMG3HjSC5vK6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0qUkZVTjKTG7q0W4NH34bZD/ri0TZO7efjZ44HRIWqE=;
	b=HJBl98zFrA3Gd0aFb8RfGnV1wIISby2ISAB0eKOA6/aK+yUUTIYEk76Qu4TbcykST+MX
	 qafcROsyseGcw40ERAva4nhkXUMDaaBSLDWPFLmM7Ci+nSu0xr89+S8Ca/nYcm2+ITpz0
	 qi7Bqtb2BQFgASKUT98Dz//WcQSujjgrggPmoMmqIYIxE7IDxUO3OOdh2dDMHX+Fp3k/t
	 wZGjLw1R1YmRi4Jeljwl6ArPy4k4jKfneQ78JyuHOFm50otafZEptOvtrsE6HtWr4z36/
	 nQ7CkN18mmsXmmRBYQH2baWfWAmBSQkU0A7ojxx4v9dlY1HRWBu5b2zUupId5WbAccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="LqV/mrx0";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302E9606A31A;
	Tue,  1 Dec 2026 09:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LqV/mrx0
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Z53L3573276;
	Tue, 1 Dec 2026 09:09:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0qUkZV
	TjKTG7q0W4NH34bZD/ri0TZO7efjZ44HRIWqE=; b=LqV/mrx0+vh4MveQG02r1J
	AK5uykP6IfyXAnxYyKv4qOODiowfgpFPoRs84RLZtx3EjR3wgWrmGMldBmQK7BTB
	kPbD6IS+n7FkdzgsrzJWr7Hp7tM40iIjw2rMAKobwJd/JHiEGP69MM/jy5NUKUIC
	4UYsCJvpVSFLnpFWfUk5atxI9eT8PkG8qpVtifBwAXhhFQnp1yfjOK76NlFhUlSo
	bkdNTk7ltAPPyhmJrVURkDAr7xC2n6/ySA1jRYkk8J/ZpznF1yMSbk/GhV1Hnv4Z
	+d6RNCSoaI3fDWUjAc6dRBIh9MfhlQFdcHFyag1VVpv9VyBzjmxeYO0UiZCCyrKg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchkemk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:09:04 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17Zqks1998292;
	Tue, 1 Dec 2026 09:09:04 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgrejc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:09:04 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B198wao40174040
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 09:08:58 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 68D4F20067;
	Tue,  1 Dec 2026 09:08:58 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E4D7D2005A;
	Tue,  1 Dec 2026 09:08:54 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 09:08:54 +0000 (GMT)
Message-ID: <97521925-7469-4f8b-928a-02319af8ab22@linux.ibm.com>
Date: Tue, 1 Dec 2026 14:38:54 +0530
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
Subject: Re: [PATCH net v2 4/6] net/smc: fix the failover catch-up across the
 cursor wrap rollover
To: hexlabsecurity@proton.me, Mahanta Jambigi <mjambigi@linux.ibm.com>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>,
        Dust Li <dust.li@linux.alibaba.com>
Cc: Stefan Raspl <raspl@linux.ibm.com>, Simon Horman <horms@kernel.org>,
        Guangguan Wang <guangguan.wang@linux.alibaba.com>,
        Wen Gu <guwen@linux.alibaba.com>, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, Tony Lu <tonylu@linux.alibaba.com>,
        Ursula Braun <ubraun@linux.ibm.com>,
        Hidayath Khan <hidayath@linux.ibm.com>,
        Wenjia Zhang <wenjia@linux.ibm.com>
References: <20261128-b4-disp-360e65c5-v2-0-d9c05004d430@proton.me>
 <20261128-b4-disp-360e65c5-v2-4-d9c05004d430@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261128-b4-disp-360e65c5-v2-4-d9c05004d430@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX0wKMo1+UWVpc
 mTMIng10xa0r1oBWZ7EzJHAx2U/BM+BrNu/T/XH9xpdPKjxy2SCGiCxoOc0W8oCVMeiR/FDCzNv
 S54/JpCEw1PCn6joZqz1/rEVGsZ/4pvxkF2VxgicvCeEOLLMRP4pboUQ/MqOdvKLjYcfFoGyJj9
 F8TNSrGOO04XqQiCDEKKo8Ekdkc5fvE3y6dzLFjpMess3drW1IBvgtbhScbPxR4LmOpgjWCKLG1
 nH2EQM0BeqzL6IDi3jaBU34Nus72DAdk04P1YQRnN+ASRO+F+QvTpyl7o6Cv4HJJOKIZen8XrGP
 uJgWE5k78Mhpp73kVsbprkU5XArp8noPtNCpRdxE4RF39OcwoRI4cdsQ1groJshfBsn8/NvwNrj
 uTmx0SQLMAiLvF7trV7X0w+6Efq9+pT9K86U6W6GwhigFsnvuG3Ybw5AOBP7KiYdlcVQBvh0yiP
 nNelPoyBbcN18T7lLqA==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0e8eb1 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=9R54UkLUAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=0lSy9TE7-mqai0hDyHAA:9 a=QEXdDO2ut3YA:10
 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: 0TMyTdpQnhe8Y03nl6nwyRL6g0JdH5_m
X-Proofpoint-GUID: HQhW0MluLSY7OJ-muC40L9DPRRpOh_5L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfXz3OIYqO8NJhH
 tyl9IslaR/b4W1EB5JG+ICI8qHLi0C6QMowQGsuh0KQ8QMiG2CuZdMK2eGcDY1vSzEVxNO9diRY
 qOMOsZqlUd1lpsytSbca4lYFP/TtPjc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036



On 28/11/26 7:53 pm, Bryam Vargas via B4 Relay wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> smc_switch_cursor() orders the peer's consumer cursor against
> local_tx_ctrl_fin with smc_curs_comp(), which misorders them across the
> 65535 -> 0 rollover of the u16 wrap. A consumer cursor that is behind
> reads as ahead: the catch-up can credit sndbuf_space for bytes never
> sent and tell the peer they are in its RMB, so the next send() can copy
> past the end of the send buffer. One that is ahead reads as behind and
> the catch-up is skipped. With a send buffer larger than the peer's RMB,
> the catch-up can also be short once the peer is more than one RMB past
> local_tx_ctrl_fin, and the connection then stalls.
> 
> Use the signed cursor distance, advance the RMB cursors across any
> number of wraps, and bound the catch-up by tx_curs_prep: a conforming
> peer has read no further, and unlike tx_curs_sent no failover rewinds
> it. The bound also caps what a forged consumer cursor, which is taken
> off the wire unchecked, can add to sndbuf_space.
> 
> Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261029-b4-disp-33001ace-v8-0-f9bb96e17827%40proton.me?part=4
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/smc_cdc.h  | 10 ++++++++++
>  net/smc/smc_core.c | 16 +++++++++++-----
>  2 files changed, 21 insertions(+), 5 deletions(-)
> 
> diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
> index 597acb2e123f..4b586a20dfc2 100644
> --- a/net/smc/smc_cdc.h
> +++ b/net/smc/smc_cdc.h
> @@ -97,6 +97,16 @@ static inline void smc_curs_add(int size, union smc_host_cursor *curs,
>  	}
>  }
>  
> +/* smc_curs_add() for a value that may span more than one ring */
> +static inline void smc_curs_advance(unsigned int size,
> +				    union smc_host_cursor *curs, u32 value)
> +{
> +	u32 count = curs->count + value;
> +
> +	curs->wrap += count / size;
> +	curs->count = count % size;
> +}
> +
>  /* Copy cursor src into tgt */
>  static inline void smc_curs_copy(union smc_host_cursor *tgt,
>  				 union smc_host_cursor *src,
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 4ee9e6f0d659..22a9a818a046 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1054,9 +1054,9 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  			     struct smc_wr_buf *wr_buf)
>  {
>  	struct smc_connection *conn = &smc->conn;
> -	union smc_host_cursor cons, prod, sent;
> +	union smc_host_cursor cons, prep, prod, sent;
>  	int rc = 0;
> -	int diff;
> +	s64 diff;
>  
>  	conn->tx_switch_gen++;	/* completions of earlier sends: no credit */
>  	/* The cursors of the connection have readers outside send_lock and
> @@ -1065,14 +1065,20 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  	smc_curs_copy(&sent, &conn->tx_curs_fin, conn);
>  	smc_curs_copy(&prod, &conn->local_tx_ctrl_fin, conn);
>  	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
> +	smc_curs_copy(&prep, &conn->tx_curs_prep, conn);
>  
> -	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &prod) < 0) {
> +	/* cons comes off the wire: go no further than tx_curs_prep, which
> +	 * a conforming peer has not read past and no failover rewinds. That
> +	 * also keeps diff within one send buffer for smc_curs_add().
> +	 */
> +	diff = min(smc_curs_sdiff(conn->peer_rmbe_size, &prod, &cons),
> +		   smc_curs_sdiff(conn->sndbuf_desc->len, &sent, &prep));
> +	if (diff > 0) {
>  		/* cons cursor advanced more than fin: the peer has read
>  		 * that far, so resend from there and count it as confirmed.
>  		 */
> -		diff = smc_curs_diff(conn->peer_rmbe_size, &prod, &cons);
>  		smc_curs_add(conn->sndbuf_desc->len, &sent, diff);
> -		smc_curs_add(conn->peer_rmbe_size, &prod, diff);
> +		smc_curs_advance(conn->peer_rmbe_size, &prod, diff);
>  		smc_curs_copy(&conn->tx_curs_fin, &sent, conn);
>  		smc_curs_copy(&conn->local_tx_ctrl_fin, &prod, conn);
>  
> 

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>

Thanks,
Sidraya
