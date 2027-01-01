Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768302;
	b=E46lgqSuGLA02Oj7/2fupnbVnbkUkaaZGRsSEEf1+JdbbtLRN5jnuEkhiq+lKPDYv3ht
	 7wSfT5OEBD0haRFtqslx1qBnTTX6/9NgoLDl+xk+R9L3IgySRRGMGq42HsNh6yngjGcHC
	 KNCB+pL2sWyrnQpBiz/z8niNfLE/XXUrhmh3zeWmSSaJdtUkXBE/kOAhTCeGG+0sU2KBf
	 8mazHBFM9h8vAlqDFawu2hht0C56rGGR/XNuZHkEOb2kpVxoRYzf9/axFcxAWIhuGMr4O
	 6JQl4EEYo0u1noqSK1lQVaiW+GdgmekrhqJpAIc69NuKkWSmk2Mm8yEdiw4vdX/VI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768302;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=1FpWBOq0rWfaxB3mCZmwjfzhwYl2hjAZ1hJzWMgFj9M=;
	b=BtHwOe97W6opqw/piM8OTADWfMePHpiyJJxmRUf/aVhFd/Z1hnhYbZ7aRXLY+sr/4yKH
	 VmZNlxT9h+HxouX/2Q7k6p+tjR5/R2erHoFdKtEHcWqNEnTFHiPH366WBSwbsFtfDju3g
	 A920bO+ZZuD4KO91noj8KjIfGG/+z7sooMO6XDcXu3kZURWjAuCmsIjK0VRr6UG91tihy
	 huULCSOE1qG8ib8iR8l81ckiNDw88WfkxB6bugiv9vP/aRPO7781q6rXX7kJK79sVqVwi
	 hZa20/W92jQT10gdmUA8J5fjnSCry6Ywl9uAqllO7yVfZdA2JPnvGB+UQJv6XCBGozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOaGdkdD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A4D606A31F;
	Fri,  1 Jan 2027 01:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOaGdkdD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F404C1F000C4;
	Fri,  1 Jan 2027 01:51:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798768301;
	bh=1FpWBOq0rWfaxB3mCZmwjfzhwYl2hjAZ1hJzWMgFj9M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oOaGdkdDrciNSCjuqnR3DlhaMglOSzDrdSLeWLNNi1jz7HWwju0cIJW91YCFz1N2y
	 KzgCE7jUSH8qt3Rzf7pPIDGAobdA004xO1zm/CVuBYENiPfBRa8jEUyjU8EallucPy
	 nDcOvzJ8bMklFhB7UKD+zPJ2H82g00tIXytc/PzHMmdrsT0rub6QzJZBwL/7sskvY6
	 7FMnyj0cHETMujMUxK+wXT5MRmljVMHoMLtvv0bc4cW9iO77njT37z+h2gWf58RKNZ
	 ga6c+fu1GDckX5acdtKxrBLP6gzpr66g99J8Cx+kqFT0RKDRsIPHpVggOflF3yVxc3
	 8+inx/wO8oVRg==
Message-ID: <87a425478edbe1294d7228f9d46d1c59b048995e.camel@kernel.org>
Subject: Re: [PATCH net v8] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
From: Allison Henderson <achender@kernel.org>
To: netdev-bot+sashiko@kernel.org, piyus@presceralabs.ai
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com,  willemb@google.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org,  horms@kernel.org, rds-devel@oss.oracle.com,
 ssantosh@kernel.org,  avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org, kapil@presceralabs.ai,  jgg@ziepe.ca,
 leon@kernel.org
Date: Thu, 31 Dec 2026 18:51:40 -0700
In-Reply-To: <179862751600.2435140.8330464954045577703@kernel.org>
References: <20261228074504.3189928-1-piyus@presceralabs.ai>
	 <179862751600.2435140.8330464954045577703@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-30 at 10:45 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>=20
