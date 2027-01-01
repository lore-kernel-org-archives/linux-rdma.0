Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814519;
	b=zFZm9GpVBVxU9V2/ZhlpPE7YlpknhFlh+92xta4Ivv7LK1Xm5VyTe5UzkL8VaVqCDxYE
	 l6T2gAiQXswFYEnTeXvMG6gdjTv0+PtucsIQlpHpTTOJcAuB2bAbiXeehYXFW65jmioj+
	 Shxl2QEuklPQkmHiVwd9ZgWFbjqA69+64sEVZFiqxbfqEW83cg7Mp9eil1XWsBKZ79ayc
	 ppRG99CZeponCnxhadNBvHz5zbbTo5fr2ENrQUJDsuSsAy4KGGiMmXjslR7vXtfZufE7G
	 q6kW1IGqJi69KOwLZwnJjSKjqa/h/eOyBjDkegC/h5Xk1fheEnMOzyfOERh9dNUEPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m7aIVKQSm2AhEOZTaWQDCO7LEguNcatpL5Lxz7JeJjk=;
	b=EwI6b+1ofLaTKUW9wyhzUJs24+iyw7ju1ESpqBHQ5Q9TPw0rcncpPQayD/La/hdWaGCK
	 6tfvQRoljsoWg0HELJkylaU3E6ENEBUZTcwlXobtESlrHpFq86BOLfxgJCSQTzJcuKE/u
	 i7KcfgFVTcOyDqZoc/MsEkIo4ak/DX3+hl80ZcmfYWQRxu6/T60uYahqLsY3nju6Z9Ryc
	 f0O7eVx5QmOY/cCnmddLRZD/+sV57KITLaGDEI3Bc7Yv4Aq9vcT7bqG6TKIrNoOIhsDeC
	 JoYUJtsPgLA4kwq3d11hcylzaud0j5xA9SeGKfolPUw7OPcBM1PYnbioGgp1DSceVaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTjqRJ54;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF64606A31F
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 14:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTjqRJ54
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA5B1F000C4;
	Fri,  1 Jan 2027 14:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798814518;
	bh=m7aIVKQSm2AhEOZTaWQDCO7LEguNcatpL5Lxz7JeJjk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mTjqRJ5431S6rPxJFgHzwFlfEmIZBbwZmP1c8vy1rD9qRYrrg7l47F5dt4KxxabCj
	 f8lY6Sog09sMdnvBB7T2QLFER0hXzlcEIVNQcHYxfdQSb7jd6lAP/luUgwef876Qhe
	 RM+hMMhbGe06/ch+Tc3vRGmPzxAhnXjAgl7h6TdnX692rOCrn6lNrFpcEoDmvFFr4z
	 fiNeFCv6aNVGCGCQyKtFyCzPtDK70o1tFfxj+/E8JERDNNtNz8UuHQmxkkuB1xszCS
	 l2rwOQNeHHAHzxk1qOa+z7+rwVuruEHJBrSOl5/bnz9bHbIi45E0kEz031vAC3wa9I
	 AK6tOyrDmLpxw==
Message-ID: <sashiko-outbox-294783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/rds: honour receive buffer congestion on loopback
Reply-To: sashiko-reviews@lists.linux.dev
To: dontbalabala@gmail.com, linux-rdma@vger.kernel.org
In-Reply-To: <6b3669a9.5eecfb6a.1ac6ea.5a0d@mx.google.com>
References: <6b3669a9.5eecfb6a.1ac6ea.5a0d@mx.google.com>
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
Date: Fri, 01 Jan 2027 14:41:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net/rds: lost loopback congestion wakeups when c_laddr differs
  from c_faddr
- [Medium] net/rds: loopback congestion updates disrupt global monitor
  across namespaces
- [Medium] net/rds: loopback congestion path causes lock contention and
  kworker overhead
- [Low] net/rds: missing Fixes trailer for loopback congestion
  regression f1693c63ab13
--

commit 99b2f6cfa0aa68f7688a0d3f75260d18ea526afe
Author: dontbalabala@gmail.com <dontbalabala@gmail.com>

