Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623252;
	b=5Y9acfbOPjfErLDnymdHZU3NsiFo3Pk88GjPMTnHLRXfEhIeo9TUvvyExBaJtTaK+NTh
	 o1GWRjukE3RGMu1Xe2yRwgxdp998bV9/CxMjri8bIY9tPZEA31moYn7fj2BkrescsEzFd
	 p191x2jsrFCWK7E1k93SASf8NmVdyTFsSJ1o+3EMe7S4J+5JcBNd/rXtWdnPn5ZcScM6P
	 lcbfG+C6w/Vl/n6/Q1x21K8O00wAWUwSw1hupbWoZn9hgsNqTtotkMsu9KGQdvhMBehGJ
	 rPqknt69hy9Zt3klg4wz19+pH7i54COcf1KT7zhzFNiUNXNbuq9R02N8sx/t5l80qRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PSIlVNeMv6x6dzXwL7SJNbLMJIwjmazmsIJTTgOYht8=;
	b=h4pJlpEv07op1jnmmOq24CBD43lzLDlMi3QE/Itu2udwVnU9EJY1sgDgpnkKnwRZZU6I
	 40i5tXmyYQzjfKY3nrwr5jjYJfk7Nx6BJvEDQ3tq6wAyd1MrS6irJAphu8kCdBPNLMjX0
	 YC/pcwSWvNLiPjTZPeyqBhaWQuN6QKyszeyUCwqfRt5i3w1yk4BIPCbHRwZ7WbWFB42Ch
	 R33eyd968xZhLNITSEHRPmwVrqv9InVj7pKYbb8ndUGvnp8O/Rm+geHX5e+LamR/lFny9
	 0Wxr9O2vVamGR0VcnxFezMYtxL8gnFyoIpZrP4mvhKMmj73qvriqsLmrITmaTy3zd3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RWi6/a8b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE771606A32D;
	Fri, 18 Dec 2026 19:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RWi6/a8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEC1C1F000D9;
	Fri, 18 Dec 2026 19:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623252;
	bh=PSIlVNeMv6x6dzXwL7SJNbLMJIwjmazmsIJTTgOYht8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RWi6/a8baKfPnE8k2TPUKeM0pRogQFEDzQSgrmf+7uZcUbprclGEdrO6XqKLjm5x9
	 0hmtIUw2mWsrg0tWOJxg8lKWVV52EcF/mbskoZo/6poRXuXjOMeRg6vI6/SK2jhpF/
	 RWeqGCl7uJMBtJe3zxSLyfRJq9Cf5r9X/Qbnm+GhSmNxbcMEXWyS94L1zvSAFrzFuK
	 ujW9kCRbQ1reSy9fbpMdUDi7f9W27asszK3Al5tLyDMlGd8/MfLgHQluMgzQG+Z221
	 cC0aIKwQgNp8sCaWP3sAGCaYYQmYEc+KQWAteTPOMESnFkFgW6LgOtPaXAr1PVheez
	 fQYw50DbIfA4Q==
Message-ID: <sashiko-outbox-278574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 29/83] pipe: tell tasks that ran out of space when a
 reservation ends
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-29-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-29-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:47:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pipe: missing pipe_set_nospace() on signal-interrupted short
  write
- [Medium] pipe: unconditional atomic RMWs and false sharing in
  pipe_set_nospace()
- [Low] pipe: missing usage check in non-blocking pipe_shrink_wait()
- [Low] pipe: unmarked two-step max_usage writes in pipe_resize_ring()
--

commit c4b501a5a13aa933ee1b7ca709ffe21df079a906
Author: Christian Brauner <brauner@kernel.org>

pipe: tell tasks that ran out of space when a reservation ends

This commit adds PIPE_NOSPACE and PIPE_ASYNC_NOSPACE flags to track tasks
that ran out of pipe space without sleeping, so they can be woken or sent
SIGIO when a reservation ends or a read frees space while slots are
reserved.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 6f14a4fd9e8b4..cc459c682aa6f 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -347,6 +353,63 @@ void pipe_unreserve(struct pipe_inode_info *pipe, un=
signed int nr)
>  	}
>  }
> =20
> +/* A task found no space in @pipe and doesn't sleep for it. */
> +void pipe_set_nospace(struct pipe_inode_info *pipe)
> +{
> +	/*
> +	 * Both bits are in one word so a task that sees PIPE_NOSPACE sees
> +	 * PIPE_ASYNC_NOSPACE as well.
> +	 */
> +	if (READ_ONCE(pipe->fasync_writers))
> +		set_bit(PIPE_ASYNC_NOSPACE, &pipe->flags);
> +	set_bit(PIPE_NOSPACE, &pipe->flags);
> +}

[Severity: Medium]
Should pipe_set_nospace() check whether the needed bits are already set
before issuing atomic set_bit() operations?

