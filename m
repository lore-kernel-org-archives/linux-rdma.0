Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228500;
	b=jf9opPO5m2+aLjYOuHSV03EpgEAqVJNWupTsKEN7s0DLNp/U73FDc75jamjqkrLtxsct
	 qATwAVnhuM/xmnHbFSakI/9wIJcbvdc9IqKZyCuucSiww6aiaoBzyiob7q4JZLLgNVEaI
	 16W9D7/R7qUQUuoToG0xk2et4/fsvCzLJOvu5tAlmIDTNV+ZCsUl5165NkGCczMhwhH5C
	 kH8o+1GM3lwlZdEjCHx3G2ktN7pmOI5jbBBdG5tA2FJ8IlOyTbD+/cTokU/vSP9W++Zv1
	 EqSgoO+DTBT6iuu4fl1x9PE+tLjuJIoggJsZI52mOgyL0JFlppJWncngJuHZYK9F13A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228500;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=AxePjaoFl7CbxoKOdioeWbatSGkCqDWCtxOU6YYk8Ic=;
	b=zzvMt6m55Cx3YPLNHbg0yy7QpcC+ybGf9QWqnfiTuAZoNODBMz/DII+XVMQaedMochiP
	 4lz2avbnUceoIPajK4bU7Y265Obn7kmTV7HQjcEciPKgTc9hRn7GEi7nUOqi/5UJOlVJW
	 nj4hfTTJGPc4ToV5xhTqmmEUvVToh+noNWAMAGtMqFijOajAG27DPwfO+eNGvB3cDi/Ki
	 Y0Vp7zAr5BA7yx9OoIp7q3yVxyJaOn++GIHC/NRooLMorWAeFcaFCKdi0Jq/HKwpZpvmz
	 hfRV1z7bukY3LmbM4laT5DeH/NsK6WyxGpUbiwoaj7mu4jLwb6PJsJRW0tquY0/nvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JAPTxiE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C47606A31D;
	Mon, 14 Dec 2026 06:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAPTxiE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5321F00936;
	Mon, 14 Dec 2026 06:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228499;
	bh=AxePjaoFl7CbxoKOdioeWbatSGkCqDWCtxOU6YYk8Ic=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JAPTxiE/pSGsyEdNT+tVbJm9hnYCB/tt+5+q72TOVJr6uFxIfo1eVSb+VBZ9vbLkh
	 DoDHph+nv3hvI5K9T2hojC/XlRN+mLvuxzytf0mM1VaEYfT1H+aKyyTOrl9BPa3jRS
	 ramH0xbPqwyFjJnCVIYA+naYFTDlzv0qPhtd68B8ax3js9iBjYG4+wRlDkdHGEa607
	 s+IQmEpsZ561aQ5262wjBURnSJDwQyJOie9Z8ZRKNPKCLC5Wk+XiJ6zhM/mpSvNBhY
	 tTZHjx/IoJTwnEiC+RSqS9Fn6a4NZR/UHzUQueI8DQ7B4P5h/27PQ+Z5QrGEhelxCc
	 pkdXB5la128aA==
Message-ID: <a9eac73f68a39731e3b158bd1d5c7f9d6b7bdfcf.camel@kernel.org>
Subject: Re: [PATCH net v4] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
From: Allison Henderson <achender@kernel.org>
To: Piyus Kedia <piyus@iiitd.ac.in>, Jason Gunthorpe <jgg@ziepe.ca>, Leon
 Romanovsky <leon@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 linux-rdma@vger.kernel.org, netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, rds-devel@oss.oracle.com, Santosh
 Shilimkar <ssantosh@kernel.org>, Avinash Repaka
 <avinash.repaka@oracle.com>,  linux-kernel@vger.kernel.org, Kapil Vaswani
 <kapil@presceralabs.ai>
Date: Sun, 13 Dec 2026 23:08:18 -0700
In-Reply-To: <20261208162436.291968-1-piyus@iiitd.ac.in>
References: <20261208162436.291968-1-piyus@iiitd.ac.in>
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

