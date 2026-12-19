Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645887;
	b=Eh1Ef+zGT5lhbPhAyKisg1BY+lyXCqZXVfmOm3EbUU75DxXphu2pNhJQFYvI9ArGMqGR
	 JFTU+JxhJyAll6LaIs2/6plX6IgZcB+vsV3Uty0/M+q0fg8BfRFiN1q2fbjG0aBTFmipN
	 4Eh1CQHW8KsMJNtXeOkV11Pak9JtoaYQy8b2ktXWFIlt6pp7YbSHOjDwX3krhG0wMw3cP
	 TBSMUrcuRbaTYUIQ+yIjCP2JUMCJev48718/R8yymYqX4nhkijHxMyxsTXNmrY+Z4RCj9
	 VQwUXhyhW3DTGIUmfCDQ0JwBXg6wa9KkN+EBVslN6420HR78WUgzJk25VP2A92KOycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4sNLWjVQH1XqzFpUSU0aPY/O63BLSswiJfZbTulIA4c=;
	b=3IUwbIhmDktUnLi/HcLiGvv673AIoETYjpvH4Pp2pNA7h+80ra6v7cuVPkN86+be2McQ
	 YVwGdCwH5YBW3S0kOPJfUbHwuJnzxiiMOc3M44G937FA+sJ5X/AKX35wqMMkzL/wN0nJU
	 ScYpJB/zh1IdCOzJQYjPvsBlKARVW1vG0Zsjc69z1uR98J85PZYY5ddRN/9AaSbrYQ8AU
	 7ENtRMCuA1r3hOd4YCld6ntjEoyUGj3NfhuBXzZB5jxPgOxq0GGs10GLftzogistI6o8+
	 2cyFDtqcKkcKtjliASmZ5+ZjTJYL94ebZqlfeUi2vFKqiEvuN1/ROG9dLsTrwHQeupg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvmczqjC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5C7606A32D
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 02:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvmczqjC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0604E1F000D9;
	Sat, 19 Dec 2026 02:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797645887;
	bh=4sNLWjVQH1XqzFpUSU0aPY/O63BLSswiJfZbTulIA4c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dvmczqjCdK5UiW/YOPP1KUZQge5byrmkiB55SsWnLH/RvmRUK3feQYQYR4J77lBWh
	 eD3vK94RgvhU+WvsUHgyOp3LlyufYphewWKu0AODTJ9fOBGAFvcDQOSHjkc6O6FDQ2
	 NHwW+lNyQAH9qFlkI4cq2Mfgp46hF7yMCYqDJG3sLZpgZxgbO8MbCdXqHTx5Mt/ruO
	 oJfcj1npdWoiUK+P07XBpOiiKEYcy55NMkkN1/h3qR3XfJZJGP++/FFFmy+3VsjsoO
	 znJss+rVewINqF9iiCJz8q2VK+sR2YT3D7OqzDRBqOIG+YnbujJJDPiNCxdzYU/1Ay
	 /7k66Fu68kiJw==
Message-ID: <sashiko-outbox-278904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v5] net/rds: fix FRMR use-after-free of the QP and
 cm_id at shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@presceralabs.ai>, linux-rdma@vger.kernel.org
In-Reply-To: <20261218020425.3353819-1-piyus@presceralabs.ai>
References: <20261218020425.3353819-1-piyus@presceralabs.ai>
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
Date: Sat, 19 Dec 2026 02:04:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net/rds: rds_conn_shutdown() deadlocks on cp_rdma_map_pending
- [Medium] net/rds: __rds_rdma_map() breaks ODP_ZEROBASED when path is
  not up
- [Medium] net/rds: unguarded wake_up() acquires spin_lock_irqsave in
  RDMA map/inv
--

commit 9bbae369ccc750285f6ebc75c2d845cfc20949af
Author: Piyus Kedia <piyus@presceralabs.ai>

net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown

This commit adds a cp_rdma_map_pending gate between __rds_rdma_map() and
rds_conn_shutdown() to prevent FRMR registration from using a freed QP,
and reorders the state check with an extra i_fastreg_inuse_count reference
in rds_ib_post_inv() to keep the cm_id and QP alive during invalidation.

Link: https://github.com/oracle/linux-uek/commit/81b038b57dee

> diff --git a/net/rds/connection.c b/net/rds/connection.c
> index c752a8623cfca..95be2d2c8bd7c 100644
> --- a/net/rds/connection.c
> +++ b/net/rds/connection.c
[ ... ]
> @@ -436,6 +437,12 @@ void rds_conn_shutdown(struct rds_conn_path *cp)
>  			   !test_and_set_bit_lock(RDS_IN_XMIT, &cp->cp_flags));
>  		wait_event(cp->cp_waitq,
>  			   !test_and_set_bit(RDS_RECV_REFILL, &cp->cp_flags));
> +		/* The path is not up now, so no new RDMA map request will
> +		 * use the QP.  Wait for the ones still using it before the
> +		 * transport frees it; see __rds_rdma_map().
> +		 */
> +		wait_event(cp->cp_waitq,
> +			   !atomic_read(&cp->cp_rdma_map_pending));
> =20
>  		conn->c_trans->conn_path_shutdown(cp);