When pipe->reserved is zero, pipe_read_made_space() returns early without
clearing PIPE_NOSPACE, so the bit stays permanently set on normal pipes.
Every subsequent full-pipe O_NONBLOCK write, splice_pipe_stop(), or
lockless pipe_poll_writable() then loads pipe->fasync_writers from a
separate cacheline and executes redundant atomic set_bit() operations on
pipe->flags.

Because pipe->flags shares a cacheline with hot fields such as
pipe->wake_pending and pipe->prealloc, unconditional lockless set_bit()
calls from pipe_poll_writable() bounce that cacheline away from concurrent
readers and writers.  Checking whether the required bits are already set
first, as pipe_poll() does for PIPE_PSEUDO_EDGETRIGGER, would avoid the
redundant atomic writes.

[ ... ]

> @@ -669,6 +735,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  		/* Wait for buffer space to become available. */
>  		if ((filp->f_flags & O_NONBLOCK) ||
>  		    (iocb->ki_flags & IOCB_NOWAIT)) {
> +			pipe_set_nospace(pipe);
>  			if (!ret)
>  				ret =3D -EAGAIN;
>  			break;

[Severity: Medium]
Does anon_pipe_write() also need pipe_set_nospace() in the
signal_pending(current) branch right below this when ret > 0?

If a blocking write copies partial data, hits a full pipe while slots are
reserved, and exits due to a pending signal, it returns a positive short
count without sleeping.  An EPOLLET or O_ASYNC caller that treats the short
write as pipe-full will then miss the EPOLLOUT wakeup or SIGIO when the
reservation ends or a read frees a buffer.

[ ... ]

> @@ -779,6 +846,27 @@ static long pipe_ioctl(struct file *filp, unsigned i=
nt cmd, unsigned long arg)
>  	}
>  }
> =20
> +/*
> + * Is @pipe writable for poll()? If it isn't we leave the marks and chec=
k again.
> + * We are on pipe->wr_wait by now.
> + */
> +static bool pipe_poll_writable(struct pipe_inode_info *pipe,
> +			       union pipe_index idx, poll_table *wait)
> +{
> +	if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
> +		return true;
> +	if (!(poll_requested_events(wait) & (EPOLLOUT | EPOLLWRNORM)))
> +		return false;
> +
> +	pipe_set_nospace(pipe);
> +	/*
> +	 * Check again after the marks are set. Pairs with the smp_mb() in
> +	 * pipe_clear_nospace().
> +	 */
> +	smp_mb__after_atomic();
> +	return !pipe_is_full_lockless(pipe);
> +}

[Severity: Low]
Can pipe_poll_writable() observe a transient, unadjusted pipe->max_usage
from pipe_resize_ring()?

fs/pipe.c:pipe_resize_ring() {
	...
	if (pipe->max_usage > nr_slots)
		pipe->max_usage =3D nr_slots;

	if (!pipe_has_watch_queue(pipe)) {
		pipe->max_usage =3D nr_slots - pipe->reserved;
		pipe->nr_accounted =3D nr_slots;
	}
	...
}

Both assignments are plain writes that race with lockless
READ_ONCE(pipe->max_usage) readers.  When shrinking a pipe with active
reservations and pipe->max_usage > nr_slots, the first write transiently
publishes nr_slots before the second subtracts pipe->reserved, so
pipe_poll_writable() can falsely report a full pipe as writable and skip
pipe_set_nospace().

Making the two branches mutually exclusive and updating pipe->max_usage
with WRITE_ONCE() would close both the data race and the transient window.

[ ... ]

> @@ -1589,8 +1677,14 @@ static int pipe_shrink_wait(struct pipe_inode_info=
 *pipe, unsigned int arg,
>  	unsigned int usage;
>  	int ret;
> =20
> -	if (!nr_slots || pipe_has_watch_queue(pipe) || nonblock)
> +	if (!nr_slots || pipe_has_watch_queue(pipe))
>  		return 0;
> +	if (nonblock) {
> +		if (pipe->reserved &&
> +		    nr_slots < pipe_buf_usage(pipe) + pipe->reserved)
> +			pipe_set_nospace(pipe);
> +		return 0;
> +	}

[Severity: Low]
Should the nonblock path in pipe_shrink_wait() also check
nr_slots >=3D pipe_buf_usage(pipe)?

The blocking loop below skips waiting when nr_slots < usage because
buffered data alone prevents shrinking.  Without that check here, a
non-blocking F_SETPIPE_SZ asking for fewer slots than current data
occupancy while slots are reserved still sets PIPE_NOSPACE and
PIPE_ASYNC_NOSPACE, causing a spurious EPOLLOUT wakeup and SIGIO when the
reservation ends even though shrinking would still fail with -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D29
