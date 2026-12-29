Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544454;
	b=LXIeakhBUoiPXCOaggTWio38vHlFNy/5EIi//Tya3b31BuJElRccg5gcqzBYukYSktt8
	 om4/dCAYN6u8xtHcvyrRZkprd5IZbnlHCQVXyWBU9yq9lcZTPJ5OK3l45lXTYZ5xMv0Cr
	 5eckUDCLgT/OLwwRq+8oEM27Ta/x2bjenGI/L/s/tjVsIk65Cpd0yEgrb5q0TLMDAa/a/
	 AGik6zE6fz3SHrFhS6eAG4wBJVD/XkowuYIpBH+XDq455ReAlwbs1MC+SGpBnCU7uh3cf
	 JxrV+UTcabvCIx+Z50UtwcNo/jrDTeGESILejyiTaZI9Ofi1x7F50WeD7zOHNTtyaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EKzYCmJddHRPqjfn9l0/lzOrLW3JHISbzFfDWM5Fct0=;
	b=ocLZCLl0lq1intZe+1+StxslL70DirM9L/6w7yXanlL5BQ4e6iwASub/Nr3elhvwWaI9
	 LMkt5emrVA6ZbEZjSnbbVmNg8WYB6AtK3/3sy2n6JLoe/zXk+GNT43PymwXfS/ZEndC8q
	 rQX7Q2UVzayKkqIf2RJ3kMiRcLosA8Jpa1k4QwXn3FNmiuC2HnJq2sg3on0CLuRNn3vbZ
	 SRs9PrYZ+mlt5vwlNVSLoesuJtveyaCmhx1yAI6hdoHzmX9RVwDrTZ9LMFSHlg9X8PUQJ
	 LWd4M6FdhaB+zJIfm0YoqoRrT1oCzdkobSepJ5jsB2jFAATIqAbk2Wjectd9YpPT7BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWg9WwaN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8249606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWg9WwaN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03EC11F000DA;
	Tue, 29 Dec 2026 11:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544453;
	bh=EKzYCmJddHRPqjfn9l0/lzOrLW3JHISbzFfDWM5Fct0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PWg9WwaNozUgUg1B+ZFNWJiRuZD6HeU6Df19A239Y3YPSo7UyxGgek4Tu4yFKEN9A
	 efnQyvr8Xf6wxVwJOE0l4bNFTy+SqcS53+M2e0E51bYGVxiJiq2Gf+mc9Z0sq7qMAl
	 bTVYIqtrxOKL1ICpBjR1KznrXwmh1A7bCGAwIBbotEpPikob9bXfqPjE2MfeRbfn/d
	 BmnE7s2JyMF2BNTcZBgX1KjWnZEnQn8G8j+nM84PmUX+YvJYqNwkgRqSNZvozgectQ
	 4K39OyjxKUHm1DAAVeg3R2SIXaS+ZGhaAvfN5aA4QMfz/OZdDVCf7P/G63bacuBp6S
	 XTxjOydV8A+0g==
Message-ID: <sashiko-outbox-291431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V2 2/2] net/mlx5e: kTLS, Resync TX fully after its
 WQEs were lost
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228113918.1124862-3-tariqt@nvidia.com>
References: <20261228113918.1124862-1-tariqt@nvidia.com>
 <20261228113918.1124862-3-tariqt@nvidia.com>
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
Date: Tue, 29 Dec 2026 11:40:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net/mlx5e: SQ stop_room overrun from double kTLS param posting
- [Medium] net/mlx5e: MPWQE skb_fifo paths miss
  mlx5e_ktls_tx_try_handle_lost()
- [Medium] net/mlx5e: unnecessary full kTLS resync on tx_sync_info_get()
  failure
- [Low] net/mlx5e: flags field grows mlx5e_ktls_offload_context_tx to
  kmalloc-192
--

commit e7e6d08e7f8fd5c89eaa0177f77d99dd6133fe82
Author: Tariq Toukan <tariqt@nvidia.com>

net/mlx5e: kTLS, Resync TX fully after its WQEs were lost

