Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324065;
	b=RfyLDe2Jrfci6fmeY8VKmC9v6+2knGOGurBddPRB0KHIucwAs88SB50I8RTe9t0u1GUB
	 aNNJhRerW+IFf4xMmtmNsrA141HJVDLe4DYXOXe5clElqRwL4p12NAkuWqZcZU6TZwF8Y
	 kUgT3s5rOTBOE1w6aOvBa3Y2WMbflNU9gGT8GdOC3PJZXwcHNMmsqbHoIrX/cFprcch9k
	 uPow1eNrMI2FoeOTa2nnYtllsEZJRsWUHzt5myYNlrOqwjaz8z8wpggmeYWGWhY/hkcIX
	 Ws87XafHiez6d/k8QPzq6kTlyGp7Df306uZnqg/f493KmlcCiU0O7H5IBZq9nE4hf1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324065;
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
	bh=MbtJxxS2WSxLmWbzQh+h8779DWjPBUk8ZE3ZvRVJFCM=;
	b=4oT3UXPofwfcvVtV075BRo4su/fUsifX1NRjtQowwt1PIbD3gkxAbi55dJcvr9Xg8Ide
	 481zOgulelBGadmKD5qG6PN0lJFTRe034U7pQ0HmVQE0M6lV71YnIRlNxeXcXoFI1Uewi
	 Q9tDo3vpwu7Nb9WA/9VJjkt1QiXztF3lLWP6YCp7+dabR8kySD6nyqC4oBMw93sBYs3/+
	 veE+SAeDV4cOVf8+pE8KWDdeTJyZ3iZZLhhx2xkK7T9pzIlBelcHyzxDQSCPHdhRl/dX4
	 d41bxMREt+tqX4d5hc/8kr6rRbMsfRwFl+SQsxdzDGzMBHAF2aATPtNyz7fWvb4wIzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c7BQ2Lgs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010013.outbound.protection.outlook.com [52.101.46.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263ED606A321;
	Tue, 15 Dec 2026 08:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263ED606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c7BQ2Lgs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZnhOn/DDD3gQFkdyqm2WkhfGMdngLB8mwei2gI+P08O+hTth5TZH2N92A8kVHNx2ovb/MPSFADwyEc89wSahfq3NXxBKiBAZ43SJOcswwT8AKSP4uqW7wMw/9P3Dhv1JCOdC4pU49BXyE1O3D2tYRRJqodQtVQLL/74Qg879QFP5lmrRoV0txAibc2vogRcdHEj0jpv7R5/2nH+mTNOoBok623FkP3x+9qtRG2R6AAzuwNApSL/Z+Hj88uuJkzG4mWhUHx8WIHA1TdUtSG3Ka/claCL+fKHJEVlczpBJzjGML/uAFZZmydGmkXbh3a3dWEqvRoke1AiHCcCXL2FQJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MbtJxxS2WSxLmWbzQh+h8779DWjPBUk8ZE3ZvRVJFCM=;
 b=Uv/i1ye/1PTsvd8ah5I85jfsAVlbYiBGTjI7ktMB0RLInUFd4tvMpAYZplj+x9OBaycwt/VhcUOxdUemPdVEkiS29TyEJTzi8JiSR3ClZS8iFOK0K4HQghOlNiBYOp9tDcpPBiTItghQlBKSiVS0831uOD50xVKagAZtAhj6C9bxG75Evjmjzzq9zd8i2WG+oF3bGNzxCcZoTmOnj2YiQD+o14Mzcl2SiTqCu1XniosBCSsFCOChn/QlxpblHqssTJaSIjZfcQS1pw3P8cICJLL+fSaHVvutPmIdlpznsI6WRpyxr+lZ/4fXxbFNnrnpxPx9VCroV//QSXYpWobFPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MbtJxxS2WSxLmWbzQh+h8779DWjPBUk8ZE3ZvRVJFCM=;
 b=c7BQ2Lgs2bVIPfyqvjF16BZ6AZJU9G28IMTG59j4GyhBhl5iOLTfU2bWb8laH1+tpabY1OgicmSh9Tx3IJVRPw5+0BdFgXx33kgUWyNRq+/OEoPRQKWcwOfDKMhWLLKNi+2ovgY76fgPUmWSlDtmS+vhGYsz8JgoOJAg83lWkMFbU5fH1Ic6aAj75iMHBgmE4IviiUcRsjGZvW7wsceZYJHEylXqZ5Ti6hMA/7YLHA5obrPkpHV9I8On9us8lFDjjEoNhdnPYRqggXcfSb46Xt9luqQR1djFiFWZ2sw5n5HJc/Chj5rzdTibl55sMm/0wvBg6EGnqVwOvwGtof0fRg==
Received: from CH5P223CA0011.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::20)
 by PH7PR12MB9150.namprd12.prod.outlook.com (2603:10b6:510:2eb::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 08:40:59 +0000
Received: from CH2PEPF000166C2.namprd04.prod.outlook.com
 (2603:10b6:610:1f3:cafe::97) by CH5P223CA0011.outlook.office365.com
 (2603:10b6:610:1f3::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 08:40:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CH2PEPF000166C2.mail.protection.outlook.com (10.167.244.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:40:58 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:40:44 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:40:43 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Tue, 15 Dec 2026 00:40:39 -0800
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
Subject: [PATCH net-next 2/4] net/mlx5: Allow other vHCA access with the uid of the object
Date: Tue, 15 Dec 2026 10:40:09 +0200
Message-ID: <20261215084011.817099-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C2:EE_|PH7PR12MB9150:EE_
X-MS-Office365-Filtering-Correlation-Id: 6621ef06-5e71-46e9-b69e-08df5a87244b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	xtcoN6dtJWZ0DEY1a021TMruUouCSlal8dOY89sCmggXeFH7GrBmUkt731nSbospxvd32u8ZNCE8e9NJGZuCgY10UUINZF0dUt+nUyjJfQcgIvekCF3VXFpYUnw6sGYm+NeiRD0BlmEO+3RkzvqTbKyX+qEkauLDE2KvH0RriMUH7QZ8oO4av5/LfxraOeb+xRgDyQmRJKhZQo+g/hf3cwJdySnFBXhASLdmSsLG18wvxMvd6gj/fhyXyZJclN3vqziD5n20Xl71O7NeiKY1ySq8D/AN9RRyhpm4BtyQfBMYabdX1wE0p5rOkNvh83KWCkcLwHJmNAGXh9WBb79/SrbSGEpPRKboYxIKot637lxDuZ7p7Cg/2LyTGPQO5Q7XyZKeZQvJR5TsxdVhc7puSwLyoQ6Dsvs1E81Zuq53Ew1LBKkFZdwDlQ+gMDADwINFJhzMda75Ircu95fVXe7q8UgmiSLvRqtK6boDV5Fh4/UYxX2OgPE1h3zA3zxuQCLaz0+AVjmkVs0Hp1G3ghNPrs+eq8hhm7SDaKrkBXNQqwIc/49y8M1Yor/oF/ILrxQXntbQQ+WxbiRUn4jrGZk7td1sa/7fgl15EEjtqVvGRvzTA0HYskXeGisH5TgqryUlT7+kS1FC5qPzj1Hm3G7kUro9lj/pSQAMeX7N6uReuRz+qGlWDlXM+tQAbO3aqq4A5MCBg2yvYXK4lTr84wYOCg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bwEB+MvIM2DDp5SRsM8LkNUFKONxnhbUsRSi+AGBwuf4cPFOOxJlJC/qvohvgc4ZN6wUQVtf9mCYL0XePYz92WGK/gD3Mw7sFuexVK11+iiq7r+TZecRhkDpn1DZ/G2ITGOYYytxp68sjBT+P/JJna6jy85nomHskKdDlf6phIPPCrv0h0fq7USXtf0QKDp7LghHlxinIRlIgn88XCAnB01NQErNhVyMU9rbMVocafelorCgEk9p/KiyVcJ6abWWu9dPuMCsw84HIU2pVjXCA1ac9OutgX0vKi4zPdolKhnsN5VOOZJcZsYag/Z1Sm2MNvuGl8eTRenP5LXTbX6n8usSVFRH6TtYDLL+szsB7y+oIQXOqQeNACXK95nWDdzIa9r1OGTizBjUuPBO4WHLa+Uf45RaUlMOe1RK2bcJgjZ+5G2/aPbOTVDWIl5L/SsZ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:40:58.4449
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6621ef06-5e71-46e9-b69e-08df5a87244b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9150

From: Akiva Goldberger <agoldberger@nvidia.com>

Firmware accepts ALLOW_OTHER_VHCA_ACCESS only with the uid that the
object was created with. Keep the uid of a flow table in struct
mlx5_flow_table, and let the caller of
mlx5_cmd_allow_other_vhca_access() pass it, for flow tables created
with a uid of their own, such as the tables of steering anchors. The
existing callers pass no uid, so they keep using uid 0.

Signed-off-by: Akiva Goldberger <agoldberger@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/cmd.c       | 1 +
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.c   | 1 +
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.h   | 1 +
 drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h | 1 +
 4 files changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
index 84583dc5eb1c..ff98f2dcd379 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
@@ -2276,6 +2276,7 @@ int mlx5_cmd_allow_other_vhca_access(struct mlx5_core_dev *dev,
 
 	MLX5_SET(allow_other_vhca_access_in,
 		 in, opcode, MLX5_CMD_OP_ALLOW_OTHER_VHCA_ACCESS);
+	MLX5_SET(allow_other_vhca_access_in, in, uid, attr->uid);
 	MLX5_SET(allow_other_vhca_access_in,
 		 in, object_type_to_be_accessed, attr->obj_type);
 	MLX5_SET(allow_other_vhca_access_in,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/fs_core.c b/drivers/net/ethernet/mellanox/mlx5/core/fs_core.c
index 77985347e4f1..4a36c46f8912 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/fs_core.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/fs_core.c
@@ -964,6 +964,7 @@ alloc_flow_table(struct mlx5_flow_table_attr *ft_attr, u16 vport,
 	ft->type = table_type;
 	ft->vport = vport;
 	ft->esw_owner_vhca_id = ft_attr->esw_owner_vhca_id;
+	ft->uid = ft_attr->uid;
 	ft->flags = ft_attr->flags;
 	INIT_LIST_HEAD(&ft->fwd_rules);
 	mutex_init(&ft->lock);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/fs_core.h b/drivers/net/ethernet/mellanox/mlx5/core/fs_core.h
index 1ef4201e0c5b..e12884c717ef 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/fs_core.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/fs_core.h
@@ -192,6 +192,7 @@ struct mlx5_flow_table {
 	u32				id;
 	u16				vport;
 	u16				esw_owner_vhca_id;
+	u16				uid;
 	unsigned int			max_fte;
 	unsigned int			level;
 	enum fs_flow_table_type		type;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
index d798e4e780f1..746deb950f1f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
@@ -102,6 +102,7 @@ do {								\
 #define FT_ID_FT_TYPE_OFFSET 24
 
 struct mlx5_cmd_allow_other_vhca_access_attr {
+	u16 uid;
 	u16 obj_type;
 	u32 obj_id;
 	u8 access_key[ACCESS_KEY_LEN];
-- 
2.44.0

