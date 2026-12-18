Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797574223;
	b=qHnv3tWhnelNO0Tz6I/MfL2ZeKlnU5TYPpkTmHFWBlTPRz2BVj0mikCZD0AC8fwdNgNa
	 21iZFGGZJAAKBlpYdcC2qLt4iM6RrOHKE/VwVY/IMc7sMdd+EAnUt0Y0xb8iOfHNuHmvr
	 kQnZmipfJd8BkA/29Jz2WOHlBWu8RCiduJ+uDFbI2Iskd/SCpMbGGnLg8g1t5STLNQYtf
	 BW00ru3nU2JLkxtjfUpnQ9/v7Qaz08tb1gpMViLmfdyzCiqQYVaErdXGmjqvrY5tYkda6
	 iKHF0Pk1ggkqP3Rm8Ymf4kpfOlLvlGjEzlL0Gdnp5LYjiRL+zhwuQ6/N7hpAO+FJDaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574223;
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
	bh=wqIpBXjS+A9xlweL/2eqC0ZP4mqt59ZN7vvlKzOairs=;
	b=wf8M4qqKsLKtmK9sxDyQQ+ackIoQNrZGdnRwEbb+71BIqa2czMuqHTjSfo4V5KhYex2h
	 DEel/iY9WuXSa2xWt4Hvj5t9ZhpfVdNuaVc4jPv1hdKsw2G+bOrwGf42Yy8upvZGIeNT7
	 jYW8RSiGwPWYJkwqysdp4ibA+mSuK76bUE9hGL+wDtj6lF9BVJ92GUDiRO6D6VQsSodXB
	 O4YC/0wYikCV57VH7yM0l+JdiXoVsAKZPfIH1RSRIwP16jL/wXoVXZ3vA2jVOJOQ0MPpP
	 r9TKm0uGOUD3RnP/5Vr1e0JKqF6IMKCZBPzcirJ2pCLs40sP1zr8AqZICSsKWO+LFCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JT99Ov7x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010018.outbound.protection.outlook.com [52.101.85.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9E0606A32F;
	Fri, 18 Dec 2026 06:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JT99Ov7x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PIhaFM7/d3gx9P3WYK6bzxLa2g/gO58I25Xl3BCfR0ylbPsDUmUxp+I0ZPe9FNENuW3nO3gtz18VfppHypJ+nwVPtW5NX9/kE/ALif3AG1uvdyrXVM8ddiktbJE/tvcUppybMV7zU/EQ5dREC15oxcUJNkdBi9IohaY2wagT4khbfVX/J4acFeKtVa6fygY9FKQr4z/hVaDCBzxG066YhOE9ZE/PgeQ0TU9+Sk4IsrrwJHDS0FC8mih5ZtNh9rxPp/C2aIom6D+uS40SgruqiPLhjHpedcmMrbd84DGSFM95nPqbwNz/WGIddfsmbjUp0G6aFezCw0OBTkiBq183WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wqIpBXjS+A9xlweL/2eqC0ZP4mqt59ZN7vvlKzOairs=;
 b=DGBShbyJ8BsIuetmqEt+3AYmJrB8C2g0xGXlct3qmVw0II8BmP9cdKYHwXhoFrVr3tWbbM77i6QBvHvq3SYce7a4BzrOKBBp+sfYwQBMC3FjGB07PgHmkf91fzLluHT7lloRV27/mHU1KrAhHLVtNs7HcCQmjQnQ5G5HXXe/Xp52jgNxuqDWEuZ6jY66Ewm2g8D4jpJH1e9sqM7KuqVhOTIdcisRLi1eYaFOrpAqN7/pOlS2UJtNz1kpu2U5/cXpSGYhYSWh4kYRBkyZA80nKvExCFWgd8XsCx4bWUY+MqCWTT0I5ARQM5QqGRAVINbcv1uf3SnEy9LPZ+Y3NGyKzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wqIpBXjS+A9xlweL/2eqC0ZP4mqt59ZN7vvlKzOairs=;
 b=JT99Ov7xvZ89cJy0B0Ilz7de3s8PYGphYozmRdtW+XdBpTconyduOUKTun/yGHrY8QG1XYKKB7wCp8sYHQycqkLOQfM3ZFopkmI89OKLXV7gJVAtWrzr31nSNLMMSS6qjQboqlCn+ADu99xKB//lx8dk3P9fYEnopaERW21b0F42kzTxXVzt1xw7one9+DjlVPW70f8hWL+aINiTGVGFrKX8s3HaVOcQWTLZCtKfphO3TwtT5+4+IdaAM1CkUPHl+na6gRpzXK751xbdrv8qGs92tzui35E4Wm5xv87cstCozBbGiYKjptBBw6EsOYbyzbBgiv3SgdRIM20tqsoa+A==
Received: from PH0PR07CA0071.namprd07.prod.outlook.com (2603:10b6:510:f::16)
 by MW4PR12MB6803.namprd12.prod.outlook.com (2603:10b6:303:20e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 06:10:17 +0000
Received: from SJ1PEPF000037A3.namprd04.prod.outlook.com
 (2603:10b6:510:f:cafe::50) by PH0PR07CA0071.outlook.office365.com
 (2603:10b6:510:f::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:10:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 SJ1PEPF000037A3.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 06:10:16 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:10:08 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 22:10:07 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 22:10:02 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alexei Starovoitov <ast@kernel.org>, Boris Pismenny <borisp@nvidia.com>,
	<bpf@vger.kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Dragos Tatulea
	<dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, Jesper Dangaard Brouer
	<hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Leon Romanovsky
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Nils Juenemann <nils.juenemann@gmail.com>, Nimrod Oren
	<noren@nvidia.com>, Saeed Mahameed <saeedm@mellanox.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Stanislav Fomichev <sdf@fomichev.me>, Tariq Toukan
	<tariqt@mellanox.com>, Tariq Toukan <tariqt@nvidia.com>, William Tu
	<witu@nvidia.com>
Subject: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using removed channels
Date: Fri, 18 Dec 2026 08:09:34 +0200
Message-ID: <20261218060934.2262413-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A3:EE_|MW4PR12MB6803:EE_
X-MS-Office365-Filtering-Correlation-Id: e25d3b25-c8d5-4ad4-2d09-08df5ccd95d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	uwV1Uot7S4BDIQRV9JxDNZBNWmPjrWKqn47Lmd3LIePJ8pHPi5jENK4l63LaKcfxOSJb4MB9MTCRptejqx/gvotXxdpsr5Jj+BRGz1afo8BzlDNVNtI992Vobif+1q5hJNePhfZIJqsL10iTs/Y9qYde59NQrpwnaZc+i5UltK8JC+4sHlFCRa1du2ADLKpae/zU4xAQ/WfZf1bgsOEBjdfdb4KRwamN2oDe1lvlj9409Kpv9kX10Pi9cVxwXDj89Z6kOSMD/FOZO+Lwl7ZMBcEXqaEV/ZKJddb9tNUxf7hV0MU3Dh6NTZ+qcfe5GB45r8v5j7p0ie3gaspYGKkablvLWs76tootxCUlpqjlLukA31BxE61yThZ5l7wFyWhH0g1tIocpY4O/F9qs8M17CS2aVk/BIXmw62KMxrjW0ccSQAdTAV/vWCPpZO6sggFeJ0Q5S6jlHRSG1vRfvB2kZuGnX5sQsenixXmB2HIiCHG0yMOj95KeenY2jbBXf2u7wsWQWr6EoxaUPqG7fs1jr7jJ7cIhn8+C0LuARH6DS2w0ANM824ulVQ5H6GrgIdQHJPze8MG2fndGpotNNgAs/CdEpf9C8fp8TPHhMRuyW0VAW+3QrIh95Pss2u2JX/VFO3T2AvRUidnZjqeBNwSyTaJUhGyl0jgZUtSlaefGud1syP7RWLHwTWYqyhRWTZ1jOTHUDz1orLjjf6Pq3YRoHw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NaokpY/82Y7cEYwrDSgzLW7tfkmHVE+DIr6qklz+p4K8EgWNaVrCX2JwSbi4FVvn3ftHAmEVY3HvTRG/g9wQ8+1bBgEdBtcU8bpK4E6C7uXpxtJHlOhZ5qDs8boZnRdER3jcqjrBq3woRHeAi/1YwhmKYyQr02p9alA5ZHTgm5uyYN/F/EmgMUhrFNQ+HL1Ek7eMsGtSu/MIR6ek2zZhgtXH/nEXssnbs3dKlKRUPSkt/zEI1nI4Pd1EbKmtckM+jMXIGfMrkGS4QV+lmpMhV8LF4CG612lBY7oOBCuKTT3/Ad1yrSOQZJlXLGSRjtNerlTlSxpnrZ7erniycRNv3bDAn3QH5PoVADfPdHfFTaNWkPcXfn8OWc6Y9HHq11SiLRCKa8m7lYN9uCG13GCYX8RAP1fcsg682u+Mull68f2MEC7aQssV1p6H1ia4snGT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:10:16.1425
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e25d3b25-c8d5-4ad4-2d09-08df5ccd95d3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6803

mlx5e_ktls_add_rx() takes the RX queue of the socket from
sk_rx_queue_get(), and uses it to index priv->channels.c[] and to set
up the TIR of the offload. The resync paths later index
priv->channels.c[] with the same stored queue. The queue is never
checked against the current number of channels:

- The RX queue of a socket is the one of its last packet. After
  "ethtool -L" removes channels, a socket whose last packet came from
  one of them still reports it, and turning on kTLS RX offload for it
  dereferences a channel that no longer exists.
- Removing channels while kTLS RX offload contexts are active leaves
  their stored queue beyond the channels, for the resync paths.

In mlx5e_ktls_add_rx(), fail the offload, so that the socket falls back
to SW kTLS, when the queue is beyond the channels. Count the active RX
contexts, and refuse to reduce the number of channels while any is
active, as is done for HTB and MQPRIO.

Look the channel up under RCU, as mlx5e_xdp_xmit() does, and check the
count again in the preactivate hook of the channels change, after the
old channels are deactivated and synchronized with RCU. Unlike taking
the state lock, this does not serialize the additions of RX offload
contexts, so the kTLS RX offload connection rate is not degraded.

The NULL dereference was reproduced on ConnectX-7 by reducing the
channels between the TCP connection setup and the kTLS RX setsockopt,
and this patch was verified to fix it.

Fixes: 1182f3659357 ("net/mlx5e: kTLS, Add kTLS RX HW offload support")
Reported-by: Nils Juenemann <nils.juenemann@gmail.com>
Closes: https://lore.kernel.org/netdev/20260627210635.89769-1-nils.juenemann@gmail.com/
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Nimrod Oren <noren@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/ktls.h        | 11 +++++
 .../mellanox/mlx5/core/en_accel/ktls_rx.c     | 44 ++++++++++++++++++-
 .../ethernet/mellanox/mlx5/core/en_ethtool.c  | 44 ++++++++++++++++++-
 3 files changed, 96 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h
index 07a04a142a2e..2847044bcdc1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls.h
@@ -85,6 +85,7 @@ struct mlx5e_tls_debugfs {
 struct mlx5e_tls {
 	struct mlx5_core_dev *mdev;
 	struct mlx5e_tls_sw_stats sw_stats;
+	atomic_t num_rx_ctx;
 	struct workqueue_struct *rx_wq;
 	struct mlx5e_tls_tx_pool *tx_pool;
 	struct mlx5_crypto_dek_pool *dek_pool;
@@ -94,6 +95,11 @@ struct mlx5e_tls {
 int mlx5e_ktls_init(struct mlx5e_priv *priv);
 void mlx5e_ktls_cleanup(struct mlx5e_priv *priv);
 
+static inline bool mlx5e_ktls_rx_has_ctx(struct mlx5e_priv *priv)
+{
+	return priv->tls && atomic_read(&priv->tls->num_rx_ctx);
+}
+
 int mlx5e_ktls_get_count(struct mlx5e_priv *priv);
 void mlx5e_ktls_get_strings(struct mlx5e_priv *priv, u8 **data);
 void mlx5e_ktls_get_stats(struct mlx5e_priv *priv, u64 **data);
@@ -141,6 +147,11 @@ static inline bool mlx5e_is_ktls_rx(struct mlx5_core_dev *mdev)
 	return false;
 }
 
+static inline bool mlx5e_ktls_rx_has_ctx(struct mlx5e_priv *priv)
+{
+	return false;
+}
+
 static inline int mlx5e_ktls_init(struct mlx5e_priv *priv) { return 0; }
 static inline void mlx5e_ktls_cleanup(struct mlx5e_priv *priv) { }
 static inline int mlx5e_ktls_get_count(struct mlx5e_priv *priv) { return 0; }
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
index bca45679e201..a4ef4143bd8c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
@@ -630,6 +630,21 @@ static int mlx5e_ktls_sk_get_rxq(struct sock *sk)
 	return rxq;
 }
 
+/* Call under rcu_read_lock(): the channels are replaced or freed only
+ * after MLX5E_STATE_CHANNELS_ACTIVE is cleared and RCU is synchronized.
+ */
+static struct mlx5e_channel *mlx5e_ktls_rx_get_channel(struct mlx5e_priv *priv,
+						       u32 rxq)
+{
+	if (!test_bit(MLX5E_STATE_CHANNELS_ACTIVE, &priv->state))
+		return NULL;
+
+	if (unlikely(rxq >= priv->channels.num))
+		return NULL;
+
+	return priv->channels.c[rxq];
+}
+
 int mlx5e_ktls_add_rx(struct net_device *netdev, struct sock *sk,
 		      struct tls_crypto_info *crypto_info,
 		      u32 start_offload_tcp_sn)
@@ -638,6 +653,7 @@ int mlx5e_ktls_add_rx(struct net_device *netdev, struct sock *sk,
 	struct mlx5e_ktls_rx_resync_ctx *resync;
 	struct tls_context *tls_ctx;
 	struct mlx5_crypto_dek *dek;
+	struct mlx5e_channel *c;
 	struct mlx5e_priv *priv;
 	int rxq, err;
 
@@ -673,7 +689,15 @@ int mlx5e_ktls_add_rx(struct net_device *netdev, struct sock *sk,
 	INIT_LIST_HEAD(&priv_rx->list);
 	spin_lock_init(&priv_rx->lock);
 
+	/* The RX queue of the socket is the one of its last packet, which can
+	 * belong to a channel that was removed since. It is checked again
+	 * when the channel is used.
+	 */
 	rxq = mlx5e_ktls_sk_get_rxq(sk);
+	if (unlikely(rxq >= READ_ONCE(priv->channels.num))) {
+		err = -EINVAL;
+		goto err_create_tir;
+	}
 	priv_rx->rxq = rxq;
 	priv_rx->sk = sk;
 
@@ -693,9 +717,24 @@ int mlx5e_ktls_add_rx(struct net_device *netdev, struct sock *sk,
 	tls_offload_ctx_rx(tls_ctx)->resync_async = &resync->core;
 	tls_offload_rx_resync_set_type(sk, TLS_OFFLOAD_SYNC_TYPE_DRIVER_REQ_ASYNC);
 
-	err = post_rx_param_wqes(priv->channels.c[rxq], priv_rx, start_offload_tcp_sn);
-	if (err)
+	rcu_read_lock();
+	c = mlx5e_ktls_rx_get_channel(priv, rxq);
+	if (unlikely(!c || !c->async_icosq)) {
+		rcu_read_unlock();
+		err = -EBUSY;
+		goto err_post_wqes;
+	}
+
+	/* Counted under RCU, to be seen by the check in
+	 * mlx5e_set_channels_preactivate().
+	 */
+	atomic_inc(&priv->tls->num_rx_ctx);
+	err = post_rx_param_wqes(c, priv_rx, start_offload_tcp_sn);
+	rcu_read_unlock();
+	if (err) {
+		atomic_dec(&priv->tls->num_rx_ctx);
 		goto err_post_wqes;
+	}
 
 	atomic64_inc(&priv_rx->sw_stats->rx_tls_ctx);
 
@@ -732,6 +771,7 @@ void mlx5e_ktls_del_rx(struct net_device *netdev, struct tls_context *tls_ctx)
 		mlx5e_ktls_priv_rx_put(priv_rx);
 
 	atomic64_inc(&priv_rx->sw_stats->rx_tls_del);
+	atomic_dec(&priv->tls->num_rx_ctx);
 	if (priv_rx->rule.rule)
 		mlx5e_accel_fs_del_sk(priv_rx->rule.rule);
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c b/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
index 1f534051cdfe..51c8a3f5d23e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_ethtool.c
@@ -42,6 +42,7 @@
 #include "en/ptp.h"
 #include "lib/clock.h"
 #include "en/fs_ethtool.h"
+#include "en_accel/ktls.h"
 
 #define LANES_UNKNOWN		 0
 
@@ -499,6 +500,36 @@ static void mlx5e_get_channels(struct net_device *dev,
 	mlx5e_ethtool_get_channels(priv, ch);
 }
 
+/* kTLS RX offload contexts keep using the channel of their queue. */
+static int mlx5e_ktls_rx_check_channels(struct mlx5e_priv *priv,
+					unsigned int old_count,
+					unsigned int new_count)
+{
+	if (new_count >= old_count || !mlx5e_ktls_rx_has_ctx(priv))
+		return 0;
+
+	netdev_err(priv->netdev, "%s: kTLS RX offloaded connections exist, cannot reduce the number of channels\n",
+		   __func__);
+	return -EBUSY;
+}
+
+static int mlx5e_set_channels_preactivate(struct mlx5e_priv *priv,
+					  void *context)
+{
+	u16 old_count = *(u16 *)context;
+	int err;
+
+	/* The old channels are deactivated and synchronized with RCU, so no
+	 * kTLS RX offload context that uses them is being added.
+	 */
+	err = mlx5e_ktls_rx_check_channels(priv, old_count,
+					   priv->channels.params.num_channels);
+	if (err)
+		return err;
+
+	return mlx5e_num_channels_changed_ctx(priv, NULL);
+}
+
 int mlx5e_ethtool_set_channels(struct mlx5e_priv *priv,
 			       struct ethtool_channels *ch)
 {
@@ -509,6 +540,7 @@ int mlx5e_ethtool_set_channels(struct mlx5e_priv *priv,
 	struct mlx5e_rss *rss0;
 	bool arfs_enabled;
 	bool has_rss_ctxs;
+	u16 old_count;
 	bool opened;
 	int err = 0;
 
@@ -577,6 +609,15 @@ int mlx5e_ethtool_set_channels(struct mlx5e_priv *priv,
 		goto out;
 	}
 
+	/* Contexts can still be added until the channels are deactivated, so
+	 * this is checked again in mlx5e_set_channels_preactivate().
+	 */
+	err = mlx5e_ktls_rx_check_channels(priv, cur_params->num_channels,
+					   count);
+	if (err)
+		goto out;
+
+	old_count = cur_params->num_channels;
 	new_params = *cur_params;
 	new_params.num_channels = count;
 
@@ -588,7 +629,8 @@ int mlx5e_ethtool_set_channels(struct mlx5e_priv *priv,
 
 	/* Switch to new channels, set new parameters and close old ones */
 	err = mlx5e_safe_switch_params(priv, &new_params,
-				       mlx5e_num_channels_changed_ctx, NULL, true);
+				       mlx5e_set_channels_preactivate,
+				       &old_count, true);
 
 	if (arfs_enabled) {
 		int err2 = mlx5e_arfs_enable(priv->fs);

base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.44.0

