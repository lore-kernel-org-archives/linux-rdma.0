Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138079;
	b=qneY7BikREzAapBNPGcUagUk96nPySOAhhvfuK4uPiqWM9aVnpXjK2iWLGB3bUlH9Xvk
	 wbAy+66ASCcaRQp0C84YqYRAuW3bY7T63mu5tbENeHsHzq9c4hJjfYUaIPTz0HHHtQwiK
	 wJM9hrkSd5r9E8OW3caukDddbcjzBjsJqs6Rfg3XUEUhT3p41cgHHVtP+WaGNJ/abUVgq
	 m2M4FalGJtOHrEbW5666ZV69L/yjGLUcbadFegTxxi97Qu223TCnsUb/VVdxnzscEGvyA
	 9aFJhXJKNwsyG3PktjwPQFK4wZ2NePSgg63lsy/FZfuS5K/waaXxZAt1+larVJkv0jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138079;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DSqCUsazYW+sbXXvdDFh0xchpK3p3y0j6uMq3i4QyZE=;
	b=oaZzkrVtQElRhu8whb3WYN30vWr1ju4SBKsLW3t1OUCbwiDFS/pXOXVWXZ1PQYgZyaIU
	 K92Al9jP9wCtJljb0tuXTsUwCjYyl/RgOcSNWkIAv9/DnJ0TmerDOM2pF1ML/wGvLGgEK
	 HLWzWVQaVxZ5RL1PvMPPrjV1gGTvbcUSaAhENpwWPb2E7Qp/fMFLJjbfQ7nAWqmDoRPzz
	 irV/H+k9WSPkqenwDtrzww+Yx62xr/BUJVZgKOBrXYurMi/fj0WW/Sdlr8hJOL+/dCrVj
	 eZJSvVI6WJ3y/lwhdDPMOFZry9KxVZRKKwpL4guWI/hvt+BZMfV89CuNSd29WjzHw1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOLSKWYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B6B606A31D;
	Sun, 13 Dec 2026 05:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOLSKWYX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FEFE1F00936;
	Sun, 13 Dec 2026 05:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797138079;
	bh=DSqCUsazYW+sbXXvdDFh0xchpK3p3y0j6uMq3i4QyZE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aOLSKWYXRSDpRqS8/LRSJs5tm1/tF8m7wx88wl2B2TmCljhulVzhhQDR4Hlxg8dJ9
	 EOn20EBbOkPWaAR1DKyqSxAyUv0BFH5AndGMwvyxHGzelDQ9BzTpt+OJ39FqYk+oBx
	 SW/XhEysEtfv7pVduOKsZKe41R5+G8esW40/flFn7qSlGFT4SYrZm/N+wcPHWpSdx9
	 IjvDyfQwGol1NgERlbW8pDBGAw93DtFfzSems5esJD1ibLIwFtg2FNH/T2IIIfWd3y
	 P851u2JKuy7bgszQXpxx13owlZd1JsZS5M8gOVN/v3GvpBJoyYruzHB7nkxSTBZfYH
	 KgZ4/MtGX05sQ==
Subject:
 Re: [PATCH net] net/smc: validate peer CDC cursors to prevent sndbuf overflow
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 tonylu@linux.alibaba.com, guwen@linux.alibaba.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 05:01:17 +0000
Message-ID: <179713807762.3136.17651611834739486556@kernel.org>
In-Reply-To: <20261209031014.909327-1-pointerliu@126.com>
References: <20261209031014.909327-1-pointerliu@126.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new checks validate cons.count but not cons.wrap against
  local_tx_ctrl.prod.
- [High] net/smc: early CDC in smc_cdc_msg_recv_action() aborts handshake
- [Medium] The new out_abort path in smc_cdc_msg_recv_action()
  (net/smc/smc_cdc.c:455-463) handles a protocol violation detected…
- [Medium] The new check `if (diff_cons > conn->peer_rmbe_size -
  atomic_read(&conn->peer_rmbe_space)) goto out_abort;` in…
