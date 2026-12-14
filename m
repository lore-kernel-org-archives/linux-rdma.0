Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278073;
	b=r9dRGW8OxBnsve0aPGLCmMSY9geosGcYymoZwjSOssYSMoxBVQZ3pXWWEQWtpYQQujfd
	 dEKQLcjQVrzjZuHv13kTwVn4NywyoJjrKdg11stqURzSYfrXr0azPZwbF5duRz4vsdUmP
	 0GKgaRffX4+eMwYIsJcSiQR6NL6hmuwcg7orT7SDu/qdWWUatRyveZF8aRncTEZcwqUqz
	 /WbdZLggqZCpfeGk5hXQju+TZQpkyc1ky5Ky1YCbrbdu4xwfBpYG81/UDqKSE5Ge64iOU
	 RLB1df/5cpk5z5UW43jOysEqG9wdhPsSlLbWZ9LVlU7ZuBf2R+v9WPrBvqqNFo6qXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y8swdc2i4m4Y+kwx/UOCNVqNmP1hiYLGnwcrvZGnQf0=;
	b=V9d2W4SNOFGd23lAfuCgGz4/CYbrRtxumtg6Bgske+fzTJHVdhP3Fv3rN/EHrCgR3T0Y
	 hyVL7L6x6j/FjjkctymMisFtK65oCP0A6kgK7ue9pTRWEb0vui8ozeWtBeaeqj8cBhfLh
	 0vumxH+kL3P/HUCYrr6KxwVNlnlgIu2yLqVXsAFXVkZxde7/vTkXSobJ30LbvttpzUVX3
	 Va13TuYsPXdfewvbX5bejb8Cz1Hnu/9X6ksrRtu3Rk5DuE9gRy9VpeRSK3B1gEH4iC4Uu
	 cAqPivhFVCpgNo8lrxVPwo5uFKbyVr/VWtqRBA6WbuT+65oZ0nTphjFw2/m9epvuH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b="l/a452r8";
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17620606A329;
	Mon, 14 Dec 2026 19:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17620606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=l/a452r8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797278070; bh=wH1Lp3WTjuwAsmk96wgco/7cDRzuARaSr4f7nk+a0b8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l/a452r8GofhEINk7EjtsXfbpPqsbDoEOX8I1s7Kp4h7pr+PZ2uAavMJEbghXwGEF
	 Ar3bY8HfJPp3smm/mlQY32yJhcoTSl2S0c7lg+O3H7n+MV4vWb4Zc8/s0qF6oraVeI
	 09Fh2+kh4IHkVPZasTPzIN/DR+N+qsvGbenwUycysQyi579WnEng9on5LYFPjSq640
	 y10DP0msvW1Z4SkMOd3tCfSJtIVV+lumPKda7M92njvBKYNPOERl50OlpK+l82EWVc
	 j7Q80K/VM4lEUr9wF6pNA8Q6z6oz8CDvX9NNbWd8EoTdEnK1UkrkWZ+rZDJWr9LBqp
	 blA7mpviiuFSA==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id E22A944C0715;
	Mon, 14 Dec 2026 20:54:29 +0100 (CET)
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
Subject: [PATCH net-next 1/4] net/mlx5e: TC, add a chain for IPsec decrypted packets
Date: Mon, 14 Dec 2026 20:54:15 +0100
Message-ID: <20261214195423.1399212-2-acassen@corp.free.fr>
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

In NIC mode, an offloaded TC filter matches a packet before IPsec
decryption. No offloaded filter can match a decrypted packet.

Add the devlink driverinit param postdecrypt_chain. Its value is the
index of a TC chain for IPsec decrypted packets. The default value zero
creates no chain.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/networking/devlink/mlx5.rst     |  9 ++
 .../net/ethernet/mellanox/mlx5/core/devlink.c | 24 +++++
 .../net/ethernet/mellanox/mlx5/core/devlink.h |  1 +
 .../net/ethernet/mellanox/mlx5/core/en/fs.h   |  1 +
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 14 +--
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 90 +++++++++++++++++++
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  5 ++
 7 files changed, 139 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/devlink/mlx5.rst b/Documentation/networking/devlink/mlx5.rst
