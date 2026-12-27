Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385876;
	b=lSp00poFXrmRL9aKEFQ/85a/A97TM8Le7619DI1GhjGsudLXFUouRVZIlmyH+3ZjNXK6
	 59/X4kacUXXcfG0ZBeLgSt4EmdbWB8EFHl/OfPmIB6ngzUA3mHs1WIHkqDo4/2zidQoIj
	 u4bLcSwmUDigzvEJaIbvv8BtZdZI3MeoI7fAAcGXyehgnu69cHv2JYs87jnmIMNNY1UMs
	 UJTtT//cknn1611GMQdfv2BWNst9GqjqfuGRnCceckxKH4gL91k7t5LymOsshxpxNytsq
	 RVzxAYLz4z9Rt3hkd/h+Q2/dGfG7eW+X6iHNqvQSyFAXhf85h0cuHlLHDnnVRGVV3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385876;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VSBiYqR8CyEVIHMUam+noeeTJvJ8L1ze9YoIdGfX/R0=;
	b=FNi33CZtGc7/11+yb0mXlStw2O/HZ+z1BS+FLU28Gtk2Vjx5AoGRzFa96Iq5/knhzr36
	 0ibkhEUQ6P+oYATjwpsg/TRmo1mPYlQlBuLrwqO5IXevNpNjC1/y/jz0ygc8mupP5oi/7
	 diDHtXgD+8TXJvBfC2KatiCovdVg4ZBdi/emTjXApvJzpJ7o6wjyR4nFfV4V3jshmlKhs
	 uOcW/TDOiiDrbWx4ygvPrBwX7dfsk3spEuoQltYe6xCjKp6TbN68vuF6gSQdLlRXuQONr
	 7G9gXbnXjI7uyZlrxGJ9h8UY6T1Gn/Vyku1QUY08HcBV/dvCIdFoM5H7j+x9AD2dr5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/4ilfcM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F44606A31A;
	Sun, 27 Dec 2026 15:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/4ilfcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399C51F000D9;
	Sun, 27 Dec 2026 15:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385876;
	bh=VSBiYqR8CyEVIHMUam+noeeTJvJ8L1ze9YoIdGfX/R0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h/4ilfcMA3JsJO0nYQlpx32Ll28bxjI66IEua1CEdMZpDQiMsffzZTSMbH/HHejR1
	 t+y+RriR4pMgIZvOLiVIdnNWj1AEELEYNm8BB1TPw6BaqRcDo/aJ5uuAk4bTYAVZZT
	 rm9zXCjVIiiBClCFnYscte6MeRzXz7395u/cy1p4uaST1aFoiWm78oUE8OmvlcPHoj
	 vYk5GwTcxMbbrdgMtkR/x2pI0x9xbFLiKImJL8eueq8KfGGHDy0LFdApwWmtrMeaq1
	 jyB93cPOvaRoD0Sb+jbkOCGqJHM9aU9GHlI8suXHHAermQnQaCVWGPe4Y6ko/LWfn8
	 HomMT+CKDKb/Q==
Subject: Re: [PATCH net v7] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
From: netdev-bot+sashiko@kernel.org
To: piyus@presceralabs.ai
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, horms@kernel.org,
 rds-devel@oss.oracle.com, ssantosh@kernel.org, avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai, jgg@ziepe.ca,
 leon@kernel.org
Date: Sun, 27 Dec 2026 15:37:54 +0000
Message-ID: <179838587471.179043.1913617289223448032@kernel.org>
In-Reply-To: <20261223152349.2630576-1-piyus@presceralabs.ai>
References: <20261223152349.2630576-1-piyus@presceralabs.ai>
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

Critical: 0 (1) · High: 2 (4) · Medium: 2 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new wait loop in rds_ib_conn_path_shutdown() queues
  ic->i_send_work whenever cp_rdma_map_pending is non-zero at the one-…
- [High] rds_transition_frwr_state() makes the MR reusable with cmpxchg()
  and only then reads ibmr->ic to decrement i_fastreg_inuse_count.
- [Medium] The new wait on cp_rdma_map_pending in
  rds_ib_conn_path_shutdown() assumes rdma_disconnect() has moved the QP…
- [Medium] net/rds: unconditional cp_rdma_map_pending inc can starve
  shutdown

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  rds_ib_mr_cqe_handler() keeps using the MR after it has moved fr_state…
- [High] This problem wasn't introduced by this patch, but
  rds_ib_post_reg_frmr() returns success when its IB_WR_REG_MR completes…