- [Medium] The Fixes: tag and commit message cover only cc0ab806fc52
  ('net/smc: adapt cursor update when sndbuf and peer DMB are merged',…
- [Medium] The commit message names the root cause as
  smcd_cdc_msg_to_host() copying peer->cons 'without any monotonicity or…

--

net/smc: validate peer CDC cursors to prevent sndbuf overflow

This patch decodes incoming CDC cursors into a local rx_ctrl copy in
smc_cdc_msg_recv_action(). It checks the cons/prod ranges and the resulting
diff_cons, diff_tx and diff_prod against peer_rmbe_space, sndbuf_space and
bytes_to_rcv before committing them, and aborts the connection when a check
fails. It also clamps writespace in smc_tx_sendmsg() to sndbuf_desc->len.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..21cc81d670c62 100644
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

[Severity: High]
Can this range check abort a legitimate connection when the client
sends data right after connect()?

On the server side, smc_listen_work() sets up the connection and its
RMB in smc_listen_find_device(). From that point, incoming CDCs are
already delivered to the connection (smc_ism_set_conn() for SMC-D,
lgr->conns_all for SMC-R). The server then sends SMC_CLC_ACCEPT and
waits in smc_clc_wait_msg() for SMC_CLC_CONFIRM.
conn->peer_rmbe_size is only set after that, in
smc_conn_save_peer_info().

On the client side, smc_connect_ism() and the non-first-contact path
of smc_connect_rdma() send CONFIRM, move the socket to SMC_ACTIVE and
let connect() return. If the client writes immediately, its first CDC
(cons.count == 0, prod.count > 0) can reach the server before
smc_conn_save_peer_info() has run.

smc_cdc_msg_recv() only takes bh_lock_sock(), so
smc_cdc_msg_recv_action() runs while smc_listen_work() still holds
lock_sock(). With peer_rmbe_size still 0, the new check sees 0 >= 0
and jumps to out_abort. The connection is then reset with ECONNRESET
and the initial payload is dropped.

Before this patch, the same CDC gave diff_cons = 0 and the data was
queued normally. Protocols where the client speaks first would seem
to hit this often over SMC-D, and especially over dibs_loopback,
where the CDC arrives almost at once.

Should the cons range check only apply when cons actually moved, or
be skipped until peer_rmbe_size has been set? Or should the handshake
keep CDCs from being processed until the peer info is saved?

[Severity: High]
This checks cons.count, but nothing checks cons.wrap against
local_tx_ctrl.prod. Can an SMC-R peer still commit a cons cursor with a
forged wrap, and later use it to push sndbuf_space past sndbuf_desc->len?

smc_cdc_cursor_to_host() accepts any forward jump in wrap:

net/smc/smc_cdc.h:smc_cdc_cursor_to_host() {
    ...
	if ((old.wrap > temp.wrap) && temp.wrap)
		return;
	if ((old.wrap == temp.wrap) &&
	    (old.count > temp.count))
		return;
	smc_curs_copy(local, &temp, conn);
}

Take peer_rmbe_size = 1000, cons_old = {0,900} and local_tx_ctrl.prod =
{1,200}, so 300 bytes are outstanding. If the peer sends cons {5,100}:

  count 100 < 1000
  diff_cons = (1000 - 900) + 100 = 200 <= 300

All the new checks pass and {5,100} is committed to local_rx_ctrl.cons.

The peer can then force failover itself with an LLC DELETE_LINK on a
multi-link group:

smc_llc_process_cli_delete_link() / smc_llc_process_srv_delete_link()
  smc_switch_conns()
    smc_switch_cursor()

With local_tx_ctrl_fin = {1,150}, smc_curs_comp() sees cons as 950 ahead
of fin, and smc_switch_cursor() does:

		diff = smc_curs_diff(conn->peer_rmbe_size, &fin, &cons);
		smc_curs_add(conn->sndbuf_desc->len,
			     &conn->tx_curs_sent, diff);
		smc_curs_add(conn->sndbuf_desc->len,
			     &conn->tx_curs_fin, diff);
		...
		atomic_add(diff, &conn->sndbuf_space);

The real cons is behind fin, so the correct diff is 0. Doesn't this leave
sndbuf_space above sndbuf_desc->len, with tx_curs_sent and tx_curs_fin
ahead of tx_curs_prep?

>From there, smc_tx_rdma_writes() computes to_send = smc_curs_diff(L, &sent,
&prep) through the wrap branch, and the result can approach 2 * L. If
peer_rmbe_size > L, then len = min(to_send, rmbespace) can exceed L, while
smcr_tx_rdma_writes() sizes its source chunks on the assumption that
len <= L.

The forged wrap also flips the prod.wrap == cons.wrap decision in
smc_tx_rdma_writes(). Could that size dst_len past the end of the peer
RMBE?

The min_t() clamp in smc_tx_sendmsg() still bounds each memcpy. Should
the validation here also cover wrap consistency (cons not ahead of
local_tx_ctrl.prod), so that the invariant described in the commit message
actually holds?

>  
>  	diff_cons = smc_curs_diff(conn->peer_rmbe_size, &cons_old,
> -				  &conn->local_rx_ctrl.cons);
> +				  &rx_ctrl.cons);
> +	if (diff_cons > conn->peer_rmbe_size -
> +			atomic_read(&conn->peer_rmbe_space))
> +		goto out_abort;

