Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805355;
	b=idzYsaWT0TNl1iYINgbRcvTdNF+4eudyUZwfUUuleIuJTLdJg+9OmuUDJPCByzclxnTA
	 jSDg32mnQUqt2X9KDAVgkIXAROEAJd6aBAKM3w560Qz0dOoWxF7+vJHnlKwFQF8V24UkW
	 TEm6ISzSCfCLkt/rOaKCLM0j7WQK80iGhqXpuHsLSIVkoH9qhFN3aAAe/UauXBNKNtr8d
	 ukD+Za7CYRIodyC4pBGQqOqdOPRCtwhRXEfna6avedQMBKi4OqoUR7ttVsiyTvAgIpWIO
	 fz/mnMLV+xhCEc8/mrmtwN4I2cOEzqNF0u9iw+FpAkDJp3oaWaGfVk2h/MPUfLm30Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mhYR9HfU04DGxC8KuOuvFZ6XxXyjrg1wz+tvCRV8PYM=;
	b=P3+QL8EXKnnKV6ycoMiaPpaoGPz+twvyw2RkLHZwaRqILBncaFMm3tvuwqyAJlisfk/2
	 BCWkE6Kdlzh3R2nbRTuJsrrXNmcywKqxm+d86BuOk9WD5qXY2ND67G0zLLhH7MSIadQSv
	 f8CQ5lyoQLiU5o2RYAgAwWWs4Q6xTA52qzozF6VpaLnurHwPobiIwcpu2I9N9uV8v7R78
	 GrtRAFzQ4qD/TURlWhDBlEEyhBi4UhPICyHU5BYRikoMRuTqL/KkEe8qfxDqwmo0fzmeq
	 GE3e3wLUzTlENt37Ls/Y1+oVQIf7pw7jT6doiEuiF5Ok1MLgUOeQI+8QYu2UapvtpxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="R/YWgR5s";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39557606A31D;
	Wed,  9 Dec 2026 08:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39557606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=R/YWgR5s
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9818Po1906341;
	Wed, 9 Dec 2026 08:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=mhYR9H
	fU04DGxC8KuOuvFZ6XxXyjrg1wz+tvCRV8PYM=; b=R/YWgR5s76ecoMVMzxMGfp
	gXfcs8kaxh+8CoTJtEMie0Z5/rfd225PGuHQWN6DEwXWXBmNBX2iyAyfuN8Hvzz3
	gKhBzfmHbePg0L7fC1z4rIzDcPZFo4j1S3BAXTTgvcRfNOw/WQPTbnNmRyeYZ3nn
	M7EXt6jSfHUOXLPu4Qk5qxK8RG4a7SD1mxO9/OtzcfYmlQL+6H+NlW0rN3ifvDi6
	HDUF+zNDiFMBqPxZxX3Asz5U6pAsGICxyTBcMKm9mk+yyb2cHyhduKqOzYs99sOv
	mApROE3RTwr9rFQnd6kqTdki/q3fH01EenM32rCSLP6MEXNf1LdcjI2tkSQibkig
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7qj83-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:35:36 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YqAg456093;
	Wed, 9 Dec 2026 08:35:36 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j68jqg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:35:36 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B98ZY3s24838670
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:35:34 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 782C758061;
	Wed,  9 Dec 2026 08:35:34 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 99C7E5805D;
	Wed,  9 Dec 2026 08:35:27 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 08:35:27 +0000 (GMT)
Message-ID: <25bd2498-b37d-476d-8eb3-6dc1db9f0372@linux.ibm.com>
Date: Wed, 9 Dec 2026 14:05:25 +0530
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
Subject: Re: [PATCH net v4 5/8] net/smc: order the urgent mark across the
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
 <20261206-b4-disp-7aa83bc6-v4-5-90de285008a0@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-5-90de285008a0@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX1/dlc/+Q2dsD
 OCnFP6MQb9AbUAwEw8U9D2SBb3tCKzC3UexeNj7fBe0mfiEAdvfc6NtvM7chBoWdvp1HAM3lnTw
 65yytR7Vu2mQwRd9pU5fFpjs/5K034qpPcSKOfQxN0AlitCdhbwu391MQDVh911DhCT/Ofl5ZKw
 ZzLgA1tf6k1hkbKkNQ8HDG0s0ngUAVXEw6DOkfqkilhZ3DD3EYIAV2guo+KyM4HmLa5ANHkd7WM
 IPe4daj9Bbpv5F2aPzVRhA32IUAiLAOAATEIKrqXuXzTEcgzPEM8c4CFqkk9r9AZZ96gIDDYBCj
 MZ+olM+F8i1Fh2Y9CUWs2uKziRZn4DRLVKBBomLVjz/joBZhNTlmEC9n5NfEjuW9KWays4zXsC+
 uSaW6/AozhgNQGeFHQPXf2MIO2G51qeNMwcYLVjckTU5RRUd86t6Ye1ZD89T5IBSqFJ0irm27o+
 NdK1914K0ZiBY006IwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX3XDfZeO7Le9d
 AN5w1+F6QLGsbAVVG3+wr6DIWCUiNsfrGIM57YeK8LIiD1MdXTcoWhLvgJZ0+AswBdLEbyDxUKV
 ojjUz30EE8p3EvfhHbPMtxXNb9J9Qu8=
