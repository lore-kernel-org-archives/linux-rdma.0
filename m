Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796893;
	b=Pt28znaklOLdFI0RUMCmq8v+nf+12SozZnbP2s2237W3srw932ppndUkZTQJvt2+W1Cv
	 kbDSJl0e5kWSBHKS0Eec5/fsDfRsGKMHkV2UNcoTKdEQrHSpU9+JAD2zrl6amPIlXmUhe
	 HiMRZNgjOYlVaH7mt0bM4ip0pwol/tTB38RrN+epYn9cqeETfczIFIhjawerQQ6XhDrmM
	 MGrdFDgafmT2tQg52E8PJWfVsiUNxJY9Ug1mCS3F4akucRPoCoDZCTbyNfoxOdQVqlMPI
	 my0/Fmt/zmmN6loIo+Z6MNNIsXYVlzzAFaUPrVQkWlyQiXPdPBOAw3XYK875oIA/pVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1lCOguxswMThdpild23o6hBh2Z9BWiRVXHiL+PpZU/0=;
	b=3v1oRhvrpnOqo22Z6AOQTBeY2dAmWpHytuI/X3ixYWlN65fCkTHuDgI6o+Qo6gTkAkw6
	 pp3pfx7v/Fjd5FMP2j4V1BmU4qAAV2hQ7ORfHFFv4x43VGY5Bp/hGgZpMraIOIWwcf48a
	 hFIM0vNGr7qcePKd3FETnPFuvCyPw1F/hCnPDCHsGCO5qayMf7VGNkmMGtDaL19p/Tupo
	 drLDChHY+jhlcA9ja6LXsIl4ynA3pyQf3Tokd53uKrF6g0jGNaQrpRA4BEZpGmwlGSCAU
	 YUXmzEZg1a6k7OPLDms/fAayOneS2xDQSOTpyUH6Cvqn1AJ7WzkaHl4RJKkNHOXBOvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VgVILWEc;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFD0606A31D;
	Wed,  9 Dec 2026 06:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VgVILWEc
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8L06FD2046678;
	Wed, 9 Dec 2026 06:14:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=1lCOgu
	xswMThdpild23o6hBh2Z9BWiRVXHiL+PpZU/0=; b=VgVILWEcF9qKNIrcbMu4vu
	uTx6f9su08UMPYcGSEC3O5w5/idyCKvk3sf31XyIhxaTQF0MO4LGD5OYNzDeQe9t
	8CP5vMV6ttygBgjCR47AiOOPwJ0N4a/ZfO48UwxlEu4fmTZUOERDd/ix9nLtn4UL
	2Jl4bB7j5Vto4IQnGf244HxBGuszrCNoj2/hlvMh8dRfzq8JMdCcWu2lBZJGVI6Y
	XXDi+lInjymrfaG+CIJKisCrb0iara05udZ+pDl5Sz0Wn9aqZZ2RlTIvaIHd+02B
	ZVtATbIeV44LBBiVMJ/hxVbK6XYlU4D6fwP8iIo2BXSUhYCzBIceCnBc8IzEWf2w
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43a8ea-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:14:31 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B92Thpq523722;
	Wed, 9 Dec 2026 06:14:31 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6kksx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 06:14:31 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B96DZMq29229816
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 06:13:35 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50A4458061;
	Wed,  9 Dec 2026 06:14:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 066F95803F;
	Wed,  9 Dec 2026 06:14:20 +0000 (GMT)
Received: from [9.39.25.42] (unknown [9.39.25.42])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 06:14:19 +0000 (GMT)
Message-ID: <489a91b3-c6b1-45b0-917f-7b6a78a102d1@linux.ibm.com>
Date: Wed, 9 Dec 2026 11:44:18 +0530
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
Subject: Re: [PATCH net v4 3/8] net/smc: store each cursor once in
 smc_switch_cursor()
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
 <20261206-b4-disp-7aa83bc6-v4-3-90de285008a0@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-3-90de285008a0@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfX9RWCFati7Igp
 qF8Qopd2GOvYyxO5xgccnDsbBYTvAfvmeoBxBHQcgHvwRvYCWjDCk16cuL2ePN/coPdRJy+db3h
 fixPQx0vlCUcOtg5P/kKHPj3OwQZ6l1cXmUzY0mJWfbpgag4wl4kPgIav+AsZL1T5fAYzBwRhKZ
 soPMGKFAzbeFWohFk18Wn7yW59hKHxI2CpYXKlqGHW/WLvVr9AKuHX7Gd+QBxhNv5mde8SLQ+3M
 bjB8iMlDask9HK7yAWD6e57HSx+hriWPbhbjUCo3q70FKtu6yDCLvmhgwmUmisX0kkjANQm/S6c
 07cMOm55DB3h+n566wOFtgRhLbhoM/sBNjAFqWoB9y9BY/bfTGnaZyPygFleAOmLYqCXLmLe0hz
 +PLqXbXFAciOiNNuOPwmoJ0Yyh8Piq5dqgbZLY8WaTScA+TRAz6n6WjeZg5WtJRkMP/wCAD4rcJ
 UgL8zpL3EoO+7xRFzhA==