[Severity: Medium]
Can this check reset a correctly behaving SMC-R connection during link
failover?

The bound assumes the peer's cons never passes our current
local_tx_ctrl.prod. smc_switch_cursor() moves prod back to
local_tx_ctrl_fin, recomputes peer_rmbe_space, and only queues the
resend:

net/smc/smc_core.c:smc_switch_cursor() {
    ...
	smc_curs_copy(&fin, &conn->local_tx_ctrl_fin, conn);
	/* set prod cursor to old state, enforce tx_rdma_writes() */
	smc_curs_copy(&conn->local_tx_ctrl.prod, &fin, conn);
    ...
	/* recalculate, value is used by tx_rdma_writes() */
	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));
    ...
			if (!queue_delayed_work(conn->lgr->tx_wq, &conn->tx_work, 0))
    ...
}

smc_cdc_tx_handler() only advances local_tx_ctrl_fin when a send
completes successfully. A CDC with prod=P may have reached the peer while
its completion was flushed with an error as the link went down. The peer
then knows P, but fin stays below it.

When cons > fin, prod ends up equal to cons, so peer_rmbe_space equals
peer_rmbe_size and the allowed diff_cons is 0.

Suppose the peer consumes data it already received (up to P) and its cons
update arrives on the surviving link before tx_work has re-run
smc_tx_rdma_writes(). Wouldn't diff_cons exceed this bound and send the
connection to out_abort with ECONNRESET?

