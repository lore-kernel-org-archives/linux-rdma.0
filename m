Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796911;
	b=nTtmCHNWhUvj8/L1xuULd4y7zHMIPX3FHQ9HA+fvc0AUjtD8+9uPMnbUHELSwr2TBvzf
	 ls9mbsMfDvTvu+Mqojy2reCVRQe8wB4KlwyqX8J3dzG18KPKqs98f9PavLI5y5WX6zHtL
	 dqfdJEssVOeXa+MhfHK341MjMsRNbTEn74OTl0YiWUmXtUMYVo21diWHsLYkeMmRtB+l4
	 gHW9YEn0WpwvMU86cWAzsgbqybRm1wddVc6OEPYG0/xrIJ2w3GJITXMwYMxbuL6sJ6e7K
	 MBD0pdQh8BayGZRK4Al3CMy5YDGH9mkZ1T+eb4gdyXDLiEjyRZLvP4oyTz5NZqtfElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LmG4zYOz7bLUCMdu8GjMCUsbTTWzMk69neU+hUplFng=;
	b=qEKfid2KfyifMLns7i5cURfvtzH7zBsUUP0blG1MfBTILFI7L+u6KASSvA0N3rZq5VMo
	 vap7fvgON4rr7kREdCg5W/23Q4R3lYpwCJSUi2wKseuLYCzbwSmPROryCyKinFSmVXuRn
	 nMV9xTedA7d/vZB6TV+dxPbp1GIVdSRkwA/Xi5Bh7NqT0KMoXbRVw2TTC41YCDc+zmUoD
	 EzQWW3TtLsJhTkkKUQISfiqcjkkJ84pFYkIQLRu1PQDkKRbdmvXXx2Y+NU6X3m1SCLbrk
	 54cCdGeMiPfG4ORJ5wtbEvB3tfoMQdEzdJm5vgwtYjaCWZocKxtsw5OHuJQ5/POVbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O77JY+1N;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B27606A320;
	Wed,  9 Dec 2026 06:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B27606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O77JY+1N
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8L0Ab81906330;
	Wed, 9 Dec 2026 06:15:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=LmG4zY
	Oz7bLUCMdu8GjMCUsbTTWzMk69neU+hUplFng=; b=O77JY+1NCIYBeIfMjxyDH0
	OicCa9m2U8RkgRj7voRsvYC2yOlvZBluNMToM6tsIgCYvuOCg45qB9CEc1Vbxfgr
	RgDeR2b6Sqnp/lggLVDv76Fut65mVoP0WeeLfS4b74airpCSKc8sMib2XiQxmeju
	bSjPoIRR35jJRTBG2rv+2Q07z137oN1cTeRZ6zbxMTMfznmnp/wTlpyqZXd8cnLj
	AE/31jDA353KZowiOaOp/4VjpP1Gcv0MoU+vOj+/rXK5Uxf2L0ph7udg+hXd3LXQ
	atH3nc8eM/TaZKFymbTJYhiAE0OSB9ya7XPZ5yr/BB/gKCiY2tj4y33fYnqRoMlQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4262u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:15:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B92V2tW3568503;
	Wed, 9 Dec 2026 06:15:02 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84hf6r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:15:02 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B96F0WX62587188
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 06:15:00 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D31B158061;
	Wed,  9 Dec 2026 06:14:59 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D601C58063;
	Wed,  9 Dec 2026 06:14:51 +0000 (GMT)
Received: from [9.39.25.42] (unknown [9.39.25.42])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 06:14:51 +0000 (GMT)
Message-ID: <6f51c486-e7c3-4d9e-aaa8-ce239ace5df4@linux.ibm.com>
Date: Wed, 9 Dec 2026 11:44:50 +0530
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
Subject: Re: [PATCH net v4 4/8] net/smc: fix the failover catch-up across the
 cursor wrap rollover
