Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442435;
	b=gU0OifGvESD7rKbd5wHWYV9y7xMPwEbiRq2XUVNB/NjCNNX78z63FNmAO8uycCWdTb+a
	 8S6I6LsgXEmYoUNwaRx0cyNlFz72OVBQ1TM/Q7OarPb2T+Ib+C1SC/S4Hn37MLWBFFN8s
	 3IDPtT+g6vV8PlS4MI0s3FpXCXacrGhFlEt3/qBB0DHrTQ4+GYxvJqt9m9qLGsKwGwNRt
	 nXOg347SNQwiylpf9UGm6/O9WMgGE6qivNZs83nTboXs6JFA7w8xhbFZQSVMRWGfID956
	 nkYCq3CXT98cbFN7dc+l7XZM5vatHXH9HWJwPjMzqvY5SdW30pSAw+uhb4nwvClII+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442435;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=duEQ05JmAQ/UkRpnQ918rTzKVqZZP5a74aaLgmIqbEo=;
	b=ktgCjYwxu5H8lgc2mLTElOg0mxEI7IpJ7cCru2Rqe9Zyw/3MbC5Zd1erJ/E/q+82S2dF
	 IcCcOesFVPywxt1AxOVZP7DbsL96F2sJePIagXataqSqpcBfSsnj4d1+Nb3EWezEnBdQy
	 Q1GeCa9CFSg0p4HHEjz457dIlOywB0HUkQ+l1AYZm1YHSinl4LCOS1lbS31hlURvD0EfG
	 0blKX+vDJkw9EuDwgiB+cKEH7cb2j2r8F0NwF/6867atrTsg0drdrzTGYZpmqY8i9HC0k
	 N4g5YAWiWqyokOR43Ww4RZITusJm9al5+t2wqjsL+OjxRrVKjbHSagLHO9NmioDYb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6AAWFJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF86606A31F;
	Mon, 28 Dec 2026 07:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6AAWFJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E266E1F000D9;
	Mon, 28 Dec 2026 07:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442434;
	bh=duEQ05JmAQ/UkRpnQ918rTzKVqZZP5a74aaLgmIqbEo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W6AAWFJI+JcuiI3HqNbbm8KluqNuVrzaCDEhXE5RnLNG3rl6gOXs88grtdIqENViL
	 lywHT19W8Ys50ZNZiTcR4guLJPHY/9QKmEczuGxOZiBTBPAodyxXmLXyVUjiHX9DA5
	 lNc9VXQIwjDFVBeZ7Kfy+gq4jcuhj7h6DWa2fWAZi9B7nLXaCOzh/SaJdEe9CHO/cL
	 8HXttGhJHrEknmKkCAq2uJAuV5Lei1wZ3wZN3frgDe7ZgIk/dYKuZOJ2FvXv4lwEzO
	 FQN7jG6CSF4Z86aP0ZMf+1qx1W8SCGlmnbtJyTL/vfK7Nan33ZtiSeIHZwXnhqGQRW
	 axoSPSEk9f9lw==
Subject: Re: [PATCH net 1/4] net/smc: validate the peer consumer cursor in CDC
 messages
From: netdev-bot+sashiko@kernel.org
To: mjambigi@linux.ibm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 07:20:33 +0000
Message-ID: <179844243342.179043.6727810248043901416@kernel.org>
In-Reply-To: <20261224070622.31858-7-mjambigi@linux.ibm.com>
References: <20261224070622.31858-7-mjambigi@linux.ibm.com>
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

Thank you for your contribution! Sashiko AI review found 15 potential
issue(s) to consider.

Critical: 0 (2) · High: 7 (1) · Medium: 5 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] [Resolved later in the series; retained only because
  requires_validation is true] In smc_cdc_msg_recv_action()…
- [High] [Resolved later in the series; retained only because
  requires_validation is true] The new catch-up in…
- [High] [Resolved later in the series; retained only because
  requires_validation is true] At this commit smc_switch_cursor()…
