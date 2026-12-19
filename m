Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687739;
	b=yUC7CZEM0OL58Nty2n548rr+rxe5mKBrwGiu6T13is6bqi0xpEeBG1E/bR+kpPzx6iQp
	 aTBNol+CyvdAi/FaY1FaqLrwR48wA/4RsIn8rzgVjZZ3YgwXw/Wt4bgbktxIHVWKg/gzc
	 XIMh8BMW1T5wdl7fqTrUb5xKPomjKOvFUiUUs9eX1cRkYLvYBQ10EFEhaL24OO9RIZg0Y
	 5RJqohosfFxF//aZCoNPQEq7P8MDddoyFak59QwNteNYzsvf2AZqaIFuQlM33R12ycK46
	 YNclRgg3YR9Tr2b7q2eYo/aR06gAisVWtGbLVEfLZf45bD2l0QuDeUe+i2yobGcMxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cOUYdVGHWkJ4DlhgFLyu/nkoxKt1GVM9prySWia0wlw=;
	b=VkYrVfsjTrXPpxvd67JpyxqJogxaOohVVjSjjA32bQYvm1Dk+pyOd4QrXe0H3rztxxVZ
	 dTQJOqwQoJL+h9D/W2FWIwFfEvw6xCJpK2RbP3mzTzimS4int9CiOo9PgIhCm3c9Srlsu
	 FKiIZ8S6jtcYXE477LnUKFNaJxp8tsD/vDSiHisESaoaBDKT0Iosaa4wk+OC//S78ZiJY
	 GlPSoKmNHbcgN0GeUga+yJEXgV//PI8l9fdHkp4S7ymgDezXUsCVUyUJagkJ+Hyx2cs2W
	 g1fA9FkGzhSNAPSgRC9eMiQ1dUz57R0VVfl/zDl14XnQ7QKLFYV6Elj2aNij5aCFvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mwSH/A6o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E31606A684;
	Sat, 19 Dec 2026 13:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwSH/A6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5E4C1F000DB;
	Sat, 19 Dec 2026 13:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687738;
	bh=cOUYdVGHWkJ4DlhgFLyu/nkoxKt1GVM9prySWia0wlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mwSH/A6opvQX7CCIY2qK5k1DWg37FFfQO01/jso8BiVgwZd5pT/jPRlsyjDON/rGU
	 +snm7JFMLkG1j3x/C+namHQrFDMV0cVAcV2NsgCq8+lBJO/sOMcmrrIxx4FlokmjGQ
	 GMRmNtPWQ00LBhrITEBnT0sjzT/rksHjKdQwsla1hV4aQSMPoVZ/IfLplMRSIW3CU3
	 O1CZou+tnXM67bK6m1I4BQrLsTVvjdML3KX0XieqhP4w0YG51/elHSinj8Jp4q84cG
	 mKiwNTaLepX+kPfruW+k0lSPy3MSPYiYFvoP4PhmCcjc1uuEak578qcaPSjVlcH2I5
	 Y6Ly2k8vnzFEg==
Message-ID: <sashiko-outbox-279493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 07/15] xsk: Receive with explicit chunk
 return
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-8-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
 <20261218133846.1145413-8-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 13:42:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: missing release barrier publishing rxq->napi in
  netif_queue_set_napi()
- [Medium] xsk: holding RTNL across synchronize_net() in
  xsk_mp_release()
- [Low] xsk: cold cacheline chase in xsk_explicit_return() on wakeup and
  poll paths
--

commit 8b7f71334d09c0403206429500369f12ec2dc30d
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

xsk: Receive with explicit chunk return

