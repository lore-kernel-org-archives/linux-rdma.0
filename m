Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797574617;
	b=oKqwlh6ce7bb2AvqjQY3VT5AvsF0awVpBQ2p8xk29L8PdVj2idZr+WYGDK/21Cyb4jCr
	 k2a6jKnGuhyh+L6ki6nJ+aRExd2kU3O7H0JdMHDg9H/Ro5lYoUPh7tkduMSN4NctdFkk3
	 v0bMGNDQNaKTDQNSWAovhLsUoKN53h4KWGGJQHRipUGgvLLhQN+RFqaCjXgJV8eBxEeg2
	 KJzw6aF51a3kifcJbNPDN7mV7gsVWVBSy6MexdSD8BmiMWOKGO3IIlRjg/aiaypDyz0pL
	 LthFWe7aNV3FM3uWBqroD393Q+aA68V8RxgFJ6tWczXEDCyHW3glx5hF6HSIk1KXB7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574617;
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
	bh=7rc6ZoslWaTmVlJ2J+mArAb2mAGs+nYEwfDtL5hTP80=;
	b=KGKikyqJAqa1gkFCOGN7vmczya0qQD+h7c2j4YM3pI3VndbT/e/pA4CfBjGhkgqLxUzI
	 6KurMtB9TWt7HAzamRbEpRQSw4f7O/TOfdZNO620mRz9Nj9teMNH843+0JI7/hfM/t6fE
	 PKswUS2u0YrOMyFnv5S+s7ZQbzsQez6t/W3hqKVlFQFBQxm9YijLdqAWD05OjUWCuZDc7
	 oPu45Y98yIex3NTrvbSQVSrSriuMj/zVxZY6Vk1mNVvY2xa8Yn6Ig7uiWzzZhnqj9aqkN
	 bTAVDU5zQOMl/CXcow3B0YIvAxWmqlAdnaAWfI4TFriaQzMPlcM+YyjURmsZ4iEpgSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="mkLCU2b/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.51
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013051.outbound.protection.outlook.com [40.93.201.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC14606A31D;
	Fri, 18 Dec 2026 06:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mkLCU2b/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wpz092umLzhfXtBRnQ5/cVsRiZnBNS/iL3X4xuBILYWN3Y3UiBOmIde/OWQ3W5trahBNbHOlmQDO3dPJQd/4sS+BQ33wq03dslew/OO+Ui4ZyK9epNvi3iwPF9DQys6Fdoh3I/+zL1/EkWQvf98vL9Ng1iZX6Vgr9u0R86kg6ks1K7QpwvrlHAWTimEYLlmx0aF7r3P2LXd3w51w64dKk4qEI6sX/JGcNQTkYQjqPYMhWoHhIwthJr2sXtTT8ZMe/ztpYeTZ/Naa3GZ6KM4TbPHnjSeH+H+xNYIJx1anzxF75sj2sz6BBOMlWaZnN9Ze0CpVOepFEiTm0yRsxC508w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7rc6ZoslWaTmVlJ2J+mArAb2mAGs+nYEwfDtL5hTP80=;
 b=n5Hgk3PFI39b48a0u+VBFNIqeeTdsfIT5banGl2Wu6Qgk+iZMKgH1oFqMzv/WYYXzaHDZFxwJSMaZcrjtrklO4xZ7tk0aTvdqke5aVRkCwsp0AQNstL3/31KiGhyntXvIk6GTXalFd0fTx3ZNMs1uz2uQh/o36D28q+mp/f6n/Tp4gi1IhT6D84y8k/n21heX2pqnsBrqqc4AqyEybFrsQQAVAEBpa7B/N9/HplBgCtYxcWXRp087Bl1LkPHSf6TNNJafNbSTSsxufv3sDwZNDqmEsSoYAJa2E2gvZRumltzHkJtq8V80k5Ob706WHtVdm/WlUIUzZqvZ3MteB9vXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7rc6ZoslWaTmVlJ2J+mArAb2mAGs+nYEwfDtL5hTP80=;
 b=mkLCU2b/h8KOSXS1r1rLh2HSgPzaZoejxcVYohjTJWn42neLI5I0l7/voh8UmUGeZRlvI7XP9lY52pRycVH3Lh83m9egeWVA7V6dJgtpLAHciTXYh1vDfG/MNCD/+FtLQ/PCDNWE0v76ojUnmy3fCuUcymDY5yUUt/lFNlFpHr/YQruzv/gfnRqS469h6PNj6qHekeTBbePOxJoZnq/A1kmVUmot0B05LJh5eYhW1IzCWc5vE8TGKIK4TzZ7sg6KTOy1XvDra79MfqQQBhYDO6+0XfvXE9yx46TOtInnbCgESHjmtgW7OpyB3ygjr48FmjRLe9A+flf5yTQuo053Ig==
Received: from CH01EPF000C6C27.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::b47) by MW4PR12MB6681.namprd12.prod.outlook.com
 (2603:10b6:303:1e1::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 06:16:49 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:40f:fc02::188) by CH01EPF000C6C27.outlook.office365.com
 (2603:10b6:61f:fc00::b47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:16:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 06:16:48 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:16:27 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 22:16:26 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 22:16:21 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jiri
 Pirko" <jiri@nvidia.com>, Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet
	<corbet@lwn.net>, Leon Romanovsky <leon@kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, Saeed Mahameed
	<saeedm@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, Simon Horman
	<horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net V2 0/3] devlink: Shared devlink locking fixes
