Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855653;
	b=aL453YP/Z9HQiu2WGMPbjL7vbTGP7y69TmnFAEIcgUEV9+M/Cbf9PTV+L29e0pxJTEav
	 JklBqnSRE0vBzW6Vwr0xbmO+//017RFpxIBX79yeBF5Vv/axi6MBFZR9Zcwl1sNPCHEA/
	 SFyR/qZiyTy4t/Vd+tpT4p2Lfq5P00MtWkZlMXHH5Dy4qq1OzNvAYZ2JUiJ0Z4Pfmnpds
	 /2lFPIj97duLlZfdot20tjCkW9DOqdwtmNIp4ddAvbDhywcBidDAAiHmmYmw5HEAm6E5L
	 OwCTIMJADK3utAemEbzuP+cP3CZ/Fl664q/3e2CM3puuHcwF8oqARuidYpJ2TKa9fBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855653;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pPo3Kcw3jPrF0z9BwvMV6b9RUhVf1B1BkelYI4DxW84=;
	b=4ceTnJr0xO4EqvtOhvTc3nj/Jls1Co0eo7m6Cv/6wUHxPl7RlPx0/2UQz1+bOPmPyslu
	 +vIafEZlq9ffckW2w9kxd86hmoLiyVMnGrGya9pK3FU/39+lovykky2FGXBvD8Qn0t0T3
	 J1KF8dAnFMRkd+PKCmNATYz/vsDUeDtImEOPgXPjSdaj44qTTN0/rmGhfalgNCmss6P1r
	 NGgo+s+CjwWLKgVe9PnArylG2Mf1ktRMVBfm/FIAZDzPx0nAqpeRDkv4vChQm2zhyJXAd
	 yi5LsXudRD3iSi4GXD5RxA9vkg0chFSFGLAr0FuA256UkIAnyC/8WQs424QFLxhGAQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1j65nvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9FE606A31A;
	Mon, 21 Dec 2026 12:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B1j65nvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879911F000D9;
	Mon, 21 Dec 2026 12:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855653;
	bh=pPo3Kcw3jPrF0z9BwvMV6b9RUhVf1B1BkelYI4DxW84=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B1j65nvP7UPu56vh5LWlCOZdIdcwmsd2VOQMdFH4AiLB0FDmITJlEW4yekgfBwerh
	 Dz8L/14XTy6Iep71LILaNbYKLexXc4+IkcCBi9uWB8kPvBxqlJ503AiQLbGdEwrKXQ
	 EwVJsrMlwZd5h8S5yQhVz1IbD23sDSf/sLhjR8iJtKpsq/1CK8nMKLUXZfb+AHlPFR
	 O80UmxyALr5fPoLZlaQcoWVdFU9YurJK+epZEXhcJMdhyCxDoI6Vz38zOBJj5JqglE
	 K+8hkdqkkbLYcV0Q5HwHWI6gJY9JSiCiN+RcJI/LvrPUPc/7a5GK5+p+v4WSolq46H
	 C2Toikr2dnZ+Q==
Subject: Re: [PATCH net] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org
Date: Mon, 21 Dec 2026 12:20:52 +0000
Message-ID: <179785565209.3147.12363105294561058376@kernel.org>
In-Reply-To: <20261217212006.1833772-1-acassen@corp.free.fr>
References: <20261217212006.1833772-1-acassen@corp.free.fr>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the same TC mirred redirect mechanism can
  still make mlx5e_ipsec_handle_tx_skb() call through a bogus sa_entry…
- [Medium] This is a regression in a narrow, race-dependent case: a TX
  crypto-offload packet can now leave the NIC unencrypted.

--

net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet

