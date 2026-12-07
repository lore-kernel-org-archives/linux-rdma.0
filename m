Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631446;
	b=u160fgzVygYs29yi8lVijqcm0uUyBcdh9zneTFasFSvUbObVRGf2FYuRQltUCqX9MRUC
	 tFs6Cx6pRYW8h+V6+ZmK1TT5QN/Q4WgiyQ9Pv3N/PXS84zVic4lTFOMAKzhqawBa1AJFc
	 A5yPJTdw5ZKgfD9zYYwoO9rEWDZiZxpx4bICOMuXWL8kXzM4G7d5KAYl+HZt/eDWFEg66
	 PafFnDFcVhyrtGEDGMe3shTOGa7tND+S+ZwS7O30zoZAcbzB774npX7/GPABT2XZXcA0Q
	 yfbPcAHNDTXuhn4VMZao1d46aVi/r5IsDBWTcQ41POMG+7M7zXuIQq6gORbyxf46CYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631446;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=sBBNl9njpYlhRsbZnd+BpnDqtcLAJ6QXq1uS2L21QIU=;
	b=qLSjtvv7Gr6qX+BIsCVSHGai58BoRh7x/vOH6QpFwfwQ1hLxsfqS82SuY9HQLbuJcjcm
	 c9RB4tJji6Of7C1L13wysQB1MxpbkqZ+vpaRMOHS8W1+jSVRXdnl9+rim+QXgfZX3OpXf
	 tb8SXYzCAX3uZbVCaqZHfBrkmyt98R1DtPUjyy4lkRSD3FirygcHxdcRFQEqH29THK0y7
	 Z3l/WGFfJWQv5/DnWA/BQe5/HhXWs3LeYgeS8lOEpo7V+JAi2+hfeqdX5wgEVyASBcwUh
	 6zDeuVY3/fATUu+0rEWA9AGH2TK37rwPHahZhfn2yUOSO2L7qK+9ePrT2qkyKE0KnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5wjaDnx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAFC606A31D;
	Mon,  7 Dec 2026 08:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5wjaDnx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4281C1F0093B;
	Mon,  7 Dec 2026 08:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631445;
	bh=sBBNl9njpYlhRsbZnd+BpnDqtcLAJ6QXq1uS2L21QIU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P5wjaDnxkSTplwB1BPbmG1xVEOAr+3r0cD9EYhAp8MzqsugTrdcPYUffGOn/Wxwcl
	 Xl1GKMp+MnoOg4RGBZf5SRj+o3xJy5dEj3ssrFHJAhEC5vvc/VKsgSHSkWCigW9VDv
	 B4a9d0/WN9EaiwCE6B3Kxa5vH9EVVn0XyPRA9W3amf7fkD2WwCWrCQAZ166npb35M1
	 O4vOZCRet2je/GOgtGHrSO8EVkrX6PsE1Q0dGCAdD7KVbwXjpzn2JIKEHqscEkZGni
	 Syr+77T9VHlKUKzAM2DrDVDgdbTpfk7aFq52hdyoRX0c79u2Lk7jYpuMNvXnGjfohp
	 VrTF6/oFSS1Vw==
Message-ID: <1cecd60a62106e4586f6c58ec1e1e2259ff3c219.camel@kernel.org>
Subject: Re: [PATCH net v2] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
From: Allison Henderson <achender@kernel.org>
To: Piyus Kedia <piyus@iiitd.ac.in>, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Santosh Shilimkar <ssantosh@kernel.org>, Avinash Repaka
 <avinash.repaka@oracle.com>,  linux-kernel@vger.kernel.org, Kapil Vaswani
 <kapil@presceralabs.ai>
Date: Mon, 07 Dec 2026 01:17:24 -0700
In-Reply-To: <20261201120335.3527546-1-piyus@iiitd.ac.in>
References: <20261201120335.3527546-1-piyus@iiitd.ac.in>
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

