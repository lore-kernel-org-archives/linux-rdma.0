Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182458;
	b=FwVhzhqz+il2c02dAa+kn39DwUXKhASCNJQMv9kMr9kM+Jp8v9V9M8XdP3HeleoMarM9
	 VOgZrXyYPfMjAasQxUDy+kYK7WH6tDzq27kUvi2TBb6Da0jNZ6Q6fcVKD19spYxOCuIxX
	 GKQwizv8b4AYiiKJxxmj2fi5pdCAaOsnUnXbhw214qlfL2kns4tAhIsJk0ct9Dmdoh4T6
	 w6yQIA6/fZCbzC95j4QGvSpCXT1rdv4anmU3I7++C2YkZLyqSWl/yoxgoWSPJHwpeC9TG
	 rPg4R3qpo/wUeTqTqyYLcGTo1QsOhqSOec5UHArseRT/kMWyjNYBvFGjYpbZQGhAPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tF9IsUG/ZCcv3iL8zUSiDhIbmPAOlvIghPcPZ7THRmA=;
	b=PtX37kLqwvDtiiS4dhV1wVDyjnHs43LUDk7pkzjrZOXAo2aM/Sj5gNY92ArukKHD6UKF
	 KreSYTmbAtjH55U7CoUSklUJgj0O24pPhsCaip416EwIVggiiTGjrxVwp9zv+mksmMEqG
	 Xtm0DwHzflEobpWmLKwEIZ3cjGCDcuAYOSFl4fQ45kJeJ0thJav4kz2LN3UeZ7IARhPBU
	 H0KwcgRmsGHYFDKUXdXc5UzmUqSy+ERtuV0Sb+B+sNFaddqoKB8RVlaLwwq2kbAIr34Kn
	 Hgtjt0rZtrjNOif0VLIEXlCk0qSttt59R4nje+iad0GgXaFXi1DSNHb4YtYfmWfW68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqKyNxiX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB70606A31A;
	Fri, 25 Dec 2026 07:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqKyNxiX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39DCE1F000DC;
	Fri, 25 Dec 2026 07:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798182458;
	bh=tF9IsUG/ZCcv3iL8zUSiDhIbmPAOlvIghPcPZ7THRmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aqKyNxiXD4zGhyVLc870zMuX/FxSJmRYxESfTDTunsAi/NngfA5GHbFw8cE90YBOa
	 brjDosTVEFgyFmyKF7rCESFXFuXiV3bA+yjaj4a4uWjpb5QUV6V7y9YGu1/Z3Bj+w+
	 ALvj8VBKkBIr9L74njJ5yYLHPb1xfCHwMNojA7MR7oJOPmXbrVzlwcefIntYa/JfuA
	 RMxVZAwaHleO8mMZrRun9oAzSD5e2A+XQ3E4C1G5fhDWVOVu1iHrwTDf+uYJl6hDuY
	 2N0LXHevugXPCcivMraDdk5M1nmiDfHWBfkg5ZZWRZOC7Ibv5SDzQBiQmi9n7RJy95
	 JCLWUyeBoMsFg==
Message-ID: <sashiko-outbox-287967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 4/4] net/smc: bound the link failover cursor advance
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261224070622.31858-10-mjambigi@linux.ibm.com>
References: <20261224070622.31858-6-mjambigi@linux.ibm.com>
 <20261224070622.31858-10-mjambigi@linux.ibm.com>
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
Date: Fri, 25 Dec 2026 07:07:37 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net/smc: smc_cdc_tx_handler() omits link check, corrupting
  sndbuf and seq
- [High] net/smc: smc_cdc_tx_handler() stalls TX when sndbuf exceeds
  peer RMBE
- [High] net/smc: smc_cdc_tx_handler() drops pipelined CQEs past one
  peer_rmbe_size
- [Medium] net/smc: unlocked prod pre-check in smc_cdc_msg_recv_action()
  races failover
