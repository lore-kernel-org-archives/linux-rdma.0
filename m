Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798657426;
	b=YtRt9UPVpO7PRPhu5/WBgih65BwdjnA8Ma7O3CFXbNIqzUxWhJ7YLTZsZZd25i3lJ9In
	 BTlM/kithfSa2p3Zx0+N8V603oxnr8I60N/5DlXjyxORsUALTqfEaTcqjJ1uCJ+KMcF6s
	 KFI/bNNBhYVXP/b6CtftzXdQTb1L/eX3HWZHEavhxRTPk/ZyvI13882HT2Z8tUF8/FxdI
	 uKWgu5qpKVFKOY0g70ejy+GjulY+b43ktsnY3xU5IaVas+84vn5OOQfY49KXSAcgbcL6z
	 NWvnn0xlqHo8Bw5QTCi5HRHYt87mYg9MOYv3WakgL86KU1iC4sDd2Gv6U6NftERxBPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657426;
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
	bh=jGDa3FyQcffV6YzZoKSV3PZzS5pMOnhl3iOx4fGBhOs=;
	b=uc2ioGCJgWWlqBJdieP3cj2zbmjOPHAEHlogTJBRzTs2CNkJT8L1Psfxww5PqoQLZWQS
	 nCCTnx/A8b9cTY4vCr/xhEp8McmFDklgp74kFHKCrHb+JUPhSwkd7oRmPFAFEFUDIINhW
	 M2IcXL3++qCwwHbrcvugf4j5OX2YxkVmosSokR7sVqlL3aJ19uPRj8VnTLdM7K52TQYEP
	 g3WN+DOcDOmK1Ss45TfSaHNa4wPO51Fe9dQuDRouCuL0o10NxsnVZWi8thmZb+5NgN0wd
	 JTvf7muH7u7DObzAT8Zu033ZunGj02i1PC2tB0fuRRhAtKF2GahPF0EWVVT3OHAT/3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ega6c+TH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.29
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011029.outbound.protection.outlook.com [40.107.208.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBA1606A685;
	Wed, 30 Dec 2026 19:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBA1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ega6c+TH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M6KxsY/5PE+RPGNDL+J2/I4T8fOVPrcGyG1jMVEbWGrCrMTM0Ft4DXTKtZmV/NRZV8ALsWcwMPxrZinLGgPOdHmer+Xk2/KIjRoPTy93tmeMAiZimoD3q1hmvldurFfP9NkKDc6N7q7xTD7YQIMpzos9Xh0b+4N6RerrkgCGXFtLHmh/pqkuxE9BJsnYOuIZ/5KRjchbT4O4E6BnGO3wM+P4WEqyP3AzAngcChIM0mRUxmwLRhpvScvM983G9cOiyFHL4wn5hqRWVnhg3CjA/GExSttAOiMzzWBLyrGvup5Cl/koXBuSwiCurIdpiV0bqPzicb4bzV+1rv7hkwkUzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jGDa3FyQcffV6YzZoKSV3PZzS5pMOnhl3iOx4fGBhOs=;
 b=dux5Ms2Y0gB3hMtfALDcmn4SXKPFJa8JMh6tR5ySnrKfHxDenSS8Lajc3Bw9uC6532yR+afjY8ngZuT5dsvpRCQfscn5nt7SF7P2nJaZJlRttHeD7DXw1+vVPxc9QFjCt91jGAy+Y/IoO9W6bO6iWLXTTHl0Z7X0iV1ZNh2s3jex7hPVvnhXXEKgraQFF+qqRLJAVLhDW/bpw+oU9xF+zDbAVMvkLDk0S54zuChmInITku4ijZLfg/42H7sDmbaBNfsSxa1w3142f6usj7uSAc9uWV/Z7CfD1jrt2PUsxsTl9w2QDUkda8fCU9ddbp7JKcsdKWkGUfTM+fVSpwimeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jGDa3FyQcffV6YzZoKSV3PZzS5pMOnhl3iOx4fGBhOs=;
 b=Ega6c+THXC6k/JITljoiBEN792j+HgKEvUVQ+9b7FyQX1m4MR+PodQv1cNsb+aUPhXnhFmtBenLOSbvF7WMczjtXa330Oy3KeuQomWMvdQK8p3bw7GTNzKxvrTrK8pcChxnSesfR9MeWWHyeTPcYkZ2I38+lQxSv2tq8rQgriPIVZoMw86CuCkiegSDgtALW1y/ZGmkOh+S4LSYQa3y5SC0NMkr9YV1RB4aEUfreIK8c20FAAayh4UHsMYZ0ZiEvqxzkbNF/GonIIqqFK/teFvzb5byQ4h6i+D6L1Cwmn2pfrmpUFH0shKZnwdp8GeyyX22PFhZrBKLADz0f3D4g8Q==
Received: from BL1PR13CA0305.namprd13.prod.outlook.com (2603:10b6:208:2c1::10)
 by DS5PR12MB106944.namprd12.prod.outlook.com (2603:10b6:8:47c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 19:03:39 +0000
Received: from BL4PEPF000003F2.namprd04.prod.outlook.com
 (2603:10b6:208:2c1:cafe::83) by BL1PR13CA0305.outlook.office365.com
 (2603:10b6:208:2c1::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Wed, 30
 Dec 2026 19:03:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL4PEPF000003F2.mail.protection.outlook.com (10.167.249.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 19:03:39 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 11:03:20 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 11:03:19 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 11:03:14 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Eran Ben Elisha <eranbe@mellanox.com>,
	Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, "Rishikesh
 Jethwani" <rjethwani@everpuredata.com>, Saeed Mahameed <saeedm@mellanox.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Shahar Shitrit <shshitrit@nvidia.com>,
	Tariq Toukan <tariqt@mellanox.com>, Tariq Toukan <tariqt@nvidia.com>,
	"William Tu" <witu@nvidia.com>
Subject: [PATCH net V3 2/2] net/mlx5e: kTLS, Resync TX fully after its WQEs were lost
Date: Wed, 30 Dec 2026 21:02:46 +0200
Message-ID: <20261230190246.2054998-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261230190246.2054998-1-tariqt@nvidia.com>
References: <20261230190246.2054998-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F2:EE_|DS5PR12MB106944:EE_
X-MS-Office365-Filtering-Correlation-Id: c4585705-b4b3-4bd1-c036-08df66a79d5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|7416014|36860700016|23010399003|1800799024|11063799006|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026130827099003|261026121527099003|261102123227099003|261028144727099003|261021135927099003|261022115727099003|261022075727099003|261022113327099003|261009223027099003|261021133027099003|261022105027099003|261021130227099003|261026135527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IRblEK2YLA0bF58sjYYqtM6KNOxqEkONgSRgOZ7AgPaeGaAHBWeLvEoH+JDLywLv/rpZHyyBcD9a8JYz7eZMISMKWxHFWQy+t3KPa4Zl8PzTc8+BhUWvt2hinMe1Yq/AiPm6RI5u9WgDET1Dq3FS5bPLwRrYyp6ixM3M5pfylbb4JWSzIi7OfRmDUFpwwkIb53sEpq0s2bkX/Ek10KyiSnGGdp9Dg4v9XfHLJIARKmKNhxuhtZVE6HVBssNEuWqO0lFbB5A4WrDC2QcS2Gd5xeAh1MkqtlVItMveteqvwkfBsb3B0ZMUIfzKWs+Ixq+Sdq8vLmpZkZ91ZQqn6GDZdu1aqJNtMnPAn3lL7g+H71IpqKeplhQ0zZFeFTyl+yXE9ZLuDLB41YvXCjoHoKVTxbAvgtPfFunY3f1dbIx2aHzKRpUvNZBzKRBBoCV6nYM2L4rVppSkMH6wFnbNHbOrsC4gYHQRhuy0X31eaRR+tb/+0iBgcdEoQUhPSHsVPbeet0+myKvWgKZC80iIpT6hED7OkETrikT4oJ3GjxANsG+lhNF2g2RQPQoevHyvaZnoBu6OrlE3ce13MH2G7JpgYtb4NGZ5IB8k3tUjBl2UHqnvyLTiS/tqml4UndziyVimZXf+etLqSXN6uTixdJDuG8ptqreayxCu2hAfUwIzKfdyW0sRQpkxgr2q4LCLyi/jhOL0p955PrcZZhkLMKPytg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(7416014)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026130827099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021135927099003)(261022115727099003)(261022075727099003)(261022113327099003)(261009223027099003)(261021133027099003)(261022105027099003)(261021130227099003)(261026135527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wPF9ULS7mSx5iJ/aQdqm3gFe6GONnGWXUAI/THAuHXVpMWOvkkIIXm4zQOtGLcaROQ1618wfmIqClMX2Kv8rb+IT1R48c4HNOl+aB2v4ZcbQ9jqmZjVzmWz/dKFBbvJXtQndKuBCPYyfY8iI13uYlqHVhEeG1dHyr6r4UgicaClap8HP4u5r7nQfJAIKT30/3rXajX6iq4KTxtT20HvZf2mlMwObM93RiZ2+gC+M7lvRZSv9KdEnM25bF/ebeNOJOTAMfGcgg2lcALEEre0PatFx2sUkYp9IQw5Pe43BaMft6S6jWueIaQELHlR5a94JV4Btjd9rjmeMYkE0Pss22UHdTazU1ldYctquK/Y3gN0WG2dXMomWjd3JkVVvXkochMCZX3bnvOAydL1wUEZ4j+uH2GkOs2ZbMTk2fVt3ZskSitqWAm8IN/1xoyklIVVS
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:03:39.3825
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4585705-b4b3-4bd1-c036-08df66a79d5b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB106944

The driver tracks the TIS state of a kTLS TX connection in software,
assuming that each skb it handles is sent and that its WQEs execute.
This does not hold when the skb is dropped after it was handled, when
an SQ error flushes its WQEs, or when the SQ is closed with them
pending. The next skb is then not resynced, and is encrypted with a
stale record state, or with the previous user's DEK if the first static
params of a pooled TIS were lost.

Mark the connection in these cases: on drop, on an error CQE, and when
its SQ is freed. The next skb resyncs it fully, posting the static
params even if rec_seq matches.

Reproduced on ConnectX-7 by failing the SEND DMA mapping of kTLS skbs:
1011 of 1043 connections failed decryption. With this patch, none did.

Fixes: d2ead1f360e8 ("net/mlx5e: Add kTLS TX HW offload support")
Reported-by: Rishikesh Jethwani <rjethwani@everpuredata.com>
Closes: https://lore.kernel.org/netdev/CAKaoeS1hj9XuM7ojLBCjGA=EXc2M-b+eRjC2Sk=8L_8XYeJ18w@mail.gmail.com/
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/ktls_tx.c     | 60 +++++++++++++++----
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   | 15 +++++
 .../net/ethernet/mellanox/mlx5/core/en_tx.c   | 12 +++-
 3 files changed, 73 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
index 9b97b06ebe37..cdeaea8003b3 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
@@ -87,11 +87,18 @@ static int mlx5e_ktls_destroy_tis_cb(struct mlx5_core_dev *mdev, u32 tisn,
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
+	u8 create_err : 1;
+	unsigned long flags; /* MLX5E_KTLS_TX_* */
 	/* control / resync */
 	struct list_head list_node; /* member of the pool */
 	union mlx5e_crypto_info crypto_info;
@@ -99,7 +106,6 @@ struct mlx5e_ktls_offload_context_tx {
 	struct mlx5_core_dev *mdev;
 	struct mlx5e_tls_sw_stats *sw_stats;
 	struct mlx5_crypto_dek *dek;
-	u8 create_err : 1;
 };
 
 static void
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
@@ -815,6 +823,8 @@ mlx5e_ktls_tx_handle_ooo(struct mlx5e_ktls_offload_context_tx *priv_tx,
 	return MLX5E_KTLS_SYNC_DONE;
 
 err_out:
+	/* The resync params moved the TIS state to the dropped skb. */
+	set_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
 	for (; i < info.nr_frags; i++)
 		/* The page_ref_dec() here undoes the page ref obtained in tx_sync_info_get().
 		 * Page refs obtained for the DUMP WQEs above (by page_ref_add) will be
@@ -840,6 +850,22 @@ void mlx5e_ktls_tx_hold_skb(struct mlx5e_txqsq *sq, struct sk_buff *skb)
 	mlx5e_post_nop(&sq->wq, sq->sqn, &sq->pc);
 }
 
+/* The skb was dropped or its WQEs were lost: resync fully on the next skb. */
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
@@ -848,6 +874,7 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
 	struct mlx5e_sq_stats *stats = sq->stats;
 	struct net_device *tls_netdev;
 	struct tls_context *tls_ctx;
+	bool ooo, resync;
 	int datalen;
 	u32 seq;
 
@@ -872,11 +899,20 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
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
-
-		stats->tls_ooo++;
+			mlx5e_ktls_tx_resync(priv_tx, sq, datalen, seq,
+					     resync);
+
+		if (ooo)
+			stats->tls_ooo++;
+		/* Not resynced, keep the mark. */
+		if (unlikely(resync && ret != MLX5E_KTLS_SYNC_DONE))
+			set_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
 
 		switch (ret) {
 		case MLX5E_KTLS_SYNC_DONE:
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

