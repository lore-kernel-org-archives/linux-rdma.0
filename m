Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697335;
	b=OhIyCNCYfBGwr0StwiZZYZAQe8Y7jgliG0daoPl8BY7RGVCg4O451dKmy/XIVMR0zQoA
	 ZeihUy7Hdp8vlRbiSyhZxZRHMvYTwgiEoWT5ASU6SFO9EFlALIzbs0qsG27eaNSaRisFH
	 l3JAWTzkN5ZCX4DXJXKNq1IU1xpbSw5cN5w/yRa/t05ALPZ/a3l5dWGQTicy3DLKkpBkA
	 TAHdYhFfAQLWtomhxa0XLDk0T/tO+9iFFUTd44t/kQNbmu28pTQuNTyV/peux1CO7mhWp
	 z5Rwdjy58fwL7HKpZb3O8jWx28UVyUBMR2fQy9RFbrDess54lQed23Ghu6ibgwvHQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697335;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LMv7rpTXcUqZVNDDA3cKMrpt+hmpNmNyX02y1hVp7RQ=;
	b=2lidhwEAV6960JYdh/p6JxQ/jbbp1KVC/Xxcdy2urslJHynDtr6fM6DWE8ooXX82VV0L
	 oj4dye+CqQmIQvTuIZPdYXucNCES0DJggXCzUNnGtswxUcuijTtIcQq3DWHt9H9fNjLTU
	 Shqeqotf2jyON+jDn2MMGTvZ66ZNtaD9WzxAF4e9d3CBuU4mjlEOsoGZhXvDUBSmxEBGi
	 2AkaeAPkSedqX+zqOA8S/bVFqG3Z52waWYln6jYggvRcjMRAXfMBQBavGY7wbhIlzQB/D
	 yYgZT4uhhgk0ACMnr1V1wBEXYMAf2QETVsmJyOWPdUpfqpswD2miTpeMd2NpZyK6qnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=aQ445pEj;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3290606A31F;
	Thu, 31 Dec 2026 06:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3290606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=aQ445pEj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798697332; bh=0xMp/mfYohqHo+wrZu2ihgXEgb6yJhTMer35CGhU7PQ=;
	h=From:To:Cc:Subject:Date:From;
	b=aQ445pEj9t6Gqkgwor9XDcjbKtCYdO7VtBXz4DmpgRzxCt4Cc4s5cjzqQTukY3Y1i
	 e9hHFzhmuPkc71nkHJXdnBn+BqpZBhFyBWjzahyfUhmwAHqTtlf+kLYK1S4moOjLPT
	 dTkk+78MDEabzdrS9H++573SWraIoc1jWh6uG5lWkQqWfjTk3kC3jHqEd2wst5BdFu
	 UoxpF1dptW3XyUjD9C7aKFDTugKfC1+1qn2kPU/qZlJUivduNaJV7sK4tfwSXC2Rji
	 QLHWoGg/BhdLgGqeOCJ57vNYQp9IZssV+TeiRPYYiBawfE4sbijJIAmVac0rCFyeK/
	 NVWaZ6id4xW8Q==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 51B1944C0126;
	Thu, 31 Dec 2026 07:08:52 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Boris Pismenny <borisp@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Jarod Wilson <jarod@redhat.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net v4] net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet
Date: Thu, 31 Dec 2026 07:08:45 +0100
Message-ID: <20261231060846.629806-1-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

found while running non-regression tests for TC offload with IPsec
packet offload. A TC ingress filter that redirects an IPsec decrypted
packet in software passes it to xmit with the secpath of its RX SA.
The TX data-path takes any secpath for a crypto offload request. It
calls sa_entry->set_iv_op, which only a TX crypto offload SA has.

Skip the IPsec TX handlers for a packet with XFRM_GRO and for a packet
that RX packet offload already decapsulated. Drop an RX crypto offload
packet because it would leave with a clear text payload. This also drops
a transport mode packet that is forwarded with GRO off.

Run the TX handler on every queue and drop the packet when the queue has
no IPsec support. Build the IPsec eseg only after the handler accepted
the packet.

Reproduce with a 2 nodes setup:
[node1]
  ip xfrm state add src 192.0.2.2 dst 192.0.2.1 proto esp spi 0x1002 \
      reqid 2 mode tunnel aead 'rfc4106(gcm(aes))' \
      0x000102030405060708090a0b0c0d0e0f10111213 128 \
      offload packet dev p0 dir in
  ip xfrm policy add src 203.0.113.0/24 dst 198.51.100.0/24 dir in \
      tmpl src 192.0.2.2 dst 192.0.2.1 proto esp reqid 2 mode tunnel \
      offload packet dev p0
  tc qdisc add dev p0 ingress
  tc filter add dev p0 ingress protocol ip flower skip_hw \
      dst_ip 198.51.100.50 action mirred egress redirect dev p1