X-Proofpoint-GUID: xE0iTpulvHuPQubFaclSoEy6t9b9J1vH
X-Proofpoint-ORIG-GUID: RAms4spYDSicn736WQ5ORW1pkaKoSG0u
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b18f1c8 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=Gbe8TRwyPYOFa5_HTVYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyMCBTYWx0ZWRfXw2DKCc30xO3e
 wn3FPueFqOggNKzz+S4rVbo7Yrx06bCrTFDX3GnbQEWKCf7EFUb2uyWQfOnA1oTcQt5wPIvAOnY
 a95B1ENxr2Ywh0HmesMOFGofgRB/IMY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090020



On 06/12/26 12:51 pm, Bryam Vargas via B4 Relay wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> smc_switch_cursor() rewinds tx_curs_sent and local_tx_ctrl.prod, then
> advances them and the two fin cursors in place with smc_curs_add(),
> which updates count and wrap in separate steps. smc_tx_prepared_sends()
> reads tx_curs_sent without send_lock or the socket spinlock, e.g. from
> smc_close_stream_wait(): a cursor caught between the wrap increment and
> the reduction of the count reads as nothing left to send, and close()
> stops waiting while data is still queued.
> 
> Compute the cursors on local copies and store each of them once with
> smc_curs_copy(), as smc_tx_rdma_writes() does.
> 
> Keep the store of tx_curs_sent before the credit to sndbuf_space, as it
> is now: smc_tx_sendmsg() can take that space while the switch runs, and
> smc_tx_prepared_sends() needs tx_curs_prep within one send buffer of
> tx_curs_sent.
> 
> Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
> Closes: https://lore.kernel.org/all/sashiko-outbox-215218@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/smc_core.c | 46 ++++++++++++++++++++++++++--------------------
>  1 file changed, 26 insertions(+), 20 deletions(-)
> 
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index fb9f6a4eb683..303c31db3529 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1054,35 +1054,41 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  			     struct smc_wr_buf *wr_buf)
>  {
>  	struct smc_connection *conn = &smc->conn;
> -	union smc_host_cursor cons, fin;
> +	union smc_host_cursor cons, prod, sent;
>  	int rc = 0;
> -	int diff;
> +	int diff = 0;
>  
>  	conn->tx_switch_gen++;	/* completions of earlier sends: no credit */
> -	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);
> -	smc_curs_copy(&fin, &conn->local_tx_ctrl_fin, conn);
> -	/* set prod cursor to old state, enforce tx_rdma_writes() */
> -	smc_curs_copy(&conn->local_tx_ctrl.prod, &fin, conn);
> +	/* The cursors of the connection have readers outside send_lock and
> +	 * the socket spinlock: work on copies and store each cursor once.
> +	 */
> +	smc_curs_copy(&sent, &conn->tx_curs_fin, conn);
> +	smc_curs_copy(&prod, &conn->local_tx_ctrl_fin, conn);
>  	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
>  
> -	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &fin) < 0) {
> -		/* cons cursor advanced more than fin, and prod was set
> -		 * fin above, so now prod is smaller than cons. Fix that.
> +	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &prod) < 0) {
> +		/* cons cursor advanced more than fin: the peer has read
> +		 * that far, so resend from there and count it as confirmed.
> +		 */
> +		diff = smc_curs_diff(conn->peer_rmbe_size, &prod, &cons);
> +		smc_curs_add(conn->sndbuf_desc->len, &sent, diff);
> +		smc_curs_add(conn->peer_rmbe_size, &prod, diff);
> +		smc_curs_copy(&conn->tx_curs_fin, &sent, conn);
> +		smc_curs_copy(&conn->local_tx_ctrl_fin, &prod, conn);
> +	}
> +	/* set the sent and prod cursors to the resend's start, enforce
> +	 * tx_rdma_writes()
> +	 */
> +	smc_curs_copy(&conn->tx_curs_sent, &sent, conn);
> +	smc_curs_copy(&conn->local_tx_ctrl.prod, &prod, conn);
> +	if (diff > 0) {
> +		/* after tx_curs_sent is stored: a sender that takes this
> +		 * space moves tx_curs_prep, which has to stay within one
> +		 * send buffer of tx_curs_sent
>  		 */
> -		diff = smc_curs_diff(conn->peer_rmbe_size, &fin, &cons);
> -		smc_curs_add(conn->sndbuf_desc->len,
> -			     &conn->tx_curs_sent, diff);
> -		smc_curs_add(conn->sndbuf_desc->len,
> -			     &conn->tx_curs_fin, diff);
> -
>  		smp_mb__before_atomic();
>  		atomic_add(diff, &conn->sndbuf_space);
>  		smp_mb__after_atomic();
> -
> -		smc_curs_add(conn->peer_rmbe_size,
> -			     &conn->local_tx_ctrl.prod, diff);
> -		smc_curs_add(conn->peer_rmbe_size,
> -			     &conn->local_tx_ctrl_fin, diff);
>  	}
>  	/* recalculate, value is used by tx_rdma_writes() */
>  	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));
> 

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
