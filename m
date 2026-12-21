Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847724;
	b=kyOZf7A4zIMAdlvp90jirqvoEjGtABJciRMlxbgkj01eawAAgNxos5trtPTJoNHIm7sz
	 o/Hn11Nqmq89kWXsgfBt+jvPEtV0KdFXopQF6h7voT049xDTOwFj2o8wRpzDw2YebSNlQ
	 ezv3lAqEQ1xKS2rWz73AJg5pSI6K5nI3rEzr1q8telUklwRMfYCIWUZ4EDipIXqxTA6Fq
	 VV3ZRSh6LrYsDRVxEBKy1uNJIvWWh7zGd/gq4S46/ljfTNfmvblqB8zkEhs9uiRRTPnqp
	 QDa+L2DpAzU0Yleg8xbf+uuzIpRvVicrCT/LnzyDRJazqu88jR1vVrFsdQCQzb+gNOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847724;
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
	bh=TpEfuZwlAsU6/Ldqn1Gy3aYZBgjPddbV70CHKkwYlJo=;
	b=ab3BiaetJOQovMYW9srnzCdxnmXjjT+p8GG90sAp5c7Tyi3Jt8VRMQ1gSdR4ibq2gwNG
	 mkxxoIDpkqLtWdzcQ2MwGE5nRH2gD9E+5H0wor8cdCbjHosVfguIxl+5gfuDYT5+eFInO
	 fdoz/ZK1nHcMvlQeEyibnK03JMUyaQt1A56Qb8amtq9Pd0DeXk1Xeksn34aZs6a3UjFJD
	 i3eKgTPt64pJUEI+uMRJ1WDpkr+dCstTiOtHLvodNnSwvE3x93KpaKDmUrf256A+TQqWp
	 FYuoTxlw4EKGYdXOrDnMfk12BMsC757qh6sNQWEsmCHK+Re1C8Ya741nAMPrqEuzjgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JmMysSLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.24
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010024.outbound.protection.outlook.com [40.93.198.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC46606A699;
	Mon, 21 Dec 2026 10:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC46606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JmMysSLZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pc5FIHJmtCIOL6QL0KBYqZGotPFjKsylYHNLuxGUreGHpVXFFHN6gy9FnHTmMKGgK7Ku3rtui6QQKz/ZC0F7oDTNRyeP2OXTqJUDkSE9Pzn73u3qeSuUPZ9dpHn4cn5Ttt9BTnJRYNO+STvLrqsyO8uA9BEbFlqkWwheTL4EN8VxgLvO7IVSiYt9VNSOTNtFechCex/d7j8iQnXHYg45N89XgmITstZbUk5xNOhdGwBJSohsCWq0bFVNe4JTdT8kTMDx+RQFAjVOHeE56d5z0kips3v35m+qaUyLNZ118uHqOgX/cS/XvX1g0sQ62vebrJH8P/i+HNN0rW2f/DwFyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TpEfuZwlAsU6/Ldqn1Gy3aYZBgjPddbV70CHKkwYlJo=;
 b=iVSoaY3epF6LvljkrcTaNwCNN+yaScauOszTGkkRcj3hbvuwXl4nSttJ0l30PeLCuXUXIfIsQzhNlI0mDYxZL25bBDF3MiWr8Ur/VIIdiE5MgKCZwmshddoB18kA/1hl+tF1PFojpLpjPVeBP8cgxuhSiiSmZk6uRV9r2q3rob35vFHzFkbI53yph5c83PDnAhl6n7vSVdu2eEySszWgV26eDOgT1Tfd6pN6z+Bz9OYnD3GbyVJPXnm3t3YP4nuh4J97L/5DY8E9kBOQqvzYUBTLhoDnatFlYKqKU5t7yvuA+QFAg62ZrddglczP4fQIHil50TGZyaMRq46MhE3CLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TpEfuZwlAsU6/Ldqn1Gy3aYZBgjPddbV70CHKkwYlJo=;
 b=JmMysSLZKXauEh0DYZRQSnkATTEg41ig3Mgaxi0HguV1F+3cKHcfWU3gDh1E6+zcAzFJZpsij2eNE0MV2+pF/C9VktOykr2Pl6vaUoi3bF3SkAWwOFNIMDR5+rF4rbTsIXtSV3LId4Aun492ZgAhIfK0RoAoWABUu5N8nKFqqT2TAXKVzPIrNTkwCahZp2C0ZluByfRVAQID4wmKWJOsxntybiG1myvpBpJEdW4uctNXNpoKM1TMaDQBldGyGGliQuAFsTCwiSqPN4N9AjZP8buW6HjSygsHc0ex3t7tRdonqyPMmk7ohwoloqnF8ibsmoHUcbHBHE5a4ilJy5fHig==
Received: from BYAPR07CA0086.namprd07.prod.outlook.com (2603:10b6:a03:60::17)
 by MW4PR12MB6875.namprd12.prod.outlook.com (2603:10b6:303:209::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 10:08:33 +0000
Received: from MW1PEPF00018894.namprd03.prod.outlook.com
 (2603:10b6:a03:60:cafe::57) by BYAPR07CA0086.outlook.office365.com
 (2603:10b6:a03:60::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 10:08:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 MW1PEPF00018894.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 10:08:33 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:08:14 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:08:13 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 02:08:09 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5: SD, probe the primary's eth adev only once
Date: Mon, 21 Dec 2026 12:08:00 +0200
Message-ID: <20261221100800.3192090-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018894:EE_|MW4PR12MB6875:EE_
X-MS-Office365-Filtering-Correlation-Id: 099be2db-b72b-4e50-5ad8-08df5f4a5ed5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|11063799006|56012099006|18002099003|10067099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	N0vzjZke2rAYLNfcyzmvYP0wlfOStSgLMu7/HT+W+HB36c2eAUtE/CJNMG3+6Ku6vVgOqKAcquORn7SOKVEoB1Ae2/EKfyuAINYOiKFUz0DETYcdwkmTNd+n3AbdF9g43I6e2a1q99cl5OiPhXQbKU2lu3vvHw/VT/k1cQzFYmONnl7Oo4C362KfpdhSc+fn2pZYeuhLQsGmuGrG+K4dYiLxwraSnwenCcn+tepGkrs5Y7Eo3Ttt8geCUdywebWJ4SO+yAjNtOMWYn7OMw+Dz+cpGgZUFa5x7DZbpc2ES0j1TqxntYyQ8579qAUVpjxIToRZ6+D0Vn98k2z3M8A5U/gMRRzltOOk7bJOmFUmmbhkBBXaDMyjq+aQSFXn/3+cX9TGTM1DCZzYkoKMLtwdkCfY60BGLhvTADV6MfbB4jvfxlHl2hN7k7w68dAxLFsUWd6w1SsKoo2RH9WzWVsqjCUQ/Oyd+WdWUOTur0z+jHFzbZMx+ld3VKCEciTXYFEpUxSXWJO3KpvMu6cAb9kKKuYd1cAUfzEDbX7fl4cexyLHgwlCETL9xySz/l1L2oUiXzQ4nqiVSXSrH12b19ahuIXGuBo6SYgSyVdyFnef6iGbqbfhGNbvMumArJ+8KRGgPAGCTnZOODmtlxoMcZHcl4VGH0FfDdaAk37nmtYavDXvP0ntJGe9MuvwhztNWwjQtjlA4JcGxPiG3KyasMUWbw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(11063799006)(56012099006)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+sF8sRSC+yzaqkohEoKPG+vl8wP8lrR/xdzlgCIQG+HUi/pRMzz/9jWt9KCBMiaOukdstlAUcR6jLx8fYjl9pZLBN/iddmbG2DWfKL3kG3/XxMcj855r4TDoMHsXwdLGgXHhzAeArES9X+tfpPISl/1CU6zLbgFjOfBXaTTPy/MrT5l2ll8+caES8m/rTTripa5fEazxTzI7+M7KSkTCDU/tyTFUBsEf0qq+AysR13uC5MJ11ydZv3dtu1he1PxgGw+fj9OMGgTHdKzmt1aPz5MuXKrxsaPWlgPgdxv6azMSrOIQ9XrkllnP5LgzY8Rl4l9pYrorSIYWY+PS7FAWpk4ve4Kbt3hkDSW/jAb/xoFxmKIQGuXrhTs5NoLLI5emzazrWL4vNaxMqT00xoaIP8KT4ddPfIQL0lGzzX668n5/cQc4Xz8w69Wwb3WgqpBw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:08:33.2273
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 099be2db-b72b-4e50-5ad8-08df5f4a5ed5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018894.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6875

From: Shay Drory <shayd@nvidia.com>

The eth driver of an SD group is probed on the primary's auxiliary
device by whichever member binds last and finds the group ready. When
the primary and a secondary probe at the same time, e.g. with async
probe, both can bind before either checks readiness. The primary then
probes its own adev under the device lock, and the secondary, which
waits for that lock and still finds the group ready, probes it again.

Skip the probe when the primary's adev already has drvdata, and clear
drvdata on remove and on probe failure, as a secondary can tear down
the primary's adev without the driver core unbinding it.

Fixes: 381978d28317 ("net/mlx5e: Create single netdev per SD group")
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 30f1eaba06a1..061e789c2ad6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6974,6 +6974,7 @@ static int _mlx5e_probe(struct auxiliary_device *adev)
 err_devlink_port_unregister:
 	mlx5e_devlink_port_unregister(mlx5e_dev);
 err_devlink_unregister:
+	auxiliary_set_drvdata(adev, NULL);
 	mlx5e_destroy_devlink(mlx5e_dev);
 	return err;
 }
@@ -6992,9 +6993,11 @@ static int mlx5e_probe(struct auxiliary_device *adev,
 
 	actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
 	if (actual_adev) {
-		err = _mlx5e_probe(actual_adev);
-		if (err)
-			goto sd_cleanup;
+		if (!auxiliary_get_drvdata(actual_adev)) {
+			err = _mlx5e_probe(actual_adev);
+			if (err)
+				goto sd_cleanup;
+		}
 		mlx5_sd_put_adev(actual_adev, adev);
 	}
 	return 0;
@@ -7041,6 +7044,7 @@ static void _mlx5e_remove(struct auxiliary_device *adev)
 		priv->profile->cleanup(priv);
 	mlx5e_destroy_netdev(netdev);
 	mlx5e_devlink_port_unregister(mlx5e_dev);
+	auxiliary_set_drvdata(adev, NULL);
 	mlx5e_destroy_devlink(mlx5e_dev);
 }
 

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

