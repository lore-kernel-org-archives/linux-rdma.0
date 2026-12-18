Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624828;
	b=1sPonMU5Ao1XWoujDKyoky094+eWpFoY8KyE0B6HvqmhbiGbHfZC6/yz7jnUYdUrX35/
	 hwgDUhluKEA3ZxvZMhqHfwxHU+jhIeI91Iy5/Jb2qadxm6oUDd9NMYY1CHu6a4oaf6DJz
	 /DSI3ZEacnYAAI6/vhZX8BvIJVPPiZl0JphQLfLHbvsUJG+ibD58rrZc+QxgpEmDttx6U
	 mdKn1lo82EJ5hfnjxOwWsd8DV8d/D7luk8i1uWpPUL5pcQiboA/4Zxp9z4jTHrEvLNZUA
	 iJd0RiFn9t9m8NLr2ZFv8E3pVoicUfVXyDYNw2UZURrxcDAvKAwYzGE6Hl9WhZWoZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7mKz8ESQm6Z9V9blJB+gLFT/SfJGj3ff5zSAUsoPwgc=;
	b=Q5fKTNlqEPNAUVNePm3EI/XeAvnozfYnhCkviBpMg4ZmXuGC3JN5x6M4GeQRhwzl80I+
	 c5MIXmFfAzZjUWrLI3sZsmyZVh3mF0Amdttv6rxRiIlH5s63GT00VgejQUx+7+TJsGXNe
	 Ejy8H50zQH39MbiOKnb1hNjvqH6BYzCgZvkQdh6URYjHoavNPqh3PCoO+I1TWNbLo8wSc
	 dIlhcmRYzIKrxggbGxJF4POclyW7f+5qNVOLHKo9oQP+JdWvWnBJa4rczHEkfqWHNL72J
	 u21UjFoYaijyPcBe6AN4dZmuM8RqVs6BEptv7pO97A/J0qAUXVDlCiZyLcRfZPHOQAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJkw8c4R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BF0606A32D;
	Fri, 18 Dec 2026 20:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJkw8c4R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4091F000DA;
	Fri, 18 Dec 2026 20:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624828;
	bh=7mKz8ESQm6Z9V9blJB+gLFT/SfJGj3ff5zSAUsoPwgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mJkw8c4RBDvYF1dVQfgDtvWy8BzxJCDz1ytvtIgmUV2lXApJjLxbshJjoWH0hBcle
	 +O6cEef5DohSQAk71k5/qh3QdxBQzaJnHhKwDhIawrrmCiXE4rNNffswFb4jSFK6Md
	 ncjWAQg5iHo30MlOnie/wcL2HbVsd9VD7W8hva7+sbLvXytplT6NPAqJh8GTvnY/v8
	 CYkcJmIReVrv4Yv0JfOgIr9W9a+qw+7d/r1IzIATQzrAceBkaxu0sZOSaAIdNK3Ps4
	 7IRjEMkYPBD8NHjF574BuenbgZbPLOULVtGDC/B+m+0ujSxd3oGppUuCjeIOab4rD6
	 323V5QMgMKq4A==
Message-ID: <sashiko-outbox-278623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 72/83] Documentation: document how pipes are locked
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-72-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-72-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:13:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pipe: unbounded buffer count under pipe->lock in read and
  vmsplice
- [Medium] splice: splice_pipe_to_pipe() and link_pipe() lack
  buffer-count bound
- [Low] docs: splice.rst wrongly says pipe_clear_nospace() checks
  space_waiters
- [Low] docs: splice.rst misstates PIPE_HOLD_BUFS cap for tee() and pipe
  splice()
--

commit b8fa33901ba47d09cc6a8f2f80a32c34aef75560
Author: Christian Brauner <brauner@kernel.org>

Documentation: document how pipes are locked

This commit adds a section to Documentation/filesystems/splice.rst
documenting pipe spinlock locking, reservations, claims, handoff, page
faults, lock-hold bounds, and signal handling, and adds a reference to it
in fs/pipe.c.

