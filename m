Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516067;
	b=1uXkNk988bcte27NINw5p3Tc0vagPgOEgwRVWAwtIhy47X+o4nawB2bKcF7tBZInKiY7
	 xnM+ieNvCjJkaVGt37q6O0gstZtjLEFWRCC4aXmgTJ+m4ES/Gn7mo4zd/HchM5VBzg4ZP
	 O0VsFMuyQ+szGRnWCxpmQ92IHEPZb5qc6tNjoRkcDpWAD8NsPonFUJCXa4sG8BnrtGqEn
	 p8bc/vJWMm5yQEXinrEA1odHC/i42DucggNSixtbXTrL4rNAKK7yd1SyCHSHd+rI6CwKS
	 /qqPDtkQTfvFcVvYG2HnPTtQhh4OkaGRY7kvBdC6NN5Fwgf4LCyE4lEYbdg5ywTp1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jckYjvC5Ag6P1cTLc+1HrHH8J9FhmxuAMjBn6thgzCU=;
	b=0UqlQAbYEgdhXeyexxrWjm+/fiblCAIeZafIETwy2sHbxsCpYixoenfrTaFcFJf0WAUf
	 583UKr6jjx32ywGjrZcJnwgC0f/c22bJ36LzQowxikzcmXNQUfDF5Vvt9rMddTorRJ2yd
	 R+MsyWeQdRZKHiN/Z/TjPRcfJOw1TRiBXsQQH1LgG0q0h5wY0RDROTA6tjo/LHENNjVTV
	 uqNGN2HvZmJIGMEneurvvf49s0uA+pAsBJfI3t1WKbqFqjIfzhjOeWrHBJcCHeh62e+wz
	 4UmD3YaJxG195z7c4Pmf0ZAcPMBPwOv8kh68i/K4krBkVymEUTUEHEeSj5pcWDUCftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diZYkoYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913EA606A690;
	Thu, 17 Dec 2026 14:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diZYkoYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4DE51F0156D;
	Thu, 17 Dec 2026 14:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516067;
	bh=jckYjvC5Ag6P1cTLc+1HrHH8J9FhmxuAMjBn6thgzCU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=diZYkoYVX88tQEjNgSnn7Z7E53NHaGVOQ6aji+s+qPGaCyIIYi2QrbP6LcVc1b9N3
	 XBsPYAmH0D3eu7mGiHERk2Ontcg6+JPJOh3e/FtjkwsZYy0YypiNOg0vNfxdXvGbAV
	 2cZ5YTdRY5XT3E+u28URdh9NiiXWwrdlYW5tfYdHl9E6wuR7V1v9sGV+0H0OResE5/
	 2i5zyKM8BHc5DYEsV7vi7ixtwxW22PUhoi5X/hvujENFrRIuD8B49ZDLulgfirnKcn
	 8mEa9JaPFUs+s2kwzOX8w90r1XU36wGRh2eRaof1z5+QjP0xApHuup5yUWpkq6gPzS
	 t/tDHAqLuEGqA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com,
 leon@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, cratiu@nvidia.com,
 dtatulea@nvidia.com, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: Keep rx_page_size when reopening channels
In-Reply-To: <179751066351.3147.2428024595471394487@kernel.org>
References: <20261216114211.1482684-1-bjorn@kernel.org>
 <179751066351.3147.2428024595471394487@kernel.org>
Date: Thu, 17 Dec 2026 15:01:04 +0100
Message-ID: <87h5gcovkv.fsf@all.your.base.are.belong.to.us>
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

