Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829774;
	b=XxG1yceYXaKnGEft5DHEHoM0iz6xs4ILSZ8Df2yz0alEr/qbKGSHh/DS3RFgQ3P7SqlC
	 Jh3SxdbMmNZhk9VHDFtQmXQxhrvp5XOgkJz+VZkvO5zHLlPgMGKTfq6EpOcpKZT72u2bW
	 h0owfSXcEEAeEJpKPxeg9xB18ipaPDZSs0msBTp9BpciuIrvzSn50U06a8AYGbqtnqXCP
	 CI6OZVfxl2rSfCBiWKKxeCJgLWEn2/AaZpCP5rMCPUzR8Ael6giw57D9SEyrxKrlIWC2J
	 VtDL6lhlbKguo1bnPEvBTJYYMaf2R6X5QFAmw8jDxkjpZDmYOGSY8NwjcUQxBJwxXQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829774;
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
	bh=Bj4bBNohadsgpjtjhl6pFOJFqOKtooRjdae7UBm2mDs=;
	b=pETt9REKSq4DEq/1LpzEBHgxoCYxRKi4Z3HBXohuVpmvFV+TBuuJ5puTUtLdkVCh6uOf
	 mt6SaZm8KKg+GE/tbFSpSnzHKqS7ad65fVkMPipdNuDolDgXc77gfA0/LI/2HdIRm32NC
	 J7Y0ocn1u9iYfs6AGickbfuAOl0fDjKJuSoIaC4mJYYgxR5a+ToPshK00/LwzQ7JgZpSP
	 m7HKSxvay0GMJ/cERgcjj+KZCoSzWoEc0nRRIiA8vosGSw/u6QpMNaHjTdoFfxK2e1A0d
	 xViYx92yxzOSO3b5rcz5reYFVnBg8bdl7k29+YRhEMNFoIi/5C+gjfm1BZ+8Zew/SFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AUdB6aSy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.50
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010050.outbound.protection.outlook.com [52.101.61.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4964606A31D;
	Wed,  9 Dec 2026 15:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4964606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AUdB6aSy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cy2NALpA7mf8MminG7xs8vdItE4esrN59OGat35tMmozXKSTGXCpB+oSMy/hY41vkxr5WJBQP7QcBGnc7nuNFCmyuw0sUY4SIZ1DrrQxpB+wZKTyrSQ2EaKi3SVaGRHXgsYNRmrkuUCrNkHtxKZMOmSGWBfHG296fFURVMQdAaPMMhl8mEMUdYf5KH24Pv0FjTJFFspHAeXSs0zi7uv1Jo3Q/b0TAzSVlMJ5ZkZgdlzVILbZT9AI8hMyByOXHYB5fPpRW8EibWKCqo9c8Z8JCBIxMVdsn90LORx57mG4Da4ny/V1bU/CIs9eZWlAKxR9Wuf1f9FqC72Yo6UKY+rCQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bj4bBNohadsgpjtjhl6pFOJFqOKtooRjdae7UBm2mDs=;
 b=A8RetDbRi01g6DNVHNpC5jJ8mCTLe/x/o5M05mOjNBSW22VZlOWiYC6zxZ/Oob5vzi4qNFqIdu0Fjb0dkOk6zeQJuI1kkq/rpSm6rx0VjXWkQtsP/r+iJu34m11Lvtt8lOt0Ael+dbGAk7LJ51zku5nXvoVqiLWsFnwtd7HUaasYltmWUMKDXqEHMWqGBf+AGUM2VjqSFV15RFYvh60/r95EEeL41w0APBi3ohENmxeLOAtNoTiC9Y8QR9H/TTZ/aVKkfbcCm2AerrPZ22sQ59M3HvzfomnGdA2qiVGsZfRC86kc2uNG2v2PVrGPWjHPk3oU4XrnYfl4AJ9g8SAwVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bj4bBNohadsgpjtjhl6pFOJFqOKtooRjdae7UBm2mDs=;
 b=AUdB6aSyqxNcjd9MvXfxD/d9YTifJMjV93EERewNuISm3Q3nlmeTlVO/WqzCw00hkEru5c2Iyy9RGpUgVrViSFsLBaz+Bs6nFB0V5d5WMI/7tvUWqe9XIpIqKEfiAgqU842CJZ2ZcgcVYzaymd3YlsiT32SdpRw9K+lUwg4pr9EbeY6y7JVAMiJoJrd7+hWh2G9YDPlVSp1VDT0TuLtg4DjoLkim7Khd4Ezdm8S9G6UgD/j5VVwhpeSPty7h3kh3BIiwTQkZIPIWdWywzTndsHWtjfNXunmzFmsLvSIiy0pyN2kvFAL8E7EC2qwODb0zzAMGShRpeHj31TOBVSYoWg==
Received: from BL0PR01CA0102.prod.exchangelabs.com (2603:10b6:208:25::26) by
 CH3PR12MB8260.namprd12.prod.outlook.com (2603:10b6:610:12a::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Wed, 9 Dec 2026 15:22:46 +0000
Received: from LV8PEPF0000006C.namprd03.prod.outlook.com
 (2603:10b6:208:25:cafe::78) by BL0PR01CA0102.outlook.office365.com
 (2603:10b6:208:25::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:22:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 LV8PEPF0000006C.mail.protection.outlook.com (10.167.248.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:22:45 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 07:22:14 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:22:13 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 07:22:06 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Alexei Lazar
	<alazar@nvidia.com>, =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Boris Pismenny <borisp@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, open list <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <linux-rdma@vger.kernel.org>, "Maciej
 Fijalkowski" <maciej.fijalkowski@intel.com>, Mark Bloch <mbloch@nvidia.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>, Petr Machata <petrm@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Shuah Khan <shuah@kernel.org>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Stanislav Fomichev <sdf.kernel@gmail.com>,
	"Tariq Toukan" <tariqt@nvidia.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V6 0/7] net/mlx5e: Add support for HW-GRO to PSP
Date: Wed, 9 Dec 2026 17:21:49 +0200
Message-ID: <20261209152156.2122708-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006C:EE_|CH3PR12MB8260:EE_
X-MS-Office365-Filtering-Correlation-Id: ea2d2c5a-50bd-42a9-8f50-08df56084692
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261102124527099003|261009223027099003|6133799003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	JfvbX+JfTMzfpsRVA7J9yQYnsXlj9ytF1zhSJgYVWNQWfNUmCBwrTGcMYpY4cZCcCWfWJ58bRcr1NV4K7cFu2BSkRVbrTu6wfGOr46DUH6T9BUp1d8Nm3x2SiEp7+EC7OR2HOhD5JtLAeIC9XLYEeUQ2rhY5N3ZD0oJ4+EKMgkH7v94wQlxUUCatH07FJy7vpqLqz7RT1VkjxD/B4obcQIZz2LY1/AA4i2MKJydqwFEGJrdDaO/iTg8D4OBQhGUXE+NhSolDMwU8tPfBSL+j3ODpzJXlvxyKN68uwJcNV9tKeaExcwMpqMNOnAXaiH9o4yCfr5RAyJY+gybSBZ9SkoLmCHK7ediDyKRVGxn+HWwZCo0CBMgKdUzAnnZ1fkUX3srolt0Gy3lZXFsHO8XpOuc823JcAZhMOS0nfa8cTneN/D9GTYegXbx4UFRO3wXc/ZK85gZAdaxvfe9JrKLObHkj1mNAnsepKH/9Kb8bLTbW1aO0Uf64v6fWDPD7RLNgEENmg0u2lS7csZe0aZ8v1HekZ7tly9JVxxesse0fXeMhdyNtbfOvMGX0Khndx4TevKfg1s+Pp5lGZCvV8LoGA7qnXasl6buUjD0MK1FyQhnyU4sOUxEYxr8Z/EL5RqiG1WXpemoI/4lmbiJi1wZYckrwaDevYjTPtGEv+Y7YVosCbv2b4C7Jxurpiv+d3WBdT6T9d9+NYIqR5yypkJJ2fw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102124527099003)(261009223027099003)(6133799003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KNsvSWN6ZmQqEllNR0QzMgzDCkCtpvlu75TJFwYzAbd7krA+Pj4FE6l5XBq8kdbCsUaJ4/p683y9dWe+bsv4eejRO8C+R/J148yonXi4G/akYmgGjbyx5RZWYFHxiynVD1l8Kcs3ACG8jdxKz16wg2GPY3TCq6aG722Mvjmenj0Fv5t9PsKjnFhthjQ+G+Hx1hYXRFOAhd68LI5X9QG7Ocny73Qe+ob6jK6kU+EkYyTbqMHOTASQAS41HAcS9svHraAp2KvLEfUpXU+5kr38BRV7WsMBUj5w6GYUZ/g8r+/3HKQLkR3bBOIuJO1XRtHU0LE+1ZNNOYtguTbt9jm8IAVWMsE9kUrxj0r/4w8BC9RWORwtAFRR9Gq3ejfTcIjQNm0X4sPImXqVvI2Xi1e8CcvVfczKQouhTnKx4AUxH5aoMXJ88nc5qBq36+F+zvq7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:22:45.1762
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea2d2c5a-50bd-42a9-8f50-08df56084692
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8260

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


base-commit: 61864a820038b5de5e79a77de0669ddfa890fb53
-- 
2.44.0

