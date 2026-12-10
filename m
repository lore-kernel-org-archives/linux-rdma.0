Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935030;
	b=TmQ6vVzfn5gti2cCX7csLG+eUrbznFrtiU1od7g0y+63rBTFijz/O9VmCf6gsvJ9enda
	 AOXPE4vlG8D5pvgzFq0caIstCwCxWBXYXC8Vnble7mAF0aPTJkUfz6THxv/VHvRvCeLmR
	 Jn/rziiuaqGSTNrbKowe8+dXY/PM49L5dqUSuxYpyD6WKfpypR5t1vEMj1rPghxFwAFhL
	 zbDweTDO+ON0Eum7T9EIluqTMZmc+cZtsgkfb6ryso+ZOZQ8LNrFR4vl12Sg9Rk6U0hcb
	 C2ZjXvH7Yb2Vq+U8yh6Fs19zSdJcC78ZIDEK+HYSvWX3TvKDEKbxNc5u6z9zbJvdHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935030;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vIoo1gvfJn3zW2S/y6s4uFqFGqlFURRM7KU+6aNw3ZM=;
	b=NPwh/tPfs8BE0ZxEPENZ1D/9t/cYzbojpMz6SBoTOsXFy44IPwlE04CG8s5lYAZjqdi/
	 U5/397xbWHC4li2/KdReA3xXusbpFZLS1OXSt4Z5PZAwUBF6WmINpUch3xHhobK9kg6hA
	 7EyAiPUD6/jIxEw1VVHLvFo+gGIFwwBfhbMKRx+PVGbHpcHLMJ+WNDIJG6miSn7Cta/aA
	 XlxMuEtrnwaoHwsJQ7qbS3RRCpizWuIZbmT2jmYNKMa7XIbNqGoEJeSmInOU7XttFpBIB
	 r3atfnD71Si2NKX+n3zfiwANxNT13Xh7IJBZu0U+Xuh3iGhnYeZrkn2w894S3M8y+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l2/qmGIU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF30606A33C;
	Thu, 10 Dec 2026 20:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2/qmGIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA751F0092B;
	Thu, 10 Dec 2026 20:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935030;
	bh=vIoo1gvfJn3zW2S/y6s4uFqFGqlFURRM7KU+6aNw3ZM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l2/qmGIUt1owaKE7+AacCmb/S09J3bAEdjF0BKlU8dBRPM8+re5c6Ut3hDmajbYgU
	 m9RnPcDqPvGoj3feAjr+pKiGBf2h/f7P37oQu95I/eST/1WCfON0odjTlHCF11OUxg
	 7/+BZIBEuUPFlpYSclwQBrpPFKZltmCOq9yuVJKr17AC4VmZVdUCLj6mg/H0MVpOXD
	 c3Je9Lhx0Wt+3ihE5GzyHYoOr4sY8VVS9vN1WIkWQdyzl6sfFN0lxjE8Y35g2UBRQy
	 rT2Q6uQPPm3LyW7T/A5u2Al2yu7S9+QRT0uBIue/DFfi+d5QW5ha7G1qR6JPisUcBA
	 Xl4k9EaJJNdjw==
Subject: Re: [PATCH net-next V5 2/7] net/mlx5e: psp: Handle HW-decapsulated RX
 PSP packets
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com, witu@nvidia.com
Date: Thu, 10 Dec 2026 20:37:08 +0000
Message-ID: <179693502833.3148.10168524686462070675@kernel.org>
In-Reply-To: <20261207203614.1309090-3-tariqt@nvidia.com>
References: <20261207203614.1309090-3-tariqt@nvidia.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch adds a consumer for a new CQE contract in
  mlx5e_psp_offload_handle_rx_skb() (psp_rxtx.c), helpers in psp_rxtx.h,…

Pre-existing issues:
- [Medium] In mlx5e_handle_csum() (en_rx.c), a non-decapsulated PSP
  packet (proto == MLX5E_ACCEL_FLOW_TAG_PROTO_PSP) is counted twice.

--

net/mlx5e: psp: Handle HW-decapsulated RX PSP packets

