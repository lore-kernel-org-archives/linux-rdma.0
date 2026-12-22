Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915921;
	b=Ket7IUlH09SIAr4f103iP4YlV2BBjLl+vxz6IQ1ffqNTAIzNgDzsEc6tkYfm9r4ooqiW
	 6dMgPi5+pvOgphMdKAnvIoSDpLg14JPInNDqm+RqhwqHqt9VTEa8Xuz75rBDT5j1rcKJf
	 dqbv3CMNeNYrPVXHIXXBM7jbeb2E7XUN3LztwL6Se1j/iCy6f5naLx4tFbZYkLxQOcv4O
	 b8x6oWhYX5W/6X6AP9eX5bfRKgtdZAj0NVrHEz1DcAYrBJyvmPJX8WD6LRzEHYIj437+a
	 gUr8yCH+FsoFnOTYg+z8eD2p5gyEchqbnxbcC0s7D2mi56vElfhpVquOiZh3NukapmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QG85a9WiqnM48x9nRzVU3Fx5PjYvFzvQBcAfdIsta30=;
	b=eeE6r+fn1OBZ0L9E4nv1DnMMzjUmsLIV8O1ClSy77jimli/al3e7fVyK9Y1AKhNBkRMn
	 JVmOXAU768NiDOI8cPb3rEgGwMnxAZ5dbwTt0/8g3dghOK08f/NDrrPe6rtvdRpfbu+2m
	 kRAXxoUId0icUQ8lEpP0U5tpLpeZgzthBBClzZWhGtpCIfc/qacQchXd0vNneg799TatT
	 2TXQm9jhwlvg/SA8gTfGSbV+zkQMO3GLluLHK7lrhwEA3DTI/BqfLlVEAcmmSomdYkN1H
	 sqy5nA+MAxQfl71GDMetW9BtnIdspzLp+6PwToDU/NYUt1+YprdqcyLhuhR4DIJoP6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQtIhwcw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDFC606A334
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 05:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQtIhwcw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952A81F000DA;
	Tue, 22 Dec 2026 05:05:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797915921;
	bh=QG85a9WiqnM48x9nRzVU3Fx5PjYvFzvQBcAfdIsta30=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AQtIhwcwE6TcA/1G8jymW6qMTtJVzSQ3S6RXOKrzYTk+J084I1KZQEYHhPFyRBVvX
	 1xV3HuOUnF6fIqmdq53BC6z9yzXHzIoHOuiD56L0WFaekQSqrSitNyM5jNtauc0l/V
	 6blf2FqrNSXfR+Oj7TGClhoFEO9OmQd1GoRwnfZdSvAcmzPylKMDuIjy7TzIbjOiUL
	 7kxiEygrXuMMtBH+XGkcuECvTB9wgJaHXnk2+pgu9lUah65AXF9TXFUj8UFR2WObaZ
	 V+aQwR+JnuyvSrjEbs1JIdgSgNOBPLdAr7xpx+h1CZmiNqcPus9v1zQgancLzmAIef
	 oY16tc2CLeodQ==
Message-ID: <sashiko-outbox-283783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDS: IB: add smp_mb() before waitqueue_active() in
 rds_ib_flush_mr_pool()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, linux-rdma@vger.kernel.org
In-Reply-To: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
References: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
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
Date: Tue, 22 Dec 2026 05:05:21 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] rds: incomplete missed-wakeup fix in rds_ib_flush_mr_pool()
- [Low] rds: open-coded smp_mb() + waitqueue_active() in
  rds_ib_flush_mr_pool()
- [Low] rds: commit message cites wrong line numbers and inaccurate
  herd7 claim
- [Low] rds: missing Fixes trailer for rds_ib_flush_mr_pool()
  missed-wakeup fix
--

