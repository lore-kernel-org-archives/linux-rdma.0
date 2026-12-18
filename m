Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623742;
	b=FLz6zxvwsdmUalYBLz4s8RqtoGqsDjMX7zXXO7S2+Sm0gkPyPys/f2dOaeaBj0QUxwKE
	 1OHuScrK3sVD2AYdwN/s/MtI+fHW7fnH5Trc334o9RlamNL4J/Uj61wmJ4GnksD5xC7J8
	 p+NW8Q61Xx4o3SVfioP9KvAl3XtJBdBVEY8FTuQPJpqiTf17Y7HfVFBRRiIF/HsvD8Ri4
	 a/l9gR8gSTxh87uVnx8BcGEXOfQ51MEgBbcqzVdE/uhItlqhhoaPcWsh0PkJkV64+xmVY
	 abx0zoDJNaWGzg7C7QqYQn236RLMx++kig9fKaduYVUEI08Od4unzIWcifnSKgCoKqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZFuFyxmhTB4Vc2T1KAiInCKHzL8VZvwrftg8HEFI68E=;
	b=Ofo9+8sDi1i9M5jptMLUpdi542aJl/ES003CvslfB3YS+/uhLcnQ83QM0RJU5NmDjhy2
	 wDv0ZBVUJF3URlcy5TDdXwg1WI14MfHrHtcYrFeGDWFffreNPqV5lglZt5XwmFUlFA/I4
	 1bMqRNhThcafaTP8TP8IV2qUmzSCVgSdiqH0LOhiinofx59IAg//EpNzuqrrBFRyDhduW
	 BlqC0my43kixX8jv4HFn68cKRiyMVST1zVwtZ+xo1mYBdLbzjfV83N6he0iHfY3+PT/ax
	 V1o2aukUsjOeXZfy5sDrwhycfBOIgzpIoPHm2gBI6BaihvHNVczpw4zVh7ehWlqrvfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPRYuP53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC716606A338;
	Fri, 18 Dec 2026 19:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPRYuP53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCC831F000D9;
	Fri, 18 Dec 2026 19:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623742;
	bh=ZFuFyxmhTB4Vc2T1KAiInCKHzL8VZvwrftg8HEFI68E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YPRYuP53Ghi2e3pwzjwsBBH9AkbYHLYD52lflQjmhKSWQwW8LM5v98rOvTcDCi6Kw
	 SyZ688Vnx2K0xnmb+7uqU9gc0wnYV6IaYdGPU1vsvIvzYh5ayIzl6t7U6ACXMUrebC
	 TK93wDgK43DMa9ReuKGr5rQvXSY0BCaL1/Nz4a/eL/2kX1NzHSGYijRaiJMej0IOmK
	 OD6i6Pm2BzSfWnrphk87S8Qsk+n27ehimNQkbIrHaCUXSlWg3AstezPBu/Wjr1CxSw
	 FjMSYW2+eJl+XHbYUwdwCtNWY6PYQbgS0KD8vSY8EOzkgSMmbCdI68P3v/V3s7fH9b
	 U9+oHJwHBLquw==
Message-ID: <sashiko-outbox-278591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 36/83] pipe: let a consumer claim the buffers at the
 tail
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-36-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-36-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:55:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pipe: redundant wake_next_reader scan after
  pipe_wait_unclaimed() in anon_pipe_read()
- [Medium] pipe: multiplexing claim waiters on rd_wait causes O(N) scans
  and spurious wakeups
- [Low] pipe: premature PIPE_WAKE_SIGIO latching before woken claim
  waiter reads
- [Low] pipe: unconditional set_bit(PIPE_CLAIM_WAITERS) in
  __pipe_claimed() bounces hot cacheline
--

commit 67f6261f2a738cddaf66a488b90cb60a367de4c1
Author: Christian Brauner <brauner@kernel.org>

pipe: let a consumer claim the buffers at the tail

This commit adds pipe->claimed so a consumer can claim buffers at the tail
of a pipe, drop the pipe lock while writing them out, and queue or hand off
to waiting consumers when the claim ends.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 390af8dd2c1c3..b81f447999227 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -431,6 +460,271 @@ static bool pipe_read_made_space(struct pipe_inode_=
info *pipe)
>  	return pipe_clear_nospace(pipe) || pipe->space_waiters;
>  }
> =20
> +/* pipe_claimed() found a claim. Leave a mark for pipe_unclaim(). */
> +bool __pipe_claimed(struct pipe_inode_info *pipe)
> +{
> +	set_bit(PIPE_CLAIM_WAITERS, &pipe->flags);
> +	/* Pairs with the smp_mb() in pipe_tail_freed(). */
> +	smp_mb__after_atomic();
> +	return READ_ONCE(pipe->claimed);
> +}

[Severity: Low]
Can the unconditional set_bit(PIPE_CLAIM_WAITERS, &pipe->flags) bounce a
hot cacheline during an active claim?

pipe->flags shares a cacheline with writer-hot fields such as
pipe->prealloc, so concurrent pipe_poll(), non-blocking readers, and
entering waiters repeatedly dirty that cacheline even when
PIPE_CLAIM_WAITERS is already set.

A blocking reader also calls pipe_claimed() three times in a row before
sleeping (anon_pipe_read() -> pipe_wait_unclaimed() -> pipe_claim_sleep()).
Checking test_bit() before set_bit() (with smp_mb() if already set) and
reading pipe->claimed directly under the pipe lock avoids the extra writes.

