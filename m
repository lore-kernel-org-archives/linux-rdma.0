Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796851;
	b=gPiECtoEoocr5FjWxtiagrA+GRiWJZcrqntggGIPXL4IqrnxuusI350I3eVHqSkuVp9e
	 31Vbb3FFwxE5XofLuJ7Ji9co1BBx9k40cWyaTrE7bhv8KGFFNTFBs/08fzOUJecemP8HQ
	 acLDnJVRs6gm9ViHNirhWIOE14mLp4/SXSoV1TGHun27MxKGNjq+E7Rgyo5c89XarqaFT
	 r1ZD8WX0qbyuahtZhZkguV3W003eL0GRjPz25YOU6SBjoux9CTsM/P64Y2rH0S6fY0gcd
	 Voo/9YQMVW0gdsb/pbLyzAw8x70uYQJ9sEIrMou5mFuKJ3ZZhoNXtr0MB5Gc3gMAqbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2DdmpGExuDHW+pmUwPI+IwXAL3Zh0BUsCOnglynYhwM=;
	b=WhGzmZeb7KE5Uy5HftkZWpYeKvcU8ij9xYMqNd1/K1H3tpd5pqj0Cun41/5D5TKTqArn
	 hnWjM5EqD0l8dYLIxIXN3urDvx/nY/5HXqTAR9QWSbV9vTn/3rOqHQwbL7WicBYNFLkrI
	 DkMYyGkIYUblpGNTSkxeCcHIJdWcHSpYMTVxuzRIiv4viNa5QlvfTv5cX1QuSt9InRal9
	 700c1x2oOnW9S+ugLcte71HR5A30zB7LC3RY3oRt4rmFMlpUD/IqF+rg2KsTCPT319Pl4
	 zMYmMGwktXwF2fK89uzz9RuHcbZZ9UA1jEGfs/h+ngBg5RHZLfjOwW3+Mdci+RpE9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GFPDV7d9;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FAE606A320;
	Wed,  9 Dec 2026 06:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FAE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GFPDV7d9
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8L0SNZ1887415;
	Wed, 9 Dec 2026 06:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=2DdmpG
	ExuDHW+pmUwPI+IwXAL3Zh0BUsCOnglynYhwM=; b=GFPDV7d9+TY0gmPlh0J7cf
	X45uSG0lRzt68p7xQTXglG8cpwfZJxBxmdfcCAMjxxvE0Ic0t/IKmYA4XDvS9N8w
	WOBtJhnY7i7HcFRdz9QYurTJ+Rr/vp+WI/Dt5hTQ4Z876Ktk8sjZYe5UN2cf7jcS
	0NNXKzsOEul8KgGC9xAESEtoViyfTy1WJnECO73T9TNvBAMje3a2oD7QVwh+LFyq
	R4lhMGo5/8JQeMxLBwQ5Wt6NRwwzv+hizEOd6faidbeMmHe54FP9Mso0fkmb4uLd
	2WnYWavXvI4cS6Jaac6FSZYFawIgK1zwVq203ULSwO/A2+vq7Xlla0iCYOMxwMgg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qens5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:13:59 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B92Ynvc393268;
	Wed, 9 Dec 2026 06:13:58 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjkpsh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:13:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B96Dvpm21168670
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 06:13:57 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 30DD158068;
	Wed,  9 Dec 2026 06:13:57 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 07A065805A;
	Wed,  9 Dec 2026 06:13:49 +0000 (GMT)
Received: from [9.39.25.42] (unknown [9.39.25.42])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 06:13:48 +0000 (GMT)
Message-ID: <809df03f-616f-487b-97d6-ac531f5f2c4d@linux.ibm.com>
Date: Wed, 9 Dec 2026 11:43:47 +0530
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
Subject: Re: [PATCH net v4 2/8] net/smc: do not credit stale CDC completions
 after a link switch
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
 <20261206-b4-disp-7aa83bc6-v4-2-90de285008a0@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-2-90de285008a0@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 7g2sHU4vWNTYDeq9OGwk-R0FjHS-lP9n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX9CHfEo6bSwj/
 IiZkakFP29c5OskZnk/RA8XyM7ObMDNzeDt+fpb28lZTxcc4s6+TQh3swDxYpkmTeexKstjFTBL
 pt9Y0Go6ZAk3TiPUWBj1ZWnq7iZ+ygOwSq5+++pjWnqLVk99WX8JWO09PjHYcdNgKCHNb5se/Dd
 wIw4Bvu+PFnlO40sa2e+2oERfauaGrWBBK1nV5a+2wC5KjjBasf41ixcrB5MKYxzmuhRJSkb0Kq
 z2uglAFL+KrpbdVsuA9hbVB5rPzUBNewnCNpAfMjwORurExaou91WiKFALgkoEQJvZXSc8nKBLY
 pYHZvnkV8JdmlJl5u6yEMDV9fwUmf7FEm0uNnAgpcDL0SEz5CnYTMnItBv6YMqGJakwfNJ/Vu8q
 OicGaqDRTu+ckPQHCgDk+ev456Jqz7C5sSuoRlDzSyWY3QXCWpUOe/kDB/f0mAogO0Y/O+hpXmC
 OJ5QG3Dhj1LQb7pfBjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfXxw0FmM/y3W3t
 RllkmBrc3N8WR8dH1GxQBb1EDeHnEgTDlrkYlaqB+MOm8ys30kjr6kgY8XU7SF2Tjt0I3EqsEZ/
 RuUP6rE0xPVMJ9AC4Lj9OWAVLsseqNc=