- [High] This problem wasn't introduced by this patch, but
  rds_ib_conn_path_shutdown() waits for i_fastreg_inuse_count to reach…
- [High] This problem wasn't introduced by this patch, but
  rds_ib_conn_info_visitor() and rds6_ib_conn_info_visitor() use…
- [High] This problem wasn't introduced by this patch, but when an
  IB_WR_LOCAL_INV is flushed or fails to post, the MR becomes…
- [Medium] This problem wasn't introduced by this patch, but the
  synchronous rds_ib_flush_mrs() call between the two timed waits in…
- [Medium] This problem wasn't introduced by this patch, but each
  successful ODP mapping leaks a reference on struct rds_ib_device.
- [Low] This problem wasn't introduced by this patch, but the new comment
  in rds_ib_post_inv() says an MR that is not in use "has nothing to…

--

net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown

This commit adds a cp_rdma_map_pending count so that
rds_ib_conn_path_shutdown() waits for in-flight FRMR registrations before it
frees the QP and cm_id. It also makes rds_ib_post_inv() check the MR state
before reading the cm_id, and holds an extra i_fastreg_inuse_count across
ib_post_send().

Link: https://github.com/oracle/linux-uek/commit/81b038b57dee

> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index a580a8c667ca8..d5cfe1c7e0fee 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c
> @@ -1132,6 +1132,19 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
>  				ic->i_cm_id, err);
>  		}
>  
> +		/* The path is not up now, so no new RDMA map request will
> +		 * use the QP.  Wait for the ones still using it; see
> +		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
> +		 * moves the QP to the error state, so their work requests
> +		 * complete even if the send queue was stuck.  They complete
> +		 * on the send CQ; kick its handler as the wait below does,
> +		 * in case an event was missed.
> +		 */

[Severity: Medium]
What happens in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) if
rdma_disconnect() fails to move the QP to the error state? The comment relies
on that transition, but the return value is only printed with rdsdebug().

rdma_disconnect() in drivers/infiniband/core/cma.c returns early in that case:

	ret = cma_modify_qp_err(id_priv);
	if (ret)
		goto out;

A provider can fail here before any command reaches the hardware, for example
__mlx5_ib_modify_qp() returns -ENOMEM when its kzalloc() fails.

If the send queue is also stalled at that point, which can last indefinitely
because rds_ib_cm_fill_conn_param() sets rnr_retry_count to 7, the outstanding
REG_MR work requests are never flushed. The mapping task then stays in
wait_event(frmr->fr_reg_done, !frmr->fr_reg) and cp_rdma_map_pending never
reaches zero.

The once-a-second kick only polls the CQ, so it can't produce a completion
that the HCA never wrote. Should this loop retry the QP transition, or at
least warn or have a way out?

> +		while (!wait_event_timeout(cp->cp_waitq,
> +					   !atomic_read(&cp->cp_rdma_map_pending),
> +					   msecs_to_jiffies(1000)))
> +			queue_work(system_bh_wq, &ic->i_send_work);

[Severity: High]
Can this queue_work() in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) lead to
a NULL pointer dereference when the send CQ was never created?

During the first connection attempt, rds_ib_conn_path_connect() sets
ic->i_cm_id well before rds_ib_setup_qp() creates the CQs. If an address or
route error, or a failing rds_ib_setup_qp(), drops the connection there, the
shutdown enters this block with ic->i_send_cq == NULL. ic->i_cq_quiesce is
still 0 from the zeroed allocation.

__rds_rdma_map() raises cp_rdma_map_pending before it checks for RDS_CONN_UP,
so sendmsg() callers using RDS_CMSG_RDMA_MAP on a path that never came up can
hold the count non-zero when the one-second timeout is evaluated, for example
if a task is preempted between the increment and the decrement.

rds_ib_send_worker() then only checks i_cq_quiesce:

	if (atomic_read(&ic->i_cq_quiesce))
		return;

	poll_scq(ic, ic->i_send_cq, ic->i_send_wc);

and ib_poll_cq() dereferences cq->device in BH context.

Would it make sense to queue the work only when ic->i_send_cq is non-NULL?

> +
>  		/* kick off "flush_worker" for all pools in order to reap
>  		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
>  		 */

[Severity: Medium]
This is a pre-existing issue, but can the rds_ib_flush_mrs() call that follows
this comment in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) still block
forever if a send CQ event is missed?

