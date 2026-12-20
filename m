Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758900;
	b=ZF/G8oZlUCAs4rmafqmqwlKZCYSRO/tYMeySHOJCwhkCNyQs1NeRMLff6SjN0wqS5XKa
	 Lv7NfSXk0IwLJQNUYy2s44suOZiJXH06BhzQ9mW8Y0lafdvC1VPPK740DNmpQ+qbRMrC/
	 m9p/syrKBTDG0ScsXV/wB5sNynoRUNeSu/Zj7ZR1DrqA5EQmzyoMbiJ33W3cjMRx0bb2u
	 Y0YKxmFbYEFUz67jy4NUwhMjxNqGV/2gH4Let/w7OW1tA6kf29SMUNtI3h8NasA3nQm+k
	 iUw8y7ORSnLIX98gUMCSaLP07ioBtWLS+9IJaqq+C+g7hmkusnKc4A4neTX0Bb09FZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Iw7ml5Ze5VI4ILsNfqujTzeKU8rt/GFDA6Dj76Kr7a0=;
	b=DGhr1nIgSLRNFvBil/dISyeS0BE14HIwk8Emtu5t/JTbd4LH54bOiAuTMPOO2WBTdsmn
	 bNbtJdvn36Zsj5GUOhlRDSeKyLGQykBP/aZifnwL6hGAaJ9vi6kkptm0CYMxjHOS7Ho4j
	 S9j8CPT5NgOfAVpwelVLBPwLV+B48sC4wHS4/VYHjzUjqiaoAaU1wvQJohsCNlyYJ3mF+
	 S0FAWQg+9s/9KJ2gwpjjNmihzN0rNdpDtkTB73inqxhMYHlQkoNjmqxJ6Vnzva8bmfvHo
	 tPZ+imJ4xSwJTrFzrOPScNuQgIZc8o3FxkHjVjtbm10N6NkGu0OCOJLtPFC0/l0o4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYNhpow6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D65606A31A;
	Sun, 20 Dec 2026 09:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYNhpow6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03BA21F000D9;
	Sun, 20 Dec 2026 09:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758899;
	bh=Iw7ml5Ze5VI4ILsNfqujTzeKU8rt/GFDA6Dj76Kr7a0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PYNhpow6PMLM6Zw3pJ+CKvUrkRYmd98UqOjsrEIN8xbh+9C9B5y1Jzapmfhj01aAM
	 4IheAKl4CBDM+l7OlvCan6bwbor+myA0K2OBZ9flNdaYS/rNXfSO0mEWO+XVSmw0CH
	 N621jAFQBTJWQf5MVohSKQAn9kAgzsppY1koy2TsAX0bmuLyAcjykgbMgSmni373b7
	 8ENMBqNKz/lJlzZUEWdAPwQzBBI3Yk59eKPEN0HUD0vCnA3+ZOe0cmObZOYK32n5mV
	 aM1p831bVncJqJXRD/TbbhoKs8hsGYZAuzdwZh03a5XcJEKn0gBe6HFGFgVOPeukAR
	 CRp7G/uUCvwkg==
Date: Sun, 20 Dec 2026 11:28:14 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: jgg@ziepe.ca, nikhil.agarwal@amd.com, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [for-next v1 1/1] RDMA/umem: Fix pinned_vm accounting when the
 IOVA page offset differs
Message-ID: <20261220092814.GA21659@unreal>
References: <20261216082453.1212095-1-abhijit.gangurde@amd.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216082453.1212095-1-abhijit.gangurde@amd.com>

On Wed, Dec 16, 2026 at 01:54:53PM +0530, Abhijit Gangurde wrote:
> __ib_umem_get_va() adds the number of pages it pins to mm->pinned_vm and
> ib_umem_release() subtracts it again. Both take the number from
> ib_umem_num_pages(), which is computed from umem->iova.
> 
> umem->iova starts out as the user address, but ib_umem_find_best_pgsz()
> replaces it with the IOVA the driver asks for, and does so before it can
> fail.

I recall that we decided to set the IOVA there.

> When that IOVA has a different offset into the page than the user
> address, the range spans a different number of pages, and the number
> subtracted at release is not the number that was added.
> 
> Drivers that need a user buffer to start on a page boundary ask for an
> IOVA of 0, for example mana_ib_create_queue() and bnxt_re_setup_sginfo().
> With 4K pages, a buffer of 0x1000 bytes at an address ending in 0x800
> pins two pages. ib_umem_find_best_pgsz() sets the IOVA to 0 and returns
> 0, the driver releases the umem, and one page is subtracted. Every such
> call leaves one page in pinned_vm until the mm is destroyed, so a process
> can reach RLIMIT_MEMLOCK with nothing pinned. The count can also change
> when the call succeeds, if the device page size is smaller than
> PAGE_SIZE, because only the offset into the device page has to match.
> 
> ib_umem_num_pages() is for callers that work on CPU pages, and the pages
> that are pinned are those of the user address range, whichever IOVA the
> driver picks later. Compute it from umem->address and umem->length
> again, as it was before ib_umem_num_dma_blocks() was split out of it.
> 
> ib_umem_dmabuf_get_with_dma_device() used ib_umem_num_pages() to reject
> a zero size. 

Interesting where AI got this idea. It is not supposed to be true.

> That only worked because umem->iova is still 0 there;
> counted from the offset, a zero size at an unaligned offset is one page.
> Check the size directly.

Size must be valid from the beginning.

> 
> The remaining callers have an IOVA with the same page offset as the
> address, for which the result does not change.
> 
> Fixes: a665aca89a41 ("RDMA/umem: Split ib_umem_num_pages() into ib_umem_num_dma_blocks()")

Please rewrite the commit message to clearly explain what is broken. Include
real-world examples showing what failed before this change and how it works
afterward.

Thanks

> Cc: stable@vger.kernel.org
> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
> ---
>  drivers/infiniband/core/umem_dmabuf.c | 5 +----
>  include/rdma/ib_umem.h                | 8 +++++++-
>  2 files changed, 8 insertions(+), 5 deletions(-)