X-Proofpoint-GUID: fF4lsVbDXf3L2ymY6HdvKMit7ICE3B85
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b18f1a7 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=7hW-s7asweDFsGz9hKoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090020



On 06/12/26 12:51 pm, Bryam Vargas via B4 Relay wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> When a successful completion on the old link is handled after
> smc_switch_cursor(), it credits bytes that were rewound for resend, so
> the application can overwrite send buffer data before it is resent. A
> connection in a closing state is moved to the new link without a
> rewind. When completions on the two links are then handled out of
> order, one whose cursor is behind tx_curs_fin moves tx_curs_fin back.
> The same bytes are then credited again, which can take sndbuf_space
> past the send buffer size.
> 
> Tag each CDC pend with a switch generation that smc_switch_cursor()
> bumps, and credit a completion only if it is from the current
> generation and its cursor is not behind tx_curs_fin.
> 
> Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/smc.h      |  3 +++
>  net/smc/smc_cdc.c  | 11 ++++++++++-
>  net/smc/smc_cdc.h  | 13 +++++++++++++
>  net/smc/smc_core.c |  1 +
>  4 files changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/net/smc/smc.h b/net/smc/smc.h
> index 36b243b34a9a..96f017938b9c 100644
> --- a/net/smc/smc.h
> +++ b/net/smc/smc.h
> @@ -233,6 +233,9 @@ struct smc_connection {
>  	atomic_t		sndbuf_space;	/* remaining space in sndbuf */
>  	u16			tx_cdc_seq;	/* sequence # for CDC send */
>  	u16			tx_cdc_seq_fin;	/* sequence # - tx completed */
> +	u16			tx_switch_gen;	/* bumped when a link switch
> +						 * rewinds the tx cursors
> +						 */
>  	spinlock_t		send_lock;	/* protect wr_sends */
>  	atomic_t		cdc_pend_tx_wr; /* number of pending tx CDC wqe
>  						 * - inc when post wqe,
> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df321..91e1636021b7 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -36,7 +36,15 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_priv *pnd_snd,
>  	sndbuf_desc = conn->sndbuf_desc;
>  	smc = container_of(conn, struct smc_sock, conn);
>  	bh_lock_sock(&smc->sk);
> -	if (!wc_status && sndbuf_desc) {
> +	/* If a link switch rewound the cursors after this CDC was posted,
> +	 * its bytes are resent on the new link or credited by the switch's
> +	 * catch-up. A cursor behind tx_curs_fin (completions on two links
> +	 * in any order) was credited already.
> +	 */
> +	if (!wc_status && sndbuf_desc &&
> +	    cdcpend->switch_gen == conn->tx_switch_gen &&
> +	    smc_curs_sdiff(sndbuf_desc->len, &conn->tx_curs_fin,
> +			   &cdcpend->cursor) >= 0) {
>  		diff = smc_curs_diff(sndbuf_desc->len,
>  				     &cdcpend->conn->tx_curs_fin,
>  				     &cdcpend->cursor);
> @@ -107,6 +115,7 @@ static inline void smc_cdc_add_pending_send(struct smc_connection *conn,
>  	pend->cursor = conn->tx_curs_sent;
>  	pend->p_cursor = conn->local_tx_ctrl.prod;
>  	pend->ctrl_seq = conn->tx_cdc_seq;
> +	pend->switch_gen = conn->tx_switch_gen;
>  }
>  
>  int smc_cdc_msg_send(struct smc_connection *conn,
> diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
> index 696cc11f2303..74e675407410 100644
> --- a/net/smc/smc_cdc.h
> +++ b/net/smc/smc_cdc.h
> @@ -170,6 +170,18 @@ static inline int smc_curs_comp(unsigned int size,
>  	return smc_curs_diff(size, old, new);
>  }
>  
> +/* signed distance from old to new; the wrap difference is taken as s16,
> + * so the result is correct across the u16 wrap rollover as long as the
> + * wraps of the two cursors are less than 32768 apart
> + */
> +static inline s64 smc_curs_sdiff(unsigned int size,
> +				 union smc_host_cursor *old,
> +				 union smc_host_cursor *new)
> +{
> +	return (s64)(s16)(new->wrap - old->wrap) * size +
> +	       (s64)new->count - old->count;
> +}
> +
>  /* calculate cursor difference between old and new, where old <= new and
>   * difference may exceed size
>   */
> @@ -284,6 +296,7 @@ struct smc_cdc_tx_pend {
>  	union smc_host_cursor	cursor;		/* tx sndbuf cursor sent */
>  	union smc_host_cursor	p_cursor;	/* rx RMBE cursor produced */
>  	u16			ctrl_seq;	/* conn. tx sequence # */
> +	u16			switch_gen;	/* tx_switch_gen at send */
>  };
>  
>  int smc_cdc_get_free_slot(struct smc_connection *conn,
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 73e86100e6db..fb9f6a4eb683 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1058,6 +1058,7 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  	int rc = 0;
>  	int diff;
>  
> +	conn->tx_switch_gen++;	/* completions of earlier sends: no credit */
>  	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);
>  	smc_curs_copy(&fin, &conn->local_tx_ctrl_fin, conn);
>  	/* set prod cursor to old state, enforce tx_rdma_writes() */
> 

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
