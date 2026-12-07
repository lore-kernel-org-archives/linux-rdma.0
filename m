Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675858;
	b=NhVR6hYOnr82JPrceWgv7V2x41f279yyoF93hDdu5xco1g58zMI2c5/hnILeYmeklgRH
	 s9PqTG730nJRqxeL9ve3XgEDMKgEEXHao4oa3mQtpv3U/qWlZHNEZUmbAy4Bt6wGxEeKK
	 DbBO1BNpkE1gA0FVyDWB7iXiUYFZyT1uMCKAlAlG735LJz4eTwNOtVuZ3M7fk0YMtYbr7
	 C7ZN+sH5543vCdvjRBzNqoiU6rXuFbUOkMN7q+8FQPLZDsNFwaOw9jVxzuflhMGbLVdvA
	 9PWnZm11mXyuUPojC8TxDxsqMjF4H3D02fxlDZ09dlpxdHkHlIsBYjGDkSvHmXqI1uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675858;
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
	bh=hAB4KVzrRu+svdH7lGFQonrfAeT7JZcKOPV3lPlsrtQ=;
	b=bNo09yJNfnR7vHR/F1t74Ml0EOKDjs9WaBDQxfDUnM93MUgXAiMVMLi4ByOebcNul6g6
	 ER5VZEcQMSflgpQzVkqv68giuDHeHH8l9Ur5Ta5Hs0/u7P558ITBPOiNHs09aM2Mp2xRd
	 XnT1LqMksXu+aCww/J8Tfz5mhluGtGfatPCFBftWs4mKlNj9BZqoYKRJeLd4xweguFNFe
	 kAdzxYq+YX1hQGgCcVh2yjs8bA2H0ZGWItO06Tp/4jNKcGK76yZgCLZ1cm6MVTXCUxkhX
	 sAOhOYHUsygtEK40tKe0jdf8HjH1BSTrwdx//DHfkvvneVJ+FonzpZv4PQvjg5BgZ6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LrKsVXEQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.64
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012064.outbound.protection.outlook.com [52.101.43.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975D3606A33C;
	Mon,  7 Dec 2026 20:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975D3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LrKsVXEQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u5f5oDk+FMrHuJ6ia8b87pWHNQTFjNHDajbHnOLmZDtxP8x3hcoys4X9YkVjVGmU1gbBptRGSNCS/VJuirOuSBBBf52RwC+MVoYrvOcI4mY+Di3vs1bKcw10XwB6zJuDR3ucp3T/87zanIGD940YfhfgjsE7lD0tWl7hNEL0hqU6AKAxvTUN2ewL5VQw7d24vQlNyH+ej6JnYNnZTQGaar4usvpawZJ/mZuwf+Ue1X4fQDC9fNxO/oOMOkpZsWymu722QIglO7tKh6rAJX8Fm28KVTv8cF7N4Rf4eEo1J1h1iVc86Us86jxQdUCV+ffB2AsZXLCDWp5C69l9K0EJDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hAB4KVzrRu+svdH7lGFQonrfAeT7JZcKOPV3lPlsrtQ=;
 b=xHzB4pu8fJPG1WaVtBNBlms2K+KkNsZdf+P9XZE/+k5KyjuiKRlk2pvGYXmpurl43ptI1nqx2HHM/vaeOGe1k6iVB4TpcUEp4RTXCXK7wyGtw44J3vv+jgzGsGwzv5s3zM8qJAEAlOPQ0ydjkr/inTng2QHwry36pp2KqFk3F6IwndPZZv1ZzVts2WCE1A2K2ZjuZmK+OUL9WBsUntsfCxf8PSRTFliAdZuZjyp4ao1Y82YYhNl1pWl0/iC+PaBEfS3c9gTZMuHv3v4pO/gMMsr5YZGepLWZ70PYQ1sE+hPf5vH3BuMm2nzJA/zMRl0hX+2ux5gmbUEMkj3Bm40z/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hAB4KVzrRu+svdH7lGFQonrfAeT7JZcKOPV3lPlsrtQ=;
 b=LrKsVXEQCqI7fZ6wQadfCaOCRPrlSMedvWQX/9dZ/S91kQt2kjmVIvhkm4vXDQKHYQLOKjKz7Us3/pWdO4B4oe0Ux3h2XISescz61R9MSzhJQ1v10emAG1w69slhtvC+xjK+A03XNkTyW+nhwU96cypLu8iU0CCCMCsDDU0KcZgLzVVPXBNTJT+5PDnhJmbzXM6Ps6HjtZqbQF8Tv69bJWBp8ZiQx9WGTcTi89MFo7Y/gX82nw5oStEUYHaB6BvHWnCcczMMAbaF3nfDmW9i4MAoZ3+rD4ebTbhXTHfKuOh1En/jpyJE7350QeGfKvoRuckvJMIiHHKsmlOARbeOag==
Received: from CH2PR17CA0001.namprd17.prod.outlook.com (2603:10b6:610:53::11)
 by IA0PR12MB7651.namprd12.prod.outlook.com (2603:10b6:208:435::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:37:21 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:53:cafe::85) by CH2PR17CA0001.outlook.office365.com
 (2603:10b6:610:53::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 20:37:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:37:20 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:36:53 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 12:36:53 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:36:46 -0800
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
Subject: [PATCH net-next V5 1/7] net/mlx5e: SHAMPO: Check the decrypted state for all protocols
Date: Mon, 7 Dec 2026 22:36:08 +0200
Message-ID: <20261207203614.1309090-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261207203614.1309090-1-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|IA0PR12MB7651:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c314f29-8094-4b62-bcb9-08df54a1e495
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	iMhXDn7qdpc3pwDAKdE82580LlfYIHkrt65g40dk+C68KFTQ3tOUQwBYXtnHGSH2V8GOvj91/da+9XMW4b1i5s4uVR8wo/8zUlHYDyT4TeYZR0/fVpj/M31bniWVujs4achAqlRIBMSyvQ9zfbcN935KtEXnv2co3/urhx/uTxk26ylnlguaPprDwVd7uoMSu0fJ/cMLcBXszCrfIEr1cbPFwIPeFB5XIHRvBTsj3vsrJbbgbgVULzQXVJMkQFRVXLtv7CXQ/cPkqybTTTDaEu4Eb+GaTiRlCpKNzuNIeJFMpdjVXPZiAfLId/3JN5Tiz5CuCzxruhKGkrDa1/Fk9KaGCFMjJ4+earSs8fLSUr9+zTQpKMegOp90EKeKUPJV00wxsI+zVrNSZWkwCIe/t3g0lsUKVmWZvnpteWPIyeO2VbFiH7cWzroTI8mogVBR0kJ/ADAJotcyd2XGIIqIZCcrQ55N5zMW2kXHeHf7bTpirx2phdS1aK6tTMr10LmVKKTvCGoKOdaZeWgKy0Z41oJkqML6TmOvssTsrI36jGq/5bvImZKbGXygjLuPJmS8I7hvtm/6qX/1vXbk4r4TVQWQMRHnQ071QjoNnvhgSYJFSs3wAMRCH1Fg3mIkhFQOyoAdunVek1z9jOhK2awVzCO7qRBvsmUdaNpgunGNonCrx4lywqyPAu94N+Wn03ZGwvSKd3YpC1VXh77YHZyX1g==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WJreAeSqKrZ2u5+7rWbfqqtwwYxQFa7jAk6jJwggwyj1qOUgfj7ovtz1k4EGJo0m5GDtlyeW9bjJUdIvt9kjWoVaSMpR7T8sZsdzltdBJHlOGHVkGT2LYYgjJjrjYdrFOK8XYPYF+eJ4CDf2CVcC+JHCA3mT3Q93luHqrB63bboGDTtl47Dyv9ofkvjD+39MNRLsZmR2yWll63/g+a+HnjvPbk4ZPhi5FoI/PSzR/McYCR1FRZOIhJCIwwb5f3cpdDTWBK4sgGuBDON9q03XFvZhBAqRNZrvy/lNiuaU1UaSCFH5pikT+9lB4hmxr1Hz8v2zBzkx5C0UumweKzwBxRYiTuF5SBNAZmpiXsNGJo9z6gp7UElG+OFsEHjehiXF+3ZrTz7/Dscx8jfSq2rJaHas8HMYrXD9x4x/GArMZ3qeBwgUHGcKbv5vAXRE4IZc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:37:20.9851
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c314f29-8094-4b62-bcb9-08df54a1e495
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7651

skb->decrypted is shared by the protocols that decrypt in HW, and
tcp_gro_receive() flushes on skb_cmp_decrypted() whatever the protocol.
The HW-GRO merge check compares it with the kTLS state of the CQE only,
so a session decrypted by another protocol would never merge.

Compare skb->decrypted of the session with the decrypted indication of
the CQE for all protocols, and leave to each protocol only its own
merge constraints. A protocol that sets skb->decrypted adds its CQE
indication to mlx5e_accel_rx_is_decrypted().

No functional change: PSP, the only other protocol that sets
skb->decrypted, does not merge its packets yet.

Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/en_accel.h    | 11 ++++++--
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   | 28 ++++++++++---------
 2 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
index 799e67d746a3..009a258714e3 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
@@ -218,11 +218,18 @@ static inline void mlx5e_accel_tx_finish(struct mlx5e_txqsq *sq,
 #endif
 }
 
+/* Whether the RX handlers set skb->decrypted for the packet of this CQE */
+static inline bool mlx5e_accel_rx_is_decrypted(struct mlx5_cqe64 *cqe)
+{
+	return mlx5e_ktls_rx_is_decrypted(cqe) || mlx5e_psp_is_rx_flow(cqe);
+}
+
 static inline bool
 mlx5e_accel_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
 {
-	return mlx5e_psp_shampo_can_merge(skb, cqe) &&
-	       mlx5e_ktls_shampo_can_merge(skb, cqe);
+	return mlx5e_accel_rx_is_decrypted(cqe) == skb_is_decrypted(skb) &&
+	       mlx5e_psp_shampo_can_merge(skb, cqe) &&
+	       mlx5e_ktls_shampo_can_merge(cqe);
 }
 
 static inline int mlx5e_accel_block_tc_offload(struct mlx5_core_dev *mdev)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
index 20e5dc6a718e..9cd7a1168c1b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
@@ -61,19 +61,17 @@ mlx5e_ktls_handle_tx_wqe(struct mlx5_wqe_ctrl_seg *cseg,
 	cseg->tis_tir_num = cpu_to_be32(state->tls_tisn << 8);
 }
 
-/* The first CQE of a HW-GRO session sets skb->decrypted. A resync request or
- * a TLS error is handled on the first CQE only, so it starts a new session.
- */
-static inline bool
-mlx5e_ktls_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
+static inline bool mlx5e_ktls_rx_is_decrypted(struct mlx5_cqe64 *cqe)
 {
-	u8 tls_offload = get_cqe_tls_offload(cqe);
-
-	if (unlikely(tls_offload > CQE_TLS_OFFLOAD_DECRYPTED))
-		return false;
+	return get_cqe_tls_offload(cqe) == CQE_TLS_OFFLOAD_DECRYPTED;
+}
 
-	return (tls_offload == CQE_TLS_OFFLOAD_DECRYPTED) ==
-	       skb_is_decrypted(skb);
+/* A resync request or a TLS error is handled on the first CQE of a HW-GRO
+ * session only, so it starts a new session.
+ */
+static inline bool mlx5e_ktls_shampo_can_merge(struct mlx5_cqe64 *cqe)
+{
+	return get_cqe_tls_offload(cqe) <= CQE_TLS_OFFLOAD_DECRYPTED;
 }
 #else
 static inline bool
@@ -109,8 +107,12 @@ static inline void mlx5e_ktls_handle_rx_skb(struct mlx5e_rq *rq,
 {
 }
 
-static inline bool
-mlx5e_ktls_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
+static inline bool mlx5e_ktls_rx_is_decrypted(struct mlx5_cqe64 *cqe)
+{
+	return false;
+}
+
+static inline bool mlx5e_ktls_shampo_can_merge(struct mlx5_cqe64 *cqe)
 {
 	return true;
 }
-- 
2.44.0

