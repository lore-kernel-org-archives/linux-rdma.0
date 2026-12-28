Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442439;
	b=WS2e951gZIo6xcEW0yQXkvsqtiAbi1/7KK08koISg3nMcpqorPAGZ3Ky5xVmSFiZPNGO
	 C8Wj/hSlR/pbqRhvzY1Dg5GhAV+cpnDZkG46QqKo4WSjNoim3TFWyqCrlr61BUtv+4cqB
	 G9WCuz9qkJTpB3JW9FbSAaqFb7taKANAMpteBJcQQkxdpcbqlo3dJTISH5PN5pdXbhc5x
	 1Z1HCVHJ/XPUPiCe5kwFhg30SqARJzvhC5xHDqIeXYwgwRdjXuAV4b/r/z5SiT7zrmLaQ
	 QlXkAlPdHETY/tTOt6ZDouhwh9hFYIrbi6RLf5/R2TiWebuVIA09louUiLV6gZEPMDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442439;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UJ0GUiUJ+VD4s8MRQ2ZqNAjORM57sj818FUjnySPRjI=;
	b=UY6U+jmvIFHAyEgyMJ6CxPL5lYn0NKRb5Uk9YVkHoODcEe5E6J4o//TXrUG9lW6rFlaz
	 qt8eYTiTjrrxp86RY2p849KqyWHFh6nBvRxFvToltNXR4oVIeUvKX7/IAIqSYixC+o62Q
	 3g69pGHyfUjkv4apfDiLZ467Bigm4qMrmqG4UGUb9zjyl4DVhXccmL17t9T8kQDJ3Y8DP
	 zUgQifKCjIaXQYe0A1eo0QQ9J05T7lqbj9YyjiTAHTqbx7rRI03PYIIspal4vXbq4NiWG
	 KXSBL6cwX68BZ9Ethi74iDCRwrfCEFm7ipHdCHlUF933Xg/pwxykyXgRiiZf8+kzZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ti73lL2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD06F606A682;
	Mon, 28 Dec 2026 07:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ti73lL2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B3B1F000DB;
	Mon, 28 Dec 2026 07:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442439;
	bh=UJ0GUiUJ+VD4s8MRQ2ZqNAjORM57sj818FUjnySPRjI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ti73lL2mu+JLBCM03sD5NpfuaXfEbSSdmSqlgDSXD9AfPphSLGqsJOjPxB3G5T+ax
	 kfP9TZ/YxTfIDT90mEBB/r5KRMKxZmnjvz1HEErMhou9aYdmdNDvfGXbezlUCeCYpj
	 CLZ20+5qhuwko0k4ZCiaNiRuOMZ2j4axvodyJSb9tjM/D/Rd+b1ZraZg9rsq/TV6/K
	 2kT3mRQ7gF6Xe0Nt6AAF9SZdQXfULhbDCTC3MZ+IIlpwxi/tJSTw7eGLv9813yXfRG
	 mMqBN3UtxkXkZ+ZPMaRqMR97he14BdqN0+m/Yeruq0e38phM4283P0Xgb8isgDNUQO
	 MTPlhE6SgCxlg==
Subject: Re: [PATCH net 4/4] net/smc: bound the link failover cursor advance
From: netdev-bot+sashiko@kernel.org
To: mjambigi@linux.ibm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 07:20:38 +0000
Message-ID: <179844243828.179043.9584104407648618937@kernel.org>
In-Reply-To: <20261224070622.31858-10-mjambigi@linux.ibm.com>
References: <20261224070622.31858-10-mjambigi@linux.ibm.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 (2) · Medium: 1 (2) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] smc_cdc_tx_handler() now drops valid send completions when more
  than one peer RMBE of data is awaiting completion processing.
- [High] smc_cdc_tx_handler() still accepts a late completion from the
  old link once the same bytes have been retransmitted on the new link.
- [Medium] net/smc: unlocked prod pre-check in smc_cdc_msg_recv_action()
  races failover
- [Low] The commit message states that SMC-R link failover was not
  exercised, although the patch rewrites smc_switch_cursor(), which runs…
- [Low] The hunk in smc_cdc_msg_recv_action() only re-indents the line
  `cons_diff = smc_curs_diff(...)`.
- [Low] tx_cdc_seq_fin is documented as the sequence number of the last
  completed transmit, but smc_cdc_tx_handler() now updates it only when…
