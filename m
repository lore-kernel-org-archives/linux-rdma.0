Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687739;
	b=N5dyr7cX1ueNel3G3PA4BaqwW8A6SLQ4MtstySlA6s03DMKw1FDz1t1eZOH4ltMpjirk
	 BD7r/4VTQ5zjqBMylwj4VIWxX6g0pR9e2GUTJfYiXe+Rp1B0c5oAE5islXqTZc61fwZKH
	 gHHQJ6+LhqcorRA+I4Ko4JH8VgaHJCZr1v8EOGzc1mQgCFxItPrg5MWN7xVj1Kj3NYt7i
	 Ud836cRuCXSwVx2YxL6v9W32pn52gecXd8BJYBqH3zI8E8no0527Ho2V3Ij6rmRJsUKuo
	 f0jBU5L19h/kVRLXqzXJZh5QMNXdDNngGXu0NN8Z17Irzc+d3AUNmJhu3g4lrtlsLSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIHfASiQaOExpg8tdXvZ5TzhEtZabe5AsDrDcEIsa9E=;
	b=X0LpPMVIEVhFtPdgO5t2ol9cF0ax7HA+pVUWSuun1EdwM13zbZCL7fAyNIVkEXVy7ua5
	 NtT5I3sJ4af7ULpWTgN2uAlg8YGz04VsZaNbhZNWnW9T2HP2Q9R13kCEHbFHdRKqBo0l9
	 VVYA126k8S7rNi6Fa0G7Tt1pj/IVYt2p/e4DVF6WJWDAHGkN6qrrP469ntg7ApH2Ukcuf
	 ggL0xnO0GYgIFXzrhDD27g25CDIwLRGIoZqTNLygO4Ic2LWyoxlEyZ0s7HWd+VBWPUjLh
	 fTYkIVg0teoPzXTqO+k0NMqxUKeBU+3GDndrbAi0prHASAAxrD3AiIUFm9lL6/dfp2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLZ4BrEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6046606A68F;
	Sat, 19 Dec 2026 13:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLZ4BrEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A631F000D9;
	Sat, 19 Dec 2026 13:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687739;
	bh=CIHfASiQaOExpg8tdXvZ5TzhEtZabe5AsDrDcEIsa9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oLZ4BrErbgSjqdqEDzHuOcS1xkOzTSHr9VkZih6nl2+l4Ekne8ls5MkNkiNhsOaN9
	 83HToGp9m3nqJCBbosNyjJi2JroAarlBylBYb0jJNRX+WNAoJl/XHhECmvJ6BhJCR9
	 4Zw+GRFGYfoOE5t/Alkx10/0S0Ib/uODRx1MzqS1nLk6T9voIs1L41sHSIncD3nMbM
	 u910bCBfb/nYE4wY9DKzQMjodkHvZrfAw6DCVr8/bLFZ0k4iUA97xXubYioZK7MooR
	 FYbGMSAbPwxr85ICFlYOGwUHAywe4jPkkHh+fuba91bUI5vgRKHuE0P/4UyAi5b1BS
	 9PtTM6X9o6OXg==
Message-ID: <sashiko-outbox-279495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 09/15] eth: fbnic: Receive into AF_XDP
 memory providers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-10-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
 <20261218133846.1145413-10-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 13:42:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] eth: fbnic: stale real_num_rx_queues causes AF_XDP provider UAF
- [Medium] eth: fbnic: netpoll zero-budget poll refills AF_XDP BDQs out
  of context
--

commit def213312965156b3b7562ba32984e5f990424b5
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

eth: fbnic: Receive into AF_XDP memory providers

This commit enables AF_XDP memory providers on fbnic RX page pools by
handling RX heads as netmem, sharing the header pool with the payload ring,
and sizing the pool to the pages the BDQs can post.  It also rejects
growing BDQs while the device is down if any queue has an AF_XDP memory
provider.

> diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/e=
thernet/meta/fbnic/fbnic_txrx.c
> index 3def512054627..501a5fd5b14f1 100644
> --- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
> +++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c

[ ... ]

