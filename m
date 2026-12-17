Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543862;
	b=5Y4SKU37BKLrm4r1hfyfr/JdHjsh96OYunHHvomoiS7yJjjgnR8KveaqY9QlLrocB0lX
	 qA/FCQEnc+Kei9BU8K/lXzQoG0vZyIKuTUsFi9Mb5v7kkZzWedvkmpBnTD5l76UZvbORG
	 wEfYMwVso8n4LquQlcj5GI2/eWePPZA7AbV5bUGb+MASXiRn4XPTatqtzqTz3hhELyZRb
	 j2UPCXA6p4jYrbuviC/WmLTdFaDtjNMTjirewtEeppkqJrs+qASNYMjnhL2qc5MQaiXf2
	 EH/9OwJQ003BsIq02Ztm4US6Y0f2pCUbGbEg5MD+SPUC0V6wwXQGjUTdROOQENwoe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7TjVBo/rLLi9N9BN2wXhD2lGArrXiPGP4kvE5m6eyVI=;
	b=VUP2vbP9nQ2C5phe6w2t8awPBh/KZYZAtycmS3PK6zFjTlShyhHqYnDMO7yt0RNw3Btx
	 y5JNq43I+BQmdsdMb1cpwuY7QRcQ6V6oLCJpODUzLkJd9aY2g3G02eklN+h/B5b56lLGX
	 1Dpx/t0480vZ3BBE5RawqXJeXyHLfjixOK0zaIL6tJ5KNfS9enQZDTqQ40Wjq7WK4qCmM
	 lzieAkB9wky0On3/t8/ZIkHlK5bvC5Tk+5JqORrcMIZnIbjfRi9XkMjxfxMoW54Wpw5Nx
	 gNNMLy1CMI2k4mNSZ+eumGkpI2UD2SMvu7SfdVgVl4QCzbrdixqrHY05mF1U6QAi5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=YoDnThmH;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35D4606A329;
	Thu, 17 Dec 2026 21:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35D4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=YoDnThmH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797543860; bh=vNBeyInphqUeBWVL3z0pYnXbZ7XQs7JbeVp5ARLGdxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YoDnThmHJoBNTT2rz/p1fauiewl+DPcpCs2nxMjlq1XBCnevGIYYcmtNCbQcRmRz8
	 Ff5VD4pJ55IEDNSt0mkGCgYIRLpw+6qnH9fV/Jpz8NOPYypVbV8PJSbq6mjvplTaxO
	 fdi+q7Fuu9j5LhcVQPLkoGW+/k7r81nm20aO6jqLv3+KSo3M/RQcjwSb4OhhkIBuUr
	 Wsw0Z6qN3WTjfkd6ooe4UYRMf6eWxry74BkhAKmOk+8GwQIPDPGvpc29OcDkzxO2sI
	 lMwCbvqdgs34TVdvucU4VRsMSWDdH5JYDxBKN0/av4J7oW69EioEl9+x+iL/wx5Qoc
	 u+/KeNfbUuFJQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id DA9DF44C028C;
	Thu, 17 Dec 2026 22:44:19 +0100 (CET)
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
Subject: [PATCH net-next v2 2/4] net/mlx5e: TC, add a table for IPsec decrypted packets
Date: Thu, 17 Dec 2026 22:44:09 +0100
Message-ID: <20261217214412.1857499-3-acassen@corp.free.fr>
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

In software, xfrm_input() passes the inner packet of a tunnel mode SA
back to the receive path. TC ingress then matches it at chain 0. In NIC
mode, an offloaded TC filter only matches a packet before IPsec
decryption.

Add a TC table for IPsec decrypted packets. It forwards them to the
root table of chain 0 while the device has offloaded filters. It
forwards them to the TTC table the rest of the time. Without filter, an
IPsec decrypted packet takes one more table lookup. TC offload and
IPsec offload are still mutually exclusive.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    |  14 ++-
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 103 +++++++++++++++++-
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |   5 +
 3 files changed, 116 insertions(+), 6 deletions(-)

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
index 6fff9a16b28c..cc99d3d9fb7d 100644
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
@@ -86,6 +87,11 @@ struct mlx5e_tc_table {
 	struct mlx5_flow_table		*miss_t;
 	struct mlx5_fs_chains           *chains;
 	struct mlx5e_post_act		*post_act;
+	/* IPsec decrypted packets go to the root table while it exists */
+	struct {
+		struct mlx5_flow_table	*t;
+		struct mlx5_flow_handle	*rule;
+	} postdecrypt;
 
 	struct rhashtable               ht;
 
@@ -168,6 +174,84 @@ struct mlx5_fs_chains *mlx5e_nic_chains(struct mlx5e_tc_table *tc)
 	return tc->chains;
 }
 
