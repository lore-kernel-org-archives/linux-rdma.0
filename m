Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798232178;
	b=DVaSvn56gIMgViVgke/XpvZu88CIHyHONt9H2clxh8dExmlxzrzSbbJ9CZkG5AaXrJPG
	 r0xhedVz6cKLp3BMLfpyOHjXa9VcG+SEAnwJGItJVdTnlDD8bHJmWwqTK99IAsqjTZW7l
	 iE0B9PawwHgG5Rqm2TnpKxddDEQDDMMxUnEhrpPHsTF/hz6AGM2cs8pl3LL2vZ65wN2ro
	 e9Ql9UnC5QOIfepZMyfHwOHs2xWfTaNHH/ul4lnQOnPiGgslO7kuoJ2TLWQp7hoF/0nui
	 ZKPnBwJEAZw2wWX9D3MwyTNTtooNamGSXMZa0Hzl3LVo1X90tbGqLO8H0/gQoTbEHMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798232178;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cKOto/MMZcP0y+P3E7NQdgZh+wu5xzVv6CrW3URvECA=;
	b=AyC3yd7AnEPm3A6pz0Wd4jbYRKikc6CNdT3V5wW2upu80a7O+CT05QyJDeYRTeBjeBdV
	 D32u5b4xI7CNuyKIpscPn6l+HZFase8zeoE/9asUHjqq3LEUtRKKjZ0ckVcnsdLnXqMPV
	 2sTv+apecaoOJkg3JKTFWGBSkl1JKLUyjk7SecUqHDgOEsXSK+cQASISjZOFjMhumitJX
	 38cKX9ADMiyHmV+nmaae8prRwG8XpDcbG58Z0kMPgDsAEDAdsogS7TCKiCKpbbtlhRJ2T
	 w2YsccGSMzDMlhXjGR48rrpC4f3pQiqQBU5YbhapJUri2iODmwD9OPEB4l+weP0xGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=anCHKAOG;
	arc=none smtp.remote-ip=91.218.175.109
