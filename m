Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798657421;
	b=Rd5RfgGlGoCef9qbMxr/BNoNqTFbQaIOpBBEyB35b4cSnro4Eg2Y6pFDngI9Q1GF7gjk
	 Y3CIlSDbOIkPzDcezOY7h8q8C4slY7B1ldkvEOA8GZ8zhi6ObvNOJpmyb5d+Joc66yLid
	 abYUHBSKfVaNyt3yVZoApf35uUln2vCJdfRdWOXTE8EYyOuj0gnkreRuqXeT0srb8GEC7
	 XVgU+zrRYGjAnb87EzKSkEJOrtxI0iEF/cQ5VmGj3nTrt4l0nb0toT8Qo4LFIE9lUsAIY
	 b6G/ie8UYkDSY58BPVwmFEt9jnvdOKuY3C3KG/m2qRIp0bCk+p0cVTRm9YKiOApqLpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657421;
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
	bh=U/v8zg3/+QKB/8NfoWd+lSv08qVniEEN6S4emIhIhBI=;
	b=Mw2gK4zx8x+rSh1Qfhs0EoBgeQNBwyeh6InJxZgcANGv/77FBGxaRPn4VNinoV6kWXBI
	 BFJIZ76hScOvIsABBABsd8dnHMfS5/Ep9HnRRIP2VIfMpAWo2A4OHDZIxfG6gRh3cjvuq
	 l4CMDsMLwKWMz4riv205EyLfUGEizx4DTx9OfC6UPTtDO8tDfiMFDrh4FTpdCI1ZZhK7E
	 tkIEP3EobvXx8nHXDoCMLxyMom1t0ia9ANMpY6TWNdkUkINMHGwCh7PmcWLYYnYGFrzv0
	 wElJa6hB9cPkrOg3DsprHe4rweMWYXwKR293/IhRbV7yHBLWoZj/huqEw7Jc0FAKS3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XaZP1Wcu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.25
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010025.outbound.protection.outlook.com [52.101.56.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFAA606A683;
	Wed, 30 Dec 2026 19:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFAA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XaZP1Wcu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UbdY4mYYiFWlYw4y7udaUTEUbY4uT7M9uCFTcAch/Q4eD/2dDoDHOhGZ37TYx0+c9TM2dzN4q5KEClaon1B9Xz96PgRHOtmBUlny2JAFWBYcBQjm6V6x9ax7nr3y+7MZ6IhXvjFrCEmsrJrsQpr0Dls2fVB6uvCBJrzCQQqc2ifHM/14xVYVxgZiNRH8nCeItG5AZnoNbWnvn3v2fY6VEWYVgKXi0l3yfc9hC5H6+zU8zAvtrBKaasXDzBTy7YH26FtxIIYE2zRqL5AWEqR3HHW//qVOeLQm0baeXGImzHZIb9PEyatvq6P56zpanUXl0a+UdqrAGmn+pxF3PQu9wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U/v8zg3/+QKB/8NfoWd+lSv08qVniEEN6S4emIhIhBI=;
 b=QsdjGj18t5YHf3F6q+4c1ZD7SV/1Zp/kkYB3U6iphvYJLPRCBzRLQZekJ5YVIO0wHEctxyBgfATWlZHpxhZxxsCIz1jdh71Wu/qy1NACl/DFGEZdaYdr7JI8uxJB1vG009x339h6o6EJZSjJZq49eWGygHV/ddl5mFAN0DBqibiBKWD81noAk5y9V9p9sb+S+VUsx1mSS+bi+itwNVFECnnRtzjht0Pxkr91GU8S4qJW94yn+ojtQyDepl2b6Ak9H2kWqZQts6y9ti6+6zCaZ7xYPG6Orph8JVdano+UXUTECJVuf0D+QOOwtYY6rcd0hmt7hDMwE6Bol0u3/2UsaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U/v8zg3/+QKB/8NfoWd+lSv08qVniEEN6S4emIhIhBI=;
 b=XaZP1Wcufy7IFO0Uosy9LReyBcLq0ethk3QXIcZ7ibwq1AYfl6Q3ZZfuiZhKuhehsQHXPYLKuv98C17MfeAmMUBLMQqrhpFCogpS4gI3oniG3j4JrLr83Ge4pVjPNavR1vcxVaxJffvbWBpfkL0UKAkzI5a+gtypIkAfLmxj0XIM0AwIVQooCWoR/Z5J6z4PY6YUqxc1e9OO4/uV7FBeLt0iciCuuRw0P633WpQqD99bwKDkJ99TFaO6k8VTcpvPOPdjfTFXdCl7ZXH6hzAv8tS8WCtzDyoRTKurbZ7U0+8LsrzCZXhkSbytZsHya6SEqvHcM0ElBF2PU3d5jLyRwA==
Received: from BN9PR03CA0981.namprd03.prod.outlook.com (2603:10b6:408:109::26)
 by IA0PR12MB7579.namprd12.prod.outlook.com (2603:10b6:208:43c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 19:03:32 +0000
Received: from BN3PEPF00022BCA.namprd03.prod.outlook.com
 (2603:10b6:408:109:cafe::7d) by BN9PR03CA0981.outlook.office365.com
 (2603:10b6:408:109::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 19:03:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN3PEPF00022BCA.mail.protection.outlook.com (10.167.248.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 19:03:32 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 11:03:14 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 11:03:13 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 11:03:08 -0800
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
Subject: [PATCH net V3 1/2] net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete
Date: Wed, 30 Dec 2026 21:02:45 +0200
Message-ID: <20261230190246.2054998-2-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCA:EE_|IA0PR12MB7579:EE_
X-MS-Office365-Filtering-Correlation-Id: 37bca91a-de9d-434b-02da-08df66a7990b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|36860700016|1800799024|23010399003|82310400026|376014|7416014|18002099003|22082099003|261022105027099003|10067099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	IwFKDt5bqbqVWH6kBnxEuPqHVao0m2dVT6E7Iq7dr0vQfKWYIKrWnGxOtCOoWsXrdmMKa+FDk52FVTw3iKOSlpQ/DOdcoYfKkOvWenRuXwBkA7z6Aews0CsBC50Nr0RQkyeqGBUQmftef1C3pvVOuxDHh6uuavvmV6OQG3DyEqLpmFvQfmc1apIv7MmnOwrK8lClkfjoDeBeqZePtZhcFRRwF6LjR4PNcLGE1L9ivbVM+FVMYEOacF6K20pY1S3lxYCaCFcCflPh2jxrDlVxlkq+AIn1N/42ve+QQb9uhEqTPWsv5fDy/zyXI7Irn1qiqpAKgvuBsiwUfDn47YZjxAxjxZHwRkISLBuwubE30r1b9h73Q2cU6pbUgVNi9gS8Mpho6rQ0WY9yt/TQkNY9PoYrtzygqRaLU263IN2B1jh8VScD4scD/BBg0SHDPjuJs1KLRQJRFiZVVWsHm+yE1g8+L1dkmSbpcpaeAW1yrpLD36U/GEKX7nIagfgtSO1eH5Ssx5Dfvb59s/iUVltgkaa6Sy2tfHDgN8SybnM6GMfIkkMB44GrP6jt3a8R6h3g6+QultJvM+IxhSaF9IXqrGZzhIgu1Zktn+vbf1w4XhEJhZL1dcCRubaEaOP+gFRzneGeQxcWwcq/O/LzfI8TaAAGz6eUz50p3PQza9eoykEjnmo2MG0C4LxjhEKv35RNV3XjszuPnLBs45AoTLaA4g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(18002099003)(22082099003)(261022105027099003)(10067099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5uQ9vt43UmTx9Z2pI3kJOP9P9kpANeAluNVMPazezHMkk4AIosMIgUtIKh7TTxkD5fIRtBZfQ6RqAZ5hA1bvliA8ZmRSgllm+Z+dZytAwuUhuTRrfykgWgaAXuhGkrYBwFuebsxLK++9IWXmWtLKewu1hz1q2JvSV5qoU9quSoeU9UPR+jjnL1TJadlx/onByiADUmevvJhpvNd5NM3FTOC5YApFh3QDSXICu48dsNei8SrcdogIK4+W1T6Zdvxvot6CJEbvRPjGJEZg+O5SAw3rCUERddRy9TgVOIXCESF9+XqcvU71z6aLWR1pyH/Az6Xa9Hg2AztaakixkD0WjRkDf0s71U+Eb90kuLBx6JZC5QIqBWnVpm4hUHkvg3Cv75OhUPjquPArW+ZnUh/XR0xgKLqOb5tJz/68i2/czlac2A/BLdxJ9LYSdVot7/ag
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 19:03:32.1355
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37bca91a-de9d-434b-02da-08df66a7990b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7579

mlx5e_ktls_del_tx() releases the TIS and DEK right away. It relies on
the socket being destructed only after all its skbs completed, and with
them the WQEs posted ahead of them.

An skb dropped after kTLS WQEs were posted for it breaks this: freeing
it can let the socket go while those WQEs are pending, so the TIS can be
reused, or the DEK destroyed, before they execute.

Hold such an skb on a NOP posted after these WQEs, and free it on the
NOP's completion. The flush that follows a dropped skb rings its
doorbell.

Reproduced on ConnectX-7 by failing the SEND DMA mapping of kTLS
skbs: 70 TX contexts were released with WQEs pending in 60 seconds.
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

