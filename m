Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543863;
	b=ekYCq43RL5lHPg1wvj2vhFxk0sCwdoLz+bgf+U7lEmmBp7PQgpRKTRjcMdS6ePYRLIK0
	 aeu6gNj8C6n30bRJu6+/vF3p/PB3QQ4lyFCDKrcc6sjVv+LQjhJxz6eA/NWQewD4VkCB7
	 Zq9iuChAWUTZPzrTNpOXs8U4aeg8TqYWnwfQenXE9bKi9Hg32wmLsnlZb/bOTmvOiRVDz
	 6MlR/4+PHULVf5TsadNSzK35z4A2eFsFdzV+vQviblafjmYjoO/zii4n3Sf32VZiQMte6
	 JdxBbQtGJspi+Cucb9IPiJ7vvLU0+Hv9VYru6QZD8YGZs9e/tA/2YDmKHRoLc3avgfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543863;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iFpXa+x0e6OTIb83i1JHmids7PkZJD9rXshmED7pPvU=;
	b=UWjYbVtMFN5LOqGFUscMW1FMMJDWJkRYyHIXaE2Hqpp1+HHWWSTjKAy1UUHmyNiYW4HW
	 nJCHxveEKsEjB16WM7aHx8UqxFtQEfSS0wWKc1OoaAyPZ+BgCOM1p+pIllDH2OWxCgU0M
	 C5u+PbaGIwp00CJf5YTJIcZ/fJvz/E2OEIntQCqNXF0/Enycw9wMw9/0QOY1P8PjkYl7P
	 YsLm13mDAK5xvrq64oR/90HEzoFxapz6AXCvTLuhEnH1QkQr4U4mimPwmkbc0NipAICc4
	 YwvLkpsTYcMp8CTcFoBvZR9snnt/4gFRulK0KfJaD7jK8ZwbaFUPCw/lYtRXCtc/nwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=fBlfImSH;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662AC606A334;
	Thu, 17 Dec 2026 21:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662AC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=fBlfImSH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797543860; bh=+WCiajsTbBkOZXhELWBT7F8Ne5eoScxmFDkuRiO9eQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fBlfImSHjjRqb5DXsHsRmHL/ch0+tx0jWrS5xq4uvMCflUjtfP/oubd0DIf3HQEJP
	 Gqj/tGojOh9takZj+G5GWsGj5t5hskCa8UdZTIDjCKYh4ekXRkU2rg2EgMPAX+0t9Y
	 ascXw+9qMTU8+BLOEPw6jnwhDDCevsUasC9f2YMhKMgXnXDtrhW+31JAOVtK310R4a
	 8x7Wz5R9n5LCCYL6JvBuOqEFfFXMBLRoQW50weHSm7rTpjQxq8P4T/mqIOP1I2fgqw
	 MPmYTzI465k6unkB679xqh+LPfCX0b6/C1bDkvVyRa0CG1q+xSpZVam6IMzE7b0xoE
	 5QE+7GjKX8oEw==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 9B6B744C0320;
	Thu, 17 Dec 2026 22:44:20 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Boris Pismenny <borisp@nvidia.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: [PATCH net-next v2 4/4] net/mlx5e: TC, allow filters with IPsec tunnel mode packet offload
Date: Thu, 17 Dec 2026 22:44:11 +0100
Message-ID: <20261217214412.1857499-5-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217214412.1857499-1-acassen@corp.free.fr>
References: <20261217214412.1857499-1-acassen@corp.free.fr>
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

TC offload and IPsec offload are mutually exclusive on a netdev. In
software, the inner packet of a tunnel mode SA goes back to TC ingress
at chain 0. In NIC mode, HW now sends this packet to chain 0 too.

Let the tunnel mode SA and the policies of IPsec packet offload coexist
with TC filters. A filter with goto, ct or mark stays mutually
exclusive with IPsec offload. It uses reg_b, reg_c_2 or the flow_tag of
the decrypted packet. The other filters hold a flow_tag of 0. HW does
not write this value. Transport mode SA and inbound crypto offload SA
stay mutually exclusive with TC offload.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |  1 +
 .../mellanox/mlx5/core/en_accel/en_accel.h    | 34 ++++++++++---
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 27 +++++++---
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 49 +++++++++++++++----
 include/linux/mlx5/driver.h                   | 11 ++++-
 5 files changed, 99 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
