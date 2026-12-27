Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391502;
	b=Wt26PA6clhVN+She2gk6vZ/AV6aFjuOfEi5VpX3etDLEOoQCSkNsj8xjWpqw4lPjUAk9
	 Js5rKm+pHI2D+Wtm70QCV/cbzvAflzoYFqfthbef/4jV9G5I+WL9UcfG4RmERxSOYy2+X
	 wivQzLxAWjfBLDWnIAC/WtOt7cMEJhQ7w0iz3azn2qn/NQ5fcvnYmmo5sV0FA3Ij5utZn
	 8blDD8HNOV4IEpQpycThWptg67mGdTlmQP+PPHz91pKtfRMz/0MGvlqgbU26TKCyLHRS6
	 Os6KAoddUZPRP1hJOystGPlysX58hePpmjavm2N1yUHBDd148QQaSQpWGyHcTR3hEOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391502;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JbpaeOn1zpGGHgEOphctOLQozHmi4baCugJazswdan0=;
	b=eEWZH/ajtfkWXTDSG07dblXgs2IF7Fd304THV1RjsRJZ43IhHyT0tRrJvGJ2gv7dLVdP
	 f3xZMD+kDo2yV0tsQfDcmc2bLYnaY8FM9mJyTjuE+6ziJ9QxmO5uWRWMZqw6CiPHovixV
	 Mq/kTJ/uFlAp5suBEqNqKCzFrdfyRgLL1txSCc5l0DhyJunVH9MCfaixsrWmdacilWVBe
	 jLyZvUmle1QTyUtBpW6SRUgU8WLC031RfdFE9EfGKAfWHKKcIslQQNRFQvdG4mJ9qoRs4
	 kVAtrrLkkDMFNaM3ukM5ITZ/yN6Rp95SIkKSCOT3mDQ0m1H7H8XRDxemJMbVD3Am6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUqa+jx3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549F8606A31A;
	Sun, 27 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUqa+jx3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423921F000D9;
	Sun, 27 Dec 2026 17:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798391501;
	bh=JbpaeOn1zpGGHgEOphctOLQozHmi4baCugJazswdan0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PUqa+jx3TyPFoO6N3Ao1+l41P5NkaYMWf/+VlWZepfK77IKBXVsu90/AU3Le2rpaH
	 OStwcwPrsG9TZG8ZOBJwHTXN2HKqqeHs1SBL89oslTHX1WSx5D3vJKpDCUcewnCgP2
	 Cfyam/r8WOARso42B8qfdp/mRtrWnPwR7oRLjdpKBcffPZaJ3Tq35VTANthhV712Mi
	 Mhhy1aSfrGIVTPlshYt0hYVOYcBoR5bIpzVP1xzrFsppkBHnLu5ZlMrBmobaZz7DWz
	 m50suuiBgcQqvZA1GhlMvdJQ1J5UnqVP8TsqgT8RDWoPh0ux6G8Q8NNV1Zbrg6zOCL
	 63UrdtjrdnLOQ==
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
From: netdev-bot+sashiko@kernel.org
To: zhuzhuzhuzai@gmail.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Sun, 27 Dec 2026 17:11:40 +0000
Message-ID: <179839150078.179043.14658033507774865005@kernel.org>
In-Reply-To: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 2 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] smc_cdc_msg_validate() now drops conn->lnk's reference and
  connection count without checking that the connection still owns them.
- [Critical] The new smc_switch_link_and_count() call in
  smc_cdc_msg_validate() can run on a connection that is still being set…
- [High] net/smc: smc_cdc_msg_validate() switches conn->lnk to
  inactive/deleting link
- [Medium] The commit message says conn->lnk is overwritten "when a stale
  CDC sequence number is received".
- [Low] The commit fixes a link reference and connection count imbalance
  in smc_cdc_msg_validate() that it says leads to a use of a freed link.

--

net/smc: update link references in smc_cdc_msg_validate()

This commit replaces the direct conn->lnk assignment in
smc_cdc_msg_validate() with smc_switch_link_and_count() under send_lock, so
that the old link's reference and connection count are dropped and the new
link's are taken.

> smc_cdc_msg_validate() overwrites conn->lnk directly when a stale CDC
> sequence number is received.  This bypasses the per-link connection
> count and link reference held by the connection, so the link can be
> freed while conn->lnk still points to it and QP completion then
> dereferences the freed link.

