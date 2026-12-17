Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510665;
	b=EEx1OKTbW1ELHJbUiuz1Z9xZOgW+K6rO5h9oxXr2jGFVZX8ddx8XmxnftiFj6rBjev/L
	 A/JLs2DJmhr/CFkaoymfSM/YCBJv2bXDqKZYkEo62KQxbSj1IYqUgPqaLq/AbBc9KE93l
	 Xo9sT5W+lsnogcEOoAofHko6zgvDOoLgunuQPg7Sba65neifa/1oDXjjXZTRl9o+p1WH2
	 e32M5+QZt4yYHTCScqE8m8GeO0bzXEJR08UY4/Ov1XZ5zO+SOLrh/mIcawPn+PkfLQPtJ
	 PI3+vqtHqlZ1Rhk3H1H6slwJi/B5wd5IedCA3pNCDx5Uu9V+upt8B6d/1PMiT7p8BrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510665;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aOiaousqF4xiNBxLmeQ9yav3Z1we8+Ewp8YjpnWueIY=;
	b=h6U6hZEgic5tG65kJN/yV20bk8DtbsRFl7KBbAdEodgE7Wom4Zca/iw0LbPq2Kq2rTK3
	 C+uDF0UilTPIIZ50X3wt4fhsymx0bH6W0+D46cowldfNvmrGIIjue8LF2EcQBHmh3wqLK
	 hATDX+y2PHizggg5yXNFgYlUY1QUt28syqpC4OFLaL62wLCECgPJ0VAwit7ksl4vjUtYX
	 w07Q9c7mw2ZKXzAu5KV1zRLIYFBaSnwMRIxjgOyg7LucUXJ2gCzgFGOEBv9SiCkZEyq31
	 na+bQyhPcQjD7nHjxrD+gxZkmtfFOaSQUq1EJv7mVtHaUduAy8ymTqzU7acVjg29a2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B64O0jOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C310606A31D;
	Thu, 17 Dec 2026 12:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B64O0jOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051601F00936;
	Thu, 17 Dec 2026 12:31:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510664;
	bh=aOiaousqF4xiNBxLmeQ9yav3Z1we8+Ewp8YjpnWueIY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B64O0jOmfScU4jZrA0BUnjNyxI0DPQ/lHh3SN1AehoeawS30wNRuhduohuUoeSF1m
	 FV5p2E06B2MyWoBip4UoSefosKziCb8vIZjEQ9TzqG+xv60B/eZtcsOYtB7Ao5wAV/
	 pBzG4XECUAE6WaqXGdz1YXWk0iGNzhe/wD2lyVhMtfY2BabMsSaJ9xG/pXvF5xvKC8
	 GD6/R9cfzq38cyOwnoN4GoxrJE66sJHpfcpvROfh1bl9DhfqH71g9WbJflxqlkSl7i
	 LWbFVg1YbR6A2aDCHc6TGgvKTyFAKwfuisHxXIydSnul3GD+YNFHZW6lnKfEvyG3YU
	 8Qc0Vkhjc7tHQ==
Subject: Re: [PATCH net] net/mlx5e: Keep rx_page_size when reopening channels
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, cratiu@nvidia.com, dtatulea@nvidia.com,
 linux-rdma@vger.kernel.org
Date: Thu, 17 Dec 2026 12:31:03 +0000
Message-ID: <179751066351.3147.2428024595471394487@kernel.org>
In-Reply-To: <20261216114211.1482684-1-bjorn@kernel.org>
References: <20261216114211.1482684-1-bjorn@kernel.org>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/mlx5e: mlx5e_open_channels() passes high-order qcfg to
  non-SHAMPO RQs

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  widens it.

--

net/mlx5e: Keep rx_page_size when reopening channels

