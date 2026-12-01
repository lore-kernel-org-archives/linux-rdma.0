Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113136;
	b=Y1vl9lp5Wy9xa52ZfGw9wzZaRy55njJCOEjhqxkOxuVtRI+FXUAtwbtpnSE1xVeLAdAw
	 sn+ZeldaCPnWedKHUA+tU0kwxYa0WIWpHdSg3K13HhfzkQi43bjuWWERp8rKXFWkLI2HP
	 oPPAyMSUXAJAgm93wjnARegCVe9N2qs4ZhYOt7HNuulJdQXLgVORoT2ASNz2bUCFtWhr8
	 FNLUQRnwYzGmxRkdfmawrUC54PUudpy7GHNXgwDWdaWBs+1M8MUvheaWOvSBX56dtpU28
	 XHa8lXVFqpgDh93p3O4JYUwOGW1KJXNjFfrCGRQV3eE/ZsMqdYq5mAwwQpDaWZ/nQ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MuXLuCYGB2QGqIaN/SZqLHz8UL4n8h4wG0eXt8zx1iE=;
	b=ekl/2z8iKtaEzBZ8NdIhyMLMTx06QsWkhfrFRw8sshYUhpzK4kQs8GYkwBWFOFopjTRB
	 5ZG9GBcOcojAKtYgEswCNDz5EJiptqOLRvHSCO1AZ6Ji6iGMWv8dBP8MGesbuqrHNnvna
	 UpaxgBBJfdkMMlAMrCVmDWGWC/OYbkNbqQGRgBr3l1rQOsKoCoaNUlo9qoiZJmXOT5SLK
	 IqeVuuim6jEzFF1JjcjT75vF3d3RsC7b3MNYQJErOgZJmTr7FzRXisQ5Nw0xm1bimmIaI
	 gj3M7hrNqpo7w7T1sAHefJDfclN/ZWNLjU7FK/BjMQYBF+5ayhh5ooQi1o43g785keQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aQO2UOg5;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B01B606A332;
	Tue,  1 Dec 2026 08:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B01B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aQO2UOg5
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14xVsD920164;
	Tue, 1 Dec 2026 08:18:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MuXLuC
	YGB2QGqIaN/SZqLHz8UL4n8h4wG0eXt8zx1iE=; b=aQO2UOg5QzCl5R6/Ig0fqq
	mkqSLBU+LtNSYwtiEdZIqSQqOrrpBZrkmIzjB2tmqcUVBsrxbnBNhuecUGm9IVwY
	Vi/tsKdNDDjBFru0hrMQLOBwp7JACBUvlG6KvrqSNJSHfIuJPGBzUd5Ijo7RGKtb
	vyVcCZJNkPOcJB/aj1t3HhlleFXwx5BHrwNedL8nxTeG1zsVCglsTicn6apbkTDv
	L2/wP5sa8f9yex5MDSFyw2uiB7SSLIw0ZE5MJAJKa7urh7RtgA8JDFZ43k03xvXI
	mCtiGcHLTUKoKb+lbU/TSyt9XmnuJbLNFFnVN8jdpDT3GjEQV0YkSyeO+q5hz6AA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5uqja-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:18:43 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17d9672305769;
	Tue, 1 Dec 2026 08:18:42 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8a9k0c70-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:18:41 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B18Ia7r49217818
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 08:18:36 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0884C2004E;
	Tue,  1 Dec 2026 08:18:36 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9862920043;
	Tue,  1 Dec 2026 08:18:32 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 08:18:32 +0000 (GMT)
