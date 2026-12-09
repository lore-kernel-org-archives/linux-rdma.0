Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829820;
	b=MSUMhWsjk22N7hnjNlWTg4E5qbPbo6+WUEvMKDp+QYD6KIjSM52haz6RkO/5KTODXtZH
	 nI/eTFRQGFA+sVE4lQnfk9HIF/49tmHfI8ZmAU4gnEuSsAclrtE29jPEWTqqzg2mwITL9
	 Vy4AgTTX6apSET1oPoskfKVZ/49gScYxOQ4eg31X5hEfVGtpbCr7WJ1I08Crvf9ZvrBlt
	 JOzU8vPsg1WouLaEqecdQBktZ1kaXHRrFXgy3gHGluVzAB9rE06rabiEKHj7jrWKx1E3E
	 KntVCUEByUCLzcrB5pJ+qgZgaLxUOUvYv12SBfof05TWsUf75L514glAZuha3NY0KYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829820;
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
	bh=WlkX9spJ1PpMkJj8hDouvqDUakSSzp92xwprcOIKBkI=;
	b=Hzv49FCxk+fV3ptFH1wE5CeNmKd51gtvym35LKQutkrLbpIU3s2oeaU0p14CCXxDhvbJ
	 u9Ye3BDrUQday3wAmW5Tt4MKZYsZgBbKD8XbqGLvgqIAgsjzPMBRD8ZxaVZ92Ths9kzcs
	 B67IehPL0FkjvWKtEy+t4i/LoC+apisUkNoB0L3sFEabTL8DCISNe7YgNeyzLi+fE/AMP
	 AM96Nw2WCAVRY7mHh+B1P2gVolxiUIb7lVML5C5ZVd6nLUYEjItIYjvB9segulwiPlmjS
	 Ioxa5dvSpsLzgOB0/Ou7ceut6np6lAb4j3kTBtCgrw9p6JUrH1p5D0q6OwPZUGBC5DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M9guV0mL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.49
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011049.outbound.protection.outlook.com [52.101.57.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB3C606A31D;
	Wed,  9 Dec 2026 15:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=M9guV0mL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aDL/mcZsmtDl78KlKSSfai41Fw2bjFf9opccgMvptXcs7Sy5jHTGyg/jXMNJzGuBOAna13nWLLsCJMt7b/jGtXhnH2XjLmCNZ16IbiIrTE70+VmZzodchiKNVfrYclPU7hNvdM2YLHmKXTakxtwi3Zpux89a2tQyAC0f/7a0vamvXJfb3mkRgi6jWjQZA+28v1tSVUNc1bjnnHEEevKZrJ8MU/dVcYeyQNxhauFZwN2++tGEaVhMMyYU0rhMEanvuDzU0kjLh9Kcgc2Oh7oiTTS1E9pOV1zIi0AgxnMenrKCHm0fA+Svnuftu6VxcvSH2LfT5jQCIHYgoXisTm9m0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WlkX9spJ1PpMkJj8hDouvqDUakSSzp92xwprcOIKBkI=;
 b=Zsi6/sEbQivLhvbYCb3jM/Y8qrys0WmSyFoS7bZCfjcWt8BnBfMjs/aTJNycmrfs2WuMEV/IfcyF33RopymUp+lL00urF91WXTBwdVPeZmZPwrg3oCoQyiEnym5QlBXzXoyzZOitVJFonwrhqgpr+K641NqSdWVETKWYZH7vQDKruaXfKaNxlmbgW57afK6AYgDztlsUvhH416AtRIoE6OipfyuiKwZOlpBQeGZXpQUjjzqYvhlwW0DY2JwNNEWOQxv76qZhsSgd3eFWcr8+QqIa79Y7ayrdRSWJImuA6ow4G4ce3jqkYnXmF918v3rFJpXdZe+ppx3+RKCd7REuGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WlkX9spJ1PpMkJj8hDouvqDUakSSzp92xwprcOIKBkI=;
 b=M9guV0mLPuaxWoadZVA9OwVSJN1pryzoZkXc4Gk+YDO+3zUHyRdojRm+gKL5GIArNZK1lV4LALqNXj6x8LHShY2j0i27a1xq6xxsE8+l5x34qz7PWfhd7rSlfYY9zhAceuGUWbgtb5dFXu8zVPH9ldicSEwqgQR7UxQJU0WHIWq65Rf9SQeiHdJwuQ8Y7K4pvLdb3AsoaTd41SRRrbeAoImqsItV85pKqB1og9c7Kj5uFJjVRBZ3vkjkihbE1+lTjBP4RFyqPrmLymIhIcd7LrSAW5L1WZv/Lm7oZxIIz2P5X43dxOcvz9FcEGAvAa3fZoMrqbFp575MpyrAICXYdg==
Received: from BN9PR03CA0780.namprd03.prod.outlook.com (2603:10b6:408:13a::35)
 by SA1PR12MB9004.namprd12.prod.outlook.com (2603:10b6:806:388::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:23:11 +0000
Received: from LV8PEPF00000066.namprd03.prod.outlook.com
 (2603:10b6:408:13a:cafe::2e) by BN9PR03CA0780.outlook.office365.com
 (2603:10b6:408:13a::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:23:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 LV8PEPF00000066.mail.protection.outlook.com (10.167.248.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:23:11 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 07:22:46 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:22:45 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 07:22:37 -0800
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
Subject: [PATCH net-next V6 4/7] net/mlx5e: psp: Decapsulate RX PSP packets in HW
Date: Wed, 9 Dec 2026 17:21:53 +0200
Message-ID: <20261209152156.2122708-5-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000066:EE_|SA1PR12MB9004:EE_
X-MS-Office365-Filtering-Correlation-Id: 29e48632-390b-4b0f-1b7e-08df56085604
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|7416014|1800799024|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261102124527099003|261028144727099003|261021123027099003|261021135927099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	mLpotVkd89GspsnCMKReHN0IRWUPBrhYYwLx98opWjrY3nRUszyVdSnBAi5Ur6kdjcGL+aiZ/08fAUW7L7Iqz2Pq+nabxMl5kWrnsR1yOPTN8MOmBI3T6v0/14wcZbMlx2Rlwpq+Ul2qlOiwGbRdRNffKSD3P3eUylAwelboX9FZ//bu9vFS5bdf6Vr/WiDrQhieE+YTF/giJ7cb2+m1aGDUUahmUtJD6EenPquYxeMLATyUijgzAVOfhgKz+NxB6INeDkGUF1goEDd5o3sVFeTRpWbXFd8fxiEudGycZ4JU8uDDgPrsOfztuA/tHN/WeWsdp9e5jVRl6Aw6SYj62sdOPWxYlHFBJBaJxTXETo4a0zA1Q5XIMEl5bK8ElEHVswMAmeLuMsKrzXEphthfWjCCcxpWqR5UprGegpTw5Wch++mdyP84t8C/lwL+wffyKAtq0xZB3msf7D/WeqIc6vihjonBB0v3GpB+joDaAZXRyJy0ARqb2joFUUx7ah/1lqHzophJNX3jW+U00FXKjlLAfnKHblJOWcmY72Wbioef6yoirb3LLAarGPA7aWhdEOFy1qSjzU4wTJNcuQOioNGQCDrt035RiieOXbluSss13/AVbWIW9bUhPUdoocEIlvhrl90SPLfWxjfw7ZII1vySa794CFkqBbdvm5y43TL5FQHJ9Ubch0FJdi/cR/IoCwYcBuISJ6iTqwFUIPxgqA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(7416014)(1800799024)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102124527099003)(261028144727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nAZ8xWoQcF9ALC1dLKshwWSETQw8Y+Ac5uaqtnf1YmfdmbM5vBnBJs3mRTETsRip3x8gU+0hOUBuk3gB/TFzAVDQsZp6wJ6Kg85k4U++2UEDBA8EE91HaYYcEcd8viafP/F3I0mMPNI/yRqGCFrMggAsJ4p+F84MOstE4sTFLzOt/ydmCE049fXersgQ+rJw0HtUjztca2rcrPQ551Pt93Ybtm5f3AIEpuk0SBTyRgdwGd+15kFxKuIeoBL3PN1lIhsGfPdERuq1K6z3bTYXjdq3/xDynXC17amJTCzJe2TkiPy8btCNnaT/DUZhOuP0cZADv05//VD+rUUxBNr45CFxitWmE1eJFiBJejgHEpB89vyMZOFKsSzdnxt00k9beOcyqXoaaC0XXVjiDILjj/w6YpZ8iQ4qLTvt7GRb3+/7+usC1XG01kyHiEHzJomR
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:23:11.0787
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 29e48632-390b-4b0f-1b7e-08df56085604
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000066.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9004

From: Cosmin Ratiu <cratiu@nvidia.com>

Ingress PSP packets are decrypted by HW but not decapsulated.
The driver handles decapsulation before handing them to the stack.
This prevents HW-GRO from working, as its state machine works with
plain TCP packets.

Make PSP decapsulate ingress packets in HW by adding a decap steering
table between the PSP check and rx tables, containing:
- one rule per supported PSP version, for PSP headers without
  extensions (hdr_ext_len == 1), which:
  - removes UDP+PSP headers and PSP trailer
    - recomputes IP payload length
    - reparses packet headers
  - sets the PSP decap marker and the PSP version in the flow_tag
  - forwards to the rx table
- one rule per supported PSP version, for PSP headers with extensions
  (e.g. the virtualization cookie), which:
  - sets the PSP marker in the flow_tag
  - forwards to the rx table
- default drop rule for unsupported PSP versions (per PSP spec).

The rx table remains the last PSP table: it sends non-decapsulated PSP
traffic to UDP TIRs, while decapsulated traffic re-enters the TTC.

The UDP+PSP headers are therefore removed when they don't carry any
extra information for SW (unlike PSP extension headers). Additionally,
the HW decap action removes a fixed size PSP header, so it can't handle
PSP header extensions.
The flow_tag protocol marker differentiates PSP from decapsulated PSP.
Non-decapsulated packets don't benefit from HW-GRO.

Without FW support for PSP decap, the decap table isn't created and
all PSP packets take the non-decapsulated (SW) path, as before.

Since decapsulated PSP packets could now be merged by legacy HW LRO,
which is oblivious to PSP, add mutual exclusion between it and PSP (when
HW decap is supported) to prevent merging of PSP packets across
associations or with cleartext ones.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/en/fs.h   |   1 +
 .../mellanox/mlx5/core/en_accel/psp.c         | 307 +++++++++++++++++-
 .../mellanox/mlx5/core/en_accel/psp.h         |  11 +
 .../net/ethernet/mellanox/mlx5/core/en_main.c |   5 +
 4 files changed, 312 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h b/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
index aa370227b7bc..a3acd1b75c7b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/fs.h
@@ -98,6 +98,7 @@ enum {
 #if defined(CONFIG_MLX5_EN_PSP)
 	MLX5E_ACCEL_FS_PSP_FT_LEVEL = MLX5E_INNER_TTC_FT_LEVEL + 1,
 	MLX5E_ACCEL_FS_PSP_ERR_FT_LEVEL,
+	MLX5E_ACCEL_FS_PSP_DECAP_FT_LEVEL,
 	MLX5E_ACCEL_FS_PSP_RX_FT_LEVEL,
 #endif
 };
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
index 0999755b3d92..eddcc85ecd81 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
@@ -23,6 +23,13 @@ enum accel_psp_syndrome {
 	PSP_BAD_TRAILER,
 };
 
+static const u8 psp_supported_versions[] = {
+	PSP_VERSION_HDR0_AES_GCM_128,
+	PSP_VERSION_HDR0_AES_GCM_256,
+};
+
+#define MLX5E_PSP_NUM_SUPPORTED_VERSIONS ARRAY_SIZE(psp_supported_versions)
+
 struct mlx5e_psp_tx_table {
 	struct mlx5_flow_namespace *ns;
 	struct mlx5_flow_table *ft;
@@ -46,6 +53,15 @@ struct mlx5e_psp_rx_decrypt_table {
 	struct mlx5_flow_handle *rule;
 };
 
+struct mlx5e_psp_rx_decap_table {
+	struct mlx5_flow_table *ft;
+	struct mlx5_flow_group *drop_group;
+	struct mlx5_pkt_reformat *reformat;
+	struct mlx5_flow_handle *rule[MLX5E_PSP_NUM_SUPPORTED_VERSIONS];
+	struct mlx5_flow_handle *ext_rule[MLX5E_PSP_NUM_SUPPORTED_VERSIONS];
+	struct mlx5_flow_handle *unsupported_rule;
+};
+
 struct mlx5e_psp_rx_table {
 	struct mlx5_flow_table *ft;
 	struct mlx5_flow_group *miss_group;
@@ -65,8 +81,10 @@ struct mlx5e_psp_fs {
 	struct mlx5_fc *rx_err_counter;
 	struct mlx5_fc *rx_bad_counter;
 
+	struct mlx5_modify_hdr *decrypt_modify_hdr;
 	struct mlx5e_psp_rx_decrypt_table decrypt[ACCEL_FS_PSP_NUM_TYPES];
 	struct mlx5e_psp_rx_check_table check;
+	struct mlx5e_psp_rx_decap_table decap;
 	struct mlx5e_psp_rx_table rx;
 };
 
@@ -111,6 +129,15 @@ static void accel_psp_fs_del_flow_rule(struct mlx5_flow_handle **rule)
 	}
 }
 
+static void accel_psp_fs_dealloc_modify_hdr(struct mlx5_core_dev *dev,
+					    struct mlx5_modify_hdr **modhdr)
+{
+	if (*modhdr) {
+		mlx5_modify_header_dealloc(dev, *modhdr);
+		*modhdr = NULL;
+	}
+}
+
 static int accel_psp_fs_create_miss_group(struct mlx5_flow_table *ft,
 					  struct mlx5_flow_group **group)
 {
@@ -345,10 +372,9 @@ int accel_psp_fs_rx_check_ft_create(struct mlx5e_psp_fs *fs,
 	}
 
 	accel_psp_setup_syndrome_match(spec, PSP_OK);
-	/* create fte */
 	flow_act.action = MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
 	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
-	dest.ft = fs->rx.ft;
+	dest.ft = fs->decap.ft ?: fs->rx.ft;
 	fte = mlx5_add_flow_rules(check->ft, spec, &flow_act, &dest, 1);
 	if (IS_ERR(fte)) {
 		err = PTR_ERR(fte);
@@ -403,6 +429,185 @@ int accel_psp_fs_rx_check_ft_create(struct mlx5e_psp_fs *fs,
 	return err;
 }
 
+static
+void accel_psp_fs_rx_decap_ft_destroy(struct mlx5e_psp_fs *fs,
+				      struct mlx5e_psp_rx_decap_table *decap)
+{
+	int i;
+
+	accel_psp_fs_del_flow_rule(&decap->unsupported_rule);
+	for (i = 0; i < MLX5E_PSP_NUM_SUPPORTED_VERSIONS; i++) {
+		accel_psp_fs_del_flow_rule(&decap->ext_rule[i]);
+		accel_psp_fs_del_flow_rule(&decap->rule[i]);
+	}
+	if (decap->reformat) {
+		mlx5_packet_reformat_dealloc(fs->mdev, decap->reformat);
+		decap->reformat = NULL;
+	}
+	accel_psp_fs_destroy_flow_group(&decap->drop_group);
+	accel_psp_fs_destroy_ft(&decap->ft);
+}
+
+/* Match a PSP version and, with @no_ext, a PSP header without extensions. */
+static void setup_fte_psp_version(struct mlx5_flow_spec *spec, u8 version,
+				  bool no_ext)
+{
+	void *misc_c, *misc_v;
+
+	memset(spec, 0, sizeof(*spec));
+	spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_6;
+	misc_c = MLX5_ADDR_OF(fte_match_param, spec->match_criteria,
+			      misc_parameters_6);
+	misc_v = MLX5_ADDR_OF(fte_match_param, spec->match_value,
+			      misc_parameters_6);
+	MLX5_SET_TO_ONES(fte_match_set_misc6, misc_c, psp_version);
+	MLX5_SET(fte_match_set_misc6, misc_v, psp_version, version);
+	if (no_ext) {
+		MLX5_SET_TO_ONES(fte_match_set_misc6, misc_c, psp_hdr_ext_len);
+		MLX5_SET(fte_match_set_misc6, misc_v, psp_hdr_ext_len,
+			 PSP_HDRLEN_NOOPT);
+	}
+}
+
+/* Decapsulated packets continue to the rx table.
+ * Packets with PSP header extensions are not decapsulated.
+ * Unsupported PSP versions are dropped, per the PSP spec.
+ */
+static
+int accel_psp_fs_rx_decap_ft_create(struct mlx5e_psp_fs *fs,
+				    struct mlx5e_psp_rx_decap_table *decap)
+{
+	struct mlx5_pkt_reformat_params reformat_params = {};
+	struct mlx5_flow_table_attr ft_attr = {};
+	struct mlx5_flow_destination dest = {};
+	struct mlx5_core_dev *mdev = fs->mdev;
+	struct mlx5_pkt_reformat *reformat;
+	struct mlx5_flow_handle *rule;
+	struct mlx5_flow_spec *spec;
+	int i, err = 0;
+
+	spec = kvzalloc_obj(*spec);
+	if (!spec)
+		return -ENOMEM;
+
+	/* Create FT with two groups (decap, no decap), each with one rule per
+	 * version, plus the drop rule. Autogroup sizes groups as
+	 * entries / (max_num_groups + 1), hence 3 * versions.
+	 */
+	ft_attr.max_fte = 1 + 3 * MLX5E_PSP_NUM_SUPPORTED_VERSIONS;
+	ft_attr.level = MLX5E_ACCEL_FS_PSP_DECAP_FT_LEVEL;
+	ft_attr.prio = MLX5E_NIC_PRIO;
+	ft_attr.flags = MLX5_FLOW_TABLE_TUNNEL_EN_REFORMAT;
+	ft_attr.autogroup.num_reserved_entries = 1;
+	ft_attr.autogroup.max_num_groups = 2;
+	err = accel_psp_fs_create_ft(fs, &ft_attr, &decap->ft);
+	if (err) {
+		mlx5_core_err(mdev, "fail to create psp decap rx ft err=%d\n",
+			      err);
+		goto out_spec;
+	}
+
+	/* Create drop group */
+	err = accel_psp_fs_create_miss_group(decap->ft, &decap->drop_group);
+	if (err) {
+		mlx5_core_err(mdev,
+			      "fail to create psp decap rx drop_group err=%d\n",
+			      err);
+		goto out_err;
+	}
+
+	/* Add default drop rule */
+	err = accel_psp_add_drop_rule(decap->ft, NULL, fs->rx_bad_counter,
+				      &decap->unsupported_rule);
+	if (err) {
+		mlx5_core_err(mdev,
+			      "fail to create psp decap unsupported versions drop rule err=%d\n",
+			      err);
+		goto out_err;
+	}
+
+	/* pkt_reformat: decap PSP transport */
+	reformat_params.type = MLX5_REFORMAT_TYPE_REMOVE_PSP_TRANSPORT;
+	reformat = mlx5_packet_reformat_alloc(mdev, &reformat_params,
+					      MLX5_FLOW_NAMESPACE_KERNEL);
+	if (IS_ERR(reformat)) {
+		err = PTR_ERR(reformat);
+		mlx5_core_err(mdev,
+			      "fail to alloc psp decap reformat err=%d\n",
+			      err);
+		goto out_err;
+	}
+	decap->reformat = reformat;
+
+	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
+	dest.ft = fs->rx.ft;
+
+	for (i = 0; i < MLX5E_PSP_NUM_SUPPORTED_VERSIONS; i++) {
+		u8 version = psp_supported_versions[i];
+		struct mlx5_flow_act flow_act = {};
+
+		/* match(version, no ext) => decap, fwd to the rx table */
+		setup_fte_psp_version(spec, version, true);
+
+		/* Set the PSP decap marker and version in the flow tag. */
+		spec->flow_context.flags = FLOW_CONTEXT_HAS_TAG;
+		spec->flow_context.flow_tag =
+			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
+				   MLX5E_ACCEL_FLOW_TAG_PROTO_PSP_DECAP) |
+			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PSP_VER_MASK, version);
+
+		flow_act.action = MLX5_FLOW_CONTEXT_ACTION_PACKET_REFORMAT |
+				  MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
+		flow_act.pkt_reformat = reformat;
+
+		rule = mlx5_add_flow_rules(decap->ft, spec, &flow_act, &dest,
+					   1);
+		if (IS_ERR(rule)) {
+			err = PTR_ERR(rule);
+			mlx5_core_err(mdev,
+				      "fail to create psp decap rule err=%d\n",
+				      err);
+			goto out_err;
+		}
+		decap->rule[i] = rule;
+	}
+
+	/* Added after the decap rules, which thus take precedence. */
+	for (i = 0; i < MLX5E_PSP_NUM_SUPPORTED_VERSIONS; i++) {
+		u8 version = psp_supported_versions[i];
+		struct mlx5_flow_act flow_act = {};
+
+		/* match(version) => fwd to the rx table without decap */
+		setup_fte_psp_version(spec, version, false);
+
+		/* Set the PSP marker in the flow tag. */
+		spec->flow_context.flags = FLOW_CONTEXT_HAS_TAG;
+		spec->flow_context.flow_tag =
+			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
+				   MLX5E_ACCEL_FLOW_TAG_PROTO_PSP);
+
+		flow_act.action = MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
+
+		rule = mlx5_add_flow_rules(decap->ft, spec, &flow_act, &dest,
+					   1);
+		if (IS_ERR(rule)) {
+			err = PTR_ERR(rule);
+			mlx5_core_err(mdev,
+				      "fail to create psp no decap rule err=%d\n",
+				      err);
+			goto out_err;
+		}
+		decap->ext_rule[i] = rule;
+	}
+	goto out_spec;
+
+out_err:
+	accel_psp_fs_rx_decap_ft_destroy(fs, decap);
+out_spec:
+	kvfree(spec);
+	return err;
+}
+
 static void
 accel_psp_fs_rx_decrypt_ft_destroy(struct mlx5e_psp_fs *fs,
 				   struct mlx5e_psp_rx_decrypt_table *decrypt)
@@ -474,18 +679,24 @@ accel_psp_fs_rx_decrypt_ft_create(struct mlx5e_psp_fs *fs,
 	}
 	decrypt->miss_rule = rule;
 
-	/* Add PSP RX decrypt rule */
+	/* Add PSP RX decrypt rule: decrypt and continue to the check table.
+	 * With HW decap, also copy the SPI into REG_B (cqe.ft_metadata) while
+	 * the PSP header is still present. Without it, set the PSP marker.
+	 */
 	setup_fte_udp_psp(spec, PSP_DEFAULT_UDP_PORT);
 
-	/* Set PSP marker via flow_tag */
-	spec->flow_context.flags = FLOW_CONTEXT_HAS_TAG;
-	spec->flow_context.flow_tag =
-		FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
-			   MLX5E_ACCEL_FLOW_TAG_PROTO_PSP);
-
 	flow_act.crypto.type = MLX5_FLOW_CONTEXT_ENCRYPT_DECRYPT_TYPE_PSP;
-	flow_act.action = MLX5_FLOW_CONTEXT_ACTION_FWD_DEST |
-			  MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT;
+	flow_act.action = MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT |
+			  MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
+	if (fs->decrypt_modify_hdr) {
+		flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_MOD_HDR;
+		flow_act.modify_hdr = fs->decrypt_modify_hdr;
+	} else {
+		spec->flow_context.flags = FLOW_CONTEXT_HAS_TAG;
+		spec->flow_context.flow_tag =
+			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
+				   MLX5E_ACCEL_FLOW_TAG_PROTO_PSP);
+	}
 	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
 	dest.ft = fs->check.ft;
 	rule = mlx5_add_flow_rules(decrypt->ft, spec, &flow_act, &dest, 1);
@@ -506,6 +717,35 @@ accel_psp_fs_rx_decrypt_ft_create(struct mlx5e_psp_fs *fs,
 	return err;
 }
 
+/* Copies the PSP SPI into REG_B, which ends up in cqe.ft_metadata. */
+static int accel_psp_fs_rx_spi_modify_hdr_alloc(struct mlx5e_psp_fs *fs)
+{
+	u32 action[MLX5_UN_SZ_DW(set_add_copy_action_in_auto)] = {};
+	struct mlx5_core_dev *mdev = fs->mdev;
+	struct mlx5_modify_hdr *modhdr;
+
+	MLX5_SET(copy_action_in, action, action_type, MLX5_ACTION_TYPE_COPY);
+	MLX5_SET(copy_action_in, action, src_field,
+		 MLX5_ACTION_IN_FIELD_PSP_HEADER_1);
+	MLX5_SET(copy_action_in, action, src_offset, 0);
+	MLX5_SET(copy_action_in, action, length, 0);  /* 0 = 32 bits */
+	MLX5_SET(copy_action_in, action, dst_field,
+		 MLX5_ACTION_IN_FIELD_METADATA_REG_B);
+	MLX5_SET(copy_action_in, action, dst_offset, 0);
+
+	modhdr = mlx5_modify_header_alloc(mdev, MLX5_FLOW_NAMESPACE_KERNEL,
+					  1, action);
+	if (IS_ERR(modhdr)) {
+		mlx5_core_err(mdev,
+			      "fail to alloc psp SPI copy modify_header err=%ld\n",
+			      PTR_ERR(modhdr));
+		return PTR_ERR(modhdr);
+	}
+	fs->decrypt_modify_hdr = modhdr;
+
+	return 0;
+}
+
 static void accel_psp_fs_rx_destroy(struct mlx5e_psp_fs *fs)
 {
 	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(fs->fs, false);
@@ -517,7 +757,9 @@ static void accel_psp_fs_rx_destroy(struct mlx5e_psp_fs *fs)
 		mlx5_ttc_fwd_default_dest(ttc, fs_psp2tt(i));
 		accel_psp_fs_rx_decrypt_ft_destroy(fs, &fs->decrypt[i]);
 	}
+	accel_psp_fs_dealloc_modify_hdr(fs->mdev, &fs->decrypt_modify_hdr);
 	accel_psp_fs_rx_check_ft_destroy(&fs->check);
+	accel_psp_fs_rx_decap_ft_destroy(fs, &fs->decap);
 	accel_psp_fs_rx_ft_destroy(&fs->rx);
 	if (tc_blocked)
 		mlx5e_accel_unblock_tc_offload(fs->mdev);
@@ -527,6 +769,7 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
 				  struct netlink_ext_ack *extack)
 {
 	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(fs->fs, false);
+	bool decap = mlx5e_psp_rx_decap_supported(fs->mdev);
 	int i, err;
 
 	err = mlx5e_accel_block_tc_offload(fs->mdev);
@@ -541,11 +784,30 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
 		goto err_unblock_tc;
 	}
 