index eedb6d1379b2..2d96a05fbbb2 100644
--- a/Documentation/networking/devlink/mlx5.rst
+++ b/Documentation/networking/devlink/mlx5.rst
@@ -160,6 +160,15 @@ parameters.
      - u32
      - driverinit
      - Control the size (in packets) of the hairpin queues.
+   * - ``postdecrypt_chain``
+     - u32
+     - driverinit
+     - Index of the TC chain for IPsec decrypted packets in NIC mode. The
+       parameter has no effect in switchdev mode.
+
+       The driver logs a warning when the device cannot provide the chain.
+
+       Default value: 0 (no chain).
    * - ``pcie_cong_inbound_high``
      - u16
      - driverinit
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c b/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
index 30a97e48dda7..a0b21a60ace8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2019 Mellanox Technologies */
 
 #include <devlink.h>
+#include <net/pkt_cls.h>
 
 #include "mlx5_core.h"
 #include "fw_reset.h"
@@ -559,6 +560,20 @@ static int mlx5_devlink_num_doorbells_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int
+mlx5_devlink_postdecrypt_chain_validate(struct devlink *devlink, u32 id,
+					union devlink_param_value *val,
+					struct netlink_ext_ack *extack)
+{
+	if (val->vu32 > TC_ACT_EXT_VAL_MASK) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Specified chain index exceeds upper limit");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mlx5_devlink_hairpin_params_init_values(struct devlink *devlink)
 {
 	struct mlx5_core_dev *dev = devlink_priv(devlink);
@@ -641,6 +656,10 @@ static const struct devlink_param mlx5_devlink_eth_params[] = {
 	DEVLINK_PARAM_GENERIC(NUM_DOORBELLS,
 			      BIT(DEVLINK_PARAM_CMODE_DRIVERINIT), NULL, NULL,
 			      mlx5_devlink_num_doorbells_validate),
+	DEVLINK_PARAM_DRIVER(MLX5_DEVLINK_PARAM_ID_POSTDECRYPT_CHAIN,
+			     "postdecrypt_chain", DEVLINK_PARAM_TYPE_U32,
+			     BIT(DEVLINK_PARAM_CMODE_DRIVERINIT), NULL, NULL,
+			     mlx5_devlink_postdecrypt_chain_validate),
 };
 
 static int mlx5_devlink_eth_params_register(struct devlink *devlink)
@@ -668,6 +687,11 @@ static int mlx5_devlink_eth_params_register(struct devlink *devlink)
 	devl_param_driverinit_value_set(devlink,
 					DEVLINK_PARAM_GENERIC_ID_NUM_DOORBELLS,
 					&value);
+
+	value.vu32 = 0;
+	devl_param_driverinit_value_set(devlink,
+					MLX5_DEVLINK_PARAM_ID_POSTDECRYPT_CHAIN,
+					&value);
 	return 0;
 }
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/devlink.h b/drivers/net/ethernet/mellanox/mlx5/core/devlink.h
index b4092eadfe53..659f4c5779c5 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/devlink.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/devlink.h
@@ -31,6 +31,7 @@ enum mlx5_devlink_param_id {
 	MLX5_DEVLINK_PARAM_ID_PCIE_CONG_OUT_HIGH,
 	MLX5_DEVLINK_PARAM_ID_CQE_COMPRESSION_TYPE,
 	MLX5_DEVLINK_PARAM_ID_SWP_L4_CSUM_MODE,
+	MLX5_DEVLINK_PARAM_ID_POSTDECRYPT_CHAIN,
 };
 
 struct mlx5_trap_ctx {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h b/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
index aa370227b7bc..db30275a30e8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
@@ -95,6 +95,7 @@ enum {
 	MLX5E_ACCEL_FS_POL_MISS_FT_LEVEL,
 	MLX5E_ACCEL_FS_ESP_FT_ROCE_LEVEL,
 #endif
+	MLX5E_TC_POSTDECRYPT_FT_LEVEL,
 #if defined(CONFIG_MLX5_EN_PSP)
 	MLX5E_ACCEL_FS_PSP_FT_LEVEL = MLX5E_INNER_TTC_FT_LEVEL + 1,
 	MLX5E_ACCEL_FS_PSP_ERR_FT_LEVEL,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index b6b81f133566..9fdaece133d9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -6,6 +6,7 @@
 #include "en/fs.h"
 #include "en_accel/en_accel.h"
 #include "en_accel/flow_tag.h"
+#include "en_tc.h"
 #include "eswitch.h"
 #include "ipsec.h"
 #include "fs_core.h"
@@ -587,14 +588,16 @@ static int ipsec_miss_create(struct mlx5_core_dev *mdev,
 }
 
 static struct mlx5_flow_destination
-ipsec_rx_decrypted_pkt_def_dest(struct mlx5_ttc_table *ttc, u32 family)
+ipsec_rx_decrypted_pkt_def_dest(struct mlx5e_flow_steering *fs,
+				struct mlx5_ttc_table *ttc, u32 family)
 {
 	struct mlx5_flow_destination dest;
 
 	if (!mlx5_ttc_has_esp_flow_group(ttc))
 		return mlx5_ttc_get_default_dest(ttc, family2tt(family));
 
-	dest.ft = mlx5_get_ttc_flow_table(ttc);
+	dest.ft = mlx5e_tc_postdecrypt_get_ft(fs) ?:
+		  mlx5_get_ttc_flow_table(ttc);
 	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
 
 	return dest;
@@ -616,7 +619,7 @@ static void handle_ipsec_rx_bringup(struct mlx5e_ipsec *ipsec, u32 family)
 	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(ipsec->fs, false);
 	struct mlx5_flow_destination old_dest, new_dest;
 
-	old_dest = ipsec_rx_decrypted_pkt_def_dest(ttc, family);
+	old_dest = ipsec_rx_decrypted_pkt_def_dest(ipsec->fs, ttc, family);
 
 	mlx5_ipsec_fs_roce_rx_create(ipsec->mdev, ipsec->roce, ns, &old_dest, family,
 				     MLX5E_ACCEL_FS_ESP_FT_ROCE_LEVEL, MLX5E_NIC_PRIO);
@@ -634,7 +637,7 @@ static void handle_ipsec_rx_cleanup(struct mlx5e_ipsec *ipsec, u32 family)
 
 	old_dest.ft = mlx5_ipsec_fs_roce_ft_get(ipsec->roce, family);
 	old_dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
-	new_dest = ipsec_rx_decrypted_pkt_def_dest(ttc, family);
+	new_dest = ipsec_rx_decrypted_pkt_def_dest(ipsec->fs, ttc, family);
 	ipsec_rx_update_default_dest(rx, &old_dest, &new_dest);
 
 	mlx5_ipsec_fs_roce_rx_destroy(ipsec->roce, family, ipsec->mdev);
@@ -786,7 +789,8 @@ static int ipsec_rx_status_pass_dest_get(struct mlx5e_ipsec *ipsec,
 	if (rx == ipsec->rx_esw)
 		return mlx5_esw_ipsec_rx_status_pass_dest_get(ipsec, dest);
 
-	*dest = ipsec_rx_decrypted_pkt_def_dest(attr->ttc, attr->family);
+	*dest = ipsec_rx_decrypted_pkt_def_dest(ipsec->fs, attr->ttc,
+						attr->family);
 	err = mlx5_ipsec_fs_roce_rx_create(ipsec->mdev, ipsec->roce, attr->ns, dest,
 					   attr->family, MLX5E_ACCEL_FS_ESP_FT_ROCE_LEVEL,
 					   attr->prio);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 707af8f014e8..06aaf15a6f91 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -46,6 +46,7 @@
 #include <net/dst_metadata.h>
 #include "devlink.h"
 #include "en.h"
+#include "en_accel/ipsec.h"
 #include "en/tc/post_act.h"
 #include "en/tc/act_stats.h"
 #include "en_rep.h"
@@ -86,6 +87,12 @@ struct mlx5e_tc_table {
 	struct mlx5_flow_table		*miss_t;
 	struct mlx5_fs_chains           *chains;
 	struct mlx5e_post_act		*post_act;
+	/* TC chain for IPsec decrypted packets */
+	struct {
+		struct mlx5_fs_chains	*chains;
+		struct mlx5_flow_table	*t;
+		u32			index;
+	} postdecrypt;
 
 	struct rhashtable               ht;
 
@@ -168,6 +175,85 @@ struct mlx5_fs_chains *mlx5e_nic_chains(struct mlx5e_tc_table *tc)
 	return tc->chains;
 }
 
+static u32
+mlx5e_get_devlink_param_postdecrypt_chain(struct mlx5_core_dev *mdev)
+{
+	const u32 param_id = MLX5_DEVLINK_PARAM_ID_POSTDECRYPT_CHAIN;
+	struct devlink *devlink = priv_to_devlink(mdev);
+	union devlink_param_value val;
+	int err;
+
+	err = devl_param_driverinit_value_get(devlink, param_id, &val);
+	return err ? 0 : val.vu32;
+}
+
+/* With a chain mapping, a miss overwrites the IPsec SA handle in reg_b.
+ * The TTC ESP flow group keeps decrypted ESP packets away from IPsec RX.
+ */
+static void mlx5e_tc_postdecrypt_init(struct mlx5e_priv *priv,
+				      struct mlx5e_tc_table *tc)
+{
+	u32 index = mlx5e_get_devlink_param_postdecrypt_chain(priv->mdev);
+	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(priv->fs, false);
+	struct mlx5_core_dev *mdev = priv->mdev;
+	struct mlx5_chains_attr attr = {};
+	struct mlx5_fs_chains *chains;
+	struct mlx5_flow_table *t;
+
+	tc->postdecrypt.index = index;
+	if (!index)
+		return;
+
+	/* The packet offload cap is not set yet when leaving switchdev */
+	if (!mlx5_ipsec_device_caps(mdev) ||
+	    !MLX5_CAP_FLOWTABLE_NIC_RX(mdev, ignore_flow_level) ||
+	    !mlx5_ttc_has_esp_flow_group(ttc))
+		goto err;
+
+	attr.flags = MLX5_CHAINS_AND_PRIOS_SUPPORTED |
+		     MLX5_CHAINS_IGNORE_FLOW_LEVEL_SUPPORTED;
+	attr.ns = MLX5_FLOW_NAMESPACE_KERNEL;
+	attr.max_grp_num = MLX5E_TC_TABLE_NUM_GROUPS;
+	attr.default_ft = mlx5_get_ttc_flow_table(ttc);
+	attr.fs_base_prio = MLX5E_NIC_PRIO;
+	attr.fs_base_level = MLX5E_TC_POSTDECRYPT_FT_LEVEL;
+
+	chains = mlx5_chains_create(mdev, &attr);
+	if (IS_ERR(chains))
+		goto err;
+
+	t = mlx5_chains_get_table(chains, 0, 1, MLX5E_TC_FT_LEVEL);
+	if (IS_ERR(t))
+		goto err_table;
+
+	tc->postdecrypt.chains = chains;
+	tc->postdecrypt.t = t;
+	return;
+
+err_table:
+	mlx5_chains_destroy(chains);
+err:
+	mlx5_core_warn(mdev, "postdecrypt_chain %u is not available\n", index);
+}
+
+static void mlx5e_tc_postdecrypt_cleanup(struct mlx5e_tc_table *tc)
+{
+	if (!tc->postdecrypt.chains)
+		return;
+
+	mlx5_chains_put_table(tc->postdecrypt.chains, 0, 1, MLX5E_TC_FT_LEVEL);
+	mlx5_chains_destroy(tc->postdecrypt.chains);
+	memset(&tc->postdecrypt, 0, sizeof(tc->postdecrypt));
+}
+
+struct mlx5_flow_table *
+mlx5e_tc_postdecrypt_get_ft(struct mlx5e_flow_steering *fs)
+{
+	struct mlx5e_tc_table *tc = mlx5e_fs_get_tc(fs);
+
+	return tc ? tc->postdecrypt.t : NULL;
+}
+
 /* To avoid false lock dependency warning set the tc_ht lock
  * class different than the lock class of the ht being used when deleting
  * last flow from a group and then deleting a group, we get into del_sw_flow_group()
@@ -5364,6 +5450,8 @@ int mlx5e_tc_nic_init(struct mlx5e_priv *priv)
 	tc->ct = mlx5_tc_ct_init(priv, tc->chains, &tc->mod_hdr,
 				 MLX5_FLOW_NAMESPACE_KERNEL, tc->post_act);
 
+	mlx5e_tc_postdecrypt_init(priv, tc);
+
 	tc->netdevice_nb.notifier_call = mlx5e_tc_netdev_event;
 	err = register_netdevice_notifier_dev_net(priv->netdev,
 						  &tc->netdevice_nb,
@@ -5389,6 +5477,7 @@ int mlx5e_tc_nic_init(struct mlx5e_priv *priv)
 					      &tc->netdevice_nb,
 					      &tc->netdevice_nn);
 err_reg:
+	mlx5e_tc_postdecrypt_cleanup(tc);
 	mlx5_tc_ct_clean(tc->ct);
 	mlx5e_tc_post_act_destroy(tc->post_act);
 	mlx5_chains_destroy(tc->chains);
@@ -5432,6 +5521,7 @@ void mlx5e_tc_nic_cleanup(struct mlx5e_priv *priv)
 	}
 	mutex_destroy(&tc->t_lock);
 
+	mlx5e_tc_postdecrypt_cleanup(tc);
 	mlx5_tc_ct_clean(tc->ct);
 	mlx5e_tc_post_act_destroy(tc->post_act);
 	mapping_destroy(tc->mapping);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
index 53b6043e33d2..3413e646d9ae 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
@@ -393,6 +393,8 @@ bool mlx5e_tc_update_skb(struct mlx5_cqe64 *cqe, struct sk_buff *skb,
 			 struct mlx5_tc_ct_priv *ct_priv,
 			 u32 zone_restore_id, u32 tunnel_id,
 			 struct mlx5e_tc_update_priv *tc_priv);
+struct mlx5_flow_table *
+mlx5e_tc_postdecrypt_get_ft(struct mlx5e_flow_steering *fs);
 #else /* CONFIG_MLX5_CLS_ACT */
 static inline struct mlx5e_tc_table *mlx5e_tc_table_alloc(void) { return NULL; }
 static inline void mlx5e_tc_table_free(struct mlx5e_tc_table *tc) {}
@@ -401,6 +403,9 @@ static inline bool mlx5e_cqe_regb_chain(struct mlx5_cqe64 *cqe)
 static inline bool
 mlx5e_tc_update_skb_nic(struct mlx5_cqe64 *cqe, struct sk_buff *skb)
 { return true; }
+static inline struct mlx5_flow_table *
+mlx5e_tc_postdecrypt_get_ft(struct mlx5e_flow_steering *fs)
+{ return NULL; }
 #endif
 
 int mlx5e_tc_action_miss_mapping_get(struct mlx5e_priv *priv, struct mlx5_flow_attr *attr,
-- 
2.43.0

