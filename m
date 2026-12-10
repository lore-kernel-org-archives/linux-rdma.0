Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861845;
	b=E9mW4ed2C84PyiFrOizTXzpDOOnZarjUKq32SY3hmIsCZ5XsYqm2bH/1it5Iox7Y7b7i
	 az7+edpzFhXLZsdMbk/nBVZrriKroVwdbo50D7oC+0+nz7bSZeQeug/HQjOnPqVXXkK4A
	 W74bOaHWT/ihtXYzdn0MoQoRfGAbWaywTlFUWAc8xFf7XVMEDOfBoYWfvGCkX5pejvJ1n
	 Bx39mrnan6v9JJDEi4orDEaYZTyX2M7c+QkbojO1T+ZNOx1l9eq0b9m7wFUwQk2Q+rljm
	 rOsfFnL4/u8vSkKPft4syfPKahAY1kS2zopHPzxOVxBOFx2zeDCcuLZdRJp0G8ithIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861845;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=U1JGxWEyfc1btemCV8P7yo7YzhLPKFqmQmph+VcgjFU=;
	b=uWK/pcxgpMJecVV1OqJEEjW+4BCgPgu4k8cMpqJUucHHdopeoykodfPmkOwyf3zohuRt
	 Uxn8ABzq+oHUxeGIvT+elcpAFlZ7LCwUqPRWU0jNsR6VaUcLhnPpOsmzUTCFEmssDwvTj
	 NfvuM5MZs94fQRZlSDzKCrHE4a+N5n1GDjV5tfe+ROZkUnGrASJvaHAE65JV5caXw12OC
	 ASPC2Xi6A0suPWGXOY9a8MOQu6Jl3zY7ljONUbMZ2F+Wmd8LZuO6AyoLtB7bSMP3aa6wx
	 CiklB2C4kQXsvG0ZsW7QiMEZJZP/MIh0BbW0VYy5tX9J24UKXw6XHrKBuinIPC2LkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGPQi9w8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7537F606A31A;
	Thu, 10 Dec 2026 00:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGPQi9w8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8951F00936;
	Thu, 10 Dec 2026 00:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861845;
	bh=U1JGxWEyfc1btemCV8P7yo7YzhLPKFqmQmph+VcgjFU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hGPQi9w8zXmcjCkCTO2+Oj+TVvOOnQnOoRj6AuMrpFGH/q6B2UMOh159cV6XnV2hs
	 PvBGUvRPDRlKoBqT4hRpN+B4a2wG84a/C0kLlV6ZOEqWAgV7qId4J0nOXvo+sPzB/4
	 CJqnG9+UzhnP+jLEOiop7oidzVKXsv/jl01vfEWja8FgvVNi/laefZEX5qO13wmF5C
	 c/Rah/UK3nN0uOBiaY724JjhsbGnPojhWHB7nhrDr4ktr3gedF5BjDT5TejF+mokQJ
	 kPXNVFz59rDupecjzLw/HhHk4gmorxWoJMex0SxhQpnodQfCZHnI2HSIZmkDd4xf10
	 RPPlzxWDdNA3w==
Subject: Re: [PATCH net v5] net/smc: serialize clcsock release against CDC
 receive path
From: netdev-bot+sashiko@kernel.org
To: goonsomeway@gmail.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org
Date: Thu, 10 Dec 2026 00:17:23 +0000
Message-ID: <179686184375.3148.10574192627447573919@kernel.org>
In-Reply-To: <179657019280.87140.86612621177254460@gmail.com>
References: <179657019280.87140.86612621177254460@gmail.com>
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

