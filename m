Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623859;
	b=mX0jwY8O7zUrrBcwcoFiwcUSjGr35XuPIis/xnu00WlnL40iOosPOQcz6c+C8dZ1qkTb
	 W+Dp2LBH0nIPcfIUMhiupRUpVlvRzWxgDbgir4t5gYmTljT3GgLzvL4C43Mpi2B8mN5Jr
	 ezVu4miYFNIAGuhIHnU1vQT2CjDe0hTFu8PALOmhNpUvzU6EUJ824UR+3KLLZfTrJx3it
	 vmzmI6T8UNS/9lQmlJJbYbXOLuQtqvwv7duszByVwsntVaB1NV2sNEULq1O0jqyBDVZV5
	 M6qguePIxrIYvxgevVAE82FxayK8yxg5VcmeAoo+eO8sxastqsbTwZXQYjqLSrOl8WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vf93KcNVYXNrn5DkubNOBeSo4RuJlwTO0BIdfi2g/cc=;
	b=T4Iwna5Q84dc0MKMU+jMpgEaEyZ7JAZQUHCarSzcNdkdB8fmwIT1OqWAXjYjVQ/sUzpR
	 oy8W4z2xqU6bf6kGGPFJli5yIC63LnNArXYlme2Ran2vmYNdFrTUM03PW9SHMRl7gafs+
	 +VRh5kNghDdEio8k+PB5ytBgb0ovGoBdAeHxV6hG6Fk8VQ+gfhJ9CRJBLyitlZHG5TOqt
	 LnJ0R9QUvpyVjKTOQwMVNH0XGVo8DcnBlx1g0wLfaobf9UPY1nFpr5C5/q2Dzb85L4v6e
	 7uwNszGzI8wQxuj7K+uJNBzTsxQO4qVWX52qnvJXzvhOfea3G868mri+yaVMJzT2Spg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWRhc81I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AB5606A33B;
	Fri, 18 Dec 2026 19:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWRhc81I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DE51F000D9;
	Fri, 18 Dec 2026 19:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623859;
	bh=Vf93KcNVYXNrn5DkubNOBeSo4RuJlwTO0BIdfi2g/cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mWRhc81ISFiRtTrK/SnJvegV3lZV/r182rm6SxgQz0tfyGbfNowVTVxiUTzz3bpwK
	 3uvhsCcWEiZmcFJCQdWZZ3ARCJpM9GFfWGLxL+vjrR9HdW2TLi4d07kGTgkXvWfKoW
	 kjOUTljP0BeGiDGCCmlUiOknBbWmois+H6Wly3JsxFixIpZQ/u9cOsHcM21Q1K2ksx
	 ERMHjR9G2EhiwxjxZmNsN23L4JQuBoxCsnVO+soEa7+XczopKahGen5xo5VqK48PzD
	 V6FCf8Z3ckkXAcyMBTKkmv8ftotLiHzHV7NB+P6mmrC2+IZQ6Qz1r4rvhzU7ChpHzo
	 tW29Tp7RlWAGA==
Message-ID: <sashiko-outbox-278600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 51/83] pipe: don't take page faults with the pipe
 locked when writing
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-51-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-51-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:57:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: anon_pipe_write() bypasses signal_pending() when pipe
  stays non-full
--

commit e0d844cd08bf7d2d4099570672b96abeb6456568
Author: Christian Brauner <brauner@kernel.org>

pipe: don't take page faults with the pipe locked when writing

This commit changes anon_pipe_write() to copy from user memory with page
faults disabled while holding pipe->mutex, falling back to reserving pipe
slots and copying without the lock when a fault or allocation is needed.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index ac388526c8ed9..ced7239ca1bc4 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -1231,60 +1511,27 @@ anon_pipe_write(struct kiocb *iocb, struct iov_it=
er *from)

[ ... ]

> +		if (unlikely(!anon_pipe_write_locked(&wr, mbuf, merge)))
> +			error =3D anon_pipe_write_unlocked(&wr, merge);
> +		mbuf =3D NULL;
> +		merge =3D 0;
> +		if (error || !iov_iter_count(from))
> +			break;
> +		/* Readers can make space while a write copies without the lock. */
> +		if (!pipe_is_full(pipe))
>  			continue;

[Severity: Medium]
Can this continue skip signal_pending() checks for the entire write?

Before this patch, anon_pipe_write() held pipe->mutex until the pipe filled,
so signal_pending(current) below ran at least every pipe->max_usage pages.
Because anon_pipe_write_unlocked() drops pipe->mutex while copying, a reader
can drain the pipe so !pipe_is_full(pipe) stays true after every batch.

For a large write (up to MAX_RW_COUNT) from faulting memory such as a
disk-backed or FUSE mmap, the loop then bypasses signal_pending(current) for
the whole write instead of returning a partial write.  Kernel-mode faults in
copy_page_from_iter() ignore non-fatal signals in fault_signal_pending().

Checking signal_pending(current) before continuing when !pipe_is_full(pipe)
would preserve the previous interruptibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D51
