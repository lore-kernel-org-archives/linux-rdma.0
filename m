Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623394;
	b=KEQi4NGEg6W69GPQK6EuOl5aAf5No7baCgiARFeeTxoxXe0X5YXduDEPLdzxProzua6s
	 uRBBNvG+MSjth7l9In2rx/8jrtXHwkcofMZQ33+SPY2qIHehP21HTKIpNDzknY16nd+kp
	 zPjj3HuR/mMx0wJ6WRMzXpP8NwfQL/jBN0iuhZUS2wfcqXfcOb8y+p+l1HIvpPark6w77
	 LlrmNaSWnU/Rvs2taP7TDEWTYkz9kgOUNppcAPj9hp6nGPxZl6vpUsN878XHJlvRwa99g
	 exhziJ5AOEXfdsGTzc/cDxB738Zg/dWFfBjHvLZxQNIHNpXa1SCIbKDr0o6ztQZjxyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CjTAhQ9WOFWXRMnGdzPUxZO0Zzwqsr6UiEH83d2w8jI=;
	b=4MtHkGDXJDP/lHFjGYokndgwV+URQdylNKwPchqaJE89Jmxk2ulqQhOCgSLxkRfvepyW
	 FCmmKhWEGtwkL/nLC0/fMx6ELUO2OOl11OylpgH3GgJaXs+qsFzO014GuqI3cmwVd7t/3
	 oxS6JGpMXNr6FsA7sYhq6a/whYUH4/izjnUTGHs3nSkbVPnPsKdI+8afcOsKeNGBHZo6o
	 3NTaoF93vjsOEUVnQIJJCvnqWt3w41fxervkDlF6XFx4ZxE8NPzOiPJMsEolQgkuZ7o7T
	 8dFyjlE1TyHbduo4EplDgja+u//BWzkBX4oFGWYyLzn3+EMjL1EhVZt9WW6ERBzH8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liQllOWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7B9606A32E;
	Fri, 18 Dec 2026 19:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=liQllOWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A5B1F000D9;
	Fri, 18 Dec 2026 19:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623394;
	bh=CjTAhQ9WOFWXRMnGdzPUxZO0Zzwqsr6UiEH83d2w8jI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=liQllOWN+4VUX1czU7UtdGtOrCLGnxvC6f+5ppdHgkjNiMibXRhpBB/WEnQ/w6hYg
	 F4lqTA8432IQxoVSPjhjMYlbg5J75A7+ysfJ2m3INeFlBglLfy1tl0FWvFIRnkg65Q
	 UhkuA+/CklvAv1l4kaZZstMZVOZeYS5VtvMjVSdN/x5CFf1owmXLpL2EnPHzOCXh4C
	 wfHcvTf4QcP+DbuXkn4o2/fbX/XkbRcBmVd/wpJ36ShoOoupaqVAjXfrRoZI+wyV1J
	 ltEudqhYKRX0XxPM+svqfcqV89fGRpUAZpjS002B5hRCU3geLhdvBjzDA42udGk5Dj
	 Tntg/o5KtwLLA==
Message-ID: <sashiko-outbox-278577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 33/83] splice: read into the private pipe when
 filling a pipe from a file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, =?utf-8?b?QWhlbGVuaWEgWmllbWlhxYRza2E=?= <nabijaczleweli@nabijaczleweli.xyz>, "Kir
 Kolyshkin" <kolyshkin@gmail.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-33-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-33-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:49:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] splice: PIPE_HOLD_BUFS cap in splice_file_to_pipe() breaks
  /dev/fuse splice
- [High] splice: splice_read_slots() under-reserves /dev/fuse
  scatter-gather write slots
- [Medium] splice: self-triggered PIPE_NOSPACE forces wr_wait spinlock
  on short splices
--

commit ccb501efdcf7557fa0cde20876ea7a650ab2a1c5
Author: Christian Brauner <brauner@kernel.org>

splice: read into the private pipe when filling a pipe from a file

