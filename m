Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796216734;
	b=MBLk+lP6u663mbohpdSobKAD/pzsjB5uuXY0MfYJfxp0DDxtU7fI8oikcnEVzRwQB+Di
	 Wh0fat+53Qc0hKcsXZ2/hLBm8/UIdtJq2YF9fijXCjKuGpdjmbLAyf9LXrcuytEOTkhwN
	 XvR1gFDhOF1+rNOe71xmb/ex1JZSfGqnePIqwuvBN+vuGrySd3eFq2UYtdyb8Avzkns/C
	 LNoODAzSduWt6B5iqAChG37GEF58Cd7Hkrf5iuTHp0J5+792DKZl9CmGlxdmyP4iRXv+6
	 S9PSLDWaZh3T+99A+D4tWiOYVrTjdhFEZS5V1C7DmPto0P2nlPEiOpOT9kOq/NUOSgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216734;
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
	bh=xMux1bsw9l/jBE336vMu57yK3nvTB7PzPRMN6KNhDTA=;
	b=yMQyFYQ1T9lr5UMGzF+LjdcIWEEhKVNQIyQio6gbaIBfLKa+qWWjtlr136jzP63lf9c9
	 eJ4noXFn1HqCwQvglMIkRUViTA03XNackTDoJqtLCELbYpcGZREZabyHjvZxsAWyy87FF
	 3LuRW/Zjd6PvETBiZzM9FA5V243o2lrz6PueWSE3TGrxRRBQqoyqYhuYq7C9mliuYo1yO
	 CvBP5Vlsx/bQNOyU8befXmTA3O4jtWm96lyY0O89PPvASd/gFkJVM+YjkCkRYlkDLa1F1
	 IaF6VXU/FGesjjpfx7m0KK33obPcdpcJ6tBUf8K7M47XJwHACNNC38CWrEp9PL5RIdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WPHOcIWu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.27
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012027.outbound.protection.outlook.com [40.107.209.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A57606A32E;
	Wed,  2 Dec 2026 13:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A57606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WPHOcIWu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CjlWAh+AcyJKNOTHtFKkA9X+P8k686UgmavtJfkVHk0ilkVviFPypXDmRig+StBxZeLL0nyUAo71/8mXowmrJqmsbsZGLjfTmYs6og1d/YSVC6joxvz1tjsXKuPqVqBflbNuEZ+m1u67HJkjSFt4Wc6s1KFsNTDpeRf6bNEPDwuyCUGXGHDB/UgeaQeKOAsYvreXNgYjhtKd0/6z1/e5RkAPe0ZzzXy3EuIr1BelGcRU7t4o4biBSiRjt8iduHc8Ct8FT1O7GdfUN6QRIT6GERf4BbuIOyTh+MtAEBIgqlpJmOrLy0FpB4mpkFz6cYbYGSFAwL5tKb1SCPCMSHUTww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xMux1bsw9l/jBE336vMu57yK3nvTB7PzPRMN6KNhDTA=;
 b=kGtItrv5IFDHLWSGOoUed7wdFQbtxSWMG5td86RqBF8LPuVxSaem2VcBV4RGLXeofZkpZUC1JMxyMJsboWomKbIOzZLw8Zf2FghVCuUuXT4pd1LGdZKVFvW6fXUIRs1MyZaSqHw47lFRsUuZa273ffohwX8+nz9+Dp7sSDCWv920q5xJJqcow/CnSdXwWBUObZUn8L7dqD6+WSVTLozw0wi8C7Z8rCAoYFgCzVPVc8i0S9OfwKX13uB1wxS3+d4RpLj8Q+zlusIY1Nv1eqfTMHhpqYdpfe9ursHRWHLFRDirSdcB2IujJ9DNw0W5OxQk0MNaB0Sj9Z07CkfvfkLzSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xMux1bsw9l/jBE336vMu57yK3nvTB7PzPRMN6KNhDTA=;
 b=WPHOcIWuFODKiKXYqAdhN8GJYj6wkHpMFMkwyFH5iRzziJLN9VsOwRMdlWK5mKZq0nNbK3iA1kVu2C3RMSvK/Co/Z7EyNd70+9kJ0b3gm7yBmwQY31rceKnDrdlwVQxqOA3d/HZ8jDxa8jo9QEosG+lZpRgWWiJAlgyFr7ZEFWFqHL8wV0W38F58BdOEtUzu6MuFmmLRNWpKh2isu4n2Od6U8WCNtM/07L1Bui3TzsmmyDMtIzyaqgcLGJMQr2wRDUYx2PX95xDbVp29VHXkBeOy6Oyke9T7GWbFGTz6QGZjnYmIGHH2mcG3lYcYH9uso0m7WWFthn5Pililq+3lUQ==
Received: from CH5PR03CA0001.namprd03.prod.outlook.com (2603:10b6:610:1f1::29)
 by SA3PR12MB172791.namprd12.prod.outlook.com (2603:10b6:806:589::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:05:31 +0000
Received: from BN7PEPF000000A9.namprd05.prod.outlook.com
 (2603:10b6:610:1f1:cafe::4f) by CH5PR03CA0001.outlook.office365.com
 (2603:10b6:610:1f1::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 13:05:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN7PEPF000000A9.mail.protection.outlook.com (10.167.245.233) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:05:30 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 05:05:07 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:05:06 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 05:05:02 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jiri
 Pirko" <jiri@resnulli.us>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Parav Pandit
	<parav@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shahar Shitrit
	<shshitrit@nvidia.com>, Shay Drory <shayd@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>
Subject: [PATCH net] net/mlx5: Fix divide by zero when a function has no completion EQs
Date: Wed, 2 Dec 2026 15:04:35 +0200
Message-ID: <20261202130435.3442321-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A9:EE_|SA3PR12MB172791:EE_
X-MS-Office365-Filtering-Correlation-Id: d30b2450-71f8-407b-268d-08df5074f142
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|11063799006|18002099003|261009223027099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	vrok2xSlwGzuG8eCdgKA2YADmsPUxzW9cOFIw4rQ0EL1EurP9AIt3aFMrWZHOtfkthHH8IHnvPGGPovKVz/bTrlCoOywwacOZEwpCqamthTduqP5yoc+gsU1jx9ZECP9LTRhvmCv6vN97+aEM3BAmviUoQDbSgFWQavXZcelbPiVZVoPjzLLAsr3TO/AXFYaDxqMrP4eGUxXgbT2F2a70HuNfoPXDCnQC3Z1+BwM0ij19YSSXMFPTxnn55P+rvVMEU8hkJusOPkxxa7lRcaOmUrOzPOXIWi+PCXf4z6tGcMHeW2bJtuTLhJOOAQRExKZcLK/V88sO4bmKaBCg7OLVNOE/GJwlK95qqYlG2CDYlQdKh5xw8NUuxeSMGfPtATBH4vLwAfhXgZE8Y/rYrja9JisCuA4fYNELRN4WUUz373dDfk/noUwREC+R8BwGZ5EEk+oCSFMO5BsR0WLm6ez6Ygb0PGVD9bRAVFUQpdKtmE9GQC71rA0lXMSKag1O2HxgG0f1rBak4HqAUvZ/JQ8sK/tG+Ny3iDJDjCIQcfl1KLbHkhVwcehNsxocOMdPHRVux1WT++PRWCMb8ONVNwf9ilY0PZyT7DrHLwciRSzDk4+HjBmdem0CuNx/hrnFCT3tXEUYpIi5bxD9gk7SDGuPamOVtvw7bMOtyLWmH1JB0TrtjPdZ/ApbcpC6JOqyEllBhWAlvjYUg31hPD49ExoXA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S8E5CB+4xsFNSgB/rG8Yb0v15MWaABfpSZdO1X9dnzgQPU8YHjbmynWqKSTfilJtXzbG74nIR3CfBBQOfZak/yIMEpWz9PP2RIRj/genVRuedwE96XAm+6xzJNyCiRhj8Z5eEqEcEQOz5ubZ1uGNI/i8DslFOfV6hZWOwFK/+6TXpy2ZtQnQXhAg5/aSdqXJvGnA1GAeHEak+gTkqeQaA2m+QW7tMBq7MwEq+2cKkYR3ABWyqOvguYNgQUFmUgG0wDWGxmutpoNPtI/fZ/w5MSvQ5osT794zBrPFZdpRiUXhwd7RJcXE15pXLHWXhuys+M5jT5A25PlFUft7g8RWHSeTBbzpCu4uo5guOIhzl6KAq0AuAIfeeZCpsTE1dfF4JHeHwiJ7/39WxL/WgYoUv3N+ZJWX57g8D1Yswxn5RgyV1WIhoodWfdXSLLCeZTm7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:05:30.1006
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d30b2450-71f8-407b-268d-08df5074f142
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000A9.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB172791

From: Yishai Hadas <yishaih@nvidia.com>

Since max_io_eqs was added, an administrator can set it to 0 for a VF,
or for the host PF from the ECPF. The function then gets only the
control EQs, and with ODP enabled get_num_eqs() returns 0 completion
EQs.

The aRFS version of alloc_rmap() passes the zero value to
alloc_irq_cpu_rmap() which results in a divide by zero.

Handle the zero case by returning an error for non SFs: aRFS
can't function without it.

Fixes: 93197c7c509d ("mlx5/core: Support max_io_eqs for a function")
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Shahar Shitrit <shshitrit@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/eq.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
index d11ec263d53c..0795ee24ad7f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
@@ -930,6 +930,9 @@ static int alloc_rmap(struct mlx5_core_dev *mdev)
 	if (mlx5_core_is_sf(mdev))
 		return 0;
 
+	if (!eq_table->max_comp_eqs)
+		return -EINVAL;
+
 	eq_table->rmap = alloc_irq_cpu_rmap(eq_table->max_comp_eqs);
 	if (!eq_table->rmap)
 		return -ENOMEM;

base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48
-- 
2.44.0

