Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797185492;
	b=0HCQWBsP8Eynn5wnXFXE/JyInHgVbxK/UPOOsO88fE/TbEPy2NBIutPuuMHiHurWFhZQ
	 fe5N9LqXPqK75DZoq+JjgoH1b1oyqaE9zhhynQaVyVFjcAt9XqEev2D7zTQNCiW1hielt
	 xnGm2P/rSwQLkd4htb+rlM0lSohKLwPTKiRg+FEac1SSltFDHZFsxb6wxP1Nfw1T/7Qkg
	 L927ffFY4RrJps8ZrrTmhBbPwgiq104sQ1Uf0unkCK85/5UnKLNxFlecJH9VTE5/fwQI4
	 DDYg4FsOs/0b5pGrbF138MoiWVdDia4ad4pBYjiQSmj6MKwXeVGXnpcvO6IvUlrdJ2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185492;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=RFVlEbn61GOKLdybBrFmGTxY8gVPr8ajqhKKnRWdbp8=;
	b=0pcurBaDViAqSuVvvX0vbBEMiNQOPe3jVZ6m7HxoZZPavDe2i8Yui6R+8ZQpGZlev60E
	 Dm60HdpDbO+7hcjC9uT9yxoi96RXUhE/4tB1TDDPlZkDohP4u1EuURGelnky/Ojti1zR6
	 tCnflSVvE6Y+iCx0+SN+IsX2P9gCMnlU569nR1AlgPlj5c/F1vOOGT886ev+Z1K2C/NJ0
	 SvEL7id4vybpMDxGjeCqYCp54aQv44TKKmRO5ownWSBELCqovBv1buvFzDifSMU2mHyzD
	 LNVAQONkGwDnQR2hgINh0PusoaUT/qrHdV02+5N+o3wpPZHA94RWMISoaJHF7PtV+qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JbyOoMJZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.54
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011054.outbound.protection.outlook.com [40.107.208.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28F9606A327
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 18:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JbyOoMJZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O8kRh0nClVc4HM3YNp6alzIjxlEEXiLwyNIp+6BachFL+Se4LPKXN3sGAgZhJ71V4Y3q1MDfiUiSP2Lz3XykubkCShnoKGa6Ky12hbRsppS0xZR5RWgP+/uy7mRNF0Z5rCLm4Bm01Fnlljz1G45mU6FuFW/qea32sptrIYGXMlL4SF3zf8XFSXhAXWNrTQ4YJyGJxdCWZ5LApk/ghMra/7yh81CAOG9DjD0FKFMDZHcTLDofxNTFYGJPbEPXqIhRs6K5Y30i/CT8PQ3cxV72cdpsIcAapwbuSrQNB5X/aBDecrEp3BZEPB6pCmP9tI6qR0aMHre/etN+WOlFZvxZzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RFVlEbn61GOKLdybBrFmGTxY8gVPr8ajqhKKnRWdbp8=;
 b=QmIQKHvBE3UA05LbZpfBKEKALaHWR8p+CX7Cuxxa4GI9+0Kf2ldJ82RP1xh7xo786G9Zf9zMNcsuWOZ3oLpbZ6+6J2RmllrRLSq8Mr7DNR80FGHac+vAh+PjThJeg0UOxh/lXnjOdrDT6rfQHyzWb4aBrD+TzRUeIhIk/wwCl0NmBTZKcBYGqOrJNTUw/Q4vj1IexoiEUXS4rsybfRW0oDRk6R1p/b+OGJEManlNkB4DxmRcsFtKZt8s9igY6g4UA0JJfLvjjnxCyRR4bDBYJWuEdJO3yrbR+/pSzUwwAcyFI/ncQDmDh32EYlgNpx9ezTGj80hCtGoN5978VARIgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RFVlEbn61GOKLdybBrFmGTxY8gVPr8ajqhKKnRWdbp8=;
 b=JbyOoMJZI62ZT7vj2xVrkqvuqVAje5An6uGez+i93Qhp8ytHJ3B7w/yqsqy+PmZtc/5VrrDp/2tj8oqkHCjg8KUbWfIrvIbhlZnwv1qJtfoabvO5ngTFSBVgnNlJlk5B7twMSO/hjyJXjKOiRHHKik75IK6IXUyzFQeiKMlBT97UPTS9RQBCHOv94j/fOjnGY9cKKNlHrxRZT7/tVlzDkq2ubxim9P0T2SLEbsY8/bk6ucl++oTRgYGQxZLAM7s4b7IN1WYY5QLAhkSxvNqkfPz1tVWPAbKYLH89H5yPZ4nQeY4waselFig1xn63IPVcc8gAjsCNdbZtXtADeYcJ+w==
Received: from CH0PR03CA0034.namprd03.prod.outlook.com (2603:10b6:610:b3::9)
 by PH8PR12MB7135.namprd12.prod.outlook.com (2603:10b6:510:22c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 18:11:25 +0000
Received: from CH01EPF000BE948.namprd02.prod.outlook.com
 (2603:10b6:610:b3:cafe::5d) by CH0PR03CA0034.outlook.office365.com
 (2603:10b6:610:b3::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 18:11:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH01EPF000BE948.mail.protection.outlook.com (10.167.244.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 18:11:25 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:11:18 -0800
Received: from yoav-mlt.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 10:11:15 -0800
From: Yoav Cohen <yoav@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>
CC: <jholzman@nvidia.com>, <omril@nvidia.com>, <ofer@nvidia.com>, Yoav Cohen
	<yoav@nvidia.com>
Subject: [PATCH v2 0/1] RDMA/cma: Pass AF_IB private data through unmodified
Date: Sun, 13 Dec 2026 20:11:06 +0200
Message-ID: <20261213181107.37439-1-yoav@nvidia.com>
X-Mailer: git-send-email 2.50.1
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
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE948:EE_|PH8PR12MB7135:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ff572a1-9fdf-4ea2-01f1-08df5944802f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|56012099006|11063799006|261009223027099003|261009221227099003|13003099007|18002099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yg6EV2pVwfPvPgDAiCipwegV0gqpM9+rDPVAZeBsSmYRHR5fbcuhIXo9/bxAxEH/EQ5X8v51mJSZXQYKAoedAEpNg73cklfift3saYP5ojPXIqYMypOkYXub/NHz5nP++VlkpXT2i4jQRd4161/ua76ZF+63phKn5BW6DLV5KB5WgwasvD1SqbjoQfIQiURVj/Kio2IN+CxYIhYe/ezYDO3E7lezg1nFFzS+q/U5mUfoh+QdakA1rxejjVlgrBOCuDF5o6+l0J8z0EN4uDyaR58iz2jwEB8i6o1U8KkCaP/jjHmkV1cM1Cjfrb/Rb27YBwy3zp/d7umE+/ggFbeIkVmrJRkOwAHBy69BaYKEqZkWEloF95iab6hWdw1rVz08l4Fv2rOW7PaeN+1kOMW1otX9E2u7Ysz3jmNJOFGqtPhY97Nqm40t16RgHA+wtCnjzWGv/f2aNgrSG06ewd8vG0TUKjGhnunbbxpgAVDfBa0yLI8lRV/qKUW4LdS6oQzGpbqJwNzEeR8vGDhfGgSHicsPvxi/52DyhgxKu9b67MkHEU+Sp0i/d8a5pYs3ZuxoIx2/8JVNpsjDfPAn2ofEwMkl/MKPCdeqLkNgeHilKtmkfhUbNmbMqAxxKr4ahl4BFOIhgtKl+y7zj9IFroJ+xWYQBlQOyQnPHcrbogqPxa4jv1zHd92g4FGxEKiKrLh4bexCKJYMC6SfcfUTfhDxEQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(11063799006)(261009223027099003)(261009221227099003)(13003099007)(18002099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	43XhtYXffuoIscJjy6IuosfGscRWcs3h6mvUIHbqgWopGCjtgDgSiKhJOdWZeJIYoY9o87YeR/XuojiPzibgge06pwhMXy9zm1XDSWkJFVXA3QWSTWtFs3SPXFsJocVFa5M2CqLVsyLaeygGJksq8GtdW5I3lqV1xOfX49eFrwUosANUQjSwlF2vIvV4wzTdhV8owfhf5Je//BoOo2s/GDGAtm+qfFQTvHQlEATpSY2VyQttNhptj9N8vpSeMfSdqw99NYZeoOo1P5ksL7Gss0r3cvBJV/MMg/beIK5pXNkqBITjVIOW4HWLw4D43v17Y7O50FtSNaFBTrkj9z9XwnubDseu4vBH4rcARuvgtJgKLiJM32Poq2qlnJxo/TnOK4oe4RzPZaUY1XM2wHpDjyxwKwpY63oep+zxAwu1K/k6vShZ+NmzLbjAGmFs6YJY
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 18:11:25.1779
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ff572a1-9fdf-4ea2-01f1-08df5944802f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE948.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7135

For AF_IB, the active side writes CMA_VERSION into the first byte of the
private data, and the passive side parses the private data as a CMA
header before it picks a listener. A request is rejected when its first
byte is not 0, or when its first bytes look like an IPv4 or IPv6 header
that leads to no IP listener. RTRS keeps the first two bytes of its
private data zero because of this.

This patch leaves AF_IB private data alone on the active side, and on
the passive side gives a request that doesn't reach an IP listener to
an AF_IB listener on the service ID.

Tested with the patch applied to a 6.12-based distro kernel (it applies
with line offsets only), on one mlx5 IB port, with the listeners and the
clients on the same host:

                                      before           after
  AF_IB RC, first byte 0x21           got 0x00         got 0x21
  AF_IB RC, 00 45 ... and 00 60 ...   rejected         delivered
  AF_IB UD, 21 ... and 00 45 ...      00 ... and none  delivered
  AF_IB RC, 00 00 ...                 delivered        delivered
  IP RC over IPoIB                    delivered        delivered
  AF_IB with an IPv4 CMA header,      IP listener      IP listener
  to an IP listener

Also built on for-rc with W=1.

Changes since v1:
- Also fix the passive side. v1 only stopped the active side from
  writing the first byte, so the passive side rejected those requests,
  as the review of v1 pointed out.
- Remove the mention of nvme-rdma from the cover letter: nvme-rdma does
  not use AF_IB.
- Drop Cc: stable.

v1: https://lore.kernel.org/r/20261213152239.13928-1-yoav@nvidia.com

Yoav Cohen (1):
  RDMA/cma: Pass AF_IB private data through unmodified

 drivers/infiniband/core/cma.c | 54 +++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 19 deletions(-)

-- 
2.50.1 (Apple Git-155)

