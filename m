Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623686;
	b=0yp4Y8kIpl0RGZfL4M4/kKO+UEW+nDKYkWyslQfHwHTzxpd+BbIwPUa7RY24OaA6IFXw
	 mvyDrr/uC9X9EKjuNCew/kbzbrE0pKRC0et107FC0JRMKTDa5d+YxRAR70sWgY58vRH4S
	 mETtLunbkmR2yRXu841rN3uzT3TdSSD3iv1q8jUYgcXLAXeN1kPLu1cNeSe2G+Hiy/5BL
	 SqDxLyaflMbVpk8IyqECy0JsTAxect4liHqwLxYkp9aM9ZxcxNkTQ8t/rMJB/UoaHpfFj
	 iX+idXId1bKEuBemNhxyR+TnGFZBn9HejAmzYTJ1RdYTolTJBdSHHd6qWuwiwPBs63g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lHhdzHYKHco7R0W60hy3JX638z32oioaD9JCQ+K+7bQ=;
	b=x7+gzeRymDNTeqv6rx4pfWC81NDRQLVTOSIIc+cgE6TaOGZbYXJ0quR404pgOt0hnPTe
	 XuHWImMd9/Lal4XQidjsp/Be1xkuDVFcKZpEf3Vpxki61UnvGzM7shml90YB2I9rCPoiR
	 k6rqB1ATvWEvgVhnt5BxS09gkDEJ1C1j0DDAlKo4TMvN9vWMGW6dKZAHNoAiriCBhFGSm
	 x9w3t2bk1QclIqPoTZW3EIF9l7c5fN0SheceP2olI7gKcpxTdxUwTSWKb9uKM1YV4koIe
	 EZDo4gBhvtPy74N9VPYW308cN1zZo1X1Oc+qiYVqlSYx6UUQG4DXIHeRvcTtylbDr6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2KH3I9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6C7606A32D;
	Fri, 18 Dec 2026 19:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2KH3I9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3F11F000D9;
	Fri, 18 Dec 2026 19:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623686;
	bh=lHhdzHYKHco7R0W60hy3JX638z32oioaD9JCQ+K+7bQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L2KH3I9L/HkPYMdDdtO5rwt2Ajw80SboMLpsAHlmIpAfvj2QKJnTgabsFlCg8YxOm
	 AFalApNBeFqP3Kaywflk1d7bS/THRMZsJJ/Yst8iuN5wJsHAw05m6LZLb2TFTbzD29
	 ocXZtE79JyGDKZ3ndPofoHO44l8ELG3Qeax9HRTUu36bqCGxtLoVgq60P8I/1znGDN
	 /U2TFgG5cnutu+VpEkK089elewiMYePKm+lbPUAt4jsnei/x/npZKFlgD/o0AVYbjc
	 dsDiL7fEli0+n3tiT8hiG7/NoCfIY7sXI6KkOklzkVWOHBYCctnZ6zkye9zDcf37Um
	 F0yAciL8O0dYQ==
Message-ID: <sashiko-outbox-278587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 60/83] fuse: allocate the buffers of a splice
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:54:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fuse: linear retry growth in fuse_dev_splice_write() causes
  allocator churn
- [Low] fuse: speculative allocation before pipe_wait_unclaimed() wastes
  allocs
--

commit 18492d303ed9d2ade7b3ea037917360d44ba3505
Author: Christian Brauner <brauner@kernel.org>

fuse: allocate the buffers of a splice without the pipe lock

This commit moves the pipe_buffer array allocation in
fuse_dev_splice_write() outside pipe_lock(), using a new
pipe_buf_usage_lockless() helper to estimate the initial size and
retrying if the pipe grew while unlocked.

> diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
> index a93dd7f6fa882..aa67a16c62242 100644
> --- a/fs/fuse/dev.c
> +++ b/fs/fuse/dev.c
> @@ -1903,28 +1903,41 @@ static ssize_t fuse_dev_splice_write(struct pipe_=
inode_info *pipe,
>  	if (!fud)
>  		return -EPERM;
> =20
> -	pipe_lock(pipe);
> +	/* For what is in the pipe now, allocated without the pipe lock. */
> +	count =3D pipe_buf_usage_lockless(pipe);
> +	bufs =3D kvmalloc_objs(struct pipe_buffer, count);
> =20
> -	/*
> -	 * This doesn't wait for data but another task may still be at
> -	 * the tail.
> -	 */
> -	ret =3D pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
> -	if (ret)
> -		return ret;
> +	for (;;) {
> +		pipe_lock(pipe);
> =20
> -	head =3D pipe->head;
> -	tail =3D pipe->tail;
> -	count =3D pipe_occupancy(head, tail);
> -	/* Writers only wait for space if the pipe is full. */
> -	was_full =3D pipe_full(head, tail, pipe->max_usage);
> +		/*
> +		 * This doesn't wait for data but another task may still be at
> +		 * the tail.
> +		 */
> +		ret =3D pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
> +		if (ret)
> +			goto out_unlocked;

[Severity: Low]
Does allocating bufs before pipe_wait_unclaimed() waste allocations on
contended non-blocking splices?

When the pipe tail is claimed and SPLICE_F_NONBLOCK is set,
pipe_wait_unclaimed() returns -EAGAIN right away, so every poll pays for
a full kvmalloc_objs() and kvfree() of the buffer array.

Also, if this initial kvmalloc_objs() returns NULL under memory pressure,
the !bufs check below drops the lock and runs a second full GFP_KERNEL
kvmalloc_objs() even when occupancy has not shrunk, doubling reclaim
stalls before returning -ENOMEM.

> =20
> -	bufs =3D kvmalloc_objs(struct pipe_buffer, count);
> -	if (!bufs) {
> +		head =3D pipe->head;
> +		tail =3D pipe->tail;
> +		if (bufs && pipe_occupancy(head, tail) <=3D count)
> +			break;
> +
> +		/*
> +		 * It filled up in the meantime so allocate a bigger one and
> +		 * check again.
> +		 */
> +		count =3D pipe_occupancy(head, tail);
>  		pipe_unlock(pipe);
> -		return -ENOMEM;
> +		kvfree(bufs);
> +		bufs =3D kvmalloc_objs(struct pipe_buffer, count);
> +		if (!bufs)
> +			return -ENOMEM;
>  	}

[Severity: Medium]
Can linear growth of count here cause excessive lock bouncing and
allocator churn under concurrent writers?

If a writer keeps adding buffers while fuse_dev_splice_write() is
unlocked in kvfree() and kvmalloc_objs(), pipe_occupancy(head, tail) can
exceed count on every iteration.  That allows up to O(pipe->max_usage)
lock cycles and O(pipe->max_usage^2) bytes of allocation churn per
splice(), crossing into vmalloc/vfree above 102 buffers on 64-bit.

Growing count geometrically (capped at pipe->max_usage) or sizing
retries directly to pipe->max_usage would bound the retries without
holding pipe_lock() longer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D60