- [High] [Resolved later in the series; retained only because
  requires_validation is true] At this commit smc_tx_rdma_writes()…
- [High] The violation path added by this patch leaks connection
  resources.
- [High] smc_cdc_msg_recv_action() commits the new consumer cursor,
  checks it against prod, and credits peer_rmbe_space without holding…
- [High] The new SMC-R consumer-violation path can deadlock with a
  concurrent close.
- [Medium] The new clamp in smc_tx_sendmsg() (net/smc/smc_tx.c:241-242)
  sets writespace to the full sndbuf length whenever sndbuf_space is…
- [Medium] The failover catch-up in smc_cdc_msg_recv_action()
  (net/smc/smc_cdc.c) can drain the send queue by moving tx_curs_sent up…
- [Medium] smc_cdc_msg_recv_action() reads conn->peer_rmbe_size once to
  decide whether to validate the consumer cursor (net/smc/smc_cdc.c:361)…
- [Medium] For SMC-R, smc_cdc_rx_handler() tests conn->out_of_sync and
  the CDC sequence number before bh_lock_sock() is taken, and neither is…
- [Medium] net/smc: SMC-D abort_work uncanceled and smc_conn_kill() lacks
  killed check
- [Low] On SMC-R the new consumer-cursor validation in
  smc_cdc_msg_recv_action() does not see most backward cursors.
- [Low] [Resolved later in the series; retained only because
  requires_validation is true] smc_curs_advance() and…
- [Low] The testing paragraph of the commit message is ambiguous about
  the rewritten DMB no-copy code in smc_cdc_msg_recv_action().

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  smc_cdc_protocol_violation() (net/smc/smc_cdc.c:318) carries over the…
- [Critical] This problem wasn't introduced by this patch, but
  smc_cdc_msg_recv_action() dereferences conn->rmb_desc unconditionally…
- [High] This problem wasn't introduced by this patch, but
  smc_cdc_msg_recv_action() can use a freed send-buffer descriptor on…

--

net/smc: validate the peer consumer cursor in CDC messages

This commit decodes each CDC into a temporary message and validates the peer
consumer cursor before committing it, aborting the connection on a violation.
It also catches the send cursors up when a failover leaves the producer
cursor behind the peer's consumer cursor, and bounds the send-side credits
and writespace.

> The peer consumer cursor acknowledges data we sent. It is applied to
> peer_rmbe_space and, for SMC-D DMB no-copy, to sndbuf_space without
> checking its range, wrap, or direction. A peer can therefore acknowledge
> data we never sent, move the cursor backward, or corrupt the send-side
> accounting.

[ ... ]

> Runtime testing covered SMC-D and SMC-R network transfers, SMC-D
> loopback, and SMC-R loopback, all with zero retransmits. SMC-D DMB
> no-copy and SMC-R link failover were not exercised.

[Severity: Low]
This isn't a bug, but could the testing paragraph say which device was used
for the SMC-D loopback test?

smc_ism_support_dmb_nocopy() in net/smc/smc_ism.c depends on the
support_mmapped_rdmb callback. Only dibs_loopback implements it, and there it
returns a constant:

drivers/dibs/dibs_loopback.c:dibs_lo_support_dmb_nocopy() {
	return DIBS_LO_SUPPORT_NOCOPY;
}

SMC-D over loopback-ism would therefore always take the rewritten no-copy
branch in smc_cdc_msg_recv_action(), which seems to conflict with "SMC-D DMB
no-copy ... not exercised". If the test used two sockets on one host over a
real ISM device, both statements hold, but the message doesn't say so.

