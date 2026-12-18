Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624276;
	b=ty1+7pdNOFomz5592/kBan3KhWZ9TZQjGwpVxtXDcWsTSQIQNATJpQbQGJMRhjvZc/6E
	 uX6Ji2mF1BtJPnk259EOwFRbOSA4P9qQ26ijc1NSjmV8Oh/vbYmFRC3hI2Ooh6D7Yd1lW
	 MXb5IcoUkYp3k+kM4nHzGQ1THcx0v3is3zxru6fwNW0qb9Cke4kGDSMHedoBWls1akhyk
	 O6U8oKxDqj5upU1SEppsxy8nCBJjUimAZCy3df95IDBKN3SWznQ0oGNrfhRPtXqbdWogL
	 cxMkTz5NOw0ycO3Wgmjo5zSflwL8QliCTKGAkK0bvDHgWMEpV7SE4ZmIJMMZCZ91QwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9hjL25QXY7jCUWPWeNmEDcG10Hf+0zNObWhx64LmYy0=;
	b=f3OQKxzmJpsvdd/j/X32bnGc2aUcHCZgk0bbobjKhkgxmbyPmNx1W2d6X+Oh6I8+lg8T
	 ReFTe/ZToUiS/ao3OAJBPy0O1T8ie2UZM+4YBNSSnsfLnYuBM0j3NBj9nRlT+2/R6/tPp
	 sVbyGEoN22q63emWZjhPc6aPcSEktvZsB1CnhooMXqMwDQZQv0+S6RgAR++7H+rhCB06b
	 yVcWT5Y1INrL0ylxXpq9KFlA+DJBb40HM518Oyyi0/7h+sghgNyttqHa7f5AKM1/AYJwN
	 sj0LaRhNKMq/Ymc8XoaiuvrdQNkMgjTvXChHlR4MnpEJDTrfv9XUZRVERyfZhH89nVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGNyDFjo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659B3606A32D;
	Fri, 18 Dec 2026 20:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGNyDFjo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7726F1F000DA;
	Fri, 18 Dec 2026 20:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624276;
	bh=9hjL25QXY7jCUWPWeNmEDcG10Hf+0zNObWhx64LmYy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XGNyDFjoi5LVEs4h3baUenuXnj9FOTHfnjhFTlRO9pl0O7tPqUJKiOJGy2Axz0jG1
	 W6WOu6S9XsFdXUGvrQiBGfG6rAqagq13hunNg9TW3eNkVw9jmCF8G21WfaxrorV2WB
	 DcdKBvXRtj1O3AXnZEkA1RqXUYM0I0oLOirr+0AlhQchSnY6iW/QHa8Xnhw5OIPUg7
	 2ii6OlvJ/YsU2rZ9Y5/TmoEW2387frV9qC/KRoQDuO6SkjGBBgQejvzs5p6fLYLzQz
	 UmUYLI8//sTGON3ntzFxpEwPKAOPa/OZNrCe/KlaWYkdMFqtJ8L6hgmKmqY9FngDnP
	 ru7nPiG2q850w==
Message-ID: <sashiko-outbox-278609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 67/83] pipe: turn the pipe lock into a spinlock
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-67-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-67-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:04:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] pipe: non_block_start() in __pipe_buf_release_nosleep()
  breaks PREEMPT_RT
- [Medium] pipe: unbounded O(ring_size) walk under pipe->lock in
  pipe_ioctl(FIONREAD)
- [Medium] pipe: unbounded small-buffer release under pipe->lock in read
  and vmsplice
- [Medium] splice: byte-only bound walks up to ring_size buffers under
  two pipe locks
- [Medium] virtio_console: pipe_to_sg() copies up to 2 MiB under
  pipe->lock spinlock
- [Medium] pipe: rollback paths free up to 257 pages under pipe->lock
  spinlock
- [Medium] splice: splice_pipe_to_pipe() and link_pipe() walk unbounded
  small buffers
--

commit 65c825ca060d87f7d3f6a63cd25b9293f870f546
Author: Christian Brauner <brauner@kernel.org>

pipe: turn the pipe lock into a spinlock

