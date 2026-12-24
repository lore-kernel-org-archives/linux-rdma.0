Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071179;
	b=Lm39WDkiMmVWQzxIQZfXIAMIN2tZASLM4VqhJwp1iLrlvxvB4Sy/QjVRSjAnhEuDWtu2
	 hMqeOMSHJH2FQ+ZhubKVcALKbVYLe/7zEm156T/g8IOe+b6kfR6fJNDbclzi80KUd0XzY
	 RWH4fkS4bsDxeCLSLfsT0mTyu2eZOjhjcPyltx5r7o3K2vXAUxnsRmWlitHeeMahA7o8X
	 BhJ8oB1FTYFFHsphUVv3l4c8X8wuJ2qd5cBLjMzAXEweyksWdxQ16Pv8Vil7LRFZfUPzE
	 W48WIr3qJSGlDOajntNuHDJvo+LM5q4oVGDJCY4p88om7KugF2QSDjAJ2oeskDz5Gkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071179;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bT+Ax6+n3R3SE0urH3iU8/Y18ejtSxeMLAxUWr3meC8=;
	b=pPuoP9V9qYUHepE1jHdlTaEbaLcfDTqJ4Gb3vMA1tFhPTNZRQWPrpkASgaRXakQ5LbLa
	 2+MqCAvgl7vCByoeJ4VcEZ9GFftqR8/NK85CsO7+G8zFZz4AWqiXpFS7QTqOLHEy5t61C
	 hUjoRn/qeQFlAFEkhyem9VNgA+L9Mqyl2E0SflKaHu0jnmRox7EMRursadr+1QbOOKoMv
	 /EAx8yfiVNrOUQSKwR1fMuWRUd7kUTRlI9B3mX+os99VM8175sZwhdl/Ba1voV8n/4dR8
	 GNBuchVt2/ygctU136nNj5ZJF3mQLU1ldFv3raIU/bEfEhVPLsWXfxCWmpvCyLaHuKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzSRsMhs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57167606A334
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 00:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzSRsMhs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A9E1F000DA;
	Thu, 24 Dec 2026 00:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798071179;
	bh=bT+Ax6+n3R3SE0urH3iU8/Y18ejtSxeMLAxUWr3meC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dzSRsMhsMv0mW5yiQuh2KbPGEgI+X3OG1VFq1IzavJ4aL8wD0bpNai7OWrVLweRKU
	 QfcY/g3gMd4+B+qMr6GMlVQIOBZ6DaxDVuUABEnHzjB+zWD5GxzS/t2KxRgYPUVIGD
	 GQf+RrsxqPTWdF4vXrxdz6AJfiXyYxv91QnbJdzgaGd4Sw3KOHD5RClHnoRjaGyYKd
	 E8mEGD2aFT8egihSdKz2wdfSknft+ak6fsQf0OljsxhZW9vBN2b18bVJLXK8/QtxXe
	 C1gdwgQ6VSi1xBSBNsAQFDrM4L+UehRWnI3eRpadmPtT86BXZYi9SdApgk6OXiYR4L
	 /yOlv7FS298HQ==
Message-ID: <sashiko-outbox-286664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 2/2] net/mlx5e: IPsec, fix oops on xmit with the
 SA of another device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261223001236.2696968-3-acassen@corp.free.fr>
References: <20261223001236.2696968-1-acassen@corp.free.fr>
 <20261223001236.2696968-3-acassen@corp.free.fr>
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
Date: Thu, 24 Dec 2026 00:12:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/mlx5e: IPsec TX fails open sending plaintext for
  foreign/failed-over SAs
--

commit ea1a24c07a75af89249f089056e7436a2f89f24e
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: IPsec, fix oops on xmit with the SA of another device

This commit removes the set_iv_op function pointer from
mlx5e_ipsec_sa_entry and selects mlx5e_ipsec_set_iv_esn() or
mlx5e_ipsec_set_iv() directly from x->props.flags on TX.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.18=
33772-1-acassen%40corp.free.fr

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
Can this fail open and transmit IPsec ESP payloads in cleartext instead of
dropping them?

mlx5e_ipsec_handle_tx_skb() accepts any non-zero x->xso.offload_handle
without checking that the SA belongs to netdev, and tx_create() installs no
default miss-drop rule on tx->ft.sa for unmatched packets tagged with
MLX5_ETH_WQE_FT_META_IPSEC.

On bonding active-backup failover, bond_ipsec_del_sa_all() clears
x->xso.real_dev and deletes the old slave's TX rule while leaving
x->xso.offload_handle set, so queued packets on the old slave (or TC egress
redirects) go out unencrypted.

Deferring the drop to a follow-up patch leaves this commit and any -stable
backport leaking plaintext.

Fixing only mlx5e also leaves the bypass in validate_xmit_xfrm() and
bond_ipsec_del_sa_all() unaddressed, keeping drivers that cast
x->xso.offload_handle on TX (chcr_ipsec_xmit(), cn10k_ipsec_tx()) exposed to
the same oops and failover use-after-free.

Should device ownership validation and fail-closed dropping be done together
here (ideally in validate_xmit_xfrm() and bonding teardown, or at least by
checking x->xso.dev / x->xso.real_dev against netdev)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223001236.2696=
968-1-acassen@corp.free.fr?part=3D2
