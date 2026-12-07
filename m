Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.93.194.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796675852;
	b=pSsi12cPHv/0so+4mVyu2Id8UuE+D39rudW7myaukjYORebMOlbMDoiEN8XSm86GtPev
	 OFcbmLchLMV8Ev9uDOg++1HOH7BhSO8j5IkvJ7mdR6xMkWHEzgCjALuXK3MRvTQ5Pok8N
	 0F2HXZrzbmxn3U5WKajNCmFKJ5Q5pb6JbHT0o2q7NWHe1ZgHrGmA5kULPSLKejm5hZjOx
	 H+mK06OsUgU8/lnyZ5TM8R9Y/WCtgQ6PfNwJd8paCNATmvcaUJVmQMMoCb9u7mbHhjON8
	 Fp+zQPPUwJYHahNudETIfdJ2US/6Nvx3QtpCDJ+AKnmwNwshFQTC1EHemZddy7Ksj2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675852;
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
	b=PLq7i4qfPhvkX7OB6TWygV9rd66lTRtxMMXkRJohszYYJ1a5gebbSuy4G2H7/yVuQHSW
	 mDX8eU7qKwti/W5p3QpukAscOjesKKL4Z9ntiIC4ykAMrXC4J5S1awNtLBlxNKHLrQMYr
	 ZU2FWThLO+a3fdu2ieGd2hvHNx+G+AwJjJBEJ4qTbx2AFyERm16B4p3jwUNf5tQwOkMIT
	 KRMVKGK0ur0S56HUdPp+IYJLd/8lshO8CjStl6bAHJj2FMjHRF8utTNmTAocgkDU4v0ac
	 vF1Em6QOeFlDcWbc22yE441RzYjvoucCMmzPFK+iNqfxoNqxdNWMfLHT6gMiMeAF/Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IRTFw5N8;
	arc=fail smtp.remote-ip=40.93.194.5
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011005.outbound.protection.outlook.com [40.93.194.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D05606A335;
	Mon,  7 Dec 2026 20:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D05606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IRTFw5N8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D/hBuq8VnVa+WgSnqQysd2AkOPZLCeq7oO8EbTyh6zv4SESllZjuts4VZqdO6KTorkCEacqtde10wyeRZZhF+98p/ALAtkIrj8CBi167z+5wyGaxUpL8tXUorxnH0E33DZawtKHqXugv8FYeofK+8oxsZG0+uc353Jc5iffwZp3ilewLEbig69dvjb0xSZIbAhI/5NIg7oP6TZxF2LNgUN6+njzaL4+xubtBlLLGc7cXOf86BIbBwexKiWeMS6H3n3LfPNjjgtMHvj/GB9Z2r09CETgJZWaBDFN2Mzi6u+PBi2O+K0JDf1RUsDlA/rs2s5ZfP5eHKo1r0pII3lI1Iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
 b=tbH1fEBca5nJQNfDTQ7IVGiWJW6YETw9gjhKWAlsip4AHmJ8udvz/W7Rdk3qPxnw6UGI0EHFXP35DADZzynbpWsIe/ZVOjvAVts1h98rSKbd8+elVFCZRkYCzvtCgyP12PN6EqtJNv/5FBRLBj2i83SoEb0olp50MIx58nJhh3/SUCC8922RB095/P82K9FHhistV1XrdT1BTHUihnRVs2/p3dVOkk4fj4vF2ZPWIx3EBIEVsSGxQ7OzNL/nusZQxFiM09gl3X+chyO4n7DTOvfU11OfY/DK6obWIY1JfTkX56dPv6xQ/bEw7J1sgsDZVRu+J3KCVMNL22T6MKex9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5dlxgUBtjwzwTpbyS4ZXTSzkxHv5RAAzqx0NUz7KlvE=;
 b=IRTFw5N839wohV0sbFcdeVVBX9i81wdaxh0ULUs4MD8//JAQ8mlyPv1MU1pKH2GRDabqknv9Zl4huuhMHMf3L+zZYtLiXW6rHAZExk/9295qJhn/YrJF/8ZaNCU6+5sBhQaBBX8Yuth8IYA7iXfF+Tc7hVOKRveUSg/mEuKEPlQhvy+sMakALMYtKT1tSbjVW+neVnORJsv0kI0CsKlBLVxTYpvaVdIaOaY5XVrAClvow1qiEJdZKOFDmSCldBWPpg/1Z5dRp40rsYoFyXpGYhA2fJmRwg8AgyLYoHCQFsDk7lWf1s34nBh2uP00c0bUVyEUSaVRRb7TkU3K4ZprlQ==
Received: from CH5P221CA0024.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::18)
 by BL4PR12MB9723.namprd12.prod.outlook.com (2603:10b6:208:4ed::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:37:26 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::2) by CH5P221CA0024.outlook.office365.com
 (2603:10b6:610:1f2::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 20:37:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:37:25 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:37:01 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 12:37:00 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:36:53 -0800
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
Subject: [PATCH net-next V5 2/7] net/mlx5e: psp: Handle HW-decapsulated RX PSP packets
Date: Mon, 7 Dec 2026 22:36:09 +0200
Message-ID: <20261207203614.1309090-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|BL4PR12MB9723:EE_
X-MS-Office365-Filtering-Correlation-Id: 0efafed9-338e-4b7e-e194-08df54a1e764
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|7416014|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cIdq3rOt0njJD+CFNmc16BDgR8huEEQMuT7zrR0VtZjFdp3LLZ+WRJPSPUSHoF3wRQJ3mDDi70qL70pTDKjjWKpyEtveMSKzFvyBHR5NQk8IpviZgtyZLeVflqHglZRH4YqM/37HFAfd8x8L6hpI1cOD9Tr6y5HK7VMMFFpnP6dzFQtn+G9AizYfsuU/t37xTv01P9HDaSjEXs7Ec24HIGhJf9KSA1e+F87/V0rxNp3wCoHeC79jpAMqRdvFmpvQs8R/yHi/8WbWyoZ4mRSaVPtbLOvODmzUM+5nfaHFKZ3rf3pTbZUPkZB/5H8pdtJ9nkjpzm8Bna66s8NM/WDSPQDELTCzREm2rxq/GcozTVMu6HHLgXRgesl5d3wSzUrAbctPj449TuYpN4/OpoQl8fADfJTTK+iRA/khuZPWNpxeQiDkDupGKceo+qe5bG9yDfmazM5BTQF5Qjj1rfRWLSFYcmjfYG+867uzNgieHqCJva9kyRbomfJphTRRhShb4TFOel3YqVbTEoYhcJ1GPK1VYylM/WF/gD/20+j1PuYtd9tYk3IsdNSvtcV3aFM5OE/ADEIbNKAvVcSecH9hO/T1WcNNSsbf/0d55aehF1MknCz0e1CuqU0cjV+48ipYbTsEOTiwy6f6nZq2d5UgH8NzzhiQnEZLZoty4vVJLpsKER89CZhKrjM82cnW1vT5IwFSwKKy4IOlSD7anw989g==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(7416014)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nuWsQgBL7nDzx+3o/cHH+8qwy8swdmtzUnHWmAI4yId/CynoJNwc0P3dz92f0jzc+1yprnbj5/xU5vQunVwpwzQcMFuEcMCe1JmO+hKvLAJFoQ8ToxtWFi9FIJftFDKcWENICfNrLPVvviLKuTd3hAadyA9efZGz/v8P0TfT5pM6v6u0NlcPVDksDARzEJfDfgY9XX70kxUlNgCZ8x0PAC3HLaUIyAAm8UEPwSXP2DB9LIJwdyMLFCzN/f3tZmlJm7kotor2ifP4FqnuAe+d29U2p/yC43pL7txL6dVSPkpGQIdSrxKW9eTywntG7hfmZ1/PVlijENAJASp9qH0xoQsnNBHTc5tzq79WCI8W5u/CHUkLW7JwzIUVjTN1+zb9cXpk7iLXyApYNdN4Pn0RYJx9txUXfbcGkpMpcd8lTvdgpulEL8Va4j8/SLSPQ+ls
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:37:25.7032
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0efafed9-338e-4b7e-e194-08df54a1e764
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9723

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

