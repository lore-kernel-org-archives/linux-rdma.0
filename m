Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461783;
	b=5YzAsbGRbyzms98Zw+xPH2zw4EVQM6Sr1rlMW6++bxlUAcqCslxuMGOJ9RA0/rQMaU/r
	 ATDTUtzH9lC+OMJkaaSwTWkYXIf3/4siLZB3Dml5Hg/t1s4fH4adJ9LCNu66nJpda8jU9
	 hEKTxLaNSZMf/CWMzy+L3PiH2XFLO/3pm1T+IEOO+f4Wh3/9PKLqetdiSAe2Oe2skNLD1
	 KD1LjePYJUz1hdtdVKwk4xJvFgtvN5ohFWCSPJL/zGNPaIXU/U1ezzkhGEu6oF9Gw0Amk
	 JzpRgi+i1Pc5Rb1JF3HPIvc+mPHcseZ+SwdjJaEq/iOnh05xOuYo8GD3JoNNc48Z/Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461783;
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
	bh=0AfGrkkKkdil8VrLXgsCIKt+/yl5wp0g17VQol9NtnE=;
	b=GnsPMDfg5oXRY2s9sXUun/ZG66a9DIuWJVY++6r+cG5EWtHb32q8p7g+kAxtNl1nL4EX
	 tfM3c6XwyQsD7/22gdMB38g47ZBwmgiL/l+iDX1nlrjiQaFL3JgaIHdvU5nV+lG4zYyKk
	 etXWfGh1l0gL/4dHXkK3TnwF2sWPyL1VSvDQVEsBY3Okc5lLCw19HsnlzAWt1T4R+hRcm
	 KsnUJKeWK5LdlsSFEJPBW6XQS9/jRannVMabwqLgH//Wl9wraLVtsqhSUSdj1TMtyHLwq
	 PvL/vB9BucXGQTtEtvpPwS4NrBDXu47S8/4oNLdNU8VBWL5xN1+4vFc+jJ2ozfokIPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nU0COikg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.19
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010019.outbound.protection.outlook.com [52.101.46.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68422606A684;
	Mon, 28 Dec 2026 12:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68422606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nU0COikg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oCFKur8kn3cawoI9BGjaAhy5u2UN5MyBmGiDhl955ld2hhvBaom1FKuwODv2K4KVRZgWASc3CohhGPl1cqQRQ6Jao6kPlKR2sUAFeeH8AMcTonE9nhd9JWh9dZmV29nXzdFR49DNCuDT6eerIvewZPG7Kl7tN6bquBRJ2pPHWosQLNJEXoAcon2ucfHmQM3B1bRF8+POONQ+HwUJxvIWmObVs5L3w74cMgohdGCeHScpfHityY+YcNVxlPp5Xm1qAYXldYH291uVneCz1CWYZUf7Zy9KtkhCnjMjIFbG6JrqV3kSehve4UyN7fyBsTSBTZ975f/p88or84ANXVjQXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0AfGrkkKkdil8VrLXgsCIKt+/yl5wp0g17VQol9NtnE=;
 b=D36VJoyjwRdQi4FS21dxBBY4cU23Qxrt0c3UzsqYIenhk2ne2rz9fjkS5o06yEP0Ct8pdXJHdwsWkTGEVU2WyFvQYdM/Bm4Fa0AvZz4NwvEUKVGCCc6PK1rv2pefsVDlZIdQZtTpKWyCAQP0FyXBdoq/DxH40G/IZZ+Da5+/j2JfFfAFspEY/HAqz7YpYco/WFNknlA40j42M+KfcAaN7w+x3PlvPb9+kysMe2OhBgO5FTAarat7eElwJPB2UfY1HjhJNgtZFSGiUMWVtaP7Etj08BNSNBshmV/qWqaYcFAuCXih+Aa36bq6p0x2U6CLPBfOw/SYyiLwauO9QBGWnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0AfGrkkKkdil8VrLXgsCIKt+/yl5wp0g17VQol9NtnE=;
 b=nU0COikgKJzPzGlg+0z8mG4UY+nMLWLO91ru6E4l7kvDAiS10wTGIdG+65IN9rmUADgu+3G7WCDnoYeAxNP7wQLERmklitEcFVba/pp0wOu7uSkzAX94QUe1obhK1lU6ETfuHM28t4r6pO7VSoUPaQlPfOeO5vS4gx6IcpHzQhE/yqrL0YWwWLOL5rHQsCZjb1JsCzpBDAm+jpsXbSsOXscLIXRLlyIrX3z/9b5/ySPv29wbnW5YeMyiUDwlrHAmhBNT2deollxNmAySMNIUmJ4iHWicRLo6TG+U/pVXSSEss07mQ89iXoOMjismWhbc9vPdq4NANG55ePKwLzY5kw==
Received: from BYAPR02CA0026.namprd02.prod.outlook.com (2603:10b6:a03:54::15)
 by SJ5PPFABE38415D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::99e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:42:58 +0000
Received: from CO1PEPF0001885D.namprd02.prod.outlook.com
 (2603:10b6:a03:54:cafe::11) by BYAPR02CA0026.outlook.office365.com
 (2603:10b6:a03:54::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:42:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CO1PEPF0001885D.mail.protection.outlook.com (10.167.249.246) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:42:57 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:38 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:42:37 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:42:33 -0800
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
Subject: [PATCH net 1/4] net/mlx5e: TC, Set the mod header action for the extra split
Date: Mon, 28 Dec 2026 14:42:14 +0200
Message-ID: <20261228124217.1137271-2-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885D:EE_|SJ5PPFABE38415D:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b30216a-9a1e-492c-644e-08df64e019b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|18002099003|22082099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nqIFl7MAsCX7EX5/LQMWlUTJbCoiAID+2jSAJNW+2S5nVzvXmJf4RjK7T2ztOh2kLT+M0NbKishY8EanqotoC6NHys8uoU3V57fR7T3xZgJm02aSDSYIrz9spODcyCMpBprg//JoB+qBSFi+2bVSbwt8eOOzlNM8ie/Zk19Y90xFEcgzeNuJoIVjtESoTtgJJ65U+2CI8MYsAJUOoMX/Eegba8BTNXvAv+NdnAulPr7ypXP8lmqeBKJ7xxtvKb8FvXj7MyyWN1Jfi/SPWnb91tb1WuYZMStehtlMMY0d3LNKfWe4j9kiWFqwWojE4CU1Mtm9mn3o4aIWbhsVdPUG1IssowpH9pITroY9ARyH9vPZhC58cpj/0e1pMkCUhsGaXdfMjmdxx65+OSUgTILklUYljB4UE2onJVu4W/DE6lnVXPhE7KN75Svg+lqz+zPL1Rdv97kCf8B0Uu7iFF+tB1lvuKD4fZnaxw0nXQzxc6zqCDmia/xqZSXteMSfR4o6puauOSSvnmjlDtUUzPCVv0DIKRCcH8DcOw4McHvqKu3PSh15X3/fpWGZLWMyNLNrKZvOpBWYzuSn9qEZvfMQ4YySlUKZ/rChUIXS9HZOR3FASyymtUzIbZUwOp5mTQkNCKlvWHbqFjJiFnHNpId/iHrOPm0i7Gtq7eVvm06uP1ed6ducjVQiouyeBriVSyz5/Ny5qTMSrrjllv9/6ONEaA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9NHhj0NTE80DqXycKpecIdr/2t4o0/zbFTh7fffrExzL/wy6VCLXZ6Alya4cryjR790rTBlBFCjxRMSRKvZNMadQeGZCn5Qz9iPa63cmfgZuiqwaaO+P8SGBlSFiVcI0odYxlJOropGCoULQC9XEe51gsFD2j5cyTy48D4zxm2VztRuuqZ4H794tNTstM5N/BZAvRzcgEzRQoHfo08Llv0YjJkd5WQbOOX6rzpTJtFguW21nz2kyMkSRGT4PllREhpKUWxTHM+ProEeCuey2oApTV+CI8QgodKHaClVGJgnN4APnutHqQHzSjk5bMf3xm+bUDh4508GvO9ItlKXLqAyAHVbtV8Tbkca00e/h3qR6bANI8go+jSI07GqIdo3e/J4H25RQNqzdJQqjkQooAIb2Ld7gick5wAbsU91RCe/LsRZE2xnnzR4Sizkp+Obi
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:42:57.5647
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b30216a-9a1e-492c-644e-08df64e019b6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF0001885D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFABE38415D

For a flow that forwards to both internal and external destinations
after a mirror and a header change, extra_split_attr_dests() moves these
destinations to a post action rule, and adds a mod header action that
sets the id which this rule matches on.

It does not set MLX5_FLOW_CONTEXT_ACTION_MOD_HDR. When the header change
is a VLAN push, the flow has no other mod header action, so no modify
header is attached and the id is not set. The flow is offloaded and
counts packets, and none of them reaches these destinations. Its mod
header actions are not freed either, as they are freed only with an
attr that has a mod header action.

Set the action when the id is added.

Fixes: b11bde56246e ("net/mlx5e: TC, Offload rewrite and mirror to both internal and external dests")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 363557971732..cc19931b3a53 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -1841,6 +1841,7 @@ extra_split_attr_dests(struct mlx5e_tc_flow *flow,
 	if (err)
 		goto err_post_act_set_handle;
 
+	attr->action |= MLX5_FLOW_CONTEXT_ACTION_MOD_HDR;
 	esw_attr->out_count = split_count;
 	attr->extra_split_ft = mlx5e_tc_post_act_get_ft(post_act);
 	flow->extra_split_attr = attr2;
-- 
2.44.0

