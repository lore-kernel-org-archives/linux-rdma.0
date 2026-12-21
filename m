Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847003;
	b=AMtF8OeuX4eaERLitT7rFWZ+Oe9MC8IDpQdAzXG50D0fMAI6tqntzsZ9RlMzWADt8IMF
	 7U0N0Zr3uTGbcTFwXq3l8ktL95sTEcNBcVfl5f78yrrSuXwp5JO+HNGT806z1UNz+HQgQ
	 d6XMxKvzUJBfq3gVPO2kDm0uo683bOY/hVhrFNLc632rIkJtfEBgeRsnydBjMwAckR5fN
	 TJ7IPLaSMkWzBXOm3pbKorYixYrgoE0FhNyM87IoNaV+xT/PsnsMgy1cDOrlRJjcMgxm6
	 gw3wShURYMyiZnMJpT3X9bKbG1xFmtCdK5cOA69+rqiCBY14ykp/JsYpgYr0lI6xKag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847003;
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
	bh=hXxcRa5O3PMFTyMA7hK4XZNdr64yIGonu/B4J6PuThQ=;
	b=BPb96tmQaPRtJs1RfFfmVt4gUugWSMAW4IKido5mtjVzP97DmiUQyX/RYvdv8P71j879
	 u/VDnzQ7IAnZPPFhMO9T1BLBRL7mvY7f1f7l9RFVOAqR0rQ9es8LXJoyoHYZ3UbP9ybqh
	 D/Y3xduugrxxMk68ux02qawj6CKHZjPd+zCJ3jEDJ3kGNyfgpfWOdRWl2/EA0ovw5XMGJ
	 X4e9quQILfiOiaviV1CnN9OuV8FZziNQdH10pKrp7jDmy+gqxhBdOppxkI54eGazylPXe
	 CUVUfWUZicggOkgQ12TWL+P3r0iOlSJyuBgENF8TiGj57hy30fA1/Npy9eieSFY3iiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d1MRQx6i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.20
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012020.outbound.protection.outlook.com [40.93.195.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E65606A31A;
	Mon, 21 Dec 2026 09:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d1MRQx6i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ozcen2tx/GWX/n+WDlkinmhjbYyM9QbF7uYnnrKPHzucNdygIPsEuTDXTYSfQOhZ1A89HlvbLx6nZgNxVYOkO8aaMSGyvfxbT2SPVW8i8r9fcIuKHmg9Rmp21dOlcd9bfPiMavjdyLO+RcNZRWEhhW9DlA9nvBM7HypvH8hsKbQn1g6a8FqA9KmrXlrESiPdDPBpI4CneofLTjLjWs1TwwkSexcgapZATjaCAWYs2OxBpsoqG/BvObz0Ba6lJRuc3FYvAYcwtYMcM0UsZ8aFpfiV77qNk85L/GK7qL/KLbQV+f3XaIHGUIxq90Itg5yfxTGlSrFX29BUFuBz59LuOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hXxcRa5O3PMFTyMA7hK4XZNdr64yIGonu/B4J6PuThQ=;
 b=Qbdi1HxgOPqjHZhWmz7fxNdM9J+tqP2zdZpRBgiWrmoMb6gGY0n12bZC4G9OS8iDHPcDdcwBjOuG5etmgP/l+DmNvTasbKaaEtLNEeuhpEcCn+Yb3wxHn6s4NitblPiHZ5Jtba9jW7d73lhKwgouYCUfmpN3C27TX+b0vu3F8cEHIB1BDsuTtVfnw8s1WMUJc3eaZnkjvYjDf7MRtdTTWJ82HIcR17CMCAlHIf6skCgJXSE4Wb1NOywI3io+naMeJ8UvdXnol0U1fkTZcuwZ7gGWBsaUAo+/vGMp2JFRAJIXs4FH4KFV1lK4GEUHixwkUbsNsi9wtEWSKnc8s+SzZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hXxcRa5O3PMFTyMA7hK4XZNdr64yIGonu/B4J6PuThQ=;
 b=d1MRQx6ixIBtq6AO4WC+F2knHC0PNQ7vbLWOo+1jIVPi6R8ad6nL22vab3ZxaD8RS3uSXjFFoAdlqekoJBC4bATF+vafk6+xYkM2Qxs0aD/C9lNEK1RinGIM/ZTonhtly8BrRSVnSMdc5j/EA9R9Lr8vLFGbiFFp2zaAORpgLGv7xIpz0ke36HL7jCa6aeJuIX9AkIi6zcqtPuVJF2Y8dvYCoZTX1RievI5IbZHWEmi8yb3AnVg1y7c9KcEjht/jd0+l1mIAzjl0mJjV7Qx9s/KvVAZ1QtMlRTD21eN5Wd18/Q8S+gY3B5cxOV29Qe81h15KXpqrUccAl4+HD1zdWA==
Received: from CH2PR12CA0027.namprd12.prod.outlook.com (2603:10b6:610:57::37)
 by LV1PR12MB999304.namprd12.prod.outlook.com (2603:10b6:408:3f5::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:56:39 +0000
Received: from CH1PEPF0005BD5B.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::3) by CH2PR12CA0027.outlook.office365.com
 (2603:10b6:610:57::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:56:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CH1PEPF0005BD5B.mail.protection.outlook.com (10.167.244.244) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:56:39 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 01:56:27 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:56:25 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 01:56:22 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Cosmin Ratiu <cratiu@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Maor Gottlieb
	<maorg@mellanox.com>, Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed
	<saeedm@mellanox.com>, Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: Fix L2 flow table index of ethtool rules with two DMACs
Date: Mon, 21 Dec 2026 11:56:13 +0200
Message-ID: <20261221095613.3189079-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5B:EE_|LV1PR12MB999304:EE_
X-MS-Office365-Filtering-Correlation-Id: 9bc10aa3-6920-4355-3d2e-08df5f48b54d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|18002099003|10067099003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	FYGV3psGc/T8Uj+ABwnzF7lScJn0aeL6XdfWBXpa4nidvEDVWFYZrUy8IXYFYy+Ih90mKtbtPVRIbdxPk12sT34pK+IGfkq8U4hE5DKRvcY+m5jKR7wh9TlUwMpd1me57oMR59kolrj70eJQhiCi9BSi0aFb4VMZuUO9UU78TlbTVLO9tkvmf8vFhCe/mSDzPQRtVn47vAmBRqhb0ZkULpvLupgN7UyNR7nMB7HzR6OnLR6PgkwLWKM/v333jMH1HEcczYlox2fpptu+4gcV62nO2QIQ8qkgkouCan8pmpEnxtVPAXR4Cbbs3iGpYq27HkCOj83/+HmD4qyxvs6IDOy2tIRUqvWlSrgEHXPqhT8+aYEatP0uWKEg9igxzvSmTNdREnvfFZVAYqhHvYavEH6pv5xlnr/hJ+eVBz05LD436UFZxbXIYCBimJHKBy6+iqFtwBqWfnRp8CMIZz9uFnARbYZ4nRfNK32R83UTK6uBwb5TAqe6x7Y5yEm9vL25K1NdL5y6kRaNIEMlRPlgAFiyxhaIRORyzhYl1Ea1rsYSPVBLC1HWqP/hChyHQ5O8NKEZ8dhfeXNR4pgkH2ALc0iU0+6tOCPIfSXAI5T85MZ6C1arWToVBvtzC9cPCrjOabQt2QeP307NnvomudmqUqBvOwUUpeQlKNGF8ICuBWrAZUEDsvGXyv+zEKnqqxrbfgxPck8eykIr710yiteCLg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(10067099003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WAzLeM8coelPB3RZvitrouBF6/mO+j427GSY1sQox+oTLw+v9vYKGm3vxyY3/GemFhTp2ASgTzoT8bfAyuHtVlRLpEcPIgFWTRo8BC3VIsKyjkGD/gVExEgoNuDeih0uI9JaI2+plcFWmOZmAfHFFHXHSMeBfvzJcc4PI/7swQhQUoSkzt+XFqlLdlIjW9ya5UKcl97VEo1Z+aA6I7a+AsRbn6Zsg9K+MfXrCnv2UIAVIGvZGtPYTMwJaC2QXBuGbG6/lFvkr0n0z1BXlLruWmqWA48tzezGalHHhy+tihXlqLHJ6Xtcam9cd5zqIoNRZaVLg3AuIqM3k0xdSh2tXYo8pnOgvE9pBpRIS0SAcNNTI72szqwIel5rm4Nh6wKk9f9hplfyWWCK5PBPgt27E+jBymf6mmPZsRRvGvTnHpTJJVtFHfXue+5PtPiGyai1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:56:39.2469
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9bc10aa3-6920-4355-3d2e-08df5f48b54d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999304

An ethtool ETHER_FLOW rule can match on the destination MAC both in the
ether spec and, with FLOW_MAC_EXT, in the extension. validate_flow()
counts each of them as a tuple, while set_flow_attrs() programs both on
the same DMAC field.

A rule that matches on both destination MACs, the source MAC, the
EtherType and the VLAN is counted as 5 tuples, but there are only
ETHTOOL_NUM_L2_FTS (4) L2 flow tables, so get_flow_table() indexes
l2_ft[] out of bounds. The index is -1, which lands on the entry of the
last L3/L4 table, so the rule is added to that table.

Count the destination MAC of an ETHER_FLOW rule once.

The out-of-bounds index was reproduced on ConnectX-7 with UBSAN, and
this patch was verified to fix it.

Fixes: 1174fce8d141 ("net/mlx5e: Support l3/l4 flow type specs in ethtool flow steering")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c b/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c
index aecfba7deeb0..9e1931f84386 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_fs_ethtool.c
@@ -714,8 +714,12 @@ static int validate_flow(struct mlx5e_priv *priv,
 	}
 
 	if (fs->flow_type & FLOW_MAC_EXT &&
-	    !is_zero_ether_addr(fs->m_ext.h_dest))
-		num_tuples++;
+	    !is_zero_ether_addr(fs->m_ext.h_dest)) {
+		/* The ETHER_FLOW h_dest matches the same DMAC, count it once */
+		if (flow_type_mask(fs->flow_type) != ETHER_FLOW ||
+		    is_zero_ether_addr(fs->m_u.ether_spec.h_dest))
+			num_tuples++;
+	}
 
 	return num_tuples;
 }

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

