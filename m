Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440606;
	b=Gge6O5D+JV7xTg08pmwl+EGkIH4GOkpAh9hEKFoLzgYt0imobPeM/NkxbZUF6uhK4GdU
	 pu8I/Sy9+2SqQhXaAgvjxrKX9tU4FBd5qdIZsyhwsmJyo1aZo+dyfDZg+iPqGYD1niTRQ
	 XC6PSLqeQk8YVbJCav6CaRqYVfzELqZoLEU7+LTGOmJKo2KCkJyxsV9BDWWPAW0n+0Zr+
	 YxcEgfDIGPKUVycvKoTQj1HXW9OQ6a7Fvr7V5vFLTI36E7mWU5b44GUQ8ePn4GPHmKx2B
	 CASD+hOqhRpZcL7Z3a13bwC9wMKYUrBFh/LzRp0p+BjcujVPpTbOhn5LEW+wuts6FEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440606;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cE9qJ6x3v3EhxmI5r1iIIX2VLc9K4gs6oqn9qxTbxzM=;
	b=Us1pQGqTxSrwSLDuIXNEv9nodG5zAi/R+TxoiSwg5ErUAXWUCGGMxaxXtuHTGp0JNwEn
	 aMVfiO6DU3j5QnbZTLibg6Y4ZrbOb2Zm90w6MR+OuopwUJaR69VFAAjLuuLhsw3T8OJsF
	 y6+AwDZ7ktNdO58cCBulH2QDgyVvExwK0KTMjNrlGA5YAuHQF8OTPdta7COGlgwUjLf9w
	 C6qgsKUPrNltHCwr1wFI1uFU+48Dv/CdJNpVL1ve9S6QTVJF8p+YnpakEcNi5mmCp1BKs
	 1fKzvunw0P4eDzfvRtwFJru4bPlbdJke1yy3W5DXRHQgk1/vFhauOnCT4P1nZhfJNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT9+1hWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC19606A682;
	Mon, 28 Dec 2026 06:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LT9+1hWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBEB11F000DA;
	Mon, 28 Dec 2026 06:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440606;
	bh=cE9qJ6x3v3EhxmI5r1iIIX2VLc9K4gs6oqn9qxTbxzM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LT9+1hWSHU18p0J37Ql+Qq9u9oKtkacDDrV2B8a5GnOKnZWDIoopn+ZXR72CQkvIB
	 AewAuie21iC0VYe+uW0Z9BSZHsz1MjiIZ7l6DKSH4KWpsZUggLywhM62imc9iATz1+
	 N2e2hiWvkQQ9MCzwsYOxb+ARNi82vwPfpC1By4+1dNgNmP/xvEZ4w2Km8lj3L5bPUg
	 eA6udVtmu7r8Aiipj8C76F5/J9G/oRmeBdI+DC9e3VrvXGrfIr63ZZo2mjczguZ4+c
	 T6WaSb52zcVk7hBvI/cxC4rCO9OG65wuNbcwhML1RxptAX7A0lciYkrmymrZmve+DM
	 9IqN9hq/Qe6cQ==
Subject:
 Re: [PATCH net v2] net/smc: update link references in smc_cdc_msg_validate()
From: netdev-bot+sashiko@kernel.org
To: zhuzhuzhuzai@gmail.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Mon, 28 Dec 2026 06:50:05 +0000
Message-ID: <179844060526.179043.5454503722692519640@kernel.org>
In-Reply-To: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (3) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new SMC_INIT early return in smc_cdc_msg_validate()
  (net/smc/smc_cdc.c:320-322) discards a failover-validation CDC before…
- [Medium] net/smc: unsynchronized smc_link_usable() check in
  smc_cdc_msg_validate()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  smc_switch_conns() (net/smc/smc_core.c:1169-1178) drops…
- [High] This problem wasn't introduced by this patch, but a
  failover_validation CDC can queue conn->abort_work while a closing…
- [High] This problem wasn't introduced by this patch, but the sequence
  number sent in a failover-validation CDC is one lower than that of the…

--

net/smc: update link references in smc_cdc_msg_validate()

This commit makes smc_cdc_msg_validate() use smc_switch_link_and_count()
instead of overwriting conn->lnk, so that link references and connection
counts stay balanced on a failover-validation mismatch. It holds
lgr->conns_lock across the validation, checks and sets out_of_sync under
send_lock, and skips connections in SMC_INIT or SMC_CLOSED.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..057eb3c7ccecf 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -305,26 +305,41 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,

[ ... ]

