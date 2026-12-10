Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932708;
	b=Ij2OGrFR5BI7gPWF6bVN2EOtmNVVJX+oZW0Kl3UF1vaGx86gbnNJ4Tu4uJ4A8/ObuELP
	 Pn+BbaXcRR+Aj6dtzFGifsIZjPA8WndN6BiGqGWHxAvti9bXszVMKQzgrhJ3wO+wfCXo2
	 QrU25GKfTvq9dMupEiP8jlvoxcDykxStepRqcXVaSaN261XhWleH8I4sSULj0w6Uiif4H
	 Ww15NnE6nzbiXw9Zjl03LY4Ut+RqyHh38rf7IX8CQRF90K+mkFhoKUUq91FWWwRPmLLIB
	 Hwd+LfdZVQFABQNxpMScmzbULzfwgTu3K6YKDAOMqXfMqv2OduNrEMEjhCNRqGK799Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932708;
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
	b=nLTvxpzvvPrb9H/Dx+MM+w86vQdU0BTwkGGBJDDWASqg5zdfGd9CT50QQFeNHXib+HR+
	 D4tLNnwHOHehQIkIg5lomwieAbCtTQdq1dFnORDCR2FSlELugeNBbIITIzdCF6wOLs9tt
	 bIryl7qXhu0M3EPGyc25ZW1EC1ZWoGKHHw5tOKJD064EQ79BEMM8q8u5EKSsRP525ELiV
	 7C9hOX3Lp7miRWVYDLgtlcOU/ZrGFwVRkcQDaatlPXl6vWWN26hNVPWCS0W/EmWV7sy7E
	 DhPzMMCxhjzyd1CgYDnze+j8OyrUKx3pcdRQ1pfNTjQsRlLLy+YnsJ0QH9Iq1npFsTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aGiyGhtl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.6
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011006.outbound.protection.outlook.com [40.107.208.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7E9606A31A;
	Thu, 10 Dec 2026 19:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aGiyGhtl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LROMxqV2xhmfhzY5vlG2Ti8R8KZVY5lIVRt1ZrVsyOgf6NVzBMbrAzOQkteoD8jS/o+Gp0mNPJ4zqCDZ8Y61sEFf4bSV861jFaV/FmCC4S5epB0FHz9EZ72Mh2DbHnjH/aPfV7EJjijSA8cQfhzdOQGqsKW6JX6qYMpaemZnMC2TITRo/TdRCSrTFCL3kpNleCY1Sz8JYNw8JugcN3GHNTSEEjhlbbq16s67EI61OUVLB4TWQRDP43djySAIzZlgtvq4hlcdScw/OpRQ2z/gxQNi2TMxgb8WaMbj/3wuDlJ5+EDMNBBZUq2U2v26ZbmhttiQwcG54ZOYGyE5X/vGDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qZRjKETKswCRxCPv5BVfMxmPlzckFaooE91pkh7/nsY=;
 b=I4vVLrODRBjEcWbA81QG5DjQN+YsXQYWMH4nsHPmqc/Wga6jnST6bUfDt36GkjtcdFQvN1Gt6SDT+8Flje1kp5r+tdGMhS/e3kcDMGuNnt2hz5GEYjo1IZORAXeGY6XhTZplXmy8iM35r+BqWOx8c7UL3Lvk5uw7UZr7ghtVKJ84GHjIFJLFSnyeMHSGHNs7INnMygsOeXdprvvdGh7Pk4f8WKSqc4GTsR7g9jPYaEkuiLV6c4onffcKWVphIKQK9JLH7ozjY/38r7Yv9PJrBIdQTPkM2yA54z27O3TxiCJA54UT5wNMD38jrOm5fJTsX2w1RkaqVPJr0hZV0AoIfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qZRjKETKswCRxCPv5BVfMxmPlzckFaooE91pkh7/nsY=;
 b=aGiyGhtlPe6lzoTqc/UQWxNFE95R+vZcYgsQWjgNE7QMyqypB9OLsVJlOCdLcqkWSEHZnPWcX9pdFXUQ2UFhINBo0R1ZmefR/fqKFU+2M+PjCfx3DhIKbW7tnMwMcRtJ4jONUdGrl6qPTq1vLxhzujB2rjNBGKDMFHduhM3J5hUB/3uOqMrNgsdEPDGTsYWPn8eqoINZwY7JXjnJ8UmeSUlyEdEA1Ggx23hZ6ZUv/TfWt47GaHhNz1mGbk3xhLHRUyT5jRiak7xIJ9B0h6J361Sdv7hZ4pSpPSHL+4WNGCTMcuqui/YYqKqen4RkPt+ZNrG6Ld0axZvnHFkjT++n+A==
Received: from PH7P221CA0051.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:33c::21)
 by CH3PR12MB570539.namprd12.prod.outlook.com (2603:10b6:610:346::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:58:20 +0000
Received: from SJ1PEPF000037A5.namprd04.prod.outlook.com
 (2603:10b6:510:33c:cafe::1) by PH7P221CA0051.outlook.office365.com
 (2603:10b6:510:33c::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:58:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037A5.mail.protection.outlook.com (10.167.244.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:58:19 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:57:52 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:57:52 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 10
 Dec 2026 11:57:44 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Alexei Lazar
	<alazar@nvidia.com>, <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Zahka <daniel.zahka@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>, open list
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linux-rdma@vger.kernel.org>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Mark Bloch <mbloch@nvidia.com>, "Narcisa
 Vasile" <narcisav.kernel@gmail.com>, Petr Machata <petrm@nvidia.com>, "Saeed
 Mahameed" <saeedm@nvidia.com>, Shuah Khan <shuah@kernel.org>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Stanislav Fomichev <sdf.kernel@gmail.com>,
	"Tariq Toukan" <tariqt@nvidia.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V6 RESEND 1/7] net/mlx5e: SHAMPO: Check the decrypted state for all protocols
Date: Thu, 10 Dec 2026 21:57:11 +0200
Message-ID: <20261210195717.2766996-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261210195717.2766996-1-tariqt@nvidia.com>
References: <20261210195717.2766996-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A5:EE_|CH3PR12MB570539:EE_
X-MS-Office365-Filtering-Correlation-Id: a69232d3-b5b5-4423-633b-08df56f7f069
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|7416014|23010399003|56012099006|11063799006|18002099003|22082099003|3023799007|10067099003|261009223027099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	O18i5aAhip5DPkf1ke4xlh5EYfBSLb1Iv2YluyKyH1gRqFvBtsAzCSIMN0oazVzDqm1IirzJXEyjKNutWcGpJuWyCe+i5N2m1lC3O7EDQsUVhZBISV66mDCuc41MeJBErTHyF2+jLrK5McSEIiCdjdJt9VQ7zJzb7bp71TydzEsWZFyRTiUmT4XXCGqt7It8KuGDyogf1TqWnUmJk/X1bETUq/oToGcLFGVsSY9U7nF3QmyF5DlGWfLmzYJBNrI07pZbXrCdL+lrV8Q0Ef0QyDnzyTCm/q9lXdgALvPkXykZBb/pavJr3ZxduXbNB50Bjzn5yKTK8nF4qdYIDQEEKWjMFU8tXxJA+yOuBobu5pCbd67IDLS2NySjwMMVr3bbXltM20RSkip950QG9wWHrsJr7JhBlrDx9yeGXrBqHoE0vpI0/Sk1mJr+EMQxTEujkRjkWKG2203m1PJ0ZLs3OVKcnMi10pPmELO0R1xXScdRtc3YDBWu02HvbSRV46JEPTh6G7rqkWKeySum1bbecuIsEMhaQNbJ2XtriXjA+TegW10DxZnlMudj/nqWqqil9kIlc9otBl0rjkwqJml+6mw3S7tXJyw1fZg7RrXFE+cVp8YfZzTq81mJ++6oB0ZiVmDOn887ajsUb5iPl/T1WqB4BrmolpLae+z645BKnYBPxQnZIp49WtEunivD57b7tnbxkwx1uV6fFZWobcKAKw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(7416014)(23010399003)(56012099006)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EbqF33G32fzdojVEwwnEPr5b6FXOz+iJZgYIRyH5C5RSTETq7XeyYNMzymvgFMJVaQx0lb2iXYyf1q9bFkGH42rIHsqohYRq1qFoVsGRK0fjBZCo+a5c3VN8r//ngMf24V94h3jCDlZ2c+fqO/SCJr1XH2dfLtMGwprkKsYRio7hebRbPMKMFppJNXIFHsqA92dTdy11sKq0HTXxCuvMPRd2iegZpb4FBvjX3dc6F/dsy/qg+HmZRxbUKgTjKApFxN+uAufIRGVzY98UIawEpgnXXZ8TUabdYB8hquq9eSz28bp2vW6hk0ry/3fFLxxCzM898K5AovbywOJ4EnQu+js1BlA9kUk9zH/9uYF2PvEt2A6YBrMS2puG4NkpQ+0vC4EQ5yRQyAz7WY+PjYnX2a7BJQfuS0OeUZfRZLU3C8AHE3j3hq7Ps53July00mgU
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:58:19.9889
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a69232d3-b5b5-4423-633b-08df56f7f069
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB570539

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

