Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954106;
	b=HPqVLkIYieo1/MHOco5aaN62m6nN8ivpHSqEuS9tQFUu6AQDzC6bgky5Urb6FlLrErWi
	 J/Q4X4TC+UWiQD+OoH5sV45IZHnhDnpivCMvgGEDQAjv+4vYBybT53PPgsx1RESCWMLly
	 MXqKarkEUbuZXVHaqGCr8es0ScIFRknl8hJsv5JhzIFu0DMvbRkxUpz792wk11q5sb3iG
	 rHMaXef/PAveIQjNXRN916ukMo1RATbzprtmFnvqJ4WXPtH55e4dVJk3FBu+z16qtgZkO
	 nSH1W74LWtesJEo0OEyh2+iqg2FRV2n5kM+9FY6zu15hux3dY+Aja5WfhakN7JkKujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954106;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c9RHzPEZP0ikV1rf1D6sWdgDBCE1vkXhzMbzCVwBLXQ=;
	b=lATTGRomxVxG/5EMhvwi8OlNU2x2LVbhj/bZahr7ctTYiwr5WrQc9FbzTgk6Ru9OssDL
	 TW1ruRw5m9G9iEkxrQA1DPMHttbzSy/P6bh9CYpYxFVL2L83j/ThFSw858jHGHfcI/jhv
	 MkrUnBVwumJmLMWC88mwlLTWWkIKguao717ThKLd9jTz6lWhBbBoPZ9Raxi8V+vFzqMhp
	 UunKn5zSUCr7nZhZRd90D5ghoxtl8gyltXgQGIyQOgtp7GR4dRvRuGcJ7XTaQn3sbW4Y4
	 PDqAN7NuTK9jfnRq3LrCUYC7Y96usiiuISA0xmgo6zSkoWNP4AxohBNSGLp3qsIAxGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIl2GLKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54245606A31A;
	Fri, 11 Dec 2026 01:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIl2GLKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DCC71F00A07;
	Fri, 11 Dec 2026 01:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796954105;
	bh=c9RHzPEZP0ikV1rf1D6sWdgDBCE1vkXhzMbzCVwBLXQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FIl2GLKd/msX0170xzUiq3HiTI/MhVbtt6gxBaOWVIK3nrsOC1P6ND9wNzm6rvigX
	 brM4/lwn60MF+kxTbdFIZlCmasCNVehgjB2YKBYU0W9QG9hS+/1zRFEIW/AvDXUmeI
	 yZLa1ra/hYr0REFAAxoaKHzKhgTT2s+jNgz+tQr0dOVgxCcpw33EfPWVqdCvtMPL8Z
	 urRHG4EpZzfvhFAknmW11NTYDVfu8EBnBkqTMdMt7vuMNujUFwSHFOKGTwoaYOlIA1
	 JCCT1rf7Wl6FoKz+OOPfW85ECgUSu+MKAk6Eh6L+iZIOB4xTanWiEsLDcFB3zj19uS
	 2hPI7O8Iyig3Q==
Subject: Re: [PATCH net v6] net/smc: serialize clcsock release against CDC
 receive path
From: netdev-bot+sashiko@kernel.org
To: goonsomeway@gmail.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Date: Fri, 11 Dec 2026 01:55:04 +0000
Message-ID: <179695410455.3148.12846909643544380523@kernel.org>
In-Reply-To: <179669490097.11644.9133115418925062106@gmail.com>
References: <179669490097.11644.9133115418925062106@gmail.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The comment added in __smc_release() (net/smc/af_smc.c:317-321)
  says that cancelling abort_work with the socket lock dropped means…
- [High] The patch's guarantee that the CDC RX path never touches a
  released clcsock relies on two things: smc_conn_free() setting…
- [Low] The commit message says "The send path can observe the same
  detached or freed clcsock" and adds a `smc->conn.freed ||…

--

net/smc: serialize clcsock release against CDC receive path

