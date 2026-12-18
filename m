Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623830;
	b=3XO2l+c+uR7MjLb+Mqs1j9nI6KEAUdpSUlXt+KnTcaDdXy4ZZ2hsbAaGC1NWU++O1B8Y
	 dDElDLcJ+GBdLVfe6J/GAFbPeq+FRH9T9O34J0zkCAQDafy7ZzEEMwm4d9TAu+Swdm7XX
	 jemND6RLjDmilhdnHkho/i19nvKrIZp3kaOzbcqevexrpCb/a8VxmEcj4kqAOvLqpsd05
	 7273gmGZl3S7DzEWTMRRKKIT7OEU2S062Qw8fSVEFSqnvsLZTVMnAPHxoI9VYQTF/Xpfn
	 DmV+Y9CKkELmsBXm9BC5TatCRiSBwj60nl+3dns8xmMxTYMpDlWs/r/NjSh/gDQ/5ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mRQB8TJvylvK+aFZ7nQE9UzX/ss5g/neC3qQj4A26KU=;
	b=OXdn1A5p0aVhj+gEroTNJ4po2T1yz4Tf8vU3z4O17Enel347KYc4Tashtr5qBy9gNyga
	 eCZqX+ujBdNGcIZSIohVr0S8AY0l6CGjGHl9pHiYhIi+WjrN6/vC64brIrIs748aQDm0P
	 3P0QJ4yFFY316EW08YjbpJ0lRhmad2dQO2YCPHM67UUDnGfcfDJUo3eRwiiUajzMVxXof
	 9QZYsOcvnZX5Nm8LAVAGa0k5JbeL+nPOESD8iYt3Hi4BMmy7qxG5dhbNcbww5mWGtvLJQ
	 lpVqRFJ4Xf2M35gqUx770NuP1y36cRIAdkqi+QKcb7guXYzj+FsxHXPb7NUz78dZEkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDtxgbFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E3D606A32D;
	Fri, 18 Dec 2026 19:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDtxgbFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE381F008B4;
	Fri, 18 Dec 2026 19:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623829;
	bh=mRQB8TJvylvK+aFZ7nQE9UzX/ss5g/neC3qQj4A26KU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gDtxgbFdBxPqE8UfZtth6f1OJX+/UdfaB7IteVZCzCA6zIZX6Ee9MFBgaYlrTCts1
	 qSJQG2vHaW4kBkS9x/Pq4RHRr1Mb0CemKaCsRwWfqJjaDMeBeOIYTxKL4pz6baJQo4
	 eN1MddvFtYHAuz/Co7CGIf2I2lroQZXLtBlIr6luppF39FEEDvEzb3Za03Mdspk/b6
	 COXLZlAA1cE7I+d9u+uDjyO2D544Cr8KpE8EKTy3U5lrXlXM6y0xBzr+5+nEB/rNQy
	 rCcB3lGDfJxsMsJo3usL7xcz0eb+QmWXh6dyUyW7uj17QPEh/9B/BYneO1LoLc6tKx
	 3XEdyQILCI+HA==
Message-ID: <sashiko-outbox-278597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 45/83] pipe: don't take page faults with the pipe
 locked when reading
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-45-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-45-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:57:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: anon_pipe_read_unlocked() loops on post-fault merged
  writes
- [Medium] pipe: watch_queue read thrashes pipe lock and wr_wait after
  first fault
--

commit 67ef19f4c77b372aa8ebeee9376c3d649e72da8a
Author: Christian Brauner <brauner@kernel.org>

pipe: don't take page faults with the pipe locked when reading

This commit changes anon_pipe_read() to copy with page faults disabled while
holding the pipe lock, and fall back to claiming tail buffers, dropping the
lock, and copying in batches when a page fault is needed.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index ebbcd47f7ac5c..171f222011272 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -789,14 +876,52 @@ anon_pipe_consume(struct pipe_read_state *rd, struc=
t pipe_buffer *buf,
>  	return tail;
>  }
> =20
> +/* Copy a batch to memory that needs page faults, without the pipe lock.=
 */
