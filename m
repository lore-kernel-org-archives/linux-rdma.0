Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125850;
	b=0yDwQAJ1EV/g3mmQdkWhfbwIQfI+DoAkIwUJXcptCCXPmnMIUG+0S91MNLKha1T3Br73
	 NHdZ7UCuPd10A9uLT8QB/rt6d3he/cMjzTGfjx9cflKsESG2u/BSJqMWZbp7mjUQxYaZ+
	 q3+HKihj3WHHX4oWUSIZpmyO0szB7/UBoXwWCIjRz8lIHJegY0xq8qtfGOEa1k08Vhwk9
	 CPF81d3PhY6bb8ZzvwFGG2mV4XbMggQtrjOC6EslzV5kFa2KbGqdxPsXxYoMPRJRKikUR
	 5FBD66RzAsfKBgWBjc4cHeV+r6PbforXfrWxFl+w0AhtfwlsaU0dk4HljWG4BxCXsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XD6bO2LCL+mwAjxkmlkFpTofE6AnIJgHxemrC3dAkCQ=;
	b=FVFQAnWnF7Vfp67mNGS9XeBzluwJHevalSQtuiklW4A6pa3VhF6AA61YVya/M7mCqaxI
	 Tj95zt86eks1/9cT/MKhOvw9ihyOwq3DIj8E4aLYET40tqBkGe6RAHi9I8Q67SgGAAR5V
	 xEJihd4TONpTJzJjquCrLJGet1VqW3DnoSkhDwoOzL4Y4xZ6Q+o/zCz8Xpp2olyCSXBeY
	 6srp/6H5ZO32uyvj4mD2gIp2IDvEplkPHZ84W8XwATIEPW+E++7AlQ+UMvMaeWE9UGkIr
	 G4KqIUn8WcZYrd7clu4xhjXZlDTXQhinabksQxh8/gcdOBR84kNhV3CMvXL2DJ1iKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pod3m+AY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB32606A680
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 15:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pod3m+AY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEBFB1F000DA;
	Thu, 24 Dec 2026 15:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798125850;
	bh=XD6bO2LCL+mwAjxkmlkFpTofE6AnIJgHxemrC3dAkCQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pod3m+AY0IsZntNVb2b3uA86kIqgU3L0pCh/l2HQx/8rjayX8CsYdaYlkSRGuhxt2
	 22MyRxDTL2qV3eZYviDdd/cfsuwqerG7SXWzoeRDzqHzmhLj9vOOH6LtWnf5b+tTX/
	 pfVlzKSC9qJxjuEo+I+zD5aftobYHkkoOL9Mm/XuT88iJ4eBb8c1LDLEFR4FlDcbXo
	 npf/QRqkLdMJSmN4W3tiZSZJPudN4u5Pgz1pFcQUvVToTrzPixMaw5rHAjfZDjjIXX
	 GYsePJp7g5n8wLxPo6HnAh9xv2ynQE0Yk7CVDR8pRVgIJlE9tLgJG0Mcn6qiNiTSXz
	 Sap0QTL209+VA==
Message-ID: <sashiko-outbox-287465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v7] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@presceralabs.ai>, linux-rdma@vger.kernel.org
In-Reply-To: <20261223152349.2630576-1-piyus@presceralabs.ai>
References: <20261223152349.2630576-1-piyus@presceralabs.ai>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:24:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net/rds: NULL ic->i_send_cq deref in rds_ib_send_worker() on
  shutdown timeout
- [Medium] net/rds: unconditional cp_rdma_map_pending inc can starve
  shutdown
- [Low] net/rds: cp_rdma_map_pending false sharing and redundant
  smp_mb()
--

commit 950df8b77b41a12393dd2295dec085a088c69fc2
Author: Piyus Kedia <piyus@presceralabs.ai>

net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown

This commit adds a cp_rdma_map_pending gate between __rds_rdma_map() and
rds_ib_conn_path_shutdown() so connection teardown waits for in-flight
FRMR registrations, and updates rds_ib_post_inv() to check fr_state before
reading i_cm_id and to hold an extra i_fastreg_inuse_count across
ib_post_send().

Link: https://github.com/oracle/linux-uek/commit/81b038b57dee

