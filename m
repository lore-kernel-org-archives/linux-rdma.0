Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872286;
	b=u4LCv/n+4JY9ae3C87hR2M3x4pUIp8DiNoM74irbVH0eU7AiKEmRcFtrUmbtxRjB6p8K
	 GrCCFuWRM8Q4/mZLr/O4tnekn/aCeONthMBnRBl5NlimlcTdxvb2KYELvXnBrDeQME9Gv
	 DMxy7SFTgrpxE01KkTwCe9HUgwXYmLvybHHen5QstPPkC66IkObxXxy2UnUW0/8OB/wD0
	 9Vty17M6CyryZ7GIsesdz39n/yL37k7zdNk8S65GNGtB6/rXhaOz2LN/v0OruFvFIIoo7
	 WTIFR/KCf0Aerg/G4WGu2mG9MBFI0cmgmBZtxsS7OfPeWUC6JV8TBJVchq8H8iHsmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GhHEzvOxLRfWCDgBY5JmuKqp4/KPW8MIc7OdVe3qfKY=;
	b=gHl1fQNmCcy7oMfmGqTduecjYQD+ZOuodqK23EuYu6mfv0jAEq4kT92xUqJL0vzDZoZc
	 z4GZhASk48H1CtTXclV44VnSZaARaen25TwsPXJE6xIIeTizwsSromnpCmFnI7m/h2AYS
	 dgyPD2h0yK8HIs4FAm8Ol/pwgLBMObGZk5c39irGZcGE6f1QhtiARBvGIodJRD0qpGgGn
	 jyD5HxIkwydo7uwOQeaOxj9CaLf+3RRDEGcKCHwQgwAsHOCvM0k9HEf+KmpWr6AyVQVHI
	 FyBx/m8duuCESjnvJ59siJZ7NTQNiKbjdEoZfiQwGptVrrdEcgl7xu2W37MEKWrG+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llmXbLUZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710C4606A31D;
	Thu, 10 Dec 2026 03:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llmXbLUZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E8A1F0092B;
	Thu, 10 Dec 2026 03:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872286;
	bh=GhHEzvOxLRfWCDgBY5JmuKqp4/KPW8MIc7OdVe3qfKY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=llmXbLUZg/oU3us7+UQariIAJqDfngyxr4X1bM//E85onKHMKmsovyNLPOu/1MirR
	 G1PIjuc8qPpI08PV9NB+t3FrVL5xb+21XdnOYN8aLp1znVksfoDt9eauKXDvpqYXEr
	 EmWRQUxFKZkL6hjckJQtQ5QeDYA7T5nZcyLYPlZTNPjDk15/jvbPkzLBCWUG+VGnx1
	 M/7W3ZJ3ObwVYtf7NZBTRXnEZtAf2DhM7DY0c/Yaqczx9Ssi/6TgtHabDMH3uj9W5Q
	 0mmuWYCPy3tMRFpRX82X74xm2Gi1Njj9BN360NWYkVY/ultYkEQJxWRVJHp57+NXj+
	 bzZMOC0HKSEPw==
Message-ID: <sashiko-outbox-260048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/smc: validate peer CDC cursors to prevent
 sndbuf overflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209031014.909327-1-pointerliu@126.com>
References: <20261209031014.909327-1-pointerliu@126.com>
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
Date: Thu, 10 Dec 2026 03:11:25 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net/smc: early CDC in smc_cdc_msg_recv_action() aborts
  handshake
- [High] net/smc: follow-up CDC clears peer_conn_abort set by out_abort
- [Medium] net/smc: diff_cons check falsely aborts SMC-R during link
  failover
- [Medium] net/smc: peer_rmbe_space check races with smc_switch_cursor()
  on failover
- [Low] net/smc: duplicate calls and cursor copies in
  smc_cdc_msg_recv_action()
--

commit 1e9553c9270d12426ad358d5f8d1572cea630a74
Author: Zizhen Liu <pointerliu@126.com>

net/smc: validate peer CDC cursors to prevent sndbuf overflow

This patch validates incoming peer CDC producer and consumer cursors
against buffer sizes and remaining space in smc_cdc_msg_recv_action(),
aborting the connection on invalid values, and clamps writespace in
smc_tx_sendmsg() to conn->sndbuf_desc->len.

> diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
> index 32d6d03df3214..21cc81d670c62 100644
> --- a/net/smc/smc_cdc.c
> +++ b/net/smc/smc_cdc.c
> @@ -332,14 +332,52 @@ static void smc_cdc_msg_recv_action(struct smc_sock=
 *smc,
>  {
>  	union smc_host_cursor cons_old, prod_old;
>  	struct smc_connection *conn =3D &smc->conn;
> -	int diff_cons, diff_prod, diff_tx;
> +	int diff_cons, diff_prod, diff_tx =3D 0;
> +	struct smc_host_cdc_msg rx_ctrl;
> =20
>  	smc_curs_copy(&prod_old, &conn->local_rx_ctrl.prod, conn);
>  	smc_curs_copy(&cons_old, &conn->local_rx_ctrl.cons, conn);
> -	smc_cdc_msg_to_host(&conn->local_rx_ctrl, cdc, conn);
> +	rx_ctrl =3D conn->local_rx_ctrl;
> +	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
> +	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
> +	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);
> +
> +	if (rx_ctrl.cons.count >=3D conn->peer_rmbe_size ||
> +	    rx_ctrl.prod.count >=3D conn->rmb_desc->len)
> +		goto out_abort;

[Severity: High]
Can an early CDC message arriving during the server handshake trip
rx_ctrl.cons.count >=3D conn->peer_rmbe_size and abort a valid connection?

In smc_listen_work(), the server registers the connection for incoming CDC
delivery and sends SMC_CLC_ACCEPT while conn->peer_rmbe_size is still 0,
then waits for SMC_CLC_CONFIRM under lock_sock() before calling
smc_conn_save_peer_info().  In smc_connect_ism(), the client enters
SMC_ACTIVE right after queueing TCP SMC_CLC_CONFIRM and can immediately
send data with cons.count =3D=3D 0.  Because smc_cdc_msg_recv() only takes
bh_lock_sock(), smc_cdc_msg_recv_action() runs concurrently, evaluates
0 >=3D 0 as true, and spuriously resets the connection with ECONNRESET.

> =20
>  	diff_cons =3D smc_curs_diff(conn->peer_rmbe_size, &cons_old,
> -				  &conn->local_rx_ctrl.cons);
> +				  &rx_ctrl.cons);
> +	if (diff_cons > conn->peer_rmbe_size -
> +			atomic_read(&conn->peer_rmbe_space))
> +		goto out_abort;

[Severity: Medium]
Does this diff_cons check falsely abort healthy SMC-R connections during
link failover?

In smc_switch_cursor(), failover rewinds conn->local_tx_ctrl.prod back to
conn->local_tx_ctrl_fin, resets conn->peer_rmbe_space via
smc_write_space(conn), and queues conn->tx_work to resend unconfirmed
bytes.  If data sent on the failing link already reached the peer before
local TX completion, peer_rmbe_space is temporarily inflated up to
peer_rmbe_size.  When the peer's consumer-update CDC arrives on the
surviving link before tx_work retransmits, diff_cons exceeds
peer_rmbe_size - peer_rmbe_space and resets the connection with ECONNRESET.

> +
> +	if (diff_cons && conn->lgr->is_smcd &&
> +	    smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
> +		if (rx_ctrl.cons.count >=3D conn->sndbuf_desc->len)
> +			goto out_abort;
> +		diff_tx =3D smc_curs_diff(conn->sndbuf_desc->len,
> +					&conn->tx_curs_fin, &rx_ctrl.cons);
> +		if (diff_tx > conn->sndbuf_desc->len -
> +			      atomic_read(&conn->sndbuf_space))
> +			goto out_abort;
> +	}
> +
> +	diff_prod =3D smc_curs_diff(conn->rmb_desc->len, &prod_old,
> +				  &rx_ctrl.prod);
> +	if (diff_prod > conn->rmb_desc->len -
> +			atomic_read(&conn->bytes_to_rcv))
> +		goto out_abort;
> +
> +	conn->local_rx_ctrl.common.type =3D rx_ctrl.common.type;
> +	conn->local_rx_ctrl.len =3D rx_ctrl.len;
> +	conn->local_rx_ctrl.seqno =3D rx_ctrl.seqno;
> +	conn->local_rx_ctrl.token =3D rx_ctrl.token;
> +	smc_curs_copy(&conn->local_rx_ctrl.prod, &rx_ctrl.prod, conn);
> +	smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);