This patch adds mlx5e_ipsec_skb_is_offload(). The helper treats an skb as
a TX crypto offload request only when its xfrm_offload has XFRM_XMIT set.
mlx5e_accel_tx_begin() and mlx5e_accel_tx_eseg() now use it, so a
decrypted packet that TC redirects with its RX SA secpath is sent without
IPsec offload, instead of calling a NULL set_iv_op.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> index 554c225f73767..9a439515271c4 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> @@ -133,7 +133,8 @@ static inline bool mlx5e_accel_tx_begin(struct net_device *dev,
>  #endif
>  
>  #ifdef CONFIG_MLX5_EN_IPSEC
> -	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) && xfrm_offload(skb)) {
> +	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) &&
> +	    mlx5e_ipsec_skb_is_offload(skb)) {
>  		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, skb, &state->ipsec)))
>  			return false;
>  	}
> @@ -182,7 +183,7 @@ static inline void mlx5e_accel_tx_eseg(struct mlx5e_priv *priv,
>  #endif
>  
>  #ifdef CONFIG_MLX5_EN_IPSEC
> -	if (xfrm_offload(skb))
> +	if (mlx5e_ipsec_skb_is_offload(skb))
>  		mlx5e_ipsec_tx_build_eseg(priv, skb, eseg);
>  #endif

[Severity: Medium]
Can a TX crypto offload packet now leave the NIC unencrypted if it
reaches mlx5e_xmit() without XFRM_XMIT set?

Only esp_xmit() and esp6_xmit() set XFRM_XMIT, and they are called from
validate_xmit_xfrm(). That function returns early, before the call, when
the per-CPU xfrm_backlog is not empty:

net/xfrm/xfrm_device.c:validate_xmit_xfrm() {
    ...
	err = !skb_queue_empty(&sd->xfrm_backlog);
	local_irq_restore(flags);

	if (err) {
		*again = true;
		return skb;
	}
    ...
}

The qdisc paths requeue when again is set. The noqueue branch of
__dev_queue_xmit() only checks the returned pointer:

net/core/dev.c:__dev_queue_xmit() {
    ...
		skb = validate_xmit_skb(skb, dev, &again);
		if (IS_ERR_OR_NULL(skb)) {
    ...
}

It then passes the skb to dev_hard_start_xmit()->mlx5e_xmit(). By then
esp4_gso_encap() has added the ESP header, but set_iv_op never wrote the
IV. The payload is still plaintext because the hardware was supposed to
encrypt it.

Before this patch, mlx5 still treated this skb as a crypto request, so
the NIC encrypted it. mlx5e_ipsec_remove_trailer() could still mangle
non-GSO packets.

With this patch, mlx5e_ipsec_handle_tx_skb() and
mlx5e_ipsec_tx_build_eseg() are both skipped. MLX5_ETH_WQE_FT_META_IPSEC
is never set. Wouldn't the ESP-framed packet then go out with a plaintext
payload and stale headroom bytes in the IV field?

The noqueue path ignoring again is older core code. The XFRM_XMIT-only
check is what changes the result from an encrypted, possibly corrupted
packet to a cleartext one.

Triggering this needs CAP_NET_ADMIN to set a root noqueue qdisc on an
mlx5 netdev that has a crypto offload TX SA. The xfrm_backlog on the same
CPU must also be non-empty, for example after xfrm_dev_resume() has
queued a skb because the TX queue was stopped.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> index 45b0d19e735cb..12059e9140921 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> @@ -82,6 +82,14 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_wqe_eth_seg *eseg)
>  	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
>  }
>  
> +/* An IPsec decrypted packet can reach xmit with the secpath of its RX SA */
> +static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
> +{
> +	struct xfrm_offload *xo = xfrm_offload(skb);
> +
> +	return xo && (xo->flags & XFRM_XMIT);
> +}

[Severity: High]
Does XFRM_XMIT by itself show that the SA is an mlx5 TX SA owned by this
netdev?

The commit message says:

  xfrm sets XFRM_XMIT on each packet that the device must encrypt.

However, esp_xmit()/esp6_xmit() set XFRM_XMIT only once, on the first
device where validate_xmit_xfrm() runs. On every later device,
validate_xmit_xfrm() returns early:

net/xfrm/xfrm_device.c:validate_xmit_xfrm() {
    ...
	if (!xo || (xo->flags & XFRM_XMIT))
		return skb;
    ...
}

With bonding IPsec offload, xso.dev is the bond, xso.real_dev is the
slave, and the slave driver fills offload_handle. Here is one possible
sequence:

bond (noqueue) validate_xmit_xfrm()
  esp_xmit()                 <- x->xso.dev == bond, sets XFRM_XMIT
bond_dev_queue_xmit()
  dev_queue_xmit(slave)
    slave tc egress: mirred egress redirect dev <mlx5 port>
      dev_queue_xmit(mlx5)
        validate_xmit_xfrm()   <- returns early, XFRM_XMIT is set
        mlx5e_xmit()
          mlx5e_accel_tx_begin()
            mlx5e_ipsec_skb_is_offload()   <- true
            mlx5e_ipsec_handle_tx_skb()

mlx5e_ipsec_feature_check() and mlx5e_ipsec_handle_tx_skb() only check
sp->len, x and that offload_handle is non-zero. Then
mlx5e_ipsec_handle_tx_skb() does:

	sa_entry = (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
	sa_entry->set_iv_op(skb, x, xo);

For a netdevsim, ixgbe or nfp slave, offload_handle is a small integer
index, not a pointer. Examples are sa_idx | NSIM_IPSEC_VALID in
nsim_ipsec_add_sa(), sa_idx + IXGBE_IPSEC_BASE_TX_INDEX in ixgbe, and
saidx + 1 in nfp.

Can this lead to a wild indirect call in softirq context? That is the
same kind of crash this patch is meant to fix.

If the slave is a different mlx5 function, the call succeeds, but the
eseg is built with the other device's ipsec_obj_id.

This uses the same CAP_NET_ADMIN tc mirred redirect mechanism as the
reproducer in the commit message.

Should the new check also require a TX SA owned by this netdev? For
example: x->xso.dir == XFRM_DEV_OFFLOAD_OUT and
(x->xso.dev == netdev || x->xso.real_dev == netdev).

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr
