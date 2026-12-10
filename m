Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883790;
	b=g5VxPf4OwAGZE/HCoYOFqS33Bf787U1pruAkuP0/RMqmM04P7AlhsaW2vVFzbj8EMflh
	 BJ7DJ1IePVWyYnTD0AoSkkgIlBnDYDAHmaRoJdjdHp7vI0LBCxfehwIpjvvemqx4dU4BQ
	 nR58OsIOvIb8gkbqKx3tlcwAQ+2sbpRqqWtHbgS0BW4wktonOs44zxTUA1t5im7ysO/ot
	 P/LQcAfv6cTxJyuUm3P3LqDrjnaxp10GfE3KWX5f0jSDKbdx+K2nKBiT8dXhPlbXIwxqc
	 KQANnnTnlQlmPxThK0h2D22hmHIaZPDeNTqDcfhMn7/Nzrtd238hrIuChn/FkrdVMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eOgmbLBPcCfBnGUHlTTWBWNizg21GAyMdpT1LBSiw5w=;
	b=eVfB3hiBQ6lWij93wWtAbsJlqOBgPTnMFPSZngb/yXlOqg98NfMN3es7hFDyk8mFHyNE
	 l//LMsoK+Sqd91iqPmsvnZIhkMkYtiSWNFCULh57GlRmdWIZXp/G2fQMickpTzW+MQ6C4
	 B1YShEuSYzBQtuLRZlI0Tx4NpnThbqZhZf2QnvyVOB83mT8BJtLCTCXKlnHF8baoft2AV
	 SJ1HLdvbU7CT4Hm+XuJrOYovhs8MNiB7DVyff0CNKCPwWGuJYYjf3hT488iY527vu+Gor
	 S6XAVx/V0cjuuqnxkZ4vR2JNCypfRmYmLENRPHnHRuelmCe8WVq7+/6XmikC2Hk0fqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ewmrSMxm;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998CF606A31A;
	Thu, 10 Dec 2026 06:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ewmrSMxm
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA60UcP4142276;
	Thu, 10 Dec 2026 06:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=eOgmbL
	BPcCfBnGUHlTTWBWNizg21GAyMdpT1LBSiw5w=; b=ewmrSMxmTUm4oOAD/eaKlt
	Q/2shbkg4SO335uCGlOF5KkvpIxzuwLsl6HD1hFlr+kh6wKWOaLU48VQmbfPNtTD
	pyAYZkIZw5H9+bhNEIYDJoiRUVS5Mojn6EQImu80r22Wyjh7Rgt2Z+mB/OjGswe6
	EwqKnqh41iwGcCMqiEJIIl9X7Oz20gjDEkJFqm1KnY0tkAhN4mrff6Ml5HelC1ab
	E5KECWigidqcm45Fvlt84Ejwn5hSBlCd55uSqZgVQRDMrWIdoAh/y/01lckr5CV0
	hvdPwPTD57mlhI16FgdwlFX8FRXrRzmxjfC6uTPVFIMRkBYcM84K3DGGiIU+uapw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab47s5x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:22:59 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA22R8t3523621;
	Thu, 10 Dec 2026 06:22:58 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurq8p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:22:58 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA6MvrB38994398
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 06:22:58 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA3795805D;
	Thu, 10 Dec 2026 06:22:57 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4133958059;
	Thu, 10 Dec 2026 06:22:51 +0000 (GMT)
Received: from [9.123.13.84] (unknown [9.123.13.84])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 06:22:50 +0000 (GMT)
Message-ID: <563d86c8-fadb-4234-870c-7408389a591d@linux.ibm.com>
Date: Thu, 10 Dec 2026 11:52:49 +0530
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
Subject: Re: [PATCH net] net/smc: validate peer CDC cursors to prevent sndbuf
 overflow
To: Zizhen Liu <pointerliu@126.com>, "D . Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Mahanta Jambigi
 <mjambigi@linux.ibm.com>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        stable@vger.kernel.org
