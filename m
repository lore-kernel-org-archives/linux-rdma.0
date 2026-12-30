Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641414;
	b=CE9nb3p723YmrLaDHb+Jxi9TzMG3TuA5ZPJPaP67PYQ2JrHrMblE2Ilm0RLDGkZQFAz/
	 UEd09Hqc+vE2fo5Q7eKv0idbGO6nFd5MOXt481VzsYkAcyQgexTk2hcf7MHEgr0vmAFxY
	 iWjY6hhAPLuDA9dguXrC/a4ASZPXpLwzDTiabaQ+qa4yO9Ss0uMIMohM1btMORjNaOPXg
	 NoQb8w4ClMyGrltrhJ6uP7YNS7FrDbwV7O2cAacZOWUG10oHuZS07y0AnxneIkZ9RlUuJ
	 aP0XOuo+3WD9CF1AwomMsqamljs515Egv7G9k+Kt9snHtrCx/NlLxOr3BkepiKmwmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641414;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PjggUVW2zZz6vLTLnqI5AtylBmAKAV7YBNibnyuwOYs=;
	b=HE8MkxL8wj6Fck9dTiT1Ha1r76YlQ4I9nN9/+uY2wz1UKs7ZmvoEEppJKFexVYdQ40Vj
	 rfDhrMKjzxxds45a8YodteIGTo2Jv8otEG+bDrYCsixWikJHztM3aKixhwYUtIZSHoOhp
	 tW/oES4w3nX2UWOLwMcR6fITLY6JGL0TJ1qRCmLNdzGc1551XhusC7a//WmM1JCRnPL4K
	 BOY1qN7PmHH3vAe0CZLSTSW3PjAEx5uq+P7t1WpOE0F2gF4Sdu2gE4xZcd8nsuDVL9aGQ
	 aCTRqHovN0BAnFTD4bsCvxxx9xXMcQApC6LOAuGol2O93r7EToCMK+4rDpjytbK9HPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYWlfzLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A34606A31F;
	Wed, 30 Dec 2026 14:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYWlfzLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C091F000D9;
	Wed, 30 Dec 2026 14:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641413;
	bh=PjggUVW2zZz6vLTLnqI5AtylBmAKAV7YBNibnyuwOYs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HYWlfzLCrc5VcFigPgpQ+pxY2Z4/8yRUljQvx0Sy1JxoZ/IyrtCDpuwXqLToaMGJa
	 yG8EdbNnrvQxz7o/0ebGTxvOsIQ4mKzPyq1Px7MXxcmH0vCK+7D7ne+0FnrOZQ0SKy
	 hHCkOH4kBT39gd4Bsl369btZTqdgSA61+8irgoM34Vn/xyXflav8pmrwTH1izkuxs2
	 B4S1ywT+vaWPB+G/PoaNCwru8jDp4HkKzklJvyBWigmY/VP9bQGFdI8AhZIcWwhF+y
	 FhrnbDnZD5w3LrB/D5xnKfxzKW1gW0E8GCZWg8oHaD/aayVi8n4vEkuIakZllnUrCN
	 4fe7ANQKp4Qow==
Subject: Re: [PATCH net v3 1/2] net/mlx5e: IPsec, fix NULL deref on xmit of a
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
Date: Wed, 30 Dec 2026 14:36:52 +0000
Message-ID: <179864141211.2435140.14228333207016190823@kernel.org>
In-Reply-To: <20261228143421.2496980-2-acassen@corp.free.fr>
References: <20261228143421.2496980-2-acassen@corp.free.fr>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] mlx5e_ipsec_skb_is_offload() returns false for every inbound SA,
  whether the SA is packet offload or crypto offload.
- [Low] The patch adds mlx5e_ipsec_skb_is_offload() as the test for an
  IPsec TX offload request and uses it in mlx5e_accel_tx_begin() and…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  defect exists in other drivers.

--

net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet

