Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468477;
	b=EHklPpjKLjflF4BhX1R+cFnMtcKWA+3XzwEQ3yV18VtFNYy7B0DxSqohWFVSg7/B8kvl
	 /F9l+xhlt4NT1uAMyYQcFhTQDD8oSZ5ERkEGM4yHVn0fPT8714rd3a7lZiNu2b60WgLQz
	 eEru7LuY0NaSBzM15mv4PriL9KjUrfso4Vxz6tzLIdgdjfRPTY1PgUL5Su+v7j3svevGa
	 EbqvKGcOAj7sjvvOyaWU1dR+wHo3xnUfqUC1jjoG+pw00NkkoByN+fd60ZSHrvyDSTv1W
	 Xr/OFAKkIwKMXjjAhz4OrqEeTc8AV6BL9xgeiil6z51YfEEewc6DhAVtCiMSHDflEgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VV/woR5vq0Pw4Vqg3oGJMCFAZ9KF0fjhhj6T19Jt0gU=;
	b=n+dNlPaxrz2E7xLg+Z6QUXcgit+fkdspK38CE9p2i6f/3nbGgGWeTerW5E//5FEfyE4w
	 fuLX4J7EMANKPelE08M+y6N9IrnH9iZ7jz1AtiWWujH1XkEvV4qkNSnk6YfqhcI7CemE/
	 jiedBPF6yezOQ9LrsaWpNecNWbCL54QtsJ2XABYCnvLZ57jNKYFamgFRAi2zV0SJgV2/a
	 xjcsaqZET6ZcR94ll0euhBYgOd4iw5Kn1XHncoNsWHhE0b9wSNxfN+3NpoeEeCaCNvk3b
	 2Tm3JfHTpyoo6fEJuLuZd3VoUDMLYD2U7/gFvU2qBBxF6lV3j/GpkNNj7LwstRcJ3vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ssvJ0mHv;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD49606A683;
	Mon, 28 Dec 2026 14:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD49606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ssvJ0mHv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798468469; bh=jDcN4lmXs7TNuTNQaPaVWjgSsC5k3dYoS3u2utAZTi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ssvJ0mHvRv9qGprgyB8erEDYg1lpH2Yr9MuPQkBHSenCyy2XrgAaGJm9iSHWSgrZG
	 jSpDUDrcxCcPawoRbMaIkyWia8yYAms2KEJK/kbj9w21OMLLm+Y8Xq2M/31fm3uXdb
	 Pn59KJhgoP+zgI9oXo4hOQccTdtJyh4JDHN33rmOV4R/UguHTFoF/vyHKcM7QUHWzw
	 xHCzbIU7FYRIjCrMvo26n/9qqxU2YLUoluUCdagqi/Fn1wcltXtQEIRQ0AmpILrJgS
	 mA73iRxJd6iR5pGKmEHmj4cRlKXvcl+qWapWI+vHS1DoA9Vpc+0BZ/E/umlAz7zCTW
	 6+/u5vxTXsnbg==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id A24A544C10B2;
	Mon, 28 Dec 2026 15:34:28 +0100 (CET)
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
Subject: [PATCH net v3 2/2] net/mlx5e: IPsec, fix oops on xmit with the SA of another device
Date: Mon, 28 Dec 2026 15:34:20 +0100
Message-ID: <20261228143421.2496980-3-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228143421.2496980-1-acassen@corp.free.fr>
References: <20261228143421.2496980-1-acassen@corp.free.fr>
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

TX data-path casts the handle of the SA in the secpath to an mlx5
SA entry and calls its set_iv_op. xfrm sets XFRM_XMIT on a packet at
the bonding device of an offloaded SA. validate_xmit_xfrm() returns a
packet with this flag as it is, on any device. A TC egress filter of
the active slave can then redirect the packet to an mlx5 netdev.
A bonding failover also frees the mlx5 SA entry while the old slave
can still have packets of this SA in its queue.

For a TX crypto offload SA, set_iv_op only depends on the ESN flag.
Test this flag on TX and remove set_iv_op. The device has no SA for
the redirected packet and sends it without encryption (focus here is
to fix the oops, the drop is proposed in validate_xmit_xfrm() [2]).

Sashiko review [1] of v1 found the TC redirect case. The failover
case comes from code inspection.