[Severity: High]
Can waiting on cp_rdma_map_pending before conn_path_shutdown() deadlock
krdsd against an in-flight __rds_rdma_map()?

CPU0 (sendmsg)                    krdsd
__rds_rdma_map()
  atomic_inc(cp_rdma_map_pending)
  rds_ib_get_mr()
    ...
    rds_ib_post_reg_frmr()
      ib_post_send(IB_WR_REG_MR)
                                  rds_conn_shutdown()
                                    wait_event(!cp_rdma_map_pending)
                                      <-- before rdma_disconnect()
      wait_event(!frmr->fr_reg)
        <-- waits for QP flush

rds_ib_cm_fill_conn_param() sets rnr_retry_count =3D 7, so an earlier
IB_WR_SEND against a peer with an empty receive ring can stall the FIFO
Send Queue indefinitely.  An in-flight rds_ib_post_reg_frmr() (or an MR
pool flush calling rds_ib_post_inv()) then sleeps in wait_event() or spins
on i_fastreg_wrs while holding cp_rdma_map_pending non-zero.

Neither RDMA_CM_EVENT_DISCONNECTED nor rds_conn_drop() moves the QP to
IB_QPS_ERR; only rdma_disconnect() inside rds_ib_conn_path_shutdown() does
so to flush queued WRs.  Blocking before conn_path_shutdown() leaves both
sides waiting on each other permanently and wedges the single-threaded
krdsd workqueue.

Waiting for cp_rdma_map_pending inside rds_ib_conn_path_shutdown() after
rdma_disconnect() and before rdma_destroy_qp() would avoid this deadlock.

> diff --git a/net/rds/rdma.c b/net/rds/rdma.c
> index 71b57abb96c42..58f75d1799a77 100644
> --- a/net/rds/rdma.c
> +++ b/net/rds/rdma.c
> @@ -288,6 +288,25 @@ static int __rds_rdma_map(struct rds_sock *rs, struc=
t rds_get_mr_args *args,
> =20
>  		rdsdebug("RDS: trans_private nents is %u\n", nents);
>  	}
> +
> +	/* get_mr() uses the connection's QP, and the connection shutdown
> +	 * frees that QP.  rds_conn_shutdown() first marks the path down and
> +	 * then waits until cp_rdma_map_pending is zero.  We do the reverse:
> +	 * count ourselves first, then check that the path is up.  So either
> +	 * the shutdown waits for us, or we see the path down and give up
> +	 * without touching the QP.
> +	 */
> +	if (cp) {
> +		atomic_inc(&cp->cp_rdma_map_pending);
> +		/* The count must be visible before we read the state. */
> +		smp_mb__after_atomic();
> +		/* Acquire: if the path is up, its QP is fully set up. */
> +		if (atomic_read_acquire(&cp->cp_state) !=3D RDS_CONN_UP) {
> +			trans_private =3D ERR_PTR(-ENODEV);
> +			goto get_mr_done;
> +		}
> +	}

[Severity: Medium]
Does this gate regress ODP_ZEROBASED mappings when the path is not up?

When rds_pin_pages() returns -EOPNOTSUPP (for example on DAX or
device-backed memory), need_odp is set and rds_ib_get_mr() registers the
MR on rds_ibdev->pd or returns -EOPNOTSUPP without touching conn or its
QP.  Rejecting cp_state !=3D RDS_CONN_UP here returns -ENODEV, which
rds_cmsg_send() turns into -EAGAIN, failing sendmsg() instead of
registering the ODP MR and queueing the message as before.

When the path is up, this also holds cp_rdma_map_pending across
ib_reg_user_mr() and ib_advise_mr(), stalling shutdown even though no QP
is used.  Restricting the gate to if (cp && !need_odp) avoids both
issues.

[ ... ]

>  	trans_private =3D rs->rs_transport->get_mr(
>  		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
>  		args->vec.addr, args->vec.bytes,
>  		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
> +get_mr_done:
> +	if (cp && atomic_dec_and_test(&cp->cp_rdma_map_pending))
> +		wake_up_all(&cp->cp_waitq);

[Severity: Medium]
Should this guard wake_up_all(&cp->cp_waitq) with wq_has_sleeper() or
waitqueue_active()?

Without a check, every non-overlapping sendmsg(RDS_CMSG_RDMA_MAP) disables
IRQs and takes cp->cp_waitq.lock even when no shutdown is waiting, unlike
release_in_xmit() which checks wq_has_sleeper(&cp->cp_waitq).

Similarly, rds_ib_post_inv() calls wake_up(&rds_ib_ring_empty_wait)
unconditionally on the global waitqueue, whereas
rds_transition_frwr_state() checks waitqueue_active() first.  Since
atomic_dec_and_test() already provides full memory barriers, guarding both
wakeups is race-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218020425.3353=
819-1-piyus@presceralabs.ai?part=3D1
