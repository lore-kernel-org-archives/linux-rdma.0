Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843991;
	b=UlT/O/1Nb6bIV7wXA1MCO5G9xGm21YziLK9OHBoIZ4UX8DuiDHlQWN68SMwCmR2AgM9u
	 lqyXvVxFkWtsfAHENRqYLW0HKKyLT0CegyAhBDtk0yyLAgmMcjvWk0kUcgnzIaEz7VoFR
	 aDOsFunTltJJDKlB2XP2gg+tVnbkIMWVpqkG5bR8bZGlzngb9nF5ygTZw1cqkx1pngNxY
	 XqVNKcLRXDPO4IPzAPFymvZtkqSmnpowVdlsLuDBTmNNJLl276ewQKUTo8Foe49GxuSXR
	 Mfk8PajW5KpoaPxR+BagCt0XDaMSjGf76GldnlJ+V54pIyq8ATCJY6JZ2tEBJA+hYxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843991;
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
	bh=eR+eJ2imTWZ+sKKJsm+QXFG/+6/tFHAxPxru8E9ukGw=;
	b=5EFSQ+dpP3iNWZrNeVVDU2FyAq7qGH7SlSwmTFWYtwKoHfGc0KJWSANCD79gAG7/zAkk
	 iCFqmRSXSQ3886XiMy2DvUEINHisLhez5h31+l1/+0z8BJ9VZKqudQpPoMx745uFFYCts
	 RGUozH98Icad9PiV7OHHql1XEVQquYE0ehvcnT4FIFxuz6g2nPSkrVxe1X3bK9OBiWnaL
	 tgOJgUUfSbO7QFFRBN9PYM/oPm0ahuGpoTIev1gC6UNJpZe4cXGa8hEic4BULI8wcvfJ1
	 +xJxx7yxMgx1KbXX+mPU319ge1VYAa3LMpmTeWjB1zm8pFWNk0IlSjbrwZO2MVErxMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZYBOr5Id;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.65
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011065.outbound.protection.outlook.com [52.101.57.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01076606A31A;
	Wed,  9 Dec 2026 19:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01076606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZYBOr5Id
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OagntU24l5uOYiiFJ5BIIlDycMX9ecjuumN7o2H6T/D6Qkhq5MI0hrypbMwDSARaLjgjuk5eC72Lv1t1Z3sKEp+B+EscXlHJx02Zt3GIowsre+Aiy0KdNbSXLbTa/CdSMWPqt4FJaF6/xPtTEj7IMpb+oT3qSfbjHOPcqboCm2VqyK/1EN05CyrcrFqyi7AqojEr1OWbAa8+b8Fp7OnLlk1I7TnfXqBhF9aJsWh2w2bJhkBW2i51fwoQCs5ETNSPgKq2LLyii5L+Ycj9z4h4ovvpc6StqJ6VJbDLyt3osYbTBAJTM3Vi44M+bNQgDoMZWiYDCgxIwtlZ9MpxzamFOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eR+eJ2imTWZ+sKKJsm+QXFG/+6/tFHAxPxru8E9ukGw=;
 b=zPEUjPRsQCoCx5Ya7uYMGm9xRIJJLisKHqOKRJIsIfaLAzFsMR2zGRVSHz+UJ//PlF6vYhPrdCYGBOfy6TI/aEnDSpwkrGyrG0W9U++KpkS93OCWoDqr09E3dBv8upxczQf25etV37jQDBNvCwhJb3dQ1km8WnsYgPKzn13Gd6AqjqPJD6He0CsTlV19UYLa9H4giBaCp4yeK8+HOEflBDcQPYo6En1JTW7VYC3RaE9P+dWUjQ2IgxLkquend+UdYuNzIXcc9WFo2bZBOngJ9guGJ1IlkiJz/FcJ7ANIijV7OaIC3tTvRNS325AHcukJFuePF1+vBrMnnDuod19WJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eR+eJ2imTWZ+sKKJsm+QXFG/+6/tFHAxPxru8E9ukGw=;
 b=ZYBOr5IdzDzS1kp+Vi7Y/6SnbywswFZb8kAhfd0buguoPo7YhDZtW2fnE/yToczzE4Rgp/Smk2nZeO9anNnVdOG3R6Epl0Ot5LkwTHjE9ASmoA4xRfzCKesalFvB/8OwMQsaklJEbHLth2iBSVpY2EQEM4rMBJOZx0Wdw55fq2CPjNMSqDkZTpkTZm1Lz0WY1oExUdldeecAr+AVnhGG+ZUZXR8vcLLif1zQ+r7JVlmpN6SVeMBZUHrc8GxzOn/H9LHLia+TQrc71qZt3JGEu6QE9kHhHago+/p4cu24rEF5TmT8fgJVG+14Waq4bZgNGE1WL3oeupwViD/QBFUbVQ==
Received: from MW4PR03CA0159.namprd03.prod.outlook.com (2603:10b6:303:8d::14)
 by SA1PR12MB999108.namprd12.prod.outlook.com (2603:10b6:806:4a2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:19:46 +0000
Received: from SJ5PEPF000001CA.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::80) by MW4PR03CA0159.outlook.office365.com
 (2603:10b6:303:8d::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:19:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001CA.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:19:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:19:20 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:19:20 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 9 Dec
 2026 11:19:15 -0800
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
Subject: [PATCH net V2 0/2] net/mlx5e: Fixes for the UMR posting of striding RQs
Date: Wed, 9 Dec 2026 21:19:06 +0200
Message-ID: <20261209191908.2204440-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CA:EE_|SA1PR12MB999108:EE_
X-MS-Office365-Filtering-Correlation-Id: 95edb592-73c3-4a2a-0383-08df56296236
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021123027099003|261021121427099003|18002099003|261102123227099003|56012099006|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	abzkvCnV4PTiHbNLPPoqlmSFV18SkqC9r6hw750re+Z6+vEK0TxwsSmtc+hgMoz80uouxy60lQr4wfsBckSZA3BJluQ9Eas5i4u8ymMAjj4PGrovbhu+rDSusL7oUx/+NStQFDu++R4yHXWvVUFEYrhTYya14jiPt7ioWmTWcWEiwOUF13IQ30tGyFbHwrqas1H2P6vAAstqQ8z5pN1plpQ7MogSo+bPZp7+cIOzGMUhOZMQyLW5VCCRPxpd2BS5dH9ovOgJwJ5e9GZuMDUk/A5hyXhobH7ui1wfZTQJGWA/ZJq1aIiomIlDdC2CPTltvsIeHW+ckGr4XM1HzHMhDlLjjUvQTZ3WcCWb8uyqqKj4sV/hFdCcqOApVtL3tsArIBf0HUXcwtzSsXvNBrTQ3xMVh9yLW/I4D3Aw6Kr+BC0VI5duhNa+qom9kljjZCwOGzVe/1gqVzje0XOltzmFuaEv94P/qsjaLWzPNHRC4T0xzzK2p88l7GK08Oq0Is+Ff41LtCLX/WA54vK+wENTYNPBJkRAm/3IVjJ/EKYAcM0rViYII4O08jn1Kfnxlc3JjW1JcRYBWrkJ+YLdGr6H7Ku+DtH6rlPPYYq0wXf6sEaNkPLdfl/KOu1cDaf109Y1KZLzQ4o+nxyi+2HOwbmrWyPRD8gcpXD4Z9RfrJKSSJa6NZyiIOOlctLNth0NIavMltBWTxMEYPqhi/lESDwdfA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	miCiScd0CHvvh5uPsHKqSs3ZbWjKumqFQRLoNMEVz8A7wkf3trmCdJDTZTBNQlcU+j+E6/BzJc7KA9tx8pIco7qdp2GEmhJk7XNP4CLDQVb0JY8lvBBi7I5J0aa3LvgiqF40c66uEzBaQDDdl20iU6ppalGGlmWKMYzn71fiHKiOLngU/2ayfcAad+rAZmkI+mQM8x+X2W9+sepOMyVb38v7y+xYs9Dt670a333Esa+Dg/KiRMB3TNKYbC+QgEIZZ3NIuiA3ExHqougLyqsFqZRl5K3U+m9a8iT8RBtkRNaBcSxuPzuFQzz+TH4cXtU91C9k/zCVducckFPP+Fnba9XEOHIbIwuohg85GbBXPnRab9EspQ/ykoMo/LDBri0e2wemwwocuxuvJaHtQ4jofaSE6RyVzwuVH7udshyO368lNBoZC3PP/R9IGD2+65rU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:19:45.1011
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 95edb592-73c3-4a2a-0383-08df56296236
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999108

Hi,

This series has two fixes for the refill of a striding RQ, which posts
a UMR WQE on the ICOSQ for every RX WQE.

Patch 1 fixes the size of the ICOSQ. UMR posting does not check for
room, so the ICOSQ must fit the UMR WQEs of the whole RQ and of the XSK
RQ, with the NOPs that pad them at page boundaries. The estimate of
that padding mixes WQEBBs and bytes, and comes out as no padding at
all.

Patch 2 fixes the count of the WQEs to post, which is kept in a u8. An
RQ of more than 256 WQEs is refilled only up to 255 of them. This is a
regression: before the commit in the Fixes tag, the refill went on
until the RQ was full.

Both issues were found by an LLM-assisted scan of the driver code,
and were then reproduced on hardware:

The overflow of patch 1 was reproduced on ConnectX-7 with an XDP
program and the smallest RX ring, in a test build that delays the ICOSQ
completions while both RQs refill, and the fix was verified there.

The bug of patch 2 was reproduced on ConnectX-7 with an RX ring of 8K
packets at MTU 9000: the RQ has 255 posted WQEs out of 512, and 511
with the fix. The results under traffic are in its commit message.

Regards,
Tariq

V2:
- Added patch 1. It fixes the ICOSQ size estimate that the Sashiko
  review of V1 pointed at [1].
- Patch 2: say that the blamed commit caused a regression (Paolo), and
  refer to patch 1 for the ICOSQ size.

[1]
https://lore.kernel.org/all/179630022795.3146.4180735893350917415@kernel.org/

V1:
https://lore.kernel.org/all/20261202121422.3422569-1-tariqt@nvidia.com/

Tariq Toukan (2):
  net/mlx5e: Fix the UMR padding estimate in the ICOSQ size
  net/mlx5e: Fix the missing WQE count of large striding RQs

 drivers/net/ethernet/mellanox/mlx5/core/en.h  |  6 ++--
 .../ethernet/mellanox/mlx5/core/en/params.c   | 32 ++++++++++++-------
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |  6 ++--
 3 files changed, 27 insertions(+), 17 deletions(-)


base-commit: 39938b43216c6b673630304413616042d6cced3f
-- 
2.44.0

