Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398042;
	b=ky9eAkNBQKKYWvolEr7eUu0hJ2xvdF/ialBATFrUGWYRTqdUkxae71m8ouerE2K394L3
	 rrdWbkBsM571NzK/o2Pr1qh2I3MIqZT8jaRFausbUZaxkAOJfVdFBIv6BQ0c9LgArrW62
	 80+TUrSx4VGqofBHOebVJVqhDW8UvUm6phXOj08s3pMxjpBjNcutBFXYFQfyTGtVXhXLp
	 wdpoRStCuHTLCq3pMhUL8U8ICOGIUqTxZhTdsscJ3xc4z0H8uJcwk6XvYGFgBQF2B3fbG
	 tYdUSWK4HUHx76W110uPybLorrr+iva6dDx1APIk8mDllzOM8bp7+DWKAKvhYgiV15g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398042;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Pe4sa8zdIXGECc2OY4i0plU2onosw2jNNn461Ax4cNo=;
	b=GNN4MoxlNdWxj9jj2jOLFZNc5VhiN/WG36vIiugFxXxds0uGS6JwEUIOIlq0coH8bhBM
	 3+svtwFnafQ3HAKGKfvs7721tikHQ3nCoHBXJDhkT0mNssv1qX6LvUFDOanM2QHKi11V2
	 0IexG+hV+DAl/4twFptZqzWunLmsuLqL7/PGo3aANhJYekpkpS5BWJi6PtvoNzdXJ4zv/
	 i4FeboWTjnS+jOh/pvH7Xf0YgeR8ubsUByGkB5RMzIFBSRwRE8OjjnW0W07ALzOWqkPgG
	 qGm9hnBinRhdeUUU1h4Z5/rc/t64svFZ7EiVtfevdCervhXQwcJxLYjxXUZ4yXJBuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AL+K/VHV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7F3606A31A;
	Sun, 27 Dec 2026 19:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL+K/VHV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856BB1F000D9;
	Sun, 27 Dec 2026 19:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398041;
	bh=Pe4sa8zdIXGECc2OY4i0plU2onosw2jNNn461Ax4cNo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AL+K/VHV2GwBfFqRG5OtO+0bk8BB4ZUyI1g4NLJb4H2nCtpvMc0qIRJ0HeWbFRCds
	 q8XEqo49JEHn5V+JwHX4Q7vmXUv/3Biw6N0CQNqixFytc/gf0nLRu0iDDUbQ8TgK08
	 WzSLxkORuclRsR7WdttDyhyxYq//AMC3Ooj4T+pAdmf1SfMrCnvYLxiEbefOg9GmT7
	 pXuTQNrCFRRj5orfqURmdmyrHTXcwXPGKmpceXS5DCEWkt9YEfN/gApE48YKKkK4TE
	 2WsijusIgr1Egrw/cDi1N6LqpcFvkah/wRcKBcAH9u5B07birZ4Sq7ol6ASc3dvcdP
	 n4Uf2JMId2APg==
Subject:
 Re: [PATCH net v2] net/smc: reject CDC messages after connection teardown
From: netdev-bot+sashiko@kernel.org
To: bestswngs@gmail.com
Cc: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu,
 stable@vger.kernel.org
Date: Sun, 27 Dec 2026 19:00:40 +0000
Message-ID: <179839804009.179043.7168407159101491373@kernel.org>
In-Reply-To: <20261223190050.2063989-2-bestswngs@gmail.com>
References: <20261223190050.2063989-2-bestswngs@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (4) · High: 1 (2) · Medium: 0 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: smc_cdc_msg_recv_action() can still
  dereference conn->rmb_desc after smc_buf_unuse() has returned or freed…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but a remote
  peer can trigger a NULL pointer dereference of conn->rmb_desc in…
- [Critical] This problem wasn't introduced by this patch, but
  smc_buf_unuse() can run twice on the same buffer descriptors.
- [Critical] This problem wasn't introduced by this patch, but
  smc_cdc_msg_validate() moves a connection to another link without…
- [Critical] This problem wasn't introduced by this patch, but producer
  cursor values from the remote peer are never checked against the RMB…
- [High] This problem wasn't introduced by this patch, but the failover
  validation branch of the CDC receive path still ignores connection…
- [High] This problem wasn't introduced by this patch, but
  smc_conn_free() can deadlock against conn->abort_work.
- [Low] This problem wasn't introduced by this patch, but the comment on
  struct smc_connection::freed (net/smc/smc.h:282) says 'normal…

--

net/smc: reject CDC messages after connection teardown

