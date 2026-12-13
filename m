Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797153726;
	b=c4DaRQEl//JeyiCbSlNNBM4DmosPC3+cHurd7PL6HDBtPtr67Phue+J5IkTOJue/ezBH
	 mhk1Lw2lnuOpOa8Z67We4FQvbjmpz4YTevDAgGXYoePlcnXVnccMlB7N+H2tmF5xRtGwj
	 10ZZXoM3HSzo0BTxVUK+vaFI9baKjEx1iz0vI7m1YkjrjlwsV2K6Qee4+Q+IXVOXjBrxb
	 LgLi+VDHGodAFFa2oIcSisv/d6AVgUGAmTpfyzQS4G7hZp/fPKW/0e6sD3h0inzv6b8zu
	 NnimNYR8iRfpv+y9BB5pr0pAGnTT8h8dEwiGFe4jNK1BMA1YMpgXw1rM1H+3j82l06g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153726;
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
	bh=dkU3TdzeoPSVwd8zxXIFQwU5HJtoUZl8z+/30sjWRbI=;
	b=0vKynfMggzvxrZFOPeRjFNXda08KS0oUGNlsiGMJ1jELdv5KeE76OTNvLAnswbbjuIEP
	 0oer1SHszS9DGBTJGkf9pRKsC8FrydqinjiC6SpklTaaQow2JTH90EtXyY9NOX6cJ9UX/
	 PLMX4Dwrtyr9gxiRJuFkcDhIbNt0Wvym7MhI+w8aVQAz67PkRlz/EWaWD49inQLuK7Uk3
	 eYDX+QqwdlcLs7IthGWz5q6RLQFygONNo4ZdeQhqewuL9BHrFgoEmJj/cvh5T7kPzaIVR
	 y/t1969eQTIt+YZfX/jy9+3bLnJrO4M0ZEmWFECP7izZ5s69FoE7GyFt3T8T3B48BOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UrQGmYT0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.70
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012070.outbound.protection.outlook.com [52.101.48.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AC0606A31D;
	Sun, 13 Dec 2026 09:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UrQGmYT0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qKg515u7KMcHNfexmtDBhBkZS42NvcyL7pzgq0LcqMKLhpaIRB+eeupW1LbydBqJDHFilD3Gy3oA5Qv2jCzwuWvhqw6JB++lHOuZ61pFXl8s2UyJ1Ih86CINs11MfpZeVrEs2cidshim83bfOgUqx4szrHLc9hy80GKjLa4LYwM1SuYXpLQcVPiW8CDcC45gcHw0yeJYK/fmwVAdy2zLVlgjEkZYaJjrD5bd0VDq82ncEg0xJZMLJjhbdZUCa+Wmc/6T79Ar/ivWH0to2YWJm2AFslNqIT8kLWUviGZWNl5HrnWSk7D+xH9MRrlELA+t8GlrU+qvRcEHWbfE/Xo3fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dkU3TdzeoPSVwd8zxXIFQwU5HJtoUZl8z+/30sjWRbI=;
 b=zPZuSQ/7/bv8PgXArwD9OZv+S2GR+OtNVbM5N3bcY6VSD2X9HhVoyQlUi/zK05sbgXfMmt0XKdIv84N3saMxqZBurxji8/Rx/akRZMxYfBtmq8CXfXNuVFkQlZ9M0SpndVWjlkkdsbigObwR4fV5/DcU2Z/XLKlldlK6Ai1N8NzCjpj+hGHWQqGfxezKmOGQXEu1Lx03si9xd3m0MOKe0PSd0CB7SNRUc1VB/5TKiHYHpSOhl9Xcof8jAMBj2BvewgkwXVH5HeOZEojBaT8V42zWNekDjQNHWXtwafrTBMM8ZLdpXtTafA4PW+Ns2S2px4ZMuNpcVpis7IJh/LCozg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dkU3TdzeoPSVwd8zxXIFQwU5HJtoUZl8z+/30sjWRbI=;
 b=UrQGmYT0edgNBQrtxQMI+PDv9dvOCi6dvrdAhmXHlSgcHEX1lhEqNBSo4mcWtsGWtuzI+2y8XiOeV7x8yh+aBlWbLqg15nYsxTAETsLE4qolpRLRlp5Zq0BSOxdKkV07qATyNyVaawDHvZWXkPKiJtKq1Zees3ieVpz74f2maTUxB3ysfhyU2/RBfmBkcPwJgBT1F3NWvYd6AigJP42cClbccpI2nGBj82NYqzjUfqCoR5Hzf4WN+HIE882XbVibQqeffjui3+BZevDCNg6alBoLVMF+zHHyCixmxcFOAy8itDsdTLKabNZTYOUM4Cuks0xhF83MUAnfX+cwwUrnqw==
Received: from MW4PR03CA0023.namprd03.prod.outlook.com (2603:10b6:303:8f::28)
 by IA4PR12MB9810.namprd12.prod.outlook.com (2603:10b6:208:551::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 09:22:01 +0000
Received: from MWH0EPF000D894F.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::58) by MW4PR03CA0023.outlook.office365.com
 (2603:10b6:303:8f::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 09:22:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 MWH0EPF000D894F.mail.protection.outlook.com (10.167.249.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 09:22:00 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 01:21:38 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 01:21:37 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Sun, 13 Dec 2026 01:21:33 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Ben Ben-Ishay <benishay@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Khalid Manaa <khalidm@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: SHAMPO, Reset gso_size of packets the flow dissector rejects
Date: Sun, 13 Dec 2026 11:21:25 +0200
Message-ID: <20261213092125.3923433-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894F:EE_|IA4PR12MB9810:EE_
X-MS-Office365-Filtering-Correlation-Id: e5626d38-3880-423c-9b9e-08df58fa8aee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|18002099003|10067099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261021135927099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	YhxS4aVs4eQMDjpC8kKrOUiGE9QARIDasMnveu3c2JoszJzbuYSCVjQ/yEZQ90f19QDmc8T7EVRu2fgoXpvQUm1feT0m1WvPHBVVKXjByRuzIoSc4yV6tobucdWOjBaJ9bCk04vjF5NZPunHT1gtpVYG+leYqhUdXnpE+HJw4G1JGB1ixZ9X0heLcWQeJzU/wiTnQloyLm5CjWrA5hY9JDUJGvkAp+HjiJd1pRvck2hL3q4EmWPkC919ZRjM4K5czvNNUpsIyv9lR3rTKH6yl6jGwg3JT/8+CgWSZNBF9rDtXI50qy5gu0yGSFNn/qwMgC+jPNiSkcJ9ng0UyNB3VKzsq/J/kdefaxWhGIJ+p68i7gMCbTcTWvrWyOLWJMt691Hjanf/uXhIDzQ8QREPdgUpKikOvG4xmOSi6HHjCl7JIxQH5e6dtA+LvcBXZCsnE2YTGJF2X2ZMOgfkVm46dLCcD66o+hi/fEuKF4l3Y5ZfZUGQIBMMmh6IX+PVftVs2FbvAze64k1BaS842NPZ0RBcLPUXGackwhuvMLe2VS6kM8oOJ5PRUj7BpDogkxrH4n7TIdv40hAlapgirN1joxLtlNeWkhEzn0UMLykAIY9RhxB5WmGxo2vi1ZHZsuNc/t9T6QBAUi9ohzr5vn1dl+Kq57whwNM1mhfrebc7auH8GZEgvrXPQVSMOCrYsjj5FKE+wStDm/tZ2h2U9/wqPw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(18002099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261021135927099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QVcA7XmaAM3q8XDOvvsY2IltQXKdvBxtlM6J2Lj1+M2WOVvD8yKT61NTaob5fvSrbuQEW7ozOB9Vzz4mdP010hzrnZL4dSgQzRmu5Yg10pCy9bpspz2LhzHpoIdXMC7N78mdp61wCzR5G14rWWNrsu5RlsEHnGXzq5BhpNPH3YkGwqUgJ6+GAX3RSbuABMWcMUn4MKtAyyBrbpAaKMslcwmk7df4+cKaq49AIpWt4YmjC69kE0GeCOvd8drOSYx80mHJSGthPjDsJnHN0P5EwFLZb7fbPdCPoTRHMM13i/Z02Fxsj9/goaSIjOiV+stDG2Dj99CpnlasZyvLOdxU6mHVk+0IY04Lr/hk/NHr9Pjm4NWQjuw6nWGp1tMbGPrEeU9Ozk0ULHmcTj853y1ZeAq2mGLEJDdcrqg03SuOW6B0It3OwjSyVq/f0bj0bIx7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 09:22:00.3991
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5626d38-3880-423c-9b9e-08df58fa8aee
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9810

With HW GRO on, the RX handler sets gso_size on the skb of every new
session. Since commit 083dbb54c480 ("net/mlx5e: SHAMPO, Disable
gso_size for non GRO packets"), mlx5e_shampo_flush_skb() clears it
again for sessions that end with a single packet.

mlx5e_shampo_complete_rx_cqe() has a second path that passes the first
packet of a session up: when skb_flow_dissect_flow_keys() fails on it.
This happens for every ethertype the flow dissector does not know, such
as LLDP or PPPoE discovery, and for malformed IP headers. That path
calls napi_gro_receive() directly, so the skb keeps a non-zero gso_size
with a zero gso_type. When such a packet is forwarded, for example by a
bridge, validate_xmit_skb() tries to segment it, skb_mac_gso_segment()
fails with -EPROTONOSUPPORT and the packet is dropped. This is the
problem that the commit above fixed on the flush path.

Pass the packet up through mlx5e_shampo_flush_skb() on this path too.
It also rounds the truesize of the last fragment up to the stride
size, which this path skipped.

The drop was reproduced on ConnectX-7 with PPPoE discovery frames
bridged from a port with HW GRO on, and this patch was verified to fix
it.

Fixes: 92552d3abd32 ("net/mlx5e: HW_GRO cqe handler implementation")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 3f6b11da486b..cd8f369adf66 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -73,6 +73,8 @@ mlx5e_skb_from_cqe_mpwrq_nonlinear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *w
 static void mlx5e_handle_rx_cqe(struct mlx5e_rq *rq, struct mlx5_cqe64 *cqe);
 static void mlx5e_handle_rx_cqe_mpwrq(struct mlx5e_rq *rq, struct mlx5_cqe64 *cqe);
 static void mlx5e_handle_rx_cqe_mpwrq_shampo(struct mlx5e_rq *rq, struct mlx5_cqe64 *cqe);
+static void
+mlx5e_shampo_flush_skb(struct mlx5e_rq *rq, struct mlx5_cqe64 *cqe, bool match);
 
 const struct mlx5e_rx_handlers mlx5e_rx_handlers_nic = {
 	.handle_rx_cqe       = mlx5e_handle_rx_cqe,
@@ -1527,10 +1529,8 @@ static bool mlx5e_shampo_complete_rx_cqe(struct mlx5e_rq *rq,
 		return true;
 
 	skb_reset_network_header(skb);
-	if (!skb_flow_dissect_flow_keys(skb, &rq->hw_gro_data->fk, 0)) {
-		napi_gro_receive(rq->cq.napi, skb);
-		rq->hw_gro_data->skb = NULL;
-	}
+	if (!skb_flow_dissect_flow_keys(skb, &rq->hw_gro_data->fk, 0))
+		mlx5e_shampo_flush_skb(rq, cqe, false);
 	return false;
 }
 

base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.44.0