commit a389efb16807b744a90f1a707add78bb898bee81
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> RDS: IB: add smp_mb() before waitqueue_active() in rds_ib_flush_mr_pool()
>
> Insert `smp_mb()` between `mutex_unlock(&pool->flush_lock)` and `waitqueu=
e_active(&pool->flush_wait)` in `rds_ib_flush_mr_pool()` (`net/rds/ib_rdma.=
c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `net/rds/ib_rdma.c:428`
>
> ```c
>         atomic_sub(unpinned, &pool->free_pinned);
>         atomic_sub(dirty_to_clean, &pool->dirty_count);
>         atomic_sub(nfreed, &pool->item_count);
>
> out:
>         mutex_unlock(&pool->flush_lock);
>         if (waitqueue_active(&pool->flush_wait))
>                 wake_up(&pool->flush_wait);
> out_nolock:
>         return 0;
> }
>
> struct rds_ib_mr *rds_ib_try_reuse_ibmr(struct rds_ib_mr_pool *pool)
> ```
>
> Analysis:
> missed-wakeup defect in `net/rds/ib_rdma.c:422-429` (`rds_ib_flush_mr_poo=
l`).
>
> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `wait=
queue_active()` load yields `Sometimes 1 3` (`0:X2=3D0 /\ 1:X2=3D0`, missed=
 wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3=
` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

[Severity: Low]
Do the file offsets and herd7 verification claim in the commit message match
the code?

The cited offsets do not match the location of the out: label in
rds_ib_flush_mr_pool().  The herd7 claim also assumes the waiter re-checks
pool->flush_lock after prepare_to_wait(), which rds_ib_flush_mr_pool() does
not do.

>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This looks like a bug fix for the flush_wait wakeup path in
rds_ib_flush_mr_pool().  Should this include:

  Fixes: 6fa70da6081b ("rds: recycle FMRs through lockless lists")

> diff --git a/net/rds/ib_rdma.c b/net/rds/ib_rdma.c
> index f0e7d116b0844..cef1b51d847e7 100644
> --- a/net/rds/ib_rdma.c
> +++ b/net/rds/ib_rdma.c
> @@ -476,6 +476,7 @@ int rds_ib_flush_mr_pool(struct rds_ib_mr_pool *pool,
> =20
>  out:
>  	mutex_unlock(&pool->flush_lock);
> +	smp_mb();
>  	if (waitqueue_active(&pool->flush_wait))
>  		wake_up(&pool->flush_wait);
>  out_nolock:

[Severity: High]
Does adding smp_mb() here actually prevent the missed wakeup in
rds_ib_flush_mr_pool()?

The waiter calls mutex_trylock(&pool->flush_lock) before prepare_to_wait(),
and afterward checks only llist_empty(&pool->clean_list) before calling
schedule().  Because it never re-checks pool->flush_lock after enqueuing on
pool->flush_wait, the added smp_mb() has nothing to pair with on the waiter
side (updates to pool->clean_list via llist_add_batch() already use a
full-barrier try_cmpxchg()).

When a flusher releases pool->flush_lock with pool->clean_list empty (for
example when unmap_list is empty on an RDS_FREE_MR flush with cookie =3D=3D=
 0),
a waiter can still sleep indefinitely:

CPU0 (waiter)                         CPU1 (flusher)
rds_ib_flush_mr_pool(..., &ibmr)      rds_ib_flush_mr_pool(..., NULL)
  mutex_trylock(&pool->flush_lock)
    -> fails
  rds_ib_reuse_mr(pool) -> NULL
                                        list_empty(&unmap_list) -> true
                                        mutex_unlock(&pool->flush_lock)
                                        smp_mb()
                                        waitqueue_active(&pool->flush_wait)
                                          -> false (no wake_up)
  prepare_to_wait(&pool->flush_wait,
                  &wait,
                  TASK_UNINTERRUPTIBLE)
  llist_empty(&pool->clean_list)
    -> true
  schedule()  <-- sleeps indefinitely

CPU0 remains stuck in TASK_UNINTERRUPTIBLE (resisting SIGKILL and risking
hung-task warnings) until an unrelated future flush wakes the pool.  To
close this window, the waiter needs to re-check pool->flush_lock after
prepare_to_wait() (for example checking mutex_is_locked(&pool->flush_lock)
alongside llist_empty(&pool->clean_list)).

[Severity: Low]
Can this use wq_has_sleeper(&pool->flush_wait), or call
wake_up(&pool->flush_wait) unconditionally?

wq_has_sleeper() already encapsulates smp_mb() plus waitqueue_active() and
is used by other wakeup sites in net/rds/ (such as
rds_ib_put_fastreg_wr()).  As noted in include/linux/wait.h, an smp_mb()
before waitqueue_active() costs roughly the same as an uncontended
wake_up(), so calling wake_up() directly is also simpler here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782946960.383472=
6.17565211227001155962@otcaix.iscas.ac.cn?part=3D1
