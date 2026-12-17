Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542416;
	b=HB7V5RbgLuMZC9QCDOMh86IuhGNr1qLfHnSCXBIgJKtI9mDXfWavL2ykEUmBWtWoXLNt
	 rX/X+K+GHj7bVTWkmOlW6W7AbRa2eVGk3PUFwjb+dE2h9EwjUmbikYjAS0iNn45BVNDhV
	 5awQ+K/4+oLX+LYa/DJjQrr4bg2KKQzwCNWDMK/y6ZZqw0W6ybWrPfCeylNvRndaWSaPa
	 +BieqKINI75xae3b8hSzW9vZOFxp7m6EOhSDodOHw85n32FfLdt3cYs5QZG5pPcS2LvqC
	 +sxcwGtl/EzCGHVtATMHisNpjRe2hMk9NagXed3JTGlVTA6RYfBvuYfuW1cBQ4WxCmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542416;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=82hAe9zpU8eyUP8rz2I0umRI23sDySQACAYOyDUssUY=;
	b=3PKhkUUX5L7LBHhF78sB92P9ZCb9OSgWUqc9meFTO1pUMKwLBE1Zs6EVCqA/0+cpWewZ
	 lQvisY6l3E/I8xlomEzjmtJN0kmWNRWs1lqKnZ5Ol7nfi8DUuSXXsgRHKmElPO3kuNoK7
	 n2eT77kMdvQdybhz/hb7iZoXLNbUYlW0EXkUUvz2LM5iqUE53dyFRMU58xEusMpRjq5ey
	 /561CGLw2xK6Ut6q3DRvxZ/kOxWNYWW5oXvkBWurlZrQMFuXGTVXUIAkCa/n1JJJk8S2g
	 T2CdQiUXnQlGKRgprue2O6ZK9PeY2j6cWIiVIikwkQgiox0ZqXvGPQMFnUcspnpJXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=rDwJOnSa;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B827606A32E;
	Thu, 17 Dec 2026 21:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B827606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=rDwJOnSa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797542413; bh=EWhz+44eGowPoKYk9HfYkFQ7N5dMy+bTKIQx0N8Roq0=;
	h=From:To:Cc:Subject:Date:From;
	b=rDwJOnSa1gCBtNCzTaJuA3ip4nEYOKFLvojok2lmnHWcsmzQvOmUROu0GCHQu/sXY
	 kyZQlY/xzbZ94DOYGel/bDh4DlxjV2Kp55vP7emrcLcRITVEHgYiomr3mzsV4D2eWH
	 uOuKYYOzUh6QqJpUog7SFfCtZKkVKgBcE3OEWqMtuMFQ4A3yPUhXnUL60mKMINoW+g
	 4gWo8xW00DRSDK9abrjPsTsk3BdZuQsDwAvOevtChQc7gke9CrMJb6OfCXA4WaasnP
	 jCTmEraVzo6TzJhcgqwXr/hQOFoSnedGCvSyBM+Qt1yiXfO++DMbSf5p309iqrEGXy
	 l2g9XobSw/m4g==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id CE6A544C6C4E;
	Thu, 17 Dec 2026 22:20:12 +0100 (CET)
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
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net] net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet
Date: Thu, 17 Dec 2026 22:20:03 +0100
Message-ID: <20261217212006.1833772-1-acassen@corp.free.fr>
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

xfrm sets XFRM_XMIT on each packet that the device must encrypt. Handle
only these packets as crypto offload on TX. The driver then sends the
redirected packet without IPsec offload.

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
offload with GRO off):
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
 .../net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h   | 5 +++--
 .../net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h | 8 ++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
index 554c225f7376..9a439515271c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
@@ -133,7 +133,8 @@ static inline bool mlx5e_accel_tx_begin(struct net_device *dev,
 #endif
 
 #ifdef CONFIG_MLX5_EN_IPSEC
-	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) && xfrm_offload(skb)) {
+	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) &&
+	    mlx5e_ipsec_skb_is_offload(skb)) {
 		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, skb, &state->ipsec)))
 			return false;
 	}
@@ -182,7 +183,7 @@ static inline void mlx5e_accel_tx_eseg(struct mlx5e_priv *priv,
 #endif
 
 #ifdef CONFIG_MLX5_EN_IPSEC
-	if (xfrm_offload(skb))
+	if (mlx5e_ipsec_skb_is_offload(skb))
 		mlx5e_ipsec_tx_build_eseg(priv, skb, eseg);
 #endif
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
index 45b0d19e735c..12059e914092 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
@@ -82,6 +82,14 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_wqe_eth_seg *eseg)
 	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
 }
 
+/* An IPsec decrypted packet can reach xmit with the secpath of its RX SA */
+static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
+{
+	struct xfrm_offload *xo = xfrm_offload(skb);
+
+	return xo && (xo->flags & XFRM_XMIT);
+}
+
 void mlx5e_ipsec_tx_build_eseg(struct mlx5e_priv *priv, struct sk_buff *skb,
 			       struct mlx5_wqe_eth_seg *eseg);
 
-- 
2.43.0