The first paragraph also says a peer can corrupt sndbuf_space through
no-copy. Should it mention that the only no-copy device is loopback, where
the peer is the same kernel?

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..69900ea455e6c 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -305,6 +305,23 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,
>  	sk_send_sigurg(&smc->sk);
>  }
>  
> +static void smc_cdc_protocol_violation(struct smc_sock *smc,
> +				       struct smc_link *link)
> +{
> +	struct smc_connection *conn = &smc->conn;
> +
> +	/* Prevent any further receives and tear the connection down. */
> +	conn->out_of_sync = 1;
> +	spin_lock_bh(&conn->send_lock);
> +	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
> +	if (link)
> +		conn->lnk = link;

[Severity: Critical]
This is a pre-existing issue carried over from smc_cdc_msg_validate(), but
can this assignment in smc_cdc_protocol_violation() lead to a live smc_link
being released too early?

The link reference and conn_cnt are not moved along with the pointer.
net/smc/smc_core.c:smc_switch_link_and_count() shows the full accounting:

	atomic_dec(&conn->lnk->conn_cnt);
	/* link_hold in smc_conn_create() */
	smcr_link_put(conn->lnk);
	conn->lnk = to_lnk;
	atomic_inc(&conn->lnk->conn_cnt);
	/* link_put in smc_conn_free() */
	smcr_link_hold(conn->lnk);

Suppose a connection is assigned to link A, and the peer sends a
failover_validation CDC for its token on link B with a seqno ahead of
local_rx_ctrl.seqno:

smc_cdc_msg_validate()
  smc_cdc_protocol_violation(smc, link B)
    conn->lnk = link B

smc_conn_free()
  smcr_link_put(link B)        <- reference was never taken

If link B has no connections, its refcount is 1 and this put drops it to
zero. __smcr_link_clear() then frees the work request buffers while the QP is
still active and has receives posted into them.

Link A also keeps a reference that is never dropped.

The new consumer cursor caller passes NULL and is not affected.

> +	spin_unlock_bh(&conn->send_lock);
> +	sock_hold(&smc->sk); /* sock_put in abort_work */
> +	if (!queue_work(smc_close_wq, &conn->abort_work))
> +		sock_put(&smc->sk);

[Severity: Medium]
Can this queue_work() cause SMC-D teardown to run a second time after the
link group has already been freed?

Before this patch abort_work was only queued by smc_cdc_msg_validate() on
SMC-R. smc_cdc_msg_recv_action() also runs from smcd_cdc_rx_tsklet(), so
abort_work can now be pending on SMC-D connections too, but the SMC-D
side never cancels it. net/smc/smc_core.c:smc_conn_free() does so only in
the SMC-R branch:

	if (lgr->is_smcd) {
		smc_ism_unset_conn(conn);
		tasklet_kill(&conn->rx_tsklet);
		...
	} else {
		smc_cdc_wait_pend_tx_wr(conn);
		if (current_work() != &conn->abort_work &&
		    cancel_work_sync(&conn->abort_work))
			sock_put(&smc->sk);
	}

and smc_close_cancel_work() cancels only close_work and tx_work.

If the link group is terminated while abort_work is still pending:

smc_cdc_protocol_violation()
  queue_work(abort_work)

__smc_lgr_terminate()
  smc_conn_kill()             <- sets conn->killed, conn->freed stays 0
  smc_lgr_free()              <- destroys tx_wq, puts the VLAN, drops
                                 the reference on smcd->dibs->dev

smc_conn_abort_work()
  smc_conn_kill()             <- runs the SMC-D teardown again

smc_conn_kill() returns early for conn->freed but does not test
conn->killed. The second pass calls smc_ism_unset_conn(), dereferences
lgr->smcd->dibs->ops in smc_ism_support_dmb_nocopy() after the link
group's device reference is gone, and enters smc_close_active_abort()
again, which can call tcp_abort() a second time.

The connection still holds its link group reference, and
smcd_unregister_dev() waits for lgr_cnt to reach 0, so an immediate
use-after-free of the smcd looks unlikely. The teardown is still not
meant to run twice, and a peer can now help trigger this by sending a bad
consumer cursor around link group termination.

The later patches in the series don't appear to change this.

Should smc_conn_kill() return early when conn->killed is already set, and
should abort_work be cancelled for SMC-D as well? Adding
cancel_work_sync() to the SMC-D branch of smc_conn_free() could deadlock,
because the worker takes lock_sock() and callers of smc_conn_free() can
hold it. Would smc_close_cancel_work(), which drops the socket lock
first, be a better place, with a current_work() test for the case where
abort_work itself gets there?

[Severity: High]
Does this abort path leak the connection's RMB/DMB and send buffer, and
possibly the link group?

smc_conn_abort_work()
  smc_conn_kill()
    smc_lgr_unregister_conn()   <- clears alert_token_local

When net/smc/smc_core.c:smc_conn_free() runs later, it takes the early exit:

	if (!smc_conn_lgr_valid(conn))
		/* Connection has already unregistered from
		 * link group.
		 */
		goto lgr_put;

This skips smc_buf_unuse(), so buf_desc->used stays 1 and the buffers can't
be reused. It also skips the only call to smc_lgr_schedule_free_work(), so a
link group whose last connection was aborted is not scheduled for freeing.

That is harmless when __smc_lgr_terminate() calls smc_conn_kill(), because the
whole group is going away. Here the link group stays alive.

Before this patch only the SMC-R failover sequence check queued abort_work.
Now any CDC with an invalid consumer cursor does, on SMC-D as well, so a peer
could repeat connect plus bad cursor and pin new buffers each time.

[Severity: High]
Can queueing abort_work from the new SMC-R consumer cursor check deadlock
with a concurrent close?

The worker needs the socket lock, in net/smc/smc_core.c:smc_conn_abort_work():

	lock_sock(&smc->sk);
	smc_conn_kill(conn);

while smc_conn_free() waits for the worker with that lock held by its caller:

	if (current_work() != &conn->abort_work &&
	    cancel_work_sync(&conn->abort_work))
		sock_put(&smc->sk);

CPU0                                 CPU1
smc_release()
  lock_sock()
                                     smc_cdc_msg_recv()
                                       bh_lock_sock()
                                       smc_cdc_msg_recv_action()
                                         queue_work(abort_work)
                                     smc_conn_abort_work()
                                       lock_sock()  <- sleeps
  __smc_release()
    smc_conn_free()
      cancel_work_sync()  <- waits for the worker

smc_close_passive_work() also calls smc_conn_free() under the socket lock.

The current_work() test only covers self-cancellation, and the conn->freed
test in smc_conn_kill() runs only after the worker has the lock.

smc_close_cancel_work() drops the socket lock before its synchronous cancels.
Is something similar needed here, now that a peer can queue abort_work with
any bad consumer cursor?

> +}

