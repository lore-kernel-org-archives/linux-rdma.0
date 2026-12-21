Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847315;
	b=PGuwjKVKevFygJZXDh5A68nMd5NFd2SiCc4BaK8nPS2bt6pkJ1vIe9N1TL5E8+MV8RCv
	 5XxgvetrspqpWJYFd9j8/T54Wescx7yVQotuoAIOt/eKCp8crMBmaOsz9teAH+oHw6yL3
	 HpoARC9/lu1xxYUdU6aY2tSUyAC/JEDjSWFkq+xwfPIvQpbMe+ikV2F3ef5pYdElKQ7ib
	 dLE0JLl/QK3VDrNJh/HpgQT+421VLNAGuDZ+C12QIDczyly3FY9XAPheZKGRr3jVCjbtX
	 HSV0ZUPQAyXy9l+V8YiZOoeGgaJ0Irj//K40RwkERF147ITyDIMCAzbhNrk/aitTv/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847315;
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
	bh=R9nZ2wHTgJ0zA+LCReRvXO13m93O+kEKmu9ZLg56oSU=;
	b=P54rVV7UqXdCsYyNk/rxNplrSQcWBhjVbSlvKcHP2G9eKI0wyQVMppwDhuxmNb2oz279
	 tdGX4CnjzBfHj+mKc5PMZIfFARTHsO8fnXOTMiGZlJc5F5MudrbzO99eAgqXUoXBdupYZ
	 dp1EeEy8e9qlEgebexdf6LnD8YhCEq+5G6rIo6qwo0vkWlrarhWlBZKHvvh58cP9BL1lz
	 J3/GNQjdvelVgRVM4LC4AYfjE8UxCXpbNeTvvlmGpSzoo3PsAIlv8JHuEyTpVvrOvTfzn
	 Z80SLHcBj7LnDB1vLtL+1x/jwSlf6fCC5fr3KWVE/3CuwXiOcJCOjwFp6/MEAgmqG4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cilMlQsY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.24
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013024.outbound.protection.outlook.com [40.93.201.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FDC606A31A;
	Mon, 21 Dec 2026 10:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cilMlQsY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QIQmxGeaWIPNdjPPG/baWz9Oo2ASxME36xwS/+zb7RYWm7AzpS78DSyOAUryNlmQSA/25yjBKMDXltO8vD7IERwwN+cV4EJQlq84cle7dafjfsp94BDOqcarrFEypkxFMGX86oB6DXI/GMgX+l+AGExMOGwmBqviHD1g+0+zqL5Qp70zcmGKHHPgBnod/7eeaVdmEZA1ncYqtUARSjUU6fV7wnoQsf4+Hj8RKBIDa83L/uYvQqV5vL8yxVtFAWOhEn3VpSJY7G5KqcdmYHbM64e5jUvLXSZC1cyZrmiXA+yRl+W0wnzXUOPhqyz+RglQiuQRfp/dAjvG/G6UgP8oRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R9nZ2wHTgJ0zA+LCReRvXO13m93O+kEKmu9ZLg56oSU=;
 b=nlHQBE5AhwjNOr0BUMjaq+PrjcF0AfIuiD3rIelH/mEztwOSHq4ttubWT6APwsIu81Kqf3O+UJlSXPDhztLBEtJhyHfhFn5canS3j9sevq+AO1p+6qVYogRxfWuPp7zejHhpwMloaNmLRxKwZXmYdecR+rxdkvfMeMBBFemdGkIteiznPQtQ0sa9/aTBlifkFrvJd9KkPG66hlQfs8QrK1hHF7W5bfZyuDVnoeIV2XJgH9nRFeuTb495u84mh9PXsRKrOgIG77bkHL4NArscR8qSQL5OQV4v9Ael1R24y+ZY0qzM/ebOE6NT/AshGfqfQkbg6H9eEwifEBk6TFJ8lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R9nZ2wHTgJ0zA+LCReRvXO13m93O+kEKmu9ZLg56oSU=;
 b=cilMlQsY8wlf9L2jKq5qLy073G+AKz9wZugvuQ7yJDnNZR9QPevOiCjkBRFOKtOw6bhMe4Rxf0jwSdwOKPY4mw936Kcg4SMW+X91dwq8EtIIdVoW7ac3HE2cZjecxORO7eF5WXw/nLDrak/jU63ZtFPG7KQcoqOyM2XRc6ItzGKAsh4xP1LHnEgmPiH+cScFvVvmDefz/G1wgaq32ntMX/PtOhxXdQD2nlDeMm0LsxnMwSvZs0TLljdTRIbABs1xkFwlwx0xFBVWMCDSpWOtQcvp8nVTsMgv1uYvlVi5qxRYuUqA+xauvKpTLrSBu3emfhGebJXzhIXWpNYHmugC3A==
Received: from CH2PR14CA0030.namprd14.prod.outlook.com (2603:10b6:610:60::40)
 by IA1PR12MB8311.namprd12.prod.outlook.com (2603:10b6:208:3fa::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 10:01:46 +0000
Received: from BN1PEPF0001854C.namprd05.prod.outlook.com
 (2603:10b6:610:60:cafe::1e) by CH2PR14CA0030.outlook.office365.com
 (2603:10b6:610:60::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 10:01:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN1PEPF0001854C.mail.protection.outlook.com (10.167.248.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 10:01:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:01:25 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:01:23 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 21
 Dec 2026 02:01:17 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>, Simon Horman
	<horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5: LAG, flush the LAG workqueue before freeing a member's devcom
Date: Mon, 21 Dec 2026 12:01:06 +0200
Message-ID: <20261221100106.3190051-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854C:EE_|IA1PR12MB8311:EE_
X-MS-Office365-Filtering-Correlation-Id: 4de1c235-fed3-4694-dad2-08df5f496c05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|7416014|376014|36860700016|56012099006|11063799006|18002099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+g+c2txRSyZxceg1B4YrB85eLbQ9d6DnPX47N97O7rI5PYCBRFb66Cx4CFx6aUN6UBcfah5JbTThyiboNCwAhm67/PDZVtu78uaLP1mSOp1tZMVEKYokvtAqpdhxU2hs1AMGHiwZN1O2/JT4L6ujLq2hrlGfrbBjxOv674VdnYPD/kLzEmf7mi+NZINXgaKf6r4PSv/Ink7iwXVxtbA96WSpv5886N9vUeriPNnVn1nVc5+YRawhJimX2AAxwRpfJMIx+/f0Eo4Xj24WewMAmmi1qxp4djWC+wcbzkwGlB+w4Ftfd8slFjo+lxGOcMkldGwlo8VW80n8Lfd4Sy9yFvWvfwoUx0aqeO7RyODiM+a3tDGz28W2APLqDzAE7iZEW3FuH3Mcq7eKHgbNP30IE6Hp7vGfJhSDdDWcX1g3Y7Uh2PwVG4SEaisLoDMFauv/PAho0moRf+tddjbzR3g2uaaeOHvudUApDhUH3Z6vg4DKtWu+4D8n7JmrkzNh7MkfO5fuQZ9e52XRovfsG0TqLV3hK+zhav0JRpTX2JzmXJEEDeDmMiSi6siuueu6999/DZyyTKAZAIGPjUg13YSY20pcs1sYTzo0h45Vb3u+Q3gEChq5Ur//jCH0FIlnbiUvWSGCEPQzXwO3sQx6jXqofLZ1DySVg33SbXljNreeHS7WwlWaICeAW+WskX9K/1xB7GCQ7zUxvWkSj2dRTTGKCA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(376014)(36860700016)(56012099006)(11063799006)(18002099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vipXE9KU1InVCFCQmwaxiGhz/WGZxtpItscg+TFitrjx8+YZGwBlXU6z2Rxf6eYi1lHEF/geywsyMsdFrE2ca7mp0gQSQTLbgVsv3x5fDQWIStyxZDnH4+wsUuHVZT0mGaRQNm4AsHeCb+9joR38wVL+AGO/x4724sw0NOi8OjQ3kebbWNJAyIgb7vDsaCtJKHa+4bq/+kvWTyIOluB2FGrxV6hIApZ3+A9sHtjwRniH3aJfH6P50DSyRRR2UO22bUUTSXEVTTkfg99oY0zE5WEQPtGFtbTyIdFsuvnxHQtRiSdmgPIBvSxK1//FVDGp78iR/0/4/9hvijHCIxAral/mkCXogo4Y1INRz1fO9Sg/aCcQFFB5Rpm6vcCNsazQ29RHvhPnHY0+WbB/jQhbxOMDx16TF9E0mkljLdWYSoMFyqgG31Ccvr/HTbFobF9Y
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:01:45.7680
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4de1c235-fed3-4694-dad2-08df5f496c05
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF0001854C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8311

From: Shay Drory <shayd@nvidia.com>

mlx5_do_bond_work() and mlx5_mpesw_work() get the HCA devcom handle of
the first LAG member from mlx5_lag_get_devcom_comp(), drop ldev->lock
and then lock the handle. Since the handle is registered by the LAG
layer, a member unregisters it right after it leaves the ldev, while the
ldev and its workqueue live on for the remaining members. A work that
looked up the handle of the member being removed can then lock a freed
handle.

Flush ldev->wq after the member leaves the ldev and before its handle is
unregistered. Works look the handle up under ldev->lock, so once the
member left, only works already queued can hold its handle. Fix the
comment of mlx5_lag_get_devcom_comp(), which assumed the handle lives
until the last member unregisters.

Fixes: 5a977b5833b7 ("net/mlx5: Lag, move devcom registration to LAG layer")
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
index 9330aab24c02..0f0e0dcbf819 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
@@ -1776,9 +1776,9 @@ static void mlx5_do_bond(struct mlx5_lag *ldev)
 	}
 }
 
-/* The last mdev to unregister will destroy the workqueue before removing the
- * devcom component, and as all the mdevs use the same devcom component we are
- * guaranteed that the devcom is valid while the calling work is running.
+/* A member's handle is unregistered only after the member left the ldev
+ * and ldev->wq was flushed, so the handle returned to a work running on
+ * ldev->wq stays valid until that work returns.
  */
 struct mlx5_devcom_comp_dev *mlx5_lag_get_devcom_comp(struct mlx5_lag *ldev)
 {
@@ -2465,6 +2465,7 @@ void mlx5_lag_remove_mdev(struct mlx5_core_dev *dev)
 	/* Send devcom event to notify peers that a device is being removed */
 	mlx5_devcom_send_event(dev->priv.hca_devcom_comp,
 			       LAG_DEVCOM_UNPAIR, LAG_DEVCOM_UNPAIR, dev);
+	flush_workqueue(ldev->wq);
 	mlx5_lag_unregister_hca_devcom_comp(dev);
 	mlx5_ldev_put(ldev);
 }

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