Reproduce with netdevsim as bonding slave and p0 as mlx5 netdev:
  modprobe netdevsim
  echo "1 1" > /sys/bus/netdevsim/new_device
  ip link set p0 up
  ip link add bond1 type bond mode active-backup
  ip link set eni1np1 master bond1
  ip link set bond1 up
  ip addr add 192.0.2.1/24 dev bond1
  ip neigh add 192.0.2.2 lladdr 02:00:00:00:00:02 dev bond1
  ip xfrm state add src 192.0.2.1 dst 192.0.2.2 proto esp spi 0x1001 \
      reqid 1 mode transport aead 'rfc4106(gcm(aes))' \
      0x000102030405060708090a0b0c0d0e0f10111213 128 \
      offload crypto dev bond1 dir out
  ip xfrm policy add src 192.0.2.1 dst 192.0.2.2 dir out \
      tmpl src 192.0.2.1 dst 192.0.2.2 proto esp reqid 1 mode transport
  tc qdisc add dev eni1np1 clsact
  tc filter add dev eni1np1 egress matchall \
      action mirred egress redirect dev p0
  ping -c1 192.0.2.2

Following kernel panic is observed:
  BUG: unable to handle page fault for address: 0000000080000120
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  PGD 127a6a067 P4D 0
  Oops: Oops: 0000 [#1] SMP
  CPU: 11 UID: 0 PID: 2715 Comm: ping Not tainted 7.4.0-rc7-c0vmfx+ #1 PREEMPT(full)
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
  RIP: 0010:mlx5e_ipsec_handle_tx_skb+0xe3/0x2e0 [mlx5_core]
  Code: 0b 66 81 fa 86 dd 0f 85 3b 01 00 00 48 8b 93 c8 00 00 00 8b 8b c0 00 00 00 66 83 7c 0a 04 00 74 75 4c 89 f2 4c 89 e6 48 89 df <ff> 90 20 01 00 00 4d 89 65 08 4d 89 75 00 49 8b 8c 24 30 03 00 00
  RSP: 0018:ff80775200f32de8 EFLAGS: 00010206
  RAX: 0000000080000000 RBX: ff46d284c3091600 RCX: 00000000ffffbcbd
  RDX: ff46d284e7a294b8 RSI: ff46d28516594d00 RDI: ff46d284c3091600
  RBP: ff80775200f32e30 R08: ff46d284c39e4c90 R09: 0000000000000010
  R10: 0000000000000000 R11: 0000000000000000 R12: ff46d28516594d00
  R13: ff80775200f32e80 R14: ff46d284e7a294b8 R15: ff46d284d5ad8000
  FS:  0000751be6f0fd00(0000) GS:ff46d28c8c3a4000(0000) knlGS:0000000000000000
  CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  CR2: 0000000080000120 CR3: 0000000127a6c004 CR4: 0000000000771ef0
  PKRU: 55555554
  Call Trace:
   <TASK>
   mlx5e_xmit+0x689/0xd40 [mlx5_core]
   ? __netif_skb_features+0xd4/0x330
   ? validate_xmit_skb+0x27d/0x660
   ? netdev_pick_tx+0x101/0x2e0
   dev_hard_start_xmit+0x5e/0x1c0
   sch_direct_xmit+0x157/0x400
   __dev_queue_xmit+0xf7f/0x1100
   ? kmem_cache_alloc_noprof+0x2b8/0x3f0
   ? skb_clone+0x63/0x210
   dev_queue_xmit+0xb/0x10
   tcf_dev_queue_xmit+0xd/0x20
   tcf_mirred_to_dev+0x29b/0x540
   tcf_mirred_act+0x150/0x740
   ? _raw_spin_unlock_irqrestore+0xe/0x30
   tcf_action_exec+0x7f/0x160
   mall_classify+0x3e/0x50
   tcf_classify+0x161/0x440
   tc_run+0x95/0xf0
   __dev_queue_xmit+0x2a3/0x1100
   ? esp_xmit+0x256/0x420
   bond_start_xmit+0x108/0x2d0

Fixes: 18cb261afd7b ("bonding: support hardware encryption offload to slaves")
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr [1]
Link: https://lore.kernel.org/netdev/6ede0306-4e26-4f5f-815f-bb50294159b1@corp.free.fr/ [2]
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../mellanox/mlx5/core/en_accel/ipsec.c       | 19 -------------------
 .../mellanox/mlx5/core/en_accel/ipsec.h       |  2 --
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.c  | 14 +++++++-------
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.h  |  4 ----
 4 files changed, 7 insertions(+), 32 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
index d37c1deca307..30109f1994b4 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
@@ -40,7 +40,6 @@
 #include "en.h"
 #include "eswitch.h"
 #include "ipsec.h"
-#include "ipsec_rxtx.h"
 #include "en_rep.h"
 #include "lib/eq.h"
 
@@ -678,22 +677,6 @@ static void mlx5e_ipsec_modify_state(struct work_struct *_work)
 	mlx5_accel_esp_modify_xfrm(sa_entry, attrs);
 }
 