References: <20261209031014.909327-1-pointerliu@126.com>
Content-Language: en-US
From: Sidraya Jayagond <sidraya@linux.ibm.com>
In-Reply-To: <20261209031014.909327-1-pointerliu@126.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX3tNf7LHExEQD
 gxQLpaIHa8yArFFpBIG0SIORyjOmxQJ0Q/P3cudv4pu9gHR+Al6FXGKiRQCMNue4a6A8ups6pdq
 ldOXD455pr6Mj3rdSvRr9mkKJ43UZBEvtx3WWRR5PRyxa1+P6CMbfrLJV6317CrYR+EWVhk9Dlo
 2us7+qUBTEBZqhR3DKtiCmOpzpiQZf6ptNbujHAlGjkKlPdsJApn5p3etl4y7deBASovVUfQHgt
 JFwtme/SZ5vdXHAg8515yl63lQYWFV3Idx7JeWSnbCaAtRTf3Knw/Tb/Ax01ZVbf3X8g9DrjyET
 4nCAnill5+MwnzpwoBrFIgexkQAibb6Ra6cshFkkcOj41SvGxZoDKWiDgblSIaetmNazspV1/YH
 AAjIAuVLN3UW4or+tmF0DHkcEmjqFOwQy6agFvE0wsNsJa0EPiZYUPQuBrhV6WWlr6v3hsZQVi3
 aLXK+EoqMO7uAbqSDBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX5tWc0Uscw+mO
 YmWU9IvhSzYnQhwLhG+tmJ2I+yyNl6wdJTcf91Esb2O2VyW6bKi3fPauETTsrWTCGPEleGyywYm
 GidD37fFdx3hZpGhj8QzIoUmOA5uRXM=
X-Proofpoint-GUID: LiVq4BX4QhLQ2aOlyJqyNM9jvtRUyhZY
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1a4544 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=gnbuhwpKAAAA:8 a=ab8SZCXE4nGa4KiLjwsA:9 a=QEXdDO2ut3YA:10
 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-ORIG-GUID: HMmDb1GDv1S6ZFLzIiogZ023ucjlg_sO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100023



