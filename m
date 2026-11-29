Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951662;
	b=KqXI1lD5TfBXEkEyGcwUOoPqMmUv07LO092tN0kgRoEEcW6XZpar2+oHGiAYYjpmVUxY
	 9Jeb3AiT7oUzZVotKK9O+i1qxhIJcI+9Sx1Lta5asekslrdUtdLBYd0rVAEIaDpPBkqnH
	 peypP7csZtSXsRutr1cT+Sc/GaRWEgbJrIwodbsoibrN1vk5lcdSLWxXpNqTalWwt7GgL
	 n27LatATs4FFgyTiyxSnl3ChR43FL7FQPbEz4l2XbtAdyemOAxW3hHJ+WPkywrj18JkOv
	 oAGBPCq4097DGkxMQ0C4LKF/VdjPPiDrKUiXaCUwdR75kgg7LFnstC39X8b0G1cv6gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951662;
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
	bh=dCkMjKOb8Oyyean9tInqK6AjANrYi33wXOsWYgJYta8=;
	b=YrtyqKseoy79KaBAqgYtv0nBrAQ4JzSDj7VHPzOVdJfCqeduSxSqosprj7LjBzKUvhAj
	 9U5Xp9fZOkKzYMMOoQX2hxoFrWCEMbkQzFD3WMhXT81GpYN8J7f64tOimA94bBJXwTe15
	 PcV05dNAi5/xpsD5fv4ECnNdUgFM3kvRX5qan0vB9P/AQ/CwrnHZN+AHiYBuWRVj4KGzs
	 BItXfygEBiFasfDRCIsRtxoyjSIUyYVQw5PWxAa4HopuMHOCR0ni1Q226NcCaRXznIjRe
	 jyrV2Qds9jgnUyBT9ia39sF+pvLGgV0SGk0d6Z8hOJ3Z3S8fYl6FF3e6rfXy7RMJfWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NcI+jn9s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.66
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010066.outbound.protection.outlook.com [52.101.201.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307EE606A31C;
	Sun, 29 Nov 2026 11:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NcI+jn9s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qzOPg6OxPeMJiXt/leW0Ry+8iqqvBR07XDFk844ftKbyEJLkdiVIGW4hdJuV+Y/cZ6UXEjcvHaOfmQMMBIj5EYOAvC+8Ad1nMgEBVWk9p7xoIofHbHpgZXOInHyWEq5o4e5f25zRt4h37EGn254T+ViVoWC4Vbs2s9OP5qu8+rMpSViJ5r+WLeCxtQBI+k4dEqfSfjbU+m9ODakzKMBC5s1nBFatgGjuFqj/wGsM3YhXTy7pzwZAG3cUfLge2a5EL6aG0zN9eK1+NgGRkb29zgSwq6L1iL2ofGQnjVDPG6rSAo85kKVzQE1oRdW/WZEnP0nG2+sXBtdIhyp/6dqcrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dCkMjKOb8Oyyean9tInqK6AjANrYi33wXOsWYgJYta8=;
 b=lyaO83Ft83GRyTdSrh4Y2GpmGS8HipBvgYskiMjzqu68l4ZO8aiug84p+277rZpmQaTx+Sknyk/t4nf5QzGzaoXfzNDnyic/VmYgza0vSxbT5pmapga2OXe4ijUp56xWX2JpAAY+k4UixQ1lKxLR/Lln5D5n/4Vv0OW/kbXF095JnYqs28qlf7I9kBecf9/Bk8V2wrZeAu/+ioMGP6tamSj1IevI0UrVR+fUPW6KzrArJfPKSo+Gs8niGfoeFDTjueSY2H7q6dxT3KhdKbH/IpPCpDwOPAlfpZShrZDP6AMtBdXSotVKTMbHRBAfMyWLb1iMBmF3u9bopZk6T2n3KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dCkMjKOb8Oyyean9tInqK6AjANrYi33wXOsWYgJYta8=;
 b=NcI+jn9sjBTTB8Ejvi5aZB3wyCELKhHm/1ShwK505aQR++tGKi8EqgP4M0vdBkrh18ZhgVFK72O1UlyAf7kudLwmXaljt7E3dKkQ+AZX0MFrmT1h0aGqaNWW5SLa0o92IjsZODyLOpW+Y9vImxG58HhBkIApySST7EExas4TV3+uzJlbNNL9xtOoZHxbb3nSBJ6L0yRGtijzGnfCMbmu9Bi4zfvYivTDfG7u+xpwimmNCVaMc4sNviGZBe9jQK1dB4ftPcgEe3fINy02Q6CLwEKtEsAXnSeO/vh99bShdx4zrP8KjGw3CkMELrRCV6iVghalk59fXyDtCKaq/Amphw==
Received: from PH7P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:326::13)
 by CH1PR12MB9623.namprd12.prod.outlook.com (2603:10b6:610:2b3::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Sun, 29 Nov
 2026 11:27:37 +0000
Received: from CY7PEPF000000EF.namprd04.prod.outlook.com
 (2603:10b6:510:326:cafe::2e) by PH7P220CA0007.outlook.office365.com
 (2603:10b6:510:326::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 11:27:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY7PEPF000000EF.mail.protection.outlook.com (10.167.247.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 11:27:36 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 03:27:23 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 03:27:23 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 03:27:19 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drori
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 0/2] net/mlx5: Speed up device teardown by avoiding RCU grace periods
Date: Sun, 29 Nov 2026 13:27:04 +0200
Message-ID: <20261129112706.1797994-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EF:EE_|CH1PR12MB9623:EE_
X-MS-Office365-Filtering-Correlation-Id: f2d56d0d-5c32-4e3d-a830-08df4e0bc4ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|261009223027099003|18002099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|56012099006|10067099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	xnzCw/5zCKQxUr33TKi2VMhCbGQujGwBEzxZUwu3FwVXOcU9UQFMMnb3f0QE/ybBt73MdUr9HnDQCwW9Z96LrhQyUpbzKLXDREUxM9Ig3axJhdMxL+QYUXSyPfgucIhPhI+u95eBek/NjAd0rXKY3RBdxXe7qlieqBX6Jv/LlfYXBmo7rU3krJTLB8WIQQTI7eTlULVKXd1M3EGNfBPiZGvTB0WUBJB061oJDuTm0JaLrU0N7OgQCenaj+giaGnSptlm0MMXG4787ciNocTgqcGRC4BjGjqfWPvCIdF8Xt/Fz3FFU89PdjRbWqI+t4vM+75zfp0DnBvVulLaUh5U2xXU6CYz8jUpsFjZMbvXWt652ooXqPyTbBK47Cu6QpjQRkIavQJSufVqJZPTarpC+V3oqkIuaqhKMgA5ml+Y3l3PRwPJ6YqHYuV7We6yWjfBbyyV7MZDmtXvJWNfzoyzNLsNFchiFh+2HQGhtliCnJVBF9R8SgsPTtBvYQKAJZRq2dPmXeQEekdG4cPCSFh6iQNnwWw19fd8/9ccF4d3J99vmrOeRzpitt2qeHO7qi05Q8sGrQaUWfqWVj2LzUAGXCUJI17qxGN+yR7kQy6ugs0TBOZSAtyyxL4P8EXTFwcrmwh3JOfsJxXykmvnEbL5O22MbL2/gRDLw8uVfAUOlq/k6/73T02fRpJTNcLVSIA3qicp6T8UoNv3CUWP5aFEgA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(261009223027099003)(18002099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(56012099006)(10067099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HtW3xb6onlaABlfI2s3DbVUB6dVPxhr4+jE5tt1FYEgnAQaXvXZaIDmxz3psjxWS0avh/FTWixNbLWbw+LJXIFla6eGp+2okte46lFKHLpVgqI4MqkQOeE0rCjdME2++jM6Lb8onqYQ5OW4RL+tu15mIg0aj6ve/JyZ9IT2uAI9TTTmv1dArRzW3ovaeH69GALPvq9YZFRHff5A3NiAu/CONW4bi5Cg8Gjg+1pMGoEEDIGe8IkEittWckXkefQbtPaV5XmnYL9wGWRgtQbA85VLqz3+gLBU24O6uRSyVkMkKcvFsgsZG4BsQ8UlzPSO80dvQtsiG5EEA/1aKOVS/6DbVAZ7L+8obpby3j+kevq8+j3XGjCKf5FMyf/y4nUJm0SmgKAsIXSPelNrlfLBYh1ETAzOsPSaWHFjbZ95XQsGCjK+ewlyWB7R8lg6lPzTS
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 11:27:36.2188
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f2d56d0d-5c32-4e3d-a830-08df4e0bc4ca
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000EF.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9623

Hi,

This series by Carolina reduces the time it takes to tear down an mlx5
device, which is dominated by repeated waits for RCU grace periods
during notifier unregistration.

EQ teardown unregisters IRQ notifiers one by one, and the core event
handling registers 18 separate EQ notifiers that are unregistered
individually in mlx5_events_stop(). Each unregister waits for an RCU
grace period, which adds significant latency when destroying multiple
EQs and when stopping the device.

Patch 1 switches the IRQ notifier chain to a raw notifier chain
protected by a spinlock for updates. Since the chain is walked only by
the handler of the same IRQ, synchronize_irq() after unlinking a
notifier is enough to ensure no handler still uses it, so no RCU grace
period is needed per unregister.

Patch 2 replaces the 18 per-event-type EQ notifiers registered by
mlx5_events_start() with a single NOTIFY_ANY notifier that dispatches
the events by type, so mlx5_events_stop() waits for one grace period
instead of 18.

Measured on "rmmod mlx5_ib mlx5_dpll mlx5_fwctl mlx5_core", with
rcu_expedited=0, two PFs and 72 channels per PF, patch 1 reduces the
time from 6.316 s to 4.287 s (239 to 89 synchronize_rcu() calls), and
patch 2 further reduces it to 3.878 s.

Regards,
Tariq

Carolina Jubran (2):
  net/mlx5: Avoid RCU synchronization when detaching IRQ notifiers
  net/mlx5: Use a single EQ notifier for core events

 .../net/ethernet/mellanox/mlx5/core/events.c  | 78 ++++++++++---------
 .../net/ethernet/mellanox/mlx5/core/pci_irq.c | 28 +++++--
 2 files changed, 64 insertions(+), 42 deletions(-)


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.44.0

