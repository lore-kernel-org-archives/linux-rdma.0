Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932725;
	b=GIG+7K6BpnGWa2Ns3b/6g1L1klyrLmzveEx58cuHAQ5GI+jVrh+W1jYw2PESSVpLqYJb
	 mayk+cJtcgoPi4LEYcnHyFH1NgVWz3sfl8HRTt/xYymy+Syws/GNahjDfv710hGejXRM+
	 uF28hdrWlL4seDW4/uQqiaAR4SQ9VxjGLPYGvqpFL564HHVCNW0AsnPSl5NUzdgyLVo+7
	 J5zhMoPnpQcVI/ky1mKb8i/PWdyjtTq99Cl2RXA204UXb67W2S+lrbcyhURH1yM6QkiOO
	 Pi3/rhoE8gUEglJT9ys4gyx3zt9KKH5SRaM/FVceksuJ/m9BqWq6pRCOn9p+/i1k8fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932725;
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
	bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
	b=NSpd46ZyFhWz4++4jA5v6fTuQISK9kgoE2Nu+aRzIbe1QWiQagUShOvkIZ7br7exnUCg
	 JArsBWMtF6vq8rjzmkxG4YpMTyECEsAmoIM5cP1BR0FPz0NWeVn3PwzS46yYbhPaNOR/u
	 cSdBNd6AJBMR85fXcqwq93Thqyr/euc6j7UlVloZk78W6VinQIrrxC3EWXjQye31flh/W
	 yY9iEyYs4ywoDnhESrkEMyaJ93giyyc54EcJU737x4m4bLhMLxXrc0CSxSAt5jZrXhdQD
	 KzzZDY5hFSbHYn9W7xVP8Co8FIQI4f/WOE+mfveNAi/btqOWVL4dYY/a56RDMJEJXLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JLMnGPZn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.38
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011038.outbound.protection.outlook.com [40.93.194.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B34E606A691;
	Thu, 10 Dec 2026 19:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B34E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JLMnGPZn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d2PSw6aD7kVcUn9P0vvNPYTQmyHbKyCl279ZmYMKFIO/O+Gok1gdEyPiuZmhxaEa2XifxsIKgYGB7d1A2ADosKoGjqQiglsJSS5eX/A/WrGcwpyGP0FWdvH9Q+HPVJwwJm0uHKH9sV+TO5SaQxVNuY2xabino7YbzV/GMGewfQo/oChZ+5a9awN3edfH5Zbljflvz1BmwcheyE+hhR1ZdSV3h2IIG+SExMyaoLnMrL4rtvWpMq+KejPZvoY0IshpworbwKEZpvUhsaazOl+T8L+Z6H7v2K7Lk2NwltZiOrIUnlAK6tK/umkV+t/F07Y/aj6xunKy/bxEr2N1RzygHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
 b=FaPy1KtTghZ7jsKVi8B6YJhD3nwZltUOp7LOSS3bqDf5CucOWjCO+H91KDUP7SLZz4OiYDNjTT2hdR53oyIwCC+geKqCKefChnu6FBR/9XYBDrauwhP5IHWXLpa5bmdX0/gDJKZZTr1p73TCby1igPS36wnaBG7KoFpE0AGntfNa5lVqjDTge++jpHxaqDgy6c5n7/8iEx3rH5x38yhAQXzv/MGTIOo1ubPnLO73DE8t/XBGlSCuGGtlRL1uLdbgXxKcUYSq80x97w4LWmgfHR8MhjJpvgWZn99yIrMbsYN+E+5ipno2NiNJBek16KfAViwtwwQ5dSvB1Lgs/v5PxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
 b=JLMnGPZn1KqlWaGpg5esGgxfeaj+JtOMIhBTiqTCZzBFljLtebRC17Ma0065515+kDqbUGtqSZ3nzvxc3RtjQvwCmftOsQ/faibJaVMyCCtAJuU1+fQJ+FzDMHHJbH70eV3FIqCKRnkjwz3ZPAhI4MgG+SBQ5f2YXKNdwW2YTBAlQRCaTHAXZEgfvwbxDtGg17TvviFcA0DauiChXKVKdHryhPJzf9x/gQh/ZwetFTfR8tXDhVNs6P0Pb9T5oryI+U3ypbnEGpkeGd6vfc/BAZH+2e/veIvUWta0BIY3hrQqodizJkb3wts1MPLZYSfD7nCetOCbaAHnSFKotWptfA==
Received: from MW4PR04CA0232.namprd04.prod.outlook.com (2603:10b6:303:87::27)
 by PH7PR12MB6539.namprd12.prod.outlook.com (2603:10b6:510:1f0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:58:31 +0000
Received: from SJ1PEPF000037A3.namprd04.prod.outlook.com
 (2603:10b6:303:87:cafe::5e) by MW4PR04CA0232.outlook.office365.com
 (2603:10b6:303:87::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:58:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037A3.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:58:30 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:58:00 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:58:00 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 10
 Dec 2026 11:57:52 -0800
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
Subject: [PATCH net-next V6 RESEND 2/7] net/mlx5e: psp: Handle HW-decapsulated RX PSP packets
Date: Thu, 10 Dec 2026 21:57:12 +0200
Message-ID: <20261210195717.2766996-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A3:EE_|PH7PR12MB6539:EE_
X-MS-Office365-Filtering-Correlation-Id: dc8a06be-7ce8-4e0e-2b98-08df56f7f6d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|36860700016|23010399003|376014|1800799024|11063799006|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	qM9dfdgca1ilPbvTNBKsEWIKLDbeRSe6oN4IriDeetBVHc1/GLPClwnmzcI5IxUtN7Wzq8PiL68Xo0tTU9JQ+mtsIdHuuG3zRekkhczq2JcgwVy7NmKAHtiIxP4RHSps43bKdjQBnPo53S2MoN3wjJnB/xykh9R6fa1RUDMsHrATHfHB8+pFmd6dXhQht6bZmleWIJyZgE714oaaqFPqxhcy5hcyDdfQYeMOuy3uUzafBFpjS9SM0RTcJxdEbakV0Z0RZ5bOgE5N8RAogTaEApqh4qFi45UF2H8WU3i1vEkCYymEoJAdzal3YJikpUsDqnLaAwcBNeJNTQUnpne2uIHu0b3osu0pX0oKk1bXEYn9V77c7LaRGA69f2MGvABnwPZg1KO3fVMUuHO/tWShtGfKQgyc94flSugBs65Ycpuo7sik6uAFdEy1oDYoGb8pFJQQ0tdTmRFaYdPJZZVdIoZ0uUXNJikHvDu6PUnQFTCvkGk1RjQnWIxf5nc9dvrFKucJDtTPQDDrAdg3ilaEcGcJE+8+Yh32VVsxLl8dYtGojXiL42qpLxe/AQDSDWDbIEOdEEA1nTzXdr3Askp6/ywkjMiBK+w77wMHa4JoFf31/KARWKdrizQ1x2AjtM9mxsruL0S4Z7OCY3LkW6dVdyUgsjF0dS3E47NCSOEYtZ8STunW3p+xgVH7yxCkmj3VV6eKhoJOF3efcjBJds7DzA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IacKctLKPRRGfkxKYfJN7bwX1g+IX4MlsnRjaZ78CtoaH8078QiSHaJCIJtuEg/urI9Q7NYEP6teZw6TcwCjb/S3w3M/hKNgTD4mY3Zgz/db9zTLl0EoQBxxHdtzLOl29Wngll2BjDDcmGndg0TLFxA9mik4wdYZew1cDy7gDKEu5KCPQlu85fA/SS9xNPhTfiaIbV2qKD8qSQkBULf94qEjM3WCOogpwnwrSz0WyzPdgz4xsGV6dX94vxjOWh9afqLRh0F5gVgc1hjFdMYn4lWONDZCG9v8QXv464Yo0JHWZ4MGbXhZt6wkYlPXQbvdgbpThT3JvU/UfnBai53wdvrf6sHnmkmvoFF6UACN6QWN2PqPcgoN8x2s+bPFtReg9rlZ5Sz3NiMe6N8rSlPJGm6Fp88GVAuGqim/rDO+qdL95t2ezuLFFVVnIUuKbWSJ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:58:30.7069
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc8a06be-7ce8-4e0e-2b98-08df56f7f6d0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6539

From: Cosmin Ratiu <cratiu@nvidia.com>

mlx5e_psp_offload_handle_rx_skb() handles RX PSP packets.

Add an additional flow tag marker and helpers for decapsulated PSP
packets and extend the handler to construct the PSP skb extension from
the CQE fields (SPI in ft_metadata and PSP version in flow_tag).

Non-decapsulated packets go through SW decap, like before.

HW recomputes the checksum after decapsulation, so decapsulated PSP
packets can use CHECKSUM_COMPLETE like regular traffic. Leave the
special case with CHECKSUM_UNNECESSARY to non-decapsulated packets.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/flow_tag.h    |  8 +++--
 .../mellanox/mlx5/core/en_accel/psp_rxtx.c    | 22 ++++++++++--
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h    | 36 ++++++++++++++++++-
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |  6 ++--
 4 files changed, 63 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h
index 1b6b0b3de738..cd10a74e2b27 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/flow_tag.h
@@ -17,18 +17,22 @@
  *              1 = IPsec
  *              2 = MACsec
  *              3 = PSP (HW decrypted, PSP header present)
- *              4-7 = reserved
- *   [20:16] = reserved
+ *              4 = PSP decap (HW decrypted & decapsulated)
+ *              5-7 = reserved
+ *   [20:17] = PSP version (4 bits, valid when proto == PSP decap)
+ *   16      = reserved
  *   [15:0]  = used by other subsystems (e.g. TC).
  */
 #define MLX5E_ACCEL_FLOW_TAG_MASK		GENMASK(23, 0)
 #define MLX5E_ACCEL_FLOW_TAG_PROTO_MASK		GENMASK(23, 21)
+#define MLX5E_ACCEL_FLOW_TAG_PSP_VER_MASK	GENMASK(20, 17)
 
 enum {
 	MLX5E_ACCEL_FLOW_TAG_PROTO_NONE		= 0,
 	MLX5E_ACCEL_FLOW_TAG_PROTO_IPSEC	= 1,
 	MLX5E_ACCEL_FLOW_TAG_PROTO_MACSEC	= 2,
 	MLX5E_ACCEL_FLOW_TAG_PROTO_PSP		= 3,
+	MLX5E_ACCEL_FLOW_TAG_PROTO_PSP_DECAP	= 4,
 };
 
 static inline u32 mlx5e_accel_flow_tag(struct mlx5_cqe64 *cqe)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
index 348fd7a96261..58143f1c4862 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.c
@@ -118,12 +118,28 @@ bool mlx5e_psp_offload_handle_rx_skb(struct net_device *netdev, struct sk_buff *
 {
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	u16 dev_id = priv->psp->psd->id;
-	bool strip_icv = true;
-	u8 generation = 0;
+	struct psp_skb_ext *pse;
+
+	if (likely(mlx5e_psp_is_decap(cqe))) {
+		/* UDP + PSP headers and PSP trailer were removed by HW.
+		 * Construct the PSP extension from CQE metadata.
+		 */
+		pse = skb_ext_add(skb, SKB_EXT_PSP);
+		if (unlikely(!pse))
+			goto drop;
+
+		pse->spi = mlx5e_psp_get_spi(cqe);
+		pse->version = mlx5e_psp_get_version(cqe);
+		pse->dev_id = dev_id;
+		pse->generation = 0;
+		goto success;
+	}
 
-	if (psp_dev_rcv(skb, dev_id, generation, strip_icv))
+	/* HW couldn't decap, do it in SW. */
+	if (psp_dev_rcv(skb, dev_id, 0, true))
 		goto drop;
 
+success:
 	skb->decrypted = 1;
 	return false;
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
index f8eaf80653e5..c974cd73644f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
@@ -81,7 +81,26 @@ static inline bool mlx5e_psp_is_rx_flow(struct mlx5_cqe64 *cqe)
 {
 	u32 proto = mlx5e_accel_flow_tag_proto(cqe);
 
-	return proto == MLX5E_ACCEL_FLOW_TAG_PROTO_PSP;
+	return proto == MLX5E_ACCEL_FLOW_TAG_PROTO_PSP ||
+		proto == MLX5E_ACCEL_FLOW_TAG_PROTO_PSP_DECAP;
+}
+
+static inline bool mlx5e_psp_is_decap(struct mlx5_cqe64 *cqe)
+{
+	u32 proto = mlx5e_accel_flow_tag_proto(cqe);
+
+	return proto == MLX5E_ACCEL_FLOW_TAG_PROTO_PSP_DECAP;
+}
+
+static inline u8 mlx5e_psp_get_version(struct mlx5_cqe64 *cqe)
+{
+	return FIELD_GET(MLX5E_ACCEL_FLOW_TAG_PSP_VER_MASK,
+			 mlx5e_accel_flow_tag(cqe));
+}
+
+static inline __be32 mlx5e_psp_get_spi(struct mlx5_cqe64 *cqe)
+{
+	return cqe->ft_metadata;
 }
 
 static inline bool
@@ -116,6 +135,21 @@ static inline bool mlx5e_psp_is_rx_flow(struct mlx5_cqe64 *cqe)
 	return false;
 }
 
+static inline bool mlx5e_psp_is_decap(struct mlx5_cqe64 *cqe)
+{
+	return false;
+}
+
+static inline u8 mlx5e_psp_get_version(struct mlx5_cqe64 *cqe)
+{
+	return 0;
+}
+
+static inline __be32 mlx5e_psp_get_spi(struct mlx5_cqe64 *cqe)
+{
+	return 0;
+}
+
 static inline bool
 mlx5e_psp_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
 {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 1586cb2404c0..6362a4e35223 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -1405,10 +1405,10 @@ static inline void mlx5e_handle_csum(struct net_device *netdev,
 		skb->ip_summed = CHECKSUM_COMPLETE;
 		skb->csum = csum_unfold((__force __sum16)cqe->check_sum);
 
-		if (unlikely(mlx5e_psp_is_rx_flow(cqe))) {
-			/* TBD: PSP csum complete corrections for now chose csum_unnecessary path */
+		/* PSP headers stripped in SW so CQE csum no longer applies. */
+		if (unlikely(mlx5e_psp_is_rx_flow(cqe) &&
+			     !mlx5e_psp_is_decap(cqe)))
 			goto csum_unnecessary;
-		}
 
 		if (test_bit(MLX5E_RQ_STATE_CSUM_FULL, &rq->state))
 			return; /* CQE csum covers all received bytes */
-- 
2.44.0

