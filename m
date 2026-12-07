Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675870;
	b=hnAmbSYmlnYurYG6/2/6S86l0ETGNGgJQdXctH1IVv3C3YZbzQfxxjee+kz3Z20w9FXM
	 vsV2PXjBQcyN8ad0F16T17DJIOFeJUl5u3NmtVVGzmtbVqU31esY2ZyCBCnKOBESZ0vt5
	 o3hUX7rbrlCm0Y5J815UY45m6RzEgImOVWzBQ2ypj05/PEiDgIexY/vd7FWj2ocdW1DMT
	 yzorUQerZsEwreP2e7bLrQlAyRHDaxe1Y9Pio1R6aJEHq7TFOJPRxdhzDY8JfBAtp21Ta
	 KWKDAC+rqhuGZANNJq7IeP3qlm/e0C/jzo+JRoAMz+/DX5Gnm36YA1EzRM7B8h74p9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675870;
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
	bh=nnlLfJljw1wsAwAY4scty+nlQcIugCrsricK9/9hLD4=;
	b=NXsRZyl7Ed+7j/UcSQy7iE2EuE3k1Nfahx+Yym69cwEOZdf7v3/PrWb6FhSfp7iLTR+B
	 px6y4CuISUH+N3xtXd7ayRoOHsL5SN09Cht8JL4QVq3A7yiwWH7iCBjQejog8cWiqWMJ1
	 kvEbcVAQ03CjQ4e8w+924/bCvHzMqqptt8QE16cMMP4qmOrFS2A2xvOraD/FoFgUq7w8m
	 HPd8Fe4vRJlGt4gTTZKjXPi9Lkd9ksnu/RxbSzK2FhvP9paYAuz9Mv/iRvB5wdlX6FJmD
	 FNQvZJu1xEUns8X0YnlXzIi5I8w89DH9TeBPcDYWyLzAyRyvQsB3Df/0ofZGupvhatw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qe3xJmhK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.15
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010015.outbound.protection.outlook.com [52.101.61.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D82606A330;
	Mon,  7 Dec 2026 20:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D82606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qe3xJmhK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JSZ35A1suVaBZVAILDw6HpfqC7byV3QAp4h4T+DWt7j2d3kp9fMCkm+dA98S5wTVariODjZ8mLuapEGZOPIRzS8QmizkXii2tuRQ28DUjbR2TbjwssUKVv2+1LXqThbbehA/tZg9nM2R6wdi9Fx0q1ENjDio8ukF6bmxyjSbfhSgTuTb+eJuc2mjQzhSKJHQdIaVLCqrtkjFTO9hiMMlldsST/10eOg98g7/1GjwWKADDBEopCzlRqVdwqI/+DrWl+uqgBi+NXVUGmj82+xxeZZmvfLxi1y0c3/k6a0q/MqkdJV16BaqOLFjDNvwxEO9ZiWnRVE7f47ZXU3oP95JyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nnlLfJljw1wsAwAY4scty+nlQcIugCrsricK9/9hLD4=;
 b=V7LWMAOplnSMaiFepvPDf1sPftJaLKtFzU2PYnSuJaFVY9y5+Ehh05yI081XqJH9ZN6U4jTTMDbePBDaS2F/lQRA63f1FeuoeAQm+ZEcFjjOfoa2toJy0srFeBSao6+WQsRuJx1TgZgreLOlVTOB23DepkmJ8COqUUSuYMkoW3c/G4AG6CTiDyyA2QFUffYSyN6FATO/vtFQ+OOswfB9O9agLa+44gZsMPijZF5InBKenhkq7llQ4hs7QOyVnEUvwk1QWqvFqj2Sw2zDonPkoL4aJsL5qFO8xeUNWaulZOHokhM24cEk4wzb3pAch+AZ1ddb8WbijSJSSp2aqgCIzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nnlLfJljw1wsAwAY4scty+nlQcIugCrsricK9/9hLD4=;
 b=qe3xJmhK60LIPRBLLCrnozVWOlub/sjIQea7XpQC9ELNgfUQzJZrFDEZcGcuw0SNT8zx3jc90/91TLU3M8jFAbwLPyD1ekm9QCIv/Y8Oum8l/TQvY9jx/LBB9dlowJN2uFpEGJU15x+Lz0d2hMkNYThRt+H22uyPteZMeo1KoSKTsb2ThOOg0aStHLOtkspMmx8DtbpDG5NGYwt+B592jMY2EvNAXZwWRQ8aT8yCZL1RsF40ZVrCPAe3opJ3APSo/Jd3rnxejhf6PAT19MeV2VrL4DXOPutqVYWfgqALvFK7RM6Kv+0xZvvQzzslhyux9xZOKGJtYuk5QKJaCSqxGw==
Received: from CH5P221CA0022.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::23)
 by CY8PR12MB7196.namprd12.prod.outlook.com (2603:10b6:930:58::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:37:36 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::9d) by CH5P221CA0022.outlook.office365.com
 (2603:10b6:610:1f2::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 20:37:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:37:36 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:37:15 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 12:37:15 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:37:08 -0800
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
Subject: [PATCH net-next V5 4/7] net/mlx5e: psp: Decapsulate RX PSP packets in HW
Date: Mon, 7 Dec 2026 22:36:11 +0200
Message-ID: <20261207203614.1309090-5-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|CY8PR12MB7196:EE_
X-MS-Office365-Filtering-Correlation-Id: 819cdc6b-c9bc-4f07-a23a-08df54a1edb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|22082099003|18002099003|56012099006|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261102123227099003|261102124527099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	+rE7vu+1ZOQxZqUGLKMjubksiMsczNEwl/tGSuPW8PhtOCAI+xW6xSkBNyrCgR9qPaO+YZ2QQYydF4yO898VxWV2NmQZEaVR1WBk1pu5pGZyoLRe+hwiWaMGXQDTZwl+hO7MnKpBH+/Fc5VdozW7ZZOgigLtwMNe02ejZmPTQh4x88KhOczhvchiM8J2HYnFaZpy4Zd1sSlGBy21MI15A+sip8m+HismeNeuwq9VKxuX2qCTijEpmApkoeR4tykCfa1bM/SomdsYCJ0YtARFSAo1stJchfK/dLuYKoIqTN1ZC64fBvqOYuLXVOf0qZOsWls2UVxL8pKwccOmyxIpcPwVBnbYaSHgQD+Mt1nWlTkd8hrhrmU5TlQtspmNSr6qRvTrAq9f5w/ZlYUuLS8EqzCTvjtNjPWJxmlg8B2yV9ew94+hUl5jHBy9uweu+C4ZazOWl8hPMQsbxJpwo46SDKPyh1JzVSlPFTTItmeae9DFcTMNgBGcU3HLuOYd5ZnHE6tRt4ZtCG5LAN3tU6vArBwoSeu/jJWvbrBw7/NYDMwgP//ujMAECqo6UijYGmgSdYFlma/67KpOjQqE3GJHOtpy6ZZOUvY1yJ2S5VYkSsMOs9xXm27higW4RGdK1LAKJDU2chOpNylM6cGotbnOv1gmO1d22EvUaJ/Ey7PlZcn0icBn+MNOEvWl312Wdw0denDpi75QIsnZb+3OUXpBrQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261102124527099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	550JAPUQ/ssRnhBKwg7XKIBzCICshH81N84btSntVHVoHuuGnG91IFOFV62VKgKrL2SCFlny3M24sLV6spIH6vUnmgUtx75zKDS7m+QRsY3ZHhSgC3cpTJoHH1uUrAH5Fw/v8aLlXXxedXN36fkf4zO6Gf6iL07zn5xc4tAX7auR7GQVFUuq3eb8fP5k4x8MHVPQuzba8cJtKqmHZjU4m61FRXrx0x1dMU+Hr0nIyKT8/KbyTXaVZLI+LZmEGvvprjDJZo1s8bLa/qAlJPhNrQ2nyy8V4TJQKromT6GHrnOf+8MnNSfOCVvtoIXjWIF5huFMM/YmXaO9ETBuiC9SdnUiU6fOG2qI6NbLjJlF8osD2MCnLAXv5sRB9ySr5wKETwUNsmVf2AsGzJM7LVmwmTXLKa6Xklz/RL2mohrVfTn83u5E6pk0Du/+7FgHKNmV
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:37:36.3251
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 819cdc6b-c9bc-4f07-a23a-08df54a1edb8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7196

From: Cosmin Ratiu <cratiu@nvidia.com>

Ingress PSP packets are decrypted by HW but not decapsulated.
The driver handles decapsulation before handing them to the stack.
This prevents HW GRO from working, as its state machine works with
plain TCP packets.

Refactor PSP to decapsulate ingress packets in HW by adding a decap
steering table between the PSP check and rx tables, containing:
- one rule per supported PSP version, for PSP headers without
  extensions (hdr_ext_len == 1), which:
  - copies SPI into REG_B (which ends up as cqe.ft_metadata)
  - removes UDP+PSP headers and PSP trailer
    - recomputes iph->tot_len
    - recomputes IP checksum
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
extra information for SW (as PSP extension headers). Additionally, the
HW decap action removes a fixed size PSP header, so it can't handle PSP
header extensions.
The flow_tag protocol marker (PSP vs PSP decap) differentiates the two
types of packets apart. Non-decapped packets don't benefit from HW GRO.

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
 .../mellanox/mlx5/core/en_accel/psp.c         | 306 +++++++++++++++++-
 .../mellanox/mlx5/core/en_accel/psp.h         |  11 +
 .../net/ethernet/mellanox/mlx5/core/en_main.c |   5 +
 4 files changed, 311 insertions(+), 12 deletions(-)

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
index 0999755b3d92..01cbffc46550 100644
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
@@ -344,11 +371,13 @@ int accel_psp_fs_rx_check_ft_create(struct mlx5e_psp_fs *fs,
 		goto out_err;
 	}
 
+	/* Successfully decrypted packets continue to the decap table, or to
+	 * the rx table if HW decap isn't supported.
+	 */
 	accel_psp_setup_syndrome_match(spec, PSP_OK);
-	/* create fte */
 	flow_act.action = MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
 	dest.type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
-	dest.ft = fs->rx.ft;
+	dest.ft = fs->decap.ft ?: fs->rx.ft;
 	fte = mlx5_add_flow_rules(check->ft, spec, &flow_act, &dest, 1);
 	if (IS_ERR(fte)) {
 		err = PTR_ERR(fte);
@@ -403,6 +432,181 @@ int accel_psp_fs_rx_check_ft_create(struct mlx5e_psp_fs *fs,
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
+	/* Create FT */
+	ft_attr.max_fte = 1 + 2 * MLX5E_PSP_NUM_SUPPORTED_VERSIONS;
+	ft_attr.level = MLX5E_ACCEL_FS_PSP_DECAP_FT_LEVEL;
+	ft_attr.prio = MLX5E_NIC_PRIO;
+	ft_attr.flags = MLX5_FLOW_TABLE_TUNNEL_EN_REFORMAT;
+	ft_attr.autogroup.num_reserved_entries = 1;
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
@@ -474,18 +678,24 @@ accel_psp_fs_rx_decrypt_ft_create(struct mlx5e_psp_fs *fs,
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
@@ -506,6 +716,35 @@ accel_psp_fs_rx_decrypt_ft_create(struct mlx5e_psp_fs *fs,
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
@@ -517,7 +756,9 @@ static void accel_psp_fs_rx_destroy(struct mlx5e_psp_fs *fs)
 		mlx5_ttc_fwd_default_dest(ttc, fs_psp2tt(i));
 		accel_psp_fs_rx_decrypt_ft_destroy(fs, &fs->decrypt[i]);
 	}
+	accel_psp_fs_dealloc_modify_hdr(fs->mdev, &fs->decrypt_modify_hdr);
 	accel_psp_fs_rx_check_ft_destroy(&fs->check);
+	accel_psp_fs_rx_decap_ft_destroy(fs, &fs->decap);
 	accel_psp_fs_rx_ft_destroy(&fs->rx);
 	if (tc_blocked)
 		mlx5e_accel_unblock_tc_offload(fs->mdev);
@@ -527,6 +768,7 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
 				  struct netlink_ext_ack *extack)
 {
 	struct mlx5_ttc_table *ttc = mlx5e_fs_get_ttc(fs->fs, false);
+	bool decap = mlx5e_psp_rx_decap_supported(fs->mdev);
 	int i, err;
 
 	err = mlx5e_accel_block_tc_offload(fs->mdev);
@@ -541,11 +783,30 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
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
@@ -572,7 +833,11 @@ static int accel_psp_fs_rx_create(struct mlx5e_psp_fs *fs,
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
@@ -632,6 +897,14 @@ static int accel_psp_fs_rx_init(struct mlx5e_psp_fs *fs)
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
@@ -833,6 +1106,15 @@ static int accel_psp_fs_create(struct mlx5e_priv *priv,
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