> net/rds: honour receive buffer congestion on loopback
>
> rds_recv_rcvbuf_delta() returns early for sockets bound to a loopback
> address ("loop transport doesn't send/recv congestion updates"), so a
> receiver on the same host never reports congestion and the sender's
> rds_cong_wait() never waits.  rds_loop_xmit() also releases the
> sender's send buffer as soon as the message has been queued on the
> receiver, so neither SO_SNDBUF nor SO_RCVBUF bounds the amount of
> data a pair of loopback sockets can make the kernel hold.  On a kernel
> with RDS (built in or loaded), any local user with two AF_RDS sockets
> bound to 127.0.0.1 can queue messages until the machine runs out of
> memory: with SO_RCVBUF set to 8192 on the receiver, an unprivileged
> sender queues all of 5000 x 100000 bytes (500 MB) in 379 ms on
> v7.4-rc7 and in 705 ms on mainline as of a79543c10b2 while the
> receiver never reads, and MemAvailable drops by about 410 MB and
> 449 MB respectively.  All of it is uncharged kernel memory, released
> only when the receiving socket closes.
>
> The loop transport delivers on the sending connection with the
> addresses swapped, so the receiving socket's port lives in that
> connection's far congestion map, which is also the map the sender
> waits on.  Use that map for the loop transport at the three call
> sites and drop the early return, so a loopback sender is told to wait
> exactly as it is over RDS/TCP: non-blocking sends fail with ENOBUFS
> once the receiver's queue exceeds rds_sk_rcvbuf(rs) (the SO_RCVBUF
> the caller asked for, i.e. half of sk_rcvbuf), and blocking ones wait
> until it has drained to below half of that.  The congestion update
> message the loop connection now carries is already consumed by
> rds_loop_xmit().  Verified with the reproducer described above: with
> the patch a non-blocking sender gets ENOBUFS after the first message
> and a blocking one waits after it, and a concurrent reader brings all
> 5000 messages through on both v7.4-rc7 and mainline.
>
> The remote side is unchanged: a peer that ignores RDS congestion
> updates can still grow the receive queue of any bound socket over
> RDS/TCP without bound; that memory is released only when the receiving
> socket closes.  Whether to add a hard limit there, and what to do when
> it is hit, is left to the maintainers.
>
> This patch is independent of the 2026-12-27 proposal
> "[PATCH net] rds: isolate congestion maps by network namespace", which
> changes which congestion map a connection holds; it only reads the
> connection's existing local/far map pointers, so the two apply in
> either order.
>
> AI assistance: this bug was found with an AI coding assistant
> (GLM 5.4 model) auditing net/rds; the reproducer was run and the fix built
> and boot- tested in QEMU by the same tools (plain and KASAN+lockdep builds
> of v7.4-rc7 and of mainline as of a79543c10b2). The numbers above come fr=
om
> those runs; the patch is generated against mainline as of a79543c10b2
> (2026-12-24) and applies to v7.4-rc7 with offsets.
>
> Assisted-by: GLM 5.4 <dontbalabala@gmail.com>
> Signed-off-by: Minghui.Qi <dontbalabala@gmail.com>

[Severity: Low]
This fixes a regression where loopback sockets stopped enforcing SO_RCVBUF
congestion.  Should this include:

  Fixes: f1693c63ab13 ("rds: avoid unenecessary cong_update in loop transpo=
rt")

> diff --git a/net/rds/recv.c b/net/rds/recv.c
> index 96c0d30e4a4ae..63a646369964b 100644
> --- a/net/rds/recv.c
> +++ b/net/rds/recv.c
> @@ -100,6 +100,17 @@ void rds_inc_put(struct rds_incoming *inc)
>  }
>  EXPORT_SYMBOL_GPL(rds_inc_put);
> =20
> +/* The congestion map that holds the receiving socket's port.  The loop
> + * transport delivers on the sending connection with the addresses swapp=
ed,
> + * so the receiving address is the connection's far address there.
> + */
> +static struct rds_cong_map *rds_recv_cong_map(struct rds_incoming *inc)
> +{
> +	if (inc->i_conn->c_trans->t_type =3D=3D RDS_TRANS_LOOP)
> +		return inc->i_conn->c_fcong;
> +	return inc->i_conn->c_lcong;
> +}
> +

