Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157575;
	b=2YrbqUGTeOs1/Wgozrx7l3M0LJoRZrBeT2n/GnfO6GcYFzcqfFVIaX8bCGet/BagBg35
	 sciwvV/kjEQxcEa61rCWjsvYLeurjWmGF38Cbzm4vzwlVoatB+KMkLYoyYWICHGA0jg7j
	 zooDPLXNTvwK61Cwo+aq4BqrkMvVbWLBiSkCyQcmYD8v1N5hXyB3U82Jgx4wDCqm/VTOU
	 mMBrNoE/xMdmpPEHCD2AZcf3g9KJKi7Yqq/kpa+9pwmwDcSCFaj/2ZSp2Xo2yJ7QAoLc6
	 2SG52y9eJYURvzzkkzQ7IjD/r03qiSTWyLSqqOpqdmNLPlhCPcPqfO/DLA2G4tAQw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157575;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=es4gzRjvuBQUaOL3HthMBLoqII/xK7ysQEYYUrD9MfA=;
	b=JFQEKIwVqwKpLqLlBwaGqam2LDdIB9Hq6TlfGHfxwqOMbhxxDyCX2DsdmudakeUlZQkw
	 anpW9w7hBe9cGjeur3of/m3M41UvGWV0sTuc2eyFsk629WxbY9hXgkznFBGJDyHsFYya0
	 k6/bIOgesz2gszZpb4q7mjYFAGKatcfZED5uho3gEIuhFsJkPL5DlvZLe9Oks5jpa1+iC
	 YT9HDnl0MJM+GN7/uNPD1xNy0NPLbLZDp4fk/VxlwUaM8wcFcb7ixE4+vfzVBJvWZ/oH3
	 h1grBISjqgnnBQR0GmMwT/J5a2s0h9TQogKLYXcyLH6UOCTH1npbtMToN3LFbdWM+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwyuBziY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638FF606A31F;
	Fri, 25 Dec 2026 00:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwyuBziY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5D91F000DA;
	Fri, 25 Dec 2026 00:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157575;
	bh=es4gzRjvuBQUaOL3HthMBLoqII/xK7ysQEYYUrD9MfA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RwyuBziY/sEJcTuTV5UMMRNPsgniOMsIXiQW57KKuM+O7OaT2hL174uOm/PkfSuaM
	 VFXAJvLFaJbtqoIoTS81YmuZdOcOMyrtDymkKUxgLFKnud1ufhyLyNXWMvSVrtHLh+
	 /yQMikyOT9DQtiiVT1jEaqKiqHLfEApsgkY9OytQuas0dVBilTT4+CsCTEEj8O6g/W
	 qR1tbTNlRyhMZ34bpjCONX1lUXHRScoIJJRoVN6+DwvZBWk2drbQpitk1hk87QCCuF
	 c3gs58i7PjxbSOBVz0rRDrmd/KLAOazWtkYSSHUxqSOdyGFtHvaL10NxsCxOCuQdxL
	 VFGuDS5iTDJWA==
Subject: Re: [PATCH net v2 2/2] net/mlx5e: IPsec, fix oops on xmit with the SA
 of another device
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, cjubran@nvidia.com, willemb@google.com,
 jarod@redhat.com, jv@jvosburgh.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Fri, 25 Dec 2026 00:12:53 +0000