This patch moves smc_conn_free() ahead of the clcsock release in
__smc_release(). It also skips smc_cdc_msg_recv_action() once conn->freed
is set, so the CDC receive path should no longer write through a released
clcsock. Finally, it cancels abort_work with the socket lock dropped,
moves the abort_work initialization to smc_sk_init(), and adds a
freed/NULL guard to smc_tx_is_corked().

> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a12b..050add3ef1fb9 100644
> --- a/net/smc/af_smc.c
> +++ b/net/smc/af_smc.c
> @@ -313,13 +313,24 @@ static int __smc_release(struct smc_sock *smc)
>  	sk->sk_prot->unhash(sk);
>  
>  	if (sk->sk_state == SMC_CLOSED) {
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

[Severity: High]
Is the "cannot deadlock" claim in this comment accurate?

At this point the conn is still registered in lgr->conns_all, because
smc_lgr_unregister_conn() only runs later inside smc_conn_free(). That
means abort_work can be queued again after the cancel_work_sync() above
and before the cancel_work_sync() in smc_conn_free().

The only scheduler of abort_work is smc_cdc_msg_validate(). It runs in
softirq when a peer sends a CDC with prod_flags.failover_validation set:

smc_cdc_rx_handler()
	if (cdc->prod_flags.failover_validation) {
		smc_cdc_msg_validate(smc, cdc, link);
		goto out;
	}

net/smc/smc_cdc.c:smc_cdc_msg_validate() {
    ...
		sock_hold(&smc->sk); /* sock_put in abort_work */
		if (!queue_work(smc_close_wq, &conn->abort_work))
			sock_put(&smc->sk);
    ...
}

Nothing in that path checks conn->freed or socket teardown, so the new
freed check in smc_cdc_msg_recv() does not cover it. If the work gets
queued after lock_sock(sk) is retaken here:

CPU1 (close)                          CPU2 (smc_close_wq)
__smc_release()
  lock_sock(sk)
  smc_conn_free()
    smc_cdc_wait_pend_tx_wr()         smc_conn_abort_work()
                                        lock_sock(&smc->sk)  <- blocks
    cancel_work_sync(&conn->abort_work)  <- waits for CPU2

Can close() then hang in D state, with the smc_close_wq worker stuck
behind it?

__smc_release() can reach SMC_CLOSED with the conn still registered, for
example on the APPCLOSEWAIT1/2, APPFINCLOSEWAIT and PROCESSABORT paths.
The peer has also just received our close CDC from smc_close_final(), so
it knows when this window is open. The sleep in smc_cdc_wait_pend_tx_wr()
makes the window wider.

The same window existed before this patch, but the commit message says it
is closed for __smc_release(). There are two possible ways to close it:

  - Stop abort_work from being queued before the final cancel, for example
    by marking the conn out_of_sync or freed before the lock is retaken,
    and checking that in smc_cdc_msg_validate().

  - Avoid calling cancel_work_sync() on abort_work with lock_sock() held
    in smc_conn_free().

Would either of these fit better here?

[ ... ]

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..34c654e6600b7 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
>  {
>  	sock_hold(&smc->sk);
>  	bh_lock_sock(&smc->sk);
> -	smc_cdc_msg_recv_action(smc, cdc);
> +	if (!READ_ONCE(smc->conn.freed))
> +		smc_cdc_msg_recv_action(smc, cdc);

[Severity: High]
Does this freed check cover the clcsock release in smc_accept_dequeue()?

That function releases the clcsock of a child that has not been accepted
yet. It holds only the parent's lock and never calls smc_conn_free(), so
conn->freed can still be 0:

net/smc/af_smc.c:smc_accept_dequeue() {
    ...
		if (new_sk->sk_state == SMC_CLOSED) {
			new_sk->sk_prot->unhash(new_sk);
			if (isk->clcsock) {
				sock_release(isk->clcsock);
				isk->clcsock = NULL;
			}
    ...
}

An ACTIVE child sitting on accept_q can reach that state through lgr
termination:

__smc_lgr_terminate()
  smc_conn_kill()            <- freed == 0: killed = 1, unregister conn
    smc_close_active_abort() <- ACTIVE -> PEERABORTWAIT -> CLOSED,
                                no smc_conn_free(), clcsock still alive

An smc_cdc_rx_handler() that looked up the conn before
smc_lgr_unregister_conn() can then take bh_lock_sock(child), pass this
check, and reach this code:

smc_cdc_msg_recv_action()
		if (smc->clcsock && smc->clcsock->sk)
			smc->clcsock->sk->sk_shutdown |= RCV_SHUTDOWN;

At the same time, the parent's accept() or listen close can be running
smc_accept_dequeue() -> sock_release(isk->clcsock) on another CPU.

The two sides share no lock: one holds bh_lock_sock(child), the other
holds the parent's lock_sock. smc_accept_dequeue() also reads the child's
sk_state without taking the child's lock.

Could this hit a NULL clcsock->sk after inet_release()? Or could it OR
RCV_SHUTDOWN into a TCP sock that tcp_close() has already freed? TCP socks
are SLAB_TYPESAFE_BY_RCU, so that object may already belong to another
connection.

[ ... ]

> diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
> index 0f0c6df3bf2ce..a69809474df56 100644
> --- a/net/smc/smc_tx.c
> +++ b/net/smc/smc_tx.c
> @@ -126,8 +126,12 @@ static int smc_tx_wait(struct smc_sock *smc, int flags)
>  
>  static bool smc_tx_is_corked(struct smc_sock *smc)
>  {
> -	struct tcp_sock *tp = tcp_sk(smc->clcsock->sk);
> +	struct tcp_sock *tp;
>  
> +	if (smc->conn.freed || !smc->clcsock)
> +		return true;

[Severity: Low]
The commit message says:

  "The send path can observe the same detached or freed clcsock:
  smc_tx_is_corked() dereferences smc->clcsock under lock_sock()."

Is there a path where this guard can be true?

smc_tx_is_corked() is only reached through smc_sendmsg() ->
smc_tx_sendmsg() -> smc_tx_should_cork(). smc_sendmsg() holds lock_sock()
and only lets ACTIVE, APPCLOSEWAIT1 and INIT through. smc_tx_sendmsg()
then rejects INIT with -ENOTCONN.

Each loop iteration in smc_tx_sendmsg() starts with:

		if (smc->sk.sk_shutdown & SEND_SHUTDOWN ||
		    (smc->sk.sk_err == ECONNABORTED) ||
		    conn->killed)
			return -EPIPE;
		if (smc_cdc_rxed_any_close(conn))
			return send_done ?: -ECONNRESET;

The lock is only dropped inside smc_tx_wait(), and that path continues
back to these checks.

Every place that sets conn->freed or releases clcsock while the fd can
still be in sendmsg() seems to be caught by these checks:

  - smc_conn_kill() sets killed and ECONNABORTED before it calls
    smc_close_active_abort().
  - smc_close_passive_work() requires SOCK_DEAD or !sk->sk_socket.
  - smc_conn_abort() only runs during the handshake.
  - smc_release(), __smc_release() and smc_inet_destroy_sock() only run
    after the fd is gone.

Even if a freed connection could get here, the guard would come too late.
Earlier in the same iteration, memcpy_from_msg() has already written into
conn->sndbuf_desc->cpu_addr, and smc_should_autocork() has already read
conn->sndbuf_desc->len. smc_conn_free() -> smcd_buf_detach() can set
sndbuf_desc to NULL.

Since this is tagged for stable, could the commit message describe this
hunk as hardening? Alternatively, could the check move to the top of the
loop next to the conn->killed check?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179669490097.11644.9133115418925062106%40gmail.com
