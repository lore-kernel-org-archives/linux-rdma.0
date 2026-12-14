Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278073;
	b=IpUryZGnTQlt52YdVLgMSAAQGgNLfULC+iLaRvJEEUb+gUynzqd+vpMUBtbFIH8Ba2Q2
	 n2Y/TiDwPJbTtqw98n5Li7AwI47F7HS1Nbx+yNRhVMKcifMRMQAfTtyRKjdmRjkNSNbBc
	 /hzh4dnP2f2qrk99UfsaKt4qEOgY1KHrHVW7H/mXMx04O3kbPyQRa4Vpp9uVWSqUOWJo3
	 BlGMUnTX+X6dfhkMuUTJK1IIoQ8a9raYYGY2yxVUUx+nwZtFyj/mmRAkETUPGFnODyR3H
	 4/sFyMMySHdMBctXAvk6jTZ8XUJatnBBc4mvbK2WZxP0cRLmvy/AzVsp/bYTmGYqmMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278073;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nxCVokC4ngwHvPh0R6fbJJ7ZGugniCCOip+Znyo3VsM=;
	b=pacXOzGZnCC0QUfPq7zs/kSjqRRsFfeJBZwL2SiUTG1eLVCTXRVd/8R9AtszEET0T6wI
	 FlJ+NF0K0lH/966VbSXD0+8fAhM6zd8TVzHQkpB/UHviMGt6ErkpFaF7CzjeKPXrYw7BU
	 oG0UNkYOAC7TZWPptCW9AGil/Z1SZtP1kHj2LKwho/E2QqjcVbieW6ix5FUpf5gaQuf51
	 JeNfaKFqLSgIZvsN+l+pgIaDSoN3Kf9l/QnQL5W7AVMaEXsA+99PMcU8njovAzMWiQTa1
	 7qxNaXjFQA9txd5iUPpRiLBT8n+WD77FdCwn6RPjoX/aWpVpGKj+2lWJYO2P7nWWFoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b="n+M+/meJ";
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ABF606A32D;
	Mon, 14 Dec 2026 19:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48ABF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=n+M+/meJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797278070; bh=y9MHJJYSQrDOiOhcycfdSvCihfyvYlvTyKALaOxuqX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=n+M+/meJhTDgEF3nppG5sGQ/8RrvDaCMQwHu8RR5CbC/DZKVmNfZf+IQwsaRMlgf5
	 45uSbKejBgRlKNmncfwoudHJsbGpXSxXbrtFzf2fSVYZsiMexok4Z+r24ow3t5pp78
	 xUUhcmBunmDMh1TzxxnG8qbvzNHYsRo35r5PDfp4Jf4bv/Lvf83ztGOznAQMS1A0+L
	 /aPhivhuGNJObzK8suwbb9mZGXnwzQQG9Yzf4j00Y87mRB+S65i8nRDtnorhM6bvWp
	 +ljdAFRPGexsE9biSetZQTtGMBJomwxu0UImbviYH4Ec7S/jg0ZNLbUduAa8TPiDDr
	 ULc4PhIERn6rA==