This commit fixes a NULL pointer call of sa_entry->set_iv_op when a TC
ingress filter redirects an IPsec decrypted packet to an mlx5e device while
it still carries the secpath of its RX SA. It adds
mlx5e_ipsec_skb_is_offload() and uses it to skip the IPsec TX handlers for
packets that carry an inbound SA or XFRM_GRO.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> index 57aabd5e61ece..1100419953b1a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> @@ -82,6 +82,15 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_wqe_eth_seg *eseg)
>  	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
>  }
>  
> +/* A received packet can reach xmit with its RX secpath */
> +static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
> +{
> +	struct xfrm_offload *xo = xfrm_offload(skb);
> +
> +	return xo && !(xo->flags & XFRM_GRO) &&
> +	       xfrm_input_state(skb)->xso.dir != XFRM_DEV_OFFLOAD_IN;

[Severity: High]
Can this send decrypted payload in clear when the RX SA is crypto offload
rather than packet offload?

mlx5e_ipsec_skb_is_offload() returns false for every inbound SA. For packet
offload that looks right, since hardware has already removed the ESP
encapsulation.

For crypto offload, the NIC only decrypts the payload in place. In
ipsec_fs.c:rx_add_rule(), decap is set up for packet offload only, while
decrypt applies to all RX SAs:

	switch (attrs->type) {
	case XFRM_DEV_OFFLOAD_PACKET:
		err = setup_pkt_reformat(ipsec, attrs, &flow_act);
	...
	flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT;

The ESP header, IV, trailer and ICV then stay in the skb until xfrm_input()
and esp_input_done2() run.

The commit message mentions this case:

> On node1, following kernel panic is observed (same result with crypto
> offload with GRO off and a filter that matches the outer ESP packet):

With GRO off and a TC ingress redirect matching the outer ESP packet, the
skb is redirected before xfrm_input(). validate_xmit_xfrm() in
net/xfrm/xfrm_device.c returns it unchanged:

	if (xo->flags & XFRM_GRO || x->xso.dir == XFRM_DEV_OFFLOAD_IN)
		return skb;

mlx5e_accel_tx_begin() and mlx5e_accel_tx_eseg() now skip the IPsec handlers
as well, so mlx5e_xmit() posts it as an ordinary packet.

Does the egress port then send a frame that still looks like ESP, with the
original SPI and sequence number, but with plaintext payload and an ICV that
no longer matches? Previously this path hit the oops, and now there appears
to be no error or counter.

The other patch in the series, "net/mlx5e: IPsec, fix oops on xmit with the
SA of another device", does not change this helper.

Should an skb whose RX SA is crypto offload, and which has not completed
xfrm_input(), be dropped and counted instead, either here or in
validate_xmit_xfrm()?

> +}
> +

[Severity: Low]
Should mlx5e_ipsec_feature_check(), just below in ipsec_rxtx.h, use this
helper too?

It still treats any skb with a secpath, an xfrm_offload record and a
non-zero offload_handle as hardware IPsec TX offload:

	if (sp && sp->len && xo) {
		struct xfrm_state *x = sp->xvec[0];

		if (!x || !x->xso.offload_handle)
			goto out_disable;

An ESP skb with skb->encapsulation set that carries an RX SA therefore keeps
its CSUM and GSO features, while mlx5e_accel_tx_begin() and
mlx5e_accel_tx_eseg() now send it as a non-IPsec packet.

If such an skb reached xmit as CHECKSUM_PARTIAL or GSO, the generic checksum
or LSO setup would be applied without the IPsec SWP and metadata setup. I
did not confirm a path that produces such an skb, so this may only be an
inconsistency between the three sites.

>  void mlx5e_ipsec_tx_build_eseg(struct mlx5e_priv *priv, struct sk_buff *skb,
>  			       struct mlx5_wqe_eth_seg *eseg);
>  

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but do
other drivers have the same problem with an RX secpath reaching xmit?

validate_xmit_xfrm() returns an skb with an inbound SA unchanged and leaves
the secpath attached. Several TX paths then take xso.offload_handle as their
own TX SA, without checking xso.dir or the owning device.

chcr_ipsec.c:ch_ipsec_xmit(), reached from the cxgb4 transmit path in sge.c
when xfrm_offload(skb) is set and gso_size is 0:

	if (!x->xso.offload_handle)
		return NETDEV_TX_BUSY;

	sa_entry = (struct ipsec_sa_entry *)x->xso.offload_handle;

cn10k_ipsec.c:cn10k_ipsec_transmit():

	sa_info = (struct qmem *)x->xso.offload_handle;
	if (!sa_info)
		goto drop;

nfp/crypto/ipsec.c:nfp_net_ipsec_tx_prep():

	offload_info->handle = x->xso.offload_handle;

For example, nfp stores saidx + 1 as its handle. If a TC ingress filter
redirects an nfp-decrypted packet to a Chelsio port with inline IPsec, would
calc_tx_sec_flits() dereference an address near zero through sa_entry?

With an mlx5e handle, the pointer is valid but refers to a different
structure, so the Chelsio work request would be built from unrelated fields.
cn10k_ipsec_transmit() similarly reads sa_info->iova through its cast and
gives the result to hardware as the context pointer.

Would a check in common code, or a shared helper, cover all of these
drivers?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228143421.2496980-1-acassen%40corp.free.fr
