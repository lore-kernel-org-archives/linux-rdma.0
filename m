Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461787;
	b=rHCJy4plhcJe3OBPSYFXLivnBQyIWCtipdnRlyGRJcAilkqDx5UKIEQ7BQVEDFvkZbC3
	 o3hPcFN+Qt1aBcee22a3NImoDLaWOB/BG6unR5AJhp4wOrjp9IebitN0rFTk7fwQYz+ab
	 uTtEavtTOWiCZVk3C96GOstrBlSa/klbHHvcfCRmduqwFjwsxqlQZGAukE524R38U8IRM
	 8UrIckts7oJY7CTL9a5wJb++beP32Gq9FSEZg1fVhiU8UjQM2npsqFTMZ2O3yyqnQTY4G
	 XKgVZD82WG4184j95hIDySF/4Zd+EQj3j7CtbcKyMQVyx+ejRyZFtWmruvN5dkddwqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461787;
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
	bh=OstwbqOORg+P+fXs1aLMmJnic9SqacAVEfKcX9xgJxk=;
	b=Ye2L/X+LXkhK9ew0PPxcJweIqPd17WtOJvf22LA5daGoEWztnGkEJ3loDscUmfiEcB+d
	 JbspmxYEDOlJ2O5lJFywEf3/S5EkFBrVtKKqlJUzvUxpTlWo2UXh2I+/Z6jyjHfC/N9x/
	 0WMOpXkTDilbeUJCMyd4W/857IqW8IISDQ22tYdV6w9zAPrOMtTkz+6mDjJdhYNwTlGVr
	 dwdPUOPFZSB/bEE/UVWGdO818PFqTpVc3i9N2X3XDH5xUWacosihuahOv/1FtDW9+nqFM
	 gKYpKfjCLzmsbnAy5yArSW7Wgh3XlBUt7kR3pwP4zsc0tYgMTTUDmli1jPuzqvw1Giw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RuPXP+l6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010012.outbound.protection.outlook.com [52.101.61.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6246606A697;
	Mon, 28 Dec 2026 12:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6246606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RuPXP+l6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xqDP0/Mq8qmXbc55ZsiOSWC1mCrOrfy9s6r7atyI7T+/XptBMZiNkQWTQMhVhAP7CoDVNBTti5zvl51XxWItzpFqxsubbAP/+7KrDbYfTdov8QbrT5YmkVvG2CCmWgEA/85/2t9MKSPJTxna+2O8j2YfzgPtIjv2wS3lZiivvhvlJFY247vdKJEb5xnwdYbUi2QD9FVvg7jn10eQ7+/cPuDFXEXdYVkmAhorIeDO9FRMIGtNVtKQI5OAjmqmGqxZqVfKzaV/g+I5PgtC1GGBaaCTOfcuk6jdx95d0lWQOZ2HMndnAbblCIAoDZhJBOJrM/PRleekGB71XVVTz8YpKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OstwbqOORg+P+fXs1aLMmJnic9SqacAVEfKcX9xgJxk=;
 b=Pj3I0Gg2jgJxzJ/rPxnyGqOlB1pWXBIHeOgqBFg2z6Qn8If3+ZgSfNuMJg5c9dibyNtDCKKwqiauarXfCAywFWHP+9yCtzYWfBILeKqeXEnJ4wcjVGuoAQCjupxYDI9zU6B5r2IPI0otHdYgkXJyKrYkZsGLlnv7fbtaQCPiDO5jpBSONzDzXibzQwJ9AZY+UWT0dbok536EoSDItv7WevSQfyXNM/oPIiPJVv/iNTLi8+J5BeIr044QGlUDThI+zEM6xdf6QkS0kgEQvhd9YL9uXKxCUViUOZ0a3Msi4ge48H3DlPxL7/xnye9VHH9jU3hUtnKSjILqOTHaWfsScw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OstwbqOORg+P+fXs1aLMmJnic9SqacAVEfKcX9xgJxk=;
 b=RuPXP+l66jwpaH8+bkaGyo3tzgUz5Dl+9K1GnJ8nzxfD5HIgX7O+IFCPqr6afJufoMHT+r12p6/O5tz/9QuL7wDYq5FtGoHKfpvCWrzACGE9eKTT51zX0QEMq1GVutdGCqXDEKI69O1dxdbflE7TE0NyzPS8RaNkRilMS+Dl0IXtFCJfWVStUyt+uVtNNLBa/46qRO3WImnS44/OaFNevFvE9S2rAlwTlv9FsLIWYVu7EQM6NaCKDMDprxCvtjqnrtRTC08C32VjFuENQpl41JuhF5luVUN972OdDLBg/ys+uhxvSmzbHHoORyMZ4tqjL2ADZerpsGoJlArOKpbaEw==
Received: from SJ0PR03CA0211.namprd03.prod.outlook.com (2603:10b6:a03:39f::6)
 by SA1PR12MB7150.namprd12.prod.outlook.com (2603:10b6:806:2b4::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:43:02 +0000
Received: from CO1PEPF0001885F.namprd02.prod.outlook.com
 (2603:10b6:a03:39f:cafe::73) by SJ0PR03CA0211.outlook.office365.com
 (2603:10b6:a03:39f::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:43:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF0001885F.mail.protection.outlook.com (10.167.249.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:43:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:43 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:43 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:42:38 -0800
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
Subject: [PATCH net 2/4] net/mlx5e: TC, Free the mod header actions of every flow attr
Date: Mon, 28 Dec 2026 14:42:15 +0200
Message-ID: <20261228124217.1137271-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885F:EE_|SA1PR12MB7150:EE_
X-MS-Office365-Filtering-Correlation-Id: fe3b1835-2de5-4dd4-fba8-08df64e01be1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|261223233116899003|1800799024|36860700016|11063799006|56012099006|22082099003|18002099003|261028144727099003|261026140227099003|261021123027099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DjBE0EiJ+Mn0G0cEwvjZAdg9VEFUmsgUDkw78ue6YzABby5z3fP6ZT0rAXlF19Z3mOjKL1zbAmfb2bmkDjUiEOWszAinc6eJH9PmHIrvMg+pgWfNOvM1AAYmTXRrRgyJPBYKU1vRCq+0YcjglxceThnLHk2vf2Emy+WuTqzcAT6aPi9aAgWQ1Ref6D6xuyuAZNQpS0XO534NXetr7gs9ji3AvynAQKr34a/qY40kNyMxmZkXRDQotWoy+nz98rNzxqirHih7Yi6OzhAC3LfmBqnvlkfRFJtYi0r/4Feh5EjVZVJiEOzCWhXAvuOu2OvixbR5hr+RJbbJPxScg2i8SrzanvihxweltTQN1HSpDLX1ggjoAm/Z4pleIXWaqpam3+AIwto/Cx4oOEBp3KXqnUzsyh8kPrKpvjVqZ3zm6trGLHeIQwCBophrlvoDBpnARI3oCWCkLCSAJNKQgdIw458F3kwyJoUQx1V7svGW7iNclqDpAs9IvRVHh//LiThTO+SKSd9DM2EixTDHxdaNSIRo9tugdLfBc4pg4EOFkwPqV0Voiu0DJ461hsnUXVH0bETLbPJ43uh4qW2zw5kFbzUhy1BcVMAXkgSyIH7ZcZ56eqpdrOeuS05qQnsA96xVqH1FqnemXaiEhoiIg4RUxreozcMN+5bu5Gk4IG6GP3Bj4tJqmiLXv5uxJQwka6CF0TXFGIEoDH0qVeYwujWQew==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(261223233116899003)(1800799024)(36860700016)(11063799006)(56012099006)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021123027099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZeI5jqPBWCzO+zwNB+R3c3AIv4Ov0pkxhTdvBrjgRP9riUF92ZT+pC+YbcE0NQ7K64TS8Em9vHtpNvw1rIGJAAR8BWoJzVCCzT8PbuL7+80irTEbDxr0P14IB6cr1Mx2tZo2JA7RM8YqTP80djp19Y39EZh4RVD6nn226Kg03vI+G4U2VUFGKu0gLc3orbHWNPbGmzenkGaGGoKUtSZpz2IM6Feq0GYwnxiQ1HS0Qwqek7xbhk+f62sAVFFfrXZbk4j3l2jIS+k4sekmoOAF3gf3sMOCwMPbM4nFdmFOZ0OTyMmIH8xG4W+L4x/I8Vqv6gF5tZdEDrBOzeeejYKcEjq/4e2FHRpYOAG/MO2g5B9bT4aN7rDQ6Njmj6XmUxpu+YMutejjOIxb02/1BW+o7kJmhMaCNFb5z9baoINAhd4xyKg1HMMmSMKf4Jdr7A+N
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:43:01.2151
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe3b1835-2de5-4dd4-fba8-08df64e01be1
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF0001885F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7150

The mod header actions of a flow attr are freed with the attr only when
the attr has a mod header action.

They can be allocated with no mod header action. The sample offload
adds an action of its own to the actions of the flow, also when the
flow has no header rewrite, and the next patch stops freeing them
there. The unwind of a failed offload, added later, restores the action
of the attr and keeps the allocated actions for the next attempt.

Free them regardless of the action of the attr.

Fixes: a81283263bb0 ("net/mlx5e: Use multi table support for CT and sample actions")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index cc19931b3a53..3b2321934a2e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -4457,10 +4457,9 @@ mlx5_free_flow_attr_actions(struct mlx5e_tc_flow *flow, struct mlx5_flow_attr *a
 	if (attr->action & MLX5_FLOW_CONTEXT_ACTION_COUNT)
 		mlx5_fc_destroy(counter_dev, attr->counter);
 
-	if (attr->action & MLX5_FLOW_CONTEXT_ACTION_MOD_HDR) {
-		mlx5e_mod_hdr_dealloc(&attr->parse_attr->mod_hdr_acts);
+	mlx5e_mod_hdr_dealloc(&attr->parse_attr->mod_hdr_acts);
+	if (attr->action & MLX5_FLOW_CONTEXT_ACTION_MOD_HDR)
 		mlx5e_tc_detach_mod_hdr(flow->priv, flow, attr);
-	}
 
 	if (mlx5e_is_eswitch_flow(flow)) {
 		esw_attr = attr->esw_attr;
-- 
2.44.0

