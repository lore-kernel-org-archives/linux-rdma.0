Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904906;
	b=0q4ozLiPn0bQAfoJTscPiJ91+Ygy9dc/Th2dVvRFFXkReKNZu+i6BBHYhflzbuxJ5A2o
	 jk3gCIGL/5RWagdfIQFslKHJ5ERz5l7Ryu0y4p9r0kRFOblD4Ars6xlnMT/wXjMMpD7Oi
	 9NeO60pw37+Z8iUFL4sdlzClFBmDtBrQZ53n9oy3yjtKRJH89nj4PLmwaPDpFxvrd832n
	 tqk3RQoz7V9/kW9rdHvXig+ZNGzEcyDoebWdL4o/gw3Rek30Ko0Yo3O2nkwjyI1lBKSLy
	 h18lMAGqciszVOwNcxVh3D8sxhPVKC3VMsTOKqHnaJryi+0MefZXwEfRNiRQYqJmxjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904906;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4HigbrjcReFbEu7y0McXj9IVGcFp6ylU+WgiGKlrTCQ=;
	b=apn3Whp8h/naRnsI9/QusC+6M2YVjdQHEPoOC7Ik8a0nYGQUAWHg1oQ1FAFsZzzIIgYp
	 A0P5tIa3+dVQ3ZHKxH6KqxQjfgaISnohcJTF7oKb3FOr18qsQqP6plrKlHedJPIoYmFIh
	 LTpzPrRAX1D6ZT3v9jiPWeYGyva6PcNmwm2i0UTPEgD9aZ82iTaCYrUZ9Du+du1ULGFLj
	 Nkab60pkYwsyeo6hCPHEZg45y4NmWchiXFnN7KcgKhG1k8RITRxu715gl5+SFaog0WJTG
	 U4lIHmtSrg+V6qCUvlLBihDqYvugDj6hjAX99ckD+FokM6cXqhwVO8tDq86DuDmRzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bh3WUg6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95708606A325;
	Thu, 10 Dec 2026 12:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bh3WUg6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 409541F00936;
	Thu, 10 Dec 2026 12:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904906;
	bh=4HigbrjcReFbEu7y0McXj9IVGcFp6ylU+WgiGKlrTCQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bh3WUg6xiHv/jRvKki2kw1HmgyoWJkwNtrMU6TcIbGgqq5Ggy6uo2y3ytNBLTJ6Cq
	 7D8mcjsJJmI12XikM9XTcqbzhRv+eEtKAjFUla1BvLGmH1vSDpt/VGBu5d0ffD/etz
	 kajk5UNGrYi3ey3whQKNu/gZ61o83UQbjZHWrGJWAev2QotAfBd8zoY8HON5P7J7+Z
	 jzZDKdCKHpSVBrly5QVCQNiDSdT/SmavTwDM7gyoR5rsD4ugGBsa+698isISFaMiiV
	 sd122F0QcU0d1PinlgvZNb6FT4PNEUU+vVyG+ytIUQzwNnZ7QSvVMv8nk0vNBnqD+N
	 D18ja4Au9307w==
Subject: Re: [PATCH net v3] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
From: netdev-bot+sashiko@kernel.org
To: piyus@iiitd.ac.in
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, horms@kernel.org,
 rds-devel@oss.oracle.com, ssantosh@kernel.org, avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai
Date: Thu, 10 Dec 2026 12:15:04 +0000
Message-ID: <179690490476.3148.3573134007833128029@kernel.org>
In-Reply-To: <20261207121006.2416725-1-piyus@iiitd.ac.in>
References: <20261207121006.2416725-1-piyus@iiitd.ac.in>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not close the use-after-free it reports.
- [Medium] The patch takes one READ_ONCE() snapshot of ic->i_cm_id, and
  its own comment in rds_ib_get_mr() explains why: "the teardown can…
- [Medium] net/rds: clearing i_cm_id before rdma_destroy_id() can double-
  destroy cm_id
