Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844000;
	b=R4aYiHs+WHxaEeLyXCN3Q6TrYsNh4JES+5gmDk2iYWe2kAkagfzoXe7yoOyuI5rJ4Gu/
	 HNVAIDD65A2e37YYTrcTcAbXbmigq6Jmw87d7ptxwue4emupBeQPB8Q9VaZqMT/c7+lYI
	 RWVPAQBM4olD/Bh1Zff/+jUAIsLSEFh8QMPH6vcGm3l6sb76NJ93EX3c1/1/BsgayXRHK
	 1l+lRn9A9+w27VULFViZ4Xr+hj45qaullhKZJImr8TjZG/Amz9N0ew+WtZydR8jHMdD3a
	 r02yCSm7pG98OmbOehdyYF4Thto6zJf2jJcGhHPDbNX7E8GhS8hox9oZFzVAhvQQVww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844000;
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
	bh=E1vtHnrOmYuNOj/j26k1dt+Inpl90Lq0ZAQhZ4YPDBo=;
	b=qm/qQpXtd2b2c/d2vmIaT4XxVRZi3Jjt2uXDaXnQShmCMRp1ad3tKU4L5OqCPF0h70LR
	 fqMbIgfBcMyMx7fy82HOVmJRHxJcewlcMSbmugsoz7q5z27FHpCYa5XoGZ/nOZ4t8RmSf
	 10FRIC6aySfiaJvinq0Phy1zaAr5LcKFgwmgYyj7jQZNXVkg4pr7tcHFrtc763K3p9meH
	 1gWfJh/BcLgysWIYtF9khNpRRD8xDzaXcIFoFThf8SkBe/kLuOcshh1mtpmjD0yeES0k6
	 etBaflLTGGcIjL0hWQrKVNNEhtAkua1IEZf0TmW2O0co0zbQvVZWaFeSw8X8DY4C7kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uUOkzUnO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F23606A31A;
	Wed,  9 Dec 2026 19:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uUOkzUnO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FVcUpFXeA3/xUuv/0TZc+V2UdB171T4fwMU7R9S4pOrJQ5c3sqaNDt1KBPFoydmf6LoTdPmMToum/zw6u+c/CCguAM5NRvnYdeMFwLdQW3YJR0e5M7v8jzV/5yqur9GBYzVONuhrlLWHnoypeQNPbgG1HNzewD7A+EJx+uGOziTEfX8lqMWGIsy1uqTGHAO+UsDvfJ0U1xtTzekl2bqgHGm41B7ZPhpplLcR4pU3POMxKDDDkpMubBNpZrPvp3NH3dfRxa4ubgS9D4gl1N0bD/OdR1c4tds8AqLkKXeHacBFHGMAJdIjujgzSSyoGFnRMB2miiQirsVCCQTGDvS7iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E1vtHnrOmYuNOj/j26k1dt+Inpl90Lq0ZAQhZ4YPDBo=;
 b=DmhAYEs7BLX1fjkdFchczUcHX14rmmogJSSiWFnS9wk0OJQ/qrSoAjWzazmUzF+kHJDqzvtZ1h8oDIIjYLo6SoG/ueyWsFdWmElFo31EEzgFX8+tmqiLsuxyZnlJOco4xXlA9R3u/bC/LbNkINLuFROTRbYv9Ipu30NoC22F/lGgLmu9AK2m94yTpAKlD2S9vV3O7/zR0RwhzBI9QZ9cdsQkwvFWUIV0NeceokHzKkaNoXcF53vT9QkoqGjYWmXoVJsOOFgLtKvwa/fesiRPLSQ0/7doDllXCiisfppMwYOpM1EcB333GufQsOAUFd1ibG4Nn7OeemwNApfparlKGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E1vtHnrOmYuNOj/j26k1dt+Inpl90Lq0ZAQhZ4YPDBo=;
 b=uUOkzUnOOeosPWMzlNm6mAHuvSdDqNbHhY0w0iVyIYtmZkJul/I0eI+w8+70Ikt6bHg6QdOIvA4pl7P4Ri4rrTKNmw249nWUJo7/pDnffi+f/nEQ+/8bHge5SnUmwtEumOlYSD3TZLGYgNPpeNwmty+wH+YpM6ZpHceCA5kvUHcXE8uPiyCvciTF05H1+vf6jkNhBFafnYmSNdIDCE9eHLkOMQSkGjoznksIWjuOqzqafWFbESndEKqTARcKyebVZp2gd5rnjuZ2WiJfyvAyF/p++s9oGsOsxUh7bZrhfKCbSVVs4FcX1C2RvQckI5lMgFACndiMCGtd/mqdQ4kvZQ==
