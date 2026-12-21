Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835119;
	b=NvaXdNoWKTpNBuC3b2bZam1OeqzTj8xNZZKVB5ao+kcZcBs/6ajts1xrO9A19fY8zUjf
	 u/0+tCSMH95f9jqKMa9O6dBJnRHYdjZ/qcwPHP5GNru/CYZm9K55NJK541VnStX/jbMg6
	 gRmZhrThx8oCeddnBS1TTwgVjV7k6glzH3J/8Lwb1CCzGgYXtsaSAZPEfnX/du2vnMko1
	 haSgRxadljSFGJXeTUIs4TqrK1v782GH4VAv/Ohu1bIR2+x2WJo81m40ElU+VvWkYta39
	 OLQg+/AJiT1Cv01/HzUCWyTDAATQK4Olq/eI2AhOUa4Q13jru0iNj0Fvd8ntmBupCUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835119;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CiTfAoyPEJzCK/PdUxOUhCfTjotA4mtB0sze8JXULf4=;
	b=4w3NJA7lwdO5Wn++Td+nLPUbhu1hpKSw5h/cFY3qbxriUf8r04ZtliC6cDrjPNC7xart
	 E8PNKk1bMB2ktfRr+zvMPGxAFMdqbV7bJbekHORMPyvDqR4qxEy7LTMAioOMeJ2mfSfUr
	 FZYLFxdWIGrXZEtWb32l2786i6fmdqBZoLd4FtFeX0Axa9vGi5Iut3B8LZu9GrF1dGIVt
	 R9itQRBKELsCP6h2sz6H254y8FVm1vMMwUdURJpI/5bL7r7iwSF6FprasvwDXsXk2XiCZ
	 h8M3rFcyu3DbfpY2x5Aq504xpxsCoEalbec0BnTxEtGkL7XrNI3Z8FKRcEz0+lMkxOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tadxv11a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012027.outbound.protection.outlook.com [52.101.43.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439A6606A31A;
	Mon, 21 Dec 2026 06:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tadxv11a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b1hampQ6I9F6aK9Q7bIw03PNdgV1wCHFY+fl2NAwkglpXeO9Q2SP0fx6pJm5bL9O7LkCFeO3iGqPi28z9FHn8rnw+gOBMDxMdyqaotpEf2XAlo7trMWR0zS4AWnQ/eKUZ534UuPZzlicZBOfAGrZ5xk+8kgjacFY49T3r5g5YBwzPMImC/44roniKEZSaDK72MXGf0kUYrmqVOKqwnthkPiQBdpzeqs+VRLJbiPolCZAv50Xs2Qq7Z4ZliT0FLMNXoJYTs7/HGUChHwux7Ery/yu/KOtumSmoNUNBgORbFraNppQ4K9DBldMY6oClUBLztDl05flCV1ZtFYWXpkSIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CiTfAoyPEJzCK/PdUxOUhCfTjotA4mtB0sze8JXULf4=;
 b=q4hkFzSUf6D/JwDd0tTrJeuADyWSTcFm5NOuntHmPea/tdbX2Zu6h8oNGhPdw8Pjhfwib2Dti3r5rRKmkGrsB1VkwukocgQmXQgO4MexON6MeHM1UYJ32EuAdRoUBkwrrgJJZG3Rubs1EogVxQYVkRcopoimyUYyBMnsYZ+/yCbjOWQB/X48NEshcvqcJKx+6+52SUWCZh3/NNu8tOWNLLks/vrw7Jowf99coqt3CC4amX2InJPufqfYeXqq3S2k+0HePUI2Vafw3Dd+nzhG6T7uhm2jJeIXATBAhJTRNJVWzcN3KB+Jm4rJ+Zaso/Mh4wwfaMLm28zu3hdAqqmS8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CiTfAoyPEJzCK/PdUxOUhCfTjotA4mtB0sze8JXULf4=;
 b=tadxv11aSSfe1os393JnJsTviJUmZzvN92o4SssZUnEfVJgLXEJ1CDYNhpTkxtYiZEnbHb5D4k0KLRs0NG/rAgXGpvB65CF9heiBGh/XIUYEyavsg3QDYgxBbWVT2kJqOZDrepqlF2s/3Lw0bTia+KcGTuQmPmD4hULC0VNkruXHP/TrY5/j/YgvMHnO14hbojL1zq+B3P2kU+LSlqEsGfFEX6B1AqjEikGf/D6snmyt9tdVcv2WsaRm24d5fU65KC5DAydVi+oPfMp60UYZqHAAN70kLAMpIxCQUlq53R+pwPwk91Ue/IyfQPU/ZlEDh2ZsqICV5t8C8JjATV31sA==
Received: from DSZP220CA0017.NAMP220.PROD.OUTLOOK.COM (2603:10b6:5:281::17) by
 CH3PR12MB9121.namprd12.prod.outlook.com (2603:10b6:610:1a1::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 06:38:33 +0000
Received: from CY6PEPF0000004B.namprd03.prod.outlook.com
 (2603:10b6:5:281:cafe::15) by DSZP220CA0017.outlook.office365.com
 (2603:10b6:5:281::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 06:38:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 CY6PEPF0000004B.mail.protection.outlook.com (10.167.247.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 06:38:32 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 22:38:21 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:38:20 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Sun, 20 Dec 2026 22:38:17 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Ben Ben-Ishay <benishay@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	"Gal Pressman" <gal@nvidia.com>, Khalid Manaa <khalidm@nvidia.com>, Leon
 Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: kTLS, Count decrypted packets merged by HW GRO
Date: Mon, 21 Dec 2026 08:38:12 +0200
Message-ID: <20261221063812.2993330-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004B:EE_|CH3PR12MB9121:EE_
X-MS-Office365-Filtering-Correlation-Id: eec8db96-983d-45fd-9c9e-08df5f2d0885
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|11063799006|56012099006|18002099003|10067099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	RYQngCaaCpDmoi8+3vSAGZ442Iv7yiEeMjnMdRcUl7/GQikFO8Dw/pBJtW0lKOJbEoRJDmlA63FVXLPuw3c9C7/7yrtVvu/AWcdVlhyUZhlesKKN8nQOO4dcFqc1/CqirA/C5dDrBrbYP+rQ65G6ZmXSzS8XaISIvIqGYPW65XgqO3MbHeFLYTnrHb/GeA/0P//s5zpek78Hy1sFUl+7cGVwKsQL3/J4xArQXqj+T/fnFYSeqIgG2MrwAFktlXTnex9iAN6EARaLvSD6f6Y6/piokDUtSRiQfyeOhT8Aw3kcNTsDBJ61erGnGqQKddFqM5Tc/Hg7rTx+q5v5BpxTbZe648+AgvQGK7X4wQD6iJaKa8rV/f2stR+o1Giv65Fwn+6KcSRC6Cd3eUrqhihz5WypBPCT0T037TMRPfJv9zSoo0n1n1NlMTGhjvOkmpLvT7obiqKf9XXzs87C1iPwk8icvr9xtxz7szHz2HJz9It7/n58rNADaePWL1Hkm7sqP/WRBrJrdoJf5WTOW+TxKrz1Kla1M/fZi6/Otve2FZVJJIboKBgTyljzOX20FDrKdFhAp/n5yexw1oydwuB5158pWwSJxOG5iUDpEjxFiiPescJQEn5eLc/iGoK39vEzbyGXrEyuWF2uNtiNI+uom0sjd4eQhYqXx3lH5E54cbnOFryAqRGPc5lzI1+NvWQt8KSZMo2W490zdFEGdl6iyg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(11063799006)(56012099006)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tMxGzeg2wNzbOe90AavCpjaMwzLvejK/NansGbVNXbaFi8b4nGYhkOr4jNrysXNe/PXgra98oZ4A1gJe0PXngjJgV6g/nq60FUXrxbUGdAyX5pL1fKnMIW18JerrF45ANUs8NNw5QReLdCD6d/TI3eCjgPU2ZlvVsEYJ00LXQG/r1ClBA1NDe42u7XvyeEp/ztqzaespOiTtzvMQ5tHP3sELR7ljvZk29yjHcnTUDUgVYHnKfyVsScZogiWJ9AD2ucrdRsbflM7tEVPUs5QPCEXCosSjkzzqGEenA5nqDuuymDCNg2xTBfHRoeYIlIjyCjUi/iYR/OjEpkh3HIB5dYkZZYk/5qtqRoUIbPUGbe1ewza5l/H43Y1kbsXB2/rcUS8CdQ5iaNDClb3ZmG5ysdBH3ShRS7awKV0VtlN0HGMISWTCU2i8vVli9zi4A7WF
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:38:32.9727
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eec8db96-983d-45fd-9c9e-08df5f2d0885
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9121

With HW GRO (SHAMPO), mlx5e_build_rx_skb() runs only for the first CQE
of a session, so mlx5e_ktls_handle_rx_skb() accounts the whole skb as
one decrypted packet with the bytes of its first packet. The
rx_tls_decrypted_packets and rx_tls_decrypted_bytes counters then report
HW-GRO sessions and a small part of the decrypted bytes.

Call mlx5e_ktls_handle_rx_skb() for the CQEs merged into a session as
well. A merged CQE has the decrypted state of the session and carries
no resync request or TLS error, so only the counters are updated.

Verified on ConnectX-7 that with HW GRO on, the counters match the
received packets and bytes of a fully offloaded stream.

Fixes: 92552d3abd32 ("net/mlx5e: HW_GRO cqe handler implementation")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 3f6b11da486b..2500ce66e016 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -1520,8 +1520,12 @@ static bool mlx5e_shampo_complete_rx_cqe(struct mlx5e_rq *rq,
 
 	stats->packets++;
 	stats->bytes += cqe_bcnt;
-	if (NAPI_GRO_CB(skb)->count != 1)
+	if (NAPI_GRO_CB(skb)->count != 1) {
+		/* Counters only, see mlx5e_ktls_shampo_can_merge() */
+		if (unlikely(get_cqe_tls_offload(cqe)))
+			mlx5e_ktls_handle_rx_skb(rq, skb, cqe, &cqe_bcnt);
 		return false;
+	}
 
 	if (mlx5e_build_rx_skb(cqe, cqe_bcnt, rq, skb))
 		return true;

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

