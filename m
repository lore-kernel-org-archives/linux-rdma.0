Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217253;
	b=iE4egfLp86u2Eag6T7Z3iNaelP463vUk4hkaXmyvV1TLw0uiLhyTam3GuWlprLTnzCoQ
	 IsWScvyiYy3oKKERtY3HBfMwZY1NCNtlK1aXChszHzE4Bx+ZNibGKTvquE+fVQ6x5jFUp
	 LhHWA0TFUqUBtD3+jjMK/aXWaYJIDMWjY0lqbRE6F2FEk6V1TKp1NGFAzNlrB1HwR5d+z
	 jBlqZxsZpDCxssGbwKr1mbtWbj0Ub6rRDeTLCic+SLm3oPJL87xP2qs1tDQuCmnSKLfit
	 3n34QyxHiichEhLKaI094iTvRHKWbQV7qCnBingdPGDZ9dX2IlleiV9AGvbq7vm/KbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217253;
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
	bh=0WznwnClRE+GhXmdTH9BTt4n57RBQR7+YvRKA5KzhjU=;
	b=gqueDUE8ROUHZRLy/8HJzNBim7qgOmiCoTLa0oefQ54zkj/NWEwRUjFdNb4DApK5LxXA
	 sUcD28uiCL5bypW9L0vv0DrRk5v4pEXG1ienXtTJWo9HJYw+ioxg+gkcjkQhWuzO/Xetg
	 9rqcP8a/Nu0Djz3KNW7Zu8opBblzErFnYXqT8/f0qh+G0QXwlDHdBP5s1fEuB68SWKQiU
	 PY6xrrpRaoQYqmMuRuW2pMcmlZjVtiCYsvEKIDT59Dv9xDe4ANwG0g2yrACaD/VSdWD0N
	 zFWmGE88Kn5tf/+cnrbtOU8buzaxayq3f1Q9/2J99TaM7Dkmi8i0Be7jPwQIsOuOTxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=krUSI0+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012068.outbound.protection.outlook.com [40.93.195.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA12606A31A;
	Wed,  2 Dec 2026 13:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=krUSI0+x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SKu21IcV8r0g+hq34xdSCf7EIHq0yY1OFU6ZvVxSpMhxnunesypvwboohyepXpgePgFyZwGiZYz+ANqs2N3PioVj/kac9lSDn4/C7MOEioP0glXo85vvMp2uDUuSlLwBYAwzesEgQI9mx8QxMXVrztFFpf07XYTxyi3vCj8wg1nJ7Ztwfkuj5tMnEKBfQ75z3cOZvipc6erY2D4GRaiY1qDygNei2kwhM+2/ZXJ2sG0f7FtEvxZlM0cp+o1VbvKcOLGhjIFkBhKQ1rvzeKVjRPdHrr4gShcQ3qYB3UD0qE1jwRi0mIaA8uwNyIcJnOsU+jUqq5klPxTt0NsTyXepXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0WznwnClRE+GhXmdTH9BTt4n57RBQR7+YvRKA5KzhjU=;
 b=OUbkdXnbaqaREcPdhebwyQ8Wpn5mQ9/yTDXFGkBpPNOhoD6fNpkDT0adfTWEpsGkaaGKxSLzUtL1lT/wpwS+tWhU4/ji+270UsI1J6yWf4eTP0yBo3xGic9VZE+mB0ym5T4s3pUEMzXJRsIWqYJoOHcS3pxwdWLEBQOESQ5l4+PcAWk2HAmN5eliE0VABcXDqm/5JADw0hyOE94d6l3S1RBHaJ56IlxVkP6GcJweUsrERgucJsO8vtB47CdLa17R5aYXytZN3ob25lN5AO3N279cFaU3eTi+9aE/ofbAGs4bT+pplSQIPeofMK5IA2Bd29BlUy/mJva4qF0Fz26otw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0WznwnClRE+GhXmdTH9BTt4n57RBQR7+YvRKA5KzhjU=;
 b=krUSI0+xBDz6am47i0wLApwK7nSGgNvbEVrvqjtyfNBn5fFETYWnmo+CrvCLSiBpx0osARd+AxC+ITDkIgOJwHRz/S3CjTMGxdJJEZ6ViAHtATH7bO8ZkFxn7HM9ucqgmBGgSB1VP6lMVGiYjH7fS0r5o+UNeI9pbjBF/qKlByyUC2Ll/5sckpLc0WvDM9YsZKoLKPj1vHamFB39jhy0xpmjm2wVcZvbAA8hzKXq07R6/gPw8UWz16nTYsEQfxXr/ST1pPa+9GR0fCvDUXVyy1nwjUGJcqIOvGaQL040O03IaUkv69++ofeUztm6N1TwXxX7MVyI1uiadzYeincCbA==
Received: from CH0PR03CA0438.namprd03.prod.outlook.com (2603:10b6:610:10e::14)
 by MN0PR12MB6102.namprd12.prod.outlook.com (2603:10b6:208:3ca::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:14:07 +0000
Received: from CH3PEPF00000009.namprd04.prod.outlook.com
 (2603:10b6:610:10e:cafe::6c) by CH0PR03CA0438.outlook.office365.com
 (2603:10b6:610:10e::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 13:14:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH3PEPF00000009.mail.protection.outlook.com (10.167.244.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:14:06 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 05:13:45 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 05:13:44 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 2 Dec
 2026 05:13:40 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alex Lazar <alazar@nvidia.com>, Elliot Edmunds <eedmunds@nvidia.com>, "Gal
 Pressman" <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Maher Sanalla <msanalla@nvidia.com>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: Fix shared buffer size underflow
Date: Wed, 2 Dec 2026 15:13:31 +0200
Message-ID: <20261202131331.3445566-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF00000009:EE_|MN0PR12MB6102:EE_
X-MS-Office365-Filtering-Correlation-Id: aae86b57-1fa3-4719-4e82-08df507624ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|18002099003|261009223027099003|260925021911599003|260925022911599003|10067099003|56012099006|260925021311599003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	1SdDKd7gd9Y6HEtUtI9Wo/npU4R+AyIoFVIUVK2GnK7xtN0NRvbtd/xVhkoXkC5e7tiHwMwmGUF/QiSMKVxKOwSY4LPUXGs7BihKINrHrXimdCaCMSfmv/j6aSLLfgAT7BZyfSXn4w8+cOCy69cl6w1COC81rG4ScYGd6illKdFkPRptrUGJOELKcITLCWIuzFlGX2bU/yU/Cp6FEkrtpCnxDVhFCXaM/R5juMe5RX88sLAsr0O4KWjFnlJCMW9vW+D1y+lUkjxjzc+sOR6v+eZgl2taF0KmixhUx1/U/zpenDE53p6YkMC7GVKUXLLopTO9j5lDN/aTrnFd5LVPaPYJptwmKdDEnDjR7gX4i0v+WxDUV027X4xAIrg150XZyc4AMOGSxyPyr76kTa+tHh8KytZfCwYTl7Jo9VNbwF/frn4PR1rTWee+pEnWC9eWWtu0tP1aRgV0yiDly29wPQc74tgLLQWlxANnUHkDBxfZbA1XZkCtOB6Vrycao2b+zkuOAVXR1T9WfJ6wk7hO2uzZt/Ji27qmfQkVb7e650H6hTdXJ04pqHnmPKzxMLxNouT6ZCGswQKgrvRrZuMLAZAeBB44EP934dTzT9fyoJITtcO9FS/L55tvRAhjKYdRWYt+GSbU6Lvzx+89m7KXoguFH0XS18K3BXEw4FiYNQEgS/MloNoeF7DUKxcqVKzSwI9RNZywRHRN/XGmq7MeHw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(260925021311599003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5VzTmoDeVrZTFAC7n8L8WqEXDAF9IipwnP1A3HwfL1GNJ0ek/1Tg/j88o898dZ38YIE8DO4XLHPse6ycKeNeJq4Sh6yNQj9iHcvg4F14wroKBH9YY6hiiLOm5kGmC8H903cCwsX3a8DYJHlkv9Xa8GXx8SpkTho/3ChZgS9nbshXYYDThKvzJyF16Yai4Tqk4PL0OAiwqOOwqGALhm0YX3qbMcb1uAUgSmPADlVi9A+cdiCSiyL0M+tzVtUSqghnrSw1wYf5F+sSKYYN4G7DwS69pvsjEfTyH/We5GG+LIQk6NOGsjROm3Oun+PcJL8CmsCzmBBwXd2kIMO42gJl2jljhiwA4k9cPIvJFhS+bEn8hvjZ+xjDkrvMGM9jGtThPlzd2yhHFwGuQstYRxvBjx4BKbFQPo+15jtZDd0Boo2pyMt5TO6aQElE/kKED6rL
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:14:06.4195
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aae86b57-1fa3-4719-4e82-08df507624ea
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF00000009.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6102

From: Elliot Edmunds <eedmunds@nvidia.com>

port_update_shared_buffer() computes shared_buffer_size as a u32.
When the new headroom exceeds the current headroom plus both pools,
it wraps, passes the "< 4" check, and the wrapped split is written
to SBPR. mlnx_qos exits 0 with the pools reading 32709/32748 cells.

Refuse such a request before any register write.

Fixes: a440030d8946 ("net/mlx5e: Update shared buffer along with device buffer changes")
Signed-off-by: Elliot Edmunds <eedmunds@nvidia.com>
Reviewed-by: Maher Sanalla <msanalla@nvidia.com>
Reviewed-by: Alex Lazar <alazar@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
index 4720523813b9..622ea8d9b12a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
@@ -264,7 +264,7 @@ static int port_update_shared_buffer(struct mlx5_core_dev *mdev,
 			    lossless_ipool.size;
 	shared_buffer_size = total_buffer_size - new_headroom_size;
 
-	if (shared_buffer_size < 4) {
+	if (new_headroom_size > total_buffer_size || shared_buffer_size < 4) {
 		pr_err("Requested port buffer is too large, not enough space left for shared buffer\n");
 		return -EINVAL;
 	}

base-commit: b6c8f45ed340f00bf2004d407cf7316fe3e24c48
-- 
2.44.0