X-Proofpoint-GUID: wdxfb1D2i9lSQOMYu9qUk3SVsTm6OgW1
X-Proofpoint-ORIG-GUID: 6ACDKLrO4-OLIOUL8S6vl43MNjTTTc_w
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1912d9 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=7RXAVy2VdIbM34Nd6LAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030



On 06/12/26 12:51 pm, Bryam Vargas via B4 Relay wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> smc_rx_update_consumer() orders the consumer cursor against urg_curs
> with smc_curs_comp(), which misorders them across the 65535 -> 0
> rollover of the RMB wrap. Without SO_OOBINLINE, with the reader on wrap
> 65535 and the urgent byte on wrap 0, the mark reads as already passed:
> urg_state becomes SMC_URG_READ before the byte is reached and
> recv(MSG_OOB) fails with -EINVAL. The urgent byte, which bytes_to_rcv
> leaves out, is then never skipped. The sender waits for its urgent data
> to be consumed before it sends more, so the connection stalls.
> smc_rx_recv_urg() compares the same two cursors with smc_curs_diff(). A
> consumer cursor that is past the mark on the RMB's next wrap reads as
> far behind it, and urg_rx_skip_pend is set with nothing left to skip.
> SIOCATMARK uses smc_curs_diff() as well and does not test urg_state:
> with urg_curs at the start of the RMB, a reader one byte short of the
> RMB's end is at the mark only on the wrap before the mark's, but is
> told it is at the mark on every wrap except the mark's own. That
> includes a connection that never received urgent data, where urg_curs
> is zero.
> 
> In all three places, use smc_curs_sdiff(), which orders the two
> cursors across the wrap rollover. Let SIOCATMARK report the mark only
> while it is valid or a skip of its byte is pending. smc_curs_comp() has
> no other user; remove it.
> 
> Fixes: de8474eb9d50 ("net/smc: urgent data support")
> Cc: stable@vger.kernel.org # depends on "net/smc: do not credit stale CDC completions after a link switch" and "net/smc: fix the failover catch-up across the cursor wrap rollover"
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/af_smc.c  |  6 ++++--
>  net/smc/smc_cdc.h | 13 -------------
>  net/smc/smc_rx.c  | 11 ++++++-----
>  3 files changed, 10 insertions(+), 20 deletions(-)
> 
> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a12..3877a3a4cbae 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -3277,8 +3277,10 @@ int smc_ioctl(struct socket *sock, unsigned int cmd,
>  		} else {
>  			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
>  			smc_curs_copy(&urg, &conn->urg_curs, conn);
> -			answ = smc_curs_diff(conn->rmb_desc->len,
> -					     &cons, &urg) == 1;
> +			answ = (conn->urg_state == SMC_URG_VALID ||
> +				conn->urg_rx_skip_pend) &&
> +			       smc_curs_sdiff(conn->rmb_desc->len,
> +					      &cons, &urg) == 1;
>  		}
>  		break;
>  	default:
> diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
> index 27d24a893e87..ae2cf74a0547 100644
> --- a/net/smc/smc_cdc.h
> +++ b/net/smc/smc_cdc.h
> @@ -169,19 +169,6 @@ static inline int smc_curs_diff(unsigned int size,
>  	return max_t(int, 0, (new->count - old->count));
>  }
>  
> -/* calculate cursor difference between old and new - returns negative
> - * value in case old > new
> - */
> -static inline int smc_curs_comp(unsigned int size,
> -				union smc_host_cursor *old,
> -				union smc_host_cursor *new)
> -{
> -	if (old->wrap > new->wrap ||
> -	    (old->wrap == new->wrap && old->count > new->count))
> -		return -smc_curs_diff(size, new, old);
> -	return smc_curs_diff(size, old, new);
> -}
> -
>  /* signed distance from old to new; the wrap difference is taken as s16,
>   * so the result is correct across the u16 wrap rollover as long as the
>   * wraps of the two cursors are less than 32768 apart
> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 63c178c10bf1..564b976426ca 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -62,14 +62,15 @@ static int smc_rx_update_consumer(struct smc_sock *smc,
>  	struct smc_connection *conn = &smc->conn;
>  	struct sock *sk = &smc->sk;
>  	bool force = false;
> -	int diff, rc = 0;
> +	int rc = 0;
> +	s64 diff;
>  
>  	smc_curs_add(conn->rmb_desc->len, &cons, len);
>  
>  	/* did we process urgent data? */
>  	if (conn->urg_state == SMC_URG_VALID || conn->urg_rx_skip_pend) {
> -		diff = smc_curs_comp(conn->rmb_desc->len, &cons,
> -				     &conn->urg_curs);
> +		diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
> +				      &conn->urg_curs);
>  		if (sock_flag(sk, SOCK_URGINLINE)) {
>  			if (diff == 0) {
>  				force = true;
> @@ -330,8 +331,8 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
>  				rc = memcpy_to_msg(msg, &conn->urg_rx_byte, 1);
>  			len = 1;
>  			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
> -			if (smc_curs_diff(conn->rmb_desc->len, &cons,
> -					  &conn->urg_curs) > 1)
> +			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
> +					   &conn->urg_curs) > 1)
>  				conn->urg_rx_skip_pend = true;
>  			/* Urgent Byte was already accounted for, but trigger
>  			 * skipping the urgent byte in non-inline case
> 

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
