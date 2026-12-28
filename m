Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442436;
	b=s+ALIH5hZ5IzSHhosZvl+vIdfnCviYBSIySEt1NuDq140ah5RaOKT6G8wf9OnDHMpGBS
	 +yP2aE6RIv+XA+uAMXHMtF4oXZ/pUqKDIiLw2XtMs9lR/DfbjjjmFR9nrPaBdWXQAMW+w
	 b8sVPV/1yWNHGIWwO4PBOr87xtMNMm6+/6y3ozkOtQCu47uIOe8uNdces/JT9gVab4OTg
	 5apKpuLWIu+TJfqs35Mpv+Go6lgQcyKMnZVKzkhVSgyzcovUcOph5OYxW1rIZ2LGBuisT
	 +uiumyQJd4QVxRcOtQXveXDKBDdgdx099wSelMbeuBpZrJRrOnTriD0utujhJKinfvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442436;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DyTyKg28LD7gBOsVyRpduehPvQ6ZowCRGKlaUK0smnE=;
	b=oRWFge5/BvKR2qt0ZfSi//Rsehv6g3iIi6THwSTIEeJZyN0Wz1aApGlTUGmszQ8Vg8Nx
	 fKoyfb9bv4AO5nvH2es7cIWGxocGKjqT2oH1DnM4oEru9pvk3+jhIf1hx+jkTsyzTT06j
	 GzD75M+06MR4u10FHpQcvnbMUfkmDW3jyqn6QwRvTD7Z1B/IA18kJfXbFy/gcqjo/uLaD
	 9q/CdRy73KXeuH2uNubZR4QKIU2xx2Yk7W54JFwBrkGGQFyTNcKRb93GsV6upObmgyExy
	 YCCr/+EkQMQf5pii5MVSB/iEo30rNgLJKwsS+chveKXRTYiiP8IOmHlLWyv3pCq55jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7h6A8Qa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6593606A693;
	Mon, 28 Dec 2026 07:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7h6A8Qa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CE3D1F000DA;
	Mon, 28 Dec 2026 07:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442436;
	bh=DyTyKg28LD7gBOsVyRpduehPvQ6ZowCRGKlaUK0smnE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C7h6A8Qa13FagP2A175DwVkLpUGAkFqi3uPccLylyUH1vxKnwXANHJHNKRIzzzROX
	 MGFgTt3EOMpYEnVUDJY9Kr+3BaJ9BWzeAdVf04zjYQApi5n/RKJyfWecsZ7PUY72Qk
	 6BiJW8h96lUZ9YfA0sunsclHe18a2oYHGA17vP+cmh+odWFnZHsXsJhJXUiEC9fIAC
	 c8WvexzSNvL7w14fo49/i3rN1YnKMchK+3SAcVxP/bKQmoj1TH8FLKYErbdb13H7bL
	 FmL1tbflygZMf/t6kEvV2Azq0YGlD9lY94PFWRh54ClTNYUyWu4P21MZya9xJjrS0u
	 n/TmBhoNPwbNQ==
Subject: Re: [PATCH net 2/4] net/smc: validate the peer producer cursor and
 receive length
From: netdev-bot+sashiko@kernel.org
To: mjambigi@linux.ibm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 07:20:35 +0000
Message-ID: <179844243509.179043.2788880776121492143@kernel.org>
In-Reply-To: <20261224070622.31858-8-mjambigi@linux.ibm.com>
References: <20261224070622.31858-8-mjambigi@linux.ibm.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 (2) · High: 3 (3) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new producer-window check in smc_cdc_msg_recv_action()
  passes the live `&conn->local_tx_ctrl.cons` directly to…
- [High] The new out_abort path queues conn->abort_work for an invalid
  SMC-R producer cursor, but smc_conn_free() can deadlock against that…
- [High] net/smc: smc_conn_kill() leaks buffer slots and empty link
  groups on abort
- [Medium] The commit message says the patch will "Ignore an SMC-R
  producer rewind within one RMB, but reject other backward or out-of-…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  smc_cdc_msg_recv_action() dereferences conn->rmb_desc->len without…
- [Critical] This problem wasn't introduced by this patch, but bounding
  bytes_to_rcv does not stop recv() from reading past the RMB.
- [High] The accounting error wasn't introduced by this patch, but the
  new consumer/producer check turns it into a connection abort.
- [High] This problem wasn't introduced by this patch, but the abort
  teardown that the new cursor rejection uses can leak the socket…
- [High] This problem wasn't introduced by this patch, but DMA syncing is
  disabled for reused SMC-R buffers.
- [Medium] This problem wasn't introduced by this patch, but
  smc_cdc_handle_urg_data_arrival() reads the urgent byte from the RMB…

--