index 1ceebab4ce08..462abd1587d9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
@@ -116,6 +116,7 @@ struct mlx5e_tc_flow {
 	struct mlx5_flow_attr *extra_split_attr;
 	struct list_head attrs;
 	u32 chain_mapping;
+	enum mlx5_offload_class offload_class;
 };
 
 struct mlx5_flow_handle *
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
index 799e67d746a3..ff0b205ddad6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
@@ -225,28 +225,50 @@ mlx5e_accel_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
 	       mlx5e_ktls_shampo_can_merge(skb, cqe);
 }
 
-static inline int mlx5e_accel_block_tc_offload(struct mlx5_core_dev *mdev)
+static inline bool mlx5e_offload_blocked(const u64 *num_block,
+					 enum mlx5_offload_class class)
+{
+	return num_block[MLX5_OFFLOAD_EXCL] ||
+	       (class != MLX5_OFFLOAD_COEXIST &&
+		num_block[MLX5_OFFLOAD_COEXIST]);
+}
+
+static inline int
+__mlx5e_accel_block_tc_offload(struct mlx5_core_dev *mdev,
+			       enum mlx5_offload_class class)
 {
 	int ret = 0;
 
 	spin_lock_bh(&mdev->offload_block.lock);
-	if (mdev->offload_block.num_block_accel)
+	if (mlx5e_offload_blocked(mdev->offload_block.num_block_accel, class))
 		ret = -EBUSY;
 	else
-		mdev->offload_block.num_block_tc++;
+		mdev->offload_block.num_block_tc[class]++;
 	spin_unlock_bh(&mdev->offload_block.lock);
 
 	return ret;
 }
 
-static inline void mlx5e_accel_unblock_tc_offload(struct mlx5_core_dev *mdev)
+static inline int mlx5e_accel_block_tc_offload(struct mlx5_core_dev *mdev)
+{
+	return __mlx5e_accel_block_tc_offload(mdev, MLX5_OFFLOAD_EXCL);
+}
+
+static inline void
+__mlx5e_accel_unblock_tc_offload(struct mlx5_core_dev *mdev,
+				 enum mlx5_offload_class class)
 {
 	spin_lock_bh(&mdev->offload_block.lock);
-	if (!WARN_ON_ONCE(!mdev->offload_block.num_block_tc))
-		mdev->offload_block.num_block_tc--;
+	if (!WARN_ON_ONCE(!mdev->offload_block.num_block_tc[class]))
+		mdev->offload_block.num_block_tc[class]--;
 	spin_unlock_bh(&mdev->offload_block.lock);
 }
 
+static inline void mlx5e_accel_unblock_tc_offload(struct mlx5_core_dev *mdev)
+{
+	__mlx5e_accel_unblock_tc_offload(mdev, MLX5_OFFLOAD_EXCL);
+}
+
 static inline int mlx5e_accel_init_rx(struct mlx5e_priv *priv)
 {
 	return mlx5e_ktls_init_rx(priv);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 7e26758c128b..a6798700b066 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -2589,13 +2589,24 @@ static bool accel_ipsec_should_block_tc(struct mlx5e_ipsec_sa_entry *sa_entry)
 		sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_IN;
 }
 
+/* In SW, the inner packet of a tunnel mode SA goes back to TC ingress */
+static enum mlx5_offload_class
+accel_ipsec_offload_class(struct mlx5e_ipsec_sa_entry *sa_entry)
+{
+	return sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET &&
+	       sa_entry->attrs.mode == XFRM_MODE_TUNNEL ?
+	       MLX5_OFFLOAD_COEXIST : MLX5_OFFLOAD_EXCL;
+}
+
 int mlx5e_accel_ipsec_fs_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 {
+	enum mlx5_offload_class class = accel_ipsec_offload_class(sa_entry);
 	bool block_tc = accel_ipsec_should_block_tc(sa_entry);
 	int err;
 
 	if (block_tc) {
-		err = mlx5e_accel_block_tc_offload(sa_entry->ipsec->mdev);
+		err = __mlx5e_accel_block_tc_offload(sa_entry->ipsec->mdev,
+						     class);
 		if (err)
 			return err;
 	}
@@ -2612,12 +2623,13 @@ int mlx5e_accel_ipsec_fs_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 
 err_out:
 	if (block_tc)
-		mlx5e_accel_unblock_tc_offload(sa_entry->ipsec->mdev);
+		__mlx5e_accel_unblock_tc_offload(sa_entry->ipsec->mdev, class);
 	return err;
 }
 
 void mlx5e_accel_ipsec_fs_del_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 {
+	enum mlx5_offload_class class = accel_ipsec_offload_class(sa_entry);
 	struct mlx5e_ipsec_rule *ipsec_rule = &sa_entry->ipsec_rule;
 	struct mlx5_core_dev *mdev = mlx5e_ipsec_sa2dev(sa_entry);
 
@@ -2626,7 +2638,7 @@ void mlx5e_accel_ipsec_fs_del_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 		mlx5_packet_reformat_dealloc(mdev, ipsec_rule->pkt_reformat);
 
 	if (accel_ipsec_should_block_tc(sa_entry))
-		mlx5e_accel_unblock_tc_offload(mdev);
+		__mlx5e_accel_unblock_tc_offload(mdev, class);
 
 	if (sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_OUT) {
 		tx_ft_put(sa_entry->ipsec, sa_entry->attrs.type);
@@ -2683,7 +2695,8 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 {
 	int err;
 
-	err = mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev);
+	err = __mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev,
+					     MLX5_OFFLOAD_COEXIST);
 	if (err)
 		return err;
 
@@ -2698,7 +2711,8 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 	return 0;
 
 err_out:
-	mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev);
+	__mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev,
+					 MLX5_OFFLOAD_COEXIST);
 	return err;
 }
 