On 09/12/26 8:40 am, Zizhen Liu wrote:
> In smc_cdc_msg_recv_action(), incoming peer CDC cursors (cons and prod)
> are converted to host format and applied to conn->peer_rmbe_space,
> conn->sndbuf_space (in SMC-D dmb_nocopy mode), and conn->bytes_to_rcv
> without validating cursor bounds or enforcing the buffer-size invariants.
> 
> In SMC-D, smcd_cdc_msg_to_host() copies peer->cons directly without any
> monotonicity or range check. Because smc_curs_diff() only checks
> `old->wrap != new->wrap`, a malicious peer can toggle cons.wrap or send
> out-of-range cons values across repeated CDC messages so that
> atomic_add(diff_tx, &conn->sndbuf_space) inflates conn->sndbuf_space far
> beyond conn->sndbuf_desc->len.
> 
> When smc_tx_sendmsg() subsequently copies user data into the ring buffer,
> copylen exceeds conn->sndbuf_desc->len, causing the second ring-wrap
> chunk `chunk_len = copylen - chunk_len` to exceed conn->sndbuf_desc->len
> and overflow past the end of the compound-page sndbuf_desc allocation in
> memcpy_from_msg(). On a kernel with CONFIG_HARDENED_USERCOPY=y, an
> unprivileged uid=1000 user (with CONFIG_SMC=y and CONFIG_DIBS_LO=y)
> deterministically triggers a kernel BUG(); with hardened usercopy
> disabled, this results in a linear heap out-of-bounds write:
> 
>     usercopy: Kernel memory overwrite attempt detected to page alloc (offset 32, size 40880)!
>     kernel BUG at mm/usercopy.c:102!
>     RIP: 0010:usercopy_abort+0x6a/0x80
>     Call Trace:
>      <TASK>
>      __check_object_size+0x612/0x650
>      smc_tx_sendmsg+0x4a2/0x780
>      smc_sendmsg+0xbd/0x180
> 
> Validate peer cons and prod cursor bounds and ensure diff_cons, diff_tx,
> and diff_prod cannot push peer_rmbe_space, sndbuf_space, or bytes_to_rcv
> past their respective buffer lengths before committing rx_ctrl; abort the
> connection on invalid cursors. As defense in depth, clamp writespace in
> smc_tx_sendmsg() to conn->sndbuf_desc->len.
> 
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and reproduced in QEMU on v7.4-rc6
> (36727e33dc6a) as an unprivileged uid=1000 user in a user+net namespace
> using SMC-Dv2 over dibs_loopback. With this fix applied, the forged CDC
> cursor is rejected without advancing tx_curs_fin or triggering
> usercopy_abort(), while normal SMC-D traffic continues to pass.
> 
> Fixes: cc0ab806fc52 ("net/smc: adapt cursor update when sndbuf and peer DMB are merged")
> Cc: stable@vger.kernel.org
> Assisted-by: deepseek-v4-flash
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
> ---
>  net/smc/smc_cdc.c |   64 +++++++++++++++++++++++++++++++++++++++++++----------
>  net/smc/smc_tx.c  |    6 +++--
>  2 files changed, 56 insertions(+), 14 deletions(-)
> 
> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df321..000000000000 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -332,14 +332,52 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  {
>  	union smc_host_cursor cons_old, prod_old;
>  	struct smc_connection *conn = &smc->conn;
> -	int diff_cons, diff_prod, diff_tx;
> +	int diff_cons, diff_prod, diff_tx = 0;
> +	struct smc_host_cdc_msg rx_ctrl;
>  
>  	smc_curs_copy(&prod_old, &conn->local_rx_ctrl.prod, conn);
>  	smc_curs_copy(&cons_old, &conn->local_rx_ctrl.cons, conn);
> -	smc_cdc_msg_to_host(&conn->local_rx_ctrl, cdc, conn);
> +	rx_ctrl = conn->local_rx_ctrl;
> +	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
> +	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
> +	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);
> +
> +	if (rx_ctrl.cons.count >= conn->peer_rmbe_size ||
> +	    rx_ctrl.prod.count >= conn->rmb_desc->len)
> +		goto out_abort;
>  
>  	diff_cons = smc_curs_diff(conn->peer_rmbe_size, &cons_old,
> -				  &conn->local_rx_ctrl.cons);
> +				  &rx_ctrl.cons);
> +	if (diff_cons > conn->peer_rmbe_size -
> +			atomic_read(&conn->peer_rmbe_space))
> +		goto out_abort;
> +
> +	if (diff_cons && conn->lgr->is_smcd &&
> +	    smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
> +		if (rx_ctrl.cons.count >= conn->sndbuf_desc->len)
> +			goto out_abort;
> +		diff_tx = smc_curs_diff(conn->sndbuf_desc->len,
> +					&conn->tx_curs_fin, &rx_ctrl.cons);
> +		if (diff_tx > conn->sndbuf_desc->len -
> +			      atomic_read(&conn->sndbuf_space))
> +			goto out_abort;
> +	}
> +
> +	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
> +				  &rx_ctrl.prod);
> +	if (diff_prod > conn->rmb_desc->len -
> +			atomic_read(&conn->bytes_to_rcv))
> +		goto out_abort;
> +
> +	conn->local_rx_ctrl.common.type = rx_ctrl.common.type;
> +	conn->local_rx_ctrl.len = rx_ctrl.len;
> +	conn->local_rx_ctrl.seqno = rx_ctrl.seqno;
> +	conn->local_rx_ctrl.token = rx_ctrl.token;
> +	smc_curs_copy(&conn->local_rx_ctrl.prod, &rx_ctrl.prod, conn);
> +	smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);
> +	conn->local_rx_ctrl.prod_flags = rx_ctrl.prod_flags;
> +	conn->local_rx_ctrl.conn_state_flags = rx_ctrl.conn_state_flags;
> +
>  	if (diff_cons) {
>  		/* peer_rmbe_space is decreased during data transfer with RDMA
>  		 * write
> @@ -355,12 +393,6 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  		 */
>  		if (conn->lgr->is_smcd &&
>  		    smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
> -			/* Calculate consumed data and
> -			 * increment free send buffer space.
> -			 */
> -			diff_tx = smc_curs_diff(conn->sndbuf_desc->len,
> -						&conn->tx_curs_fin,
> -						&conn->local_rx_ctrl.cons);
>  			/* increase local sndbuf space and fin_curs */
>  			smp_mb__before_atomic();
>  			atomic_add(diff_tx, &conn->sndbuf_space);
> @@ -372,9 +404,6 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  			smc_tx_sndbuf_nonfull(smc);
>  		}
>  	}
> -
> -	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
> -				  &conn->local_rx_ctrl.prod);
>  	if (diff_prod) {
>  		if (conn->local_rx_ctrl.prod_flags.urg_data_present)
>  			smc_cdc_handle_urg_data_arrival(smc, &diff_prod);
> @@ -421,6 +450,17 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  		if (!queue_work(smc_close_wq, &conn->close_work))
>  			sock_put(&smc->sk);
>  	}
> +	return;
> +
> +out_abort:
> +	conn->local_rx_ctrl.conn_state_flags.peer_conn_abort = 1;
> +	smc->sk.sk_err = ECONNRESET;
> +	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
> +	smc->sk.sk_shutdown |= RCV_SHUTDOWN;
> +	smc_sock_set_flag(&smc->sk, SOCK_DONE);
> +	sock_hold(&smc->sk); /* sock_put in close_work */
> +	if (!queue_work(smc_close_wq, &conn->close_work))
> +		sock_put(&smc->sk);
>  }
>  
>  /* called under tasklet context */
> diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
> index 0f0c6df3bf2c..000000000000 100644
> --- a/net/smc/smc_tx.c
> +++ b/net/smc/smc_tx.c
> @@ -221,7 +221,8 @@ int smc_tx_sendmsg(struct smc_sock *smc, struct msghdr *msg, size_t len)
>  		if (msg->msg_flags & MSG_OOB)
>  			conn->local_tx_ctrl.prod_flags.urg_data_pending = 1;
>  
> -		if (!atomic_read(&conn->sndbuf_space) || conn->urg_tx_pend) {
> +		if (atomic_read(&conn->sndbuf_space) <= 0 ||
> +		    conn->urg_tx_pend) {
>  			if (send_done)
>  				return send_done;
>  			rc = smc_tx_wait(smc, msg->msg_flags);
> @@ -232,7 +233,8 @@ int smc_tx_sendmsg(struct smc_sock *smc, struct msghdr *msg, size_t len)
>  
>  		/* initialize variables for 1st iteration of subsequent loop */
>  		/* could be just 1 byte, even after smc_tx_wait above */
> -		writespace = atomic_read(&conn->sndbuf_space);
> +		writespace = min_t(int, atomic_read(&conn->sndbuf_space),
> +				   conn->sndbuf_desc->len);
>  		/* not more than what user space asked for */
>  		copylen = min_t(size_t, send_remaining, writespace);
>  		/* determine start of sndbuf */

This is a duplicate of the still-pending v9 series from Bryam Vargas,
"net/smc: bound wire-controlled CDC cursors against the local buffers":

https://lore.kernel.org/all/20261112-b4-disp-0287c16e-v9-0-e5e8fa688177@proton.me/

Regards,
Sidraya
