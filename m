Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627517;
	b=FSydKa9dP7Q0v3PMvin4GbeU1a9z6KRIwrZiUU+Glm0qMVj6D6IqWuJmpBVm5zRxHGiD
	 q11OeQ5jfKVD6hiG5+FxVW8AzeB2WaigiEXYUO59hw3Ho7wWtATB8FaAMEuDwDRe9uY2e
	 VZPdDUWsDHWCTE01q+WuKxyfrq1KctU/9xzvMdW6Jr04m0hd2HJ2g1i+itNjmrnnSikU7
	 KQIPH4bwfG+Vb/llEekate4HdwxRX6yO9s3wnUB2kYIezjIJaMLVpZWguovLH7VJSc/hq
	 bXibVT3fQZgkIdlHfmflEgFVaUHdAre9QZo8HackbDHZQ39PGgMTOuwe03Lrt8mkryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627517;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YtgbsKpqVuQYPMvHEoG1bU9KuuNSPeVXwcygGBHGXI8=;
	b=nlwEzlyH/Jsn4g/jxOXgCesghDQ8tw9FOIfKS5Oc6Lldn5dM2DewuxVt/xW3xAClpt2r
	 fZBjSWHjjiFwdmGWoUN6TLHYxRGxqN+5ylnf37OsLBGRb7bP3QHJbP/DJfrsz5tG0cpzm
	 uVcPLvsESigae6oqvtr4L5AWadX3Vd2O/ol3mtRzWCRKwA9U8SjQ0D6fhXK4t1IeV66ZA
	 tZV//KZ7M8ZB8F0iWaKGkzxbPr4pqT6/RNNsHTHS4+etm37Lo11xRJhyy8l4kBoMK4drM
	 NvbVBTnfVQ7QTin81cGWp8akz839UGlODrIADmCwUINFfCG1VpMH4sZE++lGEdUmUMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUDrl9rU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAA3606A31F;
	Wed, 30 Dec 2026 10:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUDrl9rU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776921F000D9;
	Wed, 30 Dec 2026 10:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627517;
	bh=YtgbsKpqVuQYPMvHEoG1bU9KuuNSPeVXwcygGBHGXI8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eUDrl9rUtaO2ce/gnFD4xnD803y+S/sCxArCLYuCFj3l8ljVI04eOlcjVxaKHIuSp
	 puTBLPJsIFWNZW7XrttmxZYyYBN/JAyL9jacxcC2mcpgv4CBHme+GZ5w1Z4vOqcwCz
	 gJEEYsV70UGWbNphrqPq23J+wExCTbEJJWXuti6bYZoUzfM7h8DXXsSyCW2QaPeuUb
	 sE138z8BZMidamvCPZKJHuQzi1hcFfKhXsRObOLx7yoDLN1uBNGkuXhbJ06Ar2KgAM
	 69pGWxeEomwpt5suL81Krth9qUpPukB6NHDHcvjYytX47LuqqsirznYW4YuYroBKA2
	 mAvvP4mdbDz0g==
Subject: Re: [PATCH net v8] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
From: netdev-bot+sashiko@kernel.org
To: piyus@presceralabs.ai
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, horms@kernel.org,
 rds-devel@oss.oracle.com, ssantosh@kernel.org, avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai, jgg@ziepe.ca,
 leon@kernel.org
Date: Wed, 30 Dec 2026 10:45:16 +0000
Message-ID: <179862751600.2435140.8330464954045577703@kernel.org>
In-Reply-To: <20261228074504.3189928-1-piyus@presceralabs.ai>
References: <20261228074504.3189928-1-piyus@presceralabs.ai>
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

Critical: 1 · High: 3 (3) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The new wait for cp_rdma_map_pending in
  rds_ib_conn_path_shutdown() (net/rds/ib_cm.c:1145-1150) runs before…