[Severity: High]
Can blocking senders hang permanently in rds_cong_wait() when a loopback
connection has distinct local and far addresses?

When a socket bound to 127.0.0.1 sends to 127.0.0.2 (or between two distinct
local addresses promoted to rds_loop_transport in __rds_conn_create()),
c_lcong is map(A) and c_fcong is map(B).  rds_cong_add_conn() links the
A -> B connection only onto map(A)->m_conn_list, never onto
map(B)->m_conn_list.

When the receiver drains its queue or closes, rds_recv_rcvbuf_delta() clears
the port bit in map(B) and calls rds_cong_queue_updates(map(B)), which walks
map(B)->m_conn_list.  The A -> B connection is absent from that list, and e=
ven
if a reverse B -> A loop connection is present, rds_loop_xmit() calls
rds_cong_map_updated(conn->c_fcong, ~(u64)0), waking map(A)->m_waitq rather
than map(B)->m_waitq.

Because rds_cong_map_updated() is the only caller of wake_up(&map->m_waitq),
map(B)->m_waitq is never woken, leaving blocking sendmsg() calls stuck in
rds_cong_wait() and dropping poll()/RDS_CONG_MONITOR uncongested
notifications.  For loopback delivery, waking local waiters on map directly
outside rs_recv_lock instead of routing through map->m_conn_list and
rds_loop_xmit() would avoid this.

> @@ -115,10 +126,6 @@ static void rds_recv_rcvbuf_delta(struct rds_sock *r=
s, struct sock *sk,
>  	else
>  		rds_stats_add(s_recv_bytes_removed_from_socket, -delta);
> =20
> -	/* loop transport doesn't send/recv congestion updates */
> -	if (rs->rs_transport->t_type =3D=3D RDS_TRANS_LOOP)
> -		return;
> -
>  	now_congested =3D rs->rs_rcv_bytes > rds_sk_rcvbuf(rs);

[Severity: Medium]
Does removing this early return allow an unprivileged loopback socket to wi=
pe
rs_cong_mask and trigger spurious wakeups on unrelated RDS sockets across
users and network namespaces?

Any unprivileged user, including inside an unprivileged userns+netns, can b=
ind
two AF_RDS sockets to 127.0.0.1 and toggle receive-buffer congestion.  That
now runs rds_cong_queue_updates() -> rds_send_xmit() -> rds_loop_xmit(), wh=
ich
calls rds_cong_map_updated(conn->c_fcong, ~(u64)0).

rds_cong_map_updated() operates on global state without user or netns check=
s:
it increments rds_cong_generation, wakes rds_poll_waitq, and walks the glob=
al
rds_cong_monitor list.  Passing portmask ~(u64)0 clears all 64 bits of
rs_cong_mask and delivers spurious RDS_CMSG_CONG_UPDATE wakeups to every
monitoring socket on the host.

[Severity: Medium]
Does routing loopback congestion transitions through rds_cong_queue_updates=
()
introduce lock contention and kworker churn on the loopback send/receive pa=
th?

rds_cong_queue_updates() takes the global IRQ-disabling rds_cong_lock under
rs_recv_lock and queues cp_send_w on every connection sharing
map->m_conn_list, which is keyed only by IP address across all 127.0.0.1
connections on the host.

On congestion onset during rds_send_xmit() -> rds_loop_xmit() ->
rds_recv_rcvbuf_delta(), the congestion bit is already visible in memory, y=
et
c_map_queued still triggers a GFP_NOWAIT rds_cong_update_alloc() and three
rds_loop_xmit() passes on 4KB-page kernels.  Meanwhile the already-queued
krds_cp_wq worker collides with RDS_IN_XMIT and arms a 2-jiffy delayed retry
for an empty queue, and congestion-clear wakeups pay an extra krds_cp_wq
context switch before wake_up(&map->m_waitq).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6b3669a9.5eecfb6a.1=
ac6ea.5a0d@mx.google.com?part=3D1