> +/* Caller must hold read_lock_bh(&lgr->conns_lock) */
> +static bool smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
>  				 struct smc_link *link)
>  {
>  	struct smc_connection *conn = &smc->conn;
>  	u16 recv_seq = ntohs(cdc->seqno);
> +	u8 state;
>  	s16 diff;
>  
> +	/* Skip connections still in handshake (where link ref, final link
> +	 * assignment, and abort_work may not be settled) or already closed.
> +	 */
> +	state = smp_load_acquire(&smc->sk.sk_state);
> +	if (state == SMC_INIT || state == SMC_CLOSED)
> +		return false;

[Severity: High]
Can this early return in smc_cdc_msg_validate() (net/smc/smc_cdc.c) lose a
failover validation that would have detected missing CDC messages?

For SMC_INIT, the function returns before the seqno is compared with
conn->local_rx_ctrl.seqno. smc_cdc_rx_handler() then drops the message, and
nothing is recorded or deferred. Before this patch, the same message set
out_of_sync and queued abort_work.

On a reused link group, the server side seems able to reach this:

client
smc_connect_rdma()
   smc_clc_send_confirm()
   smp_store_release(&smc->sk.sk_state, SMC_ACTIVE);
sends RDMA writes and CDCs, sees completions, then loses the link
smc_switch_conns()
   smc_switch_cursor()
      smcr_cdc_msg_send_validation()

server, still in SMC_INIT until smc_listen_out_connected()
smc_cdc_rx_handler()
   smc_cdc_msg_validate()
      returns false, seqno gap not checked

smc_switch_cursor() checks only the sender's own sk_state, and it rewinds only
to the completed cursors:

	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);

So data that the remote RNIC acknowledged but the host never processed is not
sent again.

The later move to SMC_ACTIVE in smc_listen_out_connected() does not revisit
the skipped validation. Ordinary CDCs are only rejected when their seqno is
old, so the next one is accepted across the gap, and smc_cdc_msg_recv_action()
adds the whole producer cursor difference to bytes_to_rcv.

Could the application then read RMB bytes that were never written, instead of
getting a connection abort?

On the server, smc_conn_create() has already taken the link reference and
initialized abort_work by this point. Could the mismatch be recorded here and
the connection aborted once the handshake settles?

> +
>  	/* check that seqnum was seen before */
>  	diff = conn->local_rx_ctrl.seqno - recv_seq;

[ ... ]

> +	if (diff >= 0)
> +		return false;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but is the
seqno compared here one lower than that of the last completed CDC?

In net/smc/smc_cdc.c, smc_cdc_msg_send() fills in the pending-send record
before it increments tx_cdc_seq:

	smc_cdc_add_pending_send(conn, pend);

	conn->tx_cdc_seq++;
	conn->local_tx_ctrl.seqno = conn->tx_cdc_seq;

smc_cdc_add_pending_send() stores the old value:

	pend->ctrl_seq = conn->tx_cdc_seq;

When the CDC carrying seqno N completes, smc_cdc_tx_handler() advances
tx_curs_fin and local_tx_ctrl_fin to message N, but sets tx_cdc_seq_fin to
N-1. smcr_cdc_msg_send_validation() then sends that value:

	peer->seqno = htons(conn->tx_cdc_seq_fin); /* seqno last compl. tx */

If the remote RNIC acknowledged message N but failed before the host processed
it, local_rx_ctrl.seqno is N-1. diff is then 0 and the connection is accepted.

smc_switch_cursor() rewinds only to the fin cursors, which already cover
message N, so the lost range is not sent again. Can the next CDC then move the
receiver's producer cursor over RMB bytes that were never written?

Would recording the seqno actually placed in the message fix this?

> +
> +	/* drop connection */
> +	spin_lock_bh(&conn->send_lock);
> +	if (conn->out_of_sync) {
>  		spin_unlock_bh(&conn->send_lock);

[ ... ]

> +		return false;
>  	}
> +	/* prevent any further receives */
> +	WRITE_ONCE(conn->out_of_sync, 1);
> +	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
> +	if (conn->lnk != link && smc_link_usable(link))
> +		smc_switch_link_and_count(conn, link);

[Severity: Medium]
Is the smc_link_usable() check in smc_cdc_msg_validate() enough to keep
the connection off a link that is not ready yet, or is going away?

smc_link_usable() is a plain read of lnk->state that rejects only
SMC_LNK_UNUSED and SMC_LNK_INACTIVE. It accepts SMC_LNK_ACTIVATING and
does not look at lnk->clearing. There seem to be two ways to end up on
a bad link.

First, smc_llc_cli_add_link() and smc_llc_srv_add_link() call
smc_ib_ready_link() while the new link is still SMC_LNK_ACTIVATING, so
it can already receive CDCs. A failover validation arriving there with
diff < 0 moves conn->lnk onto that link. If activation then fails, the
error paths set SMC_LNK_INACTIVE and call smcr_link_clear() without
calling smc_switch_conns(), so the connection is left on the cleared
link. On the server the QP may already be in RTS, so abort_work could
also be sending while out_err tears the link down.

Second, the check can race with an active link going down:

CPU 0                              CPU 1
smc_cdc_msg_validate()
  conn->lnk is link0
  smc_link_usable(link1) is true
                                   smc_link_downing(&link1->state)
                                   smc_switch_conns(lgr, link1, ...)
                                     conn->lnk is link0, skipped
  smc_switch_link_and_count(conn, link1)
                                   smcr_link_clear(link1, true)

