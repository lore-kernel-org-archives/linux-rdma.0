Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962001;
	b=4LqpOcd0mJXeCEqubEIQANH8MiNCRHMFeO+oT5R0H/CGVCsoLB0K3O04j/WmPdChHe8n
	 i/lArqI56sSLWoWB2FbcpEJJsTTXe3KiUu2YsfSDkJ1yAJKneU1aGC5ABCqunI56Ekrll
	 WDe/MIU6XyYBtThEiNjGIIVpMNDiKSLT/oeNpRsEjUqUxMPXf7VhEeIsQGmJsw/CO+JiZ
	 AmPTArZ7kheifACWD4sf90YTHU1iuvc3BTGthyxc4Xd8fLytS0lExaziyD47J5YfR5lw+
	 N+Zm2Fa9wKB9xcSC7n8MVFb6NNpt2G03PRIlrdx1B2TeCeyiofH+2BKYjbrVOi6EYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962001;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FOuuZ/MN4u5S9X9K48oJ0dLcdb59SOuZ8fUKaeNyYC0=;
	b=nDtdwxngpH64NQt5ZBmgmbUIT3Ohuw6QMcFO+TZJlOQrHqWsNjYjvjs6Yg4xm7IP1R92
	 bp33WGgd21GwFiWA548ejFikda530gIu1gu4eQ5WTORB0qefBSrmolq7EcTOs2vw+yqaH
	 YRLt5ErlWobWymTetUoBsksSRNuXevLgNyBQOW5G8sQJsqOHzGujkfdfjeEs014WZlvAA
	 bHDqMtzOaBNyzqYnCnrcgQb/abJDHDNbqJLTY7FYRgUg+Dw9+bdYkqti4Mb4Oe5zxd27W
	 uNm6RuX7Zge7QKGJhfxIKu6u/EzrefVCW2NkJJK2m287QK+Tc+NstqnPLlJ9d4/wEww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/oiL7TE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99528606A31C;
	Sun, 29 Nov 2026 14:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/oiL7TE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95851F00896;
	Sun, 29 Nov 2026 14:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795962001;
	bh=FOuuZ/MN4u5S9X9K48oJ0dLcdb59SOuZ8fUKaeNyYC0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q/oiL7TEoUMKcHaxlYxzgqa5Je6oZnvcRNWE+vikJ9jvB0AbanXkObj5g+tsPSaiN
	 uckNri2FvsClDoc5zFAbZgNKKVUzcsfROAENSX6VwPafAyV7FFnTimH344ygPtr+N4
	 Lkrpcxw+HBe407XeHx7PZmpMBN5aEvPaugP72fqxYNj/Ns4cYSLK2WhaIFIoov2/Oy
	 9eUMxQD4P5fTEUjBJ1FxNTNRQdYxcp7k50js3y3MG/A8bSDhhATBIRKi5QjfRyk3a9
	 BsUpb9PCJWhDj/mIahidOOleMMGM0iyi+wmd5gt53CMJbbTKdMBtqoullSQ3SNlhGZ
	 nBUBCunEkOY3A==
Date: Sun, 29 Nov 2026 16:19:57 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Edward Srouji <edwards@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, Yishai Hadas <yishaih@nvidia.com>
Subject: Re: [PATCH rdma-rc] RDMA/mlx5: Don't WARN on a user iova that can't
 be mapped
Message-ID: <20261129141957.GN774860@unreal>
References: <20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com>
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
In-Reply-To: <20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com>

On Sun, Nov 29, 2026 at 01:54:13PM +0200, Edward Srouji wrote:
> From: Yishai Hadas <yishaih@nvidia.com>
> 
> alloc_cacheable_mr() and can_use_umr_rereg_pas() warn when no page size
> fits the MR. The WARNs rely on ib_umem_find_best_pgsz() never returning
> 0 for drivers that support PAGE_SIZE, as its kdoc promises.
> 
> commit 09ea6837a043 ("RDMA/umem: Be careful about boundary
> conditions in ib_umem_find_best_pgsz()") broke that promise, the
> function now returns 0 when iova + length overflows. The iova is
> provided by the user on MR registration and rereg, so any user can
> trigger the WARN and panic a system running with panic_on_warn.
> 
> Drop the WARN in both places, and handle it as any other bad input.
> 
> Fixes: 09ea6837a043 ("RDMA/umem: Be careful about boundary conditions in ib_umem_find_best_pgsz()")
> Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
> Signed-off-by: Edward Srouji <edwards@nvidia.com>
> ---
>  drivers/infiniband/hw/mlx5/mr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

This does not apply. Please don't send multiple patch series in parallel unless
each series can be applied independently.

Thanks
