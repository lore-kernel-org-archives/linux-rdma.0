Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906465;
	b=LRiEfy1pYLRHHoV4yOX11MWnYaUKJz67PgVeh0aJ4heeYnm4gFtaMODLdZ4226gBwVB9
	 A6oUhif0tfTvI1EsyMp/nITmVOe35C7F1+yeL0Y+LWBq5n1GxJpL28RqQduwgChRX1SCT
	 kal+90f0ZdpKWEB109mMQ/W0yfvBBknXK9D6YFppPHRaJA98PFtbfp7SNjg/8DqMVs6Ot
	 LNjx05Iijb4LbO6JrpOIZLQ/GXVeuHt/AsejEuaq4DBn0tkbohLfcgwyldBXbKmqbHQ5S
	 +jbYc+qakq2awsgJYj/IT6IFPGLgcFoPH5UZy1ClIs8Pp1H30+1Oe11w5gDI8v80Q5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906465;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zigf+AMIMLzQ9abjSIGSQX1iztKICLSXE5XW41SLaGo=;
	b=fYMJVgxAq5RiB6Je4nG7Hp4PC8322JDsLS84FyBRCmxbCaOAYz0nCB/T9oJK+/W0sSad
	 XfIr8aAXYeJfUXlZftC3l2dNwKgbUzzRODDdg3MwjJdwK7AYr5ycEHg/dg+wgR/p4ZbyM
	 RZGAHzyeRwUrqWGwxDXbZrJmpuQ5GI64t4et/akBQREoS71tGyv28prneJoob6YIk4f0y
	 QKwV6cdsfwlgRRY7mRkjgX26UD3CodR9mBiAm14eA1xBsabd4DBeT7LQdAYUYMKRGw5ID
	 ZcyxYxdM+f8xA7odDXauNgtm2XVdHGhm2efi6PmPqsbZQ5XL4k3y1d/02No7XBpJamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m73nBUE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CD8606A31A;
	Tue, 22 Dec 2026 02:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m73nBUE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BFB1F000D9;
	Tue, 22 Dec 2026 02:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797906465;
	bh=zigf+AMIMLzQ9abjSIGSQX1iztKICLSXE5XW41SLaGo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=m73nBUE/kq/gKlQLWJwcIIMdnJUz6tcgqKoJw32GySB8toYsfXzqAtmqI19x+y+UT
	 6aw2ilrtOwxEy/M4rXO52L6UieSo2LOO6AWdGJwHRBv0ZuPzOPxzrlpCiHserOVIc0
	 qbw6YTjnmY5QNDfQc8FI7B8lz0B2Pi0Si6ayV10J96aX1fLOnnCJxMCCOKwiQznf4p
	 ou6qXgBbfQbj7ZPPRM9hqXqU6nC+Qi5sLNRKe7eQ4hXYMlNDvHMo388u5n0L1JGzi+
	 /qxejqmb/DIfxeyBFw8XA9FDn7EV+r6/UsZPxbT5ymo5l8eF8f7N58uQlb4PwuuWex
	 cDxn815cfNj7Q==
Subject: Re: [PATCH net v5] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
From: netdev-bot+sashiko@kernel.org
To: piyus@presceralabs.ai
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, horms@kernel.org,
 rds-devel@oss.oracle.com, ssantosh@kernel.org, avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai, jgg@ziepe.ca,
 leon@kernel.org
Date: Tue, 22 Dec 2026 02:27:43 +0000
Message-ID: <179790646389.3133.16232278374634905091@kernel.org>
In-Reply-To: <20261218020425.3353819-1-piyus@presceralabs.ai>
References: <20261218020425.3353819-1-piyus@presceralabs.ai>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 (2) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new path-up gate in __rds_rdma_map()
  (net/rds/rdma.c:299-308) runs for every request where cp != NULL,…
- [Medium] rds_conn_shutdown() now blocks in wait_event(cp->cp_waitq,
  !atomic_read(&cp->cp_rdma_map_pending)) (net/rds/connection.c:444-445).

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it lives in
  the same FRMR invalidation path at teardown.
- [High] This problem wasn't introduced by this patch, but the patch's
  invalidation fix depends on it ('the teardown already waits for every…

--

net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown

This patch adds a cp_rdma_map_pending counter. __rds_rdma_map()
increments it before checking that the path is up, and rds_conn_shutdown()
waits for it to reach zero before calling the transport shutdown. It also
makes rds_ib_post_inv() check fr_state before reading the cm_id, and holds
an extra i_fastreg_inuse_count reference across ib_post_send().

Link: https://github.com/oracle/linux-uek/commit/81b038b57dee

> diff --git a/net/rds/connection.c b/net/rds/connection.c
> index c752a8623cfca..95be2d2c8bd7c 100644
> --- a/net/rds/connection.c
> +++ b/net/rds/connection.c

[ ... ]

> @@ -436,6 +437,12 @@ void rds_conn_shutdown(struct rds_conn_path *cp)
>  			   !test_and_set_bit_lock(RDS_IN_XMIT, &cp->cp_flags));
>  		wait_event(cp->cp_waitq,
>  			   !test_and_set_bit(RDS_RECV_REFILL, &cp->cp_flags));
> +		/* The path is not up now, so no new RDMA map request will
> +		 * use the QP.  Wait for the ones still using it before the
> +		 * transport frees it; see __rds_rdma_map().
> +		 */
> +		wait_event(cp->cp_waitq,
> +			   !atomic_read(&cp->cp_rdma_map_pending));
> 
>  		conn->c_trans->conn_path_shutdown(cp);