On Tue, 2026-12-08 at 21:54 +0530, Piyus Kedia wrote:
> rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and clears
> ic->i_cm_id only afterwards, so in between the field points at freed
> memory.  rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv()
> read it with nothing that excludes the teardown, and rds_ib_post_inv()'s
> NULL test does not catch a dangling pointer:
>=20
>   BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
>   Read of size 8 at addr ffff888022d67010
>    rds_ib_flush_mr_pool+0x685/0x9f0
>    rds_ib_flush_mrs+0x57/0xc0
>    rds_release+0xc9/0x220
>=20
> Clearing it before the free is not enough on its own: the CM event
> handler tells rdma_cm whether to destroy the id by comparing it with
> ic->i_cm_id, so a handler running during the teardown would see it
> cleared and have rdma_cm destroy the id the teardown destroys too.  Add
> rdma_destroy_id_and_clear(), which clears the caller's pointer under the
> id's handler_mutex, in the same hold that stops further callbacks, and us=
e
> it wherever RDS destroys ic->i_cm_id.  The FRMR readers take one
> READ_ONCE() snapshot, rds_ib_post_reg_frmr() gets the NULL test and
> returns -ENODEV like rds_ib_get_mr(), and a new cm_id is published only
> after its IS_ERR() test.
>=20
> This does not serialise the two sides: a reader that has already loaded a
> non-NULL pointer can still be preempted before using it.  Closing that
> would mean giving the registration path the exclusion the other users of
> ic->i_cm_id have, which is a larger change than this one.
>=20
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>=20
> Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registrat=
ion mode")
> Cc: stable@vger.kernel.org
> Suggested-by: Allison Henderson <achender@kernel.org>
> Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> v4: the Sashiko review of v3 - a CM handler running during the teardown
> could see ic->i_cm_id cleared and have rdma_cm destroy the id twice.  It
> is now cleared by a new rdma_destroy_id_and_clear(), under the id's
> handler_mutex.  One patch for now; I can split out the rdma_cm part.
> v3: https://lore.kernel.org/r/20261207121006.2416725-1-piyus@iiitd.ac.in/
> Tested with KASAN and lockdep on rxe: with debug-only delays forcing the
> review's sequence, v3 hit KASAN in _destroy_id() in 2 of 2 runs and v4 in
> 0 of 2; v4 also ran the v1 reproducer's 600 s connection-drop loop clean.
>=20
>  drivers/infiniband/core/cma.c | 11 ++++++++++
>  include/rdma/rdma_cm.h        | 14 +++++++++++++
>  net/rds/ib_cm.c               | 39 ++++++++++++++++++++++-------------
>  net/rds/ib_frmr.c             | 20 ++++++++++++++++--
>  net/rds/ib_rdma.c             |  7 ++++++-
>  5 files changed, 74 insertions(+), 17 deletions(-)
>=20
> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.=
c
> index 337a49d1acf7..d3ced8c4e823 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c
> @@ -2126,6 +2126,17 @@ void rdma_destroy_id(struct rdma_cm_id *id)
>  }
>  EXPORT_SYMBOL(rdma_destroy_id);
> =20
> +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp)
> +{
> +	struct rdma_id_private *id_priv =3D
> +		container_of(*idp, struct rdma_id_private, id);
> +
> +	mutex_lock(&id_priv->handler_mutex);
> +	WRITE_ONCE(*idp, NULL);
> +	destroy_id_handler_unlock(id_priv);
> +}
> +EXPORT_SYMBOL(rdma_destroy_id_and_clear);
> +

Hi Piyus,

Thanks for sticking with this.  I missed that clearing ic->i_cm_id
before rdma_destroy_id() breaks the ownership check in
rds_ib_cm_initiate_connect().  The new helper does fix that, but I'd
rather RDS not need a special rdma_destroy_id() variant in the RDMA
core, and I think the exclusion work makes the reorder unnecessary
anyway.

If you're still working on the map pending gate for the registration
side, I think the invalidate side then only needs a small change in
rds_ib_post_inv(): test fr_state before loading ic->i_cm_id instead of
after.  Shutdown waits for i_fastreg_inuse_count to reach zero before
it destroys anything, so an MR that is still FRMR_IS_INUSE should mean
the cm_id is still live, and one that isn't never needs to look at it.
I haven't tested that, but your forced-delay setup should be able to
confirm it.

That would shrink this patch down to the RDS-local changes: publishing
the cm_id only after the IS_ERR() check in rds_ib_conn_path_connect(),
and the checks in rds_ib_get_mr() and rds_ib_post_reg_frmr(), which I
think are worth having either way.  The KASAN trace and the
Fixes/stable tags would then go with the patches that close the race.

Thanks!
Allison

pw-bot: cr