+	/* Without HW decap, all PSP packets are decapsulated in SW. */
+	if (decap) {
+		err = accel_psp_fs_rx_decap_ft_create(fs, &fs->decap);
+		if (err) {
+			NL_SET_ERR_MSG(extack,
+				       "Failed creating RX decap steering table");
+			goto err_ft;
+		}
+	}
+
 	err = accel_psp_fs_rx_check_ft_create(fs, &fs->check);
 	if (err) {
 		NL_SET_ERR_MSG(extack,
 			       "Failed creating RX check steering table");
-		goto err_ft;
+		goto err_decap_ft;
+	}
+
+	if (decap) {
+		err = accel_psp_fs_rx_spi_modify_hdr_alloc(fs);
+		if (err) {
+			NL_SET_ERR_MSG(extack,
+				       "Failed allocating RX SPI copy action");
+			goto err_check_ft;
+		}
 	}
 
 	for (i = 0; i < ACCEL_FS_PSP_NUM_TYPES; i++) {
@@ -572,7 +834,11 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
 		mlx5_ttc_fwd_default_dest(ttc, fs_psp2tt(i));
 		accel_psp_fs_rx_decrypt_ft_destroy(fs, &fs->decrypt[i]);
 	}
+	accel_psp_fs_dealloc_modify_hdr(fs->mdev, &fs->decrypt_modify_hdr);
+err_check_ft:
 	accel_psp_fs_rx_check_ft_destroy(&fs->check);
