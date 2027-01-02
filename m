Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881772;
	b=iV3WupvbK+KGYtRbsmS8O9i2AYCMy9AbPuK+ipNujdO2rOC+UNQ/75fStdfqSzEcrn+R
	 etaqOPm35t+u3fxRlUieVBWE3KxlnTM6KcpPfwOWDtcME1XNjfhMmhSC4A8XmMnEOPKVK
	 0/PeLFCVKKNMtBdv5mS00R36Nn3KnSsJvQvOgeDFJlmoCPJbqqhrvYmHAro+SYLe5ITW6
	 jVfo069LHY1QvB4KgycQMhilBLglaG0eRTsKpwY2aVC7i9SwFz7j0Lj5Nig7ybWZfHxNV
	 YZpOaU7yog0npdeWj1VN/Hh0LPIojTBY8tweWwjGlfDzUetmjKya7f8GtIFiWlwgQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KByzWLjQ/FUFBmRfyUXtvA4LCnPau3UY2pYcXZnLDPI=;
	b=MVrNRa8WimWZhfNq+RBwxSAG6hgDqL5UGzoKrLNy1Kdep/ysPwBBrpKpYWpCS2tHfWRh
	 L6+jxlHNzMtTGRPfJrC4TtiYx3QtPd/U2vnAhdgnLbesDoUIstHRWzo/fTaegzFCamFAh
	 WrbzbHOFlTtmmqHzfgCu7owgnq2CVc3sYxTLfH0f8lTJhBYYSRr3ybhLK4UR3ruOBREbK
	 1+VzzfCTsVLHd37VFQmDk0lIztHrulUXISi/0ynb3lX6NuvkblPyYl/CnoICGynUrmeTZ
	 93wm3Nfr48QoJAs4siGfj/b7yZ525Yf/J2WU3kV9ii6gdD0xBYkD0N1Bcr9KDMtydyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6DQzj9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED06606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 09:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6DQzj9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4140F1F000C4;
	Sat,  2 Jan 2027 09:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798881772;
	bh=KByzWLjQ/FUFBmRfyUXtvA4LCnPau3UY2pYcXZnLDPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b6DQzj9SgIBGYcgpjSz0y5boK4VrflaAFmsc5Dl1H61zN6W/IP3PVN+n9fMl84o/b
	 z36shve+oB/B01S+9zY9MoX+saYgvkygUI6rFRKj8pylCtKeQPjdA5YmUnognJx3P8
	 /mux9Zw2v0eVnR7eGou+skMYen0j4qN45JnDf9Z3XuuQu/b5PJ+XK4wWlO7gZGC8jg
	 +kWgltFant7WzjzC499D+FcxKzVcGQ3g8t8lfk107FU+74/aU1YtsHcPys71TAwaLx
	 nXc3MlOstoAt9dL7kflNtX2F/60oeU+hgn/9Z9iW4b3RMcAkLfitBqaZ+2OTRdoCDQ
	 a0HItVNV41GMQ==
Message-ID: <sashiko-outbox-295284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/hfi1: enforce RLIMIT_MEMLOCK in
 pin_system_pages()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20270102091055.3277873-1-junlin_0118@163.com>
References: <20270102091055.3277873-1-junlin_0118@163.com>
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
Date: Sat, 02 Jan 2027 09:22:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] RDMA/hfi1: pin_system_pages() fails to drain cache_size and
  quota overshoot
- [Medium] RDMA/hfi1: pin_system_pages() may return -ENOMEM under
  concurrent writes
- [Low] RDMA/hfi1: pin_system_pages() duplicates unconditional
  capable(CAP_IPC_LOCK)
--

commit e930233235e50f2479d9dfd15f4821f0bf46f539
Author: Junlin Li <junlin_0118@163.com>

RDMA/hfi1: enforce RLIMIT_MEMLOCK in pin_system_pages()

This commit replaces the retry loop in pin_system_pages() with an atomic
mm->pinned_vm reservation against RLIMIT_MEMLOCK, a single cache eviction
pass, and a flush of pq->handler->del_work before failing with -ENOMEM.

> diff --git a/drivers/infiniband/hw/hfi1/pin_system.c b/drivers/infiniband=
/hw/hfi1/pin_system.c
> index e62b4d9c7a0f5..39a54f8296aad 100644
> --- a/drivers/infiniband/hw/hfi1/pin_system.c
> +++ b/drivers/infiniband/hw/hfi1/pin_system.c

[ ... ]

