Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974151;
	b=1ICvz3wiBGGNurXPQJofswgf3Y2x6upn5SjhvMQhqZZmkikZy9VPPa8l3VGKrQj2Li3W
	 pE3ixRyl+AJSEGmSfFq7O0OK/ayf6AE38/eWqIbKzlc/s+YgHksCQAuP2+ocDmBBM+yCf
	 ullEyB5JAlaxIFqenDygP9gh6m12SuuefVfK3kZ+zvrbwU+AIEJu/4pH0Ggu4ajMp8V3i
	 KGEOb3cmvk2w3ZaojYz3QOWH5nA+n3tREmMhyE+LF/NqZYeXJuB3GF/uMGawmPoSrhduV
	 Pq8fEU9r3NclLCJH19GrhwTNttO7GDXAjGiS7azRcJiK3P8LKs4c611Nm1Pzm8nZ3FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974151;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-NV-OnPremToCloud:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=K2LCpZiyI5cp0jTQEmqM810a/iZNpFl/YYqoV8NDBG4=;
	b=oz4n8ClRMX9eYQjZu4GfpMSRGlTpZMEYr/hl7gpayVeGeKVWWFYUQLpazrzpM9EjdiMj
	 Nx3PCoObMYc2qpBH2f/msDcZ4g1uIE0mvJtCkKAyCy3OGAIY4gPJ/rka6T/PB+LhN06AV
	 nysLO87zcFA/VSoWUWGZEjXTUjT2shvdKwaiFYHpry1bhH/BamztYf4448XD+kTSLCoFu
	 Q0rG5b8h01+SzY1LVW3Fz6DCeoWHafkB9UXekbnmomjI56NUqhH60G6zxnPSFiRmhXHVg
	 ZzNk0U0ECMkOSPYksseB7R9JVnZpcjew/yZjxRTzvfsq6ELvefPM0XRPORDJh3mXzPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pgjokTra;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.20
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010020.outbound.protection.outlook.com [52.101.46.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828A9606A31C;
	Sun, 29 Nov 2026 17:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828A9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pgjokTra
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z0byFyJoEIyCi6YGGf0U8wWtytq4UKUZV5lGyrZdO3bq+o9bR2NophcUnajPxlcvWMoMJ/693vlNdBYs7u3wjFMlZlYkjYLZ7jhQKw1xNc6Z4a3uLH87qUOI/fB54Uu6DUbshNG0UcyEzwDmus6SpzYtH8+wc+kljnmPysuCJSCT0llomiDusbrcbZDxI3qXEr5iCbQmQ5eftfgUxOgS4K822oNgRpHOgIbXzBaUG+Zg0w8neM1o8VjxwAOJaXUW7R61lPuhhCuU8wBmkRxXjj+rLe8xefxWPzANlJEpu7s7G7QQMeTd3S0cSqRSFvFE3ffkKjgF3WRb75nZu29qww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K2LCpZiyI5cp0jTQEmqM810a/iZNpFl/YYqoV8NDBG4=;
 b=H4UlyVbrFigNLOZICRwVzjsbmV0+QZ/eFmQDFzf0fQzrUr3b9dtf42cmj08vCTvpJwLegkWAqcWDRBNgaL5w0M9Oo5E/TmuM4WCZUTnEfIeFA/mtah6qXIeHZmfJjYL0K4CgmmN6aTnbwmLILVv927ewHJjM9dI9pX4n+icyKiIbn3g5TH7fmhy6H+Rl6Ir12JseN1Y5f9zvc3Y9pp7qZbNbYuWkpKl6ENjVeBwB554V0b25rHoh6Z9dL6RTingLbHKhdPqMXtVBu8HGo+7erVO0ch582N5hoPeE1zBlc1JTrVczZ01UTax0sTkEQmbwvTPQsbVPFrtrUCI6lp8IOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K2LCpZiyI5cp0jTQEmqM810a/iZNpFl/YYqoV8NDBG4=;
 b=pgjokTrak7bIhQzUJSM/P0g1WFtP/J0quI0nMvQQIYzfCNx+A6bjHszELtbch1sDNOvTijxZUwRInan6M7UqzhlW3XDEHHKSKoKN3EIZMZLiUCqo7y8ayFQO1goMcf7UBu/kDiALG6Hf0eNJ4iYNEUnfwtyss/Lf2Byb/3+kJSA2vMuzm82BXy4FRVunUCUU36fyT2RCyWlZ8WwbN56LOyPRpEgXVMdNTjV+jT/6h63TDMbKOu+qM3kt3+JWLUOM5URaQoitoo0WJNN0sUGg4XZcyyQtBc+biuGbkDAftFvPIFyEHtRys0f8SgGmjhtpWHsis0P6LdAeNEp1bCvHMw==
Received: from CH2PR02CA0027.namprd02.prod.outlook.com (2603:10b6:610:4e::37)
 by CY8PR12MB7415.namprd12.prod.outlook.com (2603:10b6:930:5d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Sun, 29 Nov
 2026 17:42:22 +0000
Received: from DS8PEPF000000E0.namprd05.prod.outlook.com
 (2603:10b6:610:4e:cafe::ae) by CH2PR02CA0027.outlook.office365.com
 (2603:10b6:610:4e::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Sun,
 29 Nov 2026 17:42:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000E0.mail.protection.outlook.com (10.167.23.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:22 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:10 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:09 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:05 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 01/21] net/mlx5: Add mlx5_trigger_health_work_force()
Date: Sun, 29 Nov 2026 19:41:26 +0200
Message-ID: <20261129174146.34295-2-yishaih@nvidia.com>
X-Mailer: git-send-email 2.18.1
In-Reply-To: <20261129174146.34295-1-yishaih@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E0:EE_|CY8PR12MB7415:EE_
X-MS-Office365-Filtering-Correlation-Id: 3cd6c656-0097-4205-1b25-08df4e401fac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|261026121527099003|56012099006|261021121427099003|261022075727099003|261026140227099003|261021135927099003|261028144727099003|261022105027099003|261021123027099003|261102130727099003|261102123227099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|18002099003|22082099003|11063799006|5023799004|6133799003|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	KxVX5w0AirvsNzq4ODgjEtR2COKz4yBDVIj1A2MNfBYsoR4w6ZL4vmJmwfj9VPQwTh9IduO5HAEF5GinbfAxcSlDq1Pi7x/SziSoDKh2d8yXNBVMLxWjdAxziHbFTlgE3T2foPZALH/mgqgs9GeQH3a3YKON1cOkVOvj7apA4aq1IY4y6lIZiqcqUx+H/rxLdyIen/vYX1VNbnfH9eFbOzywB5pTYpxn0WvVjL/quY/hDoedRSLpzfn4e+u5YvB7SZ8VUu3xFt3tRKBzLkx8Muv57m3Dy/rEn/45/KKaDobnibOvTieLFyaVkBEFkW5YVKiNAirOCPcHN9mPYu0doHZLFNYVJSO+CfKxB8lSco8vIH1bM202xtK/+sJRTr0yvAr43ARKipCy6J1lkKuhACiXEz89RZT7UTisKtn0yhZ/gvA2wAlFQnhOXpcIPte12/h3LBzftv4Dnfrie7OFXPvTh1qIdafy3dXzLvgJH3HnZlWur58gud2kdXvnCAxUMQ2Z6SX1IK4mYVSrz7DeBch1nRKGUrQUVFL2203CeUWa7sEGWPDf8gd3/rQBWyRF9B3hFTU219gRJ/OTUzb0XP9Sxp825ebfnwSvhPrM5fq77N8t8Zoa/R4+gkZU61mWhNniax3J6iKqTQtMqBOBxeDl0cegHrlo65ig+ZZ4Cr2N0zOXQwEuqVF8lY0aa5oaSn2/Fwi0rd4xQcXjj4LzHA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(261026121527099003)(56012099006)(261021121427099003)(261022075727099003)(261026140227099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102130727099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(18002099003)(22082099003)(11063799006)(5023799004)(6133799003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	k3zMrbmVv+PW/nH4C+PRzF//n/DJslg62pxg/GwVVB2COkUOPL5NfE9oFNFCGzVjpG6MfbJiIx2A3V0z8yHAF43CtSlgMA+HXxZrpawKC7l6rvZOQcU6GBlNy3BLMcKEvjkttYj3g8QrlezSQWmUQA08Ec4ZFk7wEYyOKr2JhdubMc6qN5pzKzE5pzBsqghVlRh2J/bJegCYBu+73Pji80Y8tLfGAB/0QMwBhP97d5ZZTZoKIj2DZ0dpgdHCOnVlWP5z6qARaz43EXZ89/NBxiqrqY9nvD4UZ14KIYoSYBxD866AHyUY9H0GiwA/peX2snUWugxtTxkvNeHiJai+GH6/hKs9BiUN0Nd+zHm4GnZ6kR5diwL71EOKrV5R5U7OJFCK5sHXa95nNfm2KUPn9xOXUFnuTkCkCjSQzGvRNe/UnUXSyoPJbLuBFV43loJ/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:22.4873
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cd6c656-0097-4205-1b25-08df4e401fac
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7415

mlx5_trigger_health_work() queues the health recovery, which enters
MLX5_DEVICE_STATE_INTERNAL_ERROR only if
mlx5_health_check_fatal_sensors() reports a fault.

A consumer can detect a fault the sensors cannot see, such as a device
that keeps answering while misbehaving. It then needs the recovery to
run with the error state forced, whatever the sensors say.

Add mlx5_trigger_health_work_force(), which queues a dedicated work that
runs the recovery with the error state forced. It only queues the work,
so it can be called from atomic context.

Before entering the error state the forced work stops the health poller
and asks the firmware to stop with mlx5_cmd_fast_teardown_hca(), as the
device might still be running. If that fails, it falls back to
mlx5_cmd_force_teardown_hca(), as mlx5_try_fast_unload() does. The error
state is forced whether or not the teardown succeeds. The teardown runs
under intf_state_mutex, so it cannot race an unload.

The forced work does nothing once the interface is down, as the unload
has already removed the consumers that need the error flow, or once the
command interface is down (fatal error, PCI error or firmware reset), as
that path owns the flush and the recovery.

Export it for mlx5_ib, which will use it in a later patch of this series
when it detects a NIC forging completion queue entries, a fault the
health sensors cannot see.

Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/health.c  | 95 ++++++++++++++++---
 include/linux/mlx5/driver.h                   |  2 +
 2 files changed, 86 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/health.c b/drivers/net/ethernet/mellanox/mlx5/core/health.c
index aeeb136f5ebc..e76351860b15 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/health.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/health.c
@@ -627,18 +627,11 @@ mlx5_fw_fatal_reporter_dump(struct devlink_health_reporter *reporter,
 	return err;
 }
 
-static void mlx5_fw_fatal_reporter_err_work(struct work_struct *work)
+static void mlx5_fw_fatal_reporter_err(struct mlx5_core_dev *dev, bool forced)
 {
 	struct mlx5_fw_reporter_ctx fw_reporter_ctx;
-	struct mlx5_core_health *health;
-	struct mlx5_core_dev *dev;
-	struct devlink *devlink;
-	struct mlx5_priv *priv;
-
-	health = container_of(work, struct mlx5_core_health, fatal_report_work);
-	priv = container_of(health, struct mlx5_priv, health);
-	dev = container_of(priv, struct mlx5_core_dev, priv);
-	devlink = priv_to_devlink(dev);
+	struct mlx5_core_health *health = &dev->priv.health;
+	struct devlink *devlink = priv_to_devlink(dev);
 
 	mutex_lock(&dev->intf_state_mutex);
 	if (test_bit(MLX5_DROP_HEALTH_WORK, &health->flags)) {
@@ -646,8 +639,39 @@ static void mlx5_fw_fatal_reporter_err_work(struct work_struct *work)
 		mutex_unlock(&dev->intf_state_mutex);
 		return;
 	}
+	if (forced) {
+		int err;
+
+		/*
+		 * Once the interface is down, the unload already removed the
+		 * consumers that need the error flow. Once the cmd interface
+		 * is down, the path that brought it down owns the flush and
+		 * the recovery.
+		 */
+		if (mlx5_cmd_is_down(dev) ||
+		    !test_bit(MLX5_INTERFACE_STATE_UP, &dev->intf_state)) {
+			mutex_unlock(&dev->intf_state_mutex);
+			return;
+		}
+		/*
+		 * The firmware might still be running, so stop it first. Do it
+		 * under intf_state_mutex, so the cmd interface is valid.
+		 */
+		mlx5_stop_health_poll(dev, false);
+		err = mlx5_cmd_fast_teardown_hca(dev);
+		if (err)
+			err = mlx5_cmd_force_teardown_hca(dev);
+		if (err)
+			mlx5_core_err(dev, "Failed to stop the device before forcing the error state, err %d\n",
+				      err);
+	}
+
+	/*
+	 * Enter the error state before unlocking, or an unload could send
+	 * TEARDOWN_HCA to the stopped NIC, fail and skip function disable.
+	 */
+	enter_error_state(dev, forced);
 	mutex_unlock(&dev->intf_state_mutex);
-	enter_error_state(dev, false);
 	if (IS_ERR_OR_NULL(health->fw_fatal_reporter)) {
 		devl_lock(devlink);
 		if (mlx5_health_try_recover(dev))
@@ -669,6 +693,33 @@ static void mlx5_fw_fatal_reporter_err_work(struct work_struct *work)
 	}
 }
 
+static void mlx5_fw_fatal_reporter_err_work(struct work_struct *work)
+{
+	struct mlx5_core_health *health;
+	struct mlx5_core_dev *dev;
+	struct mlx5_priv *priv;
+
+	health = container_of(work, struct mlx5_core_health, fatal_report_work);
+	priv = container_of(health, struct mlx5_priv, health);
+	dev = container_of(priv, struct mlx5_core_dev, priv);
+
+	mlx5_fw_fatal_reporter_err(dev, false);
+}
+
+static void mlx5_fw_fatal_reporter_force_err_work(struct work_struct *work)
+{
+	struct mlx5_core_health *health;
+	struct mlx5_core_dev *dev;
+	struct mlx5_priv *priv;
+
+	health = container_of(work, struct mlx5_core_health,
+			      force_fatal_report_work);
+	priv = container_of(health, struct mlx5_priv, health);
+	dev = container_of(priv, struct mlx5_core_dev, priv);
+
+	mlx5_fw_fatal_reporter_err(dev, true);
+}
+
 #define MLX5_FW_REPORTER_ECPF_GRACEFUL_PERIOD 180000
 #define MLX5_FW_REPORTER_PF_GRACEFUL_PERIOD 60000
 #define MLX5_FW_REPORTER_VF_GRACEFUL_PERIOD 30000
@@ -759,6 +810,25 @@ void mlx5_trigger_health_work(struct mlx5_core_dev *dev)
 		queue_work(health->wq, &health->fatal_report_work);
 }
 
+/**
+ * mlx5_trigger_health_work_force - enter the error state and recover, even
+ * if the health sensors report the device as healthy
+ * @dev: mlx5 core device
+ *
+ * For faults only a consumer can detect, where the firmware keeps answering
+ * and mlx5_health_check_fatal_sensors() sees nothing wrong. Without forcing,
+ * the device would stay in MLX5_DEVICE_STATE_UP and consumers waiting on
+ * outstanding work would never be released.
+ */
+void mlx5_trigger_health_work_force(struct mlx5_core_dev *dev)
+{
+	struct mlx5_core_health *health = &dev->priv.health;
+
+	if (!mlx5_dev_is_lightweight(dev))
+		queue_work(health->wq, &health->force_fatal_report_work);
+}
+EXPORT_SYMBOL_GPL(mlx5_trigger_health_work_force);
+
 #define MLX5_MSEC_PER_HOUR (MSEC_PER_SEC * 60 * 60)
 static void mlx5_health_log_ts_update(struct work_struct *work)
 {
@@ -874,6 +944,7 @@ void mlx5_drain_health_wq(struct mlx5_core_dev *dev)
 	cancel_delayed_work_sync(&health->update_fw_log_ts_work);
 	cancel_work_sync(&health->report_work);
 	cancel_work_sync(&health->fatal_report_work);
+	cancel_work_sync(&health->force_fatal_report_work);
 }
 
 void mlx5_health_cleanup(struct mlx5_core_dev *dev)
@@ -911,6 +982,8 @@ int mlx5_health_init(struct mlx5_core_dev *dev)
 	if (!health->wq)
 		goto out_err;
 	INIT_WORK(&health->fatal_report_work, mlx5_fw_fatal_reporter_err_work);
+	INIT_WORK(&health->force_fatal_report_work,
+		  mlx5_fw_fatal_reporter_force_err_work);
 	INIT_WORK(&health->report_work, mlx5_fw_reporter_err_work);
 	INIT_DELAYED_WORK(&health->update_fw_log_ts_work, mlx5_health_log_ts_update);
 
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index 901744e3d63a..a527a0795bee 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -450,6 +450,7 @@ struct mlx5_core_health {
 	struct workqueue_struct	       *wq;
 	unsigned long			flags;
 	struct work_struct		fatal_report_work;
+	struct work_struct		force_fatal_report_work;
 	struct work_struct		report_work;
 	struct devlink_health_reporter *fw_reporter;
 	struct devlink_health_reporter *fw_fatal_reporter;
@@ -1040,6 +1041,7 @@ void mlx5_stop_health_poll(struct mlx5_core_dev *dev, bool disable_health);
 void mlx5_start_health_fw_log_up(struct mlx5_core_dev *dev);
 void mlx5_drain_health_wq(struct mlx5_core_dev *dev);
 void mlx5_trigger_health_work(struct mlx5_core_dev *dev);
+void mlx5_trigger_health_work_force(struct mlx5_core_dev *dev);
 int mlx5_frag_buf_alloc_node(struct mlx5_core_dev *dev, int size,
 			     struct mlx5_frag_buf *buf, int node);
 void mlx5_frag_buf_free(struct mlx5_core_dev *dev, struct mlx5_frag_buf *buf);
-- 
2.18.1