Unanswered issues:
- [Critical] rds_ib_mr_cqe_handler() (net/rds/ib_frmr.c:353-386) keeps
  reading and writing the MR after rds_transition_frwr_state() has moved…
- [High] A fast-registration work request that is flushed because the QP
  is in the error state is reported to the caller as a successful…
- [High] rds_ib_conn_path_shutdown() (net/rds/ib_cm.c:1155-1171) flushes
  the MR pools once and then loops without limit until…
- [Medium] The new unbounded wait for cp_rdma_map_pending in
  rds_ib_conn_path_shutdown() (net/rds/ib_cm.c:1145-1150), and the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  rds_ib_conn_info_visitor() and rds6_ib_conn_info_visitor()…
- [High] This problem wasn't introduced by this patch, but
  rds_ib_free_mr() (net/rds/ib_rdma.c:548-550) and rds_ib_free_frmr()…
- [High] This problem wasn't introduced by this patch, but if
  IB_WR_LOCAL_INV is flushed or fails to post, the MR is marked…
- [Medium] This problem wasn't introduced by this patch, but every
  successful ODP mapping leaks a reference on struct rds_ib_device.

--

net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown

This commit makes rds_ib_conn_path_shutdown() wait for in-flight RDMA map
requests, counted in cp_rdma_map_pending, before it frees the QP and cm_id.
It also makes rds_ib_post_inv() check that the MR is in use before it reads
the cm_id, and holds an extra i_fastreg_inuse_count across ib_post_send().
rds_transition_frwr_state() now reads the MR's connection before the state
change.

Link: https://github.com/oracle/linux-uek/commit/81b038b57dee

> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index a580a8c667ca8..b1fe463c5f760 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c
> @@ -1132,6 +1132,23 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
>  				ic->i_cm_id, err);
>  		}
>  
> +		/* The path is not up now, so no new RDMA map request will
> +		 * use the QP.  Wait for the ones still using it; see
> +		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
> +		 * moves the QP to the error state, so their work requests
> +		 * complete even if the send queue was stuck.  They complete

[Severity: Medium]
Is it safe to assume here that rdma_disconnect() always moves the QP to the
error state?

In drivers/infiniband/core/cma.c, rdma_disconnect() returns early if that
transition fails:

	ret = cma_modify_qp_err(id_priv);
	if (ret)
		goto out;

rds_ib_conn_path_shutdown() in net/rds/ib_cm.c only logs the error with
rdsdebug() and carries on. One way to get there is __mlx5_ib_modify_qp(),
which returns -ENOMEM if its kzalloc() of qpc fails, before the state change
is issued to the hardware.

If an IB_WR_REG_MR is queued behind a stalled send at that point, nothing
guarantees that it completes. rds_ib_cm_fill_conn_param() sets
rnr_retry_count to 7, so RNR retries are unlimited.

rds_ib_post_reg_frmr() then stays in:

	wait_event(frmr->fr_reg_done, !frmr->fr_reg);

while it is counted in cp_rdma_map_pending. Can the shutdown worker and the
sendmsg() caller both wait forever in this case?

The older rds_ib_ring_empty_wait loop has the same dependency, but the new
wait adds a second one. Should the error return be handled before relying on
the send CQ draining?

> +		 * on the send CQ; kick its handler as the wait below does,
> +		 * in case an event was missed.  There is no send CQ if the
> +		 * connection attempt failed before creating it.  Acquire:
> +		 * read i_fastreg_inuse_count below only after this count.
> +		 */
> +		while (!wait_event_timeout(cp->cp_waitq,
> +					   !atomic_read_acquire(&cp->cp_rdma_map_pending),
> +					   msecs_to_jiffies(1000))) {
> +			if (ic->i_send_cq)
> +				queue_work(system_bh_wq, &ic->i_send_work);
> +		}

[Severity: High]
Can this new loop in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) wait on a
mapper that only the rds_ib_flush_mrs() call after it would wake?

