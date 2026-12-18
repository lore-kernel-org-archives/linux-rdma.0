Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623527;
	b=tQyie4m6lbwEzHX5FGDJZ38pFiNOQw4PiOzB7MBaHHZY8wmz+wF13w2XHyfiaICT/geq
	 FPmDqB8aczzW6Gv6THPaYnQ2DjFLC5rKb7de1xRQxOXs7f8NbXShQddrWL8ycGoHFJCIH
	 K/aSzelcD3qpDsRjGRUgPvfAIcWNIyi/2ZjJ3iKAaTYoEBtn3zTB/zDNe/+gCvGN8sTft
	 1uFyAtL+F54iCOzCNPaBHr/9DKoYhiWjf0qSFF6afW2incBjYANdZ91ZXmuN+brA2JiX7
	 aODE1ojr8QlTn6MqEsBF0YN2GgKQS1rhDl9k53OCwZ6nu+IxfhhQuDmc2VHT0wEHb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yjAWRws6yycnCF0vpwAMk/BZel5XomWPXIRsubuLRmI=;
	b=C0ViUX7IWFvkKRdNceQt4ZK8JCLXsMJrMeHroc2LPJM2VYFI9P4JUQ1CqU3XqKnKSsCg
	 PyZTTTIvtzD1Q3mUrP5ElajpaZvjW6vJey1bAmKpePuklah3iAeZKevrsy8qCeYdTaWf/
	 4Hy03V1UVDTdLHRAw0UMc6mRGAGtHR87Rhy/bENAliVOeODGakpQRj+KY9DSK5l0jK+3w
	 cIrH/Y2gy32moWcF7FvK09RGOoQyUGha02e1XUMpTzp99LRN/1+K0mX/7vjNcfMW7aqQ+
	 LHLOL6wFL72Z3OEg4L/b4wvX4sUmSaFId/uReViVNINEPRDPoxmNFYrom1PhXN5t31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjt6Fihd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69761606A32D;
	Fri, 18 Dec 2026 19:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjt6Fihd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4A71F000D9;
	Fri, 18 Dec 2026 19:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623527;
	bh=yjAWRws6yycnCF0vpwAMk/BZel5XomWPXIRsubuLRmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fjt6Fihdg8s2NG0M83D4UCBoDw9p3CPwi6XHQjG8YA74gynBRi53C7fMgCqclgF6r
	 D8unJ7wPWMxA1O9CWCv/FNe5tsB7I8fqc0xdCkSOzjymhUDL/G3HuMkREb6Xh8ELgn
	 OvMNzFLs3DP7OvRfxhPXbC4ZMhpOkYG5GYgY8k16yRTzB0zjslhb3X/CZvNBMff22Z
	 XCoLkR60Ygu5cNe/hN0cHxAPCsIKUwHmO7vNJgdOE763pUkQfp6RWiaUroAHfdcUpb
	 wwKSUfBUOT0EWDUaI91X6BpBeswQtdbaL7PMPWRUF+JFqxUDjZ5A3L6UD5NJOEFOI2
	 +a5RpmrnaAv6Q==
Message-ID: <sashiko-outbox-278582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 57/83] pipe: allocate the ring of F_SETPIPE_SZ
 without the pipe lock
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-57-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-57-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:52:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: pipe_resize_ring() skips -EBUSY check on NULL-ring
  probe pass
--

commit 2a74b9220070de954edbb80600b6ce5bdd3588e0
Author: Christian Brauner <brauner@kernel.org>

pipe: allocate the ring of F_SETPIPE_SZ without the pipe lock

This commit changes F_SETPIPE_SZ to check whether a resize is allowed under
the pipe lock, drop the lock to allocate the new pipe_buffer ring, and
re-check before installing it.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index 347524ae012a4..b0dc3e2360e6e 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -2363,25 +2363,33 @@ unsigned int round_pipe_size(unsigned int size)

[ ... ]

>  /*
> - * Resize the pipe ring to a number of slots.
> + * Resize the pipe ring to a number of slots, with a ring of that many f=
rom
> + * pipe_alloc_ring() in *@ring. On success *@ring is the old ring, which=
 the
> + * caller frees once the pipe is unlocked. Without a ring it returns 0 i=
f the
> + * size is possible and the caller allocates it without the pipe lock.
>   *
>   * Note the pipe can be reduced in capacity, but only if the current
>   * occupancy and what is reserved don't exceed nr_slots; if they do, EBU=
SY
>   * will be returned instead.
>   */
> -int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
> +int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
> +		     struct pipe_buffer **ring)
>  {
> -	struct pipe_buffer *bufs;
> +	struct pipe_buffer *bufs =3D *ring;
>  	unsigned int head, tail, mask, n;
> =20
>  	/* nr_slots larger than limits of pipe->{head,tail} */
>  	if (unlikely(nr_slots > (pipe_index_t)-1u))
>  		return -EINVAL;
> -
> -	bufs =3D kzalloc_objs(*bufs, nr_slots, GFP_KERNEL_ACCOUNT | __GFP_NOWAR=
N);
> -	if (unlikely(!bufs))
> -		return -ENOMEM;
> +	if (!bufs)
> +		return 0;
> =20
>  	spin_lock_irq(&pipe->rd_wait.lock);
>  	mask =3D pipe->ring_size - 1;
> @@ -2391,7 +2399,6 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, =
unsigned int nr_slots)
>  	n =3D pipe_occupancy(head, tail);
>  	if (nr_slots < n + pipe->reserved) {
>  		spin_unlock_irq(&pipe->rd_wait.lock);
> -		kfree(bufs);
>  		return -EBUSY;
>  	}

[Severity: Medium]
Should the !bufs early return come after the nr_slots < n + pipe->reserved
check?

When F_SETPIPE_SZ tries to shrink a pipe whose occupancy plus reserved slots
already exceeds nr_slots, returning 0 on the NULL-ring probe skips the -EBU=
SY
check.

pipe_fcntl() then drops the pipe lock, allocates and memcg-charges a ring
(which can stall under memory.high or fail with -ENOMEM instead of -EBUSY),
re-locks the pipe, and runs pipe_shrink_wait() and pipe_set_size() again on=
ly
to fail with -EBUSY and free the ring.

Moving the !bufs return after the occupancy check (dropping rd_wait.lock)
would reject already-busy shrinks on the first pass and match the comment
above pipe_resize_ring().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D57
