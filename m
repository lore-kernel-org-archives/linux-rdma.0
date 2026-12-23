Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028120;
	b=KcktqCfLbp/50zouNqlqvBkkPLnWobyygLjzVEYF0gTmbVYFHTiGdiwSPLxFO5d+G3dx
	 anbXRKjsC7GIy4EzD7+cfLQ1y/mKpKpQ0t8sUJZS4SPYvFl7SHYHm5clkFrTHrHshm6lk
	 5gOmUu/KqUJRCjvtGGY8CE4MrIC3D15DpCtgMJCbIHFSjhefkeThWcr7rBSuv2LaaDCdJ
	 5eaFrBfWsa61XRIpoNhHlGEIL+Aw9K6TE1kdO2AjG5exIAN00ED5ZAjO7f5BLPl8llRV6
	 MT/aRv5aur4Kg3dX+df28lVzDCmt3khWLTwfRyN3LUXPmCcEO72omPj8C/KsaX0O5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028120;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WMxxprr6Z9VWLeJtMynZED75fvPnf7uv1COjgiQwidc=;
	b=fcksPdz3TjYOK0/ZRH7Myx8Z4pE51s1MK0eXv6SwbC0FCObsTheKw1w5JaI27vtaoH9F
	 mlEQPJTB6lqxhIG0kfXJVRT9G3g3/KPVsglV/G6ttQmUuIfWiV928sl/dBm9biXLOMVQ+
	 O7GbqqLcgDJQXLyRjEmiKzHJFPsba1NeZKtN615pz5EU2RLhsijV3OdISW6WL5yvbMXfB
	 h4wHZ3Ily03JUcFqC24dSD6GSLG+owfyzYcZCMGDBQBBumVz49X+YHH0vNb1D400RzXLK
	 yvq1Ss4HWlLLqcwh7K3vjCyGk8laYy1CBMy0o6cgD6ohGfmWGalEpMKugczV/xMqlGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SknZ3JgN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BEC606A31F;
	Wed, 23 Dec 2026 12:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SknZ3JgN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AA481F000D9;
	Wed, 23 Dec 2026 12:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028120;
	bh=WMxxprr6Z9VWLeJtMynZED75fvPnf7uv1COjgiQwidc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SknZ3JgNMxW6V2YEtmw5GWEINEP7XzwvCuyqg0TH8ti1w4E/qmlVgv8WM95Wrq02j
	 C8pAukxDTslqA6gLOdQtbTfyBJ0NX6rXlVZefJAzlemve7VMSakQVggP0TmhtwYwkY
	 tcnD0+Tkm1zQqgKYe81aO4SCkx8O6/tdalQJMOoH5O6nV4O2zHaLABN05HQrQ7KB8W
	 r/hdXKDRxZPsoRE0n7TS/fWtOUrHEpN00J9/79920lX/WJw2y+mOIaItYQHWRAm+Nt
	 5kxlucEucObeY/r0AUt2ljvREWYHmRRjqPzlqQ/6KiEsz08AY01cBtYL0LbVdTb01j
	 d49paz1FYOIDg==
Subject: Re: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
From: netdev-bot+sashiko@kernel.org
To: piyus@presceralabs.ai
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, horms@kernel.org,
 rds-devel@oss.oracle.com, ssantosh@kernel.org, avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai, jgg@ziepe.ca,
 leon@kernel.org
Date: Wed, 23 Dec 2026 12:15:18 +0000
Message-ID: <179802811866.179043.3761136736127896438@kernel.org>
In-Reply-To: <20261220091249.1574794-1-piyus@presceralabs.ai>
References: <20261220091249.1574794-1-piyus@presceralabs.ai>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rds_ib_conn_path_shutdown() (net/rds/ib_cm.c:1103-1104) adds a
  wait_event(cp->cp_waitq, !atomic_read(&cp->cp_rdma_map_pending)) that…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a use-
  after-free of struct rds_ib_mr on the same FRMR shutdown path.
- [High] This problem wasn't introduced by this patch, but
  rds_ib_conn_info_visitor() (net/rds/ib.c:292-327) and…