[ ... ]

>  static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  				    struct smc_cdc_msg *cdc)
>  {

[ ... ]

> +	/* Decode into a temporary message and validate the consumer cursor
> +	 * before committing anything to the connection.
> +	 */
> +	rx_ctrl = conn->local_rx_ctrl;
> +	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
> +	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
> +	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);

[Severity: Low]
On SMC-R, does the validation below ever see most backward consumer cursors?

rx_ctrl.cons is preloaded with cons_old, and
net/smc/smc_cdc.h:smc_cdc_cursor_to_host() returns without writing when the
received cursor is behind it:

	if ((old.wrap > temp.wrap) && temp.wrap)
		return;
	if ((old.wrap == temp.wrap) &&
	    (old.count > temp.count))
		return;

smc_curs_valid_advance() then compares cons_old with itself and accepts the
message, and the rest of the CDC is committed. The backward value never takes
effect, so the accounting is not corrupted.

On SMC-D, smcd_cdc_msg_to_host() copies the cursor unfiltered and the same
violation aborts the connection. An SMC-R step back to wrap 0 is also copied
through and aborts.

The commit message describes a backward cursor as a violation that tears the
connection down. Should the SMC-R decoder pass these cursors through, or
should the message describe the difference?

> +
> +	/* The consumer cursor indexes the peer's RMB. peer_rmbe_size is
> +	 * zero until the handshake has saved the peer information.
> +	 */
> +	if (conn->peer_rmbe_size) {
> +		smc_curs_copy(&prod_max, &conn->tx_prod_max, conn);
> +		if (!smc_curs_valid_advance(conn->peer_rmbe_size, &cons_old,
> +					    &rx_ctrl.cons) ||
> +		    !smc_curs_valid_advance(conn->peer_rmbe_size,
> +					    &rx_ctrl.cons, &prod_max))
> +			goto out_abort;

[Severity: Medium]
Could a stale, reordered SMC-R CDC reach this goto and abort a healthy
connection?

net/smc/smc_cdc.c:smc_cdc_rx_handler() tests conn->out_of_sync and the
sequence number before smc_cdc_msg_recv() takes bh_lock_sock(), and neither
is rechecked under the lock. Receive tasklets are per IB device, so CDCs from
an old and a new link can be processed in parallel around a failover:

CPU0 (old link)                      CPU1 (new link)
seqno 10 passes smc_cdc_before()
                                     bh_lock_sock()
                                     applies seqno 11, cons wrap 0 -> 1
                                     bh_unlock_sock()
bh_lock_sock()
applies seqno 10, cons wrap 0

smc_cdc_cursor_to_host() copies a lower wrap when it is 0, so
smc_curs_valid_advance() sees a wrap delta of 0xffff and returns false. In
other wrap positions the decoder drops the stale cursor.

For the same reason, a receiver already past the out_of_sync test can still
apply its message after a violation has been declared.

Would rechecking both conditions after bh_lock_sock() close this?

> +		diff_cons = smc_curs_diff(conn->peer_rmbe_size, &cons_old,
> +					  &rx_ctrl.cons);
> +	}
> +
> +	smc_curs_copy(&conn->local_rx_ctrl.prod, &rx_ctrl.prod, conn);
> +	if (conn->peer_rmbe_size)
> +		smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);

