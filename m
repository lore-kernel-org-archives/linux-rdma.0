Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214301;
	b=oHNV70TxdsSJrgLEM2eR+jpG8gaCoUtNFdB1r+affbIWk0xv8Xy3X8KedmLxhrzySLek
	 U9VPIzjd7v0uRuwW0faxsKJkZEqzTAf0/8FS/T1LCiIHOFqgKas/QFS1UmkGxvfZGvryh
	 YZHkZu8JZYcfVanHplLyqn71CyAHkaX94VsgN+LMzVpc3ZIG3M/j4f1PWrRl8EICQ+hNS
	 /3msxWg95B2db+a4GECcEALImgL4DR/IZ/K5xi93GEuRVizN7R8trilUpmaz/f0b1NMCD
	 v5+jHIfGcMDxf9sSNMFXC7s0rfOCKoHfmO3K010RFgNGuvS1m6/Qfc+MwlevRGtVFLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214301;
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
	bh=QRNFd8IgkJig0eLp/oRJxHsgwn0yIgRNXjrslEIkx58=;
	b=vc2yWg+BK5DtrmdvmbW8Qzm1LSNvFf0+6hR7SyHSOv+hA1/Sk712Dj31+QEFEbHQqUge
	 gSTODFKVmv7cualAH8wEy3iTbjkvUqEX9n3FyB03aXxbR/Qh28xdIoQ+0MO0Zz+mPCG4r
	 lr9DMwM5x7k1Vmzo7aimDLA6OPPXnVPsgCu6QxamJL69uhP3YAYJtxPK9gNJhKK7fJ1CL
	 hKP9Iqake1zoq0jE2CgH1zPuOM4d3LW+Jj+ML92s72DZ9QHeDXRnkS1B13Btt0JattlmY
	 3CUVOCJLSZqYnIG5TFYWU54Wo0TG/uodHZkUc8aGlqT/Yy9j4S2FJGMTirfh0ooJRLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=svSmhyTw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.71
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012071.outbound.protection.outlook.com [40.107.200.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2F7606A322;
	Wed,  2 Dec 2026 12:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=svSmhyTw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PqYJGb+1thxAQHG7aRo6whbSEKOmuGpLK9qePmu2s5LD96y82plJja7Ld14iNg5DRSIp8mV1cvdZdctIO6pMWGXtUurYV1+fWRfx7QSN72bBArX2FgnjFDKtSWqcOjwugZpHZxTR1RSlE5z/+SkxCOEjD0fSi76kC6rHBm9BRnIqKppu6mVRma+Z9V/TSssTgI+g0a7ysoKSjU7zvVHS6EQ45/cwyjid9fnDlvExxBM8LjvJJiHdEy4FMLskHvcjHnMFJCcQfRI4w5lWY+mSwBks9p/juWTm6p/0v9KBUhJTcO/GBeWPAEkoon2OgGWz6R0RXbaq2ol8mRgh72KYNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QRNFd8IgkJig0eLp/oRJxHsgwn0yIgRNXjrslEIkx58=;
 b=xeasMkJm4fz4pm2iKxa2LrCF3WfM3CmW3VdwAcZZLA8d1Bn6HMKkI9kV5hfOKYHSb2zBTymccANvkiC9RpmxYyzN+hQzrjWUzD9IHBqlHDe1UG158INXWJhXWrmsHuPKCF9MqF82Tsri5fkfLKOZkgOHCPk6DFTVzDQDe1EZAyQeJaLcW31huzS19LOKrYRw7jjmyjAVSMdztcgRhvfFErDEcTu5OMw1ujYxSrl01fkAzHxKbrZMnKtTtbii25AQ7ftRUf7bvlEwOgxXBjr2Ku4U4MSargcYGXGxU+40Dt+hvMpgnk/l5mVRj9PTpzwAbObM/rRJw2H0EwktE9o9hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QRNFd8IgkJig0eLp/oRJxHsgwn0yIgRNXjrslEIkx58=;
 b=svSmhyTwmQsCpARRESXW37H4Th7NFgvzPrjbDCDkjN8OAKibmTfnWwbHE22XVUMexpApFieS6uq8wSYsT7ug6nfiusLXx5JNCZI/0BEqWSWvoYzf+Awxp78YkiifEcKrnywnxIckBRKdrITw4tNr72ZeMEgg4z8mC0XLkpzIrQd+SXu59pS08DFrtSgKRXIxGN5W9ccUoq+gYBGjJRzlBKLxqZK9n5yth3U3TkBdjLSj75eYlMtoQeR9BPixjIEusX9pJkaTZiROIRTCsoTlvILgps1jBqcBscxlkLYHIOn2xBez4pRZG8AH3QNZ3BlYd16Vff5Vh4rmMYy7/f5ibA==
Received: from PH8PR15CA0013.namprd15.prod.outlook.com (2603:10b6:510:2d2::16)
 by DS6PR12MB422600.namprd12.prod.outlook.com (2603:10b6:8:46b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:24:56 +0000
Received: from MW2PEPF00014673.namprd04.prod.outlook.com
 (2603:10b6:510:2d2:cafe::35) by PH8PR15CA0013.outlook.office365.com
 (2603:10b6:510:2d2::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 12:24:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 MW2PEPF00014673.mail.protection.outlook.com (10.167.249.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:24:56 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:24:40 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 04:24:40 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 04:24:36 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net V3] net/mlx5: Detach auxiliary devices on attach failure during load
Date: Wed, 2 Dec 2026 14:24:25 +0200
Message-ID: <20261202122425.3433355-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW2PEPF00014673:EE_|DS6PR12MB422600:EE_
X-MS-Office365-Filtering-Correlation-Id: fa643a52-5a36-48f9-7da4-08df506f4660
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	LkL6dVWuZSB1byM3L6+i04KrW9mJqJUPrvhEeuNfxRp+S/PE5Vnuoyg45zMzkeVq5hBZmOyPQYV73spuRtgt7KCl2IiTZ+L0XHTlAeJMkf/3h+fuQxofiBiupaJ7bWF4nw+boceqgVPe7Sg5TEFvykur614qTydxkVhgjgLI+7vdyUw4zscwTidfHKiBZcpa4D3r5gxVFaokwXZtjhjjZnscaXxj2Ddlx3QzuAkA5JX2RqwMSrqMAqXiiL4FvO0RS0J3su5LgJSnKfiSLXgGXfdmZU2qekRKRJ2EBZ9s3JoLhoBlOm6WvhFSPOsEHABJpxC414ZxMS4tMmo3p8av9r1/+HZyZnaKNwAOKeNQAJiKIbztgk9iuwyooZaGE0Ps4DpYRylRub6614BK85NEW2G+I5LOGCByxdLiFDudQJcIZcp1p+dp4S2DGVi8OVQ71BmzvV0dshztDkzNY/XxtQDSNugQx1ddOYT+QSliUnYlu1bQFJXsrD/TPZssupJV69l0zfXQUTv6wbwe62RXe2SubnAE2Kpo8+AjkoM2+MhgprFH9X7la6v00Nnl+c6FQ87pnyJv/BF2K8kWhLjNjgXno6ZzFB499Sh6WYh88bq8OMDHY2sxCRzOs4F56nsnSkpXbeHIn7ubtAzxhstpG3LKlM6+/VvpjUcqDR0h2lzGo34pGpHjI5vfgZx93XGCzrgWqLdgqNNZhtr2eI03uQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KnWRcCP3hqjyEcvxlr2bTyffZmZ+sMw2afvCqIqK50Q4DeNsVBQ1vnlxZnDB+7Xt4VUeNkvu2yWRKxhqjV7VDxpfRLX/v3yYrqGqwci+LkWWHWYulbNudclWrX5MlG/27uFpiprZH/cqr+sXv/dYcS/qtBvEFkEJCTHMVRq5UAX+/4mK7t0aAK82LrT9IbbohDM1bLklqdY27VxggD/375dvWS5DyzsTwBL180TmrOdZM/3Q4iUGXVZaV0tKbgcCIxlknmivCmOZ/dYfkg3LXMB+v3Z6TffWOC19gloZ0N+0RtYhQ27L91yuGJuN7erRdVkSVBZw/547Co1RRgLCrF3mekli9tRAAMH97kLC1QLfV9vF411WVk3FMQZLBGBeukpUQpNaFQ41ZmI0hnXHHF4FXX/VsHKSCBUX9w28cA+nmUACv+Qt2fhxvlSMU6g+
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:24:56.1199
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa643a52-5a36-48f9-7da4-08df506f4660
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014673.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB422600

From: Dragos Tatulea <dtatulea@nvidia.com>

The device attach phase fails in mlx5_load_one_devl_locked() when
the first device fails to attach. The error path doesn't detach
the remaining devices that successfully attached.

Fix the above condition by properly calling detach on the error
path.

This issue was found during code inspection and was not reproduced.

Fixes: a925b5e309c9 ("net/mlx5: Register mlx5 devices to auxiliary virtual bus")
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Nimrod Oren <noren@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/main.c | 1 +
 1 file changed, 1 insertion(+)

V3:
- Taken out of a larger series.
- Targeted net branch.
- Added the Fixes tag (a925b5e309c9) and Reviewed-by from Nimrod Oren.
- Pass false instead of true to mlx5_detach_device() in the attach error
  path.

V2:
https://lore.kernel.org/all/20261110183826.2927274-3-tariqt@nvidia.com/

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index 0439fcfb9ce5..64ea9f720f2c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -1547,6 +1547,7 @@ int mlx5_load_one_devl_locked(struct mlx5_core_dev *dev, bool recovery)
 	return 0;
 
 err_attach:
+	mlx5_detach_device(dev, false);
 	clear_bit(MLX5_INTERFACE_STATE_UP, &dev->intf_state);
 	mlx5_unload(dev);
 err_load:
-- 
2.44.0

