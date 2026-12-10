Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883280;
	b=Mr1iFiw58Cl5EwNMpNbJJBEwPDskP/gvze3oNDC2h/mEf/6cHGCAJ4X/Nvn8WagyXVcI
	 iBNWSgFqdAzZO/HbnrV6uweqis5ZphcaY3Gu0lxtq3zWctKAdIkVPCi2GCmXo0RzUKgNR
	 5cXpIJ+FRfXFMEmuEgiMaH0wZZjNrc/Bbmc5cgeRZOziuD4dxNNnziDLuQojWFm5LNyH5
	 nyolu/f3MA8m+S/PqKa016V78AlLSalw+JEGax4UJB+mjS5eK6iv+hKFE3lEoFpgRhGaP
	 SrU3ClMus8/bP+ZBekqS47T5YFFt/TPB1gH1Ezh43zPNO+SyM4heFpErhu3uHgqMrpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883280;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QqxNVmA1ikk6QRDMjN9XwHV5hsVWBlTAAYCUQVxtr3g=;
	b=rO5tZxHvfxqs+ebDTUmIvWxCvNGJ6ebF7Udsgv7fphaj3YoQ8iXpkhuwk8TiKcGdODGr
	 gqn+iz+w8r1LcJ18A50/Y2eeneZjGIlWuih0rHMUKujIVey2ecCdx4TyqQJJ+z2FBeA6J
	 nQMBxZ8C+pBZBGoSAK2RSEG42AGNWnPVQ92GCz23paVlUiFrKThEI3zvPWThzUocTFRMn
	 Gg+15Ed9CL8RI0mx5HmMuC2qmW0eMxwa6weDI4r2OAvY4EkEAAC8wrYtHWpfddXABOjZQ
	 5yIattKexnlwXJ+l2+K/KEARkLVOx65DMl2iYTp7o5geksTzntft216piBsw8A0KkcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nP1hudjo;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83063606A32F;
	Thu, 10 Dec 2026 06:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83063606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nP1hudjo
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA61unn073185;
	Thu, 10 Dec 2026 06:14:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=QqxNVm
	A1ikk6QRDMjN9XwHV5hsVWBlTAAYCUQVxtr3g=; b=nP1hudjojpwRHt07g+r9ii
	pgpE0lXyGNdc1sFZ4N6QCC8rbG2jFxJIbVGN+L9Q9NnmGPEuN5wP5xbjMkqwbjQg
	bQYeMJ7sq6Hmz58Od2Fiwf0vxF0nWdfx9bBLAghOMWeR0cUUx7kvaf4JbQAi4iMa
	aGuTm1qLp1XjFH9e2mPCi25ZPX7xnms98fa6tolRGsd/doJpSmJ/69567cI2br2V
	3JdExonfXwyViDg1BvrkTl+W0Qi5FfMk3oGDDX3Tyr1Y4st0ryFq+8gAKV1po8Ot
	Toz7AE1a/GpZXwKF9z7ujOpeauQcrjALMEPOQj14tTcM15gtbFX1Rf3oYnIt/LrQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43fw0m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:14:31 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA1lhof1674509;
	Thu, 10 Dec 2026 06:14:30 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjr6k4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:14:30 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6ERik28312106
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:14:27 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5F72158065;
	Thu, 10 Dec 2026 06:14:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 92B7258062;
	Thu, 10 Dec 2026 06:14:20 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:14:20 +0000 (GMT)
Message-ID: <076d9b16-48b7-472c-9f2e-8f86b2c59f11@linux.ibm.com>
Date: Thu, 10 Dec 2026 11:44:19 +0530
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
Subject: Re: [PATCH net v4 6/8] net/smc: update the urgent state under the
 socket spinlock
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
 <20261206-b4-disp-7aa83bc6-v4-6-90de285008a0@proton.me>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-6-90de285008a0@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfXyR4yCoFW/Rh5
 bxpzozoMFZaRkISFuNo/7N4GcUPsZ6v6f/CX7VQZVtT3wzoMLYaR1Cj7NbUPSRxdQ7HNW5SSNN4
 5a4UIa33zUYIixb/tohNlE1YfUzU/7qg92tYEqv0mAMf7IHkFkGAsCbtZHaYFHxM9DASv9VOlTz
 3eFJmnfq2dC6S4hVh+IPGbYFTvQUq1l/EH0Jjncd3Yt4h8DpZYnlphiDCPDnFZYAhg0NvnPZ9iR
 LZnNTVZz6kq8Knpjelq4ZW5qAhhevNVbDrs4Aex5swt+Etu+YPjmeLvhRBG6mN83j+Ft0OqCHrA
 Ad5s9eBZ3EJ7ss4vdKPqK1iTlyS9Z9UP2VWrrfwwaxQ6Ir8M4KdCTgzUBH1spM1aEkFHiXKW9bZ
 F2rC75RUSgvt6vsMmoHnzq6ah5w4lohHA6ddzfqokQPYzNUYcUbMOrwGVHrKup4FioERtfGIjpy
 yFuYjza/NpOE9aovZyA==
