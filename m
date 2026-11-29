Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965962;
	b=SJ0lFkyJUu0HrVBuyaJ2cQyjeen6iICk7JpCgX8YSaExSOK+vaJMe+025cMp+kamH76C
	 cDXBgVJiWZ5NwT2vUI4Y/qjlGXCFgL7ej1ne04pLcu21KkqSafakTYjxHWJZogizwGdFx
	 UTo2cHEJcqX4rztDEJerfkXblMijyYyPXzPUUuMdx2+Lzv1YHvTNW3TIej32kQQlAeUoE
	 TpVnB43BnPQWSIEf9w9vrOhpksm0rkpUM7A4fyQsaTolfv6/hNPnTNOxVE/7+8KH4+XAq
	 9ZhmaVE7L6zyn1t3yeehKlaWW1ffFj8+xR2aOmXevaSDj+UKx69sNwvUCxz54YllL6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965962;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-NV-OnPremToCloud:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=7uhJXicMvcjHzsw81sOc7oQDxGmBV9SHmqDKIJeMzZs=;
	b=Bx53YFSCn1Q6LWptwftCnsgJS5O9gI0/uCCgg6MwvM9F6hlRXxtId8yIcLVPPycYvDSR
	 HOwacjWWgitCFnibSiYlaI7MDCmHryxpEL1euTMz0CdwLZaSg5l++wcZBwDApwCQciQwg
	 g/QGUuh5iroOrmeX78gkm1ScIet6C6YJtCqE8BIaGN6Y2e0BpCI5wPneDkWQ+NQkDbXUr
	 KqubwbiBpaKMk9vXMjm1+AY+6r6XxqP2V9tGkPTS6xlEe8jZLQT/KY12BLSq4Y2b2g+AC
	 LkQ8R65Va4BC0bgDlxC4whNV+WKQQcMDfIFwIIGtHf8Y6cNkCmJJX2z2QQTv3+CUREA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SsOhPNdb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.31
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011031.outbound.protection.outlook.com [52.101.62.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13E4606A32A;
	Sun, 29 Nov 2026 15:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E13E4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SsOhPNdb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LpKHvG0UBMD5XHELpOdBSahAR7ASpkK/Y9aeWrF+dxKVsY4SCj8LG4MN7F2QjX6GYTx4gVN/SZu71qF63QVQl08OPS1C4LuiIbVP6KHkEgH1PFCqQuApS4IyoLf8dWB9RSKrloCiy5itfy45lMaW59M85XxK+AxcuKp9+d48a68IfYzYufJ8RTCZRtXNh6fgA/0vm+XNYS8wxuKwB8mJxqejpvq0IegjtJyZMyadQoUXSWzEv65aOCJD8COoak9usiltkdY6qMat/BvpWRSiinfEn9qQHoT9dAbLo2pYe1TO/bFABM8OVMy+F7D44ihjYgUkp2+b9P09KbMt6Gjgyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7uhJXicMvcjHzsw81sOc7oQDxGmBV9SHmqDKIJeMzZs=;
 b=h13R1jNZAgq4t3caEax84KBJXZCg8q6q/7tGvQRjXjcQ1hK3Ine7k2aG7uryZGS6i/714oLCx96Loq2dSuL1O6icuAnAj/1M3quID42siPqiicwt94JL2lbClGUBHtFLDWeneEa7TOJZSxLh8pMcyc6o1OLXPfTaA11Z2uxrlCcuYPNLc/IgRFYojW+XHi6ox4Tqu/8SkC/uXg3nDoYSkq1g3c30iaYnp3iXM+8WNszSK4DzaX+JBF6Eqp2OHx00ozGfSjNDDF+rL+2uyaMl+o5m8NM+w6ciPWkc4/ju0fBDxKNWGCYhcjiiaGrDX0ia+IzLjFyh7a+cLd8ZnUdnlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7uhJXicMvcjHzsw81sOc7oQDxGmBV9SHmqDKIJeMzZs=;
 b=SsOhPNdbCTxnKH2GffDWgqlxVqh8U3/j2ErMBuvbs+nq2TOCeASbalKy+kGZ/9PVY77Jtf4qGxyyrDj43G6SQEYhKdcokynJPp8T4tbZO0IbakMFpzaO0isEO07Vz0YAjYSbMFXh7UC+FlmMYSC5D9pAz/S+aeClGTDxE4c6a2nJif2IvmYbd97w+2ylrPAoFPVdpsqjGzH+aVo1Y7eEVLv+WjQ2uP+ev+aus1nLhjGG2c9dq48elSYQx6k7kqtZQD6GuTavp8C7g6zDR/cpZBO09Ne1Dhk4rV/9G9K6U2l8UN46dAvnaNJsHI/sYZIIT9TYOf/9PqAaFFoxtafQaQ==
Received: from CH0P223CA0029.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::11)
 by LV2PR12MB999095.namprd12.prod.outlook.com (2603:10b6:408:353::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 15:25:52 +0000
Received: from LV8PEPF0000005B.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::54) by CH0P223CA0029.outlook.office365.com
 (2603:10b6:610:116::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 15:25:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 LV8PEPF0000005B.mail.protection.outlook.com (10.167.245.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 15:25:52 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:37 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:36 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 07:25:33 -0800
From: Edward Srouji <edwards@nvidia.com>
Date: Sun, 29 Nov 2026 17:25:10 +0200
Subject: [PATCH rdma-next v2 3/3] RDMA/mlx5: Try pinned revocable dmabuf
 import by default
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261129-mlx5-pinned-revocable-dmabuf-v2-3-830a412a3369@nvidia.com>
References: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
In-Reply-To: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, "Sumit
 Semwal" <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
	<christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, Edward Srouji <edwards@nvidia.com>, "Yishai
 Hadas" <yishaih@nvidia.com>, Chiara Meiohas <cmeiohas@nvidia.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795965921; l=10425;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=02aiDk6+wuRodbNnhPdsxmvK0Twz4NEqZ+CnuW8QE84=;
 b=WXCzZQHMnFe4GxwDZRmwgJw3PvWMEEJbEoUe9zulJnI1N/iU4uBg/6uinFYTvpavXJCKcZLS8
 +ppNxHBpj3bDpXXnksvymcRt4LW27xnM5BxpmmT9hyXd2J2GsnS54wE
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005B:EE_|LV2PR12MB999095:EE_
X-MS-Office365-Filtering-Correlation-Id: d33b36d6-1cb7-4baf-6e66-08df4e2d0ddd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|36860700016|23010399003|1800799024|5023799004|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003|261102130727099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	AKqiWu31hGs7rwe6NSf/xgGODk8GSFWRDQvT3zH0gfm2NX4QYOBSKgM74V9geIHMMQrqpSroXOme+xnrjAzvQwf9SC0FqPHoZHZiWfJCW3epRLO1YApMzyBiGdYrfDxb4n9WayMAW0txlt0rgU5X47UZSqOeGF1yQjJ3l3+W3ERAkvYkCgWQsEMxQzCCymlA7HD4Vti+rle+1SoFnyyq7KpuKVGuXlDlVe+yPyZehQZtJbzFigp02adW/5+46HoVSPrL4flNCn1cNiYbaAQ552GpBstTiNTnEH0ElVO8OxziAQ7VIEU9tZojzvnY5VErIAc+HsCQWHeRxEQ6bu4OCah9WT8/CI6wKnMWRCgnu9cDHoYvM4S8f0XdLe2rPYJdoJ8Pddn5TxeTZLOKPrvU/StJfxwBMjj5GPXz25TV9f+uA+LfaCqWrXiaKVsdM1/YHb5qCv52Mb9exS6idGGt5jDHrsAs5b0qXUu0z9OVXkXMw2FHnR/esa8Lzv/9Kc1CWCDV49tZB2emrHIpGJxElcP4hQdjDVriuD6Az0VkUc73WPUhQNELQmvNpG0clNgAIOjV9n8fh+ZkjTwxqcJtu6ALNdzdCzQ4RYzmsYdEBpemY8WP4aDQb29u5765KcQHfQwR2rntCrxmK/1IQvuuEWPubaue2xXx3ifkyk48BHEM5JbQwfVajN906VgJ5tv7h2RLngf2oBbroD4J0reSww==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261102130727099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A+J/OG7WioPagLXtaqoCa0qJs5EYNl7l/amW8NESWR7wNg2ThmoQd0YZZNJV7nMbOr5SdKxpIHYyNnP4ZpKltDSUzm34VxDwMEVVCWhgIgFQE8tIHuEQfWYPAm9H3PSfW+G8hbNVv6Wg71bSlVdhSqKEZBK0CMadOfS37YzpIREt/xQrpl3yaQQazKD4GV1WR9Imdo0rKv4AhqnVKnp4qi80JigzfpyyqmikenB2bBdbrzub23Uk/MtaOrDf///kEuGmJzCLmpCGqKF7wAUn7Pj4eHP5xEyQ0nBM/MIE/ia7clUpLZPrt0AQBco9GL41ao/kAn74N19RUENiUWno/4mB5shEnHCCwLmylQo+2fbbMi8aAJJB7BLgNBpSHL8//tKooXwOo/fu72j/ZEny469/Qb6vSxOX9BYKFLdd499HAKTh6Dk4PaV0PMFnPSaF
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:25:52.1267
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d33b36d6-1cb7-4baf-6e66-08df4e2d0ddd
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000005B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB999095

From: Yishai Hadas <yishaih@nvidia.com>

mlx5 imported dma-bufs assuming they needed to support being moved.
To support this, mkeys were sized for the worst case: dma-buf size /
PAGE_SIZE. Many exporters do not require movable support, making this
overkill, such as when applications register GPU memory as a dma-buf
for peer-to-peer DMA.

Try a pinned, revocable attach first instead. When the exporter
grants it, the buffer is guaranteed not to move, so the mkey can be
sized exactly. Otherwise, fall back to today's existing behavior,
unchanged. Only that fallback requires CONFIG_INFINIBAND_ON_DEMAND_PAGING.

A pinned revocable import is revoked permanently when the exporter
invalidates the buffer, e.g. VFIO on a memory-disable or a reset. Unlike
a movable import, the MR is not restored when the exporter restores
access, and userspace has to register it again.

On a revoke the mkey is disabled with a UMR, so the device stops
accessing the buffer. A revoke cannot run while the MR is being
registered, as the reservation lock is held until the mkey is enabled.

This follows the same approach irdma already uses for pinned
revocable dmabuf import, commit 4707bf5f6c86 ("RDMA/irdma: Add
support for revocable pinned dmabuf import")

Co-developed-by: Chiara Meiohas <cmeiohas@nvidia.com>
Signed-off-by: Chiara Meiohas <cmeiohas@nvidia.com>
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
 drivers/infiniband/hw/mlx5/mr.c | 143 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 126 insertions(+), 17 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5/mr.c
index 3c59cfbbbd19f2c2acf51848b94e8301b66811ae..0ba82356963dd55646caaa46af4695ff87672144 100644
--- a/drivers/infiniband/hw/mlx5/mr.c
+++ b/drivers/infiniband/hw/mlx5/mr.c
@@ -443,7 +443,7 @@ static struct mlx5_ib_mr *alloc_cacheable_mr(struct ib_pd *pd,
 	struct mlx5_ib_mr *mr;
 	unsigned long page_size;
 
-	if (umem->is_dmabuf)
+	if (umem->is_dmabuf && !to_ib_umem_dmabuf(umem)->pinned)
 		page_size = mlx5_umem_dmabuf_default_pgsz(umem, iova);
 	else
 		page_size = mlx5_umem_mkc_find_best_pgsz(pd_to_mdev(pd), umem,
@@ -916,7 +916,8 @@ static const struct dma_buf_attach_ops mlx5_ib_dmabuf_attach_ops = {
 	.invalidate_mappings = mlx5_ib_dmabuf_invalidate_cb,
 };
 
-int mlx5_ib_dmabuf_mr_update_pas(struct mlx5_ib_mr *mr, u32 pdn, u32 flags)
+static int mlx5_ib_dmabuf_mr_update_pas_locked(struct mlx5_ib_mr *mr, u32 pdn,
+					       u32 flags)
 {
 	struct ib_umem_dmabuf *umem_dmabuf = to_ib_umem_dmabuf(mr->umem);
 	int access_mode = mr->data_direct ? MLX5_MKC_ACCESS_MODE_KSM :
@@ -926,12 +927,11 @@ int mlx5_ib_dmabuf_mr_update_pas(struct mlx5_ib_mr *mr, u32 pdn, u32 flags)
 	unsigned long page_size;
 	int err;
 
-	dma_resv_lock(umem_dmabuf->attach->dmabuf->resv, NULL);
+	dma_resv_assert_held(umem_dmabuf->attach->dmabuf->resv);
+
 	err = ib_umem_dmabuf_map_pages(umem_dmabuf);
-	if (err) {
-		dma_resv_unlock(umem_dmabuf->attach->dmabuf->resv);
+	if (err)
 		return err;
-	}
 
 	page_size = mlx5_umem_dmabuf_find_best_pgsz(mr_to_mdev(mr), umem_dmabuf,
 						    access_mode);
@@ -953,7 +953,6 @@ int mlx5_ib_dmabuf_mr_update_pas(struct mlx5_ib_mr *mr, u32 pdn, u32 flags)
 							      pdn);
 		}
 	}
-	dma_resv_unlock(umem_dmabuf->attach->dmabuf->resv);
 
 	if (err) {
 		mr->page_shift = old_page_shift;
@@ -964,7 +963,19 @@ int mlx5_ib_dmabuf_mr_update_pas(struct mlx5_ib_mr *mr, u32 pdn, u32 flags)
 	return 0;
 }
 
-static int mlx5_ib_init_dmabuf_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
+int mlx5_ib_dmabuf_mr_update_pas(struct mlx5_ib_mr *mr, u32 pdn, u32 flags)
+{
+	struct dma_resv *resv = to_ib_umem_dmabuf(mr->umem)->attach->dmabuf->resv;
+	int err;
+
+	dma_resv_lock(resv, NULL);
+	err = mlx5_ib_dmabuf_mr_update_pas_locked(mr, pdn, flags);
+	dma_resv_unlock(resv);
+	return err;
+}
+
+static int mlx5_ib_init_dmabuf_mr_locked(struct mlx5_ib_mr *mr,
+					 struct ib_pd *pd)
 {
 	struct mlx5_ib_dev *dev = mr_to_dev(mr);
 	u32 pdn;
@@ -974,7 +985,48 @@ static int mlx5_ib_init_dmabuf_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
 	else
 		pdn = to_mpd(pd)->pdn;
 
-	return mlx5_ib_dmabuf_mr_update_pas(mr, pdn, MLX5_IB_UPD_XLT_ENABLE);
+	return mlx5_ib_dmabuf_mr_update_pas_locked(mr, pdn,
+						   MLX5_IB_UPD_XLT_ENABLE);
+}
+
+static int mlx5_ib_init_dmabuf_mr(struct mlx5_ib_mr *mr, struct ib_pd *pd)
+{
+	struct dma_resv *resv = to_ib_umem_dmabuf(mr->umem)->attach->dmabuf->resv;
+	int err;
+
+	dma_resv_lock(resv, NULL);
+	err = mlx5_ib_init_dmabuf_mr_locked(mr, pd);
+	dma_resv_unlock(resv);
+	return err;
+}
+
+/*
+ * Revoke callback of a pinned revocable dmabuf MR. It runs under the dmabuf
+ * reservation lock, either on an exporter invalidation or from
+ * ib_umem_release() at deregistration. It returns void, and the caller
+ * unconditionally unmaps and unpins the buffer once it returns, so it
+ * disables the mkey with a UMR to stop the device from accessing it.
+ */
+static void mlx5_ib_dmabuf_pinned_revoke(void *priv)
+{
+	struct mlx5_ib_mr *mr = priv;
+	struct mlx5_ib_dev *dev = mr_to_dev(mr);
+	int err;
+
+	dma_resv_assert_held(to_ib_umem_dmabuf(mr->umem)->attach->dmabuf->resv);
+
+	err = mlx5r_umr_revoke_mr(mr);
+	if (err) {
+		mlx5_ib_warn(dev, "dmabuf mr revoke failed to disable mkey 0x%x, err %d\n",
+			     mr->mmkey.key, err);
+		return;
+	}
+
+	/*
+	 * Mark the key as disabled. If the UMR failed, deregistration destroys
+	 * the key instead of returning it to the pool.
+	 */
+	mr->revoked = true;
 }
 
 static struct ib_mr *
@@ -987,6 +1039,7 @@ reg_user_mr_dmabuf(struct ib_pd *pd, struct device *dma_device,
 	struct mlx5_ib_dev *dev = to_dev(pd->device);
 	struct mlx5_ib_mr *mr = NULL;
 	struct ib_umem_dmabuf *umem_dmabuf;
+	bool revocable_and_pinned = false;
 	u16 st_index = MLX5_MKC_PCIE_TPH_NO_STEERING_TAG_INDEX;
 	u8 ph = MLX5_IB_NO_PH;
 	int err;
@@ -995,12 +1048,23 @@ reg_user_mr_dmabuf(struct ib_pd *pd, struct device *dma_device,
 	if (err)
 		return ERR_PTR(err);
 
-	if (!pinned_mode)
-		umem_dmabuf = ib_umem_dmabuf_get(&dev->ib_dev,
-						 offset, length, fd,
-						 access_flags,
-						 &mlx5_ib_dmabuf_attach_ops);
-	else if (dma_device)
+	if (!pinned_mode) {
+		umem_dmabuf = ib_umem_dmabuf_get_pinned_revocable_and_lock(
+				&dev->ib_dev, offset, length, fd, access_flags);
+		if (!IS_ERR(umem_dmabuf)) {
+			revocable_and_pinned = true;
+		} else {
+			if (!IS_ENABLED(CONFIG_INFINIBAND_ON_DEMAND_PAGING)) {
+				mlx5_ib_dbg(dev,
+					   "dmabuf pin failed (%pe) and ODP is not supported\n",
+					   umem_dmabuf);
+				return ERR_CAST(umem_dmabuf);
+			}
+			umem_dmabuf = ib_umem_dmabuf_get(
+				&dev->ib_dev, offset, length, fd,
+				access_flags, &mlx5_ib_dmabuf_attach_ops);
+		}
+	} else if (dma_device)
 		umem_dmabuf = ib_umem_dmabuf_get_pinned_with_dma_device(&dev->ib_dev,
 				dma_device, offset, length,
 				fd, access_flags);
@@ -1025,6 +1089,8 @@ reg_user_mr_dmabuf(struct ib_pd *pd, struct device *dma_device,
 				access_flags, access_mode,
 				st_index, ph);
 	if (IS_ERR(mr)) {
+		if (revocable_and_pinned)
+			ib_umem_dmabuf_revoke_unlock(umem_dmabuf);
 		ib_umem_release(&umem_dmabuf->umem);
 		return ERR_CAST(mr);
 	}
@@ -1034,6 +1100,23 @@ reg_user_mr_dmabuf(struct ib_pd *pd, struct device *dma_device,
 	atomic_add(ib_umem_num_pages(mr->umem),
 		   &mr_to_mdev(mr)->priv.reg_pages);
 	umem_dmabuf->private = mr;
+	if (revocable_and_pinned) {
+		/*
+		 * Keep the reservation lock until the key is enabled, so an
+		 * exporter revoke cannot run on a half registered MR. A revoke
+		 * that is pending runs once we unlock, on a complete MR.
+		 */
+		err = mlx5_ib_init_dmabuf_mr_locked(mr, pd);
+		if (!err)
+			ib_umem_dmabuf_set_revoke_locked(umem_dmabuf,
+							 mlx5_ib_dmabuf_pinned_revoke,
+							 mr);
+		ib_umem_dmabuf_revoke_unlock(umem_dmabuf);
+		if (err)
+			goto err_dereg_mr;
+		return &mr->ibmr;
+	}
+
 	if (!pinned_mode) {
 		err = mlx5r_odp_create_eq(dev, &dev->odp_pf_eq);
 		if (err)
@@ -1120,8 +1203,7 @@ struct ib_mr *mlx5_ib_reg_user_mr_dmabuf(struct ib_pd *pd, u64 offset,
 	int mlx5_access_flags = 0;
 	int err;
 
-	if (!IS_ENABLED(CONFIG_INFINIBAND_USER_MEM) ||
-	    !IS_ENABLED(CONFIG_INFINIBAND_ON_DEMAND_PAGING))
+	if (!IS_ENABLED(CONFIG_INFINIBAND_USER_MEM))
 		return ERR_PTR(-EOPNOTSUPP);
 
 	if (uverbs_attr_is_valid(attrs, MLX5_IB_ATTR_REG_DMABUF_MR_ACCESS_FLAGS)) {
@@ -1476,6 +1558,12 @@ static int mlx5_umr_revoke_mr_with_lock(struct mlx5_ib_mr *mr)
 	return ret;
 }
 
+static bool is_pinned_revoke_dmabuf_mr(struct mlx5_ib_mr *mr)
+{
+	return mr->umem && mr->umem->is_dmabuf &&
+	       to_ib_umem_dmabuf(mr->umem)->pinned_revoke;
+}
+
 static int mlx5r_handle_mkey_cleanup(struct mlx5_ib_mr *mr)
 {
 	bool is_odp_dma_buf = is_dmabuf_mr(mr) &&
@@ -1484,6 +1572,23 @@ static int mlx5r_handle_mkey_cleanup(struct mlx5_ib_mr *mr)
 	bool is_odp = is_odp_mr(mr);
 	int ret;
 
+	if (is_pinned_revoke_dmabuf_mr(mr)) {
+		/*
+		 * Run the revoke callback if the exporter did not. A key revoked
+		 * by a UMR returns to the pool once the umem is released,
+		 * otherwise destroy it here. ib_umem_dmabuf_revoke() is
+		 * idempotent, so the release later does nothing more.
+		 */
+		ib_umem_dmabuf_revoke(to_ib_umem_dmabuf(mr->umem));
+		if (mr->revoked && mr->ibmr.frmr.pool)
+			return 0;
+
+		ret = destroy_mkey(dev, mr);
+		if (!ret && mr->ibmr.frmr.pool)
+			ib_frmr_pool_drop(&mr->ibmr);
+		return ret;
+	}
+
 	if (mr->ibmr.frmr.pool) {
 		if (!mlx5_umr_revoke_mr_with_lock(mr)) {
 			ib_frmr_pool_push(mr->ibmr.device, &mr->ibmr);
@@ -1569,6 +1674,7 @@ static int __mlx5_ib_dereg_mr(struct ib_mr *ibmr)
 
 	if (mr->umem) {
 		bool is_odp = is_odp_mr(mr);
+		bool is_pinned_revoke = is_pinned_revoke_dmabuf_mr(mr);
 
 		if (!is_odp)
 			atomic_sub(ib_umem_num_pages(mr->umem),
@@ -1576,6 +1682,9 @@ static int __mlx5_ib_dereg_mr(struct ib_mr *ibmr)
 		ib_umem_release(mr->umem);
 		if (is_odp)
 			mlx5_ib_free_odp_mr(mr);
+		/* Push after the release, mr->umem is not touched again */
+		if (is_pinned_revoke && mr->revoked && mr->ibmr.frmr.pool)
+			ib_frmr_pool_push(mr->ibmr.device, &mr->ibmr);
 	}
 
 	if (!mr->ibmr.frmr.pool)

-- 
2.49.0