This commit updates conn->freed under sk_lock.slock in smc_conn_free() and
smc_conn_create(), and makes smc_cdc_msg_recv() skip
smc_cdc_msg_recv_action() when conn->freed is set. The goal is to stop the
CDC receive path from dereferencing conn->rmb_desc after smc_buf_unuse() has
returned or freed the buffer.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..499a2473b79b4 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
>  {
>  	sock_hold(&smc->sk);
>  	bh_lock_sock(&smc->sk);
> -	smc_cdc_msg_recv_action(smc, cdc);
> +	if (!smc->conn.freed)
> +		smc_cdc_msg_recv_action(smc, cdc);

[Severity: Critical]
This is a pre-existing issue, but can smc_cdc_msg_recv_action() dereference a
NULL conn->rmb_desc here while a connection is still being set up?

When smc_conn_create() in net/smc/smc_core.c reuses a live link group, it
makes the connection visible to smc_lgr_find_conn() before any buffer exists:

	conn->lgr = lgr;
	rc = smc_lgr_register_conn(conn, false);

conn->rmb_desc stays NULL until __smc_buf_create() assigns it, after the send
buffer and the RMB have been allocated and mapped, which can sleep.

conn->freed is 0 during that window, so the new check does not cover it. A CDC
message carrying the new token would then reach this in
smc_cdc_msg_recv_action():

	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
				  &conn->local_rx_ctrl.prod);

The link group's queue pairs are already active at that point, and tokens come
from the incrementing nexttoken counter, so a peer could predict one.

Would testing conn->rmb_desc next to conn->freed under slock, with the
assignment in __smc_buf_create() published safely, close this?

[Severity: High]
This isn't a bug introduced by this patch, but should failover validation
messages also be rejected once conn->freed is set?

smc_cdc_rx_handler() in net/smc/smc_cdc.c branches off before reaching
smc_cdc_msg_recv(), after dropping lgr->conns_lock and without taking slock:

	if (cdc->prod_flags.failover_validation) {
		smc_cdc_msg_validate(smc, cdc, link);
		goto out;
	}

If the peer's seqno is ahead of local_rx_ctrl.seqno, smc_cdc_msg_validate()
then does:

	conn->lnk = link;
	...
	if (!queue_work(smc_close_wq, &conn->abort_work))

Can this happen while smc_conn_free() is running?

CPU0                                CPU1
smc_cdc_rx_handler()
  finds conn, drops conns_lock
                                    smc_conn_free()
                                      conn->freed = 1
                                      cancel_work_sync(&conn->abort_work)
smc_cdc_msg_validate()
  conn->lnk = link
  queue_work(abort_work)
                                      smcr_link_put(conn->lnk)

If the message arrived on a different link, smcr_link_put() would drop a
reference on a link this connection never held, and the original link's
reference would leak.

In the server V2 to V1 handshake retry, smc_conn_create() also runs
INIT_WORK() on abort_work without checking that it is idle. If the work runs
after conn->freed is back to 0, could smc_conn_kill() abort the new
connection?

[Severity: Critical]
This is a pre-existing issue, but does smc_cdc_msg_validate() in
net/smc/smc_cdc.c unbalance the smcr_link refcount even without a race against
teardown?

On a failover_validation message with an unexpected seqno, it assigns the
receiving link directly:

	conn->lnk = link;

smc_switch_link_and_count() in net/smc/smc_core.c moves the reference and
conn_cnt along with the pointer:

	atomic_dec(&conn->lnk->conn_cnt);
	smcr_link_put(conn->lnk);
	conn->lnk = to_lnk;
	atomic_inc(&conn->lnk->conn_cnt);
	smcr_link_hold(conn->lnk);

Suppose the connection holds a reference on link A, and the peer sends the
message on link B, which has no connections and a refcnt of 1. Later,
smc_conn_free() calls smcr_link_put(conn->lnk) on B:

smc_conn_free()
  smcr_link_put(B)
    __smcr_link_clear(B)
      smc_wr_free_link_mem(B)

smcr_link_clear() has not run for B, so its queue pair is still live. Can the
RNIC then write received messages into the freed wr_rx_bufs?

The reference on A is also never dropped, so its lnk_cnt is not decremented.
Could device removal then wait forever on lnks_deleted?

[Severity: Critical]
This isn't a bug introduced by this patch, but are the producer cursor values
handled in smc_cdc_msg_recv_action() ever checked against the RMB size?

smc_cdc_cursor_to_host() in net/smc/smc_cdc.h takes the count from the wire
and rejects only backward movement:

	temp.count = ntohl(net.count);

If the peer sends a prod.count larger than rmb_desc->len with urg_data_present
set, smc_cdc_handle_urg_data_arrival() in net/smc/smc_cdc.c reads past the RMB
in softirq context:

	conn->urg_rx_byte = *(base + conn->urg_curs.count - 1);

smc_cdc_msg_recv_action() also adds the unchecked difference to bytes_to_rcv:

	atomic_add(diff_prod, &conn->bytes_to_rcv);

smc_rx_recvmsg() in net/smc/smc_rx.c then sizes its second chunk from that
value, with no RMB limit:

	chunk_len = copylen - chunk_len; /* remainder */

With a user buffer larger than the RMB, can memcpy_to_msg() copy kernel memory
from beyond the RMB to user space?

Could the cursor count be validated against the RMB length before it is
stored?

>  	bh_unlock_sock(&smc->sk);
>  	sock_put(&smc->sk); /* no free sk in softirq-context */
>  }
> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 747d13adcb7b5..b204c5e1ff705 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1285,7 +1285,9 @@ void smc_conn_free(struct smc_connection *conn)
>  		 */
>  		return;
>  
> +	spin_lock_bh(&smc->sk.sk_lock.slock);
>  	conn->freed = 1;