- [Medium] net/smc: smc_cdc_tx_handler() send_lock stalls shared IB send
  CQ tasklet
--

commit d149f84ca13e661139a5542e537dc63b4108915e
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

net/smc: bound the link failover cursor advance

This commit serializes TX CDC completion accounting with conn->send_lock
and validates cursor progression in smc_cdc_tx_handler().  It also updates
smc_switch_cursor() and smc_write_space() to use wrap-safe signed cursor
distances and cap failover catch-up at tx_curs_prep.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 71a9555b040e9..1aaa9dbdecb7c 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -36,13 +36,24 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_=
priv *pnd_snd,
>  	sndbuf_desc =3D conn->sndbuf_desc;
>  	smc =3D container_of(conn, struct smc_sock, conn);
>  	bh_lock_sock(&smc->sk);
> -	if (!wc_status && sndbuf_desc) {
> +	spin_lock_bh(&conn->send_lock);
> +	if (!wc_status && sndbuf_desc &&
> +	    smc_curs_valid_advance(sndbuf_desc->len, &conn->tx_curs_fin,
> +				   &cdcpend->cursor) &&
> +	    smc_curs_valid_advance(sndbuf_desc->len, &cdcpend->cursor,
> +				   &conn->tx_curs_sent) &&
> +	    smc_curs_valid_advance(conn->peer_rmbe_size,
> +				   &conn->local_tx_ctrl_fin,
> +				   &cdcpend->p_cursor) &&
> +	    smc_curs_valid_advance(conn->peer_rmbe_size, &cdcpend->p_cursor,
> +				   &conn->local_tx_ctrl.prod)) {

[Severity: High]
Can the peer_rmbe_size checks permanently stall TX completion accounting
when sndbuf_desc->len is larger than peer_rmbe_size?

local_tx_ctrl.prod advances modulo peer_rmbe_size, while unconfirmed bytes
on the TX CQ are bounded by sndbuf_desc->len (for example, a default 64KB
sndbuf against a peer-advertised 16KB RMBE).  Because RX CDC consumer
updates in smc_cdc_msg_recv_action() refill peer_rmbe_space and trigger
new sends independently of TX CQE processing, local_tx_ctrl.prod can
advance more than peer_rmbe_size ahead of an earlier pending
cdcpend->p_cursor.

smc_curs_valid_advance() only allows a forward distance up to one
peer_rmbe_size window, so it rejects that CQE and every later completion
once local_tx_ctrl_fin falls more than peer_rmbe_size behind.  tx_curs_fin
and local_tx_ctrl_fin freeze, sndbuf_space is never credited again, and
smc_tx_sendmsg() deadlocks in smc_tx_wait().

>  		diff =3D smc_curs_diff(sndbuf_desc->len,
>  				     &cdcpend->conn->tx_curs_fin,
>  				     &cdcpend->cursor);
>  		/* sndbuf_space is decreased in smc_sendmsg */
>  		smp_mb__before_atomic();
> -		atomic_add(diff, &cdcpend->conn->sndbuf_space);
> +		smc_atomic_add_bounded(&cdcpend->conn->sndbuf_space, diff,
> +				       sndbuf_desc->len);
>  		/* guarantee 0 <=3D sndbuf_space <=3D sndbuf_desc->len */
>  		smp_mb__after_atomic();
>  		smc_curs_copy(&conn->tx_curs_fin, &cdcpend->cursor, conn);
> @@ -50,6 +61,7 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_pr=
iv *pnd_snd,
>  			      conn);
>  		conn->tx_cdc_seq_fin =3D cdcpend->ctrl_seq;
>  	}

[Severity: High]
Should this check also verify link =3D=3D conn->lnk before updating cursors,
sndbuf_space, and tx_cdc_seq_fin?