> @@ -111,32 +113,94 @@ static struct sdma_mmu_node *find_system_node(struc=
t mmu_rb_handler *handler,

[ ... ]

>  static int pin_system_pages(struct user_sdma_request *req,
>  			    uintptr_t start_address, size_t length,
>  			    struct sdma_mmu_node *node, int npages)
>  {
>  	struct hfi1_user_sdma_pkt_q *pq =3D req->pq;
> -	int pinned, cleared;
> +	bool cap_ipc_lock =3D capable(CAP_IPC_LOCK);
> +	bool enforce_memlock =3D false;
> +	u64 ulimit_pages =3D 0;
>  	struct page **pages;
> +	u64 deficit =3D 0;
> +	bool need_evict;
> +	int pinned;
> +
> +	if (!cap_ipc_lock) {
> +		unsigned long rlim =3D rlimit(RLIMIT_MEMLOCK);
> +
> +		if (rlim !=3D RLIM_INFINITY) {
> +			enforce_memlock =3D true;
> +			ulimit_pages =3D DIV_ROUND_DOWN_ULL(rlim, PAGE_SIZE);
> +			if ((u64)npages > ulimit_pages)
> +				return -ENOMEM;
> +		}
> +	}

[Severity: Low]
Does pin_system_pages() need to call capable(CAP_IPC_LOCK) unconditionally
before checking rlimit(RLIMIT_MEMLOCK)?

Calling capable(CAP_IPC_LOCK) on every cache miss triggers LSM capability
audit hooks and sets PF_SUPERPRIV on privileged tasks even when RLIMIT_MEML=
OCK
is RLIM_INFINITY or not exceeded, and hfi1_can_pin_pages() immediately repe=
ats
both checks.  Checking RLIMIT_MEMLOCK first (as ib_umem_get() does) and
sharing the check with hfi1_can_pin_pages() would avoid both the duplicate
policy logic and the extra security hook calls.

>  	pages =3D kzalloc_objs(*pages, npages);
>  	if (!pages)
>  		return -ENOMEM;
> =20
> -retry:
> -	if (!hfi1_can_pin_pages(pq->dd, current->mm, atomic_read(&pq->n_locked),
> -				npages)) {
> +	need_evict =3D !hfi1_can_pin_pages(pq->dd, current->mm,
> +					 atomic_read(&pq->n_locked), npages);
> +	if (enforce_memlock)
> +		deficit =3D hfi1_try_reserve_memlock(current->mm, npages,
> +						   ulimit_pages);
> +
> +	if (need_evict || deficit) {
> +		u32 evict_target =3D max_t(u64, npages,
> +					 min_t(u64, deficit, U32_MAX));
> +
>  		SDMA_DBG(req, "Evicting: nlocked %u npages %u",
>  			 atomic_read(&pq->n_locked), npages);
> -		cleared =3D sdma_cache_evict(pq, npages);
> -		if (cleared >=3D npages)
> -			goto retry;
> +		sdma_cache_evict(pq, evict_target);
> +	}

[Severity: Medium]
Can removing the retry loop prevent pq->n_locked from draining back down to
cache_limit_pages or the per-context quota?

When a burst of in-flight SDMA requests pushes pq->n_locked above cache_size
or the per-context quota (ulimit_pages / usr_ctxts / 4), or when cache_size=
 is
lowered via sysfs, deficit is 0 while need_evict is true.  evict_target is
then only npages, and sdma_rb_evict() stops once cleared >=3D npages, so the
subsequent pin performs a 1-for-1 replacement instead of draining the exces=
s.

Because pin_system_pages() is the only caller of sdma_cache_evict(),
pq->n_locked stays stuck at its burst high-water mark, forcing eviction wal=
ks
on every later cache miss and letting one context hoard idle pinned pages t=
hat
starve sibling contexts or pin_rcv_pages().  Including the overshoot above =
the
soft limits in evict_target would allow a single eviction pass to drain it.

> +	if (deficit) {
> +		deficit =3D hfi1_try_reserve_memlock(current->mm, npages,
> +						   ulimit_pages);
> +		if (deficit) {
> +			flush_work(&pq->handler->del_work);
> +			if (hfi1_try_reserve_memlock(current->mm, npages,
> +						     ulimit_pages)) {
> +				kfree(pages);
> +				return -ENOMEM;
> +			}
> +		}
>  	}

[Severity: Medium]
Can concurrent writers sharing current->mm cause pin_system_pages() to retu=
rn
a spurious -ENOMEM while idle evictable nodes remain on handler->lru_list?

hfi1_write_iter() only holds srcu_read_lock(&fd->pq_srcu), so two threads c=
an
enter pin_system_pages() concurrently near RLIMIT_MEMLOCK:

CPU0                              CPU1
hfi1_write_iter()                 hfi1_write_iter()
  srcu_read_lock(&fd->pq_srcu)      srcu_read_lock(&fd->pq_srcu)
  pin_system_pages()                pin_system_pages()
    hfi1_try_reserve_memlock()
      -> returns deficit > 0
    sdma_cache_evict()
      -> frees deficit pages
                                      hfi1_try_reserve_memlock()
                                        -> claims freed headroom
    hfi1_try_reserve_memlock()
      -> returns deficit > 0
    flush_work(&handler->del_work)
    hfi1_try_reserve_memlock()
      -> returns -ENOMEM  <-- idle nodes still on lru_list

handle_remove() in del_work only drains entries already queued on
handler->del_list and does not evict idle nodes from handler->lru_list.  A
small bounded retry calling sdma_cache_evict() again while it makes progress
would avoid spurious -ENOMEM without reintroducing an unbounded loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102091055.3277=
873-1-junlin_0118@163.com?part=3D1