[node2]
  ip xfrm state add src 192.0.2.2 dst 192.0.2.1 proto esp spi 0x1002 \
      reqid 2 mode tunnel aead 'rfc4106(gcm(aes))' \
      0x000102030405060708090a0b0c0d0e0f10111213 128
  ip xfrm policy add src 203.0.113.0/24 dst 198.51.100.0/24 dir out \
      tmpl src 192.0.2.2 dst 192.0.2.1 proto esp reqid 2 mode tunnel
  ping -c1 -I 203.0.113.1 198.51.100.50

On node1, following kernel panic is observed (same result with crypto
offload with GRO off and a filter that matches the outer ESP packet):
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  #PF: supervisor instruction fetch in kernel mode
  #PF: error_code(0x0010) - not-present page
  PGD 0
  Oops: Oops: 0010 [#1] SMP
  CPU: 9 UID: 0 PID: 0 Comm: swapper/9 Tainted: G        W           7.4.0-rc6+ #1 PREEMPT(full)
  Tainted: [W]=WARN
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
  RIP: 0010:0x0
  Code: Unable to access opcode bytes at 0xffffffffffffffd6.
  RSP: 0018:ff50426100348460 EFLAGS: 00010206
  RAX: ff3950b6c9aacc00 RBX: ff3950b6c28c1300 RCX: 00000000ffff74c0
  RDX: ff3950b71522a038 RSI: ff3950b6c7b8a300 RDI: ff3950b6c28c1300
  RBP: ff504261003484b0 R08: ff3950b71449d04e R09: 0000000000000010
  R10: 0000000000000000 R11: ff3950b6c53e7e28 R12: ff3950b6c7b8a300
  R13: ff50426100348500 R14: ff3950b71522a038 R15: ff3950b6e7288000
  FS:  0000000000000000(0000) GS:ff3950be618a4000(0000) knlGS:0000000000000000
  CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  CR2: ffffffffffffffd6 CR3: 00000002e723b005 CR4: 0000000000771ef0
  PKRU: 55555554
  Call Trace:
   <IRQ>
   mlx5e_ipsec_handle_tx_skb+0xe9/0x2e0 [mlx5_core]
   mlx5e_xmit+0x6d0/0xd80 [mlx5_core]
   ? mlx5e_tx_skb_update_ts_flags+0x2b/0x60 [mlx5_core]
   ? validate_xmit_skb+0x284/0x680
   ? netdev_pick_tx+0x101/0x2e0
   dev_hard_start_xmit+0x5e/0x1c0
   sch_direct_xmit+0x157/0x400
   __dev_queue_xmit+0xf7f/0x1100
   ? fl_mask_lookup+0x8b/0x1d0
   ? fib_table_lookup+0x283/0x720
   dev_queue_xmit+0xb/0x10
   tcf_dev_queue_xmit+0xd/0x20
   tcf_mirred_to_dev+0x29b/0x540
   tcf_mirred_act+0x150/0x740
   ? __xfrm4_dst_lookup+0x73/0xb0
   tcf_action_exec+0x7f/0x160
   fl_classify+0x1e8/0x1f0
   ? rcu_do_enqueue+0xbe/0x760
   ? kfree_skbmem+0x69/0x80
   ? kmem_cache_free+0x2fe/0x3a0
   ? skb_free_head+0x4d/0x80
   ? kfree_skbmem+0x69/0x80
   ? sk_skb_reason_drop+0x59/0x130
   ? xfrm_output+0x537/0x5a0
   ? nf_hook_slow+0x40/0xe0
   ? xfrm4_output+0x52/0x110
   ? xfrm4_rcv_encap_finish+0x44/0x70
   tcf_classify+0x161/0x440
   tc_run+0x95/0xf0

Fixes: cb01008390bb ("net/mlx5: IPSec, Add support for ESN")
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
Tested on ConnectX-7 in NIC mode with lockdep and KASAN. A redirected
RX packet offload packet is sent and an RX crypto offload one is dropped.
TX crypto offload SA get the same IV as before, with and without ESN.

v4:
- Build the IPsec eseg only after the TX handler (Jianbo)
- Drop a redirected packet of a crypto offload RX SA (Sashiko [4])
- Drop the packet on a queue without IPsec support (Sashiko [4])
- Remove patch 2, xfrm handles the SA of another device [3] (Jianbo)

v3:
- Also skip a packet with XFRM_GRO (Sashiko [2])

v2:
- Test the direction of the SA and not XFRM_XMIT (Sashiko [1])
- State the filter match for crypto offload with GRO off (Jianbo)

v3: https://lore.kernel.org/netdev/20261228143421.2496980-1-acassen@corp.free.fr/
v2: https://lore.kernel.org/netdev/20261223001236.2696968-1-acassen@corp.free.fr/
v1: https://lore.kernel.org/netdev/20261217212006.1833772-1-acassen@corp.free.fr/
[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr
[2] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223001236.2696968-1-acassen%40corp.free.fr
[3] https://lore.kernel.org/netdev/20261229181011.3611142-1-acassen@corp.free.fr/
[4] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228143421.2496980-1-acassen%40corp.free.fr

 .../ethernet/mellanox/mlx5/core/en_accel/en_accel.h   |  7 ++++---
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c | 10 ++++++++--
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h | 11 ++++++++++-
 3 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
index 799e67d746a3..540add70bf80 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
@@ -133,8 +133,9 @@ static inline bool mlx5e_accel_tx_begin(struct net_device *dev,
 #endif
 
 #ifdef CONFIG_MLX5_EN_IPSEC
-	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) && xfrm_offload(skb)) {
-		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, skb, &state->ipsec)))
+	if (mlx5e_ipsec_skb_is_offload(skb)) {
+		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, sq, skb,
+							&state->ipsec)))
 			return false;
 	}
 #endif