- [Medium] rds_ib_post_reg_frmr() (net/rds/ib_frmr.c:182-184) returns ret
  (0 from ib_post_send) after wait_event(frmr->fr_reg_done,…

--

net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown

This commit gates FRMR registrations in __rds_rdma_map() with a per-path
cp_rdma_map_pending counter. rds_ib_conn_path_shutdown() waits on that
counter after rdma_disconnect(). It also makes rds_ib_post_inv() check that
the MR is in use before reading the cm_id, and holds an extra
i_fastreg_inuse_count across ib_post_send().

Link: https://github.com/oracle/linux-uek/commit/81b038b57dee

> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index 16bfeaaf3b974..ae7846910664f 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c
> @@ -1094,6 +1094,15 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
>  				ic->i_cm_id, err);
>  		}
>  
> +		/* The path is not up now, so no new RDMA map request will
> +		 * use the QP.  Wait for the ones still using it; see
> +		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
> +		 * moves the QP to the error state, so their work requests
> +		 * complete even if the send queue was stuck.
> +		 */
> +		wait_event(cp->cp_waitq,
> +			   !atomic_read(&cp->cp_rdma_map_pending));

[Severity: Medium]
Can this wait_event() hang the shutdown worker if a send-CQ completion is
never reaped?

The count only drops once every gated __rds_rdma_map() caller has returned
from get_mr(). Such a caller can be sleeping in rds_ib_post_reg_frmr():

	wait_event(frmr->fr_reg_done, !frmr->fr_reg);

It can also be in a pool flush, waiting on fr_inv_done in rds_ib_post_inv().
Both depend on ic->i_send_work reaping the send CQ.

This wait has no timeout. It also runs before the loop further down in
rds_ib_conn_path_shutdown() that re-kicks completion processing:

	while (!wait_event_timeout(rds_ib_ring_empty_wait,
				   rds_ib_conn_path_shutdown_check_wait(cp) == 0,
				   msecs_to_jiffies(1000))) {
		queue_work(system_bh_wq, &ic->i_send_work);
		queue_work(system_bh_wq, &ic->i_recv_work);
	}

So that loop can't help it.

With compliant providers this is probably fine. rds_ib_send_worker()
re-arms the send CQ with IB_CQ_NEXT_COMP, and rdma_disconnect() moves the QP
to ERR through cma_modify_qp_err().

If a provider misses an event, or the modify to ERR fails on a dead device,
the worker would sleep uninterruptibly. It would also keep holding the
RDS_IN_XMIT and RDS_RECV_REFILL bits taken in rds_conn_shutdown().

Would it be more robust to fold the cp_rdma_map_pending check into
rds_ib_conn_path_shutdown_check_wait(), or to use the same timeout and
re-kick loop here?

> +
>  		/* kick off "flush_worker" for all pools in order to reap
>  		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
>  		 */
> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index 8397aa4a17ac8..71f608bf16760 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c

[ ... ]

> @@ -293,7 +299,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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
> +	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
> +	    wq_has_sleeper(&rds_ib_ring_empty_wait))
> +		wake_up(&rds_ib_ring_empty_wait);

[Severity: High]
This is a pre-existing issue, but this patch protects the QP across
ib_post_send() here. Is the ibmr itself still safe once the completion
arrives?

rds_ib_mr_cqe_handler() marks the MR as no longer FRMR_IS_INUSE and then
keeps using the ibmr:

rds_ib_mr_cqe_handler()
    rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
        cmpxchg(&ibmr->u.frmr.fr_state, ...)
        atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
    rds_ib_conn_error()           /* if the conn is still up */
    if (frmr->fr_inv) {
        rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_FREE);
        frmr->fr_inv = false;
        wake_up(&frmr->fr_inv_done);
    }
    if (frmr->fr_reg) ...

Meanwhile the flusher waits only for the state to change:

