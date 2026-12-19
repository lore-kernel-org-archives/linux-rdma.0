Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687740;
	b=EdexVi9dwrCaIwXKka9hZtgRrbt2cgEYus/DX8IE+H0EbJNeSlQdjj2tBY4KP7MdKsEc
	 KJXqXpR58z9TSwHlSvneltcXdR0k14Y4+zxXtnuuMMo7sEzBNi7Etp2LjQUelUdiPGim4
	 vSIn35ZwRX9K/dkJHuds2TpBkjUrFPYlqRpfIS+5dApXtCP0trHp3MECKpYRPDP+SX/t8
	 DLXCIR+qum1JnSs/rEL3FBiruaI8LfBd0d3QUrEYA+MefLhV4+qOrXvVT2xAQuJF59oDD
	 rQaPE5QnPxw6LEt4iGk+pYEx6UpCD5X1RMHEKoDDJltStDEvg0TMAT0iXIky1Aar6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6oJWPYjbi3MRTfxezK916lwsrNNYBscLjoHxOWO8Ih8=;
	b=VjpVVkURMAYrE2ZRXQuCMrvdGnw4dDgoa1xbD/wvoAVHHxzvBGR7GfW6DRni3AAhnyqz
	 wLQQRRQGaSD8xcZKBHBqqIAPk+DkarPODD6jq8bJXHZfwB0/MUZaZ0CXa0/9IWZTcjzMg
	 i5SMJN6RJ+TCYmM0yK2sxttPrs+KWS7sBwO3Mhjxw31K679PQd94purB4ZimXFuFoZr7J
	 y12Ba1t+r+Pb1px9vNCwFYQB4Fu+RFm3qO/+5PUltWj1kjZjPZmxDeMMDDmwxwLEJm6Rs
	 MftBMv8+a4x8vrqvI1zptO9vCRu3CWYQxD+eblf9lAL7XVEovlclvpuWlre+UJQx9cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SATJYj5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DB9606A69B;
	Sat, 19 Dec 2026 13:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SATJYj5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4831F000DB;
	Sat, 19 Dec 2026 13:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687740;
	bh=6oJWPYjbi3MRTfxezK916lwsrNNYBscLjoHxOWO8Ih8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SATJYj5rgzxsg+LJ77Z4SbFZfB/N1kc6wsOk1QrtuaQB8cCzoOyraUnx2WISjHokF
	 tuecQGF89qBibjfFsXAVC2ai8OJkGPbeJJHsQclJqTsf+nCIhgYFaPIMqZNxHnZvwB
	 SfqgjxnCUAszE111RwyRJ5KNh1d+LPFXwa7cuxC5VAbHSHtN9MMqkdhLXOgHkBMi0c
	 a/jgU5w+w2PSWONmKWbJ9820gglBeb4wD+yWCqRL4MqeQcsvyjLj7Azmt+D3WKfRxb
	 AURul5ab0bXoTIbabGcpyFG16h5PHWU7vKU3RnhmRiwUwYi627Z8AGd8gNEXn3tIpA
	 hL+f9TDoVrIMA==
Message-ID: <sashiko-outbox-279499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 13/15] net/mlx5e: Release AF_XDP provider
 pages earlier
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-14-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
 <20261218133846.1145413-14-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 13:42:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: mlx5e_release_provider_page() overflows page_pool
  cache on drops
--

commit 18c68e5319343c3aa8b56d05495a42243ae82653
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

net/mlx5e: Release AF_XDP provider pages earlier

This patch releases AF_XDP memory provider pages on the linear striding
RQ path as soon as XDP consumes the buffer in a page's last stride,
marking the page to be skipped when the WQE is later freed.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_rx.c
> index b561375468137..78c495c911846 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> @@ -2166,6 +2166,26 @@ static void mlx5e_mpwrq_linear_prefetch(struct mlx=
5e_rq *rq,
>  		prefetchw(va + SKB_DATA_ALIGN(headroom + cqe_bcnt));
>  }
> =20
> +/* Look up the WQE again from the CQE, so the XDP path keeps nothing
> + * extra live across the program run.
> + */
> +static void mlx5e_release_provider_page(struct mlx5e_rq *rq,
> +					struct mlx5e_frag_page *frag_page,
> +					u32 head_offset)
> +{
> +	u16 wqe_id =3D be16_to_cpu(rq->mxbuf.cqe->wqe_id);
> +	struct mlx5e_mpw_info *wi;
> +
> +	if (head_offset + BIT(rq->mpwqe.log_stride_sz) <
> +	    BIT(rq->mpwqe.page_shift))
> +		return;
> +
> +	wi =3D mlx5e_get_mpw_info(rq, wqe_id);
> +	mlx5e_page_release_fragmented(rq->page_pool, frag_page);
> +	__set_bit(frag_page - wi->alloc_units.frag_pages,
> +		  wi->skip_release_bitmap);
> +}
> +
>  static struct sk_buff *
>  mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_in=
fo *wi,
>  				struct mlx5_cqe64 *cqe, u16 cqe_bcnt, u32 head_offset,
> @@ -2213,6 +2233,15 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *r=
q, struct mlx5e_mpw_info *wi,
>  		if (mlx5e_xdp_handle(rq, prog, mxbuf)) {
>  			if (__test_and_clear_bit(MLX5E_RQ_FLAG_XDP_XMIT, rq->flags))
>  				frag_page->frags++;
> +			/* The device is done with a provider page after its
> +			 * last stride. Letting go of it now, before the socket
> +			 * drops its references, gives the chunk back on the
> +			 * packet's descriptor rather than an empty one.
> +			 */
> +			if (static_branch_unlikely(&xsk_mp_key) &&
> +			    netmem_is_net_iov(frag_page->netmem))
> +				mlx5e_release_provider_page(rq, frag_page,
> +							    head_offset);
>  			return NULL; /* page/packet was consumed by XDP */
>  		}
> =20

[Severity: Medium]
Can releasing provider pages when frag_page->frags is zero overflow
rq->page_pool->alloc.cache on drop-heavy traffic?

When every stride on a page is dropped by XDP, frag_page->frags stays
zero and the socket holds no references, so early release saves no empty
descriptor.  Instead, mlx5e_page_release_fragmented() immediately pushes
the page into alloc.cache during mlx5e_poll_rx_cq().

Normally mlx5e_post_rx_mpwqes() frees and allocates one WQE at a time,
keeping alloc.count within half of PP_ALLOC_CACHE_SIZE.  Because it only
runs after the poll budget once missing reaches min_wqe_bulk (two WQEs,
equal to PP_ALLOC_CACHE_SIZE), continuing into a third WQE fills the cache.

Overflowing PP_ALLOC_CACHE_SIZE sends dropped pages to
page_pool_recycle_in_ring(), taking pool->ring.producer_lock per page on
the RX NAPI hot path and refilling from pool->ring later.

Returning early in mlx5e_release_provider_page() when !frag_page->frags
would keep purely dropped pages on the lockless deferred-free path while
preserving early release for redirected pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org?part=3D13