Before this patch, peer_rmbe_space would briefly go above the size and the
resend would bring it back. The comment in smc_switch_cursor() ("cons
cursor advanced more than fin, and prod was set fin above, so now prod is
smaller than cons") suggests that cons running ahead of fin is expected
there.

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

[Severity: Medium]
The commit message says smcd_cdc_msg_to_host() copies peer->cons "without
any monotonicity or range check", but the patch adds only range and
magnitude checks. Can an SMC-D dmb_nocopy peer still move cons backwards?

smc_curs_diff() clamps a negative result to 0. A backward cons therefore
passes the diff_cons check and is committed to local_rx_ctrl.cons.

On a later forward step, diff_tx against tx_curs_fin can be 0, but the
commit path still runs:

			smc_curs_copy(&conn->tx_curs_fin,
				      &conn->local_rx_ctrl.cons, conn);

For example, with tx_curs_fin = cons_old = {0,50} and tx_curs_prep =
{0,60}, 10 bytes are outstanding:

  peer sends cons {0,0}:  diff_cons = 0, accepted
  peer sends cons {0,10}: diff_cons = 10 <= 10
                          diff_tx = smc_curs_diff(L, {0,50}, {0,10}) = 0
                          tx_curs_fin becomes {0,10}
                          sndbuf_space stays L - 10

When cons later advances from 10 to 50, those 40 bytes would be credited
to sndbuf_space a second time.

Doesn't this break sndbuf_space == L - (tx_curs_prep - tx_curs_fin)? If
so, smc_tx_sendmsg() could overwrite positions in the shared DMB that the
peer has not consumed yet.

The min_t() clamp keeps the memcpy inside the buffer. Is a monotonicity
check on cons, against cons_old and tx_curs_fin, needed to close the gap
the commit message describes?

> +
> +	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
> +				  &rx_ctrl.prod);
> +	if (diff_prod > conn->rmb_desc->len -
> +			atomic_read(&conn->bytes_to_rcv))
> +		goto out_abort;

[Severity: Medium]
The prod range check above and this diff_prod/bytes_to_rcv bound fix
receive-side problems that do not depend on dmb_nocopy. The patch only
carries:

  Fixes: cc0ab806fc52 ("net/smc: adapt cursor update when sndbuf and peer DMB are merged")

smcd_cdc_msg_to_host() copies peer prod without a range check, and for
SMC-R smc_cdc_cursor_to_host() only checks monotonicity. Both predate
cc0ab806fc52.

Without these checks, a forged prod.count lets
smc_cdc_handle_urg_data_arrival() read outside the RMB:

		conn->urg_rx_byte = *(base + conn->urg_curs.count - 1);

An inflated bytes_to_rcv also reaches smc_rx_recvmsg(). There the second
ring chunk (chunk_len = copylen - chunk_len) can read past the end of the
RMB into the copy to user space.

Since stable backports follow the Fixes tag, would trees older than
cc0ab806fc52 miss this part of the hardening? Should the prod and
bytes_to_rcv checks get their own Fixes tag and impact description, or go
in a separate patch?

[ ... ]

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

[Severity: Medium]
Can the misbehaving peer undo this abort?

out_abort sets peer_conn_abort in local_rx_ctrl and queues close_work.
Neither conn->out_of_sync nor conn->killed is set.

smc_cdc_rx_handler() drops messages only when out_of_sync is set, and
smcd_cdc_rx_tsklet() only when killed is set. Both keep delivering CDCs
after this point.

A later CDC that passes the new checks, for example one that repeats the
last cursors with zero flags, reaches the commit step:

	conn->local_rx_ctrl.conn_state_flags = rx_ctrl.conn_state_flags;

That clears peer_conn_abort again. smc_close_passive_work() reads the
flag only when it runs, after lock_sock():

	rxflags = &conn->local_rx_ctrl.conn_state_flags;
	if (rxflags->peer_conn_abort) {
		/* peer has not received all data */
		smc_close_passive_abort_received(smc);

If the flag has been cleared by then, wouldn't it take the normal passive
close path (SMC_ACTIVE -> SMC_APPCLOSEWAIT1)? The socket would have
sk_err = ECONNRESET and RCV_SHUTDOWN set, but still be in a regular close
handshake with the peer.

smc_cdc_msg_validate() already handles a locally detected violation like
this:

		conn->out_of_sync = 1;	/* prevent any further receives */
		spin_lock_bh(&conn->send_lock);
		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
		...
		if (!queue_work(smc_close_wq, &conn->abort_work))

That goes through smc_conn_abort_work() -> smc_conn_kill(). Would the same
pattern fit better here?

Also, the normal close branch sets clcsock->sk->sk_shutdown |=
RCV_SHUTDOWN, but out_abort does not. Is that intended?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209031014.909327-1-pointerliu%40126.com
