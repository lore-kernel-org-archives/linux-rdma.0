Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623709;
	b=BQgd0H9D06BHfKpFZ1ZEIt0dH6t6XIfJMtBhQRdRs8sxPXm5oJrq1nduGuq72sc6r9KE
	 LU6reV9p/D5Jwv68C1lW1VmJNpJX8BhutIMH2ORTPmHktD75FTgm1W/IHr6dUJJRl6Nb+
	 f1mtbiGt23rVp6MSF1AAIZNqN+N7jTKKS9IOsCGPwpNlhu31SN6Uy64xOgPZt0jtFyyeM
	 glG7EN0tyj4EgRMk5/ddYBCnJan6/me+wlp7yZnANn48mvJgZvU6mboAUYREPLPrw3EjF
	 mQCpuqNT75UvnJXLs9Np2alFQFS6elkt7rcTByhZ30iuwMTshlYoFiCETI8SHaJfReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F6Mhmo2FpTVBZztRTvqCy8tGZYUX59Vfk9GccVXMmFM=;
	b=qozneTqthVbHk0Ixm2QjhCpW9zy4Y9Or09WmK5cMwIUqDydhU4OUT3SP9KeVgRVnS77Y
	 sfhghJHxEePLb0fXeVZ0gr6cPWGLooACEQz3GTUjkaaCSIr2kvnv4P25cDOFcNklQIrrB
	 RB1hFg3QuFoxY4R9btwryiuwHEKOWN3GUbstyG+Msca2Ozh/M3/h2zIQ2j97ZUWglA4NA
	 HKfAVD2bNO+wd97PjGL3gm6bQ4tm2mNxfqQ+f9LtLtPRKyfMnsYiBgnOYGvKWiXwgFxrh
	 wXJxvXZvGrRn9+9k1ZXsQ2S4KcbWDZQGwMN3ok7SVplpsja+cKV2Wk/KoJLiivtm5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXf8410A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4F8606A32D;
	Fri, 18 Dec 2026 19:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXf8410A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9CF1F000D9;
	Fri, 18 Dec 2026 19:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623708;
	bh=F6Mhmo2FpTVBZztRTvqCy8tGZYUX59Vfk9GccVXMmFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HXf8410AUKsf6CeypHHx2VznZcvgVjUYNPxB8AhKl1KJj22KpLjJ7wndAxlWc6/wI
	 LhRIHs8dyzzC+Yz5hemCn0fvocFrX+4yPu/2Ng2rtWM3abr26VozAfiq3ISLclugpN
	 ttzZnZ1f55n2F4yiTWB1ljCiNyl/1FXgJeXQhPmikqre5LE7wVPeTQ2JQ6fqniKcxA
	 EOoThS/rniQeCT70v/4IisSElV+SzMas2cU0hXuhShH621VVy9HjNEEIQNVv6X2A3R
	 uQ8wiXI8Z7ADoQ3LpxGg+tmP7bkzRXJkSs+GW/l4BNK2O1WsgOj+gNW8zzIquSbmZ0
	 BtcUr90Fuus3Q==
Message-ID: <sashiko-outbox-278589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 62/83] watch_queue: allocate before locking the pipe
 in watch_queue_set_size()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:55:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] watch_queue: allocate buffers before quota checks in
  watch_queue_set_size()
- [Low] watch_queue: unmarked write to wqueue->notes races with
  READ_ONCE()
- [Low] watch_queue: keep allocating after OOM in watch_queue_set_size()
--

commit be14f37744484a9ac0754b982a9f72696ec63bda
Author: Christian Brauner <brauner@kernel.org>

watch_queue: allocate before locking the pipe in watch_queue_set_size()

This commit moves the ring, bitmap, and note-page allocations in
watch_queue_set_size() ahead of acquiring pipe->mutex so that pipe_ioctl()
no longer holds the pipe lock across allocations.

> diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
> index ffb28b9ba69be..9ed5e47c5fb6b 100644
> --- a/kernel/watch_queue.c
> +++ b/kernel/watch_queue.c

[ ... ]

> @@ -252,6 +253,33 @@ long watch_queue_set_size(struct pipe_inode_info *pi=
pe, unsigned int nr_notes)
> =20
>  	nr_pages =3D (nr_notes + WATCH_QUEUE_NOTES_PER_PAGE - 1);
>  	nr_pages /=3D WATCH_QUEUE_NOTES_PER_PAGE;
> +	nr_notes =3D nr_pages * WATCH_QUEUE_NOTES_PER_PAGE;
> +
> +	/*
> +	 * Allocate without the pipe lock. A failure only counts after the
> +	 * checks.
> +	 */
> +	bufs =3D pipe_alloc_ring(roundup_pow_of_two(nr_notes));
> +	bitmap =3D bitmap_alloc(nr_notes, GFP_KERNEL);
> +	pages =3D kzalloc_objs(struct page *, nr_pages);
> +	for (i =3D 0; pages && i < nr_pages; i++) {
> +		pages[i] =3D alloc_page(GFP_KERNEL);
> +		if (!pages[i]) {
> +			while (--i >=3D 0)
> +				__free_page(pages[i]);
> +			kfree(pages);
> +			pages =3D NULL;
> +			break;
> +		}
> +		pages[i]->private =3D i * WATCH_QUEUE_NOTES_PER_PAGE;
> +	}

[Severity: Low]
Should the later allocations be skipped if pipe_alloc_ring() or
bitmap_alloc() fails?

pipe_alloc_ring() uses GFP_KERNEL_ACCOUNT | __GFP_NOWARN for an order-3
allocation, so it can fail on memcg limits or fragmentation while the
unaccounted GFP_KERNEL allocations for bitmap and pages still run, adding
reclaim churn and possible allocation warnings for buffers that will only
be freed.  Initializing bitmap and pages to NULL and gating each step on
the previous one keeps the same -EBUSY and -EPERM precedence.

> +
> +	pipe_lock(pipe);
> +
> +	ret =3D -EBUSY;
> +	if (wqueue->notes)
> +		goto out_unlock;
> +
>  	user_bufs =3D account_pipe_buffers(pipe->user, pipe->nr_accounted, nr_p=
ages);

[Severity: Medium]
Can an unprivileged caller transiently bypass pipe_user_pages_soft and
pipe_user_pages_hard by issuing IOC_WATCH_QUEUE_SET_SIZE before
account_pipe_buffers() runs?

When a user is already over quota, the check fails with -EPERM and leaves
wqueue->notes NULL, so concurrent threads on one uninitialized
notification pipe can repeatedly allocate the ring and up to 16
memcg-unaccounted GFP_KERNEL pages each before being serialized by
pipe_lock().

[ ... ]

>  	bitmap_fill(bitmap, nr_notes);
>  	wqueue->notes =3D pages;

[Severity: Low]
Should this store use WRITE_ONCE(wqueue->notes, pages) to pair with the
lockless READ_ONCE(wqueue->notes) at the top of watch_queue_set_size()?

Two threads calling IOC_WATCH_QUEUE_SET_SIZE concurrently on the same
notification pipe can execute this plain store and that unlocked read at
the same time, which is a data race under KCSAN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D62
