Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974195;
	b=wCEE/OG1A/KsccVh9rFTjGO7ClSGZ1ngLykO2lEsTTAlmKnckecf9oCmsrddKu40O9qV
	 TvTqOwTpcFZKkT1BIzqFUy/P6NTzIqr4grfRfIy17T8CT7gcxkPl1uz6xOhhjOyFq3+Ps
	 +OrxMfkbgjfxj/G6MUH3/FfUx4tsMXI/QQiXhCioiSRcSrY+jBs8FuAzxPSDErmEmfIAM
	 RWFn/j9VxWEcrjKItxHJ2r49ztevOoEnomVfdmMVMdqqtOW162G+MuUvo7tqBmfAENS+C
	 C+zFu/HvkFz8Z7gG6lXHdBdnPxuEQnKsYzdffMaIvEL84BC2/VRUiGO/LFQn6aYEHeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974195;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-NV-OnPremToCloud:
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
	bh=vd1K3yq+QiQv42oK7T14D2rw/1gKfmXR/Dsvj1HNTdg=;
	b=1VkP5nmLsFC/NzQLQjUHALr/eFOW6cjNZ1oTJfz8+/uLypbis1umpiLMtF/hxwu/K+vO
	 Ii0CRB9V9dTBiodXdgRp8k2JAiXFU7N2+AIrhMlBAJNK1laIndYQGcrcf+xPQxBWCoM1q
	 F9tPmGWSt12f4MwLugix2+3H6Qd7B9tcWBYLsOZisC601eyiMBOShrUoL4XoO7WXq5+Ue
	 gM7sUa5PkwxZmggSTJl2eiXjocfuHb+1QwU9NxOWpoJIW18Pw/oalkHbX7RxMKQqtGRsv
	 gnwyT0cgumPhbZUlpDW/i0XmF3D92x2hlGsVKh/s+sl68s8lxPZKlECS7ePDHU0KUbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jM4QMLXP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.47
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013047.outbound.protection.outlook.com [40.107.201.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 554A6606A334;
	Sun, 29 Nov 2026 17:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 554A6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jM4QMLXP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gf0RsyBnBc0F5jkyf6O/KfE2VZBiTO6ipB2IkN9pqEQoVs/lm+IW8RDj90HCuejYEUtZOvGSYKoooDLTGVadnZgmAHKSF9cVNzze+CA0M9bjysThPVOFuGbaks0dE60gugG+E2A/n51TowiUfeqr1FBJIWO8Tnf2fjMaYtuN2dBRzuP2YiLjkDd4J3tZKEjNjlIwNDFdBn0C0QdnP/c+iYgmbgE706taKnx1iaIrPpr/B0/l50/Y6gLa0GUsh4l2pHcTfkEhc6wUEx0+/WeCjjyMY3ClJRWZdfK82OBPCeg7VD8E3ZyQCWd5FPrHh4Y/bPto6VnVDo/nqThty5/PvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vd1K3yq+QiQv42oK7T14D2rw/1gKfmXR/Dsvj1HNTdg=;
 b=Oy+NL8Psb/wQClflS30kWqVrbzNrXYrLKfkyuej15pfsaW42Uqt7f130dpxprnD+KAFu5m1voieaiJ9YyfOsb1EfUUFYXSB2XNqijWiNmF2oAdmLM9UJuDsb1ksAiWk4ksFR/42F/cebv12m2gnsHO6M2a0t3bzgP1pSbutnRgawoDRiAZ5tv1MUJoJ00EUme4QJ7Yvp4GAXrCchzJeEhGyxDf9x767t9+HmOGcM7vzsu3GhWltY/C9u8xitaxPeoysHcwJj8lpNwrHbZbWXkxVb9tbKE0+YzQFoP5U5bRqXiXCsIFGkbti9xc+fqZP+z/YMc6pl/+H5u2Z4BBogFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vd1K3yq+QiQv42oK7T14D2rw/1gKfmXR/Dsvj1HNTdg=;
 b=jM4QMLXPfopfwb0FClpG5blTMrNwilMQbf/0uYbRus4OkidbU7pQ9Pea0sysGMR5Vs0q4lmRAKw9jOarG9F8pnO1enGYjPpsalb+40irCLhXxjCAEUz4G00ttShKBTk0g66OroZbWAzSmrERbIr6S9rk21Z3MxIfRQKOERin34YCsNeeN3yrxmDv2TPpTamy8jyIj7bnegDbCxrNoy94iiE+P68+Y+aH3F5qps3h58I+bUJBs/IFO0l5t2CQLhA1ykt1+UTT/KABYyI5hfLsR5zM7wsymh19863xBJYzSc3x4AehRrGdAeU435Q4fMVQNadDyeWcjaUdJEqe8QRVNg==
Received: from BN9PR03CA0369.namprd03.prod.outlook.com (2603:10b6:408:f7::14)
 by BY5PR12MB4131.namprd12.prod.outlook.com (2603:10b6:a03:212::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sun, 29 Nov
 2026 17:43:10 +0000
Received: from LV8PEPF00000068.namprd03.prod.outlook.com
 (2603:10b6:408:f7:cafe::84) by BN9PR03CA0369.outlook.office365.com
 (2603:10b6:408:f7::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:43:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000068.mail.protection.outlook.com (10.167.248.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:09 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:02 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:01 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:57 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 11/21] RDMA/mlx5: Add shadow FIFO infrastructure for UMR completions
Date: Sun, 29 Nov 2026 19:41:36 +0200
Message-ID: <20261129174146.34295-12-yishaih@nvidia.com>
X-Mailer: git-send-email 2.18.1
In-Reply-To: <20261129174146.34295-1-yishaih@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000068:EE_|BY5PR12MB4131:EE_
X-MS-Office365-Filtering-Correlation-Id: f293afe3-2220-41fe-eaa5-08df4e403c03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|261021133027099003|261021130227099003|10067099003|11063799006|56012099006|5023799004|261026121527099003|261026135527099003|261026130827099003|261021135927099003|261022115727099003|261021121427099003|261026140227099003|261028144727099003|261021123027099003|261022075727099003|261102123227099003|261022105027099003|261022113327099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	VcQauC/o1YiTftU1BJyRg/qpVWLgiN2lYoo1EOcV4YXGqhPuCN3pZZw3koQuWVqzqgJCgBBi4l9sqGYEY2LZJcOgQZCjyxDx3VZ+eSnE2K1a3E3zPO6GPXs1J/7EM979zFAhlcCbVdLn9lQw7COy4Ez2PGYbG9p7h7baNQDaB4LENdr5I7yy1iWKEy38TCRs4YalNvsIo4v3HI7ubj3Ggn7UwHjSzFQYN6/Vc30iHE3XMk/6SnWPx4puT9TUh+fJ1WvM9Ef5ki9A+qFuJ7/AC6ceoYvTjIg4S09rT8F4/GbptFlanddeF3Y+PWL3cQDt1ta7UBMTDTquY16OS4fQIBbER7s3wNZAsnpP0A98N6R6znUjEFizhYTo0kOYSmQi7ZaI6M08uBbMmiynuZwwNOdWkzNRuQAkgE5Vo4lQ7/+uU/tuQlChC0FDesYfmuDwd9txqjCMxZZiPjznU/KyZ4fZ3VJoAL+5V9zjTYlD6wHQ9yjJZFk5NzoqAiYmoVWSmPiBsDsRGMc319r9iy3mjYpJ7m3aC0eDdRXrCCETf+Og3qfth6yEGePI7pXD3bmcPyOwUl4uW2ccKmob+8s5wu+FtsXi+ohBqMWk37fj5TAYFTnugffQUJgJMIT0qxmEZ1o+3rNo5zYPi/hSTkHte8kaOSsOghSUzJdWORJf/n8oRIcWGyPXWSzpcA+nVnOuvUOFqWR3GD7GksrHA5JpYg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(261021133027099003)(261021130227099003)(10067099003)(11063799006)(56012099006)(5023799004)(261026121527099003)(261026135527099003)(261026130827099003)(261021135927099003)(261022115727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ioVpwH2CToLScCAO8fiqd6GieYVHtDggUr9eUym+Fyqr70Y3lqfZ/eO6jflx4pvzqpG/Wc3QD85pEFPlL2PhSJdSDtj7paQV/CTzhUgiAO/L0KWGFQEAfimnQA2vT3d092vjTgtAtzp27CLeP3Ao0+WIG3Cfqwn0nRh0yvi5/X60wUB4KmGjvLQ4fjoyWM0ErnDKnwqik4l2jLT7FjZls9r123ZhkmhasXPPbMOApXTxGObWIlmaf31r4rCWyqOdKFG1AYr8f4BaPT6hqJT9b4lMXm2kTjPxq24TmienIhewuQuaxCT+ovtvWZA6PEZm1ku3ZjKXmABjXpCF8d48vUzDeIAb+61ezEL5tc5J40Df6Wp45EfajdwHl/jN9IzxWi0xBy96c4kGRjE1qbe7z8zZq4bKfTYV5jhsYQWDsX9dYanKgyrz5HFUhBD/J0qm
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:09.9911
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f293afe3-2220-41fe-eaa5-08df4e403c03
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000068.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4131

The UMR CQ is polled by the generic path, which finds the completed
request by indexing qp->sq.wrid[] with the CQE wqe_counter. A hostile
NIC can forge it to complete a request other than the one that really
completed, or one that is not pending at all.

The UMR QP signals every WR, and its send queue completes in posting
order. In adversarial mode, keep a FIFO of the posted UMR contexts, so
a follow-up patch can check each CQE against the oldest pending
request instead of trusting it. Each context also records the
SQ producer counter it was posted at, as its address alone doesn't
identify the post: it is usually on the stack and reused across posts.

Nothing consumes the FIFO yet.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/mlx5_ib.h | 10 +++++++
 drivers/infiniband/hw/mlx5/umr.c     | 43 +++++++++++++++++++++++-----
 drivers/infiniband/hw/mlx5/umr.h     |  6 ++++
 3 files changed, 52 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/mlx5_ib.h b/drivers/infiniband/hw/mlx5/mlx5_ib.h
index 60c454a8c6ac..fdc2e9de8548 100644
--- a/drivers/infiniband/hw/mlx5/mlx5_ib.h
+++ b/drivers/infiniband/hw/mlx5/mlx5_ib.h
@@ -759,6 +759,12 @@ enum {
 	MLX5_UMR_STATE_ERR,
 };
 
+#define MLX5_UMR_MAX_WR 128
+static_assert((MLX5_UMR_MAX_WR & (MLX5_UMR_MAX_WR - 1)) == 0,
+	      "MLX5_UMR_MAX_WR must be a power of two for FIFO index masking");
+
+struct mlx5r_umr_context;
+
 struct umr_common {
 	struct ib_pd	*pd;
 	struct ib_cq	*cq;
@@ -772,6 +778,10 @@ struct umr_common {
 	unsigned int state;
 	/* Protects from repeat UMR QP creation */
 	struct mutex init_lock;
+	/* Posted UMR contexts in posting order, adversarial_mode only */
+	struct mlx5r_umr_context **pending;
+	u32 pending_head;
+	u32 pending_tail;
 };
 
 struct mlx5_ib_port_resources {
diff --git a/drivers/infiniband/hw/mlx5/umr.c b/drivers/infiniband/hw/mlx5/umr.c
index 9688b8094e6a..7e71224cd016 100644
--- a/drivers/infiniband/hw/mlx5/umr.c
+++ b/drivers/infiniband/hw/mlx5/umr.c
@@ -98,9 +98,7 @@ static int umr_check_mkey_mask(struct mlx5_core_dev *mdev, u64 mask)
 	return 0;
 }
 
-enum {
-	MAX_UMR_WR = 128,
-};
+#define MAX_UMR_WR MLX5_UMR_MAX_WR
 
 static int mlx5r_umr_qp_rst2rts(struct mlx5_ib_dev *dev, struct ib_qp *qp)
 {
@@ -181,6 +179,16 @@ int mlx5r_umr_resource_init(struct mlx5_ib_dev *dev)
 	if (ret)
 		goto destroy_qp;
 
+	if (dev->ib_dev.adversarial_mode) {
+		dev->umrc.pending = kcalloc(MAX_UMR_WR,
+					    sizeof(*dev->umrc.pending),
+					    GFP_KERNEL);
+		if (!dev->umrc.pending) {
+			ret = -ENOMEM;
+			goto destroy_qp;
+		}
+	}
+
 	dev->umrc.cq = cq;
 
 	sema_init(&dev->umrc.sem, MAX_UMR_WR);
@@ -208,6 +216,7 @@ void mlx5r_umr_resource_cleanup(struct mlx5_ib_dev *dev)
 	/* After device init, UMR cp/qp are not unset during the lifetime. */
 	ib_destroy_qp(dev->umrc.qp);
 	ib_free_cq(dev->umrc.cq);
+	kfree(dev->umrc.pending);
 }
 
 int mlx5r_umr_init(struct mlx5_ib_dev *dev)
@@ -236,7 +245,8 @@ void mlx5r_umr_cleanup(struct mlx5_ib_dev *dev)
 }
 
 
-static int mlx5r_umr_post_send(struct ib_qp *ibqp, u32 mkey, struct ib_cqe *cqe,
+static int mlx5r_umr_post_send(struct ib_qp *ibqp, u32 mkey,
+			       struct mlx5r_umr_context *ctx,
 			       struct mlx5r_umr_wqe *wqe, bool with_data)
 {
 	unsigned int wqe_size =
@@ -244,6 +254,8 @@ static int mlx5r_umr_post_send(struct ib_qp *ibqp, u32 mkey, struct ib_cqe *cqe,
 			    sizeof(struct mlx5r_umr_wqe) -
 				    sizeof(struct mlx5_wqe_data_seg);
 	struct mlx5_core_dev *mdev = qp_to_mdev(ibqp);
+	struct mlx5_ib_dev *dev = to_dev(ibqp->device);
+	struct umr_common *umrc = &dev->umrc;
 	struct mlx5_ib_qp *qp = to_mqp(ibqp);
 	struct mlx5_wqe_ctrl_seg *ctrl;
 	union {
@@ -266,13 +278,30 @@ static int mlx5r_umr_post_send(struct ib_qp *ibqp, u32 mkey, struct ib_cqe *cqe,
 		goto out;
 
 	qp->sq.wr_data[idx] = MLX5_IB_WR_UMR;
+	if (dev->ib_dev.adversarial_mode) {
+		/* mlx5r_finish_wqe() advances cur_post, so record it first */
+		ctx->wqe_ctr = qp->sq.cur_post;
+	}
 
 	mlx5r_memcpy_send_wqe(&qp->sq, &cur_edge, &seg, &size, wqe, wqe_size);
 
-	id.ib_cqe = cqe;
+	id.ib_cqe = &ctx->cqe;
 	mlx5r_finish_wqe(qp, ctrl, seg, size, cur_edge, idx, id.wr_id, 0,
 			 MLX5_FENCE_MODE_INITIATOR_SMALL, MLX5_OPCODE_UMR);
 
+	/*
+	 * Push to the shadow FIFO before the doorbell, so the entry exists
+	 * before a CQE for it can arrive. A hostile NIC can post a CQE before
+	 * the doorbell, so the UMR CQ poller, on another CPU, can't rely on
+	 * the doorbell to see ctx->wqe_ctr and ctx->cqe.done with the entry.
+	 * Publish it with a release, which pairs with the poller's acquire.
+	 */
+	if (dev->ib_dev.adversarial_mode) {
+		smp_store_release(&umrc->pending[umrc->pending_tail & (MAX_UMR_WR - 1)],
+				  ctx);
+		umrc->pending_tail++;
+	}
+
 	mlx5r_ring_db(qp, 1, ctrl);
 
 out:
@@ -302,7 +331,7 @@ static int mlx5r_umr_recover(struct mlx5_ib_dev *dev, u32 mkey,
 	 * This will ensure that all the previous WRs got a completion before
 	 * we set the QP state to RESET.
 	 */
-	err = mlx5r_umr_post_send(umrc->qp, mkey, &umr_context->cqe, wqe,
+	err = mlx5r_umr_post_send(umrc->qp, mkey, umr_context, wqe,
 				  with_data);
 	if (err) {
 		mlx5_ib_warn(dev, "UMR recovery post send failed, err %d\n", err);
@@ -383,7 +412,7 @@ static int mlx5r_umr_post_send_wait(struct mlx5_ib_mr *mr,
 			continue;
 		}
 
-		err = mlx5r_umr_post_send(umrc->qp, mkey, &umr_context.cqe, wqe,
+		err = mlx5r_umr_post_send(umrc->qp, mkey, &umr_context, wqe,
 					  with_data);
 		mutex_unlock(&umrc->lock);
 		if (err) {
diff --git a/drivers/infiniband/hw/mlx5/umr.h b/drivers/infiniband/hw/mlx5/umr.h
index 5f5af250d534..00d40ca1cc78 100644
--- a/drivers/infiniband/hw/mlx5/umr.h
+++ b/drivers/infiniband/hw/mlx5/umr.h
@@ -89,6 +89,12 @@ struct mlx5r_umr_context {
 	struct ib_cqe cqe;
 	enum ib_wc_status status;
 	struct completion done;
+	/*
+	 * SQ producer counter the WQE was posted at, matched against the CQE
+	 * wqe_counter in adversarial_mode. Unlike the context address, which
+	 * is reused across posts, or the ring slot, it identifies the WQE.
+	 */
+	u16 wqe_ctr;
 };
 
 struct mlx5r_umr_wqe {
-- 
2.18.1

