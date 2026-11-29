Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953898;
	b=rTR2D0Lg12AzTt9rhRo/xGj0oJZ0Avli2K3K/fA8aP/OPXyzkSTMYJxzOSRKUpyJcKDS
	 cLK54LKRrD9skgWwp2AM64pjFfZslEUkSpqJq4Ts9+jSHq6c24aey2E7h/TlDjqMrcd41
	 lfDz7kaZogU3LHsZE5lpN8hsi6QCaQVtieD5XFX8BqAD0agXchWgyfGRNkYJC3i8YdK9L
	 qg1FJ8DYSn76uhrvz2jUu3G+Hn+HeQIjhH/rgqNxdhI7chxmBRc2rsrL5e/Xpokak8tul
	 N77H4ZYqpjiTfj2RX9UVE7TfTsy7VWx4otuplJJkGeC3ETCxJS/6iUuUfHfcQ7fzKbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953898;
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
	bh=HjnHBg9ZI6COISvql7EkzfBmLBMzCNCP7mBBeQ8fTfI=;
	b=rfI2GEN3Hvaf+WTNy4Y5uVOSw1P+/RKkg6sn+vgdnmf7+PbTWBw84+DJldWGZIYy9pAR
	 AFHQ9VcfGBVKwbuLamo6yG02iNAwdMquUCbD05U6AHPIg/7JQp1r7DZJf4Ob6gtRHTKiZ
	 CTy1rPm3YxgSRdrDn5v3v0K2LsGl5bnNZfjaTGM7qW1ZWfbX5PG7vqzMLBaZ2mVfmZ/IW
	 Ecvsde8sOGSS5qCy6OhvO+WH2t1tf8SC50oYuzdC/fSondfPBI0vkiRsH50Y8jLm2daBX
	 pbkSb8qcZ1xyJy8znBk0XiGlp3esDfgwzLl2iNEFNrDY9pDg0S/FfhCi9o+yUNTX/ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ho9JmJSc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.39
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010039.outbound.protection.outlook.com [40.93.198.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD75606A334;
	Sun, 29 Nov 2026 12:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD75606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ho9JmJSc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Doi3DFSu8TzNOu2qdKV1pH5l7K3kocdrJ3Ux1z1spdQyouSAj3Opau/wtSAnc90wO1lld2DYwhL2p61ZJ593yPlph+HeJVS/u7bk1QSA4dS3F2mRJe0V4CX3x112PB50jIMKE/5NH02jj/cgLrXVxN3Sh5a3mK0BvVySr6C9jLGbdApAPf5VMEckvOneGNCf7gg/5VeQp2mWM+8nVM2v6VGoB4bBvlA0q+gCLbBefWELE49BtJUfm74A/sa5O9XVjADdv0RVefQICrli9CeH6CZQLpQnt/EDseDjuSOvb1LAET1S6ajqdkSwrP4kY9UwrUHJExfutxdUkiV6UA7Ruw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HjnHBg9ZI6COISvql7EkzfBmLBMzCNCP7mBBeQ8fTfI=;
 b=a7l3O3N7BSrzlfxd4VxpxVELCrJsZsEfaWzIAEq+hb8mk0YIyJb1/mMzlbZJma08bawrO83cgodl+HsILJxy9sGD5l4WNMsqo0cjZH+gCh/Xd73Q37scLtMrDEfegp83mld8BFFeehu7zvJTDOhcvA3GBPtuqGUvTYOLAS/KZLuJnullMAZCk5ka5SxlwP61gQtoczagoWYoz1Aq64vet/i5qsuGpkYOtiUnq/e77kR7Q5WOXlvudVmhPl8B49vlC+YTIyq2JHXU1qZW9fxAW5UWb2Vnj7jEBC4Peojl3PrgXDWC00G3mL3IHWlfFaIfGen8WqI4mk3O1SNMSEWY8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HjnHBg9ZI6COISvql7EkzfBmLBMzCNCP7mBBeQ8fTfI=;
 b=ho9JmJSclf3xV4ozJ8r4lPMJY4mlvGflK2IPuTkeVUlzRISPIQKRX+dWOhhWE03rq+UoiDF5pwhidb1BIoyFdvMOwmyIIuz0aKx3f97aAPrnTWtroY0t5APT5/KcjQ62tAs2lsDgOmVrmvO19sCaXi8Mym9e/ePdtYKxrLESuuWOuZRdILunXbxEmYJ1cgupMyAUQmxNe0H+UDa+LggphXtA4w+StIrVKUgHUsS+AFSbd829gTKeIoWP0kehl3ezs3XZ+OkBHCuuaVpCfk9fabBpFgo/JleHDQemD5u5bqojPo5UEAgYF9GysA/F33sFSEQiLVLG12w2mcgpSjVIug==
Received: from PH1PEPF00013316.namprd07.prod.outlook.com (2603:10b6:518:1::5)
 by LV2PR12MB474436.namprd12.prod.outlook.com (2603:10b6:408:416::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 12:04:53 +0000
Received: from SJ1PEPF000037A0.namprd04.prod.outlook.com
 (2a01:111:f403:c918::1) by PH1PEPF00013316.outlook.office365.com
 (2603:1036:903:47::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 12:04:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 SJ1PEPF000037A0.mail.protection.outlook.com (10.167.244.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 12:04:53 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 04:04:47 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:04:46 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 04:04:39 -0800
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
Subject: [PATCH net-next V5 5/7] net/mlx5e: psp: Move RX marker from ft_metadata to flow_tag
Date: Sun, 29 Nov 2026 14:03:29 +0200
Message-ID: <20261129120331.1910180-6-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261129120331.1910180-1-tariqt@nvidia.com>
References: <20261129120331.1910180-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A0:EE_|LV2PR12MB474436:EE_
X-MS-Office365-Filtering-Correlation-Id: 111adf3e-e869-4a7d-4897-08df4e10fa2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022113327099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	EC6hlUgfof5cSufkj9qC2qHQjFkJRbeOel57Y8Dd1YX/ERYya/cs1BAeq8nehCaVHF8xpkEmlUt49/5+DBb5YAJ/FeSfpyjW5nCmdFq6Isw8rUXNQyWz2W6yeHIg8rtLDqKLbZPv/yl3FyK187fMWE/PmgBnjNA1ccCBBiEwJBmJPmMGOtP0hG3gWTkrQpLhKkxsTuk1W2rXuUR3nZueLlt3Ih1hH5TVAl3u0NWur9yIiXhQO+WmKbfkuMchCsVdgiyb+wU6stuvzWMo1sdKu/2M+ZYb76pcThFD3RPpYQVNANBxYWLGRZ4oBJhPAv/jJXylBcCEnZfVpCY07f7BQVb1eADWt8DxB+uHOamlK9+CSSJt/OEaRzl2m059ovsCp1WcfTqEll2E1xecoOSrJXg4uQc+WHzeBAo61cz2lbeKU9zBRX9IMgN6yT1Yy2Lhj0NANIgJFv3zOvAKCsNerOd5tJh3LDvfcuPepGNK7Y5J/0r43+hSg5T9aHUCnxYzClMuZIDPacFiXmcwfLeXSOTCkZGYU2kEqRWg7PcUjwelkoR3COqvN5Fq/hgRmnKag/zj3/PaKzie1NGlu+moHVzeWf8hGdhp+T42kAd921zddmKD9fxr6z3tofVfzKCh990WKepEaxza1hYLaFw6ew+Mo/O5dbcrt80zNSXHJqQec3anbT6mOmGwaiCfwA13
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tuQ5bEEiXHFbhvi0LfX8ref2G+AafJ4XR4WrAB/eFMO2Z7kbicF628IDbmgwPeTlByC3zx6MU/lQVp6Rk29tW2OSOnJJxtBLW8QvJaE203LmXDzEfEojHzsUxph89NqkuAWJhrNpYcY2FtkJQeAoe1T9r3ibZmHjmEmvMtbGiwpConVvYmpQy+xIyyuMz4hhMNeF4f4Vsh5LtJQb3O9q3gQK0Tr8HjRtPHvn13mlQLDU8FDdRqdL8Pccfw+pplSBDMUotmXW177Vza6ZTXY2+OTQ9AdpVaEdFrVRuLc6DH6NINE44y9dE503O/lr5Ayceo9KpWujxLHbTDdW/nLiSYYA/LIYNsOzi0HsOgBSISBPBX57d2U18LvixJM94pAwIAnCc7cy5d3uPPCZZ13haBKjRVrTlWhJPF8oD0paDAj3n0KJn6SjjvSsGjjQ+pcL
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:04:53.3262
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 111adf3e-e869-4a7d-4897-08df4e10fa2b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB474436

From: Cosmin Ratiu <cratiu@nvidia.com>

Move PSP RX marker from ft_metadata (set via modify_hdr action) to
flow_tag (set via flow_context). This frees ft_metadata for storing
SPI for future decapsulated PSP packets.

All mlx5e accel protos have to move to avoid misinterpreting packets
with high bits of ft_metadata as IPsec or Macsec. This patch is the
first step, defining a new header, bit layout and macros.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/flow_tag.h    | 41 +++++++++++++++++++
 .../mellanox/mlx5/core/en_accel/psp.c         | 36 ++++------------
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h    |  9 ++--
 3 files changed, 54 insertions(+), 32 deletions(-)
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h
new file mode 100644
index 000000000000..b6fcd4b63031
--- /dev/null
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h
@@ -0,0 +1,41 @@
+/* SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB */
+/* Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved. */
+
+#ifndef __MLX5E_FLOW_TAG_H__
+#define __MLX5E_FLOW_TAG_H__
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/kernel.h>
+#include <linux/types.h>
+#include <linux/mlx5/device.h>
+
+/* Unified accel flow_tag layout in CQE sop_drop_qpn [23:0]:
+ *
+ *   [23:21] = protocol ID (3 bits):
+ *              0 = none (default)
+ *              3 = PSP (HW decrypted, PSP header present)
+ *              1,2,4-7 = reserved
+ *   [20:16] = reserved
+ *   [15:0]  = used by other subsystems (e.g. TC).
+ */
+#define MLX5E_ACCEL_FLOW_TAG_MASK		GENMASK(23, 0)
+#define MLX5E_ACCEL_FLOW_TAG_PROTO_MASK		GENMASK(23, 21)
+
+enum {
+	MLX5E_ACCEL_FLOW_TAG_PROTO_NONE		= 0,
+	MLX5E_ACCEL_FLOW_TAG_PROTO_PSP		= 3,
+};
+
+static inline u32 mlx5e_accel_flow_tag(struct mlx5_cqe64 *cqe)
+{
+	return be32_to_cpu(cqe->sop_drop_qpn) & MLX5E_ACCEL_FLOW_TAG_MASK;
+}
+
+static inline u32 mlx5e_accel_flow_tag_proto(struct mlx5_cqe64 *cqe)
+{
+	return FIELD_GET(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
+			 mlx5e_accel_flow_tag(cqe));
+}
+
+#endif /* __MLX5E_FLOW_TAG_H__ */
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
index 6cc4b9d54f6e..20d7f14fb4ac 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
@@ -8,6 +8,7 @@
 #include "lib/crypto.h"
 #include "en_accel/en_accel.h"
 #include "en_accel/psp.h"
+#include "en_accel/psp_rxtx.h"
 #include "fs_core.h"
 
 enum accel_fs_psp_type {
@@ -42,7 +43,6 @@ struct mlx5e_psp_rx_decrypt_table {
 	struct mlx5_flow_table *ft;
 	struct mlx5_flow_group *miss_group;
 	struct mlx5_flow_handle *miss_rule;
-	struct mlx5_modify_hdr *rx_modify_hdr;
 	struct mlx5_flow_handle *rule;
 };
 
@@ -408,10 +408,6 @@ accel_psp_fs_rx_decrypt_ft_destroy(struct mlx5e_psp_fs *fs,
 				   struct mlx5e_psp_rx_decrypt_table *decrypt)
 {
 	accel_psp_fs_del_flow_rule(&decrypt->rule);
-	if (decrypt->rx_modify_hdr) {
-		mlx5_modify_header_dealloc(fs->mdev, decrypt->rx_modify_hdr);
-		decrypt->rx_modify_hdr = NULL;
-	}
 	accel_psp_fs_del_flow_rule(&decrypt->miss_rule);
 	accel_psp_fs_destroy_flow_group(&decrypt->miss_group);
 	accel_psp_fs_destroy_ft(&decrypt->ft);
@@ -431,8 +427,6 @@ accel_psp_fs_rx_decrypt_ft_create(struct mlx5e_psp_fs *fs,
 				  struct mlx5e_psp_rx_decrypt_table *decrypt,
 				  struct mlx5_flow_destination *default_dest)
 {
-	u8 action[MLX5_UN_SZ_BYTES(set_add_copy_action_in_auto)] = {};
-	struct mlx5_modify_hdr *modify_hdr = NULL;
 	struct mlx5_flow_table_attr ft_attr = {};
 	struct mlx5_flow_destination dest = {};
 	struct mlx5_core_dev *mdev = fs->mdev;
@@ -482,28 +476,16 @@ accel_psp_fs_rx_decrypt_ft_create(struct mlx5e_psp_fs *fs,
 
 	/* Add PSP RX decrypt rule */
 	setup_fte_udp_psp(spec, PSP_DEFAULT_UDP_PORT);
-	flow_act.crypto.type = MLX5_FLOW_CONTEXT_ENCRYPT_DECRYPT_TYPE_PSP;
-	/* Set bit[31, 30] PSP marker */
-#define MLX5E_PSP_MARKER_BIT (BIT(30) | BIT(31))
-	MLX5_SET(set_action_in, action, action_type, MLX5_ACTION_TYPE_SET);
-	MLX5_SET(set_action_in, action, field, MLX5_ACTION_IN_FIELD_METADATA_REG_B);
-	MLX5_SET(set_action_in, action, data, MLX5E_PSP_MARKER_BIT);
-	MLX5_SET(set_action_in, action, offset, 0);
-	MLX5_SET(set_action_in, action, length, 32);
-
-	modify_hdr = mlx5_modify_header_alloc(mdev, MLX5_FLOW_NAMESPACE_KERNEL, 1, action);
-	if (IS_ERR(modify_hdr)) {
-		err = PTR_ERR(modify_hdr);
-		mlx5_core_err(mdev, "fail to alloc psp set modify_header_id err=%d\n", err);
-		modify_hdr = NULL;
-		goto out_err;
-	}
-	decrypt->rx_modify_hdr = modify_hdr;
 
+	/* Set PSP marker via flow_tag */
+	spec->flow_context.flags = FLOW_CONTEXT_HAS_TAG;
+	spec->flow_context.flow_tag =
+		FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
+			   MLX5E_ACCEL_FLOW_TAG_PROTO_PSP);
+
+	flow_act.crypto.type = MLX5_FLOW_CONTEXT_ENCRYPT_DECRYPT_TYPE_PSP;
 	flow_act.action = MLX5_FLOW_CONTEXT_ACTION_FWD_DEST |
-			  MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT |
-			  MLX5_FLOW_CONTEXT_ACTION_MOD_HDR;
-	flow_act.modify_hdr = modify_hdr;
+			  MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT;
 	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
 	dest.ft = fs->check.ft;
 	rule = mlx5_add_flow_rules(decrypt->ft, spec, &flow_act, &dest, 1);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
index 9fd1ee789de0..f8eaf80653e5 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
@@ -9,10 +9,7 @@
 #include <net/psp.h>
 #include "en.h"
 #include "en/txrx.h"
-
-/* Bit30: PSP marker, Bit22-0: PSP obj id */
-#define MLX5_PSP_METADATA_MARKER(metadata)  ((((metadata) >> 30) & 0x3) == 0x3)
-#define MLX5_PSP_METADATA_HANDLE(metadata)  ((metadata) & GENMASK(22, 0))
+#include "en_accel/flow_tag.h"
 
 struct mlx5e_accel_tx_psp_state {
 	u32 tailen;
@@ -82,7 +79,9 @@ static inline unsigned int mlx5e_psp_tx_ids_len(struct mlx5e_accel_tx_psp_state
 
 static inline bool mlx5e_psp_is_rx_flow(struct mlx5_cqe64 *cqe)
 {
-	return MLX5_PSP_METADATA_MARKER(be32_to_cpu(cqe->ft_metadata));
+	u32 proto = mlx5e_accel_flow_tag_proto(cqe);
+
+	return proto == MLX5E_ACCEL_FLOW_TAG_PROTO_PSP;
 }
 
 static inline bool
-- 
2.44.0