This commit marks a kTLS TX connection for a full resync when its skb is
dropped, completes with an error CQE, or is freed with the SQ, so the next
skb reposts static and progress parameters even when rec_seq matches.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b=
/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> index 9b97b06ebe37a..2f61a7a3097d0 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> @@ -87,11 +87,17 @@ static int mlx5e_ktls_destroy_tis_cb(struct mlx5_core=
_dev *mdev, u32 tisn,
>  				out, outlen, callback, context);
>  }
> =20
> +/* Bits of mlx5e_ktls_offload_context_tx flags */
> +enum {
> +	MLX5E_KTLS_TX_RESYNC, /* WQEs lost, see mlx5e_ktls_tx_handle_lost() */
> +};
> +
>  struct mlx5e_ktls_offload_context_tx {
>  	/* fast path */
>  	u32 expected_seq;
>  	u32 tisn;
>  	bool ctx_post_pending;
> +	unsigned long flags; /* MLX5E_KTLS_TX_* */
>  	/* control / resync */
>  	struct list_head list_node; /* member of the pool */
>  	union mlx5e_crypto_info crypto_info;

[Severity: Low]
Does adding unsigned long flags after bool ctx_post_pending grow struct
mlx5e_ktls_offload_context_tx past 128 bytes on 64-bit architectures?

The 7-byte alignment hole pushes u8 create_err : 1 to offset 128, growing
the struct from 128 to 136 bytes and moving mlx5e_tls_priv_tx_init()
allocations from kmalloc-128 to kmalloc-192 across the 4096-entry pool and
all active connections.  Folding ctx_post_pending into flags or moving
create_err into the hole after ctx_post_pending keeps it in kmalloc-128.

[ ... ]

> @@ -872,24 +897,35 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *ne=
tdev, struct mlx5e_txqsq *sq,
>  		mlx5e_ktls_tx_post_param_wqes(sq, priv_tx, false, false);
> =20
>  	seq =3D ntohl(tcp_hdr(skb)->seq);
> -	if (unlikely(priv_tx->expected_seq !=3D seq)) {
> +	ooo =3D priv_tx->expected_seq !=3D seq;
> +	/* A loss reported during the resync marks it again. */
> +	resync =3D test_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags) &&
> +		 test_and_clear_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
> +	if (unlikely(ooo || resync)) {
>  		enum mlx5e_ktls_sync_retval ret =3D
> -			mlx5e_ktls_tx_handle_ooo(priv_tx, sq, datalen, seq);
> +			mlx5e_ktls_tx_resync(priv_tx, sq, datalen, seq,
> +					     resync);

[Severity: High]
Can this overrun sq->stop_room by posting two sets of TLS parameter WQEs
in a single transmit?

After mlx5e_ktls_add_tx(), a zero-payload TCP skb returns early without
clearing ctx_post_pending, yet still matches
tls_is_skb_tx_device_offloaded().  If that skb is lost,
mlx5e_ktls_tx_handle_lost() sets MLX5E_KTLS_TX_RESYNC while pending.

On the first TLS data skb, mlx5e_ktls_tx_post_param_wqes() runs for
ctx_post_pending and mlx5e_ktls_tx_resync() immediately posts a second
full set because force_static is true.  mlx5e_ktls_get_stop_room() only
reserves room for one set plus DUMP WQEs.

On a nearly full SQ with a mid-record fragmented first packet, posting
both sets can exceed sq->stop_room, letting sq->pc overtake sq->cc and
overwrite in-flight WQEs and wqe_info entries.  Coordinating
ctx_post_pending with the ooo || resync path avoids double posting.

[ ... ]

>  		case MLX5E_KTLS_SYNC_FAIL:
>  			stats->tls_drop_no_sync_data++;
> -			goto err_out;
> +			goto err_lost;
>  		}
>  	}
> =20
> @@ -903,6 +939,9 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netd=
ev, struct mlx5e_txqsq *sq,
>  out:
>  	return true;
> =20
> +err_lost:
> +	/* Resync params may have moved the TIS state to the dropped skb. */
> +	set_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
>  err_out:
>  	/* Parameter and DUMP WQEs may have been posted for the skb. */
>  	mlx5e_ktls_tx_hold_skb(sq, skb);

[Severity: Medium]
Should MLX5E_KTLS_SYNC_FAIL jump to err_lost when tx_sync_info_get() fails
before any parameter WQEs are posted?

A late retransmission for an already-acked TLS record fails in
tx_sync_info_get() before tx_post_resync_params() runs, leaving the TIS
state untouched.  Setting MLX5E_KTLS_TX_RESYNC anyway forces the next
in-order segment into a full static-params and DUMP resync.

Only setting MLX5E_KTLS_TX_RESYNC when tx_post_resync_dump() fails (or
preserving it when resync was already set, as in
MLX5E_KTLS_SYNC_SKIP_NO_DATA) avoids unnecessary resyncs on stale
retransmissions.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tx.c
> index 502fde064dbc9..f9ed253183f46 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c

[ ... ]

> @@ -826,6 +828,10 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq=
, int napi_budget)
>  			sqcc +=3D wi->num_wqebbs;
> =20
>  			if (likely(wi->skb)) {
> +				if (unlikely(err_cqe))
> +					mlx5e_ktls_tx_try_handle_lost(sq,
> +								      wi->skb);
> +
>  				if (unlikely(!wi->num_bytes)) {
>  					/* Held by mlx5e_ktls_tx_hold_skb() */
>  					dev_kfree_skb_any(wi->skb);

[ ... ]

> @@ -935,6 +941,8 @@ void mlx5e_free_txqsq_descs(struct mlx5e_txqsq *sq)
>  		sqcc +=3D wi->num_wqebbs;
> =20
>  		if (likely(wi->skb)) {
> +			/* Destroyed with the SQ, not executed. */
> +			mlx5e_ktls_tx_try_handle_lost(sq, wi->skb);
>  			mlx5e_tx_wi_dma_unmap(sq, wi, &dma_fifo_cc);
>  			dev_kfree_skb_any(wi->skb);

[Severity: Medium]
What about kTLS skbs completed via the MPWQE wi->num_fifo_pkts path in
mlx5e_poll_tx_cqes() and mlx5e_free_txqsq_descs()?

If the first payload skb on a newly offloaded kTLS socket is a pre-TLS
retransmission, mlx5e_ktls_handle_tx_skb() clears ctx_post_pending and
posts the initial parameter WQEs before tx_sync_info_get() returns
MLX5E_KTLS_SYNC_SKIP_NO_DATA, leaving state->tls_tisn zero.

That skb can then enter mlx5e_sq_xmit_mpwqe() with wi->skb NULL and
wi->num_fifo_pkts non-zero.  If an error CQE or SQ teardown discards those
unexecuted WQEs, MLX5E_KTLS_TX_RESYNC is never set, so the first in-order
TLS data skb encrypts with an unconfigured or recycled TIS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228113918.1124=
862-1-tariqt@nvidia.com?part=3D2