rds_ib_conn_path_shutdown()
  rds_ib_flush_mrs()
    rds_ib_flush_mr_pool()
      rds_ib_unreg_frmr()
        rds_ib_post_inv()
          wait_event(frmr->fr_inv_done, frmr->fr_state != FRMR_IS_INUSE);

That wait has no timeout. The new timed loop has already exited and the ring
wait has not started, so nothing re-queues i_send_work to poll the CQ for the
LOCAL_INV completion.

Whether an event can really be lost depends on the device, and
rds_ib_send_worker() does re-poll after re-arming. But since v7 adds
missed-event recovery for the map wait, should the flush after it be covered
too?

[Severity: High]
This is a pre-existing issue, but can the ring wait after this single flush in
rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) loop for as long as a socket
holds an MR?

rds_ib_conn_path_shutdown_check_wait() requires i_fastreg_inuse_count to be
zero. An MR that a socket still holds in rs_rdma_keys is not on any pool list,
so rds_ib_flush_mrs() can't release it and it stays FRMR_IS_INUSE.

An MR freed after the flush without RDS_RDMA_INVALIDATE has a similar problem.
rds_ib_free_mr() only adds it to free_list, and flush_worker is queued only
once the free_pinned or dirty_count threshold is reached.

In both cases the loop re-queues only i_send_work and i_recv_work. The
connection, which is shared by all sockets on that address pair and ToS, can't
reconnect until the socket is closed or an unrelated flush happens.

Would calling rds_ib_flush_mrs() inside the loop help with the
freed-but-not-flushed case? MRs still held by a socket would need separate
handling.

[Severity: High]
This isn't a bug introduced by this patch, but there seems to be another user
of the cm_id that this teardown in rds_ib_conn_path_shutdown() doesn't wait
for. Can rds_ib_conn_info_visitor() and rds6_ib_conn_info_visitor() in
net/rds/ib.c read a freed cm_id?

