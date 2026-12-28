Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461786;
	b=tREqC2JragIPbP5Ds68uCXHS86s16M03to1itYVSpIKvVRDJ5WuLCsZ86WHduRm/ZxYR
	 FgPmIzYBL4K3ijGM9GRBYb86Ta5H0XrSFMp7HaLqgD8YAVuTv4FdMQ95EGqxmGdOsdck3
	 2pgPqcVKKeeHs1ltU8BkmPLUvwrnIaqKszlVGIVteBMZz/K0rufIn7cIBl5zeIyjclgnw
	 KHb2ob/5kwhpJWWCeKb3O0cFiqVQ5IDp2QQQ1vj536N0WcckH71O6GoRzYP/7qUGlMj1x
	 8dVeE5O44ndmj9xuD5EU1KzzF6mfV+ESVwXK2jmKPF95VHi8t1OuFFl+E9jpjLPAE7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461786;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ROyUK+86NAj7mR6Rt7hnDVBF0LhZq1L4y0uijmgH7Pc=;
	b=BAcH5IDECKNV/zTol3WO/83FJYZ0mOY1imfoKEgJfNEUQnjbvFcRG1M8/FM61yv92FqK
	 TwuTenaT3Gs9q4OIcEd4Y8V4n95R0rxprJZbzH3LJd9yy6PhzkvhrlvvucoFndMMeM5pj
	 0iDgdGj7EmOsiWfEOelto78/adTAFRpOVcv21onAFcS9L1/SZ7lztD9Bj7eMgMzXl5XGE
	 uGNirWCy4FZWPs6Pw/pRbglenHfb/qtHWw8FdfHz4t5dkBLM4xauYZrV7EGjGwNW4j+nX
	 Yqj4WKmqMdd+/4JdoccQlseFhaMq+PGgY7ICK9azkIDpZTg4Br8J7ZzSTmEaEYHzRxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JcODflCL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.19
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010019.outbound.protection.outlook.com [52.101.201.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B8C606A687;
	Mon, 28 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B8C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JcODflCL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VCoJ4HeMMNtw4yKF1fxi6wiEmMjDDCLmhaiqv2AZQ7lZcK6UoaT5cnFwP2ylUDuOEwf8Kza4PubGcQuvbb4d2/4QS+ixNDx5sjFdkYGiHSPiFTpafyk90Rc6JQdrFUTCKPu/9CB4wd2GC8PDGAL2JaXjYWQO9pcFpdOjwjIH0KLNPhCyibXBJUW8J3zT3FEcin8fDFUz5A+SucZ470+4F8ckMcDYfj/5SXFruwuferj4dOPMChSKz+NV27bgiWnN9ohbVy2iaXcLeYWjyIdfD7T/rAKybnRTKGoUHiGmkHufFb+iajBp9V6xI3XMeA6PAI7WB7IT9zdDLItFHCSybg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ROyUK+86NAj7mR6Rt7hnDVBF0LhZq1L4y0uijmgH7Pc=;
 b=ohq/11zgQa4V+ymawVm23tnUZvjhZ83di5gn9drB1k11aS0yhb5ADMUwycLMUmjphOBY1li3OC1RaGCZA4P0/It0HQxqZElEC82mtyKenCX/HZcOiYXXJJzCCA9SmAaMeTy96KfZSQKiuSNyBujvbjKNRe5M+sZplOzNa1gSDrjfj9r3aqIA2E1tHuNC38FEl7njt3kpVCYb0BLDZ/nPVd+5tNQrlL6LFzR4WJIosezIQim6wt/jIIz7n62bGoDJvA67k8dgYal3rlO76zjkZTAjxnZOP32KDksU+N5hoL+ipxI/DHZ36jzZ42w2YiZrGLSaxQ9P1RjjtRISeI8lBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ROyUK+86NAj7mR6Rt7hnDVBF0LhZq1L4y0uijmgH7Pc=;
 b=JcODflCLRqwNyy7CysFUHJxbHPjH7xvrl3WVGYyAsCPGA6GPhXPb10PChd2DDnXoKdQSAQ9b1pwClbXutLhBL1mYVdXYGqH/u2Hib3jkLHHrqZsjBi4zNC3w4DLAEgBc9APGxHFt8TRg4iXNxZqp5YL7vo3efYKPRwPbSOciOyG2rZpWZAcJAqoGeeYJRfQ1oNZoGrYYrPIMTlXVy8qG6skJbttMnp6nbF/w72VLiwzPoQD4qxJIM9Lm6QrtVL+7ML6EpjnxyaMyhnkPmyIbvZVPeO6QCAYHZuX5Y1iugdutzm+lf7GthdfzK9vM013pesXHpPAiLfRRfXwvhDdMcg==
Received: from BN9PR03CA0063.namprd03.prod.outlook.com (2603:10b6:408:fc::8)
 by CY5PR12MB6345.namprd12.prod.outlook.com (2603:10b6:930:22::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:43:02 +0000
Received: from BN7PEPF000000AA.namprd05.prod.outlook.com
 (2603:10b6:408:fc:cafe::85) by BN9PR03CA0063.outlook.office365.com
 (2603:10b6:408:fc::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:43:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN7PEPF000000AA.mail.protection.outlook.com (10.167.245.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:43:01 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:48 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:48 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:42:43 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Roi Dayan <roid@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shahar Shitrit <shshitrit@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net 3/4] net/mlx5e: TC, Keep the mod header actions of a sampled flow
Date: Mon, 28 Dec 2026 14:42:16 +0200
Message-ID: <20261228124217.1137271-4-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261228124217.1137271-1-tariqt@nvidia.com>
References: <20261228124217.1137271-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AA:EE_|CY5PR12MB6345:EE_
X-MS-Office365-Filtering-Correlation-Id: 03a99470-3df5-44e0-8b4f-08df64e01bf8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|376014|1800799024|23010399003|36860700016|11063799006|56012099006|18002099003|22082099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vYyoymRDk+dytT1G24MC+zCsuwfu/IkpyjKQhferzACvqalFQzmSNU68UtWBD+An7qwFzVCvzJR4l0ijNdMkTCfTO5ZCeWCT7i8BR6cXgAUBiIatwcyfzsSqj2c7Bd7RTLcv43aFzBIe0WpPTaW2aOmB4GrADlN1z5Tp6sc2sS80P7x9Xmss5h3bDFOebQDNQRk4NNLIaYkLT/JCdoFBUnGhSnB0oY6Rf7i0kYH294oihrm/FTKwSpDCPgXGnIpqMve2sH6qSgwqQSLly0yO6yA781m/DVq+fOx1V+b1xSAhuod7/Gj93eeqLfT/YbTFK9fjspbXtF3qxl2/+vamnSkvGmAClpEShzfpden0p19RmRgyiTvfXVohrKV4WZN20lu2/Un9gaKZZHAhbSge1Lzd9ekiplh9UmJSbCqd2X2nTr3sw5XjyHE/AL4dWHj04119VLXmsgMrK6+VSkQXew6p5e8PWIjQPC3Zh2EZwBZykpuEs3KdQHXWB+7iH9fnTZXZOPyHLM7RbuLh1k+UU0ZCxAxcKScFueUd+kT1XBph8znVOdLyoLk258b25EbpjV5mqlkYa4n2OSgQuywiN6PjVhq2cGJrJjZIsrDnr1lCK2sF+GQPJyvk6fKg8hjbwIV1lIYIr8tu5LjyFH69y4ukQa8hwX8cC+VVH9X+5faFYgWDThno+Kd32n3vp4phvozRI6aViRowkwU81yXI2Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(376014)(1800799024)(23010399003)(36860700016)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SZyusAwqhys2rekzGHLC2I2LF1NRGitRPwjFBP7sbmj/qtw5fyzLLXglJmQLv0kVn74goYIqKN9N7J7UXjxp1V6KP+VkoLZveehUT0peA9wkvnb6BiiibFmDb5uLV2wwsxD+7bsJbSzhk5MKgdVZi6qWbD4TI2BqzO/W7TcUBoln+X+6zQIGHAQwHKIot0LDtNSlBVk9IySSktG4pLtHLz9lPi9namp8kfoIVaZ7+Nh+BIF37eM6bS4QYrBCmoyQifgPrm5bk1B3wmmtD7iJlDoSsgs9qZ8yNQ5ZcclJaBIzpEJPR+OdOTpCi8RsEhwKKyVUDautOUWB7iZ9X76fBbF1/I1BLI4xknTOKueDM1JiB3XjDxkwwwxg4VH1Cj0z/JY/NIvAs49YC+jEtb7vgVsQnayhlBa9hIgilF8II8PXq/E9lJ5rW/zv8Eitr1F1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:43:01.2826
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03a99470-3df5-44e0-8b4f-08df64e01bf8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF000000AA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6345

The sample offload builds the modify header of its restore context from
the mod header actions of the flow and one action of its own, and then
frees the actions of the flow.

A flow can be offloaded more than once. When the neighbour of its encap
destination changes, the flow moves to the slow path and back, and its
restore context is built again, this time without the actions of the
flow. One of them sets the id that the post action table matches on, so
the packets miss there and the flow no longer passes traffic.

Drop only the action that was added here and leave the actions of the
flow as they were. They are freed with the flow.

Fixes: a81283263bb0 ("net/mlx5e: Use multi table support for CT and sample actions")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
---
 .../ethernet/mellanox/mlx5/core/en/tc/sample.c    | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
index 93c62d3f3e5b..baa9548ecd78 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
@@ -233,29 +233,22 @@ static struct mlx5_modify_hdr *
 sample_modify_hdr_get(struct mlx5_core_dev *mdev, u32 obj_id,
 		      struct mlx5e_tc_mod_hdr_acts *mod_acts)
 {
+	int num_actions = mod_acts->num_actions;
 	struct mlx5_modify_hdr *modify_hdr;
 	int err;
 
 	err = mlx5e_tc_match_to_reg_set(mdev, mod_acts, MLX5_FLOW_NAMESPACE_FDB,
 					MAPPED_OBJ_TO_REG, obj_id);
 	if (err)
-		goto err_set_regc0;
+		return ERR_PTR(err);
 
 	modify_hdr = mlx5_modify_header_alloc(mdev, MLX5_FLOW_NAMESPACE_FDB,
 					      mod_acts->num_actions,
 					      mod_acts->actions);
-	if (IS_ERR(modify_hdr)) {
-		err = PTR_ERR(modify_hdr);
-		goto err_modify_hdr;
-	}
+	/* Keep the actions of the flow, it may be offloaded again. */
+	mod_acts->num_actions = num_actions;
 
-	mlx5e_mod_hdr_dealloc(mod_acts);
 	return modify_hdr;
-
-err_modify_hdr:
-	mlx5e_mod_hdr_dealloc(mod_acts);
-err_set_regc0:
-	return ERR_PTR(err);
 }
 
 static struct mlx5e_sample_restore *
-- 
2.44.0