This commit changes splice_file_to_pipe() to reserve pipe slots, drop
the pipe lock while reading into the task's private pipe, and then
reacquire the lock to move the buffers into the destination pipe.

> diff --git a/fs/splice.c b/fs/splice.c
> index e8889b998ea79..41a69cd02ae0b 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -1231,19 +1231,142 @@ static int splice_pipe_to_pipe(struct pipe_inode=
_info *ipipe,

[ ... ]

> +static unsigned int splice_read_slots(struct file *in, size_t len)
>  {
> +	if (splice_reads_fragments(in))
> +		return UINT_MAX;
> +
> +	/* do_splice_read() doesn't read more than this at a time. */
> +	len =3D min_t(size_t, len, MAX_RW_COUNT);
> +	return DIV_ROUND_UP(len + PAGE_SIZE - 1, PAGE_SIZE) + 1;
> +}

[Severity: High]
Does splice_read_slots() under-reserve slots for /dev/fuse scatter-gather
direct I/O writes?

On an O_DIRECT or FOPEN_DIRECT_IO writev() with sub-page iovecs in
distinct user pages (for example, 8 x 512-byte iovecs with max_write of
4096), fuse_get_user_pages() adds one ap->folios[] entry per user page.
fuse_copy_folio() then consumes one pipe buffer per entry plus the header.

With len =3D FUSE_MIN_READ_BUFFER, splice_read_slots() caps pipe->max_usage
to 4 slots even when opipe has 16 free slots.  fuse_copy_fill() then hits
cs->nr_segs >=3D cs->pipe->max_usage and aborts the already-dequeued write
request with -EIO.

[ ... ]

> +	reserved =3D pipe_reserve(opipe, splice_read_slots(in, len));
> +	pipe_unlock(opipe);
> +
> +	max_usage =3D pipe->max_usage;
> +	ret =3D splice_private_pipe_size(pipe, reserved);
>  	if (!ret)
> -		ret =3D do_splice_read(in, offset, opipe, len, flags);
> +		ret =3D do_splice_read(in, offset, pipe, len, flags);
> +	pipe->max_usage =3D max_usage;

[Severity: High]
Can the PIPE_HOLD_BUFS (256-slot) cap in __pipe_reserve() break splice()
from /dev/fuse on pipes enlarged via F_SETPIPE_SZ?

do_splice_read() clamps len to pipe->max_usage << PAGE_SHIFT, at most
256 * PAGE_SIZE (1 MiB on 4 KiB pages) regardless of opipe's size.
fuse_dev_do_read() requires nbytes >=3D headers + max_write, so any daemon
with max_write >=3D 256 * PAGE_SIZE - 80 (e.g. 1 MiB) fails with -EINVAL.

For max_write between 254 * PAGE_SIZE and 256 * PAGE_SIZE - 80, the
nbytes check passes and dequeues a 256-page write request, but 1 header
plus 256 data buffers exceed the 256-slot cap in fuse_copy_fill() or
fuse_ref_folio(), aborting the client request with -EIO.

[ ... ]

> +	if (nr =3D=3D reserved && ret > 0 && (size_t)ret < len)
> +		pipe_set_nospace(opipe);
> +	pipe_end_reserve(opipe);
>  	pipe_unlock(opipe);

[Severity: Medium]
Will setting PIPE_NOSPACE right before pipe_end_reserve() unconditionally
take wr_wait.lock on every short splice when opipe is not full?

On intermediate chunks of a large splice into a pipe larger than
PIPE_HOLD_BUFS, or when a reader drains a slot during do_splice_read(),
pipe_end_reserve() sees !pipe_is_full(opipe), immediately clears the
PIPE_NOSPACE bit just set, and sets PIPE_WAKE_SPACE.

pipe_unlock() then enters __pipe_unlock_wake(), which calls
wake_up_interruptible_poll(&pipe->wr_wait, ...) without a
wq_has_sleeper() check.  That adds two atomic bitops, an smp_mb(), and
spin_lock_irqsave(&opipe->wr_wait.lock) even with zero waiters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D33
