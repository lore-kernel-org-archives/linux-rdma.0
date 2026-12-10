Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932726;
	b=lKv7ijYScn4c5FAzi1wWhdMsk1MDmmUZEKa7st+ijPPM5/YmM6r1lbf/IR5n/MwwWWYM
	 AuC/2/0UqiMpxo0BgxWGV+qNjFGc2YEyJwoJpxHkPeGaqoq+C7YFtgyiZn2TgP73+ZXrI
	 n7XazJczMhZZHSZav2IlbdkFAtUw8v8Jxn5sKYKY3gLUbTlcggQkyswSPM5iDWnnjru2P
	 dJFQyYpZE745BdfIKHuLerakHh2T8c0dkv67h7BN8zAKJcE7vmiKprj1DiqCbii5pMvC1
	 PlXwQi1JVSl9zou5q01HdG2tSdfTtR1SCBWiV4Nd+hYSvXgI0qbo5R4aGZEBKYwOsiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932726;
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
	b=sepsKccCerV0osHpJroNlzu652rwK6iV13ikP7fNr25zS5FnCRwV2VfXrDehfeU7XOTw
	 BwbJz9vojAinSsLuwu1cEA87CBXtIVCFrTLTRh5gPzswxvESq6NxFxnuX37+9bv/Fq08c
	 h6TDlCSD7yYctfQB86OGNgiD/cHmfwEJlq2fEODYHUddxrms0/iiGmOuQIYxI/mspNxHn
	 Pb7TiMT7DINratEf/BcOOpsanFenFcNG4HNeKYWNDyd8clQOfHOoiNeU2Qk4CLn17TGLb
	 TD4AYPWnOFCHJJsQakQ62+bBM9ZS1zcAkDd+tw27x/C87ZHM1gdW42B5Q3lF7XmJw3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="k7B/o+xh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.35
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4190B606A338;
	Thu, 10 Dec 2026 19:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4190B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=k7B/o+xh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vaTDyafzxKMpqi/RGUZfhR7xd6+Cj20PPELCTOLVT83juNKGJ50oGPFo4dzh2oB8+0N9NZigyNaC0pF3YDbpttq1Kkf23mEmqhy/Y72B3rUFarTgJBKnJ6IV67H88Z8oAxs3Vno/ds3XOjVndjrxNrpiI4sv7D3/9Ov3N3zSgEiTyBBCXk5HJM8y4vYOyAbWwYYtlA1A0M+sOi8NYJFuAiRzwtOXsqsOtd5U5QfcQPFZK8wg8IL5ZUjnmZ1hoHniTFebqSnajQiKbpwh80SXCta6IJpzAM0YKHtl8oqtFpNKU8+nQDvIGlSj6hBy6SGAOqC4DTqT59GkWfrf9MsG+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jUOlbjpEX1Xwh98fEoQRcgUCYoHu3RnOc3Ay3pP2ZiQ=;
 b=wTQU/4xoYxLOEpu1nhM2HawPKYYjKkTAt4EEqd6bYvg2OzqOZ0WqGwAwCCkUTgeLp3JibsChK+Ky0wPc0gr1KI0DqU0b+fRuMUkr+zhkczBo2zz6EGa2gFNeSjTI6QREKdmA2oHxk5pMs5g4qGJ//gv+OLv5xqrLbZk34ZbbIxNnXyAq3s/lamKraBixW68cI8a1x57fUSdE/aQ39NV3Ip7U+qI/MOKRNgnnqa9QKtFesW0kwZoh3ckSsBor5GocOQuwkvgFhWKBKHxnn5gDG2mgU4LrO8Iq1M40eR7W8bWoaPj8/XKg5ZYvsFKPEHjIe2oQzunjIcEt4jGqlbTv/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jUOlbjpEX1Xwh98fEoQRcgUCYoHu3RnOc3Ay3pP2ZiQ=;
 b=k7B/o+xhivUtWHxydYuU3hTmmpgRSMuIig4vNi+0fWDWUlvug4epPFStYokU4M+ddR2ImltflFSr1xsYF/o+NvMEhpSzfheUzWG59b44otkrCpo0JTAGTR4qAfhJssiqeEcIR0521RJNkpAert6fANzUVogasZqzZbTNIZ0ydwf3/r8xieRYGP4l1da7rkHAMRXMemLLJDNS/6aCjoI/OMoDgmiLW5LuCqr458mV82oNl3O1OYzYy7OaMBr/ehHyoSS09DzdoDY2/8ZbdT5FZterj1RboeTSWRld+FDM+A6EwVGIY16y6lY96P4Rd3oWBuB2kKItd4tskPkIj15M8A==
