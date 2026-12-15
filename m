Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324086;
	b=1UwiuqPwKG7Mvu3pD6Mj1OzQefAIxv+LcEaJO39cAg6JtjJ1OB5z4tbRx99o0jnN/iOz
	 uXh6H3D5fRTSg3Vy8sY2K/aOXX2zIwyVHuYfAo8LbYTaACVXQeUjw2dkPmVhmVF8h0WFB
	 0mpbgDnEs06GKqf+JXYewJ7BGruEcSMsFdXddVjAy7twZKm1hj1TqDKrejt6l2c/N68el
	 b7WxtMpu8K9pQeeRMD8SrReRd8nagc1+th5Lq4QHGKDbNqa07dxPSJr6oxoTAIF+cdNAk
	 LUbdHENWg6MULfGuOpq9GNjBjnO2sx8lClHWa4XLCuw/HFZc0Cw5EB88DCJ8U18MClQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324086;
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
	bh=fH47F/ATMIzB2Ns7VQwBkPZNX/d7a5BOkuEQ/dnZkGg=;
	b=D6unFtef3EJgYm9ccAyZReF+EMGw0p9DvQcib9FMDAaWR5Sr4dZ9BIoWTywsO7Btsck/
	 HVdJdUFANBtTAYSbvle/zug/RXHHrHki6eVMRSG5l7mMEf/janCxqZvWi+NJZZrzn58dn
	 xH/sNGhWi4Za2QIxqx9C8oMP1/SRQ/S6qedGWpWdTgbBNicEOTM+ml4tEDnz0mYArIvi1
	 eIv3iC0sKjWwvz6Vy/afhth1Wjlc4D3PFALTjrqOfz0vQFZhPUGM01CRDgM+DQP5/mMnl
	 ws75qxh8IBe/78ZVMEVlalO7tMN7TTa0mzvaVqMmziVmVKYmixMXqcNApaoSwyd+yiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hj9JdjX7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.45
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012045.outbound.protection.outlook.com [40.107.200.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD3A606A31D;
	Tue, 15 Dec 2026 08:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hj9JdjX7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IuTYhhItOxZBhHm2P4sEcAjdX2ofCioZJqOQZnlcNlZoG5c4/m0sobpjlIcUYC3tWLH80MycItZRMeO/UHUJtnGTQUSTfOgoR7FJYUuLtW40w76Eoi2C46dRoZQBucJumVCB8lcfGu+kYEhhrPFbatTjavBbJazB2m+Yr2v9Ddm0AWDbd6pi1NHDHVYo2VV7MQhLDR3zuiCmmMoEUXD03IQes+ds2b2k32G0QOlBXKaRBpK801gT+GR+c2AG+aJ0vIp0VyxwLlyVkLDfLtVzNiTSQwBQvyfjiuyw1D/ztCaA1GotHrnIK46CeiWfWWVnLOhbAvcJrqvnrMKj9t6M2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fH47F/ATMIzB2Ns7VQwBkPZNX/d7a5BOkuEQ/dnZkGg=;
 b=TlP7W9Py4iSs/zSyk+LMMyOeO6kggaoDznq5Q/fwkXdllpR6cf8B2b5NaUeRVIPsV/4l2gp1+zMYsAMGA8+2VGKC5SKe9PHVU34gxB8wIt89YCbXFc5Qp2OnmSvFeECrCrhElQKq8//AGrS5NMigtpiJwQ+CWd34ssL+0BY/INMnlFDnjfAaWYpsOC7nsOAuFwtJBzVbd7At7tdTXhwkqX6cPvo5MPdy8NAzcLhQbcPSmMW2yKR6sTDWD1hcDVlJ6QfUp0WPJ/AXcD4WYCCOSSQX7LfYrZqzQ5dj7kcL/Kpnrh3MU32udbQ+lGtwKAaTzk0Mtra6HPK19/BGCuHgOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fH47F/ATMIzB2Ns7VQwBkPZNX/d7a5BOkuEQ/dnZkGg=;
 b=hj9JdjX7oetydZZM3yxCEVJqfmyvn89rJ0Dc0BrUMEqVQqXEKie7wgEs7gqRwjLAyzvwa9X6toD0YzJuv8W1EQZcfe6son91m00AxWrx60ZIm8je9jNa1PD2X6C8vh7vo234ErcItGaTUiYe+2g7ZTb6yrQ0fe53L9gMTCleCT9B6jGnCbGs8RAIhFlHrCInx8+JeZXTW82CQp33chXH7K/H2HYS5U0+lh7fQOoCN674dJdPlf7OETIZlD6krthhNJrx0VJgAGSTkRv6tV/3MUIt7M5ADW/ep2TdI3Jj8Ia3o8gXm67+yAv9KVDYnhpgS8Gzapbks3g2opN8Sotoxw==
Received: from BN1PR10CA0019.namprd10.prod.outlook.com (2603:10b6:408:e0::24)
 by DS0PR12MB7510.namprd12.prod.outlook.com (2603:10b6:8:132::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 08:41:12 +0000
Received: from BL6PEPF0006C3E1.namprd02.prod.outlook.com
 (2603:10b6:408:e0:cafe::7d) by BN1PR10CA0019.outlook.office365.com
 (2603:10b6:408:e0::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 08:41:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BL6PEPF0006C3E1.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:41:11 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:40:52 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:40:52 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Tue, 15 Dec 2026 00:40:48 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net-next 4/4] net/mlx5: SD, allow cross-PF flow table aliases for RX
Date: Tue, 15 Dec 2026 10:40:11 +0200
Message-ID: <20261215084011.817099-5-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261215084011.817099-1-tariqt@nvidia.com>
References: <20261215084011.817099-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E1:EE_|DS0PR12MB7510:EE_
X-MS-Office365-Filtering-Correlation-Id: e3635814-5537-4e59-1c3c-08df5a872c57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261102130727099003|261021123027099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2VGO/RMHVq7xc9SN5j58NSa4c86YctfxMMmgDjG2W4qS8mbJ6GSc4lMi3CynS633ozt4AM9UvGGJysqIBPv6ySW7y4cVh0C+bw24zRGJpRddNxfYWvvB5WBMC81c3SSkPA+X1qxL/TDi1fDGt9Xm0FFdvmVmNoGhj7uHevn3EtlJolZBzSOqqnWjyoZ+zxUgqMLoTJ6xAzR0LqdBfVpcHe4CiftA+s3Hml7nZZ6cie84Scgxp5w2HQUq58JQviGySc4CTuhLltOfJnc6BBOkgtUUA/rnEMnmQp34ME1Ps3CfGsIubRRb8VUa6QzYG4kUyLYp7KTGJlIYBzO6aGlM6YgSQEPzKxW/6jTMQdc1LrugX+VW06DVZ5U7niB9QkGoTsZ0NDvyCecCFSijj7pLREqiARiKVEDHu/CLmKmui70Gy1tn/kU0cBqJ6K5h0PW/XgRoma55DYtlbHFIo53qvGHed4ANgG1YL/FAcsWb/8/RKIfQQdK968riIpsr54BW3ExjoUXBlmITLo/EJ9ah2fssQacEN1x6kJ5UMcuOr8EWwywWz2SsmEUWnj+4/FwUoD54y61S4fseRkE6Mp2SrfMYjRQE56nPFsvisUcDw51PKCVDG5L0CJ/gxDNOvcQ7LlsmxlDg9DV7e6CDLIVTf0NUBY5cm6gE1DS66NwOWFRbXbUWIk24Qmn4uQJpigT1uTcu/6b+5Jhk//VbN7pqhA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261102130727099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9g9m6XNU67LmqxS2yoGPfbwHE8fGgV3/Qx9IrIwJbR7C1Yf6dvdNd/xofi7GjuxcrAHrFAp6/bi1GikHEQOBeMSRcDECyySw8P9STZ3ukNOkJu7HhulZSbrln7As2yEYmHD7uQ8jutSl3IfU9fTaWowE3hD+FaGMAL10OrUfzqvXJ9qSTDbwXZJ24upmp5ZRbw+fdaezI9HCszaMyURx/Abb5/kThcatCPoxYT2HM6ZGfoaBJQ3jWX+3c2MhFytWabqGhhhjkAroMDUuiEMmtbyOG/etd3fJdwloF2iQW2xpYCsTZQqs004UJhr0ySKxt/dZpIJuKdR41isOlYf1UFx9BMLRjyIW5dsGPEJKjCiTx4nKFR7TqZSXta7yK463q5Dj2AT1d+jtUMOj+baZu4hyYe7yzOOgcSaHFMQlz8TzpqPZgSlU4JEVvYO6rAsW
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:41:11.9037
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3635814-5537-4e59-1c3c-08df5a872c57
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3E1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7510

From: Akiva Goldberger <agoldberger@nvidia.com>

Add mlx5_create_dest_alias_ft(), which returns a flow table whose miss
action goes to an alias of a remote table, for rules to forward to.
With SD in RoCE LAG, the rules of a slave that are added on the master
use it to reach a table of the slave, and the steering anchors of a
slave use it to reach the anchor table on the master. Reuse the TX
alias code for it, generalized to any pair of PFs.

Signed-off-by: Akiva Goldberger <agoldberger@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/lib/sd.c  | 86 +++++++++++++++++--
 include/linux/mlx5/fs.h                       | 21 +++++
 2 files changed, 98 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
index f843efbca660..0695bd0c5595 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
@@ -639,13 +639,13 @@ static void sd_cmd_unset_primary(struct mlx5_core_dev *primary)
 	mlx5_destroy_flow_table(sd->tx_ft);
 }
 
-static int sd_secondary_create_alias_ft(struct mlx5_core_dev *secondary,
-					struct mlx5_core_dev *primary,
-					struct mlx5_flow_table *ft,
-					u32 *obj_id, u8 *alias_key)
+static int sd_create_alias_ft(struct mlx5_core_dev *dev,
+			      struct mlx5_core_dev *owner,
+			      struct mlx5_flow_table *ft,
+			      u32 *obj_id, u8 *alias_key)
 {
 	u32 aliased_object_id = (ft->type << FT_ID_FT_TYPE_OFFSET) | ft->id;
-	u16 vhca_id_to_be_accessed = MLX5_CAP_GEN(primary, vhca_id);
+	u16 vhca_id_to_be_accessed = MLX5_CAP_GEN(owner, vhca_id);
 	struct mlx5_cmd_alias_obj_create_attr alias_attr = {};
 	int ret;
 
@@ -653,9 +653,9 @@ static int sd_secondary_create_alias_ft(struct mlx5_core_dev *secondary,
 	alias_attr.obj_id = aliased_object_id;
 	alias_attr.obj_type = MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS;
 	alias_attr.vhca_id = vhca_id_to_be_accessed;
-	ret = mlx5_cmd_alias_obj_create(secondary, &alias_attr, obj_id);
+	ret = mlx5_cmd_alias_obj_create(dev, &alias_attr, obj_id);
 	if (ret) {
-		mlx5_core_err(secondary, "Failed to create alias object err=%d\n",
+		mlx5_core_err(dev, "Failed to create alias object err=%d\n",
 			      ret);
 		return ret;
 	}
@@ -671,6 +671,74 @@ static void sd_secondary_destroy_alias_ft(struct mlx5_core_dev *secondary)
 				   MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
 }
 
+static bool ft_miss_alias_supported(struct mlx5_core_dev *dev)
+{
+	u64 obj_allowed = MLX5_CAP_GEN_2_64(dev, allowed_object_for_other_vhca_access);
+	u32 obj_supp = MLX5_CAP_GEN_2(dev, cross_vhca_object_to_object_supported);
+
+	if (!(obj_supp &
+	    MLX5_CROSS_VHCA_OBJ_TO_OBJ_SUPPORTED_LOCAL_FLOW_TABLE_TO_REMOTE_FLOW_TABLE_MISS))
+		return false;
+
+	return obj_allowed & MLX5_ALLOWED_OBJ_FOR_OTHER_VHCA_ACCESS_FLOW_TABLE;
+}
+
+/*
+ * Firmware lets a table be opened to another vHCA only once, so call this once
+ * per remote_ft. After a failure, remote_ft can't be aliased until recreated.
+ */
+struct mlx5_flow_table *
+mlx5_create_dest_alias_ft(struct mlx5_flow_namespace *ns,
+			  struct mlx5_flow_table_attr *ft_attr,
+			  struct mlx5_flow_table *remote_ft, u32 *alias_id)
+{
+	struct mlx5_core_dev *remote = find_root(&remote_ft->node)->dev;
+	struct mlx5_cmd_allow_other_vhca_access_attr allow_attr = {};
+	struct mlx5_core_dev *dev = find_root(&ns->node)->dev;
+	struct mlx5_flow_table_attr attr = *ft_attr;
+	struct mlx5_flow_table next_ft = {};
+	struct mlx5_flow_table *ft;
+	int err;
+
+	if (!ft_miss_alias_supported(dev) || !ft_miss_alias_supported(remote))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	get_random_bytes(allow_attr.access_key, ACCESS_KEY_LEN);
+	allow_attr.uid = remote_ft->uid;
+	allow_attr.obj_type = MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS;
+	allow_attr.obj_id = (remote_ft->type << FT_ID_FT_TYPE_OFFSET) |
+			    remote_ft->id;
+	err = mlx5_cmd_allow_other_vhca_access(remote, &allow_attr);
+	if (err)
+		return ERR_PTR(err);
+
+	err = sd_create_alias_ft(dev, remote, remote_ft, alias_id,
+				 allow_attr.access_key);
+	if (err)
+		return ERR_PTR(err);
+
+	next_ft.id = *alias_id;
+	attr.next_ft = &next_ft;
+	attr.flags |= MLX5_FLOW_TABLE_UNMANAGED;
+	ft = mlx5_create_flow_table(ns, &attr);
+	if (IS_ERR(ft))
+		mlx5_cmd_alias_obj_destroy(dev, *alias_id,
+					   MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
+
+	return ft;
+}
+EXPORT_SYMBOL(mlx5_create_dest_alias_ft);
+
+void mlx5_destroy_dest_alias_ft(struct mlx5_flow_table *ft, u32 alias_id)
+{
+	struct mlx5_core_dev *dev = find_root(&ft->node)->dev;
+
+	mlx5_destroy_flow_table(ft);
+	mlx5_cmd_alias_obj_destroy(dev, alias_id,
+				   MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
+}
+EXPORT_SYMBOL(mlx5_destroy_dest_alias_ft);
+
 static int mlx5_sd_secondary_conf_tx_root(struct mlx5_core_dev *secondary,
 					  bool disconnect)
 {
@@ -708,8 +776,8 @@ static int sd_cmd_set_secondary(struct mlx5_core_dev *secondary,
 			return err;
 	}
 
-	err = sd_secondary_create_alias_ft(secondary, primary, primary_sd->tx_ft,
-					   &sd->alias_obj_id, alias_key);
+	err = sd_create_alias_ft(secondary, primary, primary_sd->tx_ft,
+				 &sd->alias_obj_id, alias_key);
 	if (err)
 		goto err_unset_silent;
 
diff --git a/include/linux/mlx5/fs.h b/include/linux/mlx5/fs.h
index 4a868005a36e..79654e1d0225 100644
--- a/include/linux/mlx5/fs.h
+++ b/include/linux/mlx5/fs.h
@@ -259,6 +259,27 @@ mlx5_create_lag_demux_flow_table(struct mlx5_flow_namespace *ns,
 				 struct mlx5_flow_table_attr *ft_attr);
 int mlx5_destroy_flow_table(struct mlx5_flow_table *ft);
 
+#ifdef CONFIG_MLX5_CORE_EN
+struct mlx5_flow_table *
+mlx5_create_dest_alias_ft(struct mlx5_flow_namespace *ns,
+			  struct mlx5_flow_table_attr *ft_attr,
+			  struct mlx5_flow_table *remote_ft, u32 *alias_id);
+void mlx5_destroy_dest_alias_ft(struct mlx5_flow_table *ft, u32 alias_id);
+#else
+static inline struct mlx5_flow_table *
+mlx5_create_dest_alias_ft(struct mlx5_flow_namespace *ns,
+			  struct mlx5_flow_table_attr *ft_attr,
+			  struct mlx5_flow_table *remote_ft, u32 *alias_id)
+{
+	return ERR_PTR(-EOPNOTSUPP);
+}
+
+static inline void mlx5_destroy_dest_alias_ft(struct mlx5_flow_table *ft,
+					      u32 alias_id)
+{
+}
+#endif
+
 /* inbox should be set with the following values:
  * start_flow_index
  * end_flow_index
-- 
2.44.0

