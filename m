Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071574;
	b=p1mzkm4TPrJ18DtYrSaA05QEPzAB71UuhBvxHbAUKZ7yWvJBHi0HFlL6fOYdprR/DnC5
	 gbzJ0tBaQxo6xfTcll3wEO/CF5CTG0NU5hMgRVD7Npxb4rHXTXMmiw4CqA02duB45IQJx
	 k3qAlVuJXJq5OxhGrUxcmaxbi1bdywuVHvyaesTS+LXckdr5bwPkYGO9XCMl3kzgnVLOf
	 f3Di0eQlPdClWr47zFtrsaj6uiE8i6eA6Bqh2l1Nxt8nudGXoNCdNwIRxg2IQJFsABH4Y
	 BH6Au+l4buadcPssWOdrbpsLDt2t5mYx0LIvZWwUtdM4Nnuw9PZfaD6lZcA4C5wCV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S0px47aDsx1N/gqm35LJ0Gm9jUm8JpfIssxSFXiRd78=;
	b=psdQlViX+hkw5h51CTds6zhbaYk7Gf8BTyP96W5PZyNNasaWJSefJvnoKKzTJbqtzj5f
	 TVSOYgULysMzDCgVkWYz8cuKHa+oyeYXemLsCyPshifIDvK0AVHXXsDeQoIx8WealwIF3
	 BQgcdaRQApLSr3tKK89DjPEnNCzQH56Wn+9FKm61IWB7I2SKLWjqacqVOC3hqqao/F1rt
	 gEospeVgTfWx9bIeLJ3qv66cJGdtKNxLk1Cn1MQFzZ5JFz58K7KVkxhA/ZZRH6Ra4q3qZ
	 6huEIqyl+wBREspFMUb4ayiYzlS2hYqOlCSIGrYEknoBM68QS/Gk2x2XuExfWe02S4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5G95s9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CD3606A32C;
	Sat, 12 Dec 2026 10:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5G95s9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E49B1F00936;
	Sat, 12 Dec 2026 10:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071574;
	bh=S0px47aDsx1N/gqm35LJ0Gm9jUm8JpfIssxSFXiRd78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J5G95s9PpVc5XUWzH8bPeghDzGiRq6FJnhmM2qqXEu7arn1yO1g+6hg2LfqeD8gDY
	 6Tu4HidoHDUBwCbC1NPhANeCOG6XTeN5F8aXTkuv1GDqM0xa1B9dugKTZyiVE6Z6Pe
	 qIQLsj70uTXI3eF7gF9gTknsjlRTG+OEh1ZyfIFZ8I8c5M2ePKpdH83dKYQU22JkGx
	 cpGoIou+8JxEaQ8f9NFRqM0ytoJWdF5+Qoh7ZIboH2q7c3k/+/FDo8CVraW4JYmDcA
	 b8V/KmzZHE4y9PN1HR6+nKvMItIAvvbKuYjCQ1VweFxL4StaTWJ7SUZbWQObors4X9
	 f0If289Nb338A==
Message-ID: <sashiko-outbox-265384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few
 strides ahead in the linear MPWQE path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261211103028.119482-1-antonio@mandelbit.com>
References: <20261211103028.119482-1-antonio@mandelbit.com>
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
Date: Sat, 12 Dec 2026 10:32:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: mlx5e_mpwrq_linear_prefetch() prefetches DMA
  buffers before sync
--

commit 1ebf9e49431d9000908ce10181553b563c4d1e20
Author: Antonio Quartulli <antonio@mandelbit.com>

net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path

This commit adds mlx5e_mpwrq_linear_prefetch() to prefetch the page,
packet headers, and estimated skb_shared_info cache line four strides
ahead in the linear MPWQE RX path.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_rx.c
> index 1586cb2404c01..f43ce25036d84 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> @@ -2094,6 +2094,36 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq=
 *rq, struct mlx5e_mpw_info *w
>  	return skb;
>  }
> =20
> +#define MLX5E_RX_PREFETCH_DIST	4
> +
> +/* A packet that fits the MTU takes one stride of a linear MPWQE, and the
> + * device fills the strides in order: prefetch the packet
> + * MLX5E_RX_PREFETCH_DIST strides ahead, and the line its skb_shared_info
> + * will use if it has the length of the current one, as in a bulk flow.
> + */
> +static void mlx5e_mpwrq_linear_prefetch(struct mlx5e_rq *rq,
> +					struct mlx5e_mpw_info *wi,
> +					u32 head_offset, u32 page_idx,
> +					u16 cqe_bcnt)
> +{
> +	struct mlx5e_frag_page *frag_page;
> +	void *va;
> +
> +	head_offset +=3D MLX5E_RX_PREFETCH_DIST << rq->mpwqe.log_stride_sz;
> +	page_idx +=3D head_offset >> rq->mpwqe.page_shift;
> +	if (page_idx >=3D rq->mpwqe.pages_per_wqe)
> +		return;
> +
> +	head_offset &=3D (1 << rq->mpwqe.page_shift) - 1;
> +	frag_page =3D &wi->alloc_units.frag_pages[page_idx];
> +	va =3D netmem_address(frag_page->netmem) + head_offset;
> +	prefetch(netmem_to_page(frag_page->netmem));
> +	net_prefetch(va + rq->buff.headroom);
> +	/* with XDP the packet may not become an skb */
> +	if (!rcu_access_pointer(rq->xdp_prog))
> +		prefetchw(va + SKB_DATA_ALIGN(rq->buff.headroom + cqe_bcnt));
> +}

[Severity: Medium]
Can prefetching va here corrupt RX packet data on non-DMA-coherent
platforms?

mlx5e_mpwrq_linear_prefetch() issues net_prefetch() and prefetchw() on a
stride four positions ahead while the buffer is still device-owned, before
DMA completes and before mlx5e_skb_from_cqe_mpwrq_linear() calls
dma_sync_single_range_for_cpu().

On non-coherent platforms where arch_sync_dma_for_cpu() skips L1
invalidation (such as MIPS when cpu_needs_post_dma_flush() is false,
ARMv5, or SH4), hardware prefetches pull stale lines before DMA completes
and sync never invalidates them, silently corrupting received packets.

Gating the va prefetches on !dma_dev_need_sync(rq->pdev), as
mlx5e_post_rx_wqes() already does, avoids both this corruption and wasted
pre-sync prefetches on other non-coherent or SWIOTLB systems, while
keeping the prefetch of netmem_to_page(frag_page->netmem).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211103028.1194=
82-1-antonio@mandelbit.com?part=3D1
