Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850490;
	b=s5xY+2XjDhoEIQ7DLYG2Uf5He5XLjS9oaYiF8gfa54/7uY6nHVjzDr8SkEXCkWiPE0CB
	 I7qJJCFsFlfi8vf4XQoRtE4tNCvdGA4/3Vsh2SnUqmdi8ZCP7EtlkOu4mLW35TMOn2LTh
	 Q5HefsTRMq+A5yP4IhZlOENY9mR4+4rkSeYiG06zwxzJ6g/CZcezOb0+A4vkZ5bt62blU
	 IgN+GJ1DZ71ZYCWp3bcbynPoNqKPbq7xtvJFQWXIDrnDZpAjFLdwVcl55J+WdGYhaIhu9
	 r9MXiTP6rRkZAJFH3MWn9OPV7C9jtEElH5pgbqqUIp0ggdvkle7mQOIjmtbl8waCSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pl9t+OIO96h5Y/LUD+RgiUJMRWZ/EM6XjRKHEowgv1M=;
	b=0O/5pwhGaKiluCyLl4DzJehdIh7OUwzMCO6fxbyfj84Q4H+usI86QhkW7brEu/Ki4zW2
	 Dh6jkMC43EqSsWDF3ZR3ijjZ++OtOpCspjr+G4wslnKwr12eFnJ0MxH7u36lZM8KiXWPd
	 myHnNbiKdKhAlwDlywcfBjjsKLZ5o2sqab231bbNzAMdKJG+dzxfNLq5pQaBc/Rr+rLPc
	 E7j1WGJf2z8+I9Y9n01SSTHMzu2qOEYt5nzVVUv1aJWksL2eM0CAtK3gg29sHppThz9Jn
	 72GApKami92WXzYrKji/xWYOQDCoI69N7DvYrxnfN9hkXrNhO7DCh0fnkeCUgnQVhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLgusBze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE94606A31A;
	Mon, 21 Dec 2026 10:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLgusBze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF7DC1F000D9;
	Mon, 21 Dec 2026 10:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850490;
	bh=Pl9t+OIO96h5Y/LUD+RgiUJMRWZ/EM6XjRKHEowgv1M=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bLgusBzesTnRdlaehOoIEngRySdjMGr62EZ7KGARkAY/rXX31PPE5g9/baYaJt+Rt
	 dVV16BGm2n/xZiTpA3GMMcGMts8e1iui7YmjxvNUnCld81EKsus+1FFQEexMkmFhLc
	 AQm1JxCSSSshZzXYRw2pyErJqAchsVrt6uVVlxUUPjxKvZQW2lbCI6KqhvEJpFmI/+
	 arNh0B4fFi6k2a7Pi64xuHGDI0KgM1La/30FvQtJmDubYbKW+1gAvWD7IkbWuRvRmn
	 c3Jf1wl+EA3t+ZYOW0/eAH5rc3+tYKQCdTITHiM04whaKA5kiOOIMQVO/9QUTsoY03
	 ZQVqajfzausSQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com,
 leon@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, cratiu@nvidia.com,
 linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: Keep rx_page_size when reopening channels
In-Reply-To: <ayVQmIXBBnhXgJZA@dtatulea-c5.nvidia.com>
References: <20261216114211.1482684-1-bjorn@kernel.org>
 <179751066351.3147.2428024595471394487@kernel.org>
 <87h5gcovkv.fsf@all.your.base.are.belong.to.us>
 <ayVQmIXBBnhXgJZA@dtatulea-c5.nvidia.com>
Date: Mon, 21 Dec 2026 11:54:47 +0100
Message-ID: <875wwmoqdk.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On Thu, Dec 17, 2026 at 03:01:04PM +0100, Bj=C3=B6rn T=C3=B6pel wrote:
>> netdev-bot+sashiko@kernel.org writes:
>> > [Severity: Medium]
>> > Is it intended that the queue config is passed here even when the
>> > channel won't run with SHAMPO?
>> >
>> > The check only looks at netif_rxq_has_unreadable_mp(), not at
>> > chs->params.packet_merge.type. HW-GRO can be turned off while a zcrx
>> > queue with a large rx_buf_len is still bound, for example:
>> >
>> > - ethtool -K rx off, since netdev_fix_features() drops NETIF_F_GRO_HW
>> >   when RXCSUM is cleared
>> > - ethtool -K rx-fcs on, which also drops NETIF_F_GRO_HW
>> > - switching the eswitch to switchdev mode, where the uplink rep is
>> >   opened through mlx5e_open() with MLX5E_PACKET_MERGE_NONE
>> >
>> > In each case the reopen now reaches mlx5e_alloc_rq() with a qcfg whose
>> > rx_page_size is 16K..128K, but mlx5e_open_rq() leaves
>> > MLX5E_RQ_STATE_SHAMPO clear. mlx5e_alloc_rq() still takes
>> > rq->mpwqe.page_shift from mlx5e_mpwrq_page_shift(), so
>> > mlx5e_alloc_mpwqe_rq_drop_page() allocates a high-order drop page and
>> > pool_order becomes 2..5. PP_FLAG_ALLOW_UNREADABLE_NETMEM is only set
>> > for SHAMPO, so page_pool_init() leaves pool->mp_ops NULL and accepts
>> > the order since it is below MAX_PAGE_ORDER.
>> >
>> > The result is an ordinary buddy-allocator page pool of high-order pages
>> > on a non-SHAMPO, non-zero-copy RQ. df5135fced85 only meant to allow
>> > high-order pages for SHAMPO zero-copy. NAPI refill then goes through
>> > __page_pool_alloc_page_order() one page at a time with GFP_ATOMIC, so
>> > under fragmentation the RQ can fail to refill and drop packets.
>> >
>> > Before this patch these reopens passed a NULL qcfg, so page_shift
>> > stayed at PAGE_SHIFT and the pool was order 0.
>> >
>> > Should the netdev_queue_config() call be limited to channels where
>> > packet_merge.type is MLX5E_PACKET_MERGE_SHAMPO? Or would you rather
>> > refuse disabling HW-GRO while a memory provider is bound, so this
>> > configuration can't be reached at all?
>>=20
>> Hmm, good point. Limiting this to SHAMPO would be the smallest change,
>> but does it even make sense to allow disabling SHAMPO while a memory
>> provider is bound? We'd end up with a provider that's still bound but no
>> longer used by the RQ.
>>=20
>> I'd like the mlx5 folks to chime in here. What's the intended behavior?
>>=20
> Checking it in mlx5e_open_channels() is indeed just patching things up.
>
> How about another patch in mlx5e_fix_features() to prevent turning
> NETIF_F_RXCSUM and NETIF_F_RXFCS off when ETHTOOL_TCP_DATA_SPLIT_ENABLED
> is on? We already don't allow turning HW-GRO off there.