X-Proofpoint-GUID: AsU79lGFImdgWlgDV3uJMW4vlmThXgz_
X-Proofpoint-ORIG-GUID: 2pS0otD008Zi9Fbf7VItzEx3Gu7lt_NL
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a4347 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=-KENhO965nGMJh9WI8QA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX7SCUVQPsTS4v
 /7HMzJSXCWLqj2Xo0u1mEF3A+gGhNC+u/cHsehoj88CV0t0OyLsrRnbJTgW5jeX9vNMJDpUMA2r
 ShQDQK3E22h0W0ZbTqShO05Qbs1qtpA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100023



On 06/12/26 12:51 pm, Bryam Vargas via B4 Relay wrote:
> From: Bryam Vargas <hexlabsecurity@proton.me>
> 
> smc_cdc_msg_recv_action() sets a new urgent mark, byte and state under
> the socket spinlock, even while a reader owns the socket. The reader
> tests and changes urg_state under the socket lock only. In
> smc_rx_recv_urg(), a second urgent byte that arrives after the state was
> set to SMC_URG_READ is returned in place of the first, and the next
> recv(MSG_OOB) returns it again. In smc_rx_update_consumer(), a mark set
> after the test is overwritten with SMC_URG_READ: its byte is neither
> returned nor skipped, and the sender, which waits for its urgent data
> to be consumed, stalls.
> 
> Take the socket spinlock around both test-and-set sequences.
> smc_rx_update_consumer() takes it only after a test without the lock
> finds a mark or a pending skip, so a read with no urgent data is
> unchanged. The lines in smc_rx_recv_urg() after its SMC_URG_VALID block
> could only be reached through this race; drop them.
> 
> SIOCATMARK copies urg_curs and then tests urg_state: take the spinlock
> there as well, so that a mark set between the two is not paired with
> the old cursor.
> 
> The first test in smc_rx_update_consumer() stays without the lock.
> Mark it, and the other reads of urg_state outside the spinlock, with
> READ_ONCE(); the writes that can race with them use WRITE_ONCE().
> 
> Fixes: de8474eb9d50 ("net/smc: urgent data support")
> Closes: https://lore.kernel.org/all/sashiko-outbox-215220@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
> ---
>  net/smc/af_smc.c  |  10 ++++-
>  net/smc/smc_cdc.c |   4 +-
>  net/smc/smc_rx.c  | 111 +++++++++++++++++++++++++++++++++---------------------
>  3 files changed, 79 insertions(+), 46 deletions(-)
> 
> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index 3877a3a4cbae..2c4824c6f245 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -2946,7 +2946,7 @@ __poll_t smc_poll(struct file *file, struct socket *sock,
>  				mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP;
>  			if (sk->sk_state == SMC_APPCLOSEWAIT1)
>  				mask |= EPOLLIN;
> -			if (smc->conn.urg_state == SMC_URG_VALID)
> +			if (READ_ONCE(smc->conn.urg_state) == SMC_URG_VALID)
>  				mask |= EPOLLPRI;
>  		}
>  	}
> @@ -3275,12 +3275,20 @@ int smc_ioctl(struct socket *sock, unsigned int cmd,
>  		    smc->sk.sk_state == SMC_CLOSED) {
>  			answ = 0;
>  		} else {
> +			/* smc_cdc_msg_recv_action() sets a new mark under
> +			 * the socket spinlock, even while we own the socket:
> +			 * read the mark together with its state.
> +			 */
> +			local_bh_disable();
> +			bh_lock_sock(&smc->sk);
>  			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
>  			smc_curs_copy(&urg, &conn->urg_curs, conn);
>  			answ = (conn->urg_state == SMC_URG_VALID ||
>  				conn->urg_rx_skip_pend) &&
>  			       smc_curs_sdiff(conn->rmb_desc->len,
>  					      &cons, &urg) == 1;
> +			bh_unlock_sock(&smc->sk);
> +			local_bh_enable();
>  		}
>  		break;
>  	default:
> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 91e1636021b7..6eccb5c879c3 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -302,7 +302,7 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,
>  
>  	/* new data included urgent business */
>  	smc_curs_copy(&conn->urg_curs, &conn->local_rx_ctrl.prod, conn);
> -	conn->urg_state = SMC_URG_VALID;
> +	WRITE_ONCE(conn->urg_state, SMC_URG_VALID);
>  	if (!sock_flag(&smc->sk, SOCK_URGINLINE))
>  		/* we'll skip the urgent byte, so don't account for it */
>  		(*diff_prod)--;
> @@ -397,7 +397,7 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  		if (conn->local_rx_ctrl.prod_flags.write_blocked)
>  			smc->sk.sk_data_ready(&smc->sk);
>  		if (conn->local_rx_ctrl.prod_flags.urg_data_pending)
> -			conn->urg_state = SMC_URG_NOTYET;
> +			WRITE_ONCE(conn->urg_state, SMC_URG_NOTYET);
>  	}
>  
>  	/* trigger sndbuf consumer: RDMA write into peer RMBE and CDC */
> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 564b976426ca..fd58d4cb6594 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -67,26 +67,41 @@ static int smc_rx_update_consumer(struct smc_sock *smc,
>  
>  	smc_curs_add(conn->rmb_desc->len, &cons, len);
>  
> -	/* did we process urgent data? */
> -	if (conn->urg_state == SMC_URG_VALID || conn->urg_rx_skip_pend) {
> -		diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
> -				      &conn->urg_curs);
> -		if (sock_flag(sk, SOCK_URGINLINE)) {
> -			if (diff == 0) {
> -				force = true;
> -				rc = 1;
> -				conn->urg_state = SMC_URG_READ;
> +	/* did we process urgent data? smc_cdc_msg_recv_action() sets a new
> +	 * mark under the socket spinlock, even while we own the socket:
> +	 * test again under the spinlock. A mark set after the first test is
> +	 * left to the next call, like one set after the unlock.
> +	 */
> +	if (READ_ONCE(conn->urg_state) == SMC_URG_VALID ||
> +	    conn->urg_rx_skip_pend) {
> +		local_bh_disable();
> +		bh_lock_sock(sk);
> +		if (conn->urg_state == SMC_URG_VALID ||
> +		    conn->urg_rx_skip_pend) {
> +			diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
> +					      &conn->urg_curs);
> +			if (sock_flag(sk, SOCK_URGINLINE)) {
> +				if (diff == 0) {
> +					force = true;
> +					rc = 1;
> +					WRITE_ONCE(conn->urg_state,
> +						   SMC_URG_READ);
> +				}
> +			} else {
> +				if (diff == 1) {
> +					/* skip urgent byte */
> +					force = true;
> +					smc_curs_add(conn->rmb_desc->len,
> +						     &cons, 1);
> +					conn->urg_rx_skip_pend = false;
> +				} else if (diff < -1)
> +					/* we read past urgent byte */
> +					WRITE_ONCE(conn->urg_state,
> +						   SMC_URG_READ);
>  			}
> -		} else {
> -			if (diff == 1) {
> -				/* skip urgent byte */
> -				force = true;
> -				smc_curs_add(conn->rmb_desc->len, &cons, 1);
> -				conn->urg_rx_skip_pend = false;
> -			} else if (diff < -1)
> -				/* we read past urgent byte */
> -				conn->urg_state = SMC_URG_READ;
>  		}
> +		bh_unlock_sock(sk);
> +		local_bh_enable();
>  	}
>  
>  	smc_curs_copy(&conn->local_tx_ctrl.cons, &cons, conn);
> @@ -314,42 +329,52 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
>  	struct smc_connection *conn = &smc->conn;
>  	union smc_host_cursor cons;
>  	struct sock *sk = &smc->sk;
> +	bool valid;
> +	char byte;
>  	int rc = 0;
>  
> -	if (sock_flag(sk, SOCK_URGINLINE) ||
> -	    !(conn->urg_state == SMC_URG_VALID) ||
> -	    conn->urg_state == SMC_URG_READ)
> +	if (sock_flag(sk, SOCK_URGINLINE))
>  		return -EINVAL;
>  
> -	SMC_STAT_INC(smc, urg_data_cnt);
> -	if (conn->urg_state == SMC_URG_VALID) {
> -		if (!(flags & MSG_PEEK))
> -			smc->conn.urg_state = SMC_URG_READ;
> -		msg->msg_flags |= MSG_OOB;
> +	/* smc_cdc_msg_recv_action() sets a new mark and byte under the
> +	 * socket spinlock, even while we own the socket: take the byte
> +	 * together with the state it belongs to.
> +	 */
> +	local_bh_disable();
> +	bh_lock_sock(sk);
> +	valid = conn->urg_state == SMC_URG_VALID;
> +	if (valid) {
> +		byte = conn->urg_rx_byte;
>  		if (len > 0) {
> -			if (!(flags & MSG_TRUNC))
> -				rc = memcpy_to_msg(msg, &conn->urg_rx_byte, 1);
> -			len = 1;
>  			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
>  			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
>  					   &conn->urg_curs) > 1)
>  				conn->urg_rx_skip_pend = true;
> -			/* Urgent Byte was already accounted for, but trigger
> -			 * skipping the urgent byte in non-inline case
> -			 */
> -			if (!(flags & MSG_PEEK))
> -				smc_rx_update_consumer(smc, cons, 0);
> -		} else {
> -			msg->msg_flags |= MSG_TRUNC;
>  		}
> -
> -		return rc ? -EFAULT : len;
> +		if (!(flags & MSG_PEEK))
> +			WRITE_ONCE(conn->urg_state, SMC_URG_READ);
>  	}
> +	bh_unlock_sock(sk);
> +	local_bh_enable();
> +	if (!valid)
> +		return -EINVAL;
>  
> -	if (sk->sk_state == SMC_CLOSED || sk->sk_shutdown & RCV_SHUTDOWN)
> -		return 0;
> +	SMC_STAT_INC(smc, urg_data_cnt);
> +	msg->msg_flags |= MSG_OOB;
> +	if (len > 0) {
> +		if (!(flags & MSG_TRUNC))
> +			rc = memcpy_to_msg(msg, &byte, 1);
> +		len = 1;
> +		/* Urgent Byte was already accounted for, but trigger
> +		 * skipping the urgent byte in non-inline case
> +		 */
> +		if (!(flags & MSG_PEEK))
> +			smc_rx_update_consumer(smc, cons, 0);
> +	} else {
> +		msg->msg_flags |= MSG_TRUNC;
> +	}
>  
> -	return -EAGAIN;
> +	return rc ? -EFAULT : len;
>  }
>  
>  static bool smc_rx_recvmsg_data_available(struct smc_sock *smc, size_t peeked)
> @@ -358,7 +383,7 @@ static bool smc_rx_recvmsg_data_available(struct smc_sock *smc, size_t peeked)
>  
>  	if (smc_rx_data_available(conn, peeked))
>  		return true;
> -	else if (conn->urg_state == SMC_URG_VALID)
> +	else if (READ_ONCE(conn->urg_state) == SMC_URG_VALID)
>  		/* we received a single urgent Byte - skip */
>  		smc_rx_update_cons(smc, 0);
>  	return false;
> @@ -496,7 +521,7 @@ int smc_rx_recvmsg(struct smc_sock *smc, struct msghdr *msg,
>  		/* subsequent splice() calls pick up where previous left */
>  		if (splbytes)
>  			smc_curs_add(conn->rmb_desc->len, &cons, splbytes);
> -		if (conn->urg_state == SMC_URG_VALID &&
> +		if (READ_ONCE(conn->urg_state) == SMC_URG_VALID &&
>  		    sock_flag(&smc->sk, SOCK_URGINLINE) &&
>  		    readable > 1)
>  			readable--;	/* always stop at urgent Byte */
> 

Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