During graceful link deletion (smc_llc_delete_asym_link() or
smc_llc_process_srv_delete_link()), smc_switch_conns() switches conn->lnk,
rewinds the send cursors, and queues retransmission on the new link before
smc_wr_tx_wait_no_pending_sends() drains pending sends on the old link.
If a delayed wc_status =3D=3D 0 completion from the old link arrives after =
the
new link has retransmitted past cdcpend->cursor, all four
smc_curs_valid_advance() checks pass.

smc_cdc_tx_handler() then credits sndbuf_space and wakes writers while the
new link's RDMA WRITE DMA is still reading sndbuf, allowing
smc_tx_sendmsg() to overwrite in-flight data.  Even when cursors are
equal, a late old-link completion can overwrite conn->tx_cdc_seq_fin
backward with an older ctrl_seq.  Checking link =3D=3D conn->lnk under
conn->send_lock (while still decrementing cdc_pend_tx_wr) avoids this.

> +	spin_unlock_bh(&conn->send_lock);

[Severity: Medium]
Will taking conn->send_lock unconditionally here stall the shared IB send
CQ tasklet?

All SMC-R links and QPs on an smc_ib_device share one roce_cq_send drained
by a single smc_wr_tx_tasklet_fn(), while smcr_tx_sndbuf_nonempty() and
smcr_cdc_get_slot_and_msg_send() hold conn->send_lock across ib_post_send()
and ib_req_notify_cq().  Whenever send_tasklet polls a completion for a
connection currently posting verbs, it spins on conn->send_lock and stalls
CQ polling, WR slot reclamation, and sndbuf_space wakeups for every other
connection on that device.

smc_atomic_add_bounded() also runs an atomic_try_cmpxchg() loop on
sndbuf_space even when diff =3D=3D 0, such as on consumer-update ACK
completions.

[ ... ]

> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index 5463da416dca7..c65a3633214df 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c

[ ... ]