[Severity: Medium]
Can publishing conn->local_rx_ctrl.cons before atomic_add() on
conn->peer_rmbe_space race with smc_switch_cursor() and trigger a spurious
abort on the next CDC message?

smc_cdc_msg_recv() holds bh_lock_sock(), whereas smc_switch_conns() holds
conn->send_lock:

CPU0 (bh_lock_sock)                 CPU1 (conn->send_lock)
smc_cdc_msg_recv_action()
  diff_cons =3D smc_curs_diff(...)
  diff_cons <=3D peer_rmbe_size -
               peer_rmbe_space
  local_rx_ctrl.cons =3D rx_ctrl.cons
                                    smc_switch_conns()
                                      smc_switch_cursor()
                                        reads new local_rx_ctrl.cons
                                        atomic_set(&peer_rmbe_space,
                                                   smc_write_space(conn))
  atomic_add(diff_cons,
             &peer_rmbe_space)  <-- peer_rmbe_space > peer_rmbe_size

Because the diff_cons > peer_rmbe_size - atomic_read(&peer_rmbe_space)
check runs even when diff_cons =3D=3D 0, the next CDC message sees a negati=
ve
right-hand side and resets the connection with ECONNRESET.

> +	conn->local_rx_ctrl.prod_flags =3D rx_ctrl.prod_flags;
> +	conn->local_rx_ctrl.conn_state_flags =3D rx_ctrl.conn_state_flags;
> +
>  	if (diff_cons) {
>  		/* peer_rmbe_space is decreased during data transfer with RDMA
>  		 * write
> @@ -355,12 +393,6 @@ static void smc_cdc_msg_recv_action(struct smc_sock =
*smc,
>  		 */
>  		if (conn->lgr->is_smcd &&
>  		    smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {

[Severity: Low]
Can this hot path avoid the redundant calls and cursor copies added to
smc_cdc_msg_recv_action()?

smc_ism_support_dmb_nocopy() is an out-of-line helper in smc_ism.c that
makes an indirect ops call, so caching its result in a local bool avoids
calling it twice when diff_cons is non-zero.  Copying all 48 bytes of
conn->local_rx_ctrl onto the stack and running smc_curs_copy() on
stack-local cursors also adds four extra atomic64 cursor copies per CDC
message, which doubles hashed irqsave spinlock acquisitions on 32-bit
CONFIG_GENERIC_ATOMIC64 builds.  Finally, guarding the diff_prod check
with if (diff_prod && ...) avoids reading conn->bytes_to_rcv on pure-ACK
CDC messages where smc_rx_recvmsg() may be dirtying that cacheline.

[ ... ]

> @@ -421,6 +450,17 @@ static void smc_cdc_msg_recv_action(struct smc_sock =
*smc,
>  		if (!queue_work(smc_close_wq, &conn->close_work))
>  			sock_put(&smc->sk);
>  	}
> +	return;
> +
> +out_abort:
> +	conn->local_rx_ctrl.conn_state_flags.peer_conn_abort =3D 1;
> +	smc->sk.sk_err =3D ECONNRESET;
> +	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort =3D 1;
> +	smc->sk.sk_shutdown |=3D RCV_SHUTDOWN;
> +	smc_sock_set_flag(&smc->sk, SOCK_DONE);
> +	sock_hold(&smc->sk); /* sock_put in close_work */
> +	if (!queue_work(smc_close_wq, &conn->close_work))
> +		sock_put(&smc->sk);
>  }

[Severity: High]
Can a malicious peer defeat out_abort by sending a follow-up valid CDC
message before conn->close_work runs?

out_abort sets conn->local_rx_ctrl.conn_state_flags.peer_conn_abort =3D 1
without latching the abort state or blocking later CDC messages.  A second
valid CDC with peer_conn_abort =3D=3D 0 overwrites conn_state_flags back to=
 0
before smc_close_passive_work() executes, skipping
smc_close_passive_abort_received(), allowing active smc_tx_sendmsg() loops
to keep sending, and leaving a locally closed socket stranded in
SMC_PEERFINCLOSEWAIT instead of SMC_CLOSED with its RMB pinned.

In addition, out_abort mutates
conn->local_tx_ctrl.conn_state_flags.peer_conn_abort under bh_lock_sock()
without conn->send_lock or lock_sock(), racing with bitfield writes to
adjacent flags in smc_close_* helpers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209031014.9093=
27-1-pointerliu@126.com?part=3D1
