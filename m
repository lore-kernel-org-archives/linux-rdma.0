Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798458043;
	b=LJ9L8dIJgHD60Qnr8vCxYKzYeXMbQ/2KfhAkON3ZXRCQVS/aMQCANfe7MAQ0nJqNhJe4
	 w4iscFUpSGRJ0hPsxQERLsSVVzBe9uac4MWqo2RwjDvudTi7d9BCrPxeomsN3pDlIHI09
	 Sl4gWv6L1mj7aJX3pGahPAFviFIyjlGLQhbSaXC//1pRMs3fmAMSwyHcfKeVQF2Fua+rf
	 bymL9k99b6BTVa/niJyu+oLBiNmIQI67BfBGT1gYuMz3hWFNx8a2HLQzI/HE2Gr7UqXK+
	 ex8OvKMSBbjUmbNtzvzv1pDeqFVv08oDpGu6rHDb5TM0S90/qZFeWLGqscZwZlnMjtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458043;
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
	bh=Gu9H8nbcu7/ytBg9kKo9QbV1SAVoAsFWWiVCvL13egY=;
	b=zH+tOtsph0K/HnRUAwlTjOn+aq+kcNGZXvli2+Kbtj7otTrnIOy/Jfs1SIyn80O/3Idu
	 A+UYDeCMc4Sgi36yDzjAFBAxKIpFKoonHuan9P52QztYtTYB8wgyfzZLCYT+INKluCooK
	 +YF8Nn9rd6/hky0NgT+dKYXET5hFbT1PTqL8y9hIvPr5PNjynzUQCvjA65uNK6fyqYxRz
	 dvvhyS7hVGe7ln6AuPQ8PU9DhakKrVWnNFVXlaKwiEqkAwD+BwJkUj8oZDYUQoDABn/qK
	 YfVxqDdoe3GTH9KmyJSIYFk9dUPc+o2oFAHclDrK6VEIM6pTeMtEQ/Icek66Z+MYiog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="QRLR/K+W";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.46
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011046.outbound.protection.outlook.com [40.107.208.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72BC606A684;
	Mon, 28 Dec 2026 11:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72BC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QRLR/K+W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eb7U7XfMvtZbj+mBshH5DpZ4AZmbSLo7tEw0NX2l1aumun3CfdyxH9Cgr8RPdHZ485CLDRSP0I2lEOHhlerDVs9RgUhLkAbjO6ODIipYZ1mQF3O9b9GG5Jj1LwVEWJBBOci4e4nSUIoyXSJhrvzurNe0TuK/SDjZWYpRrnR5GX1zu+yDX8c32SK5gDcZ6UIAxrnFlGUumWV+/9b7QPI3C2fq9/gVge+2SPnkPcarHGsfj6lhzgiriL6XmEIUf4xGrRN6d4Ma7VQdk+msIVvTIAJ7GK2Hw5o8Lf2UOf4+kBs1m+oUSagFM3Qpna+SnAzmW637EtjgWzqOHm7gpbFihg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gu9H8nbcu7/ytBg9kKo9QbV1SAVoAsFWWiVCvL13egY=;
 b=FyRVoc28vw/HrVj3dajIfEwwOOYi6JCUa8VFBXXuKEkk7ZEdtFW+5vHX20LxCnYi2l26BZ2YO7ygcYzOjktR0hNjHzy7NYTWoYqjo77pM4JBMKkhXt07vu9n0lUmtnKSxdO4YkoTkgTZC1ekWc+YjUxU6kVCSQ147vweAwfiG6hyo4NLtDdoTYOU+/vRICnttEFj4bA1DkTBrJRhlirEPLKzLw6YkyWKq0NkASxYbdbnHciDS8nuSEJ8pB6KkMzjkqiapdBs2wPeLNHxOI+StZQulSX66CZsV9/4jj2ikDuL+m8uQyj1tkeh7t27SVnh4LswNJ1BqWcNggDt0R34DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gu9H8nbcu7/ytBg9kKo9QbV1SAVoAsFWWiVCvL13egY=;
 b=QRLR/K+WHJbRYFxSHhjzY8oPVRPIvgm+qQGiJGjsioOjyDJHqxxMTjlehHlXDwns7Vo+AS4kVhb+BIyy/go1/0xjz/9oSMXY6XY1uBybtcsuElPpL5aPqdAZBqGAKDHUdhOetXK2Wi5ysKjRDxa94wIAjPA3FdJR7nDxdUwwIaRgCD49jGnMquAQrq0r1hGc9DuUq7DmeZbwkMOsujMtr9iLMyBiVFYiK5AY1hp/5rXgIINKEhVclzt3AFs/+P+rlBaAcFjUlSTCKzBM8V+3erZAiWTwNyLZPdp/7Adrr2j5OsYjLT36S5xVH+7BQGaKM8xDdFrKgvdRngerGbTzqA==
Received: from CH0P223CA0019.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::7)
 by CH3PR12MB8936.namprd12.prod.outlook.com (2603:10b6:610:179::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 11:40:37 +0000
Received: from BL2PEPF000352D2.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::95) by CH0P223CA0019.outlook.office365.com
 (2603:10b6:610:116::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 11:40:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL2PEPF000352D2.mail.protection.outlook.com (10.167.254.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 11:40:35 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:40:21 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 03:40:20 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 03:40:15 -0800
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
Subject: [PATCH net V2 2/2] net/mlx5e: kTLS, Resync TX fully after its WQEs were lost
Date: Mon, 28 Dec 2026 13:39:18 +0200
Message-ID: <20261228113918.1124862-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D2:EE_|CH3PR12MB8936:EE_
X-MS-Office365-Filtering-Correlation-Id: 29e24df7-c844-4853-1341-08df64d7636d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|7416014|261223233116899003|22082099003|18002099003|10067099003|261021133027099003|260925022911599003|260925021911599003|260925021311599003|261021135927099003|261022105027099003|261022075727099003|261009223027099003|261022113327099003|261021121427099003|261021130227099003|261022115727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|261102123227099003|261021123027099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	EULIDFapETX/v/RBFBbGqSbKqN9wMDSy2BWynng+wgDKlOBfgA8cNEjGCaiwOeKhKkTIkeVUmAhLIJWKdSLhR7RlzeznYWXgeUc3f5Xkkvxv6oFJXCx3w6tB/2KKSHBxfq+fqQ9aVTTJd3yfEA4mrwt8rjxEflAPEhGvDSx2GfYwpKgpHug4P6yL+xmRFgLYzVTp2JwyO3v5fpFMyw9anLdcp6AtdNLbX/dV6mbW/mF+0JTXoG5JL9vxST+2Qp89LLn+We07d3gTmZ43Qq3HmivXCENO+fRhliMIm6n0NpLkFQGW39zosw4LgrlUmU1ewN8CCkV5YoTaagQSbyvH50CiH2nZSVfhtE9WUHGt4zt0BUVcM3LPrDRxKisVyKLDcROAlOTJJIUwzuA3bDsBqOca4eEhPUQz5olSQS+wqLSXu+1iTa2llanz8+QTTF20TBrXjfCqDSaOVgHRgPW1wNnLZYtt3jxMZKEQeEhV89Cfw2GJxDRVIWsr9ma3sqfnruE9net5JrlC6Bq9iWnadfAbh2E/ovdb/Yemb5MQz7ba845/k36UMz/CnD4715GVhyZEEZiqiAzydjuBsD+bpTy18uodzs2Z8N2/I4/LYq0SfcxTcojyz8hGxw2rVAHLMGUYLx9ZvV7lghRh7ZD0HsadqbljEQzkXTiGYBKqjzrEQtqJMgvIlm1xr1nqEzeWnnBO8T+LlStMc2K4LXbqlQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(7416014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021133027099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021135927099003)(261022105027099003)(261022075727099003)(261009223027099003)(261022113327099003)(261021121427099003)(261021130227099003)(261022115727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(261102123227099003)(261021123027099003)(6133799003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WvHPMMhtLN2uLTJYeZcgTPZDe6ehL499QMyEnEaEj4Z24EbXdIHsxCh4YsD6iS7gMd0U75lakkf6dZ5SN3uYYp3LQIo+X1Z9W9Eqxxs4adnEz5Ll39/0IVMBv5L5LLonNRIYR4k5DmaY1yxfSVxAlTO1V9XqlVauk7+jDrU6kbSdl3roWxKZe7HnDUJ51Xyw9uUUUdkXceCKKpfCqVnBhLh2MzOOoaAhGoyaBT5Fxisd9+G+CnAzkf3XBbaHSfxWADPBJZDPHc+pebYSLT8btQ27S9imeDogd0Yld3Xx+qZRJAqKtdYBJUc6OONjBFkEOQGppPcqDoWvzLU5mAJxcCuBb5JezgZ2aA6WAd4OJsXeVCFTdcUxvJOCbZcP7EBwDpx07EJV/9VZefR1r7SoDs1LtHIuc8i2dnM7Agw+/iRFUMFbOOIw+V4Oste52+5I
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:40:35.6962
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 29e24df7-c844-4853-1341-08df64d7636d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8936

The driver tracks the TIS state of a kTLS TX connection in software,
assuming that the WQEs it posts execute. They don't when the skb is
dropped after they were posted, when an SQ error flushes them, or when
the SQ is closed with them pending. The next skb is then not resynced,
and is encrypted with a stale record state, or with the previous
user's DEK if the first static params of a pooled TIS were lost.

Mark the connection when its WQEs are lost: on drop, on an error CQE,
and when its SQ is freed. The next skb resyncs it fully, posting the
static params even if rec_seq matches.

Reproduced on ConnectX-6 Dx by failing the SEND DMA mapping of kTLS
skbs: 2186 of 2217 connections failed decryption. With this patch, none
did.

Fixes: d2ead1f360e8 ("net/mlx5e: Add kTLS TX HW offload support")
Reported-by: Rishikesh Jethwani <rjethwani@everpuredata.com>
Closes: https://lore.kernel.org/netdev/CAKaoeS1hj9XuM7ojLBCjGA=EXc2M-b+eRjC2Sk=8L_8XYeJ18w@mail.gmail.com/
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/ktls_tx.c     | 65 +++++++++++++++----
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   | 15 +++++
 .../net/ethernet/mellanox/mlx5/core/en_tx.c   | 12 +++-
 3 files changed, 77 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
index 9b97b06ebe37..2f61a7a3097d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
@@ -87,11 +87,17 @@ static int mlx5e_ktls_destroy_tis_cb(struct mlx5_core_dev *mdev, u32 tisn,
 				out, outlen, callback, context);
 }
 
+/* Bits of mlx5e_ktls_offload_context_tx flags */
+enum {
+	MLX5E_KTLS_TX_RESYNC, /* WQEs lost, see mlx5e_ktls_tx_handle_lost() */
+};
+
 struct mlx5e_ktls_offload_context_tx {
 	/* fast path */
 	u32 expected_seq;
 	u32 tisn;
 	bool ctx_post_pending;
+	unsigned long flags; /* MLX5E_KTLS_TX_* */
 	/* control / resync */
 	struct list_head list_node; /* member of the pool */
 	union mlx5e_crypto_info crypto_info;
@@ -498,6 +504,7 @@ int mlx5e_ktls_add_tx(struct net_device *netdev, struct sock *sk,
 	mlx5e_set_ktls_tx_priv_ctx(tls_ctx, priv_tx);
 
 	priv_tx->ctx_post_pending = true;
+	priv_tx->flags = 0;
 	atomic64_inc(&priv_tx->sw_stats->tx_tls_ctx);
 
 	return 0;
@@ -676,7 +683,7 @@ tx_sync_info_get(struct mlx5e_ktls_offload_context_tx *priv_tx,
 static void
 tx_post_resync_params(struct mlx5e_txqsq *sq,
 		      struct mlx5e_ktls_offload_context_tx *priv_tx,
-		      u64 rcd_sn)
+		      u64 rcd_sn, bool force_static)
 {
 	__be64 rn_be = cpu_to_be64(rcd_sn);
 	bool skip_static_post;
@@ -704,7 +711,8 @@ tx_post_resync_params(struct mlx5e_txqsq *sq,
 		return;
 	}
 
-	skip_static_post = !memcmp(rec_seq, &rn_be, rec_seq_sz);
+	skip_static_post = !force_static &&
+			   !memcmp(rec_seq, &rn_be, rec_seq_sz);
 	if (!skip_static_post)
 		memcpy(rec_seq, &rn_be, rec_seq_sz);
 
@@ -769,10 +777,10 @@ void mlx5e_ktls_tx_handle_resync_dump_comp(struct mlx5e_txqsq *sq,
 }
 
 static enum mlx5e_ktls_sync_retval
-mlx5e_ktls_tx_handle_ooo(struct mlx5e_ktls_offload_context_tx *priv_tx,
-			 struct mlx5e_txqsq *sq,
-			 int datalen,
-			 u32 seq)
+mlx5e_ktls_tx_resync(struct mlx5e_ktls_offload_context_tx *priv_tx,
+		     struct mlx5e_txqsq *sq,
+		     int datalen,
+		     u32 seq, bool force_static)
 {
 	enum mlx5e_ktls_sync_retval ret;
 	struct tx_sync_info info = {};
@@ -786,7 +794,7 @@ mlx5e_ktls_tx_handle_ooo(struct mlx5e_ktls_offload_context_tx *priv_tx,
 		 */
 		return ret;
 
-	tx_post_resync_params(sq, priv_tx, info.rcd_sn);
+	tx_post_resync_params(sq, priv_tx, info.rcd_sn, force_static);
 
 	for (i = 0; i < info.nr_frags; i++) {
 		unsigned int orig_fsz, frag_offset = 0, n = 0;
@@ -840,6 +848,22 @@ void mlx5e_ktls_tx_hold_skb(struct mlx5e_txqsq *sq, struct sk_buff *skb)
 	mlx5e_post_nop(&sq->wq, sq->sqn, &sq->pc);
 }
 
+/* The skb's WQEs were not executed: resync fully on the next skb. */
+void mlx5e_ktls_tx_handle_lost(struct mlx5e_txqsq *sq, struct sk_buff *skb)
+{
+	struct mlx5e_ktls_offload_context_tx *priv_tx;
+	struct tls_context *tls_ctx;
+
+	/* The skb holds the socket; tls_device_down() waits for RCU readers. */
+	tls_ctx = tls_get_ctx(skb->sk);
+	rcu_read_lock();
+	if (rcu_dereference(tls_ctx->netdev) == sq->netdev) {
+		priv_tx = mlx5e_get_ktls_tx_priv_ctx(tls_ctx);
+		set_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
+	}
+	rcu_read_unlock();
+}
+
 bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 			      struct sk_buff *skb,
 			      struct mlx5e_accel_tx_tls_state *state)
@@ -848,6 +872,7 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 	struct mlx5e_sq_stats *stats = sq->stats;
 	struct net_device *tls_netdev;
 	struct tls_context *tls_ctx;
+	bool ooo, resync;
 	int datalen;
 	u32 seq;
 
@@ -872,24 +897,35 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 		mlx5e_ktls_tx_post_param_wqes(sq, priv_tx, false, false);
 
 	seq = ntohl(tcp_hdr(skb)->seq);
-	if (unlikely(priv_tx->expected_seq != seq)) {
+	ooo = priv_tx->expected_seq != seq;
+	/* A loss reported during the resync marks it again. */
+	resync = test_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags) &&
+		 test_and_clear_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
+	if (unlikely(ooo || resync)) {
 		enum mlx5e_ktls_sync_retval ret =
-			mlx5e_ktls_tx_handle_ooo(priv_tx, sq, datalen, seq);
+			mlx5e_ktls_tx_resync(priv_tx, sq, datalen, seq,
+					     resync);
 
-		stats->tls_ooo++;
+		if (ooo)
+			stats->tls_ooo++;
 
 		switch (ret) {
 		case MLX5E_KTLS_SYNC_DONE:
 			break;
 		case MLX5E_KTLS_SYNC_SKIP_NO_DATA:
 			stats->tls_skip_no_sync_data++;
-			if (likely(!skb->decrypted))
+			if (likely(!skb->decrypted)) {
+				/* Nothing was posted, keep the mark. */
+				if (resync)
+					set_bit(MLX5E_KTLS_TX_RESYNC,
+						&priv_tx->flags);
 				goto out;
+			}
 			WARN_ON_ONCE(1);
-			goto err_out;
+			goto err_lost;
 		case MLX5E_KTLS_SYNC_FAIL:
 			stats->tls_drop_no_sync_data++;
-			goto err_out;
+			goto err_lost;
 		}
 	}
 
@@ -903,6 +939,9 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 out:
 	return true;
 
+err_lost:
+	/* Resync params may have moved the TIS state to the dropped skb. */
+	set_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
 err_out:
 	/* Parameter and DUMP WQEs may have been posted for the skb. */
 	mlx5e_ktls_tx_hold_skb(sq, skb);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
index 29175f52b1bb..9901438660c9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
@@ -30,6 +30,15 @@ void mlx5e_ktls_handle_get_psv_completion(struct mlx5e_icosq_wqe_info *wi,
 void mlx5e_ktls_tx_handle_resync_dump_comp(struct mlx5e_txqsq *sq,
 					   struct mlx5e_tx_wqe_info *wi,
 					   u32 *dma_fifo_cc);
+void mlx5e_ktls_tx_handle_lost(struct mlx5e_txqsq *sq, struct sk_buff *skb);
+
+/* The WQEs posted for the skb may have not been executed. */
+static inline void
+mlx5e_ktls_tx_try_handle_lost(struct mlx5e_txqsq *sq, struct sk_buff *skb)
+{
+	if (tls_is_skb_tx_device_offloaded(skb))
+		mlx5e_ktls_tx_handle_lost(sq, skb);
+}
 
 void
 mlx5e_ktls_rx_resync_async_request_cancel(struct mlx5e_icosq_wqe_info *wi);
@@ -88,6 +97,12 @@ mlx5e_ktls_tx_try_handle_resync_dump_comp(struct mlx5e_txqsq *sq,
 static inline void
 mlx5e_ktls_tx_hold_skb(struct mlx5e_txqsq *sq, struct sk_buff *skb) {}
 
+static inline void
+mlx5e_ktls_tx_handle_lost(struct mlx5e_txqsq *sq, struct sk_buff *skb) {}
+
+static inline void
+mlx5e_ktls_tx_try_handle_lost(struct mlx5e_txqsq *sq, struct sk_buff *skb) {}
+
 static inline bool
 mlx5e_ktls_rx_handle_resync_list(struct mlx5e_icosq *sq, int budget)
 {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
index 502fde064dbc..f9ed253183f4 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
@@ -376,6 +376,7 @@ static void mlx5e_tx_drop(struct mlx5e_txqsq *sq, struct sk_buff *skb)
 	if (IS_ENABLED(CONFIG_MLX5_EN_TLS) &&
 	    tls_is_skb_tx_device_offloaded(skb)) {
 		/* kTLS WQEs may have been posted for the skb. */
+		mlx5e_ktls_tx_handle_lost(sq, skb);
 		mlx5e_ktls_tx_hold_skb(sq, skb);
 	} else {
 		dev_kfree_skb_any(skb);
@@ -809,13 +810,14 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq, int napi_budget)
 	i = 0;
 	do {
 		struct mlx5e_tx_wqe_info *wi;
+		bool last_wqe, err_cqe;
 		u16 wqe_counter;
-		bool last_wqe;
 		u16 ci;
 
 		mlx5_cqwq_pop(&cq->wq);
 
 		wqe_counter = be16_to_cpu(cqe->wqe_counter);
+		err_cqe = get_cqe_opcode(cqe) == MLX5_CQE_REQ_ERR;
 
 		do {
 			last_wqe = (sqcc == wqe_counter);
@@ -826,6 +828,10 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq, int napi_budget)
 			sqcc += wi->num_wqebbs;
 
 			if (likely(wi->skb)) {
+				if (unlikely(err_cqe))
+					mlx5e_ktls_tx_try_handle_lost(sq,
+								      wi->skb);
+
 				if (unlikely(!wi->num_bytes)) {
 					/* Held by mlx5e_ktls_tx_hold_skb() */
 					dev_kfree_skb_any(wi->skb);
@@ -853,7 +859,7 @@ static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq, int napi_budget)
 			}
 		} while (!last_wqe);
 
-		if (unlikely(get_cqe_opcode(cqe) == MLX5_CQE_REQ_ERR)) {
+		if (unlikely(err_cqe)) {
 			/* A drained SQ gets closed, not recovered. */
 			if (test_bit(MLX5E_SQ_STATE_ENABLED, &sq->state) &&
 			    !test_and_set_bit(MLX5E_SQ_STATE_RECOVERING,
@@ -935,6 +941,8 @@ void mlx5e_free_txqsq_descs(struct mlx5e_txqsq *sq)
 		sqcc += wi->num_wqebbs;
 
 		if (likely(wi->skb)) {
+			/* Destroyed with the SQ, not executed. */
+			mlx5e_ktls_tx_try_handle_lost(sq, wi->skb);
 			mlx5e_tx_wi_dma_unmap(sq, wi, &dma_fifo_cc);
 			dev_kfree_skb_any(wi->skb);
 
-- 
2.44.0

