Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875902;
	b=FGh6duCT/NBI+7fBw+rtARMnZaqQG/n2wZtsl5gEZpB/FH6kVG+DSiLzFUCUy5uZHsTO
	 oMPqZV7jdK47ctfsd3/TkMEZ8dD5TKgbJ7Rcpb7e8h10ZEPCEfmJUtrMEAsP13TEd5/JM
	 6r771MEp07RE+sAM+k7PS9zwKyJy1yJMI1H249OusVwRHZ1B0cQSkbQkecU5SZHd0Ktz+
	 mv1/TsPFyW6adX4Xzc55l5dJ1dtPe5apNZgZMmqeJB4YXdnQtFQY7my13ctO00b8wvOV1
	 oSIjWI6pIHMwcvcrO4PrhUNZU32OyQd1QkxZ7+zrcQew5hmx7ZO+vqjgMKtb4WO95JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K1guYhBg/J4xlYShs/m1RhULvPb+alkluYSUYpKUqNI=;
	b=fu/Gmawzj3aCwGkE3eGPokKK4DSIggEi+/Tkg14VfGF6dQhTJsyVM0/rnKJEmpH6Y2Du
	 AJRKdkwOhFSIiCA1yfUpzYorYhnzw9s1GchvD0xrcI5dg6yibJREQ0muf9FNeA/T+UCfZ
	 xh7DgxpOIWm5/SHa1Kavs7s8hc4Ri3LGHQ9Pq768Y231c8MSkQw7FL8Z2mZqPai9rklxd
	 hQvqpQ6e6LawxC/Q9Lbu4vasDZnnp7CoAoq3jXRN4tnme2SMU41v7TpC4W6wkwzzxqK/f
	 cr0XU5jWnbYvUooop1lxws5At3a6N/oQpqmfwdLzMTSXFFWpFXsOFbYek5kW3oYJfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV+Shg5t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F66A606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 07:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV+Shg5t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A96A71F000C4;
	Sat,  2 Jan 2027 07:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798875901;
	bh=K1guYhBg/J4xlYShs/m1RhULvPb+alkluYSUYpKUqNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LV+Shg5t7NHBLOf1pvdFB0Y4BHuJ8ZE/zn0IcdxFbjsURCowakp+z990vMq4IQsRu
	 1kxaaNx9s2M0ewEnxjx2HM+vZhi6olVkYeRHSYNaD/qXPBGXaUF7hSIEcn1bxAyuth
	 c5yyGwZTTXjy6USqXHe/qoiO7KWgSq+s3DWAG/GMhbVaN9Rk3CsQuyNsxZWOtnbg7S
	 BfqA6QDTbUGJu9sKU2IPTtkitosYn8x5OprI0VWOtug7aec9U7alYjT0l73FbtIQeQ
	 EpQURFJuseNUCheQW2XCSAiBcgkJlNCB0nKHBHBFDsA+s8fmvMi5JC5RZF635gUZM4
	 hV/FeXxFLrT9w==
Message-ID: <sashiko-outbox-295249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/hfi1: retry SDMA pin after any cache eviction
 progress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20270102073254.3210822-1-junlin_0118@163.com>
References: <20270102073254.3210822-1-junlin_0118@163.com>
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
Date: Sat, 02 Jan 2027 07:45:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] RDMA/hfi1: unbounded retry loop and SRCU stall in
  pin_system_pages()
- [High] RDMA/hfi1: spurious -ENOMEM in pin_system_pages() on
  in-flight/async unpins
--

commit 5d650d8c13bee794935a8e15bb68b16702369cff
Author: Junlin Li <junlin_0118@163.com>

RDMA/hfi1: retry SDMA pin after any cache eviction progress

This commit changes pin_system_pages() to retry hfi1_can_pin_pages()
whenever sdma_cache_evict() frees any pages, and to free pages and return
-ENOMEM when eviction frees zero pages.

> diff --git a/drivers/infiniband/hw/hfi1/pin_system.c b/drivers/infiniband=
/hw/hfi1/pin_system.c
> index e62b4d9c7a0f5..71fc451bd2469 100644
> --- a/drivers/infiniband/hw/hfi1/pin_system.c
> +++ b/drivers/infiniband/hw/hfi1/pin_system.c
> @@ -129,8 +129,10 @@ static int pin_system_pages(struct user_sdma_request=
 *req,
>  		SDMA_DBG(req, "Evicting: nlocked %u npages %u",
>  			 atomic_read(&pq->n_locked), npages);
>  		cleared =3D sdma_cache_evict(pq, npages);
> -		if (cleared >=3D npages)
> +		if (cleared)
>  			goto retry;

[Severity: Critical]
Can retrying whenever cleared is non-zero turn this into an unbounded,
unkillable kernel loop?

hfi1_write_iter() holds srcu_read_lock(&fd->pq_srcu) without serializing
concurrent writers. If one thread requests an npages that can never fit
while another keeps submitting 1-page SDMA writes on the same fd,
sdma_cache_evict() clears a page each pass and jumps back to retry.

Because unpin_vector_pages() passes dirty =3D false to
unpin_user_pages_dirty_lock(), eviction takes the non-sleeping
unpin_user_pages() path and never yields or checks fatal_signal_pending().
On non-preemptible kernels this spins indefinitely, causing a soft lockup.

While spinning, the thread holds fd->pq_srcu and permanently blocks
synchronize_srcu(&fd->pq_srcu) in hfi1_user_sdma_free_queues(). Since
/dev/hfi1_* is mode 0666, an unprivileged local user can trigger this.

Even single-threaded, 0 < cleared < npages means hfi1_mmu_rb_evict()
already scanned all of handler->lru_list, so retrying forces an extra scan
under handler->lock. Checking whether npages can fit at all, bounding
retries, and checking fatal_signal_pending() would avoid the livelock.

> +		kfree(pages);
> +		return -ENOMEM;

[Severity: High]
Does returning -ENOMEM immediately when cleared is zero cause spurious
failures on normal pipelined or post-unmap user SDMA workloads?

hfi1_user_sdma_process_request() pipelines packets without waiting for
completions, so nodes used by in-flight descriptors hold kref > 1 and are
skipped by hfi1_mmu_rb_evict(). When in-flight buffers fill cache_size or
the per-context quota (ulimit_pages / usr_ctxts / 4), eviction returns 0.

mmu_notifier_range_start() and hfi1_mmu_rb_release() also remove nodes
from handler->lru_list while deferring unpinning to handler->del_work.
Because hfi1_mmu_rb_evict() never flushes del_work, a write() right after
unmap can see cleared =3D=3D 0 while those pages are still counted in n_loc=
ked.

Since hfi1_user_sdma_process_request() only retries on -EBUSY, -ENOMEM
jumps straight to free_req and aborts the request mid-transfer. Flushing
handler->del_work before failing, or returning -EBUSY while in-flight
descriptors hold the quota, would avoid aborting active transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102073254.3210=
822-1-junlin_0118@163.com?part=3D1
