Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182457;
	b=QIYRmLZbcV1TNqSwjtOM42m5iF3jd7ZD/CQdEBLk4fXDQ00OHprACmWiEe+2X9UAy51a
	 GPAJuZZbnQPKJG2jj8mphxwStYzC15U9abEvxLDK8WpRU0u7/eEL5AbwXMf3CsttVRdCn
	 zPRYpoAR4Q05lOYGwt2G99phN1b7UbkTQM5id8Whx4TfODLiMAPqzooYrzGNHEbX/1Laz
	 uRy29ZKFH2NUdlufjXE+X1zLk0DAyuGkcX1jy2ddsNctBb5ymE71Bsi5vbEt1oXtuiXlh
	 WDg5q4RXuQSz38T2tAPcraxCQ3+9Dgjl1AXEPB7MpEiRKJ5Mikd7hx9oJfOLZliACiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V2jKgSq7PFAx1BwJqof4mhigwlFSjDTsOnKG7Fj/fCo=;
	b=4x5RNU81PPai1rrD0WT6V77GuFbFH5pwNPzeeelkf7r3b0t9e4Lw2QGaXcO1yLEq+OK0
	 y/Db0x/WxyhIXddGXjpzJF8Fak1EyH9fXUblzWy+6rYIv7Kk3J7eoWNMmGBdyoijLu9oD
	 blmEV26aUbaW6PZ9Qfv+PKPZuMRLaMcF2J2x0strUUSzXFs+XAkzsiC2uehYiBCggRtU7
	 OVQJMs1KEe5oiKIkwLa+PUuMQfe8mZHeKHXd3ml+65f2/F1dE3FEcsJ1/maircjiOrfjr
	 dy1RES2/5jjGBnEJSJBO2WBM+PO/z2KQhApbzchWXqxYMNuQVtWnnRhYlMcIMSiADAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLJq9QCc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFF9606A324;
	Fri, 25 Dec 2026 07:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLJq9QCc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B600A1F000DC;
	Fri, 25 Dec 2026 07:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798182457;
	bh=V2jKgSq7PFAx1BwJqof4mhigwlFSjDTsOnKG7Fj/fCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mLJq9QCc6WBC22PRsBOTbjKXf2VUGm/D6EzLNe8URzhVUJTh090AHPhM/4GosudtG
	 9cadBUqzlU0zFcZoybIFRU38JvFJvOQQeOyJaMrhNtGQkv0R47Fm/vtjHfChk2gzX9
	 556BNDQci8Z1WxQpZUtHvUuFvgjQeEbBxTiU4tVCa9QFYxTvsm8+swdbgEM8R0jYpl
	 pjtyu2surFb6nDLKcS2De74L+qd1zanto0PkhEyfXbA689Ttd4UY7D1e3dFOi51VgT
	 yRUDMu5TARpte4/2wCdaM+thM6+yYtHk444K6G8ibxWmXlWwwtZJysKnO8KOe9XZ4x
	 O+7AhgC2x/6qw==
Message-ID: <sashiko-outbox-287965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 2/4] net/smc: validate the peer producer cursor and
 receive length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261224070622.31858-8-mjambigi@linux.ibm.com>
References: <20261224070622.31858-6-mjambigi@linux.ibm.com>
 <20261224070622.31858-8-mjambigi@linux.ibm.com>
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
Date: Fri, 25 Dec 2026 07:07:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net/smc: torn read of local_tx_ctrl.cons in
  smc_cdc_msg_recv_action()
- [High] net/smc: smc_conn_kill() leaks buffer slots and empty link
  groups on abort
- [Medium] net/smc: smc_cdc_cursor_to_host() bypasses SMC-R cursor
  validation
- [Medium] net/smc: hot-path CAS loop and redundant barriers on
  bytes_to_rcv
--

commit 244e5a7b56b7fb37779465d01022433bc545fbcb
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

net/smc: validate the peer producer cursor and receive length

This commit validates the peer producer cursor in smc_cdc_msg_recv_action()
against the previous producer cursor and the local consumer cursor before
committing it, ignoring SMC-R rewinds within one RMB, and bounds
bytes_to_rcv updates by the RMB length.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 69900ea455e6c..71a9555b040e9 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -347,14 +347,31 @@ static void smc_cdc_msg_recv_action(struct smc_sock=
 *smc,
>  	smc_curs_copy(&prod_old, &conn->local_rx_ctrl.prod, conn);
>  	smc_curs_copy(&cons_old, &conn->local_rx_ctrl.cons, conn);
> =20
> -	/* Decode into a temporary message and validate the consumer cursor
> -	 * before committing anything to the connection.
> +	/* Decode into a temporary message and validate both cursors before
> +	 * committing anything to the connection.
>  	 */
>  	rx_ctrl =3D conn->local_rx_ctrl;
>  	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
>  	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
>  	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);

[Severity: Medium]
Does smc_cdc_cursor_to_host() prevent this validation from seeing invalid
SMC-R cursors?

For SMC-R, smc_cdc_msg_to_host() calls smcr_cdc_msg_to_host(), which
decodes both prod and cons through smc_cdc_cursor_to_host():

net/smc/smc_cdc.h:smc_cdc_cursor_to_host() {
    ...
	if ((old.wrap > temp.wrap) && temp.wrap)
		return;
	if ((old.wrap =3D=3D temp.wrap) &&
	    (old.count > temp.count))
		return;
	smc_curs_copy(local, &temp, conn);
}