@@ -182,7 +183,7 @@ static inline void mlx5e_accel_tx_eseg(struct mlx5e_priv *priv,
 #endif
 
 #ifdef CONFIG_MLX5_EN_IPSEC
-	if (xfrm_offload(skb))
+	if (accel->ipsec.xo)
 		mlx5e_ipsec_tx_build_eseg(priv, skb, eseg);
 #endif
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
index 6056106edcc6..1ee9b7dc1dd2 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
@@ -259,7 +259,7 @@ void mlx5e_ipsec_tx_build_eseg(struct mlx5e_priv *priv, struct sk_buff *skb,
 }
 
 bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
-			       struct sk_buff *skb,
+			       struct mlx5e_txqsq *sq, struct sk_buff *skb,
 			       struct mlx5e_accel_tx_ipsec_state *ipsec_st)
 {
 	struct mlx5e_priv *priv = netdev_priv(netdev);
@@ -268,6 +268,11 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
 	struct xfrm_state *x;
 	struct sec_path *sp;
 
+	/* Not every queue and representor supports IPsec */
+	if (unlikely(!test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) ||
+		     !priv->ipsec))
+		goto drop;
+
 	sp = skb_sec_path(skb);
 	if (unlikely(sp->len != 1)) {
 		atomic64_inc(&priv->ipsec->sw_stats.ipsec_tx_drop_bundle);
@@ -275,7 +280,8 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
 	}
 
 	x = xfrm_input_state(skb);
-	if (unlikely(!x)) {
+	/* RX crypto offload leaves an ESP packet with a clear text payload */
+	if (unlikely(!x || x->xso.dir == XFRM_DEV_OFFLOAD_IN)) {
 		atomic64_inc(&priv->ipsec->sw_stats.ipsec_tx_drop_no_state);
 		goto drop;
 	}
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
index 57aabd5e61ec..ebeebe881bba 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
@@ -57,7 +57,7 @@ void mlx5e_ipsec_set_iv_esn(struct sk_buff *skb, struct xfrm_state *x,
 void mlx5e_ipsec_set_iv(struct sk_buff *skb, struct xfrm_state *x,
 			struct xfrm_offload *xo);
 bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
-			       struct sk_buff *skb,
+			       struct mlx5e_txqsq *sq, struct sk_buff *skb,
 			       struct mlx5e_accel_tx_ipsec_state *ipsec_st);
 void mlx5e_ipsec_handle_tx_wqe(struct mlx5e_tx_wqe *wqe,
 			       struct mlx5e_accel_tx_ipsec_state *ipsec_st,
@@ -82,6 +82,15 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_wqe_eth_seg *eseg)
 	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
 }
 
+/* RX packet offload leaves a plain packet with the secpath of its SA */
+static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
+{
+	struct xfrm_offload *xo = xfrm_offload(skb);
+
+	return xo && !(xo->flags & XFRM_GRO) &&
+	       xfrm_input_state(skb)->xso.type != XFRM_DEV_OFFLOAD_PACKET;
+}
+
 void mlx5e_ipsec_tx_build_eseg(struct mlx5e_priv *priv, struct sk_buff *skb,
 			       struct mlx5_wqe_eth_seg *eseg);
 
-- 
2.43.0

