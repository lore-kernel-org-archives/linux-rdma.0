Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228915;
	b=j9TzHr1smEZCl6tURsWB4U9whUQo8IWzyqEavsNcHmYqBkxihHeL2ruA/FhXbC3/6uHF
	 XPVBOW87b5rQOxEe6rcc5HcVyLqn7VFNWf2XLU40DVfNBmDdT1RxkwPqTKdmXZrSJgk+R
	 3BDg9AQhJunANmJlIbLO/9XsOs6u7CqaL77YqPazLkdYrepV7SfqxRf71jC7LGDFp97hk
	 YwK79jNVYs9Ste/m3EJ/8kHfeKFhS74z7y5Qh33csIp9AsJpqdpQX5DrjAy4upZybk1he
	 ITbWttSZ1NTnskfel517QaDU1zOpj36IQtyO8bcBPdXtiIn2nzwuVN0OSLA+dAWFerQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228915;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=+usKUwCNYoDPd0uhjKSALs5dkaNqzHCA+Zxs/qhjam4=;
	b=y0vLTb9Fcidf/YtBtmYNn5r/7/tyJ24vOYcC+pE6x8mhxl69GnZYOlrpF0JPCv3IDzM4
	 nC4Q1qQLcbm5cEZqF7c5lXsZRTsQuBpEu3eAMM3rCbHXiFfkZ5cs4OMMVJXbHKgQ3K/b1
	 HMNuU1BNvsk0l4/a1IpaOgcY1T9WVVjyDDL8rITv25wGHBzkFXOnqpINtGKnbeE15bYmr
	 HC+lvubHzM0Tp3EhkrPHrn0T2VuumtPFfRo2oF4MsBwo7AiRo4+7jSJleiqOZ7W1kXkWa
	 u6TJ59mYnmt1d50voUt/yujY4s40KMXqIirerPtSwP4ETHR7QIfRxvzJOrgcYydTgrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY6Xb+Rp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B22B606A32F;
	Mon, 14 Dec 2026 06:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY6Xb+Rp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858C11F01563;
	Mon, 14 Dec 2026 06:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228915;
	bh=+usKUwCNYoDPd0uhjKSALs5dkaNqzHCA+Zxs/qhjam4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CY6Xb+RpBqKTHJbXapCKNFQ/Z1VW6pruf42k/AquZNIs1tOszYDkfCfxWUjVm7128
	 mRloDO2opaseEHODFhR3SvMJQREl5D6L3+JxdIktwt0PZ2uQTGN/YrGCn0l04we65W
	 jBEEiInJeVD4pYa4f+iRhxD0Nyl2pxK9zUx1FzuNOIo/S0PGvheFQiX/KJcGlLVKKa
	 JWs5u+rJ4k6oGlEwqRFL5QLqeh1s1eC6mOjM0uFQBvf+lJb14BIe7CLMjAK1pMBBgk
	 BFAPxnLjdXtaCXYjMc/kMfu17917uh3XdGsjxFeL3ziawUiUsibHldOzD2av1uL4Kf
	 YaFLPnCpGy/jw==
Message-ID: <d3fd994ae22d8c92f8c571165b192aebc2115214.camel@kernel.org>
Subject: Re: [PATCH net v4] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
From: Allison Henderson <achender@kernel.org>
To: netdev-bot+sashiko@kernel.org, piyus@iiitd.ac.in
Cc: jgg@ziepe.ca, leon@kernel.org, davem@davemloft.net, edumazet@kernel.org,
  kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 linux-rdma@vger.kernel.org,  netdev@vger.kernel.org, horms@kernel.org,
 rds-devel@oss.oracle.com,  ssantosh@kernel.org, avinash.repaka@oracle.com,
 linux-kernel@vger.kernel.org,  kapil@presceralabs.ai
Date: Sun, 13 Dec 2026 23:15:13 -0700
In-Reply-To: <179709341270.3148.1046200164678046956@kernel.org>
References: <20261208162436.291968-1-piyus@iiitd.ac.in>
	 <179709341270.3148.1046200164678046956@kernel.org>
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