They only do an unsynchronised state check:

	if (rds_conn_state(conn) == RDS_CONN_UP) {
		...
		rdma_read_gids(ic->i_cm_id, (union ib_gid *)&iinfo->src_gid,
			       (union ib_gid *)&iinfo->dst_gid);

		rds_ibdev = ic->rds_ibdev;
		...
		iinfo->max_send_sge = rds_ibdev->max_sge;

The caller, rds_for_each_conn_info(), holds only rcu_read_lock(). If the path
drops after the check and the reader is delayed, the shutdown can run
rdma_destroy_id(), which frees the id without a grace period, and then clear
ic->rds_ibdev and ic->i_cm_id.

The visitor could then copy GIDs from freed memory to user space, or
dereference a NULL cm_id or rds_ibdev. This is reachable from getsockopt()
without a capability check, and cp_rdma_map_pending doesn't cover it.

> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index b6172d8ca43da..f1add2d272c07 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c
> @@ -278,13 +278,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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

[Severity: High]
This is a pre-existing issue, but is it accurate to say in rds_ib_post_inv()
(net/rds/ib_frmr.c) that an MR not in use has nothing to invalidate?

When an IB_WR_LOCAL_INV is flushed or fails to post, the MR becomes
FRMR_IS_STALE although its rkey was never invalidated in the HCA. During
shutdown the QP is in the error state, so the LOCAL_INV posted by
rds_ib_flush_mrs() is flushed rather than executed.

rds_ib_unreg_frmr() then releases the memory before it revokes the key:

	__rds_ib_teardown_mr(ibmr);
	if (freed < goal || frmr->fr_state == FRMR_IS_STALE) {
		...
		if (frmr->mr)
			ib_dereg_mr(frmr->mr);

rds_ib_setup_qp() uses the device-wide rds_ibdev->pd for every connection. Can
a peer that was given the rkey, and that has a second live connection on the
same device, still access the pages between the unmap/unpin and
ib_dereg_mr()?

Should ib_dereg_mr() come before the unmap and unpin for stale MRs?

> +	if (smp_load_acquire(&frmr->fr_state) != FRMR_IS_INUSE)
>  		goto out;

[Severity: Low]
This is a pre-existing issue, but the new comment in rds_ib_post_inv()
(net/rds/ib_frmr.c) presents this case as nothing to do, while ret is still
the initial -EINVAL.

If a flushed REG_MR left the MR FRMR_IS_STALE with sg_dma_len set, a later
rds_ib_unreg_frmr() treats that return as a failure and prints
"RDS/IB: rds_ib_unreg_frmr failed (err=-22)".

Should this return 0 for the not-in-use case, or should the comment say that
it is reported as an error?

[Severity: High]
Is i_fastreg_inuse_count exact enough for this check in rds_ib_post_inv()
(net/rds/ib_frmr.c) to rely on it? rds_transition_frwr_state() releases the MR
first and only then reads ibmr->ic:

	if (cmpxchg(&ibmr->u.frmr.fr_state,
		    old_state, new_state) == old_state &&
	    old_state == FRMR_IS_INUSE) {
		...
		smp_mb__before_atomic();
		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
	}

Can the MR be recycled onto another connection between those two steps?

CPU0: rds_ib_mr_cqe_handler(), LOCAL_INV on connection A
    cmpxchg(FRMR_IS_INUSE -> FRMR_IS_FREE), then delayed

CPU1: rds_ib_post_inv() for the same MR
    wait_event() sees fr_state != FRMR_IS_INUSE and returns
    rds_ib_flush_mr_pool() makes the MR available for reuse

CPU2: rds_ib_reg_frmr() for connection B
    ibmr->ic = B
    fr_state = FRMR_IS_INUSE, B's count is incremented

CPU0: resumes
    atomic_dec() on B's count instead of A's

B's shutdown could then see zero while B still has an MR in use. A concurrent
flush of that MR would pass the acquire check above and read the cm_id and QP
while they are being freed, which is the use-after-free this patch is meant to
close. A's count would stay at one, so A's shutdown would loop forever.

Would reading ibmr->ic before the cmpxchg(), or passing in the ic that the CQE
handler already has, avoid this?

>  
> -	if (frmr->fr_state != FRMR_IS_INUSE)
> +	i_cm_id = ibmr->ic->i_cm_id;
> +	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
>  		goto out;
>  
>  	while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <= 0) {
> @@ -301,7 +307,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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

[Severity: Critical]
This is a pre-existing issue, but since the completion can run this early, can
rds_ib_mr_cqe_handler() (net/rds/ib_frmr.c) use the ibmr after it has been
freed?

The waiter at the end of rds_ib_post_inv() is satisfied by the state change
alone:

	wait_event(frmr->fr_inv_done, frmr->fr_state != FRMR_IS_INUSE);

On an error completion, which is the normal case once the QP is in the error
state, the handler changes the state first and keeps using the MR afterwards:

CPU0: rds_ib_mr_cqe_handler()
    rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
        cmpxchg() succeeds

CPU1: rds_ib_unreg_frmr()
    rds_ib_post_inv() sees FRMR_IS_STALE and returns
    ib_dereg_mr(frmr->mr);
    kfree(ibmr);

CPU0: continues
    atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
    if (frmr->fr_inv) {
        ...
        frmr->fr_inv = false;
        wake_up(&frmr->fr_inv_done);
    }
    if (frmr->fr_reg) {

That would include writes to the freed ibmr and taking the lock of a waitqueue
embedded in it. If the path is still up, the message printed by
rds_ib_conn_error() widens the window.

Could the waiter instead wait on something the handler sets as its last access
to the MR, for example a completion?

> +	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
> +	    wq_has_sleeper(&rds_ib_ring_empty_wait))
> +		wake_up(&rds_ib_ring_empty_wait);

[ ... ]

> diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> index 71b57abb96c42..14d2cd6d1e6e8 100644
> --- a/net/rds/rdma.c
> +++ b/net/rds/rdma.c
> @@ -288,6 +288,27 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
>  
>  		rdsdebug("RDS: trans_private nents is %u\n", nents);
>  	}
> +
> +	/* get_mr() uses the connection's QP, and the connection shutdown
> +	 * frees that QP.  The shutdown first marks the path down and then
> +	 * waits until cp_rdma_map_pending is zero; see
> +	 * rds_ib_conn_path_shutdown().  We do the reverse: count ourselves
> +	 * first, then check that the path is up.  So either the shutdown
> +	 * waits for us, or we see the path down and give up without
> +	 * touching the QP.  An ODP mapping does not use the QP, so it needs
> +	 * neither.
> +	 */

[Severity: Medium]
This isn't a bug introduced by this patch, but does each successful ODP
mapping leak a reference on struct rds_ib_device?

rds_ib_get_mr() in net/rds/ib_rdma.c takes the reference with
rds_ib_get_device(). The ODP success path then returns ibmr directly, without
dropping the reference or recording the device in ibmr->device.

On the free side, the ODP branch of rds_ib_free_mr() returns before
rds_ib_dev_put():

	if (ibmr->odp) {
		...
		queue_delayed_work(rds_ib_mr_wq, &ibmr->work, 0);
		return;
	}

and rds_ib_odp_mr_worker() only calls ib_dereg_mr() and kfree().

After one ODP mapping, rds_ib_dev_free() would never run on device removal,
leaving the PD, both MR pools, the vector_load array and the rds_ib_device
itself allocated.

> +	if (cp && !need_odp) {
> +		atomic_inc(&cp->cp_rdma_map_pending);
> +		/* The count must be visible before we read the state. */
> +		smp_mb__after_atomic();
> +		/* Acquire: if the path is up, its QP is fully set up. */
> +		if (atomic_read_acquire(&cp->cp_state) != RDS_CONN_UP) {
> +			trans_private = ERR_PTR(-ENODEV);
> +			goto get_mr_done;
> +		}
> +	}
> +
>  	/* Obtain a transport specific MR. If this succeeds, the
>  	 * s/g list is now owned by the MR.
>  	 * Note that dma_map() implies that pending writes are
> @@ -296,6 +317,11 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
>  		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
>  		args->vec.addr, args->vec.bytes,
>  		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);

[Severity: Medium]
Can callers that are going to fail anyway hold up the shutdown here?

__rds_rdma_map() raises cp_rdma_map_pending before it looks at cp_state,
so a request on a path that is already RDS_CONN_DISCONNECTING still
makes the count non-zero for a short time. rds_cmsg_send() turns the
resulting -ENODEV into -EAGAIN, which invites senders to retry at once,
and on IB all sockets with the same address pair and ToS share
c_path[0].

Meanwhile rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) can only proceed
once it observes the count at zero:

	while (!wait_event_timeout(cp->cp_waitq,
				   !atomic_read(&cp->cp_rdma_map_pending),
				   msecs_to_jiffies(1000)))
		queue_work(system_bh_wq, &ic->i_send_work);

The path stays in RDS_CONN_DISCONNECTING until this wait finishes, so
nothing stops new callers from raising the count again. If enough
threads retry in a loop, or some are preempted between the atomic_inc()
and the atomic_dec_and_test(), the count can be non-zero again each time
the woken shutdown worker reads it.

Sustained starvation needs heavy retry pressure, but there is no upper
bound on the delay, and it holds up the reconnect, rds_conn_destroy()
and device removal through rds_ib_dev_shutdown(). Each failed retry that
drops the count to zero also does a wake_up_all() on cp_waitq while the
shutdown is sleeping there.

Would it make sense to also check cp_state before the atomic_inc(), and
fail with -ENODEV without touching the count if the path is not up? The
check after the barrier would have to stay, since that is the one that
closes the race with the shutdown. Alternatively, would a gate that
can't be re-entered once the shutdown has closed it, such as a
percpu_ref, be a better fit?

[Severity: High]
This is a pre-existing issue, but can get_mr() report success to
__rds_rdma_map() (net/rds/rdma.c) for a registration that was flushed by the
shutdown?

The new wait relies on in-flight IB_WR_REG_MR requests completing with an
error such as IB_WC_WR_FLUSH_ERR. rds_ib_mr_cqe_handler() records that only as
FRMR_IS_STALE and then wakes the waiter exactly as on success.

rds_ib_post_reg_frmr() in net/rds/ib_frmr.c doesn't look at the state
afterwards:

	wait_event(frmr->fr_reg_done, !frmr->fr_reg);

	return ret;

Here ret is still 0 from ib_post_send(), so rds_ib_reg_frmr() returns
frmr->mr->rkey for a region the HCA never registered, and __rds_rdma_map()
puts that rkey in the RDMA cookie. If the peer uses it after the reconnect, it
gets a remote access error, which drops the shared connection again.

A request that sees the path down slightly earlier gets -ENODEV (-EAGAIN from
sendmsg()), while one flushed by the same teardown gets a false success.

Should rds_ib_post_reg_frmr() check after the wait that fr_state is still
FRMR_IS_INUSE, and return an error otherwise?

> +get_mr_done:
> +	if (cp && !need_odp &&
> +	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
> +	    wq_has_sleeper(&cp->cp_waitq))
> +		wake_up_all(&cp->cp_waitq);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223152349.2630576-1-piyus%40presceralabs.ai
