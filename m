Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324061;
	b=wic8YlIXnbWuMOsvmpGSgJlzie83VmIZQVT9D1WVHXTiJh/7LGCyu43K4RBcX3YKxoEM
	 3rujCmcI3XtiANdl0Vy/vsrnihe/ctsv9SUyQfX3ObKhHb7E44WEM7o241WuFB2aMB21S
	 LuEv7ZOpMXT/b5kdKNLDSFW3Ho12l28m/npPuPzcGntKZOomy9ZgI1eq+Tgjd1fuQSHPH
	 btASwAERQV+7g1J6zNflcRla/excerwhF7J9x6aFaMPfVsNF8F+EBt6zHMskrv4KT3v0v
	 LlX7gV7BMuz2pPrC+oH04OhOSFV25iSWtOYgSA+Vfw0q9eH2av7zrrKrTZsPnzegJSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324061;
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
	bh=U6XDdIdIr7Lh6gQYo8PHyXmN94lJ5giBIvFVX3r6DAU=;
	b=QhQd2hp2MaDvcMkENVUJosErblRum3i2M3m5z8A0XoeSuoDMye+xrQVzfUaeTHkxq2qY
	 yns3lW4/43Rvr0X2mhb6J6M/omSr62agzzASCIZBYL+zNuntSgNOaWI01aZG6WgAGszyI
	 8oXhMPrT1TpH97xaaB4bGQrSwn6ptTo73mcHtbf7uorqU4ilVPJdqFgmvM321ceD7i914
	 QNhTiPMVowaQQnQ9i9I3A9i+cNoOQenywqI62qrzrvWjS2WFNXxhzOLnBPPWTw6UDAYrN
	 pxQdKrsnRTyOi74rSY5wh9v1x7rr2v7Cr+80GtfJNAPGvJMI59Bw1Me2Xowk0YgZWkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h0GfN9KN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.69
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010069.outbound.protection.outlook.com [52.101.56.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7601606A31D;
	Tue, 15 Dec 2026 08:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7601606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h0GfN9KN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=noxCscnto6m4LYL8KBjfYWp97C5O7bnOmnXHhgWl6XNQtnlGZlcPLPezURY26jaRLpRJXj724IvM8Lzk1rNWcplIuQhbwUVzcHe63m6rkb5pPbVNY73gmmjaqMxlEf+k0xuK+0VEdpShgRol0+S75cbGZPiavjjwPmEP03IE29NY0Hd4Eo/T6DZxdNnlXZafneyMtYrizYdk0tAU3fRy8wmBhajyEn2T+2t+qrkIKZrfchpvtYriAK/FjkS2ykvQgMBdw6va90oFC5AomIbNzfVB59zHmv2EgubDgRF+Ye0D7rASWttCkyiBNhO+bIjGSYPo63g6vC8h0lVcBlSSkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U6XDdIdIr7Lh6gQYo8PHyXmN94lJ5giBIvFVX3r6DAU=;
 b=mruIiwxru+Uhd1VPB5TmHVNUJ1mIHhtPrBN1Tsq8CSMekJnKgD0OvbLSvy94YvlG+q5QMZsYkHTx1BX/xk7dloiHAs2hqDaswuXMAuVD7j/25kdDlExMjhrmDKLw/PF+3QSaTp3QboLMT1i89m7OyDvzGDRK3GwVCtja9D20kBFGZGIOYg3wx7k+NOB+WWpd2bQwcDcsGSLisTMN//oOmfvZOYhieCpWMdfFcTYNcXyBj6U3kzIhvlqyoRLGxz8wdhsjY1IUEbgmIuwiS3NrO4ok4ClXQe+b2JAyNULbkbql14yz6838JpeMpeaf4EFxeaUpJas2iOoHV0hYbB2rVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U6XDdIdIr7Lh6gQYo8PHyXmN94lJ5giBIvFVX3r6DAU=;
 b=h0GfN9KNUUP6OKKT3rcAB2YUCwsNHqMB6ZJr0hEwlGg7velyiQnjI+i0MzZgTkWjasvJnqf+eHG3BUHlGnJa30fm2z2kiK/nafdZX6p9pn8j3zaYkJJ0HHmOtvrif1OvXN9JpNFPlCc8OI3BTWF0/OacR8yonZJF7V2UpoNX5pGwQuFfmaqVNtCPV6GisgZ6Y4HrMWDfl+EMikg0pNeYkx9aouSRi1fkZRQmMiP1E75MpAkoArBCl6uI3f9pMUi+DHM108Lxt41qaBMBrDX1AAKW2116dheUjBmxPTg83ohlAVfcx2eKBE9Ku8HJ1FMKA36HmKzXyeZabkTAqDn8cA==
Received: from BLAPR03CA0139.namprd03.prod.outlook.com (2603:10b6:208:32e::24)
 by SA1PR12MB8885.namprd12.prod.outlook.com (2603:10b6:806:376::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 08:40:53 +0000
Received: from BL6PEPF0006C3DD.namprd02.prod.outlook.com
 (2603:10b6:208:32e:cafe::7c) by BLAPR03CA0139.outlook.office365.com
 (2603:10b6:208:32e::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue,
 15 Dec 2026 08:40:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BL6PEPF0006C3DD.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:40:51 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:40:35 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:40:35 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Tue, 15 Dec 2026 00:40:31 -0800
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
Subject: [PATCH net-next 0/4] net/mlx5: Prepare for Socket-Direct RDMA in RoCE LAG
Date: Tue, 15 Dec 2026 10:40:07 +0200
Message-ID: <20261215084011.817099-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DD:EE_|SA1PR12MB8885:EE_
X-MS-Office365-Filtering-Correlation-Id: 80f08eb1-7dc9-4696-e1f1-08df5a87205e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	YF2NReNM3Ok1syEuMHQKZp11BnB3yJ5/YPdJWcQunz2/Z5si4JO1SQ3PDdgJW5C5ondyMkl06WoqfypZe796u72+BmcunLE3YyNLXYUlmnq0BJMpv3RP6+AmTJ3Wu/SbnYiJkyjB3nu95yLIG2BdZaw2+q+YNXlHmd+9DSPPVFOh6YP6eqzbNLLkhNSHYT8WpVFtOBh6nnCwgZfHAYCC2U7XQEeZ9iJngWMzGbl6R9Oo1P/hGYBN4dVbc9ap1KRb/fg+IN6GBmHdH5Zsg8jYwUqoA65cHcXabfq+vfxHaLS/GoWTrQfgtQxxt58NMPdCkOUqN50MhfLYA3MfcLTEauAe2Q0g3zIzx37ECkcluKMK4JGd7m2jQ41E5nYxRKSBAYJTkHMNd0JCndA/3ebncgEYLwi9LfQKHghgfljK58ZZVf2Bk5gBwqvgxBOoXGpZUeEuGBor9eAe8stHPJC1BVopkuTNxzOFjeuQe5wJbgAq9dpss/dATzCweC7u/m8zZQF90qjgaNCrYgg5l7winoN8lNt4T8mo2N6s4fm7l4AX0nYUHY/XiQKf7jcHPljyW9J/EiTXWad4P75bzXJzi7dpTivh0eCC4ZXLQ0UUQEUX6RRBiluLXArJBtiAFyg2DYfZ54go3ZgW5gRv/wRp7gKAcNnqJZVDag2ZUsG53sRx+LK6eTMXNee1I2UffMUBmSElb6eVaoKT4OT1V8pc/Q==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZnGzdxYGoJhEUIN0VslXCbfJyNUJY1a5alFwbWg5YLXYsVJFF0kqXUa95g7zOBvV4wijHE3OSwCUNbNkmAl+DFZpVZv4FK7UJvOUaXskWQJicOl4Uo7hJreZSammm2hDtVVotCokQrB/ph8c11GHFOdIGf/hORR0mSkb6VLHiUwj9bFbJgQtpsoC2X2+HWXJOoaz2t+fP02TgG6F3CS4KR75xlPlnBSHKDoh8t00sPv+YayCMEr5Mpcum4JD6BtqMAWA+99hIjolz1/EgYqBtvvHATPdHv4jF09ze1YraoEsxxwyMaBTdYTiwm4ovlGp2FeKTe0Hb18gv6j9WQu3XiQFNPKQWBnpWjV6ssJhQcsJnkj5/WidW4BhBDZS5vFUgJ9k+3cOXimHW5nmfHsJ0NCIpRnftkp4zQ3QYBRPpQOI2JJ/L0MCJOITnidgfMQQ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:40:51.8215
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80f08eb1-7dc9-4696-e1f1-08df5a87205e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8885

Hi,

With Socket-Direct (SD) in RoCE LAG, one RDMA device uses the PFs of all
the LAG members. A user context uses the PF of the NUMA it was created
on to create all resources.

Ethernet traffic in this setup only reaches the master's flow tables, so
rules created on the slave PF would never seen. Therefore, allow rules
of another PF to be added to the LAG master's tables and forward back to
that PF's tables, and allow that PF's steering anchors to reach the
anchor tables on the master.  Firmware lets a flow table miss into a
table of another PF through a flow table alias. RoCE traffic is handled
by the QPN split FW configuration, indicated by the capability bit this
series adds.

This series by Akiva adds the mlx5_core parts that mlx5_ib needs for
this: the capability bit and flow table aliases between any pair of PFs.

Capability (patch 1)
  1. Add the sd_rdma_qpn_split capability bit.

Cross-PF flow table aliases (patches 2-4)
  2. Pass the uid of the object to ALLOW_OTHER_VHCA_ACCESS, so a table
     created with a uid of its own can be opened to another PF.
  3. Export mlx5_fc_local_get(), so mlx5_ib can keep the reference of a
     counter it still owns when it deletes a rule while unwinding.
  4. Add mlx5_create_dest_alias_ft() and mlx5_destroy_dest_alias_ft(),
     which create and destroy a flow table whose miss goes to an alias
     of a table on another PF, reusing the SD TX alias code.

Behavior changes:
  - None for existing users. The SD TX alias keeps its behavior, and
    only mlx5_ib will use the new helpers.

Regards,
Tariq

Akiva Goldberger (4):
  net/mlx5: Add sd_rdma_qpn_split cap bit
  net/mlx5: Allow other vHCA access with the uid of the object
  net/mlx5: Export mlx5_fc_local_get()
  net/mlx5: SD, allow cross-PF flow table aliases for RX

 drivers/net/ethernet/mellanox/mlx5/core/cmd.c |  1 +
 .../net/ethernet/mellanox/mlx5/core/fs_core.c |  1 +
 .../net/ethernet/mellanox/mlx5/core/fs_core.h |  1 +
 .../ethernet/mellanox/mlx5/core/fs_counters.c |  1 +
 .../net/ethernet/mellanox/mlx5/core/lib/sd.c  | 86 +++++++++++++++++--
 .../ethernet/mellanox/mlx5/core/mlx5_core.h   |  1 +
 include/linux/mlx5/fs.h                       | 21 +++++
 include/linux/mlx5/mlx5_ifc.h                 |  2 +-
 8 files changed, 104 insertions(+), 10 deletions(-)


base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.44.0

