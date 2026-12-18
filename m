Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623136;
	b=OhazsNYegBgiC3Rc4+CshZjxMegU/Vl7F6THUH1RJ8HqCibgF75eoIDp6LWt20AieXnU
	 AUvd6V7xVJ7PWjd+syRgNdCDW9OORh6s6wFNMHShYphYJU43CGWQT6O+AYUrH+/Ot7zht
	 WQBDSBSScOFGyxDVTl6AK0XRd//9awteN2HxKlJQHesJX0ahtPxCmgwGVZ1bzYp6+iMFX
	 4ALiuDJoOC07ehWi+7lWHxhk0tb+LoecQMXvUANmY2D6Uh5CavLYSRrXfD5MYrgxIgA2v
	 L4jhosunKFDjYKjjTQ3XxXaXipmYxFqsPlHf7oHUevmEsxjLNn4kmBXI4ihK11cPRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zNuzhMSbRuzA1v2Qpurm6RLTyv7C5aAZm/Ky97Pr2og=;
	b=b3duoNB0MaGOpY5Q4KQR11drmECD4T2ehr5uk3mgqijcFKG7W8JQwlQxPKr+6aKdnqsE
	 cVyw4dnHtUAUnosoYDGjamoJ8eJgCNWY3TqQ2M/QIV4i2Z45Iprnj/fJNQd0x/tleOoVB
	 0OJq906+5Mh032sfTlcsuaLLoVm1Km2NA//3CFF3EF566jAStBx5gEQMbYVicH7POTspO
	 /fdgu1Yi9emIHk8Ul9FCjrjvvCPMga6vtR91ui+h8W4UnylWJqqWBoWs+KpT6MPHEiwex
	 7gB/0qIiz18+jWEBLmNdVe8fLmurOViygtOQrkFNDnHhgWxt40cFXvwPjB09f9RjQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c38kolPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559C0606A32E;
	Fri, 18 Dec 2026 19:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c38kolPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBC581F000D9;
	Fri, 18 Dec 2026 19:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623135;
	bh=zNuzhMSbRuzA1v2Qpurm6RLTyv7C5aAZm/Ky97Pr2og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c38kolPwUVUxyLU1nEhQJNOpSX6o+MAG+kXas56/UxghcND9QjQwFMfURBjTcOdJ+
	 2wjyGF3VmSHed0UfzNrqogoknWN/c89x27WgotGHaDKEBblKWd27kUY3QT1MuaH+pF
	 Ctid5Qjf1I0WVkB13xCHw1M4snLAqU6XsoPPbRo7+dPSKIB/mp9aPlv8Ln24Mp+5fC
	 5xBd2awzX4UnYthMWPMrKU6RVSQ3uPgQs5H1OpVNksU3ywUK4YgAKuHic9y61W3T78
	 kndeR0YX+BDqEmsX7rX3k6trbnoaBgpOgrpqbkePH7rfoKnj/aAxw5HVkpes/Gnctz
	 a+rDzAuSteAzw==
Message-ID: <sashiko-outbox-278569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 28/83] pipe: let a splice reserve slots in a pipe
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-28-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-28-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:45:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pipe: shared PIPE_RESERVE_WAITERS bit loses wakeups in
  pipe_wait_unreserved()
- [Low] pipe: pipe_resize_ring() transiently writes unadjusted
  pipe->max_usage
- [Low] pipe: __pipe_unlock_wake() calls wake_up_all() causing writer
  thundering herd
--

commit bf354334856bde201cffa9ebc316bf4f528a9df2
Author: Christian Brauner <brauner@kernel.org>

pipe: let a splice reserve slots in a pipe

This commit adds pipe_reserve() and pipe_unreserve() helpers to reserve
free pipe slots by subtracting them from pipe->max_usage, along with
PIPE_RESERVE_WAITERS and deferred unlock wakeups so F_SETPIPE_SZ can wait
for reservations when shrinking a pipe.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 9ca7fc233484f..6f14a4fd9e8b4 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -99,10 +99,33 @@ void pipe_lock(struct pipe_inode_info *pipe)
>  }
>  EXPORT_SYMBOL(pipe_lock);
> =20
> +/*
> + * A task that is woken up with the pipe locked blocks on the pipe lock
> + * immediately. So we record such a wakeup in pipe->wake_pending and per=
form it
> + * once the pipe is unlocked.
> + */
> +enum pipe_wake {
> +	PIPE_WAKE_WRITERS	=3D BIT(0),	/* all tasks on wr_wait */
> +};
> +
> +static noinline void __pipe_unlock_wake(struct pipe_inode_info *pipe)
> +{
> +	unsigned int wake =3D pipe->wake_pending;
> +
> +	pipe->wake_pending =3D 0;
> +	mutex_unlock(&pipe->mutex);
> +
> +	if (wake & PIPE_WAKE_WRITERS)
> +		wake_up_all(&pipe->wr_wait);
> +}

