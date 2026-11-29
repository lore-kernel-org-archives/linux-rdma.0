Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974226;
	b=uwCkJrVzSyS9s6FKq1AurjDHQLQnjw/5WxSXTnRYds1R3mZGeeBCxr6tPTG0ihf5ISrD
	 MloqAVG0Oo71fJyQ9qS9yj39VY+sIQVDgzoLKPLA6VNLAPlwui0MAn/0IJqePzLhJbYu/
	 XjflHZ6wa5srjTB28OyfsF19PcpOZuKW+WCJQ1bq/AMaH00UwVZxHb5wMd+vaWF0iZrII
	 BCmPMkK+8NyVLSBWnkJ5rFnfzIvgkkgyzwdLiWGMuqTEdmIacs6gfeSCoSjpJPFmrHCj2
	 aGE6LuGQt7WSH6XrtYfehBDzzjkY32zD4H/KvcnG+nlEg8ebNghv+HiNIqpk0OMlfDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974226;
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
	bh=255t6yCKatco0Q2taBfZfMZCricIoD+uNPdoW7tqdTA=;
	b=Gw+MkDAo4z2MN611BudjiGBLYEkmuThOn5Kiw5BjCp0g3Go/JOziNxSn+c5qVLBUEM/C
	 oOGvv53ikuFdZIn6dxesGGta7TyzXxON6PFRkmiMrpyFxiwuQDV20zVsR27jbx3tfNsLS
	 SiQ3mmcbnfezbmkVI6cAJ7dnm25PaXmFEU0jv1vq4O2n/XJtNOvKUyc06QC+Co/0aSrgc
	 eqjF2ifGL4ljQZAHWf0D4shKLwHIuvM/uKORfd7fAdf9curdoF+8F5q9HG7yOjjOuN9e8
	 nyKml4ga7BZBhYhnrumK3EfeOegIKTVuxzu3EszN1u8wbdIiRhke+wj0c0+Hrs5sQuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Eh9+/LVp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.33
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012033.outbound.protection.outlook.com [52.101.53.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA112606A31C;
	Sun, 29 Nov 2026 17:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA112606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Eh9+/LVp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VQ2G3Wqy4KHfqoLRtANnQ8aIOT9xQMlsS+zyjL7WjB+bhtHfmKYlmpAzpQq9SYDo6q/9GfVhGs3njiSXNa4vyp92htIUkp1iNcIvgwfg9/dJjtY5O4UixZrhrpXD1xFEXYvBY5cfpvS6zOQycRDoSWHAJTvJarap6fhXy2656ld3Sk1ekkJQ5Wlx4m7Qf2TObZB+M57s8LLmj7cRXv/z0Cbdx9CIG4oyeJuFuwI7Vu2KEfyYKhfJG+rhC/7ytbnocHs8Q4S/BRaN/hQWiLbjEyGJCaiNRbJXGLdhXFr2XOGzvlpgoaWcJMPKkmKZhHMPyhs2NsT6mtRB9ys7UTPpwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=255t6yCKatco0Q2taBfZfMZCricIoD+uNPdoW7tqdTA=;
 b=RqhWPUxZ48oJxg6mTJGNmBTNtDxGNTcn4bGN9xX7683Za6wu+KOSgps7W5XyAAlXBMATQJP58hrEssTHPI50lRYEunfMqZo64DKZWks891gJrS2eCIvp1ibXgkXwU/f9/KQJXAYTkGoI7Oan/ZEOPkDP0KxwTwyD9OfREAeyG9srkMZ6NLGLLOQhK7Qn9VhrGESpi71MiuPCc1kDmcAdwXZTxwTKpDrr2IULg4wV+HHfuNfM222EOb98Yujx9Fg2cXgcx2GvBGugKRG5/vv/VJi0XU/7qxPBrdFD0nWPakz6giXwbA0Sj8Xmd06Mvg93ef7IjAGcyRgvR4O0hI+Uig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=255t6yCKatco0Q2taBfZfMZCricIoD+uNPdoW7tqdTA=;
 b=Eh9+/LVpo1WFWe5ppNg9D+IzruY0TpBszpyd5tqt6n86Et6oBAG56pr9C7Zy00gB4lfPU5XQ+mOXq+TPF3+mLZa13otVHYykCUpdLpRfOO8daLRoXbDq3zzYpoi+iMifGbME4liZT3CjEA3MSnL0VdfybmqKmCYCS7jUCuD5G7HOynCDpc2vyl+RfjhlTmJ6AoApBDeI9nQ1ZFk9Ky5A4501L/tmK03OYGam8cKyXrEDVNVAKKoo85rgbXpsoPMy9VDrvQGE52hBDE87n3ZAuE8g9TRwqDzVbQWExXncOZ39cPR/Qo+ydVqONPNCXzi8ds4HgZ3EZl5+8xnmhh9D5A==
Received: from CY5PR13CA0008.namprd13.prod.outlook.com (2603:10b6:930::26) by
 CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.7; Sun, 29 Nov 2026 17:43:41 +0000
Received: from DS8PEPF000000DE.namprd05.prod.outlook.com
 (2603:10b6:930:0:cafe::87) by CY5PR13CA0008.outlook.office365.com
 (2603:10b6:930::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Sun, 29
 Nov 2026 17:43:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DE.mail.protection.outlook.com (10.167.23.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:41 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:28 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:28 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:43:23 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 16/21] RDMA/mlx5: Validate EQE port and GSI port before indexing devr.ports[]
Date: Sun, 29 Nov 2026 19:41:41 +0200
Message-ID: <20261129174146.34295-17-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DE:EE_|CY5PR12MB6549:EE_
X-MS-Office365-Filtering-Correlation-Id: cee674b2-877c-47c5-176b-08df4e404eb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|82310400026|1800799024|261021135927099003|10067099003|261022105027099003|11063799006|56012099006|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	dpfMcPLWB4jnwPE+pmJQT7F/WT4uBDCDBpQGHxTF5fzOvmkseacpYIH1/4ARWlg6fBwDhy99X7xiLVRkBs2cTSrixDvSvouYUHJGbq7oKq8kOe2SlaHeU8pdfCVAn02nTTJWSgCcuUtdzK5wOdW4M9tr1T7bP7wY6MfizTuVmzhwBj3hqDNBMk0W2qegLGZlciJVFc2XmoT30WRJqnMnqaUTx6CC3CBS7K5S8vQ4//mAYgrRxAqNEWM1aG93qsIoZ5cafnMXAFl6ADo9uvvNJyDZDMfY8Re+hVu36Oj1x0oIVfaQvf/XkqA2IhitryZDQBvbIORUNpxzTmrSyPMlAndHlAcHdYBG5Pxm4WYuo9a61SPktB/ofaufEaIPEIFCZFyUIZjn/9oELAJASwDE+X/x4CDNHnsjBYieB6w1/DA9/aAO6k43QnKRYU1AxrD6ualTJSLn/TnZ9xEXwGXSYcbduj/FSPqhcyVbz2VPa89BwxCeWqa4X9QA66V5WF0YCXRnkAs+01ct7B1y3GIg3XEUjsOv6WKY4OxdWWGv5fGrbjr03KvYW8vj4QpxtaJpbb6cww5zg8cYmHyKdUffN9VBIqVPSsA+j8rjTqZTQXV+J3JvGHjdIc3Kv9/wc/M5KrTtC8HoqJUrP2CjjO7GuoMZ8OMpZjThDAwIJNdCgVNRR63ynphP8ImIvdOxQS1ja0jBl1uePHy3gBp1YE6Jwg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(82310400026)(1800799024)(261021135927099003)(10067099003)(261022105027099003)(11063799006)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o0yjrQmcFbnjbVdm3jgfFNBd8q/QsGaiPpC8U4ibuLuXO8rZ7eg/oUg0e5uXptG9yaat7eCF1uI+U5dfHQlMBvtJWM740cpfOJ3Y0+r+1OtGWSbXiul2kG6Jzoo9GLplEMjYy8mMAC3E9qCsxQBF7pHyuAwZG8viGEsoHS2dTt5tks4KKF1pxud9xoiQkLuU0b4oL/WKfG61BViuxiiABN5JLiSqC+qzbbvSnxd612oXisarfSORO4WH8Z/fY7Je5ZjHrE8RZivq99OMinI1i2khzf0BChEnatFz0E1C+QrvbeSZecRSmugaQfb8hskw/ptdtshSmQpcPmxAbKCaRRMZfcM6Vy+NrffMauYOHCPDtNXkPx8TaiKlHPuAW4c03sRH6wwOBdwlR4oYEzwlNk3QEvlGqA40/POm6xaik5eH8MDCi6URfZZBzKXBdAcr
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:41.3884
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cee674b2-877c-47c5-176b-08df4e404eb5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6549

devr.ports[] has 2 entries, but it is indexed by port numbers taken
from the NIC, which adversarial mode does not trust.

handle_port_change() and mlx5_ib_create_gsi() check the port against
phys_port_cnt, but that comes from the num_ports and num_vhca_ports FW
caps, which may report more than 2 ports, so a port above 2 overflows
the array.

Validate the port and bound it by ARRAY_SIZE() in both paths.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/gsi.c  | 4 ++++
 drivers/infiniband/hw/mlx5/main.c | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx5/gsi.c b/drivers/infiniband/hw/mlx5/gsi.c
index a665f41a005c..18a0853da92b 100644
--- a/drivers/infiniband/hw/mlx5/gsi.c
+++ b/drivers/infiniband/hw/mlx5/gsi.c
@@ -96,6 +96,10 @@ int mlx5_ib_create_gsi(struct ib_pd *pd, struct mlx5_ib_qp *mqp,
 	int num_qps = 0;
 	int ret;
 
+	if (!rdma_is_port_valid(&dev->ib_dev, port_num) ||
+	    port_num > ARRAY_SIZE(dev->devr.ports))
+		return -EINVAL;
+
 	if (mlx5_ib_deth_sqpn_cap(mdev)) {
 		if (MLX5_CAP_GEN(mdev, port_type) == MLX5_CAP_PORT_TYPE_IB)
 			num_qps = pd->device->attrs.max_pkeys;
diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 4f05e2b0c49a..406fc3b7ba69 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -3078,7 +3078,8 @@ static void handle_general_event(struct mlx5_ib_dev *ibdev, struct mlx5_eqe *eqe
 static int handle_port_change(struct mlx5_ib_dev *ibdev, u32 port, u8 sub_type,
 			      struct ib_event *ibev)
 {
-	if (!rdma_is_port_valid(&ibdev->ib_dev, port)) {
+	if (!rdma_is_port_valid(&ibdev->ib_dev, port) ||
+	    port > ARRAY_SIZE(ibdev->devr.ports)) {
 		mlx5_ib_warn(ibdev, "warning: event on port %d\n", port);
 		return -EINVAL;
 	}
-- 
2.18.1

