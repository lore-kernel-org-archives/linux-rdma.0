Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829792;
	b=Iq3GZ3X4cgbDtKHhJGfGmonLMknqaMKHJq0+QYIpo43nX/Od2IDy3Ms5B6fsHueW0hSX
	 tw9X6Z9hC8CGUQHS7nT1LWUaaJzGejg3IWEbAiaQDiTwAGKgAy2KsZ5+vVdeN9YT8V1KR
	 HGKh0bSRrtKcU4uFNBpL7mbHO0q14a2cwJ70M6PTcMVm2TadmU2tYhaOA9X9X3ReBzG4c
	 fxgXhPp/uDUlEn+JxVlLptOcvUPfceY6ItqU63DpzmPYd/eZY0JTMqULn5N7TzxpgVaJB
	 /5Y4HQQ7LZZbskI6havIsnjRnMwazFstgDJangMefzlgzBeh1Dq+eTIqDpQjqC/c5pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829792;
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
	bh=jUOlbjpEX1Xwh98fEoQRcgUCYoHu3RnOc3Ay3pP2ZiQ=;
	b=XRAAmP+Qv6p3szyFsgmPy/2rEaavp449fF7U5Wd2BmSxe5UVNf3NCqMLMMyABd5/ftJG
	 kizqnYFUPff6n48Lvq5YJK89yePajnh/S0E/K7u/jGWTW1pSrVYQnlLYwRKBuYj9lW6bA
	 m18qo6g8DcRMgGyQkmaw8GAPCmTaPW5G+I7MGtEtUBf7DnrojZhOxglEVrVZH1tTywv7h
	 wGLygYznenGEAC/ojfFltxxsmkWPAGoHMYJJrh75MHQGLSPkc97oQEwTlHostjLdcIwD/
	 PJEydRG07RNxINuPeJGAmBA8ZHQNq3qayHHbkPtN5s0Qqw9RYzQNrMiHgXLYPGUVjsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MMfMlL7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.68
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010068.outbound.protection.outlook.com [52.101.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC618606A33F;
	Wed,  9 Dec 2026 15:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC618606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MMfMlL7i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tVq1/WJYos1wP/PsnvVmilkZdGNEjFb1ngnbYmlrvLb5sdHJpNoYEfYJUDOjeUfG5NbMh25CC66I+C+VWIPSJfftLj4ERv99GFmGjTCeoZlF8w40Z0Ehq9V037hoWwqe528PfqLv/QipGj5Fe4PDSPqMfELqVamFCyNUUICFHUip+0T/m0/n7ARgOL2Vy8DQU9m8qbEU/zz1KtFgWJRqzI5ZSSmWGFGZJzgz/U5vQn9cxyOkxAEd+rPUxtEeQcM30ZS7WA5yj5HoVQfXwcKPnnd+zqXxN5UWhTuhMq9BI10YqO6LrkLfC/nlqIdMIMXR7Ar4o6ipRFgvo5s0/tNBPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jUOlbjpEX1Xwh98fEoQRcgUCYoHu3RnOc3Ay3pP2ZiQ=;
 b=cwrkKtHPPJEAg911m2/eMUkyKB128Ef4lN9ojweghBH2wsMK1QbqqMv8z9fI+cHFaE7Vs0ihfDuQRpC4k/mNdoiQq1pYjIQDvgHpl89+7NR5vlOKvLnSTdWuwH0oIP8CaTMGCVEsJ5UeRMdLUxN9/hka3/0CXcmUnha2S3ywHVvXM5Ky+uTaqAGVEbEl74cP09f9djSH7dTjKbi4se6t7jwBONjpqnuVpSfFzFCjMiO1zs39vu6lTUn1c28kxs/OmgMxZkLVfH/mIP6ag72+kXyBENYDDc+kTHYCMhhPQEFzoCnr5gYtng0BIdyLU99qcCDIdRdkTnZYQaIwkOpAvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jUOlbjpEX1Xwh98fEoQRcgUCYoHu3RnOc3Ay3pP2ZiQ=;
 b=MMfMlL7ixvcOB3xp/HRGZKlCY1FbtR7HFK12zN4cCR6uyHGWUiI7t7jcikN5F4lPI3fM7y2utIlLaJr3NjzJOGjbdtZncrVzOyefIjpv/0Xq43Itc3UrXRmgZXcLAgGTHV+FT716B3SorXQHEOcERjvNjgI3TYrqa8P2PibFm1F710dVlmy5j+/g22Mg0qo8P0phdiAbcX24ALeS9eGNAm7TsNXcLGS5el31DpqQlA3trQWHrGdM7K9JaVcCGpjHY2fclf7Gj8t6gONP/Uog4AhbAnAYzzkOLsYznJtQq3ugjaiQB82m0X2o9R4bvxvg71EM3mMzOOzy3+q0wKcH2Q==
Received: from BN9PR03CA0753.namprd03.prod.outlook.com (2603:10b6:408:13a::8)
 by PH7PR12MB5687.namprd12.prod.outlook.com (2603:10b6:510:13e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:23:04 +0000
Received: from LV8PEPF00000066.namprd03.prod.outlook.com
 (2603:10b6:408:13a:cafe::f) by BN9PR03CA0753.outlook.office365.com
 (2603:10b6:408:13a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:23:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 LV8PEPF00000066.mail.protection.outlook.com (10.167.248.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:23:04 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 07:22:37 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:22:37 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 07:22:30 -0800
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
Subject: [PATCH net-next V6 3/7] net/mlx5e: SHAMPO: Flush session on PSP mismatch
Date: Wed, 9 Dec 2026 17:21:52 +0200
Message-ID: <20261209152156.2122708-4-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000066:EE_|PH7PR12MB5687:EE_
X-MS-Office365-Filtering-Correlation-Id: cb75c07d-101c-49ca-a3a3-08df560851ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|23010399003|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|261102124527099003|261021121427099003|261022075727099003|261021123027099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vCvhWGE319w5qyRF6SJOYb9KwPZ5Xq5NW4B79caSpgRH6No+x6hQ5FkoGxs6nPN0BjbIQuiHT2qpV2zQ+E0Em5jQYJW48uwbKvde6m6QrpSVoV1uLsIvFzfSt9fXhaSxOZnYY57V8Drvi/5mr1YO5UYSIjJy+m39pgeN4b8vGp7kxBykrwUV8buqyLoIFfHDDBzNfw9g2EPC/vcIr/8hd6SNylFw4oKHKNCE7jy9sNXtbkElh6DqdOoli/RloTs2nXcPPU7Fxspx/eZ5FrefD7bOYDCzN4GY4qMW/16EXg1kNPRkHBYsnYNTNNyyR1rQwNpQ85nfGCegUXrh4pAfEj8byXJ1Z+DXU9RHCEu2Wb3XF6Pnjg65z8N3B+5KenhRBAqIVRscomc7icg404oFnZ0xxnWiJmkbD9oi/DFfmo+DljZDYEAKt/rKUP5fh3xifSfWzQ5/YLL8bRPUCHkY+YNQn01PhRbdqmGM8dXcj5GIyM8sUap3+mBBO5Bk0k6okACBwCaYAenvBkCSiW/9EeZoKi93XYGI6VtLLUliURcSHhOG59YCchdiendxXLpPc5fcBfq09GmYukfKNR5XoVUceEkWed/W3YR7/mUE3hdBShtYlqjlvzK/U3l3ThfhyNVebw/Ez+gTWVVc22IO/ZCuqh977AO+unvRlI6dIeU6NaEmQfNqB+pa2xHNxj3c4Vhy1Pxjv0x3XUQMINs0tw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102124527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Iai4RfC8lEuadSJcgTFaVOH2e9TlSo/HLAiV7WCb1i3Fs7KBQ/FevDCBqV2vWg75pQO1L9kpl9sqoHRlrHegfQ4Nqyf2PAUa6Y6AqJD4sxILpfZHxo1Vb4w+GSPtSRc8MOcm2yVMACze6t9PTop/h90ziFbyIodINIm7J0KSLVx/xn/I/Xbv7Web7ehe0MxsUARwVIpSwBAYpKqbdLfjpg72ivJ93EfwGbjKstqppBUVHvEOM7E1rlnALkW6i+/AaY0ZTz7p29pq4ZFv7SBB3g2MmvpgEUiqmvwPNs7hUsxSX3adaKYszux3yUKMx1T67ygv2FHJ5FC9befY6bYhSU2RF12PyXHvuomyYlBytNyoX/m+ANueyZAixILVDnEpHqZG82oYCMSQTPERw/NTbuzqflWyQej6VZo7MH5R0pmfV0A43huqD/1RuLtjC2kS
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:23:04.2335
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cb75c07d-101c-49ca-a3a3-08df560851ef
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000066.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5687

From: Cosmin Ratiu <cratiu@nvidia.com>

Flush SHAMPO session on PSP status change (no PSP -> PSP or vice-versa)
or on SPI/version mismatch. HW aggregates by 5-tuple but is unaware of
PSP fields, so sessions must be terminated when security parameters
change to avoid mixing packets from different PSP associations.

PSP packets which weren't decapsulated by HW (PSP headers with
extensions) are decapsulated in SW, after which the HW-GRO state no
longer applies to them. They are never merged: they flush the current
session and don't open a new one.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/en_accel.h        |  7 +++++++
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h        | 15 +++++++++++++--
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c   |  3 ++-
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
index 009a258714e3..204864fd7058 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
@@ -232,6 +232,13 @@ mlx5e_accel_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
 	       mlx5e_ktls_shampo_can_merge(cqe);
 }
 
+/* Whether the packet of this CQE must not open or join a SHAMPO session */
+static inline bool mlx5e_accel_shampo_must_flush(struct mlx5_cqe64 *cqe)
+{
+	/* PSP headers stripped in SW, HW-GRO state doesn't apply. */
+	return mlx5e_psp_is_rx_flow(cqe) && !mlx5e_psp_is_decap(cqe);
+}
+
 static inline int mlx5e_accel_block_tc_offload(struct mlx5_core_dev *mdev)
 {
 	int ret = 0;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
index c974cd73644f..f8d4b5ed9d37 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
@@ -106,8 +106,19 @@ static inline __be32 mlx5e_psp_get_spi(struct mlx5_cqe64 *cqe)
 static inline bool
 mlx5e_psp_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
 {
-	/* PSP packets cannot be merged. */
-	return !skb_ext_exist(skb, SKB_EXT_PSP) && !mlx5e_psp_is_rx_flow(cqe);
+	struct psp_skb_ext *pse = skb_ext_find(skb, SKB_EXT_PSP);
+	bool is_psp = mlx5e_psp_is_rx_flow(cqe);
+
+	if (likely(!is_psp && !pse))
+		return true;
+
+	/* No match on PSP status change (no crypto -> crypto or vice-versa). */
+	if (unlikely(is_psp != !!pse))
+		return false;
+
+	/* No match on security parameters change. */
+	return pse->spi == mlx5e_psp_get_spi(cqe) &&
+		pse->version == mlx5e_psp_get_version(cqe);
 }
 
 bool mlx5e_psp_offload_handle_rx_skb(struct net_device *netdev, struct sk_buff *skb,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 6362a4e35223..b35121ccc82a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -2263,7 +2263,8 @@ static void mlx5e_handle_rx_cqe_mpwrq_shampo(struct mlx5e_rq *rq, struct mlx5_cq
 
 	data_offset = wqe_offset & (page_size - 1);
 	page_idx = wqe_offset >> rq->mpwqe.page_shift;
-	if (unlikely(cqe_bcnt <= ETH_ZLEN + 2 * VLAN_HLEN)) {
+	if (unlikely(cqe_bcnt <= ETH_ZLEN + 2 * VLAN_HLEN ||
+		     mlx5e_accel_shampo_must_flush(cqe))) {
 		match = false;
 		flush = true;
 	}
-- 
2.44.0