- [Low] The new comment in rds_ib_post_reg_frmr() says its -ENODEV is
  "what rds_ib_get_mr() reports for the same condition".
- [Low] The patch sets up lockless publication of ic->i_cm_id ("Publish
  only a valid cm_id: the FRMR paths ... read ic->i_cm_id without a…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  rds_ib_conn_info_visitor() and rds6_ib_conn_info_visitor() check…
- [High] This problem wasn't introduced by this patch, but the new
  READ_ONCE(ic->i_cm_id)/->qp test in rds_ib_post_reg_frmr() does not…

--

net/rds: do not leave ic->i_cm_id pointing at a freed cm_id

This patch clears ic->i_cm_id with WRITE_ONCE() before the rdma_cm_id is
destroyed in rds_ib_conn_path_shutdown() and on the connect failure
paths. The FRMR readers (rds_ib_get_mr(), rds_ib_post_reg_frmr() and
rds_ib_post_inv()) now take a single READ_ONCE() snapshot, and
rds_ib_post_reg_frmr() returns -ENODEV when the cm_id or QP is gone.

> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index 16bfeaaf3b974..7a79fc1b87aaa 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c

[ ... ]

> @@ -990,24 +991,31 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp)
>  	else
>  #endif
>  		handler = rds_rdma_cm_event_handler;
> -	ic->i_cm_id = rdma_create_id(&init_net, handler, conn,
> -				     RDMA_PS_TCP, IB_QPT_RC);
> -	if (IS_ERR(ic->i_cm_id)) {
> -		ret = PTR_ERR(ic->i_cm_id);
> -		ic->i_cm_id = NULL;
> +	cm_id = rdma_create_id(&init_net, handler, conn,
> +			       RDMA_PS_TCP, IB_QPT_RC);
> +	if (IS_ERR(cm_id)) {
> +		ret = PTR_ERR(cm_id);
>  		rdsdebug("rdma_create_id() failed: %d\n", ret);
>  		goto out;
>  	}
> +	/* Publish only a valid cm_id: the FRMR paths in ib_rdma.c and
> +	 * ib_frmr.c read ic->i_cm_id without a lock and test it for NULL
> +	 * only, so they must never see an error pointer.
> +	 */
> +	WRITE_ONCE(ic->i_cm_id, cm_id);

[Severity: Low]
Is WRITE_ONCE() enough to publish a newly allocated object to lockless
readers?

rdma_create_id() allocates and initializes the rdma_cm_id with plain
stores, and WRITE_ONCE() gives no release ordering. The readers in
rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv() have only
the address dependency from READ_ONCE().

On weakly ordered architectures such as arm64 or POWER, could another CPU
see the new ic->i_cm_id before the initialization of the object
(including ->qp) is visible? The passive side in
rds_ib_cm_handle_connect() publishes the same way with
WRITE_ONCE(ic->i_cm_id, cm_id).

Would smp_store_release() or rcu_assign_pointer() be a better fit at both
publish sites? The old plain store had the same ordering, and
rds_ib_post_reg_frmr() checks ->qp again long after publication, so this
is mostly a memory model concern.

[ ... ]

> @@ -1178,7 +1187,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
>  		if (ic->i_recvs)
>  			rds_ib_recv_clear_ring(ic);
>  
> -		rdma_destroy_id(ic->i_cm_id);
> +		/* Clear the pointer before freeing what it points at, so a
> +		 * reader that loads it from here on sees NULL instead of a
> +		 * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_frmr()
> +		 * and rds_ib_post_inv() read ic->i_cm_id without holding
> +		 * anything that excludes this teardown, so a reader that
> +		 * loaded it just before can still use it after the free.
> +		 */
> +		cm_id = ic->i_cm_id;
> +		WRITE_ONCE(ic->i_cm_id, NULL);
> +		rdma_destroy_id(cm_id);

[Severity: Medium]
Does moving the clear ahead of rdma_destroy_id() change what the CM
event handlers see while this teardown is running?

Before this patch, ic->i_cm_id kept pointing at cm_id until
rdma_destroy_id() had taken id_priv->handler_mutex. That mutex waits
out any handler already in progress. rds_ib_cm_initiate_connect()
depends on this so that it never tells rdma_cm to destroy a cm_id RDS
still owns:

net/rds/ib_cm.c:rds_ib_cm_initiate_connect() {
    ...
	if (ret) {
		if (ic->i_cm_id == cm_id)
			ret = 0;
	}
    ...
}

rds_conn_shutdown() drops cp_cm_lock after moving to
RDS_CONN_DISCONNECTING. rds_conn_path_drop() can then overwrite that
state with RDS_CONN_ERROR without the lock, for example from
rds_ib_destroy_nodev_conns() -> rds_conn_destroy() during rmmod
rds_rdma. rds_rdma_cm_event_handler_cmn() then no longer bails out on
DISCONNECTING. A RDMA_CM_EVENT_ROUTE_RESOLVED still queued on cma_wq
can then reach rds_ib_cm_initiate_connect() while shutdown is here:

CPU1
cma_work_handler()
  mutex_lock(&id_priv->handler_mutex);
  rds_rdma_cm_event_handler_cmn()
    ibic->i_cm_id == cm_id            /* still true */

CPU2
rds_ib_conn_path_shutdown()
    WRITE_ONCE(ic->i_cm_id, NULL);
    rdma_destroy_id(cm_id);           /* waits for handler_mutex */

CPU1
    rds_ib_cm_initiate_connect(cm_id, isv6)
      rds_ib_setup_qp()                /* reads ic->i_cm_id */

If the NULL store lands before rds_ib_setup_qp() loads
ic->i_cm_id->device, isn't that a NULL pointer dereference?

Suppose rds_ib_setup_qp() or rdma_connect_locked() fails cleanly
instead. For example, rds_ib_setup_qp() returns -EOPNOTSUPP once
rds_ib_unregister_client() has cleared the client data. The
ic->i_cm_id == cm_id test now sees NULL, so the error goes back to
cma_work_handler(). That calls destroy_id_handler_unlock() and frees
id_priv. CPU2 is waiting on handler_mutex inside that same id_priv,
and then runs destroy_id_handler_unlock() on it a second time.
Before the patch, this failure was turned into 0 and the cm_id was
destroyed only once, by shutdown.

rds_ib_cm_connect_complete() reads
ic->i_cm_id->route.path_rec on RDMA_CM_EVENT_ESTABLISHED, so it has
the same exposure if that event arrives in this window.

The trigger needs module unload privilege and a narrow window, but
the double destroy is new with this patch. Would it be enough to do
the clear under conn->c_cm_lock? The event handler holds that lock
across the i_cm_id comparison and rds_ib_cm_initiate_connect(). A
handler would then either finish against the old pointer or see NULL
and take the rds_conn_drop() branch. Or is there a better way to keep
the ownership test in rds_ib_cm_initiate_connect() valid until
rdma_destroy_id() has fenced the handlers?

[Severity: High]
The comment says a reader that loaded the pointer just before this point
can still use it after the free. Doesn't that mean the KASAN report in
the changelog can still be hit?

The path is rds_release()->rds_ib_flush_mrs()->rds_ib_flush_mr_pool()->
rds_ib_unreg_frmr()->rds_ib_post_inv():

CPU1
rds_ib_post_inv()
    i_cm_id = READ_ONCE(ibmr->ic->i_cm_id);   /* non-NULL */
    <preempted>

CPU2
rds_ib_conn_path_shutdown()
    cm_id = ic->i_cm_id;
    WRITE_ONCE(ic->i_cm_id, NULL);
    rdma_destroy_id(cm_id);

CPU1
    if (!i_cm_id || !i_cm_id->qp || !frmr->mr)   /* freed cm_id */

->qp is at offset 0x10 in struct rdma_cm_id, which matches the address
ending in 010 in the KASAN report. pool->flush_lock does not exclude
this, because shutdown holds it only for its own rds_ib_flush_mrs() call.

The registration side has the same problem.
rds_ib_conn_path_shutdown_check_wait() is evaluated only once. A
registration that starts after it passes takes its i_fastreg_wrs credit
and its i_fastreg_inuse_count only after that point:

sendmsg(RDS_CMSG_RDMA_MAP)
  __rds_rdma_map()
    rds_ib_get_mr()
      rds_ib_reg_frmr()
        rds_ib_map_frmr()
          rds_ib_post_reg_frmr()
            ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);