This commit replaces pipe->mutex with spinlock_t pipe->lock across
__pipe_lock(), __pipe_unlock(), __alloc_pipe_info(), and watch_queue
filter updates.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index f481670e2edcf..d569ee2508135 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -95,7 +95,7 @@ static int pipe_lock_cmp_fn(const struct lockdep_map *a,
>  /* pipe_lock() for a pipe that has files. */
>  static __always_inline void __pipe_lock(struct pipe_inode_info *pipe)
>  {
> -	mutex_lock(&pipe->mutex);
> +	spin_lock(&pipe->lock);
>  }
> =20
>  void pipe_lock(struct pipe_inode_info *pipe)

[Severity: Medium]
Does non_block_start() in __pipe_buf_release_nosleep() trigger
sleeping-in-atomic warnings on CONFIG_PREEMPT_RT?

With CONFIG_DEBUG_ATOMIC_SLEEP enabled, __pipe_buf_release_nosleep()
increments current->non_block_count around ops->release().  Callbacks such
as anon_pipe_buf_release() and generic_pipe_buf_release() call put_page(),
which on the last reference takes zone->lock in free_pcppages_bulk() or
free_one_page().  On PREEMPT_RT, acquiring a spinlock_t calls
__rt_spin_lock() -> rtlock_might_resched() -> __might_resched(), which
logs a sleeping-in-atomic warning and taints the kernel whenever
current->non_block_count is non-zero.

[Severity: Medium]
Can pipe_ioctl(FIONREAD) hold pipe->lock for an unbounded ring walk?

FIONREAD loops over all occupied slots in pipe->bufs under one
__pipe_lock(pipe) hold with no PIPE_HOLD_BUFS limit.  On a pipe enlarged
with F_SETPIPE_SZ (up to 65,536 slots), a single FIONREAD call scans the
entire ring with preemption disabled, causing scheduling latency spikes
and spinlock contention for concurrent readers and writers.

[Severity: Medium]
Can anon_pipe_read() and vmsplice_feed_user() copy and release far more
than PIPE_HOLD_RELEASE buffers in one pipe->lock hold?

Both locked fast paths check only the byte count against PIPE_HOLD_BYTES
(64 KiB) and do not bound the number of buffers processed.  If a pipe is
filled with 1-byte non-mergeable buffers via vmsplice(), a single read()
or vmsplice() can copy and call pipe_buf_release() on up to
min(65536, ring_size) buffers before dropping pipe->lock (256 even on a
default 1 MiB pipe), causing long preemption-disabled latency spikes and
contention.

[Severity: Medium]
Can splice_pipe_to_pipe() and link_pipe() walk up to ring_size small
buffers while holding both pipe spinlocks?

Both functions cap len at PIPE_HOLD_BUFS * PAGE_SIZE rather than counting
processed buffers.  When ipipe holds 1-byte buffers from vmsplice(), len
decrements by 1 per iteration, so the loop can walk up to 65,536 slots
with both ipipe->lock and opipe->lock held and preemption disabled,
causing prolonged double-spinlock contention and latency spikes.

[Severity: Medium]
Does port_fops_splice_write() in drivers/char/virtio_console.c copy up to
2 MiB under pipe->lock?

port_fops_splice_write() calls __splice_from_pipe(pipe, &sd, pipe_to_sg)
while holding pipe->lock, and splice_from_pipe_feed() feeds up to
PIPE_HOLD_RELEASE (32) buffers per lock hold.  For each buffer,
pipe_to_sg() runs kmap_local_page() and memcpy() for up to PAGE_SIZE
bytes, copying up to 128 KiB on 4 KiB page kernels and 2 MiB on 64 KiB
page kernels with preemption disabled, well above PIPE_HOLD_BYTES.

[Severity: Medium]
Can rollback paths in vmsplice_link_fast() and anon_pipe_write_commit()
free up to 257 pages while holding pipe->lock?

In fs/splice.c, vmsplice_link_fast() runs up to 16 IRQ-disabling
get_user_pages_fast_only() calls for up to PIPE_HOLD_BUFS (256) pages
under pipe->lock; if a trailing page faults, its fault path calls
pipe_buf_release() on up to 255 pages before unlocking.  In
anon_pipe_write_commit(), failing to merge calls put_page() on b->mpage
and up to 256 freshly allocated pages while still holding pipe->lock,
even though those batch pages are local and could be freed after
unlocking.  Both paths release 8x PIPE_HOLD_RELEASE pages with preemption
disabled on a default 1 MiB pipe.

[Severity: Medium]
Should splice_pipe_to_pipe() and link_pipe() bound the number of buffers
processed per pipe_double_lock() hold rather than only the byte count?

With pipe_double_lock() now holding two spinlocks simultaneously, clamping
only len to PIPE_HOLD_BUFS * PAGE_SIZE lets link_pipe() perform up to
65,536 atomic pipe_buf_get() increments (or 4,096 on 64 KiB page kernels
even with 4 KiB buffers) and splice_pipe_to_pipe() copy up to 65,536
pipe_buffer entries in a single non-preemptible critical section.  Adding
a buffer-count limit to both loops would bound the dual-spinlock hold
time regardless of buffer size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D67