net/smc: validate the peer producer cursor and receive length

This commit validates the peer producer cursor in smc_cdc_msg_recv_action()
before it is committed to local_rx_ctrl.prod, and aborts the connection when
the cursor is not acceptable. SMC-R rewinds within one RMB are ignored
instead, and bytes_to_rcv is bounded by the RMB length.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 69900ea455e6c..71a9555b040e9 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -347,14 +347,31 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,

[ ... ]

>  	rx_ctrl = conn->local_rx_ctrl;
>  	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
>  	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
>  	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);
>  
> +	/* The producer cursor indexes our RMB.  On SMC-R a peer may
> +	 * rewind its producer cursor to the confirmed cursor when it
> +	 * switches links. Such a rewind is not new data: keep the current
> +	 * cursor and wait for the retransmission to catch up.
> +	 */
> +	if (!smc_curs_valid_advance(conn->rmb_desc->len, &prod_old,
> +				    &rx_ctrl.prod)) {

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but can
conn->rmb_desc be NULL here in smc_cdc_msg_recv_action() in
net/smc/smc_cdc.c?

On SMC-R, smc_conn_create() makes the connection findable before
smc_buf_create() assigns the RMB:

smc_listen_rdma_init()
    smc_conn_create()
        smc_lgr_register_conn()
            conn->alert_token_local = atomic_inc_return(&nexttoken);
            <connection is now in lgr->conns_all>
    smc_buf_create()
        __smc_buf_create()
            conn->rmb_desc = buf_desc;

smc_cdc_rx_handler() only checks this after the token lookup:

	if (!conn || conn->out_of_sync) {

The tokens are sequential. If a peer on an existing link group sends a CDC
for a predicted token inside that window, would conn->rmb_desc->len be a
NULL pointer dereference in softirq context?

The new checks move the dereference earlier in the function without adding a
guard. Could CDCs be dropped while rmb_desc is NULL?

> +		if (conn->lgr->is_smcd ||
> +		    !smc_curs_valid_advance(conn->rmb_desc->len,
> +					    &rx_ctrl.prod, &prod_old))
> +			goto out_abort;

[Severity: High]
Does aborting the connection from here leak its buffers, and possibly the
whole link group?

The leak itself is in existing code in net/smc/smc_core.c, but this patch
lets a peer trigger it with a single invalid producer cursor. On SMC-D,
abort_work was not reachable at all before this series.

The path from out_abort is:

smc_cdc_protocol_violation()
    queue_work(smc_close_wq, &conn->abort_work)

smc_conn_abort_work()
    smc_conn_kill()
        smc_lgr_unregister_conn()
            <conns_num is decremented, alert_token_local is set to 0>
        smc_close_active_abort()

smc_conn_kill() calls neither smc_buf_unuse() nor
smc_lgr_schedule_free_work(). That is fine for __smc_lgr_terminate(),
which tears down the whole link group afterwards, but nothing does that
when only one connection is aborted.

When smc_conn_free() runs later, smc_conn_lgr_valid() is false because
alert_token_local has already been cleared, so it takes this exit:

	if (!smc_conn_lgr_valid(conn))
		/* Connection has already unregistered from
		 * link group.
		 */
		goto lgr_put;

This skips both smc_buf_unuse() and smc_lgr_schedule_free_work().

Doesn't that leave the RMB and sndbuf slots marked used = 1 for as long
as the link group exists, with the SMC-R rkey cleanup in smcr_buf_unuse()
never done? The exception seems to be the SMC-D nocopy sndbuf_desc, which
smc_conn_kill() detaches.

If this was the last connection in the group, free_work is never
scheduled either. The smc_link_group then stays around with its links or
ISM device references and all of its buffers. A remote peer could repeat
this to exhaust memory and RMBs.

Where would you prefer to fix this? Could the abort_work path release the
buffers and schedule free_work once conns_num drops to zero, or should
smc_conn_free() stop using alert_token_local to decide whether that
cleanup is still needed? Either way, the __smc_lgr_terminate() caller of
smc_conn_kill() must not end up releasing the buffers twice.

[Severity: High]
Can this new goto out_abort in smc_cdc_msg_recv_action() deadlock against a
concurrent close on SMC-R?

out_abort calls smc_cdc_protocol_violation(), which queues conn->abort_work.
smc_conn_free() in net/smc/smc_core.c cancels that work synchronously, and
callers such as __smc_release() and smc_close_passive_work() hold the socket
lock at that point:

closing task                            smc_close_wq worker
smc_release()
  lock_sock(sk)
  __smc_release()
                                        smc_conn_abort_work()
                                          lock_sock(&smc->sk)
                                          <blocks>
    smc_conn_free()
      cancel_work_sync(&conn->abort_work)
      <waits for the worker>

The connection stays in lgr->conns_all until smc_lgr_unregister_conn() runs
later in smc_conn_free(), so smc_cdc_rx_handler() can still find it.
smc_cdc_msg_recv() only takes bh_lock_sock(), so a CDC with a bad producer
cursor can queue the work while the closing task owns the socket.

The cancel under the lock was there before, but this patch makes abort_work
reachable from any ordinary CDC with an invalid producer cursor.

Could the socket lock be dropped around the cancel, as
smc_close_cancel_work() does for close_work and tx_work, or could the
synchronous cancel be avoided?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the abort teardown used by this new rejection path leak the smc_sock
reference reserved for passive closing?

smc_close_active_abort() in net/smc/smc_close.c does this for SMC_ACTIVE,
SMC_APPCLOSEWAIT1 and SMC_APPCLOSEWAIT2:

		sk->sk_state = SMC_PEERABORTWAIT;
		smc_close_cancel_work(smc);
		if (sk->sk_state != SMC_PEERABORTWAIT)
			break;
		sk->sk_state = SMC_CLOSED;
		sock_put(sk); /* (postponed) passive closing */

smc_close_cancel_work() temporarily drops the socket lock. If smc_release()
takes the lock in that window, smc_close_active() makes this transition
without a sock_put():

	case SMC_PEERABORTWAIT:
		sk->sk_state = SMC_CLOSED;
		break;

smc_close_active_abort() then sees the changed state and breaks out before
its own sock_put(). Is there any other path that drops the reference taken in
smc_connect() with this line?

	sock_hold(&smc->sk); /* sock put in passive closing */

The SMC_PEERCLOSEWAIT1, SMC_PEERCLOSEWAIT2 and SMC_PEERFINCLOSEWAIT branch
looks like it leaks the same reference when close_work makes the transition
through smc_close_passive_abort_received().

> +		smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
> +	}

[Severity: Medium]
Does this check see the raw SMC-R producer cursor? The commit message says:

    Ignore an SMC-R producer rewind within one RMB, but reject other
    backward or out-of-range producer cursors

smc_cdc_msg_recv_action() preloads rx_ctrl.prod with prod_old, and SMC-R then
decodes through smcr_cdc_msg_to_host()->smc_cdc_cursor_to_host() in
net/smc/smc_cdc.h, which still filters backward values:

	if ((old.wrap > temp.wrap) && temp.wrap)
		return;
	if ((old.wrap == temp.wrap) &&
	    (old.count > temp.count))
		return;

In those cases rx_ctrl.prod stays equal to prod_old, so the new check
compares prod_old with itself and passes.

For example, with prod_old.wrap = 5, a peer cursor of wrap = 2 and
count = 0xffffffff is ignored rather than rejected. The seqno, the flags and
the consumer cursor from the same CDC are then processed as usual. The same
violation with wrap = 0 is stored by the helper and aborts the connection.

The new rewind branch therefore appears to run only when the peer's wrap is 0
or across the 0xffff to 0 rollover, which is narrower than the comment
suggests.

Should the raw decoded SMC-R cursor be validated here, or should the commit
message and the code comment be corrected?

> +	if (!smc_curs_valid_advance(conn->rmb_desc->len,
> +				    &conn->local_tx_ctrl.cons, &rx_ctrl.prod))
> +		goto out_abort;

[Severity: High]
Can this check in smc_cdc_msg_recv_action() read a torn consumer cursor and
abort a healthy connection?

It passes the live &conn->local_tx_ctrl.cons, and smc_curs_valid_advance() in
net/smc/smc_cdc.h reads old->wrap and old->count with separate plain loads.

smc_rx_update_consumer() in net/smc/smc_rx.c can update the same cursor at
the same time from recvmsg() or from a splice release:

	smc_curs_copy(&conn->local_tx_ctrl.cons, &cons, conn);

That writer owns the socket through lock_sock(), while smc_cdc_msg_recv()
only takes bh_lock_sock() and does not check for a user owner, so the two can
run in parallel.

For an RMB of size S, suppose cons moves from (W, S-10) to (W+1, 5) while a
valid CDC carries prod = (W+1, 100). Both the old and the new cons value pass
the check, but the mixed values do not:

    (W, 5):       wrap_delta is 1, and 100 <= 5 is false
    (W+1, S-10):  wrap_delta is 0, and S-10 <= 100 is false

Would it be better to take a snapshot with smc_curs_copy() into a local union
smc_host_cursor first, as this function already does for prod_old, cons_old
and tx_prod_max?

[Severity: High]
This accounting issue is pre-existing and was not introduced by this patch,
but can the new check now turn it into a connection abort?

When splice() reads data that wraps the RMB, smc_rx_recvmsg() in
net/smc/smc_rx.c calls smc_rx_splice() twice. If the first chunk of n bytes
enters the pipe and the second call fails, for example with -EAGAIN because
the pipe is full, this path is taken:

				if (rc < 0) {
					if (!read_done)
						read_done = -EFAULT;
					goto out;
				}

That skips the only decrement in the function:

			atomic_sub(copylen, &conn->bytes_to_rcv);

smc_rx_pipe_buf_release() still advances local_tx_ctrl.cons by n when the
pipe is drained, so bytes_to_rcv is left n too high.

Later reads can then return n stale bytes beyond the producer cursor and
leave cons at prod + n. Wouldn't the next CDC that advances prod by less than
n fail this check and reset the connection?

Could the first chunk be deducted from bytes_to_rcv before leaving the loop?

> +
>  	/* The consumer cursor indexes the peer's RMB. peer_rmbe_size is
>  	 * zero until the handshake has saved the peer information.
>  	 */
> @@ -519,8 +536,8 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
>  			smc_cdc_handle_urg_data_arrival(smc, &diff_prod);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
smc_cdc_handle_urg_data_arrival() in net/smc/smc_cdc.c need a DMA sync before
it reads the urgent byte?

	if (conn->urg_curs.count)
		conn->urg_rx_byte = *(base + conn->urg_curs.count - 1);
	else
		conn->urg_rx_byte = *(base + conn->rmb_desc->len - 1);

On SMC-R the RMB is a streaming DMA_FROM_DEVICE mapping. The only caller of
smc_rmb_sync_sg_for_cpu() is smc_rx_recvmsg(), which runs after this byte has
already been cached.

When the mapping needs syncing, as with swiotlb or non-coherent DMA, can
recv(MSG_OOB) return a stale byte from conn->urg_rx_byte?

The patch bounds the index of this read but doesn't add the sync. Would
calling smc_rmb_sync_sg_for_cpu(conn) before the dereference fix it?

>  		/* bytes_to_rcv is decreased in smc_recvmsg */
>  		smp_mb__before_atomic();
> -		atomic_add(diff_prod, &conn->bytes_to_rcv);
> -		/* guarantee 0 <= bytes_to_rcv <= rmb_desc->len */
> +		smc_atomic_add_bounded(&conn->bytes_to_rcv, diff_prod,
> +				       conn->rmb_desc->len);

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but can
recv() still read past the RMB even with bytes_to_rcv bounded here?

smc_rx_data_available() in net/smc/smc_rx.h returns a signed difference, and
callers treat any non-zero value as data available:

	return atomic_read(&conn->bytes_to_rcv) - peeked;

Consider two threads on one socket:

thread A                                thread B
recv(MSG_PEEK | MSG_WAITALL)
  peeked_bytes = N
  smc_rx_wait()
    <socket lock dropped>
                                        recv()
                                          consumes the N bytes
                                          bytes_to_rcv = 0
  smc_rx_data_available() returns -N

smc_rx_recvmsg() in net/smc/smc_rx.c then does:

		copylen = min_t(size_t, read_remaining, readable);

The negative readable value becomes a huge size_t, so copylen is the
remaining user buffer length. The first chunk is limited by the RMB length,
but the second one is not:

			chunk_len = copylen - chunk_len; /* remainder */

With a user buffer larger than the RMB, does memcpy_to_msg() then copy
adjacent kernel memory to user space?

Could the available length be clamped at zero, and peeked_bytes revalidated
after sleeping?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but is DMA
syncing disabled for the data counted here when the SMC-R buffer was reused
from the link group pool?

__smc_buf_create() in net/smc/smc_core.c clears the flag on reuse:

		buf_desc = smc_buf_get_slot(lock, buf_list);
		if (buf_desc) {
			buf_desc->is_dma_need_sync = 0;

The buffer is still mapped, so smcr_buf_map_link() returns early:

	if (buf_desc->is_map_ib[lnk->link_idx])
		return 0;

and never reaches the only assignment that sets the flag:

	buf_desc->is_dma_need_sync |=
		smc_ib_is_sg_need_sync(lnk, buf_desc) << lnk->link_idx;

After that, smc_rmb_sync_sg_for_cpu() and smc_sndbuf_sync_sg_for_device()
return without syncing for that buffer.

On swiotlb or non-coherent DMA, can recv() and splice() then return stale RMB
contents, and can the RNIC transmit stale send buffer contents?

Should the flag be preserved on reuse, or recomputed for links that are
already mapped?

>  		smp_mb__after_atomic();
>  		smc->sk.sk_data_ready(&smc->sk);
>  	} else {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224070622.31858-6-mjambigi%40linux.ibm.com