Received: from MW4PR04CA0211.namprd04.prod.outlook.com (2603:10b6:303:87::6)
 by SN7PR12MB6982.namprd12.prod.outlook.com (2603:10b6:806:262::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:58:37 +0000
Received: from SJ1PEPF000037A3.namprd04.prod.outlook.com
 (2603:10b6:303:87:cafe::40) by MW4PR04CA0211.outlook.office365.com
 (2603:10b6:303:87::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 19:58:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000037A3.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:58:37 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:58:09 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:58:08 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 10
 Dec 2026 11:58:00 -0800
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
Subject: [PATCH net-next V6 RESEND 3/7] net/mlx5e: SHAMPO: Flush session on PSP mismatch
Date: Thu, 10 Dec 2026 21:57:13 +0200
Message-ID: <20261210195717.2766996-4-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A3:EE_|SN7PR12MB6982:EE_
X-MS-Office365-Filtering-Correlation-Id: 64f3af0c-2e85-494c-6926-08df56f7fa8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|18002099003|22082099003|261026121527099003|10067099003|56012099006|261022075727099003|261021121427099003|261102123227099003|261102124527099003|261021123027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	AAx3aZyMFEbK6YhIw5eqa42jYgC45OekeR8X6OAM+YgSFjCb6V4k62SepU4n80rzhrG1abohYDpntt18T2+DJ6iBhQ32zJhZm+YCJXnx9/TmTB4AMM11CgI2s7w4VhmWPAvQ7b1njjp7tIuKWxHaCw3Zp4jfteTJUHz40h1+rwsot84RciChgsAJuvVlp0vBD5XuWrAr05PqDxIfrW2AuESf7vOAbtsuCfUUtfWlRnv07T/RxKuFPD4zGf7d0MxHY1PBvKlvJHcSt5vqsY7Qif2nCVEakEHBG7bh0BARgBJ/7MmmGnt+tjOWouXz0BKpwIrjm5SKeWoINfGzy69iaRJCBimDeTSZIwlmn4Z9tAXmiqJk4vQULaDFmbVWkSPaAm/S7YGN7VzSFN2BUKC+UYarnjVOvpuIi1YCGKeXngsaVpMZRUHgCWlYP7Q0ReRFC+C2RfuqB56QulFlvgDNO9fifC8smcNMf9tPYscRXro0aHjpu1LffQfuAl/ScVMi6rpXaiyV7AnaCtUrJofkIb9ok6bH2NJFi2ZxXPp5v54FOZdtnWd1FsCjC7ZH2XuLLmtdFceviWM3GY2TQm69Pnad/rPUsOauClIowTuccf9s+gEFuli2hA5oom997J3I10vd9LBjeDrzV9NzR7DCZFBvR/oI8NonDcbwz189ZR1p4MMzs7lpL4d/wkjRPjZoAVgoBt6yeepie/ku5hM8FA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(18002099003)(22082099003)(261026121527099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(261102124527099003)(261021123027099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CFdjJ6GDT8Q2o4fhdo9tl/XzeIeHow4tOk0RRZiFVfhX17XjNfZMY7VZYimJ4yvJP8QfMIj56XJB8B6Os7rZBx5HbKnL+szqcapx6PC5NkysmwbGbpBNRlJg02q0FpSiq+8EdU4fBb+W/JSyt7CzkPeSs3ReKMS86SlaAObfK0h34C1HUsaUfj3c43hKEn7UPizwKe3EXabGzGtmbKb7KG/VJN7IVcghap0XPswW8ydIshaJPOBt3LPxeJm6HE+LEHwNhVdLO+zpRjfUY1UZLau7G0yq3sIOaiTFXfCIQJTt5gQFIOlwUHGOChq7NJiCfrudc/2mKQHmu9z0I+hCTtV7JEeqX8OzjawRp0fwctVua+mkRH62NplgOzl18GqGxI8IvsxLR/yffLSB8cFL2SGkCsaqzlUNkSiCT0AsxFslkJs25ME/j0gzLODGML77
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:58:37.0043
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64f3af0c-2e85-494c-6926-08df56f7fa8d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6982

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

