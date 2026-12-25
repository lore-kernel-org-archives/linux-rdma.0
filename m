Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182456;
	b=HbdMn4OIWlKMIcNYW49ekXQskdPFqb07WohnoyW59cc6/BirpU2EOEFZ6WVp6f+BfsG/
	 zAZWbxzVdeYn/1B+UVIFbKzCzQYMT5OARlw0xgJfLJe1luFl8xgai0HZPHTGalg7UNNP9
	 wqvG2XN6EurEld5GT09CYxTNEyPlgMPlA4mrfJg7H/qB0vtK9ZpB83Wu/d1bFTJkdIDom
	 cK7Gi9kZT/WrD2RMjCJW8FI6ShvXxNfqRETDFELAYZN0xJh/chHGLwiUR/xlnMFyc9dzr
	 nFqeAgI2UT9OsMZweuYA4YEm3Ste2bUeqVGDJ/XC82YoW78cZaaLF8/B2B9NsL65THw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J/o+a6vmCATHWewNWO3Qj/HOPtU00GRfqkHlLzYD68U=;
	b=NXltcHnw0xYRchMWXHk3Py+SvtEUsp51lcIS7/nUwIAkbZvHIo/h/qhuSvHMEACS47Wn
	 CTIeTT9Gn/dRMnfWNY6HpxLMINdh/Bbal8fLIA305y1qKqH6avPo1Oiq002oybSuvFrMe
	 Oa0UHprjqPQ6elKtVmAWvDz4HAkuLmQKyZ4SVLw5hSBe/Mp89ZFpQqsr3X1pri8JuTSH2
	 KaFJ9ZSh2ZEGuscUXzda26XAoJzk6heVU9xVA/YPi29gK/s433lFYh8CLairxycKT7/MC
	 Ok/gvHWDmgVt7OmShQT4eBzYQTozgLa2DMuUhh7B5IeqbFxT3DUvBpLDOtAhAz11Pog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i86Cthgu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD28606A31A;
	Fri, 25 Dec 2026 07:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i86Cthgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D241F000D9;
	Fri, 25 Dec 2026 07:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798182456;
	bh=J/o+a6vmCATHWewNWO3Qj/HOPtU00GRfqkHlLzYD68U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i86CthguQMTT4kTFWFKINaMvUOBA+Rhyyz+moFx5BvieaDwQqFlEF2G06HJ17epaJ
	 1GutKpHcMT8RcZVOjYfKucmAPfZwHAW7ocvmSfDpe1aEfhgPA6N41rtAxB4zXnLkO6
	 bS8yhVT229c+NcWRMJSaJN5oKbyjUQEsxDEqU40iotNtwecuNfvJECvr73Dqu5Nswl
	 jH491P6amt6q3GjajKD9Tyxu112qBQM9MqbfKznFrT/C6Cl24enDvpmH6H8usIv6KA
	 eShZh1vTiWZby7+v111G6SdcbmGievoX1VH73HaKyRwNrsAmMFR4WjCmzYP387I1En
	 VYetMMrwRDPqQ==
Message-ID: <sashiko-outbox-287964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 1/4] net/smc: validate the peer consumer cursor in
 CDC messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261224070622.31858-7-mjambigi@linux.ibm.com>
References: <20261224070622.31858-6-mjambigi@linux.ibm.com>
 <20261224070622.31858-7-mjambigi@linux.ibm.com>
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
Date: Fri, 25 Dec 2026 07:07:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net/smc: smc_cdc_protocol_violation() abort leaks buffers,
  rkeys, and lgrs
- [Medium] net/smc: smc_cdc_cursor_to_host() masks backward SMC-R cons
  before validation
- [Medium] net/smc: unconditional RX reads of TX-dirty cursors bounce
  cachelines
- [Medium] net/smc: TOCTOU race on peer_rmbe_size in
  smc_cdc_msg_recv_action()
- [Medium] net/smc: smc_tx_sendmsg() clamps negative sndbuf_space to
  full buffer size
- [Medium] net/smc: SMC-D abort_work uncanceled and smc_conn_kill()
  lacks killed check
- [Medium] net/smc: CAS loop and redundant barriers on hot ACK path in
  smc_cdc.c
--

commit 49b012a246c35baffd6f9e1e93d00d9a926111d4
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

net/smc: validate the peer consumer cursor in CDC messages

This commit decodes incoming CDC messages into a temporary copy and
validates the peer consumer cursor against the previous cursor and the
highest sent producer cursor before committing it, tearing down the
connection on a violation.  It also adds failover cursor catch-up,
bounded atomic space updates, and a writespace bound in smc_tx_sendmsg().

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..69900ea455e6c 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -305,6 +305,23 @@ static void smc_cdc_handle_urg_data_arrival(struct s=
mc_sock *smc,
>  	sk_send_sigurg(&smc->sk);
>  }
> =20
> +static void smc_cdc_protocol_violation(struct smc_sock *smc,
> +				       struct smc_link *link)
> +{
> +	struct smc_connection *conn =3D &smc->conn;
> +
> +	/* Prevent any further receives and tear the connection down. */
> +	conn->out_of_sync =3D 1;
> +	spin_lock_bh(&conn->send_lock);
> +	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort =3D 1;
> +	if (link)
> +		conn->lnk =3D link;
> +	spin_unlock_bh(&conn->send_lock);
> +	sock_hold(&smc->sk); /* sock_put in abort_work */
> +	if (!queue_work(smc_close_wq, &conn->abort_work))
> +		sock_put(&smc->sk);
> +}

