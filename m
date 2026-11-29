Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974181;
	b=i9Ou32ZTO8u3taMFw3BWQtO54EHsQXTefi8zTSFIIbL1CYQ48Aq9IfHA9ksldzTTIgNu
	 74dh0TUIXGZD7evoux68sb7oXCt+27lLPxg+1l5ye4EoJbXwCWkU2oOsKCjrNsVKdqGgk
	 B1hFlkDLv0FE6Fw0wONPYupEBhJ5WHLdhANWY/IqMiaWBlHPiP+cb6RJjvQXOJ30YFrnD
	 bFJPSi+/Gxn5M6nSsIwHYwSQ1ESKCCNmG63MKgwEMUpaOSRfHovqvgtZF3h/V2Iltd/CZ
	 lDx7dQ+AsAthh/YVr+ifQObVrzzQ9APn5dPwyi1qELzg5jn1z7Em0cQzTlmhvUreKEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974181;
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
	bh=bJvb1gWbYwnzrAzQU8oGqpp69yIxZAWkGQJGxs7BkCQ=;
	b=LiTo15U3LPaynlBEXsTp3xq82dYiz4RQXygKMghNCtQ/Nshge9F8xPhcySQuflkvhMWs
	 cz6NyeCOO/8Z6mrAMK2y03ArpRFh6FTyCK/eYfWwMgClnNfSgBwgal5Yu9BI66HstJDT0
	 XTjzWlYOtpHEuLYk9w/qQc+uxv498yKlTngQFGchSiIlSprdBmhpkqJzemOcXx8N8pNSJ
	 WsMM9kd1rDB6rbiuJSqsXRAkUAeeqWIR34FyV38yHjU86BC7TfwVe+WrPGV07isDEw5K6
	 /nKjpKnzpRwCmoX6OcJwDUC4bYxaZdGbgyBxf2nQV4NGuXnmSBVZDJ/PxxyKG/CLWhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FLWL1RRt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.29
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011029.outbound.protection.outlook.com [52.101.62.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDF0606A31C;
	Sun, 29 Nov 2026 17:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDF0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FLWL1RRt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LENMcSQ8vzx+h5q3WC0IszghZvr4/DKcFDCk6f797TWg35QT4VnmwX3ku9kADXdCOJo4OmiE4l1jzKL7sYvwPUkC+7NoajMv4T66jidNrcV9odZICuVK2NaKj0bF8LvbRXK4kHLzNdCD+nTtXeMyqW961f8TZobWBeN2L12/v36e/DI8EyYQIuV398G20L+X8ch+4ojOFS7umaLlFGkei7RIhLKtE8z7aWRNHaWZrslWFp73eZv1iv9OQuKeiqx333lNlut/ZsSGHE8ihUYTmUxan4X7+/BYz8IU+l4SMbyRw3FGMQ0chd8AR2CAcb+XFg1FkdxAL8WyVLKJ4JGgfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bJvb1gWbYwnzrAzQU8oGqpp69yIxZAWkGQJGxs7BkCQ=;
 b=BVvXaNQ0yPmb6Vzqpuw3reSG0+OyJI/0/b8PUZUnqjFOUzZf+hG0oSrpMJdXZLA6vBtWCcpgitXOi9uvKJA8i7N8j0ZqOmqDSfwckADX3JPsyU0im0WEYsQfOzkMR39MfbytEhn/zf5ftKEA2YqWFmyaAT5ob1mR4niVA0WnzUUdjCP9T2k/qoJ0Cz2OfJ4ckwlUi66OIP0buBvM3lgkIkHwKJqi+QLMmjenBzMSaQ+qe1Mi2S+CO+YR8LOeb1xzFs12kmYHl/JYq1+M+CuUEZ7WTrGoBKx1HqnQyXExlQrCO+rvZbAIpJ8goM6b1ksy1wefringrcrjfD8/GZvQuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bJvb1gWbYwnzrAzQU8oGqpp69yIxZAWkGQJGxs7BkCQ=;
 b=FLWL1RRtkr5qrfxrsLNP4hnUfWcAcxoUIhylQ1IFe5jVe/EOCA3YyOvCxgX46f9hZPfzUSbysbXR7tFwZeqHIqFfLSxI8GujjdzsTTEmPPheVKbniMOj5FszYxAS38D6/C9C9mwWTi0WV/I89tM0+ALjYteZg4ITjNDI7uYQgwsMEf6DaG+cLNb9ZiHrEcbrvPIxb2Le7hDGTOg4rw5A6tHPE7JeJHwWkFJpKnBsOEv/ZCiQSj6eAoc7q0x2RFVG3z91TJfR66l/ZRJl5aWtEslMHNJEJH9J00pCrD+Vwrgpm+vURnJBwVujxLYIcN3q/MTWRQujk6WdyS00BkEx+A==
Received: from CH0P221CA0031.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11d::13)
 by CH2PR12MB4327.namprd12.prod.outlook.com (2603:10b6:610:7d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:42:27 +0000
Received: from DS8PEPF000000DF.namprd05.prod.outlook.com
 (2603:10b6:610:11d:cafe::5e) by CH0P221CA0031.outlook.office365.com
 (2603:10b6:610:11d::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:42:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DF.mail.protection.outlook.com (10.167.23.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:27 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:15 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:14 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:10 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 02/21] net/mlx5: Derive adversarial mode from CC guest memory encryption
Date: Sun, 29 Nov 2026 19:41:27 +0200
Message-ID: <20261129174146.34295-3-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DF:EE_|CH2PR12MB4327:EE_
X-MS-Office365-Filtering-Correlation-Id: 82f5e9fd-1602-4f8f-5808-08df4e402260
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261102130727099003|261102123227099003|261026121527099003|261021135927099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	+K8RGH1TwVs/JQqKb7uLqROGoQ3aCpeKWSKGtWlWHyfOSEIxft5GdnjlYAO/sbSzQEr04UpLyhXw9JZdHSLAyk2hrQqkp7oVgonbWaseGEoF5GWJaKL8XeP0kIZCXbM/avj9XxKX89XmfsnwxGwTPAY1uhJlMwXgKsPIlfurKTliU4tIp3HXovh8ZUvkjd2C2fScLExaY4ReO+F9/Xz2+sRWTmLF7l9u4F7ynEuaOD6MpxsdDyFaWjPaHoeR+8b4LziQ3HIO/viOUesOK1rclHQ/N72r2eecl+v3bjEEXOoAWgzvSJxLoC9cUkXLhRWvjxxBJtJl9rYKbG2fbe86SZqhHILmvroXtsh+wyi4slF7I+LnIoeeJeJoejdtNUKiq89Jqbh+UjZTY9VtKbts/7VfLokpfYnOwSeeAaufLPFEKNg7B7+ofmBgG9gN9Kn/Y4z/kyU6zH3kWQBfipgo8IDGyp0c7zMO6/M8utMFVrRFTWAgwqrJKWYFSGY+yE+8CF8ZBfiMOJWP7hb6XMhLlyVTt+h1aTp6Z/UWRDa3Pu3Trk6tNys2k3BX/V9phxDtyNtuKX2sJ6dvV8tQqKrA5v+Oz7j2b4L5xaV9MHmAA5RvG4ZNZqD0/EB+SGEbv2pCgZi+2DoBH47yjVzxdbBIp7010LCDWk02kuzjkg5dsL0mZEaQdX2ZLPJa3h7jdkTM4x3PD5/awOhSzLFAxNPQZA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(261026121527099003)(261021135927099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UB3V9UK1Oh/5SQC0+8QjebbMco00NxZxGm5JtQyzeAO1vALE8jbqjS0b2ATykh9/sgZF0HSMc3jdip76PRc0f5dwOIgBdiJBXc1lKXK7ZA1SVL8qP5gFyJxlLiieCMGaEzQolCXNxjE8GLPvUsR1MIyf1ddVdpKpVxc0vajtE5V6PiZ16gkwFQgZ9VMVQxNp0x/+iCQBitAt2emVJ2XJ7/1ZlTyJj5XNtmAIO2f6y4xIwurS52DRn3MJiF1DwFSF37911D0tvoJHC7+Vh5uUb0wpWrme95L7psoIFCrRd0MiAsEK70c+Ua5qlKO4qr9XsPvYOvSQxlc/nYDL6saOyb9/NftD0Ox5oVAXenzirX3ipYpNDAW2cvcy0ivHVGM6id84NgsJP5c3Lvms8XdWK0u11/rHJqZH3DUERlpxZhgiE0VwTrA8UN4hLAWITWfp
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:27.0262
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82f5e9fd-1602-4f8f-5808-08df4e402260
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4327

Add mlx5_is_adversarial() to report whether the driver treats the NIC
as untrusted. In a confidential computing guest, the hypervisor and any
passthrough device are outside the guest's trust boundary, so the mode
is derived from cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT) when the PCI
function is probed. An SF inherits the mode of its parent function.

This turns adversarial mode on automatically in such guests, without
any administrator configuration.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/main.c          | 9 +++++++++
 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c | 1 +
 include/linux/mlx5/driver.h                             | 2 ++
 3 files changed, 12 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index 1a45474ce03d..0fee5db2b1d8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -31,6 +31,7 @@
  */
 
 #include <linux/highmem.h>
+#include <linux/cc_platform.h>
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/errno.h>
@@ -484,6 +485,12 @@ bool mlx5_is_roce_on(struct mlx5_core_dev *dev)
 }
 EXPORT_SYMBOL(mlx5_is_roce_on);
 
+bool mlx5_is_adversarial(struct mlx5_core_dev *dev)
+{
+	return dev->adv_mode;
+}
+EXPORT_SYMBOL_GPL(mlx5_is_adversarial);
+
 static int handle_hca_cap_2(struct mlx5_core_dev *dev, void *set_ctx)
 {
 	bool do_set = false;
@@ -1961,6 +1968,8 @@ static int probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		goto adev_init_err;
 	}
 
+	dev->adv_mode = cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT);
+
 	err = mlx5_mdev_init(dev, prof_sel);
 	if (err)
 		goto mdev_init_err;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
index 4391ef0bab5d..90c6c99d1f07 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
@@ -40,6 +40,7 @@ static int mlx5_sf_dev_probe(struct auxiliary_device *adev, const struct auxilia
 	mdev->coredev_type = MLX5_COREDEV_SF;
 	mdev->priv.parent_mdev = sf_dev->parent_mdev;
 	mdev->priv.adev_idx = adev->id;
+	mdev->adv_mode = sf_dev->parent_mdev->adv_mode;
 	sf_dev->mdev = mdev;
 
 	/* Only local SFs do light probe */
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index a527a0795bee..517c55314b95 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -810,6 +810,7 @@ struct mlx5_core_dev {
 	struct mutex wc_state_lock;
 	struct devlink *shd;
 	struct mlx5_data_direct *data_direct;
+	bool adv_mode;
 };
 
 struct mlx5_db {
@@ -1336,6 +1337,7 @@ enum {
 };
 
 bool mlx5_is_roce_on(struct mlx5_core_dev *dev);
+bool mlx5_is_adversarial(struct mlx5_core_dev *dev);
 
 static inline bool mlx5_get_roce_state(struct mlx5_core_dev *dev)
 {
-- 
2.18.1

