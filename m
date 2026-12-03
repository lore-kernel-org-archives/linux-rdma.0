Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332031;
	b=HZYDCg3+e4Y0I9t7yIpttgMxLrMaMHP/kOVSvDqEIcQVgyqegrscq8rsV7Z2YxFmofdQ
	 IwZhoRHVPHtXBID49NbO719qv4issyFUviFj9ysvstl6xgnchZveiZFw95X47m3C7etes
	 UBfu7Ko6/iGxsw5lEpB6nLVVSePnOL6XR1JVJsh9ak4akn5MnYfvMoj557l7WzVo1xS8U
	 OitXRxYoobIEBVuG5hddpqCA9sE+4QspQcfl87C6iCQlNFS5O1C6Brprcaq/9jBsC9ZEZ
	 qqSqj3XzO6gWfBOc+peOk26BA+egO/9er0libk7YCi7OeOyzLicAza+f4WhQ/eD8iMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332031;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4KIyqz5T/c0Jypgcf6H8j+P2aREx6Xt9eeW81nmE+gI=;
	b=VqwDYcYrw9w5KCMLKr5eOvjJmUnOr4/BRqkmp5/E5m5t4w42clOa28G4LmzYnO6cz6XL
	 Vmdju1U/09rrwQUII1hxP+cbP8M9gxpKY85SJgiS2xuPuW8OaQZifJsw7dAb0kbF97D3I
	 ytSWD2D3bCayh27JubKcxPNJYtysp4Vei2FfG+sr+6l2znYDCiL0GnfHzQpZ9vaRvKeOc
	 FV8ncqQp8bGW97sWYTJkK4TW1r3nvrRrwKvlztGN9XxcUhV20FRnBEmpnsa0OubLiW4ha
	 BfFxIkOkS2akXILNyh+Uu2303vAOXchP1xjFzSTy5oO7HAHDheFp3v+v0a/ETOIRDag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KK8Xj1j2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.56
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012056.outbound.protection.outlook.com [52.101.53.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65DF606A339;
	Thu,  3 Dec 2026 21:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65DF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KK8Xj1j2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=chd5nUAWXW+N6bM2zE/ji7FxGIM0zIFZmxc6ricmr8CBAWPfmW7+eWhn5WvN071I0CbaFePEIhYFg+u75YKNO1ynCMcL+BZn89LZSHVcxZeWdxwUDG6YPyDdNqiZ/HsvnTUZ+eE1DPjUwmIoezYi1tyeFYNPpMHmrsbYad2D9mAH2lLTAkDnQDfpm1NqECHK4C0Pi0dbiJ6qBL1iSgrtD6moFtbQUOralhavlI92ZCdqIkC88LkJ1ZNPbaKF52BgH50/wKl5qdcLLRUaJzyuZomk3R+kHWwDtSmIQf3b33y7+kW9BLzC0qb8JHFTjAnXDXqPFDEY9tblY6gf0kvNFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4KIyqz5T/c0Jypgcf6H8j+P2aREx6Xt9eeW81nmE+gI=;
 b=KMo5ysubT9WPYxDJ7vJ+eVeTDdK6Vj12EFvjqQsZos4U93w2bBMDDwS/URy+EWxYYBA4CNRkSf4vL9W3Hz2u0jVnO4mUNMWlCv2j2X3eGD8RGD3bUkus/7R3jb9DPr2PUCBuHcAQ6fq1B7aS11cKuk6sv+utJBkhQFAoGVV8AJ8aVtBEGOADh5ySHQE99L4Imq8TAe6tN+jj8kZQm9+Sc0KYivLLo9CTuIgYxelSD/CxNdkHqSeLDz1Ypxavw+Ju83wrZXtWE9xToeGbGTbTNb0Yg+rRiqL4dhXJBbPV98Y9WYK5Yiu7Ktd2Jazb9UBSQsD5VPc1yIwokMmmky2/Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4KIyqz5T/c0Jypgcf6H8j+P2aREx6Xt9eeW81nmE+gI=;
 b=KK8Xj1j2vBNqVMlDx+/tfjhE2Sx9kPDv7J8Mg4a5rCmGTzw5TmnWyDWICA66XHHvOaVPMEEfYrV5P7bB6eImOzewng/gjpMTFoprkEynSU8TnWw8P8s73sIwAEVWFXSn5ZnYcoS6d7xf5eciqMQeelGIwktpSCF5wD9XUpOhArY9aYLVo3FC46vjtCdU4i2lCarFakw5zseb59rsLrUMf8O3fBFA7vHSsNe4w8I7TexL5FfVgYmA55VDCqEsRDIw/qjXd9KsWDa7wwy/+XEkYBV6TTzzhPbR0ouMlOr6VyWjnmCLhtiMLxTQGl0pBPsvVSE0YI5S4oIlrhQS/0ZeBg==
Received: from CY5PR13CA0039.namprd13.prod.outlook.com (2603:10b6:930:11::25)
 by LVUPR12MB999137.namprd12.prod.outlook.com (2603:10b6:408:39e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 21:07:04 +0000
Received: from MWH0EPF000DD311.namprd05.prod.outlook.com
 (2603:10b6:930:11:cafe::64) by CY5PR13CA0039.outlook.office365.com
 (2603:10b6:930:11::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Thu, 3
 Dec 2026 21:07:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MWH0EPF000DD311.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 21:07:02 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 13:06:33 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 13:06:32 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.10)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 3 Dec
 2026 13:06:28 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh
	<moshe@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drori
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Uri Dar
	<udar@nvidia.com>
Subject: [PATCH net-next V2] net/mlx5: E-Switch, Size FDB peer groups for asymmetric peers
Date: Thu, 3 Dec 2026 23:06:04 +0200
Message-ID: <20261203210604.4092532-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000DD311:EE_|LVUPR12MB999137:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e0200ef-25e7-4220-0bb2-08df518160a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|13003099007|18002099003|261028144727099003|261022075727099003|10067099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	QN6Fgu4YAVvJkTXYGbTGk0Y7CPv3tyk0JyHoKs7ExJeeyfFIfoRC3HyaGC6tj3SshPlDf/FNWqKchRjLhXbS9zalgG0uAREYrg4fL+8dDkSYx+SnLgsLgMbEArxmiy5J5jS1zRJ7kGi50ezIUipu9Sko8oEtVv3QPBA1KJka+YqitGZfR0d4lCS+yZLbsEJ7yUlo33I0WcdIZsnD/Y2n/rTwlr3vH5pOOwzkueODH+PSe/SPvj/6hOPwNs/6j8GO7AI+vs86RMspFvgOuNT5noNvCwzO4kZkMI61iNLvl599sE9/fzLg3fSfZ6YkO8eZ0n4oAs6dUbNWkW8hwJrtboUB64soF57gOhMeGlbiWRwQI30mt4zzE9pb7IMm9QWqTeTJZkbwygSzhc5QhCls6nDxa9EknF0Zq31e30yzRFLZhXqvHCSVoqcp0InR4Hy1/WvQOsLZQdSTQFHS/JpTtpW6ppblFxRKXnFUeSEWjBhOMt5eFJMDzQQsAy8GPPlSUkyX0JcXKL4OtO/rqtrWDEPpB04PUlPhyjuKgzTsI4Hiwczt2p8YzGSQWPCSI7RX562h5aLIwW56FE7ZoSpQsIieH0RB6O4tyUkMaYuh5gIaZfEEzcl7LtuTirFClB0duQvBXOa1kQTiZ4rsIrxiKEVGAmk2XYc7XIvaKTOs4c9cKJW/7KriqSUB8YCBb6kg6ObOEPm4gT/8HPgPDoz/oA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(13003099007)(18002099003)(261028144727099003)(261022075727099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OQ8TN/0RhmXgqdeD45TPzdI2ODd9+jT2LsJavrBMOKFDalVA4Nwgw+LeLjNZkDvhwqAx1PsKy4lFEMe6Q3j2W5JSLekQCeIcuHnXDP4a68+FwigUuYZcDcjEX+hpi01FS9cnSWCtJe3ugAQXH94ctPDN0Xj17AyzFogVT2jKpPBALFbp3qvR/x86xHA+FjgJfGDFyfCV3LA6OeZU3ktr/+uWINW05TB7FC5xjDrGbTinpmwcU0b6lIvo0epWuX4UfToU0e6NdF66iqirh2HR0p2eKKB90ThInDOxp3dzB/3dcCecl/TFVpdJT8ApvOvOWtq4Pwsgz0FiZ0dB04OPCP+hK3s5psVSn62A/2lt9I0N/VbCtdRvW+sIQTlSAk6xtCLR0xzksExH2yZWi91amRsUsBYxckh8CAFZy6yCV4IBJSjsLpAeODOc1ra9C3Hn
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:07:02.3127
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e0200ef-25e7-4220-0bb2-08df518160a9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000DD311.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999137

From: Uri Dar <udar@nvidia.com>

The slow path FDB send-to-vport and peer-miss groups are sized from the
local eswitch total_vports, assuming every eswitch that may pair has the
same number of vports. Per-PF VF configuration (e.g. PF_NUM_OF_VF set
differently per port) breaks that assumption: the larger peer installs
rules sized by its own total_vports into the smaller peer's groups,
which cannot hold them, so pairing fails.

In SW and HW steering the flow table is unbounded (max_fte is INT_MAX)
and flow groups are backed by dynamically grown matchers, so size the
peer dependent groups to the architectural vport maximum. FW steering,
whose table is bounded by log_max_ft_size, keeps the current sizing.

Signed-off-by: Uri Dar <udar@nvidia.com>
Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/eswitch_offloads.c     | 35 ++++++++++++-------
 include/linux/mlx5/eswitch.h                  |  2 ++
 2 files changed, 25 insertions(+), 12 deletions(-)

V2:
- Never size the groups below the local total_vports in SW and HW
  steering, so they are not smaller than before when vport match
  metadata is disabled and total_vports exceeds MLX5_ESW_MAX_VPORT_ID.
- Update the comment at the table_size calculation to describe the new
  group sizing and why it may exceed table_size in SW and HW steering.

V1:
https://lore.kernel.org/all/20261116210917.1297111-1-tariqt@nvidia.com/

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
index 2072921c1fff..32eae1cd7b3a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
@@ -1744,6 +1744,18 @@ esw_chains_destroy(struct mlx5_eswitch *esw, struct mlx5_fs_chains *chains)
 
 #endif
 
+/* SW and HW steering tables are unbounded, so they can be sized for any peer,
+ * and never below the local total_vports.
+ * FW steering is bounded by log_max_ft_size, so it uses local total_vports.
+ */
+static int esw_max_vports(const struct mlx5_eswitch *esw)
+{
+	if (esw->dev->priv.steering->mode == MLX5_FLOW_STEERING_MODE_DMFS)
+		return esw->total_vports;
+
+	return max_t(int, esw->total_vports, MLX5_ESW_MAX_VPORT_ID);
+}
+
 static int
 esw_create_send_to_vport_group(struct mlx5_eswitch *esw,
 			       struct mlx5_flow_table *fdb,
@@ -1771,7 +1783,9 @@ esw_create_send_to_vport_group(struct mlx5_eswitch *esw,
 	}
 
 	/* See comment at table_size calculation */
-	count = MLX5_MAX_PORTS * (esw->total_vports * MAX_SQ_NVPORTS + MAX_PF_SQ);
+	count = MLX5_MAX_PORTS *
+		(esw_max_vports(esw) * MAX_SQ_NVPORTS + MAX_PF_SQ);
+
 	MLX5_SET(create_flow_group_in, flow_group_in, start_flow_index, 0);
 	MLX5_SET(create_flow_group_in, flow_group_in, end_flow_index, *ix + count - 1);
 	*ix += count;
@@ -1841,7 +1855,7 @@ esw_create_peer_esw_miss_group(struct mlx5_eswitch *esw,
 			       u32 *flow_group_in,
 			       int *ix)
 {
-	int max_peer_ports = (esw->total_vports - 1) * (MLX5_MAX_PORTS - 1);
+	int max_peer_ports = (esw_max_vports(esw) - 1) * (MLX5_MAX_PORTS - 1);
 	int inlen = MLX5_ST_SZ_BYTES(create_flow_group_in);
 	struct mlx5_flow_group *g;
 	void *match_criteria;
@@ -1959,16 +1973,13 @@ static int esw_create_offloads_fdb_tables(struct mlx5_eswitch *esw)
 		goto ns_err;
 	}
 
-	/* To be strictly correct:
-	 *	MLX5_MAX_PORTS * (esw->total_vports * MAX_SQ_NVPORTS + MAX_PF_SQ)
-	 * should be:
-	 *	esw->total_vports * MAX_SQ_NVPORTS + MAX_PF_SQ +
-	 *	peer_esw->total_vports * MAX_SQ_NVPORTS + MAX_PF_SQ
-	 * but as the peer device might not be in switchdev mode it's not
-	 * possible. We use the fact that by default FW sets max vfs and max sfs
-	 * to the same value on both devices. If it needs to be changed in the future note
-	 * the peer miss group should also be created based on the number of
-	 * total vports of the peer (currently is also uses esw->total_vports).
+	/* The send-to-vport and peer miss groups also hold rules installed by
+	 * peer eswitches, which may have more vports than this one, so they
+	 * are sized by esw_max_vports(). In FW steering that is the local
+	 * total_vports, matching table_size below, so peers are assumed to
+	 * have the same number of vports. In SW and HW steering the groups
+	 * are sized for any peer and extend past table_size, which is fine
+	 * as those tables are unbounded (max_fte is set to INT_MAX).
 	 */
 	table_size = MLX5_MAX_PORTS * (esw->total_vports * MAX_SQ_NVPORTS + MAX_PF_SQ) +
 		     esw->total_vports * MLX5_MAX_PORTS + MLX5_ESW_MISS_FLOWS;
diff --git a/include/linux/mlx5/eswitch.h b/include/linux/mlx5/eswitch.h
index 06d7d634de0d..fbfecbd67ea5 100644
--- a/include/linux/mlx5/eswitch.h
+++ b/include/linux/mlx5/eswitch.h
@@ -107,6 +107,8 @@ bool mlx5_eswitch_vport_match_metadata_enabled(const struct mlx5_eswitch *esw);
 #define ESW_REG_C0_USER_DATA_METADATA_BITS (32 - ESW_SOURCE_PORT_METADATA_BITS)
 #define ESW_REG_C0_USER_DATA_METADATA_MASK GENMASK(ESW_REG_C0_USER_DATA_METADATA_BITS - 1, 0)
 
+#define MLX5_ESW_MAX_VPORT_ID ((1 << ESW_VPORT_BITS) - 1)
+
 static inline u32 mlx5_eswitch_get_vport_metadata_mask(void)
 {
 	return GENMASK(31, 32 - ESW_SOURCE_PORT_METADATA_BITS);

base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
-- 
2.44.0