> +static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
> +{
> +	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
> +	struct pipe_inode_info *pipe =3D rd->pipe;
> +	unsigned int head, tail, copied, nr, i;
> +
> +	pipe_read_set_end(rd);
> +	head =3D pipe_end(pipe, rd->end);
> +	if (pipe_empty(head, pipe->tail)) {
> +		/* It has all that the pipe held. */
> +		rd->total_len =3D 0;
> +		return 0;
> +	}
> +	nr =3D pipe_claim_tail(pipe, rd->total_len, head, bufs);
> +	pipe_read_unlock(rd);
> +	copied =3D pipe_copy_claimed(bufs, nr, rd->to);
> +	__pipe_lock(pipe);
> +
> +	/* Writers may have added to what may be a new ring. */
> +	head =3D smp_load_acquire(&pipe->head);
> +	tail =3D pipe->tail;
> +	for (i =3D 0; i < copied; i++) {
> +		unsigned int old_tail =3D tail;
> +
> +		tail =3D anon_pipe_consume(rd, pipe_buf(pipe, tail), head, tail,
> +					 bufs[i].len);
> +		/* Only the last buffer of a batch can have data left. */
> +		if (tail =3D=3D old_tail && WARN_ON_ONCE(i + 1 < copied))
> +			break;
> +	}
> +	pipe_unclaim(pipe);
> +	return copied < nr ? -EFAULT : 0;
> +}

[Severity: Medium]
Can anon_pipe_read_unlocked() keep looping and consume bytes written after
the fault when a concurrent writer merges into the last buffer?

While the pipe lock is dropped, anon_pipe_write() can merge new bytes into
pipe_buf(pipe, head - 1) when PIPE_BUF_FLAG_CAN_MERGE is set, growing
buf->len without advancing pipe->head.  Consuming only bufs[i].len then
leaves buf->len non-zero, so pipe->tail stays behind rd->end.

Because rd->total_len is not cleared when tail =3D=3D old_tail on the last
buffer, anon_pipe_read() loops back into anon_pipe_read_unlocked() and
reads the post-fault merged bytes instead of leaving them in the pipe.
Clearing rd->total_len in that case would stop at the pre-fault snapshot.

[ ... ]

> @@ -886,11 +1025,32 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter=
 *to)
>  				break;
>  			}
> =20
> -			written =3D copy_page_to_iter(buf->page, buf->offset, chars, to);
> +			/*
> +			 * We don't take page faults with the pipe locked.
> +			 * Memory that needed one once likely needs more so we
> +			 * don't even try then.
> +			 */
> +			if (likely(!rd.unlocked))
> +				written =3D pipe_buf_copy_nofault(buf, chars, to);
>  			if (unlikely(written < chars)) {
> -				if (!rd.ret)
> -					rd.ret =3D -EFAULT;
> -				break;
> +				/*
> +				 * Copy this buffer and more without the pipe
> +				 * lock.
> +				 */
> +				iov_iter_revert(to, written);
> +				error =3D anon_pipe_read_unlocked(&rd);
> +				if (error) {
> +					if (!rd.ret)
> +						rd.ret =3D error;
> +					break;
> +				}
> +				/* More to do? The pipe may look different now. */
> +				if (!rd.total_len)
> +					break;
> +				/* Read ->head with a barrier vs post_one_notification() */
> +				if (pipe_empty(smp_load_acquire(&pipe->head), pipe->tail))
> +					break;
> +				continue;
>  			}

[Severity: Medium]
Does skipping pipe_buf_copy_nofault() once rd.unlocked is set cause
watch_queue reads to thrash pipe->mutex and pipe->wr_wait.lock on every
notification?

pipe_claim_tail() forces single-buffer claims for watch queues, so after
the first fault brings in a page, every remaining 8 to 128 byte record
in the same read() still goes through anon_pipe_read_unlocked(), turning
one read into up to 512 unlock/relock cycles and smp_mb() barriers.

In addition, watch_queue_set_size() sets pipe->ring_size up to 512 with
pipe->max_usage at most 16, so pipe_full() stays true in
anon_pipe_consume() for up to 496 consecutive notifications.  Each one
makes pipe_read_unlock() take pipe->wr_wait.lock via pipe_wake_writers().

Retrying pipe_buf_copy_nofault() for watch queues would avoid the
per-notification unlock/relock and wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D45
