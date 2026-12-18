Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624127;
	b=uDd9a0wPINHIrET+lAQUcUQl9xs9hy9kYv1RIdb1OaSukcI3AKCspzFobTQaaCtq09cC
	 A5DDv1varzecUMtxborJX8803+Ms+CyRukkOBL1MHf1Zy3Zg5KYUdFn1er/V/ixGjHhJy
	 R2WL2bLABCuod05ATi4VClWwb/MngknDPkWKtxbm9/2K/pbTWEgec8HXlLSJtxtSVEL3G
	 4xLasVJ/fRPpVxcTSevsOrlliETcPSvr+Y/TftJJqNiyUcGmmSr0SA3XDkg/VwKJAUeLT
	 zH0TMvtrVfTg1UMoBIqZHRVN8yPBE7Oz8GpggURH0h250ce6VfJ+b79u2P9yL4aQenQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lMjrNfmOMgIJBrXRGPVanFtm6py+X/T5EhC4Rstuk0Y=;
	b=JoTUCggiYXQdxV80VGFBWo0G9R7EcxgkraHSsW9Ay5PpTs+sKLtwY7lQNgMfB7zUfKSe
	 h6fB1OQD5CJGoes65a+4IN8BZxRVy6tIYPM65jEhhmUHPK7LzcBkOv6LtxJbFFvSWZw6R
	 Me05tCHtDEjdCv1KtApQawwhnhPfjIdRJFenJdinFng8KEhhZ16imctK/3lRulB00gVXg
	 ekIzZpXTzxVRdombDcW4/3uxLeuNmszSeu5k7SQO6ajLNOtAbr7YBX8rFMxbYrGRKDofx
	 bPhl9GwvV9keqYFDgUCaIORcVFNhjiI4SNpDSbROaFj7XcQ/ChodyY0O9V7w/DD2NIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM6AMQJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED6A606A32D;
	Fri, 18 Dec 2026 20:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM6AMQJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C5A1F000D9;
	Fri, 18 Dec 2026 20:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624126;
	bh=lMjrNfmOMgIJBrXRGPVanFtm6py+X/T5EhC4Rstuk0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fM6AMQJ6lBfV55aBDoSfhQYsVoIDXne3yGKGOHyRvryRS8NONK1kF3Bf7PYTLF68g
	 rfQT9Rc1gG5Yhc9/UTT8dwtcWfM7UEZVsbyRZmmsBHWyfWpuaj9uVy4CEi/3ZcIvRQ
	 fEIKEGwbvRQl/EE8B0sMmBGEfpSNQtMT0KryxNa99wMtck1BtDqBVJQWheuCOcx7eL
	 KQ7LmRBnFjj5BUzJcbyPz3qqq0T+LObShFBKLSeqThqZJ0sRWYvKPbDvIZIkEr4aDB
	 a6PrQVqfICjoAe6uRRLp2fYr1DQtsgkNdr0jiS9VNTi5aD+5z7Bpqkq3VJexxx8+CS
	 YpQhkcSQekNAg==
Message-ID: <sashiko-outbox-278605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 64/83] pipe: bound what is copied under one lock
 hold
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 20:02:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: anon_pipe_read() and vmsplice_feed_user() overshoot
  PIPE_HOLD_BYTES
- [Medium] pipe: anon_pipe_write_unlocked() does kmalloc/locked kfree on
  >64K writes
--

commit 2978bf1b6fe0a01d4d4df5d2588c5a196309bb03
Author: Christian Brauner <brauner@kernel.org>

pipe: bound what is copied under one lock hold

This commit introduces PIPE_HOLD_BYTES (64 KiB) to cap how much data
anon_pipe_read(), vmsplice_feed_user(), and anon_pipe_write_locked() copy
while holding the pipe lock, falling back to the unlocked claim and
reserve paths beyond that limit.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index e5758b750c61b..8b12f7cf84895 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -1037,11 +1037,12 @@ anon_pipe_read(struct kiocb *iocb, struct iov_ite=
r *to)
> =20
>  			/*
>  			 * We don't take page faults and don't wait for the
> -			 * buffer to be confirmed with the pipe locked. Memory
> -			 * that needed a page fault once likely needs more so we
> -			 * don't even try then.
> +			 * buffer to be confirmed with the pipe locked, and we
> +			 * copy up to PIPE_HOLD_BYTES. Memory that needed a page
> +			 * fault once likely needs more so we don't even try
> +			 * then.
>  			 */
> -			if (likely(!rd.unlocked &&
> +			if (likely(!rd.unlocked && rd.ret < PIPE_HOLD_BYTES &&
>  				   !pipe_buf_try_confirm(pipe, buf)))
>  				written =3D pipe_buf_copy_nofault(buf, chars, to);
>  			if (unlikely(written < chars)) {

[Severity: Medium]
Can this overshoot PIPE_HOLD_BYTES by up to PAGE_SIZE - 1 (and similarly
in vmsplice_feed_user() with sd->num_spliced < PIPE_HOLD_BYTES)?

Because the check ignores chars, a 65535-byte partial buffer followed by
a full 64 KiB buffer on 64 KiB pages copies nearly 128 KiB under one lock
hold (and 256 KiB on 256 KiB pages even when rd.ret is 0).  Once the pipe
lock becomes a spinlock, that defeats the 64 KiB latency bound.

Checking chars <=3D PIPE_HOLD_BYTES - rd.ret (and len <=3D PIPE_HOLD_BYTES -
sd->num_spliced in vmsplice_feed_user()) would enforce the bound, as the
unlocked paths already handle entry with nothing copied yet.

[ ... ]

> @@ -1265,6 +1267,14 @@ static __always_inline bool anon_pipe_write_locked=
(struct pipe_write_state *wr,
>  	unsigned int head =3D pipe->head;
>  	size_t copied, len, bytes =3D 0;
> =20
> +	/*
> +	 * If more than PIPE_HOLD_BYTES of the write would fit don't copy it
> +	 * with the pipe locked. It goes by reservation.
> +	 */
> +	if (unlikely(iov_iter_count(from) > PIPE_HOLD_BYTES) &&
> +	    pipe_free_slots(pipe) > PIPE_HOLD_BYTES / PAGE_SIZE)
> +		return false;
> +
>  	if (mbuf) {
>  		bytes =3D copy_folio_from_iter_atomic(page_folio(mbuf->page),
>  						    mbuf->offset + mbuf->len,

[Severity: Medium]
Does sending every fault-free write above PIPE_HOLD_BYTES through
anon_pipe_write_unlocked() introduce hot-path slab allocation and
lock-hold overhead on resized pipes?

Because struct pipe_write_batch sizes stack[] to PIPE_DEF_BUFFERS (16),
every page-aligned write larger than 64 KiB on 4 KiB pages has b->nr >=3D
17 and allocates b->pages with kmalloc_objs(..., GFP_KERNEL_ACCOUNT) plus
memcpy() in anon_pipe_write_copy().

anon_pipe_write_unlocked() then calls kfree(b.pages) while still holding
the pipe lock, pulling slab free and memcg objcg uncharging into the
critical section alongside pipe_end_reserve()'s smp_mb().

For unaligned writes with merge !=3D 0, this path also allocates b->mpage
and double-copies via memcpy_page() under the lock, and if
anon_pipe_add_merge() fails on concurrent fill, anon_pipe_write_commit()
runs up to PIPE_HOLD_BUFS + 1 put_page() calls with the lock held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D64