>  static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pen=
d *pend,
>  			     struct smc_wr_buf *wr_buf)
>  {
>  	struct smc_connection *conn =3D &smc->conn;
> -	union smc_host_cursor cons, fin;
> +	union smc_host_cursor cons, fin, prep, prod, sent;
> +	s64 diff;
>  	int rc =3D 0;
> -	int diff;
> =20
> -	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);
> +	smc_curs_copy(&sent, &conn->tx_curs_fin, conn);
>  	smc_curs_copy(&fin, &conn->local_tx_ctrl_fin, conn);
> -	/* set prod cursor to old state, enforce tx_rdma_writes() */
> -	smc_curs_copy(&conn->local_tx_ctrl.prod, &fin, conn);
> +	smc_curs_copy(&prod, &fin, conn);
>  	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
> +	smc_curs_copy(&prep, &conn->tx_curs_prep, conn);
> =20
> -	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &fin) < 0) {
> -		/* cons cursor advanced more than fin, and prod was set
> -		 * fin above, so now prod is smaller than cons. Fix that.
> -		 */
> -		diff =3D smc_curs_diff(conn->peer_rmbe_size, &fin, &cons);
> -		smc_curs_add(conn->sndbuf_desc->len,
> -			     &conn->tx_curs_sent, diff);
> -		smc_curs_add(conn->sndbuf_desc->len,
> -			     &conn->tx_curs_fin, diff);
> -
> -		smp_mb__before_atomic();
> -		atomic_add(diff, &conn->sndbuf_space);
> -		smp_mb__after_atomic();
> -
> -		smc_curs_add(conn->peer_rmbe_size,
> -			     &conn->local_tx_ctrl.prod, diff);
> -		smc_curs_add(conn->peer_rmbe_size,
> -			     &conn->local_tx_ctrl_fin, diff);
> +	/* cons comes off the wire. Catch up no further than tx_curs_prep,
> +	 * which a conforming peer has not read past and no failover
> +	 * rewinds. The signed distance handles the wrap rollover.
> +	 */
> +	diff =3D smc_curs_signed_diff(conn->peer_rmbe_size, &fin, &cons);

[Severity: High]
Can smc_curs_signed_diff() overflow s16 and rewind the send cursors
instead of catching up if local_tx_ctrl_fin stalls?

smc_wr_tx_process_cqe() clears link->wr_tx_mask before calling
smc_cdc_tx_handler(), and cdc_pend_tx_wr is still decremented when
smc_cdc_tx_handler() skips a pipelined CQE past one peer_rmbe_size.  TX WR
slots therefore keep recycling while local_tx_ctrl_fin stays frozen.  With
a 512MB virtual sndbuf and a 16KB peer_rmbe_size, local_tx_ctrl.prod and
local_rx_ctrl.cons can advance 32768 (0x8000) wraps ahead of
local_tx_ctrl_fin.

On link failover, smc_curs_signed_diff() casts (u16)(new->wrap - old->wrap)
to s16 (-32768), yielding a negative diff.  smc_switch_cursor() then takes
the diff <=3D 0 branch and rewinds tx_curs_sent and local_tx_ctrl.prod 32768
wraps backward, retransmitting already-consumed data.

> +	if (diff > 0) {
> +		diff =3D min(diff,
> +			   smc_curs_signed_diff(conn->sndbuf_desc->len,
> +						&sent, &prep));
> +		if (diff > 0) {
> +			smc_curs_advance(conn->sndbuf_desc->len, &sent, (u32)diff);
> +			smc_curs_advance(conn->peer_rmbe_size, &prod, (u32)diff);
> +			smc_curs_copy(&conn->tx_curs_sent, &sent, conn);
> +			smc_curs_copy(&conn->tx_curs_fin, &sent, conn);
> +			smc_curs_copy(&conn->local_tx_ctrl.prod, &prod, conn);
> +			smc_curs_copy(&conn->local_tx_ctrl_fin, &prod, conn);
> +			smp_mb__before_atomic();
> +			smc_atomic_add_bounded(&conn->sndbuf_space, (int)diff,
> +					       conn->sndbuf_desc->len);
> +			smp_mb__after_atomic();
> +		}
> +	}
> +	if (diff <=3D 0) {
> +		/* set prod cursor to old state, enforce tx_rdma_writes() */
> +		smc_curs_copy(&conn->tx_curs_sent, &sent, conn);
> +		smc_curs_copy(&conn->local_tx_ctrl.prod, &prod, conn);
>  	}
>  	/* recalculate, value is used by tx_rdma_writes() */
>  	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));

[Severity: Medium]
Can smc_switch_cursor() race with the unlocked local_tx_ctrl.prod check in
smc_cdc_msg_recv_action() and leave prod behind cons?

smc_switch_conns() calls smc_switch_cursor() under conn->send_lock without
bh_lock_sock(&smc->sk), whereas smc_cdc_msg_recv_action() runs under
bh_lock_sock(&smc->sk) and checks conn->local_tx_ctrl.prod before taking
conn->send_lock:

CPU0 (bh_lock_sock)                 CPU1 (conn->send_lock)
smc_cdc_msg_recv_action()           smc_switch_cursor()
                                      reads local_rx_ctrl.cons (0)
                                      diff =3D signed_diff(2000, 0) <=3D 0
  local_rx_ctrl.cons =3D 6000
  reads local_tx_ctrl.prod (8000)
  8000 > 6000 -> skips send_lock
  caught_up =3D false
                                      rewinds prod to 2000  <-- prod < cons
                                      peer_rmbe_space =3D smc_write_space()
  peer_rmbe_space +=3D diff_cons  <-- double credit if new TX ran

Neither side catches the send cursors up to cons, so subsequent RDMA writes
retransmit already-consumed bytes and cause the peer to abort the
connection.  smc_cdc_msg_recv_action() also adds diff_cons to
peer_rmbe_space after smc_switch_cursor() already reset it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224070622.3185=
8-6-mjambigi@linux.ibm.com?part=3D4
