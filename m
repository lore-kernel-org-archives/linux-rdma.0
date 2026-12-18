Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623580;
	b=GskdKOywUUSVXmcQpulegFVExW6G3nmrB0KvRPhl3dEY7YY5P720vEqOVwO+EzjDqbNv
	 Zj791nlojzyk1ER3hbAqOPW+UOqiJb3x+iMx/SEb4uAVAcJYnoWYp3vnlfCxDXHcbF0uX
	 AaKm8zksuSuPudg9rRLhVINucYEgM8ZcoZRabxYCMOoRfcRUQ4Fo+pqVMAJj8d+R/EF4c
	 I1MeeUe/q7DXsFgxLY7xErPWptjapOqi1GrGhh8yGZfu8DhFsXLBL2/8VxkoF3cTNyzxM
	 5klVjyiBsA7GcBwMpBhBDGm+zzkUEScQeHKuhXcaHUcbpNwSiczoDsq09zv0xz8lgpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BUzv8e1OhkCxolJEfDM99Vqsz0IdFigWXZJLuzoARhU=;
	b=I4NLywXSv9BKougzbaTmyeB4OO/vwOPfADIcbwT5Qpv5NcS7kIiiwJuo7Rn/4Q87uXI3
	 43crS2VOqF9OPpgbxzt58ZJI7EuC47qa2h9WuYv201/hIHu7GqLunpq8ULOQ22wpwGdtK
	 IA0jNxJppQqTRaT/biEaiwmJRoXvxuJIs4xAkjdpV1LDlVgQyxlAGyRofID6i4QlpN3t2
	 vMdUiwFE8dHpERklfukVf4nDYNXRBq+nFspNCTE/3yyERPhjSQS6LvW7R4MivFczCw1oz
	 FZoFgsoDICBL/1wEVIxUC9aU82eeQ1XGnNxxA5VNdYOZWMHZXhZBrdpIJWljlfTmH7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBTBSJTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF58606A32D;
	Fri, 18 Dec 2026 19:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBTBSJTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265121F000D9;
	Fri, 18 Dec 2026 19:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623579;
	bh=BUzv8e1OhkCxolJEfDM99Vqsz0IdFigWXZJLuzoARhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lBTBSJTFmcfuJP5Ljo/Al5G06JNBVySCM7l3ClRx0z+dYcIVcnCqApGUvHrHtEgeQ
	 JJm29A9c/XOVJtuR6KFveGaY+QmdWvwJm3GHwNF32I4XEtABk7mMpdbYOWRPMUeXPw
	 aNRet+2OBq5yxXZdtt93bomRt2n3T0f98xLIyMAPziNWjT78a9rrk+53RjV7uRnd7p
	 PagcfBHFCCDz01rPGvO1vxqvOaDevLLEYaE7AqbETuglfn++fpid8J7f2nwScQ7B2m
	 pfhXyxvvNgOMAgNOHj1ELrMjoS2HunQaPhhK/KtWjhwDNMOXsSvLYN52RAHCOqfUSV
	 0k0rTYjUTOykA==
Message-ID: <sashiko-outbox-278584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 52/83] pipe: don't sleep for pages with the pipe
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org>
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
Date: Fri, 18 Dec 2026 19:52:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: PIPE_PAGE_GFP_NOWAIT bypasses synchronous memcg
  memory.high throttling
- [Medium] pipe: double copy and page churn on PIPE_PAGE_GFP_NOWAIT
  failure
--

commit 021d4973fc5ea37b16ed50e6629814f1070d67fd
Author: Christian Brauner <brauner@kernel.org>

pipe: don't sleep for pages with the pipe locked when writing

This commit switches page allocations inside anon_pipe_write_locked() to use
PIPE_PAGE_GFP_NOWAIT (clearing __GFP_DIRECT_RECLAIM) so writes do not sleep
in reclaim or memcg throttling while holding the pipe lock, falling back to
anon_pipe_write_unlocked() when an allocation fails.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index ced7239ca1bc4..4c3da5eb24166 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -50,8 +50,10 @@
>   */
>  #define PIPE_MIN_DEF_BUFFERS 2
> =20
> -/* The pages of a write(). */
> +/* The pages of a write(). With the pipe locked we don't do direct recla=
im. */
>  #define PIPE_PAGE_GFP		(GFP_HIGHUSER | __GFP_ACCOUNT)
> +#define PIPE_PAGE_GFP_NOWAIT	((PIPE_PAGE_GFP & ~__GFP_DIRECT_RECLAIM) | \
> +				 __GFP_NOWARN)

[Severity: Medium]
Can clearing __GFP_DIRECT_RECLAIM here let a single large write() or
writev() overrun a cgroup's memory.high until syscall exit?

Without __GFP_DIRECT_RECLAIM, try_charge_memcg() skips synchronous
__mem_cgroup_handle_over_high() and defers throttling until return to
userspace.

When anon_pipe_write() drops the pipe lock to wait for space, a reader
can read PIPE_PREALLOC_MAX (8) pages to refill pipe->prealloc (which
anon_pipe_trim_and_unlock() keeps while pipe->space_waiters > 0) and
splice the rest into other pipes via splice_pipe_to_pipe().

anon_pipe_prefill_and_lock() then sees need =3D=3D 0 and skips blocking
alloc_page(PIPE_PAGE_GFP), so the writer keeps allocating with
PIPE_PAGE_GFP_NOWAIT across iterations up to MAX_RW_COUNT without
throttling.

Calling mem_cgroup_handle_over_high(GFP_KERNEL) when dropping the pipe
lock between iterations would bound this.

[ ... ]

> @@ -1265,10 +1253,20 @@ static __always_inline bool anon_pipe_write_locke=
d(struct pipe_write_state *wr,
>  	}
>  	while (iov_iter_count(from) &&
>  	       !pipe_full(head, pipe->tail, pipe->max_usage)) {
> -		struct page *page =3D anon_pipe_get_page(pipe);
> +		struct page *page =3D anon_pipe_prealloc_pop(&pipe->prealloc);
> =20
> -		if (unlikely(!page))
> -			goto undo;
> +		if (unlikely(!page)) {
> +			/*
> +			 * The pool is empty. Allocate with the pipe lock held
> +			 * but don't sleep for it, like xas_alloc() does with
> +			 * the xa_lock held. If that fails the write goes on
> +			 * by reservation where it may sleep for the memory,
> +			 * like xas_nomem() does once the lock is dropped.
> +			 */
> +			page =3D alloc_page(PIPE_PAGE_GFP_NOWAIT);
> +			if (unlikely(!page))
> +				goto undo;
> +		}

[Severity: Medium]
Can jumping to undo here cause repeated double copies and page churn for
writes larger than PIPE_PREALLOC_MAX (8) pages under a tight memory.max?

Without __GFP_DIRECT_RECLAIM, try_charge_memcg() fails immediately before
reclaim or drain_all_stock() and records a spurious MEMCG_MAX event, so
writes over 32 KiB into a default 16-page pipe will routinely fail
mid-batch in a cgroup at steady-state memory.max with reclaimable cache.

On failure, undo reverts all already-copied bytes and releases the
allocated pages; anything beyond the 8-page prealloc pool is freed via
put_page() under the pipe lock and uncharged, only for
anon_pipe_write_unlocked() to re-allocate and copy the whole batch again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D52