> Critical: 1 =C2=B7 High: 3 (3) =C2=B7 Medium: 1 (1) =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> New issues:
> - [High] The new wait for cp_rdma_map_pending in
>   rds_ib_conn_path_shutdown() (net/rds/ib_cm.c:1145-1150) runs before=E2=
=80=A6
>=20
> Unanswered issues:
> - [Critical] rds_ib_mr_cqe_handler() (net/rds/ib_frmr.c:353-386) keeps
>   reading and writing the MR after rds_transition_frwr_state() has moved=
=E2=80=A6
> - [High] A fast-registration work request that is flushed because the QP
>   is in the error state is reported to the caller as a successful=E2=80=
=A6
> - [High] rds_ib_conn_path_shutdown() (net/rds/ib_cm.c:1155-1171) flushes
>   the MR pools once and then loops without limit until=E2=80=A6
> - [Medium] The new unbounded wait for cp_rdma_map_pending in
>   rds_ib_conn_path_shutdown() (net/rds/ib_cm.c:1145-1150), and the=E2=80=
=A6
>=20
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>   rds_ib_conn_info_visitor() and rds6_ib_conn_info_visitor()=E2=80=A6
> - [High] This problem wasn't introduced by this patch, but
>   rds_ib_free_mr() (net/rds/ib_rdma.c:548-550) and rds_ib_free_frmr()=E2=
=80=A6
> - [High] This problem wasn't introduced by this patch, but if
>   IB_WR_LOCAL_INV is flushed or fails to post, the MR is marked=E2=80=A6
> - [Medium] This problem wasn't introduced by this patch, but every
>   successful ODP mapping leaks a reference on struct rds_ib_device.
>=20
> --
>=20
> net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
>=20
> This commit makes rds_ib_conn_path_shutdown() wait for in-flight RDMA map
> requests, counted in cp_rdma_map_pending, before it frees the QP and cm_i=
d.
> It also makes rds_ib_post_inv() check that the MR is in use before it rea=
ds
> the cm_id, and holds an extra i_fastreg_inuse_count across ib_post_send()=
.
> rds_transition_frwr_state() now reads the MR's connection before the stat=
e
> change.
>=20
> Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
>=20
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index a580a8c667ca8..b1fe463c5f760 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
> > @@ -1132,6 +1132,23 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >  				ic->i_cm_id, err);
> >  		}
> > =20
> > +		/* The path is not up now, so no new RDMA map request will
> > +		 * use the QP.  Wait for the ones still using it; see
> > +		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
> > +		 * moves the QP to the error state, so their work requests
> > +		 * complete even if the send queue was stuck.  They complete
>=20
> [Severity: Medium]
> Is it safe to assume here that rdma_disconnect() always moves the QP to t=
he
> error state?
>=20
> In drivers/infiniband/core/cma.c, rdma_disconnect() returns early if that
> transition fails:
>=20
> 	ret =3D cma_modify_qp_err(id_priv);
> 	if (ret)
> 		goto out;
>=20
> rds_ib_conn_path_shutdown() in net/rds/ib_cm.c only logs the error with
> rdsdebug() and carries on. One way to get there is __mlx5_ib_modify_qp(),
> which returns -ENOMEM if its kzalloc() of qpc fails, before the state cha=
nge
> is issued to the hardware.
>=20
> If an IB_WR_REG_MR is queued behind a stalled send at that point, nothing
> guarantees that it completes. rds_ib_cm_fill_conn_param() sets
> rnr_retry_count to 7, so RNR retries are unlimited.
>=20
> rds_ib_post_reg_frmr() then stays in:
>=20
> 	wait_event(frmr->fr_reg_done, !frmr->fr_reg);
>=20
> while it is counted in cp_rdma_map_pending. Can the shutdown worker and t=
he
> sendmsg() caller both wait forever in this case?
>=20
> The older rds_ib_ring_empty_wait loop has the same dependency, but the ne=
w
> wait adds a second one. Should the error return be handled before relying=
 on
> the send CQ draining?
>=20
> > +		 * on the send CQ; kick its handler as the wait below does,
> > +		 * in case an event was missed.  There is no send CQ if the
> > +		 * connection attempt failed before creating it.  Acquire:
> > +		 * read i_fastreg_inuse_count below only after this count.
> > +		 */
> > +		while (!wait_event_timeout(cp->cp_waitq,
> > +					   !atomic_read_acquire(&cp->cp_rdma_map_pending),
> > +					   msecs_to_jiffies(1000))) {
> > +			if (ic->i_send_cq)
> > +				queue_work(system_bh_wq, &ic->i_send_work);
> > +		}
>=20
> [Severity: High]
> Can this new loop in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) wait o=
n a
> mapper that only the rds_ib_flush_mrs() call after it would wake?
>=20
> A mapper counted in cp_rdma_map_pending can sleep without a timeout in
> rds_ib_flush_mr_pool() (net/rds/ib_rdma.c) when the pool is at max_items:
>=20
> 	while (!mutex_trylock(&pool->flush_lock)) {
> 		ibmr =3D rds_ib_reuse_mr(pool);
> 		...
> 		prepare_to_wait(&pool->flush_wait, &wait,
> 				TASK_UNINTERRUPTIBLE);
> 		if (llist_empty(&pool->clean_list))
> 			schedule();
>=20
> A wakeup can be lost there:
>=20
> mapper                              flusher
> mutex_trylock() fails
> rds_ib_reuse_mr() returns NULL
>                                     unmap_list is empty, goto out
>                                     mutex_unlock(&pool->flush_lock)
>                                     waitqueue_active() is false, no wakeu=
p
> prepare_to_wait()
> clean_list is empty
> schedule()
>=20
> The lost wakeup itself predates this patch. Previously, though, the
> shutdown went straight to rds_ib_flush_mrs(), which would wake such a
> sleeper.
>=20
> Now the shutdown waits for the mapper first, and the loop body only queue=
s
> i_send_work. That has no effect on a mapper with no work request posted.
>=20
> Do both then hang until some unrelated flush of the same pool happens? Wo=
uld
> it help to retry the trylock after prepare_to_wait(), or to flush the poo=
ls
> from this loop?

This part here got fixed by Yang Wangs patch on the 29th
https://patchwork.kernel.org/project/netdevbpf/patch/179810094455.2581819.1=
5978526428757422545@otcaix.iscas.ac.cn/

So a rebase will take care of this complaint


>=20
> > +
> >  		/* kick off "flush_worker" for all pools in order to reap
> >  		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
> >  		 */
>=20
> [Severity: High]
> Can rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) loop without limit afte=
r
> this single flush? The changelog relies on the wait that follows it:
>=20
>     Invalidation: the teardown already waits for every MR in use
>=20
> That wait needs i_fastreg_inuse_count to reach zero, but its body only
> requeues the CQ work:
>=20
> 	while (!wait_event_timeout(rds_ib_ring_empty_wait,
> 				   rds_ib_conn_path_shutdown_check_wait(cp) =3D=3D 0,
> 				   msecs_to_jiffies(1000))) {
> 		queue_work(system_bh_wq, &ic->i_send_work);
> 		queue_work(system_bh_wq, &ic->i_recv_work);
> 	}
>=20
> rds_ib_flush_mr_pool() here collects only drop_list and free_list. Two ki=
nds
> of in-use MR seem to be missed:
>=20
> - An MR mapped with RDS_CMSG_RDMA_MAP and without RDS_RDMA_USE_ONCE that =
a
>   socket still holds in rs_rdma_keys. Its registration has already
>   completed, so the QP error state produces no further completion for it.
>=20
> - An MR freed after the flush without RDS_RDMA_INVALIDATE. Below the
>   free_pinned and dirty_count thresholds, rds_ib_free_mr() only parks it =
on
>   free_list, still FRMR_IS_INUSE and with no flush scheduled.
>=20
> Can an unprivileged user who keeps one mapped MR stall teardown and recon=
nect
> of a connection shared by other sockets with the same address pair and TO=
S?
>=20
> Calling rds_ib_flush_mrs() on each timeout would cover the second case. T=
he
> first seems to need the shutdown to invalidate or retire MRs still held b=
y
> sockets, since simply bounding the wait would reopen the cm_id and QP
> use-after-free.
>=20
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but ca=
n
> this flush free an MR that another thread is still putting on the pool li=
st?
>=20
> rds_ib_free_mr() in net/rds/ib_rdma.c publishes the ibmr and then reads i=
t:
>=20
> 	rds_ib_free_frmr_list(ibmr);
>=20
> 	atomic_add(ibmr->sg_len, &pool->free_pinned);
>=20
> rds_ib_free_frmr() in net/rds/ib_frmr.c has the same order, with llist_ad=
d()
> followed by the read of ibmr->sg_len.
>=20
> If the MR is FRMR_IS_STALE, a concurrent rds_ib_flush_mr_pool() can take =
it
> off drop_list between those two steps. rds_ib_unreg_frmr() then calls
> kfree(ibmr), and the freeing thread does not hold flush_lock.
>=20
> Is the read of ibmr->sg_len then a use-after-free, with the stale value a=
dded
> to pool->free_pinned? Reading sg_len and updating the counters before the
> llist_add() would close the window.
>=20
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index b6172d8ca43da..4559ca260e57d 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
> > @@ -37,6 +37,11 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
> >  			  enum rds_ib_fr_state old_state,
> >  			  enum rds_ib_fr_state new_state)
> >  {
> > +	/* Once the state has changed, the MR can be reused on another
> > +	 * connection.  So read the connection to uncount it from first.
> > +	 */
> > +	struct rds_ib_connection *ic =3D ibmr->ic;
> > +
>=20
> [Severity: Critical]
> Does the same window also affect the caller, rds_ib_mr_cqe_handler() in
> net/rds/ib_frmr.c? It keeps using the MR after the state change:
>=20
> 	if (wc->status !=3D IB_WC_SUCCESS) {
> 		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
> 		...
> 	}
>=20
> 	if (frmr->fr_inv) {
> 		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_FREE);
> 		frmr->fr_inv =3D false;
> 		wake_up(&frmr->fr_inv_done);
> 	}
>=20
> 	if (frmr->fr_reg) {
> 		frmr->fr_reg =3D false;
> 		wake_up(&frmr->fr_reg_done);
> 	}
>=20
> The waiter in rds_ib_post_inv() depends only on fr_state:
>=20
> 	wait_event(frmr->fr_inv_done, frmr->fr_state !=3D FRMR_IS_INUSE);
>=20
> If a flushed IB_WR_LOCAL_INV completes before the flusher goes to sleep, =
can
> this happen?
>=20
> CPU1 rds_ib_mr_cqe_handler()        CPU2 rds_ib_unreg_frmr()
> fr_state =3D FRMR_IS_STALE
>                                     wait_event() returns at once
>                                     ib_dereg_mr(frmr->mr)
>                                     kfree(ibmr)
> reads frmr->fr_inv
> cmpxchg on fr_state
> frmr->fr_inv =3D false
> wake_up(&frmr->fr_inv_done)
>=20
> In that order the handler reads and writes freed memory, and the ibmr->ic
> read added here is itself on a freed MR in the second transition. The ext=
ra
> i_fastreg_inuse_count protects the QP and the connection, but not the ibm=
r.
>=20
> There is also a reuse variant after a successful invalidation. Once the M=
R is
> FRMR_IS_FREE, another connection can take it and set fr_reg =3D true in
> rds_ib_post_reg_frmr(). Can the old handler then clear that fr_reg and re=
port
> the new registration as complete while its work request is still outstand=
ing?
>=20
> The handler code predates this patch, but the new comment describes this
> window and closes it only for the ic pointer. Could the handler sample th=
e
> flags and finish all its MR accesses before the releasing state change, o=
r do
> the release and the wakeup under the waitqueue lock?
>=20
> >  	if (cmpxchg(&ibmr->u.frmr.fr_state,
> >  		    old_state, new_state) =3D=3D old_state &&
> >  	    old_state =3D=3D FRMR_IS_INUSE) {
>=20
> [ ... ]
>=20
> > @@ -278,13 +283,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr=
)
> >  {
> >  	struct ib_send_wr *s_wr;
> >  	struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> > -	struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> > +	struct rdma_cm_id *i_cm_id;
> >  	int ret =3D -EINVAL;
> > =20
> > -	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> > +	/* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
> > +	 * after every MR in use has been released.  So read them only if
> > +	 * this MR is in use (an MR not in use has nothing to invalidate).
> > +	 * Acquire: read them only after this check.
> > +	 */
>=20
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but is=
 the
> cm_id exposed to the same shutdown race through the RDS info getsockopt()=
?
>=20
> rds_ib_conn_info_visitor() in net/rds/ib.c does:
>=20
> 	if (rds_conn_state(conn) =3D=3D RDS_CONN_UP) {
> 		...
> 		rdma_read_gids(ic->i_cm_id, (union ib_gid *)&iinfo->src_gid,
> 			       (union ib_gid *)&iinfo->dst_gid);
>=20
> 		rds_ibdev =3D ic->rds_ibdev;
> 		...
> 		iinfo->max_send_sge =3D rds_ibdev->max_sge;
>=20
> rds6_ib_conn_info_visitor() follows the same pattern. The visitors run un=
der
> rcu_read_lock(), which keeps the rds_connection alive but not the rdma_cm=
_id.
>=20
> rds_ib_conn_path_shutdown() does not wait for RCU readers around:
>=20
> 	rdma_destroy_id(ic->i_cm_id);
> 	...
> 	if (ic->rds_ibdev)
> 		rds_ib_remove_conn(ic->rds_ibdev, conn);
>=20
> 	ic->i_cm_id =3D NULL;
>=20
> If the connection drops right after the RDS_CONN_UP check, can the visito=
rs
> dereference a freed or NULL cm_id, or a NULL rds_ibdev?
>=20
> > +	if (smp_load_acquire(&frmr->fr_state) !=3D FRMR_IS_INUSE)
> >  		goto out;
>=20
> [ ... ]
>=20
> > @@ -301,7 +312,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
> >  	s_wr->ex.invalidate_rkey =3D frmr->mr->rkey;
> >  	s_wr->send_flags =3D IB_SEND_SIGNALED;
> > =20
>=20
> [ ... ]
>=20
> > +	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
> >  	ret =3D ib_post_send(i_cm_id->qp, s_wr, NULL);
> > +	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
> > +	    wq_has_sleeper(&rds_ib_ring_empty_wait))
> > +		wake_up(&rds_ib_ring_empty_wait);
> >  	if (unlikely(ret)) {
> >  		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
> >  		frmr->fr_inv =3D false;
>=20
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but ca=
n
> the rkey still be valid when the pages behind a FRMR_IS_STALE MR are
> released?
>=20
> If the IB_WR_LOCAL_INV fails to post here, or is flushed on the error-sta=
te
> QP and marked stale in rds_ib_mr_cqe_handler(), the HCA never invalidated=
 the
> key.
>=20
> rds_ib_unreg_frmr() in net/rds/ib_frmr.c then releases the memory first a=
nd
> revokes the key afterwards:
>=20
> 	__rds_ib_teardown_mr(ibmr);
> 	if (freed < goal || frmr->fr_state =3D=3D FRMR_IS_STALE) {
> 		...
> 		if (frmr->mr)
> 			ib_dereg_mr(frmr->mr);
> 		kfree(ibmr);
>=20
> __rds_ib_teardown_mr() calls ib_dma_unmap_sg() and
> unpin_user_pages_dirty_lock().
>=20
> The MR is registered with IB_ACCESS_REMOTE_READ and IB_ACCESS_REMOTE_WRIT=
E.
> rds_ib_setup_qp() uses the device-wide rds_ibdev->pd for every connection=
, so
> the key is not tied to the dead QP.
>=20
> Can a peer that knows the rkey and has another live RDS QP on this device
> read or write those pages before ib_dereg_mr() runs? Should ib_dereg_mr()
> come before the unmap and unpin when the invalidation did not succeed?
>=20
> > diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> > index 71b57abb96c42..b4bab00f6ae27 100644
> > --- a/net/rds/rdma.c
> > +++ b/net/rds/rdma.c
>=20
> [ ... ]
>=20
> > @@ -296,7 +325,13 @@ static int __rds_rdma_map(struct rds_sock *rs, str=
uct rds_get_mr_args *args,
> >  		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
> >  		args->vec.addr, args->vec.bytes,
> >  		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
>=20
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but do=
es
> every successful ODP mapping leak a reference on struct rds_ib_device?
>=20
> rds_ib_get_mr() in net/rds/ib_rdma.c takes the reference with
> rds_ib_get_device(). Its ODP branch then returns without dropping it or
> storing the device in the MR:
>=20
> 	ibmr->u.mr =3D ib_mr;
> 	ibmr->odp =3D 1;
> 	...
> 	return ibmr;
>=20
> On the free side, rds_ib_free_mr() returns before its rds_ib_dev_put():
>=20
> 	if (ibmr->odp) {
> 		...
> 		queue_delayed_work(rds_ib_mr_wq, &ibmr->work, 0);
> 		return;
> 	}
>=20
> rds_ib_odp_mr_worker() only calls ib_dereg_mr() and kfree(). After one OD=
P
> mapping, does this mean the rds_ib_device, its PD and its MR pools are ne=
ver
> freed when the RDMA device is removed?
>=20
> > +get_mr_done:
> > +	if (cp && !need_odp &&
> > +	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
> > +	    wq_has_sleeper(&cp->cp_waitq))
> > +		wake_up_all(&cp->cp_waitq);
> > =20
> > +get_mr_failed:
> >  	if (IS_ERR(trans_private)) {
>=20
> [Severity: High]
> Can a registration that was flushed during the shutdown reach this check =
in
> __rds_rdma_map() (net/rds/rdma.c) as a success?
>=20
> The changelog describes the flush as the way out for in-flight registrati=
ons:
>=20
>     for the count to reach zero after rdma_disconnect() has put the QP in
>     the error state, so that a registration stuck behind other work reque=
sts
>     is flushed.
>=20
> For a flushed IB_WR_REG_MR, rds_ib_mr_cqe_handler() marks the MR
> FRMR_IS_STALE, then clears fr_reg and wakes fr_reg_done exactly as it doe=
s on
> success.
>=20
> rds_ib_post_reg_frmr() in net/rds/ib_frmr.c does not look at the outcome:
>=20
> 	wait_event(frmr->fr_reg_done, !frmr->fr_reg);
>=20
> 	return ret;
>=20
> Here ret is still 0 from ib_post_send(). rds_ib_reg_frmr() then publishes=
 the
> key:
>=20
> 	if (ret =3D=3D 0) {
> 		*key =3D frmr->mr->rkey;
>=20
> Does __rds_rdma_map() then build a cookie from an rkey that the HCA never
> activated, instead of failing with -ENODEV like callers that see the path
> down? A peer using that key would get a remote access error, which can al=
so
> take down the re-established connection.
>=20
> The missing check predates this patch, but the new wait depends on this p=
ath.
> Could rds_ib_post_reg_frmr() check fr_state, or a saved completion status=
,
> after the wait and return an error such as -ENODEV?
>=20
> >  		/* In ODP case, we don't GUP pages, so don't need
> >  		 * to release anything.
>=20
> [ ... ]
>=20