[Severity: High]
Does aborting a connection through conn->abort_work leak conn->sndbuf_desc,
conn->rmb_desc, and the link group?

smc_conn_abort_work() calls smc_conn_kill(), which calls
smc_lgr_unregister_conn(conn) and clears conn->alert_token_local without
releasing buffers or scheduling lgr->free_work.  When smc_conn_free() runs
later, smc_conn_lgr_valid(conn) sees alert_token_local =3D=3D 0 and jumps to
lgr_put, skipping both smc_buf_unuse() and smc_lgr_schedule_free_work().

A peer sending a single invalid consumer cursor on an SMC-R or SMC-D
connection can leave buffers permanently marked used in a live link group,
leave SMC-R rkeys registered, and leak empty link groups until device
removal or module unload.

[ ... ]

> +	/* Decode into a temporary message and validate the consumer cursor
> +	 * before committing anything to the connection.
> +	 */
> +	rx_ctrl =3D conn->local_rx_ctrl;
> +	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
> +	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
> +	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);
> +
> +	/* The consumer cursor indexes the peer's RMB. peer_rmbe_size is
> +	 * zero until the handshake has saved the peer information.
> +	 */
> +	if (conn->peer_rmbe_size) {
> +		smc_curs_copy(&prod_max, &conn->tx_prod_max, conn);
> +		if (!smc_curs_valid_advance(conn->peer_rmbe_size, &cons_old,
> +					    &rx_ctrl.cons) ||
> +		    !smc_curs_valid_advance(conn->peer_rmbe_size,
> +					    &rx_ctrl.cons, &prod_max))
> +			goto out_abort;
> +		diff_cons =3D smc_curs_diff(conn->peer_rmbe_size, &cons_old,
> +					  &rx_ctrl.cons);
> +	}

[Severity: Medium]
Can smc_cdc_cursor_to_host() hide a backward consumer cursor on SMC-R from
the validation check?

Because rx_ctrl.cons is initialized to cons_old before
smc_cdc_msg_to_host(), the SMC-R path enters smc_cdc_cursor_to_host() with
old =3D=3D cons_old:

net/smc/smc_cdc.h:smc_cdc_cursor_to_host() {
	...
	if ((old.wrap > temp.wrap) && temp.wrap)
		return;
	if ((old.wrap =3D=3D temp.wrap) &&
	    (old.count > temp.count))
		return;
	smc_curs_copy(local, &temp, conn);
}

If an SMC-R peer sends a CDC with a newer seqno and a backward count in the
same wrap (or a smaller non-zero wrap, even with count >=3D peer_rmbe_size),
smc_cdc_cursor_to_host() returns early and leaves rx_ctrl.cons equal to
cons_old.  smc_curs_valid_advance() then treats it as a valid zero-byte
advance, bypassing out_abort and committing the rest of the CDC message.

> +	smc_curs_copy(&conn->local_rx_ctrl.prod, &rx_ctrl.prod, conn);
> +	if (conn->peer_rmbe_size)
> +		smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);

[Severity: Medium]
Is there a TOCTOU race on conn->peer_rmbe_size between the validation check
and committing conn->local_rx_ctrl.cons?

During server handshake in smc_listen_work(), the connection is registered
for CDC reception before smc_conn_save_peer_info() writes
conn->peer_rmbe_size without bh_lock_sock():

CPU0 (softirq)                      CPU1 (smc_listen_work)
smc_cdc_msg_recv_action()
  if (conn->peer_rmbe_size)  /* 0, skips validation */
                                    smc_conn_save_peer_info()
                                      conn->peer_rmbe_size =3D bufsize;
  if (conn->peer_rmbe_size)  /* non-zero */
    smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);
                                      <-- commits unvalidated cons

Snapshotting peer_rmbe_size once with READ_ONCE() (paired with WRITE_ONCE()
in smc_conn_save_peer_info()) prevents committing an arbitrary peer consumer
cursor into conn->local_rx_ctrl.cons.

[ ... ]

