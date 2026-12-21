Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856109;
	b=HfgSiIYCb+3Hh7Z9hK/6eHTn5IhH72izBbOhfKRdr46SZ5WwcQ4LFrU9zWZ+tt9ycFv7
	 ys/QX5uV29w1LzpYW0BEPgz1rThrkmOn9uw0vX9xE9NPPXAYcBX6qcxi9/cd8oWpBt/2c
	 yOW/lToc6xPPR7Zg4ASyI7HEKqRexKMqBL8v7YFquF7q40HyH+xenGNdLUmoPnOGV/7ND
	 z0cl+0KmA/uNq4YrPts+8SAM7cFP8r/OrOBpdRZeti4KH1yniDohMVrBHF/QjfiTdxAjQ
	 n7A0g8p46A9Su6/SQeno4ZSprjW5rhYGqC9rBtTV0vtWOs4nveL4v82H5LIW+E4m4Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856109;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=/utAYBOrJwXBtFoRS+c4drbwDeckwURS8CDSNsdpwbE=;
	b=2i4F2qNCyXLN5iABXjnfU63ZHuwcibbkIVtXze7XFQ1ia98ckdZ8I1VZjfNNyYB+pVHX
	 W0d7M1xy+bJCSN29q99D1Yd4wCU6/YgigmTXY8DloUgz1naxtwOJzlXWOLNXvuKalQ9ke
	 +Xei+T/F7W8DQoUjszM7cdZWi7Fvb47jVXwg0EWAq9ObBJsuRV43UgEu7BPAaNjR+bifV
	 Sdhhc6jGh2hYSh8mcxktTk9U3LrZJxLS5Hjf+Gzx5S7a0XGYoylDLX+1DqoKahD0ocS59
	 3AkGy4x/VBXoVKN6IqMj86jzyYi8oNr8BRLjIKoBrvEDzq9Ffuf3iMymrbPormda5ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AEGjszMe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.24
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011024.outbound.protection.outlook.com [40.93.194.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD91606A33C;
	Mon, 21 Dec 2026 12:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD91606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AEGjszMe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u864Zmdtt16zsNK7+QlrnhsUSbjkamRYUf1+30rqwImHTXD/7IEuebX6wMGmkYyq7mpTVDCS6Y2kyRXqgbRe1hS5D3d6cfeaAhJ5oNqGl4cuNErt+2UZmMyFNL2Mdi3RfIUrX8gpfPEkm5Xo8m2/xvwajqJoMuv0uXeSHhLvzViqht2ErZmPLN1R63xAWS9XKWpseYa8hwEMbXgun7bzAoRB6r6pY/4N8P+5asuY7H5EKAlfPgBdiNKKzWn6VVXWwXZZ5xIl7fhY+GIvnZZQJ0efWSMPjr8zm24c6gGlpAjJQXuexHs1Wtp8s3njRHtGlaY7HOy62rZMkFsI0t2gzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/utAYBOrJwXBtFoRS+c4drbwDeckwURS8CDSNsdpwbE=;
 b=kQVEBKtB0LfJmTu3EhvC57cbVkg3SXZWh5fWRKYPHgn6DrT7cBieF20QVUFaPDo+fwyHYV3U0TFeHhAHdp/av6QMWVCX7PVX0O5IuZGYCdsLK+OtHeuuQSBhLdO9dS2b/AzmfwpA4z6Zcglz2iWQVZbQltw6mrZNIT2nG1fOnPMMhCCxLV0azQOBJ9+IVi6N8+GDm6u75kY7vIN2dc28JCT/bKMtJzFXLQjTi/KMDpecvfURTdvI0MF1FU7krSphRMvT5Q1r1Of9R7Uqyzn6XD896YFy/bpv6KwdUHCnNnW7BJdMU/J73nY0RbyFK9glaruo6b6uRki1NH/Fpobzow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/utAYBOrJwXBtFoRS+c4drbwDeckwURS8CDSNsdpwbE=;
 b=AEGjszMekV4wT87IjjVpiVX1fp+KeochRiYwhcoTxJwgx9n1WWRf5j2TWT8q2Nn0VGB4a659F9rldf7ZgAPW+7iLWNPh+4xo2FlT93odDaHsvw5FtlDHERGnuOeUaE1XGtfH/4n9YTg/YJcbi5/olflejE+SZ8bTxRIoi8ZzDB4=
Received: from DM5PR07CA0055.namprd07.prod.outlook.com (2603:10b6:4:ae::41) by
 SA3PR12MB995558.namprd12.prod.outlook.com (2603:10b6:806:511::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:28:25 +0000
Received: from DS1PEPF00053450.namprd04.prod.outlook.com
 (2603:10b6:4:ae:cafe::59) by DM5PR07CA0055.outlook.office365.com
 (2603:10b6:4:ae::41) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 12:28:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS1PEPF00053450.mail.protection.outlook.com (10.167.23.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 12:28:25 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 06:28:24 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 06:28:22 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v7 5/5] RDMA/ionic: Accept QP SQ and RQ rings as ioctl umem attributes
Date: Mon, 21 Dec 2026 17:57:50 +0530
Message-ID: <20261221122750.2050493-6-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS1PEPF00053450:EE_|SA3PR12MB995558:EE_
X-MS-Office365-Filtering-Correlation-Id: ef6ab6c5-28e8-4aaf-b569-08df5f5de8b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|56012099006|11063799006|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VpbdooTABa1/y/CcBToNTt08vNY/IMcpeNOJKKibRdVxqMfZ/QrF3wWGCOkHEfOG39eBE7tYVfyDatstSvU7n5/aLU/ZXSIfINcXYkb++6eAsV5fFdNkUoo+GWpC5atbZ28UNDyooaHrDGLxlPLwJxFNKioyuisBJUmG6QwjCPHgiqYzJyVPK+ej1wk+WhwkYS8n5UTVsxtcHOpZ0GALOb/3sbuQlUkHkpHc7LA3L4RLUd3VsuIIhKPt8Qm68AZoW690rk+1N8rAoDATnQr+SIMuyX8xxWLBFbdOm1V+hnHvmmrNApCbc6vTjT4+5ORMtBPHEh5XXaxILikZRATGdlmpfQhAttZdPMJxreMk0nPILoAEwUblOLh7lXDtH1WX1vsWCz5nHNENmNoUvDOw3ka8DIEM7J9682r59oAW1hHUKVBBb5s5ZFpaMsS+bBPme9MqJsPuPdR4kiyNi0MOayx9VDIii61rfSRtMfh5JTuO1r01XWB3cdCHNluhl1VfDo0d62LqotvKkJob1Mpd/MLZobCHmXcyuCEeP3J1vyE7NEOM5Oa3ukI6IJUy5Yx2u/icLkxrQUoAJdWQzRWA2e2YzKD/GST8LiG/7nyxrbawNpZazAE5Aq3iTiGUKXp+bg2SSv6LUKcOazLMgZhxWyXLDRSAk2VthPoLyLDA8yt2iiyDQP7hFrOTKJSFDYLL4c40Ax7sxS0E7Xp50WN7ew==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	t9ZmnYjsEExiT7FIRIfCHpMoqE8YYbsaGy9II03e7AOXEU4nUEaGbYuwGd7MmW1UIyUt/LZyehfuQ2heHiAv2FMDkHvn7qLEDYD9a+BWPs7wzBasQA+dSyOMOhN1nAyuhPabYnqJRz/lXUl/3TE89dwnCAOr/rkOSRsIsR3scjEI43+cnu2Tvgg7RmQBlZevXoYay+PycgcOSymMzgysOsYC3Ro9VvUECubEktnsq45xtiifF5yCBIZrVLsWcNsIPe/OvbIBs6PpBSjvv+PipmI75Z4z7wy56v1vJ6D71YCD8X9sZpWqtF/lHwSVrPsQYoGx5NggUmsXfjCcAO/DDw2fsCoPfp/ajokD7uKt3iXzhao0n54+vmi9Q5xwvpztLcQkaF3zsKsNUFxckdhkqtlG4hCSSXndr8XjN6g1M6kgqLnJKFZuhS6yVrzROtIT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:28:25.0044
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef6ab6c5-28e8-4aaf-b569-08df5f5de8b8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS1PEPF00053450.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB995558

Userspace passes each QP ring to create_qp as a
struct ib_uverbs_buffer_desc on the core attributes
UVERBS_ATTR_CREATE_QP_SQ_BUF_UMEM and
UVERBS_ATTR_CREATE_QP_RQ_BUF_UMEM. Those attributes are already
optional on UVERBS_METHOD_QP_CREATE.

ionic_qp_sq_init() and ionic_rq_init() now pass the attribute bundle
and the attribute id to ionic_get_user_q_umem(). The core resolves the
descriptor, so the ring can be a virtual address or a dma-buf and the
driver does not look inside it. The qdesc address is not used when the
attribute is present. Without the attribute the ring is pinned from
the qdesc address, as before.

As for CQ rings, a ring passed in the attribute must be exactly the
qdesc size, and a dma-buf whose DMA segments are not page aligned is
rejected when the page table is built. Both fail with -EINVAL.

Access is 0, so the VA mapping direction stays DMA_TO_DEVICE. SRQ
creation passes no attribute bundle and still pins the qdesc address.
A QP on an SRQ has no RQ ring, so an RQ attribute on it is rejected
with -EINVAL, like a non-zero RQ qdesc.

Now that both CQ and QP rings are handled, advertise support with
IONIC_CTX_CMASK_CQ_QP_BUF_UMEM in the get_context response. Bits 1 and
2 of comp_mask are already used by the out-of-tree ionic driver, so
they are left reserved and the new capability takes bit 3.

ionic_qp_req is not changed, so a provider that does not send the
attributes still creates a QP on the write path.

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 .../infiniband/hw/ionic/ionic_controlpath.c   | 37 ++++++++++++++-----
 include/uapi/rdma/ionic-abi.h                 |  2 +
 2 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index 4ecc884b8cca..90e8bb76cb62 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -478,7 +478,8 @@ int ionic_alloc_ucontext(struct ib_ucontext *ibctx, struct ib_udata *udata)
 	resp.udma_count = dev->lif_cfg.udma_count;
 	resp.expdb_mask = dev->lif_cfg.expdb_mask;
 	resp.rcq_sign_bit = dev->lif_cfg.rcq_sign_bit;
-	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS;
+	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS |
+			  IONIC_CTX_CMASK_CQ_QP_BUF_UMEM;
 
 	if (dev->lif_cfg.sq_expdb)
 		resp.expdb_qtypes |= IONIC_EXPDB_SQ;
@@ -2039,7 +2040,8 @@ static void ionic_qp_sq_destroy_cmb(struct ionic_ibdev *dev,
 static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 			    struct ionic_qp *qp, struct ionic_qdesc *sq,
 			    struct ionic_tbl_buf *buf, int max_wr, int max_sge,
-			    int max_data, int sq_spec, struct ib_udata *udata)
+			    int max_data, int sq_spec, struct ib_udata *udata,
+			    const struct uverbs_attr_bundle *attrs)
 {
 	u32 wqe_size;
 	int rc = 0;
@@ -2083,7 +2085,9 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_get_user_q_umem(dev, sq, NULL, 0, 0, &qp->sq_umem);
+		rc = ionic_get_user_q_umem(dev, sq, attrs,
+					   UVERBS_ATTR_CREATE_QP_SQ_BUF_UMEM,
+					   0, &qp->sq_umem);
 		if (rc)
 			return rc;
 
@@ -2297,7 +2301,8 @@ static void ionic_rq_destroy_cmb(struct ionic_ibdev *dev,
 static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 			 struct ionic_rq *rq, struct ionic_qdesc *qdesc,
 			 struct ionic_tbl_buf *buf, int max_wr, int max_sge,
-			 int rq_spec, struct ib_udata *udata)
+			 int rq_spec, struct ib_udata *udata,
+			 const struct uverbs_attr_bundle *attrs)
 {
 	u32 wqe_size;
 	int rc = 0;
@@ -2315,7 +2320,9 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_get_user_q_umem(dev, qdesc, NULL, 0, 0, &rq->umem);
+		rc = ionic_get_user_q_umem(dev, qdesc, attrs,
+					   UVERBS_ATTR_CREATE_QP_RQ_BUF_UMEM,
+					   0, &rq->umem);
 		if (rc)
 			return rc;
 
@@ -2412,6 +2419,7 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 	struct ionic_qp *qp = to_ionic_qp(ibqp);
 	struct ionic_ctx *ctx =
 		rdma_udata_to_drv_context(udata, struct ionic_ctx, ibctx);
+	const struct uverbs_attr_bundle *attrs = NULL;
 	struct ionic_qp_resp resp = {};
 	struct ionic_qp_req req = {};
 	struct ionic_cq *cq;
@@ -2420,6 +2428,8 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 	int rc;
 
 	if (udata) {
+		attrs = rdma_udata_to_uverbs_attr_bundle(udata);
+
 		rc = ib_copy_validate_udata_in(udata, req, rsvd);
 		if (rc)
 			return rc;
@@ -2498,7 +2508,8 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 
 	rc = ionic_qp_sq_init(dev, ctx, qp, &req.sq, &sq_buf,
 			      attr->cap.max_send_wr, attr->cap.max_send_sge,
-			      attr->cap.max_inline_data, req.sq_spec, udata);
+			      attr->cap.max_inline_data, req.sq_spec, udata,
+			      attrs);
 	if (rc)
 		goto err_sq;
 
@@ -2507,8 +2518,14 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 		rq_buf.tbl_limit = 0;
 		rq_buf.tbl_pages = 0;
 
-		if (udata)
-			rc = ionic_validate_qdesc_zero(&req.rq);
+		/* A QP on an SRQ has no RQ ring of its own */
+		if (udata) {
+			if (uverbs_attr_is_valid(attrs,
+						 UVERBS_ATTR_CREATE_QP_RQ_BUF_UMEM))
+				rc = -EINVAL;
+			else
+				rc = ionic_validate_qdesc_zero(&req.rq);
+		}
 	} else {
 		if (udata && (req.rq_cmb & IONIC_CMB_ENABLE))
 			qp->rq.cmb = req.rq_cmb;
@@ -2517,7 +2534,7 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 		qp->rq.qid = qp->qpid;
 		rc = ionic_rq_init(dev, ctx, &qp->rq, &req.rq, &rq_buf,
 				   attr->cap.max_recv_wr, attr->cap.max_recv_sge,
-				   req.rq_spec, udata);
+				   req.rq_spec, udata, attrs);
 	}
 	if (rc)
 		goto err_rq;
@@ -3124,7 +3141,7 @@ int ionic_create_srq(struct ib_srq *ibsrq, struct ib_srq_init_attr *attr,
 
 	rc = ionic_rq_init(dev, ctx, &srq->rq, &req.rq, &buf,
 			   attr->attr.max_wr, attr->attr.max_sge,
-			   req.rq_spec, udata);
+			   req.rq_spec, udata, NULL);
 	if (rc)
 		return rc;
 
diff --git a/include/uapi/rdma/ionic-abi.h b/include/uapi/rdma/ionic-abi.h
index ac48fcd19a4f..abfc4c1e6001 100644
--- a/include/uapi/rdma/ionic-abi.h
+++ b/include/uapi/rdma/ionic-abi.h
@@ -24,6 +24,8 @@
 
 enum ionic_ctx_resp_comp_mask {
 	IONIC_CTX_CMASK_IONIC_FLAGS = 1 << 0,
+	/* bits 1 and 2 are reserved */
+	IONIC_CTX_CMASK_CQ_QP_BUF_UMEM = 1 << 3,
 };
 
 struct ionic_ctx_req {
-- 
2.43.0