>  static int cma_rep_recv(struct rdma_id_private *id_priv)
>  {
>  	int ret;
> diff --git a/include/rdma/rdma_cm.h b/include/rdma/rdma_cm.h
> index d639ff889e64..346c7b9b86fc 100644
> --- a/include/rdma/rdma_cm.h
> +++ b/include/rdma/rdma_cm.h
> @@ -168,6 +168,20 @@ struct rdma_cm_id *rdma_create_user_id(rdma_cm_event=
_handler event_handler,
>    */
>  void rdma_destroy_id(struct rdma_cm_id *id);
> =20
> +/**
> + * rdma_destroy_id_and_clear - Destroys an RDMA identifier and clears th=
e
> + *   caller's pointer to it.
> + *
> + * @idp: Where the caller keeps the identifier.
> + *
> + * *idp is set to NULL under the identifier's handler lock, in the same
> + * critical section that stops further event callbacks: an event handler=
 for
> + * the identifier has either returned before the pointer is cleared or i=
s
> + * not called again.  Code that reads *idp without a lock sees NULL from=
 then
> + * on rather than a pointer to freed memory.
> + */
> +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp);
> +
>  /**
>   * rdma_restrict_node_type - Restrict an RDMA identifier to specific
>   *   RDMA device node type.
> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index 16bfeaaf3b97..8ed802aaa463 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c
> @@ -901,7 +901,7 @@ int rds_ib_cm_handle_connect(struct rdma_cm_id *cm_id=
,
>  	BUG_ON(cm_id->context);
>  	BUG_ON(ic->i_cm_id);
> =20
> -	ic->i_cm_id =3D cm_id;
> +	WRITE_ONCE(ic->i_cm_id, cm_id);
>  	cm_id->context =3D conn;
> =20
>  	/* We got halfway through setting up the ib_connection, if we
> @@ -978,6 +978,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp=
)
>  	struct sockaddr_storage src, dest;
>  	rdma_cm_event_handler handler;
>  	struct rds_ib_connection *ic;
> +	struct rdma_cm_id *cm_id;
>  	int ret;
> =20
>  	ic =3D conn->c_transport_data;
> @@ -990,24 +991,27 @@ int rds_ib_conn_path_connect(struct rds_conn_path *=
cp)
>  	else
>  #endif
>  		handler =3D rds_rdma_cm_event_handler;
> -	ic->i_cm_id =3D rdma_create_id(&init_net, handler, conn,
> -				     RDMA_PS_TCP, IB_QPT_RC);
> -	if (IS_ERR(ic->i_cm_id)) {
> -		ret =3D PTR_ERR(ic->i_cm_id);
> -		ic->i_cm_id =3D NULL;
> +	cm_id =3D rdma_create_id(&init_net, handler, conn,
> +			       RDMA_PS_TCP, IB_QPT_RC);
> +	if (IS_ERR(cm_id)) {
> +		ret =3D PTR_ERR(cm_id);
>  		rdsdebug("rdma_create_id() failed: %d\n", ret);
>  		goto out;
>  	}
> +	/* Publish only a valid cm_id: the FRMR paths in ib_rdma.c and
> +	 * ib_frmr.c read ic->i_cm_id without a lock and test it for NULL
> +	 * only, so they must never see an error pointer.
> +	 */
> +	WRITE_ONCE(ic->i_cm_id, cm_id);
> =20
>  	/* rds_ib_laddr_check() only vouched for the local address being
>  	 * on an IB device; the address resolution below picks the device
>  	 * on its own, so restrict it to the same kind.
>  	 */
> -	ret =3D rdma_restrict_node_type(ic->i_cm_id, RDMA_NODE_IB_CA);
> +	ret =3D rdma_restrict_node_type(cm_id, RDMA_NODE_IB_CA);
>  	if (ret) {
>  		rdsdebug("rdma_restrict_node_type() failed: %d\n", ret);
> -		rdma_destroy_id(ic->i_cm_id);
> -		ic->i_cm_id =3D NULL;
> +		rdma_destroy_id_and_clear(&ic->i_cm_id);
>  		goto out;
>  	}
> =20
> @@ -1045,10 +1049,9 @@ int rds_ib_conn_path_connect(struct rds_conn_path =
*cp)
>  				(struct sockaddr *)&dest,
>  				RDS_RDMA_RESOLVE_TIMEOUT_MS);
>  	if (ret) {
> -		rdsdebug("addr resolve failed for cm id %p: %d\n", ic->i_cm_id,
> +		rdsdebug("addr resolve failed for cm id %p: %d\n", cm_id,
>  			 ret);
> -		rdma_destroy_id(ic->i_cm_id);
> -		ic->i_cm_id =3D NULL;
> +		rdma_destroy_id_and_clear(&ic->i_cm_id);
>  	}
> =20
>  out:
> @@ -1178,7 +1181,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pat=
h *cp)
>  		if (ic->i_recvs)
>  			rds_ib_recv_clear_ring(ic);
> =20
> -		rdma_destroy_id(ic->i_cm_id);
> +		/* Clear the pointer before freeing what it points at, so a
> +		 * reader that loads it from here on sees NULL instead of a
> +		 * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_frmr()
> +		 * and rds_ib_post_inv() read ic->i_cm_id without holding
> +		 * anything that excludes this teardown, so a reader that
> +		 * loaded it just before can still use it after the free.
> +		 * The CM event handler sees no change: for this id it runs
> +		 * entirely before the clear or not at all.
> +		 */
> +		rdma_destroy_id_and_clear(&ic->i_cm_id);
> =20
>  		/*
>  		 * Move connection back to the nodev list.
> @@ -1186,7 +1198,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path=
 *cp)
>  		if (ic->rds_ibdev)
>  			rds_ib_remove_conn(ic->rds_ibdev, conn);
> =20
> -		ic->i_cm_id =3D NULL;
>  		ic->i_pd =3D NULL;
>  		ic->i_send_cq =3D NULL;
>  		ic->i_recv_cq =3D NULL;
> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index 8397aa4a17ac..358916c07c9c 100644
> --- a/net/rds/ib_frmr.c
> +++ b/net/rds/ib_frmr.c
> @@ -123,6 +123,7 @@ static void rds_ib_free_frmr(struct rds_ib_mr *ibmr, =
bool drop)
>  static int rds_ib_post_reg_frmr(struct rds_ib_mr *ibmr)
>  {
>  	struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> +	struct rdma_cm_id *i_cm_id;
>  	struct ib_reg_wr reg_wr;
>  	int ret, off =3D 0;
> =20
> @@ -164,7 +165,22 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *ib=
mr)
>  			IB_ACCESS_REMOTE_WRITE;
>  	reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> =20
> -	ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> +	/* Test it the way rds_ib_post_inv() does.  This catches a teardown
> +	 * that has already cleared ic->i_cm_id; it does not exclude one in
> +	 * progress, which can still destroy the QP or the cm_id under this
> +	 * post.  -ENODEV is what rds_ib_get_mr() reports for the same
> +	 * condition, and __rds_rdma_map() turns that into
> +	 * rds_conn_connect_if_down() and rds_sendmsg() into -EAGAIN, so the
> +	 * caller retries once the connection is back.
> +	 */
> +	i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> +	if (!i_cm_id || !i_cm_id->qp) {
> +		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
> +		ret =3D -ENODEV;
> +		goto out_inc;
> +	}
> +
> +	ret =3D ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
>  	if (unlikely(ret)) {
>  		/* Failure here can be because of -ENOMEM as well */
>  		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
> @@ -270,7 +286,7 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
>  {
>  	struct ib_send_wr *s_wr;
>  	struct rds_ib_frmr *frmr =3D &ibmr->u.frmr;
> -	struct rdma_cm_id *i_cm_id =3D ibmr->ic->i_cm_id;
> +	struct rdma_cm_id *i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
>  	int ret =3D -EINVAL;
> =20
>  	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
> diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
> index db7e92e7bd29..b85486734a4b 100644
> --- a/net/rds/ib_rdma.c
> +++ b/net/rds/ib_rdma.c
> @@ -549,6 +549,7 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsigned =
long nents,
>  	struct rds_ib_device *rds_ibdev;
>  	struct rds_ib_mr *ibmr =3D NULL;
>  	struct rds_ib_connection *ic =3D NULL;
> +	struct rdma_cm_id *i_cm_id;
>  	int ret;
> =20
>  	rds_ibdev =3D rds_ib_get_device(rs->rs_bound_addr.s6_addr32[3]);
> @@ -604,7 +605,11 @@ void *rds_ib_get_mr(struct scatterlist *sg, unsigned=
 long nents,
> =20
>  	if (conn) {
>  		ic =3D conn->c_transport_data;
> -		if (!ic || !ic->i_cm_id || !ic->i_cm_id->qp) {
> +		/* One snapshot: the teardown can clear ic->i_cm_id between
> +		 * two loads of it.
> +		 */
> +		i_cm_id =3D ic ? READ_ONCE(ic->i_cm_id) : NULL;
> +		if (!i_cm_id || !i_cm_id->qp) {
>  			ret =3D -ENODEV;
>  			goto out;
>  		}