[Severity: Low]
Can wake_up_all(&pipe->wr_wait) cause a thundering herd of blocked writers?

anon_pipe_write() sleeps on pipe->wr_wait with
wait_event_interruptible_exclusive() and preallocates pages in
anon_pipe_prefill_and_lock() upon waking, whereas pipe_wait_unreserved()
waits non-exclusively.  Because wake_up_all() ignores exclusive flags and
event masks, ending a reservation while PIPE_RESERVE_WAITERS is set wakes
every blocked writer and poll waiter at once.

Using wake_up_interruptible_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM)
would still wake all non-exclusive pipe_wait_unreserved() waiters while
limiting exclusive writer wakeups to one.

[ ... ]

> @@ -1364,6 +1419,27 @@ static const struct file_operations pipeanon_fops =
=3D {
>  	.splice_write	=3D iter_file_splice_write,
>  };
> =20
> +/*
> + * Wait for a reservation to be given back. Nothing was done yet so a si=
gnal
> + * restarts the call. Returns without the pipe lock in that case.
> + */
> +static int pipe_wait_unreserved(struct pipe_inode_info *pipe)
> +{
> +	set_bit(PIPE_RESERVE_WAITERS, &pipe->flags);
> +	__pipe_unlock(pipe);
> +	if (wait_event_interruptible(pipe->wr_wait,
> +				     !test_bit(PIPE_RESERVE_WAITERS, &pipe->flags)))
> +		return -ERESTARTNOINTR;
> +	__pipe_lock(pipe);
> +	return 0;
> +}

[Severity: Medium]
Can sharing the single PIPE_RESERVE_WAITERS bit as the wait condition lose
a wakeup and hang a shrinking F_SETPIPE_SZ caller?

Suppose a pipe has usage 0 and two active 8-slot reservations (reserved 16),
with CPU0 shrinking to 4 slots and CPU1 shrinking to 8 slots while CPU2
releases one 8-slot reservation:

CPU0                      CPU1                      CPU2
pipe_wait_unreserved()    pipe_wait_unreserved()
  set_bit(...)              set_bit(...)
  __pipe_unlock()           __pipe_unlock()
  wait_event...             wait_event...
                                                    pipe_unreserve(8)
                                                      reserved =3D 8
                                                      clear_bit(...)
                                                    __pipe_unlock()
                                                      wake_up_all()
  (wakes first)
  __pipe_lock()
  4 < 0 + 8 -> loops
  set_bit(...)
  __pipe_unlock()
                            (re-checks condition)
                            bit is set again        <-- sleeps again

CPU1 goes back to sleep waiting for the remaining reservation even though
its 8-slot target already fits.

Also, if a reader drains buffers or a writer adds them while a single
shrink waiter sleeps here, neither anon_pipe_read() nor anon_pipe_write()
clears PIPE_RESERVE_WAITERS, so the waiter stays blocked until the
reservation ends even when its target now fits or should immediately return
-EBUSY.

Enqueuing on pipe->wr_wait before dropping the pipe lock, or waiting on a
monotonic unreserve counter, would avoid losing wakeups between concurrent
waiters.

[ ... ]

> @@ -1423,7 +1499,7 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, =
unsigned int nr_slots)
>  		pipe->max_usage =3D nr_slots;
> =20
>  	if (!pipe_has_watch_queue(pipe)) {
> -		pipe->max_usage =3D nr_slots;
> +		pipe->max_usage =3D nr_slots - pipe->reserved;
>  		pipe->nr_accounted =3D nr_slots;
>  	}

[Severity: Low]
Can pipe_resize_ring() transiently publish an unadjusted pipe->max_usage
and race with lockless readers?

When shrinking a normal pipe with active reservations, the
if (pipe->max_usage > nr_slots) clamp right above writes nr_slots into
pipe->max_usage before the !pipe_has_watch_queue(pipe) block overwrites it
with nr_slots - pipe->reserved, and neither store uses WRITE_ONCE().
Concurrent lockless READ_ONCE(pipe->max_usage) readers such as
pipe_is_full_lockless() and iter_file_splice_write() can observe the
transient inflated value and trigger KCSAN data-race reports.

Moving the clamp into an else branch of if (!pipe_has_watch_queue(pipe))
and using WRITE_ONCE() on both stores avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D28