This commit enables XDP_UMEM_EXPLICIT_RETURN for aligned page-sized UMEMs
without headroom, wiring up explicit-return wakeups via netdev_rx_queue.napi
and single-receiver lifecycle management on socket bind and release.

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 431f73d601354..3331620876fa1 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -7634,7 +7634,8 @@ void netif_queue_set_napi(struct net_device *dev, u=
nsigned int queue_index,
>  	switch (type) {
>  	case NETDEV_QUEUE_TYPE_RX:
>  		rxq =3D __netif_get_rx_queue(dev, queue_index);
> -		rxq->napi =3D napi;
> +		/* See &netdev_rx_queue.napi */
> +		WRITE_ONCE(rxq->napi, napi);
>  		return;
>  	case NETDEV_QUEUE_TYPE_TX:
>  		txq =3D netdev_get_tx_queue(dev, queue_index);

[Severity: Medium]
Does netif_queue_set_napi() need smp_store_release() (or __rcu with
rcu_assign_pointer()) instead of a plain WRITE_ONCE() when publishing
rxq->napi to lockless RCU readers?

xsk_mp_wakeup() loads rxq->napi with READ_ONCE() under rcu_read_lock() and
immediately calls napi_schedule(napi).  On weakly-ordered architectures, a
bare WRITE_ONCE() can reorder ahead of prior unordered set_bit() stores in
netif_napi_add_weight_locked() or mlx5e_activate_rq().

A concurrent xsk_mp_wakeup() can then see the new pointer before the NAPI
or RQ state is visible, risking a missed RX refill poll or scheduling a
NAPI instance that is not yet ready.

[ ... ]

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 4ec4b3f858f2b..ec195a73a8203 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -806,9 +806,16 @@ u32 xsk_tx_peek_release_desc_batch(struct xsk_buff_p=
ool *pool, u32 nb_pkts)
>  }
>  EXPORT_SYMBOL(xsk_tx_peek_release_desc_batch);
> =20
> +/* Context: RCU read side, see xsk_mp_unbind() for a provider */
>  static int xsk_wakeup(struct xdp_sock *xs, u8 flags)
>  {
>  	struct net_device *dev =3D xs->dev;
> +	struct xsk_mp *mp;
> +
> +	if (xsk_explicit_return(xs)) {
> +		mp =3D READ_ONCE(xs->pool->mp);
> +		return mp ? xsk_mp_wakeup(mp) : -ENETDOWN;
> +	}
> =20
>  	return dev->netdev_ops->ndo_xsk_wakeup(dev, xs->queue_id, flags);
>  }

[Severity: Low]
Can calling xsk_explicit_return(xs) here and first in the !xs->zc branch of
xsk_poll() pull two control-path cachelines into the hot path for classic
AF_XDP sockets?

xsk_explicit_return() chases xs->pool->umem->flags, touching
xsk_buff_pool's control cacheline and struct xdp_umem on every zero-copy
wakeup and every copy-mode poll() (where cached_tx_need_wakeup keeps
need_wakeup non-zero).

Caching an explicit_return flag alongside xs->zc and xs->sg in struct
xdp_sock, and checking (need_wakeup & XDP_WAKEUP_RX) first in xsk_poll(),
would avoid the extra cacheline touches.

[ ... ]

> @@ -1645,6 +1660,29 @@ static void xsk_delete_from_maps(struct xdp_sock *=
xs)
>  	}
>  }
> =20
> +/* The pool, and with it the provider, may outlive the socket, see
> + * xp_put_pool()
> + */
> +static void xsk_mp_release(struct xdp_sock *xs)
> +{
> +	struct xsk_buff_pool *pool =3D READ_ONCE(xs->pool);
> +	struct net_device *dev;
> +
> +	/* Only a socket with an RX ring may be the receiver */
> +	if (!xs->rx || !pool || !READ_ONCE(pool->mp))
> +		return;
> +
> +	rtnl_lock();
> +	dev =3D pool->netdev;
> +	if (dev) {
> +		netdev_lock_ops(dev);
> +		if (pool->mp)
> +			xsk_mp_del_sock(pool->mp, xs);
> +		netdev_unlock_ops(dev);
> +	}
> +	rtnl_unlock();
> +}
> +
>  static int xsk_release(struct socket *sock)
>  {
>  	struct sock *sk =3D sock->sk;

[Severity: Medium]
Does holding rtnl_lock() and netdev_lock_ops(dev) across xsk_mp_del_sock()
cause synchronize_net() to run synchronize_rcu_expedited() under RTNL on
every explicit-return RX socket close?

xsk_mp_del_sock() calls synchronize_net() before clearing mp->owed, which
triggers broadcast IPIs across all online CPUs and stalls unrelated RTNL
operations while held, and xsk_release() then immediately runs a second
synchronize_net() in xsk_unbind_dev().

Once mp->xs is cleared, mp->rx_taken prevents another receiver from
attaching and mp->owed is not read again after the grace period.  Waiting
out RCU outside RTNL and netdev_lock_ops(dev) (or reusing
xsk_unbind_dev()'s grace period) avoids both the IPI storm and second wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org?part=3D7
