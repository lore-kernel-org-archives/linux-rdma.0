Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278073;
	b=5lx4YuBoHKN4tsu5mtQZze2eDOWvgRRm1nAdMB6iJfst4xupQGzsouuXK40oBY+WfxS9
	 aAoPNqJf9nhjTBb+c8l9D1Y8pQmXBQtsqUvuWd1O73ToKWUjnyyfR3FmqMOHvthYf+3Gd
	 WUEP30lOZCgYarkGD1OOoGKIayz1SpxFDsi3D0WRFFFeQcHpbP1cfNDQ9LjAo8ThkEuva
	 XRduFiV0NSNgwUJxHskmVf1Fo/kPDMgMyK2YxybIwY7XiaeAaIpDXzoSrYL+TkBwfS3jT
	 M6Ze/kG6radwnx56bReNdnRmiYJln9gc1V6q3wTqabWC/pSxAKUGJ1HsftRQkx0EsnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZPZYvfxEsAObiyT9+AaFL5ohInrjtu9sD3+5HeGV2qI=;
	b=GUY9L2BpDovsgI2FkgBkYWY9iUckNMF1hkVGCGCmM8JbswmLZZWxLqv1gawM2Fyk1RvX
	 UCP1I5VIauDrnyYnKvHn66+QNYffbVgaKgzDN6vAI+pTMzJedcONpwti+hw6KGY+Ns5B+
	 5MmdPxWh+YbUtNm1tf+P+xvXw7n/2EMln7Eu+FpQ++mSs94pChB+Xw9UpCapo3UnEciMh
	 IuVMbhyO6GB6ml8MJYb9F9F0DeIV6uqTwI8xod9linxG5s71wL0oXv/oXtC0UBiH34U4f
	 kMyItmBrwYonkNhZlVPqRJ2162VI059OXiJbq4bK6BUgl+94vaSWMq/Xowj5AvrxUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=aZpU3ZMh;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1FD606A337;
	Mon, 14 Dec 2026 19:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1FD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=aZpU3ZMh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797278071; bh=e6fSlXtT/Fy2/v+Wx7Wn6mvKeHGClVYP3reE/rmUha8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aZpU3ZMhH1477pWfNBY2hEtN42BtfDbhGDueSGM3eWC6F2jvVnFMF0HwpBi6ZkOPH
	 a5mwCr1hN8MSW+Yg3veQWfDpPS9jFd30Yz0kYXELeJO20v7hmNFTQS0QCY6xD11BLF
	 IRqCyZ4Ajig+rNyt9HUsCsgrILGuqVd1MlsmOb/6LLFdaRFjBmuSg76I7VHLEFE1RF
	 VQe4NM5/hual+xt9YuMn6bO+LSw6Z9A8Qrty9nx7XP7tgoU1U9hs0Ahl5/itcVFUEf
	 U6CZKBGJLwj4gnFoPxzyK7V4D8JmqzrtNAQ9Fom6ci6QYpwekj7pQ4keD80l//IUwK
	 1tmoC1Z660MVA==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 53AA244C0848;
	Mon, 14 Dec 2026 20:54:31 +0100 (CET)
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
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next 4/4] net/mlx5e: TC, allow postdecrypt_chain with IPsec packet offload
Date: Mon, 14 Dec 2026 20:54:18 +0100
Message-ID: <20261214195423.1399212-5-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214195423.1399212-1-acassen@corp.free.fr>
References: <20261214195423.1399212-1-acassen@corp.free.fr>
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

TC offload and IPsec offload are mutually exclusive on a netdev. A TC
rule and an IPsec RX rule each write the whole flow_tag. The order of
TC and IPsec is also not aligned between SW and HW.

A filter of postdecrypt_chain matches after IPsec decryption and keeps
the IPsec marker in the flow_tag. The devlink param makes this order
explicit. Let these filters coexist with the IPsec packet offload
SA and policies.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/networking/devlink/mlx5.rst     |  6 ++--
 .../mellanox/mlx5/core/en_accel/en_accel.h    | 34 +++++++++++++++----
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 26 ++++++++++----
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 33 +++++++++++++-----
 include/linux/mlx5/driver.h                   | 11 ++++--
 5 files changed, 85 insertions(+), 25 deletions(-)

diff --git a/Documentation/networking/devlink/mlx5.rst b/Documentation/networking/devlink/mlx5.rst
index 79b3217e259d..614f79429310 100644
--- a/Documentation/networking/devlink/mlx5.rst
+++ b/Documentation/networking/devlink/mlx5.rst
@@ -164,8 +164,10 @@ parameters.
      - u32
      - driverinit
      - Index of the TC chain for IPsec decrypted packets in NIC mode. The
-       parameter has no effect in switchdev mode. The chain supports
-       neither the ``goto`` action nor connection tracking.
+       parameter has no effect in switchdev mode. An ingress filter of this
+       chain matches the packets that IPsec packet offload has decrypted.
+       It can be offloaded with IPsec packet offload SA and policies. The
+       chain supports neither the ``goto`` action nor connection tracking.
 
        In software, a filter of this chain is only reached through a
        ``goto`` action.
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
index 799e67d746a3..8c652dab6985 100644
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
+	       (class != MLX5_OFFLOAD_POSTDECRYPT &&
+		num_block[MLX5_OFFLOAD_POSTDECRYPT]);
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
index 9fdaece133d9..4af46b814afa 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -2589,13 +2589,23 @@ static bool accel_ipsec_should_block_tc(struct mlx5e_ipsec_sa_entry *sa_entry)
 		sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_IN;
 }
 