To: hexlabsecurity@proton.me, "D. Wythe" <alibuda@linux.alibaba.com>,
        Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Dust Li <dust.li@linux.alibaba.com>, Jakub Kicinski <kuba@kernel.org>,
        Willem de Bruijn <willemb@google.com>,
        Mahanta Jambigi <mjambigi@linux.ibm.com>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>,
        netdev@vger.kernel.org, Stefan Raspl <raspl@linux.ibm.com>,
        Wen Gu <guwen@linux.alibaba.com>,
        Guangguan Wang <guangguan.wang@linux.alibaba.com>,
        Tony Lu <tonylu@linux.alibaba.com>, linux-rdma@vger.kernel.org,
        Wenjia Zhang <wenjia@linux.ibm.com>,
        Hidayath Khan <hidayath@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
 <20261206-b4-disp-7aa83bc6-v4-4-90de285008a0@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-4-90de285008a0@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX2FsJBIbMt8dT
 43Rowc5A3Hh32gE2h0pLVp6QH1LWTNWM2KNu2pZJprWKmmEbvMNykRMbfPWEjlUpWYeAoofdq9M
 xzz1AjSEzcBOQ7WOe38DoWbPRTO0Y2gurS7I+axhO4D9J+LAiq3CWMD6K3ZLmd9JZI7U+1QqLAB
 0G10bdtUU1ASwxyPXVnkzmjyXzZ4oQCQ2X1d4Hd6ViwkVN+l7KiocCQ4eB9aM07Vfa+HaXv/WF3
 BmQ7x25kqea44dIuO4TQ8xPlmaM1a1IHxAO5chDxwRjrovWZhUuGMEBRTrQeRqjjdp+AS7YjURb
 1xOGO9ucKOSzXrKYNPsmKmBa6h6rqS4QYm7ZeLXJpMnRr/T/w0kOjbWHteeaAPudOzYjF806SaP
 6DQ+Los+QpDyt0HCY2KaWNjsPpsZXgiKrMkfuex5+A9NR3Ii05lXD+a8xw7Dt2mPDUMYnyJEloy
 50KLa3LmZ3dQl/AgJJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX0XFACXUyLCMS
 lwkk/7vXo4L7ylpoEDmP/NnaUmQFxAjN5qZIUB0suoDj67+yfvX7JbnQPhKMpm0HOFMuf6gZnBE
 DOcbsRdNRNyWTqegQUjRRt41yoeqvGI=
X-Proofpoint-GUID: mAxZ9p6wfolANwmde9x_zfoOxT1Er2dJ
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b18f1e7 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=9R54UkLUAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=0lSy9TE7-mqai0hDyHAA:9 a=QEXdDO2ut3YA:10
 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-ORIG-GUID: boU38IGUMNo39F0NfySsmkM3IO3vZNAW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090020



On 06/12/26 12:51 pm, Bryam Vargas via B4 Relay wrote:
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
> peer has read no further, and, unlike tx_curs_sent, no failover
> rewinds it. A forged consumer cursor is taken off the wire with no
> check against what was sent; the bound also caps what it can add to
> sndbuf_space.
> 
> Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261029-b4-disp-33001ace-v8-0-f9bb96e17827%40proton.me?part=4
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/smc_cdc.h  | 12 ++++++++++++
>  net/smc/smc_core.c | 16 +++++++++++-----
>  2 files changed, 23 insertions(+), 5 deletions(-)
> 
> diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
> index 74e675407410..27d24a893e87 100644
> --- a/net/smc/smc_cdc.h
> +++ b/net/smc/smc_cdc.h
> @@ -13,6 +13,7 @@
>  #define SMC_CDC_H
>  
>  #include <linux/kernel.h> /* max_t */
> +#include <linux/math64.h>
>  #include <linux/atomic.h>
>  #include <linux/in.h>
>  #include <linux/compiler.h>
> @@ -97,6 +98,17 @@ static inline void smc_curs_add(int size, union smc_host_cursor *curs,
>  	}
>  }
>  
> +/* smc_curs_add() for a value that may exceed size */
> +static inline void smc_curs_advance(unsigned int size,
> +				    union smc_host_cursor *curs, u32 value)
> +{
> +	u64 count = (u64)curs->count + value;
> +	u32 rem;
> +
> +	curs->wrap += div_u64_rem(count, size, &rem);
> +	curs->count = rem;
> +}
> +
>  /* Copy cursor src into tgt */
>  static inline void smc_curs_copy(union smc_host_cursor *tgt,
>  				 union smc_host_cursor *src,
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 303c31db3529..a32f676b19f8 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1054,9 +1054,9 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  			     struct smc_wr_buf *wr_buf)
>  {
>  	struct smc_connection *conn = &smc->conn;
> -	union smc_host_cursor cons, prod, sent;
> +	union smc_host_cursor cons, prep, prod, sent;
>  	int rc = 0;
> -	int diff = 0;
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
>  	}
> 

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