@@ -2709,7 +2723,8 @@ void mlx5e_accel_ipsec_fs_del_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 
 	mlx5_del_flow_rules(ipsec_rule->rule);
 
-	mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev);
+	__mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev,
+					 MLX5_OFFLOAD_COEXIST);
 
 	if (pol_entry->attrs.dir == XFRM_DEV_OFFLOAD_IN) {
 		rx_ft_put_policy(pol_entry->ipsec,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index cc99d3d9fb7d..5cde13e4802f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -46,6 +46,7 @@
 #include <net/dst_metadata.h>
 #include "devlink.h"
 #include "en.h"
+#include "en_accel/en_accel.h"
 #include "en_accel/ipsec.h"
 #include "en/tc/post_act.h"
 #include "en/tc/act_stats.h"
@@ -4938,6 +4939,8 @@ static bool is_flow_rule_duplicate_allowed(struct net_device *dev,
  * same interface.
  * Additionally, as IPsec and TC order is not aligned between software and
  * hardware-offload, only one is allowed for a specific interface.
+ * A filter without goto, ct or mark coexists with IPsec tunnel mode packet
+ * offload. In SW and HW, chain 0 also matches the decrypted inner packet.
  */
 static bool is_tc_accel_check_needed(struct net_device *filter,
 				     struct mlx5e_priv *priv)
@@ -4951,8 +4954,30 @@ static bool is_tc_accel_check_needed(struct net_device *filter,
 	return true;
 }
 
+/* goto, ct and mark write reg_b or the flow_tag. A ct match reads reg_c_2. */
+static enum mlx5_offload_class
+mlx5e_tc_offload_class(struct mlx5e_priv *priv, struct flow_cls_offload *f)
+{
+	struct flow_rule *rule = flow_cls_offload_flow_rule(f);
+	struct flow_action_entry *act;
+	int i;
+
+	if (!mlx5e_tc_postdecrypt_get_ft(priv->fs) ||
+	    flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_CT))
+		return MLX5_OFFLOAD_EXCL;
+
+	flow_action_for_each(i, act, &rule->action) {
+		if (act->id == FLOW_ACTION_GOTO || act->id == FLOW_ACTION_CT ||
+		    act->id == FLOW_ACTION_MARK)
+			return MLX5_OFFLOAD_EXCL;
+	}
+
+	return MLX5_OFFLOAD_COEXIST;
+}
+
 static int mlx5e_tc_block_accel_offload(struct net_device *filter,
-					struct mlx5e_priv *priv)
+					struct mlx5e_priv *priv,
+					enum mlx5_offload_class class)
 {
 	struct mlx5_core_dev *mdev = priv->mdev;
 	int ret = 0;
@@ -4961,30 +4986,32 @@ static int mlx5e_tc_block_accel_offload(struct net_device *filter,
 		return 0;
 
 	spin_lock_bh(&mdev->offload_block.lock);
-	if (mdev->offload_block.num_block_tc)
+	if (mlx5e_offload_blocked(mdev->offload_block.num_block_tc, class))
 		ret = -EBUSY;
 	else
-		mdev->offload_block.num_block_accel++;
+		mdev->offload_block.num_block_accel[class]++;
 	spin_unlock_bh(&mdev->offload_block.lock);
 
 	return ret;
 }
 
 static void mlx5e_tc_unblock_accel_offload(struct net_device *filter,
-					   struct mlx5e_priv *priv)
+					   struct mlx5e_priv *priv,
+					   enum mlx5_offload_class class)
 {
 	if (!is_tc_accel_check_needed(filter, priv))
 		return;
 
 	spin_lock_bh(&priv->mdev->offload_block.lock);
-	if (!WARN_ON_ONCE(!priv->mdev->offload_block.num_block_accel))
-		priv->mdev->offload_block.num_block_accel--;
+	if (!WARN_ON_ONCE(!priv->mdev->offload_block.num_block_accel[class]))
+		priv->mdev->offload_block.num_block_accel[class]--;
 	spin_unlock_bh(&priv->mdev->offload_block.lock);
 }
 
 int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 			   struct flow_cls_offload *f, unsigned long flags)
 {
+	enum mlx5_offload_class class = mlx5e_tc_offload_class(priv, f);
 	struct netlink_ext_ack *extack = f->common.extack;
 	struct rhashtable *tc_ht = get_tc_ht(priv, flags);
 	struct mlx5e_rep_priv *rpriv = priv->ppriv;
@@ -4994,7 +5021,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	if (!mlx5_esw_hold(priv->mdev))
 		return -EBUSY;
 
-	err = mlx5e_tc_block_accel_offload(dev, priv);
+	err = mlx5e_tc_block_accel_offload(dev, priv, class);
 	if (err)
 		goto esw_release;
 
@@ -5027,6 +5054,8 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	if (err)
 		goto out;
 
+	flow->offload_class = class;
+
 	/* Flow rule offloaded to non-uplink representor sharing tc block,
 	 * set the flow's owner dev.
 	 */
@@ -5043,7 +5072,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 err_free:
 	mlx5e_flow_put(priv, flow);
 out:
-	mlx5e_tc_unblock_accel_offload(dev, priv);
+	mlx5e_tc_unblock_accel_offload(dev, priv, class);
 	mlx5_esw_put(priv->mdev);
 esw_release:
 	mlx5_esw_release(priv->mdev);
@@ -5063,6 +5092,7 @@ int mlx5e_delete_flower(struct net_device *dev, struct mlx5e_priv *priv,
 			struct flow_cls_offload *f, unsigned long flags)
 {
 	struct rhashtable *tc_ht = get_tc_ht(priv, flags);
+	enum mlx5_offload_class class;
 	struct mlx5e_tc_flow *flow;
 	int err;
 
@@ -5083,10 +5113,11 @@ int mlx5e_delete_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	rhashtable_remove_fast(tc_ht, &flow->node, tc_ht_params);
 	rcu_read_unlock();
 
+	class = flow->offload_class;
 	trace_mlx5e_delete_flower(f);
 	mlx5e_flow_put(priv, flow);
 
-	mlx5e_tc_unblock_accel_offload(dev, priv);
+	mlx5e_tc_unblock_accel_offload(dev, priv, class);
 	mlx5_esw_put(priv->mdev);
 	return 0;
 
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index 5e934ac18cc0..b4db412bd6d9 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -737,6 +737,13 @@ enum mlx5_wc_state {
 	MLX5_WC_STATE_SUPPORTED,
 };
 
+/* TC filters only coexist with IPsec tunnel mode packet offload */
+enum mlx5_offload_class {
+	MLX5_OFFLOAD_EXCL,
+	MLX5_OFFLOAD_COEXIST,
+	MLX5_OFFLOAD_CLASS_NUM,
+};
+
 struct mlx5_core_dev {
 	struct device *device;
 	enum mlx5_coredev_type coredev_type;
@@ -791,9 +798,9 @@ struct mlx5_core_dev {
 		/* Protects the fields below. */
 		spinlock_t lock;
 		/* Counts accel users/rules which block TC. */
-		u64 num_block_tc;
+		u64 num_block_tc[MLX5_OFFLOAD_CLASS_NUM];
 		/* Counts TC flows which block accel protocols. */
-		u64 num_block_accel;
+		u64 num_block_accel[MLX5_OFFLOAD_CLASS_NUM];
 	} offload_block;
 #ifdef CONFIG_MLX5_MACSEC
 	struct mlx5_macsec_fs *macsec_fs;
-- 
2.43.0