Received: from localhost.localdomain (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 62BB544C07B1;
	Mon, 14 Dec 2026 20:54:30 +0100 (CET)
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
Subject: [PATCH net-next 2/4] net/mlx5e: TC, match IPsec decrypted packets in postdecrypt_chain
Date: Mon, 14 Dec 2026 20:54:16 +0100
Message-ID: <20261214195423.1399212-3-acassen@corp.free.fr>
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

Offload an ingress filter to the chain for IPsec decrypted packets when
its chain index equals postdecrypt_chain. This does not depend on
skip_sw. The chain supports neither the goto action nor connection
tracking.

In software, a filter of this chain is only reached through a goto
action. In HW, decrypted packets enter the chain without one.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 Documentation/networking/devlink/mlx5.rst     |  7 +-
 .../mellanox/mlx5/core/en/tc/act/ct.c         |  6 ++
 .../mellanox/mlx5/core/en/tc/act/goto.c       |  8 +++
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 72 +++++++++++++++++--
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  2 +
 5 files changed, 90 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/devlink/mlx5.rst b/Documentation/networking/devlink/mlx5.rst
index 2d96a05fbbb2..79b3217e259d 100644
--- a/Documentation/networking/devlink/mlx5.rst
+++ b/Documentation/networking/devlink/mlx5.rst
@@ -164,9 +164,14 @@ parameters.
      - u32
      - driverinit
      - Index of the TC chain for IPsec decrypted packets in NIC mode. The
-       parameter has no effect in switchdev mode.
+       parameter has no effect in switchdev mode. The chain supports
+       neither the ``goto`` action nor connection tracking.
+
+       In software, a filter of this chain is only reached through a
+       ``goto`` action.
 
        The driver logs a warning when the device cannot provide the chain.
+       It then refuses to offload the filters of this chain.
 
        Default value: 0 (no chain).
    * - ``pcie_cong_inbound_high``
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/ct.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/ct.c
index b6cabe829f19..c7ea7a6fee67 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/ct.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/ct.c
@@ -11,6 +11,12 @@ tc_act_can_offload_ct(struct mlx5e_tc_act_parse_state *parse_state,
 		      int act_index,
 		      struct mlx5_flow_attr *attr)
 {
+	if (attr->flags & MLX5_ATTR_FLAG_POSTDECRYPT) {
+		NL_SET_ERR_MSG_MOD(parse_state->extack,
+				   "ct action is not supported in postdecrypt_chain");
+		return false;
+	}
+
 	return !((act->ct.action & TCA_CT_ACT_COMMIT) &&
 		 flow_action_is_last_entry(parse_state->flow_action, act));
 }
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/goto.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/goto.c
index 0923e6db2d0a..a6ac23972b03 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/goto.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/goto.c
@@ -33,6 +33,14 @@ validate_goto_chain(struct mlx5e_priv *priv,
 		return -EOPNOTSUPP;
 	}
 
+	/* A goto would skip IPsec decryption or go back before it */
+	if ((attr->flags & MLX5_ATTR_FLAG_POSTDECRYPT) ||
+	    mlx5e_tc_is_postdecrypt_chain(tc, dest_chain)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Goto is not supported with postdecrypt_chain");
+		return -EOPNOTSUPP;
+	}
+
 	if (!mlx5_chains_backwards_supported(chains) &&
 	    dest_chain <= attr->chain) {
 		NL_SET_ERR_MSG_MOD(extack, "Goto lower numbered chain isn't supported");
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 06aaf15a6f91..395702bb751f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -254,6 +254,56 @@ mlx5e_tc_postdecrypt_get_ft(struct mlx5e_flow_steering *fs)
 	return tc ? tc->postdecrypt.t : NULL;
 }
 
+bool mlx5e_tc_is_postdecrypt_chain(struct mlx5e_tc_table *tc, u32 chain)
+{
+	return tc && tc->postdecrypt.index && chain == tc->postdecrypt.index;
+}
+
+static bool is_postdecrypt_chain_filter(struct mlx5e_priv *priv,
+					struct flow_cls_offload *f)
+{
+	return mlx5e_tc_is_postdecrypt_chain(mlx5e_fs_get_tc(priv->fs),
+					     f->common.chain_index);
+}
+
+static int mlx5e_tc_postdecrypt_attr_init(struct mlx5e_priv *priv,
+					  struct flow_cls_offload *f,
+					  struct mlx5_flow_attr *attr)
+{
+	struct mlx5e_tc_table *tc = mlx5e_fs_get_tc(priv->fs);
+
+	if (!is_postdecrypt_chain_filter(priv, f))
+		return 0;
+
+	if (!tc->postdecrypt.chains) {
+		NL_SET_ERR_MSG_MOD(f->common.extack,
+				   "postdecrypt_chain is not available");
+		return -EOPNOTSUPP;
+	}
+
+	/* IPsec RX rules write the CT zone and state register */
+	if (flow_rule_match_key(flow_cls_offload_flow_rule(f),
+				FLOW_DISSECTOR_KEY_CT)) {
+		NL_SET_ERR_MSG_MOD(f->common.extack,
+				   "ct matching is not supported in postdecrypt_chain");
+		return -EOPNOTSUPP;
+	}
+
+	/* postdecrypt_chain is chain 0 of its own chains instance */
+	attr->flags |= MLX5_ATTR_FLAG_POSTDECRYPT;
+	attr->chain = 0;
+	return 0;
+}
+
+static struct mlx5_fs_chains *
+mlx5e_nic_attr_chains(struct mlx5e_tc_table *tc, struct mlx5_flow_attr *attr)
+{
+	if (attr->flags & MLX5_ATTR_FLAG_POSTDECRYPT)
+		return tc->postdecrypt.chains;
+
+	return tc->chains;
+}
+
 /* To avoid false lock dependency warning set the tc_ht lock
  * class different than the lock class of the ht being used when deleting
  * last flow from a group and then deleting a group, we get into del_sw_flow_group()
@@ -1331,7 +1381,7 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 	struct mlx5e_tc_table *tc = mlx5e_fs_get_tc(priv->fs);
 	struct mlx5_nic_flow_attr *nic_attr = attr->nic_attr;
 	struct mlx5_flow_destination dest[2] = {};
-	struct mlx5_fs_chains *nic_chains;
+	struct mlx5_fs_chains *nic_chains, *attr_chains;
 	struct mlx5_flow_act flow_act = {
 		.action = attr->action,
 		.flags    = FLOW_ACT_NO_APPEND,
@@ -1341,8 +1391,14 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 	int dest_ix = 0;
 
 	nic_chains = mlx5e_nic_chains(tc);
+	attr_chains = mlx5e_nic_attr_chains(tc, attr);
 	flow_context->flags |= FLOW_CONTEXT_HAS_TAG;
 	flow_context->flow_tag = nic_attr->flow_tag;
+	/* A rule writes the whole flow_tag. Keep the IPsec marker. */
+	if (attr->flags & MLX5_ATTR_FLAG_POSTDECRYPT)
+		flow_context->flow_tag |=
+			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
+				   MLX5E_ACCEL_FLOW_TAG_PROTO_IPSEC);
 
 	if (attr->dest_ft) {
 		dest[dest_ix].type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
@@ -1364,6 +1420,9 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 								 MLX5E_TC_FT_LEVEL);
 			if (IS_ERR(dest[dest_ix].ft))
 				return ERR_CAST(dest[dest_ix].ft);