On Sat, 2026-12-12 at 16:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 2 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The patch is tagged Fixes:/Cc: stable for the KASAN slab-use-
>   after-free reached through rds_release -> rds_ib_flush_mrs ->=E2=80=A6
> - [Medium] The NULL test that this patch adds to rds_ib_post_reg_frmr()
>   does not keep ib_post_send() off a NULL QP.
> - [Medium] The patch builds a lockless publish/consume scheme for
>   ic->i_cm_id: WRITE_ONCE() in rds_ib_conn_path_connect() (ib_cm.c:1005)=
=E2=80=A6
>=20
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch's
>   clear-before-free scheme does nothing for two other unlocked readers=E2=
=80=A6
>=20
> --
>=20
> net/rds: do not leave ic->i_cm_id pointing at a freed cm_id
>=20
> This patch adds rdma_destroy_id_and_clear(), which clears the caller's
> cm_id pointer under the id's handler_mutex before destroying it. RDS now
> uses it wherever it destroys ic->i_cm_id. The FRMR paths take a single
> READ_ONCE() snapshot of ic->i_cm_id, and rds_ib_post_reg_frmr() gains a
> NULL test. The target is a KASAN slab-use-after-free reached through
> rds_release()->rds_ib_flush_mrs().
>=20
> > diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> > index 16bfeaaf3b974..8ed802aaa463b 100644
> > --- a/net/rds/ib_cm.c
> > +++ b/net/rds/ib_cm.c
>=20
> [ ... ]
>=20
> > @@ -990,24 +991,27 @@ int rds_ib_conn_path_connect(struct rds_conn_path=
 *cp)