+err_decap_ft:
+	accel_psp_fs_rx_decap_ft_destroy(fs, &fs->decap);
 err_ft:
 	accel_psp_fs_rx_ft_destroy(&fs->rx);
 err_unblock_tc:
@@ -632,6 +898,14 @@ static int accel_psp_fs_rx_init(struct mlx5e_psp_fs *fs)
 	return err;
 }
 
+/* True while PSP RX steering decapsulates PSP packets in HW.
+ * Called under the netdev instance lock.
+ */
+bool mlx5e_psp_rx_decap_is_active(struct mlx5e_priv *priv)
+{
+	return priv->psp && priv->psp->fs->decap.ft;
+}
+
 void mlx5_accel_psp_fs_cleanup_rx_tables(struct mlx5e_priv *priv)
 {
 	if (!priv->psp)
@@ -833,6 +1107,15 @@ static int accel_psp_fs_create(struct mlx5e_priv *priv,
 {
 	int err;
 
+	/* HW LRO isn't aware of PSP and can merge HW decapsulated packets
+	 * across different assocs. Don't allow PSP + HW LRO in that case.
+	 */
+	if (mlx5e_psp_rx_decap_supported(priv->mdev) &&
+	    (priv->netdev->features & NETIF_F_LRO)) {
+		NL_SET_ERR_MSG(extack, "PSP is incompatible with LRO");
+		return -EBUSY;
+	}
+
 	err = accel_psp_fs_rx_create(priv->psp->fs, extack);
 	if (err)
 		return err;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.h
index 3f441e7dd55a..1392af400b16 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.h
@@ -43,6 +43,12 @@ static inline bool mlx5_is_psp_device(struct mlx5_core_dev *mdev)
 	return true;
 }
 
+static inline bool mlx5e_psp_rx_decap_supported(struct mlx5_core_dev *mdev)
+{
+	return MLX5_CAP_FLOWTABLE_NIC_RX(mdev, reformat_del_psp_transport);
+}
+
+bool mlx5e_psp_rx_decap_is_active(struct mlx5e_priv *priv);
 void mlx5_accel_psp_fs_cleanup_rx_tables(struct mlx5e_priv *priv);
 void mlx5_accel_psp_fs_cleanup_tx_tables(struct mlx5e_priv *priv);
 int mlx5e_psp_register(struct mlx5e_priv *priv);
@@ -50,6 +56,11 @@ void mlx5e_psp_unregister(struct mlx5e_priv *priv);
 int mlx5e_psp_init(struct mlx5e_priv *priv);
 void mlx5e_psp_cleanup(struct mlx5e_priv *priv);
 #else
+static inline bool mlx5e_psp_rx_decap_is_active(struct mlx5e_priv *priv)
+{
+	return false;
+}
+
 static inline void mlx5_accel_psp_fs_cleanup_rx_tables(struct mlx5e_priv *priv) { }
 static inline void mlx5_accel_psp_fs_cleanup_tx_tables(struct mlx5e_priv *priv) { }
 static inline bool mlx5_is_psp_device(struct mlx5_core_dev *mdev)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 8be881065959..ac3c402d6412 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -4718,6 +4718,11 @@ static netdev_features_t mlx5e_fix_features(struct net_device *netdev,
 		}
 	}
 
+	if (mlx5e_psp_rx_decap_is_active(priv) && (features & NETIF_F_LRO)) {
+		netdev_warn(netdev, "LRO is incompatible with PSP\n");
+		features &= ~NETIF_F_LRO;
+	}
+
 	if (MLX5E_GET_PFLAG(params, MLX5E_PFLAG_RX_CQE_COMPRESS)) {
 		features &= ~NETIF_F_RXHASH;
 		if (netdev->features & NETIF_F_RXHASH)
-- 
2.44.0

