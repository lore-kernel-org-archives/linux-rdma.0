Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783739;
	b=Fn/6L/ZfBIq3sTptRG48R9GUPWUYMrJXDzP4mTVKglLrgzKjyq1Kt78vol4a8WtIse45
	 mpAc9o2v6Pl/xy6+knm4yXlYAckoocsU7VNb9xifBboYCUYolCLzBbm5P6XBC+zz+pimG
	 fO9g18CYo5aRPRoh5HIn5d6NZKGHpAhFG8jErtYP2tbnY2BLimMrGz1UWMP8jR9/FnA+o
	 7aIumx+wJ6rDoUDkxOQ4kqZDCIWcz8GPujBlp1oHXIpQS6viFFuGDWABkcJsw/UOygn1N
	 ZSo+KTxvVFnLKURYAnUXfqbs+I4uLD9a53IJge3pGT6vjP20OZVa94wCqH+9qXaziig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MicsdfK229mQssmmskGbyyDyjur4o/MCkiq6BbB0lTI=;
	b=NTdKDfASnQwTVd5AnFyPacQH6zxgJCbiaYM7bzrwiTbwe1KvZRxlPEm08QK4d4T/6reu
	 +hISUfq1VXf2ENmHfXhr8C5Zzi4T+MuH106R2k9Ve+L704igc0mSwjPaOQrEnFiz6AObE
	 LZCPCSQnvWGIJNjGBdaoo9Qh9jALJWiRaWkfgaqKoBYudZj/RufXKU+no48sp2L1/FGPZ
	 tXgSF9kGtwRAHeWWaBgvkfQrIgOiAk0Dv4zThENRm/jK5XNWlYKXqor5ZUGbrDg7C4Ff7
	 SodsKu5cLCj8UH19dufr1pUHTCyYsjw3COSd2NaP4/sFdXM8YLgjL5eoJR/rQi5WqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eox7ncpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC1E606A31F
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 06:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eox7ncpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C641F000CA;
	Fri,  1 Jan 2027 06:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798783738;
	bh=MicsdfK229mQssmmskGbyyDyjur4o/MCkiq6BbB0lTI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eox7ncpVYu31vfcsX1hcv5sVMVnANNC4YMxgTWbSYVW7DjW3+y+Qq9xc5dMV8lJhX
	 tMfBmOCyiJbY/gYx1e1FPKhSqeP7do1gO3dC0RzoPrWHdZgWZof4CJps54UfcCoR9+
	 35BsAsISDlTPWVbDwXkIr4lkyjr+svm3zPuBvwUQqWp9mX8lKnY2og90Mt00WVR69y
	 R4VPUxR3gzBRqPQAOX5zZQNRGkH8tXHVmg3sVeku4EbhiO2sMabKBgJIiAUVm6p1q0
	 bKZIOq+BMGpGiPU/LxaEDwUAOjYZWNfv6KRJZc1BTQrsa4AB/6vqLy78tVOZREz37u
	 MAuW5cGbNFEIg==
Message-ID: <sashiko-outbox-294525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261231060846.629806-1-acassen@corp.free.fr>
References: <20261231060846.629806-1-acassen@corp.free.fr>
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
Date: Fri, 01 Jan 2027 06:08:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/mlx5e: XFRM_GRO check bypasses RX crypto offload drop on
  GRO abort
- [Low] net/mlx5e: missing drop accounting on non-IPsec queue or
  representor drop
--

commit 490ae5ed4140e2ecacb374f9d98d218c44a24b7f
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet

This commit stops mlx5e from invoking TX IPsec offload on decrypted RX
packets by skipping packets with XFRM_GRO or RX packet offload, dropping
RX crypto offload packets and packets on queues without IPsec support,
and building the IPsec eseg only after mlx5e_ipsec_handle_tx_skb()
accepts the packet.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.=
c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> index 6056106edcc64..1ee9b7dc1dd2a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> @@ -259,7 +259,7 @@ void mlx5e_ipsec_tx_build_eseg(struct mlx5e_priv *pri=
v, struct sk_buff *skb,
>  }
> =20
>  bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
> -			       struct sk_buff *skb,
> +			       struct mlx5e_txqsq *sq, struct sk_buff *skb,
>  			       struct mlx5e_accel_tx_ipsec_state *ipsec_st)
>  {
>  	struct mlx5e_priv *priv =3D netdev_priv(netdev);
> @@ -268,6 +268,11 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *ne=
tdev,
>  	struct xfrm_state *x;
>  	struct sec_path *sp;
> =20
> +	/* Not every queue and representor supports IPsec */
> +	if (unlikely(!test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) ||
> +		     !priv->ipsec))
> +		goto drop;

[Severity: Low]
Should this branch increment sq->stats->dropped before jumping to drop?

When mlx5e_accel_tx_begin() returns false, mlx5e_xmit() returns
NETDEV_TX_OK without updating drop counters.  A packet dropped on a PTP
queue or a representor without priv->ipsec is therefore invisible in
tx_dropped and tx_queue_dropped.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.=
h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> index 57aabd5e61ece..ebeebe881bbaa 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h

[ ... ]

> @@ -82,6 +82,15 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_w=
qe_eth_seg *eseg)
>  	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPS=
EC);
>  }
> =20
> +/* RX packet offload leaves a plain packet with the secpath of its SA */
> +static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
> +{
> +	struct xfrm_offload *xo =3D xfrm_offload(skb);
> +
> +	return xo && !(xo->flags & XFRM_GRO) &&
> +	       xfrm_input_state(skb)->xso.type !=3D XFRM_DEV_OFFLOAD_PACKET;
> +}

[Severity: High]
Can checking !(xo->flags & XFRM_GRO) let an un-decapsulated RX crypto
offload packet bypass mlx5e_ipsec_handle_tx_skb() and leave on the wire
with a cleartext payload?

In esp6_gro_receive(), XFRM_GRO is set before validating the ESP header
offset:

net/ipv6/esp6_offload.c:esp6_gro_receive() {
	...
	xo->flags |=3D XFRM_GRO;

	nhoff =3D esp6_nexthdr_esp_offset(ipv6_hdr(skb), offset);
	if (!nhoff)
		goto out;
	...
}

For a VLAN-tagged IPv6 ESP packet with rx-vlan-offload disabled,
vlan_gro_receive() pulls the VLAN header without advancing
skb->network_header, so esp6_nexthdr_esp_offset() returns 0 and the
packet is flushed with CRYPTO_DONE | XFRM_GRO still set.

Packets that completed XFRM_GRO decapsulation already have sp->olen
cleared by xfrm_input() (making xfrm_offload(skb) NULL).  If TC ingress
mirred redirects the flushed skb to an mlx5e TX port, this bypasses the
XFRM_DEV_OFFLOAD_IN drop check and transmits the payload in cleartext.

Not exempting packets with CRYPTO_DONE set would still route them to
mlx5e_ipsec_handle_tx_skb() to be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231060846.6298=
06-1-acassen@corp.free.fr?part=3D1
