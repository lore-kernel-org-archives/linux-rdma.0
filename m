Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622511;
	b=ViwQzNddS90rX/5Qyy3UKSLEA7dhErKsx0HxEapkkWGMXaVGsHYcq+XHke6PmEwsxsD5
	 3YEeNEHGgc/zqhdt+c8qmCwCLfKr+824cWh59/1+hUnmkjLxc8BDyJhxAMUGPuEgOrZ1+
	 uc0okBr5eAQfF9hF4kQ+fBAX0bwDMw+uJyN0S9iG4+We/agEEtj3cBqsQ30FrjNGy9Jt1
	 bR+459Ysfo631IpFTVDKUlfbxasvL3//sEqKRHSI7WuW9h7fae8+9ttYbByfi5HOV297T
	 1oNSo+vCkzT/nswaSOhQsSy/AlzWHdcMt1Pk0ax5WgTz67wsZZBaKCnIf3njcDlffhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HjrNao48yuUUG+DKR2wqfYpHZALJMaZR9ezw5qoVcN0=;
	b=Q173IpCrU/ZhBJCQpLF3KsrJllTmvJ4PaHOf4KfIOdEuYcJlvlSV9li2V+zXaAZODWN6
	 DJh7DOIdjHHs+Qi0+V35aC0qY6z5kWr27JbNGPqkxUJcAXb//AdNfJim4W+iVvP+huJOU
	 W3YtketlhFQW1XiOqWOgXWwHsYub01WsFFuQZ1frYJai6RLfFzY3rqHo65BlVzRQjkt4o
	 rKu6rwVxIzVAuAVto0uGRJAIcVcLkhiBYmPET5E6BHxcVwbxuA8/K48/f3ZdPcjkWjwAj
	 AuOST6aQLZGY0GvakShTiQ6h0GvsP5hUOzgv0Y9qlqYBy3T1aGh3vUVeedEEBoNU0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBEPEJaz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65609606A32D;
	Fri, 18 Dec 2026 19:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBEPEJaz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FDC1F000D9;
	Fri, 18 Dec 2026 19:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622510;
	bh=HjrNao48yuUUG+DKR2wqfYpHZALJMaZR9ezw5qoVcN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RBEPEJaz5TF7+hpx3U+HR5ppXlqZXJuv2QPPSoaBhKNlgN7HaQ8qzRfuqeVjNgbml
	 RUA1c5wwOmmnpSG965qfftr0upHCFS/BPYcF++i9zTuZRNJoPYbstfigVstTjMqFeH
	 9Ux/6uxBpcaWn0uplTDlyy3bLkbxZxdNrSmcar6rB2Kkjv75ufLGbxOC+9t0VGBp6D
	 DVC7V2McagD0GkA/Wdg8zszvzS1umkSohAKx+gM9PVre41CFNIPPeryAoLTMTMHkRd
	 IEJGDGx+Tbbsrvdc+53ahQ7Z6hMRnIwcRsKkEuz8zuJYBx6fjEROYIoaPBnz19uiQi
	 XdZVoez4zvSAQ==
Message-ID: <sashiko-outbox-278531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 13/83] pipe: don't request a full page when less is
 left to copy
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:35:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: anon_pipe_write() works around copy_page_from_iter() loop
  exit
--

commit 6f4818fd96cd44e6ad2df6ce63f7afee33a81129
Author: Christian Brauner <brauner@kernel.org>

pipe: don't request a full page when less is left to copy

This commit clamps the byte count passed to copy_page_from_iter() in
anon_pipe_write() to min_t(size_t, PAGE_SIZE, iov_iter_count(from)) so it
does not trigger a redundant second loop iteration when fewer than
PAGE_SIZE bytes remain.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index d0903aa16a840..1517cc492381c 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -543,6 +543,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
>  			struct pipe_buffer *buf;
>  			struct page *page;
> +			size_t len;
>  			int copied;
> =20
>  			page =3D anon_pipe_get_page(pipe);
> @@ -552,7 +553,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *=
from)
>  				break;
>  			}
> =20
> -			copied =3D copy_page_from_iter(page, 0, PAGE_SIZE, from);
> +			len =3D min_t(size_t, PAGE_SIZE, iov_iter_count(from));
> +			copied =3D copy_page_from_iter(page, 0, len, from);

[Severity: Low]
Should this redundant loop iteration be fixed in copy_page_from_iter()
instead of working around it in anon_pipe_write()?

copy_page_from_iter() overwrites the requested chunk size with the return
value of _copy_from_iter() and only breaks on !bytes || !n:

lib/iov_iter.c:copy_page_from_iter() {
	...
		size_t n =3D min(bytes, (size_t)PAGE_SIZE - offset);
		n =3D _copy_from_iter(kaddr + offset, n, i);
		kunmap_local(kaddr);
		res +=3D n;
		bytes -=3D n;
		if (!bytes || !n)
			break;
	...
}

Whenever _copy_from_iter() returns fewer bytes than requested, whether
because the iterator is exhausted or because of a partial fault, both
bytes and n remain non-zero and force a second kmap_local_page() and
_copy_from_iter() call.

Preserving the requested chunk size and breaking on !bytes || n !=3D wanted
avoids adding min_t() overhead to every full page in anon_pipe_write(),
drops the extra iteration on partial faults, and also fixes other callers
passing PAGE_SIZE directly such as fuse_do_ioctl().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D13
