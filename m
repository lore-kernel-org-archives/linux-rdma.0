Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894032;
	b=BxI4NLOkUd9ZvF9hi8WY0ZtZYJLUtutnyJkYfUOWDLRwfb4M1oxHk4BTAUIRZZEBGVnH
	 Aeqq/PpxRCFdzC3sHDJduVrolRJPklrDzJH72o/0Qy3pb4317ZPB46eEGk5+ptlqAUmKF
	 ce8f2rL0MeN3YhTBV5EeVn3ZdcGpV93HKZv0tjRrMX4DRhWH7VqKjQHY8edO0d7ZjHGed
	 3UUNw2NdfT9N4MrkKE0nTSdgnYPe4jnVqiCr/ocjvSvV+dMnVp/hPXIdGaUG09uXHXEvY
	 OaXOYtps23fKmDTEox4gZg+JayV6VgAOwIXnjsDMSKJp3ubXH0NjiiVHhzQOeM1vT9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894032;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=fuXBjm0RbY2M17N++iZAPDh/mtLnmSyxB5f1ndk3beE=;
	b=nwkNKWnHygJ2pfJnUvsKSzgu3DiIu65RrLLvcjiSA0ffXOeKPEGCzFiIl4vvZ+7+mshq
	 QUnT7N+wwHhGTznQBYlfr1HHDE+clJh+PHfTyK+IKCFp3QjG+xnDaog9rC5IJ8cc1YISi
	 CyYSj5WdRXLtNk2g8dO4q58ex+UcGdva5dGd5KHAvPkjY7NcUarUZs9BQ3V0w2SySEo8S
	 HgFObFeUSpbgiaJ7y7a3zqTecRZHZTNg32pbb9PqF69X+dPF5jd1Ihx63qQEzCRGlV0K6
	 bsJj9fm9j7kwQRLMrbLsu8ztwKlfwnBMcWUeNz4ISpbQRtzxYojHqhtmmlZ09uyxH0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KboOEQuY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.42
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012042.outbound.protection.outlook.com [40.107.209.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EC7606A31A;
	Thu, 10 Dec 2026 09:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KboOEQuY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FnnP1ErVbaeoZgkBfoCusJVvjBHY82Ac8L1q5pib3YNKBlCgYg7x0iVLkIDBESGDGdl0Gp08wgYEyQv7OC3cuHZJ+Ho2JkFYeOqXrZPqm2wkAQ7pdwXqIrdv6q/Ltw9rZ0XMMOya9ycsZbNqqo6lSW+zK9NLgDjxodqZXzGu3LccN3dXB0Jd59F9UguM9P09BunPh0Zq0wuHYihbabU2QDXNWj67CUsmQULvgIyZjtlkxxMqLuuW0KnvSmNrHY/4iCw3WWQfXv8XVJnHFuLregaZd922ZpB9TtG5v9BGYRYfqUZclFoYJSsmRZGMGRzzPyvdublTcGjJdQvxVHlXFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fuXBjm0RbY2M17N++iZAPDh/mtLnmSyxB5f1ndk3beE=;
 b=B5H4Lg2uYbf+86ujNQn6FolOQgcHeMsEYmVXKRWAi7vj9VbtaWyWAzs1ptlrI4AJlzSiApeJUx9E1Tk1mskhuqklXa+q/Lvt34mYAc/DDDvZcO1q1xfL0MWaxjaHE47ulISM0ZWNLwTNMDjgRHs8mPs6KdUBauvWVZ4dqlWfSo4pudDSvUXaHV6AG65YxqTMkzlKvqw97SyUqqgas6FosKLV1xkxGWsx3pXCvGxacWmiTM0EEhjY1SXi7FPjooTuQs59rpKtEy8Jxo2no1QkL5n0FiqmckEmnEp5nHsvdMcKCgFDV/x4635bup9ipcr555CE4wX/llnxhHkPJJjlGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fuXBjm0RbY2M17N++iZAPDh/mtLnmSyxB5f1ndk3beE=;
 b=KboOEQuYsZzEdAnutA0RXZIoiJm5JUCk6piyuH+/cUGslazn6a0EHPaAGsdrcf/pbvVvjU9+xtqLzuHueQT3T0PHaFmNWpk7bxunIlWBWYEAcAfXYm/4ZACFv3dnvVn9LR9iaHFRzHfw0nJRTjj8AwGWIRz2lPvLd3gm2bt4oJwMUu3tEg41eu/VLPA9hV1AsI6Zo5hot4QIQl+rmxFpn3kGi5v8pDKWx/FzBVFpUhBLboC7Vt+7tuXw4O/GZIBYEd+eRIwb4ne+RWQ9iQGQxisKtug0aSf8ZQFxa0dA60O7pEsTJso3oceU2DhpaDriIqyDuFlYAfXQr96ZoyTyCA==
Received: from PH7P222CA0004.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::15)
 by IA0PR12MB8975.namprd12.prod.outlook.com (2603:10b6:208:48f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:13:45 +0000
Received: from SJ1PEPF000037B8.namprd05.prod.outlook.com
 (2603:10b6:510:33a:cafe::66) by PH7P222CA0004.outlook.office365.com
 (2603:10b6:510:33a::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 09:13:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037B8.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 09:13:44 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:13:26 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 01:13:26 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 10
 Dec 2026 01:13:20 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jacob
 Keller" <jacob.e.keller@intel.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Li RongQing <lirongqing@baidu.com>, Mark Bloch
	<mbloch@nvidia.com>, Richard Cochran <richardcochran@gmail.com>, "Rishikesh
 Jethwani" <rjethwani@everpuredata.com>, Saeed Mahameed <saeedm@nvidia.com>,
	Simon Horman <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>, "Vadim
 Fedorenko" <vadim.fedorenko@linux.dev>
Subject: [PATCH net V2] net/mlx5e: Drain old TX SQs before activating new channels
Date: Thu, 10 Dec 2026 11:13:12 +0200
Message-ID: <20261210091312.2494124-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B8:EE_|IA0PR12MB8975:EE_
X-MS-Office365-Filtering-Correlation-Id: 0aa4e1fc-10b1-427f-5c8d-08df569de405
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|7416014|23010399003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	fxz+ySLdVv7PbGSNGulEJmGHNAXC1zTL8ZPvcoZDJ5+bive3+/Hczb0uNqQ74GuPkWiBV4suS4RFk3l2hM54vBxQrx9PoRWK7LMsYOxaUNrHCk7h2xYiK/FEazKQB8bMNEZIXYgOvg/2dWYNEpPS/vOPlBYyHqXXjbC7An0oElKwzZepGbykKVa/owh3X/cEiJCufOOm8U7PpenGVWZSiPtg67tHZ4YUt/vg9To+UTVp05wWmrkhSEojGUPETsqhLPVYvpELraFDnHlgi/he1KoqgtGmYgWaqE1hPzzCR32aTj/rO7wecSpAKozuKhRJj7CTDWNwzQjgNTxeeoJtkuZubaK1K4DJxiKATNupXSnEP2wMHowSF0gR7uSJ8jV8hjUWBBV2V+4kzqWZzi8AZBUL9i76mVRyhZlUQtj8ToFbuaa2A7MDlgDdZJ7BqDrMfIhOGp831O1MJgKvnrEbze2W7K/7cWSeHQUQTC+YAG8KgMDKg35kzvwQcO5ovTn9Swyu2Cc3d3XLSZW9j0GbelpaXJ+HctlrAP3o6a5lT9I0dIPDziUZcvqUdhCwiDoV6RYceJqiSt8AAe2Tc3YIb0LeSb9pZDb+BKhvo1EAqhAZ4eJSXNrANdMpX13SiDOtFYNtHRfVDFkdy0OOJJKvR+jdVNpjj+sx75f6LeNfZqNL0DnV9T74KasuTGq6fDFukNySQtHSeEvAZS2WaFWjBQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(7416014)(23010399003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Tsf2dUcBJWymRvWnDgqvGY5RqV+RVLPRsCwVmQJQ2Y/K4HgJaUQLBTLZt+Wys80pRMbzEXWDccjilhrZ5l516RTSKbECGl1OPdQpFrseJoODPkCOdrkXqelgF//0vVpVgBtyTPFUwYcMkhWuWSDW4u+a2reNBCbUITU6ycE+O2HAa9+Vszds+U4LPx+pEoA/9GqXIACD1AFcvEUbzm2U8UzOEuNNNDLz+iGa3WNYQTXIQRUHOE1fEldgNy6YKJiMi64PJyPphYGfNYeQXsL2YuD8VejYcvHEahuK1qkN1PGOyCpItYLVbJVhaflzRt9VM7brKt04olLLpe/YzJyYb+pHWt25hbMr+QIn0+ydZ2KlFPtHL1sreFbsCu/FFZCjPl+1T+SFBjgDXQN6LF6yPyeptrnrmTqZcbhGu3DjeHFD+2qXgsyziHOTJAEWVCCF
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:13:44.4957
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0aa4e1fc-10b1-427f-5c8d-08df569de405
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8975

On devices with tis_tir_td_order, the old channels are closed only
after the new ones are activated. A flow's WQEs still pending on an old
SQ can then execute after its newer ones on a new SQ, reordering its
packets and corrupting kTLS TX records.

Drain the old TX SQs before activating the new channels. On timeout,
close the old channels first, as before the deferred closure.

An error CQE or a PTP timestamp mismatch seen on a deactivated SQ does
not queue health work, which would deadlock against a channels switch
under the devlink lock.

Post the NOP of the SQ deactivation only if WQEs are pending. It is
there to ring a last doorbell for them, and the drain would count the
CQE it requests on every channels switch, also with no traffic.

Since commit bfc41dd2f61c ("net/mlx5e: ring the tx doorbell when an
accel offload drops a packet"), mlx5e_xmit() leaves no deferred
doorbell or open MPWQE session behind when it drops an skb, so an SQ
with no WQEs pending has nothing left to submit. The NOP is kept for
pending WQEs because IPoIB can still end a batch without calling the
driver's xmit.

Reproduced on ConnectX-6 Dx by switching the number of channels under
kTLS TX traffic.

Fixes: 3b88a535a8e1 ("net/mlx5e: Defer channels closure to reduce interface down time")
Reported-by: Rishikesh Jethwani <rjethwani@everpuredata.com>
Closes: https://lore.kernel.org/netdev/CAKaoeS1hj9XuM7ojLBCjGA=EXc2M-b+eRjC2Sk=8L_8XYeJ18w@mail.gmail.com/
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/en/ptp.c  |   2 +
 .../net/ethernet/mellanox/mlx5/core/en/txrx.h |   1 +
 .../net/ethernet/mellanox/mlx5/core/en_main.c | 103 +++++++++++++++++-
 .../net/ethernet/mellanox/mlx5/core/en_tx.c   |  42 +++++--
 4 files changed, 134 insertions(+), 14 deletions(-)

V2:
- Drain the PTP TX SQs too, not only the channel SQs, before activating
  the new channels.
- Do not queue health work (SQ recovery) for an error CQE or a PTP
  timestamp mismatch seen on a deactivated SQ, as it would deadlock
  against a channels switch under the devlink lock.
- Post the NOP of the SQ deactivation only if WQEs are pending, so the
  drain does not count its CQE on every channels switch; the commit
  message explains why this is safe.
- Shortened the commit message, and added Reviewed-by from Dragos
  Tatulea.

V1:
https://lore.kernel.org/all/20261109114734.2087878-5-tariqt@nvidia.com/

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/ptp.c b/drivers/net/ethernet/mellanox/mlx5/core/en/ptp.c
index 2edb55afff1d..ec14d42fb434 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/ptp.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/ptp.c
@@ -96,7 +96,9 @@ static void mlx5e_skb_cb_hwtstamp_tx(struct sk_buff *skb,
 
 		ptpsq->cq_stats->abort++;
 		ptpsq->cq_stats->abort_abs_diff_ns += diff;
+		/* A drained SQ gets closed, not recovered. */
 		if (diff > (NSEC_PER_SEC >> 1) &&
+		    test_bit(MLX5E_SQ_STATE_ENABLED, &sq->state) &&
 		    !test_and_set_bit(MLX5E_SQ_STATE_RECOVERING, &sq->state)) {
 			netdev_warn(sq->netdev,
 				    "PTP TX timestamp difference between CQE and port exceeds threshold: %lld ns, recovering SQ %u\n",
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/txrx.h b/drivers/net/ethernet/mellanox/mlx5/core/en/txrx.h
index f2a8453d8dce..6cf50184483e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/txrx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/txrx.h
@@ -112,6 +112,7 @@ struct mlx5e_xmit_data_frags {
 
 netdev_tx_t mlx5e_xmit(struct sk_buff *skb, struct net_device *dev);
 bool mlx5e_poll_tx_cq(struct mlx5e_cq *cq, int napi_budget);
+bool mlx5e_txqsq_drain(struct mlx5e_txqsq *sq);
 void mlx5e_free_txqsq_descs(struct mlx5e_txqsq *sq);
 
 static inline bool
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 227695dfa51d..070e3c518b50 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -1965,7 +1965,8 @@ void mlx5e_deactivate_txqsq(struct mlx5e_txqsq *sq)
 	mlx5e_tx_disable_queue(sq->txq);
 
 	/* last doorbell out, godspeed .. */
-	if (mlx5e_wqc_has_room_for(wq, sq->cc, sq->pc, 1)) {
+	if (sq->cc != sq->pc &&
+	    mlx5e_wqc_has_room_for(wq, sq->cc, sq->pc, 1)) {
 		u16 pi = mlx5_wq_cyc_ctr2ix(wq, sq->pc);
 		struct mlx5e_tx_wqe *nop;
 
@@ -3438,6 +3439,94 @@ static void mlx5e_close_channels_xsk(struct mlx5e_channels *chs)
 	}
 }
 
+#define MLX5E_SQ_DRAIN_TIMEOUT 100 /* msecs */
+
+static int mlx5e_drain_txqsq(struct mlx5e_txqsq *sq,
+			     struct mlx5e_txqsq **pending)
+{
+	if (mlx5e_txqsq_drain(sq))
+		return 0;
+
+	if (!*pending)
+		*pending = sq;
+
+	return 1;
+}
+
+static int mlx5e_drain_channel_txqsqs(struct mlx5e_channel *c,
+				      struct mlx5e_txqsq **pending)
+{
+	struct mlx5e_txqsq __rcu **qos_sqs;
+	int num_pending = 0;
+	int i;
+
+	for (i = 0; i < c->num_tc; i++)
+		num_pending += mlx5e_drain_txqsq(&c->sq[i], pending);
+
+	qos_sqs = mlx5e_state_dereference(c->priv, c->qos_sqs);
+	if (!qos_sqs)
+		return num_pending;
+
+	for (i = 0; i < c->qos_sqs_size; i++) {
+		struct mlx5e_txqsq *sq;
+
+		sq = mlx5e_state_dereference(c->priv, qos_sqs[i]);
+		if (sq)
+			num_pending += mlx5e_drain_txqsq(sq, pending);
+	}
+
+	return num_pending;
+}
+
+static int mlx5e_drain_ptp_txqsqs(struct mlx5e_ptp *ptp,
+				  struct mlx5e_txqsq **pending)
+{
+	int num_pending = 0;
+	int tc;
+
+	if (!test_bit(MLX5E_PTP_STATE_TX, ptp->state))
+		return 0;
+
+	for (tc = 0; tc < ptp->num_tc; tc++)
+		num_pending += mlx5e_drain_txqsq(&ptp->ptpsq[tc].txqsq,
+						 pending);
+
+	return num_pending;
+}
+
+static bool mlx5e_drain_channels_txqsqs(struct mlx5e_channels *chs)
+{
+	unsigned long exp_time;
+
+	exp_time = jiffies + msecs_to_jiffies(MLX5E_SQ_DRAIN_TIMEOUT);
+	for (;;) {
+		struct mlx5e_txqsq *pending = NULL;
+		int num_pending = 0;
+		int i;
+
+		for (i = 0; i < chs->num; i++)
+			num_pending += mlx5e_drain_channel_txqsqs(chs->c[i],
+								  &pending);
+		if (chs->ptp)
+			num_pending += mlx5e_drain_ptp_txqsqs(chs->ptp,
+							      &pending);
+
+		if (!num_pending)
+			return true;
+
+		if (time_after(jiffies, exp_time)) {
+			netdev_warn(pending->netdev,
+				    "Old TX SQs not drained in %d msecs (%d pending, e.g. SQ 0x%x txq %d cc 0x%x pc 0x%x), closing the old channels first\n",
+				    MLX5E_SQ_DRAIN_TIMEOUT, num_pending,
+				    pending->sqn, pending->txq_ix,
+				    pending->cc, pending->pc);
+			return false;
+		}
+
+		usleep_range(10, 20);
+	}
+}
+
 static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 				      struct mlx5e_channels *old_chs,
 				      struct mlx5e_channels *new_chs,
@@ -3445,6 +3534,7 @@ static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 				      void *context)
 {
 	struct net_device *netdev = priv->netdev;
+	bool defer_close = false;
 	int carrier_ok;
 	int err = 0;
 
@@ -3467,7 +3557,10 @@ static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 	}
 
 	mlx5e_set_xdp_feature(priv);
-	if (!MLX5_CAP_GEN(priv->mdev, tis_tir_td_order))
+
+	defer_close = MLX5_CAP_GEN(priv->mdev, tis_tir_td_order) &&
+		      mlx5e_drain_channels_txqsqs(old_chs);
+	if (!defer_close)
 		mlx5e_close_channels(old_chs);
 	else
 		mlx5e_close_channels_xsk(old_chs);
@@ -3481,6 +3574,9 @@ static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 	if (carrier_ok)
 		netif_carrier_on(netdev);
 
+	if (defer_close)
+		mlx5e_close_channels(old_chs);
+
 	return err;
 }
 
@@ -3518,9 +3614,6 @@ int mlx5e_safe_switch_params(struct mlx5e_priv *priv,
 	if (err)
 		goto err_close;
 
-	if (MLX5_CAP_GEN(priv->mdev, tis_tir_td_order))
-		mlx5e_close_channels(old_chs);
-
 	kfree(new_chs);
 	kfree(old_chs);
 	return 0;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
index 006bf976def1..53e4931837d5 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
@@ -763,10 +763,11 @@ void mlx5e_txqsq_wake(struct mlx5e_txqsq *sq)
 	}
 }
 
-bool mlx5e_poll_tx_cq(struct mlx5e_cq *cq, int napi_budget)
+/* Returns the number of polled CQEs. */
+static int mlx5e_poll_tx_cqes(struct mlx5e_txqsq *sq, int napi_budget)
 {
+	struct mlx5e_cq *cq = &sq->cq;
 	struct mlx5e_sq_stats *stats;
-	struct mlx5e_txqsq *sq;
 	struct mlx5_cqe64 *cqe;
 	u32 dma_fifo_cc;
 	u32 nbytes;
@@ -774,14 +775,9 @@ bool mlx5e_poll_tx_cq(struct mlx5e_cq *cq, int napi_budget)
 	u16 sqcc;
 	int i;
 
-	sq = container_of(cq, struct mlx5e_txqsq, cq);
-
-	if (unlikely(!test_bit(MLX5E_SQ_STATE_ENABLED, &sq->state)))
-		return false;
-
 	cqe = mlx5_cqwq_get_cqe(&cq->wq);
 	if (!cqe)
-		return false;
+		return 0;
 
 	stats = sq->stats;
 
@@ -838,7 +834,9 @@ bool mlx5e_poll_tx_cq(struct mlx5e_cq *cq, int napi_budget)
 		} while (!last_wqe);
 
 		if (unlikely(get_cqe_opcode(cqe) == MLX5_CQE_REQ_ERR)) {
-			if (!test_and_set_bit(MLX5E_SQ_STATE_RECOVERING,
+			/* A drained SQ gets closed, not recovered. */
+			if (test_bit(MLX5E_SQ_STATE_ENABLED, &sq->state) &&
+			    !test_and_set_bit(MLX5E_SQ_STATE_RECOVERING,
 					      &sq->state)) {
 				mlx5e_dump_error_cqe(&sq->cq, sq->sqn,
 						     (struct mlx5_err_cqe *)cqe);
@@ -862,11 +860,37 @@ bool mlx5e_poll_tx_cq(struct mlx5e_cq *cq, int napi_budget)
 
 	netdev_tx_completed_queue(sq->txq, npkts, nbytes);
 
+	return i;
+}
+
+bool mlx5e_poll_tx_cq(struct mlx5e_cq *cq, int napi_budget)
+{
+	struct mlx5e_txqsq *sq = container_of(cq, struct mlx5e_txqsq, cq);
+	int i;
+
+	if (unlikely(!test_bit(MLX5E_SQ_STATE_ENABLED, &sq->state)))
+		return false;
+
+	i = mlx5e_poll_tx_cqes(sq, napi_budget);
+	if (!i)
+		return false;
+
 	mlx5e_txqsq_wake(sq);
 
 	return (i == MLX5E_TX_CQ_POLL_BUDGET);
 }
 
+bool mlx5e_txqsq_drain(struct mlx5e_txqsq *sq)
+{
+	int polled;
+
+	do {
+		polled = mlx5e_poll_tx_cqes(sq, 0);
+	} while (polled == MLX5E_TX_CQ_POLL_BUDGET);
+
+	return sq->cc == sq->pc;
+}
+
 static void mlx5e_tx_wi_kfree_fifo_skbs(struct mlx5e_txqsq *sq, struct mlx5e_tx_wqe_info *wi)
 {
 	int i;

base-commit: f19082084d60cac532a1be84a9a1d95fadc5416f
-- 
2.44.0