[Severity: Medium]
Is "stale" the right description of the trigger here? The branch in
smc_cdc_msg_validate() looks like it handles the opposite case:

net/smc/smc_cdc.c:smc_cdc_msg_validate() {
	...
	diff = conn->local_rx_ctrl.seqno - recv_seq;
	if (diff < 0) { /* diff larger than 0x7fff */
		/* drop connection */
	...
}

This is taken when the received sequence number is ahead of
conn->local_rx_ctrl.seqno, which means CDC messages were lost. With an older
sequence number diff is positive and the function does nothing.

The sender side matches this reading, as smcr_cdc_msg_send_validation() puts
its last completed transmit, conn->tx_cdc_seq_fin, into the message.

The function is also only reached from smc_cdc_rx_handler() when
cdc->prod_flags.failover_validation is set. Old sequence numbers in ordinary
CDC messages are dropped there by smc_cdc_before() without changing
conn->lnk.

Could the commit message describe the lost message case and mention the
failover_validation condition?

> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
Should this have a Fixes: tag? The commit message describes a use of a freed
link, but does not say when the problem was introduced.

The best candidate appears to be:

Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link access and clear")

That commit added the link reference handling in smc_switch_link_and_count()
and the matching smcr_link_put(conn->lnk) in smc_conn_free(), but did not
convert the assignment in smc_cdc_msg_validate().

The separate conn_cnt imbalance looks older, from commit 07d51580ff65
("net/smc: Add connection counters for links").

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..bb389dad3c25e 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -319,7 +319,8 @@ static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
>  		conn->out_of_sync = 1;	/* prevent any further receives */
>  		spin_lock_bh(&conn->send_lock);
>  		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
> -		conn->lnk = link;
> +		if (conn->lnk != link)
> +			smc_switch_link_and_count(conn, link);

[Severity: High]
Can this move the connection onto a link that is already being taken
down?

smc_switch_conns() only picks a target that passes smc_link_active(),
holds it with smc_wr_tx_link_hold(), and skips sockets in SMC_INIT. Here
the target is whichever link the message arrived on, and none of that is
checked.

When a link is deleted, the server marks it inactive, moves its
connections away, and then waits for the peer before clearing it:

net/smc/smc_llc.c:smc_llc_process_srv_delete_link() {
	...
	if (smc_link_downing(&lnk_del->state)) {
		if (smc_switch_conns(lgr, lnk_del, false))
			smc_wr_tx_wait_no_pending_sends(lnk_del);
	}
	...
	qentry2 = smc_llc_wait(lgr, lnk, SMC_LLC_WAIT_TIME,
			       SMC_LLC_DELETE_LINK);
	...
	smcr_link_clear(lnk_del, true);
	...
}

The QP of lnk_del can still receive during that wait, so a peer can send
a failover_validation message on it and have conn->lnk switched back to
lnk_del. smcr_link_down() also has a window between smc_switch_conns()
and smcr_link_clear().

For an SMC_ACTIVE socket, the connection now takes a reference on
lnk_del. The abort work does not release it, because
smc_close_active_abort() moves the socket to SMC_CLOSED without calling
smc_conn_free(). The smcr_link_put() in smcr_link_clear() then cannot
drop the last reference, and __smcr_link_clear() is delayed until the
application closes the socket.

Until then the link slot cannot be reused, the WR buffers stay
allocated, and smcibdev->lnk_cnt stays raised, which blocks removal of
the IB device. This part is new with this change, as the old code only
stored the pointer.

For a socket still in SMC_INIT, can this also lead to a NULL pointer
dereference? smc_close_active_abort() does nothing in that state, and
smc_listen_work() goes on to send the accept message without checking
conn->killed or conn->out_of_sync:

net/smc/smc_clc.c:smcr_clc_prep_confirm_accept() {
	...
	hton24(clc->r0.qpn, link->roce_qp->qp_num);
	clc->r0.rmb_rkey =
		htonl(conn->rmb_desc->mr[link->link_idx]->rkey);
	...
}

smc_ib_destroy_queue_pair() sets roce_qp to NULL when the link is
cleared, and smcr_lgr_reg_rmbs() skips links that are not active, so the
mr[] entry for lnk_del can be NULL as well. The old assignment could
already cause this one, but the new code leaves it open.

Should the switch be skipped when the link is not active or the socket
is in SMC_INIT, while still setting out_of_sync and queueing abort_work?
A plain smc_link_active() check could still race with the link going
down right after it, so what would keep the link from being cleared
between the check and the switch?

[Severity: Critical]
Can this put the old link a second time if it races with smc_conn_free()?

smc_cdc_rx_handler() drops lgr->conns_lock before calling
smc_cdc_msg_validate(). The sock_hold() keeps the smc_sock alive, but it does
not protect the connection's link reference.

smc_conn_free() drops that same reference without taking conn->send_lock, and
it leaves conn->lnk set:

net/smc/smc_core.c:smc_conn_free() {
	...
	smc_lgr_unregister_conn(conn);
	...
lgr_put:
	if (!lgr->is_smcd)
		smcr_link_put(conn->lnk); /* link_hold in smc_conn_create() */
	...
}

With conn->lnk pointing to link A and the message arriving on link B, this
sequence looks possible:

CPU1 (RX tasklet)
smc_cdc_rx_handler()
    conn = smc_lgr_find_conn()
    sock_hold(&smc->sk)
    read_unlock_bh(&lgr->conns_lock)

CPU0 (close)
smc_conn_free()
    smc_lgr_unregister_conn()
        atomic_dec(&A->conn_cnt)
    smcr_link_put(A)

CPU1
smc_cdc_msg_validate()
    smc_switch_link_and_count(conn, B)
        atomic_dec(&A->conn_cnt)    <- second decrement
        smcr_link_put(A)            <- second put
        smcr_link_hold(B)           <- not released later

The extra put consumes a reference owned by another connection or by the link
itself. If the refcount of A then reaches zero early, smcr_link_put() calls
__smcr_link_clear() directly.

That frees the WR buffers and zeroes the link, without the QP error
transition, drain and destroy that smcr_link_clear() does first. Could the
device or other connections then use freed memory?

The reference on B also looks leaked, because later smc_conn_free() calls
return early on conn->freed.

The peer chooses the token, the failover_validation flag, the sequence number
and the link used for the message. Can a misbehaving peer hit this window by
sending such messages while the connection is closing?

The old code only stored a pointer here, so the second put is new with this
change.

Would it work to do the switch while still holding conns_lock from the
lookup, after checking that the connection is still registered?
smc_lgr_unregister_conn() needs that lock for writing before the final put, so
smc_conn_free() would then see the updated conn->lnk.

[Severity: Critical]
What happens if this runs on a connection that is still being set up?

A new connection has local_rx_ctrl.seqno == 0, so a failover_validation
message with a small positive sequence number gives diff < 0. If it arrives on
a link other than conn->lnk, the switch is done.

In smc_conn_create(), the connection becomes visible in lgr->conns_all before
its link reference is taken:

net/smc/smc_core.c:smc_conn_create() {
	...
	rc = smc_lgr_register_conn(conn, false);
	write_unlock_bh(&lgr->conns_lock);
	...
	if (!conn->lgr->is_smcd)
		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
	...
}

In that window, can smc_switch_link_and_count() put a reference on the old
link that this connection never took? The later smcr_link_hold() would then
add a second reference on the new link, with only one of them released.

On the client side, smc_connect_rdma() switches the link of an already
registered connection without taking send_lock:

net/smc/af_smc.c:smc_connect_rdma() {
	...
	smc_switch_link_and_count(&smc->conn, link);
	...
}

Can both callers read the same old conn->lnk and put it twice?

There may also be a NULL dereference on the server. If an SMC-R v2 attempt
fails and v1 is retried with the same smc_sock, smcr_lgr_conn_assign_link()
temporarily sets conn->lnk to NULL. Would a validation still in flight from
the first registration then dereference NULL in smc_switch_link_and_count()?

A conforming peer would not send this message during setup. However, the
tokens come from the incrementing nexttoken counter in
smc_lgr_register_conn(), so a misbehaving peer could predict them.

smc_switch_conns() already skips connections in this state:

net/smc/smc_core.c:smc_switch_conns() {
	...
	/* conn->lnk not yet set in SMC_INIT state */
	if (smc->sk.sk_state == SMC_INIT)
		continue;
	...
}

Should smc_cdc_msg_validate() have a similar check? Another option might be to
take the link reference before the connection is published, and to switch
links under send_lock in the setup path.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223170145.74857-1-zhuruofan.zrf%40alibaba-inc.com
