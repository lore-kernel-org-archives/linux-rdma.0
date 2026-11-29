Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953895;
	b=dloROzMlizZxFBFxc45m7BmNgsaUIfZuMnxlCLaGNLPg69C+9dfr9tpL2qSVVuxn3j0M
	 GGVPMjBlkiIaEVnJnXiDekOKGcM0jXmotNu13PQvwC+ePRvRGvh82sOLA+7RKHMPFQlSl
	 ESwzgiMXM8en8qR20n+dra9q6rXcQOgEWs1g2rrPMaIGJq6Y4dEM4x/MSTSNO5Tsk2YhS
	 W64A+3LM9NMFfBu9Uvf+tI/HRDjpLZRtQHyhJDZJUwQKDesztZk3Q3kHDQN2QRkfuM2BJ
	 ina7UHM5bTI0yQVVCCkoLoP28LY8OgPd/TYg3fdVRHb5epSH8lsP8piq/XapPb4vsXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953895;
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
	bh=BCuJWh8FE2mADeozQy7CgEIWrLF7bl42mZ2Ft+F3Lt0=;
	b=N4T6YaV0izFPZsU2vGDX5I2z0uOi1UzF9cpMTYNf3qdwHnQwgsO753vR5NOo575hjpD+
	 Kt1nORUx2Awvow2dEOC0oAkAOZitsIhSBrHXs+q8X0BGhOASM66225918TgW+iJh7zwm3
	 EHGBfn350DSdifcAdENxYjNH93v8KXa+NJNHclIOEWPhOvBsUB2dDgtEy0RnIlSbDTs6W
	 InBtVQGAf3OYjJPNufwd/ukGl/ERaAR8m0RnXcMDeRFqHPHlB/f3I2rKYa+tPwN61afQB
	 /kBPb3DSoyxH+/P/3Sdy9ZtgBej3DbosWJawxmaSCpT7neiz0NOQv3Rf8bSpv2INqBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l5R230BY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.48
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010048.outbound.protection.outlook.com [52.101.46.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B528606A6AB;
	Sun, 29 Nov 2026 12:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B528606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l5R230BY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yby9WXZq1LUrZItLrEWNpEP2mPkwrAmtQAthBKGGn6phm/c61zs90NBfW9Fmpk8ffKYtpQ8aYqpuf21jhuazjrSJliikCJx09zG3djg7MdHYkqh5qpjUlhmGqjBanuWiVoBn+761VscE6OI01Oaenh7lbwqmgcWT4q7WbUjQ23qnJ4PhcNb0Co+Ot3bUeGki0GYN8VuwTsZxnmvhRL2gy7FZGfp2TzNuZoO9cC6/tCN3zdr2C5ljbsR4tjCUwrv7n5ljCWw+lnJPsOfz+g9irCg00ecDqh1TdGiW7H+WMrSlcnQM4ZJorcg+dMRCq1KP8sveWkbByWNw9jq8XAeKaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BCuJWh8FE2mADeozQy7CgEIWrLF7bl42mZ2Ft+F3Lt0=;
 b=TYR88Bf/KyIUa90Gy+rdnAhUeY20HV0stV7OH7bnptNnuvPS5IhFWSKkQeTrmwO+huPRpkmzre5GuhmPVWBBosd449SapXRY24S1+VNS3aGPVLqGqaqRCGxvyQLAXC4mLNscfDRO6HNFkI/t3MCZVygYJ7oojEdLiAQtpJrPjdSSIR14cr4gs7O0rGgxgEGikKZHlVsD4Zxzd8QvExNrgdax3oQYa4Pe0gFjuC3UbnkDymUXHb657pvAEFPG+og804l2YNA29/x08IQiLt56Otv36CX96JnqtVHdAEYN0M7bM19jf2npzeGzDG/tnwbdE/79vdF+mfyA/GNbuD6VFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BCuJWh8FE2mADeozQy7CgEIWrLF7bl42mZ2Ft+F3Lt0=;
 b=l5R230BYi1xb1QFcjojD6l+RDszuw5kQY1fUF5fOg9fnLl+L71hYruSZISPGNcdza1UrHFq2wJqWpz7OUektsqJciF36gsbVF6gK3pYHkM/KCwu1ec3vF4ywHYKJMhQO+hKgKPcMQjTZRmOohwBSMvbmck/eyVECz9QOtES9mZ6v+3ffCD/Dkb5/yrNpHp1BcL+QFuEndxEzBQJANOB/2jVXE9X8Tqm/UpG3AlcowDkPmJ2R3z3bXNzHNzX8yJ7VS+sl30wKg/CVnNRIJ7JHAdOPI2tSZ2+C/TO0ypH16KJpzS7Qh7Ykgl7Awi/Hay1a5POo6Ux89mWAXn7GsUoF2g==
Received: from BN9PR03CA0176.namprd03.prod.outlook.com (2603:10b6:408:f4::31)
 by IA0PR12MB7724.namprd12.prod.outlook.com (2603:10b6:208:430::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 12:04:43 +0000
Received: from BN6PEPF00000073.namprd03.prod.outlook.com
 (2603:10b6:408:f4:cafe::67) by BN9PR03CA0176.outlook.office365.com
 (2603:10b6:408:f4::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Sun,
 29 Nov 2026 12:04:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN6PEPF00000073.mail.protection.outlook.com (10.167.248.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 12:04:42 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 04:04:32 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:04:32 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 04:04:25 -0800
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
Subject: [PATCH net-next V5 3/7] net/mlx5e: psp: Block TC offload when PSP is enabled
Date: Sun, 29 Nov 2026 14:03:27 +0200
Message-ID: <20261129120331.1910180-4-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN6PEPF00000073:EE_|IA0PR12MB7724:EE_
X-MS-Office365-Filtering-Correlation-Id: ea0b9de8-5814-4020-3e85-08df4e10f3ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|7416014|376014|23010399003|18002099003|22082099003|3023799007|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ilUYz7/t2aI3AVMlWY8IY/q95QdU9sv3ZJmaYzUWrl6K3Kgq6wzPFCBJaIL8dbzcqtgtn1jgrVnPvEvfkUQTbd78nCVFNedtJWbrvTkTo/BcLc03n1Afj3vK74UMIkMUKHn2GjOZ/IKDFwCJESmdRXD3m/5A7Tr8fk8IksZpkwSD2QHXTpiMkfgS3kFEgBj55LT+mtWyLvd3plEufSYzEcOEo47b9FGuU+fF5IBpwxCZh4goqHIbSkSJEwEfOWP6ckRREswrg8viwpuz314g1sbd42CiCfOaYyI33HAkTBbcY1FH90+iDUq6zw8+Z5FL9BexQp89I0whfEtOBkzsjZsO9K26r0WgxTkfeY9du6yktV3CGClnq3r7YLlL1eM3nXkeO2GBCEwP/UbneX8+xr96Yh5aiMCJELJ2MlzsOU/9FjIyjNGXek2oPAWSeDf5dlq7obnXFhekbLj53TmoWB0lk8K/53hIHAdeFEDexF4tn7Nd/Zp7oc9CngrtHwj0sE8eYwznmcJhMwXTbcTM3/9tg8hKFmJ7NUTfj/m+2Ckfcyg3WU4iGGX7cBZfuu2KKU6CBm3nnpL/YIy5nIGlGOcBmriXYwkmSfNNyC9XIgfvkFIGKxtLqfFlEcBJGDxuJ5FnUXWMSyZ9Z4sPjuV6fKNjU9jAo6/VoIOYZBI4YVfLOsvBZjO76yroD6nh4wD7NDEB7w9cJaKI6x4XIGSEvg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(7416014)(376014)(23010399003)(18002099003)(22082099003)(3023799007)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BA5z0fa90vAvzdBoUNq/wwxuNkre0XgDzMt14jxGmi67nF46VX0ISCGJcuk63i/nhXLw74YhTwgbz4g/fKGIdKazAfBbBJSXqSlfxT5UxCPSS1kVyUsppeCfiQkxZ6peGgH0Zl8SHhwpiXMCHcbvE0xxdbp5r/R4f/Q7XuNi/QnNrY06/XDtGJD9jGla1CHM5nglq7tBCOBjEaEx+w7+znU1KSc4x/dkxqANLsN1GP3dzWo1zpGhC0jsspMnZo7/DFFIhQh+hMHDXfvDOftOgqXyinzKRU+C/ZI7VOeo/YCMV4tf3s5mqo0PPRihfWVCLriy2EPPO8erD8vOlu+EY0HH6pbqN9kbMBuTqpzd8cJuP9BIrWcUxQUxRefRtZa7ss93xvU1VJ6H5biaccgr28HOwlwFbAmN9fKQlAZchvDEBYMuFnvjyLD/zX8cSEKk
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:04:42.3427
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea0b9de8-5814-4020-3e85-08df4e10f3ba
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000073.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7724

From: Cosmin Ratiu <cratiu@nvidia.com>

Make use of the mutual exclusion mechanism from the previous patch to
make sure only PSP or TC offload is active on a device. Later in the
series, the PSP protocol marker will move to the flow_tag, which is also
used by TC offload.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/en_accel/psp.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
index 73b232379263..6cc4b9d54f6e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
@@ -6,6 +6,7 @@
 #include "mlx5_core.h"
 #include "psp.h"
 #include "lib/crypto.h"
+#include "en_accel/en_accel.h"
 #include "en_accel/psp.h"
 #include "fs_core.h"
 
@@ -526,6 +527,7 @@ accel_psp_fs_rx_decrypt_ft_create(struct mlx5e_psp_fs *fs,
 static void accel_psp_fs_rx_destroy(struct mlx5e_psp_fs *fs)
 {
 	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(fs->fs, false);
+	bool tc_blocked = fs->rx.ft;
 	int i;
 
 	/* disconnect */
@@ -535,6 +537,8 @@ static void accel_psp_fs_rx_destroy(struct mlx5e_psp_fs *fs)
 	}
 	accel_psp_fs_rx_check_ft_destroy(&fs->check);
 	accel_psp_fs_rx_ft_destroy(&fs->rx);
+	if (tc_blocked)
+		mlx5e_accel_unblock_tc_offload(fs->mdev);
 }
 
 static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
@@ -543,10 +547,16 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
 	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(fs->fs, false);
 	int i, err;
 
+	err = mlx5e_accel_block_tc_offload(fs->mdev);
+	if (err) {
+		NL_SET_ERR_MSG(extack, "TC offload active, cannot enable PSP");
+		return err;
+	}
+
 	err = accel_psp_fs_rx_ft_create(fs, &fs->rx);
 	if (err) {
 		NL_SET_ERR_MSG(extack, "Failed creating RX steering table");
-		return err;
+		goto err_unblock_tc;
 	}
 
 	err = accel_psp_fs_rx_check_ft_create(fs, &fs->check);
@@ -583,6 +593,8 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
 	accel_psp_fs_rx_check_ft_destroy(&fs->check);
 err_ft:
 	accel_psp_fs_rx_ft_destroy(&fs->rx);
+err_unblock_tc:
+	mlx5e_accel_unblock_tc_offload(fs->mdev);
 	return err;
 }
 
-- 
2.44.0

