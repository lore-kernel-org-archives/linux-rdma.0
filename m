Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623215;
	b=D8aa1kmSvSiqx7TZU34Ha+Qdnatj726asXTMqwckzURFhaqAUuqHplnkB1vTNQCLgLpw
	 DaKJjrwqSRsohs6L4IwXdjKVdcK6oQV4LRd//vrCNqBr7TZsCrC1L2YusWUJaNhAHqVYW
	 EUc3ZHXhGZ9eZh+zAKXi2NQmhKY+mqWjkWW2qeGQCKZTqbxA45tN5/9aXPnKStbjSJ5PR
	 88J5aYoIwdwBwquGgK5UvwOT3l76G0gBoqs3jZONtmsdHVTIHr/dL80iqoUDemwbV34fF
	 iKxI3v0fGZoNn4cWp3pmiCdxx992+C5o0Be4acH+ZxMk0sKkN7t33MHVrW9rL7kB0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o1MpVsjjKoBBfhiwzIOuTOKehwVy+wskhnUIhe+vFGk=;
	b=bsOPjxcQK5cu0WVgqyE5KWxGwamiqMsSNp4TA1XLGiJO9gdIU/iIIf7Txrtzxq/DRhUA
	 j0Nq8bLjoCxrQBFygeLjJuKrMOyaiJfdEEVGnDI5urIcPrBlhTV+OQP5AagALp66CTYFw
	 4lu8ZlmzXBZPm8z2EQ766m5ZNoFJXuRTeqzPkqX8u4r7w+mrSkxJ9GOM12ooGVhqHg+2g
	 KcHo/y6nlG5n7yktLNwKJcZhO1wJd/9pNOxHECYReBEwWGurQ0R4WngUzcdqq3sihG3cF
	 lT5VhCawBwt/3S9h3NcyuSFcpCZ/0l0FrGQuPs/yYSGhTzDOcWSoxTvlwzkCT5q0PYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yuim79v0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D268606A32E;
	Fri, 18 Dec 2026 19:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yuim79v0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89AB81F000DA;
	Fri, 18 Dec 2026 19:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623215;
	bh=o1MpVsjjKoBBfhiwzIOuTOKehwVy+wskhnUIhe+vFGk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yuim79v0pTP4dfGMdZUVeTTCid3T1ZGu3NCRcDXJ86Hku2Qg3Zm3aH3t4iDiWwC25
	 on4Sr9bBxN2mn8dwQODzSupUtLy0hDAcSsOXae/lQ1/VPlZpfSTo12NUX7OG/7c3xw
	 D4SaVXf3/yN9mbxAUNlVh0kMJ6E79wIQmBJUREmOT3JBPg+k2fTemy2N9jwuaItcq2
	 CxzyEjGDKdcHZTz/HKssaOJ7sw+E0uUTq5RrMsHUnFF4Wd8p4WzVuYm/JYF8JYKyMI
	 9hFOxNqsQ6ng5NgF38r7LD3a3qHgipkP5TrsBVRiPuARS1pJgP2qE31yXO/TRXLt33
	 OW9sQsGF8T/Mw==
Message-ID: <sashiko-outbox-278573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 32/83] splice: don't fault with the pipe locked in
 vmsplice_to_pipe()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-32-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-32-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:46:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] splice: vmsplice_get_pages_fast() misses fast path on leading
  empty iovec
--

commit 2d1c3963a5a746aedd77ebbee7da776a07e3c205
Author: Christian Brauner <brauner@kernel.org>

splice: don't fault with the pipe locked in vmsplice_to_pipe()

This commit adds a fast path to vmsplice_to_pipe() using
get_user_pages_fast_only() under the pipe lock, and falls back to
reserving pipe slots and faulting pages without holding the pipe lock
when a page is not resident.

> diff --git a/fs/splice.c b/fs/splice.c
> index bcb35643fcc8f..e8889b998ea79 100644
> --- a/fs/splice.c
> +++ b/fs/splice.c
> @@ -1394,49 +1394,140 @@ static ssize_t __do_splice(struct file *in, loff=
_t __user *off_in,
>  	return ret;
>  }
> =20
> -static ssize_t iter_to_pipe(struct iov_iter *from,
> -			    struct pipe_inode_info *pipe)
> +/*
> + * iov_iter_get_pages2() for the pages that are there. It takes no page =
fault
> + * and no mmap_lock so the pipe may stay locked. It stops at the first p=
age that
> + * isn't there.
> + */
> +static ssize_t vmsplice_get_pages_fast(struct iov_iter *from,
> +				       struct page **pages,
> +				       unsigned int maxpages, size_t *start)
>  {
> -	struct pipe_buffer buf =3D {
> -		.ops =3D &user_page_pipe_buf_ops,
> -	};
> -	size_t total =3D 0;
> -	ssize_t ret =3D 0;
> +	size_t len =3D min(iter_iov_len(from), iov_iter_count(from));
> +	unsigned long addr =3D (unsigned long)iter_iov_addr(from);
> +	int got;
> +
> +	if (!len)
> +		return 0;

[Severity: Low]
Can a leading zero-length iovec segment force vmsplice_to_pipe() onto the
slow path even when all pages are resident?

When vmsplice() is called with multiple iovecs and iov[0].iov_len is 0,
__import_iovec() keeps that empty segment in the ITER_IOVEC iterator.
vmsplice_get_pages_fast() then returns 0, which vmsplice_link_fast()
treats as a fault, falling back to pipe_reserve() and a second pipe_lock().

Skipping leading empty segments (as first_iovec_segment() does in
iov_iter_get_pages2(), or via iov_iter_advance(from, 0)) would keep these
calls on the fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D32