+		} else if (attr->flags & MLX5_ATTR_FLAG_POSTDECRYPT) {
+			dest[dest_ix].ft =
+				mlx5_chains_get_tc_end_ft(attr_chains);
 		} else {
 			dest[dest_ix].ft = mlx5e_vlan_get_flowtable(vlan);
 		}
@@ -1400,7 +1459,7 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 	mutex_unlock(&tc->t_lock);
 
 	if (attr->chain || attr->prio)
-		ft = mlx5_chains_get_table(nic_chains,
+		ft = mlx5_chains_get_table(attr_chains,
 					   attr->chain, attr->prio,
 					   MLX5E_TC_FT_LEVEL);
 	else
@@ -1423,7 +1482,7 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
 
 err_rule:
 	if (attr->chain || attr->prio)
-		mlx5_chains_put_table(nic_chains,
+		mlx5_chains_put_table(attr_chains,
 				      attr->chain, attr->prio,
 				      MLX5E_TC_FT_LEVEL);
 err_ft_get:
@@ -1495,7 +1554,8 @@ void mlx5e_del_offloaded_nic_rule(struct mlx5e_priv *priv,
 	mlx5_del_flow_rules(rule);
 
 	if (attr->chain || attr->prio)
-		mlx5_chains_put_table(nic_chains, attr->chain, attr->prio,
+		mlx5_chains_put_table(mlx5e_nic_attr_chains(tc, attr),
+				      attr->chain, attr->prio,
 				      MLX5E_TC_FT_LEVEL);
 
 	if (attr->dest_chain)
@@ -4849,6 +4909,10 @@ mlx5e_add_nic_flow(struct mlx5e_priv *priv,
 	parse_attr->filter_dev = filter_dev;
 	mlx5e_flow_attr_init(flow->attr, parse_attr, f);
 
+	err = mlx5e_tc_postdecrypt_attr_init(priv, f, flow->attr);
+	if (err)
+		goto err_free;
+
 	err = parse_cls_flower(flow->priv, flow, &parse_attr->spec,
 			       f, filter_dev);
 	if (err)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
index 3413e646d9ae..d10ba2c9bc9d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
@@ -56,6 +56,7 @@
 			    NIC_FLOW_ATTR_SZ)
 
 struct mlx5_fs_chains *mlx5e_nic_chains(struct mlx5e_tc_table *tc);
+bool mlx5e_tc_is_postdecrypt_chain(struct mlx5e_tc_table *tc, u32 chain);
 int mlx5e_tc_num_filters(struct mlx5e_priv *priv, unsigned long flags);
 
 struct mlx5e_tc_update_priv {
@@ -117,6 +118,7 @@ enum {
 	MLX5_ATTR_FLAG_CT            = BIT(6),
 	MLX5_ATTR_FLAG_TERMINATING   = BIT(7),
 	MLX5_ATTR_FLAG_MTU           = BIT(8),
+	MLX5_ATTR_FLAG_POSTDECRYPT   = BIT(9),
 };
 
 /* Returns true if any of the flags that require skipping further TC/NF processing are set. */
-- 
2.43.0

