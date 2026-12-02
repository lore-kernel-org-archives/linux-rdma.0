Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240645;
	b=LNHgB1QL2nD5eVXArMw+Y7/8u1bYnFZX3y3a2AnQYWfXrDfzeQQEdjOB4oHyYioTwwfg
	 QlVA+EjfE75619WrFz0ebwu1wzIhfxJXrikMCzch7q9/E4lMb0QsPbzG9VRWZ8CygZS2c
	 n+gsY1BZty5VdzqLv3Ggiux7YXF6JSWTEISEmEmVxwWiZfjeUDeJpAlXcXlaYLwui8iX5
	 RJTl8JFTE6EaWpMxWDBXQWWyVTsMR9aqu8+nWBh5jVNu2msEn3AZf/9bFtoT0tZ58Hc7X
	 NI1YhIVYJsc2Hcp7Ip7fJ1I2biN1FGmy0bNEvQz43hijOPWCMMFMkupNYHudTJiuGuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240645;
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
	bh=6C+HSiADlv4pRmJHZk42W+Urv6iUBGB3GVIXPjSP4wc=;
	b=Z3f1NAwexv+XmRbjpBjO9p3OfE7W/uMm9B/F7vkM8jtu74ewPBXWPx5jrdYennDbb4Y/
	 /89sxQM9iDZcd1ZO6X1D9gxcGZ+8a5dUO19LCAbw3/VH/iAyc1gF3AkziWKk7mKzEY68x
	 eBdgez6pwzYWf+hsE1ltyw2hhC2UvwEnPMhum5OwRSy0PbI57XLPgz80Q7MampEYp4kEU
	 H2mHuwCM1RSUhRVYmA2zQ/76rZ/jb0r9wo7B0b3uiivQssJBdIGx5zzIe12RaUBHX+peW
	 oswrQQlhi/31yLSZd5c6SQKdsCxpcHmWzX0PfKc+/6qwvryHVfuNEkTPgt9cfQViLpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I6bfx2C4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.60
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010060.outbound.protection.outlook.com [52.101.61.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0414606A322;
	Wed,  2 Dec 2026 19:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0414606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I6bfx2C4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OYBI0uW9DEgLDpIh0PmN8mVxXkmlVpset97vZKY78gLZ1KR4VFiYvT5hkL0XSL+35ER86cHdaBFxmxtrxLx0eTH4sERro2j8SDaqPmeyusrlPc3WFaRvgUUoPudUWRKL5VHbwTDL7/yT8R2OgxZwzForwp7agWAI/LI5HxYSmk0JxL324e0KGevKIfbDaJ7gm8Gl43JMDciTfaxRCdCfAtGfoQehCspVCDSg80qk7ZpwOCxHPEqfAkSxm3SF4D7xuzOst5O5BCf4jpigKcMMknat2w88TbZDrP1HCzmuSlcTHDMFo0sWcJdt+4RZ9E/J/ilsJs0C7IpulfoMHNYfhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6C+HSiADlv4pRmJHZk42W+Urv6iUBGB3GVIXPjSP4wc=;
 b=PIsT3LpbYeVrtBPf7RLASaCNgsDzwOeWeXImp/zZJHJJcv8mHhui5Rzh8e3RSiNCemDsyMvUXewpDTqb5j7Fsh93BJ9iFtkvllUZypFWYL3Wyg2377f/323lGcRDt/c3S/xtzMf+To1jHxg7OtHqol6EwUQhCE4hL+6rLNDtotM3zgpFkRc1lvtHfcuGuShOSenEiK+iRa27Eo5zKVwy/JU7F+bSO6PRD4dp9hTklOlx+5he9BMJgzX/1otZKTSmWGA77QCkMVCKkOHc4yTEEUeX/Wt1msYAPdoL/E2l5e9d6cEID35BjWmB4i7Ruw5Y9RKAcOu3u2jLMzp2FbMyXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6C+HSiADlv4pRmJHZk42W+Urv6iUBGB3GVIXPjSP4wc=;
 b=I6bfx2C4dnVN8PtR3NzQU5gfD+6uQoE9Nw6/hvhRbT2xfwzx9D3cgUisb+a8569mjUo5qisw4j+bnAShR4KsBKJEJpFGEhYgkkPoVAFlTkPI4n+tXJ7OQCrKF6q0+szmx+dh4qER8mIn1yqJXMgLL+g6ZSKOmgyhquzWvhs03QFSzlYpbCajrSTrKBMeYg1XFKYNSUhajA0HM/lbm4wpRXgLUBkoOA27TwnwCC3I3D1Vu62GEi+7m/Ed9gAvbILzLTxZd4kDXoQZXZU2eeLsjBgHoYXn7gIcMqQ641G4WQNa5WAhgsWfYwVZ0WIQNGAUpDTHtM2s2mP2+xAEPrGCHg==
Received: from SJ0PR03CA0226.namprd03.prod.outlook.com (2603:10b6:a03:39f::21)
 by BL1PR12MB5994.namprd12.prod.outlook.com (2603:10b6:208:39a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 19:43:57 +0000
Received: from SJ1PEPF00002313.namprd03.prod.outlook.com
 (2603:10b6:a03:39f:cafe::1b) by SJ0PR03CA0226.outlook.office365.com
 (2603:10b6:a03:39f::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 19:43:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002313.mail.protection.outlook.com (10.167.242.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 19:43:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 11:43:30 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 11:43:30 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.10)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 2 Dec
 2026 11:43:26 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh
	<moshe@mellanox.com>, Moshe Shemesh <moshe@nvidia.com>, Parav Pandit
	<parav@mellanox.com>, Saeed Mahameed <saeedm@mellanox.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Uri Dar
	<udar@nvidia.com>
Subject: [PATCH net] net/mlx5: Enter error state on surprise removal
Date: Wed, 2 Dec 2026 21:43:17 +0200
Message-ID: <20261202194317.3593082-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002313:EE_|BL1PR12MB5994:EE_
X-MS-Office365-Filtering-Correlation-Id: 18d81f0e-608f-420d-c648-08df50ac9a61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZNsCVR0C9hhc7T8xZOV9hnR9/YW+x3lbaZtLX/wLk+gMTC/BGw6UFElBOd7UTxXjjEQObCZdIZMCHDRpvnGQDCbW2cCYyD3iVYHb2pkztT2VldOEVsJHMDTR/hH2R2KmGEHfvIrLFuoA/midsGI/q14idRjUiWOdeVhi0KgRi85VZOns7n8FD/wJxrtoDysp9Ka7Q2wBsTtfMOUj9banFbb4emsz/iQP6MT4xB/VuqQ7vymWRoFAUhQArTXHaD8kKKLYKvpB2DWbE/f1c+SEhzebcTKZQvZOahv59FOxdBpo3XMbpVCZp23LoEP9bo5SFb4U0DSCOm2ED1X5OAMchCRoHkia5/cEEaoO6QVkeSCaG1S6hKkPNIb9qrWqeB/IQcCZooyvOM9akuItdZcg3YUieL0/jQqPsehhZ3bbQaLyX6h5/5G0eerzSv/l7jvq4gRBack78qx6wsvN5YIU53+pBBM5UsFShcqO9yqPcfXKkbEEZhGfMZyQ8/LAWIXcMwVAZ7uFlMfB3Zuqh+h97VCQ9VnvSL9EUURMGvIIIhTvb17NTgbR61vap1wfz/N+iuYujurUXHga75xV4MmF2tvm2X4iUlqvTZWA1FYoIFdNR8oqYy+KAfKeWTyk+e2YIbd22rWu8xcUg2Q8JIo5EyCd8aih0AqO//tWI09hxlTx8M3NyLz+XIL/ZrN8eHhff+6bxq9MhGgVEGKtBG6lzQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2lfHCss1hC10HjBygbsXiG5/rNX9EiYiUU1J6JBWmbbK4dp8cKPOaPSTSLH7PWYvXU6q4TyieoqcBOqpeTsIzm2Jgu9sV0o6nKZ5kqBxFR9+nPGjKWLGFfM+bT3o5VIP0zHQclUbuYUbMU36h5mQMU9S1hb2VFRGsi5G3KwJB9dTVTK1DzY+E3TFbZWkK5iHDL5dEEdm2xSAEL+h7QcOta9BoGAzcRXPfl5XlkZUiTjL93sfBD3ZA+p0z1RjbrcRNXx4XMO9hYIjnSW0yxbJatVy5ivr3fxeMCo2asifVJf0fjOWobVwik7cv91DJ/zKhAaXPOAlMvA3WIEC4IibXhC5neDsVvn2kcgtD4IPAFCADm+zAasTftjhsdm85j5aC9/AOJK6tUqklEj7oXJZH0zwUZxRZa3qXYq0YqzsuSCt8GuZ8VndrbaZ4vysAakU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:43:56.4282
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18d81f0e-608f-420d-c648-08df50ac9a61
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002313.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5994

From: Uri Dar <udar@nvidia.com>

On PCI surprise removal, remove_one() drains the health work before
tearing the device down, so the fatal health work never puts the dead
device in error state. Work already posted to the device, such as the
IPoIB multicast leave MADs sent during IB unregister, then never
completes and the removal hangs in mcast_remove_one().

On remove_one(), after draining the health work, enter error state if
the device is dead. Do it without the "previous error is still being
handled" check of mlx5_enter_error_state(): once the health work is
drained, nobody else will handle an error that poll_health() already
marked. Skip it when the device is not loaded, for example after a
failed reload: the command interface may not be set up, and no driver
is left waiting on the device.

Fixes: 41798df9bfca ("net/mlx5: Drain wq first during PCI device removal")
Signed-off-by: Uri Dar <udar@nvidia.com>
Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/health.c    | 12 ++++++++++++
 drivers/net/ethernet/mellanox/mlx5/core/main.c      |  1 +
 drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h |  1 +
 3 files changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/health.c b/drivers/net/ethernet/mellanox/mlx5/core/health.c
index aeeb136f5ebc..622c9e0f065d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/health.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/health.c
@@ -224,6 +224,18 @@ void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force)
 	mutex_unlock(&dev->intf_state_mutex);
 }
 
+/* Caller must drain the fw_reset and health work before calling this */
+void mlx5_health_enter_error_state_drained(struct mlx5_core_dev *dev)
+{
+	if (!mlx5_health_check_fatal_sensors(dev))
+		return;
+
+	mutex_lock(&dev->intf_state_mutex);
+	if (test_bit(MLX5_INTERFACE_STATE_UP, &dev->intf_state))
+		enter_error_state(dev, false);
+	mutex_unlock(&dev->intf_state_mutex);
+}
+
 void mlx5_error_sw_reset(struct mlx5_core_dev *dev)
 {
 	unsigned long end, delay_ms = mlx5_tout_ms(dev, PCI_TOGGLE);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index 0439fcfb9ce5..567df9d8eb52 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -2014,6 +2014,7 @@ static void remove_one(struct pci_dev *pdev)
 	set_bit(MLX5_BREAK_FW_WAIT, &dev->intf_state);
 	mlx5_drain_fw_reset(dev);
 	mlx5_drain_health_wq(dev);
+	mlx5_health_enter_error_state_drained(dev);
 	mlx5_sriov_disable(pdev, false);
 	mlx5_uninit_one(dev);
 	mlx5_shd_uninit(dev);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
index d84d0424d04e..9edbf190683e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
@@ -231,6 +231,7 @@ int mlx5_cmd_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_force_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_fast_teardown_hca(struct mlx5_core_dev *dev);
 void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force);
+void mlx5_health_enter_error_state_drained(struct mlx5_core_dev *dev);
 void mlx5_error_sw_reset(struct mlx5_core_dev *dev);
 u32 mlx5_health_check_fatal_sensors(struct mlx5_core_dev *dev);
 int mlx5_health_wait_pci_up(struct mlx5_core_dev *dev);
-- 
2.44.0

