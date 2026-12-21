Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846280;
	b=X88fX/rV4RDKO9GnB10wYzHfuud/GdmpnpW85IkaAifzMcS5zCDAc/BPRz93a3TXFcpg
	 QiIp33Kzf+bQRB4wCYwNsY4+AP1ZD+MFMd1c6VDx7j83h5Uc/7SKLdOl7vGjZxAP5+B5w
	 UoDbX0kS+Zl767JYRyhKzKmHVXF1qvmUB8NKpe4bTpr132G4vYi3PzwmRYrW6bCmt+nNI
	 xML4LrVNpwhYtrJnPwkjNK4okrY1+PjajdlmZW1cC0fkw3/Mg6UC2xXumG8yEHi3EHjyo
	 e+TNvdQpPnNiJy5oMrQUAgguz90Dmq8KxM07eMHyLCSXG9yClUVlo8dbTo27nrdlCig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846280;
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
	bh=F78uVJZ/FSMk4QLEu2HHElZGhvzlHjZpepF3WWlkt4g=;
	b=EyeyPqmS3VH5EHYzJ3YhcaJkM57iApIuYMf6wFJTKOP+6bzcvV3pgyJCox8BnI1n2vAE
	 gpmX7iAqK01Hbeky79P7EH9JjjaxIgdvH66d89ZdFW+6xZ9iPH5RxZSj0z/TW/1CbDVAL
	 N7Zf6pQVEf6WEvp/l4ZNQIkPeRxOq2ybjY3kAlVzP+WPpYmeVrIubxHzq1TYi5YhD/SGc
	 jq6wrQm36ayQdiFSYxnsjGrKElnx1eJByo6QcJNnY3FRb7Lz97e5iuhScyKgBghy9px42
	 UdGwAui9HwBjoq0BvtbfElv1Qxy0fclJawmJzA3KcAHpIa5F1yHaXTNAj3mIzfNn52g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kJ4KEEld;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.71
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013071.outbound.protection.outlook.com [40.107.201.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE9A606A332;
	Mon, 21 Dec 2026 09:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE9A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kJ4KEEld
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BaZ+9RXKv4dYVB8bxkkueHBLKqKX3mvjWJEwv1CoPuDrWPU7Ns6GHGt+J+vfiAEBoOMAu2lEb3WzAX6wJc1SwIqITMbPsG6D4TD0KPSuexnoKpVrGplErcQxHR9Ihko9fJSHDE4Jj//eHAzG0C47ky3ZbPTgoJ7tPjPHDc0QF258nLJzWpW0GWYYQlbt0izdziPrOJ05+ne2ZedEMvVFxOUQUYbxBxLC0dvyoYewaXorGmharMa6HCshdpTJQNF11XCN8PAM+HfoMebkzPvOQVDmtNT9RTrO7qiy846TyHiXl8uT27Jjo1c2Rr6aD8o2CHTcEf5iDn17eBsX0rqwsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F78uVJZ/FSMk4QLEu2HHElZGhvzlHjZpepF3WWlkt4g=;
 b=vI7OAR/AyOeMUau/TF7mW6ZBlYThRMYoDQHio2OUeJSUSWXkryBktyODCsKeUv0nM43iJ/bbWG80rF51pqHMUuubSnhq5SSyvQD9NCCWdd5Tqwsa0eav+mJO12Kws46iGap45Bxf8QsptZYgdHopNetYH/EQGIzO7FO91PgfLCLKHnNDigBTVULbDocJnurPw8EQjcXgguf9pqcUKNmcQouYLyYd9Bn6cXyudXmeHgSUpLXXR/wWqzIwhi/GGwtg+ELdJ5uZd5/eGk/Tvg22mtU1MfiZIrkDcdeGSvASGzfddLeEv0GeRh17CtPCgzFMU8KzfKH8qkn4SP86xQWFFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F78uVJZ/FSMk4QLEu2HHElZGhvzlHjZpepF3WWlkt4g=;
 b=kJ4KEEldEtCzLVDOuX8gnjz1OJPylSGy2DcVrwStw0m7ZxA2Omtj+1Ye8rHCwmo4P8G4nWl5+hEiwgrb5vmoWXSPFhcOAkYoQO0LAf+ahRtZiNq7pmJ3kbkFvMUEAHVZwk3d2vTsMViUxVZnPnmpuSurRrbihH/+IpQlgo4TA/TNE8kFMvgJLdG4YDJjtLi40GVw7vESqmfeeAsFZU/ILoDoOX4HxhYaAZy8NM1ogoy2lrJQOj3fpRjRGugCH3kgWlrvEr1dnl9Lgdjw8ce0bsOuhgwiKGn1upMsgH6KjnnK0FAsPP4QRGwezowROfoqjSr2alKPdBEPaSxxgtJ86Q==
Received: from BN9PR03CA0573.namprd03.prod.outlook.com (2603:10b6:408:10d::8)
 by CH3PR12MB570539.namprd12.prod.outlook.com (2603:10b6:610:346::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:44:35 +0000
Received: from BN7PEPF00000090.namprd03.prod.outlook.com
 (2603:10b6:408:10d:cafe::71) by BN9PR03CA0573.outlook.office365.com
 (2603:10b6:408:10d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:44:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BN7PEPF00000090.mail.protection.outlook.com (10.167.245.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:44:34 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 01:44:19 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:44:17 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 01:44:13 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Benjamin Poirier <bpoirier@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Roi Dayan <roid@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net 2/2] net/mlx5e: Fix features that should survive a profile change
Date: Mon, 21 Dec 2026 11:43:59 +0200
Message-ID: <20261221094359.3187621-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261221094359.3187621-1-tariqt@nvidia.com>
References: <20261221094359.3187621-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000090:EE_|CH3PR12MB570539:EE_
X-MS-Office365-Filtering-Correlation-Id: 699cc977-9689-4db6-c6cb-08df5f47054e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|82310400026|376014|10067099003|3023799007|6133799003|261028144727099003|261021135927099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	aK4uHgD3MH2BCRUh1/l6Dst2gnmyNiKheX9f0+MZbKAteCfLDFnlyXm5Jzo1vvmZeV12yuxYn/yFBIORWZZ7XbuQame7h0Pq7V/hL9SNEjGanLJyUFiSV2/Yrcz+FNfXnhFUVcfQy2JyBXxRDU2mrEi/zn6MYh1MokFou2iUcZZwS/vKGw8l+d/DsXYF+iVnLiCzFCZfv6oEy1x+30vq5+yjqJxDPO83JrGw6Adtg5gqiPr+NYrInyb+IispasKcHZZMexwqXzj6gwHdG2Jb+yVi8n1Csz8EpXXuDhv22x158asbFGcIPGJBIKmSVlUxDBK0QA4AHaXXXGo16Mvnk+l7PrhRXQh71ZURylsb7J/ORH1celu7W8BhfFMMOA9Q4P3D4/pxt8nZ9x6Czt5Rww6laSN/jrgP2/Gb9wkEl8yEOd2visOTVaSEIpaPMmLvPl1/j7i7yBqIdKM8WZ/Eo3sXWxMjJkfhJu9hfUBcADKo1tzsJWm9jnDalusWMHjesWxeY6YXi9EgT98Sbjy7OM+gSUIRVX9HIJVuRti+R6Et6anO8BBpOVTBI1kyIqAp4PCDdB9xlc7A6gWFavlBQlrsccI6S5ya+1gRyHDvtAJLGQSXqf85b3W36FFm4SIZgkOXrmS95OFyZM4pRd0oF+1gySysYmrYEntGgmjBO3T9BCmNwd44cv2L7xF5Xkz4RLaNo9oo3WbGh10wxmdPFg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(376014)(10067099003)(3023799007)(6133799003)(261028144727099003)(261021135927099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(56012099006)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	k8kGazI2cCYGfZS1EmpAHO3kdN2l1T+A8GYBE+sLk4krRky4aQ3VYuSCqZ9PVHeH2PI4l/8Mefztq3yprf4E9FxdHJ963XyONDvQjjGhXSXmkm0d0Q6jAFREk18Mj0c6eOUiU34hC5ymRUyEQqJJgtWEhnNOi731XNM88j0fO/xjMhuj9aVTDcR1/5VTSTiLNc17jSaBvTj/MEZjKUfOvLsf+ZXNd2t8OzEeu0lI3y6+LiNbnYxYiLFUFv5uVkABI5PmajgurH8cA6q9ogARrrgZgBPwg6JnqyGHsy7q2fcpmBEDm5zjQYm5SfiD85z+FfPlje1shpFf1h032mscJ9P/MOF38uDwORXRuu0AOMJ4XpLit+5m9LtEyht+mT6seBjku0fI+ehRNcYqFkovnVTD3PGx8+9q3d+KCcHlYK01mj42AKn1YbIImEFigHtO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:44:34.4389
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 699cc977-9689-4db6-c6cb-08df5f47054e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000090.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB570539

From: Dragos Tatulea <dtatulea@nvidia.com>

During profile changes, priv->channels.params gets cleared while the
netdev feature masks survive. Feature updates cannot restore missing
configuration because the corresponding feature bits have not changed.

This loses LRO and RXFCS configuration and enables C-tag stripping even
when the user disabled it. Hardware GRO configuration is also lost when
a failed switchdev transition restores the NIC profile.

Found by internal QA and reported by a customer for LRO. Reproduced
initially on CX7, but this applies to any mlx5 NIC with LRO support:
1) Enable LRO on the PF in legacy eswitch mode.
2) Switch to switchdev mode and back to legacy mode.

ethtool still reports LRO on, but rx_lro_packets stays at 0 under
traffic. Enabling LRO again is a no-op; only toggling it off and on
recovers. The other affected features were found by code inspection.

Align active feature bits with the rebuilt parameters so feature
updates replay the wanted settings. Checking the parameters avoids
unnecessary replay during resume.

Notify a feature change if either the alignment or the following
feature update changed the active mask.

Fixes: 7a9fb35e8c3a ("net/mlx5e: Do not reload ethernet ports when changing eswitch mode")
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Benjamin Poirier <bpoirier@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/en_main.c | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 30f1eaba06a1..6600ae9cd74a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6557,14 +6557,41 @@ mlx5e_create_netdev(struct mlx5_core_dev *mdev, const struct mlx5e_profile *prof
 	return NULL;
 }
 
+/* Adjust active feature bits to force feature handlers to restore settings
+ * lost when profile parameters are rebuilt.
+ */
+static void mlx5e_sync_features_with_params(struct net_device *netdev)
+{
+	struct mlx5e_priv *priv = netdev_priv(netdev);
+	struct mlx5e_params *params = &priv->channels.params;
+
+	if (params->packet_merge.type != MLX5E_PACKET_MERGE_LRO)
+		netdev->features &= ~NETIF_F_LRO;
+	if (params->packet_merge.type != MLX5E_PACKET_MERGE_SHAMPO)
+		netdev->features &= ~NETIF_F_GRO_HW;
+	if (!params->scatter_fcs_en)
+		netdev->features &= ~NETIF_F_RXFCS;
+	if (params->vlan_strip_disable)
+		netdev->features &= ~NETIF_F_HW_VLAN_CTAG_RX;
+	else
+		netdev->features |= NETIF_F_HW_VLAN_CTAG_RX;
+}
+
 static void mlx5e_update_features(struct net_device *netdev)
 {
+	netdev_features_t old_features;
+
 	if (netdev->reg_state != NETREG_REGISTERED)
 		return; /* features will be updated on netdev registration */
 
 	rtnl_lock();
 	netdev_lock(netdev);
-	netdev_update_features(netdev);
+	old_features = netdev->features;
+	mlx5e_sync_features_with_params(netdev);
+	if (old_features != netdev->features)
+		netdev_change_features(netdev);
+	else
+		netdev_update_features(netdev);
 	netdev_unlock(netdev);
 	rtnl_unlock();
 }
-- 
2.44.0