-static void mlx5e_ipsec_set_esn_ops(struct mlx5e_ipsec_sa_entry *sa_entry)
-{
-	struct xfrm_state *x = sa_entry->x;
-
-	if (x->xso.type != XFRM_DEV_OFFLOAD_CRYPTO ||
-	    x->xso.dir != XFRM_DEV_OFFLOAD_OUT)
-		return;
-
-	if (x->props.flags & XFRM_STATE_ESN) {
-		sa_entry->set_iv_op = mlx5e_ipsec_set_iv_esn;
-		return;
-	}
-
-	sa_entry->set_iv_op = mlx5e_ipsec_set_iv;
-}
-
 static void mlx5e_ipsec_handle_netdev_event(struct work_struct *_work)
 {
 	struct mlx5e_ipsec_work *work =
@@ -919,8 +902,6 @@ static int mlx5e_xfrm_add_state(struct net_device *dev,
 	if (err)
 		goto err_add_rule;
 
-	mlx5e_ipsec_set_esn_ops(sa_entry);
-
 	if (sa_entry->dwork)
 		queue_delayed_work(ipsec->wq, &sa_entry->dwork->dwork,
 				   MLX5_IPSEC_RESCHED);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
index 2e8c6fc216de..b4c06bd40183 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
@@ -297,8 +297,6 @@ struct mlx5e_ipsec_sa_entry {
 	struct net_device *dev;
 	struct mlx5e_ipsec *ipsec;
 	struct mlx5_accel_esp_xfrm_attrs attrs;
-	void (*set_iv_op)(struct sk_buff *skb, struct xfrm_state *x,
-			  struct xfrm_offload *xo);
 	u32 ipsec_obj_id;
 	u32 enc_key_id;
 	struct mlx5e_ipsec_rule ipsec_rule;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
index 6056106edcc6..251430a96dd8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.c
@@ -150,8 +150,8 @@ static void mlx5e_ipsec_set_swp(struct sk_buff *skb,
 
 }
 
-void mlx5e_ipsec_set_iv_esn(struct sk_buff *skb, struct xfrm_state *x,
-			    struct xfrm_offload *xo)
+static void mlx5e_ipsec_set_iv_esn(struct sk_buff *skb, struct xfrm_state *x,
+				   struct xfrm_offload *xo)
 {
 	struct xfrm_replay_state_esn *replay_esn = x->replay_esn;
 	__u32 oseq = replay_esn->oseq;
@@ -172,8 +172,7 @@ void mlx5e_ipsec_set_iv_esn(struct sk_buff *skb, struct xfrm_state *x,
 	skb_store_bits(skb, iv_offset, &seqno, 8);
 }
 
-void mlx5e_ipsec_set_iv(struct sk_buff *skb, struct xfrm_state *x,
-			struct xfrm_offload *xo)
+static void mlx5e_ipsec_set_iv(struct sk_buff *skb, struct xfrm_offload *xo)
 {
 	int iv_offset;
 	__be64 seqno;
@@ -264,7 +263,6 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
 {
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct xfrm_offload *xo = xfrm_offload(skb);
-	struct mlx5e_ipsec_sa_entry *sa_entry;
 	struct xfrm_state *x;
 	struct sec_path *sp;
 
@@ -293,8 +291,10 @@ bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
 			goto drop;
 		}
 
-	sa_entry = (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
-	sa_entry->set_iv_op(skb, x, xo);
+	if (x->props.flags & XFRM_STATE_ESN)
+		mlx5e_ipsec_set_iv_esn(skb, x, xo);
+	else
+		mlx5e_ipsec_set_iv(skb, xo);
 	mlx5e_ipsec_set_state(priv, skb, x, xo, ipsec_st);
 
 	return true;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
index 1100419953b1..926769f3bee2 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
@@ -52,10 +52,6 @@ struct mlx5e_accel_tx_ipsec_state {
 
 #ifdef CONFIG_MLX5_EN_IPSEC
 
-void mlx5e_ipsec_set_iv_esn(struct sk_buff *skb, struct xfrm_state *x,
-			    struct xfrm_offload *xo);
-void mlx5e_ipsec_set_iv(struct sk_buff *skb, struct xfrm_state *x,
-			struct xfrm_offload *xo);
 bool mlx5e_ipsec_handle_tx_skb(struct net_device *netdev,
 			       struct sk_buff *skb,
 			       struct mlx5e_accel_tx_ipsec_state *ipsec_st);
-- 
2.43.0

