Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974190;
	b=w8Wi/TEosEPmLCZGek3/nOlUFDwM71JLeh3oAQQG/QZIrvkh2WM/bxbAtSboc7h9uLRA
	 8uUZqEhSxQfj1axboXq/B6kyjZbvHFX4XXORhTpZJmYs8PLhmwtzWWugSHGHFLsSlJMlH
	 spmdWmklMqzdyx20qphLK8q3EtMnrujJWkDE+l9KAaWzUVgSg4hMc6eWKcYX9iT0MsvtS
	 WYqDHvEc7NTN5Tr2gyS8ZT96nyWErVwFbyWxTQ6Df+1+uY1ERs4OZF10SheSxPnnPEgok
	 yl+/0AP5xDFq7G3w8LachJsrjKtRuguIF9rdS50mNk6blu0MiY5RwiGUf9rf5AYInCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974190;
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
	bh=Etufep/7Lpqdau97uyjcb2ZN2RQIeNi5CZN1lj9qgnM=;
	b=ArsFc6nPetbqNqyAFRoKWz3Q1jLop9JhdGIaPR3ArTzv9N70oSlSrLzdI/Obl3zLZjFi
	 oMytWzbtSr+0Tk/ql/dbH0lz6YbPNumcWy0brySdTqMh/QrFZCwUuiI7IJDo3Zd6WV28v
	 /Qn2arrAXBiPHeiD6QlNFzPWFbizX4orNSKA6gFUvPmVta8zzfYor9Dt59KH/aa2oTtov
	 uZLdQ6FzuYXr17W9EuyKqUm+eRtx7aM3qiAciK2eIW+c3UHnjampd5eaBQJzdp0JR9pEi
	 HkZlKKv2OS2n9JrfZDgg1KfAqaerJF3M1tm+mfUz5j6lbmsvKlOc6jXNPLWjqIAs8Bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OMtKRw4V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.30
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012030.outbound.protection.outlook.com [40.93.195.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CEE606A31C;
	Sun, 29 Nov 2026 17:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CEE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OMtKRw4V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N/3XIABP3YTD4PmeIx22QEM9J/BG22Sz+bAOZlUXxgiudF0fPgtrquDi/Upm7qxr+VeZOLA4OA4r0jVxS+AkJrdGkfayNOHXq/VXM/TgbufI6LYRcm3FMVQBZI8tgK9lBZh29EnWJNtYZqyzHeb7D+OSiCIi26g3FYauGtDdEdDuZdwPPXdFYWuPGmDcsvhmSf8rmT15a/w8foGou4U+ob+XRBeN5OALrDlUokTuqhlEv5GGkZXccqZfKslLzQ9HnN3HYJH6VW/a685veD0uCjAAMyRqKLPKzfSiUr/k7Bv+9UdIa+sw43QvclI9Us22X7Kdoc//3Q5ylRpyxB5XKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Etufep/7Lpqdau97uyjcb2ZN2RQIeNi5CZN1lj9qgnM=;
 b=PEibFfV4KOVjT1w9oICtYF4WRFo+f3419/Ngo6cS25v/CLyuwzGvYTVwgEYJHSLRmZL828ceOVtioJZ5QzCzThDB0DF7du145iKEDS2FYDVdSQoVd9aQHGwqE2yTMiS3up0JLUurcOK4ntz/E5m3AoFZgTC6iTkATciJxT/nHFGVp3NFcQSUqfkH5Imhu+Dsrill6FXVIoSdYckjhGsc6/AgDY3lWMGlw0Fh2n7rscQcRsx+HFDHrJJ4RsA9QUgaB+9i7UzC2I0oHVZfkK5HkCEvo5mhviKALGGSp5I30YICpYMDSfrl9pCf9HqY8ypLm7dU9mzkZ32dk5RGXJG7YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Etufep/7Lpqdau97uyjcb2ZN2RQIeNi5CZN1lj9qgnM=;
 b=OMtKRw4Vg3XwMNa/fI6SnCnhtlEhfky6YXHy8ZrD2H2QdtWTKiRZBkd7teVatJebSTPSomWOZBcjSZnJ0yLpLNgwLV7wZkqcU8F39n803zMkg1QewFHncWmUwiGz31xnKdOOZhkORb7av/ye3aV3rYZgL3omwP0fiIJ984R6u2HSVjO4782BVd60ZHYe3dtjLmAT4DVrn1cRAw62skWpyFcA1OCsT0dpeYg2vw6SAH4Oeiqz4NncgbTzMkPljSgXCk/lmrtrciiqtd/8J9fCSGCxu2AMJGlpp2TD92NSQxH52KQhX7PwoTPMbzjE5xTIaVZLudm4kZS0NuL+NK8ZVQ==
Received: from BN9PR03CA0753.namprd03.prod.outlook.com (2603:10b6:408:13a::8)
 by PH7PR12MB5783.namprd12.prod.outlook.com (2603:10b6:510:1d2::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Sun, 29 Nov
 2026 17:43:03 +0000
Received: from LV8PEPF00000068.namprd03.prod.outlook.com
 (2603:10b6:408:13a:cafe::98) by BN9PR03CA0753.outlook.office365.com
 (2603:10b6:408:13a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:43:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000068.mail.protection.outlook.com (10.167.248.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:03 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:52 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:51 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:47 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 09/21] RDMA/mlx5: Set ib_device::adversarial_mode from mlx5_core
Date: Sun, 29 Nov 2026 19:41:34 +0200
Message-ID: <20261129174146.34295-10-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000068:EE_|PH7PR12MB5783:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e25b223-c4fc-44d8-145a-08df4e40380c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|82310400026|23010399003|261009223027099003|10067099003|11063799006|56012099006|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	CnHdoeOuwnTJ7uxFAAmKI8k9fSIWlDaEbBlBMSt2j2gFcd3qWdc4NM2Gv4NKoxUv3Giit0R7s6G5KOPyrahMRTVlimT8M03BLGTVTz8ur1PlE8WdH/ysftJQsEGXL1vAQKcE9eiBXNdiNbntD5qK0m2DFxj6IfcPToOwGw6R6O+bYr8aactYPYDJMS6D1/4sDVW3uvRXQwxcXOUCmTzMtHJoeDlnHsvmFIT8VH9bETpkxnHE8OlkpoS/sAuQsuYKfcGkccQ2wqjmRFI838f4KJM4j0tJok4DeV/DBAiyWZZGobNsChh5kmYL3Lh6V3TQNUFuTbgEqSPIT+tfXo15CkhGk1uusyKd05w4r5qaEE5NvAEUsn7Fi6lCBDmBRp/2cv8h6P8MA0gvd6P06VDX6cFrzb2CmdzBcsOT6MsNxinR3xq/mcNNOcPBL3XzTfiDQZvx/g9Awbn/hzbAsCWEopi9MRQCZkjrGR6oUhngJGBPyORcj9DfXGcQ6Ax1RgcYcpg6UoujH8zuWdd7JPainPyHd1ZGlFVsNd1OojyO29dCe0UWvAHjArx+qnCRjqKBgOBIHi2+8ggMKRfJ0gDlS1SoyF4cMdpTf+K/7wlg85m93Dkjih8XP9n9j9uVb5uDxZKQ6ZAUwvMfVieCXyeVSfK6fATBoc2ftsRVGDQA97DxHtvqmifyZvyXAhvpJLu0GHwWxXTp3HIgVY8mM48aQw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(82310400026)(23010399003)(261009223027099003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Aka+b0alAZZsiX72jxudvamJ1WKAXOwuxt7UGi3xEbuPD0/iQG1Ex4GUTSD5nivy+j1nRTMXyJ260t2SMDmApsgz6eTotfxjG5eqwz0UPflrQdOwg5MNxa7L1+nMon+KOE4R8mZMCzB9uXeVBA6JwCakeQi+lHzj4bJf9ri2D1JTOi8jEKp/90wCI7ZFc3dAI9UVNNz+Bp9I2NHxGjB9qcGTwy8sWwG5x9hsLKqhpkFqAVE3liDlSOww4rnRPbHxa8tfWi4IuV7FWyilrFdRl64Iem92dVTef7mxxLRqOsXWKVRWACiJBafHkmLBcUST4sHtvbkBv8rQy9C1Q26wsu5Ki69gXu4UhitXypIQWCJRWJWMi8SIbG+mWoUYtd0azV/+dtRyQ2EfbRaRNEJewquOq6/42v1ENadV+uYvFXAkXAdiyPDtMOpKYvK9F4e7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:03.3412
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e25b223-c4fc-44d8-145a-08df4e40380c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000068.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5783

Set ib_device::adversarial_mode during capability init from
mlx5_is_adversarial(), so that every mlx5 device in a CC guest runs in
adversarial mode. The core then keeps the kernel ULPs off the device.

The mlx5_ib checks for adversarial mode, added by the next patches, read
this per-device field.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 81f8498a9246..4f05e2b0c49a 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -4887,6 +4887,7 @@ static int mlx5_ib_stage_caps_init(struct mlx5_ib_dev *dev)
 	}
 
 	dev->ib_dev.use_cq_dim = true;
+	dev->ib_dev.adversarial_mode = mlx5_is_adversarial(dev->mdev);
 
 	return 0;
 
-- 
2.18.1