ic->i_cm_id and ->qp are still non-NULL at that point, so the old check
and the new one both pass. Can ib_post_send() then call through
qp->device->ops.post_send while shutdown is in rdma_destroy_qp(), or
after rdma_destroy_id() has freed the cm_id? The snapshot in
rds_ib_get_mr() has the same load-then-use shape.

The changelog does acknowledge the remaining window. With the KASAN
trace, the Fixes: tag and Cc: stable, though, this reads as a fix for
that report.

Could the registration and invalidation paths pin the cm_id/QP instead?
Another option is to run them under a lock or SRCU section that teardown
waits for after it publishes NULL and before rdma_destroy_qp() and
rdma_destroy_id().

>  
>  		/*
>  		 * Move connection back to the nodev list.
> @@ -1186,7 +1204,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
>  		if (ic->rds_ibdev)
>  			rds_ib_remove_conn(ic->rds_ibdev, conn);
>  
> -		ic->i_cm_id = NULL;

[Severity: High]
This isn't a bug introduced by this patch, but the new comment above
names rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv() as
the lockless readers. Don't the info visitors in net/rds/ib.c also race
with this teardown?

net/rds/ib.c:rds_ib_conn_info_visitor() {
    ...
	if (rds_conn_state(conn) == RDS_CONN_UP) {
		struct rds_ib_device *rds_ibdev;

		rdma_read_gids(ic->i_cm_id, (union ib_gid *)&iinfo->src_gid,
			       (union ib_gid *)&iinfo->dst_gid);

		rds_ibdev = ic->rds_ibdev;
		...
		iinfo->max_send_sge = rds_ibdev->max_sge;
    ...
}

rds_for_each_conn_info() holds only rcu_read_lock(), and
rds_conn_shutdown() never waits for it. Suppose a getsockopt(SOL_RDS,
RDS_INFO_IB_CONNECTIONS) caller sees RDS_CONN_UP and is then preempted.
It can resume after rds_ib_conn_path_shutdown() has cleared and freed
ic->i_cm_id, and after rds_ib_remove_conn() has cleared ic->rds_ibdev.

Could rdma_read_gids() then dereference cm_id->device on a NULL or freed
cm_id? Could the visitor dereference a NULL rds_ibdev?
rds6_ib_conn_info_visitor() has the same pattern.

> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index 8397aa4a17ac8..358916c07c9c7 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c

[ ... ]

> @@ -164,7 +165,22 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
>  			IB_ACCESS_REMOTE_WRITE;
>  	reg_wr.wr.send_flags = IB_SEND_SIGNALED;
>  
> -	ret = ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> +	/* Test it the way rds_ib_post_inv() does.  This catches a teardown
> +	 * that has already cleared ic->i_cm_id; it does not exclude one in
> +	 * progress, which can still destroy the QP or the cm_id under this
> +	 * post.  -ENODEV is what rds_ib_get_mr() reports for the same
> +	 * condition, and __rds_rdma_map() turns that into
> +	 * rds_conn_connect_if_down() and rds_sendmsg() into -EAGAIN, so the
> +	 * caller retries once the connection is back.
> +	 */

