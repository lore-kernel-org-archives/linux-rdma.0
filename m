Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623752;
	b=NbcP5TCSOVSqASJ4ofyZ8J35mzpR6jwEBBNhTMRLIaPcn9Xlv2PeBe8pY/NDRZd8D9Gk
	 1SBWtD1lTy10dUydIWPJHIRkBgcMc/sv0fkOs1qaW+/eP5woC9mMQCQCCO1+6UVtTz02o
	 fD0LUXNb3jjS6n9Kfp9y9fdXgrDaufBt5NWwky/4ijzj1p/INuCwz9ASSKRjgGRU2kurR
	 DAroFIwsBg2bNarzLpEreyUGpXaKkZqwdPQGR8h19ET7KPyEj5MwD6PYxOVfMQG2Nw6/D
	 9fDrwXRnYQKtgSY+mlBjvtfmlPsMPNgI0jx1dpkbYNKH8l49g+jm4ORqNMOz8sCZBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ig/DziZNb9CFUQgb7wxASxHZrEuxphJo9kqSYuJ6jbQ=;
	b=Y9+NtAhftFrbu5sK2x4lJlYK0z/Tg5GO5SiAeLXOUgJ5KaH9mXNwqMmSs5xkUZE/hNrf
	 ZPpqADq0PcYvek4IqytVNMsBlr5uG69lvG+OTuFpA6+mD7DSi9vlD0GkeotmA3jbw6u19
	 pXGUydPj21TVTmY0FSieXzZCaNE2NP5bt3FheLNTMTbEmqqMvUrAKKsC1Tq21mab6G90U
	 OmY+aXyQ3nei33PG6AQEy6gmWVm5lhhQ8s6udeuQQYi2xcsu+QATkAmacivRHKfXNbXCp
	 o6MExRHrtXwe/2qwqStZnj3xQooWMBSCXWyIkCvB0kbr20LKFlEkLq7egkyyqYLhcpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSw6aShQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F5F606A33C;
	Fri, 18 Dec 2026 19:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSw6aShQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C27D1F000DC;
	Fri, 18 Dec 2026 19:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623752;
	bh=Ig/DziZNb9CFUQgb7wxASxHZrEuxphJo9kqSYuJ6jbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSw6aShQUbWNWat3KTFqC3DSg1/QmA2+Ixk4UY4WpBiJGrdWCIOjV4gWBxNsEGScK
	 mRAJQ0BfzRz+CmafAOK+r743jrpJRNGr4hJkhBlYo/ijCXNreIJnbC1agiGZMrYmlG
	 L8JpqH5nARsGB36RCBj8aT5hQ3VApAl6S/1MjmxEHleH90CExzXnAJl8ATDk+n9wA1
	 bdGIe4Mf2k8IcmOO1xq2JBWK+JazKGn77MHDwT+KYCncb025gcUnhpMbNDHU/loJ3d
	 9HJuxaO7wsrk3wFrba5EiyKLPEDx0NjOxUKM3rSwgua5OPQCPPad//KqbybQmU2LqQ
	 0nBocdfLwGjjQ==
Message-ID: <sashiko-outbox-278593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 61/83] virtio_console: allocate before the pipe is
 locked in splice_write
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:55:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] virtio_console: missing sg_mark_end() in
  port_fops_splice_write()
- [Medium] virtio_console: unbounded eager page pre-allocation in
  port_fops_splice_write()
--

commit ae1cc17dd503f486b90e6f7e1c5ffd4571f41f4f
Author: Christian Brauner <brauner@kernel.org>

virtio_console: allocate before the pipe is locked in splice_write

This commit moves the port_buffer and page allocations in
port_fops_splice_write() ahead of pipe_lock(), pre-allocating a page for
each pipe buffer currently in the pipe and freeing unused pages after
pipe_unlock().

> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 36588f8cefd89..20a5d309d8972 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c

[ ... ]

> @@ -956,36 +955,49 @@ static ssize_t port_fops_splice_write(struct pipe_i=
node_info *pipe,
>  	if (ret < 0)
>  		return ret;
> =20
> -	pipe_lock(pipe);
> -	ret =3D 0;
> -	if (pipe_is_empty(pipe))
> -		goto error_out;
> -
> -	occupancy =3D pipe_buf_usage(pipe);
> +	/*
> +	 * Allocate a page for each buffer that is in the pipe now, without the
> +	 * pipe lock.
> +	 */
> +	occupancy =3D pipe_buf_usage_lockless(pipe);
> +	if (!occupancy)
> +		return 0;
>  	buf =3D alloc_buf(port->portdev->vdev, 0, occupancy, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +	sg_init_table(buf->sg, occupancy);
> +	for (n =3D 0; n < occupancy; n++) {
> +		struct page *page =3D alloc_page(GFP_KERNEL);
> =20
> -	if (!buf) {
> +		if (!page)
> +			break;
> +		sg_set_page(&buf->sg[n], page, 0, 0);
> +	}

[Severity: Medium]
Can pre-allocating occupancy pages without bounding by len cause quadratic
allocation churn?

Draining a 256-page pipe in 4 KiB splice() calls now allocates and
immediately frees tens of thousands of unused pages instead of allocating
pages lazily in pipe_to_sg().

Using plain GFP_KERNEL after the first page can also stall in direct
reclaim or invoke OOM instead of falling back to a partial splice.

Concurrent callers on the same pipe can also each allocate occupancy
uncharged pages outside pipe_lock() while waiting on the lock.

Bounding the pre-allocation by len (and a batch cap) and using
__GFP_NORETRY | __GFP_NOWARN for n > 0 would avoid these regressions.

>  	if (!n) {
>  		ret =3D -ENOMEM;
> -		goto error_out;
> +		goto out_free;
>  	}
> =20
>  	sgl.n =3D 0;
>  	sgl.len =3D 0;
> -	sgl.size =3D occupancy;
> +	sgl.size =3D n;
>  	sgl.sg =3D buf->sg;
> -	sg_init_table(sgl.sg, sgl.size);
> -	ret =3D __splice_from_pipe(pipe, &sd, pipe_to_sg);
> -	pipe_unlock(pipe);
> =20
> -	if (likely(ret > 0))
> -		ret =3D __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);
> -	else
> -		free_buf(buf, true);
> +	pipe_lock(pipe);
> +	if (!pipe_is_empty(pipe))
> +		ret =3D __splice_from_pipe(pipe, &sd, pipe_to_sg);
> +	pipe_unlock(pipe);
> =20
> -	return ret;
> +	/* The pages it didn't need. */
> +	for (n =3D sgl.n; n < sgl.size; n++) {
> +		put_page(sg_page(&buf->sg[n]));
> +		sg_assign_page(&buf->sg[n], NULL);
> +	}
> =20
> -error_out:
> -	pipe_unlock(pipe);
> +	if (likely(ret > 0))
> +		return __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);

[Severity: High]
Does buf->sg need sg_mark_end(&buf->sg[sgl.n - 1]) before __send_to_port()?

sg_init_table(buf->sg, occupancy) places SG_END at occupancy - 1, and
sg_assign_page() preserves that marker.  If alloc_page() fails partway or a
concurrent reader drains the pipe before pipe_lock(), sgl.n is smaller than
occupancy and the trailing entries hold NULL pages before SG_END.

__send_to_port() passes buf->sg and sgl.n to virtqueue_add_outbuf().
virtqueue_add_split() and virtqueue_add_packed() size indirect descriptors
and num_free checks from sgl.n, but walk with sg_next() until SG_END,
mapping NULL pages in vring_map_one_sg() and overflowing the descriptors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D61
