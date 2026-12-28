Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798458033;
	b=eGLOU9zL3GtJPd3y5VEEi7QhZkMUqGcM9kwvyVFWG3Pe/aeMZPof8JDj12lNuf3y3py9
	 MFxIk4mS2tNX4LselVwHebnj/xefD59QBbyFHYzCgEEUblrJsQlQnYFpKOUate6LBkGGl
	 9Ep64c9VzeqwkfJUMATsTqaUFNOZKi9xNDqwj0SuzWkkGpiaViSJJXMZTWMY53XZdvdO/
	 YHyUd5rPlEiydRoWILlp1jVlrrecygzEMMVQKyDq1swBAnxsjdAy0p0JrFTiu+rvC+jfm
	 ziDxVEUXKq6/OmpraTv9o8eQ/VI+pDCiDlND1VrgMOttfVa+h1c3OG3spnn9WyzdP1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458033;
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
	bh=+9H3yQ8/f86hhbpMq4qzesn2Th09PDN7J/8Kdwu5iNo=;
	b=Kbo3HB3O9Qq5Ryrrhvb6qLHSxFqju01jv9Elw+1pSq03xhmwkqEZOU7sfdJMPdrizBYz
	 P3nBHZvj8oD5IBk0wMcQDXx5CsLFwIc8aRCrHxmQ5vD0dcfhudrX4IBpbHjcNGz/dAoOP
	 iyXsff697cB4pp1oXl+XAAxcp63SC5em0LjYXTHo7D6OsMXwwy/b7h233GY2q5rfyKAXC
	 fKh5IxOg7YQdqA5eS79RXLUdowPfFtpNxUoHizITNdoabxy6fzv1X6NRSyMC/iJ3fN7yM
	 uzpyXgeTQsMjNMECtYOoiHEPe49/IcDb/L9eYkE4wUFRFQUkgk421vgNT2HcLiw0iQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=od6gkw2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.5
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012005.outbound.protection.outlook.com [40.93.195.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E5C606A685;
	Mon, 28 Dec 2026 11:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E5C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=od6gkw2E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fi3gqc+70uBsYAHywVy8prHMOMiQcNzPdBodU8la7dVi8aKfx9DxEStxeAGlagm6sM4kGDUe60vcLIRQiVjWcwpIpp9S1C3aa5SKI683pg61njC1ZvmjxEb6OQnNdIb6Gdd4TKQsJ/c0GNQFMmVfUIMwg1rpEg+D41AhuOfob4SZUPK5bi7mnH8iGMj83kup+P5zfgvMbdZiZ+Ayu8aVDp2qUSHrflMD/pB1Ep8Xy1cGzt8OoEAaP4E7EPoV9OUJlaEvBW4YSMcYCISndDQe9JUhUt41eqhf166ZAnpY2y5VedWp8rbL5HwrsZraosfethQgvZGQM8AjIJPVZHT00w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+9H3yQ8/f86hhbpMq4qzesn2Th09PDN7J/8Kdwu5iNo=;
 b=pG56rGzVMB0RNQIL+KzAxkvDRDzYCKThHE/qLo3S/DROblUJmo6tcXMKxFRITEEHb5erkEieqEeDzRts6+c7P5rQoYlNCF4vOunWmXaCpueyjEjH9mz6QYdtGUyZiRro+VC76lqaqBl3/v4pbReZ3JkSFDXnpRi6GHyO8I0uOsxIDHKjPPcItQJU+5Se6/mL9hwzmZ4j3nxruvF6AI9LDXWCCh39G1ofnBubtZQmiiMrQVwmQ7UoV8cGF4gPqGEvKSE9X+RXhKD1UetrNxakJEL0R/fN97RLfCyTnAjoH7cyaBEIINOzJeizhs7AmYl6haHkuu/bZH7uXu21fhM4tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+9H3yQ8/f86hhbpMq4qzesn2Th09PDN7J/8Kdwu5iNo=;
 b=od6gkw2EAejEnGa4iO80sAzNCn3zz3lqiL0djwDtq65+4MTJ4OkR4neXe9GDiKi2Tb2Cp4pl6DCPDFcVW+2YNcqSVHug4udA8OdwQDJonQk7wBM0W6ooXNPd4JJNyq55B+DgVNAMSCy/xT+iy/wvQ8ivhaOLKt5HmFrrPNIxXHfUAuUGxlX1lrUKwcaqaUvBBGZUKJ74nkHiYrZeSwPnYg/nif2Y/ftVWghM2TxBG3Y78WJoBEZw3ayY6Dl9wEeVwVSnyaxvzM5uf10r3X4eyB+FQTkdBBFKuk4P6kzFqgbVEV6q00KBRLpKuTvn+J/eelhgLqoWsb+GLe/9yacNSw==
Received: from LV3P220CA0080.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c0::15)
 by IA1PR12MB8224.namprd12.prod.outlook.com (2603:10b6:208:3f9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:40:29 +0000
Received: from BL2PEPF000352D5.namprd02.prod.outlook.com
 (2603:10b6:408:2c0:cafe::3d) by LV3P220CA0080.outlook.office365.com
 (2603:10b6:408:2c0::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 11:40:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL2PEPF000352D5.mail.protection.outlook.com (10.167.254.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:40:28 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:40:15 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:40:14 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:40:09 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Boris Pismenny <borisp@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Eran Ben Elisha <eranbe@mellanox.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Rishikesh Jethwani <rjethwani@everpuredata.com>, "Saeed
 Mahameed" <saeedm@mellanox.com>, Saeed Mahameed <saeedm@nvidia.com>, "Shahar
 Shitrit" <shshitrit@nvidia.com>, Tariq Toukan <tariqt@mellanox.com>, "Tariq
 Toukan" <tariqt@nvidia.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net V2 1/2] net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete
Date: Mon, 28 Dec 2026 13:39:17 +0200
Message-ID: <20261228113918.1124862-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261228113918.1124862-1-tariqt@nvidia.com>
References: <20261228113918.1124862-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D5:EE_|IA1PR12MB8224:EE_
X-MS-Office365-Filtering-Correlation-Id: e9c20219-6477-4aaa-cf85-08df64d75f5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	F+eOQr0nYDVWgG+kBcozU4knRj8HgcW/kWD8W8SZR2NmZqSbB86XCL5u21Oh7Vkcq/jTA0yO7LWrXgP7iVur2z8MiKNCfVJr7+G6+qZWqjwxM0Ildqox5jwbrTkmkcOkv4Qqsx+WC+KTTUcio0KVNEIt9Dyz5QMHp7vaf0L3BFPPMP765F4Wts+YNjGQKmo61Q/kdmv1lAu7u3aNhsTWH7cjVHUJnjr0EHy8l4wk1+I3KwWMiCtlNMTdzEwrhuSp6jlbqYJauV46xxlCtiiQdre0875aAfxXmi/JEjNbFtV0iIZtk58x/MIllPiHjK0oGNxq6Rh5orcwM3YMsSwvu/BmqVG6K+Noi6jpCt8KmSt0u9UFgt8bza9EXEiBXASfxFTxz7lyvsTWiaZAH6/tboos82sllHBCjh1FF4T1w+kPFKGoEk4Gw/4tGhRsJrZ42QN9BI7Wx46Sy09265WQ1yq/rQEKjWltGRuB4XlkBDaaE9hBIv9bNchKBfbNBcbF1zOiyJzJQrOoU4yqo/m8Pibt9bGkLr7XMV3j8RBhTE4LCF3a7J5UHvS9sPZWK6sXoV39NjYqVlBVWfDnp1a/trRBOMeTP1zgaghlSEiAh5WcHH0rlPaahaq0Wfm0NrUxxnJPFw9/57h/DH0qyv93oo3O1QRB9sd3gFpv2QPvjngQ5YNbINZNiLQ5ClWhQPxKmEWDIUpBICVuQg8t+rJOfQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NPK/Yf2AyfdrFSXCoz3n5+5ngICgbQUZt1rlo1DYu6882OdrP4SiX9mvKnfIkGlG4fwswcWyZXIwbSRsPyEj1ranT7cw0N24TfES8p6eTqEHEoBzQyExU+b3RFdkCF5fzWTLdzsCWcb2DVHQVnn8YG+UNcXMNiWw0LMcdO4cm6zDZF2W4TUbeOH9VgHx/6SYnJTKoVrv6X0tNBN3eNKTMsLV0U5ZPADEu7+jBT7Q1aYXyQlww85Ej2oLIw207m+RzYPugdzAvqWIGsrmrK8/Oh438uQCabK+51oT5tp7bg4HflF2+k0s0frtZeaTw0ojTw8XlDEQHWNrNDUSaHb4c5/PsyB9A13O8yARx4OXWcdQjkYiD0+KvQ78gm2urr3cmf5gioX+GjpKSrfgdkxfq/mX2Q6V2s4bSVTHk/V1rvQQhqxNSn33IS1t+3qiJu5c
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:40:28.8961
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9c20219-6477-4aaa-cf85-08df64d75f5e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D5.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8224

mlx5e_ktls_del_tx() releases the TIS and DEK right away. It relies on
the socket being destructed only after all its skbs completed, and with
them the WQEs posted ahead of them.

An skb dropped after kTLS WQEs were posted for it breaks this: freeing
it can let the socket go while those WQEs are pending, so the TIS can be
reused, or the DEK destroyed, before they execute.

Hold such an skb on a NOP posted after these WQEs, and free it on the
NOP's completion. The flush that follows a dropped skb rings its
doorbell.

Reproduced on ConnectX-6 Dx by failing the SEND DMA mapping of kTLS
skbs: 32 TX contexts were released with WQEs pending in 60 seconds.
With this patch, none were.

Fixes: d2ead1f360e8 ("net/mlx5e: Add kTLS TX HW offload support")
Link: https://lore.kernel.org/netdev/20261022181751.1349984-1-rjethwani@purestorage.com/
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/ktls_tx.c     | 17 ++++++++++-
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   |  4 +++
 .../net/ethernet/mellanox/mlx5/core/en_tx.c   | 29 +++++++++++++++----
 3 files changed, 43 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
index 29769fc99c4b..9b97b06ebe37 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
@@ -826,6 +826,20 @@ mlx5e_ktls_tx_handle_ooo(struct mlx5e_ktls_offload_context_tx *priv_tx,
 	return MLX5E_KTLS_SYNC_FAIL;
 }
 
+void mlx5e_ktls_tx_hold_skb(struct mlx5e_txqsq *sq, struct sk_buff *skb)
+{
+	u16 pi;
+
+	mlx5e_tx_mpwqe_ensure_complete(sq);
+
+	pi = mlx5_wq_cyc_ctr2ix(&sq->wq, sq->pc);
+	sq->db.wqe_info[pi] = (struct mlx5e_tx_wqe_info) {
+		.skb = skb,
+		.num_wqebbs = 1,
+	};
+	mlx5e_post_nop(&sq->wq, sq->sqn, &sq->pc);
+}
+
 bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 			      struct sk_buff *skb,
 			      struct mlx5e_accel_tx_tls_state *state)
@@ -890,7 +904,8 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 	return true;
 
 err_out:
-	dev_kfree_skb_any(skb);
+	/* Parameter and DUMP WQEs may have been posted for the skb. */
+	mlx5e_ktls_tx_hold_skb(sq, skb);
 	return false;
 }
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
index 20e5dc6a718e..29175f52b1bb 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
@@ -19,6 +19,7 @@ u16 mlx5e_ktls_get_stop_room(struct mlx5_core_dev *mdev, struct mlx5e_params *pa
 bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 			      struct sk_buff *skb,
 			      struct mlx5e_accel_tx_tls_state *state);
+void mlx5e_ktls_tx_hold_skb(struct mlx5e_txqsq *sq, struct sk_buff *skb);
 void mlx5e_ktls_handle_rx_skb(struct mlx5e_rq *rq, struct sk_buff *skb,
 			      struct mlx5_cqe64 *cqe, u32 *cqe_bcnt);
 
@@ -84,6 +85,9 @@ mlx5e_ktls_tx_try_handle_resync_dump_comp(struct mlx5e_txqsq *sq,
 	return false;
 }
 
+static inline void
+mlx5e_ktls_tx_hold_skb(struct mlx5e_txqsq *sq, struct sk_buff *skb) {}
+
 static inline bool
 mlx5e_ktls_rx_handle_resync_list(struct mlx5e_icosq *sq, int budget)
 {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
index bf433401ee6c..502fde064dbc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
@@ -369,6 +369,21 @@ static void mlx5e_tx_flush(struct mlx5e_txqsq *sq)
 	mlx5e_notify_hw(&sq->wq, sq->pc, sq->uar_map, &wqe->ctrl);
 }
 
+static void mlx5e_tx_drop(struct mlx5e_txqsq *sq, struct sk_buff *skb)
+{
+	sq->stats->dropped++;
+
+	if (IS_ENABLED(CONFIG_MLX5_EN_TLS) &&
+	    tls_is_skb_tx_device_offloaded(skb)) {
+		/* kTLS WQEs may have been posted for the skb. */
+		mlx5e_ktls_tx_hold_skb(sq, skb);
+	} else {
+		dev_kfree_skb_any(skb);
+	}
+
+	mlx5e_tx_flush(sq);
+}
+
 static inline void
 mlx5e_txwqe_complete(struct mlx5e_txqsq *sq, struct sk_buff *skb,
 		     const struct mlx5e_tx_attr *attr,
@@ -471,9 +486,7 @@ mlx5e_sq_xmit_wqe(struct mlx5e_txqsq *sq, struct sk_buff *skb,
 	return;
 
 err_drop:
-	stats->dropped++;
-	dev_kfree_skb_any(skb);
-	mlx5e_tx_flush(sq);
+	mlx5e_tx_drop(sq, skb);
 }
 
 static bool mlx5e_tx_skb_supports_mpwqe(struct sk_buff *skb, struct mlx5e_tx_attr *attr)
@@ -613,9 +626,7 @@ mlx5e_sq_xmit_mpwqe(struct mlx5e_txqsq *sq, struct sk_buff *skb,
 	return;
 
 err_unmap:
-	sq->stats->dropped++;
-	dev_kfree_skb_any(skb);
-	mlx5e_tx_flush(sq);
+	mlx5e_tx_drop(sq, skb);
 }
 
 void mlx5e_tx_mpwqe_ensure_complete(struct mlx5e_txqsq *sq)
@@ -815,6 +826,12 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq, int napi_budget)
 			sqcc += wi->num_wqebbs;
 
 			if (likely(wi->skb)) {
+				if (unlikely(!wi->num_bytes)) {
+					/* Held by mlx5e_ktls_tx_hold_skb() */
+					dev_kfree_skb_any(wi->skb);
+					continue;
+				}
+
 				mlx5e_tx_wi_dma_unmap(sq, wi, &dma_fifo_cc);
 				mlx5e_consume_skb(sq, wi->skb, cqe, napi_budget);
 
-- 
2.44.0