rds_ib_unreg_frmr()
    rds_ib_post_inv()
        wait_event(frmr->fr_inv_done, frmr->fr_state != FRMR_IS_INUSE);
    __rds_ib_teardown_mr(ibmr);
    if (freed < goal || frmr->fr_state == FRMR_IS_STALE) {
        ...
        ib_dereg_mr(frmr->mr);
        kfree(ibmr);

wait_event() checks the condition before it sleeps. So it can return as
soon as STALE is visible, without waiting for the handler's wake_up().

STALE is the normal case during the teardown this patch targets.
rds_ib_flush_mrs() posts LOCAL_INV to a QP that is already in ERR, and the
flush completion marks the MR STALE. The rds_ib_conn_error() call widens the
window.

Can the handler then write fr_inv and take the fr_inv_done waitqueue lock
inside an ibmr that has been freed?

One option is to publish the final state only after the handler is done
with the ibmr. For example, it could clear fr_inv and wake first, or the
waiter could also wait for !fr_inv. Another is to have the flusher
synchronize with the handler before freeing. Would either of those work?

>  	if (unlikely(ret)) {
>  		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
>  		frmr->fr_inv = false;
> diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> index 71b57abb96c42..14d2cd6d1e6e8 100644
> --- a/net/rds/rdma.c
> +++ b/net/rds/rdma.c

[ ... ]

> @@ -296,6 +317,11 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
>  		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
>  		args->vec.addr, args->vec.bytes,
>  		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
> +get_mr_done:
> +	if (cp && !need_odp &&
> +	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
> +	    wq_has_sleeper(&cp->cp_waitq))
> +		wake_up_all(&cp->cp_waitq);

[Severity: Medium]
This isn't a bug introduced by this patch, but what does get_mr() return
for a registration that rdma_disconnect() flushed?

The shutdown wait relies on in-flight REG_MRs completing by flush. In
rds_ib_post_reg_frmr(), the waiter returns ret (0 from ib_post_send())
without checking the final state:

	wait_event(frmr->fr_reg_done, !frmr->fr_reg);

	return ret;

By then rds_ib_mr_cqe_handler() has already marked the MR STALE on the
flush completion:

	if (wc->status != IB_WC_SUCCESS) {
		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);

rds_ib_reg_frmr() then exports *key = frmr->mr->rkey. __rds_rdma_map()
passes userspace a cookie for a registration the HCA discarded. A later
remote RDMA with that key would get a remote access error and drop the
connection again.

The behaviour was the same before this patch, and the patch doesn't make
it more frequent.

Should rds_ib_post_reg_frmr() check for FRMR_IS_STALE after the wait and
fail the mapping?

>  
>  	if (IS_ERR(trans_private)) {
>  		/* In ODP case, we don't GUP pages, so don't need

[Severity: High]
This is a pre-existing issue in net/rds/ib.c, outside this diff. It looks
like the same cm_id lifetime problem that this commit fixes for FRMR.

rds_ib_conn_info_visitor() and rds6_ib_conn_info_visitor() check the state
and then use the cm_id and the device:

	if (rds_conn_state(conn) == RDS_CONN_UP) {
		struct rds_ib_device *rds_ibdev;

		rdma_read_gids(ic->i_cm_id, (union ib_gid *)&iinfo->src_gid,
			       (union ib_gid *)&iinfo->dst_gid);

		rds_ibdev = ic->rds_ibdev;
		...
		iinfo->max_send_sge = rds_ibdev->max_sge;
		rds_ib_get_mr_info(rds_ibdev, iinfo);

The only protection is rcu_read_lock() in rds_for_each_conn_info() and
srcu_read_lock() in rds_info_getsockopt(). Neither stops a concurrent
rds_conn_shutdown()->rds_ib_conn_path_shutdown(). That path does three
things:

- calls rdma_destroy_id(ic->i_cm_id), which frees it immediately
- clears ic->rds_ibdev in rds_ib_remove_conn()
- sets ic->i_cm_id = NULL

Suppose the visitor passes the RDS_CONN_UP check and is then preempted
(PREEMPT_RCU or PREEMPT_RT) until the teardown finishes. Can rdma_read_gids()
then read a freed cm_id, or rds_ibdev->max_sge dereference NULL?

Any local user can reach this through getsockopt(RDS_INFO_IB_CONNECTIONS) or
getsockopt(RDS6_INFO_IB_CONNECTIONS).

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220091249.1574794-1-piyus%40presceralabs.ai