Message-ID: <179815757349.179043.17282079642572043257@kernel.org>
In-Reply-To: <20261223001236.2696968-3-acassen@corp.free.fr>
References: <20261223001236.2696968-3-acassen@corp.free.fr>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes the oops but still never checks that the
  xfrm_state belongs to this mlx5 netdev.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the commit
  message puts the root cause in generic code (validate_xmit_xfrm()…

--

net/mlx5e: IPsec, fix oops on xmit with the SA of another device

This patch removes the per-SA set_iv_op callback from
mlx5e_ipsec_sa_entry. On TX it now picks mlx5e_ipsec_set_iv_esn() or
mlx5e_ipsec_set_iv() from the XFRM_STATE_ESN flag of the xfrm_state. The
TX path therefore no longer casts x->xso.offload_handle to an mlx5 SA
entry when an mlx5 netdev gets a packet whose SA is offloaded to another
device, either through a TC redirect from a bond slave or after a bond
failover.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr

> TX data-path casts the handle of the SA in the secpath to an mlx5
> SA entry and calls its set_iv_op. xfrm sets XFRM_XMIT on a packet at
> the bonding device of an offloaded SA. validate_xmit_xfrm() returns a
> packet with this flag as it is, on any device. A TC egress filter of
> the active slave can then redirect the packet to an mlx5 netdev.

[Severity: High]
This isn't a bug introduced by this patch, but the root cause described
here is in validate_xmit_xfrm(). Can the same reproducer still oops on
other drivers?

net/xfrm/xfrm_device.c:validate_xmit_xfrm() {
    ...
	if (!xo || (xo->flags & XFRM_XMIT))
		return skb;
    ...
}

Take a mirred redirect to a cxgb4 netdev. cxgb4_eth_xmit() passes any
xfrm_offload() skb without gso_size to ch_ipsec_xmit() in
drivers/net/ethernet/chelsio/inline_crypto/ch_ipsec/chcr_ipsec.c:

ch_ipsec_xmit() {
    ...
	if (!x->xso.offload_handle)
		return NETDEV_TX_BUSY;

	sa_entry = (struct ipsec_sa_entry *)x->xso.offload_handle;
    ...
	flits = calc_tx_sec_flits(skb, sa_entry, &immediate);
    ...
}

The octeontx2 cn10k path looks similar. otx2_sq_append_skb() calls
cn10k_ipsec_transmit() in
drivers/net/ethernet/marvell/octeontx2/nic/cn10k_ipsec.c:

cn10k_ipsec_transmit() {
    ...
	sa_info = (struct qmem *)x->xso.offload_handle;
	if (!sa_info)
		goto drop;
    ...
	inst.cptr = sa_info->iova;
    ...
}

In both drivers, a netdevsim handle such as 0x80000000|idx would be
dereferenced as a kernel pointer.

The failover case looks affected too. bond_ipsec_del_sa_all() calls
xdo_dev_state_free() before the new slave installs a new handle, and
chcr kfree()s its sa_entry there. Packets still queued on the old slave
could then read freed memory.

Would dropping XFRM_XMIT skbs whose x->xso.real_dev != dev in
validate_xmit_xfrm() fix this for all drivers? If the fix stays
mlx5-only, could the commit message say that other drivers are still
affected, so backporters know?

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> index 6056106edcc64..251430a96dd87 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c

[ ... ]

> @@ -293,8 +291,10 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
>  			goto drop;
>  		}
>  
> -	sa_entry = (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
> -	sa_entry->set_iv_op(skb, x, xo);
> +	if (x->props.flags & XFRM_STATE_ESN)
> +		mlx5e_ipsec_set_iv_esn(skb, x, xo);
> +	else
> +		mlx5e_ipsec_set_iv(skb, xo);
>  	mlx5e_ipsec_set_state(priv, skb, x, xo, ipsec_st);
>  
>  	return true;

[Severity: High]
This fixes the oops. Is anything still checking that x belongs to this
netdev before the skb goes out as an IPsec offload packet?

The only check left earlier in mlx5e_ipsec_handle_tx_skb() is:

	if (unlikely(!x->xso.offload_handle ||
		     (skb->protocol != htons(ETH_P_IP) &&
		      skb->protocol != htons(ETH_P_IPV6)))) {

A netdevsim handle (sa_idx | NSIM_IPSEC_VALID) passes it. The function
then trims the ESP trailer, writes the foreign state's xo->seq into the
ESP IV and returns true. mlx5e_ipsec_tx_build_eseg() then sets
MLX5_ETH_WQE_FT_META_IPSEC and MLX5_ETH_WQE_INSERT_TRAILER.

The crypto TX rule built in tx_add_rule() matches only addresses, SPI,
ESP and the reg_a IPsec metadata. That leaves two outcomes.

If no local rule matches, the packet leaves ESP-framed with a cleartext
payload and no valid ICV. The commit message mentions this and leaves
the drop for a follow-up.

The other case is a local crypto TX SA with the same addresses and SPI.
xfrm allows this when the marks differ, and the mlx5 rule does not match
on mark. The hardware then encrypts with that SA's key and salt, using
the IV just written from the foreign state's sequence counter.

Both counters start at 1. Can this repeat AES-GCM nonces under the mlx5
SA's key? The commit message does not mention this case.

The TC mirred reproducer and the bond failover case both reach this
code. validate_xmit_xfrm() returns early for XFRM_XMIT skbs, before its
x->xso.dev != dev check, and that check only covers packet offload
anyway.

When the foreign handle was itself another mlx5 sa_entry, this already
happened before the patch. For handles from other drivers, the
reproducer that used to crash now sends cleartext.

Would it work to drop the skb here on a mismatch, by checking
x->xso.real_dev == netdev or by looking up the handle in
priv->ipsec->sadb?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223001236.2696968-1-acassen%40corp.free.fr