Received: from out-109.mta0.migadu.com (out-109.mta0.migadu.com [91.218.175.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA92E606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 20:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA92E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=anCHKAOG
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gpqJn9hCmnK8F8/7VWVJfzE9i+CFEnK85qjvWqByw8M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798232175; v=1; x=1798836975;
 b=anCHKAOGbUOna8xHoWzvoRb11+5UlAmSmd36ythqSYi/lmgtOXgdqvcHSbAk9Pa18cErBcx3
 xk1RdDJZSZ6lvOggNveoh1jmdGafeVSgjN+dDw3z9NQ4g/knMdbp5nVrJytQy0UHIkEKJASCbWX
 sbiWhf4a5ME1RNSW2Xre/fXE=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6b6d258ca4f7e9be;
	Fri, 25 Dec 2026 20:56:15 +0000
X-Mizu-Trace-ID: 6b6d258ca4f7e9be
X-Migadu-Flow: FLOW_OUT
Message-ID: <1a1c3cbe-4f5d-4abc-9627-6f4419059b55@linux.dev>
Date: Fri, 25 Dec 2026 12:56:12 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-next] RDMA/rxe: Translate ODP IOVAs to user addresses
To: Yifan Feng <evanfengff@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: Daisuke Matsuda <matsuda-daisuke@fujitsu.com>,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yifan Feng <yifan.feng@bytedance.com>
References: <20261225193344.98893-1-evanfengff@gmail.com>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <20261225193344.98893-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/25 11:33, Yifan Feng 写道:
> From: Yifan Feng <yifan.feng@bytedance.com>
> 
> An ODP MR can use an IOVA base different from its user address.
> RXE indexes the ODP page array and faults using the IOVA. With a
> shifted base, RDMA READ returns another page and WRITE modifies it;
> a zero-based MR fails remote access.
> 
> Translate IOVAs to user addresses for ODP faults, copies, atomics,
> flushes and prefetches. The prefetch paths take the IOVA and the
> length from userspace, so check them with mr_check_range() before
> translating, as mlx5's pagefault_mr() bounds io_virt and bcnt
> against ibmr.iova and ib_umem_end().
> 
> Fixes: 2fae67ab63db ("RDMA/rxe: Add support for Send/Recv/Write/Read with ODP")
> Signed-off-by: Yifan Feng <yifan.feng@bytedance.com>
> ---
> Tested in arm64 RXE QEMU with KASAN and lockdep: on a shifted ODP MR, READ,
> WRITE, atomic fetch-and-add and synchronous prefetch used the wrong page or
> failed before this patch and were correct with it; a zero-based MR failed on
> its first remote access; equal-base and pinned MRs did not change, and a
> prefetch past the end of the MR is refused by both kernels. The asynchronous
> prefetch answers before its work runs, and the persistent flush and the atomic
> write need pmem, so those three paths were read, not run.
> Found with the help of an AI coding assistant.

Thanks for the patch. Just to be thorough and verify this scenario, 
could you share the test program or reproducer you used (or let us know 
how you tested the iova != uaddr case with ODP on rxe)?

Thanks,
Yanjun.Zhu

> 
>   drivers/infiniband/sw/rxe/rxe_odp.c | 31 +++++++++++++++++++++++++----
>   1 file changed, 27 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/infiniband/sw/rxe/rxe_odp.c b/drivers/infiniband/sw/rxe/rxe_odp.c
> index 522013ce22a2..faad87f5574a 100644
> --- a/drivers/infiniband/sw/rxe/rxe_odp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_odp.c
> @@ -161,6 +161,11 @@ static unsigned long rxe_odp_iova_to_page_offset(struct ib_umem_odp *umem_odp, u
>   	return iova & (BIT(umem_odp->page_shift) - 1);
>   }
>   
> +static u64 rxe_odp_iova_to_va(struct rxe_mr *mr, u64 iova)
> +{
> +	return mr->umem->address + (iova - mr->ibmr.iova);
> +}
> +
>   static int rxe_odp_map_range_and_lock(struct rxe_mr *mr, u64 iova,
>   				      unsigned int length, u32 flags)
>   {
> @@ -257,6 +262,7 @@ int rxe_odp_mr_copy(struct rxe_mr *mr, u64 iova, void *addr,
>   		return -EINVAL;
>   	}
>   
> +	iova = rxe_odp_iova_to_va(mr, iova);
>   	err = rxe_odp_map_range_and_lock(mr, iova, length, flags);
>   	if (err)
>   		return err;
> @@ -291,6 +297,7 @@ static enum resp_states rxe_odp_do_atomic_op(struct rxe_mr *mr, u64 iova,
>   		return RESPST_ERR_RKEY_VIOLATION;
>   	}
>   
> +	iova = rxe_odp_iova_to_va(mr, iova);
>   	page_offset = rxe_odp_iova_to_page_offset(umem_odp, iova);
>   	if (unlikely(page_offset & 0x7)) {
>   		rxe_dbg_mr(mr, "iova not aligned\n");
> @@ -325,8 +332,8 @@ enum resp_states rxe_odp_atomic_op(struct rxe_mr *mr, u64 iova, int opcode,
>   	struct ib_umem_odp *umem_odp = to_ib_umem_odp(mr->umem);
>   	int err;
>   
> -	err = rxe_odp_map_range_and_lock(mr, iova, sizeof(char),
> -					 RXE_PAGEFAULT_DEFAULT);
> +	err = rxe_odp_map_range_and_lock(mr, rxe_odp_iova_to_va(mr, iova),
> +					 sizeof(char), RXE_PAGEFAULT_DEFAULT);
>   	if (err < 0)
>   		return RESPST_ERR_RKEY_VIOLATION;
>   
> @@ -348,6 +355,8 @@ int rxe_odp_flush_pmem_iova(struct rxe_mr *mr, u64 iova,
>   	int err;
>   	u8 *va;
>   
> +	iova = rxe_odp_iova_to_va(mr, iova);
> +
>   	/* A flush never modifies memory; read-only access suffices. */
>   	err = rxe_odp_map_range_and_lock(mr, iova, length,
>   					 RXE_PAGEFAULT_RDONLY);
> @@ -392,6 +401,7 @@ enum resp_states rxe_odp_do_atomic_write(struct rxe_mr *mr, u64 iova, u64 value)
>   		return RESPST_ERR_RKEY_VIOLATION;
>   	}
>   
> +	iova = rxe_odp_iova_to_va(mr, iova);
>   	err = rxe_odp_map_range_and_lock(mr, iova, sizeof(value),
>   					 RXE_PAGEFAULT_DEFAULT);
>   	if (err)
> @@ -443,9 +453,16 @@ static void rxe_ib_prefetch_mr_work(struct work_struct *w)
>   	WARN_ON(!work->num_sge);
>   	for (i = 0; i < work->num_sge; ++i) {
>   		struct ib_umem_odp *umem_odp;
> +		u64 user_va;
>   
> +		if (mr_check_range(work->frags[i].mr, work->frags[i].io_virt,
> +				   work->frags[i].length))
> +			goto deref;
> +
> +		user_va = rxe_odp_iova_to_va(work->frags[i].mr,
> +					     work->frags[i].io_virt);
>   		ret = rxe_odp_do_pagefault_and_lock(work->frags[i].mr,
> -						    work->frags[i].io_virt,
> +						    user_va,
>   						    work->frags[i].length,
>   						    work->pf_flags);
>   		if (ret < 0) {
> @@ -493,8 +510,14 @@ static int rxe_ib_prefetch_sg_list(struct ib_pd *ibpd,
>   			return -EPERM;
>   		}
>   
> +		if (mr_check_range(mr, sg_list[i].addr, sg_list[i].length)) {
> +			rxe_put(mr);
> +			return -EFAULT;
> +		}
> +
>   		ret = rxe_odp_do_pagefault_and_lock(
> -			mr, sg_list[i].addr, sg_list[i].length, pf_flags);
> +			mr, rxe_odp_iova_to_va(mr, sg_list[i].addr),
> +			sg_list[i].length, pf_flags);
>   		if (ret < 0) {
>   			rxe_dbg_mr(mr, "failed to prefetch the mr\n");
>   			rxe_put(mr);
> 
> base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d

