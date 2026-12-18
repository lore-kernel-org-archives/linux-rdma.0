Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623137;
	b=31pmywVyzbBOXwisdkdcDNkyGpjwcvYfrZJSIY6DKmBoDuHLZgwVWMSRZKGm7kJGNogu
	 sqUpdWs7TXLFrPLaA9kMk4ikOGTiiuAPfpTuIFUMfb2MvoDbmoNqiIA5W+MYLMBHvNAp5
	 TG4M+LepdfQSdvQxWrsrcB2UMurJNeH0qwDyxaohNjnYNe/6uJ0jVV0x2J0SdfQLuqm2p
	 zolE45YxoscRPyySHksJ66Vv5FO8uFjBIsfIJocR7xEV4k+vvUrtnk4/M1czIk6KRxl4n
	 RtG6Gr9rHy9U3Lzo7MdNBmZ/7FgmMXGdaVUDpMN2GfVC1OZOpmpiChqpKkNp8Tql0Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s/HOhkdx8DdV5OaEBwmwLoswH0raZPQH8iCHWaGzx+Q=;
	b=oqr3AH1Zvytt8bm9pAM8zgBzoGitE381eU++v2PAf1XPCqV1gqDl3ZRzbmO2b/IoRAsJ
	 daEffFlu1Rllm7iLTNMWT0gv6YSXdWQ9Q1qbadzagJLnbjqK0gYyBPm70bQdGun7gEKaN
	 W/BQWKoo/CxouniB8883Nk1133sCwgmClMKD5iJRTrL7BatA9DgNwIRNEdo8WaCqej4RW
	 dqCX9FkQmDQqcaeApB0JhP9EmnJqIIqS8IDWRMI51dBuE75U1nqiVelyVpGf+0rBcQe+9
	 kmDsUokbKV5oc7jdKcRbk3UPPMTVkFwkToDhsxwy+aLuHXGBX4T0rAtgWNqWScE4Ygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ+rXx3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677B3606A338;
	Fri, 18 Dec 2026 19:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZ+rXx3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 182601F000DA;
	Fri, 18 Dec 2026 19:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623137;
	bh=s/HOhkdx8DdV5OaEBwmwLoswH0raZPQH8iCHWaGzx+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GZ+rXx3xZiP2bLaX2nk0uWxvFdnmGQH66Jmxetm5HSy2trLXf8vKs5nVH8f8Mr6hU
	 CIRtSEE7tOZtjtkmwrPwpk69duEL/nDurz8UW6M2cRNRbBwE0AXNtEBpnj6Ker98iE
	 F9daQi6OAH9CjVjRP3G3U74p4XJpOAXRkCy/oxF1Tuhj3weG3KAasyYeO+H6LbRTIR
	 HS9aTdUqNVRX1Xbrl+P/guyAS0h1/6UKCZi8D28MivcQWFWvZCxpg3/4h9e40x3puP
	 PV80o34oqqnwVMbi+/uTW1Rmku8a08IAnEg+xMc9RknpboW+XgLEXSxJMGM7CKPNce
	 7WNJ05+pgjfTA==
Message-ID: <sashiko-outbox-278570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 10/83] net/smc: don't take the socket lock when a
 pipe buffer is released
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-10-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-10-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:45:35 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net/smc: deferred splice_work breaks SIOCATMARK and OOB skip
  after splice()
- [Medium] net/smc: smc_rx_splice_work() can block smc_close_wq workers
  on lock_sock()
- [Medium] net/smc: deferred splice_pending decrement defeats RMB reuse
  on close
- [Medium] net/smc: undrained splice_bufs in smc_rx_recvmsg() causes
  poll spin and stalls
- [Low] net/smc: smc_rx_consume_spliced() sends redundant CDC updates
  per buffer
--

commit a5a523c1fb4d90ee4e2c7e8f0f3d3c6adf2c0a6c
Author: Christian Brauner <brauner@kernel.org>

net/smc: don't take the socket lock when a pipe buffer is released

This commit removes lock_sock() from smc_rx_pipe_buf_release() by queuing
released pipe buffers onto a lockless list in struct smc_connection and
scheduling smc_rx_splice_work() on smc_close_wq to update the consumer
cursor and conn->splice_pending.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 788535872fb2a..113240df96dcd 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c

[ ... ]

> @@ -143,8 +144,9 @@ static bool smc_rx_consume_spliced(struct smc_sock *s=
mc)
>  }
> =20
>  /* The connection is freed and nothing is given back to the peer anymore=
. What
> - * the pipes have released is freed here, the rest when they release it.=
 A
> - * connection that has spliced anything is freed with the socket lock he=
ld.
> + * smc_rx_splice_work() has seen released is freed here, the rest when i=
t gets
> + * to it. A connection that has spliced anything is freed with the socke=
t lock
> + * held.
>   */
>  void smc_rx_forget_spliced(struct smc_connection *conn)

[Severity: Medium]
Can deferring the conn->splice_pending decrement to smc_rx_splice_work()
defeat RMB reuse on close?

When an application reads the pipe and immediately calls close() on the SMC
socket, smc_close_wq (a normal-priority WQ_PERCPU workqueue) has usually not
run smc_rx_splice_work() yet.  smc_conn_free() calls smc_rx_forget_spliced()
under lock_sock(sk), which does not drain conn->splice_bufs or update
conn->splice_pending.

Right afterward, smc_buf_unuse() checks !atomic_read(&conn->splice_pending),
sees it non-zero even though all pipe page references are already dropped,
and takes smc_buf_discard() instead of returning the RMB to the reuse pool.

That acquires down_write(&lgr->rmbs_lock) across the link group and
unregisters and frees the RMB.  Draining conn->splice_bufs in
smc_rx_forget_spliced() would preserve reuse.