> >  	else
> >  #endif
> >  		handler =3D rds_rdma_cm_event_handler;
> > -	ic->i_cm_id =3D rdma_create_id(&init_net, handler, conn,
> > -				     RDMA_PS_TCP, IB_QPT_RC);
> > -	if (IS_ERR(ic->i_cm_id)) {
> > -		ret =3D PTR_ERR(ic->i_cm_id);
> > -		ic->i_cm_id =3D NULL;
> > +	cm_id =3D rdma_create_id(&init_net, handler, conn,
> > +			       RDMA_PS_TCP, IB_QPT_RC);
> > +	if (IS_ERR(cm_id)) {
> > +		ret =3D PTR_ERR(cm_id);
> >  		rdsdebug("rdma_create_id() failed: %d\n", ret);
> >  		goto out;
> >  	}
> > +	/* Publish only a valid cm_id: the FRMR paths in ib_rdma.c and
> > +	 * ib_frmr.c read ic->i_cm_id without a lock and test it for NULL
> > +	 * only, so they must never see an error pointer.
> > +	 */
> > +	WRITE_ONCE(ic->i_cm_id, cm_id);
>=20
> [Severity: Medium]
>=20
> The comment here says lockless readers consume ic->i_cm_id. Is
> WRITE_ONCE() enough to publish the new cm_id to them?
>=20
> __rdma_create_id() initializes the object: kzalloc zeroes ->qp, then a
> series of plain stores follow. Only the IS_ERR() test sits between that
> and this store, and WRITE_ONCE() gives no store-store ordering.
>=20
> On arm64 or POWER, rds_ib_get_mr() running on another CPU could see the
> new pointer before the zeroing of ->qp is visible:
>=20
>     i_cm_id =3D ic ? READ_ONCE(ic->i_cm_id) : NULL;
>     if (!i_cm_id || !i_cm_id->qp) {
>=20
> It would then treat stale slab contents as a non-NULL qp. From there it
> would continue into
> rds_ib_reg_frmr()->rds_ib_map_frmr()->rds_ib_post_reg_frmr()->ib_post_sen=
d().
> rds_ib_get_mr() is reachable from sendmsg/setsockopt without a
> connection state check, so it can run while the connection is in
> RDS_CONN_CONNECTING.
>=20
> rds_ib_cm_handle_connect() uses the same unordered store.
>=20
> Should these use smp_store_release() or rcu_assign_pointer(), paired
> with an acquire or dependency-ordered load? This is speculative, because
> a lot of code in __rdma_create_id() runs before the publish.

I think sashiko is correct here. If you respin as the shortened patch descr=
ibed
in the v4 thread, this complaint will likely come back with it. smp_store_r=
elease()
at the two publish sites should take care of it.

Thanks for working on this!
Allison

>=20
> [ ... ]
>=20
> > @@ -1178,7 +1181,16 @@ void rds_ib_conn_path_shutdown(struct rds_conn_p=
ath *cp)
> >  		if (ic->i_recvs)
> >  			rds_ib_recv_clear_ring(ic);
> > =20
> > -		rdma_destroy_id(ic->i_cm_id);
> > +		/* Clear the pointer before freeing what it points at, so a
> > +		 * reader that loads it from here on sees NULL instead of a
> > +		 * dangling pointer.  rds_ib_get_mr(), rds_ib_post_reg_frmr()
> > +		 * and rds_ib_post_inv() read ic->i_cm_id without holding
> > +		 * anything that excludes this teardown, so a reader that
> > +		 * loaded it just before can still use it after the free.
> > +		 * The CM event handler sees no change: for this id it runs
> > +		 * entirely before the clear or not at all.
> > +		 */
> > +		rdma_destroy_id_and_clear(&ic->i_cm_id);
>=20
> [Severity: High]
>=20
> This is tagged Fixes: and Cc: stable for the KASAN report in
> rds_ib_unreg_frmr(). Does it close the use-after-free, or only make the
> window smaller?
>=20
> rds_ib_get_mr(), rds_ib_post_reg_frmr() and rds_ib_post_inv() each take
> a READ_ONCE() snapshot and then dereference ->qp. None of them takes
> id_priv->handler_mutex or anything else that this teardown takes.
>=20
> A reader that loads a non-NULL pointer and is then preempted can still
> dereference the cm_id after _destroy_id() has freed id_priv. Both paths
> are preemptible: the flush path runs under pool->flush_lock (a mutex),
> and the get_mr path runs from sendmsg/setsockopt.
>=20
> The KASAN read was at offset 0x10. That is ->qp, the field these readers
> still load from the snapshot.
>=20
> The QP lifetime also looks uncovered. Earlier in this same function:
>=20
>     if (ic->i_cm_id->qp)
>         rdma_destroy_qp(ic->i_cm_id);
>=20
> and rdma_destroy_qp() does:
>=20
>     mutex_lock(&id_priv->qp_mutex);
>     ib_destroy_qp(id_priv->id.qp);
>     id_priv->id.qp =3D NULL;
>     mutex_unlock(&id_priv->qp_mutex);
>=20
> This happens well before ic->i_cm_id is cleared, under a mutex the RDS
> readers never take.
>=20
> rds_ib_post_reg_frmr() can still run after
> rds_ib_conn_path_shutdown_check_wait() has passed. RDS_IN_XMIT does not
> cover __rds_rdma_map(), and the reader only adjusts i_fastreg_wrs and
> i_fastreg_inuse_count after check_wait has sampled them.
>=20
> Can such a reader pass the new !i_cm_id->qp test and then call
> ib_post_send() on a freed QP?
>=20
> The changelog acknowledges the first race. However, the kernel-doc for
> the new exported rdma_destroy_id_and_clear() says:
>=20
>     Code that reads *idp without a lock sees NULL from then
>     on rather than a pointer to freed memory.
>=20
> That only holds for loads made after the clear.
>=20
> Does the stable fix need real exclusion between the FRMR paths and
> teardown? That could be a lock, or an SRCU-style grace period before the
> QP and the cm_id are freed.
>=20
> > =20
> >  		/*
> >  		 * Move connection back to the nodev list.
> > @@ -1186,7 +1198,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pa=
th *cp)
> >  		if (ic->rds_ibdev)
> >  			rds_ib_remove_conn(ic->rds_ibdev, conn);
> > =20
> > -		ic->i_cm_id =3D NULL;
> >  		ic->i_pd =3D NULL;
> >  		ic->i_send_cq =3D NULL;
> >  		ic->i_recv_cq =3D NULL;
>=20
> [Severity: High]
>=20
> This is a pre-existing issue, not one introduced by this patch. The
> clear-before-free scheme doesn't help two other unlocked readers of
> ic->i_cm_id, and the new comment above doesn't list them.
>=20
> rds_ib_conn_info_visitor() in net/rds/ib.c runs from
> getsockopt(RDS_INFO_IB_CONNECTIONS) through rds_for_each_conn_info(),
> which only holds rcu_read_lock():
>=20
>     if (rds_conn_state(conn) =3D=3D RDS_CONN_UP) {
>         struct rds_ib_device *rds_ibdev;
>=20
>         rdma_read_gids(ic->i_cm_id, (union ib_gid *)&iinfo->src_gid,
>                        (union ib_gid *)&iinfo->dst_gid);
>=20
>         rds_ibdev =3D ic->rds_ibdev;
>         ...
>         iinfo->max_send_sge =3D rds_ibdev->max_sge;
>=20
> rds6_ib_conn_info_visitor() has the same pattern.
>=20
> rds_conn_shutdown() can move the path out of RDS_CONN_UP right after
> that check and then run rds_ib_conn_path_shutdown(). There,
> rdma_destroy_id_and_clear() frees the cm_id and sets ic->i_cm_id to
> NULL, and rds_ib_remove_conn() sets ic->rds_ibdev to NULL. No
> synchronize_rcu() runs before either of these.
>=20
> Can the visitor then pass NULL or a freed cm_id to rdma_read_gids(), and
> dereference a NULL rds_ibdev? rds_info_getsockopt() has no capability
> check, so any local user can reach this.
>=20
> Should these visitors be covered too, or at least named in the comment?
>=20
> > diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> > index 8397aa4a17ac8..358916c07c9c7 100644
> > --- a/net/rds/ib_frmr.c
> > +++ b/net/rds/ib_frmr.c
>=20
> [ ... ]
>=20
> > @@ -164,7 +165,22 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *=
ibmr)
> >  			IB_ACCESS_REMOTE_WRITE;
> >  	reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> > =20
> > -	ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
>=20
> [ ... ]
>=20
> > +	i_cm_id =3D READ_ONCE(ibmr->ic->i_cm_id);
> > +	if (!i_cm_id || !i_cm_id->qp) {
> > +		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
> > +		ret =3D -ENODEV;
> > +		goto out_inc;
> > +	}
> > +
> > +	ret =3D ib_post_send(i_cm_id->qp, &reg_wr.wr, NULL);
>=20
> [Severity: Medium]
>=20
> i_cm_id->qp is loaded once for the test and again for ib_post_send().
>=20
> rds_ib_conn_path_shutdown() calls rdma_destroy_qp() while ic->i_cm_id is
> still published. rdma_destroy_qp() frees the QP and then sets id->qp to
> NULL under qp_mutex, which this path doesn't hold.
>=20
> Can the test pass and the reload then return NULL, so that
> ib_post_send() dereferences qp->device? The reload could also return the
> freed QP.
>=20
> rds_ib_post_inv() has the same check and reload, with the i_fastreg_wrs
> spin loop in between:
>=20
>     if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
>         goto out;
>     ...
>     ret =3D ib_post_send(i_cm_id->qp, s_wr, NULL);
>=20
> The rds_ib_get_mr() change snapshots ic->i_cm_id because "the teardown
> can clear ic->i_cm_id between two loads of it". Yet ->qp, which the same
> teardown clears earlier, is still loaded twice in both functions.
>=20
> Before this patch the post had no check at all, so this isn't a new
> crash. Still, the new test doesn't keep ib_post_send() away from a NULL
> QP, which is what the changelog's "rds_ib_post_reg_frmr() gets the NULL
> test" suggests.
>=20

