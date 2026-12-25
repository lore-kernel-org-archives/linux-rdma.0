Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157573;
	b=1cXewDn7BxG1gKrrIV16J+TEfBmr7+g2USGpjq0ptu66UaT2rxveYuJ8UmaQFJG7DDsz
	 5nV1psdc2SMJ2SjEwCso5akiBqFy6o1WqyeNhOTtAhTMpnW4nHlwo7/akjmGdAtnwYb99
	 p0JuhBWUoOhUEZs+eOFLbMAya9UHd4YPX1vRFimpMuAVd39nQMA3llVbsmz2YIar83C4W
	 YX2jc1ouwVmOsdP3UQ/Ks5JUEzihcWRIgEocwkm5fIhxQfjK6+hJLgY6cE0mEcaMYVP3y
	 wehFKiK8ZsJ6Ev6wPYhNeuqztC669f9oaK156mni24absmkd63dh5dBTlW2nBxIqViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157573;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YXyLmc68NRgLraUsTGPJBf1ru4t/GWD/+Zw5XMXBhs8=;
	b=SuJDQKYehvnQzSstkT5IP3V2m1cCAnH0oRTpLVWv2O/JWp9Uqgc4Mdo0GNnVI+j4Yy4G
	 8jqTdgiDsuRJXO1t6QL6XfhJVKC9Lb7FmFhrbhOgGx4eGtSHqcujXrO4TDdcpTUOQGbzR
	 9k55H1LtqX+9tKA1z2sxtttsphEkfG8MKvII3PjcgWyiaXcz1C6wq4qgo9SUvuuguQsKH
	 PHoalS6wwsa3nTew6YH6IbfEs1+pJSYrpF3dAebNoL/0wrbJK5WZm3MYJIByQW+sStZp9
	 5E755f/SCIwheP/QTR1DF8aEZZnWIDf7HWBzTPFoEYvKEfV6e0TPPytClACKnR46Mtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+1sYcO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BB6606A31A;
	Fri, 25 Dec 2026 00:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+1sYcO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A301F000D9;
	Fri, 25 Dec 2026 00:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157573;
	bh=YXyLmc68NRgLraUsTGPJBf1ru4t/GWD/+Zw5XMXBhs8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A+1sYcO6jCe6DC8ZHvYFLrNFj3OwtemrYqzhutQU7LZMG2iJMyHTj2bdLSUOcuEZG
	 xvgffjho7OEcfpCM9oJ/8kgzyGEP3eVWXvWXqe1hca+eUQK4CZBF+S/LvaHKPABi7p
	 lVdHHOyG1qhiBJ22LyuC8KMmDqFzIIDxm8xNykxjiwVU1liCQ9OntlWbFvywCn8UOY
	 QbvNvaAvdmyv055eClMq/oTbd/HY6wvptt3gmlLmUXdhOQbZROCvbblU0GtAOoJbs1
	 ZDbCdOMva7wyTjtITIm1EiLLlK5GfiLd8E43tuVOLdfM/KRgAJYPGjIH4N3TyD65NE
	 Z/W4oDG50fBWg==
Subject: Re: [PATCH net v2 1/2] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, cjubran@nvidia.com, willemb@google.com,
 jarod@redhat.com, jv@jvosburgh.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Fri, 25 Dec 2026 00:12:51 +0000
Message-ID: <179815757175.179043.4840716732877203402@kernel.org>
In-Reply-To: <20261223001236.2696968-2-acassen@corp.free.fr>
References: <20261223001236.2696968-2-acassen@corp.free.fr>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/mlx5e: incomplete TX offload check in
  mlx5e_ipsec_skb_is_offload()

--

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> @@ -82,6 +82,13 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_wqe_eth_seg *eseg)
>  	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
>  }
>  
> +/* An IPsec decrypted packet can reach xmit with the secpath of its RX SA */
> +static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
> +{
> +	return xfrm_offload(skb) &&
> +	       xfrm_input_state(skb)->xso.dir != XFRM_DEV_OFFLOAD_IN;
> +}
> +
>  void mlx5e_ipsec_tx_build_eseg(struct mlx5e_priv *priv, struct sk_buff *skb,
>  			       struct mlx5_wqe_eth_seg *eseg);
>  

[Severity: Medium]
Is this check complete? The commit message says the IPsec TX handlers
are skipped in the same way as validate_xmit_xfrm(), but that function
returns the skb untouched for two cases:

    if (xo->flags & XFRM_GRO || x->xso.dir == XFRM_DEV_OFFLOAD_IN)
        return skb;

mlx5e_ipsec_skb_is_offload() only covers the second one, so an skb with
XFRM_GRO set and an SA whose xso.dir is not XFRM_DEV_OFFLOAD_IN is still
treated as a TX crypto offload request.

It looks like such an skb can come out of esp6_gro_receive(). That
function adds the SA to the secpath and sets XFRM_GRO, and then does
"goto out" rather than "goto out_reset" when esp6_nexthdr_esp_offset()
returns 0. This can happen for UDP-encapsulated ESP behind an IPv6
extension header, since the header walk only looks for NEXTHDR_ESP. The
secpath and XFRM_GRO then stay on the skb. If it is forwarded or
redirected by TC to an mlx5e device, validate_xmit_xfrm() lets it
through and there are two outcomes here:

- For a software RX SA (xso.dir == 0, no offload_handle),
  mlx5e_ipsec_handle_tx_skb() drops the packet and bumps
  ipsec_tx_drop_not_ip, instead of sending it without IPsec offload.

- For an SA created without XFRMA_SA_DIR and offloaded for output, the
  lookup can match on input as well. mlx5e_ipsec_handle_tx_skb() then
  trims a trailer based on unauthenticated data and writes an IV into
  the packet, and mlx5e_ipsec_tx_build_eseg() requests IPsec offload in
  the WQE. With this patch alone, it can also still reach the NULL
  sa_entry->set_iv_op call if that SA uses packet offload.

The next patch in the series removes set_iv_op, but it leaves this
helper as it is, so the drop and the packet corruption remain.

Should the helper at least test XFRM_GRO as validate_xmit_xfrm() does?
Or would it be more robust to positively identify a TX crypto offload
request, for example with XFRM_XMIT set in xo->flags, xso.dir ==
XFRM_DEV_OFFLOAD_OUT and xso.type == XFRM_DEV_OFFLOAD_CRYPTO?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223001236.2696968-1-acassen%40corp.free.fr