On Tue, 2026-12-01 at 17:33 +0530, Piyus Kedia wrote:
> rds_ib_conn_path_shutdown() frees the connection's rdma_cm_id and only
> clears ic->i_cm_id afterwards:
>=20
> 	rdma_destroy_id(ic->i_cm_id);
> 	if (ic->rds_ibdev)
> 		rds_ib_remove_conn(ic->rds_ibdev, conn);
> 	ic->i_cm_id =3D NULL;
>=20
> so between the free and the clear the field points at freed memory.  Both
> FRMR paths read it with nothing that excludes this teardown -
> rds_ib_get_mr() from sendmsg()'s RDS_CMSG_RDMA_MAP handling, and
> rds_ib_post_inv() from the MR pool flush - and the NULL test in
> rds_ib_post_inv() does not help, because the pointer is not NULL, it is
> dangling:
>=20
>   BUG: KASAN: slab-use-after-free in rds_ib_unreg_frmr+0x119/0x860
>   Read of size 8 at addr ffff888022d67010
>    rds_ib_unreg_frmr+0x119/0x860
>    rds_ib_flush_mr_pool+0x685/0x9f0
>    rds_ib_flush_mrs+0x57/0xc0
>    rds_release+0xc9/0x220
>    __sock_release+0x65/0x160
>=20
>   Allocated by task 37:
>    __rdma_create_id+0x48/0x4f0
>    __rdma_create_kernel_id+0x3c/0x80
>    rds_ib_conn_path_connect+0xfa/0x320
>=20
>   Freed by task 9508:
>    kfree+0x1c7/0x660
>    rds_ib_conn_path_shutdown+0xc2b/0xd30
>    rds_conn_shutdown+0x3ca/0x940
>=20
> The load and the NULL test that KASAN caught are in rds_ib_post_inv(),
> which the compiler inlines into rds_ib_unreg_frmr(), hence the frame.
>=20
> Clear ic->i_cm_id before destroying it, so a racing reader sees NULL
> rather than freed memory, and test the pointer in rds_ib_post_reg_frmr()
> the way rds_ib_post_inv() already does - it is the one FRMR site that
> dereferenced it without a test, and -ENODEV is what rds_ib_get_mr()
> already reports for the same condition, so __rds_rdma_map() starts a
> reconnect and rds_sendmsg() returns -EAGAIN.
>=20
> The readers hold no lock, so the store is WRITE_ONCE() and each reader
> takes a single READ_ONCE() snapshot; rds_ib_get_mr() was loading the
> field twice.  rds_ib_conn_path_connect() frees before clearing on both of
> its failure paths and gets the same treatment.
>=20
> This does not serialise the two sides: a reader that has already loaded a
> non-NULL pointer can still be preempted before using it.  Closing that
> would mean giving the registration path the exclusion the other users of
> ic->i_cm_id have, which is a larger change than this one.
>=20
> We found this with a syzkaller-based fuzzing harness driven by an AI tool=
.
>=20
> Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registrat=
ion mode")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20261128033737.467966-1-piyus@iiitd.ac.=
in/
> Suggested-by: Allison Henderson <achender@kernel.org>
> Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

Hi Piyus,

Thanks for the v2.  It looks like it has some sashiko findings, and at leas=
t wo of its
points should be fixed in v3, both straightforward:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201120335.3527546-=
1-piyus%40iiitd.ac.in

In rds_ib_conn_path_connect(), assign rdma_create_id() to the local cm_id a=
nd do the
IS_ERR() check on that, so only a valid pointer is ever stored in ic->i_cm_=
id. Today
a reader can see the ERR_PTR.  Then the store in rds_ib_cm_handle_connect()=
 should be
WRITE_ONCE() too.

The comment nits are worth picking up as well. The findings about the info =
visitors
in ib.c are pre-existing and not something this patch needs to solve.

The two high findings have one root cause: the FRMR posters aren't excluded=
 from
teardown. Your commit message already says this patch doesn't close that, a=
nd I'm
fine with it as a first step, so please keep that paragraph.

For the destroyed-QP crash you mentioned sending a separate fix for: what t=
he
registration path needs is a gate that shutdown waits on. The UEK tree has =
one you
can use as a model, and it has been on my backlog:

https://github.com/oracle/linux-uek/commit/81b038b57dee

That's a big commit, but the relevant part is cp_rdma_map_pending (in rdma.=
c, connection.c
and rds.h). rds_cmsg_rdma_map() increments the counter, then checks rds_con=
n_path_up()
and backs off if the path isn't up. rds_conn_shutdown() waits for the count=
er to reach
zero after moving the state out of UP and before calling the transport shut=
down.
Upstream would need to keep the rds_conn_connect_if_down() call when backin=
g off.
=20
You're welcome to pick that up as a separate patch if you like.  Note it co=
vers
registration only. The invalidate path in your KASAN trace needs a separate=
 change. If