[Severity: Medium]
What happens if conn->peer_rmbe_size changes from zero to non-zero between
the check above and this one?

The handshake stores it from process context without a lock shared with the
receive path, for example in net/smc/af_smc.c:smcd_conn_save_peer_info():

	smc->conn.peer_rmbe_size = bufsize - sizeof(struct smcd_cdc_msg);

On the SMC-D client, smc_connect_ism() calls smc_buf_create() before the peer
information is saved, so the receive tasklet can already be running:

tasklet                              connect path
reads 0, skips validation
                                     stores peer_rmbe_size
reads non-zero, commits raw cons

local_rx_ctrl.cons would then hold an unvalidated peer cursor, possibly with
count >= size. diff_cons stays 0 for that message, and the next CDC would
normally fail validation and abort the connection.

Could the size be read once with READ_ONCE() into a local variable and used
for both decisions?

[ ... ]

>  	if (diff_cons) {

[ ... ]

> +		if (conn->sndbuf_desc) {

[Severity: High]
This isn't a bug introduced by this patch, but can conn->sndbuf_desc point to
a freed descriptor here on SMC-R? The new catch-up block adds more
dereferences of it.

net/smc/smc_core.c:smc_conn_free() releases the buffers before it unregisters
the connection:

	if (!list_empty(&lgr->list))
		smc_buf_unuse(conn, lgr); /* allow buffer reuse */
	smc_lgr_unregister_conn(conn);

For a vmalloc-backed send buffer with is_reg_err set, smcr_buf_unuse() calls
smc_buf_free() but leaves conn->sndbuf_desc unchanged. smcr_link_reg_buf()
can set is_reg_err on an established connection's buffer when registration on
a newly added link fails.

smc_buf_unuse() then releases the RMB, which can wait for the peer's response
in smc_llc_do_delete_rkey(). A CDC received during that time still finds the
connection, because smc_cdc_rx_handler() checks out_of_sync but not freed or
killed. The non-NULL check passes on the stale pointer and sndbuf_desc->len
is read from freed memory.

conn->rmb_desc has the same lifetime problem. Before this patch the same path
already read sndbuf_desc->len through smc_tx_prepared_sends().

> +			union smc_host_cursor prod_now;
> +
> +			smc_curs_copy(&prod_now, &conn->local_tx_ctrl.prod, conn);
> +			if (smc_curs_valid_advance(conn->peer_rmbe_size,
> +						   &prod_now, &rx_ctrl.cons) &&
> +			    smc_curs_diff(conn->peer_rmbe_size, &prod_now,
> +					  &rx_ctrl.cons)) {
> +				spin_lock_bh(&conn->send_lock);

[ ... ]

> +					/* A late completion can leave a fin cursor
> +					 * ahead of its data cursor. Do not move it
> +					 * backward or credit the same bytes twice.
> +					 */
> +					can_catch_up =
> +						smc_curs_valid_advance(conn->sndbuf_desc->len,
> +								       &fin, &sent) &&
> +						smc_curs_valid_advance(conn->peer_rmbe_size,
> +								       &local_fin, &prod_now);

[Severity: High]
When can_catch_up is false here, is part of the peer's acknowledgment lost
for good?

smc_switch_cursor() rewinds tx_curs_sent and local_tx_ctrl.prod. A late
successful completion from the old link then runs smc_cdc_tx_handler(), which
at this commit stores its cursor unconditionally:

	smc_curs_copy(&conn->tx_curs_fin, &cdcpend->cursor, conn);

With fin ahead of sent, a CDC with cons ahead of prod takes the !caught_up
fallback. smc_atomic_add_bounded() clamps peer_rmbe_space to peer_rmbe_size
while prod is still behind cons, so the credit for cons - prod is discarded.

After the retransmission the send window stays short by that amount and may
stay at 0, where smc_tx_sndbuf_nonempty() stops sending. urg_tx_pend would
also not be cleared, since that needs peer_rmbe_space == peer_rmbe_size.

This looks resolved later in the series by "net/smc: bound the link failover
cursor advance", which makes smc_cdc_tx_handler() ignore completions that are
past tx_curs_sent or local_tx_ctrl.prod. Should that guard come before or
with this patch?

[ ... ]

> +							smc_curs_add(conn->sndbuf_desc->len,
> +								     &sent, catch_up);
> +							smc_curs_copy(&conn->tx_curs_sent,
> +								      &sent, conn);
> +							smc_curs_copy(&conn->tx_curs_fin,
> +								      &sent, conn);

[Severity: High]
Can a completion that arrives after this catch-up move the fin cursors
backward, so that the same bytes are credited to sndbuf_space twice?

At this commit net/smc/smc_cdc.c:smc_cdc_tx_handler() applies the pending
snapshot without a direction check:

	atomic_add(diff, &cdcpend->conn->sndbuf_space);
	...
	smc_curs_copy(&conn->tx_curs_fin, &cdcpend->cursor, conn);
	smc_curs_copy(&conn->local_tx_ctrl_fin, &cdcpend->p_cursor,
		      conn);

A possible sequence:

1. smc_switch_cursor() posts the validation CDC with rewound cursors S0/P0.
2. A peer CDC with cons = P0 + k triggers the catch-up, which credits k.
3. The validation completion writes S0/P0 back into the fin cursors.
4. The next completion credits k again.

If S0 + k wrapped, smc_curs_diff() in step 3 returns 2 * size - k.

An over-credited sndbuf_space would let smc_tx_sendmsg() overwrite unsent
data in the send ring.

This also looks resolved later in the series by "net/smc: bound the link
failover cursor advance", which adds smc_curs_valid_advance() checks under
send_lock and a bounded credit to smc_cdc_tx_handler(). Could that part be
ordered before the catch-up?

[ ... ]

> +							caught_up = true;
> +							smc_tx_sndbuf_nonfull(smc);

[Severity: Medium]
Does this path also need smc_close_wake_tx_prepared()?

The catch-up can empty the send queue by moving tx_curs_sent up to
tx_curs_prep. A task in net/smc/smc_close.c:smc_close_stream_wait() sleeps on
that condition:

	rc = sk_wait_event(sk, &timeout,
			   !smc_tx_prepared_sends(&smc->conn) ||

smc_tx_sndbuf_nonfull() does nothing unless SOCK_NOSPACE is set. When tx_work
runs later, smc_tx_sndbuf_nonempty() exits before its close wakeup:

	/* No data in the send queue */
	if (unlikely(smc_tx_prepared_sends(conn) <= 0))
		goto out;

If a failover rewinds the cursors during close() or shutdown(), and the peer
then acknowledges everything queued before tx_work retransmits, the closing
task would sleep until its timeout or an unrelated wakeup. The timeout is
sk_lingertime with SO_LINGER, otherwise SMC_MAX_STREAM_WAIT_TIMEOUT.

[ ... ]

> +		if (!caught_up) {

[Severity: High]
If this fallback opens the window while prod is still behind a wrapped
consumer cursor, can the next RDMA write run past the end of the peer's RMBE?

At this commit net/smc/smc_tx.c:smc_tx_rdma_writes() treats any wrap mismatch
as prod being ahead of cons:

	if (prod.wrap == cons.wrap) {
		...
	} else {
		...
		dst_len = len;
	}

With a 64K RMBE, prod = (0, 60K), cons = (1, 10K) and 64K queued, this writes
64K at offset 60K. That could cause a remote access error that takes the new
link down, or a write into a neighbouring RMBE if the peer packs several into
one RMB.

The same state is possible if a sender runs before the catch-up.

This looks resolved later in the series by "net/smc: keep RDMA writes inside
the send buffer and peer RMBE", which always limits dst_len to
peer_rmbe_size - prod.count. Should that patch come first?

> +			/* peer_rmbe_space is decreased during data transfer
> +			 * with RDMA write
> +			 */
> +			smp_mb__before_atomic();
> +			smc_atomic_add_bounded(&conn->peer_rmbe_space,
> +					       diff_cons,
> +					       conn->peer_rmbe_size);

[Severity: High]
Can diff_cons be counted twice here if a link failover runs after the new
consumer cursor has been committed?

The cursor commit, the first comparison with prod and this credit all happen
without send_lock. net/smc/smc_core.c:smc_switch_cursor() holds only
send_lock when it recomputes the window from the committed cursor:

	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));

For example, with peer_rmbe_size = 1000, cons_old = 50, prod = 300 and
local_tx_ctrl_fin = 200:

CPU0 (receive)                       CPU1 (smc_switch_conns)
commits cons = 100, diff_cons = 50
prod is ahead of cons, so the
send_lock block is skipped
                                     rewinds prod to 200
                                     space = 1000 - (200 - 100) = 900
adds 50, space = 950

Only 900 bytes are free, and the clamp doesn't catch it because 950 is in
range. The sender could then overwrite data the peer has not read yet, or
have the connection aborted once prod is more than one RMB ahead of cons.

The race is older than this patch, but the commit message describes avoiding
over-crediting after a failover. Should the commit, the comparison and the
credit be done under a single send_lock hold?

> +			smp_mb__after_atomic();
> +		}

[ ... ]

>  	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
> -				  &conn->local_rx_ctrl.prod);
> +				  &rx_ctrl.prod);