The commit changes mlx5e_open_channels() so that RX queues with an
unreadable memory provider bound are opened with that queue's
netdev_queue_config instead of NULL. A full channel reopen then keeps the
provider's larger rx_page_size (for example a 16K io_uring zcrx queue),
where previously the reopen would fail. Other channels keep the default
page size.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 30f1eaba06a11..8b762d7043c13 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -2981,12 +2981,19 @@ int mlx5e_open_channels(struct mlx5e_priv *priv,
>  		goto err_out;
>  
>  	for (i = 0; i < chs->num; i++) {
> +		struct netdev_queue_config qcfg, *q = NULL;
>  		struct xsk_buff_pool *xsk_pool = NULL;
>  
>  		if (chs->params.xdp_prog)
>  			xsk_pool = mlx5e_xsk_get_pool(&chs->params, chs->params.xsk, i);
>  
> -		err = mlx5e_open_channel(priv, i, &chs->params, NULL,
> +		/* A memory provider may ask for larger pages */
> +		if (netif_rxq_has_unreadable_mp(priv->netdev, i)) {
> +			netdev_queue_config(priv->netdev, i, &qcfg);
> +			q = &qcfg;
> +		}
> +
> +		err = mlx5e_open_channel(priv, i, &chs->params, q,
>  					 xsk_pool, &chs->c[i]);

[Severity: Medium]
Is it intended that the queue config is passed here even when the
channel won't run with SHAMPO?

The check only looks at netif_rxq_has_unreadable_mp(), not at
chs->params.packet_merge.type. HW-GRO can be turned off while a zcrx
queue with a large rx_buf_len is still bound, for example:

- ethtool -K rx off, since netdev_fix_features() drops NETIF_F_GRO_HW
  when RXCSUM is cleared
- ethtool -K rx-fcs on, which also drops NETIF_F_GRO_HW
- switching the eswitch to switchdev mode, where the uplink rep is
  opened through mlx5e_open() with MLX5E_PACKET_MERGE_NONE

In each case the reopen now reaches mlx5e_alloc_rq() with a qcfg whose
rx_page_size is 16K..128K, but mlx5e_open_rq() leaves
MLX5E_RQ_STATE_SHAMPO clear. mlx5e_alloc_rq() still takes
rq->mpwqe.page_shift from mlx5e_mpwrq_page_shift(), so
mlx5e_alloc_mpwqe_rq_drop_page() allocates a high-order drop page and
pool_order becomes 2..5. PP_FLAG_ALLOW_UNREADABLE_NETMEM is only set
for SHAMPO, so page_pool_init() leaves pool->mp_ops NULL and accepts
the order since it is below MAX_PAGE_ORDER.

The result is an ordinary buddy-allocator page pool of high-order pages
on a non-SHAMPO, non-zero-copy RQ. df5135fced85 only meant to allow
high-order pages for SHAMPO zero-copy. NAPI refill then goes through
__page_pool_alloc_page_order() one page at a time with GFP_ATOMIC, so
under fragmentation the RQ can fail to refill and drop packets.

Before this patch these reopens passed a NULL qcfg, so page_shift
stayed at PAGE_SHIFT and the pool was order 0.

Should the netdev_queue_config() call be limited to channels where
packet_merge.type is MLX5E_PACKET_MERGE_SHAMPO? Or would you rather
refuse disabling HW-GRO while a memory provider is bound, so this
configuration can't be reached at all?

[Severity: High]
This patch didn't introduce this issue, but it makes it reachable for
more setups. Can a zcrx queue end up in a state where it can't be unbound
cleanly?

The per-queue restart path refuses several configurations:

drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_queue_mem_alloc() {
    ...
	if (MLX5E_GET_PFLAG(&chs->params, MLX5E_PFLAG_TX_PORT_TS) ||
	    chs->params.ptp_rx   ||
	    chs->params.xdp_prog ||
	    priv->htb) {
		...
		err = -EOPNOTSUPP;
		goto unlock;
	}
    ...
}

mlx5e_open_channels() has no such check. With this change, a full
reopen keeps a >4K provider queue under any params. For example, enabling
rx PTP after binding a zcrx queue goes through:

mlx5e_hwstamp_config_ptp_rx()
  mlx5e_safe_switch_params(..., reset=true)
    mlx5e_open_channels()

Setting the tx_port_ts private flag also reopens the channels. Before
this patch that reopen failed for >4K providers, because io_pp_zc_init()
rejects an order-0 pool. Now it succeeds.

When the zcrx instance is closed later:

io_close_queue()
  netif_mp_close_rxq()
    __netif_mp_close_rxq()
      memset(&rxq->mp_params, 0, ...)
      netdev_rx_queue_reconfig()
        mlx5e_queue_mem_alloc()   -> -EOPNOTSUPP

so this fires:

	WARN_ON(err && err != -ENETDOWN);

The old channel stays installed, and its page pool is still backed by
the io_uring provider. io_close_queue() then unmaps the areas anyway:

		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);

		scoped_guard(mutex, &ifq->pp_lock)
			io_zcrx_unmap_areas(ifq);

Could the hardware RQ keep DMAing into buffers from those areas after
their mappings are torn down and the niov DMA addresses are zeroed?

The same sequence was already reachable with 4K zcrx queues, since their
full reopen already succeeded. With HTB, unbind fails whatever the page
size. This patch extends it to providers with larger pages, which until
now the reopen failure kept out of this state.

Should the two paths match? One option is for mlx5e_queue_mem_alloc() to
accept the PTP/HTB configurations that a full reopen allows. Another is
to refuse PTP, tx_port_ts and HTB changes while a memory provider is
bound.

>  		if (err)
>  			goto err_close_channels;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216114211.1482684-1-bjorn%40kernel.org