[Severity: Medium]
Can this wait deadlock against a mapper that is already inside get_mr()?

This wait runs before conn->c_trans->conn_path_shutdown(cp). Only that
step moves the QP to error with rdma_disconnect(), calls
rds_ib_flush_mrs(), and re-queues i_send_work/i_recv_work.

A mapper that passed the gate in __rds_rdma_map() stays counted for the
whole get_mr() call. On the FRMR path it sleeps uninterruptibly:

__rds_rdma_map()
  rds_ib_get_mr()
    rds_ib_reg_frmr()
      rds_ib_map_frmr()
        rds_ib_post_reg_frmr()
          wait_event(frmr->fr_reg_done, !frmr->fr_reg);

It can also wait on the pool's flush_lock/flush_wait. Or it can wait in
the wait_event(fr_inv_done) in rds_ib_post_inv() for an MR on another
connection that shares the per-device pool.

The REG_MR completion is ordered behind earlier SENDs on the RC send
queue. rds_ib_cm_fill_conn_param() sets rnr_retry_count = 7, so those
SENDs can be retried indefinitely while the QP stays in RTS.

Several drop triggers leave the QP in RTS:

- a malformed incoming message, via rds_ib_conn_error()
- an incoming connect while the path is UP
- ADDR_CHANGE
- a DREQ from the peer
- device removal

Before this patch, the rdma_disconnect() in the shutdown flushed the
REG_MR and woke the mapper. Now the three parties wait on each other:

rds_conn_shutdown() waits for cp_rdma_map_pending == 0
the mapper waits for the REG_MR completion
the REG_MR completion waits for rdma_disconnect() in conn_path_shutdown()

While blocked, the worker holds the path's ordered cp_wq (or rds_wq). So
cp_send_w, cp_recv_w and cp_conn_w stall, and the
flush_work(&cp->cp_down_w) in rds_conn_path_destroy() can hang.

Would it work to wait for pending maps after the QP has been moved to
error, but before rdma_destroy_qp()/rdma_destroy_id()?

> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index 8397aa4a17ac8..c909bbdc11a10 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c
> @@ -270,13 +270,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
>  {
>  	struct ib_send_wr *s_wr;
>  	struct rds_ib_frmr *frmr = &ibmr->u.frmr;
> -	struct rdma_cm_id *i_cm_id = ibmr->ic->i_cm_id;
> +	struct rdma_cm_id *i_cm_id;
>  	int ret = -EINVAL;
> 
> -	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> +	/* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
> +	 * after every MR in use has been released.  So read them only if
> +	 * this MR is in use (an MR not in use has nothing to invalidate).
> +	 * Acquire: read them only after this check.
> +	 */
> +	if (smp_load_acquire(&frmr->fr_state) != FRMR_IS_INUSE)
>  		goto out;

[Severity: High]
This isn't a bug introduced by this patch, but this change relies on "the
teardown already waits for every MR in use", and that wait has no bound.

rds_ib_conn_path_shutdown() loops:

	while (!wait_event_timeout(rds_ib_ring_empty_wait,
				   rds_ib_conn_path_shutdown_check_wait(cp) == 0,
				   msecs_to_jiffies(1000))) {
		queue_work(system_bh_wq, &ic->i_send_work);
		queue_work(system_bh_wq, &ic->i_recv_work);
	}

rds_ib_conn_path_shutdown_check_wait() requires i_fastreg_inuse_count to
be zero.

That count goes up in rds_ib_post_reg_frmr(). It only comes down on an
INUSE->FREE/STALE transition in rds_transition_frwr_state().

An FRMR MR created by sendmsg(RDS_CMSG_RDMA_MAP) without RDS_RDMA_USE_ONCE
stays FRMR_IS_INUSE in rs->rs_rdma_keys until RDS_FREE_MR or socket close.

rds_ib_flush_mrs() only collects drop_list, free_list and (with free_all)
clean_list, so it never invalidates such an MR.

Can an unprivileged local user who holds one such MR keep the shutdown
worker of the shared rds_connection spinning here after any drop? If so,
the connection is never rebuilt, and other sockets' traffic to that peer
stalls.

A simple timeout on this loop would reopen the cm_id use-after-free that
the new rds_ib_post_inv() check depends on. User-held MRs would probably
need to be moved out of FRMR_IS_INUSE at shutdown instead.

[ ... ]

> @@ -293,7 +299,15 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
>  	s_wr->ex.invalidate_rkey = frmr->mr->rkey;
>  	s_wr->send_flags = IB_SEND_SIGNALED;
> 
> +	/* The invalidation can complete and release the MR before
> +	 * ib_post_send() returns, and the shutdown could then free the QP
> +	 * that ib_post_send() is still using.  Count one more MR in use
> +	 * until it returns, so the shutdown keeps waiting.
> +	 */
> +	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
>  	ret = ib_post_send(i_cm_id->qp, s_wr, NULL);

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. The comment
says the invalidation can complete before ib_post_send() returns, so is the
ibmr itself still protected here?

The extra i_fastreg_inuse_count reference keeps the QP alive, but not the
rds_ib_mr. rds_ib_mr_cqe_handler() keeps using ibmr after it publishes the
fr_state change that releases the waiter:

rds_ib_mr_cqe_handler() {
	...
	if (wc->status != IB_WC_SUCCESS) {
		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
		...
	}

	if (frmr->fr_inv) {
		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_FREE);
		frmr->fr_inv = false;
		wake_up(&frmr->fr_inv_done);
	}

	if (frmr->fr_reg) {
		frmr->fr_reg = false;
		wake_up(&frmr->fr_reg_done);
	}
	...
}

