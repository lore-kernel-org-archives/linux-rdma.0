Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814498;
	b=kvsBDQi2imHDhntWvyQRu2/RmTGLoB1THNkTNvdDFjkkVXyaJgza9ZHdkMtMJErCPjLZ
	 Lp4nGReI/qjBAZlAiPPSUl80u95L4QCe0VnbG61+P8u3KlHMjYG+FuU39oXPN2zu737rv
	 x7EhkMeHiASVVrSxMmdPmNfQJhMvS3G7GzRuIGJuwkPkGpOWbI/Weq7ydc+16zM4v1GlV
	 VfL8ujulAxfKX9uO1CswCt6EOy+4S+J/1VcKH0LEggDMB5rDqSpMHZcJ7P+9VbI8MXlu+
	 jiXVdQsu9j8yYCs8v8KkhXPkOF69flwDjRootCKbqTqd0m15fiN3JnwnAUhUl/WFH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Td1ZEViDj8EwPkwnkaEU1vVpJLPERSrbB3arDE/2UWo=;
	b=WyYqaARiVMdZzQQ7HaqgLftRlMoOfTTqmJgAaKTCzC/D3awebRtVps1XNB7a8sJOcWtj
	 xsePtpN94Vy2t6FMsYGuJzB08oQcn5Rbbxf7J589weveslPiyUZgvfpxPwa0Jl5tSqbbl
	 ULCbjv3uKidRoGC2YlmNh3HB7R2y/RcWyIco76KdwNEfyUqK4mapT3GJcf1VcMf+m/MfR
	 TW6k0sZl9GrjUsCCm1hnsKfWGmI6y3JRnYvaOGiis2yoOpMqS2Lp+7xOBufRF7CpQ8Jlp
	 Tty3UX2YxFFP20lvi8Ls1nb3RrSykUOoLtepMfSW3mXR0OuUVapHCSdPidB1FojZwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8om36vv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85D4606A684
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 14:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8om36vv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D1F71F000C4;
	Fri,  1 Jan 2027 14:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798814498;
	bh=Td1ZEViDj8EwPkwnkaEU1vVpJLPERSrbB3arDE/2UWo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=C8om36vvWE2uItA2zNdj1EX5mYQs7L3eJe2+BKP57vvrwI4IENOlBU0yli7VppyOl
	 JAnADo/2sv1JL+DveN28zVlYc6zCaIpUMYt/A2FjmO+bkl72D3gomvj27ncZExaB0I
	 rEs92y3tC9DX8K96so6gdXxIBFYr9cqtWPYbvDrwE9nIk4T+FvTGnTg/KCDf59bZXC
	 OKGk3Sw9EQgmwmeO3S2ky0uXrTKuDQ/yD6SmVFVN1+Ya8sSGOu4zthuvGx2z3JZHoL
	 GA78ALv00eKyyY722BnqICiGXdEC6/zggK28+AvQXaeowg2KAlRRsXEz1Lx0BHipb1
	 T46/E1XJFrZBQ==
Message-ID: <sashiko-outbox-294782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/rds: bound the ping/pong messages queued for a
 non-reading peer
Reply-To: sashiko-reviews@lists.linux.dev
To: dontbalabala@gmail.com, linux-rdma@vger.kernel.org
In-Reply-To: <6b36699b.4f39eae3.1766b.c958@mx.google.com>
References: <6b36699b.4f39eae3.1766b.c958@mx.google.com>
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
Date: Fri, 01 Jan 2027 14:41:37 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net/rds: missing valid Signed-off-by trailer in commit message
- [Medium] net/rds: unread loopback pongs pin cp_probe_pending until
  rds_message_put()
- [Medium] net/rds: shared cp_probe_pending quota in rds_send_probe()
  starves handshakes
- [Medium] net/rds: rds_send_ping() latches c_ping_triggered on
  rds_send_probe() -ENOBUFS
- [Medium] net/rds: rds_recv_incoming() starts multipath despite dropped
  handshake pong
- [Medium] net/rds: rds_send_probe() allocates and locks before checking
  probe quota
- [Low] net/rds: inaccurate commit message and queue comment in
  rds_send_probe()
- [Low] net/rds: missing Fixes trailer for unbounded pong queueing fix
--

commit 3439fa798f7438e1a9c24507adbfa87fb488267a
Author: Minghui.Qi <dontbalabala@gmail.com>