>  	if (diff_cons) {
> +		/* After a failover prod can be rewound below the peer's
> +		 * consumer cursor. Catch the send cursors up to cons instead
> +		 * of crediting peer_rmbe_space past its size.
> +		 */
> +		if (conn->sndbuf_desc) {
> +			union smc_host_cursor prod_now;
> +
> +			smc_curs_copy(&prod_now, &conn->local_tx_ctrl.prod, conn);

[Severity: Medium]
Will the unconditional RX reads of conn->tx_prod_max and
conn->local_tx_ctrl.prod cause cross-core cacheline bouncing on full-duplex
connections?

conn->tx_prod_max sits on the hot TX-dirty cacheline in struct
smc_connection and is written on every send in smc_tx_advance_cursors(),
yet smc_cdc_msg_recv_action() reads it on every received CDC even when
rx_ctrl.cons has not changed from cons_old.  Likewise, on every peer ACK
(diff_cons !=3D 0), this path reads TX-dirty conn->local_tx_ctrl.prod even =
on
SMC-D connections and non-failover SMC-R connections.

Skipping the tx_prod_max read when rx_ctrl.cons equals cons_old and gating
the failover catch-up read on !conn->lgr->is_smcd and an active failover
state would avoid both hot-path cacheline bounces.

[ ... ]

> +		if (!caught_up) {
> +			/* peer_rmbe_space is decreased during data transfer
> +			 * with RDMA write
> +			 */
> +			smp_mb__before_atomic();
> +			smc_atomic_add_bounded(&conn->peer_rmbe_space,
> +					       diff_cons,
> +					       conn->peer_rmbe_size);
> +			smp_mb__after_atomic();
> +		}

[Severity: Medium]
Is replacing atomic_add() with the smc_atomic_add_bounded() CAS loop and
keeping the surrounding barriers necessary on the hot ACK path?

Both here and in the SMC-D DMB no-copy sndbuf_space update below, every
peer ACK now runs an atomic_read() + atomic_try_cmpxchg() loop that
contends with concurrent TX atomic_sub() in smc_tx_advance_cursors() and
smc_tx_sendmsg(), adding S->M cacheline upgrades and CAS retries on
streaming workloads.  Because atomic_try_cmpxchg() already implies full
smp_mb() ordering on success, the surrounding smp_mb__before_atomic() and
smp_mb__after_atomic() are also redundant full barriers on weakly ordered
architectures.

[ ... ]

> +	return;
> +
> +out_abort:
> +	smc_cdc_protocol_violation(smc, NULL);
>  }

[Severity: Medium]
Can queuing conn->abort_work for SMC-D here race with link-group
termination and re-run SMC-D teardown after smc_lgr_free()?

smc_conn_free() only cancels conn->abort_work on non-SMC-D connections,
and smc_conn_kill() checks conn->freed but not conn->killed.  If an SMC-D
protocol violation races with __smc_lgr_terminate() while the socket is
active:

CPU0 (lgr terminate)                CPU1 (abort_work)
                                    smcd_cdc_rx_tsklet()
                                      smc_cdc_protocol_violation()
                                        queue_work(..., &conn->abort_work)
__smc_lgr_terminate()
  smc_conn_kill(conn)  /* sets killed =3D 1, leaves freed =3D 0 */
  smc_lgr_free(lgr)
    put_device(&lgr->smcd->dibs->dev)
                                    smc_conn_abort_work()
                                      smc_conn_kill(conn)
                                        smc_ism_support_dmb_nocopy()
                                          <-- uses dibs without ref

Guard smc_conn_kill() with a conn->killed check and cancel conn->abort_work
for SMC-D outside lock_sock() (for example in smc_close_cancel_work()) to
avoid an ABBA deadlock with smc_conn_abort_work().

> diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
> index 386d172c57528..5db15ae92d8ce 100644
> --- a/net/smc/smc_tx.c
> +++ b/net/smc/smc_tx.c
> @@ -233,6 +233,13 @@ int smc_tx_sendmsg(struct smc_sock *smc, struct msgh=
dr *msg, size_t len)
>  		/* initialize variables for 1st iteration of subsequent loop */
>  		/* could be just 1 byte, even after smc_tx_wait above */
>  		writespace =3D atomic_read(&conn->sndbuf_space);
> +		/* sndbuf_space can be out of range after a failover or with
> +		 * SMC-D DMB merge. Bound writespace, which sizes the copy; a
> +		 * negative value would become huge in the size_t min_t()
> +		 * below.
> +		 */
> +		if (writespace < 0 || writespace > conn->sndbuf_desc->len)
> +			writespace =3D conn->sndbuf_desc->len;
>  		/* not more than what user space asked for */
>  		copylen =3D min_t(size_t, send_remaining, writespace);

[Severity: Medium]
Should a negative writespace be treated as no space available rather than
clamped up to conn->sndbuf_desc->len?

Because smc_tx_sendmsg() and smc_tx_wait() only wait when sndbuf_space is
zero rather than <=3D 0, a negative sndbuf_space enters this copy path, gets
promoted to the full send buffer length, overwrites unconfirmed data in
conn->sndbuf_desc->cpu_addr, and then atomic_sub(copylen,
&conn->sndbuf_space) drives the counter even further negative.  Waiting
when sndbuf_space <=3D 0 (and only clamping writespace > conn->sndbuf_desc-=
>len)
avoids corrupting the send ring.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224070622.3185=
8-6-mjambigi@linux.ibm.com?part=3D1
