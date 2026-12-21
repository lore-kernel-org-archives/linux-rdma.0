Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856111;
	b=XSFfVgoedMSsFxa/URsYhbWmmCge6lCJ2aok/Z3NwFMCpo8Yn58PzVXu0vozLPElSanN
	 vvlsUpd7yWcBcHqbAF2f3aBFR/xnxg+tkKTYTzKK5Rxz2sYrLLVlmjrsVpT8U26gUcok5
	 lH8t1giiMoPiQgubQ0BAf8uf+Ywc9THnnzCxk0y69cmLxkKDDUI+NTftbIUq+bbsgw0m+
	 dzBEMnXfdWmtaKqoLSAwkbA7q+608lBVDOcriyYC8g6juP7BO81qBiGdcX7QgeGaW4036
	 KiTXs/oNQw8CXz1/M7+pQ3gR87pTyB9z/k/jrsKhcNud9vL6bOh1wM7vX8pWEkZgtVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856111;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=c7DxnBJcSP3bA9PNf9rO+UxuBUhzR9pCCAC/xnKBMBg=;
	b=FWf5UuzTAVE31yW84JmqNYhJTqTEPX3x8xaib4aP9Ny/CgOMVYSCFD5D1aDDKa7SjgpC
	 b0/R6Gxz6Zcrz0fAnfHmadNTXTwdWh6gibdkgKYcC4geQZ3Wb2OjJQuz3p7JDJzw3q8aK
	 Yro42DM6knwqu7OntIryGX7cQhLp3oVy01lYJRcU2I+uXKTRzJtVpLRHz9lKcemQVK+A9
	 rgPM2yXVmKiH+FK+POBWe5C8pKUQTLXZDHwAipO039lN8XzDMYJzzlI87VO0qtq0/pWiA
	 qn7irTqmAvEgliJ77IJERGJN5uMB5xl3IpJMsH/g5bekIv+eZGkPk8bKC1J19oS45tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2rAZeS2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.27
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012027.outbound.protection.outlook.com [40.93.195.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3027F606A33B;
	Mon, 21 Dec 2026 12:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3027F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2rAZeS2A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o9B+C2fK8GdN2J8F/d81rvqct44OByhuQo6ZbhD++RUuJuEEuIUM90eVDlnTB67Jup1WTYRv3fU5OfQ1F/ZK7NPoKv4T6nxQB2gScj9Jy+zKKVvsvFyqXd4+3umDktUVaRTSOK49wssb7s1LjjJ4OaILmvXYAJFeTluoFLO4EosVfUaSlVDhqblFbvEKSda6SIqE2idIU80imGXeb9KOaM9nBfY5sSODZrK9bJxGEvKflJ5XL6JkTcZ+R/gDBKkv2cK/0zrryima1yUHjSqcFtwjrPtcXkO4Rpncn2p7Cru9oHcli2+K87QhAESoxX6+JqtdF11z+PLaCaxwDF9xIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c7DxnBJcSP3bA9PNf9rO+UxuBUhzR9pCCAC/xnKBMBg=;
 b=rs167fRDgYv3Ql5ZbFAu9PpLr6bg8ItSTTm82ZKaaki6OMdiphDXt5YJRAKj2MXndQX9fkYVjjwhBRUcyP/8hvEy5qk/NOVTD/cFC0fXzaqOdSXvv/piJAh1wbnIq/eNL5pKEx835fNoYLi/ApTu8wia5KVR1zgy8yNcsMqFcFqtnoLQzf5sMCWRtjMDEfTMhVPk013wnvyrv7S9P0xfEDz66lkD1+CzsUxl2RmjkkP/Idiy1h3HZANKYd/BV0dgHg9rA1cAAhM2Pv+Vy/Hr7Dv2DQYEdnI8ct0IGtWGDBCRKyFZPUqVy6Gmr92g+RAUuoEcY3gWoEoeCEOJxTcHwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c7DxnBJcSP3bA9PNf9rO+UxuBUhzR9pCCAC/xnKBMBg=;
 b=2rAZeS2AXD1oJOAPddi8Pv/vBXeB+Z3+Lcg9BoGbc2MZfvW/XUlbo9m0oGmlcrC3Dne7vuCTfSvL6UhsKNvhOIuftt8qEHqxwCnEAA+BHjfc4XkxPvulklwNLtEENKUOBTwTiwsAQfSqMMXC/dmDKmGZJn5pqL5DM0IOktk1cSA=
Received: from DM5PR07CA0047.namprd07.prod.outlook.com (2603:10b6:4:ae::40) by
 DM4PR12MB5937.namprd12.prod.outlook.com (2603:10b6:8:68::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Mon, 21 Dec 2026 12:28:28 +0000
Received: from DS1PEPF00053450.namprd04.prod.outlook.com
 (2603:10b6:4:ae:cafe::7e) by DM5PR07CA0047.outlook.office365.com
 (2603:10b6:4:ae::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 12:28:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS1PEPF00053450.mail.protection.outlook.com (10.167.23.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 12:28:27 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 06:28:19 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 04:28:18 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 06:28:16 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v7 3/5] RDMA/ionic: Add a helper to validate and pin user rings
Date: Mon, 21 Dec 2026 17:57:48 +0530
Message-ID: <20261221122750.2050493-4-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221122750.2050493-1-abhijit.gangurde@amd.com>
References: <20261221122750.2050493-1-abhijit.gangurde@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053450:EE_|DM4PR12MB5937:EE_
X-MS-Office365-Filtering-Correlation-Id: 462bedd5-fe53-4649-f0f0-08df5f5dea78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261102123227099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	aTSDt+IE/GDN2jUsQoaT3MUcmxo1u9ZhKHJeyOfVQEgZfY8OVvGZCYK7557PotnCN7POAtbv6ztUNExklh+BAyebcrtm3ic2DtHroKA8JWag2VPU+M8OSLzYMPPy5HyeUszfZax8+7YitBrGUR0HtiKpUSsWkXAAz7LQSBVYyuNjT+b3ViWm26+q0KKe4utTnW5le9+DTb/5eVXeTIxv1XLmkx8IERiA8/nRUg1K/Z6GgEZys+DvBogPrSU5YnA+z4mhj7/psuV9YTC+JUrjFbpQZPHDKBKKRloYcHEcJne/4BKNfbY0rNyvRyiAOviz0YoFHk4FRxwo4kyjEcX3ACADbNT3V8NFK9YaJ7n3msFB/JfuqS+jyNm8961ZyxR5GUnBoEcqG9PdbdRgqdhpQoJtVTPz3ir2Gqt7u0XJQKyFVbQdpH6UfSmLZEpyVK57xXA6osyx+p9+3Mt0/lYSFGN7cSZbbGFtKrAj5xYJLg4o712i3gw8T13oP23YwIlZGRt9ny7uKAI4crbjjNKeM9YGsLjRqmzS+FUJ95/IN/HeLbaewbc+6yR7XlnXrlCZ9AxBbAyx4uHC5hCkUQUIwmZ1+IBS02QmZ2/Z96S3EHnNSFzeRqwVjAQatvpqKEDDTdxLHYZzFTmmZeyAgUa+MzJN1VnUrIJCyOfGx2SdHSvn++RwflMkCzDwtyqnBJovWGl8jrekU3CjHIS/HDCPKw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WJQss4by0kOepi2DXsKyq72oSO0BZUMR30YLxfPp5vBZvgcHWKrAV9/VEk1rteJWOGZSI4PYmYwqukom8sForh3Ww1GDgXj2Gz9aTs5ZUmFrv+tDY/jCBQxxYjLq2nFO0Hh7pEvt/Gy/EJ/uF9yybolWD5R2DPkOzJhKWkN74R3wfJJGPf37H06V5l3L51fReF02fghWkzF73aiMMQOic+2hwE+Lv9jYQP5LVfjg4mY8skqz5FxJDSVz4uyyd3VS6EYJm6gVmsGWG0DP6jXY2RealTOudO3m+xVenJqA4gj3Agp5oBc3DWvEXvy8LCUDUKD6myJYlhrzWq1SBT83dt9SCnLAtFQiwvoFforPYjXW77hTFeGVmC3it7spqmojrCjl3/wCYHGuC1cebKKEv/T6kvY1vs4XICM7z03pFNg1F/aw3w025WkB3ojhDtDT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:28:27.9489
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 462bedd5-fe53-4649-f0f0-08df5f5dea78
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS1PEPF00053450.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5937

ionic_validate_qdesc() rejects a user CQ, SQ or RQ ring when the
address in the request is zero. That only works while the request
address is the one place a ring can come from.

Add ionic_get_user_q_umem(), which validates the queue geometry and
pins the ring, and use it for CQ, SQ and RQ rings.
ionic_validate_qdesc() no longer looks at the address.

The helper pins with ib_umem_get_attr_or_va() and takes the attribute
bundle, the attribute id and the access flags from its caller. No
caller passes an attribute yet, so every ring is still pinned from
the request address.

CQ rings were pinned with ib_umem_get_cq_buf_or_va(), which maps
DMA_FROM_DEVICE. That helper is tied to the core CQ buffer attribute,
which describes a single buffer, while an ionic CQ can have two rings.
CQ rings are now pinned like the other rings, with
IB_ACCESS_LOCAL_WRITE, and are mapped DMA_BIDIRECTIONAL. SQ and RQ
rings keep access 0 and DMA_TO_DEVICE.

A zero address is no longer special-cased. Like any other unmapped
address, it fails with -EFAULT when the ring is pinned.

This prepares for rings passed as ioctl umem attributes, where the
buffer is described by the attribute and not by the request address.

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 .../infiniband/hw/ionic/ionic_controlpath.c   | 50 +++++++++++--------
 1 file changed, 28 insertions(+), 22 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index 2b635a21441d..9d0ce76a066b 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -14,10 +14,9 @@
 #define ionic_set_ecn(tos)   (((tos) | 2u) & ~1u)
 #define ionic_clear_ecn(tos)  ((tos) & ~3u)
 
-static int ionic_validate_qdesc(struct ionic_qdesc *q)
+static int ionic_validate_qdesc(const struct ionic_qdesc *q)
 {
-	if (!q->addr || !q->size || !q->mask ||
-	    !q->depth_log2 || !q->stride_log2)
+	if (!q->size || !q->mask || !q->depth_log2 || !q->stride_log2)
 		return -EINVAL;
 
 	/* Keep the shift counts below within the width of their types */
@@ -96,6 +95,28 @@ static int ionic_pgtbl_init_ring(struct ionic_ibdev *dev,
 	return ionic_pgtbl_init(dev, buf, umem, dma, 1, pg_sz);
 }
 
+static int ionic_get_user_q_umem(struct ionic_ibdev *dev,
+				 const struct ionic_qdesc *q,
+				 const struct uverbs_attr_bundle *attrs,
+				 u16 attr_id, int access,
+				 struct ib_umem **umem_out)
+{
+	struct ib_umem *umem;
+	int rc;
+
+	rc = ionic_validate_qdesc(q);
+	if (rc)
+		return rc;
+
+	umem = ib_umem_get_attr_or_va(&dev->ibdev, attrs, attr_id,
+				      q->addr, q->size, access);
+	if (IS_ERR(umem))
+		return PTR_ERR(umem);
+
+	*umem_out = umem;
+	return 0;
+}
+
 int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   struct ionic_tbl_buf *buf,
 			   const struct ib_cq_init_attr *attr,
@@ -129,18 +150,11 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 	INIT_LIST_HEAD(&cq->flush_rq);
 
 	if (udata) {
-		rc = ionic_validate_qdesc(req_cq);
+		rc = ionic_get_user_q_umem(dev, req_cq, NULL, 0,
+					   IB_ACCESS_LOCAL_WRITE, &cq->umem);
 		if (rc)
 			goto err_qdesc;
 
-		cq->umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
-						    req_cq->addr, req_cq->size,
-						    IB_ACCESS_LOCAL_WRITE);
-		if (IS_ERR(cq->umem)) {
-			rc = PTR_ERR(cq->umem);
-			goto err_qdesc;
-		}
-
 		cq->q.ptr = NULL;
 		cq->q.size = req_cq->size;
 		cq->q.mask = req_cq->mask;
@@ -2038,7 +2052,7 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_validate_qdesc(sq);
+		rc = ionic_get_user_q_umem(dev, sq, NULL, 0, 0, &qp->sq_umem);
 		if (rc)
 			return rc;
 
@@ -2052,10 +2066,6 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 
 		qp->sq_meta = NULL;
 		qp->sq_msn_idx = NULL;
-
-		qp->sq_umem = ib_umem_get_va(&dev->ibdev, sq->addr, sq->size, 0);
-		if (IS_ERR(qp->sq_umem))
-			return PTR_ERR(qp->sq_umem);
 	} else {
 		qp->sq_umem = NULL;
 
@@ -2274,7 +2284,7 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_validate_qdesc(qdesc);
+		rc = ionic_get_user_q_umem(dev, qdesc, NULL, 0, 0, &rq->umem);
 		if (rc)
 			return rc;
 
@@ -2287,10 +2297,6 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		rq->q.stride_log2 = qdesc->stride_log2;
 
 		rq->meta = NULL;
-
-		rq->umem = ib_umem_get_va(&dev->ibdev, qdesc->addr, qdesc->size, 0);
-		if (IS_ERR(rq->umem))
-			return PTR_ERR(rq->umem);
 	} else {
 		rq->umem = NULL;
 
-- 
2.43.0