This commit adds a new flow tag proto value for PSP packets that the
hardware has decapsulated, along with helpers that read the PSP version
from the flow tag and the SPI from cqe->ft_metadata.
mlx5e_psp_offload_handle_rx_skb() builds the PSP skb extension from the
CQE for decapsulated packets, and falls back to psp_dev_rcv() for all
other packets. mlx5e_handle_csum() now lets decapsulated PSP packets use
CHECKSUM_COMPLETE.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
> index 348fd7a962615..58143f1c48620 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
> @@ -118,12 +118,28 @@ bool mlx5e_psp_offload_handle_rx_skb(struct net_device *netdev, struct sk_buff *
>  {
>  	struct mlx5e_priv *priv = netdev_priv(netdev);
>  	u16 dev_id = priv->psp->psd->id;
> -	bool strip_icv = true;
> -	u8 generation = 0;
> +	struct psp_skb_ext *pse;
> +
> +	if (likely(mlx5e_psp_is_decap(cqe))) {

[Severity: Low]
Can mlx5e_psp_is_decap() return true at this point in the series?

At this commit the only PSP flow tag producer is
accel_psp_fs_rx_decrypt_ft_create() in psp.c, and it only emits the old
proto value:

    spec->flow_context.flow_tag = FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK, MLX5E_ACCEL_FLOW_TAG_PROTO_PSP);

Nothing sets MLX5E_ACCEL_FLOW_TAG_PROTO_PSP_DECAP or the version bits yet,
and nothing copies the SPI into reg_b/ft_metadata. Until then this branch
is never taken, so the likely() hint is backwards. The relaxed check in
mlx5e_handle_csum() also has no effect yet.

It looks like the later commit "net/mlx5e: psp: Decapsulate RX PSP
packets in HW" fills this gap. It adds the decap rules that set
PROTO_PSP_DECAP with the version, attaches the
MLX5_REFORMAT_TYPE_REMOVE_PSP_TRANSPORT reformat, and copies the SPI into
METADATA_REG_B. So the new code stays unused until then rather than doing
anything wrong.

Would it help to say in the commit message that the producer side comes
in a later patch?

> +		/* UDP + PSP headers and PSP trailer were removed by HW.
> +		 * Construct the PSP extension from CQE metadata.
> +		 */
> +		pse = skb_ext_add(skb, SKB_EXT_PSP);
> +		if (unlikely(!pse))
> +			goto drop;
> +
> +		pse->spi = mlx5e_psp_get_spi(cqe);
> +		pse->version = mlx5e_psp_get_version(cqe);
> +		pse->dev_id = dev_id;
> +		pse->generation = 0;
> +		goto success;
> +	}

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> index 1586cb2404c01..6362a4e352232 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> @@ -1405,10 +1405,10 @@ static inline void mlx5e_handle_csum(struct net_device *netdev,
>  		skb->ip_summed = CHECKSUM_COMPLETE;
>  		skb->csum = csum_unfold((__force __sum16)cqe->check_sum);
>  
> -		if (unlikely(mlx5e_psp_is_rx_flow(cqe))) {
> -			/* TBD: PSP csum complete corrections for now chose csum_unnecessary path */
> +		/* PSP headers stripped in SW so CQE csum no longer applies. */
> +		if (unlikely(mlx5e_psp_is_rx_flow(cqe) &&
> +			     !mlx5e_psp_is_decap(cqe)))
>  			goto csum_unnecessary;

[Severity: Medium]
This issue is pre-existing and was not introduced by this patch, but are
non-decapsulated PSP packets counted twice in the per-RQ checksum stats?

Just above this hunk, mlx5e_handle_csum() does:

    stats->csum_complete++;
    skb->ip_summed = CHECKSUM_COMPLETE;

Then, for a packet tagged MLX5E_ACCEL_FLOW_TAG_PROTO_PSP, the goto lands
in csum_unnecessary. That path increments csum_unnecessary or
csum_unnecessary_inner, or falls through to csum_none. The packet ends up
as CHECKSUM_UNNECESSARY or CHECKSUM_NONE but also stays counted in
csum_complete.

The baseline code had the same ordering. This patch narrows the condition,
so decapsulated packets are no longer affected. Non-decapsulated PSP
packets are still counted twice.

Should the csum_complete increment move below this check, or be undone
before the goto?

>  
>  		if (test_bit(MLX5E_RQ_STATE_CSUM_FULL, &rq->state))
>  			return; /* CQE csum covers all received bytes */

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203614.1309090-1-tariqt%40nvidia.com