- [High] __smc_release() (net/smc/af_smc.c:315-328) now runs
  `release_sock(sk); if (cancel_work_sync(&smc->conn.abort_work))…
- [High] The code comment added to __smc_release() says that cancelling
  abort_work with the socket lock dropped means "the cancel_work_sync()…
- [Low] The commit message says "The send path can observe the same
  detached or freed clcsock" in smc_tx_is_corked(), and that the new…

--

net/smc: serialize clcsock release against CDC receive path

This patch moves smc_conn_free() ahead of smc_clcsock_release() in
__smc_release() and makes smc_cdc_msg_recv() skip receive processing
once conn->freed is set. It also cancels abort_work with the socket lock
dropped before smc_conn_free(), and compensates the sock_hold() when the
work is cancelled before it runs. Finally, it guards smc_tx_is_corked()
against a freed connection or a NULL clcsock.

> diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
> index bfc0c7e71a12b..4fb326d56b2a5 100644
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

[Severity: High]
Can this cancel_work_sync() run on an abort_work that was never
initialized?

conn.abort_work is only set up in smc_conn_create():

	INIT_WORK(&smc->conn.abort_work, smc_conn_abort_work);

smc_sk_init() initializes tcp_listen_work, connect_work and conn.tx_work,
but not abort_work. For a socket that never reached smc_conn_create(),
abort_work.func is therefore still NULL from sk_alloc().

A plain socket(AF_SMC, SOCK_STREAM, 0) followed by close() reaches this
point. use_fallback is false and smc_close_active() moves SMC_INIT to
SMC_CLOSED, which gives:

smc_release()
  __smc_release()
    cancel_work_sync(&smc->conn.abort_work)
      __cancel_work_sync()
        __flush_work()
            if (WARN_ON(!work->func))
                return false;

A listen socket going from SMC_LISTEN to SMC_CLOSED seems to take the
same path. So does a non-accepted child whose smc_listen_work failed
before smc_conn_create() and is then released through
smc_close_non_accepted().

Before this patch, abort_work was only cancelled inside smc_conn_free(),
after this check:

	if (!lgr || conn->freed)
		return;

Would it make sense to guard the new cancel on smc->conn.lgr, or to move
the INIT_WORK() of abort_work into smc_sk_init()?

> +			lock_sock(sk);
> +			smc_conn_free(&smc->conn);
> +		}

[Severity: High]
The comment above says that cancelling with the lock dropped means the
cancel_work_sync() in smc_conn_free() "cannot deadlock against it". Is
that guaranteed?

cancel_work_sync() calls __cancel_work_sync(work, 0), which re-enables
the work at the end, so abort_work can be queued again as soon as the
cancel returns.

After lock_sock(sk), the connection is still registered in the link
group. smc_lgr_unregister_conn() only runs after the cancel inside
smc_conn_free(), and smc_conn_free() can first sleep in
smc_cdc_wait_pend_tx_wr().

During that window, smc_cdc_rx_handler() can still look up the
connection. For a CDC message with failover_validation set, it calls
smc_cdc_msg_validate() directly, so the new conn->freed check in
smc_cdc_msg_recv() does not apply:

	if (cdc->prod_flags.failover_validation) {
		smc_cdc_msg_validate(smc, cdc, link);
		goto out;
	}

If the peer's seqno is ahead, smc_cdc_msg_validate() does this:

	sock_hold(&smc->sk); /* sock_put in abort_work */
	if (!queue_work(smc_close_wq, &conn->abort_work))
		sock_put(&smc->sk);

That leads to:

worker
smc_conn_abort_work()
  lock_sock(&smc->sk)      <- blocks, owned by the releasing task

releasing task (holding lock_sock)
smc_conn_free()
  smc_cdc_wait_pend_tx_wr()
  cancel_work_sync(&conn->abort_work)   <- waits for the worker

Could close() then hang in D state while the smc_close_wq worker stays
blocked in lock_sock() for good?

The window was already there before this patch. However, the new
pre-cancel is meant to close it, and it does not appear to.

Would this need disable_work_sync() before lock_sock() is taken again,
or a freed/unregistered check in smc_cdc_msg_validate()?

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
> +

[Severity: Low]
The commit message says:

  The send path can observe the same detached or freed clcsock:
  smc_tx_is_corked() dereferences smc->clcsock under lock_sock().

Is there a path where smc_tx_sendmsg() reaches smc_tx_should_cork() with
conn->freed set or clcsock NULL?

smc_tx_should_cork() is only called from smc_tx_sendmsg(), under
lock_sock, and smc_tx_sendmsg() returns -ENOTCONN for SMC_INIT. After
each lock drop in smc_tx_wait(), smc_tx_sendmsg() checks again:

		if (smc->sk.sk_shutdown & SEND_SHUTDOWN ||
		    (smc->sk.sk_err == ECONNABORTED) ||
		    conn->killed)
			return -EPIPE;

Each path that frees the connection or clears clcsock seems to fall into
one of these groups:

  - smc_conn_kill() sets conn->killed and sk_err first.
  - smc_close_active_abort() only frees in post-shutdown states.
  - smc_close_passive_work() only frees when SOCK_DEAD is set or
    sk->sk_socket is NULL.
  - __smc_release() is the close path.

So this guard looks defensive rather than a fix for a race that can
actually happen.

The commit message also says:

  This only avoids the clcsock dereference on a dying connection; it does
  not otherwise prevent transmit activity

When the guard fires, smc_tx_is_corked() returns true. smc_tx_should_cork()
then returns true whenever sndbuf_space is non-zero:

	if ((msg->msg_flags & MSG_MORE ||
	     smc_tx_is_corked(smc)) &&
	    atomic_read(&conn->sndbuf_space))
		return true;

As a result, smc_tx_sendmsg() skips smc_tx_sndbuf_nonempty(). Doesn't
that mean the guard does suppress the transmit push?

Could the commit message be reworded so that the stable backport
rationale matches what the code does?

> +	tp = tcp_sk(smc->clcsock->sk);
>  	return (tp->nonagle & TCP_NAGLE_CORK) ? true : false;
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179657019280.87140.86612621177254460%40gmail.com