> @@ -1612,7 +1610,8 @@ fbnic_alloc_qt_page_pools(struct fbnic_net *fbn, st=
ruct fbnic_q_triad *qt,
>  	struct page_pool_params pp_params =3D {
>  		.order =3D 0,
>  		.flags =3D PP_FLAG_DMA_MAP |
> -			 PP_FLAG_DMA_SYNC_DEV,
> +			 PP_FLAG_DMA_SYNC_DEV |
> +			 PP_FLAG_ALLOW_XSK_NETMEM,
>  		.pool_size =3D fbn->hpq_size + fbn->ppq_size,
>  		.nid =3D NUMA_NO_NODE,
>  		.dev =3D fbn->netdev->dev.parent,

[Severity: Medium]
Can netpoll now trigger AF_XDP page pool refills outside NAPI softirq and
without netdev->lock?

With PP_FLAG_ALLOW_XSK_NETMEM set, xsk_mp_alloc_netmems() requires either
NAPI softirq context or netdev->lock.  When netpoll transmits under
contention from process or hardirq context, poll_one_napi() calls
fbnic_poll(napi, 0), which still calls fbnic_clean_rcq(nv, &nv->qt[i], 0).

In fbnic_clean_rcq(), budget =3D=3D 0 skips completions but still runs
fbnic_fill_bdq() on sub0 and sub1, reaching xsk_mp_alloc_netmems().  That
triggers lockdep_assert_once() and skips the rx_need_wakeup update when the
fill ring is empty or refilled.  Skipping fbnic_clean_rcq() in fbnic_poll()
when !budget would avoid RX refills in netpoll context.

[ ... ]

> @@ -1632,8 +1631,14 @@ fbnic_alloc_qt_page_pools(struct fbnic_net *fbn, s=
truct fbnic_q_triad *qt,
>  	 * NAPI_POLL_WEIGHT possibly make more sense? The question is how
>  	 * may pages do we need to hold in reserve to get the best return
>  	 * without hogging too much system memory.
> +	 *
> +	 * An AF_XDP memory provider checks the size against its chunks, so it
> +	 * must see every page that the rings may post.
>  	 */
> -	if (pp_params.pool_size > 32768)
> +	if (netif_rxq_has_xsk_mp(fbn->netdev, rxq_idx))
> +		pp_params.pool_size =3D fbnic_bdq_pages(fbn->hpq_size,
> +						      fbn->ppq_size);
> +	else if (pp_params.pool_size > 32768)
>  		pp_params.pool_size =3D 32768;
> =20
>  	pp =3D page_pool_create(&pp_params);

[Severity: High]
Does fbnic leaving netdev->real_num_rx_queues larger than fbn->num_rx_queues
while down lead to a use-after-free on struct xsk_mp?

fbnic_netdev_alloc() leaves real_num_rx_queues at FBNIC_MAX_RXQS, and
fbnic_set_channels() shrinks fbn->num_rx_queues while down without updating
real_num_rx_queues.  An AF_XDP socket can therefore bind a memory provider
to a queue_id >=3D fbn->num_rx_queues while the device is down.

Opening the device calls fbnic_set_netif_queues(), which lowers
real_num_rx_queues below queue_id without clearing mp_params.  Closing the
socket then hits rxq_idx >=3D dev->real_num_rx_queues in netif_mp_close_rxq=
(),
returning -EINVAL with mp_params intact while xsk_mp_unbind() frees xsk_mp.

Later growing channels past queue_id calls page_pool_init() -> xsk_mp_init()
on the dangling mp_priv pointer.

While a provider is hidden above real_num_rx_queues, dev_has_xsk_mp() also
returns false, allowing XDP detachment and letting fbnic_set_ringparam()
grow BDQs while down.

In addition, fbnic_set_channels() and __fbnic_open() call
fbnic_alloc_resources() before fbnic_set_netif_queues() raises
real_num_rx_queues, so netif_rxq_has_xsk_mp() returns false and computes
the non-XSK pool_size even though page_pool_create() attaches the provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org?part=3D9
