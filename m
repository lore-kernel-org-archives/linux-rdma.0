Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687740;
	b=wcRNYJcF5l/+a2kEftLsR1n24ve4qRkIsQbfR8DFfT1gJAtFEYE28ZLt3ORE4ieeSIjU
	 h0k+4X2SdQgQsOwWeu2DOj/1QlaTjB3i2kHfDgp80IweO4KjfOAwjUJSONaDevnLUG6JH
	 A5HNZEV40Orq3k2z+8/eSnGFqX0kdKWD6BufpoIP4EMy2FsaTOhCghbyqxRomZXpeCvoI
	 m3443zy5g8K0pNBJ3Ks5H6Q10zcOM6rIZQ3eySQDyXdDamhnjbdRY4d8mdp8RM1Qdnk/I
	 MAv4KzF/kYnSlBsc6CrLwZasTZtFgF8wo+NYdl1nxLsBmjCy/M+0+RLgI9Ts8AXtGjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A63Qe5rBxlT8svNCa9pqyJ7MLBe6teE9sVap0GFgU1A=;
	b=JrvN4VfjfPqdGU1s+Xn3MDhYUdTIxILXC99y5GIFpMnqdl8s2rSil90OqdIFekRMpFsq
	 rIYeHuiNtmTRbQPO4lJ9oLE706svXHeRI0ZXE4dBD3ZQKGYrSIIXt1TpQ1eoGTKZVk6cp
	 kIT8jkS//QTEbTsK4Y/g+fCjrCvJjSn4OZ9z6Cruxb+2e37wx2qjDPD3C64M+MOw9ycv6
	 bt8mfP6dmOVrnkDSYgWWmHFehyiJMTvUeQPNhQr+ApvhSX5dcLY+G8GHmn61e7aZ6G9F5
	 qmBMR99+/bPpnGwdmrlYcs5nE6vIKbdbQEby4yUzS8EBpRjdz9KZRVmHekvuuBVcyYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfjxWb4A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C11606A693;
	Sat, 19 Dec 2026 13:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfjxWb4A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8191F000DB;
	Sat, 19 Dec 2026 13:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687740;
	bh=A63Qe5rBxlT8svNCa9pqyJ7MLBe6teE9sVap0GFgU1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TfjxWb4ARfv4Nv7VXSIyPDZv4RJXJWDllf3KvBk5T/wJyrLY96pLLytjM1UR9FXDf
	 5imo++7JT/NJILXgDgnp6sRxZwcPAjvSgRF3ADcNTycHCz6PS0PAVt79Rhy+dv0/kl
	 jfQK4BDCC+oI/RoSSirG1pmg305sTsSAVFMe01RPEE4eyNsuXWklFE311Pw2AGgHpC
	 GPlIBOagorXVPocWmJAR5uXAychC7yO/SFGZBoiOhIuWoBYx0ga1bbZOOmzvJgMkXT
	 jzB5yxgwH8Bq+TfSet+SQJp1yp8OqnKhf+grcTIZX8YE/RteI6PRPjs9L+Wt2OPSLE
	 6+xwJr3XAA36g==
Message-ID: <sashiko-outbox-279498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 12/15] net/mlx5e: Receive into AF_XDP memory
 providers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-13-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
 <20261218133846.1145413-13-bjorn@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] net/mlx5e: missing AF_XDP memory provider guards for PTP and
  HTB enable
- [High] net/mlx5e: devlink eswitch switchdev change causes xsk_mp UAF
  on unbind
- [Medium] net/mlx5e: linear MPWQE prefetch disabled for AF_XDP memory
  provider queues
--

commit 1e5134d4d7186376770b3e08d47d5c277f03e5f7
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

net/mlx5e: Receive into AF_XDP memory providers