[ ... ]

> @@ -162,31 +164,66 @@ void smc_rx_forget_spliced(struct smc_connection *c=
onn)
>  	}
>  }
> =20
> -static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
> -				    struct pipe_buffer *buf)
> +/*
> + * The pipe is done with the spliced data on conn->splice_bufs. Update t=
he
> + * consumer cursor so that the peer can reuse the space. That needs the =
socket
> + * lock which smc_rx_pipe_buf_release() can't take.
> + */
> +static void smc_rx_splice_work(struct work_struct *work)
>  {
> -	struct smc_spd_priv *priv =3D (struct smc_spd_priv *)buf->private;
> -	struct smc_connection *conn =3D &priv->smc->conn;
> -	struct smc_sock *smc =3D priv->smc;
> +	struct smc_connection *conn =3D container_of(work, struct smc_connectio=
n,
> +						   splice_work);
> +	struct smc_sock *smc =3D container_of(conn, struct smc_sock, conn);
> +	struct smc_spd_priv *priv, *next;
>  	struct sock *sk =3D &smc->sk;
> -	bool wake;
> +	struct llist_node *bufs;
> +	unsigned int nr =3D 0;
> +	bool wake =3D false;
> =20
> -	lock_sock(sk);
> -	if (conn->freed) {
> -		/* Nothing goes back to the peer anymore so drop the entry. */
> -		list_del_init(&priv->list);
> -		release_sock(sk);
> -		kfree(priv);
> +	bufs =3D llist_del_all(&conn->splice_bufs);
> +	if (!bufs)
>  		goto out;
> +
> +	lock_sock(sk);

[Severity: Medium]
Can an unprivileged user starve smc_close_wq on a CPU by blocking
smc_rx_splice_work() on lock_sock(sk)?

smc_close_wq is a single global WQ_PERCPU workqueue with WQ_DFL_ACTIVE
(1024) workers per CPU shared across all users and network namespaces.  A
user can hold lock_sock(sk) across a blocking page fault in
smc_tx_sendmsg() (via memcpy_from_msg(), e.g. with FUSE or userfaultfd) on
1024 spliced sockets and release their pipe buffers on the same CPU.

That pins all 1024 kworkers in smc_rx_splice_work() and stalls splice_work,
close_work, and abort_work for every other SMC user on that CPU.

> +	llist_for_each_entry_safe(priv, next, bufs, node) {
> +		nr++;
> +		if (conn->freed) {
> +			/* Nothing goes back anymore so drop the entry. */
> +			list_del_init(&priv->list);
> +			kfree(priv);
> +		} else {
> +			priv->released =3D true;
> +		}
>  	}
> -	priv->released =3D true;
> -	wake =3D smc_rx_consume_spliced(smc);
> +	if (!conn->freed)
> +		wake =3D smc_rx_consume_spliced(smc);

[Severity: Low]
Does smc_rx_consume_spliced() still send a CDC update per buffer instead of
coalescing the batch?

smc_rx_consume_spliced() calls smc_rx_update_cons() ->
smc_tx_consumer_update() on every entry in conn->splice_list.  Draining a
multi-buffer batch can cross conn->rmbe_update_limit repeatedly and post
multiple RDMA/ISM CDC messages under one lock_sock(sk) hold.

This also contradicts the commit message's claim that the cursor is updated
for all released buffers at once.  Advancing the cursor across the batch
and calling smc_tx_consumer_update() once after the loop would coalesce it.

[ ... ]

> +static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
> +				    struct pipe_buffer *buf)
> +{
> +	struct smc_spd_priv *priv =3D (struct smc_spd_priv *)buf->private;
> +	struct smc_connection *conn =3D &priv->smc->conn;
> +	struct sock *sk =3D &priv->smc->sk;
> +
>  	put_page(buf->page);
> -	sock_put(sk);
> +	sock_hold(sk); /* sock_put in splice_work */
> +	llist_add(&priv->node, &conn->splice_bufs);
> +	if (!queue_work(smc_close_wq, &conn->splice_work))
> +		sock_put(sk);
>  }

[Severity: Medium]
Does deferring conn->local_tx_ctrl.cons updates to smc_rx_splice_work()
break OOB skipping and SIOCATMARK after splice()?

In non-inline OOB mode, if splice(N) -> read(pipe, N) -> splice(M) runs
before smc_rx_splice_work() executes, smc_rx_recvmsg() computes the next
offset as local_tx_ctrl.cons + splice_pending without skipping the urgent
byte at offset N.

The urgent byte is then spliced into the regular stream, and when
smc_rx_splice_work() later skips it and advances by M, the trailing regular
byte at N + M is silently dropped.

In SO_OOBINLINE mode, smc_ioctl() for SIOCATMARK likewise reads the stale
conn->local_tx_ctrl.cons under lock_sock(sk) and returns 0 instead of 1
after the pipe is drained.  Draining conn->splice_bufs under lock_sock(sk)
in smc_rx_recvmsg() and smc_ioctl() would prevent both regressions.

[Severity: Medium]
Can leaving conn->splice_bufs undrained in smc_rx_recvmsg() cause
poll()/recv() busy-spins and extra scheduling stalls?

smc_poll() reports EPOLLIN whenever conn->bytes_to_rcv is non-zero,
regardless of conn->splice_pending.  After draining a pipe, a task using
poll() and non-blocking recv() spins in EPOLLIN -> -EAGAIN on the same CPU
until the normal-priority WQ_PERCPU smc_close_wq worker preempts it.

Blocking recv() also sleeps in smc_rx_wait_splice() instead of consuming
released buffers in place, and single-threaded splice() loops delay peer
cursor updates until preemption.  Draining conn->splice_bufs under
lock_sock(sk) in smc_rx_recvmsg() avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D10