> net/rds: bound the ping/pong messages queued for a non-reading peer
>
> rds_send_probe() allocates a message for every ping it answers with a
> pong (and for every keepalive ping it sends) and queues it on the
> connection path's send queue.  Nothing bounds that queue.  A pong that
> cannot be transmitted because the peer's TCP window is closed stays
> queued until the peer reads; on disconnect rds_send_path_reset() moves
> it back to cp_send_queue instead of dropping it, and it is only freed
> when a later connection of the same peer pair reads the backlog, or
> when the network namespace is torn down.
>
> A peer that sends header-only pings (48 bytes each) and never reads
> therefore grows the sender's kernel memory without limit: on a plain
> v7.4-rc7 build in a 2 vCPU KVM guest, 50,000 pings (2.4 MB on the
> wire) from one connection left 43 MB in kmalloc-1k after the socket
> was closed, 100,000 pings 93 MB, with nothing freed while the peer
> stayed silent, and a connection sustains about one million pings per
> second.  The listener is per network namespace (INADDR_ANY:16385),
> RDS/TCP has no authentication, and rds_sysctl_ping_enable defaults to
> 1, so any host that can reach the port of a kernel built with
> CONFIG_RDS (module or built-in) can do this; an unprivileged local
> user can trigger it from a user namespace by loading the module
> through socket(AF_RDS).
>
> Count the ping/pong messages queued on a path and drop a new one
> (-ENOBUFS) once RDS_MAX_PENDING_PROBES (256) of them are pending.  The
> count is taken under cp_lock next to the queue insertion and returned
> in rds_message_put(), the single place where a queued message is
> finally freed, so transmitted and acked pongs, pongs dropped by
> rds_send_path_drop_acked() and the purge in rds_conn_path_quiesce() all
> give the slot back.  A reading peer is unaffected: 5,000 sequential
> ping/pong round trips against a patched kernel were all answered, and
> the same 100,000-ping flood left no trace in the slab top list.
>
> A transmitted pong waits on cp_retrans for an ack like any other
> message; over TCP that ack is TCP's own, delivered through
> rds_tcp_write_space() -> rds_send_path_drop_acked(), which is why the
> counter returns to zero with a reading peer.  A peer that never acks
> at all sees further pongs dropped once 256 are pending, which is what
> the bound is for.
>
> AI assistance: this bug was found with an AI coding assistant
> (GLM 5.4 model) auditing net/rds; the reproducer was run and the fix built
> and boot- tested in QEMU by the same tools (plain and KASAN+lockdep builds
> of v7.4-rc7). The patch is generated against mainline as of a79543c10b2
> (2026-12-24), applies to v7.4-rc7 with offsets, and the flood numbers abo=
ve
> come from a v7.4-rc7 build with it applied. Signed-off-by: Minghui.Qi
> <dontbalabala@gmail.com>

[Severity: High]
The Signed-off-by trailer is appended inline to the last paragraph and
wrapped across two lines, so git does not parse a valid Signed-off-by
trailer.  It needs to be on its own unwrapped line after a blank line.

[Severity: Low]
This fixes unbounded pong queueing originally introduced by commit
5c11559046c4 ("RDS: send.c").  Should this include:

  Fixes: 5c11559046c4 ("RDS: send.c")

[ ... ]

> diff --git a/net/rds/message.c b/net/rds/message.c
> index 47d5e9ab9b109..45b63efcd58b4 100644
> --- a/net/rds/message.c
> +++ b/net/rds/message.c
> @@ -203,6 +203,9 @@ void rds_message_put(struct rds_message *rm)
>  		BUG_ON(!list_empty(&rm->m_sock_item));
>  		BUG_ON(!list_empty(&rm->m_conn_item));
> =20
> +		if (test_bit(RDS_MSG_PROBE, &rm->m_flags))
> +			atomic_dec(&rm->m_inc.i_conn_path->cp_probe_pending);
> +
>  		rds_message_purge(rm);

[Severity: Medium]
Can an unread loopback socket pin cp_probe_pending at
RDS_MAX_PENDING_PROBES even after cp_send_queue and cp_retrans are empty?

On loopback, all local AF_RDS sockets in a network namespace share one
rds_connection.  rds_loop_xmit() delivers the embedded rm->m_inc onto
rs->rs_recv_queue and immediately calls rds_send_drop_acked(), while
zero-byte pongs skip rs_rcv_bytes accounting and loopback congestion in
rds_recv_rcvbuf_delta().

A single unprivileged socket that sends 256 zero-byte pings to 127.0.0.1:0
without calling recvmsg() holds those rm references on rs_recv_queue until
it reads or closes.  Because cp_probe_pending is only decremented in
rds_message_put(), rds_send_probe() then fails with -ENOBUFS for all other
sockets sharing the loopback connection.

Decrementing cp_probe_pending via test_and_clear_bit(RDS_MSG_PROBE,
&rm->m_flags) when the message leaves the connection path queues avoids
tying the per-path quota to loopback receiver lifetime.

[ ... ]

