Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838640;
	b=wXCgQjL9bSTeyBuBTHq+zEXQx/bFy+L+26iY2vt9XZ58JiTgyQVEjkKE4pRuel+gqok9
	 xicYDOb58grqpMF9FBhVkPicm+tZWqVkCjacegxLqppKLLapNvOqhEW9xR9oXZxCpBCBU
	 4NDIjx+pZToENXKGyolvCGhTy2zZkTHlmcljKZKSLxiTFOYdrog6pdvZObZb7a+M8qLpi
	 HMTIVZ9aqPLGtIVECqRU9ziCt9++wyyz50lOonu3waS/GP2AAhk8tqHdQb5bAKX/yunyL
	 PbwUlrl9g7Aw+q7ZWJ0GNeHnJVtl5laj6Uxjv2Yc6O3HSa5sCa+0xXN0AkKImXWIQDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838640;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=zp3JZWVgSImUOUyQ6Q2xXo/LVfGP8ea6BsLcF2tlA2o=;
	b=FgQNgy+3nsEEV4ZB+HDAp/B5xfb/8Bfu7tTN8vCCkpNrToEWSjqSqage7QuSo9p5XsGs
	 MeLoiqKuMUOq+XvvYuPur+iCI6D2R0YzYHhn3dCfSKXoCyrIufBWF7ICeGBlMwTcOXLh3
	 /URegjxYz5CWL1W+AczjiP56PBsfkGqONfhB4nIbqSACQlg6nGgl02qHCHLGr6orVkHvI
	 N9gMptRqjv80m4ZvGj9S5nZAsOa00NhfmuAw6gkK483rIO/SGXuK7NZ3H+MVGSXSDeD16
	 TBM9qvE9jbOWlQf6YA8x9MfSwYILyAtBfnetVOX7xU+i+cxw49oME+KtAPV223t6C1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVf0o3V1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A746606A684;
	Fri,  1 Jan 2027 21:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cVf0o3V1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C701F000C4;
	Fri,  1 Jan 2027 21:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798838640;
	bh=zp3JZWVgSImUOUyQ6Q2xXo/LVfGP8ea6BsLcF2tlA2o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cVf0o3V160MdjCosocUWrucZPKSL4kT0Af/M4DHwLXN4gddA9AepGudnAgNBeOpKW
	 9rSwZIcbP2BPNvxtCW21167hvHolPIagC2LEcwUw6YxehRQFEPKM7dM4+2Wm9sRcje
	 Q8Ttydrk8nHuQDiZPs3pAALRi7iwyCsHvt1qaHVK3dHkr6U86TPn3vqLmIlm9rDwCu
	 VLN8/nwe+ujPs7K5H5NVNhHTKSvQYMJnrHSFIPf35FI6zRXqxN+ju7sT72M1mXbi34
	 v1SRHwM17HDDu36n2IOqn6FzkG7QrbeuOs7qUchs/X5faxxlprgb/30EuBx9arrzS/
	 baAUDLyheVA5Q==
Message-ID: <12650907c5664fff105af460e33470b8aea633a4.camel@kernel.org>
Subject: Re: [PATCH net v8] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
From: Allison Henderson <achender@kernel.org>
To: Piyus Kedia <piyus@presceralabs.ai>, "David S. Miller"
 <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,  Willem de Bruijn
 <willemb@google.com>, netdev@vger.kernel.org, linux-rdma@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, rds-devel@oss.oracle.com, Santosh
 Shilimkar <ssantosh@kernel.org>, Avinash Repaka
 <avinash.repaka@oracle.com>,  linux-kernel@vger.kernel.org, Kapil Vaswani
 <kapil@presceralabs.ai>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky
 <leon@kernel.org>
Date: Fri, 01 Jan 2027 14:23:58 -0700
In-Reply-To: <20261228074504.3189928-1-piyus@presceralabs.ai>
References: <20261228074504.3189928-1-piyus@presceralabs.ai>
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