A mapper counted in cp_rdma_map_pending can sleep without a timeout in
rds_ib_flush_mr_pool() (net/rds/ib_rdma.c) when the pool is at max_items:

	while (!mutex_trylock(&pool->flush_lock)) {
		ibmr = rds_ib_reuse_mr(pool);
		...
		prepare_to_wait(&pool->flush_wait, &wait,
				TASK_UNINTERRUPTIBLE);
		if (llist_empty(&pool->clean_list))
			schedule();

A wakeup can be lost there:

mapper                              flusher
mutex_trylock() fails
rds_ib_reuse_mr() returns NULL
                                    unmap_list is empty, goto out
                                    mutex_unlock(&pool->flush_lock)
                                    waitqueue_active() is false, no wakeup
prepare_to_wait()
clean_list is empty
schedule()

The lost wakeup itself predates this patch. Previously, though, the
shutdown went straight to rds_ib_flush_mrs(), which would wake such a
sleeper.

Now the shutdown waits for the mapper first, and the loop body only queues
i_send_work. That has no effect on a mapper with no work request posted.

Do both then hang until some unrelated flush of the same pool happens? Would
it help to retry the trylock after prepare_to_wait(), or to flush the pools
from this loop?

> +
>  		/* kick off "flush_worker" for all pools in order to reap
>  		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
>  		 */

[Severity: High]
Can rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) loop without limit after
this single flush? The changelog relies on the wait that follows it:

    Invalidation: the teardown already waits for every MR in use

That wait needs i_fastreg_inuse_count to reach zero, but its body only
requeues the CQ work:

	while (!wait_event_timeout(rds_ib_ring_empty_wait,
				   rds_ib_conn_path_shutdown_check_wait(cp) == 0,
				   msecs_to_jiffies(1000))) {
		queue_work(system_bh_wq, &ic->i_send_work);
		queue_work(system_bh_wq, &ic->i_recv_work);
	}

rds_ib_flush_mr_pool() here collects only drop_list and free_list. Two kinds
of in-use MR seem to be missed:

- An MR mapped with RDS_CMSG_RDMA_MAP and without RDS_RDMA_USE_ONCE that a
  socket still holds in rs_rdma_keys. Its registration has already
  completed, so the QP error state produces no further completion for it.

- An MR freed after the flush without RDS_RDMA_INVALIDATE. Below the
  free_pinned and dirty_count thresholds, rds_ib_free_mr() only parks it on
  free_list, still FRMR_IS_INUSE and with no flush scheduled.

Can an unprivileged user who keeps one mapped MR stall teardown and reconnect
of a connection shared by other sockets with the same address pair and TOS?

Calling rds_ib_flush_mrs() on each timeout would cover the second case. The
first seems to need the shutdown to invalidate or retire MRs still held by
sockets, since simply bounding the wait would reopen the cm_id and QP
use-after-free.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
this flush free an MR that another thread is still putting on the pool list?

rds_ib_free_mr() in net/rds/ib_rdma.c publishes the ibmr and then reads it:

	rds_ib_free_frmr_list(ibmr);

	atomic_add(ibmr->sg_len, &pool->free_pinned);

rds_ib_free_frmr() in net/rds/ib_frmr.c has the same order, with llist_add()
followed by the read of ibmr->sg_len.

If the MR is FRMR_IS_STALE, a concurrent rds_ib_flush_mr_pool() can take it
off drop_list between those two steps. rds_ib_unreg_frmr() then calls
kfree(ibmr), and the freeing thread does not hold flush_lock.

Is the read of ibmr->sg_len then a use-after-free, with the stale value added
to pool->free_pinned? Reading sg_len and updating the counters before the
llist_add() would close the window.

> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index b6172d8ca43da..4559ca260e57d 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c
> @@ -37,6 +37,11 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
>  			  enum rds_ib_fr_state old_state,
>  			  enum rds_ib_fr_state new_state)
>  {
> +	/* Once the state has changed, the MR can be reused on another
> +	 * connection.  So read the connection to uncount it from first.
> +	 */
> +	struct rds_ib_connection *ic = ibmr->ic;
> +

[Severity: Critical]
Does the same window also affect the caller, rds_ib_mr_cqe_handler() in
net/rds/ib_frmr.c? It keeps using the MR after the state change:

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

The waiter in rds_ib_post_inv() depends only on fr_state:

	wait_event(frmr->fr_inv_done, frmr->fr_state != FRMR_IS_INUSE);

If a flushed IB_WR_LOCAL_INV completes before the flusher goes to sleep, can
this happen?

CPU1 rds_ib_mr_cqe_handler()        CPU2 rds_ib_unreg_frmr()
fr_state = FRMR_IS_STALE
                                    wait_event() returns at once
                                    ib_dereg_mr(frmr->mr)
                                    kfree(ibmr)
reads frmr->fr_inv
cmpxchg on fr_state
frmr->fr_inv = false
wake_up(&frmr->fr_inv_done)

In that order the handler reads and writes freed memory, and the ibmr->ic
read added here is itself on a freed MR in the second transition. The extra
i_fastreg_inuse_count protects the QP and the connection, but not the ibmr.

There is also a reuse variant after a successful invalidation. Once the MR is
FRMR_IS_FREE, another connection can take it and set fr_reg = true in
rds_ib_post_reg_frmr(). Can the old handler then clear that fr_reg and report
the new registration as complete while its work request is still outstanding?

The handler code predates this patch, but the new comment describes this
window and closes it only for the ic pointer. Could the handler sample the
flags and finish all its MR accesses before the releasing state change, or do
the release and the wakeup under the waitqueue lock?

>  	if (cmpxchg(&ibmr->u.frmr.fr_state,
>  		    old_state, new_state) == old_state &&
>  	    old_state == FRMR_IS_INUSE) {

[ ... ]

> @@ -278,13 +283,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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
This is a pre-existing issue and was not introduced by this patch, but is the
cm_id exposed to the same shutdown race through the RDS info getsockopt()?

rds_ib_conn_info_visitor() in net/rds/ib.c does:

	if (rds_conn_state(conn) == RDS_CONN_UP) {
		...
		rdma_read_gids(ic->i_cm_id, (union ib_gid *)&iinfo->src_gid,
			       (union ib_gid *)&iinfo->dst_gid);

		rds_ibdev = ic->rds_ibdev;
		...
		iinfo->max_send_sge = rds_ibdev->max_sge;

rds6_ib_conn_info_visitor() follows the same pattern. The visitors run under
rcu_read_lock(), which keeps the rds_connection alive but not the rdma_cm_id.

rds_ib_conn_path_shutdown() does not wait for RCU readers around:

	rdma_destroy_id(ic->i_cm_id);
	...
	if (ic->rds_ibdev)
		rds_ib_remove_conn(ic->rds_ibdev, conn);

	ic->i_cm_id = NULL;

If the connection drops right after the RDS_CONN_UP check, can the visitors
dereference a freed or NULL cm_id, or a NULL rds_ibdev?

> +	if (smp_load_acquire(&frmr->fr_state) != FRMR_IS_INUSE)
>  		goto out;

[ ... ]

> @@ -301,7 +312,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
>  	s_wr->ex.invalidate_rkey = frmr->mr->rkey;
>  	s_wr->send_flags = IB_SEND_SIGNALED;
>  

[ ... ]

> +	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
>  	ret = ib_post_send(i_cm_id->qp, s_wr, NULL);
> +	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
> +	    wq_has_sleeper(&rds_ib_ring_empty_wait))
> +		wake_up(&rds_ib_ring_empty_wait);
>  	if (unlikely(ret)) {
>  		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
>  		frmr->fr_inv = false;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
the rkey still be valid when the pages behind a FRMR_IS_STALE MR are
released?

If the IB_WR_LOCAL_INV fails to post here, or is flushed on the error-state
QP and marked stale in rds_ib_mr_cqe_handler(), the HCA never invalidated the
key.

rds_ib_unreg_frmr() in net/rds/ib_frmr.c then releases the memory first and
revokes the key afterwards:

	__rds_ib_teardown_mr(ibmr);
	if (freed < goal || frmr->fr_state == FRMR_IS_STALE) {
		...
		if (frmr->mr)
			ib_dereg_mr(frmr->mr);
		kfree(ibmr);

__rds_ib_teardown_mr() calls ib_dma_unmap_sg() and
unpin_user_pages_dirty_lock().

The MR is registered with IB_ACCESS_REMOTE_READ and IB_ACCESS_REMOTE_WRITE.
rds_ib_setup_qp() uses the device-wide rds_ibdev->pd for every connection, so
the key is not tied to the dead QP.

Can a peer that knows the rkey and has another live RDS QP on this device
read or write those pages before ib_dereg_mr() runs? Should ib_dereg_mr()
come before the unmap and unpin when the invalidation did not succeed?

> diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> index 71b57abb96c42..b4bab00f6ae27 100644
> --- a/net/rds/rdma.c
> +++ b/net/rds/rdma.c

[ ... ]

> @@ -296,7 +325,13 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
>  		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
>  		args->vec.addr, args->vec.bytes,
>  		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
every successful ODP mapping leak a reference on struct rds_ib_device?

rds_ib_get_mr() in net/rds/ib_rdma.c takes the reference with
rds_ib_get_device(). Its ODP branch then returns without dropping it or
storing the device in the MR:

	ibmr->u.mr = ib_mr;
	ibmr->odp = 1;
	...
	return ibmr;

On the free side, rds_ib_free_mr() returns before its rds_ib_dev_put():

	if (ibmr->odp) {
		...
		queue_delayed_work(rds_ib_mr_wq, &ibmr->work, 0);
		return;
	}

rds_ib_odp_mr_worker() only calls ib_dereg_mr() and kfree(). After one ODP
mapping, does this mean the rds_ib_device, its PD and its MR pools are never
freed when the RDMA device is removed?

> +get_mr_done:
> +	if (cp && !need_odp &&
> +	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
> +	    wq_has_sleeper(&cp->cp_waitq))
> +		wake_up_all(&cp->cp_waitq);
>  
> +get_mr_failed:
>  	if (IS_ERR(trans_private)) {

[Severity: High]
Can a registration that was flushed during the shutdown reach this check in
__rds_rdma_map() (net/rds/rdma.c) as a success?

The changelog describes the flush as the way out for in-flight registrations:

    for the count to reach zero after rdma_disconnect() has put the QP in
    the error state, so that a registration stuck behind other work requests
    is flushed.

For a flushed IB_WR_REG_MR, rds_ib_mr_cqe_handler() marks the MR
FRMR_IS_STALE, then clears fr_reg and wakes fr_reg_done exactly as it does on
success.

rds_ib_post_reg_frmr() in net/rds/ib_frmr.c does not look at the outcome:

	wait_event(frmr->fr_reg_done, !frmr->fr_reg);

	return ret;

Here ret is still 0 from ib_post_send(). rds_ib_reg_frmr() then publishes the
key:

	if (ret == 0) {
		*key = frmr->mr->rkey;

Does __rds_rdma_map() then build a cookie from an rkey that the HCA never
activated, instead of failing with -ENODEV like callers that see the path
down? A peer using that key would get a remote access error, which can also
take down the re-established connection.

The missing check predates this patch, but the new wait depends on this path.
Could rds_ib_post_reg_frmr() check fr_state, or a saved completion status,
after the wait and return an error such as -ENODEV?

>  		/* In ODP case, we don't GUP pages, so don't need
>  		 * to release anything.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228074504.3189928-1-piyus%40presceralabs.ai