smc_switch_conns() also takes conns_lock only for read, and it tests
conn->lnk without holding send_lock, so neither lock held here excludes
it.

In both cases smcr_link_clear() drops only its own reference, and the
one taken by smc_switch_link_and_count() keeps the link pinned. The
abort CDC can then fail with -ENOLINK, so the peer is not told about
the abort. For SMC_ACTIVE and SMC_APPCLOSEWAIT1/2 sockets,
smc_close_active_abort() moves to SMC_CLOSED without calling
smc_conn_free(), so the reference stays until userspace closes the
socket. Until then the lgr->lnk[] slot cannot be reused, and
smc_smcr_terminate_all() can block IB device removal waiting for
smcibdev->lnks_deleted.

Should this require SMC_LNK_ACTIVE rather than smc_link_usable()? That
would cover the first case but not the race with smc_link_downing().
How do you want to serialize the state check and the switch against
smc_switch_conns() and smcr_link_clear()? Alternatively, since the
connection is being aborted anyway, does it need to change links here
at all?

[Severity: High]
This isn't a bug introduced by this patch, but can the same double put of
conn->lnk still happen in smc_switch_conns() (net/smc/smc_core.c)?

For an SMC_ACTIVE connection, that function drops conns_lock before a wait
that can sleep, and then switches the link:

	sock_hold(&smc->sk);
	read_unlock_bh(&lgr->conns_lock);
	/* pre-fetch buffer outside of send_lock, might sleep */
	rc = smc_cdc_get_free_slot(conn, to_lnk, &wr_buf, NULL, &pend);
	if (!rc) {
		/* avoid race with smcr_tx_sndbuf_nonempty() */
		spin_lock_bh(&conn->send_lock);
		smc_switch_link_and_count(conn, to_lnk);

Neither conn->freed nor membership in conns_all is checked again after the
wait. The only recheck is the unlocked conn->killed test in
smc_cdc_get_free_slot(), and a normally freed connection does not have killed
set.

If smc_conn_free() completes in that window, it unregisters the connection and
calls smcr_link_put(conn->lnk) without taking send_lock or clearing conn->lnk.
smc_switch_link_and_count() would then put the old link and decrement its
conn_cnt a second time, and to_lnk would gain a reference that nothing
releases.

Could the extra put lead to __smcr_link_clear() on a link whose QP is still
live?

Callers of smc_switch_conns() hold llc_conf_mutex for write, so an ordinary
close usually blocks in smcr_buf_unuse() before it reaches the put. Two paths
appear to avoid that:

- The link group has already been removed from its list for termination, so
  smc_conn_free() skips smc_buf_unuse():

	if (!list_empty(&lgr->list))
		smc_buf_unuse(conn, lgr); /* allow buffer reuse */

- smc_conn_kill() unregisters the connection after the killed check but before
  send_lock is taken. A following smc_conn_free() then goes straight to
  lgr_put and puts the link.

Should smc_switch_conns() recheck the connection under conns_lock before
transferring the link reference?

> +	spin_unlock_bh(&conn->send_lock);
> +
> +	return true;
>  }
>  
>  static void smc_cdc_msg_recv_action(struct smc_sock *smc,
> @@ -483,18 +498,24 @@ static void smc_cdc_rx_handler(struct ib_wc *wc, void *buf)

[ ... ]

> +	if (cdc->prod_flags.failover_validation) {
> +		bool abort = smc_cdc_msg_validate(smc, cdc, link);
> +
> +		if (abort)
> +			sock_hold(&smc->sk); /* sock_put in abort_work */
> +		read_unlock_bh(&lgr->conns_lock);
> +		if (abort && !queue_work(smc_close_wq, &conn->abort_work))
> +			sock_put(&smc->sk);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
queueing abort_work from smc_cdc_rx_handler() (net/smc/smc_cdc.c) deadlock
with a task that is closing the socket?

The new state check covers SMC_INIT and SMC_CLOSED. The work can still be
queued in SMC_APPCLOSEWAIT1, SMC_APPFINCLOSEWAIT, SMC_PROCESSABORT and similar
closing states while the closing task owns the socket lock:

closing task
smc_release()
   lock_sock(sk)
   __smc_release()
      smc_close_active()
         smc_close_final()      can wait for a send slot, lock held

rx tasklet
smc_cdc_rx_handler()
   smc_cdc_msg_validate()       state is SMC_APPCLOSEWAIT1, returns true
   queue_work(smc_close_wq, &conn->abort_work)

kworker
smc_conn_abort_work()
   lock_sock(&smc->sk)          blocks on the closing task

closing task
         sk->sk_state = SMC_CLOSED
      smc_conn_free()
         cancel_work_sync(&conn->abort_work)    waits for the kworker

Neither wait has a timeout, so would both tasks hang with the socket,
connection and link group still pinned?

smc_close_passive_work() in net/smc/smc_close.c also calls smc_conn_free()
under lock_sock(), so it looks exposed to the same sequence.

> +		return;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224063248.21666-1-zhuruofan.zrf%40alibaba-inc.com