rds_transition_frwr_state() also reads ibmr->ic after its cmpxchg.

This is the waiter at the end of rds_ib_post_inv():

	wait_event(frmr->fr_inv_done, frmr->fr_state != FRMR_IS_INUSE);

It can return as soon as it sees FRMR_IS_STALE. rds_ib_unreg_frmr() then
calls ib_dereg_mr() and kfree(ibmr) for STALE MRs.

Take a LOCAL_INV that is flushed after rdma_disconnect() moved the QP to
error:

rds_ib_conn_path_shutdown()
  rds_ib_flush_mrs()
    rds_ib_flush_mr_pool()
      rds_ib_unreg_frmr()
        rds_ib_post_inv()   <- returns once fr_state is STALE
        kfree(ibmr)

Can the handler's later accesses then hit freed memory? These are the
reads of frmr->fr_inv and frmr->fr_reg, the second cmpxchg on
frmr->fr_state, the store to frmr->fr_inv, and the spinlock taken by
wake_up(&frmr->fr_inv_done).

In the INUSE->FREE case with free_all == 0, the MR goes back to clean_list
and can be reused. The late "frmr->fr_reg = false;
wake_up(&frmr->fr_reg_done)" could then end a new registration's wait
early.

[ ... ]

> diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> index 71b57abb96c42..58f75d1799a77 100644
> --- a/net/rds/rdma.c
> +++ b/net/rds/rdma.c
> @@ -288,6 +288,25 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
> 
>  		rdsdebug("RDS: trans_private nents is %u\n", nents);
>  	}
> +
> +	/* get_mr() uses the connection's QP, and the connection shutdown
> +	 * frees that QP.  rds_conn_shutdown() first marks the path down and
> +	 * then waits until cp_rdma_map_pending is zero.  We do the reverse:
> +	 * count ourselves first, then check that the path is up.  So either
> +	 * the shutdown waits for us, or we see the path down and give up
> +	 * without touching the QP.
> +	 */
> +	if (cp) {
> +		atomic_inc(&cp->cp_rdma_map_pending);
> +		/* The count must be visible before we read the state. */
> +		smp_mb__after_atomic();
> +		/* Acquire: if the path is up, its QP is fully set up. */
> +		if (atomic_read_acquire(&cp->cp_state) != RDS_CONN_UP) {
> +			trans_private = ERR_PTR(-ENODEV);
> +			goto get_mr_done;
> +		}
> +	}

[Severity: Medium]
Should this gate skip ODP registrations?

When rds_pin_pages() returns -EOPNOTSUPP, need_odp is set.
rds_ib_get_mr() handles that case using only rds_ibdev->pd, and returns
before it looks at the connection:

rds_ib_get_mr() {
	...
	if (need_odp == ODP_ZEROBASED || need_odp == ODP_VIRTUAL) {
		...
		ib_mr = ib_reg_user_mr(rds_ibdev->pd, start, length, virt_addr,
				       access_flags);
		...
		return ibmr;
	}

	if (conn) {
		ic = conn->c_transport_data;
		if (!ic || !ic->i_cm_id || !ic->i_cm_id->qp) {
	...
}

rds_sendmsg() always sets rm->m_conn_path before rds_cmsg_send() runs, so
cp is non-NULL here. rds_cmsg_send() then turns the new -ENODEV into
-EAGAIN.

Consider an ODP RDS_CMSG_RDMA_MAP to a new peer, or one sent while a
connection is reconnecting. Before this patch it created the MR and queued
the message. Does sendmsg() now fail with -EAGAIN in that case?

The comment "get_mr() uses the connection's QP" also doesn't hold for ODP,
and the commit message doesn't mention this change in behaviour. Would
gating only when !need_odp keep the fix without changing ODP?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218020425.3353819-1-piyus%40presceralabs.ai