Thanks, Dragos! I'll try that in the next version.

> Also, why call netdev_queue_config() only for unreadable MPs? I'd call
> it all the time.

Ok! (Modulo representors and IPoIB that has no queue_mgmt_ops)

> It would be good though if netdev_queue_config() would forward the error
> from __netdev_queue_config().

Without validation, __netdev_queue_config() can't fail, so there is
nothing to forward today. ...and returning a validation error needs an
API change, so that's for net-next.

> Switchdev needs a different fix.

ACK!

>> > [Severity: High]
>> > This patch didn't introduce this issue, but it makes it reachable for
>> > more setups. Can a zcrx queue end up in a state where it can't be unbo=
und
>> > cleanly?
>> >
>> > The per-queue restart path refuses several configurations:
>> >
>> > drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_queue_mem_allo=
c() {
>> >     ...
>> > 	if (MLX5E_GET_PFLAG(&chs->params, MLX5E_PFLAG_TX_PORT_TS) ||
>> > 	    chs->params.ptp_rx   ||
>> > 	    chs->params.xdp_prog ||
>> > 	    priv->htb) {
>> > 		...
>> > 		err =3D -EOPNOTSUPP;
>> > 		goto unlock;
>> > 	}
>> >     ...
>> > }
>> >
>> > mlx5e_open_channels() has no such check. With this change, a full
>> > reopen keeps a >4K provider queue under any params. For example, enabl=
ing
>> > rx PTP after binding a zcrx queue goes through:
>> >
>> > mlx5e_hwstamp_config_ptp_rx()
>> >   mlx5e_safe_switch_params(..., reset=3Dtrue)
>> >     mlx5e_open_channels()
>> >
>> > Setting the tx_port_ts private flag also reopens the channels. Before
>> > this patch that reopen failed for >4K providers, because io_pp_zc_init=
()
>> > rejects an order-0 pool. Now it succeeds.
>> >
>> > When the zcrx instance is closed later:
>> >
>> > io_close_queue()
>> >   netif_mp_close_rxq()
>> >     __netif_mp_close_rxq()
>> >       memset(&rxq->mp_params, 0, ...)
>> >       netdev_rx_queue_reconfig()
>> >         mlx5e_queue_mem_alloc()   -> -EOPNOTSUPP
>> >
>> > so this fires:
>> >
>> > 	WARN_ON(err && err !=3D -ENETDOWN);
>> >
>> > The old channel stays installed, and its page pool is still backed by
>> > the io_uring provider. io_close_queue() then unmaps the areas anyway:
>> >
>> > 		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);
>> >
>> > 		scoped_guard(mutex, &ifq->pp_lock)
>> > 			io_zcrx_unmap_areas(ifq);
>> >
>> > Could the hardware RQ keep DMAing into buffers from those areas after
>> > their mappings are torn down and the niov DMA addresses are zeroed?
>> >
>> > The same sequence was already reachable with 4K zcrx queues, since the=
ir
>> > full reopen already succeeded. With HTB, unbind fails whatever the page
>> > size. This patch extends it to providers with larger pages, which until
>> > now the reopen failure kept out of this state.
>> >
>> > Should the two paths match? One option is for mlx5e_queue_mem_alloc() =
to
>> > accept the PTP/HTB configurations that a full reopen allows. Another is
>> > to refuse PTP, tx_port_ts and HTB changes while a memory provider is
>> > bound.
>>=20
>> Funny you should mention this. :D An internal Sashiko found this, and
>> have patch that does the latter. I've reproduced the unbind issue with
>> devmem on ConnectX-7. See below.
>>=20
>> This is an existing issue, but you're right that this patch makes it
>> reachable with larger pages as well.
>>=20
>> Again, I'd appreciate some input from the mlx5 folks here. Would you
>> prefer refusing these configuration changes while a provider is bound,
>> or lifting the restrictions on queue restarts?
>>=20
> Checked the patch . Looks good to my vacation brain. I don't like the
> fact that we have to patch the driver in all those places. But that
> seems to be the best approach. Needs a more thorough review though.

Thanks for having a look! I'll post it as a separate patch.


Bj=C3=B6rn

pw-bot: cr
