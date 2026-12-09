Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819017;
	b=abla4iZj9Bac2BdOf+oRrzM93sxRbnsIPQntDR99CCQ2IPjN2Et34xHx36NCVGd9nJtM
	 i7m5p/+JxPtKGYqJHB3DHaB5l1uRcVmgZdsXMkVTcYqRMCc5BUM3sm24cA2+ZSmvD3AKY
	 Qv/ITcN3xJWQxqxmktmu4a60vEysk36YqsOHH3rF0vZGsOaS34KM5uQC3dK2ITSH1PY0v
	 FHYtJ4ZxDzjjDBvWTf0+vQ+5gtUZFbGmFYSFqI4fHYTwi9ZD82OggA5u9ur4o/V8ZeZMZ
	 zqripjixhnk7Zd2LqCMJqStUvPav/AwJyneGfuYlFbXb9pZpYVGRIIazkxHIr6uZt9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819017;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wCIJR/L+KNlyg6PrdKhDSgdJ/8oj4bwDGAOFgCEfpwk=;
	b=XDxswkTjdF4KpZWEyJnhO6q4AoTnSwS1b26GCvx4dBblD/jz6qHECTA51/DPnEPE7aRT
	 f03mcnyWi1mxTfsoGbHyBHa54EqsILQzG51YAvbA+rO+zsA5RYrn7tj4xFuPrYpEN0dE8
	 tmt6anRQsXA41+gJcLjM2qdEJYDd8NwxAmKGQVyHFLZNA5cruNaiPsJaU1LempBMnyvQO
	 IuZm/7/hg1OROlpl9RePVBhLuecOXzFU9l7Gx6RlPdGb6P8ENPtn/q8+nIcE8x8zb61EK
	 Qr2knYk0ztepJxuteieE+5iBMqotBwec4Al6i7fTb3Wvyc5pCnpHLjk9LdRLoU8kAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vmvv/mqv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207CD606A686;
	Wed,  9 Dec 2026 12:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vmvv/mqv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876601F00A10;
	Wed,  9 Dec 2026 12:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819016;
	bh=wCIJR/L+KNlyg6PrdKhDSgdJ/8oj4bwDGAOFgCEfpwk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vmvv/mqvBWPU37HLNUpFoT9AvDLXRLzbrGNbmytC7Q9bjNjFjGdLS/OK8XqxXcLES
	 klmAaQZaqbUO5Fn5MFygNlU2/x/pem1vg2XeawE6Cv0pLcATnzCZFB0FbF3bg8jRaV
	 FIPQiH0lUxeQF8Z8s7V3bRS/H1W9CsocEjAFixzQ4F0jhkOC8YIZ2GweA3s3B3OL8u
	 lHpddk6XLdMrUR3SiGy1gHM30ydttQP99m3h3nEJ6D7ku3sWriUhcyc1gsHpL6VINE
	 zFjVms5Ia9soMJZLR/FQdiPF3hNcynT2MbR/MY15B3smIjsfxg8ufwcXjUW71Ud8We
	 w5FDueuQlLROg==
Subject: Re: [PATCH net v4 8/8] net/smc: switch the cursors of a connection in
 SMC_APPCLOSEWAIT1
From: netdev-bot+sashiko@kernel.org
To: hexlabsecurity@proton.me
Cc: alibuda@linux.alibaba.com, pabeni@redhat.com, davem@davemloft.net,
 dust.li@linux.alibaba.com, kuba@kernel.org, sidraya@linux.ibm.com,
 willemb@google.com, mjambigi@linux.ibm.com, edumazet@kernel.org,
 horms@kernel.org, ubraun@linux.ibm.com, netdev@vger.kernel.org,
 raspl@linux.ibm.com, guwen@linux.alibaba.com,
 guangguan.wang@linux.alibaba.com, tonylu@linux.alibaba.com,
 linux-rdma@vger.kernel.org, wenjia@linux.ibm.com, hidayath@linux.ibm.com,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:23:35 +0000
Message-ID: <179681901510.3148.16651955600453127755@kernel.org>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-8-90de285008a0@proton.me>
References: <20261206-b4-disp-7aa83bc6-v4-8-90de285008a0@proton.me>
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

- [High] The fix is incomplete.
- [High] Taking SMC_APPCLOSEWAIT1 off the fast-path list sends half-
  closed connections down the slow path of smc_switch_conns().
- [Low] Claimed race: smc_switch_cursor() runs after close() has
  cancelled tx_work but before SMC_CLOSED is set.

--

