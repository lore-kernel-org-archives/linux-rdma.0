Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675860;
	b=Mx3kRpiUHXK0iTpzYyKJH5JCoe9iUfTdIe45JyOiNd1mtRa96hJsH2j9gzTA+5p+pz8X
	 Kq66KBNBq7TJ8Iw3wIsEmM3hz7VA2VRZwBVMwPNapWlk0yiVZlhFIV10UgzlKxwADjK5H
	 D9PQnRPmA6m8DJ/6SOajtnFosKhJIDRVLUwJWG2F74aOt0mhowuSeJ0kTdDgzaPuQnz3z
	 7uU3zp4r8zCT8fZh1mykFT6TBTeb9IohGBXNq1LSv45Ga9Gljwse/YT6VlxxMiSYjN2Ir
	 l2WfMajV4TXXS3yCtW+jj7s7QiEadgdjYekHJkjqOeizXKOPc5e3Bsgnb1S45nOt96w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675860;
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
	bh=YAdF8wrrDFoLzulyAWFVQpQuCZaul1UhN7oj73LTKIU=;
	b=aK5CLG32z/3lKvgcDRSstD50KNv6OjFtVT+wnjAWBgK2z1MUzdkjSl1XKlj+5pdN2Tnp
	 qboLMMJTFWXq7JE71jdrHt8OZbM0kuFdXZxcdsqwHOf/BtMOD5NwmeHXpFp+tSP3H5Pe7
	 3iUzP47j2wKvG1tCQalXBAsFyCou9FKNLlYOwNUmzbvsZSpBtzT3PMg0sYi/nw2ZfdXFw
	 P5JwMt5REqPDNtPxukf80/zmLqKB058jeV0VMFKfnDUulgbRuI+1pLcHlwa65rQ8GwdEU
	 Jcab+FKUcgaIUCx4dqQfgFiPSndwE6HPIb2T+PLLEwhulTosDFZn6M29tOWehRh2LPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eaRq1LGu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.21
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011021.outbound.protection.outlook.com [40.93.194.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE3F606A335;
	Mon,  7 Dec 2026 20:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE3F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eaRq1LGu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OfHNyaD0qYGH6Iyl3ZpUqSGgQDc7EIyjXZ1OrJ0gp8rzNoky9MPy9n+BRhqIToY6TyRhNqEMo3Zh+Bo35Ufne/5SiEgjcmROBl1hIdjQUJ1VaQjXUOGXFbWuwqqzjaBedmwBOH8ZDmrPv9ivauCUza/MdSj8ntTGqXNqSI9XVdppMuIrLew/lP/kd/p/D8xbdBap81rWevWT/yt65UHts6XhPE2m42cdVj9reDk1/WkLJlldUHfXZMe1C3g6OLWgZTKkFdkAAeaZBgX5QvlmeJkWMHgVYhLbUfbYSETpO851nab1crjIBnG+ZcjhxxdnrzjlaWGEZ56R+N8WLYwwGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YAdF8wrrDFoLzulyAWFVQpQuCZaul1UhN7oj73LTKIU=;
 b=DqJnCOPlD04w6aaVCYSWBiFqxbzy956uESdr5vJv3qEhfsB7k5OPDUaLpA++wzYH/9ND53lTZbR5Qpux+ac5TVOM+il3ELPkp06pVD03lbCDkAeRPHVxDofUelPszlG/qNjAv3LClCPD9ZerwSkJrxobdqImv6hRsfyp/pH1qkBaK8MZ4oxvLVjcMudZmp1Rp/H3RGK9s+LiefwYqgCToOy8P+Jj3Jaga2qr0ZXkWWazmi+oW6wVSVlGRxFP8suNSa1TMbnsJk4UdPpkNky+Xojb/sEktaPLqBd9BwfrlIXSRvGYDOzQEefGITo1CrvmCwBFG9TkDf0PHS/1f+OCCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YAdF8wrrDFoLzulyAWFVQpQuCZaul1UhN7oj73LTKIU=;
 b=eaRq1LGuaOD5+P32R5Z4FwJ5L8iU3gwwNjETfgGC5F5fZeMgepwdSmNCO6YQw2wmsUWXzkAxDYeJAnK1kXFDELOBY2Or5YIU2uUi5OsMvF8Tl/dieRDJBn8RP1lCztKiF1IHFiN0GP57o5QvrtxPBX95feDPcc6x5Zudr+V02yIATyfjkhT57VDhDWa08kVnsFWbHKENlTE9+4gG7uByQ2tg0ZjcsylCAq4Yv2jF7y0/xQg6WkxpSHTKlDOFvmTL2JUsBggvrGrKLPwi3r9pyRLHYoIza8EruG1Ot81+BUAMbxeFEuVwcAvOkrjRWF2v5pJ8k2xfTDO5hyOLvk+t8w==
Received: from BN9PR03CA0323.namprd03.prod.outlook.com (2603:10b6:408:112::28)
 by DS0PR12MB8217.namprd12.prod.outlook.com (2603:10b6:8:f1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:37:33 +0000
Received: from BN7PEPF00000092.namprd03.prod.outlook.com
 (2603:10b6:408:112:cafe::6f) by BN9PR03CA0323.outlook.office365.com
 (2603:10b6:408:112::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 20:37:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BN7PEPF00000092.mail.protection.outlook.com (10.167.245.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:37:32 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:37:08 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 12:37:07 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:37:01 -0800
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
Subject: [PATCH net-next V5 3/7] net/mlx5e: SHAMPO: Flush session on PSP mismatch
Date: Mon, 7 Dec 2026 22:36:10 +0200
Message-ID: <20261207203614.1309090-4-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000092:EE_|DS0PR12MB8217:EE_
X-MS-Office365-Filtering-Correlation-Id: d12a0402-246a-429e-bae4-08df54a1eb42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|7416014|11063799006|261009223027099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261102124527099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZLOQGoa2UZo91JEIKkP9x8hPFUnIDkSmA+iStu94XFj2y5QLInyvJjV6OhDb0RtV1Xn0QnYzF2AendP7r6ihiUZurV0i5jDZVb+z1lRY4X0pbT6yLb81XJIfvSjHhgda2D1Tu2APUGNt1V+ewM2LibeQhdOLn6R2/EZEKOznlMv7CUDelzcnHoZQeqFnde80GJezhSE4KnmU8OJtwpu9mTm/gVuf+Sg3CbXuQ5hZIrwBXwo3trq5esRj/hvumFdDoPaJqWxsuAqPB93au5wPNRkDa5EOfuqqsp44p3ieFirD8tH9lxXHGI3Yo4ZezQ5lQ5x72SFs/D/mzrcTTQFa4tFOtVWQj1AGy3kerHr6pZdEdZCfs73kbCCegt6FuYNs7AgwHpG9SJdu2/9iWEDaRmHjn9nghq+NDTsQ4f9MqtBx9VSRD/JWrD3PKXAdkvX4McK1RWNp+CuhIOG1NEJpYNX55drgWhpR//fT8mvrSO/T8yGCLSbq3j6BrlHDWD8ZOvNDeYJMTAvZhl40Acdjn641znmiCnaF2wtnGT5tM42Z2YHCsPN/gmuN1lRsrGUNHGqlrloymWzw/A56CEb8v1ZRtBTjvAZj3U0gEj6JEg/qYXzZawXUKuvbeZ2oR0M3HXCVDSyWw9CGKLn91p2u7aJaFzmp4kbJ0+NlZ3UA2Tf8egEfO0ZK5ztEbZrhaGw6JGtA5j5qT4yUh9z6oitz0Q==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(7416014)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261102124527099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IHTT/HyisSpvLWGkniIKBYv6pnWuF+zgRbzlVgcYbLsq6nwwK7HYdvmhTBJ2ZqXORl6NhJTQyvPpV5g0+KG67J2oqzQYcuw1fd96HHlzT404guOgLDUsB0tJ80VPt3kkiMSJBQJCzq0RuxB8afXV3m/cFjMgZGavCFu3tcnRiqQUqUeK40g2FmrjAINB+A2qhlYbCQEoQDoqmHeLMwgrkhAkbUe6k3DVgu81zfuKofRlB8svBCT7yco6PKjZjtBH9u2/ul14cNX4AM01ZLFAx3K5SKWMd/xxJV98yBR8TlJJ41ubwvQH0SW8bBjW/5yR9IYcfMfV47tfzdboys6beMJuRk1m3qER6wFzCYNMxvrD1cDjGS81oml+dorjJGCJw+RjQhABwIx7xRdFQewSz8d9yP2410i0v+1xhnCz185xwjABtgzWjPgPMrcu4jK4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:37:32.1333
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d12a0402-246a-429e-bae4-08df54a1eb42
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000092.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8217

From: Cosmin Ratiu <cratiu@nvidia.com>

Flush SHAMPO session on PSP status change (no PSP -> PSP or vice-versa)
or on SPI/version mismatch. HW aggregates by 5-tuple but is unaware of
PSP fields, so sessions must be terminated when security parameters
change to avoid mixing packets from different PSP associations.

The session is also flushed on PSP packets which weren't decapsulated
(PSP headers with extensions), as they can't be merged.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/psp_rxtx.h    | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
index c974cd73644f..a49655d4dae7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp_rxtx.h
@@ -106,8 +106,23 @@ static inline __be32 mlx5e_psp_get_spi(struct mlx5_cqe64 *cqe)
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
+	/* Non-decapsulated packets can't be merged, force a flush. */
+	if (unlikely(!mlx5e_psp_is_decap(cqe)))
+		return false;
+
+	/* No match on security parameters change. */
+	return pse->spi == mlx5e_psp_get_spi(cqe) &&
+		pse->version == mlx5e_psp_get_version(cqe);
 }
 
 bool mlx5e_psp_offload_handle_rx_skb(struct net_device *netdev, struct sk_buff *skb,
-- 
2.44.0

