Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980995;
	b=CR7ItFIg75jMbVZdnUU+gG9WDeyxbEJJN8kv9BJgrvZHge5+lhMUqT8LIwqqdz7YLtDR
	 aISrogvEUKyEWpSm8QsRenTcJtjCVCHpNpxDyfsXV6F2yLndNebTSLar/vs/X5kZrsc0t
	 bRxFY06e8Z31dlPk9NQ9XCUQTX6Qw+h3W0Un35udATY0/TLip9+yOgyodN2xcERkVU0dP
	 GiqVk5DZro4MDsk544VQPCbl+asIx1CeDGth0bw93HQ7teK/WejxsJb6TFKK3y1f8nFiF
	 EToHrFAPv9jqBeyTQd/EpkTvOGB0j/2l15YkAAeN0QU3jS4mtmteDnwpKxBDsplkMQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980995;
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
	bh=yFJRCYtCRkG/47JbfZLRBJwXZ5GbpoOUCf2YdN5/1vg=;
	b=aeR3gnF08dEsHjPN9j9x+66MXpe/4nlU0tCkyMyR2G0KZNfGn71+0Q9ZzuwHH6RyJmlJ
	 XJdYaGKNI+7KpJw5xf6lYH/ZxKScGEJP8jj9LA3CgtedOo7csQDenE2MAEiFgmnXO5lXv
	 zJ+DSd6tX1Zf7abDvN5CEfNh5/Rmgf5vk4jRul2+sMYjfXBk2ZruB7NW3PQHsS/KB/82J
	 2Nogac47boos5/9mhs5AOfZHaqdTz7TBJ8EBzxbfAj77ih90BiGh156WozvBTkGjrbgdZ
	 wA8LTaLEks+8H3i3IhKHxvwiY2UUr+76ROETb7Zo7i97Ke5y2eN6Sy1ZNSULgwcnrEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aINglkEt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.64
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010064.outbound.protection.outlook.com [52.101.56.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EB1606A31D;
	Fri, 11 Dec 2026 09:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aINglkEt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kC/OgxxWkl08bBsBvapFOuZdJDpyApZcn/QFT6fsvab8Wtbm2rC6o8qVBG3jVszK0br+WtvjA1paJI+rxlgBi3JPDfGeDMkldGHUcrKxqwOUkTcU1HNZgopzUnn3hKc9TzCZEXVUkX6dAdZI9Ly9oAVIMgGCw39ZrI3BVTkw3/42Zo0HAkqiBxAEKaZ4KLVp9SKtZoSoHc1bU9DBkoDkxQg6cIkimqNmxmk9gtSX4ypaxi7bRDzHr8AdV491YttbHymaOI8rxXOE9Ckp84UcWbM78q9oLOH+rF8yWqGza82OUfCfGzXsZfN6veOxq9gLi6o0ex2iRYwlYt6kG2udHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yFJRCYtCRkG/47JbfZLRBJwXZ5GbpoOUCf2YdN5/1vg=;
 b=anxTyUK/jZ4fm6uNHO5RPGSgUqgTNUM4il3/4aTSArLN9M704jCqdBszjV5UpmdRWUrCYMVFjRtnCLGtVrGT7w+rAJwCLcRo+tmgwjGZjQr5JWubGTkx0nOqz0P3gT6/a+1FSrmELA2Ain7WygrVr0oVQ2EAMXIZvwG9xUCB7HZ1Hnqyq1vJc2H0lf4DvM2y2LXJsZwgheCi43kxNX8LjOD5P1R9bnPUzLKPzxCzUpI9yqYvPSJEhJb1SZsCpmlbr6Id82jgPx/Bm3j+K+LKX71yYZ7Ozcbj+24SlLNYM5Tn1tuDfeLprXmZrwb63fD1Je3F5W2TganmGx28eYiylg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yFJRCYtCRkG/47JbfZLRBJwXZ5GbpoOUCf2YdN5/1vg=;
 b=aINglkEteuewm7/CV2wY+onxcbfDJJ8VBF9PgsQeH/icRwKzyDDEDnRwLhE68O5LKCToJK2csznDqZ0/8sF+udOiO52VhxjBytcx/YoucdZnKfln+i2XhFt5TyTCDoqzxXhwMiUi3IRugNpbgWX5+ibScR7moG943reCbF6viUQ=
Received: from MW4PR02CA0001.namprd02.prod.outlook.com (2603:10b6:303:16d::21)
 by DS7PR12MB6285.namprd12.prod.outlook.com (2603:10b6:8:96::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 11 Dec 2026 09:23:09 +0000
Received: from MW1PEPF0001888D.namprd03.prod.outlook.com
 (2603:10b6:303:16d:cafe::91) by MW4PR02CA0001.outlook.office365.com
 (2603:10b6:303:16d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 09:23:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW1PEPF0001888D.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:23:08 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:58 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 03:22:56 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v6 5/5] RDMA/ionic: Accept QP SQ and RQ rings as ioctl umem attributes
Date: Fri, 11 Dec 2026 14:52:34 +0530
Message-ID: <20261211092234.1169845-6-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888D:EE_|DS7PR12MB6285:EE_
X-MS-Office365-Filtering-Correlation-Id: 4aab93b8-ef40-4717-cbb8-08df57685ee4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021135927099003|5023799004|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	mP2Oxp6CYmhgVQJaULzC/BRGjdjXexRzYCI/WQvLqykU2kDlHR3plDq7bB6qYEyuKX9ecGjDw2nX5q0a0k21Trq6ip/hA7542PN2o1KNqw4gwrs/PxKte5LvPbJ4YBuM21s1ZrH1JMAaOGaEqNEt1kfEnnULKvVB1WAQnVEocAAPWjRuvQHjC+B73wDfRisK5OJHHgAaEB5Yna0Nq+PwjVLxXrx1OqstVx4IjKLPUqkp0EBl08JrnkNgetw/etmZBT6qjbcz+dFN14qsPPNyEkIhqYKQSeIStthLFyQcKdkS59+E7guc3RGPhskdISbkqHgNxiOB4bxOZQV22h6UJs/iW/rvJcLQAkV8OuV0JJqvDGzspXb9NrCWNKQwIO8vJj6V2HEV3DhRM9YZR5ojM6CRDvx5dZr4EuMcdsXU/0a4wF5Utmm+ySZBqY0FyHAVluKzaOphuo6IgqDKGj1/+55acTYW57VTnZME5lg9jQ4y8w6DQKjUtsn3eUfagS6OWWIBBoiW/B9kAVll3Rj05mx0NTxBzYWiJmYmVWh3Ywzd1LAsmbgdACzRxNqeKMb8MCTmEh37WxaddS3flXjVAhLTbzEYRcgvDQSDUQ43Ha8qwuXM8hzLMCf+m/HbZorXVfsmwxucBHg7RmnMdZwnuHWh5Bo/ZnR/jJnGtJMjFw/8oPs82eS80nDoSWpHVBFzXIvsgUp0Yq9DUI9Dm5bObw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021135927099003)(5023799004)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pKsPM0z/HlgkikmS2H4KEoVCQV5GJl4CGPuFy+Jw0TkltxfZzjdO/OmQ3o4OPm1WAYolurUsMHMehD1scTOxrnAyG24x4YbLdd+OdEKzM2e51FMyPAAsBNZjF8e3zjkjWfTgHMylxHEPo6uzgkXxS9JOaoTVUvjdCer+op+sVHejKZvfpSsUvOfg71tP4J8CXn2fcZpAzUmHVfezFtochvhYJFW0fCsUjSli7Ku0Vx1oeqNipGx+JRQaE7Rb58EB2I6sw0/MCaHVur3G9u7H7dsNH/XZkve2RgmoNrj3BwcHuRMdyQK/dtigLsUtd0QlTM7hzrJl1UrbR/gguaarirfjrLVbztkb+vkjY/XcEN8IGcH+GcpkzMM2rhBrbkyfIzrdLc6MYqVDvE1iMllrHTJqMYksC3fmfr4S0bD+E8RNwFSQLUMT2Mbk78gtJhO3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:23:08.8826
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aab93b8-ef40-4717-cbb8-08df57685ee4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6285

Userspace passes each QP ring to create_qp as a
struct ib_uverbs_buffer_desc on the core attributes
UVERBS_ATTR_CREATE_QP_SQ_BUF_UMEM and
UVERBS_ATTR_CREATE_QP_RQ_BUF_UMEM. Those attributes are already
optional on UVERBS_METHOD_QP_CREATE.

ionic_get_user_q_umem() now pins a ring with ib_umem_get_attr_or_va().
The core resolves the descriptor, so the ring can be a virtual address
or a dma-buf and the driver does not look inside it. The qdesc address
is not used when the attribute is present. Without the attribute the
ring is pinned from the qdesc address, as before.

A ring passed in the attribute must be exactly the qdesc size, so the
page table given to the device covers the ring and nothing else. Any
other length is rejected with -EINVAL.

As for CQ rings, a dma-buf whose DMA segments are not page aligned is
rejected with -EINVAL when the page table is built.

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
 .../infiniband/hw/ionic/ionic_controlpath.c   | 49 ++++++++++++++-----
 include/uapi/rdma/ionic-abi.h                 |  2 +
 2 files changed, 39 insertions(+), 12 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index 37e012f0614b..c9fe95915aab 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -484,7 +484,8 @@ int ionic_alloc_ucontext(struct ib_ucontext *ibctx, struct ib_udata *udata)
 	resp.udma_count = dev->lif_cfg.udma_count;
 	resp.expdb_mask = dev->lif_cfg.expdb_mask;
 	resp.rcq_sign_bit = dev->lif_cfg.rcq_sign_bit;
-	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS;
+	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS |
+			  IONIC_CTX_CMASK_CQ_QP_BUF_UMEM;
 
 	if (dev->lif_cfg.sq_expdb)
 		resp.expdb_qtypes |= IONIC_EXPDB_SQ;
@@ -2031,7 +2032,8 @@ static void ionic_qp_sq_destroy_cmb(struct ionic_ibdev *dev,
 }
 
 static int ionic_get_user_q_umem(struct ionic_ibdev *dev, struct ionic_qdesc *q,
-				 struct ib_umem **umem_out)
+				 const struct uverbs_attr_bundle *attrs,
+				 u16 attr_id, struct ib_umem **umem_out)
 {
 	struct ib_umem *umem;
 	int rc;
@@ -2040,10 +2042,17 @@ static int ionic_get_user_q_umem(struct ionic_ibdev *dev, struct ionic_qdesc *q,
 	if (rc)
 		return rc;
 
-	umem = ib_umem_get_va(&dev->ibdev, q->addr, q->size, 0);
+	umem = ib_umem_get_attr_or_va(&dev->ibdev, attrs, attr_id,
+				      q->addr, q->size, 0);
 	if (IS_ERR(umem))
 		return PTR_ERR(umem);
 
+	/* The device is given the pages of the ring and nothing else */
+	if (umem->length != q->size) {
+		ib_umem_release(umem);
+		return -EINVAL;
+	}
+
 	*umem_out = umem;
 	return 0;
 }
@@ -2051,7 +2060,8 @@ static int ionic_get_user_q_umem(struct ionic_ibdev *dev, struct ionic_qdesc *q,
 static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 			    struct ionic_qp *qp, struct ionic_qdesc *sq,
 			    struct ionic_tbl_buf *buf, int max_wr, int max_sge,
-			    int max_data, int sq_spec, struct ib_udata *udata)
+			    int max_data, int sq_spec, struct ib_udata *udata,
+			    const struct uverbs_attr_bundle *attrs)
 {
 	u32 wqe_size;
 	int rc = 0;
@@ -2095,7 +2105,9 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_get_user_q_umem(dev, sq, &qp->sq_umem);
+		rc = ionic_get_user_q_umem(dev, sq, attrs,
+					   UVERBS_ATTR_CREATE_QP_SQ_BUF_UMEM,
+					   &qp->sq_umem);
 		if (rc)
 			return rc;
 
@@ -2309,7 +2321,8 @@ static void ionic_rq_destroy_cmb(struct ionic_ibdev *dev,
 static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 			 struct ionic_rq *rq, struct ionic_qdesc *qdesc,
 			 struct ionic_tbl_buf *buf, int max_wr, int max_sge,
-			 int rq_spec, struct ib_udata *udata)
+			 int rq_spec, struct ib_udata *udata,
+			 const struct uverbs_attr_bundle *attrs)
 {
 	u32 wqe_size;
 	int rc = 0;
@@ -2327,7 +2340,9 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_get_user_q_umem(dev, qdesc, &rq->umem);
+		rc = ionic_get_user_q_umem(dev, qdesc, attrs,
+					   UVERBS_ATTR_CREATE_QP_RQ_BUF_UMEM,
+					   &rq->umem);
 		if (rc)
 			return rc;
 
@@ -2424,6 +2439,7 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 	struct ionic_qp *qp = to_ionic_qp(ibqp);
 	struct ionic_ctx *ctx =
 		rdma_udata_to_drv_context(udata, struct ionic_ctx, ibctx);
+	const struct uverbs_attr_bundle *attrs = NULL;
 	struct ionic_qp_resp resp = {};
 	struct ionic_qp_req req = {};
 	struct ionic_cq *cq;
@@ -2432,6 +2448,8 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 	int rc;
 
 	if (udata) {
+		attrs = rdma_udata_to_uverbs_attr_bundle(udata);
+
 		rc = ib_copy_validate_udata_in(udata, req, rsvd);
 		if (rc)
 			return rc;
@@ -2510,7 +2528,8 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 
 	rc = ionic_qp_sq_init(dev, ctx, qp, &req.sq, &sq_buf,
 			      attr->cap.max_send_wr, attr->cap.max_send_sge,
-			      attr->cap.max_inline_data, req.sq_spec, udata);
+			      attr->cap.max_inline_data, req.sq_spec, udata,
+			      attrs);
 	if (rc)
 		goto err_sq;
 
@@ -2519,8 +2538,14 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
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
@@ -2529,7 +2554,7 @@ int ionic_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 		qp->rq.qid = qp->qpid;
 		rc = ionic_rq_init(dev, ctx, &qp->rq, &req.rq, &rq_buf,
 				   attr->cap.max_recv_wr, attr->cap.max_recv_sge,
-				   req.rq_spec, udata);
+				   req.rq_spec, udata, attrs);
 	}
 	if (rc)
 		goto err_rq;
@@ -3136,7 +3161,7 @@ int ionic_create_srq(struct ib_srq *ibsrq, struct ib_srq_init_attr *attr,
 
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