Received: from MW4PR03CA0180.namprd03.prod.outlook.com (2603:10b6:303:8d::35)
 by DS4PR12MB464383.namprd12.prod.outlook.com (2603:10b6:8:506::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:19:54 +0000
Received: from SJ5PEPF000001CA.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::90) by MW4PR03CA0180.outlook.office365.com
 (2603:10b6:303:8d::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:19:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001CA.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:19:54 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:19:31 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:19:30 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 9 Dec
 2026 11:19:25 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alice Mikityanska <alice.kernel@fastmail.im>, Cosmin Ratiu
	<cratiu@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman
	<gal@nvidia.com>, Jiabin Deng <dengjiabin2023@gmail.com>, Leon Romanovsky
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@mellanox.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@mellanox.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net V2 2/2] net/mlx5e: Fix the missing WQE count of large striding RQs
Date: Wed, 9 Dec 2026 21:19:08 +0200
Message-ID: <20261209191908.2204440-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261209191908.2204440-1-tariqt@nvidia.com>
References: <20261209191908.2204440-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CA:EE_|DS4PR12MB464383:EE_
X-MS-Office365-Filtering-Correlation-Id: 5eefa7f4-3800-4dea-3f96-08df562967d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|22082099003|18002099003|56012099006|261026140227099003|261028144727099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Hs4NyKEqdJZrM0Wj4qkqNAAQB5edhy/2KPCZYkUCUIeoRaaPeDo2Fcp88BnXVUuEprMycvMYWlai6P16OT+FxsjkbWU5v3iLgBtItc3jTPnpABX01XJXCbR72uImQ7pSBbW64Dtuln+W/bop6D25Enoe5i+IawYs+D4Xx0Cs+ONm92uphxtBBmafDPjFjpHC1jKInfjt4goCqoAZ9hMY9zFS7qAre1n2MNecDWKApGVPI5cL1Qdx4WcEjFrGgHf2UL0mLa2MeHf/L7ZUB3xWCjBhyH7SLV079EyNKJs9ub7Bn3wM3jzf+Q9x6J+UnjbuNx78t14q3U+HqAgNYyIGpyd9XFilfGzAtpGPCicWLCxHjg6wt0Pk8cP4UKM9dfnfwCyW6bg+/Uve/RNrEzBMQExLcq2v8lIZjxT48h8qWd5Bnt3hNoUJiQUVOz8rj4Jo1waLWmhMHJFgFGgmYgkiYidMf0SZejArpqJ0/dB0SVAN9YfzBUJQE30Dg9mapceNesOjD7bjaM+8pMi6CEQTdJDbpr0CPeAZ3X5h/EVddnKQi6lagfGifQhF7NjLO/MAWpqo27e202k1Ph7GrkJKBDGdJhYSJqI/gRH89t6atQlpF78mPBhBLCCaacKsws4UoDIKjD2Bue9ra84JZQtAlI9ZeACakaj67Bm2nBy7eQjdmJ87yqjkeppGSxBGnjFP/WQ7ghkYfh2BeosYvKB/aw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(56012099006)(261026140227099003)(261028144727099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	99TMtnv7Z/3tbfju5f7tK6xcLRb2fvER9lM71/PCyHa5LD27+iYBIZ4pCo8Jxws4Ye0nEUl1LYBNFOa9y7bPa/sMUhDiV4ebCnP0Do2kO4ordZuakPAWgaiCFz4VBEi76OriIs0fSkEKimt+0kn36NqK0sFAL4kGbq9wWWSvKqmMS5qbRdbq+kqo8aV6CIjgHkEK892Slj0EN/RWvp6RXp2RuI//AX7tQO4Ff9KN/3/en9R/zGtn9fQs7knYivfkrnW/7igiy1JIVvLGF5Ei6gpvNYGjvxm35GKq1a86q9nI8yRMqyWY1k/zLekqUoZ1LBAkv3DAP2GYIGkHYYpQhznxay30gW+8HaLMRPuPiO1ldwz/RVlzRrXS2Ah/MBkKUDB/iMpvX+A8l0rFwXhUWwpH2iBU44jMlDivnecDrMQPWFmUdlFPO0yJ6npc55fK
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:19:54.5125
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5eefa7f4-3800-4dea-3f96-08df562967d2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB464383

mlx5e_post_rx_mpwqes() counts the WQEs to post in a u8, and the RQ
keeps its in-flight UMR counters in u8 fields:

	missing = mlx5_wq_ll_missing(wq) - rq->mpwqe.umr_in_progress;

A striding RQ can have more than 256 WQEs. Its size is set in packets
of up to the MTU, up to 8K of them, and a WQE holds fewer such packets
as the MTU grows: with 4K pages and an MTU of 9000, a WQE holds 16 of
them, so a ring of 8K packets takes 512 WQEs. An XSK RQ can exceed 256
WQEs at any MTU: a WQE holds only 8 or 16 frames of an unaligned UMEM
whose frame size is not a power of two, so a ring of 8K frames takes
up to 1024 WQEs.

The first refill of such an RQ computes 511 missing WQEs, truncates
that to 255 and posts them. From then on, the missing count is 256
plus the WQEs consumed since, which truncates to only the consumed
ones, so each refill tops the RQ up to 255 WQEs again and never above.
The RQ uses at most half of the ring that was configured, and drops
bursts that the full ring would absorb.

This is a regression of the commit in the Fixes tag. Before it, the
refill posted a single WQE at a time and went on until the RQ was
full.

Widen the missing count, the loop counter and the UMR counters to u16,
which fits any RQ size. The counters take part of an existing hole, so
struct mlx5e_rq keeps its size. The ICOSQ is sized for the UMR WQEs of
the whole RQ, and with the previous patch for their padding as well,
so posting them in one refill fits.

Results on ConnectX-7 with an RX ring of 8K packets, at MTU 9000 for
the regular RQ. Before this patch that ring behaves as one of 4K
packets, and the XSK one as one of 2K frames.

                                          Before      After
  Posted WQEs per RQ                         255        511
  Largest UDP burst with no drops
    9000-byte packets                      9,000     19,000
    1500-byte packets                     50,000    100,000
  Longest NAPI period with no drops        20 ms      45 ms
  TCP incast, 200 rounds
    Dropped packets                       22,313          0
    Retransmitted segments                20,515        435
    Rounds over 200 ms                        42          0
    Longest round                         284 ms      53 ms
  XSK RQ, MTU 1500, 3072-byte frames
    Posted WQEs                              255       1023
    Largest UDP burst with no drops        2,000      8,000

The UDP bursts are of a single flow, and the drops are counted by
rx_out_of_buffer. The NAPI period is gro_flush_timeout, with
napi_defer_hard_irqs set, under a 21.7 Gb/s stream of 9000-byte
packets. In the TCP test, 192 connections on one RX queue send 1MB
each at the same time. The XSK frames are of an unaligned UMEM.

Fixes: fd9b4be8002c ("net/mlx5e: RX, Support multiple outstanding UMR posts")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en.h    | 6 +++---
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en.h b/drivers/net/ethernet/mellanox/mlx5/core/en.h
index a3945195f454..a794c178a571 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en.h
@@ -687,9 +687,9 @@ struct mlx5e_rq {
 			u16                    num_strides;
 			u16                    actual_wq_head;
 			u8                     log_stride_sz;
-			u8                     umr_in_progress;
-			u8                     umr_last_bulk;
-			u8                     umr_completed;
+			u16                    umr_in_progress;
+			u16                    umr_last_bulk;
+			u16                    umr_completed;
 			u8                     min_wqe_bulk;
 			u8                     page_shift;
 			u8                     pages_per_wqe;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 3f6b11da486b..34418e41bd06 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -626,7 +626,7 @@ mlx5e_free_rx_mpwqe(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi)
 	}
 }
 
-static void mlx5e_post_rx_mpwqe(struct mlx5e_rq *rq, u8 n)
+static void mlx5e_post_rx_mpwqe(struct mlx5e_rq *rq, u16 n)
 {
 	struct mlx5_wq_ll *wq = &rq->mpwqe.wq;
 
@@ -938,11 +938,11 @@ static void mlx5e_reclaim_mpwqe_pages(struct mlx5e_rq *rq, int head,
 INDIRECT_CALLABLE_SCOPE bool mlx5e_post_rx_mpwqes(struct mlx5e_rq *rq)
 {
 	struct mlx5_wq_ll *wq = &rq->mpwqe.wq;
-	u8  umr_completed = rq->mpwqe.umr_completed;
+	u16 umr_completed = rq->mpwqe.umr_completed;
 	struct mlx5e_icosq *sq = rq->icosq;
 	bool reclaimed = false;
 	int alloc_err = 0;
-	u8  missing, i;
+	u16 missing, i;
 	u16 head;
 
 	if (unlikely(!test_bit(MLX5E_RQ_STATE_ENABLED, &rq->state)))
-- 
2.44.0