[ ... ]

> +/*
> + * The tail of @pipe, which is locked, is free. If a task was turned awa=
y we
> + * record the wakeup and perform it once the pipe is unlocked.
> + */
> +static __always_inline void pipe_tail_freed(struct pipe_inode_info *pipe)
> +{
> +	/*
> +	 * Pairs with the smp_mb__after_atomic() in __pipe_claimed() for the
> +	 * store in pipe_unclaim().
> +	 */
> +	smp_mb();
> +	if (likely(!test_bit(PIPE_CLAIM_WAITERS, &pipe->flags)))
> +		return;
> +	clear_bit(PIPE_CLAIM_WAITERS, &pipe->flags);
> +	pipe->wake_pending |=3D PIPE_WAKE_READERS;
> +	if (pipe_readable(pipe))
> +		pipe->wake_pending |=3D PIPE_WAKE_SIGIO;
> +}

[Severity: Low]
Can latching PIPE_WAKE_SIGIO here deliver a spurious SIGIO on an empty
pipe?

When a woken or handed-off waiter reacquires the pipe lock in
pipe_wait_unclaimed(), pipe_finish_claim_wait() calls pipe_unclaim() or
pipe_tail_freed() before the waiter reads.  Because PIPE_CLAIM_WAITERS is
set and data is still present, pipe_tail_freed() latches PIPE_WAKE_SIGIO.

If the waiter then drains the pipe while writers remain open,
pipe_wake_claim_waiter() returns NULL and __pipe_unlock_wake() still sends
SIGIO (POLL_IN) to fasync_readers.  Deciding whether to send SIGIO in
__pipe_unlock_wake() before unlocking would avoid this.

[ ... ]

> +static void pipe_add_claim_waiter(struct pipe_inode_info *pipe,
> +				  struct wait_queue_entry *wait)
> +{
> +	if (!list_empty(&wait->entry))
> +		return;
> +	wait->flags =3D WQ_FLAG_CUSTOM;
> +	spin_lock_irq(&pipe->rd_wait.lock);
> +	__add_wait_queue_entry_tail(&pipe->rd_wait, wait);
> +	spin_unlock_irq(&pipe->rd_wait.lock);
> +}

[ ... ]

> +static struct task_struct *pipe_wake_claim_waiter(struct pipe_inode_info=
 *pipe)
> +{
> +	struct task_struct *next =3D NULL;
> +	struct wait_queue_entry *wait;
> +	bool handoff =3D false;
> +
> +	/* Lockless: a watch queue adds to its pipe without the pipe lock. */
> +	if (pipe_is_empty_lockless(pipe))
> +		return NULL;
> +
> +	spin_lock_irq(&pipe->rd_wait.lock);
> +	list_for_each_entry(wait, &pipe->rd_wait.head, entry) {
> +		unsigned int flags =3D wait->flags | WQ_FLAG_WOKEN;
> +
> +		/* Only a claim waiter has it, see pipe_add_claim_waiter(). */
> +		if (!(wait->flags & WQ_FLAG_CUSTOM))
> +			continue;

[Severity: Medium]
Does multiplexing claim waiters onto pipe->rd_wait cause O(N) spinlock
scans and spurious wakeups while a claim is held?

While a claim is held with N claim waiters on pipe->rd_wait, every
concurrent wakeup_pipe_readers() in fs/splice.c (and anon_pipe_write() with
PIPE_PSEUDO_EDGETRIGGER) scans all N entries under rd_wait.lock because
pipe_claim_wake_function() returns 0 for non-NULL poll keys.

Neither path checks pipe->claimed, so poll/epoll waiters and fasync_readers
are also woken spuriously even though pipe_poll() returns 0 during a claim.

Conversely, because poll_wait() inserts at the head of pipe->rd_wait while
pipe_add_claim_waiter() appends at the tail, pipe_wake_claim_waiter()
linearly scans past all poll/epoll entries while holding both the pipe lock
and rd_wait.lock.

[ ... ]

> @@ -575,6 +869,17 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *=
to)
>  			ret =3D -EAGAIN;
>  			break;
>  		}
> +		/*
> +		 * Wait for the claim on the tail to end. A signal restarts the
> +		 * read.
> +		 */
> +		if (pipe->claimed) {
> +			ret =3D pipe_wait_unclaimed(pipe, false);
> +			if (ret)
> +				return ret;
> +			wake_next_reader =3D true;
> +			continue;
> +		}

[Severity: Medium]
Is setting wake_next_reader =3D true after pipe_wait_unclaimed() redundant
with __pipe_unlock_wake()?

When a woken or handed-off reader returns from pipe_wait_unclaimed(),
pipe_finish_claim_wait() has already armed PIPE_WAKE_READERS.  If data
remains, __pipe_unlock_wake() already wakes the next claim waiter (or
grants PIPE_CLAIM_HANDOFF) or calls wake_up_all(&pipe->rd_wait).

anon_pipe_read() then runs wake_up_interruptible_sync_poll() on
pipe->rd_wait, scanning all remaining claim waiters under rd_wait.lock
because pipe_claim_wake_function() returns 0 for non-NULL keys.

Across N queued readers this causes O(N^2) IRQ-disabled lock scans and
spuriously wakes poll/epoll or exclusive waiters even when
PIPE_CLAIM_HANDOFF was just granted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D36
