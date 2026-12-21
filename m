Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846272;
	b=uGHqCFVNloxrBy5rHP/sFalACQG7JDaRHAOdSf3wW4OdA8D73H6d1FBMrWWLrhesvVUP
	 sHyNh8SqonRtOKBfWHoHU0TP/og1Jz/M1TE4uDcxzOHLWvMhJkCECOURcAu28o3W8IMDR
	 GDr1J3dXlkgS+MjU9kXSw6GPM6fQRtng7bKP1ewI+kMUGSxWK9EMOQbflgPlYwo5TzA5E
	 457nM60VKocj2eyeRmMz2kvxXmghydyZSFdrL/klLUAIOzanG/X924V++I7GcFor1CAhz
	 oujfuzWyKwjOIB02oeFomYIL+uYewDY1x1drQeQGNcSoOK39nWHS5ojmszFqmM95HPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846272;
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
	bh=vKQm0v//C+sENPthvTnpcYbmQnn322DMxL04THq6Dy0=;
	b=iEU4lURLMbzXUn/fHpob8d94MTXwy4L0Pm4pw0WUzozTZgvtMjzf2alWiUSZsvDoajuq
	 3DRXCEqoHs4Fu+7WQqPxjeDKpaIj+rs00pgdKb+Js0beUcqKDDE5yyBs8jo9xBZsod8Me
	 Jwc5vlb/7NJq907WlXTYNz0w8FCMyP0FT1nf1LkwuEIHNXDA/j5U+0WfARpRlKtbJwHhz
	 INS+ruIoVeqegljDLm+6SqTe1v6rXFQ2GasyRIYKbHPRoMOybsMWOfbIb43LZV9t9BzZt
	 FUsciG0Lq9kcQEEf82PX9m5NtUWdsiXHk7YUKuXUclmdQVtjpBV2ed2iI/pgzTaaPtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ezY4xrBU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.43
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24CE606A31A;
	Mon, 21 Dec 2026 09:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ezY4xrBU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CymbQSGAPSrbnU5+MyrJatM1moAg6FQucLs3neoYj00rpaHWZWuhShIHO67g3oaTzk2mRpVzkNct3BLpEmhkYJo53E0bWaJuEGwlXX98o/AndmT8Ct8I9EWU5Zm9I3kF0X8LNhFsYsIZUyk4lj1nRNCiAvxfXCyYLGts17RmZFCfJmc1PrjZi8QFdtG5MLZcNW6aUaMpKeS7iEKMaPilqlZDdscU794rmvwjt4a2LRL6HhNwML8NpajQd9AC+Q38Ee0/x7OBHlBri4oVWLES2Yc4oSaApP9e9aqyw10lgmQdpkXOPSaN/UOALH1YPog5IUmBx7/6HjFPKkJrcfL5lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vKQm0v//C+sENPthvTnpcYbmQnn322DMxL04THq6Dy0=;
 b=GJeVf788rj+PUvLxWQZYxTV5xeF7zHpGhvT61LafRYmCsflgkZU9sKO1nQf1k/cwYeFV9okzeWvWsMbwrXCRkdJ7+C8R7Nz41OkjoA0kHeJoRINByq8jLqMIFSnplQZTJNdkH15x8wuoviuInrRbJ1IJg7CevgiuKWgyKhlP/m2agDwRRdk+oA2dVZ3MO7jfswYzQ+V5RAS37lBpTUoX1JVplWCrFrrZkHe9V2YgCVbC7EE3EFe2OkZ5vmsMDD2obnr0RtgD+OBZPikGe5SHP8BFAWK1XASW/iLKNs0PddpsaUR3jAW+z1aJsXgF5ZxJLEbdQrftq/ANHioJv+Wsww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vKQm0v//C+sENPthvTnpcYbmQnn322DMxL04THq6Dy0=;
 b=ezY4xrBUS3zsmk3Lq1oThmNppUWFo67MWLKfiXuR/xArPGuFelle8hyuBHcqhfs7PLIdhtwNaDU8egS8lLSaIf+MCgfDaLvmojw68ubTXLkVJOOu9B2U1r0+nGtdhR/5ea8pr8wlZco0kqTGSA3H3qO8iKds55f3c1osoilbQVQWCtVCPiI7uaEJJG07T9lFKDeHXdYjkNMo/Ss/xxQKb2GKc/3MOICEx2SFt2u2lMYCT2fby8m4deLpP4Q1NND+GU/C1wCT8zoZdvRA9Rv/mYji2q3tdouyThXDBIskUnZFf1GZp0lI+AoCXAWRWXzKEWzhILmBbQLaWXtkgAncSQ==
