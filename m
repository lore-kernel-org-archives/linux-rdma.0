Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502203;
	b=vf1+9vG0tZxE/g7w+hvh6INvAaX4RzaIR74z0wEnGuPkf6K2utHYJenmBLejv0kZeA0A
	 8gOODY8RYuq4UBCygU3Ve6WRvW0TyP6dXPZIwUw3Tm4xTdgX3KHKwUt9dV20E0BQYDly9
	 IMEAQX15sIpTGTnldyHdVVoqdWDxGsviLf6btaMZypKiLUy+RlA5zeKq04nMIfw9ZT8LQ
	 kcXFeEcNpQfTEfIkWwCF5EyQ4kr/7xKvJGnI9kyZJKLZVTVU5sHpvFyZ05MVddMkK0XzW
	 ud/Vo58/+4lnwD6giD+DJXvj5F6t6iI03aNtEEqtDHzG9BSLaDO1nSAMzF6JXpkPG1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502203;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6a9jUmMR4je9YV4kA8HuMdYKmbL6KFJAC0W2b+iL6DU=;
	b=sUoF6CZWA1yjjSJoK535WGFLan1NWRg4e0njmAL+ADSshQUMzKkJeiK2JjLVbEQY6XCD
	 tDQn34t7jNKGoKQn2r9RxQ22HC7wFasIV++1KqT+7XtyscIdKzMi5Jy/xvq+HCA4oK76p
	 Pxhz2tLfa9+RWeHHKtijop+vCq9Sn6+rzVEwwuW74NclO74Uh/NH2uYtr9EJTHJ4P0Jiu
	 3fvh5fCXmc4DabnTM4MdHQ4hR617/a1RoVrcc9/OiO0b2Zj7BLnJ4Bd1138V1oVsnZSAy
	 GcApXjeDm7pXGljctOsRJ/9xO8sSB13j1c2xlibfPRASsT1R6X5v4b86BLr5sUqUkmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=KqQTGAJ8;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5323A606A6AF;
	Thu, 17 Dec 2026 10:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5323A606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=KqQTGAJ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797502200; bh=Q+r4zXxdv1Ysj8uwJMtOREBxU80ICpDvE1JAZ7TW390=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KqQTGAJ8LoksU90MXiJEY/CybtwqXciRoQAS63mQv9vNHUdZdFCC37bheUdGsuGyF
	 /g2bIZOgWvhfmrflxQurW/3daPKldSGZOsfc6eAkOB/+BvqMBce3ShiJKrNwMDuC9Q
	 zLf8UR4wo2rTgmte+t9Hbmjb+4Ezgqs1z09kFyNcfmYqhGDVWAGWTxrPv5UU9aENoz
	 oIei8bSqIdPwY/HK4As7mJMutBJgjnPXuVp1rWK+6HZ2MoUsL/QQ1c/yEXZTUgedmn
	 0dm9yDRC8w/iv68cpnN3mlKu4HlGqNf7dEfvlSO4aALEwbLWFLFnTZiIiHrTr5x5pR
	 Vl8Y0Saz+psyQ==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id 3502544C01C8;
	Thu, 17 Dec 2026 11:10:00 +0100 (CET)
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
	Jianbo Liu <jianbol@nvidia.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v6 6/7] net/mlx5e: TC, match the GTP-U TEID in NIC flows
Date: Thu, 17 Dec 2026 11:09:50 +0100
Message-ID: <20261217100953.1155893-7-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217100953.1155893-1-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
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

With skbedit queue_mapping, one flower rule on the GTP-U TEID steers a
block of sessions to an RX queue:

  tc filter add dev <dev> ingress protocol ip flower skip_sw \
      ip_proto udp dst_port 2152 gtpu_teid <teid>/<mask> \
      action skbedit queue_mapping <q> skip_sw

Program the TEID and the GTP version in the GTP-U fields of the misc
parameters 3. The flex parser reads them.

Only NIC flows take the key. They are the ones offloading queue_mapping.
Eswitch flows can follow with a user.

Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
flex parser profile 3.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index a9b0cbf3458f..c22309626ff9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -40,6 +40,7 @@
 #include <linux/rhashtable.h>
 #include <linux/refcount.h>
 #include <linux/completion.h>
+#include <linux/bitfield.h>
 #include <net/arp.h>
 #include <net/bareudp.h>
 #include <net/bonding.h>
@@ -75,6 +76,8 @@
 
 #define MLX5E_TC_TABLE_NUM_GROUPS 4
 #define MLX5E_TC_TABLE_MAX_GROUP_SIZE BIT(18)
+/* The version leads the first word of the GTP-U header */
+#define MLX5E_GTPU_DW_0_VERSION GENMASK(31, 29)
 
 struct mlx5e_tc_table {
 	/* Protects the dynamic assignment of the t parameter
@@ -2744,6 +2747,7 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 	      BIT_ULL(FLOW_DISSECTOR_KEY_ETH_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_VLAN) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_CVLAN) |
+	      BIT_ULL(FLOW_DISSECTOR_KEY_GTPU) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV4_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV6_ADDRS) |
 	      BIT_ULL(FLOW_DISSECTOR_KEY_PORTS) |
@@ -3148,6 +3152,35 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
 			spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
 		}
 	}
+	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_GTPU)) {
+		u32 parsers = MLX5_CAP_GEN(priv->mdev, flex_parser_protocols);
+		struct flow_match_gtpu match;
+
+		if (mlx5e_is_eswitch_flow(flow)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Matching on GTP-U TEID is only supported in NIC flows");
+			return -EOPNOTSUPP;
+		}
+		if (!(parsers & MLX5_FLEX_PARSER_GTPU_DW_0_ENABLED) ||
+		    !(parsers & MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Matching on GTP-U TEID is not supported");
+			return -EOPNOTSUPP;
+		}
+
+		flow_rule_match_gtpu(rule, &match);
+		MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_dw_0,
+			 FIELD_PREP(MLX5E_GTPU_DW_0_VERSION,
+				    match.mask->version));
+		MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_dw_0,
+			 FIELD_PREP(MLX5E_GTPU_DW_0_VERSION,
+				    match.key->version));
+		MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_teid,
+			 be32_to_cpu(match.mask->teid));
+		MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_teid,
+			 be32_to_cpu(match.key->teid));
+		spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
+	}
 	/* Currently supported only for MPLS over UDP */
 	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_MPLS) &&
 	    !netif_is_bareudp(filter_dev)) {
-- 
2.43.0