[Severity: Low]
This is a pre-existing issue, but the comment on this field in struct
smc_connection in net/smc/smc.h doesn't match how it is used:

	u8			freed;		/* normal termination */

smc_conn_free() sets conn->freed for every connection entering teardown,
including abnormal termination through smc_close_active_abort() in
net/smc/smc_close.c. The new check in smc_cdc_msg_recv() relies on that
broader meaning.

Could the comment be updated to match?

> +	spin_unlock_bh(&smc->sk.sk_lock.slock);
>  	if (!smc_conn_lgr_valid(conn))
>  		/* Connection has already unregistered from
>  		 * link group.

[Severity: High]
This isn't a bug introduced by this patch, but can smc_conn_free() deadlock
against conn->abort_work a little further down?

	if (current_work() != &conn->abort_work &&
	    cancel_work_sync(&conn->abort_work))
		sock_put(&smc->sk);

smc_release() in net/smc/af_smc.c and smc_close_passive_work() in
net/smc/smc_close.c both reach this with lock_sock() held, while
smc_conn_abort_work() in net/smc/smc_core.c needs the same lock:

closing task                        smc_close_wq worker
smc_release()
  lock_sock(sk)
                                    smc_conn_abort_work()
                                      lock_sock(&smc->sk)    <- waits
  __smc_release()
    smc_conn_free()
      cancel_work_sync(abort_work)   <- waits

The connection can still be looked up at this point, so a failover_validation
message with an unexpected seqno can queue abort_work during the close.

smc_close_cancel_work() calls release_sock() before cancelling close_work and
tx_work. Is something similar needed for abort_work?

> @@ -2092,7 +2094,9 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
>  	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
>  	if (!conn->lgr->is_smcd)
>  		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
> +	spin_lock_bh(&smc->sk.sk_lock.slock);
>  	conn->freed = 0;
> +	spin_unlock_bh(&smc->sk.sk_lock.slock);

[Severity: High]
Can smc_cdc_msg_recv_action() still use a stale conn->rmb_desc once
conn->freed is cleared here?

smc_buf_unuse() in net/smc/smc_core.c never clears conn->rmb_desc, and the
pointer is only replaced later in __smc_buf_create(). On the server side, a
failed V2 attempt followed by a V1 retry uses the same smc_sock:

smc_find_rdma_v2_device_serv()
  smc_listen_rdma_init()             sets conn->rmb_desc
  smc_listen_rdma_reg()              fails
  smc_conn_abort()
    smc_conn_free()                  freed = 1
      smc_buf_unuse()                frees or returns rmb_desc

smc_find_rdma_v1_device_serv()
  smc_listen_rdma_init()
    smc_conn_create()                registers conn, freed = 0
                                     <- rmb_desc is still the old one
    smc_buf_create()                 installs the new rmb_desc

If smc_conn_create() joins an existing link group, a CDC message carrying the
new token in that window passes the check in smc_cdc_msg_recv() and reads
conn->rmb_desc->len from the old descriptor. If is_reg_err was set,
smcr_buf_unuse() has already freed that descriptor.

The peer has not been sent the new token yet, but tokens come from the
incrementing nexttoken counter, so they are predictable.

Could a handler that looked up the connection before smc_conn_free() also pass
the check after the re-create? The lgr and token are not rechecked under
slock.

Would it work to clear conn->rmb_desc under slock on free and check it in the
receive path, or to clear conn->freed only after the new buffers are
installed? The lgr and token would also need to be revalidated under slock.

[Severity: Critical]
This is a pre-existing issue, but can smc_buf_unuse() run twice on the same
descriptors after conn->freed is reset here?

After the aborted V2 attempt, conn->sndbuf_desc and conn->rmb_desc still point
to the released descriptors. If the V1 retry then fails to create its send
buffer, smc_buf_create() in net/smc/smc_core.c returns with both stale
pointers in place:

	rc = __smc_buf_create(smc, is_smcd, false);
	if (rc)
		return rc;

If only the RMB creation fails, sndbuf_desc is set to NULL but rmb_desc stays
stale.

smc_listen_rdma_init() in net/smc/af_smc.c then aborts again:

	if (smc_buf_create(new_smc, false)) {
		smc_conn_abort(new_smc, ini->first_contact_local);

conn->freed is 0 and the new token is valid, so smc_conn_free() calls
smc_buf_unuse() on the old descriptors with the new link group.

If the RMB descriptor was freed because of is_reg_err, is this a
use-after-free and possibly a double free in smcr_buf_unuse()?

If it was only returned to the pool and another connection has claimed it,
would memzero_explicit() wipe that connection's buffer, and
WRITE_ONCE(buf_desc->used, 0) let a third connection share it?

Setting both pointers to NULL when the buffers are released in smc_buf_unuse()
would avoid this.

>  	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
>  	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
>  	conn->urg_state = SMC_URG_READ;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223190050.2063989-2-bestswngs%40gmail.com