- [Low] The comment in smc_cdc_msg_recv_action() that says "A late
  completion can leave a fin cursor ahead of its data cursor" is stale…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the link
  switch and the CDC receive path update peer_rmbe_space without a…
- [High] This problem wasn't introduced by this patch, but
  smc_switch_conns() can operate on a connection that smc_conn_free()…
- [Medium] This problem wasn't introduced by this patch, but
  smc_curs_comp(), which the commit message says misorders cursors…
- [Medium] This problem wasn't introduced by this patch, but completion
  of a failover validation message can set tx_cdc_seq_fin to a sequence…

--

net/smc: bound the link failover cursor advance

This commit reworks smc_switch_cursor() to use a signed wrap-safe cursor
distance, capped by tx_curs_prep, when catching up after a link switch. It
bounds the sndbuf_space credit and computes peer_rmbe_space with the same
distance. It also takes send_lock in smc_cdc_tx_handler() and validates the
completion cursors before moving the fin cursors.

> Link failover can rewind the send cursors while completions from the old
> link are still arriving. smc_switch_cursor() compares the peer consumer
> cursor with local_tx_ctrl_fin using smc_curs_comp(), which misorders
> them across the wrap rollover, and advances the send cursors by a
> peer-supplied distance.

[Severity: Medium]
This isn't a bug introduced by this patch, but should smc_curs_comp() in
net/smc/smc_cdc.h be fixed as well? It is left unchanged and still has a
caller in net/smc/smc_rx.c:smc_rx_update_consumer():

	diff = smc_curs_comp(conn->rmb_desc->len, &cons,
			     &conn->urg_curs);

Take an urgent byte right at the 0xffff -> 0x0000 wrap rollover of the RMB:

	cons     = {wrap 0xffff, count size - 1}
	urg_curs = {wrap 0,      count 0}

The correct distance is 1, but smc_curs_comp() sees old->wrap > new->wrap
and returns -(2 * size - 1).

smc_rx_update_consumer() expects diff == 1 to skip the urgent byte. Here it
would take the diff < -1 branch and set SMC_URG_READ without skipping.

Can the urgent byte then be delivered in the normal stream?

[ ... ]

> W=1. Runtime testing covered SMC-D and SMC-R network transfers, SMC-D
> loopback, and SMC-R loopback, all with zero retransmits. SMC-D DMB
> no-copy and SMC-R link failover were not exercised.

[Severity: Low]
This isn't a bug, but could SMC-R link failover be exercised before this goes
to stable?

