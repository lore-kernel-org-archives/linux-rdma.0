Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932708;
	b=duYOjLl/MQeNxiYZejMSo9VBxe5EC6j8aSevzj/xz8Gqgap3tsUN1TR9ZZPIxtbjOPzj
	 j0gsqfa8AMCcX+bykTaYsIy+fX7XeTngZb/QfbJAjpwzLUYIf9/dl0QiWkLWU3PWVkovY
	 7fktUbhYI70kT/7TDSnwvMA5YBtNWjlVGWe0VycTsQ8ltsxmQFGDHK2DC9kaUwZ4F3y/b
	 mdRnUShTfCc7FyKmX1ZLeB4DD+LCemf8NebbEeAw/B8/sJKhWAe+YnfTpyG4w3MvVMHCg
	 rY5NYEEp9L2gCW1+v7/p+iuQK8JlY7ggChBfOkdHoiMFrXg0HFp2B5u5YAeSX2N0PLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932708;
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
	bh=KZtptBiyt3DC56Al9pDpxHunQypzp0xmGr20M8lzzoY=;
	b=ZVw631cBwkpGO1fxnHCVjpL84eSDLwR4xSWFqWw4l0CO+D6/wr30TfmcPdKaoGFGG+k3
	 M3hrmLAV6Ddd0hLcqSZX4CSwUHjvyxMwqtXO6pkR09GpwkY7WOUtnB7OYXHiSIxMNAUBD
	 De9uqGnuspLJH0AIS2f+PvVYLuaNRzxLwy70i45c7sHc0o88NAFYhhTCI3l8MuyEteANa
	 YSZnikWai8Qhtnk7QBoSRNfm7xfQpTu54OE+KqFdeydvaYJYbaLok8Lsf9pO1xISQMoTL
	 3gtrFCLjfu5Fv5I0IVgPHfTkD39th0wHJjnlA/+CzYnkM1a+NKA1UUq0dmdkijgd3Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rYcxCr4G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.55
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010055.outbound.protection.outlook.com [52.101.201.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BCF606A31D;
	Thu, 10 Dec 2026 19:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7BCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rYcxCr4G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kwHt7eXYT9BQu8CC9PnRSORX76OCXTH+c4ZikLMvr7SH/kSlN/vYzOumTexEDl/GTqOfHub2I4jc//ku6ezhP76IYyS856ryVmW8rNvLhYHiInKCi6NbXHTuJXVKf8OzemP28ViGzfFDykrJHkLNATr7/+r1Ayl0+am4Df19tuLNUwh/iQAmqGMGiEo4OrlmVxhIwZ12J6JUzOs3oPfzj6om1WWwf1uT5pSFXEFNCVRwPND6hwfqhaQedxPjxEw8TNbuWmGxVO4cBXAFP1dBWAkahrf+vqqcNc8X9L6S5RFbYVh+5kc5nHr85qbqPhEq7s3QqhYpynG5zSUNJ6oAdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZtptBiyt3DC56Al9pDpxHunQypzp0xmGr20M8lzzoY=;
 b=YUbFjFARAwKJ2LRmRnZTHFFlSkiPmjVFy1nZWse0nXX/wYkgH/dlPHRR20XioEpepuaKDv2iquNwbslU3mgbsk0ocDntrPBub6Y2rbWa1fSMD3zkHLwPzF+ardYTjubWMaI3OPe4AW2yPtle2Fr3j9QLBa7ZRphQ190iNZt664NgelH6NcxwYk7uAWVLUiARsXjmAwoN2ZmubvcEZvtOVLFN1Ma+DnRmsK9Tb+TFepmSr9KHoLeveU/vMmZf/XgrEMVJwAm/PS4S+q4HX9r9tW0oovE+gjmfbZxC1q5aiBcmY5iv5u8E4ZeCtYSlN1tczudyyJGRtaQQq57qnZZkgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KZtptBiyt3DC56Al9pDpxHunQypzp0xmGr20M8lzzoY=;
 b=rYcxCr4GGnkZwPYZCQD19gcLAqM89QUTmh6Ia6SMtKRmyNzyGA4NVNL5pfTWPTMcT2W1WtoyTPdHnh2jhmmX0+pyh5dl28EZB1ccMUxrIbPevUwreqMiEw8LTTxLrX0F9SFAN5VeYezZ+Y+x2mhf8tmZs1k3SPCpv+RMZH4r1Y5sI2XYKoN2zKHLjFkNY8CYgORdZuw3gNhjeHDNATBbTWSkf2N5Ah+8cuZpTKFUuVCgSmIbyKCWECA3QTx5VoXK3a7VZopGKjhNFo0Jl3vk9ORfhAHA4E9zU8tUEuDAyBwy7AiY3ylb9mDDop+wj8SYpw6SWcRvgOHASTbAgklQVA==
Received: from PH8P222CA0008.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:2d7::24)
 by BL1PR12MB5922.namprd12.prod.outlook.com (2603:10b6:208:399::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:58:11 +0000
Received: from SJ1PEPF000037A2.namprd04.prod.outlook.com
 (2603:10b6:510:2d7:cafe::7d) by PH8P222CA0008.outlook.office365.com
 (2603:10b6:510:2d7::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:58:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037A2.mail.protection.outlook.com (10.167.244.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:58:10 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:57:44 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:57:44 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 10
 Dec 2026 11:57:36 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Alexei Lazar
	<alazar@nvidia.com>, <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Zahka <daniel.zahka@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>, open list
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linux-rdma@vger.kernel.org>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Mark Bloch <mbloch@nvidia.com>, "Narcisa
 Vasile" <narcisav.kernel@gmail.com>, Petr Machata <petrm@nvidia.com>, "Saeed
 Mahameed" <saeedm@nvidia.com>, Shuah Khan <shuah@kernel.org>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Stanislav Fomichev <sdf.kernel@gmail.com>,
	"Tariq Toukan" <tariqt@nvidia.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V6 RESEND 0/7] net/mlx5e: Add support for HW-GRO to PSP
Date: Thu, 10 Dec 2026 21:57:10 +0200
Message-ID: <20261210195717.2766996-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A2:EE_|BL1PR12MB5922:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ff7c8e7-07e5-4ae9-c5c2-08df56f7eaf5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|36860700016|376014|1800799024|23010399003|11063799006|6133799003|18002099003|3023799007|13003099007|261022105027099003|261028144727099003|261102124527099003|10067099003|56012099006|261021123027099003|261026121527099003|261021121427099003|261022075727099003|261021135927099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	GdiS1dZipthBHQhVtAKIKiH7lGsv/C5FYtzRacM+1d9mPWk5FYBVUi1z8jT61QqNeylKa1hhTQlhmd3D0ll56xcsE1U0e7zPQhCxXT3IQPeNvcsyN64e2kPg3JcCdwwbAv9m7hWs/s19ZNQT9IFaY04HAJJ3OqRiPZUppOtB6zqNrYCYmmP+OtC2JnCCXgz185Vnyjt62zJnyyZHsizU8LCZXYXFWwBBajGn7tTOAo7YfZpxy50QgnAGNs7gOowNXnr2RKiYiWExEc4J+B0Y8Y8I0u38V+NvD2m2UL+ZR8N16s9vcFcFkxH3AER1gCptUkKEkHGT26a/2smt9hNlel7gs6drs/7KsH0AwwZoUuy3eSiWigrO9hEeZHPRWpItwkEjyy+P6DLL+BJ5cYnedFVIY4ac60SDtMh5ZsP8JEm6xA/FTy2lT8FJtwxPcanLqkSHhYeuEAj42Uz2oU14Tq65R4TZApYtCfmbocXwG99QSfI3bVgG2N/uVlw0diE8b0MXRhIqIwEUgbb1AQuLR6iiUyPZFpSB3Ztt+vnUg6UC4QNOAmGzG7EGdwLIhPGUEIRN/E0+bRqXckdyVoS6E8IQgz39LGFndwPQFu6xV/L64sN+hKA2J43B12rx29inyPnWRa+DN+erfwOG27Py1HqkvffAyz4OXaUpuivx+Nq3J7p4E+OuDxHikRvPreWs5uqpCNb9xtbwjo1lgtT9fA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(36860700016)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(18002099003)(3023799007)(13003099007)(261022105027099003)(261028144727099003)(261102124527099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021135927099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	oexDi+e21WVASM1NB78Ze4klARbINsI+fhcyzHX2Ojrs5BUr1BarlbfAF6L5XDQPZhXLVDmxOLzrc9OldwNHoKDU7C8nZEPKwEDEnPjUS51hMbQyC0p7ap6flKYoBrNUkJQjxeoHvHOOq9GASyrAWN4Y1g/66ZgZmLIWkZMlwYdCRGh/J3Qfl0yvjByUSeumBlNUwti9BQBOQk6Q0Y0bRmIA7fFgBlTShM3IpfZGfO4m30OC8lXW7XbsA17/dCondJMyE4H/3SlXb9/36M1+Ja5f1zvPDO+lm/67Q3fVkk63NuAT8lQhJU8apnYOU0U2MwvGjU3a6gAP5nbPixPtW0/BJGDcy476LJh6d9QlqwFyaHGwRnV2bhoFHwdqKxkkht4U8K5BwbouSP3iGfjy7gd76kEAzwYff6DMvck3Q1/gUvCHr6Ss9ItnFTxG0PgZ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:58:10.8419
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ff7c8e7-07e5-4ae9-c5c2-08df56f7eaf5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5922

Hi,

Ingress PSP packets cannot be merged by the HW-GRO HW state machine
because they are not decapsulated and the current HW-GRO state machine
does not understand PSP.

This series decapsulates PSP packets in steering, which allows the
now-decapsulated PSP packets (== TCP) to go through HW-GRO and be
aggregated. The SPI and PSP version from the PSP header are handed off
to the driver in the CQE metadata fields. They are used to terminate the
HW-GRO session on mismatch, and are required to construct the skb
extension which is used higher up in the stack.

The series builds on part 1 [1], now in net-next.

kperf tests on a pair of CX7 NICs with 200Gbps link speed:

Streams        Gbps no HW-GRO             Gbps HW-GRO
1              28                         58
2              67                         102
4              136                        180
8              175                        183

Regards,
Tariq

Resending, due to an issue with the previous submission.

V6:
- Flush SHAMPO session on non-decapsulated PSP packets (Sashiko).
- Grouped PSP decap table rules into 2 flow groups (Sashiko).
- Disable LRO before enabling PSP in the PSP selftests (Sashiko).
- Addressed pylint issues.
- Dropped duplicate _require_version() from psp.py, used shared one.
- Reworded reason for IPv6 ext header test exclusion.

V5: https://lore.kernel.org/netdev/20261207203614.1309090-1-tariqt@nvidia.com/
- Split the series into 2, this is the 2nd part.
- Always decapsulate PSP packets with no extensions.
- Reworded MACsec <-> TC mutual exclusion patch to say RX (Sashiko).
- Added the reformat flag to the decap FT (Sashiko).
- Logged extra error messages on various steering failures (Sashiko).
- Reordered PSP config before TIR refresh (Sashiko).
- Use __attribute__((packed)) instead of __packed in gro.c (Daniel,
  Sashiko).
- Clarified documentation for psp_ver_diff test (Sashiko).
- Documented --psp-assoc better (Sashiko).
- Readded the ip_csum test after fixing gro.c (Daniel).
- Readded the tcp_csum test after checking (Daniel).
- Readded the fragmentation tests (Jakub).
- Moved the new test to drivers/net up from drivers/net/hw/ (Jakub).
- Made OpenSSL a build dependency of gro instead of hiding the PSP tests
  (Jakub).
- Remove spurious check from psp_ver_diff test (Daniel).
- Removed gro test duplication, used the gro generator (Jakub).

V4: https://lore.kernel.org/netdev/20260908065244.3799142-1-tariqt@nvidia.com/
- Removed dead mlx5_esw_lock() (Daniel).
- Rebased on top of f225a7317c18 ("selftests: drv-net: split gro.py into one test per coalescing mode") (Daniel).
- Dropped the gro_lib.py extraction, made obsolete by above change.
- Fixed some typos (Aleksandr).
- Added CONFIG_INET_PSP=y to the test config (Daniel).

V3:
https://lore.kernel.org/netdev/20260903085215.3691657-1-tariqt@nvidia.com/
- Cleared fs->decap_enabled on config down (Daniel).
- Made decap support optional (don't fail device reconfig on errors).
- Used bitfield ops for accel protos & psp ver (Daniel).
- Renamed psp_responder off -> len (Jakub).
- Dedicated HW GRO PSP test (Jakub).
- Extended HW GRO test coverage (Jakub).

V2:
https://lore.kernel.org/netdev/20260804083535.2946459-1-tariqt@nvidia.com/
- Use XFail in patch 13 (Jakub).

V1:
https://lore.kernel.org/all/20260730091756.2543777-1-tariqt@nvidia.com/

[1] https://lore.kernel.org/netdev/20261129120331.1910180-1-tariqt@nvidia.com/

Change-Id: Ib52fd4bfc205ea2e4da47e07a54cc0b727cc225a

Cosmin Ratiu (6):
  net/mlx5e: psp: Handle HW-decapsulated RX PSP packets
  net/mlx5e: SHAMPO: Flush session on PSP mismatch
  net/mlx5e: psp: Decapsulate RX PSP packets in HW
  selftests: drv-net: psp: Extract shared helpers into psp_lib.py
  selftests: net: gro: Add PSP encapsulation and encryption
  selftests: drv-net: Add PSP HW-GRO conformance tests

Tariq Toukan (1):
  net/mlx5e: SHAMPO: Check the decrypted state for all protocols

 .../net/ethernet/mellanox/mlx5/core/en/fs.h   |   1 +
 .../mellanox/mlx5/core/en_accel/en_accel.h    |  18 +-
 .../mellanox/mlx5/core/en_accel/flow_tag.h    |   8 +-
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   |  28 +-
 .../mellanox/mlx5/core/en_accel/psp.c         | 307 ++++++++++++++-
 .../mellanox/mlx5/core/en_accel/psp.h         |  11 +
 .../mellanox/mlx5/core/en_accel/psp_rxtx.c    |  22 +-
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h    |  51 ++-
 .../net/ethernet/mellanox/mlx5/core/en_main.c |   5 +
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   9 +-
 tools/testing/selftests/drivers/net/Makefile  |   2 +
 .../testing/selftests/drivers/net/gro_lib.py  |  19 +-
 tools/testing/selftests/drivers/net/psp.py    | 141 +++----
 .../testing/selftests/drivers/net/psp_gro.py  | 130 +++++++
 .../testing/selftests/drivers/net/psp_lib.py  |  75 ++++
 tools/testing/selftests/net/lib/Makefile      |   6 +
 tools/testing/selftests/net/lib/gro.c         | 367 +++++++++++++++++-
 17 files changed, 1058 insertions(+), 142 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/psp_gro.py
 create mode 100644 tools/testing/selftests/drivers/net/psp_lib.py


base-commit: 9bdf19a2c2479b79c9d11a5390d793f57287cd12
-- 
2.44.0

