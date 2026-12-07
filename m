Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675847;
	b=U1hmMQDg0cFu5Kdh0/e/MiBg8X4nBzTcJmZiByh7s90JNuXXxwe1yQ6BzENF/dZeplOT
	 hul6bSu+994pJiGMF7eDi2WeiLHkK4TV1j6s4Sd18PkQj5y8ylmYur7gG1IhvZNHAgIqg
	 4RYTIXxWWCkwdN7V9lPcM7G0WltEfWI495KBko5jEDFKHA+4ftFdHUVi/4QLZdHBTCa2Q
	 kNPsRfAINOkiCpWDjUi/1UR3fqaL2QEoz1n09lwaAWr0t9mdeDI6MtOEEQkbsJ9k4bUdx
	 RZGogAiJHEl8fyPg3BKMcFEae6Pfbb8/Sm6JAlh+Ht/fDInGuaHy8R6Z/EYZZNj1kCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675847;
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
	bh=RU9XeDNCoqXyv8jawatqYGrf0u/5pXL8jmoUFJSRN64=;
	b=mqHDeP1ZYSAi6WvbbYIgohOagArBCmJXGsjJ0JwBs/MgTAsSFhTQVqIiioxJa3+DLUDA
	 ob1uO4MH5N44BraDkMFsaFGJtHHPki3AqXWZU8Qq0edLR5chY075EMjjfCJ3vOFOwUae2
	 sJYnF50O/pFMWzeAZV0KzdZ1EbYPqR7vyKqRTSwccg9FkEBM782bsXalsjmJWXy3QF/nJ
	 Z+e5dM2qN0tjY/sgoWRMMLgCoMGJKPw5COehTY0CVgMPe0J1oYGtnmPkOz6VZ2XL6Qd+9
	 8Of52y0FVjykpq6OuODJ7e1XgbpdXpZCAPChPl7xyHk5DZLvL58aqLh2oWiD72Gv3fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Gy/Y6C+/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.54
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012054.outbound.protection.outlook.com [52.101.43.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB572606A31C;
	Mon,  7 Dec 2026 20:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB572606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gy/Y6C+/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ve3k5LU1E9UX+aPW0rwU0jE9AelGPyetIudmJ1t08ENEIN/abNgXC/qAi6uIz0wkMdPRhhBfj1TrMID/RdXA/EOm/1ZRgq0YYLOKTbMmgnnmezz9NT8OyrKiBujn/I5RVYCthyOxlEawb1qO8AkuC2/sabowFwEowbWpe0q4Kx8ojSFWd7IOFTHD3bucRxsvem4nTImSbOhDB0ODUnhB1/973lVRt9PJC8h1P5DVl6RQDdOCjzqKo9+09KxG5oqPig4MXuiL8n8xEE8tzj47uV2XcKcpyFj+nFMu9M+jy1QaVCH9Cgcsgv/uC7LOAIQAhHt5slXBEK4+SIDlaxPiCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RU9XeDNCoqXyv8jawatqYGrf0u/5pXL8jmoUFJSRN64=;
 b=UaqxgoW34uS1Zj2CLfecmBDvjGwElGgGx69DpW+ePK5aDJjDc2YUvELJplTu70ELig8MjgjZowy8UQsDG9AO5DjbYshP2/+9UkRFqx1IBm4tJezmQrdS8JeW1hxEdzgF5RMrgL4q17UJFuiOp4HqaEdwNrr0BiOOOfU0JVDJo3HUJxWPVve3Zjpp9GFcxbSARh9jhw1gxQcSMeWx+7svccru1bo/5W3qwwgAu0cdaWKGInQ4JaTrKoBpzP98RoQeyHpeeaVCQC54rFS71SHoBwTIBqvpHFNWkyusUjvPC/l+Q7J1XLOM/DwGltmK/DaQNB3qdNgOD6311YAbO2Fe2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RU9XeDNCoqXyv8jawatqYGrf0u/5pXL8jmoUFJSRN64=;
 b=Gy/Y6C+/VYkO9BJF15K+au+/te49hfS/oC3u1/46v5yC5sKsUaK9zLanruJh8r7RiCkZF/MNzq2L/yx2ggJ9HZm3tpFeIzgNOqSKkj7piItKAFap8UTyeHTWCWS/aI9hbkJG5Zi845k3aZaHNR5UNxQvpH9G44vYkqE6GTuQ0EuP931UOA9kC6TNWl5xsnpL+kzDkTylJg5eDaNJsxVKJcVs/PdaE5ZLVmi6MJ+6cSyAvuu3fxfeuJIxCSnMs4bXfF1mKl29hWT4XjNCoxYE4ZgxAEiP0IuWGI2Xj/6Se1gfXrcpmLFCdcZHJWmC8fNFAbx+pvPCHULb98rw2fgeRg==
Received: from BN0PR03CA0036.namprd03.prod.outlook.com (2603:10b6:408:e7::11)
 by CY5PR12MB6479.namprd12.prod.outlook.com (2603:10b6:930:34::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:37:18 +0000
Received: from BN7PEPF00000091.namprd03.prod.outlook.com
 (2603:10b6:408:e7:cafe::38) by BN0PR03CA0036.outlook.office365.com
 (2603:10b6:408:e7::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 20:37:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN7PEPF00000091.mail.protection.outlook.com (10.167.245.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:37:18 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:36:46 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 12:36:45 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:36:38 -0800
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
 Fomichev" <sdf.kernel@gmail.com>, Tariq Toukan <tariqt@nvidia.com>, "Willem
 de Bruijn" <willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V5 0/7] net/mlx5e: Add support for HW-GRO to PSP
Date: Mon, 7 Dec 2026 22:36:07 +0200
Message-ID: <20261207203614.1309090-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000091:EE_|CY5PR12MB6479:EE_
X-MS-Office365-Filtering-Correlation-Id: 49f830e1-84f8-41ea-cdc1-08df54a1e2ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|18002099003|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261102123227099003|261102124527099003|261009223027099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	SAgzlmwxRRJultxk1u1efXaYIGx9EJuGr6QCrPP6FfHk08z+z8pKLnImCjoujuOVqMl+3K4yogVTg2Kq5UUUfodESGpe2yIuipDTLwHz6ThBYJN/OgCiH3u5hqV/1DyDMkxmqA85a3IFABQ5iT3mnSfJCLHVWgbW9dVZI3RDvQgMzUKEyJ6jnozcs/akT5nwYK9so/x4EYYffzIAmaY2cVHR/hRKLUFKGCt+2dEOOYeGVNLsBN9WX1XviBjdgivKoKAeuCJPh2ViD/1G307Ip39TpND4nSEbXRUeCF2Z969GZ+ar7NK3VZJlYNXN5U1kzF5KSqc85W/z6Ii1BuxDPokJr238hkuMSkzhQYHBuKLKWYuIzhCusM4DfpMlsdpUIYwtq0s18Dz5DpcZaJo7RZ7RdXbqnVMm/2icV3rqkwrXqn28zLkGoNJ5jugY7PrPLuwCqAtWDFbGbjymi2c5m7ZfyRtX/7NR/VORdppd1Qukv46GYR5Wt8Gj3SdpI9v+JwDMO1RxSPQ4LnidPtPi4+1Etwnixf9Vpcj52PiGi51Wd8wH7ZhUZfa74BCr5l5GTqTFlIilkRJlRIoE4UDtRiAu+oCwdJOAjZUQ9ePtYzlCng7j0gI1AQcoJfa6zX36cvvp/RPiEXDHsZk5xAbVpwfVGy9uNHGCKnpv5JBoURajRTKT/p4HW9sLLTt1LpGx5VfZktQfIp/ipr7WxmYVeg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(18002099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261102124527099003)(261009223027099003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lQWtO7Fv7Q9Phmv4rtEvkQRR2389WTk39ymCE3tW9/5ihpME7qoBNAYNGVYbacYjZDn2SnRWNX/5SD/t1JyXhxmEp9DU32lfxAbY6ZHWrc7ZQSDbnZKiACq3WL5bgQjKnMHVenTgMR4WDmDXy8pxk0v1DBk/6ZXUEYXPaMZcsQNyIKJEQEl8RpZeCCyT465W75IZ0+jg29hhuoXFv41DAYWhCpXuE2kAkrwl0Y3348IJ1f9UQUBLhp9QdaxTyQ9C7H+C8GHqJfuUwl358F6b4sZaNnuPjrIyRGxjfcW5TtOuaLfe96ATrt6juB6W3J9nNzlT1GuEpaErOa1eryFB/Km6RKEo8NjA3PXsCe3GVGbGRnPjie8/DHow47pPsJzBGsCWNVlQV7BJqFbxWI6jMDBToYMSkYLeAFCXy5S/yH63edpOWQf8DXv3NmUx20cV
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:37:18.1728
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49f830e1-84f8-41ea-cdc1-08df54a1e2ee
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000091.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6479

Hi,

Ingress PSP packets cannot be merged by the HW-GRO HW state machine
because they are not decapsulated and the current HW-GRO state machine
does not understand PSP.

This series decapsulates PSP packets in steering, which allows the
now-decapsulated PSP packets (== TCP) to go through HW-GRO and be
aggregated. The SPI and PSP version from the PSP header are handed off
to the driver in the CQE metadata fields. They are used to terminate the
HW GRO session on mismatch, and are required to construct the skb
extension which is used higher up in the stack.

Some preparatory work needed to happen to allow that:
- All accel protocol markers were moved away from ft_metadata into
  flow_tag.
- Mutual exclusion between TC and accel protocols was added. Trying to
  configure both IPsec and TC at the same time for example is now
  detected at config time instead of doing weird things at runtime.

kperf tests on a pair of CX7 NICs with 200Gbps link speed:

Streams        Gbps no HW GRO             Gbps HW GRO
1              28                         58
2              67                         102
4              136                        180
8              175                        183

Regards,
Tariq

V5:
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


Cosmin Ratiu (6):
  net/mlx5e: psp: Handle HW-decapsulated RX PSP packets
  net/mlx5e: SHAMPO: Flush session on PSP mismatch
  net/mlx5e: psp: Decapsulate RX PSP packets in HW
  selftests: drv-net: psp: Extract shared helpers into psp_lib.py
  selftests: net: gro: Add PSP encapsulation and encryption
  selftests: drv-net: Add PSP HW GRO conformance tests

Tariq Toukan (1):
  net/mlx5e: SHAMPO: Check the decrypted state for all protocols

 .../net/ethernet/mellanox/mlx5/core/en/fs.h   |   1 +
 .../mellanox/mlx5/core/en_accel/en_accel.h    |  11 +-
 .../mellanox/mlx5/core/en_accel/flow_tag.h    |   8 +-
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   |  28 +-
 .../mellanox/mlx5/core/en_accel/psp.c         | 306 ++++++++++++++-
 .../mellanox/mlx5/core/en_accel/psp.h         |  11 +
 .../mellanox/mlx5/core/en_accel/psp_rxtx.c    |  22 +-
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h    |  55 ++-
 .../net/ethernet/mellanox/mlx5/core/en_main.c |   5 +
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |   6 +-
 tools/testing/selftests/drivers/net/Makefile  |   2 +
 .../testing/selftests/drivers/net/gro_lib.py  |  19 +-
 tools/testing/selftests/drivers/net/psp.py    |  96 ++---
 .../testing/selftests/drivers/net/psp_gro.py  | 127 ++++++
 .../testing/selftests/drivers/net/psp_lib.py  |  70 ++++
 tools/testing/selftests/net/lib/Makefile      |   7 +
 tools/testing/selftests/net/lib/gro.c         | 367 +++++++++++++++++-
 17 files changed, 1031 insertions(+), 110 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/psp_gro.py
 create mode 100644 tools/testing/selftests/drivers/net/psp_lib.py


base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
-- 
2.44.0

