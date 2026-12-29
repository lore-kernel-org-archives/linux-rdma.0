Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554891;
	b=cpPF/n8dcaPl16CMCKW6b0/qn8VqF5vgC2AMQS8tw60cpIUstClg66AOkyd+sNmiyKyx
	 JW0cPJ54N0KgPcZNW+im7t8SPwhkEn+ean/tVWabAXNfAmp9z5SrEOcNB1xk1r8mvqhcO
	 qrXU3HoexSWX75KNJX9m2LZCGpky+wt6bXmqQU1ISRBhwjNQOKUBHHnEohTT9Sdsx4MVc
	 2D4XrXXHq6sLa5PYjuFAspdB9bT/MDIgxi2A5gH3oAA/z/J+jzLkETpo/wFlgPv+7lq0y
	 gcEsdh+rokDVGvfsQps6JKBmd8kUa2gscGLELAYNQjLVMi6uPtBl95gGztKnIFmayag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R6+xWFGxc4Nvvy4rh21+wCh+z1ZKZj8bqTojHFqEh7w=;
	b=v9s6DgTmHxaNjVOkuui4oebwS3z0l+jNKEsxyRJQfYfVVX8fKHHBb69K4IOZ6S9RJvtM
	 75+7+mT7/xsLGa3WmxnWnaw0QHfnKFnSpPOnhiHdui8DiKZ3/r64gziRInBzZ27fstc0O
	 cvOMRA2J42W+4kCA4YqEk3Dcxh6saQ4AByAcemxTCuG0I2jcqgJKF/RcQPDTF1f6XMHOp
	 H9A5qkI6vng3Ewt2aD7wdahLdykVMf0eR3402iVBCGdgErt8TLnQsk1Y84MG45AbjFFJI
	 I299BJpwhjhz0le9v75gYlr7CnDnbOOEpJDf9xi0Mrxvbb2ylToqlRblADYnNaotHVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNsbru6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9DE606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 14:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNsbru6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB21D1F000D9;
	Tue, 29 Dec 2026 14:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554891;
	bh=R6+xWFGxc4Nvvy4rh21+wCh+z1ZKZj8bqTojHFqEh7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VNsbru6Ie2u1uvxzqQ2OWWc7flxJlEyqeZtGmO2iFvNL+WLf6PGs+gZ3oOnfaq0Cq
	 TVsWPLpXO1VXmYSJr4+7I98fd318OyteRiVvNaiyje4LI6tULGiim1piLWDQPl8xIh
	 7mjzwQe3bcAiMYIs3Bb8J0dK5xV93k92ZZ9ixQtmXky3w01EyJO86wu4cl+WuWYXcN
	 y2lyoOCiIuS6O9bj3i99yLnpCxMjr4D/gvj73KAl83IGgqfxFV2n3pLwBF0sXGqbES
	 9vmPXPaZvbrOxeMHELhIQ0NK9mz3/zg9gSTEmK4KuveQSC3laG7e8F63pjAttmN9kW
	 Mc1I9xVHKZwQA==
Message-ID: <sashiko-outbox-291655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 2/2] net/mlx5e: IPsec, fix oops on xmit with the
 SA of another device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228143421.2496980-3-acassen@corp.free.fr>
References: <20261228143421.2496980-1-acassen@corp.free.fr>
 <20261228143421.2496980-3-acassen@corp.free.fr>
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
Date: Tue, 29 Dec 2026 14:34:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/mlx5e: IPsec TX fails open sending plaintext for
  foreign/failed-over SAs
--

commit 8bd2628057962501c0b861e4606a1d331e0921a2
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: IPsec, fix oops on xmit with the SA of another device

This commit removes the set_iv_op callback from struct mlx5e_ipsec_sa_entry
and selects between mlx5e_ipsec_set_iv_esn() and mlx5e_ipsec_set_iv() in
mlx5e_ipsec_handle_tx_skb() by checking XFRM_STATE_ESN directly.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.18=
33772-1-acassen%40corp.free.fr [1]
Link: https://lore.kernel.org/netdev/6ede0306-4e26-4f5f-815f-bb50294159b1@c=
orp.free.fr/ [2]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.=
c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> index 6056106edcc64..251430a96dd87 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c

[ ... ]

> @@ -293,8 +291,10 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *ne=
tdev,
>  			goto drop;
>  		}
> =20
> -	sa_entry =3D (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
> -	sa_entry->set_iv_op(skb, x, xo);
> +	if (x->props.flags & XFRM_STATE_ESN)
> +		mlx5e_ipsec_set_iv_esn(skb, x, xo);
> +	else
> +		mlx5e_ipsec_set_iv(skb, xo);
>  	mlx5e_ipsec_set_state(priv, skb, x, xo, ipsec_st);
> =20
>  	return true;

[Severity: High]
Should mlx5e_ipsec_handle_tx_skb() fail open and transmit ESP payloads in
cleartext instead of dropping packets whose SA does not belong to this
device?

tx_create() installs no miss-drop rule on tx->ft.sa for unmatched
MLX5_ETH_WQE_FT_META_IPSEC packets, and tx->ft.sa does not exist when the
device has no active TX SAs, so returning true sends plaintext onto the wir=
e.

During active-backup bonding failover, bond_change_active_slave() calls
bond_ipsec_del_sa_all(), clearing x->xso.real_dev and deleting the old mlx5
slave's TX rule before bond->curr_active_slave updates.  Queued packets on
the old slave still see a non-zero offload_handle and leave unencrypted.

If the target mlx5 netdev has a local crypto TX SA with matching addresses
and SPI under a different xfrm mark (which tx_add_rule() does not match),
hardware encrypts the packet with the local key and the foreign SA's IV,
risking AES-GCM nonce reuse.

Deferring the validate_xmit_xfrm() ownership check while carrying a Fixes:
tag queues standalone stable backports that fail open on mlx5e, and leaves
ch_ipsec_xmit() and cn10k_ipsec_transmit() vulnerable to the same oops and
bonding failover use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228143421.2496=
980-1-acassen@corp.free.fr?part=3D2
