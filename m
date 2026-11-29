Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953285;
	b=DJQ0GyU5wf7soqsDjJV1EaEJqrPI2Y9jEiJ4G/N70r7TSYUeGyDCVMGPxn7EpwKEDuWb
	 n6PGuEA0Rz0B2pm0Lf/sImTCoJvMUPs9ghvZ9cnuYplvK9be8UxmtnvJbkogL2L30aJ3I
	 sXX68cww7wRwOEmmOKQcPKEp6qadJYtoGdVCBXOubKUA4rb2nplUW/WslFsUO4maaBqDe
	 0AmDnZH14SBQMz0Mt3hlaWS0RJS1+3eOuVFU5nBETwKQXT6+XhJZnQ1qMlNIIcxHHQfVv
	 PPKaUtwhpMHWeMoYefbUjmtU/0bulgVbuBH47gPRdL8R+qthhkdsDmhAmogbF30U4Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953285;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-NV-OnPremToCloud:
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
	bh=fja41JQemtA9B+OViW8y7KLJkvJq6q1mu0ahKgDaQ8E=;
	b=b+8zZ94V9jOiCpCHJsgtC26uVuAhFev0WRdu0lhCpKEKaUUJ4EiC09P9fj8R5uf49HCw
	 zmz4/92HSTVSI7fELB4VP64MH36oGB8+91JC/WRhG+0R4QIbRa/Fzwy8XVEOaWUn+207K
	 2Vk0r4kwS042k8+QkjD7V34VdhbMu7PVXj4kz9jFJiTj+qkubra0ZLAauW0Sk6T18MjT9
	 uNx6uPGZfa8u/vV1lxSCtOjWDA8QOLnI2GaH8dN2Q3d8kmi/SWfLC0qGi4dAZgkOZl9IO
	 5Jk1IqY18TXDITLN0DbaO17X7ROpy0uXZnJS1TwdgNV+XB6VSvCvyq0ghpgriQcYBbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uqAYAgFm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.16
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012016.outbound.protection.outlook.com [52.101.53.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F561606A339;
	Sun, 29 Nov 2026 11:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F561606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uqAYAgFm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xwMSeS0dSjQVaW/MkVFsRHIEIiqQQ7H33OoOBbMkkNe6n8fKKCjifdztwgOjTamjneMLTIYMTl5DvpXdZOoI/sW1EfngxzDSPM2EoQO9/BIYoHKiSFzrzP8R0sf3b0UAOGBhUrDkbZhzDBUL7KV6fW3STvBNSMHPL/JL+l1Qu7IhEOSOKYqnJrfGoxSynBH7jt4G4xvR0dkU/TOBfLNKKvcpg9Wu4ellA5dpVvY2Ck4dtYNUuAFr99UyOZ3RsZTuaOwaDIG6mgfefMcUg7mvpwb0U6f8M/YVUAVChI8z8gmHgcc7k5UaXw9pnIL9j+hqbtuJIF0zQ3h9P1sCHXqkJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fja41JQemtA9B+OViW8y7KLJkvJq6q1mu0ahKgDaQ8E=;
 b=kmAlUrB6dqwfSBY7sSkEOpjBTLUqzHEWIokaupl/JggDnphzg/9oO/4iABiLurjNbc9CrIH3HcGUjajooMkzE1fXW9gkhm42aMd9N0Lt6fS+R64Gk2k09tz8lA/8E2XRlyl7FL/tXoEmVuCWzRTZIJOF0LfZDZ4960uW3oWV9m2aR+CC06Qh2L/9H+0Z6/O2pXETJo8+2mhB3njrc8etIpF2X1AKM4vpcO+noF4INQegUvc/bEinFgWIZYtlWiWv84M+ivux4HBkAiphI7MF6KqHfUb1+m+xyJLCCmr34K/ugtkR0PMwfhVKZQOMB/4ebQ4MydPNYSQcK15t4igMPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fja41JQemtA9B+OViW8y7KLJkvJq6q1mu0ahKgDaQ8E=;
 b=uqAYAgFmiHB/8ObJY6sCw6tSYf9n0zxoDwp6RVuX2MBSGxqjerL7dGNJJd6tHPjsdAD0iU6is2093pl28J3drDUJcuwmTUg2+hjh8JuJNGdJt1RzUM4LRwPwouKMX+nMx6A1r+i340IXCQyB4U0oH0jMu3Bhs/H36xXwlzxpFSTkli1BurMu5C9gU+nGHeBurY90b0L0INGyDQAhHNVhBdyTxoORt4e9loKVKipoNchzShhq6G6TEE7drjEAF8JyszWomfz2Pvnh7AI1GwgpESEvg72IJpP4qpDdwZVEyIwYYWXZl6bF8lAZh12mEM876C8FGhOqV98gJEtMxMuLCQ==
Received: from BN0PR07CA0021.namprd07.prod.outlook.com (2603:10b6:408:141::16)
 by IA1PR12MB7615.namprd12.prod.outlook.com (2603:10b6:208:428::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 11:54:36 +0000
Received: from BL6PEPF0006C3DF.namprd02.prod.outlook.com
 (2603:10b6:408:141:cafe::4) by BN0PR07CA0021.outlook.office365.com
 (2603:10b6:408:141::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 11:54:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BL6PEPF0006C3DF.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 11:54:36 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 03:54:29 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 03:54:28 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 03:54:27 -0800
From: Edward Srouji <edwards@nvidia.com>
Date: Sun, 29 Nov 2026 13:54:13 +0200
Subject: [PATCH rdma-rc] RDMA/mlx5: Don't WARN on a user iova that can't be
 mapped
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAGQSDGsC/x2MywqEMAwAf0VyNmC7PtBfEQ+xza4BrZKCyor/b
 vE4MDMXRFbhCF12gfIuUdaQwOQZuInCj1F8YrCFrY2xLS7zWWFY8SANuFESovwZfUNMTfUpnR8
 hxZvyV8533IP6hVAdDPf9AAwHr51xAAAA
X-Change-ID: 20261129-mlx5-no-warn-page-size-d7aea7534cdb
To: Leon Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
CC: <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Yishai Hadas
	<yishaih@nvidia.com>, Edward Srouji <edwards@nvidia.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795953266; l=2004;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=U/dbuW2exSfs4RizUHWYPkL5ISVYqNhk5AuiOMZDWdw=;
 b=e9NZbZ/6XtrgiKR2+G3rVshTqQ/Q9ZtiY+8Pyql93UVS/XKQ61xuD7dZwwelWJyGxAG7Rf/NV
 1As7mCKxLDvArp+hcAXA2c61Esa4ZiR8Qb22AvhKFmZa3u+Cx5HtQoR
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DF:EE_|IA1PR12MB7615:EE_
X-MS-Office365-Filtering-Correlation-Id: 45dfad5e-6988-4152-fd94-08df4e0f8a8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261022105027099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	eErhdPaagJgWdH7wS0VjxJiIPC44Svkf9sKSw0T9BINgzJl16knBIByM4es2JIoS+BRvqG+mTCsA9OeRR1Zd2rMAZOsFiCtP3RM7Ecn36J3mNX6bV29+xydJzq00s9/iZcmHF/4VkInPIRSUNlIP1IS4UG3QHFtxsmu1yD0/nUCYcVZhTIhl3dR7n4Opo+tyXZB3Ye99p0Kq8AFY7BQ5IqkK7ob+uKRt9kDUjr5qfshNzETay6UUl6xy9HKtHNQ26oN8LPXb3y0HpxcnTyoJ8R66JqSP1rh3Q+hVkGXK7+cd6jljwiDBo1AirQQqpYxmF8gnG/Sl0XhNDb+v+W2ZhXy7hLRUVIMAaypdrG1j/3cp8kE/zPW3Bw+aovRdDuhPd9fjjZXUHl0h02wWws9hqFaGMYilkvqzmpBoXDcP07ZLQeWg+WDgHxcOJ5xA8EecHdcZ3jjTmLBTIj2o4Lw620Y3cf4ONfsqbDhRamJ7pS+Uu+4ejE39duszcUQW6NDWNq+gjBnDMmZzJuTRsFsF3B+YXxC6BzVZVd1msTZpFTzPyimn3XYuzBsZ7YmUzQLp8QyFda2SCcsJC/wRRlrbEXrS0isja0CLlrbJd85LV1PgJkZOpCzW/t9mb5n1pSwCanHe9t9WQTKgnW21tkC1QUzhgeqCSWQ/rLdHpD963pcyyDaeFe3gMlDUNJORRVr3ZQAbIQSrvqYCf9gKzM5JLQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	11DbVRpVRCxlTVdJBy5LnzFE18CrJKvh1nSszDdqTor/E4WFTwFYrmmUhHASVWFVGvprR3ovV0sez+vYjT8lv5dPyNOszzb7gT8/4R7xQGIgvUvZ20qqmwcwJMbPSMv+Pv5aUjQl5LHLRVhVg2WCvDeq5lAeSe1RJE1/uveNjF0AC+eXsibc2ltYbAXWOjfLZGAlSkzg2Gd4dz2bTsGgJzCVMUkRQunXUtNaqJl2GZnHHXEU+s1ILysgCXxW4vhNO8+DHCJ/LVv86NdyeGv2E7oHp/+mo1n1oFbyasBunZrIGfklj8BA7QTPZnCG7xN5zDTiagllqxM7RafD9f3XRaoNkjrEtrB5dUQ4cIpvcsWV/vFWhwA+GgGQKALhNcdwPFjGBB0QAQGmiMYP7WyUD1CkL+qJaqsaXnN22whYNl45ydNNPI5bwmAOOhNgCC1J
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 11:54:36.4284
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 45dfad5e-6988-4152-fd94-08df4e0f8a8f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7615

From: Yishai Hadas <yishaih@nvidia.com>

alloc_cacheable_mr() and can_use_umr_rereg_pas() warn when no page size
fits the MR. The WARNs rely on ib_umem_find_best_pgsz() never returning
0 for drivers that support PAGE_SIZE, as its kdoc promises.

commit 09ea6837a043 ("RDMA/umem: Be careful about boundary
conditions in ib_umem_find_best_pgsz()") broke that promise, the
function now returns 0 when iova + length overflows. The iova is
provided by the user on MR registration and rereg, so any user can
trigger the WARN and panic a system running with panic_on_warn.

Drop the WARN in both places, and handle it as any other bad input.

Fixes: 09ea6837a043 ("RDMA/umem: Be careful about boundary conditions in ib_umem_find_best_pgsz()")
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
 drivers/infiniband/hw/mlx5/mr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5/mr.c
index 176f87ba062cd1f2dc8ca20f2a4018cb8df361b6..e3fc6cd06c2d03b01f0e6a60a71ee1cd5f76ea18 100644
--- a/drivers/infiniband/hw/mlx5/mr.c
+++ b/drivers/infiniband/hw/mlx5/mr.c
@@ -452,7 +452,7 @@ static struct mlx5_ib_mr *alloc_cacheable_mr(struct ib_pd *pd,
 	else
 		page_size = mlx5_umem_mkc_find_best_pgsz(dev, umem, iova,
 							 access_mode);
-	if (WARN_ON(!page_size))
+	if (!page_size)
 		return ERR_PTR(-EINVAL);
 
 	mr = _mlx5_frmr_pool_alloc(dev, umem, access_flags, access_mode,
@@ -1111,7 +1111,7 @@ static bool can_use_umr_rereg_pas(struct mlx5_ib_mr *mr,
 
 	*page_size =
 		mlx5_umem_mkc_find_best_pgsz(dev, new_umem, iova, access_mode);
-	if (WARN_ON(!*page_size))
+	if (!*page_size)
 		return false;
 	return (mr->ibmr.frmr.key.num_dma_blocks) >=
 	       ib_umem_num_dma_blocks(new_umem, *page_size);

---
base-commit: e7732ec135b501e87ab060d992b3b5f2ec4396c9
change-id: 20261129-mlx5-no-warn-page-size-d7aea7534cdb

Best regards,
-- 
Edward Srouji <edwards@nvidia.com>