net/smc: switch the cursors of a connection in SMC_APPCLOSEWAIT1

This commit removes SMC_APPCLOSEWAIT1 from the list of closing states for
which smc_switch_conns() only moves the link reference. Connections in that
state now go through smc_switch_cursor(), like SMC_ACTIVE ones. That path
resends in-flight writes, sends a failover validation CDC and bumps
tx_switch_gen.

Closes: https://lore.kernel.org/all/sashiko-outbox-249474@kernel.org/

> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index a32f676b19f81..a4783d73bd375 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1165,11 +1165,13 @@ struct smc_link *smc_switch_conns(struct smc_link_group *lgr,
>  		/* conn->lnk not yet set in SMC_INIT state */
>  		if (smc->sk.sk_state == SMC_INIT)
>  			continue;
> +		/* not SMC_APPCLOSEWAIT1: data can still be sent there,
> +		 * see smc_tx_sendmsg() and smc_tx_sndbuf_nonempty()
> +		 */
>  		if (smc->sk.sk_state == SMC_CLOSED ||
>  		    smc->sk.sk_state == SMC_PEERCLOSEWAIT1 ||
>  		    smc->sk.sk_state == SMC_PEERCLOSEWAIT2 ||
>  		    smc->sk.sk_state == SMC_APPFINCLOSEWAIT ||

[Severity: High]

The new comment gives "data can still be sent there" as the reason for
taking the slow path. Doesn't that also hold for states still on this list?
That includes SMC_PEERCLOSEWAIT1, SMC_PEERCLOSEWAIT2, SMC_APPFINCLOSEWAIT,
SMC_APPCLOSEWAIT2 and SMC_PEERFINCLOSEWAIT.

smc_close_stream_wait() only waits for smc_tx_prepared_sends() to reach
zero. That compares tx_curs_sent with tx_curs_prep, so the writes are posted
but not necessarily completed. It also returns at once when timeout is 0
(PF_EXITING), and it stops early on linger expiry, a signal, sk_err or
conn->killed:

net/smc/smc_close.c:smc_close_stream_wait() {
	if (!timeout)
		return;

	if (!smc_tx_prepared_sends(&smc->conn))
		return;
    ...
}

smc_close_active() and smc_close_shutdown_write() then post the close CDC
on the same link. The socket moves to SMC_PEERCLOSEWAIT1, SMC_APPCLOSEWAIT2
or SMC_PEERFINCLOSEWAIT:

net/smc/smc_close.c:smc_close_active() {
    ...
			rc = smc_close_final(conn);
			sk->sk_state = SMC_PEERCLOSEWAIT1;
    ...
}

smc_tx_sndbuf_nonempty() does not check sk_state. smc_cdc_msg_recv_action()
calls smc_tx_pending() whenever the peer advances its consumer cursor. So
queued data keeps going out in these states too.

Suppose the link fails while such writes or the close CDC are posted but
not completed. The fast path leaves tx_curs_sent and local_tx_ctrl.prod as
they are. smc_cdc_tx_handler() never credits the flushed completions, and
nothing rewinds tx_curs_sent. The next CDC on to_lnk would then carry a
producer cursor that covers bytes whose RDMA writes were flushed on
from_lnk.

Could the peer then deliver stale RMB contents as stream data? Or could it
never see the lost close indication, so the connection hangs?

The u16 wrap sndbuf_space overflow does seem limited to SMC_ACTIVE and
SMC_APPCLOSEWAIT1, since SEND_SHUTDOWN blocks new sendmsg() in the other
states. smc_switch_cursor() skips the validation message only for SMC_INIT
and SMC_CLOSED.

Should these states take the slow path too? If not, could the commit
message explain why they are safe to leave on the fast path?

> -		    smc->sk.sk_state == SMC_APPCLOSEWAIT1 ||

[Severity: High]

With this line removed, SMC_APPCLOSEWAIT1 connections take the slow path
of smc_switch_conns(). That path drops conns_lock and can sleep in
smc_cdc_get_free_slot():

net/smc/smc_core.c:smc_switch_conns() {
    ...
		sock_hold(&smc->sk);
		read_unlock_bh(&lgr->conns_lock);
		/* pre-fetch buffer outside of send_lock, might sleep */
		rc = smc_cdc_get_free_slot(conn, to_lnk, &wr_buf, NULL, &pend);
		if (!rc) {
			...
			smc_switch_link_and_count(conn, to_lnk);
			rc = smc_switch_cursor(smc, pend, wr_buf);
    ...
}

After the sleep, nothing checks conn->freed or whether the connection is
still registered.

In SMC_APPCLOSEWAIT1, when the peer has already closed, the application's
close() frees the connection right away. smc_close_active() sets
SMC_CLOSED, then __smc_release() calls smc_conn_free().

The commit message says "While the link group is listed, a close() that
meanwhile frees the connection waits in smcr_buf_unuse()". What happens
when the link group is not listed? smc_conn_free() then skips
smc_buf_unuse() entirely:

net/smc/smc_core.c:smc_conn_free() {
    ...
	if (!list_empty(&lgr->list))
		smc_buf_unuse(conn, lgr); /* allow buffer reuse */
	smc_lgr_unregister_conn(conn);
    ...
		smcr_link_put(conn->lnk); /* link_hold in smc_conn_create() */
    ...
}

Inside smcr_buf_unuse(), smc_llc_flow_initiate() also returns -ENODEV if
the lgr is delisted during its wait, so the wait is skipped there too.

A remote peer can delist the lgr while the switch runs.
smc_llc_process_cli_delete_link() handles SMC_LLC_FLAG_DEL_LINK_ALL by
calling smc_lgr_terminate_sched(), without taking llc_conf_mutex. At the
same time, smc_link_down_work() can hold llc_conf_mutex for the switch
without being inside an LLC flow.

If the switch then gets a slot on to_lnk before lgr->terminating is set,
smc_switch_link_and_count() runs on a freed connection:

net/smc/smc_core.c:smc_switch_link_and_count() {
	atomic_dec(&conn->lnk->conn_cnt);
	/* link_hold in smc_conn_create() */
	smcr_link_put(conn->lnk);
	conn->lnk = to_lnk;
	atomic_inc(&conn->lnk->conn_cnt);
	/* link_put in smc_conn_free() */
	smcr_link_hold(conn->lnk);
}

Does this put from_lnk a second time? That could underflow the refcount or
trigger an early __smcr_link_clear().

The hold on to_lnk would never be dropped either, because a later
smc_conn_free() returns early on conn->freed. Could that keep
smcibdev->lnk_cnt from reaching zero? smc_smcr_terminate_all() would then
block forever in wait_event(smcibdev->lnks_deleted, ...) on RDMA device
removal.

There is also an edge case in the listed case. smc_buf_unuse() releases the
sndbuf before it waits for the RMB. For an is_vm sndbuf with is_reg_err
set, smcr_buf_unuse() calls smc_buf_free() and leaves conn->sndbuf_desc
dangling. Can smc_switch_cursor() then read conn->sndbuf_desc->len from the
freed descriptor?

The same window existed for SMC_ACTIVE through peer-driven frees. The
difference is that in SMC_APPCLOSEWAIT1 a single local close() frees the
connection at once.

>  		    smc->sk.sk_state == SMC_APPCLOSEWAIT2 ||
>  		    smc->sk.sk_state == SMC_PEERFINCLOSEWAIT ||
>  		    smc->sk.sk_state == SMC_PEERABORTWAIT ||

[Severity: Low]

One more question about the new slow path for SMC_APPCLOSEWAIT1.
smc_close_active() cancels tx_work once before it sets SMC_CLOSED. Can
smc_switch_cursor() then queue tx_work again and post a validation CDC
after that cancel?

net/smc/smc_core.c:smc_switch_cursor() {
    ...
	if (smc->sk.sk_state != SMC_INIT &&
	    smc->sk.sk_state != SMC_CLOSED) {
		rc = smcr_cdc_msg_send_validation(conn, pend, wr_buf);
		if (!rc) {
			sock_hold(&smc->sk);
			if (!queue_delayed_work(conn->lgr->tx_wq, &conn->tx_work, 0))
    ...
}

This looks covered. smc_tx_pending() returns early on conn->freed, which is
set under the socket lock.

__smc_release() also takes and releases sk_lock.slock between setting
SMC_CLOSED and calling smc_conn_free(). That orders it against the switch's
bh_lock_sock() section, so smc_cdc_wait_pend_tx_wr() would cover any
validation CDC.

The remaining window is in smc_close_passive_work(). It moves
SMC_PEERFINCLOSEWAIT to SMC_CLOSED and calls smc_conn_free() without taking
the slock in between. Hitting it would need the switch CPU to stall between
reading sk_state and the atomic_inc() in smcr_cdc_msg_send_validation().

Is that window a concern here? The same window already existed for
SMC_ACTIVE.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-b4-disp-7aa83bc6-v4-0-90de285008a0%40proton.me
