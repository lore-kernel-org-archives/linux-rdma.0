Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208912;
	b=pTlyicA/C7fbJTPp9K3LSxDFHnFOzVN2Zd6pd4TpdxYaD4rDgGqQq7rOJ/t3O6C9I7hx
	 v/K2nvKU+04kgNt+GGM2Ey3mEliQohiNkFHaLOAKK8fA5aLkYeh12s/BhR+MgnimaHaGM
	 /VWErnBZhEWp3f3lYko2bH5Beogu2bHm0f1QuaW7Rcx4YsYBOJdy6eL1BDInIHt8o5Yk4
	 Xi6EV23/AMQpZDcgZ6GO2Ai7sAeME528dY9j92w1uJwuWrDqppdWbDCRW2SMQQczv7WYS
	 +hRxwznJ19GqpXFhqG5Im2GCTdlhS8KSXzo2YaQTDo6adSLH3JteIGpXiQxdUafDGQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=heHAjciVFz3Ykce3kM52e8bRE0rYwQ7q1UdB1Rzf+6Y=;
	b=DjrFYpr7cNzjqprwsznLf1sYQ6NRvQFAguUxux19JQ5zVvvXkJYWXNIRmZnvzJebII+p
	 hmVG/CSKDrBD7GceNeIPaaLsGof0MjXZkMyNI+booQv9BVpcL02teQCaThIbW4lQzI+K+
	 OdF+dC9vl50XlO9syjTlW5gNATvCUsseMXLLcatDlkl+hq8Glt9RQsOBQbRO5/T/o86Ta
	 b61lxSh8HGbQyvqr1KWsddfWSwr+gTcZs0/XIWeGBc+7Y4Q/l1EkOqTUA2mhoXgu8tQh8
	 jkqdpZ6Rso6ZeadYzi3oLsdFHtqlTYe2TjlZ4OzJub3x/DKYMrpkxNC/jP/9u5KWJzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QMmihr5s;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7199C606A323;
	Wed,  2 Dec 2026 10:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7199C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QMmihr5s
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM3fE2795044;
	Wed, 2 Dec 2026 10:54:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=heHAjc
	iVFz3Ykce3kM52e8bRE0rYwQ7q1UdB1Rzf+6Y=; b=QMmihr5sac8afpqHHab0Ix
	6y+JL6+GHvlUVaArvcsTXHK2pX8IoFm1XpfVhZTaFH36ZMWmME6aIFFb4beaaBYz
	rj91iZU57Cjs06BS+3lUH8XR1Rmk5P5RHErVAmlLp2amoy9uc5Mcc+0tD3rD7AxG
	57X+BZtVE+xzE9NBVLz1CuFLGK+ermpyphNZFv7Gq+IXJPqKGjmzIkgbJKuHfExf
	yvwQSxx9jhriLQ8oy5Y3BR/6HIJ+GlPfZ9dgPja1lcXVfsdSENBxT8daMduyWVnA
	HVQogxFgTaQxt7TwZ1Q7tTR6X5gwXq6eiuAIFjjRSJfZy2CuM7/zzKAZ3Aq8d0bg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt99p9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:54:49 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nLnU1627002;
	Wed, 2 Dec 2026 10:54:48 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq3mr1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:54:48 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2Aslsc15925880
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 10:54:48 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF5AE58056;
	Wed,  2 Dec 2026 10:54:47 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F274858052;
	Wed,  2 Dec 2026 10:54:42 +0000 (GMT)
Received: from [9.123.8.233] (unknown [9.123.8.233])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 10:54:42 +0000 (GMT)
Message-ID: <1bd7af43-7043-4263-9d2f-15c6d6318c9e@linux.ibm.com>
Date: Wed, 2 Dec 2026 16:24:41 +0530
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
Subject: Re: [PATCH net v3] net/smc: serialize clcsock release against CDC
 receive path
