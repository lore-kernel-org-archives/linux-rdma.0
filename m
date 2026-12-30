Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798666453;
	b=SHtvjmOkYIKCari5FIH+ldPMc7/JzicMlNO84OVb4LHwTZk8qKmoeA/ZLxrS/WhXip2b
	 isKjU2QpcrKcnqKiOJMsUKdi0aQUfyBNlmvIjmOYh4NaMvjDLSLRCvJ8pmJAmNohaVzY2
	 F4j+nCi1ZqZHB13gPPj+E4/iVozD8xyq82bhKtIUtUXjHJOOrC7qvYagLIe2CPmvvC5GU
	 CLhVTPlcNlQcIaUGnKPvBAs5BWaBoZk++kDpPS9G2feJRfj3MiE+V5PCiWfwPczt3NdxC
	 jf6CFS1HxeE8Bi9DvHTJE2YqFORrciYFvWaYu3pK0slfQM5qC+8qPfmhdGcE0a2LgTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666453;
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
	bh=vmXJki1qzhYM21ITiqxAWI5IISp66zDv8v6oEstucKU=;
	b=xHcZxPFXn4QN12wUGRQJr/BmkqDZ8ecWHb94uNd9uBHqVVLqfqflQrRzfihM058/wWQX
	 OH87s2gxsnFWQI5QWHQ6RLoxoZw3z1atNdI6IVxLH/kjp/Lq01Bi2NbPXmEsGww87/L4w
	 txaFNWcAqiXyfdIAnNy95Mq1/fvgHX4D4GDUPNGNwkPc+Mx2WsX12OdRuJEuQHX+fFASY
	 dD6cYYvhlCQ7M4/RSLZ51+XroruiNI6MCGQCq+JTv+dd4BgpuoV8MSWnQka5w/XeaWkNf
	 /LuDJQB8CYSPblTB01hjWzfPELUzpqx/tQOLvO7YvxDMNK7A6/kAPOu8scLYc+uPh3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=deqrpmB5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012066.outbound.protection.outlook.com [52.101.53.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178D5606A31F;
	Wed, 30 Dec 2026 21:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=deqrpmB5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wNLJVOR1leZtgLJf7ykKzFc/pMGwvSVX+uu7HnjG4FtJstPl3H1plPOIi90tOip/754ZO23d3OPcaUI5396R2EwLw2S5oYQEzztyxtxuWnnu6ud3i/EEDaxUHfyQCqofJaICrZQhWo31Uw0e+/wHPBeo7Sk4PQN6f8hXjmHgfDzdoM4d+wcWjV0X1AOTX0qqv+sE5dd4bLlYw3IWTy5xc03GDsHYD5bQm4p2s59PVuQD8M7z4mjLlhRV+DahjljpYQbF2DzhQWvyURbkkx+ET8SKUNl95ZdzLhBSaMwlautkpQa8ppesr86904y42P/DEnc8dvswMn81qmltssFa2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vmXJki1qzhYM21ITiqxAWI5IISp66zDv8v6oEstucKU=;
 b=H5nGbXPX/wbiItsjjb++AlwLl7egTYnW+lWIbskcdwa9pRWJeu7ecW+yq3ysmj+b6UkdED4C2wfmMs4LwaVklx7v7guHyjT7nPAHhm02ujKvKVifOdV4XRa3FyrpjLmklkfV++DR+wMwO81NAYQ2mqvwGbu/R8w0G9Y2VsChnwUdPQ9L8Ge3dKdlYhq0FpyMOCO57MYzJGZg3ihnKsciIRxQbQoG+FzQy1S1X+I37gWTpK7jbOp4Tke1SQWSF6N/LOyloXrV6LR/1LupINjGKlHgUhflfWMXy6EGsLE9WvKdCuIYQlpd9AjO8mYcKNF4amTfiCUn9Kl8mkRu7CWPZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vmXJki1qzhYM21ITiqxAWI5IISp66zDv8v6oEstucKU=;
 b=deqrpmB5Y7XmslrPTrMWGhfp4ryDwAqH7YhbI16fSZF6gWezvSJrx9I2KTSj92j1TcFu216aKqNXRCOd9sakH3UlJodB791rm8JDPzze0InZXBSkoa6Vvc3il/CRA3na793vGM+ilWfl4cxRNrCkWhX2lWze8kQzhnkXIAiEflt+Jn2RnzIo8MZaF7HWNQaAb1sxZMFzQPcWl1HNx7fPTI52F6PURaDpboLhFx3LmZlefOTfmvKapRz7xQDgRxGQo7efUGvX4VWh3WNjvFNHc/CXM3kyED5Wrp8TDziMUFN7D5IacviXynQj0XnWNqz/jiuXF+2bhPvwpRAMKNvpGw==
Received: from IA1P220CA0016.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:464::10)
 by MN0PR12MB5979.namprd12.prod.outlook.com (2603:10b6:208:37e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 21:34:08 +0000
Received: from IA0PEPF00000037.namprd03.prod.outlook.com
 (2603:10b6:208:464:cafe::6) by IA1P220CA0016.outlook.office365.com
 (2603:10b6:208:464::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 21:34:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000037.mail.protection.outlook.com (10.167.249.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 21:34:08 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:33:48 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:33:48 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 13:33:42 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jiri Pirko <jiri@nvidia.com>, Jiri Pirko
	<jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>, Leon Romanovsky
	<leon@kernel.org>, <linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>,
	Mark Bloch <mbloch@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, "Saeed
 Mahameed" <saeedm@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, "Simon
 Horman" <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net V3 0/3] devlink: Shared devlink locking fixes
Date: Wed, 30 Dec 2026 23:33:24 +0200
Message-ID: <20261230213327.2076142-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000037:EE_|MN0PR12MB5979:EE_
X-MS-Office365-Filtering-Correlation-Id: bc2c8cd6-36af-44e7-b4bb-08df66bca2f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|376014|7416014|23010399003|82310400026|1800799024|18002099003|10067099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261102123227099003|261102130727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	hx3IIsejJ6TYXnAEDAwCh6mSAjqgYlTK/r/UFfQDPcKSoh7FSX8LIOg7BHEQobvsA8N2HZoOfbNn1UIyjIZxWMP/yYghgTYFfEMPXbLiDZ11j7LVeexFsS+sIry9EnwGewgVeykHE0bvmWqMSwcGEcnKnOEyxHc4zWx/bRhuAVjzqs7oJKVHC5jNKBDVFx0ktvIqzSwqYvZO9069SEQtBPC0WaakkVb7uULkSAXInQKif7qakZwtm44/dpXDZK3bj5oNJ8uw3ithfgeLckQ6eeqM5cRr0tSc2E2CkMwwSviuYjFgxofNH9/h9JnlYo+TtJl5IId7TThj5zBaMWm6rYRxAxuFNrknbA5rI8KlNwaQ3e1Z3b4/Ycyp2C8G4dVXLBh7Rh+5mdv1xleaCh8dMDxp/68HWZOvQ6CzoRM7NvmD3253hsxobJZ4KMVoJpDWff+ntF5XOSCwmHPPJEba4d4boed7Fgvm5XsYDTepN4wWLk6wIrOqULk2oCd8RFrDRstIFwZHQClUMc7SdlvGc2cUSFt3dvhPUzWOqTB7Ykl4lKmFtQrKe+lWp7gismo58EPACl/Kc3TUxLCKEKACIPjos3MxRfwqYDgJcKxjVcG0oq6ZP4ZSLPBfBIV1kmKst/gGPEQ7ADQkVI6+lTuHbrvt+OMK5/jYHMNz2NDHalVPLc0YVi1o1W0x1f06D3PdHm4r/f8WI2AkEq5mBz56Xg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(376014)(7416014)(23010399003)(82310400026)(1800799024)(18002099003)(10067099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BDTU9jHkjCN9wJZuPaqlJlxRsDc4dx5uxx9V6pGD7I2UsKF52oW/JXfgncwx7B4zGRyuEnfYxqOsNJmRsqgmwi/d4O8YzVC1Koi4vgoTFvsykPyt1O/LfPGi/ym8NiMQcROEIHju0B5gl5aNFrrU5OJobP3zq0BNGhBjWHD1ynaOUSUx2aziAZDuWk5+9lsfY/OQqGH8w0KGSf+AiXsHWsfSWgImLwo2UPU54v4XcUQxHn0O2chvic7t/zdWsADpEkM1r3N6Sfba0e6rkFNvesjZS2fM4dHuJzeUIwCox6lQQvAMejorNVPBtbE94wR/TOIKmUbBLZT+7nvYlCi0EYbW2aYaUsxK1+o9cNvUR6NA8lhS5EGg3eUoEnRcjAlQAq5K1jwDFqb2vjHskZfGwQU9ZJIr4GNVD5FKLTtW1fHME3WCbiqR04PfJjQT3mmL
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:34:08.1927
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc2c8cd6-36af-44e7-b4bb-08df66bca2f4
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000037.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5979

Hi,

These patches fix a design flaw in the cross device rate scheduling
([1]) which resulted in a deadlock on mlx5.
The first patch fixes the code, the 2nd patch updates the docs.
The 3rd patch (mlx5) fixes an additional race due to inconsistent lock
usage caused by incorrect shd propagation.

Regards,
Tariq

[1] https://lore.kernel.org/netdev/20260701073254.754518-1-tariqt@nvidia.com/

V3:
- Rebased and fixed conflicts. No other changes.

V2:
https://lore.kernel.org/netdev/20261218061616.2263829-1-tariqt@nvidia.com/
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


base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.44.0