Message-ID: <9de0921d-d01c-4cae-8ec2-7d86a3c3f438@linux.ibm.com>
Date: Tue, 1 Dec 2026 13:48:31 +0530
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
Subject: Re: [PATCH net v2 5/6] net/smc: order the urgent mark across the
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
 <20261128-b4-disp-360e65c5-v2-5-d9c05004d430@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261128-b4-disp-360e65c5-v2-5-d9c05004d430@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 2SLamcgz04LLIDuXy4d2APo0EZwVCKm0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzMiBTYWx0ZWRfX1l+TRXCAi0oq
 EOGyJrh4MErUOjIZdBsVsiDEStUoEogwocO6Hnzm7DGpOGwp3d2YfNUbk/fwny8pEYyImw+6FbG
 66andkPnOtrNulYqdBA3UeCqR8pnVkE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzMiBTYWx0ZWRfX47zXCrpZfmJh
 jP9o5Am9Dfdo5b8CF7VfxFnR5wHVatAwHbHHBuaSHtnHnM4ts9LazaVVfGfskwlZPX3mJe3NYr6
 y4sVtjdoLL3vxFj7BBDEY7y7wBDRsi9oCPKef3PYytDQ78whhDv9sNN8aC2Sie5LkSQplxJx6Yf
 +mfk4M/ftWKy0Epgmajs6bFcXTMRcUmyb3a8IYQFY/mGKLyo8GzQ4wperG1Ho7pzinTfY0zZSUM
 /56FK7/8UYxrjAZHQ3Ef4ZBxHRj8Zbm5GD83ar0vA/tt3yiM6h3vHHKqODzXLQcKDT3K8o7lnfJ
 pH/oZZLBa2uBCJkUaqxNOzoNx3oFquNiE2pcqZjzNUwJ0CMCJ+CC7y+LtYTwT5pf/GbOIiVuHU9
 H3mwbonIv7bd5BjWLm1d83qrL8R5lPaoPE5Og3pQMVvKBkxwxnDp6CN/GSUpn1F4AyZWgdSTNut
 sDRvAZJABvkdm1HuBrw==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0e82e3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=KuwVEPTVRAhAxFHL_OUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: W5qaTZ3qaVdXqoswsJTmqF2scTmO6LIJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010032



On 28/11/26 7:53 pm, Bryam Vargas via B4 Relay wrote:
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
> 
> Use smc_curs_sdiff() in both, which orders the two cursors whatever
> their wraps. smc_curs_comp() has no other user; remove it.

SIOCATMARK in smc_ioctl() compares the same two cursors and still uses
smc_curs_diff():
	answ = smc_curs_diff(conn->rmb_desc->len, &cons, &urg) == 1;

With a 16 KiB RMB, urg = {0, 0} and cons = {1, 16383}, this returns 1
although the reader is 32767 bytes past the mark. It also ignores
urg_state, so a connection that never got urgent data (urg_curs is
zeroed) or has a stale mark can report at-mark. Something like:

-	answ = smc_curs_diff(conn->rmb_desc->len,
-			     &cons, &urg) == 1;
+	answ = (conn->urg_state == SMC_URG_VALID ||
+		conn->urg_rx_skip_pend) &&
+	       smc_curs_sdiff(conn->rmb_desc->len,
+			      &cons, &urg) == 1;

Could you fold this into v3?

Also, smc_curs_sdiff() comes from 2/6 and the smc_curs_comp() caller
is removed in 4/6, both with a different Fixes tag, so this patch
does not build on its own in stable. Please add a dependency note:

Cc: stable@vger.kernel.org # depends on 2/6 and 4/6

Thanks,
Sidraya
> 
> Fixes: de8474eb9d50 ("net/smc: urgent data support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/smc_cdc.h | 13 -------------
>  net/smc/smc_rx.c  | 11 ++++++-----
>  2 files changed, 6 insertions(+), 18 deletions(-)
> 
> diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
> index 4b586a20dfc2..eecd0cc5bb79 100644
> --- a/net/smc/smc_cdc.h
> +++ b/net/smc/smc_cdc.h
> @@ -167,19 +167,6 @@ static inline int smc_curs_diff(unsigned int size,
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
>   * so it holds across the u16 wrap rollover, for cursors less than 32768
>   * rings apart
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