you choose to pursue it, please reference the UEK commit in the commit mess=
age. If it's
more than you were looking to take on, that's fine too, just let me know an=
d I'll circle
back to it.=20
=20
Thanks!
Allison  =20

> ---
>=20
> Changes in v2, all from Allison Henderson's review of v1
> <https://lore.kernel.org/all/20261128033737.467966-1-piyus@iiitd.ac.in/>:
>=20
>  - the claim that the rxe "qp has been destroyed" crash comes from the fr=
eed
>    cm_id is gone from the commit message.  The review is right, as is the=
 same
>    point in the Sashiko review of v1 <sashiko-outbox-239301@kernel.org>:
>    rdma_destroy_qp() frees the QP inside ib_destroy_qp() and clears id.qp=
 only
>    afterwards, so that post went through a live cm_id and the new test he=
re does
>    not close it.  It needs its own fix, which I will send separately rath=
er than
>    keep the claim.
>  - "rds_ib_remove_conn() can sleep" is gone from the comment and the comm=
it
>    message.  It takes ib_nodev_conns_lock and rds_ibdev->spinlock and doe=
s a
>    kref put; nothing in it sleeps.  The reorder stands on the window itse=
lf,
>    however short it is.
>  - the load and the NULL test are rds_ib_post_inv()'s, not rds_ib_unreg_f=
rmr()'s.
>    The comment in rds_ib_conn_path_shutdown(), the new comment in
>    rds_ib_post_reg_frmr() and the commit message all name post_inv now, a=
nd the
>    message says why KASAN prints the other frame.
>  - WRITE_ONCE() for the store, and a single READ_ONCE() snapshot in each =
reader.
>    rds_ib_get_mr() was loading ic->i_cm_id twice; it takes one snapshot n=
ow.
>  - both failure paths of rds_ib_conn_path_connect() clear the field befor=
e the
>    free, the same way the shutdown path now does.
>  - rds_ib_post_reg_frmr() reports -ENODEV, not v1's -ECONNABORTED, so
>    __rds_rdma_map() calls rds_conn_connect_if_down() and rds_sendmsg() re=
turns
>    -EAGAIN and retries once the connection is back.
>  - Co-developed-by: added ahead of Kapil's Signed-off-by, which otherwise=
 read
>    as if he had handled the patch before its author.
>=20
> CONFLICT WITH net-next.  This targets net.  The CI on v1 reported a confl=
ict
> with commit 5b61d9aed8f6 ("net/rds: give cm_id->context a reference on it=
s
> connection") in net-next, and v2 still touches the same two regions: both
> failure paths of rds_ib_conn_path_connect().  Both should resolve as "kee=
p both
> sides" - clear ic->i_cm_id, then rdma_destroy_id(), then whatever that co=
mmit
> adds to the same path.  I do not have net-next here to build that merge, =
so
> the resolution above is its shape and not a tested one; happy to post a
> net-next version separately if that is easier to carry.
>=20
> Compile-tested on the base below with CONFIG_RDS_RDMA=3Dy: net/rds builds=
 clean
> and checkpatch --strict is quiet.
>=20
> Both reproducers are available on request; per security-bugs.rst they are=
 not
> posted.
>  net/rds/ib_cm.c   | 27 ++++++++++++++++++++-------
>  net/rds/ib_frmr.c | 19 +++++++++++++++++--
>  net/rds/ib_rdma.c |  7 ++++++-
>  3 files changed, 43 insertions(+), 10 deletions(-)
>=20
> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index 16bfeaaf3b97..1de3866b1ab6 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c
> @@ -978,6 +978,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp=
)
>  	struct sockaddr_storage src, dest;
>  	rdma_cm_event_handler handler;
>  	struct rds_ib_connection *ic;
> +	struct rdma_cm_id *cm_id;
>  	int ret;
> =20
>  	ic =3D conn->c_transport_data;
> @@ -994,7 +995,7 @@ int rds_ib_conn_path_connect(struct rds_conn_path *cp=
)
>  				     RDMA_PS_TCP, IB_QPT_RC);
>  	if (IS_ERR(ic->i_cm_id)) {
>  		ret =3D PTR_ERR(ic->i_cm_id);
> -		ic->i_cm_id =3D NULL;
> +		WRITE_ONCE(ic->i_cm_id, NULL);
>  		rdsdebug("rdma_create_id() failed: %d\n", ret);
>  		goto out;
>  	}
> @@ -1006,8 +1007,12 @@ int rds_ib_conn_path_connect(struct rds_conn_path =
*cp)
>  	ret =3D rdma_restrict_node_type(ic->i_cm_id, RDMA_NODE_IB_CA);
>  	if (ret) {
>  		rdsdebug("rdma_restrict_node_type() failed: %d\n", ret);
> -		rdma_destroy_id(ic->i_cm_id);
> -		ic->i_cm_id =3D NULL;
> +		/* Clear it before the free, as rds_ib_conn_path_shutdown()
> +		 * does: the readers below take no lock.
> +		 */
> +		cm_id =3D ic->i_cm_id;
> +		WRITE_ONCE(ic->i_cm_id, NULL);
> +		rdma_destroy_id(cm_id);
>  		goto out;
>  	}
> =20
> @@ -1047,8 +1052,9 @@ int rds_ib_conn_path_connect(struct rds_conn_path *=
cp)
>  	if (ret) {
>  		rdsdebug("addr resolve failed for cm id %p: %d\n", ic->i_cm_id,
>  			 ret);
> -		rdma_destroy_id(ic->i_cm_id);
> -		ic->i_cm_id =3D NULL;
> +		cm_id =3D ic->i_cm_id;
> +		WRITE_ONCE(ic->i_cm_id, NULL);
> +		rdma_destroy_id(cm_id);
>  	}
> =20
>  out:
> @@ -1077,6 +1083,7 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path=
 *cp)
