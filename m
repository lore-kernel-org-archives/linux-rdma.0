Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953870;
	b=wpQFsakXOguEzJ0mMAf3F7IhWdU2VLorqYXLg8aLUQvnEDquoFSbcFozDPXYDUe22y+h
	 giTHMK8xyspggXeKUkabh43WRRyK78L4PIoS8sXSYMHgOoEnkmxlr2fBA9V90HOnHdokM
	 PtW/sXZabVxaYq9IjPR1r5B5fRU4MI/cGPHb5UUlHL2qsu8YbSknyxrNYih8RC3eX6yHG
	 70kBTsMR/Bbw56C5AHtGdlQeNclhT/4xMUBFw5g6NSsIAhJRQvD8d8TgxwB7WlfUpBsm0
	 ulMdkYyeh8GDdqLZiSNaGCYOhXEm5dpliNNcLprNQ7+ivmO2nj0yN0JBF2yLPrBFwEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953870;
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
	bh=BH6e+YE+ahSWMmPwfx1mcgb9bfKDNxLgadMg4sIOEhk=;
	b=BpPVcn3sFM+6ApQFfRIja5iXgRLPmKPwCbBGzPdQW9K5QMX318dpBoLydxftwxb6/4dL
	 Wf0NWQ5HAsa+K+V36tM2VXm4bWeM5kslN3e4d6244A1XFHdpZYyZum/F/OzA7vQArDGVs
	 XEIA6oew4OojFYy/lxQmUwcCK+1RqFLkFtLvWh+8Rwavss/VfEqwa9n6pxLek66I63ViC
	 9LbqUPCWxNUkMJLQuNJgkigf6uYzM7J6k90GXTlE/wr18gmOg+fO7/7K2iFbrQ6zbivzK
	 YSk5ULxkT0PX5PFD3IOBf++/6DJGQ7fPpbpwvs38Glij8v1IUeBkLWbCiCakrQxYV9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TrSmxxW9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE2B606A31C;
	Sun, 29 Nov 2026 12:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TrSmxxW9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WNrb585onIKRKJ9yw4os/lsVsno9oAyB0Dxse8mddtw/3lXghihvWFpT8E+18kfM0NCaR3mtc0GaO4TUJs8PjFe+g2ZFtuq2lifdDlikglAJdLvdl2aHqH6RvgdjtzC8U4ME6OO7Er7eCrBkePh2+YYndMLIjq62jWLe8RuhOMZQPb1FhYBB0zPfTKZ9yg0Q9N1Qu6fMd50HcmAbRz6Hv97H53jm0NsZWvrT2HIYtIb5DlM+lyXY18Ljv/H9dzRpdgBUZHH8ZPqP4B4Xw1xdqF/tx+Csh6nUjm2o0scyVlhoPe9TZi5KGzmlTiKyW861vqfHA/MUehH8n0QmdMkrBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BH6e+YE+ahSWMmPwfx1mcgb9bfKDNxLgadMg4sIOEhk=;
 b=MVfdcklYEC1ooYEBCExGeX1pJlbMTuIDynXLtsY3eZTR5V1nB0nr36LaorLU53zaF+9Bb6fApcK1XwlG6OGGErQBCEegKpKRJVwnHwmY3xIbexZUCq+KC0rcNxU0ur19TQ6La0eniI/cCekTL6iNZa8FjyoaBzT+SDVM8uLX5FbplxhmgJSc51S9JRUAtAcu+I0br3ESstsonMxHyR0tn/Ocl1AU56G9rby8fmZeOhf5OHsh8M8JZ+FmEwAcFgcDcqBl6xNiOMVIC3Cy2dJOK4uR+vuV+CKCMjB0nDZ+qERrImm6YQR6m8YQ5dp3NwP0fR+wkEpEgHFhSt9Orkqnfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BH6e+YE+ahSWMmPwfx1mcgb9bfKDNxLgadMg4sIOEhk=;
 b=TrSmxxW91XU3kX6fXLWJgNQNFYONUMpFNoL7OPqsiFBQzHcYjsFvVtIHm0AYZUTW9YxnAprFuf6qaFwp+AuLxAaAnVmfbgvNyi0fOU1GoH362MYh2TtGE19DjQoNMHhtnmF6Cfxc8xOt9gCpB5t5ATNNq7G3kfji63cB/UltltZy6aCWWBWhr79gMVg2N1wQkGUWv56e/zTp2GQvQj2njWEgQXjm1MtDVDc3BvoR3iP3kJGRZA0SJXL/4OhjjZFy+28yazl/0e4c/il4cRxpFDlvEcCyRx9nb7fOIBtmwN0L0jp5wmpfrZA/tFyzkHC8C6hYYkr9LASbLsYXz4DqUw==
