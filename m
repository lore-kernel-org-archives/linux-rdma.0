Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847412;
	b=c9gdCkg3w5SWF7rMo0EW3ynP6pgiaJ2ncj5VIUIxSe1mzNExglEkgc9mnrSyBuZ/yTJQ
	 /AWUx1hyVhwuX0YPE1/57zr8ZRQwlyybQNrETuDn7DWZM3/L/3AwmfL+cvDCK2QgU+61F
	 d2RtAFHNpurzFQnI+ZcIcKND8gBVETid8SIZ2GoIkFVlvi6IvskwG+CkAMpdhSlYMVRAZ
	 pf/UZvuHbxnqsMiJ4435+N5plIvhYyLwflt7XCeycL36BgRvARJ1BiJv8WPQW+rFG1GPw
	 EZBSxTn5B9tB7GM7zcUt2sJL4jusVQRyO6diq6VMO7ltbrpcr//3bvy32bOh8dHlW+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847412;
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
	bh=VXQRop5si/aWrG71uELB29SwjdQO61TztyiyoeX2MNk=;
	b=KJj1z/FGdtIDGERaAI8cy0Y0JZ5xMj8bJx3jm4lFpOr/rovgKB72qVyElE+Ojm37AGAv
	 f4xIRRd3ypxVGaJOZ5+35rTqCyKuNFlYOo8BqItq61jRAE1LPVIXyH+hw64ybQT+2bykL
	 mJDndT5e2tbJxWHkcs5SaV292Eh4F+lqJ0XjNXSY5k4Xg5Vb8yfNDCm1/tdFFnR1VReNb
	 e2g0mIMzEq1YY4/zVy0QvjZwYzbCl2hWChGcbJ22/t3aLie8/zHVuVsothg9K4Jue43eR
	 oo029YVa5hwuVGIBbhJFfrf1C8t1JZuhG4XVflVcrOkkQEId3xomjMXwUNRRFD0C/Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EokIfDQ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.69
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010069.outbound.protection.outlook.com [40.93.198.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F09606A31A;
	Mon, 21 Dec 2026 10:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EokIfDQ6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eeOQzjF/FdTbLBvODE4DaWH/2y0FmeHVRmjyShjAvdUt7erhBqgye0AuEbLCKL19Y7P+A4fawAPAtm78q8LEvKeeYBY5FCy+SEySkj5LQLtUNBFd5atbSV1XvxetCTAk20GtY9vKxY7BwwKOk8fa87jGmxBHcaPz8XsGmDRj796G2PkWGrhopz8bstNnD923IRLRTUhCMxtzujcS7f9FAgH4ZqbRWYKxDSwWpY6pOiNoSsCDtAmODLOn7jHVXjxN6NRnT3OkxKoo7cENIPXwuJoqDWdQQnGBYXNvhq3SNRuawIUSVVzyN+3OFHvXT6SzPIyW7kf+Y8e9U/xDMMW1GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VXQRop5si/aWrG71uELB29SwjdQO61TztyiyoeX2MNk=;
 b=d3IwaHeOxs6DX8QILcp7Fv/WrQ1sYHCOrtsCqbkPGd1O50RQf4uw085VX3LG8tSlQ0iWdtbnkmGTT9TmiKpGEvt9SaCp5K/MBcHsgRN0oKFgmOHyK5ZTSzvITLh2ovI020DcESwLp8XIAjo3ajPthY/CKP84o0h+/WLZ6fCeB0a8SAnlg/t7SaC7p+UXQVDYZXB70o+l7+F4b7NYU5CSJ+R2H8i5x0TOSXpRBnUcghE7r2MUaJ4GvKkY89sCZ06nlMgUXoNZmSqdF0ZQLhTklX+AvK6gcgF+hXO0Z+TBLEaqps4/hoMUW8BcQGPN05sdF+xIHNsuXk83GbbtPHohaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VXQRop5si/aWrG71uELB29SwjdQO61TztyiyoeX2MNk=;
 b=EokIfDQ69e9WnwIL74paFebxCYI0iA8hNkgNFvHzZPEBb2f2bDlcDmMuueFQGW+a7sOW6lR7dSLYSn9fuuz5g45AZgqF85dNbB41U2tSS2sqCmHtdEdNeBV3oecoLiP6r6YuobaqXRgIrOLrd528wz4wT8GMcfwG6txgUCQqop1l968BXLGl9WEy11FybJMzFRq6dfZtU8CTXCnrfLKq3FL+Fy5Q4eaU4MCTcEHxIoMuopNOCpegOLbQpnrKe/jhyomp/FmGYBuem7V+edwRqBbj5SvERr6Wd+aP9wRWhHIN1etbhV3k50RhqlF3HcwCkfqrybvgP4mTHPSr8sDv5w==
Received: from PH8P222CA0010.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:2d7::8)
 by CY8PR12MB7635.namprd12.prod.outlook.com (2603:10b6:930:9e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:03:28 +0000
Received: from BY1PEPF0002695C.namprd05.prod.outlook.com
 (2603:10b6:510:2d7:cafe::16) by PH8P222CA0010.outlook.office365.com
 (2603:10b6:510:2d7::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 10:03:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BY1PEPF0002695C.mail.protection.outlook.com (10.167.244.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 10:03:27 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:03:12 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:03:11 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 02:03:06 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alexei Starovoitov <ast@kernel.org>, Alice Mikityanska
	<alice.kernel@fastmail.im>, =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?=
	<bjorn@kernel.org>, <bpf@vger.kernel.org>, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>, Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jesper Dangaard Brouer <hawk@kernel.org>,
	"John Fastabend" <john.fastabend@gmail.com>, Leon Romanovsky
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Stanislav Fomichev <sdf@fomichev.me>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: XSK, Set the pool RXQ info when the RQ is activated
Date: Mon, 21 Dec 2026 12:02:52 +0200
Message-ID: <20261221100252.3190641-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695C:EE_|CY8PR12MB7635:EE_
X-MS-Office365-Filtering-Correlation-Id: 35fa7191-1e03-4c40-660d-08df5f49a8c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|7416014|23010399003|1800799024|56012099006|11063799006|5023799004|18002099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261009223027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	SBAnZluorDbGPhrkGc8l81yNUvURQVonfeUpmUJfV2uHJL3eaK46rdz+tPmNY9OaJ6z2jI4JWmmEXqZyCPjXP5jXPVXhZg7at5QzENlBm6OUo1M3D92zrQhAA3peqJkJ03oIvX1e2VAYlAGXXJCePGPiIgTzm9MTgwDlEfK2ioxV+5J3zcKm4NgMa2Wbp2mLwta615FeZdYzs3uIDKZ4FrYuBdqLwt2KymLljIy8Me+o6HAX+kfI4qpBcLg2SDsQD29iy6OOIJUVke+c/t2S+r9YTkjsuomchJPipDXxeJWcl5Ioi+IkzZKkKqjidv/XnfNJJfAN0dKI4JivglBMbwSwmRcCDgyOcVTeuV5Y2C22s6qC19yx2U4JDaTYsr/Lw5ztkUbyLR7Ki0P0RzlHhyhICQmpuCxD7DvWIrvZF4YRed+MICjh4j3HvILfxNPvI1DVw9cPsWzFxvE9Omwwrhv2p2PBjncofw9THTkuDg2c4+m7banarGsUr/op9t+Z04q7/5vV8bXhlnIE3GQOtBsUy/Xp0kZgI23bwwMFbBi7WKCwW0wW+9IT5G75uOHF94wMKM4TEp6hRk5ylwdwO9migQSWMeKL1Qv+sGd1OwworljKds6alUc4HYNyluYpETV0sAUuuNh+YQ6Zcs9MWb5nr/D+Tv8EuqbujlG+7gdmzj+054tXyEUrabFeRcCd1JPmGZYQ55HTtb/IXB+JhA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(7416014)(23010399003)(1800799024)(56012099006)(11063799006)(5023799004)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261009223027099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YhV/m8peDSPYI4XfmlRcivG1S8927YvVLvGNs+nPA+0VVnrkbbJOBB78iRQc6RjwuALYNxyR5u7Tt8quYlyVAdTrkJ7b9kj53ZohmDM2I2S78daVw8vAx2gfDtjWkYA3r32c4+L26qd+soaaqciyyAG1TsOZ335lDYO8mKUS9Zl1mAoNNmVG0QcMXi3UPEqqHBb65a6JUPLi99yEie9TmHHsNiCRkDf2gd7Ns7TAJOfR5u3AKM50zzFnc3/ho5mjVeSSRH+whNfsPPB96KFoi4kHOHT01vpBAvCYYjm6xIY/GvnGHNAIAOGgzbVJRaVyowufUbtH97FExRztb03KtxIk8zEIRGQbvbIZN9yggUV1oXAD6AjJvm0VVxM1+WcgZ5arVHY3tS+dwvMML1jWVNd/3iXbQu0ZeMvKHp1g6viwaqypk4YdsStWnt3JT0xf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:03:27.8156
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35fa7191-1e03-4c40-660d-08df5f49a8c4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7635

The XSK RQ points the buffers of its pool to its xdp_rxq_info when it
is created. On a channels switch, the new channels are created while
the old ones still run, so the pool is pointed to the new RQ while the
old RQ still receives on it. If the switch then fails, the new
channels are closed and freed, and the old RQ goes on receiving into
buffers whose rxq points to freed memory.

Point the pool to the RQ when the RQ is activated instead. A new RQ is
activated only after the old one stopped receiving, and is never
activated if the switch fails.

Found by an AI-assisted code review (Claude) of commit ff1ee9cc8993
("net/mlx5e: Fix XSK pool corruption when switching channels").

The use-after-free was reproduced on ConnectX-7 by making a channels
switch fail in a test build, with an AF_XDP socket receiving traffic,
and this patch was verified to fix it.

Fixes: 39d6443c8daf ("mlx5, xsk: Migrate to new MEM_TYPE_XSK_BUFF_POOL")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Nimrod Oren <noren@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c | 2 ++
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c      | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c b/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c
index 11500fd213a5..4cfdd8adb448 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c
@@ -179,6 +179,8 @@ void mlx5e_close_xsk(struct mlx5e_channel *c)
 
 void mlx5e_activate_xsk(struct mlx5e_channel *c)
 {
+	xsk_pool_set_rxq_info(c->xskrq.xsk_pool, &c->xskrq.xdp_rxq);
+
 	/* ICOSQ recovery deactivates RQs. Suspend the recovery to avoid
 	 * activating XSKRQ in the middle of recovery.
 	 */
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 30f1eaba06a1..6e6d3d38df3c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -999,7 +999,6 @@ static int mlx5e_alloc_rq(struct mlx5e_params *params,
 						 MEM_TYPE_XSK_BUFF_POOL, NULL);
 		if (err)
 			goto err_free_by_rq_type;
-		xsk_pool_set_rxq_info(rq->xsk_pool, &rq->xdp_rxq);
 	} else {
 		/* Create a page_pool and register it with rxq */
 		struct page_pool_params pp_params = { 0 };

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

