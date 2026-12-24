Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071179;
	b=5EzwnxQXsejrszD9lfxxnSL0C+GRWETrqRLo3/yR4TgZgrNzwPtyD5X5VyL+Q5GuNjOj
	 Nsq3vkmV93cWLb0n03jH0W83Gr76l8IYsV9mVsCQfTBzugCqi5rUtvF1XftU6ynB1PLxa
	 DlhSGJ5qpvT7MBRJ+2E0ctNRHpbxaH3Ub/v9zEKHnfb7w80x7IaY3YtZppA+HpWpfG/rR
	 LAUs4ONNyP6o4yVqwfvOpK0BflsBrB9WQXK1FiBHaQFquOrj5hT15DCzHnYhpCCiemHzE
	 N6EsPvE9bcN9+xYE1GfPpadrMHwY6cHaUuHlAa1GaePrW7hy8orjQyASwGEuxq3wk0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Xcw0np98dBt5icA6HOcseqeKMYn65yeHyTAopeSx90=;
	b=wLDWf2jHwZHXygamsCs4EwJ+Sy2FH6ZiQ0SxOFatxujvHGsiPawgK275IlmwPSqgd4xx
	 gZ8PlENGJOslXyAE67+z3OIyXtWpwuvk4l7V+j6y75EulgEfywMS2ZmilSpz6rOK16blW
	 nwrJNRDOkKrfjT/Cg9bVsCIG7mhjMuCGIZG5ui3sXNzsksoWFlbm6zVa7gVu2kRMHnhuj
	 v7EvAWg4dpkk4Pci2C7PyGm+/OhKO+qNjARXkZA9vVsX+E8JzbsHL6bsuP/MF8wp3N9Yt
	 P+tAyEaPy5+dKbmtLsZzYx1adlP9XSWX1CLTzPgu41sJLjmk4yQLwHnJI0bCy7qvwxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3DwW61P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C21606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 00:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3DwW61P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DF41F000D9;
	Thu, 24 Dec 2026 00:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798071178;
	bh=4Xcw0np98dBt5icA6HOcseqeKMYn65yeHyTAopeSx90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C3DwW61PK3Irha0ycRj+qVup87OKr9l3d6YzdmJzSsdjTnJ/cItUpbi7RIz0Ywr5l
	 gn5FWJ1UppTk7CwFMqHUQ7JtqgMMgxPyrNQ57sxpfbzomy8rghEEgm6eNeFAAROCST
	 QRh6V1l7MXtup+mNeATPaCZowfDZgDtnh7fYp/7BwOFORE2k57JBzY7Fe5Pxjf7n9+
	 1Wvaz4KZlYp8u9JzytEKmOmJ36LIiM5G5yjw8AL4ApzpOtmQfm5tp1Dl13zsPQgKy4
	 kldZfqrAufo1y6f0c8SSvaGxcUfUlfP+x/8q3q2WkEVqJ/NgXm/EVtPiyvNpPeFlsx
	 t1XF5dPcDI5lw==
Message-ID: <sashiko-outbox-286663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 1/2] net/mlx5e: IPsec, fix NULL deref on xmit of
 a decrypted packet
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261223001236.2696968-2-acassen@corp.free.fr>
References: <20261223001236.2696968-1-acassen@corp.free.fr>
 <20261223001236.2696968-2-acassen@corp.free.fr>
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
Date: Thu, 24 Dec 2026 00:12:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: incomplete TX offload check in
  mlx5e_ipsec_skb_is_offload()
--

commit c0b47af62f7761d02d1009e8fc782e48ac20369d
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet

This patch adds mlx5e_ipsec_skb_is_offload() to skip IPsec TX offload
handling when an skb carries an RX SA secpath, avoiding a NULL pointer
dereference on sa_entry->set_iv_op during xmit of redirected packets.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.=
h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> index 57aabd5e61ece..abdd67f5191da 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> @@ -82,6 +82,13 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_w=
qe_eth_seg *eseg)
>  	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPS=
EC);
>  }
> =20
> +/* An IPsec decrypted packet can reach xmit with the secpath of its RX S=
A */
> +static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
> +{
> +	return xfrm_offload(skb) &&
> +	       xfrm_input_state(skb)->xso.dir !=3D XFRM_DEV_OFFLOAD_IN;
> +}

[Severity: Medium]
Should mlx5e_ipsec_skb_is_offload() also exclude XFRM_GRO packets, or check
for an outbound TX crypto offload SA positively?

validate_xmit_xfrm() passes packets through unchanged when either
xo->flags & XFRM_GRO or x->xso.dir =3D=3D XFRM_DEV_OFFLOAD_IN is set, where=
as
mlx5e_ipsec_skb_is_offload() only checks xso.dir !=3D XFRM_DEV_OFFLOAD_IN.

In esp6_gro_receive(), an IPv6 packet with an extension header before
UDP-encapsulated ESP makes esp6_nexthdr_esp_offset() return 0 and jump to
out: without resetting the secpath, leaving XFRM_GRO set on the skb for the
SA matched by xfrm_input_state_lookup().

When that skb is forwarded or TC-redirected to an mlx5e device,
mlx5e_ipsec_skb_is_offload() returns true whenever xso.dir is not
XFRM_DEV_OFFLOAD_IN.  For a software RX SA (xso.dir =3D=3D 0),
mlx5e_ipsec_handle_tx_skb() then drops the packet instead of sending it.

For an outbound offloaded SA (xso.dir =3D=3D XFRM_DEV_OFFLOAD_OUT), it runs
trailer removal, IV overwrite, and IPsec WQE setup on an unauthenticated
incoming packet that never passed through esp6_xmit().

Commit "net/mlx5e: IPsec, fix oops on xmit with the SA of another device"
removes the sa_entry->set_iv_op dereference, but leaves
mlx5e_ipsec_skb_is_offload() unchanged so the drop and corruption remain.

Checking xo->flags & XFRM_XMIT (and !(xo->flags & XFRM_GRO)) together with
xso.dir =3D=3D XFRM_DEV_OFFLOAD_OUT and xso.type =3D=3D XFRM_DEV_OFFLOAD_CR=
YPTO
would restrict this path to actual TX crypto offload packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223001236.2696=
968-1-acassen@corp.free.fr?part=3D1