Received: from MW4PR04CA0173.namprd04.prod.outlook.com (2603:10b6:303:85::28)
 by DS0PR12MB7583.namprd12.prod.outlook.com (2603:10b6:8:13f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:44:27 +0000
Received: from SJ1PEPF000026C8.namprd04.prod.outlook.com
 (2603:10b6:303:85:cafe::10) by MW4PR04CA0173.outlook.office365.com
 (2603:10b6:303:85::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 09:44:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 SJ1PEPF000026C8.mail.protection.outlook.com (10.167.244.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:44:26 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 01:44:13 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:44:12 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 01:44:09 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Benjamin Poirier <bpoirier@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Roi Dayan <roid@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net 1/2] net/mlx5e: Initialize LRO timeout for uplink representors
Date: Mon, 21 Dec 2026 11:43:58 +0200
Message-ID: <20261221094359.3187621-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261221094359.3187621-1-tariqt@nvidia.com>
References: <20261221094359.3187621-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C8:EE_|DS0PR12MB7583:EE_
X-MS-Office365-Filtering-Correlation-Id: 859d9229-4afb-44ff-87b6-08df5f470052
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|5023799004|11063799006|6133799003|22082099003|18002099003|261022075727099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SQFz4yagacgYwWJWXvv2HoyZaFTPK+F2e4JduVXXufR2TvbUamX0CQ+4S45EQ0JXPGEQlg2I7hPHWehRM1UdKuqR3pvubdBrDXKJn4LGrr2yRGuQuOZIaM6IxWiJ4jjPxzT2ZzzmNqZrGZiZrLmUsVmIME5xmODM+hraIHLgcgfgTbBHYjG1qwp4bv3BhGCUq/PaJLmmTbJMZ4qT4ajip6C2ZIu7bmxWR6riwqQssmP+Y/cVabkjyON/xVT093UGxyMi/x1qCqIE+jRa1sYSYWfY18HKovVvMIi7lJjOUBfTlNHqgdVQHE9hr7P1tISYTR9yMRN7idyvAM/zKelKuN7NKYPz5tMumrtZBRxAFqffLdtSZbKnObUEmCyrCQIRzOV2/YSuumvpTsIgQezapOh4oKobI4WYenCTQmU+Y1/dwjiZPVerid57ZL3e0/orVTMpDbgHdo+cOa1h6fuLRwGTlCKNq2xudQ9f+SlPstRTG0bUHh8Tb1YI9iHmHZywcYvTbaopFfqdqbkZQVzPQ2j7jiwie1crs9tISWR1fCKf3NQZ60B0zMwqBeOd/MVK+uv8J0AhGTsm0PKVBUQocRNG/pMkreLX5zlKdP4QSxtaKY6T7ZgcnsSViCawCFs/frHd+J8QpFbxDKfk2Gzz/9pweoHa68DihImoe3hmgrh2kKXdY8Ncr7jENHj/ETJ32iPwrU9SYI0iVERAAG0ibQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(5023799004)(11063799006)(6133799003)(22082099003)(18002099003)(261022075727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WzEHY4AEEPcF5BX6rM62KgmYfOEndZlF9duTHQWEbrdSPusd8Iy1xCV9znVFao+8+joo5UuJ5M0vvy/SkpcC5d6If2Sfp2PqRISns5PK2yM+bWpnfTvV27cPzwOCLobe8TwFUcak9ZDsMjCSiXn8OAuPmZoDO8FTEunbAT2R3ok+Wv23j/KrQPrZXi5qtsDtegCrc86NjYGHPKxGOypKionZvYY2PHHjiH+ndHi7duCjoFTow/D++yW2r0WThy4XD1vAD2wJ+tjJBND7qy9jbVnHlGEBKj/jR6bEnZixO/dX3dQ0JVbNeM/JZufXwN+TcKyXlWn97zcriTB+x9hoTsVSyJZiAzyiSVa088VbuYBR2Pw/UksEdGGYQpUhky7MBZWo87waPwADvrTEY1Q2ROR7JNekU+VX9/0DvFgMcSU4rhBMDLDw/BkPBIjX//n3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:44:26.2238
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 859d9229-4afb-44ff-87b6-08df5f470052
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026C8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583

From: Dragos Tatulea <dtatulea@nvidia.com>

LRO is currently broken for uplink representors because the timeout is
never initialized. The TIR is programmed with a 0us LRO timeout and the
device silently merges nothing.

Found by internal QA and reported by a customer. Reproduced initially
on CX7 but this is valid to any mlx5 NIC with LRO support. To reproduce:
1) Enable LRO on the PF while in legacy eswitch mode
2) Switch to switchdev mode
3) Enable LRO

LRO doesn't work: ethtool still reports LRO on, but rx_lro_packets stays
at 0 under traffic.

This patch initializes the timeout. Normal representors don't support
LRO so this operation will be a no-op for them.

Fixes: 7a9fb35e8c3a ("net/mlx5e: Do not reload ethernet ports when changing eswitch mode")
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Benjamin Poirier <bpoirier@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
index a7c5678fd70d..3dfc410705a6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
@@ -871,6 +871,9 @@ static void mlx5e_build_rep_params(struct net_device *netdev)
 	if (!mlx5e_is_uplink_rep(priv) && mlx5_core_is_ecpf(mdev))
 		params->log_rq_mtu_frames = MLX5E_REP_PARAMS_DEF_LOG_RQ_SIZE;
 
+	params->packet_merge.timeout =
+		mlx5e_choose_lro_timeout(mdev, MLX5E_DEFAULT_LRO_TIMEOUT);
+
 	/* If netdev is already registered (e.g. move from nic profile to uplink,
 	 * RTNL and the netdev instance lock must be held before triggering
 	 * netdev notifiers.
-- 
2.44.0

