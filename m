Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781314;
	b=R7aqb3UfRekfuMknqU4XrUczNOE8f9pC03+v4vgeTZYshdBg2WOy22ay+rZh8EWN7I29
	 Cp77QLZRIVAGmY2sFOF/YfdtlXP2C8nCchJ9cFnUAbBzvTtRJ1i1FMxpSXGPqheBc50at
	 mJ5DmJpOf6RBLFozYy0OgqULAaKRpjk68PPrOlDbRpRBi//ASlAFVL+JQZlLymyqe5qhE
	 XzZNtIWmKju80LdmnYStHlZ1TkXguf3h7ueTvNz0qKWlhbt1NgI7UlTYxInHL69cVkgBf
	 7RFDs2LkyLPganrIniffikDY3nh1XM+2iyy6iB/lScjLAaPryxGJgXXaZI8TOd1FE1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DO5u6cMTVBJ2orWoHOtAx2K3+wv12TuK5Fa+t2Xm6J8=;
	b=N4UhzbK53e/EtXNZ3mTK9bihZHDr8DLoL9CYKrGuKq2o4LpEu8/1AR17xav/iQwYu8bj
	 e0xQkGCp1Xj02WNEBd0at7GF0WiElFM1xQXXDsIkgdOMFWrid13XdVDRoldCGWCX3ips8
	 7F/USEKAMrj07SlIBLCOdCISN/MLvFtMACeokhMqOIRjpcwj4NT5R3ytbmdvjgXxNGNP6
	 1W/CkP/2vdOhLgUT9cKNmy1fouFVKY/TxdnNiwXWaoWWhllgEL7Bg3F9OmtPZbAzFnie7
	 Zi0QweCVAvKWNRvuM0QqNtgowM85WYloDDwX3RYUQInOY9au3lIx9Z2pPnEwI9s7dhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQG1c04d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA68606A31D;
	Wed,  9 Dec 2026 01:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQG1c04d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C55BD1F0092B;
	Wed,  9 Dec 2026 01:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781314;
	bh=DO5u6cMTVBJ2orWoHOtAx2K3+wv12TuK5Fa+t2Xm6J8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KQG1c04dam9I0vY2SLFtihLbsZVDGK8ewsdm/Tof/yVk15YbS2L406SXm87SNXi3Z
	 uWyVH6NaSHSwL+cpL27YGVLA0B3BjFbXPPnSYAHlRbUbgu+QB0/M/vWlOPJ5uqAxsq
	 rUIt1YVQ7ojk9AgpsjhyTHDo1rNWP3tRY++WsAEz1u/5Jv4ZoaooZb3H92TbDMXvhG
	 a+iY0gN8jjgriXSzFgAhjgTh4KEBsg1nr39uOEAz2vhgslNtXzv8ChTJ451Hgdn22b
	 qODdRD3nCsnxoE22GJp0LoukU4B1X6s5feKxfGRUySJ5skQyyldE5FTZ6cZr8WdUSV
	 LZw71H9yuCe1g==
Message-ID: <sashiko-outbox-257817@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6] net/smc: serialize clcsock release against CDC
 receive path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qican Ma" <goonsomeway@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <179669490097.11644.9133115418925062106@gmail.com>
References: <179669490097.11644.9133115418925062106@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 01:55:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/smc: __smc_release() abort_work cancel still races with
  smc_conn_free()
--

commit 51e4288c5978dabc478260dee6e9376767d0f8a4
Author: Qican Ma <goonsomeway@gmail.com>

net/smc: serialize clcsock release against CDC receive path

This commit frees the SMC connection before releasing clcsock in
__smc_release(), guards smc_cdc_msg_recv() and smc_tx_is_corked() on
conn->freed, and cancels conn->abort_work outside lock_sock() before
calling smc_conn_free().

> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a12b..050add3ef1fb9 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -313,13 +313,24 @@ static int __smc_release(struct smc_sock *smc)
>  	sk->sk_prot->unhash(sk);
> =20
>  	if (sk->sk_state =3D=3D SMC_CLOSED) {
> +		if (!smc->use_fallback) {
> +			/* abort_work takes lock_sock() itself; cancel it with
> +			 * the lock dropped so that the cancel_work_sync() in
> +			 * smc_conn_free() cannot deadlock against it. The
> +			 * sock_put() compensates the sock_hold() of the
> +			 * scheduler when the work never ran.
> +			 */
> +			release_sock(sk);
> +			if (cancel_work_sync(&smc->conn.abort_work))
> +				sock_put(sk);
> +			lock_sock(sk);
> +			smc_conn_free(&smc->conn);
> +		}
>  		if (smc->clcsock) {
>  			release_sock(sk);
>  			smc_clcsock_release(smc);
>  			lock_sock(sk);
>  		}
> -		if (!smc->use_fallback)
> -			smc_conn_free(&smc->conn);
>  	}
> =20
>  	return rc;

[Severity: High]
Can conn->abort_work still be re-queued after this cancel_work_sync() and
deadlock inside smc_conn_free()?

When cancel_work_sync() returns here, conn is still registered in
lgr->conns_all with conn->freed and conn->out_of_sync both 0.  In
smc_cdc_rx_handler(), an incoming SMC-R CDC message with failover_validation
set only checks conn->out_of_sync before calling smc_cdc_msg_validate().

Because neither checks conn->freed nor takes bh_lock_sock(&smc->sk), a
peer-sent failover_validation CDC message with an out-of-window seqno can
re-queue conn->abort_work before smc_lgr_unregister_conn() runs, including
while smc_conn_free() sleeps in smc_cdc_wait_pend_tx_wr():

CPU0                                 CPU1
__smc_release()
  release_sock(sk)
  cancel_work_sync(&conn->abort_work)
  lock_sock(sk)
                                     <softirq> smc_cdc_rx_handler()
                                       smc_cdc_msg_validate()
                                         queue_work(..., &conn->abort_work)
  smc_conn_free()
    smc_cdc_wait_pend_tx_wr()
                                     kworker: smc_conn_abort_work()
                                       lock_sock(&smc->sk)  <-- blocks
    cancel_work_sync(&conn->abort_work)
      <-- blocks forever

This results in a permanent ABBA deadlock that wedges both the closing task
and an smc_close_wq worker.  Gating smc_cdc_msg_validate() on
READ_ONCE(conn->freed) under bh_lock_sock(), or unregistering conn from
lgr->conns_all before canceling abort_work outside lock_sock(), would close
this re-queue window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179669490097.11644.=
9133115418925062106@gmail.com?part=3D1