+/* Crypto offload leaves the ESP header on the decrypted packet */
+static enum mlx5_offload_class
+accel_ipsec_offload_class(struct mlx5e_ipsec_sa_entry *sa_entry)
+{
+	return sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET ?
+	       MLX5_OFFLOAD_POSTDECRYPT : MLX5_OFFLOAD_EXCL;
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
@@ -2612,12 +2622,13 @@ int mlx5e_accel_ipsec_fs_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 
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
 
@@ -2626,7 +2637,7 @@ void mlx5e_accel_ipsec_fs_del_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 		mlx5_packet_reformat_dealloc(mdev, ipsec_rule->pkt_reformat);
 
 	if (accel_ipsec_should_block_tc(sa_entry))
-		mlx5e_accel_unblock_tc_offload(mdev);
+		__mlx5e_accel_unblock_tc_offload(mdev, class);
 
 	if (sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_OUT) {
 		tx_ft_put(sa_entry->ipsec, sa_entry->attrs.type);
@@ -2683,7 +2694,8 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 {
 	int err;
 
-	err = mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev);
+	err = __mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev,
+					     MLX5_OFFLOAD_POSTDECRYPT);
 	if (err)
 		return err;
 
@@ -2698,7 +2710,8 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 	return 0;
 
 err_out:
-	mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev);
+	__mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev,
+					 MLX5_OFFLOAD_POSTDECRYPT);
 	return err;
 }
 
@@ -2709,7 +2722,8 @@ void mlx5e_accel_ipsec_fs_del_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 
 	mlx5_del_flow_rules(ipsec_rule->rule);
 
-	mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev);
+	__mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev,
+					 MLX5_OFFLOAD_POSTDECRYPT);
 
 	if (pol_entry->attrs.dir == XFRM_DEV_OFFLOAD_IN) {
 		rx_ft_put_policy(pol_entry->ipsec,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index ea808987e097..2683f6bc0215 100644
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
@@ -4985,6 +4986,8 @@ static bool is_flow_rule_duplicate_allowed(struct net_device *dev,
  * same interface.
  * Additionally, as IPsec and TC order is not aligned between software and
  * hardware-offload, only one is allowed for a specific interface.
+ * A filter of postdecrypt_chain coexists with IPsec packet offload. It matches
+ * after IPsec decryption and keeps the IPsec marker in the flow_tag.
  */
 static bool is_tc_accel_check_needed(struct net_device *filter,
 				     struct mlx5e_priv *priv)
@@ -4998,9 +5001,18 @@ static bool is_tc_accel_check_needed(struct net_device *filter,
 	return true;
 }
 
+static enum mlx5_offload_class
+mlx5e_tc_offload_class(struct mlx5e_priv *priv, struct flow_cls_offload *f)
+{
+	return is_postdecrypt_chain_filter(priv, f) ?
+	       MLX5_OFFLOAD_POSTDECRYPT : MLX5_OFFLOAD_EXCL;
+}
+
 static int mlx5e_tc_block_accel_offload(struct net_device *filter,
-					struct mlx5e_priv *priv)
+					struct mlx5e_priv *priv,
+					struct flow_cls_offload *f)
 {
+	enum mlx5_offload_class class = mlx5e_tc_offload_class(priv, f);
 	struct mlx5_core_dev *mdev = priv->mdev;
 	int ret = 0;
 
@@ -5008,24 +5020,27 @@ static int mlx5e_tc_block_accel_offload(struct net_device *filter,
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
+					   struct flow_cls_offload *f)
 {
+	enum mlx5_offload_class class = mlx5e_tc_offload_class(priv, f);
+
 	if (!is_tc_accel_check_needed(filter, priv))
 		return;
 
 	spin_lock_bh(&priv->mdev->offload_block.lock);
-	if (!WARN_ON_ONCE(!priv->mdev->offload_block.num_block_accel))
-		priv->mdev->offload_block.num_block_accel--;
+	if (!WARN_ON_ONCE(!priv->mdev->offload_block.num_block_accel[class]))
+		priv->mdev->offload_block.num_block_accel[class]--;
 	spin_unlock_bh(&priv->mdev->offload_block.lock);
 }
 
@@ -5041,7 +5056,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	if (!mlx5_esw_hold(priv->mdev))
 		return -EBUSY;
 
-	err = mlx5e_tc_block_accel_offload(dev, priv);
+	err = mlx5e_tc_block_accel_offload(dev, priv, f);
 	if (err)
 		goto esw_release;
 
@@ -5090,7 +5105,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 err_free:
 	mlx5e_flow_put(priv, flow);
 out:
-	mlx5e_tc_unblock_accel_offload(dev, priv);
+	mlx5e_tc_unblock_accel_offload(dev, priv, f);
 	mlx5_esw_put(priv->mdev, is_postdecrypt_chain_filter(priv, f));
 esw_release:
 	mlx5_esw_release(priv->mdev);
@@ -5133,7 +5148,7 @@ int mlx5e_delete_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	trace_mlx5e_delete_flower(f);
 	mlx5e_flow_put(priv, flow);
 
-	mlx5e_tc_unblock_accel_offload(dev, priv);
+	mlx5e_tc_unblock_accel_offload(dev, priv, f);
 	mlx5_esw_put(priv->mdev, is_postdecrypt_chain_filter(priv, f));
 	return 0;
 
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index 5e934ac18cc0..7964afb69f11 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -737,6 +737,13 @@ enum mlx5_wc_state {
 	MLX5_WC_STATE_SUPPORTED,
 };
 
+/* Only IPsec packet offload and TC flows on decrypted packets coexist */
+enum mlx5_offload_class {
+	MLX5_OFFLOAD_EXCL,
+	MLX5_OFFLOAD_POSTDECRYPT,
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

