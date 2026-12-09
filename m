Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829786;
	b=gAPYa5iZhuZAJjnLypATkM6qaxBISjU37JjCPi3FB/qLRC/ndVE1MpwhBncDzZhRkwY9
	 kSNmN//ClDTabs+5lFPSDrxX6FEyHpMAnVpkNLdS3bloHRdY+r3wTGsDwYYd0uh9yJfkP
	 UT0bwMejp/UlTSQtx5m+yigT1asRF+RGbGBaUZ3Kebw1VoMsI3H9j2vCjFMD61p/dcHLD
	 U8N9Ru9fwDHVG7ENIL7tul0rxYe67FijVLpatF+ZjDKhQ2Pqdy8l4m1fYoSHod/xmXSSw
	 NqtUR30DndpmZsARBAjSgb3cc3ZRvwioUNyW6WCr7Xg1DjYgTjtnphk5yptrNxGCIrQ==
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
	bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
	b=gX5IjGxHfpNOG3D7iLc/bGHIQxZ3Hh+hfTai76IYhY0pGJLyUNlm5VidjoSvqn9N3B7f
	 6UWPfJQDtbZaq5EqeC6kij29JPdweNpIN9ziOA0RpsQck93Zbzya5eRCzKsEy/nOqf3do
	 LioSC5WCSq67P8ftPfadFPpAan/9XuIeU9F94jF4YeuSoS5kTGbCGdBxYKClo8/cDxaOI
	 wgs6HUbubQ4J3Re+ZaNoMRM/NVIEWgaurjnHEHprljvBVWoK4L9TkkSLs8XOybCc88lnf
	 qwkas8bzgsirO1pPMD8BXrNGnSDv+CrAZUAMNXHqoDyyPRResZSv6Yo27Tf2XWWD6OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="VcHh/6yU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.14
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011014.outbound.protection.outlook.com [52.101.57.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAE1606A690;
	Wed,  9 Dec 2026 15:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAE1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VcHh/6yU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iigLwIKndsvXGQw/TRYEV15LGnz06BtwIax9xInOtZlD7TlcA1zwmdfSgDD8QEZxHGKc9EM09/Dr3q0cQIe+l5d3VojR52BOMxhyxb+3lIIFW0gudAd12VvGdSH2Yw0SbTQGGk8ckKWLrB3eLJDP5tOlaf8yfWwdtCuWbwGInEyJQftuDXYTy+/pqN72i4me5D0D7AByNRklGLUXmBXvFZQkPnIbFVpu/LD6LQCVdpz4LpGERFUwA7OAkff+H0eoRf2CQmbg/wbWMbn3CHeIDoKF+f4QRfyRd63Jn0T5zw+WFZ9kxt+HtyIsqQoxUD7MIapen4paCCwrHws4tSCl6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
 b=VPLG7JcodLxryehtSVsh/2+XsgVx2k7DeDfD52SCLkr9Wgtb7WXmSOTb4n8y8E/Q5jy3nYRlLx34WWc0BErLJI+qEumxJTigZUm7wQZlyGwG9jXbqZSDrIb+A3FijE4zULj/QF9WAuLAonTktRc97iYtvtgBgb/Zh3XrrnLv2pmE8+h7kSOkbYUWShxWJ5j6dc7mxrMHqUVzlFedz4/63R8AWjjIW6181Rlivc+P3IhbuylrL8pkBHh7DhtNbyJ5FpvsZ+VxZePB5mcXI6t2xyooLF92RgCnW4pOfdDsQOl95tCV54vG73B0OhfveA0q769apKB0WS71j2X4n/WyUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
 b=VcHh/6yUNx4IAbVtb+oGkbAaRo+0lS11zDex0F3EbqBWNCbJS3sm6wTY3ifMMeFPQvUIZftVm8lIL91JYFxMsJimxqIJUJ4bLXVfLEcxXfK22UoHZFMTEeBgvnzFciqsyDxCYnJ03eBb6k+AKNFQmhL5VnSuH9CemzFKBGmYAGhoLE1ee/jxV5TxqdXhMbEzbNEHEvHx+FnAQHJR3t5ClKhIv+AIbZ/NgmiLoQD9UJmsf7cfW5lNgoLMkuEgExCxBWXIjandjaC+7zO4qmZk8eFAZdG3oABXSXEaW9YmsNGn4UNph5pF35WeuYbKpnEei5Z9p+qTlO2I59/P9mpTnA==
Received: from PH7P221CA0030.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:32a::35)
 by DS2PR12MB9751.namprd12.prod.outlook.com (2603:10b6:8:2ad::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:22:58 +0000
Received: from BY1PEPF00026964.namprd05.prod.outlook.com
 (2603:10b6:510:32a:cafe::3f) by PH7P221CA0030.outlook.office365.com
 (2603:10b6:510:32a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:22:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BY1PEPF00026964.mail.protection.outlook.com (10.167.244.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:22:57 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 07:22:29 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:22:29 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 07:22:22 -0800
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
Subject: [PATCH net-next V6 2/7] net/mlx5e: psp: Handle HW-decapsulated RX PSP packets
Date: Wed, 9 Dec 2026 17:21:51 +0200
Message-ID: <20261209152156.2122708-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF00026964:EE_|DS2PR12MB9751:EE_
X-MS-Office365-Filtering-Correlation-Id: 18af79ef-a65e-4a81-4259-08df56084da8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261028144727099003|261026140227099003|10067099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	AivwA0NMOMfkqFRjovucme1KAEBWcVNi+NeEaKhLhrKkZKLIm+GVpGJoU+6kF0pcxkISTRLJyf0qbXPEaHTLi5TDO2tb7Ap48ILjwyDFJ9dzAt8SGW9MxhyU43ZmKZEGhR4l+WLjDQbxQZLQo76jN9B3Zn81PHvu9ogva4sH5VZfM1nJ18aBG+ghkX0x6szxGdHiLpth3l1bVq9VqQ7UtxoPnvYo9wN/63nr8Emcc0mQqppqq+0DgwDUil3p3YaCweifN9b2ZaEIf92PI8dOVJ0C1ZNpPC8QGGinwDs4RjHgF8ucyjeUWyf7HoG/hqheDVVIKbfIbOUkKQJsCCLz9ZZsNL++peq8FsSzXRFBzhD9TNPCvI86Aq9vez2rhYWXN70/zP8NEad8xhSXI4aENyjOAIj1uEPAK5sG3AV2Ti+EDxsLQ1/9lx0/ci9IpB7FWBEanBVyXgl6ep9fYvmqG7yHPlzxhjdlXsMzIFsDw7oBE9lE9kgSOhdbL0beRhW2BPflMSfLc4r5FKZ5qhszOi7KSPW4Sa/rPH4nuvkF7J37GpXPSIoJMvnb4MoI0EkLUyDC629E6nVy4TR1K/SpmJaP6e2GyTAcAZTggEv8Tdzo1Rh85CB2Q5OkjTGiokFEOvX4mNRra+ZVJlNuZaJrf66TKmRI88vzkgzukp1guZ8r0IjQhx8JYgMeDUhITFexydVZ4fE70aNpyw3JC1gIdA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	onrSRNE+DpsjP6maLQf/0FOMy1cz6XHa7m8q62ZLvcV9AYjPTkicUKaAEWKGfN7UGqVwaONhQZtn1BqEoLzHR8SFpYodhelc/5w5lJnbpi3tZnWRox1MD+8QlfCrrI/XB9R0nm4xAI8qFp1p3vAvoOvZw9nOp5xG4ijJpGpaCI+YLR5gG74zClxUhQeTHaA1QOLoVpj06T2JgWM2PDqWVMzGhwhhUywWl69V+Kb867p52Ef+hWNZeRhPx/gCyYwhcRRPkhsYYJwPwMUuM2mhgIdK0dWKpbyacj/3YxCxKjOu2jS9nqHnxtAiuRS7KMXkYaV8VwYdKa/iPxc9XBWKQt/ZlbCxYI1mEDJPhZQrmVvopMul4XgqMEQa8tGN77HDNnzpDYw48YuEGb+GbzL44Vd0TvVDuxZmBBAWQQWfZmmaVdbdSE7n3aDbzA5dqf1d
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:22:57.2130
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18af79ef-a65e-4a81-4259-08df56084da8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026964.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9751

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