[Severity: Critical]
This is a pre-existing issue, but can conn->rmb_desc still be NULL here for
an early SMC-R CDC?

smc_conn_create()
  smc_lgr_register_conn()
    smc_lgr_add_alert_token()     <- connection can now be looked up

smc_buf_create()
  __smc_buf_create()
    conn->rmb_desc = buf_desc;    <- only set here

Between those two steps, smc_cdc_rx_handler() rejects only a missing
connection, out_of_sync and an old seqno, and a new connection passes all
three. peer_rmbe_size is 0, so the new consumer check is skipped as intended,
and conn->rmb_desc->len is then read through a NULL pointer in softirq
context.

Alert tokens come from atomic_inc_return(&nexttoken), so a peer with an
established link in the same link group could predict the next one and send
CDCs for it during the buffer allocation.

The next patch in the series adds an earlier unguarded conn->rmb_desc->len
read for the producer check. Could CDCs be dropped while rmb_desc is NULL, or
until the handshake completes?

[ ... ]

> diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
> index 696cc11f2303b..6dcd40364cf00 100644
> --- a/net/smc/smc_cdc.h
> +++ b/net/smc/smc_cdc.h

[ ... ]

> @@ -97,6 +98,32 @@ static inline void smc_curs_add(int size, union smc_host_cursor *curs,
>  	}
>  }
>  
> +/* smc_curs_add() for a value that may exceed size */
> +static inline void smc_curs_advance(unsigned int size,
> +				    union smc_host_cursor *curs, u32 value)

