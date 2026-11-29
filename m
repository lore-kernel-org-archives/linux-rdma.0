Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953902;
	b=NNQ4vu4obFTLa6+mNp+yIseP7JuBogetVDQp3egKyWL+CGVe3e6q1PbTncG2rhVVhDsh
	 B9SrUi6UGnOyOb3VNSD0VnObii6Z5jWtju+7+ku0tVVzZcXe1EO6hijW+1yvY3BgmTx4u
	 RsTXsgN1PrVOSnajsKqW/YTYxH6J0J1EmMnpH3+2VuwyOEmK6EFU5oh0nRd59i8I1t4x/
	 EAkys1zmfTfktxWTUeRengmTz5Ru3uPYADT80k2v8mvOXDhI7c4KQbysg9yCvOv8iJwg9
	 cHxRKMhMqW85JymrwGJ3xkgDtpzK307nN06oouDYqG05rFXnX3gT13g3DOjW0UVgouw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953902;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jv+i8Qor8IVzPEyYRL7jKcJOTR914monn8bn4qzd1i8=;
	b=CUY7s66RSv8nSends6imBsXtGVZWIVBDsg5udoiugpndU0sBV+OUaxTAAbqexmP7J5RU
	 PC2Gvv4P08E421SlCPSa/rEByG6QNjnid9XKDwY9HOtJ+D+jvIbwmlObidULH/x8WoSB8
	 FsbTMmM3byDj7TC7zdxQjQ9wbMO8wPjagDRCBBkzeaS239WL5LUEnxraGtDhnEzUQy9J2
	 zXWRGCr8V1DTTHgs3hejV0XvOCLGb1n/Ed2GSdFojjY8Om1PiR5+9BkoVy0Xa+fCpU5Bn
	 7TBZPLmSLYlg7zJnJgqOq1micw9GfZcs96RAJ1VgRRhrDHERDxpBQKwDxM1i9Sa5Qxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=olKwdDqb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.67
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010067.outbound.protection.outlook.com [52.101.61.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B31606A32C;
	Sun, 29 Nov 2026 12:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=olKwdDqb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ll3jOmtmvitSpyhWUeV+q6aBXFy38rBwBWKBSvs/NnRDhsBO760RLwtoobcSGhRDSN/3nMUvOdYuLvDjXcF0BbDo84+NYD98DABLuMC2l2/HFNp1h79qnhlQKPzE+4K3TGnhhwzqBNsAtUJap6KiUHqMFHA6Q75RQG+YnVRoQcjKCh+qTeXje7UaUeU39S7EQ7fS7Nva0hBlEVt0XPyUvCNRTg4L1UYZiY37LgxWxI4Gf6yncAfJitbL6m++jQt/HSyL/2UYM7a1mpLfway5+Fw6Zpe6x73aoYEfj2U+MQ1RnmRBqlNZ6fa7Hx1DhFFu8JW+7jc1eypwDNY9WQ67Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jv+i8Qor8IVzPEyYRL7jKcJOTR914monn8bn4qzd1i8=;
 b=mh/eU8ZYKq+SVnuXIB/7vDM0q0WWg25J9pVt2kTXzPEsdrQr5k54qQRsMtKbdjEDqYcSTeS7XGG9zlgku/KnNjFstTV250DJSazhUYhgRH2slM9QMSEF6n2clo9slAWRmK2IofuYTLh8MSiUDpBqygmc77h5+gc042n5qU/bJEvwyVLPYb9wb39PKjp60gCzijSXG/R4ZmEICHJkaKlYMqkSTbdE3HDBRD0Ici5PuDFW/sXyu0Hpsh9mtq9ojK2y86LXgr9UN9Va22gxhwhe2+kQM9wPrPuxYAg9AF4bLIWbrmyNVlnEBVLgPKFMfJ8kc22Py2+wKAZCzqcAjYcI8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jv+i8Qor8IVzPEyYRL7jKcJOTR914monn8bn4qzd1i8=;
 b=olKwdDqbfAs/j+eE49kuh424KxNvasketaRjnWUg8KILn9/5YJXvx8Cx2wEy4FmQMrs7+CsIIoB0s7N+nJ3fWsR6TGi5tXJwPeX+JND5C9b1HliYP+lyVGfoZ8Tvmb/p4cILigV3yUhg38FUoK9EAUuR+dZWQVc1K58G23Z5VEREcIHE71R81vqVHVKqCg5AiiyczjGn6oijdPGuopu4oRLM1PeHlaB5eikf7quVvy9K1LSWa/kTFzbPzivLqW2ULZProTxvMyusa1INwfcji2iBSFYv+eoHuzfXZVN5cQvXtpKnMmQm6cxfUFNQN1e7sHZbIX540ZBoQx2KjkvW+A==
Received: from BN0PR03CA0044.namprd03.prod.outlook.com (2603:10b6:408:e7::19)
 by MW3PR12MB4395.namprd12.prod.outlook.com (2603:10b6:303:5c::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 12:04:49 +0000
Received: from BN6PEPF00000072.namprd03.prod.outlook.com
 (2603:10b6:408:e7:cafe::55) by BN0PR03CA0044.outlook.office365.com
 (2603:10b6:408:e7::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 12:04:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN6PEPF00000072.mail.protection.outlook.com (10.167.248.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 12:04:49 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 04:04:39 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:04:39 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 04:04:32 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>, Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrea Parri
	<parri.andrea@gmail.com>, Boris Pismenny <borisp@nvidia.com>, Carolina Jubran
	<cjubran@nvidia.com>, Changyul Lee <lcy8047@gmail.com>, Cosmin Ratiu
	<cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>, Dave Miller
	<davem@davem-thinkpadp1gen8.ibmlond.csb>, Doruk Tan Ozturk <doruk@0sec.ai>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jianbo
 Liu" <jianbol@nvidia.com>, Joas Antonio dos Santos
	<joasantonio108@gmail.com>, Leon Romanovsky <leon@kernel.org>, open list
	<linux-kernel@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, "Patrisious Haddad" <phaddad@nvidia.com>, Ralf Lici
	<ralf@mandelbit.com>, Saeed Mahameed <saeedm@nvidia.com>, Simon Horman
	<horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V5 4/7] net/mlx5e: macsec: Block TC offload when MACsec is enabled
Date: Sun, 29 Nov 2026 14:03:28 +0200
Message-ID: <20261129120331.1910180-5-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261129120331.1910180-1-tariqt@nvidia.com>
References: <20261129120331.1910180-1-tariqt@nvidia.com>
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
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000072:EE_|MW3PR12MB4395:EE_
X-MS-Office365-Filtering-Correlation-Id: 84e659e4-ec73-4750-9c83-08df4e10f7d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|7416014|376014|1800799024|82310400026|10067099003|56012099006|11063799006|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261021123027099003|261021133027099003|261021130227099003|261021135927099003|261021121427099003|261026130827099003|261026135527099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	QjcaR+lbun0ubgq9qkMKcQQ+xmAhuY3LXHIW6CVJCcZx2Exo92DPJNJGANEGD8gMbtP5giDDkmFgc9yJnExoGaNkIAkJVMJ+U1Dl0GjGGK5iS8XR+5b9WEOYPdocmkng88lLFwmXziq+SpCwVCWn1Q2NwfJCWNeBusgbhVCmTl8vU7IACkrou2KCaaMjBlh6KCkSAEPZBo1Jm/BY1hsuTSyWCom5wGrPUUm29gKZL9kVVqEuN7XEd8Dg85I2Diw2u0cy4wp9jH46S4G9a14PSdovvFfsfbZlWcPgZiBs5FpAoW4gvy8eMdJHSY/hx+OJwaqB730HLmV9fChxP/gBRQNXjCKnTUbFFKVHvpSk1RtAraJBEoPItiqxi/tcyEQcely9OKwg1Flkn5G51/GLVBDYeaiFMXkCrYlKgsNzzYAqXVIU1b2xqCEQVOrzSv5iI9vlG1EM9MyJxT7vCDinNh7yzh6+pd19+1GujZ7LVxVMrkdaxufwqXrHa9037vBWA/m4QJm2yPtVnOgUA9xCy/PQKnwhvjXVy/WG8IUOaz9wRPcf2YgyPW4AjuZAXlYvZen72/JbkhO10YpgUqMEA8AiJSJUhDoJAtj/jM2Vmp0LDwtLieRVg5HvGn2Vi8pYtmbMCSY0WssbrjzEIddx8V6nV3EX6X/C835wNeBCbC4oLoz0z3bLvjs4Gys0ttMxhwqEWUq2HaS1NQi+z5bTQg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(7416014)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021133027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261026130827099003)(261026135527099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6Z95e4vF7m+hYtUSPSCBJlhTTCJEVcPBUaem0lM6W7q8EsuTRDqWGUwY526DvUG05uZmIyGnTiHcTnaLQCcouS6u2sSoRcvJio51xtjMAOBbQDHbN+ZSMa76JLJ4EmOo7wSP9+sYTzzmMN1eCltHxCo70BVeAtwtm0ZW42VjUwmnrT9sF3/FvDRCC55MGXrjCgwefxzofj6JNSO1+ZF14rPtCWIlAlXsf4gcf2tld0IeD/IFtNZufK6V8bpQ9tqNDasM8qhcMkpA2FE1YtotWqSHhJnDYuWx6rMz1C6oeC5cVlUGkE9WsFtplAQlUoUggxIYt4C3ytRUpvT/y6fgpNbN47O7W8NgkDT16yVLbAS+uKL1NuvZQ0qj4fuLZ1fAUEosTgWDLnP3WduvRK+dIuB1lYP3gPbASVqPkUQ5BtdkCPH53jDECo0zCYPPesrm
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:04:49.2469
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 84e659e4-ec73-4750-9c83-08df4e10f7d5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000072.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4395

From: Cosmin Ratiu <cratiu@nvidia.com>

The MACsec protocol marker will soon move to flow_tag and that will make
TC offload unusable at the same time as MACsec on the same device.

Block TC offload while MACsec RX rules exist on the device. Only RX
rules need this: the RX marker will move to flow_tag in the next
patches, while TX keeps using WQE metadata and is unaffected. The
block is held per RX rule, so TC and MACsec RX decryption cannot be
active at the same time, but TX-only MACsec configurations continue
to coexist with TC offload.

One extra bit of logic is in macsec_upd_secy_hw_address(), where
existing macsec rules are drained then readded. During the two loops
it's possible a mistimed TC filter add to throw a wrench into things and
prevent the 2nd loop from adding anything, since accel rules are now
blocked. Fix that by keeping TC blocked across the operation, taken
before the first RX rule is drained. Without RX rules, TC isn't blocked.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/macsec.c      | 31 +++++++++++++++++--
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/macsec.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/macsec.c
index 13896e9c1d33..146f1036dba4 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/macsec.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/macsec.c
@@ -10,6 +10,7 @@
 #include "en.h"
 #include "lib/aso.h"
 #include "lib/crypto.h"
+#include "en_accel/en_accel.h"
 #include "en_accel/macsec.h"
 
 #define MLX5_MACSEC_EPN_SCOPE_MID 0x80000000L
@@ -325,6 +326,8 @@ static void mlx5e_macsec_cleanup_sa_fs(struct mlx5e_macsec *macsec,
 	mlx5_macsec_fs_del_rule(macsec->mdev->macsec_fs, sa->macsec_rule, action, netdev,
 				fs_id);
 	sa->macsec_rule = NULL;
+	if (!is_tx)
+		mlx5e_accel_unblock_tc_offload(macsec->mdev);
 }
 
 static void mlx5e_macsec_cleanup_sa(struct mlx5e_macsec *macsec,
@@ -344,6 +347,7 @@ static int mlx5e_macsec_init_sa_fs(struct macsec_context *ctx,
 	const struct macsec_tx_sc *tx_sc = &ctx->secy->tx_sc;
 	struct mlx5_macsec_rule_attrs rule_attrs;
 	union mlx5_macsec_rule *macsec_rule;
+	int err = 0;
 
 	if (is_tx && tx_sc->encoding_sa != sa->assoc_num)
 		return 0;
@@ -354,13 +358,26 @@ static int mlx5e_macsec_init_sa_fs(struct macsec_context *ctx,
 	rule_attrs.action = (is_tx) ? MLX5_ACCEL_MACSEC_ACTION_ENCRYPT :
 				      MLX5_ACCEL_MACSEC_ACTION_DECRYPT;
 
+	if (!is_tx) {
+		err = mlx5e_accel_block_tc_offload(priv->mdev);
+		if (err)
+			return err;
+	}
+
 	macsec_rule = mlx5_macsec_fs_add_rule(macsec_fs, ctx, &rule_attrs, fs_id);
-	if (!macsec_rule)
-		return -ENOMEM;
+	if (!macsec_rule) {
+		err = -ENOMEM;
+		goto out_unblock_tc;
+	}
 
 	sa->macsec_rule = macsec_rule;
 
 	return 0;
+
+out_unblock_tc:
+	if (!is_tx)
+		mlx5e_accel_unblock_tc_offload(priv->mdev);
+	return err;
 }
 
 static int mlx5e_macsec_init_sa(struct macsec_context *ctx,
@@ -1135,10 +1152,11 @@ static int macsec_upd_secy_hw_address(struct macsec_context *ctx,
 	const struct net_device *dev = ctx->secy->netdev;
 	struct mlx5e_macsec *macsec = priv->macsec;
 	struct mlx5e_macsec_rx_sc *rx_sc, *tmp;
+	struct mlx5_core_dev *mdev = priv->mdev;
 	struct mlx5e_macsec_sa *rx_sa;
 	struct list_head *list;
 	int i, err = 0;
-
+	bool block_tc = false;
 
 	list = &macsec_device->macsec_rx_sc_list_head;
 	list_for_each_entry_safe(rx_sc, tmp, list, rx_sc_list_element) {
@@ -1147,6 +1165,11 @@ static int macsec_upd_secy_hw_address(struct macsec_context *ctx,
 			if (!rx_sa || !rx_sa->macsec_rule)
 				continue;
 
+			/* Keep TC blocked while RX rules are rebuilt. Can't
+			 * fail: this SA's rule already holds a TC block.
+			 */
+			if (!block_tc)
+				block_tc = !mlx5e_accel_block_tc_offload(mdev);
 			mlx5e_macsec_cleanup_sa_fs(macsec, rx_sa, false, ctx->secy->netdev,
 						   rx_sc->sc_xarray_element->fs_id);
 		}
@@ -1169,6 +1192,8 @@ static int macsec_upd_secy_hw_address(struct macsec_context *ctx,
 
 	memcpy(macsec_device->dev_addr, dev->dev_addr, dev->addr_len);
 out:
+	if (block_tc)
+		mlx5e_accel_unblock_tc_offload(mdev);
 	return err;
 }
 
-- 
2.44.0