> diff --git a/net/rds/send.c b/net/rds/send.c
> index f38967f65af18..4be5c81500c71 100644
> --- a/net/rds/send.c
> +++ b/net/rds/send.c
> @@ -1524,6 +1524,22 @@ rds_send_probe(struct rds_conn_path *cp, __be16 sp=
ort,
>  		goto out;
> =20
>  	spin_lock_irqsave(&cp->cp_lock, flags);
> +	/*
> +	 * A ping or pong is best-effort and carries no data, but it stays
> +	 * on the send queue (and after a reconnect on the retransmit
> +	 * queue) until the peer reads it.  A peer that stops reading must
> +	 * not be able to make us queue an unbounded number of them: drop
> +	 * this one once the path holds RDS_MAX_PENDING_PROBES of them.
> +	 * The counter is dropped again in rds_message_put() when the
> +	 * message is freed.
> +	 */

[Severity: Low]
This comment inverts the queue transition on reconnect: rds_send_xmit()
moves transmitted messages to cp_retrans, and rds_send_path_reset()
splices cp_retrans back onto cp_send_queue on disconnect.

The commit message also references a non-existent rds_conn_path_quiesce()
instead of rds_conn_path_destroy(), and describes rds_send_ping() as a
keepalive ping rather than the multipath handshake probe gated by
conn->c_ping_triggered.

> +	if (atomic_read(&cp->cp_probe_pending) >=3D RDS_MAX_PENDING_PROBES) {
> +		spin_unlock_irqrestore(&cp->cp_lock, flags);
> +		ret =3D -ENOBUFS;
> +		goto out;
> +	}
> +	atomic_inc(&cp->cp_probe_pending);
> +	set_bit(RDS_MSG_PROBE, &rm->m_flags);

[Severity: Medium]
Can ordinary echo pongs starve RDS_HS_PROBE multipath and generation
handshakes on c_path[0]?

rds_send_probe() applies RDS_MAX_PENDING_PROBES to both peer-triggered
echo pongs and RDS_HS_PROBE control messages carrying RDS_EXTHDR_NPATHS,
RDS_EXTHDR_GEN_NUM, and RDS_EXTHDR_SPORT_IDX.  Once a peer leaves 256
unacked echo pongs queued on path 0, local handshake pings from
rds_conn_shutdown() and handshake pong replies from rds_recv_incoming()
fail with -ENOBUFS.

Exempting RDS_HS_PROBE messages (since rds_send_ping() is already bounded
to one outstanding handshake ping by conn->c_ping_triggered) avoids
starving control handshakes.

[Severity: Medium]
Does returning -ENOBUFS here permanently latch conn->c_ping_triggered in
rds_send_ping()?

net/rds/send.c:rds_send_ping() {
	...
	conn->c_ping_triggered =3D 1;
	spin_unlock_irqrestore(&cp->cp_lock, flags);
	rds_send_probe(cp, cpu_to_be16(RDS_FLAG_PROBE_PORT), 0, 0);
}

rds_send_ping() discards the error from rds_send_probe(), and
conn->c_ping_triggered is only cleared in rds_recv_hs_exthdrs() when a
handshake message arrives.  If cp_probe_pending is full during reconnect
in rds_conn_shutdown(), the handshake ping is dropped and every later
rds_send_ping() returns early even after cp_probe_pending drains to zero.

Clearing conn->c_ping_triggered under cp->cp_lock when rds_send_probe()
returns an error would prevent it from latching.

[Severity: Medium]
Can dropping a handshake pong with -ENOBUFS leave the two endpoints with
mismatched multipath state?

In rds_recv_incoming(), when a handshake ping arrives, rds_send_pong() is
called without checking its return value and rds_recv_hs_exthdrs() ->
rds_start_mprds() runs unconditionally.  If cp_probe_pending is full, the
local side raises conn->c_npaths and opens multipath lanes 1..7, while the
peer never receives the pong and keeps conn->c_npaths at 0 (clamped to 1
in rds_tcp_accept_one_path()), so those lanes cannot connect.

[Severity: Medium]
Should rds_send_probe() check cp_probe_pending before allocating rm and
acquiring cp->cp_lock?

Under a TCP ping flood, rds_send_probe() runs in NET_RX softirq via
rds_tcp_data_ready() -> rds_tcp_read_sock() -> rds_recv_incoming() ->
rds_send_pong().  Checking the limit only under spin_lock_irqsave(&cp->cp_l=
ock)
means every dropped ping still allocates a zeroed kmalloc-1k rds_message,
contends on cp->cp_lock with TX/ACK paths, and frees it through
rds_message_put().

A lockless pre-check on cp_probe_pending before rds_message_alloc(), while
keeping the check under cp->cp_lock before incrementing, would avoid that
softirq slab churn and lock contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b36699b.4f39eae3.1=
766b.c958@mx.google.com?part=3D1
