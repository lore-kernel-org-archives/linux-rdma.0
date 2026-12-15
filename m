Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324073;
	b=zWEsAfE3UIH7H4douR32YmMGgRuJpiUWuhmKbJHaJ/2iTbjE71Dw0W73uNx2mtwAAxo4
	 sbHZzZeQE3B17VlcFFJRPfAPdRuQha52R/HXOMafLF7GCd+0oCtMml9nuxiYkQGc2D9cI
	 TIRnLusD5e3/67YKX8TLMlzMq1sPFCVY5w4BMI5M8nk41b5hg6NOyyY+Cf+uVUwfJ6jLk
	 G7KMAH15JILXkjTJNKGD6mBTWCnZMadQ/MoBhi3nTrBJBiKwY8qJ+c6j4UE3p6NrEr+Dl
	 ggbwiMOnEHUrbkw4KN3PijT0l86hRnsPCcdEyHdEuVGfPLypuB2hwflgBIBUVXtaXfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324073;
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
	bh=8OFc+rY70ERFaJNS4NAx4M8BKc4MNojaaswLSQcZfuk=;
	b=OSp47ih7fbVcYADqgOKeGmSZZH54CHBdn8OeM+D8aKqsdCDUB25uwTuFCtFn672TyPMN
	 I+r/3g7Bk68llTXrj1aKcxxdDHFKCpEPf5kGt8unqM4lz3TerqCbVCJAnLS0FTPfXJ7MR
	 PRmASx2zaHoorNE3CMkSDIbOJyAXoNwXA6Ne1eak/xSK/mQKBZukXwrsh2DqTA1+aN3rd
	 40pR63erhZDn2bvVYMT7gSkwIdMDbgDknvSBQAFf5+NaG6qaM/bFNfBdHHKK0UMUDGEgQ
	 MLzzadTadn6UxBebnXDL/DbpHBsH/eJHaUemW1CuxTdq0FmMNPbyccvJ8MOePzZPcAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="pZdu9C/q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.65
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011065.outbound.protection.outlook.com [52.101.52.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD9A606A32E;
	Tue, 15 Dec 2026 08:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD9A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pZdu9C/q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fMN87O1IOGRqwRA9weKWwNm21rylrvM7e0TtahZJpA3aaX6Dzc3xBcNVev7k8lvf9uJggzzDbP2sT9ZGAVTiA475duXfvaFBX7sgMgB76X94ruwhkuZrHOEC/Ft1NfJ4df+1ovBq4eyUlcAIj0BVmGTbvX/92E1J6bi8sLS3Gwhc3Wf+gGPwtjofZnQASyL8HRb6z44eKPJw2OHP+TjpJBftrIh/rL0/nVxdzv5PoPmhWFsGaFh5CoRMyMYowHnydkWIHq9ZKN7CZOsBzTrcZwqNJK+/zOKy6z3wCnzY72gUnlQa0z6+7z1s+ZlMsNdi+mbZlpGZRmmcHAglZI8ZIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8OFc+rY70ERFaJNS4NAx4M8BKc4MNojaaswLSQcZfuk=;
 b=Kzgll8SmjIh7pfnLERlHyCpmcDSloE8WJ2CGHpADL97NcLK0THFxe+VkqArudaSja484MPlwKcDOsR/wWTb3bVE1sUNvj0bioXGxN/vOz48psulFbE9nxL8LJr+ffvTxux8QYM+7VaORULbto3dV6fu9lw7CCfjqtoO0SGPjWHLpD3NP1NKZDx4avQ5T2+T1CkwmESn66RHx3fVE6BSPiWSmh6BaLMRw0zlY61k17nSf56mSKt9360xHceaZluG6EeUeiZ+Uzl2MnI+dB3UKdygcsppKpESKqcwC0IFt3KG4Sx1DQHGR2Z9drVoeiM0njKraVB214vICTbI06wbsYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8OFc+rY70ERFaJNS4NAx4M8BKc4MNojaaswLSQcZfuk=;
 b=pZdu9C/qBH3mxGFuC5o78yPsAmMaou9m+LmdetNJJU5QFm73KKfoK88gyG4m+sGjX2Kvhuj307RlwWUQBNQLUjQ1dx8VQd1JXfmeEfZRUsd1JiwXxvopm1sU/iHI9O3xUhRxiEbllNC2A3he/Jm+kNH2O5ZkdNxH/TuAOOfoNDIcGUq01PKjHGItI29D6rotvxLAy2OJTGcEIIAhSpHv5gaLK5It335GNys0/47XKrbXOODzwDHhWIOwx97wr4o6LfNKQu/fycElvYsdAloc6ng4Qxa8goTM/o4Rx/hiT5HMru4EEyWxyNXrIzJTTVzllilrIxo5fnI7Iu3CquT6Uw==
Received: from BLAPR03CA0127.namprd03.prod.outlook.com (2603:10b6:208:32e::12)
 by LY0PR12MB991900.namprd12.prod.outlook.com (2603:10b6:404:215::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 08:41:09 +0000
Received: from BL6PEPF0006C3DD.namprd02.prod.outlook.com
 (2603:10b6:208:32e:cafe::ab) by BLAPR03CA0127.outlook.office365.com
 (2603:10b6:208:32e::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Tue,
 15 Dec 2026 08:41:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BL6PEPF0006C3DD.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:41:09 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:40:48 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:40:47 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Tue, 15 Dec 2026 00:40:44 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net-next 3/4] net/mlx5: Export mlx5_fc_local_get()
Date: Tue, 15 Dec 2026 10:40:10 +0200
Message-ID: <20261215084011.817099-4-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261215084011.817099-1-tariqt@nvidia.com>
References: <20261215084011.817099-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DD:EE_|LY0PR12MB991900:EE_
X-MS-Office365-Filtering-Correlation-Id: 47b1ab27-7ed8-481a-1eb0-08df5a872ac8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|1800799024|82310400026|23010399003|22082099003|18002099003|10067099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|261021123027099003|261102130727099003|261026121527099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	XBJ+3QiMg08ZNvl6ramobkgiCMxQsfnv74HrKDZku/sxrGtuk8KVErZCn4KBPrJ07V37jjPUzHJxP4Hbg/ZjvBflXrDMFyXXZVw4aCDIqJCs0ngyV5bVr7KL626EXVUh+64fjw0jy3RrdGZseWqlELVyS2T9n9URde9pB/12QwCVuuG2+vfzm5AC1AcudDbgXKWbfpGpFJh59IvJ9v4fY5+OuPROxCeYmI2PP9/4QOM6N12vEl2BVc93leT+WcZqWDvez0y1zimrK3Gs9IO8IJZyycxkeG78aS66Lr2ROBb5MRvem/NXOgVXF8zXQdGLlAOJ3Wxghj2J3T96aRsPQ0xrM/mIzY2qZjiThsBKN66bHBtHn+JvhV7tkDkwdDs1Dd2fN+medeIzLh7+HQOycx4tOtvBAk17tDUvHY+QIzv7j1PpmBMcfuXGMK08+sFDcyWc2VWO3kVuMNJKJ9dVDtoFyQ2qds8Cv7bKCQAIkj/oPc0bddKsFtVkiZEbVAWCDQ4NR3bszezlw2KnNrjjISsV8zePEOul1wyGnZphKqUAt5b4QP9mW+9H7Ob6r9FUfoOzUOwRfeN4yfydOt3XbcRIFafag6VGTmil+mh2FcqzQUWRICdqabxQ3NCCIfASbE0ZLufncP5Niw1qUPl09fo5/ttP4xiJ9BL4SqF/tt8Wlf1qP2FnTMoMdVf88F1HGEQ8JqkrlMnIaHV2X8tfwA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(261021123027099003)(261102130727099003)(261026121527099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PqjUymGuEw1wh+CHVKVmdVSEw8JqXBZTCJ3+A/0LI98XLjupEYzH9VKw4i5lnQO5uNty3L/c1fbJfQ4DjbqG1XrJiFlxHrE32lCymy0GgFovrBjNuOYwzSa2y3dXnyCof/RcmCt9BkhwzmEGTMqIO6hhlwdQpSlv+506DcovyaMCt//6DyX7GC/2cv9lb1hPRBf+CFVkUiuLEDi0HGDJdiYfyxiyN+XlPbP6Z16NWnXhdmUS6U7XlMBINYB6PwwcXudr35QO5SF+mEqVeuMlx8Z7hbDgLBevGma059eDizXEu2nyNVveYekIzDzQnZiLIUyFi3zVn20B2drAP5AmqT/P1UNLUNyGIjJKykbga5oej+Q27dz31/CHnZncpYPWHZB+GBzmSvl5y5/13uC1FW5DvjXlMW8pxwlioPy1yOmcnNtsQ+ertWwnPMTLM72q
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:41:09.2922
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47b1ab27-7ed8-481a-1eb0-08df5a872ac8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB991900

From: Akiva Goldberger <agoldberger@nvidia.com>

With SD, the DEVX CREATE_FLOW handler of a slave PF creates two rules:
one on the slave that attaches to the counter, and one on the master
that forwards to the slave. If the master rule fails, deleting the
slave rule also frees the counter, and the handler then frees it again.

Export mlx5_fc_local_get() so the error path can give the slave rule a
reference of its own before deleting it.

Signed-off-by: Akiva Goldberger <agoldberger@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c b/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
index fdbdcadef63b..7e62fa83f3bb 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
@@ -605,6 +605,7 @@ void mlx5_fc_local_get(struct mlx5_fc *counter)
 
 	refcount_inc(&counter->fc_local_refcount);
 }
+EXPORT_SYMBOL(mlx5_fc_local_get);
 
 void mlx5_fc_local_put(struct mlx5_fc *counter)
 {
-- 
2.44.0