This commit enables AF_XDP memory providers on mlx5e striding RQs with
an XDP program, allows single-channel queue restarts with XDP active,
and refuses cyclic RQ switches or RQ growth on a down device while a
provider is bound.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/=
net/ethernet/mellanox/mlx5/core/en_main.c
> index 23e4f440e9651..e3d751c19d4d3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -1012,6 +1012,13 @@ static int mlx5e_alloc_rq(struct mlx5e_params *par=
ams,
> =20
>  		pp_params.order     =3D pool_order;
>  		pp_params.flags     =3D PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV;
> +		/* Trap and PTP RQs use queue 0 too, without a program. A
> +		 * cyclic RQ posts whole bulks only, and would spin in NAPI
> +		 * on a short FILL ring.
> +		 */
> +		if (params->xdp_prog &&
> +		    rq->wq_type =3D=3D MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ)
> +			pp_params.flags |=3D PP_FLAG_ALLOW_XSK_NETMEM;
>  		pp_params.pool_size =3D pool_size;
>  		pp_params.nid       =3D node;
>  		pp_params.dev       =3D rq->pdev;

[Severity: High]
Can changing the devlink eswitch mode to switchdev cause a use-after-free
of struct xsk_mp when an AF_XDP memory provider is bound to a queue other
than queue 0?

mlx5_devlink_eswitch_mode_set() does not reject active memory providers.
Switching to switchdev calls mlx5e_netdev_change_profile() ->
mlx5e_build_rep_params(), which resets num_channels to 1 and shrinks
netdev->real_num_rx_queues to 1 without clearing dev->_rx[q].mp_params
for q >=3D 1.

When the socket closes, xsk_mp_unbind() calls netif_mp_close_rxq(), which
hits WARN_ON_ONCE(rxq_idx >=3D dev->real_num_rx_queues) and returns -EINVAL
without clearing mp_params.  xsk_mp_unbind() then calls netif_close() and
frees struct xsk_mp via xsk_mp_detach(), leaving a dangling mp_priv
pointer in dev->_rx[q].mp_params.

Once real_num_rx_queues is raised above q (via ethtool -L or switching
back to legacy mode), reopening queue q with XDP (mlx5e_alloc_rq() ->
page_pool_create() -> xsk_mp_init()) or unregistering the netdev
dereferences the freed struct xsk_mp.  This also contradicts the commit
message note that an eswitch mode change merely leaves the queue on
system pages.  Rejecting eswitch mode changes when dev_has_xsk_mp() is
true would avoid this.

[ ... ]

> @@ -5950,10 +6002,9 @@ static int mlx5e_queue_mem_alloc(struct net_device=
 *dev,
> =20
>  	if (MLX5E_GET_PFLAG(&chs->params, MLX5E_PFLAG_TX_PORT_TS) ||
>  	    chs->params.ptp_rx   ||
> -	    chs->params.xdp_prog ||
>  	    priv->htb) {
>  		netdev_err(priv->netdev,
> -			   "Cloning channels with Port/rx PTP, XDP or HTB is not supported\n"=
);
> +			   "Cloning channels with Port/rx PTP or HTB is not supported\n");
>  		err =3D -EOPNOTSUPP;
>  		goto unlock;
>  	}

[Severity: High]
Can enabling PTP RX, TX port timestamps, or HTB offload while an AF_XDP
memory provider is bound break unbind and bring down the interface?

mlx5e_queue_mem_alloc() rejects single-channel cloning with -EOPNOTSUPP
when MLX5E_PFLAG_TX_PORT_TS, ptp_rx, or priv->htb is active, but the
paths that enable them (mlx5e_hwstamp_config_ptp_rx(),
mlx5e_modify_rx_cqe_compression_locked(), set_pflag_tx_port_ts(), and
mlx5e_htb_setup_tc() for TC_HTB_CREATE) reopen channels via
mlx5e_safe_switch_params() without checking mlx5e_xsk_mp_busy().

When the AF_XDP socket later closes, xsk_mp_unbind() ->
netif_mp_close_rxq() -> mlx5e_queue_mem_alloc() returns -EOPNOTSUPP,
hitting WARN_ON(err) in __netif_mp_close_rxq() and causing
xsk_mp_unbind() to shut down the interface via netif_close().

Enabling ptp_rx while queue 0 has an AF_XDP memory provider also causes
mlx5e_ptp_activate_channel() to overwrite dev->_rx[0].napi with the PTP
NAPI, stalling AF_XDP RX FILL ring wakeups on queue 0.  Guarding these
enable paths with a provider check (accounting for mlx5e_setup_tc()
holding rtnl_lock() rather than netdev_lock_ops()) would prevent both.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_rx.c
> index d056dca605ce0..b561375468137 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c

[ ... ]

> @@ -2146,7 +2146,7 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq =
*rq, struct mlx5e_mpw_info *w
>  static void mlx5e_mpwrq_linear_prefetch(struct mlx5e_rq *rq,
>  					struct mlx5e_mpw_info *wi,
>  					u32 head_offset, u32 page_idx,
> -					u16 cqe_bcnt)
> +					u16 headroom, u16 cqe_bcnt)
>  {
>  	struct mlx5e_frag_page *frag_page;
>  	void *va;
> @@ -2160,10 +2160,10 @@ static void mlx5e_mpwrq_linear_prefetch(struct ml=
x5e_rq *rq,
>  	frag_page =3D &wi->alloc_units.frag_pages[page_idx];
>  	va =3D netmem_address(frag_page->netmem) + head_offset;
>  	prefetch(netmem_to_page(frag_page->netmem));
> -	net_prefetch(va + rq->buff.headroom);
> +	net_prefetch(va + headroom);
>  	/* with XDP the packet may not become an skb */
>  	if (!rcu_access_pointer(rq->xdp_prog))
> -		prefetchw(va + SKB_DATA_ALIGN(rq->buff.headroom + cqe_bcnt));
> +		prefetchw(va + SKB_DATA_ALIGN(headroom + cqe_bcnt));
>  }
> =20
>  static struct sk_buff *
> @@ -2186,9 +2186,15 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *r=
q, struct mlx5e_mpw_info *wi,
>  		return NULL;
>  	}
> =20
> -	mlx5e_mpwrq_linear_prefetch(rq, wi, head_offset, page_idx, cqe_bcnt);
> +	/* Buffers of an AF_XDP memory provider have no struct page, which the
> +	 * prefetch ahead takes
> +	 */
> +	if (!static_branch_unlikely(&xsk_mp_key) ||
> +	    !rq->xdp_rxq.xsk_area)
> +		mlx5e_mpwrq_linear_prefetch(rq, wi, head_offset, page_idx,
> +					    rx_headroom, cqe_bcnt);
> =20
> -	va             =3D netmem_address(frag_page->netmem) + head_offset;
> +	va             =3D xdp_netmem_address(frag_page->netmem) + head_offset;
>  	data           =3D va + rx_headroom;
>  	frag_size      =3D MLX5_SKB_FRAG_SZ(rx_headroom + cqe_bcnt);

[Severity: Medium]
Does skipping mlx5e_mpwrq_linear_prefetch() here drop the 4-stride-ahead
prefetch on AF_XDP memory provider queues unnecessarily?

The only struct page dependencies in mlx5e_mpwrq_linear_prefetch() are
netmem_address() and netmem_to_page().  Using xdp_netmem_address() and
netmem_to_nmdesc() handles both struct page and struct net_iov (where
desc sits at offset 0) without triggering netmem_to_page()'s
WARN_ON_ONCE, and rq->xdp_prog is always set on these queues so the
skb_shared_info prefetchw() is already skipped.

As shown in commit c8324f589658 ("net/mlx5e: Prefetch the packet a few
strides ahead in the linear MPWQE path"), this prefetch cuts XDP_DROP
NAPI cycles per packet by 32% on non-DDIO CPUs by hiding packet-header
DRAM misses.  Updating mlx5e_mpwrq_linear_prefetch() directly also
avoids the per-packet rq->xdp_rxq.xsk_area check on non-provider queues
whenever xsk_mp_key is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org?part=3D12
