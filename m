Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835056;
	b=aT/C8+Hoc8gOlStBxz6s+xmKLcI4D6ow8rLLDfm7W7QLxEkwBeQ1/Drxwfj+5eoEwldL
	 tVdYhMOC+2GoofHZj4rNLDVfAIk5Agcz6MsPkEBpcA3brH0WzpgIrkNcQyPOouqwf8WM6
	 QKrlfaVeX8d0eQvRBWyJldI9sQROuVGoObY8kDzsGekDy/mWnVtoELx2j7DPLp1TuFeLa
	 OUczEmKAF/y4DKyNmkEKUb3nhnKnMmLufV8c63t7NRiG9Ynzd8a5RtFjt5A+cwNkxMmF9
	 Wf30eDJeqaIgcWyKiFYSwsCR4YkWLT2uBx94WCZy1FdLdV0aqYz7TyT8Vnn7WjXWZBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835056;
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
	bh=5nywhT917Pp9kAE+dSDIbSHedPeUJN6OxBQZaPbRcPQ=;
	b=pQNngzTdSUjj/R5eG7ROwy2L+tcre76GUa/YVzTQJ83Pdy/08IH75rsXIlGUZQ4rHVQ8
	 47W7gG3u+HPn6/XSR1ccBSVvJi/hPGc+NcsnUVMi8PGLFT+2EMkVb8bKnwN8nSNNr+MDY
	 XByGQK56BvL41CiV/j3MwQtrhJ5TaoFVvPzKndY4yhAn6BjtLmYpCaZ5M6vrgiKyCBRmy
	 YbHBaM0EBjOuQVZCQYGgC2tfAn87Q89pf6uGKIkU99MgdIafXobHqdWuhExQZV5uFGMTO
	 n1/Awy7YdhqlUJX99r8BTuUuh08fIruGHp5Tzl+Xda7yu7qBUPGDCMJcGSOljA3ChHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hB0X19Ki;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.48
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013048.outbound.protection.outlook.com [40.93.196.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9177606A31A;
	Mon, 21 Dec 2026 06:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9177606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hB0X19Ki
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=acdHzZlg+HWWtMcsu1AMkvMz5HrY0d+Dm46ZUdnCQPTtNcsaSUB4CJjjImUl1+aoA7SKszUtbdTaa3un9mpoM5eeme/4RTSegb8sC0JZB/keSF48O4HvUScUE1t1ssvV3uOHky4SOTcjBqwzl73gZyyqiTemFnI2JqHnVW5j4RV99ozd+zoyVvKJaMgS1lWtmk3LWbtf0vyGzlzlTt153T8bQp7moIla5g14wFhE7srv7TAxpPqZH7p4xnOSwIN6poMcvGELMhSN/BozQLhnv5BESe8iVrb4C2xKwzezt/Byi2un17zOE0sC9UJmGD4ARA0O6tCRGuf6eRlKAOjtAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5nywhT917Pp9kAE+dSDIbSHedPeUJN6OxBQZaPbRcPQ=;
 b=UuTEyAY6UlTl0ahWptgB9SI2Ik2SeJ5vEz1+caXzf3WppnhycTxyk2yosweMVMeRSmRyAZrvb6SylQRPgOY3sJfkJQOr2wZVbVE5F5Gbcc9zLG18QcGu4L9eKQf/cT4goMMiDz+s7Muf8iu8l3OLQyrbYtLkKESjekbJJvcGKFn7LVwvD+A/NEb7ot1mtL1gTHjR35Vk/Ds2FCEZcdTWvYcwg0D67jVK6w2tFCl5myrfdI8wQkPoXwL4xZOx5shS5aMG4IoMtyACNhvvyhh2uRQ2Wuw7VZFJwYFY22s/KJupwRe0ZdMpf5nMWbCkd4bVFyYF4FPm/4MLHoETxDipIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5nywhT917Pp9kAE+dSDIbSHedPeUJN6OxBQZaPbRcPQ=;
 b=hB0X19KiEBjJNDF2zTSscxfnn4sU2A37mueJ8eSssVbIEPgbfOueCdyFKfSPQLF9Po8aQ91v1vuU1XwT7MVLA4yIIDObSM+uUTWCz4kmhNkNQBlKIsKaE28l5Ypb5OI/9S4MjlTUqYE/zVqm/R8DOpgNsNXzmg93Gguwz8NOx362PPJTfc5NhQe08F01voiQzqVpJ9QC79eFEMK++uAXo1KlZccp3qi3GejDNG7bhb/odlIW7lqS5jtfZt+sGDWwSppFlL9aYnUckNUVoKVNsmgvHkBCvePNX7zExxKa+8QBKp12XQeHDo6TStGQKPHa4pempvbfuZ+9IqRKUj659Q==
Received: from CH0PR03CA0316.namprd03.prod.outlook.com (2603:10b6:610:118::23)
 by BY5PR12MB4291.namprd12.prod.outlook.com (2603:10b6:a03:20c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 21 Dec
 2026 06:37:31 +0000
Received: from CH2PEPF000166C3.namprd04.prod.outlook.com
 (2603:10b6:610:118:cafe::22) by CH0PR03CA0316.outlook.office365.com
 (2603:10b6:610:118::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:37:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF000166C3.mail.protection.outlook.com (10.167.244.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:37:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 22:37:14 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 22:37:05 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Sun, 20
 Dec 2026 22:37:01 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: David Ahern <dsahern@kernel.org>, Gal Pressman <gal@nvidia.com>, "Jiri
 Pirko" <jiri@resnulli.us>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, "Nikolay
 Aleksandrov" <razor@blackwall.org>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>, "Tariq
 Toukan" <tariqt@nvidia.com>, Vlad Dumitrescu <vdumitrescu@nvidia.com>
Subject: [PATCH net] net/mlx5: Fix uninitialized MNVDA buffers in total_vfs set and validate
Date: Mon, 21 Dec 2026 08:36:55 +0200
Message-ID: <20261221063655.2990359-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C3:EE_|BY5PR12MB4291:EE_
X-MS-Office365-Filtering-Correlation-Id: 24f75d93-92cd-44ad-0e92-08df5f2ce2ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|7416014|376014|36860700016|56012099006|11063799006|6133799003|3023799007|18002099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	C3eTZZO4La9+QIGlGh4EdnijTWVWILJKcNDB3sfmAsli5pNBUuHEfpvRvIsj8Y7FNc/NCzLV4dtwq6BbCfLRD/hfDvkW70b55ahHGJEcYpWO8qo2wgkPbBXBaHvY8RU2xwUP9CO1DM3/gQcvUiIY3lrgEPBNf2mm0QNSgCLRUbvAqE8508bpqVbzRVquGcMYqUR29wD6e6HOxgQtNZhyGJ2ZiO4KfKqCtPP6PGWaK13uhxBYFEV0hkQwDeRl4dLGmAuPgNvhmh5G+BF7q6BErUw4GceWJH0IXTySfYJvw+EC+B+eqLXupRCqOF2y+9ZbLBTgZWjO3c1NbjDNaj8tRFyws0VYMLj4AoTnjLYsPuYDH1vfco/3pC4JXo1jEcr+Kx3nlE1Y0CDLoXH012cq95jgNCaXlaVPh/LH4G8Zr0j/dpX9wHhuVSfUP4S1invvyqvqOcmn/OswZD34vdPbwEvenOlCx5pU3e3T6ijnWzHzgwg2sjn8ys0tXsdlcfNNqq9gMUOryy7EpqZBhiVo52bO5cHJkfmLaF+WmefnWANxNpnz7dW2Gqc7PTUEi55oIm67348moO4QBzN5zPz2btjNSmYAXJ43lg+SctJn7AEJqakPEw+p/tBparMq4zFCw1Q9RAehC7rYjsyou9RJ/ICg6h5iIT5R7218UmwYs6oQ8YLRzQvjX4F74AHQ3t4uEytIRVKfDelEqk0UL+Tc4Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(7416014)(376014)(36860700016)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1fYV+drTbz6v396ruybv9iHkSXt5yKmrIe/sFFBtMpMoILjjQvUE8CUuFlx/mNwAZpTB40dDGo/UbT4B1h1BU8ZH+eCNcgUHrbNUii82KfV3h+4+yg2N+fc4eawTpT0BkUJ5miUYhYQvTN4BzHjiPMI7Fbv8Z7uNfz00u7DKrGy19/iqvs6GJslukFvlvh5u4MZe/ayYoNxmM0CpBsZuKrUwfjPh0xJtCpWZpcEsd4r1bmJKFJ8oCpR07Mey80B15+BT8LD4Zch2imPvz3gyvOfFlX7zT4RWU91PSbn6uIcXBY1t7VUExZ8Go+nfsqmF1RvNs2i2zq4aBQN7W1bhwogRTAgdx5IeSAT/qx62rJAONAEjyClHKxLXM2/a534vT2GgFJl8PLFCqRpIy7P8f/n5q3BhI4gRGixcn6PIpQsUlZssDKWN0f7Fbwfwf8o5
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:37:29.8681
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 24f75d93-92cd-44ad-0e92-08df5f2ce2ec
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4291

mlx5_devlink_total_vfs_set() and mlx5_devlink_total_vfs_validate() query
the global PCI capabilities into an uninitialized on-stack buffer. The
read helper sets only the type class, parameter index and length of the
configuration item header, and the buffer is passed to the MNVDA access
register as both the input and the output. The other header fields,
e.g. access_mode, are sent to the FW with whatever was on the stack.

Zero-initialize both buffers, as all the other MNVDA buffers in the file
are.

On ConnectX-7 the requests were seen to carry stale stack data, which
can make the FW reject them, and this patch was verified to fix it.

Fixes: a4c49611cf4f ("net/mlx5: Implement devlink total_vfs parameter")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Vlad Dumitrescu <vdumitrescu@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/lib/nv_param.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/nv_param.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/nv_param.c
index 72cc8da5f119..e801e056a30a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/nv_param.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/nv_param.c
@@ -687,7 +687,7 @@ static int mlx5_devlink_total_vfs_set(struct devlink *devlink, u32 id,
 				      struct netlink_ext_ack *extack)
 {
 	struct mlx5_core_dev *dev = devlink_priv(devlink);
-	u32 mnvda[MLX5_ST_SZ_DW(mnvda_reg)];
+	u32 mnvda[MLX5_ST_SZ_DW(mnvda_reg)] = {};
 	void *data;
 	int err;
 
@@ -737,7 +737,7 @@ static int mlx5_devlink_total_vfs_validate(struct devlink *devlink, u32 id,
 					   struct netlink_ext_ack *extack)
 {
 	struct mlx5_core_dev *dev = devlink_priv(devlink);
-	u32 cap[MLX5_ST_SZ_DW(mnvda_reg)];
+	u32 cap[MLX5_ST_SZ_DW(mnvda_reg)] = {};
 	void *data;
 	u16 max;
 	int err;

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