smc_switch_cursor() in net/smc/smc_core.c is only called from
smc_switch_conns(), so the listed runtime tests do not reach the rewritten
function. They also do not cover late completions from the old link.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 71a9555b040e9..1aaa9dbdecb7c 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -36,13 +36,24 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_priv *pnd_snd,
>  	sndbuf_desc = conn->sndbuf_desc;
>  	smc = container_of(conn, struct smc_sock, conn);
>  	bh_lock_sock(&smc->sk);
> -	if (!wc_status && sndbuf_desc) {
> +	spin_lock_bh(&conn->send_lock);
> +	if (!wc_status && sndbuf_desc &&
> +	    smc_curs_valid_advance(sndbuf_desc->len, &conn->tx_curs_fin,
> +				   &cdcpend->cursor) &&
> +	    smc_curs_valid_advance(sndbuf_desc->len, &cdcpend->cursor,
> +				   &conn->tx_curs_sent) &&

[Severity: High]
Can smc_cdc_tx_handler() in net/smc/smc_cdc.c still accept a late completion
from the old link once the same bytes have been resent on the new link?

The new checks compare cursor positions only. The link argument is never
compared with conn->lnk.

smc_llc_delete_asym_link() switches first and drains afterwards, so
successful old-link completions after the switch are expected:

	lnk_new = smc_switch_conns(lgr, lnk_asym, false);
	smc_wr_tx_wait_no_pending_sends(lnk_asym);

smc_llc_process_srv_delete_link() uses the same order.

Consider this sequence:

  - WR1 is posted on link A for sndbuf range [0,N), so tx_curs_fin = 0 and
    tx_curs_sent = N
  - smc_switch_cursor() rewinds tx_curs_sent and prod to the fin cursors,
    and conn->lnk becomes link B
  - tx_work reposts [0,N) on link B as WR2, and smc_tx_rdma_writes() moves
    tx_curs_sent back to N at post time
  - WR1 completes, and all four checks pass because
    fin <= cursor <= sent holds again
  - tx_curs_fin moves to N and N bytes are credited to sndbuf_space while
    WR2 is still outstanding

If the send buffer was full, can smc_tx_sendmsg() now copy new data over
[0,N) before link B has read it, so that wrong bytes land in the peer RMBE?

The same path can also lower tx_cdc_seq_fin. An old CDC whose cursor equals
tx_curs_fin passes as a zero-length advance, and the assignment from
cdcpend->ctrl_seq has no ordering check.

Would comparing link with conn->lnk under send_lock, or a per-switch
generation in the pending record, close this?

> +	    smc_curs_valid_advance(conn->peer_rmbe_size,
> +				   &conn->local_tx_ctrl_fin,
> +				   &cdcpend->p_cursor) &&
> +	    smc_curs_valid_advance(conn->peer_rmbe_size, &cdcpend->p_cursor,
> +				   &conn->local_tx_ctrl.prod)) {

[Severity: High]
Can these two p_cursor checks in net/smc/smc_cdc.c:smc_cdc_tx_handler()
reject valid completions during ordinary traffic, with no failover involved?

smc_curs_valid_advance() returns false for any wrap delta above 1, so both
checks limit the distance to one peer_rmbe_size. The unconfirmed distance is
really bounded by sndbuf_desc->len, which can be larger than peer_rmbe_size.

smc_tx_rdma_writes() applies the one-RMBE limit per call only:

	len = min_t(size_t, len, conn->peer_rmbe_size);

smc_cdc_msg_recv_action() reopens peer_rmbe_space from the peer's consumer
updates without waiting for send completions. prod can therefore move several
RMBEs past local_tx_ctrl_fin if send CQE processing lags.

For example, with a send buffer of four times peer_rmbe_size and
local_tx_ctrl_fin = {wrap 0, count 0}:

	CDC 1 p_cursor = {1, 0}
	CDC 2 p_cursor = {2, 0}
	CDC 3 p_cursor = {3, 0}, prod = {3, 0}

	completion 1: p_cursor -> prod has wrap delta 2, rejected
	completion 2: fin -> p_cursor has wrap delta 2, rejected
	completion 3: fin -> p_cursor has wrap delta 3, rejected

local_tx_ctrl_fin stays at {0, 0} and later p_cursor values are only further
away, so all later completions are rejected too.

Once smc_tx_sendmsg() has used up sndbuf_space, does the sender then block
forever in smc_tx_wait(), or keep getting -EAGAIN if non-blocking?

A send buffer of twice peer_rmbe_size is also enough, for example with
p_cursor at 0.5, 1.5 and 2 times peer_rmbe_size.

Could the p_cursor checks use a signed wrap-safe ordering test, or a bound
derived from the send buffer size?

>  		diff = smc_curs_diff(sndbuf_desc->len,
>  				     &cdcpend->conn->tx_curs_fin,
>  				     &cdcpend->cursor);

[ ... ]

> @@ -50,6 +61,7 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_priv *pnd_snd,
>  			      conn);
>  		conn->tx_cdc_seq_fin = cdcpend->ctrl_seq;

[Severity: Low]
This isn't a functional problem, but do the comments on tx_cdc_seq_fin need
an update?

smc_cdc_tx_handler() in net/smc/smc_cdc.c now sets the field only when all
four cursor checks pass. A successful completion with rejected cursors leaves
it at an older value.

struct smc_connection in net/smc/smc.h still says:

	u16			tx_cdc_seq_fin;	/* sequence # - tx completed */

and smcr_cdc_msg_send_validation() says:

	peer->seqno = htons(conn->tx_cdc_seq_fin); /* seqno last compl. tx */

[Severity: Medium]
This is a pre-existing issue, but can completion of a failover validation
message set tx_cdc_seq_fin to a sequence number the peer never received?

In net/smc/smc_cdc.c, smc_cdc_add_pending_send() records the newest sequence
number for every message type:

	pend->ctrl_seq = conn->tx_cdc_seq;

while smcr_cdc_msg_send_validation() transmits tx_cdc_seq_fin.

Consider this sequence:

  - an ordinary CDC with sequence number N completes with an error on the old
    link, so the peer has only seen N-1
  - the validation message is sent on the new link with ctrl_seq = N in its
    pending record
  - it completes, equal cursor positions pass the checks, and tx_cdc_seq_fin
    becomes N
  - the connection stays idle, so no newer CDC reaches the peer
  - another link switch happens and the validation message advertises N

The peer then computes (N-1) - N < 0 in smc_cdc_msg_validate():

	diff = conn->local_rx_ctrl.seqno - recv_seq;
	if (diff < 0) /* diff larger than 0x7fff */
		smc_cdc_protocol_violation(smc, link);

Would this abort an otherwise healthy connection?

>  	}
> +	spin_unlock_bh(&conn->send_lock);
>  
>  	if (atomic_dec_and_test(&conn->cdc_pend_tx_wr)) {
>  		/* If user owns the sock_lock, mark the connection need sending.
> @@ -438,7 +450,7 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  						smc_curs_valid_advance(conn->peer_rmbe_size,
>  								       &local_fin, &prod_now);

[Severity: Low]
This isn't a bug, but is the comment just above this check in
net/smc/smc_cdc.c:smc_cdc_msg_recv_action() stale after this patch?

	/* A late completion can leave a fin cursor
	 * ahead of its data cursor. Do not move it
	 * backward or credit the same bytes twice.
	 */

smc_cdc_tx_handler() now rejects a completion whose cursor is past
tx_curs_sent or whose p_cursor is past local_tx_ctrl.prod, so a late
completion can no longer create that state.

Could the comment say that the check is defensive, or name another path that
can still get there?

>  					if (can_catch_up) {
> -							cons_diff = smc_curs_diff(conn->peer_rmbe_size,
> +						cons_diff = smc_curs_diff(conn->peer_rmbe_size,
>  									 &prod_now,
>  									 &rx_ctrl.cons);

[Severity: Low]
This isn't a bug, but this hunk in net/smc/smc_cdc.c:smc_cdc_msg_recv_action()
only re-indents the cons_diff assignment, and the commit message doesn't
mention it.

The line was added earlier in this series by "net/smc: validate the peer
consumer cursor in CDC messages". Could the whitespace fix be folded into
that patch?

>  						catch_up = min(cons_diff,
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 5463da416dca7..c65a3633214df 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1041,47 +1041,61 @@ static int smc_write_space(struct smc_connection *conn)

[ ... ]

>  static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
>  			     struct smc_wr_buf *wr_buf)
>  {
>  	struct smc_connection *conn = &smc->conn;
> -	union smc_host_cursor cons, fin;
> +	union smc_host_cursor cons, fin, prep, prod, sent;
> +	s64 diff;
>  	int rc = 0;
> -	int diff;

[Severity: High]
This is a pre-existing issue, but can smc_switch_cursor() be reached for a
connection that smc_conn_free() has already torn down?

The caller, net/smc/smc_core.c:smc_switch_conns(), drops conns_lock and may
then sleep waiting for a slot while holding only a socket reference:

	rc = smc_cdc_get_free_slot(conn, to_lnk, &wr_buf, NULL, &pend);
	if (!rc) {
		/* avoid race with smcr_tx_sndbuf_nonempty() */
		spin_lock_bh(&conn->send_lock);
		smc_switch_link_and_count(conn, to_lnk);

After the wait, smc_cdc_get_free_slot() checks conn->killed but not
conn->freed.

llc_conf_mutex normally blocks smc_conn_free() here, but that step is skipped
once the link group is off its list:

	if (!list_empty(&lgr->list))
		smc_buf_unuse(conn, lgr); /* allow buffer reuse */
	smc_lgr_unregister_conn(conn);

A possible sequence:

  - smc_switch_conns() picks the connection, drops conns_lock and waits for
    a slot
  - smc_lgr_terminate_sched() takes the link group off its list, before
    terminate_work has set conn->killed
  - the socket is closed, and smc_conn_free() sets conn->freed and calls
    smcr_link_put(conn->lnk) without clearing conn->lnk
  - a slot becomes free, and smc_switch_link_and_count() puts the old link a
    second time and takes a reference and a conn_cnt on the new link

A later smc_conn_free() returns early because conn->freed is set, so nobody
drops the new link's reference.

Can this underflow the old link's refcount, and leave device removal waiting
in smc_smcr_terminate_all() for the new link?

Would rechecking conn->freed or the registration state after the slot is
obtained, serialized against smc_conn_free(), close the window?

[ ... ]

> +	if (diff <= 0) {
> +		/* set prod cursor to old state, enforce tx_rdma_writes() */
> +		smc_curs_copy(&conn->tx_curs_sent, &sent, conn);
> +		smc_curs_copy(&conn->local_tx_ctrl.prod, &prod, conn);
>  	}
>  	/* recalculate, value is used by tx_rdma_writes() */
>  	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));

[Severity: Medium]
Can this rewind be missed by the catch-up logic in
net/smc/smc_cdc.c:smc_cdc_msg_recv_action()?

smc_switch_conns() calls smc_switch_cursor() under conn->send_lock only.
The receive path holds the socket spinlock, stores local_rx_ctrl.cons,
and then reads local_tx_ctrl.prod without send_lock to decide whether a
catch-up is needed:

	smc_curs_copy(&prod_now, &conn->local_tx_ctrl.prod, conn);
	if (smc_curs_valid_advance(conn->peer_rmbe_size,
				   &prod_now, &rx_ctrl.cons) &&

prod is read again under send_lock only if this unlocked check passes,
so a wrong "no catch-up needed" result is never corrected.

With peer_rmbe_size = 16384, cons = 0, local_tx_ctrl_fin = 2000,
prod = 8000 and an incoming CDC that moves cons to 6000:

CPU1 smc_switch_cursor(), send_lock held
	reads the old cons = 0, so diff = -2000

CPU0 smc_cdc_msg_recv_action()
	stores local_rx_ctrl.cons = 6000
	reads prod = 8000, which is ahead of cons, so it skips the
	catch-up block and caught_up stays false

CPU1 smc_switch_cursor()
	takes the diff <= 0 branch and rewinds prod to 2000 and
	tx_curs_sent to tx_curs_fin
	sets peer_rmbe_space to 16384, as used is clamped to 0

CPU0 smc_cdc_msg_recv_action()
	adds diff_cons = 6000 to peer_rmbe_space

Neither side has now moved tx_curs_sent, tx_curs_fin, prod and
local_tx_ctrl_fin up to cons = 6000. Doesn't the next
smc_tx_rdma_writes() then resend bytes the peer has already consumed,
which is the case the catch-up code is meant to prevent?

The late credit is also wrong. If new data is sent after CPU1 drops
send_lock but before CPU0 adds diff_cons, peer_rmbe_space can end up
larger than the real free space in the peer RMBE.

The unlocked check itself is not touched by this patch, but the patch
relies on send_lock to serialize against the link switch. Could
smc_cdc_msg_recv_action() take send_lock before it reads prod, instead
of only after the check passes? Or would you rather have the cons
update, the catch-up decision and the peer_rmbe_space credit all in one
send_lock section?

[Severity: High]
This is a pre-existing issue, but can this atomic_set() in
net/smc/smc_core.c:smc_switch_cursor() race with the credit added in
net/smc/smc_cdc.c:smc_cdc_msg_recv_action()?

The switch runs under conn->send_lock only. The receive path holds the socket
spinlock and takes send_lock only inside the conditional catch-up block. This
patch serializes the completion handler with the switch, but not the receive
path.

With peer_rmbe_size = 64K, cons = 0, prod = local_tx_ctrl_fin = 60K and
peer_rmbe_space = 4K:

CPU0 smc_cdc_msg_recv_action()
	stores local_rx_ctrl.cons = 20K, diff_cons = 20K

CPU1 smc_switch_cursor()
	smc_write_space() returns 64K - (60K - 20K) = 24K
	atomic_set(peer_rmbe_space, 24K)

CPU0 smc_cdc_msg_recv_action()
	prod is ahead of cons, so the catch-up block is skipped
	smc_atomic_add_bounded(peer_rmbe_space, 20K) gives 44K

Only 24K is free in the peer RMBE at that point, and the clamp to
peer_rmbe_size doesn't catch it. Can smc_tx_rdma_writes() then overwrite 20K
of data the peer hasn't read yet?

In the opposite order, CPU1 reads the old cons in smc_write_space(), CPU0
stores the new cons and adds diff_cons, and the atomic_set() overwrites that
add. If the result is 0 and the peer has already drained everything, can
transmission stall because no further consumer update arrives?

Could the cons update, the choice between catch-up and credit, and the
peer_rmbe_space update share one send_lock section?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224070622.31858-6-mjambigi%40linux.ibm.com
