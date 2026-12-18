Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624298;
	b=1DJnYdVppRP5skocCUaq92GskIgzhmd8mPeQm/meJHq13GjF5wZ7y/5GX8TIsL6zEzuh
	 vM+5F1f41Aiw50J+UasKqmJVhBXgnH0ldJEnnT8U8DH4MVBNYLecBDapidhiBxM3r8NX+
	 l0taE8An60aF0YWtHocSuQrfGXVzgrSG5LngPKSYDwNPaxLMkhIz5xRVeby/TOKU4Q0AF
	 7dkzJsn1RiXauI2Otkr8Zzpp6ZMt8Ptt7GWp8mKgv/1r6Tf2Uu1O7gCPnpXcoSNC7JxDf
	 Q6d4m61FSlmfqboPaqN41qCb7LjvUVjmNGNF/DQ/Z6rE7ZdTXzvSsIcr7kBu+NX8suQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ybwu2ovGtRCOWL3isb4bm+nDeRt2/lxdSnz9zhvhpNA=;
	b=l3GxwjX1I/1ObO0tS1mHIfPIXag7vMuaMjsb8JrnuXzB1AcY+5N9qqJTJZlqxvBLO92L
	 qqrjWbIkY7aTteKnjsB1YzkNLvp6TbBlzezUYiqz7SoRYKg+a3ktLypGN4KSjK64GWRAk
	 QyTiqak6SqEp7zEigBQZ09lCrdedWiX4wlPrzq/tc/3bn6W7jaVuTQnVRm9bHxjPK+xZ1
	 zeNq8akI/Up7dxdf7pL6Hg/skRKtbSrewgJa+Z1iZgKqJhgBxeu3w659SEBfjMxfGCpeM
	 nsIdbzOuBGkyPdAzT7hFjx4wRI1YAxN5Iip51so9k2KRv/SQNjUjjgqU2nhheJErp+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kPUs/G3R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F67606A32D;
	Fri, 18 Dec 2026 20:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPUs/G3R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74BB1F000D9;
	Fri, 18 Dec 2026 20:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624297;
	bh=Ybwu2ovGtRCOWL3isb4bm+nDeRt2/lxdSnz9zhvhpNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPUs/G3RBmR2MMEX7JKMVMBX4loDwb11J8QPkeBVSa8KluGQL/feMNxyBOAe5wvHX
	 qKo+rtxUMLtPVjMXatbkkKuJ3C1IdfAtgGZBG0zrPWOi3uP2L9Ko7XQ+ibccX2onwk
	 Lxj1hgp0sgQC3rkDXJ7Goa39AWQfu9AQ/7nBm2I3XcBKF787I30dzxLhYKxaMUMLOd
	 071UKaa+W4gssvz9gj/PUUKVs3skKQZEOBE0gQ5BBlIqQU65+VzYvU4S/h7F1yqHpJ
	 ocDYT8p7kqSJJFWDq/WhD6pxL3v6CeG54nepV+r2E6g98l8IH7QwVbSR/fjVKX88c7
	 FSwMEYCLfn1Cw==
Message-ID: <sashiko-outbox-278610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 70/83] pipe: skip the copy with the pipe locked if
 it keeps failing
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:04:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: pipe_copy_hit() leaves miss->skip set on full-pipe
  merge and read loss
- [Low] pipe: pipe_write_try_locked() decrements write_miss.skip on
  oversized writes
--

commit ef9f316edb9f90a7aa54b897fc7a71cad49deb94
Author: Christian Brauner <brauner@kernel.org>

pipe: skip the copy with the pipe locked if it keeps failing

This commit tracks consecutive locked pipe read and write copies that
come up short on page faults and backs off to unlocked copying for up
to 64 calls before probing locked copying again.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index a3156a4c43e11..7f722732d3e21 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -734,6 +734,58 @@ void pipe_wake_writers(struct pipe_inode_info *pipe)

[ ... ]

> +/* A copy to or from @iter with the pipe locked went through. */
> +static __always_inline void pipe_copy_hit(struct pipe_miss *miss,
> +					  const struct iov_iter *iter)
> +{
> +	/* A copy to or from kernel memory says nothing about the next call. */
> +	if (unlikely(miss->streak) && user_backed_iter(iter))
> +		miss->streak =3D 0;
> +}

[Severity: Medium]
Can pipe_copy_hit() leave miss->skip non-zero after zeroing miss->streak?

pipe_write_try_locked() bypasses write_miss.skip whenever pipe_is_full(pipe)
is true, even when merge is non-zero and anon_pipe_write_locked() still
copies user memory.  If that copy succeeds, pipe_copy_hit() clears streak
but leaves skip set, sending up to 64 warm-memory writes to the slow path.

If that full-pipe merge copy faults instead, anon_pipe_write_locked() calls
pipe_copy_missed() while already in backoff rather than going straight to
anon_pipe_write_unlocked().

On the read path under CONFIG_WATCH_QUEUE, anon_pipe_read() defers
pipe_copy_hit() until after the loop.  An unclaimed lock drop in
__anon_pipe_read_loss() can let another reader set read_miss.skip before
the stale hit clears only streak.

Clearing miss->skip in pipe_copy_hit(), limiting the pipe_is_full() bypass
to merge =3D=3D 0, and dropping hit across unclaimed lock drops would keep =
the
backoff state consistent.

[ ... ]

> @@ -1534,7 +1614,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter=
 *from)
>  	for (;;) {
>  		int error =3D 0;
> =20
> -		if (unlikely(!anon_pipe_write_locked(&wr, mbuf, merge)))
> +		if (unlikely(!pipe_write_try_locked(&wr) ||
> +			     !anon_pipe_write_locked(&wr, mbuf, merge)))
>  			error =3D anon_pipe_write_unlocked(&wr, merge);
>  		mbuf =3D NULL;
>  		merge =3D 0;

[Severity: Low]
Should pipe_write_try_locked() decrement write_miss.skip on writes larger
than PIPE_HOLD_BYTES?

anon_pipe_write_locked() always returns false when iov_iter_count(from)
exceeds PIPE_HOLD_BYTES and more than PIPE_HOLD_BYTES / PAGE_SIZE slots are
free.  Calling pipe_write_try_locked() first burns write_miss.skip on those
oversized writes, exhausting backoff early for subsequent smaller writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D70