Because rx_ctrl.prod and rx_ctrl.cons are pre-populated with prod_old and
cons_old, any SMC-R wire cursor with 0 < temp.wrap < old.wrap (including a
backward jump of more than one RMB or an out-of-range count) or a backward
count within the same wrap returns early and leaves rx_ctrl unchanged.
smc_curs_valid_advance() then compares old against old, succeeds, and
commits the forged message's seqno and flags instead of aborting the
connection.

> =20
> +	/* The producer cursor indexes our RMB.  On SMC-R a peer may
> +	 * rewind its producer cursor to the confirmed cursor when it
> +	 * switches links. Such a rewind is not new data: keep the current
> +	 * cursor and wait for the retransmission to catch up.
> +	 */
> +	if (!smc_curs_valid_advance(conn->rmb_desc->len, &prod_old,
> +				    &rx_ctrl.prod)) {
> +		if (conn->lgr->is_smcd ||
> +		    !smc_curs_valid_advance(conn->rmb_desc->len,
> +					    &rx_ctrl.prod, &prod_old))
> +			goto out_abort;
> +		smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
> +	}

[Severity: High]
Does aborting via out_abort leak the connection's buffer slots and empty
link group?

out_abort calls smc_cdc_protocol_violation(), which schedules
conn->abort_work -> smc_conn_abort_work() -> smc_conn_kill().
smc_conn_kill() calls smc_lgr_unregister_conn(conn), which decrements
lgr->conns_num and clears conn->alert_token_local, without calling
smc_buf_unuse() or smc_lgr_schedule_free_work().

When smc_conn_free() runs later, smc_conn_lgr_valid(conn) is false because
conn->alert_token_local is already zero, so it jumps straight to lgr_put
and skips both smc_buf_unuse() and smc_lgr_schedule_free_work().  A single
forged cursor from a remote SMC-D or SMC-R peer can permanently leak RMB
and sndbuf slots, and if it is the last connection in the link group,
permanently leak the struct smc_link_group as well.

> +	if (!smc_curs_valid_advance(conn->rmb_desc->len,
> +				    &conn->local_tx_ctrl.cons, &rx_ctrl.prod))
> +		goto out_abort;

[Severity: High]
Can passing &conn->local_tx_ctrl.cons directly to smc_curs_valid_advance()
cause a torn read and spuriously abort a healthy connection?

smc_cdc_msg_recv_action() runs in softirq/tasklet context under
bh_lock_sock(), while smc_rx_update_consumer() updates
conn->local_tx_ctrl.cons from user context under lock_sock(), which does
not exclude bh_lock_sock().  smc_curs_valid_advance() reads old->wrap and
old->count with separate plain loads instead of smc_curs_copy()
(atomic64_read() or conn->acurs_lock on 32-bit builds):

CPU0 (recvmsg, lock_sock)         CPU1 (softirq, bh_lock_sock)
smc_rx_update_consumer()          smc_cdc_msg_recv_action()
  smc_curs_copy() updates           smc_curs_valid_advance() reads
  local_tx_ctrl.cons:               local_tx_ctrl.cons plain:
  {0, 16000} -> {1, 100}            wrap =3D 0, count =3D 100
                                    returns false  <-- spurious abort

Against a valid rx_ctrl.prod of {1, 200}, the torn {0, 100} fails
smc_curs_valid_advance() and tears down the connection via out_abort; a
torn {1, 16000} instead temporarily widens the allowed window by almost an
entire RMB.  Snapshotting conn->local_tx_ctrl.cons with smc_curs_copy()
before validating would avoid the data race.

[ ... ]

> @@ -519,8 +536,8 @@ static void smc_cdc_msg_recv_action(struct smc_sock *=
smc,
>  			smc_cdc_handle_urg_data_arrival(smc, &diff_prod);
>  		/* bytes_to_rcv is decreased in smc_recvmsg */
>  		smp_mb__before_atomic();
> -		atomic_add(diff_prod, &conn->bytes_to_rcv);
> -		/* guarantee 0 <=3D bytes_to_rcv <=3D rmb_desc->len */
> +		smc_atomic_add_bounded(&conn->bytes_to_rcv, diff_prod,
> +				       conn->rmb_desc->len);
>  		smp_mb__after_atomic();
>  		smc->sk.sk_data_ready(&smc->sk);
>  	} else {

[Severity: Medium]
Does replacing atomic_add() with smc_atomic_add_bounded() here add CAS
contention and a redundant barrier on the RX hot path?

smc_atomic_add_bounded() runs an atomic_read() followed by an
atomic_try_cmpxchg() loop on every incoming data CDC message, while
smc_rx_recvmsg() concurrently decrements conn->bytes_to_rcv with
atomic_sub().  This demotes a single unconditional atomic add into a
Shared-to-Exclusive upgrade and CAS retry loop under contention.

In addition, atomic_try_cmpxchg() already implies full memory ordering on
success, so keeping smp_mb__before_atomic() and smp_mb__after_atomic()
emits three full memory barriers per CDC receive on weakly-ordered
architectures.  If clamping is needed here, using
atomic_try_cmpxchg_relaxed() inside smc_atomic_add_bounded() or dropping
the surrounding barriers would avoid the extra barrier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224070622.3185=
8-6-mjambigi@linux.ibm.com?part=3D2