> diff --git a/Documentation/filesystems/splice.rst b/Documentation/filesys=
tems/splice.rst
> index edd8748084726..b25172dc56ba7 100644
> --- a/Documentation/filesystems/splice.rst
> +++ b/Documentation/filesystems/splice.rst
> @@ -20,3 +20,251 @@ exported for use by modules.

[ ... ]

> +Tasks that sleep for space are counted in pipe->space_waiters. A task th=
at finds
> +no space and doesn't sleep (-EAGAIN, a short count because the space ran=
 out,
> +poll()) calls pipe_set_nospace(). pipe_clear_nospace() looks at both wit=
h the
> +pipe locked and clears the marks.

[Severity: Low]
Does pipe_clear_nospace() actually inspect pipe->space_waiters?

In fs/pipe.c, pipe_clear_nospace() only tests and clears PIPE_NOSPACE and
PIPE_ASYNC_NOSPACE in pipe->flags.  The callers pipe_end_reserve() and
pipe_read_made_space() check pipe->space_waiters separately.

[ ... ]

> +What one lock hold does
> +-----------------------
> +
> +The pipe lock is held with preemption disabled. So what is done under on=
e lock
> +hold is bounded, however big the pipe is:
> +
> +- It copies up to PIPE_HOLD_BYTES. That is 64 KiB on every page size, wh=
ich is
> +  what a pipe of the default size holds with 4 KiB pages. A read() or a
> +  vmsplice() to user memory that has copied that much claims what is beh=
ind it
> +  and copies it without the pipe lock, like after a page fault. A write(=
) that
> +  has space for more reserves it and copies without the pipe lock, like =
after a
> +  page fault.

[Severity: Medium]
Can anon_pipe_read() and vmsplice_feed_user() release an unbounded number of
buffers under pipe->lock when only bytes copied are capped at PIPE_HOLD_BYT=
ES?

In fs/pipe.c, anon_pipe_read() guards its locked fast path with
rd.ret < PIPE_HOLD_BYTES, and vmsplice_feed_user() in fs/splice.c checks
sd->num_spliced < PIPE_HOLD_BYTES, with no cap on the number of buffers
passed to pipe_buf_release().  On a pipe populated with 1-byte unmerged
buffers (for example via vmsplice()), a single read or vmsplice into
faulted-in memory can iterate over and release up to 256 buffers under the
default pipe_max_size, or up to 65,536 buffers on a resized pipe, causing
long preemption-disabled spinlock holds.

[ ... ]

> +- tee() and splice() between two pipes return after PIPE_HOLD_BUFS pages=
 and a
> +  splice() to a file writes that many buffers at once.

[Severity: Low]
Is this accurate about tee() and pipe-to-pipe splice() returning after
PIPE_HOLD_BUFS pages?

Both splice_pipe_to_pipe() and link_pipe() in fs/splice.c clamp len in bytes
to PIPE_HOLD_BUFS * PAGE_SIZE rather than capping the number of pipe buffers
or pages processed, so a pipe holding partial buffers can iterate over more
than PIPE_HOLD_BUFS entries in one call.

[Severity: Medium]
Because splice_pipe_to_pipe() and link_pipe() only clamp len to
PIPE_HOLD_BUFS * PAGE_SIZE, can they hold both pipe spinlocks across far mo=
re
than PIPE_HOLD_BUFS buffers?

With two pipes resized above PIPE_HOLD_BUFS slots (up to 65,536 slots via
CAP_SYS_RESOURCE or a raised fs.pipe-max-size) and filled with 1-byte
unmerged buffers, a single splice() or tee() processes up to 65,536 buffers
(and 65,536 pipe_buf_get() calls in link_pipe()) while holding ipipe->lock
and opipe->lock with preemption disabled.  Adding a PIPE_HOLD_BUFS
buffer-count cap to both loops would bound the double-spinlock hold time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D72