[Severity: Low]
The comment says -ENODEV is what rds_ib_get_mr() reports for the same
condition. The errno is the same, but rds_ib_get_mr()'s own
no-cm_id/no-qp check jumps to out and prints nothing.

The new -ENODEV here comes back through rds_ib_map_frmr() and
rds_ib_reg_frmr() into the IS_ERR branch of rds_ib_get_mr():

net/rds/ib_rdma.c:rds_ib_get_mr() {
    ...
	ibmr = rds_ib_reg_frmr(rds_ibdev, ic, sg, nents, key_ret);
	if (IS_ERR(ibmr)) {
		ret = PTR_ERR(ibmr);
		pr_warn("RDS/IB: rds_ib_get_mr failed (errno=%d)\n", ret);
    ...
}

rds_cmsg_send() treats -ENODEV as the expected "connection isn't
established yet" case and turns it into -EAGAIN. Should this path skip
the unratelimited pr_warn(), or should the comment be adjusted?

> +	i_cm_id = READ_ONCE(ibmr->ic->i_cm_id);
> +	if (!i_cm_id || !i_cm_id->qp) {
> +		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
> +		ret = -ENODEV;
> +		goto out_inc;
> +	}

[Severity: High]
This isn't a bug introduced by this patch, but can an IB_WR_REG_MR still
be posted after rds_ib_conn_path_shutdown() has decided the send side is
drained?

rds_ib_conn_path_shutdown_check_wait() is evaluated once. After it
passes, shutdown stops polling the send CQ while ic->i_cm_id and ->qp
are still set:

net/rds/ib_cm.c:rds_ib_conn_path_shutdown() {
    ...
		disable_work_sync(&ic->i_send_work);
		disable_work_sync(&ic->i_recv_work);

		atomic_set(&ic->i_cq_quiesce, 1);

		/* first destroy the ib state that generates callbacks */
		if (ic->i_cm_id->qp)
			rdma_destroy_qp(ic->i_cm_id);
    ...
}

A sendmsg(RDS_CMSG_RDMA_MAP) that gets here in that window passes this
check. It takes an i_fastreg_wrs credit, raises i_fastreg_inuse_count,
sets fr_reg = true and posts. With the send work disabled and
i_cq_quiesce set, rds_ib_mr_cqe_handler() never runs for that post.

Would the sender then sleep forever in the uninterruptible wait later in
this function?

	wait_event(frmr->fr_reg_done, !frmr->fr_reg);

i_fastreg_wrs is set only in rds_ib_conn_alloc(), and neither counter is
reset on reconnect. With those counters leaked, can a later
rds_ib_conn_path_shutdown() on this connection ever satisfy this check?

		 (atomic_read(&ic->i_fastreg_inuse_count)) == 0 &&
		 (atomic_read(&ic->i_fastreg_wrs) == RDS_IB_DEFAULT_FR_WR))) ? 0

Or does it loop forever in its wait_event_timeout() loop?

> +
> +	ret = ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);

[Severity: Medium]
rds_ib_get_mr() gains the comment "the teardown can clear ic->i_cm_id
between two loads of it". Doesn't the same apply to i_cm_id->qp?
rdma_destroy_qp() sets id_priv->id.qp = NULL while ic->i_cm_id is still
published:

net/rds/ib_cm.c:rds_ib_conn_path_shutdown() {
    ...
		if (ic->i_cm_id->qp)
			rdma_destroy_qp(ic->i_cm_id);
    ...
}

Here the !i_cm_id->qp test and the i_cm_id->qp passed to ib_post_send()
are two separate plain loads. In rds_ib_post_inv(), ->qp is tested on
entry and loaded again for ib_post_send() after the
atomic_dec_return()/cpu_relax() loop and the memset(), so the compiler
has to reload it there.

If the second load sees NULL, would ib_post_send() oops on qp->device?
Would it be safer to take qp = READ_ONCE(i_cm_id->qp) once and pass that
value? The use-after-free described above would still remain.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207121006.2416725-1-piyus%40iiitd.ac.in