>  {
>  	struct rds_connection *conn =3D cp->cp_conn;
>  	struct rds_ib_connection *ic =3D conn->c_transport_data;
> +	struct rdma_cm_id *cm_id;
>  	int err =3D 0;
> =20
>  	rdsdebug("cm %p pd %p cq %p %p qp %p\n", ic->i_cm_id,
> @@ -1178,7 +1185,14 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pat=
h *cp)
>  		if (ic->i_recvs)
>  			rds_ib_recv_clear_ring(ic);
> =20
> -		rdma_destroy_id(ic->i_cm_id);
> +		/* Clear the pointer before freeing what it points at, so a
> +		 * racing reader sees NULL instead of a dangling pointer.
> +		 * rds_ib_post_inv() and rds_ib_get_mr() read ic->i_cm_id
> +		 * without holding anything that excludes this teardown.
> +		 */
> +		cm_id =3D ic->i_cm_id;
> +		WRITE_ONCE(ic->i_cm_id, NULL);
> +		rdma_destroy_id(cm_id);
> =20
>  		/*
>  		 * Move connection back to the nodev list.
> @@ -1186,7 +1200,6 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path=
 *cp)
>  		if (ic->rds_ibdev)
>  			rds_ib_remove_conn(ic->rds_ibdev, conn);
> =20
> -		ic->i_cm_id =3D NULL;
>  		ic->i_pd =3D NULL;
>  		ic->i_send_cq =3D NULL;
>  		ic->i_recv_cq =3D NULL;
> diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
> index 8397aa4a17ac..1fd7837dd53b 100644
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
> @@ -164,7 +165,21 @@ static int rds_ib_post_reg_frmr(struct rds_ib_mr *ib=
mr)
>  			IB_ACCESS_REMOTE_WRITE;
>  	reg_wr.wr.send_flags =3D IB_SEND_SIGNALED;
> =20
> -	ret =3D ib_post_send(ibmr->ic->i_cm_id->qp, &reg_wr.wr, NULL);
> +	/* Test it the way rds_ib_post_inv() does: the teardown clears
> +	 * ic->i_cm_id and nothing here excludes it.  -ENODEV is what
> +	 * rds_ib_get_mr() reports for the same condition, and
> +	 * __rds_rdma_map() turns that into rds_conn_connect_if_down() and
> +	 * rds_sendmsg() into -EAGAIN, so the caller retries once the
> +	 * connection is back.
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
> @@ -270,7 +285,7 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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
>=20
> base-commit: 639a75a3539f621e4437ffeec7ab51bf8a1fb170

