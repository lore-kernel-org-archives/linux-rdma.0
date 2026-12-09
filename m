Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829786;
	b=X+V5/YZI8kA0o5+FvWHikrXvIZxELYAmCJn756e3M4X1+PJldWfi/VE7ruiimI4Uocur
	 lCiEeygoJbfHztiLjtXsIwCGNHz2pwGBQiQIEwIDdRG/U5IciEhzfSI0Dxn5OR/G1e27C
	 CuId30Gl4Ec1V952NtLmO5yp1HrbArnx7aXVnztb1hD8sDMaKYrNUh8V/0YJbgxgsyNJA
	 RU/jAOq4+A1fRcjubDTNLpvm9WD1VlxtCJlJNalzRhrOLWCguBk/Osnq/t7vAATAHDawS
	 B2fzbmhfvBB3LR45es9c+jHDgpJg4OgwemEx6asexjGqLl0Hwxgr3Kd1KrIXFeraNCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829786;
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
	bh=qZRjKETKswCRxCPv5BVfMxmPlzckFaooE91pkh7/nsY=;
	b=XCO0/JlkI5P47w5mKSB2CW6npJnjPApSb3qz9Tj7P8nkDSHE7DcLr8yvwDI5iyMBZjjQ
	 vyHp69s1w66tbQzeIcQItuDk8789Hkl21A+ElA35Vu9Aqvda97cZzF7g0SrD7HWnEQ7c7
	 pbHjxQi4OsYOWBMEQ0qBRCEfr9HWKvbdeyUHJ6nLNMFmMZEMFYihh6g8S3Syy3XERlLjF
	 Tq3NZ3xCGe4wN90MpunBTyC8vrmbi8s0opO0m5PneFEGoFmgt/flMQfWSVE7ADX84CpJC
	 sGUGMs4cciNtyhOxhxZeEvG9/R2mGMt2g+f2czuO3FBYgBdtK148QDMfvYNTB5jPiMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q8ijn9VJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.33
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010033.outbound.protection.outlook.com [52.101.46.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BFD606A32F;
	Wed,  9 Dec 2026 15:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BFD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q8ijn9VJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LRCADAYNYkzKPGS54DqZ2e5X0SVGTTKq04RgONTLpHzUB9LcNOchg6vv9KgU8OZNbF7gyx1P/E1RENGlKapAF9mPGWF3keYvFgqJNUdL2IUHfuim3B1PlTzr0XYOXhMMQ3EhU6SIMYojqTFBZmix7UuT1oB0H8pyi9ThPI+0Ft39cfpGajmWoUOsAgOnwJCY96brWdcn5VCrG7vkZviYDqQOPkqwrept1Sji/Nf2PQt0qzj9T/YT34DFdnkMHQ0KFPD3rBLnfPobudl/KFQgWWfSWb7mETkwyWbFowSuVXUXM0WC/OfSibH/9jJq3BMxwE9cQHf2gMLD8qojUK30jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qZRjKETKswCRxCPv5BVfMxmPlzckFaooE91pkh7/nsY=;
 b=xI6tYwOtwSbGMcehea3yiRY+gxSsi7BEU68aw7pd0PagvSgqfPoD+PIGWcZ5Me35IyGxzvZRO1C2LJL4LfwEBbwzLFi6GwOiOnF0KIeXciqLuh1NDmtv2VG6l6iHHzvgQb9kFn7wp9gAhpvxs2UfZAFc5o1HDQKjIGJ2Pr30s96vKgQHW4am3niAWCS+gXlrXeyqxLRvBjGuwAEumQtvr4r8IupxvpQuymxr5ozy7km59LTk+hDQpyI4imJY8ZqxXOSf3q2N9s93LcsuTAerIMJmMZRifpR2MPKYeFgcRdTKDqRBZppd05y+BftLlxTOsJ85ZGODFV0WSVgE1lDkuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qZRjKETKswCRxCPv5BVfMxmPlzckFaooE91pkh7/nsY=;
 b=Q8ijn9VJrzYvO+eExcJVQ8GTdBiZI3He6VnKR8AjhRD9K7VB5DBUgaSJNDqYRJusqUhEde/v5ZYgvVyFfEHK5CuQLM6VzzQ33g2boyL042V9vP9EDlhh4Mpk+kUOk5q/X89M4kikmQ/Cc6PhO8knqDdiqVHCrTpb2WvtI6hshRA60BzHhr1suMJQwKyfGlIezEIkiuOPtb/Hh3o4TPN90C0stNfL7F2uhHkXoa2aZllXkUv08c9m9RWd8G57mK4SNR5w4Zo11HarTxXBmRnLMerdTuUQY0jIFYYVtq4+r+I8Pp19zMf1KFI0Q7ggOVV3udhIVOoighcOwqZ1HovFHg==
Received: from BN9PR03CA0775.namprd03.prod.outlook.com (2603:10b6:408:13a::30)
 by DS0PR12MB8787.namprd12.prod.outlook.com (2603:10b6:8:14e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:22:54 +0000
Received: from LV8PEPF00000066.namprd03.prod.outlook.com
 (2603:10b6:408:13a:cafe::2a) by BN9PR03CA0775.outlook.office365.com
 (2603:10b6:408:13a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:22:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 LV8PEPF00000066.mail.protection.outlook.com (10.167.248.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:22:53 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 07:22:22 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:22:21 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 07:22:14 -0800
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
 Fomichev" <sdf@fomichev.me>, Stanislav Fomichev <sdf.kernel@gmail.com>,
	"Tariq Toukan" <tariqt@nvidia.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V6 1/7] net/mlx5e: SHAMPO: Check the decrypted state for all protocols
Date: Wed, 9 Dec 2026 17:21:50 +0200
Message-ID: <20261209152156.2122708-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261209152156.2122708-1-tariqt@nvidia.com>
References: <20261209152156.2122708-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000066:EE_|DS0PR12MB8787:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bffbb98-35ac-4348-0512-08df56084b61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|376014|36860700016|1800799024|82310400026|261022105027099003|10067099003|261021123027099003|261028144727099003|56012099006|261102123227099003|261009223027099003|261026140227099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	d00XeZgO7Cv5IyBkV04v8xvohnyO08kwy+7ebR3O+DFrJc6koorG+BSiYZ0Df9hq8joNNMgUY7fTvW+VvXEISomouhHcSdvK032T3iEeeuwlSYYdut+gYyyUNr1SAkyjZeshLXfoUBDpBerfTyN0dPUPs6A9zmwvXJVCwlNh/UdsHLDyAqxvZlF1e+DyOp6oheCSFWDEowRiKKQPVSNEjBAklWM7bk68Z9PlMKedODECKA2SA/xoPwmdh9vZyAPeG3UO9wMQqrzaqi9xQ2QMTmXZE4i7NEnxg3rkmu7ooaP2rwbCN4g6Ric6Lt35LJ2DufU89xDwESaMaOQGYuVVzOQ3trCwV+6yLSUwHVN4CVZHnvKPspKAJcU1/dAsRV6L1NKLFOLStpe84O2o2jwmkfoQ+SXYet35V6jYQJ9uekxFlnvs5hUlIEWhTkYpzbHJA0fYQ2TAUla79g1MpfH3W/2D5YSBlApiNxpZ1FtxP9SCX8xSYPCoyBiLUh7/9OcenoJUPL+5Q4yoyqzlK06n9DRu4gQumFjvhVqw94vcjPd0OYNN30AfKUxSKGNPrgLcbr+9wZL08HecZPIvtGMeZiBcKKwM+uG5X/y2Dc4QO6DvRrV9xxQ/WI0wqDFTfFG19HAqj3VnOH1q/M1Hy1BkNYJ2e7CDHiN4/Q9IRpHDpg5oqQrb4RDdOjftHxhd8wFj6Mt+YWoWO0XNZe1i/YfWMw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(376014)(36860700016)(1800799024)(82310400026)(261022105027099003)(10067099003)(261021123027099003)(261028144727099003)(56012099006)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kkJ/2kVqAeEAfwK8zbZ+2nyOR7HHwhIadBE/f0oikEbYs3sUnMLsG3taWlMPnkBXxKox4cRlJZo6UHNYFoFmouqA0gSAQHNnkgYrgIj0fZLGmUE4n4FjSTDksSfhGNeN9Zl7HwZXHWCXbXHOzVNq3d06rW129ZkJRSSQMyrjtegYDdlJ9lmSr/95wybVPuS2HsX54vJb7RGwSy98VKhtg23kfGsOQ1q7zowMElyovs3c7EKexVxrl3sAkZK/Q1tZWGvxFQu2DXuXl8/zN9QOrwrEknQwl+CcSL6/RdWLx4CTQpLO+lv12HwA4obw5ekRxZkGUOidbN33VKiXXFyg/36yS/xEicOt3X00JenbPEg/3ImF1HRrC5ouP8LM9S+9d3V5a1C159e0yOdY3xOifQg/TefywPHqR8JS+Ibg9LExchK1JrFati/gEIAYrDn7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:22:53.2430
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bffbb98-35ac-4348-0512-08df56084b61
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000066.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8787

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
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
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