On Mon, 2026-12-28 at 07:45 +0000, Piyus Kedia wrote:
> The FRMR code uses the connection's QP and cm_id with nothing that makes
> the connection teardown wait for it, so rds_ib_conn_path_shutdown() can
> free them while they are in use.  Mapping memory with RDS_CMSG_RDMA_MAP
> while the connection drops posts the registration to a freed QP:
>=20
>   BUG: KASAN: slab-use-after-free in rxe_post_send.cold+0x2bd/0x385
>    rds_ib_post_reg_frmr+0x401/0x600
>    rds_ib_get_mr+0x189/0x3d0
>    __rds_rdma_map+0x5a0/0xc30
>   Freed by task 13:
>    rdma_destroy_qp+0x97/0x1f0
>    rds_ib_conn_path_shutdown+0x19c/0xaa0
>=20
> and closing a socket at that time makes the MR pool flush read the freed
> cm_id in rds_ib_post_inv() (KASAN in rds_ib_unreg_frmr()).  A local user
> with an RDS socket on an RDMA device can trigger both.  In other runs rxe
> unlocked a spinlock in the freed QP, which writes to freed memory.
>=20
> Registration: add the gate the UEK tree uses (Link below).
> __rds_rdma_map() counts the request in cp_rdma_map_pending and then
> checks that the path is up; the shutdown marks the path down and waits
> for the count to reach zero after rdma_disconnect() has put the QP in
> the error state, so that a registration stuck behind other work requests
> is flushed.  A full barrier between the two steps makes sure that either
> the shutdown waits for the request or the request sees the path down.
> Then it fails with -ENODEV as with no QP, so sendmsg() returns -EAGAIN.
> RDS_GET_MR has no connection and ODP does not use the QP: neither is gate=
d.
>=20
> Invalidation: the teardown already waits for every MR in use, and only
> an MR in use needs invalidating, so rds_ib_post_inv() checks the state
> before it reads the cm_id.  The completion can release the MR before
> ib_post_send() returns, so it counts the MR in use once more until then.
> After the state change another connection can reuse the MR, so read the
> MR's connection before it; else the wrong connection's count is lowered.
>=20
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>=20

Hi Piyus,

Thanks for sticking with this. I've gone through the other sashiko findings=
,
and I think your v7 reply to the medium sev rdma_disconnect() complaint sti=
ll
applies.  The two other High sev findings are pre-existing bugs also report=
ed
in v7, so I dont think they should hold up this patch.

Reviewed-by: Allison Henderson <achender@kernel.org>

I'm working on a follow up series for the shutdown reconnect deadlock the r=
eview
found in rds_ib_conn_path_shutdown().  The rds_ib_post_inv() checks you hav=
e=C2=A0
here are fine for this patch, but the follow up will do some refactoring he=
re,
so if you follow up with the other sashiko findings, please avoid anything
further in i_fastreg_inuse_count.

Thanks for working on this!
Allison

> Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registrat=
ion mode")
> Cc: stable@vger.kernel.org
> Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
> Suggested-by: Allison Henderson <achender@kernel.org>
> Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
> ---
> v8, for Sashiko's review of v7: kick the send CQ work only if there is a
> send CQ, check that the path is up before counting a map request too, and
> read the MR's connection before its state change.  Also read the count of
> map requests with acquire in the shutdown.
> Tested on rxe with KASAN, lockdep and debug delays: v7 crashes on the NUL=
L
> CQ, waits 21 s for retrying tasks and can leave both connections down; v8
> does not.  12 four-minute stress runs show no KASAN or lockdep report.
> v7: https://lore.kernel.org/r/20261223152349.2630576-1-piyus@presceralabs=
.ai/
>=20
>  net/rds/connection.c |  1 +
>  net/rds/ib_cm.c      | 17 +++++++++++++++++
>  net/rds/ib_frmr.c    | 28 ++++++++++++++++++++++++----
>  net/rds/rdma.c       | 35 +++++++++++++++++++++++++++++++++++
>  net/rds/rds.h        |  1 +
>  5 files changed, 78 insertions(+), 4 deletions(-)
>=20
> diff --git a/net/rds/connection.c b/net/rds/connection.c
> index 8c4df7d6b294..f4ad3b09f4a4 100644
> --- a/net/rds/connection.c
> +++ b/net/rds/connection.c
> @@ -167,6 +167,7 @@ static void __rds_conn_path_init(struct rds_connectio=
n *conn,
>  	atomic_set(&cp->cp_state, RDS_CONN_DOWN);
>  	cp->cp_send_gen =3D 0;
>  	cp->cp_reconnect_jiffies =3D 0;
> +	atomic_set(&cp->cp_rdma_map_pending, 0);
>  	cp->cp_conn->c_proposed_version =3D RDS_PROTOCOL_VERSION;
>  	INIT_DELAYED_WORK(&cp->cp_send_w, rds_send_worker);
>  	INIT_DELAYED_WORK(&cp->cp_recv_w, rds_recv_worker);
> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index a580a8c667ca..b1fe463c5f76 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c
> @@ -1132,6 +1132,23 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pat=
h *cp)
>  				ic->i_cm_id, err);
>  		}
> =20
> +		/* The path is not up now, so no new RDMA map request will
> +		 * use the QP.  Wait for the ones still using it; see
> +		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
> +		 * moves the QP to the error state, so their work requests
> +		 * complete even if the send queue was stuck.  They complete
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
> +
>  		/* kick off "flush_worker" for all pools in order to reap
>  		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
>  		 */
> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index b6172d8ca43d..4559ca260e57 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c
> @@ -37,6 +37,11 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
>  			  enum rds_ib_fr_state old_state,
>  			  enum rds_ib_fr_state new_state)
>  {
> +	/* Once the state has changed, the MR can be reused on another
> +	 * connection.  So read the connection to uncount it from first.
> +	 */
> +	struct rds_ib_connection *ic =3D ibmr->ic;
> +
>  	if (cmpxchg(&ibmr->u.frmr.fr_state,
>  		    old_state, new_state) =3D=3D old_state &&
>  	    old_state =3D=3D FRMR_IS_INUSE) {
> @@ -44,7 +49,7 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
>  		 * before decrementing i_fastreg_inuse_count
>  		 */
>  		smp_mb__before_atomic();
> -		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
> +		atomic_dec(&ic->i_fastreg_inuse_count);
>  	}
>  }
> =20
> @@ -278,13 +283,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
>  {
>  	struct ib_send_wr *s_wr;
>  	struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> -	struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> +	struct rdma_cm_id *i_cm_id;
>  	int ret =3D -EINVAL;
> =20
> -	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> +	/* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
> +	 * after every MR in use has been released.  So read them only if
> +	 * this MR is in use (an MR not in use has nothing to invalidate).
> +	 * Acquire: read them only after this check.
> +	 */
> +	if (smp_load_acquire(&frmr->fr_state) !=3D FRMR_IS_INUSE)
>  		goto out;
> =20
> -	if (frmr->fr_state !=3D FRMR_IS_INUSE)
> +	i_cm_id =3D ibmr->ic->i_cm_id;
> +	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
>  		goto out;
> =20
>  	while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <=3D 0) {
> @@ -301,7 +312,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
>  	s_wr->ex.invalidate_rkey =3D frmr->mr->rkey;
>  	s_wr->send_flags =3D IB_SEND_SIGNALED;
> =20
> +	/* The invalidation can complete and release the MR before
> +	 * ib_post_send() returns, and the shutdown could then free the QP
> +	 * that ib_post_send() is still using.  Count one more MR in use
> +	 * until it returns, so the shutdown keeps waiting.
> +	 */
> +	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
>  	ret =3D ib_post_send(i_cm_id->qp, s_wr, NULL);
> +	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
> +	    wq_has_sleeper(&rds_ib_ring_empty_wait))
> +		wake_up(&rds_ib_ring_empty_wait);
>  	if (unlikely(ret)) {
>  		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
>  		frmr->fr_inv =3D false;
> diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> index 71b57abb96c4..b4bab00f6ae2 100644
> --- a/net/rds/rdma.c
> +++ b/net/rds/rdma.c
> @@ -288,6 +288,35 @@ static int __rds_rdma_map(struct rds_sock *rs, struc=
t rds_get_mr_args *args,
> =20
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
> +	 *
> +	 * Check the state before counting as well: otherwise callers that
> +	 * keep retrying while the path is down could keep the count above
> +	 * zero and hold up the shutdown.
> +	 */
> +	if (cp && !need_odp) {
> +		if (!rds_conn_path_up(cp)) {
> +			trans_private =3D ERR_PTR(-ENODEV);
> +			goto get_mr_failed;
> +		}
> +		atomic_inc(&cp->cp_rdma_map_pending);
> +		/* The count must be visible before we read the state. */
> +		smp_mb__after_atomic();
> +		/* Acquire: if the path is up, its QP is fully set up. */
> +		if (atomic_read_acquire(&cp->cp_state) !=3D RDS_CONN_UP) {
> +			trans_private =3D ERR_PTR(-ENODEV);
> +			goto get_mr_done;
> +		}
> +	}
> +
>  	/* Obtain a transport specific MR. If this succeeds, the
>  	 * s/g list is now owned by the MR.
>  	 * Note that dma_map() implies that pending writes are
> @@ -296,7 +325,13 @@ static int __rds_rdma_map(struct rds_sock *rs, struc=
t rds_get_mr_args *args,
>  		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
>  		args->vec.addr, args->vec.bytes,
>  		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
> +get_mr_done:
> +	if (cp && !need_odp &&
> +	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
> +	    wq_has_sleeper(&cp->cp_waitq))
> +		wake_up_all(&cp->cp_waitq);
> =20
> +get_mr_failed:
>  	if (IS_ERR(trans_private)) {
>  		/* In ODP case, we don't GUP pages, so don't need
>  		 * to release anything.
> diff --git a/net/rds/rds.h b/net/rds/rds.h
> index f476168c904c..35cce56d88a3 100644
> --- a/net/rds/rds.h
> +++ b/net/rds/rds.h
> @@ -119,6 +119,7 @@ struct rds_conn_path {
> =20
>  	struct workqueue_struct	*cp_wq;
>  	atomic_t		cp_state;
> +	atomic_t		cp_rdma_map_pending;
>  	unsigned long		cp_send_gen;
>  	unsigned long		cp_flags;
>  	unsigned long		cp_reconnect_jiffies;