netdev-bot+sashiko@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] net/mlx5e: mlx5e_open_channels() passes high-order qcfg to
>   non-SHAMPO RQs
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch
>   widens it.
>
> --
>
> net/mlx5e: Keep rx_page_size when reopening channels
>
> The commit changes mlx5e_open_channels() so that RX queues with an
> unreadable memory provider bound are opened with that queue's
> netdev_queue_config instead of NULL. A full channel reopen then keeps the
> provider's larger rx_page_size (for example a 16K io_uring zcrx queue),
> where previously the reopen would fail. Other channels keep the default
> page size.
>
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers=
/net/ethernet/mellanox/mlx5/core/en_main.c
>> index 30f1eaba06a11..8b762d7043c13 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> @@ -2981,12 +2981,19 @@ int mlx5e_open_channels(struct mlx5e_priv *priv,
>>  		goto err_out;
>>=20=20
>>  	for (i =3D 0; i < chs->num; i++) {
>> +		struct netdev_queue_config qcfg, *q =3D NULL;
>>  		struct xsk_buff_pool *xsk_pool =3D NULL;
>>=20=20
>>  		if (chs->params.xdp_prog)
>>  			xsk_pool =3D mlx5e_xsk_get_pool(&chs->params, chs->params.xsk, i);
>>=20=20
>> -		err =3D mlx5e_open_channel(priv, i, &chs->params, NULL,
>> +		/* A memory provider may ask for larger pages */
>> +		if (netif_rxq_has_unreadable_mp(priv->netdev, i)) {
>> +			netdev_queue_config(priv->netdev, i, &qcfg);
>> +			q =3D &qcfg;
>> +		}
>> +
>> +		err =3D mlx5e_open_channel(priv, i, &chs->params, q,
>>  					 xsk_pool, &chs->c[i]);
>
> [Severity: Medium]
> Is it intended that the queue config is passed here even when the
> channel won't run with SHAMPO?
>
> The check only looks at netif_rxq_has_unreadable_mp(), not at
> chs->params.packet_merge.type. HW-GRO can be turned off while a zcrx
> queue with a large rx_buf_len is still bound, for example:
>
> - ethtool -K rx off, since netdev_fix_features() drops NETIF_F_GRO_HW
>   when RXCSUM is cleared
> - ethtool -K rx-fcs on, which also drops NETIF_F_GRO_HW
> - switching the eswitch to switchdev mode, where the uplink rep is
>   opened through mlx5e_open() with MLX5E_PACKET_MERGE_NONE
>
> In each case the reopen now reaches mlx5e_alloc_rq() with a qcfg whose
> rx_page_size is 16K..128K, but mlx5e_open_rq() leaves
> MLX5E_RQ_STATE_SHAMPO clear. mlx5e_alloc_rq() still takes
> rq->mpwqe.page_shift from mlx5e_mpwrq_page_shift(), so
> mlx5e_alloc_mpwqe_rq_drop_page() allocates a high-order drop page and
> pool_order becomes 2..5. PP_FLAG_ALLOW_UNREADABLE_NETMEM is only set
> for SHAMPO, so page_pool_init() leaves pool->mp_ops NULL and accepts
> the order since it is below MAX_PAGE_ORDER.
>
> The result is an ordinary buddy-allocator page pool of high-order pages
> on a non-SHAMPO, non-zero-copy RQ. df5135fced85 only meant to allow
> high-order pages for SHAMPO zero-copy. NAPI refill then goes through
> __page_pool_alloc_page_order() one page at a time with GFP_ATOMIC, so
> under fragmentation the RQ can fail to refill and drop packets.
>
> Before this patch these reopens passed a NULL qcfg, so page_shift
> stayed at PAGE_SHIFT and the pool was order 0.
>
> Should the netdev_queue_config() call be limited to channels where
> packet_merge.type is MLX5E_PACKET_MERGE_SHAMPO? Or would you rather
> refuse disabling HW-GRO while a memory provider is bound, so this
> configuration can't be reached at all?

Hmm, good point. Limiting this to SHAMPO would be the smallest change,
but does it even make sense to allow disabling SHAMPO while a memory
provider is bound? We'd end up with a provider that's still bound but no
longer used by the RQ.

I'd like the mlx5 folks to chime in here. What's the intended behavior?

>
> [Severity: High]
> This patch didn't introduce this issue, but it makes it reachable for
> more setups. Can a zcrx queue end up in a state where it can't be unbound
> cleanly?
>
> The per-queue restart path refuses several configurations:
>
> drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_queue_mem_alloc()=
 {
>     ...
> 	if (MLX5E_GET_PFLAG(&chs->params, MLX5E_PFLAG_TX_PORT_TS) ||
> 	    chs->params.ptp_rx   ||
> 	    chs->params.xdp_prog ||
> 	    priv->htb) {
> 		...
> 		err =3D -EOPNOTSUPP;
> 		goto unlock;
> 	}
>     ...
> }
>
> mlx5e_open_channels() has no such check. With this change, a full
> reopen keeps a >4K provider queue under any params. For example, enabling
> rx PTP after binding a zcrx queue goes through:
>
> mlx5e_hwstamp_config_ptp_rx()
>   mlx5e_safe_switch_params(..., reset=3Dtrue)
>     mlx5e_open_channels()
>
> Setting the tx_port_ts private flag also reopens the channels. Before
> this patch that reopen failed for >4K providers, because io_pp_zc_init()
> rejects an order-0 pool. Now it succeeds.
>
> When the zcrx instance is closed later:
>
> io_close_queue()
>   netif_mp_close_rxq()
>     __netif_mp_close_rxq()
>       memset(&rxq->mp_params, 0, ...)
>       netdev_rx_queue_reconfig()
>         mlx5e_queue_mem_alloc()   -> -EOPNOTSUPP
>
> so this fires:
>
> 	WARN_ON(err && err !=3D -ENETDOWN);
>
> The old channel stays installed, and its page pool is still backed by
> the io_uring provider. io_close_queue() then unmaps the areas anyway:
>
> 		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);
>
> 		scoped_guard(mutex, &ifq->pp_lock)
> 			io_zcrx_unmap_areas(ifq);
>
> Could the hardware RQ keep DMAing into buffers from those areas after
> their mappings are torn down and the niov DMA addresses are zeroed?
>
> The same sequence was already reachable with 4K zcrx queues, since their
> full reopen already succeeded. With HTB, unbind fails whatever the page
> size. This patch extends it to providers with larger pages, which until
> now the reopen failure kept out of this state.
>
> Should the two paths match? One option is for mlx5e_queue_mem_alloc() to
> accept the PTP/HTB configurations that a full reopen allows. Another is
> to refuse PTP, tx_port_ts and HTB changes while a memory provider is
> bound.

Funny you should mention this. :D An internal Sashiko found this, and
have patch that does the latter. I've reproduced the unbind issue with
devmem on ConnectX-7. See below.

This is an existing issue, but you're right that this patch makes it
reachable with larger pages as well.

Again, I'd appreciate some input from the mlx5 folks here. Would you
prefer refusing these configuration changes while a provider is bound,
or lifting the restrictions on queue restarts?


Thanks!
Bj=C3=B6rn


--8<--
From: =3D?UTF-8?q?Bj=3DC3=3DB6rn=3D20T=3DC3=3DB6pel?=3D <bjorn@kernel.org>
Subject: [PATCH net] net/mlx5e: Refuse port timestamps and HTB offload with=
 a
 memory provider

The queue restart that uninstalls a memory provider fails on mlx5
while TX or RX port timestamps or HTB offload are on, as the driver
cannot clone the channels then. All three can be turned on after a
provider was bound. Closing a devmem socket then hits the warning in
__netif_mp_close_rxq(), and the queue keeps receiving into the dmabuf
that user space released. Ordinary TCP flows that land on the queue
fail, recv() returns EFAULT and the peer gets a reset, until the
channels are reopened.

Refuse to turn on TX or RX port timestamps, or to create an offloaded
HTB, with -EBUSY while an RX queue has a memory provider. Turning them
off still works, and a bind with them on already fails cleanly.

RX port timestamps need CQE compression, which mlx5 does not combine
with the HW-GRO that header split needs. Turning off RX checksums
drops HW-GRO while the provider stays bound, though. CQE compression
and an RX time stamp filter, set in either order, then turn them on,
and turning RX checksums back on returns the queue to the provider.

Found while reviewing a later series. Reproduced on ConnectX-7 with
ncdevmem for all three. With this patch they are refused while devmem
is bound, and the unbind leaves the queue receiving normally.

Fixes: b2588ea40ec9 ("net/mlx5e: Implement queue mgmt ops and single channe=
l swap")
---
Reproduced on ConnectX-7 with ncdevmem bound to one RX queue, then

  tx_port_ts:  ethtool --set-priv-flags eth0 tx_port_ts on
  HTB:         tc qdisc replace dev eth0 root handle 1: htb offload
  RX PTP:      ethtool -K eth0 rx off, an RX time stamp filter,
               ethtool --set-priv-flags eth0 rx_cqe_compress on,
               ethtool -K eth0 rx on

and ncdevmem exits. Without this patch all three are accepted, the
unbind warns at net/core/netdev_rx_queue.c:303, a page pool with the
dmabuf stays, and a normal TCP flow to the queue gets EFAULT and a
reset. With it the three fail with EBUSY while devmem is bound, the
unbind does not warn and leaves no dmabuf pool, and normal TCP to the
queue gets all its data.

 drivers/net/ethernet/mellanox/mlx5/core/en.h  |  1 +
 .../net/ethernet/mellanox/mlx5/core/en/qos.c  |  5 ++++
 .../ethernet/mellanox/mlx5/core/en_ethtool.c  | 14 ++++++++++
 .../net/ethernet/mellanox/mlx5/core/en_main.c | 26 +++++++++++++++++--
 4 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en.h b/drivers/net/eth=
ernet/mellanox/mlx5/core/en.h
index a3945195f454..e00716b4e6bc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en.h
@@ -1155,6 +1155,7 @@ int mlx5e_update_tc_and_tx_queues_ctx(struct mlx5e_pr=
iv *priv, void *context);
 void mlx5e_activate_priv_channels(struct mlx5e_priv *priv);
 void mlx5e_deactivate_priv_channels(struct mlx5e_priv *priv);
 int mlx5e_ptp_rx_manage_fs_ctx(struct mlx5e_priv *priv, void *ctx);
+bool mlx5e_mp_bound(struct mlx5e_priv *priv);
=20
 int mlx5e_flush_rq(struct mlx5e_rq *rq, int curr_state);
 void mlx5e_activate_rq(struct mlx5e_rq *rq);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/qos.c b/drivers/net=
/ethernet/mellanox/mlx5/core/en/qos.c
index 3176549eff3e..b29f2618d2c9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/qos.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/qos.c
@@ -405,6 +405,11 @@ int mlx5e_htb_setup_tc(struct mlx5e_priv *priv, struct=
 tc_htb_qopt_offload *htb_
 					   "Missing QoS capabilities. Try disabling SRIOV or use a supported =
device.");
 			return -EOPNOTSUPP;
 		}
+		if (mlx5e_mp_bound(priv)) {
+			NL_SET_ERR_MSG_MOD(htb_qopt->extack,
+					   "HTB offload is not supported while a memory provider is bound");
+			return -EBUSY;
+		}
 		priv->htb =3D mlx5e_htb_alloc();
 		htb =3D priv->htb;
 		if (!htb)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c b/drivers=
/net/ethernet/mellanox/mlx5/core/en_ethtool.c
index 1f534051cdfe..4c5842040917 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
@@ -2248,6 +2248,14 @@ int mlx5e_modify_rx_cqe_compression_locked(struct ml=
x5e_priv *priv, bool new_val
 	if (rx_filter)
 		new_params.ptp_rx =3D new_val;
=20
+	if (new_params.ptp_rx && !priv->channels.params.ptp_rx &&
+	    mlx5e_mp_bound(priv)) {
+		netdev_warn(priv->netdev,
+			    "%s: a memory provider is bound, cannot turn on PTP RX\n",
+			    __func__);
+		return -EBUSY;
+	}
+
 	if (new_params.ptp_rx =3D=3D priv->channels.params.ptp_rx)
 		err =3D mlx5e_safe_switch_params(priv, &new_params, NULL, NULL, true);
 	else
@@ -2391,6 +2399,12 @@ static int set_pflag_tx_port_ts(struct net_device *n=
etdev, bool enable)
 			   __func__);
 		return -EINVAL;
 	}
+	if (enable && mlx5e_mp_bound(priv)) {
+		netdev_warn(priv->netdev,
+			    "%s: a memory provider is bound, cannot set the TX-port-TS\n",
+			    __func__);
+		return -EBUSY;
+	}
 	MLX5E_SET_PFLAG(&new_params, MLX5E_PFLAG_TX_PORT_TS, enable);
 	/* No need to verify SQ stop room as
 	 * ptpsq.txqsq.stop_room <=3D generic_sq->stop_room, and both
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_main.c
index 30f1eaba06a1..11c161ab9080 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -4811,13 +4811,20 @@ static int mlx5e_hwstamp_config_no_ptp_rx(struct ml=
x5e_priv *priv, bool rx_filte
 	return err;
 }
=20
-static int mlx5e_hwstamp_config_ptp_rx(struct mlx5e_priv *priv, bool ptp_r=
x)
+static int mlx5e_hwstamp_config_ptp_rx(struct mlx5e_priv *priv, bool ptp_r=
x,
+				       struct netlink_ext_ack *extack)
 {
 	struct mlx5e_params new_params;
=20
 	if (ptp_rx =3D=3D priv->channels.params.ptp_rx)
 		return 0;
=20
+	if (ptp_rx && mlx5e_mp_bound(priv)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "PTP RX is not supported while a memory provider is bound");
+		return -EBUSY;
+	}
+
 	new_params =3D priv->channels.params;
 	new_params.ptp_rx =3D ptp_rx;
 	return mlx5e_safe_switch_params(priv, &new_params, mlx5e_ptp_rx_manage_fs=
_ctx,
@@ -4886,7 +4893,7 @@ int mlx5e_hwtstamp_set(struct mlx5e_priv *priv,
 		err =3D mlx5e_hwstamp_config_no_ptp_rx(priv,
 						     config->rx_filter !=3D HWTSTAMP_FILTER_NONE);
 	else
-		err =3D mlx5e_hwstamp_config_ptp_rx(priv, ptp_rx);
+		err =3D mlx5e_hwstamp_config_ptp_rx(priv, ptp_rx, extack);
 	if (err)
 		goto err_unlock;
=20
@@ -5724,6 +5731,21 @@ static bool mlx5e_queue_validate_page_size(struct ne=
t_device *dev,
 	return true;
 }
=20
+/* The queue restart that uninstalls a memory provider fails while the
+ * channels cannot be cloned, so keep settings that prevent it off while a
+ * provider is bound.
+ */
+bool mlx5e_mp_bound(struct mlx5e_priv *priv)
+{
+	struct net_device *netdev =3D priv->netdev;
+	unsigned int i;
+
+	for (i =3D 0; i < netdev->real_num_rx_queues; i++)
+		if (netif_rxq_has_unreadable_mp(netdev, i))
+			return true;
+	return false;
+}
+
 static int mlx5e_queue_mem_alloc(struct net_device *dev,
 				 struct netdev_queue_config *qcfg,
 				 void *newq, int queue_index)

base-commit: 57f37cc793dcbf3dc40dd35493c128e2577eadd2
--=20
2.53.1
-->8--