Received: from BN9PR03CA0946.namprd03.prod.outlook.com (2603:10b6:408:108::21)
 by IA1PR12MB9738.namprd12.prod.outlook.com (2603:10b6:208:465::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 12:04:24 +0000
Received: from BN6PEPF00000076.namprd03.prod.outlook.com
 (2603:10b6:408:108:cafe::24) by BN9PR03CA0946.outlook.office365.com
 (2603:10b6:408:108::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 12:04:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN6PEPF00000076.mail.protection.outlook.com (10.167.248.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 12:04:23 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 04:04:11 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:04:10 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 04:04:04 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>, Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrea Parri
	<parri.andrea@gmail.com>, Boris Pismenny <borisp@nvidia.com>, Carolina Jubran
	<cjubran@nvidia.com>, Changyul Lee <lcy8047@gmail.com>, Cosmin Ratiu
	<cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>, Dave Miller
	<davem@davem-thinkpadp1gen8.ibmlond.csb>, Doruk Tan Ozturk <doruk@0sec.ai>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jianbo
 Liu" <jianbol@nvidia.com>, Joas Antonio dos Santos
	<joasantonio108@gmail.com>, Leon Romanovsky <leon@kernel.org>, open list
	<linux-kernel@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, "Patrisious Haddad" <phaddad@nvidia.com>, Ralf Lici
	<ralf@mandelbit.com>, Saeed Mahameed <saeedm@nvidia.com>, Simon Horman
	<horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V5 0/7] net/mlx5e: Prepare for PSP decapsulation
Date: Sun, 29 Nov 2026 14:03:24 +0200
Message-ID: <20261129120331.1910180-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN6PEPF00000076:EE_|IA1PR12MB9738:EE_
X-MS-Office365-Filtering-Correlation-Id: 95f9967f-d294-4bf7-8c69-08df4e10e85f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|7416014|376014|261009223027099003|18002099003|3023799007|10067099003|56012099006|11063799006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	0AySa/u0/Zp+S/ZwNT4lmemnS+WgVorBcusrfKJCCUVTsyzCugFMLd9kPfnnTqaI7X7BAPz1WNWMzaViqYEyN+Cw4pLCQZ30j7tuQSsRWfSbWcvfe2JK95s0b3mFm42HTTre1dFNM9p+1PQZ5U9HO1aZfoukYwNv9TLrMBil5qd97iM4bsoWfc5ETGujp3aWb+7Swk0PLeVHIU11h+kfNtnheCJEXoEPFhbeVgACUwIAzSNwM+C9pGb+15pwMnMx0I42+DvzFB3qWBIgnLhX0yrIJQ5vfPxIe3VUFpRYdgnRkdc2r48w2wvI1rZXLm6jlGi1tf4Ti+vCiroeLEfrFoIi/GNTfn7x9iPkqCR3Up9Dgf82wWh2xuEL36nsJElevsUePezoWdRkDcTQDfuH9ZppDQJr6NMUsIg+lnYpLtla4XropIE5dtpOXyarJbBYzNucXdcRlXoQCULk3tmZCRFt8mFhELc9aHBhW2jBj3A3heMVke2616dUa0W+mxQxel+3vvTCA7YVIXxxmhA0p6UeB8yHMtgiw1htalac6WVVDhUSKS78bjW/utiv2f5y/1FwrCFMg01gjYER44m2KdCljxCWRUMy8gWNuLGgnBPOOAJk7y/LdREMHKFSygN6SiGndcg1Z0pwNT8LTYy7nf6Lqzw1lATk4PG/XpzrTVq6Ry4JK05JivY8qYV0pQuEVo8PtMlu82o7vPIhfxvJcg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(7416014)(376014)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(11063799006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pEI/YpfHu78WFMrIXXnjDDZLOtnG+GO18yJBqZfOWhXVVl4+a91Nvd3VuiEpPbIHO2qxVsHMYMdlydevo+ENFMlm9tVON6UBhOTa9bnnSmehjFfP4y1V8p5osFW0YtyYDcUDSCjacZT3lCM0RgaMb/PjEAhVsde9fAl7q+RGVDQ3M9fT2+8EnAd8KCdMpQx2VxDurWCs+dPiVwv1c8Dm3uUjQJ4YPVhbPwumXuozObaM8w/2a0sJXQTHtltw70jnr81CqCyvx0DJ0tySrLo3H/v79Rlz0ko+tDyf/EAzw1FYxh785yOfLtUNaXgJlGKHmhO0JwCwr1wrhLZF2uNTA0RnZ8spW7htiryV95KQBTkhK6mZyLwodZo2bU4MAs79husbQ4CVzxjaHKLu2EzHu2b7X8RArn0J1+pbxTAproXlKZseoUszh7DM57i7EuAx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:04:23.3155
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 95f9967f-d294-4bf7-8c69-08df4e10e85f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000076.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9738

Hi,

This series by Cosmin adds mutual exclusion between mlx5e features which
won't be able to coexist (TC vs. accel protocols) and refactors accel
protocol packet markers away from cqe.ft_metadata into flow_tag to allow
for future decapsulation of PSP and handing off the SPI via
cqe.ft_metadata.

These patches were part of the larger "Add support for HW-GRO to PSP"
series for 4 versions, but got no feedback on their own.

V4:
https://lore.kernel.org/netdev/20260908065244.3799142-1-tariqt@nvidia.com/

Regards,
Tariq


Cosmin Ratiu (7):
  net/mlx5e: Generalize TC <-> IPsec mutual exclusion
  net/mlx5e: ipsec: Block TC offload when IPsec is enabled
  net/mlx5e: psp: Block TC offload when PSP is enabled
  net/mlx5e: macsec: Block TC offload when MACsec is enabled
  net/mlx5e: psp: Move RX marker from ft_metadata to flow_tag
  net/mlx5e: ipsec: Move RX marker from ft_metadata to flow_tag
  net/mlx5e: macsec: Move RX marker from ft_metadata to flow_tag

 .../mellanox/mlx5/core/en_accel/en_accel.h    | 22 ++++++++
 .../mellanox/mlx5/core/en_accel/flow_tag.h    | 45 ++++++++++++++++
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 53 ++++++++-----------
 .../mellanox/mlx5/core/en_accel/ipsec_rxtx.h  |  8 +--
 .../mellanox/mlx5/core/en_accel/macsec.c      | 37 ++++++++++---
 .../mellanox/mlx5/core/en_accel/macsec.h      |  4 +-
 .../mellanox/mlx5/core/en_accel/psp.c         | 50 ++++++++---------
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h    |  9 ++--
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 35 ++++++------
 .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  7 ++-
 .../mellanox/mlx5/core/lib/macsec_fs.c        | 21 +++++---
 .../mellanox/mlx5/core/lib/macsec_fs.h        |  9 ++--
 include/linux/mlx5/driver.h                   |  4 +-
 13 files changed, 199 insertions(+), 105 deletions(-)
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.44.0

