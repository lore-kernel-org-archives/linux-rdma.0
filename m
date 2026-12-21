Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848323;
	b=ija2Jjc+cXbsYHIaSgkvmU3QlexcpMjCtRzftShUd5yO+bqdfRNq7sP9RUEke5Ex+2+I
	 MJyC3mzaCRSYm4PmmlVCStRUMZNYIW5OOYo6M9J9E+jQCxQo0CxjClaNCwIU/rrKMvfe7
	 bH0gzQYOjiCZJMti8NRKSTulEPf0YTQD3ckBhyHDweowmSSRrhZfF6vEpD8b3Vyyl/cJV
	 3j56BQwy8H8LChOP1g2xCJb0DBR3j8HE8vfDU6HwwWySOacBzT15ZsEXmSFFfEvm7bNfr
	 saH7OSvU2FktwGa4RbXyHLAAbmKRYLhk+60OfoGovT6VE7IBlXD3jjSO+eVviC2flLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848323;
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
	bh=GJw9StPUhxFKhEUnHe+5791u8wkk+v6tU4IsEpVcW4U=;
	b=QcLTzfaW29RUbWTSToBJDHZEuIU0nxRWazjk10uSTXaKpQxia5PAed9Bfvqa4p0ontE5
	 wfk8T8AIKIwW9+ysrMGbuSC4d58hd/vcCzncOSD2r34bGEg+wMQjyw2rKEPgdZL1RREyJ
	 4lrmmuStSTOh439r1pXiJj1IKkjGjh8DGWGLGWFnmV2gNzEG8oQZu/gib4C3AikYl0Qug
	 Lu/bwVJ4Lyoh4r2l0YhSUl7A4/3ESmkggPA8vcI0fAKND9WIqSrJgIASzfwXyxQ7f67pZ
	 ND4CJik2v4LJ4K1n00LynFFEmhUb/C9CvTn31e10uizLjslayU+UjR++HgM3V1NOpZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sZXuw6Nz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013048.outbound.protection.outlook.com [40.93.196.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC42606A33A;
	Mon, 21 Dec 2026 10:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC42606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sZXuw6Nz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wZIeQddnuxIGLq6HsUlQScP7taNG3qB+ybt1uz1gFyrxpVI2xpooQRhZh5/2aQnI7sPxjt8wYX9uxKBCEmx8qCUkAgaBNiksFg4KDkajEMCVnMRcz3a1PzzuFB0UYu1RHZGANGlYsvKiarswAwGdbmAJX0dmun0wzV85c0eK/d52Hbd/+1z9dcd+rUgMq3eFQH8ovfeKlHOma1Hw5CXm1rSgwaSW9FWNMTvvkhvhx3mOAqVsskA6ZQHqUpjHuVgAz8l8XCBC+dSxHq2kMYCIJoHAXhYYWe65aaujfiBTftN72vzD/EnygByEyX0zwLXPOCqmYOhICVPYNdm7N6F+3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GJw9StPUhxFKhEUnHe+5791u8wkk+v6tU4IsEpVcW4U=;
 b=qf9I4odfJSk58QeoGXC7CRYDy2+OUv519Not06GoVlUIQ/n1yGeh15Mk6QqcyDr5zfo8JZSFppLi9jfYoZEuUx080XZNrCXdyd9aPKIfrtI4YUaBrKWV26ZdGqmFu/BrxC0L0LFD/ZKFJm2Fw6uFy3OL+2LIQpevvsQSuZGEWXgBDkiCxeqjVh6b6O6rq8gxaPTa6I4J170xJ87/KpNsQYSvKr22b2f0XP19jW2HNdVyqD3+d/vk0B3UISa7OP7gCeVlvl2DySJiU17uDtfh1vrEHu9VWRUXTSgHxJWNpFdsNax+43TvSlsOJ9/KaUS8atFNWu4t43UqnvJ8kSiImA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GJw9StPUhxFKhEUnHe+5791u8wkk+v6tU4IsEpVcW4U=;
 b=sZXuw6Nzl2IzpUN2dX/Ot5YTSNJiNdupWlZ2OX1aNE2Q7GiH6XI1uwRH47fN1tL0RZXrFzQJ/sZwnbXnlpo3KvIq+AXHo1+XyVPWg4skSxlIRrX55U4zcUtmVuiCYVwtXyROgbvsCkyflAICABug9y4akvisY1iiRYo4GOoraCtfx7DdF1NN+PrcTyLPs3W727g7zPptPhhphZHz9yzYg7zSkc6K7ZFk0jCScmU7NULz4xxePhvXAAahQki2eu+xtWCs9qhAfvuIfQ7DNpYULctFfu3ShXvaJZxgerfSBoRRV7Uo4CdMENvDceeFP+Ud/mYp6n2B5vsXrMQlo+qLIg==
Received: from DS7PR05CA0107.namprd05.prod.outlook.com (2603:10b6:8:56::25) by
 CY8PR12MB7194.namprd12.prod.outlook.com (2603:10b6:930:5a::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.12; Mon, 21 Dec 2026 10:18:39 +0000
Received: from DM3PEPF000265B1.namprd02.prod.outlook.com
 (2603:10b6:8:56:cafe::81) by DS7PR05CA0107.outlook.office365.com
 (2603:10b6:8:56::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 10:18:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 DM3PEPF000265B1.mail.protection.outlook.com (10.167.23.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 10:18:38 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:18:28 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:18:28 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 02:18:24 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Or Har-Toov
	<ohartoov@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5: LAG, MPESW, use all devices as peers for non-SD devices
Date: Mon, 21 Dec 2026 12:18:17 +0200
Message-ID: <20261221101817.3204094-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B1:EE_|CY8PR12MB7194:EE_
X-MS-Office365-Filtering-Correlation-Id: 054efbb8-2b10-4e9f-4115-08df5f4bc790
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|6133799003|18002099003|261026121527099003|261022113327099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qlTRgpWumEUu7fO/GCwmVffLXBmaPkAGvhPPNfKQ+16CAoaiZx9oqwqNVV4M5RUFCbjD62V5zSx7oWqS+D47sMyrF1Hgkwev2FMbu0JfbQ+V5WdOK/tpmSs4RHI2jU5dWboLT2TKs4TwvSXsD3F0vHQ/9vdvNDvw1xNVbOEav20yitPT1KZBAXN9gKTQuaVDiIQv4wqYTMLHciNW7WqQneLdbfbL/cYA9S97NyXSTu2TviYoA2O7ox23B8vxFu3apIVWr30ZGMMqFhjQcgZEWnCvhRLtzxBsUZEttYw8GbHZQplBcvz2CURUILpZuMEX7ic7EByBxwVUaeFNza69YaTLCT5L6EXPeKwIYx/+ms2zLiBCwFWBFVSEB5ImyZRtrdruS4sVWo8qmBY8sHwy4pzlegs+BDrSQVCTJ+KbqgYVJgEoG1oD2fgBq0bXhA4bnzaJpY1mViGy1keM2szokpJrjnTdQ0WDIOdiI0I4VcCfQlLkCM4itVMQnlBnZq6d8PdGlzahPZyptNKCszk6udk8Jp4xnS7EyNHyRmKJZsLjHSQ+ucPCPAkMdQau1z7lGDS9ihiArztaeH7TxG8x1qVE6zNQ24XPLv7CqAPZ9iCHOBRDNHLW7UdpMMf5TRLiRprUq+Nq+HS5rDDBJbQ/mDij6Vf5GciP2ADkG81latTGAAvVZgcyeNh4IZQk7++X3beiCZNb0L0bVgdkyrdnsA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(18002099003)(261026121527099003)(261022113327099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Q7ptIZmRFLFz4+2Sjyg/+A16HCk1kn1kNc0WwpLnzDavWwA6ZV4qzJPUh8p3eG1up5yt3LF+3Exk+tk0hd4SZTZbLX4ZTztWm8KmZBu7JXBBpn/+qa3TbA0u93iZk0uIbaZecRBsLE6L8eehbI5nCev5wh3RDpza3eBo181GONbnG3zjWr6Z+8erOYRo4YOCDHWm02SXguJgRzYRTyUaxxpLXu/2PDvN3GzfJKpipQoA5bF974Png63UHFuiZJPG+0eDj+k/yQ+uhFol+JEmOmM2ILFY4X9H5n1/ON1GO7AnFBEKXndv3LyDErKWeI/fCkC19nIcuAlXS1LVNGd+zJBBV4b74gakhfUxppsPXdnel2cMJjQkcfi5ZUNOm0myydc82WYIH5uSE0SjiOYTl5jQ96viwuw1cEpa2H1mae+zgB5fag5N1VztsTCg+8rz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:18:38.3945
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 054efbb8-2b10-4e9f-4115-08df5f4bc790
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7194

From: Shay Drory <shayd@nvidia.com>

When MPESW is enabled over SD, the LAG spans all devices, including SD
secondaries which are not port-marked in the LAG xarray. However,
mlx5_lag_get_filter() returns MLX5_LAG_FILTER_PORTS for devices that
are not part of an SD group, so such a device does not see the SD
secondaries as its peers.

This breaks setups that mix SD and non-SD devices, e.g. a BlueField-4
Socket-Direct with HIDE_SECOND_PORT, which exposes three ECPFs: two
forming an SD group on one physical port and a standalone one on the
other port. The LAG master sizes the bond IB device for all three
devices, but the standalone device computes its sequence number and
IB port offset (mlx5_lag_get_dev_seq() / mlx5_lag_for_each_peer_mdev())
while skipping the SD secondary. It therefore gets the same offset as
the SD secondary, and since it is reloaded after it, its representors
overwrite the secondary's IB ports. As a result, the host PF
representor of the SD secondary is missing from the bond IB device,
while the IB port range of the standalone device is left empty.

Fix it by returning MLX5_LAG_FILTER_ALL for all devices while in MPESW
mode, so all LAG members agree on the peers set and on the device
sequence. The LAG master is the same under both filters, and without
SD both filters iterate the same devices, so other setups are not
affected.

MPESW mode is the only LAG mode supported when SD is up and running.

Fixes: de464720489c ("net/mlx5: LAG, add MPESW over SD LAG support")
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
index 9330aab24c02..642e76c38e81 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
@@ -459,9 +459,20 @@ int mlx5_lag_get_dev_index_by_seq(struct mlx5_lag *ldev, int seq)
 	return -ENOENT;
 }
 
+static bool mlx5_lag_need_filter_all(struct mlx5_lag *ldev,
+				     struct lag_func *pf)
+{
+	if (pf->group_id)
+		return true;
+	if (ldev->mode == MLX5_LAG_MODE_MPESW)
+		return true;
+	return false;
+}
+
 /* Return the appropriate iterator filter for a device in LAG:
  * - SD shared FDB active: iterate only the device's SD group
  * - SD group exists but shared FDB not active: iterate all devices
+ * - MPESW: iterate all devices, as MPESW spans SD secondaries as well
  * - No SD: iterate ports only
  */
 static u32 mlx5_lag_get_filter(struct mlx5_lag *ldev, struct mlx5_core_dev *dev)
@@ -470,7 +481,7 @@ static u32 mlx5_lag_get_filter(struct mlx5_lag *ldev, struct mlx5_core_dev *dev)
 
 	if (pf && pf->sd_fdb_active)
 		return pf->group_id;
-	if (pf && pf->group_id)
+	if (pf && mlx5_lag_need_filter_all(ldev, pf))
 		return MLX5_LAG_FILTER_ALL;
 	return MLX5_LAG_FILTER_PORTS;
 }

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

