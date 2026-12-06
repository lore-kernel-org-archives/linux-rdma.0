Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796582498;
	b=VD26EXGupwHaW1q/5v9IJfAqN87AG+QOnhnjJsxxSdVce7RlcTuCq938Q0i3pEhSSfn5
	 NXwGTK2FJykBbBG1sMvxc/rnonHOuJD7m6QYFNTf37p7Age+aX2htA5iF0fFl25airNL1
	 G9BoMDBvNqw/accNyVSpYbiE1BhZIZh8ImXPWnelqVo8pPTi/nG8gUmEh7bpRmAbc3JCS
	 YOfCMTXJIDzhChTElVpJtmV7Zu3ZLRhQXnm7YYp4W+0HvlNmrHnJb2In6BoAOUMRtFkYL
	 G/PfICCvs1IO+/uGChlF/subAWRzzPGn+/2F5GJFtXXGLaGANZ58xqciY3xRJ3OiNeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582498;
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
	bh=SFAivyDqOixmwk/xGmQx602kYajqYZZRzKo6R8ZbDwc=;
	b=SqN5vpxaOL0a4PxbnQdBnCIqFqoB27ccLJyf6xkp1FfIX0Vp523QPLClRrvWcyGD/Tes
	 2YKZl8KVphxVI8M2jnhvdH3ys3y3VQQ1uj9GRI0BudteHJkL6NjGrI8cDZmFYEyMFiJ0P
	 W4/MtuOPkeKVn/BRt7lkaiDz18176XLhW3wp5H0K/5d8OT+9lOnNxv0i2FHaGD1yeC3ta
	 yWX9RWL0sJJul22F5B4B/GztyDRqAN3oTPoOiDQ6R1MCR2HMTQ5bilDYyX35WagjeqnTT
	 2DodvpmdVWcWNwRBe2hp2mkaMBq2IdGJIzDU2+Oa9WMJzL2YKXf0x83tEZTDLzS7E+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oQiIaHwa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.50
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010050.outbound.protection.outlook.com [52.101.56.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DBB606A31F;
	Sun,  6 Dec 2026 18:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DBB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oQiIaHwa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ashwGYfSKvc6aES+EPq4iZq+/Op7h1FxmSQlBdn7XaG8m+jTt8EsZX7b0fKldC7E6ev/XR5T1f5Gr91E8AiY4ncTGr0s0bxiwx/PetGXYA1N+5S+MvwgHp2lh/t0bh7e+XtbdAnIu58b/c5rL7L97ArrXreD7R1jBcL2RLRWDc0eSr0AKKhmbSZgRK20DAm4bnVg6Zzr/vQi7Q2rn9tGhle+3TrMISJ2Jv6Hc9x1hDqooF5/eDa90+X1IDzRuVv12+dggSQw2L28MjpUZSeMeKph6puTIPKto7mhnHJlr04m4y5ZLhBgYLVjQgCkmmkiDYps01mlub7sNWAX9VwFFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SFAivyDqOixmwk/xGmQx602kYajqYZZRzKo6R8ZbDwc=;
 b=qBjr1IXBNN2RrESHHuXlPBQnHSToAexUoopxgs5w+mPOb1Rtxhpcx3q/S+UdXZCIErq/vtaE4LRhekXz4yIj+ofxjv8+acEPlkFBUuHcrN09v2u2bOufPOF/7WyfKFfOTfK+0mJcvBoh5sYtUiVIYpZTKO+5auhMVn2k8LGtrL5p7ABIgqBdsTnV9IiihhJIc0EURIzsFXWD4ctHTLmOc5mFdbtiQWIqDRI0Spm0K3TA80D9FyyZ3c/OyZEV6pQdIJ5Ps7SLK/PpfEzuRQDNbT1QzM/XSE+9I1Ly6srXL5obr6DXK/bSRLZbAq2CN3gxvjOKCGzqIHBSj2Oe0h/IJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SFAivyDqOixmwk/xGmQx602kYajqYZZRzKo6R8ZbDwc=;
 b=oQiIaHwakjveYgOX1ppqu89TO6KyCwjCo1E2YECmX/2AdMNCfQUlqsv+WR0DTzktdhUVtY1U6rXyUqviYSL69r1C/Y7SYZw75v2fUeAodlhw1cYaCwsPH4ehRdehEABUZtiMgsWIJt19A8qsuQAtXFonHBZ4DKZ4YkjUWmxaQdsgEA9Snfc+LQhLrd5rTvWEKym4U5sjzegqulecGM8lVZv+/FUWzrT+QQFLNS89uVo9QqpMmZnG5u9cmDbVXqc5iXt2nGf1IMhuk8G5OPl2wSMcPh/C7z+ghOqT3tpvdKigLp0e5I3pkvijdBQsOdNQFlx7+9WDgxTqr4D0AVaJ5g==
Received: from SJ0PR13CA0110.namprd13.prod.outlook.com (2603:10b6:a03:2c5::25)
 by BY5PR12MB4065.namprd12.prod.outlook.com (2603:10b6:a03:202::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 18:41:27 +0000
Received: from MWH0EPF000C6191.namprd02.prod.outlook.com
 (2603:10b6:a03:2c5:cafe::86) by SJ0PR13CA0110.outlook.office365.com
 (2603:10b6:a03:2c5::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 6
 Dec 2026 18:41:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MWH0EPF000C6191.mail.protection.outlook.com (10.167.249.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 18:41:27 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:41:10 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:41:10 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 6 Dec
 2026 10:41:06 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh
	<moshe@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net-next] net/mlx5: LAG, allocate an ldev for single-port SD functions
Date: Sun, 6 Dec 2026 20:40:52 +0200
Message-ID: <20261206184052.890869-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6191:EE_|BY5PR12MB4065:EE_
X-MS-Office365-Filtering-Correlation-Id: baa32a3e-5da3-403b-8de1-08df53c88943
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	W2ri8pkWwK8PTZelZsOHwibPlIDpavTZKqQz652tieHvY6Y4BcBZW6MoMad4YJZB/kXwvwr4Ny+VhuOFg+bIv0vaFX+QuNErk2TP1L+0CtMY+aeRBhVvDaam7Bi8q9V2qnswh+i1TYy5vkWP//0g9GFcUQwyqhCNlkzmMtlbxjY8ucGs6sDlalDHoeLW2MupxpAhZhdYBjA3W7Y+nnT3vzFFN0oVnCl/KZvBpcDKr1KZf5w5uodm4AgnGDwFs1QUDx7vR0ht//w2d8eQ5DIcLRZBXpMjV4YcqBz0/qIAraowlQ0IbSU6db8OrCXSISQ2n5RllrutpceZ+Tms21rQBhyyc467HbWvpLSyKk/lZNnIgiMOz+7Strc7DlSTqDNVurZtNIfTajUfeGlTUOOoEuIDEWgD2X0FerLT0W6VqDxaG8I1r0teLdeFJ8vSvN3zWwiAd3wZTwCZq7bJqdVfQGyzanBi5fIhUfUa63CnzbILXw71BrrB1gu1cyKxY1QoEcCtwYTr8QvfDXKcq07NAr1zAGHmtB7xM+3s7fe55qfreKHdpzYMU3GGyiCFjKB0cKIaJPkrjgFs2V0UlUj0dnNR7AoYYwqJpOrPO0vumdHgsncASfImncUuVqaTyBkNA2671nQXJz8iFaxquyo3jUMZiST8JRlSBnEkzWPIQqP3HAlDFpZE9HVZMcfjIfzhfGAZ7fBvt061Wc0T1+8RJQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lUhC9dUkgJ+MEB/LZQT5l67O0PCBSL1gGZAPip6TdzEONQ4YFiaNHCwv+XZ8g8bmy1R8zlBlGWI48JADYrHl89fLOU8us/+a6BMfLZ8Kgy6X94wxPWdQ30qP9aCz5mtjXMOGvdZUr50LhrapE+x4GCXsnw/rhTpCvZagTdq2Vfpe5eNWgDEkCQZOzgpYn/gwCxtpMlauM7gG/AruOVKiqXPo5UGTRexF1MFuKRwbPbRqEkO4jfqSMNogt20JrNN3ihhtpm+Dgt2zoOP/QKcLngwzNWnz7QzJo6iKCMnPaZhpnMgW6+eCa8IgyqemYQIiz0G8/w/rdqcYusBtWA0fpQaMhl/P8C73hhgvbVb5vE8E2/lMSIvzbxBPR64dVcuRTKCgY1pN/vfa4RZm+k7pAGX3QtikAUhDuR85JQ4WBYR9yDkeY9mxw6/a4DoNBw/b
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 18:41:27.0297
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: baa32a3e-5da3-403b-8de1-08df53c88943
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6191.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4065

From: Shay Drory <shayd@nvidia.com>

A single-port Socket-Direct board (BF4 Lilly) has two ECPFs, one per
PCIe link, but only one uplink. The SD group still needs its software
shared FDB, so the FW-silent ECPF can reach the wire and its
representors can load. That FDB is built in the primary's ldev, but
the LAG layer only accepts functions with at least two LAG ports, so
the primary never gets one and the group stays without a shared FDB.

Also accept a LAG master that has a single LAG port and supports SD.
FW exposes lag_master only on the non-silent ECPF, so the other ECPF
still joins only as the SD secondary. Such an ldev never bonds, as SD
functions don't register the netdev notifier.

MPESW isn't supported over a single port, so reject it when the ldev
has fewer than two ports.

Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c   | 11 ++++++++++-
 drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c |  3 ++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
index 2cd2319f9318..131e1fa3c85c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
@@ -2549,11 +2549,20 @@ void mlx5_lag_remove_mdev(struct mlx5_core_dev *dev)
 	mlx5_ldev_put(ldev);
 }
 
+static bool mlx5_lag_sd_single_port_supported(struct mlx5_core_dev *dev)
+{
+	return MLX5_CAP_GEN(dev, vport_group_manager) &&
+	       MLX5_CAP_GEN(dev, lag_master) &&
+	       MLX5_CAP_GEN(dev, num_lag_ports) == 1 &&
+	       mlx5_sd_is_supported(dev);
+}
+
 void mlx5_lag_add_mdev(struct mlx5_core_dev *dev)
 {
 	int err;
 
-	if (!mlx5_lag_is_supported(dev) && !mlx5_virt_lag_is_supported(dev))
+	if (!mlx5_lag_is_supported(dev) && !mlx5_virt_lag_is_supported(dev) &&
+	    !mlx5_lag_sd_single_port_supported(dev))
 		return;
 
 	if (mlx5_lag_register_hca_devcom_comp(dev))
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c
index 0ef2d13d0096..c7f58d6ce50f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/mpesw.c
@@ -122,7 +122,8 @@ static bool mlx5_lag_has_sd_group(struct mlx5_lag *ldev)
 static bool mlx5_phys_mpesw_validate(struct mlx5_lag *ldev,
 				     struct mlx5_core_dev *dev0)
 {
-	if (mlx5_eswitch_mode(dev0) != MLX5_ESWITCH_OFFLOADS ||
+	if (ldev->ports < 2 ||
+	    mlx5_eswitch_mode(dev0) != MLX5_ESWITCH_OFFLOADS ||
 	    !MLX5_CAP_PORT_SELECTION(dev0, port_select_flow_table) ||
 	    !MLX5_CAP_GEN(dev0, create_lag_when_not_master_up) ||
 	    !mlx5_lag_check_prereq(ldev) ||

base-commit: c1165beb053a652299b1503b2dd7674ced0b1596
-- 
2.44.0