[ ... ]

> diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
> index a580a8c667ca8..d5cfe1c7e0fee 100644
> --- a/net/rds/ib_cm.c
> +++ b/net/rds/ib_cm.c
> @@ -1132,6 +1132,19 @@ void rds_ib_conn_path_shutdown(struct rds_conn_pat=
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
> +		 * in case an event was missed.
> +		 */
> +		while (!wait_event_timeout(cp->cp_waitq,
> +					   !atomic_read(&cp->cp_rdma_map_pending),
> +					   msecs_to_jiffies(1000)))
> +			queue_work(system_bh_wq, &ic->i_send_work);

[Severity: High]
Can this queue_work() call dereference a NULL ic->i_send_cq in
rds_ib_send_worker()?

rds_ib_conn_alloc() zero-initializes ic->i_send_cq to NULL and
ic->i_cq_quiesce to 0.  If a first connect fails after
rds_ib_conn_path_connect() sets ic->i_cm_id but before rds_ib_setup_qp()
creates ic->i_send_cq, shutdown enters if (ic->i_cm_id) with both at 0.

Because __rds_rdma_map() increments cp->cp_rdma_map_pending before
checking cp_state, concurrent sendmsg() calls with RDS_CMSG_RDMA_MAP can
keep it non-zero across the 1000 ms timeout.  rds_ib_send_worker() then
runs, sees i_cq_quiesce =3D=3D 0, and dereferences NULL ic->i_send_cq.

Guarding the queue_work() call with if (ic->i_send_cq) (or initializing
i_cq_quiesce to 1 in rds_ib_conn_alloc()) would prevent this.

[ ... ]

> diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> index 71b57abb96c42..14d2cd6d1e6e8 100644
> --- a/net/rds/rdma.c
> +++ b/net/rds/rdma.c
> @@ -288,6 +288,27 @@ static int __rds_rdma_map(struct rds_sock *rs, struc=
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
> +	 */
> +	if (cp && !need_odp) {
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
> @@ -296,6 +317,11 @@ static int __rds_rdma_map(struct rds_sock *rs, struc=
t rds_get_mr_args *args,
>  		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
>  		args->vec.addr, args->vec.bytes,
>  		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
> +get_mr_done:
> +	if (cp && !need_odp &&
> +	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
> +	    wq_has_sleeper(&cp->cp_waitq))
> +		wake_up_all(&cp->cp_waitq);

[Severity: Medium]
Can this unconditional atomic_inc() on cp->cp_rdma_map_pending starve
rds_ib_conn_path_shutdown()?

When cp_state is RDS_CONN_DISCONNECTING, __rds_rdma_map() returns
-ENODEV, which rds_cmsg_send() converts to -EAGAIN so userspace callers
retry sendmsg() with RDS_CMSG_RDMA_MAP.

Because every retry still increments cp->cp_rdma_map_pending and wakes
cp->cp_waitq, concurrent senders sharing c_path[0] can keep shutdown
from observing zero and stall teardown, reconnect, and IB device
removal.

A fast-path check of cp_state !=3D RDS_CONN_UP before the increment (or a
one-way gate such as a biased atomic_inc_not_zero() or percpu_ref) would
keep disconnecting retries out of cp_rdma_map_pending.

> diff --git a/net/rds/rds.h b/net/rds/rds.h
> index f476168c904c7..35cce56d88a39 100644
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

[Severity: Low]
Does placing cp_rdma_map_pending here introduce cacheline false sharing
with hot TX/RX fields in struct rds_conn_path?

On 64-bit builds, cp_rdma_map_pending shares a 64-byte cacheline with
cp_retrans, cp_next_rx_seq, cp_send_gen, cp_transport_data, and
cp_state.  Because all RDS/IB sockets to a peer share c_path[0], every
non-ODP RDS_CMSG_RDMA_MAP bounces this line twice via atomic RMWs.

Separately, both __rds_rdma_map() and rds_ib_post_inv() call
wq_has_sleeper() right after atomic_dec_and_test(), adding a redundant
smp_mb(); waitqueue_active() suffices after a value-returning atomic
RMW, as rds_ib_sub_signaled() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223152349.2630=
576-1-piyus@presceralabs.ai?part=3D1