+static int mlx5e_tc_postdecrypt_set_dest(struct mlx5e_tc_table *tc,
+					 struct mlx5_flow_table *ft)
+{
+	struct mlx5_flow_destination dest = {
+		.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE,
+		.ft = ft,
+	};
+
+	if (!tc->postdecrypt.rule)
+		return 0;
+
+	return mlx5_modify_rule_destination(tc->postdecrypt.rule, &dest, NULL);
+}
+
+/* The TTC ESP flow group keeps decrypted ESP packets away from IPsec RX */
+static void mlx5e_tc_postdecrypt_init(struct mlx5e_priv *priv,
+				      struct mlx5e_tc_table *tc)
+{
+	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(priv->fs, false);
+	struct mlx5_flow_table_attr ft_attr = {};
+	struct mlx5_core_dev *mdev = priv->mdev;
+	struct mlx5_flow_destination dest = {};
+	MLX5_DECLARE_FLOW_ACT(flow_act);
+	struct mlx5_flow_namespace *ns;
+	struct mlx5_flow_handle *rule;
+	struct mlx5_flow_table *t;
+
+	/* The packet offload cap is not set yet when leaving switchdev */
+	if (!mlx5_ipsec_device_caps(mdev) ||
+	    !MLX5_CAP_FLOWTABLE_NIC_RX(mdev, ignore_flow_level) ||
+	    !mlx5_ttc_has_esp_flow_group(ttc))
+		return;
+
+	ft_attr.flags = MLX5_FLOW_TABLE_UNMANAGED;
+	ft_attr.prio = MLX5E_TC_PRIO;
+	ft_attr.level = MLX5E_TC_FT_LEVEL + 1;
+	ft_attr.max_fte = 1;
+	ft_attr.autogroup.max_num_groups = 1;
+	ns = mlx5_get_flow_namespace(mdev, MLX5_FLOW_NAMESPACE_KERNEL);
+	t = mlx5_create_auto_grouped_flow_table(ns, &ft_attr);
+	if (IS_ERR(t))
+		goto err;
+
+	flow_act.flags = FLOW_ACT_IGNORE_FLOW_LEVEL;
+	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
+	dest.ft = mlx5_get_ttc_flow_table(ttc);
+	rule = mlx5_add_flow_rules(t, NULL, &flow_act, &dest, 1);
+	if (IS_ERR(rule))
+		goto err_rule;
+
+	tc->postdecrypt.t = t;
+	tc->postdecrypt.rule = rule;
+	return;
+
+err_rule:
+	mlx5_destroy_flow_table(t);
+err:
+	mlx5_core_warn(mdev, "Failed to create tc postdecrypt table\n");
+}
+
+static void mlx5e_tc_postdecrypt_cleanup(struct mlx5e_tc_table *tc)
+{
+	if (!tc->postdecrypt.rule)
+		return;
+
+	mlx5_del_flow_rules(tc->postdecrypt.rule);
+	mlx5_destroy_flow_table(tc->postdecrypt.t);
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
@@ -1253,6 +1337,7 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 	struct mlx5_flow_handle *rule;
 	struct mlx5_flow_table *ft;
 	int dest_ix = 0;
+	int err;
 
 	nic_chains = mlx5e_nic_chains(tc);
 	flow_context->flags |= FLOW_CONTEXT_HAS_TAG;
@@ -1310,6 +1395,16 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 			rule = ERR_CAST(tc->t);
 			goto err_ft_get;
 		}
+
+		err = mlx5e_tc_postdecrypt_set_dest(tc, tc->t);
+		if (err) {
+			mlx5_chains_put_table(nic_chains, 0, 1,
+					      MLX5E_TC_FT_LEVEL);
+			tc->t = NULL;
+			mutex_unlock(&tc->t_lock);
+			rule = ERR_PTR(err);
+			goto err_ft_get;
+		}
 	}
 	mutex_unlock(&tc->t_lock);
 
@@ -1430,6 +1525,7 @@ static void mlx5e_tc_free_parse_attr(struct mlx5_flow_attr *attr)
 static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
 				  struct mlx5e_tc_flow *flow)
 {
+	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(priv->fs, false);
 	struct mlx5e_tc_table *tc = mlx5e_fs_get_tc(priv->fs);
 	struct mlx5_flow_attr *attr = flow->attr;
 
@@ -1443,7 +1539,8 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
 	 */
 	mutex_lock(&tc->t_lock);
 	if (!mlx5e_tc_num_filters(priv, MLX5_TC_FLAG(NIC_OFFLOAD)) &&
-	    !IS_ERR_OR_NULL(tc->t)) {
+	    !IS_ERR_OR_NULL(tc->t) &&
+	    !mlx5e_tc_postdecrypt_set_dest(tc, mlx5_get_ttc_flow_table(ttc))) {
 		mlx5_chains_put_table(mlx5e_nic_chains(tc), 0, 1, MLX5E_TC_FT_LEVEL);
 		tc->t = NULL;
 	}
@@ -5370,6 +5467,8 @@ int mlx5e_tc_nic_init(struct mlx5e_priv *priv)
 	tc->ct = mlx5_tc_ct_init(priv, tc->chains, &tc->mod_hdr,
 				 MLX5_FLOW_NAMESPACE_KERNEL, tc->post_act);
 
+	mlx5e_tc_postdecrypt_init(priv, tc);
+
 	tc->netdevice_nb.notifier_call = mlx5e_tc_netdev_event;
 	err = register_netdevice_notifier_dev_net(priv->netdev,
 						  &tc->netdevice_nb,
@@ -5395,6 +5494,7 @@ int mlx5e_tc_nic_init(struct mlx5e_priv *priv)
 					      &tc->netdevice_nb,
 					      &tc->netdevice_nn);
 err_reg:
+	mlx5e_tc_postdecrypt_cleanup(tc);
 	mlx5_tc_ct_clean(tc->ct);
 	mlx5e_tc_post_act_destroy(tc->post_act);
 	mlx5_chains_destroy(tc->chains);
@@ -5432,6 +5532,7 @@ void mlx5e_tc_nic_cleanup(struct mlx5e_priv *priv)
 
 	rhashtable_free_and_destroy(&tc->ht, _mlx5e_tc_del_flow, NULL);
 
+	mlx5e_tc_postdecrypt_cleanup(tc);
 	if (!IS_ERR_OR_NULL(tc->t)) {
 		mlx5_chains_put_table(tc->chains, 0, 1, MLX5E_TC_FT_LEVEL);
 		tc->t = NULL;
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

