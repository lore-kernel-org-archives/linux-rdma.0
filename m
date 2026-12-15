Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324062;
	b=r66UbesH6dEXxyW1teY11V7GSWEL3Xmpf+RhRUZZ8XylxeDovWpg7BQn+UXNPypKXYC5
	 2/pNQFJqXOkNA4OJ1dmoo5xjlwi+ckwI+DL38FaFhLk9kehmBYcNay1wdf20uEqMiD8ql
	 bZBxRIuJZgZL+rGGjP4ZitukF0CuNAhk+RLOxgV2OYc9XWt8e2phxM/VEkJO/KBuT/Szv
	 +hCR06vvAteQJZxya9VwmKfdFle8dglf63aoG68/JBZqxfbOB3K8yReIut4+hNST15h8r
	 kYEg6aPZHy04MmPwZmgUX8wP1/CYRB/QAvHshotszxKVQowNsMljNcfcmh01neevl6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324062;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZIs9PXfo1u54PY3wWJV/8SBRTLGpYuA4iUkIshcYmaw=;
	b=y9MzeXFXSOKxubXuC6WgJ7Vmbda7pc+dHt/Jdip8RhCSHWfBLbO0IZUZ6PZcGxNDjgSh
	 +VTFNtuk/Y/BSj3rlejgGtU5pfqvmaXkrwuUfk72kXuaq6KDRFygcygXoiCReBQGzjPnN
	 gaKsmc4td3m3aY61QMTHAO1XxSROQFkt5sPoUJIWxajiTNEDDxVRwJtTVyP9zYLT/iXAV
	 Flt+LKrbAHJAWNGBa8hOFZLkiSIvUx3qYwUpO4aMc1tqhy7SO7dsk5oa63k/mtvarE2wU
	 N+rnDsyK8MxTQ+sKkZM6lAMP2WvOVhu1viPtIag8WEMivfAtm7o7kE02M55Zl2qc1mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CjLYVRga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.1
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010001.outbound.protection.outlook.com [52.101.56.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2E3606A329;
	Tue, 15 Dec 2026 08:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2E3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CjLYVRga
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ykqA+19xL+rcoQ2HWWa+8WtEEL5fnQsIcTdOy2RhnvAnu/p6zsurrZuM65H4LHd9dK/yo+Y3pjYjtzhenPgiz8dlwg9l8b4cEfM4E6n9EztoO7eRnOWJcKOS8f1Qfj8aJeCjhLm5Gpv+Kwauj5wuiBdz8mb51EiGz9WGQCBmiPv0BfMJ6uPZFaFXVYPV7qFHRhgIGM6vHDgej24Cka90tobC6htRnnnQg2hCPh1Q54IP32wccSFiyfEJldVLc+A4GiVJl/zilq/quqWHv0uG89utpdDDQ36APXOOcJbM9KiPE0Inc2QarmJ5Rt2FtDhh4QFnLY/8enFLpKSwolwfjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZIs9PXfo1u54PY3wWJV/8SBRTLGpYuA4iUkIshcYmaw=;
 b=x/v8WSbdoW/trucLKMoYAdr4I8XIRJ0LZZEAHtueOYw18Fujtl7Nua4ftWq9YsDj3GD532s7ID9IJFVUaNDKSw/IdXrI9TgJRDYuOnLxbyfLi/Dtu9DmOruWEQOYdzvp6o55jCTJkiJ3qeyPgbQbedQMQdVyV4ytMlJAUsvkhK4In3dhZhsP9To4ufx+jACqNE0fM9yGkLfC/zFaYBJsg5j7M5THTTRZeynOL+deqwUJjzhPsMB5A4+XfoiH4iMmWQvgJ5pdwj4kU5EZvYAeafZqp6bxXIkjmMr3L8oHIFlCKFihRdifRlSSJfORe8oWHn0OCtzbTXb3wCrJXOg3IA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZIs9PXfo1u54PY3wWJV/8SBRTLGpYuA4iUkIshcYmaw=;
 b=CjLYVRgafGub0L2n3sYRZGW5ZHIG+A2ygLXVRqPTCwN+W6fvaEU4gB1TCPRcA5GZmGfXGqIaIWRYEBlcrsTIziLIn5lDsHqLqc3a1h0hKKnWtrBdIGywitPXnZ1B9LV4W9jqgQQA03HlxFXSMI6vSNN8y+OwPLYdib8iPs2fz9KOGnHOieoI4DWCb3/Mt027CpRWa+zXCKRx3Yopy+yF2lYcHXF7R0tSJjIodptLCHC8/OMmqEBItfHQDZZqmzWOrqkTUZel/hnGFo3UOt1uW/s4/l9I38CdkiA/GNS1ICf3jyTJtM11UJo/36cLXz1LSn7YaUBvSe5csqX0QKySvQ==
Received: from BN1PR13CA0029.namprd13.prod.outlook.com (2603:10b6:408:e2::34)
 by SACPR12MB220062.namprd12.prod.outlook.com (2603:10b6:806:546::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 08:40:58 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:408:e2:cafe::7) by BN1PR13CA0029.outlook.office365.com
 (2603:10b6:408:e2::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Tue, 15
 Dec 2026 08:40:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 08:40:57 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 15 Dec
 2026 00:40:39 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:40:39 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Tue, 15 Dec 2026 00:40:35 -0800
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
Subject: [PATCH net-next 1/4] net/mlx5: Add sd_rdma_qpn_split cap bit
Date: Tue, 15 Dec 2026 10:40:08 +0200
Message-ID: <20261215084011.817099-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261215084011.817099-1-tariqt@nvidia.com>
References: <20261215084011.817099-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|SACPR12MB220062:EE_
X-MS-Office365-Filtering-Correlation-Id: 1da4689f-2905-465f-3bf2-08df5a8723c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|11063799006|56012099006|261009223027099003|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3lQduxSzoXFA75xkJ7aE6yuekMaURMdgviNLj2+PT6vPVXMMH3fh9Dd3NpSQ6nj7Le+hZnufAboPi21NmioH+YBUFc4IZE1xJFwYHLs+Mld8fpKoYFZHQkMEKBLDaUQSr5D0EUt1k5wtbLYhQWffd4Etp5fWuDUHfctjlblFFHF/nMKPDKuj5qaBSg9RIadoP9QRqFo7YOwSVz2Qcb2Mid7fVRXu6x7k6OvmsNfEJxmArmmdQu5WAskOMfyIPQ1kKmNZtk6X1XGIw1Mn4euPPR1vcWCzDRNZr50e5DiqHY9rmVHniknHpNr/YzKdNxWkm9mWge+Hrr8k0qGGD/dpU8t3jNW+fVa6bMVjnHeeqjFF/28pdp5H7V63ASn/emmTdUQ2YsX3u+Wi6mlR2ZzV4gaWk+MlINrbPTiqeYcYwAidegQledW2APwLWrIs2dU0hpMdjHE8eLS66E0Y3/sf0/6sCZCiq6jWH4t0rg7bUJkYUvWFG4rnnWODUDCwQWbMukP9Jefg+r7m5HcuqlCruH6naArzacl8abl5w7jD4t3nHonbLP84mZPR4EnggQHjYyoBr8JVUIXBglm6sDQVBkr1GfWmso+8vXf+AupRfXD1vFqr88vtQebjYF969u2iX+K25FKaxSWyYtG0jduXrfSHNkzjGrIzGyYWE/QBvIyhxw0o2NiFQKxMJ8DYqRaeMsfOwRMi57S5cn9bApU82Q==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qsMtjZ39x/zwhF4W8H2TpMmDR6ap3nH0wtylnYG1pl8O7OSsxfZOMJSX/szBRJIEjw1HHfWGYWeUaz5lP4mcAiBYCuu8NUKeR8kFYNtHWFf4esbD/ihxP3k3LeNSfahs5wIlLMDfAkxFNe2uCL5g0vyYwlx2JWaTrm6GAiO4UlE55tEV3qvYsts0diGcNaglD7RgAHvxxbdYeM1tBL+hvp7AIxN4RhEyqiKR+WTB1RlrVOwpXgRrwgpD8lmM3jtLTnbvcakSj9KApQvNuLq9VGluTkxt9kELW/IMGjh2zz/uRYtnSHhYwD54UdDlpDV0loYhY1BQtfxf+pVWnmNiY+4Ku499sprprLZgQB9PcOt+a7L7BQQR16rSaGLtMYYMRZKVIgDnLjmCJ3h78JzOoVgjjBlv7cyDG+6/4V2/Vh0t4a38FSU8gaz9riJSI62B
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:40:57.5409
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1da4689f-2905-465f-3bf2-08df5a8723c7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB220062

From: Akiva Goldberger <agoldberger@nvidia.com>

Introduce the sd_rdma_qpn_split capability bit. If set, the
device forwards received RDMA packets to the Socket-Direct (SD) PF
based on QPN.

Signed-off-by: Akiva Goldberger <agoldberger@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 include/linux/mlx5/mlx5_ifc.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/mlx5/mlx5_ifc.h b/include/linux/mlx5/mlx5_ifc.h
index db9453261346..ccae8065332c 100644
--- a/include/linux/mlx5/mlx5_ifc.h
+++ b/include/linux/mlx5/mlx5_ifc.h
@@ -2164,7 +2164,7 @@ struct mlx5_ifc_cmd_hca_cap_bits {
 	u8	   min_dynamic_vf_msix_table_size[0x4];
 	u8	   reserved_at_750[0x2];
 	u8	   data_direct[0x1];
-	u8	   reserved_at_753[0x1];
+	u8	   sd_rdma_qpn_split[0x1];
 	u8	   max_dynamic_vf_msix_table_size[0xc];
 
 	u8         reserved_at_760[0x3];
-- 
2.44.0