To: Qican Ma <goonsomeway@gmail.com>, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        horms@kernel.org, willemb@google.com, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org
References: <179610581608.84222.8603821461741221796@gmail.com>
Content-Language: en-US
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
In-Reply-To: <179610581608.84222.8603821461741221796@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: yvDRT4FWPOx2700ikDMFAolsNzrKjU6L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfXzYUG90guQ8h5
 pr8shD54q3ar7upo2LaYAeoRG9a1wHei0P2eRKAR9CDwzbNgKLdbqLwPg546D0JccehvaLDuz1e
 9qO6boUBniXyvdM5xoNG3iKEaEXFLhdGt7kssGG2wKAGKEkqR/4UXGO8OFULE0doH2ysj4KFsUO
 qMGnbUf+T7VhOEq2tDWTZFVcoLR9emjoxidW2KUU9WIx3lN4LiBM8EStd56E3LGtSoGxzZBF4Fd
 Enz7EZERgLpYsPf1gZIcUTIJ2sd2NmJKpclRwyMl7r0S2tDm4WsOlPxd8yaqcnHDIbgwMRXvp4p
 ZHcqYaCjjmGoJsqsdrEtJ0u3G7Ed/947aBG7SP4Uc8g+YBFpF1lsXV1CQzkCjCzC+NAzo5wPeue
 Qg4TfWI+ZzlThMOcGvZ4uyxtGfPZWmBe9EYm/0NNPPj/Uy01s/1FKTGdW1fpjgDvEAW6TixN9ed
 5gowt/N5utbFpNd57ig==
X-Proofpoint-GUID: A1M9RgR2AmZ5fGmhCi18q-BwGG0gELFu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX/FLrJ9/PHNFc
 gD7vIBd8mZcz/+b9Vps9X2AL1VWRiUfOYVdJW0wxak/znHEE55bHKrLSUjyEx8lRM07ZT+nXEJI
 6wMm8tc42sc1jhk6mRULS8PQM5UVhzY=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0ff8fa cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8 a=m--RdffjjE9N4FtUtckA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

Hi Qican,

Thanks for the patch. The CDC-side race and the release_sock() ordering
argument look right to me: freed is set under lock_sock() before
release_sock(), so a softirq that takes bh_lock_sock() after the release
sees it, and one that takes it earlier holds the lock until its action
finishes, which keeps it from overlapping smc_clcsock_release().

Two things to fix:

1. The Fixes: tag points at the wrong commit. b38d732477e4 added an
   early clcsock release in the close path, but it predates both halves
   of this race. The unsynchronized clcsock write from the receive path
   came with 46c28dbd4c23 ("net/smc: no socket state changes in tasklet
   context"), which added the smc->clcsock->sk->sk_shutdown write under
   bh_lock_sock(). smc_clcsock_release() itself, and the
   release_sock() -> smc_clcsock_release() ordering, came with
   fd57770dd198 ("net/smc: wait for pending work before clcsock
   release_sock"). 46c28dbd4c23 is the one to name.

2. The free-vs-use race has a second site this patch does not cover.
   smc_tx_should_cork() calls smc_tx_is_corked(), which does

       struct tcp_sock *tp = tcp_sk(smc->clcsock->sk);

   from the send path under lock_sock(). The async close frees the
   clcsock after release_sock(), so a sendmsg() that takes the socket
   lock in that window can still read a detached or freed clcsock. If
   this patch is meant to fix the CDC crash only, please say so in the
   commit message; if it is meant to close the class, the tx path needs
   the same treatment.

On the broader approach: I posted a series that keeps the clcsock
allocated until no socket file can reference it, which covers both the
CDC receive and the tx accessors:

https://lore.kernel.org/netdev/20261201075815.2159547-1-mjambigi@linux.ibm.com/

It is net-next hardening, not a stable fix, so it does not replace a
targeted fix for the crash; it may still be useful for scoping this
one.

Thanks,
Mahanta

On 01/12/26 11:46 am, Qican Ma wrote:
> In smc_cdc_msg_recv_action(), receiving a close or senddone flag writes
> RCV_SHUTDOWN to smc->clcsock->sk->sk_shutdown while holding only
> bh_lock_sock(&smc->sk). Meanwhile __smc_release() drops the socket lock
> and calls smc_clcsock_release() (which clears smc->clcsock and calls
> sock_release() under clcsock_release_lock) before calling
> smc_conn_free(&smc->conn). Even on paths that call smc_conn_free() first,
> an in-flight SMC-R softirq that already looked up the connection in
> smc_cdc_rx_handler() can still enter smc_cdc_msg_recv() concurrently with
> smc_clcsock_release() and dereference or write through a freed clcsock.
> 
> Free the SMC connection before releasing clcsock in __smc_release(),
> matching smc_close_active_abort() and smc_close_passive_work(). Because
> smc_conn_free() sets conn->freed while lock_sock(sk) is held and
> release_sock(sk) synchronizes on sk->sk_lock.slock before
> smc_clcsock_release() runs, checking !smc->conn.freed under
> bh_lock_sock(&smc->sk) in smc_cdc_msg_recv() guarantees that no CDC
> handler accesses smc->clcsock once smc_clcsock_release() can start.
> 
> The freed flag is written under lock_sock() but read under bh_lock_sock()
> in softirq context, so the writer side and the smc_conn_create()
> initializer use WRITE_ONCE() and the CDC reader uses READ_ONCE() to avoid
> a KCSAN data race, as pointed out by Willem de Bruijn.
> 
> Found with an LLM-assisted code review tool and verified by inspection on
> v7.4-rc4 (b6a9fa34ce4). Build-tested only; not runtime-tested due to lack
> of an SMC-R/SMC-D setup.
> 
> Fixes: b38d732477e4 ("smc: socket closing and linkgroup cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qican Ma <goonsomeway@gmail.com>
> ---
> v3: use WRITE_ONCE() for conn->freed in smc_conn_free() and
>     smc_conn_create(), READ_ONCE() for the CDC-side read, per Willem de
>     Bruijn's KCSAN data race review.
> v2: resend via direct SMTP to fix line-wrapping corruption in v1;
>     verified clean git am on net/main both standalone and on top of
>     Bryam Vargas's v9 CDC cursor bounds series.
> 
>  net/smc/af_smc.c   | 4 ++--
>  net/smc/smc_cdc.c  | 2 +-
>  net/smc/smc_core.c | 4 ++--
>  3 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a12..1d8a602729c1 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -313,13 +313,13 @@ static int __smc_release(struct smc_sock *smc)
>  	sk->sk_prot->unhash(sk);
>  
>  	if (sk->sk_state == SMC_CLOSED) {
> +		if (!smc->use_fallback)
> +			smc_conn_free(&smc->conn);
>  		if (smc->clcsock) {
>  			release_sock(sk);
>  			smc_clcsock_release(smc);
>  			lock_sock(sk);
>  		}
> -		if (!smc->use_fallback)
> -			smc_conn_free(&smc->conn);
>  	}
>  
>  	return rc;
> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df321..34c654e6600b 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
>  {
>  	sock_hold(&smc->sk);
>  	bh_lock_sock(&smc->sk);
> -	smc_cdc_msg_recv_action(smc, cdc);
> +	if (!READ_ONCE(smc->conn.freed))
> +		smc_cdc_msg_recv_action(smc, cdc);
>  	bh_unlock_sock(&smc->sk);
>  	sock_put(&smc->sk); /* no free sk in softirq-context */
>  }
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index a3164201c142..92efb1b457a9 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1284,7 +1284,7 @@ void smc_conn_free(struct smc_connection *conn)
>  		 */
>  		return;
>  
> -	conn->freed = 1;
> +	WRITE_ONCE(conn->freed, 1);
>  	if (!smc_conn_lgr_valid(conn))
>  		/* Connection has already unregistered from
>  		 * link group.
> @@ -2096,7 +2096,7 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
>  	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
>  	if (!conn->lgr->is_smcd)
>  		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
> -	conn->freed = 0;
> +	WRITE_ONCE(conn->freed, 0);
>  	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
>  	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
>  	conn->urg_state = SMC_URG_READ;