Date: Fri, 18 Dec 2026 08:16:13 +0200
Message-ID: <20261218061616.2263829-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|MW4PR12MB6681:EE_
X-MS-Office365-Filtering-Correlation-Id: ba5cfaa8-6db7-433e-2426-08df5cce7f9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102130727099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	7EsgezpnMZkCHYxuVJbSpNE+Z80xJwfGT38J44xBuPtU9NvNt6vu6Y/itA+QyEDJiPUXTfeXVM9ymSZA6McaNI2f+nwhDBVxwc7Hw67HD0+qVHx+dnR6EqvlasZF21uHITwrsnbu4BtNvcF6hpX1Bs4FB7NyOPkWKQO1/yhw+Qan07wHCyuep/aNf/SP5hFjxeJH+OGeNBzgalxWlZ5GOxyuQsaB6r5QkH6rdr2w3CL2hFNvgKB3sEO0KZOMCqA3DRycjytHpGbb6u5DOh+gZJNS1LXs5EMF6EOvm1CEMTi15tKO0nQYnuWwpsQNqLO65ki970BCqddGClFVocCw2O/3lYEOgsVLjaB61ALZR8McvFDvuRUEp3uZwYPli4GlKijhavUNS0LDSbvNzDTuGnLWoBWgeYUqh2yNBcOnsjhMgF6gLOWJLcW6/KYKktA7I/L/tq0xTlQ5/TqjyjBmNweL2AIVs7nSV0hzniqcdbnfxYYcKpshg3w+tBTsFtDbxTq+tOUgrA11i8uXIGUcM93SpejK/FrU8nm7jKeC3dXwB/QX6YgRkeTEOweZLtDqjpCCqXKCFkpPg01jlhiWi8QBaAK5VoPHRMtW4OUBOMlEc48uRlwYeGXGuXJd8YgiWs0wfAkJiSJ1bo8w3nR6tsQLGqlpGP6c+NVHWuuOTAFkAqerjiwujf7Z0FrCOsGKApcPiQYuTMs0YOwJdrlNww==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102130727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JTQyYm5M9/rQgD3iX5lUfxVVOL9VSsxxSU3ag7IR92y4cReJBmhoyYVDmvA2Gb5m6TK19Vmfvw4y6rYZN7qZAqCg/ikMeifuyuFaXlKHThTNch/NRQpTKz2edPOk990UATaR4y2kCee5QMn7yvbteab4GGOSJdrmb6zA5oIhqw4c+YoxEMsVyde4QpHLJJ9jzRLiju1UTgv53WqGGOtzud2ZevjSNzinMAH71dMzWjCdm3DzbsNQwdKv18ioa9z/Kxg8vRIEJktFlrL6DUOnHUv9MPmACPt7AJTeNBng2GXye8kg+eDFNDhkgkAIgEruXFHVZ+IvnuoH2wRgVqjncVV5sMuN16mU3jAhZV72rnzWJsxabJ5e/gJ3jz3JQ0EqgvY+2d8wmJyTNcj50HSvAn1t8PX6LWStv9MTh2JhUo5cyqc4BQvM8G/J7V0OsxpN
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:16:48.2118
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba5cfaa8-6db7-433e-2426-08df5cce7f9f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6681

Hi,

This patches fix a design flaw in the cross device rate scheduling ([1])
which resulted in a deadlock on mlx5.
The first patch fixes the code, the 2nd patch the devlink shd docs.
The 3rd patch (mlx5) fixes an additional race due to inconsistent lock
usage caused by incorrect shd propagation.

Regards,
Tariq

[1] https://lore.kernel.org/netdev/20260701073254.754518-1-tariqt@nvidia.com/

V2:
- Refactored devlink_shd_inherit() to avoid the race (Sashiko).
- Addressed comment and documentation issues raised in v1 (Sashiko).
- Included the mlx5 fix which uses the exported devlink_shd(), initially
  planned to be sent separately. (Sashiko).

V1:
https://lore.kernel.org/netdev/20261202133838.834971-1-cratiu@nvidia.com/

Cosmin Ratiu (3):
  devlink: Lock the shared instance directly for cross-device rates
  devlink: Restore parent -> nested instance locking order
  net/mlx5: qos: Make locking consistent with devlink_shd()

 .../networking/devlink/devlink-shared.rst     |  8 ++-
 Documentation/networking/devlink/index.rst    | 12 +++-
 .../net/ethernet/mellanox/mlx5/core/esw/qos.c | 45 ++++++++----
 .../net/ethernet/mellanox/mlx5/core/eswitch.h |  8 +--
 include/net/devlink.h                         |  7 +-
 net/devlink/core.c                            | 71 ++++++++++++++-----
 net/devlink/devl_internal.h                   | 12 ++--
 net/devlink/rate.c                            | 61 +++++++++-------
 net/devlink/sh_dev.c                          |  2 +
 9 files changed, 156 insertions(+), 70 deletions(-)


base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.44.0