[Severity: Low]
This isn't a bug, but smc_curs_advance() and smc_curs_signed_diff() in
net/smc/smc_cdc.h have no callers at this commit, and the linux/math64.h
include is only needed for the former.

Their users, smc_switch_cursor() and smc_write_space(), arrive later in the
series with "net/smc: bound the link failover cursor advance". Would it be
cleaner to add the helpers there?

[ ... ]

> +/* Return true if @new is in [@old, @old + size]. The wrap delta is
> + * evaluated modulo 2^16, so the 0xffff -> 0x0000 rollover is handled.
> + */
> +static inline bool smc_curs_valid_advance(unsigned int size,
> +					  const union smc_host_cursor *old,
> +					  const union smc_host_cursor *new)

[Severity: High]
The receive side now orders wraps modulo 2^16, but does the failover path
still get the 0xffff to 0x0000 rollover wrong at this commit?

net/smc/smc_core.c:smc_switch_cursor() still uses smc_curs_comp():

	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &fin) < 0) {

which compares the wraps as plain integers:

	if (old->wrap > new->wrap ||
	    (old->wrap == new->wrap && old->count > new->count))

With cons = (0xffff, 4095) and local_tx_ctrl_fin = (0, 0), cons is treated as
ahead of fin and every send cursor is advanced, which skips data that should
be retransmitted. In the opposite case a needed catch-up is missed and
smc_write_space() can compute a negative window.

This looks resolved later in the series by "net/smc: bound the link failover
cursor advance", which switches to smc_curs_signed_diff() and clamps the
window. Should this patch mention that dependency, given the stable tag?

[ ... ]

> diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
> index 386d172c57528..5db15ae92d8ce 100644
> --- a/net/smc/smc_tx.c
> +++ b/net/smc/smc_tx.c
> @@ -233,6 +233,13 @@ int smc_tx_sendmsg(struct smc_sock *smc, struct msghdr *msg, size_t len)
>  		/* initialize variables for 1st iteration of subsequent loop */
>  		/* could be just 1 byte, even after smc_tx_wait above */
>  		writespace = atomic_read(&conn->sndbuf_space);
> +		/* sndbuf_space can be out of range after a failover or with
> +		 * SMC-D DMB merge. Bound writespace, which sizes the copy; a
> +		 * negative value would become huge in the size_t min_t()
> +		 * below.
> +		 */
> +		if (writespace < 0 || writespace > conn->sndbuf_desc->len)
> +			writespace = conn->sndbuf_desc->len;

[Severity: Medium]
Should a negative or over-range sndbuf_space be treated as an entirely free
ring here?

A negative count means no space is available, and an over-range count only
shows that the accounting is wrong. In both cases writespace becomes the full
buffer length, so memcpy_from_msg() could overwrite bytes between tx_curs_fin
and tx_curs_prep that have not been sent or completed.

The wait earlier in the loop doesn't catch negative values, since it only
tests for zero:

	if (!atomic_read(&conn->sndbuf_space) || conn->urg_tx_pend) {

smc_atomic_add_bounded() in this same patch does the opposite and clamps
negative values to 0.

At this commit an over-range value looks reachable through the unbounded
atomic_add() in smc_cdc_tx_handler(), when a stale completion follows a
wrapped catch-up. No writer producing a negative value was found, and later
patches in the series bound the other writers, so the trigger at the end of
the series is unproven.

Would it be safer to wait when the value is not positive, or to derive the
free space from the cursors?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224070622.31858-6-mjambigi%40linux.ibm.com
