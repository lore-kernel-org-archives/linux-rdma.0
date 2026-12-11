Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980988;
	b=zvKioHgqsM9QwPJjjMWh2VMarnsBJ5VYQ4/2JJrBMhvaV3Mhr2BCrHKVPpBc5Gcjey4N
	 Kxt6V4ljXFnWWNbBHoO/w7TroNKX3iBRerTEWWQyUC2CBfSW2HcJ7RELNqnSSzG4m6hS9
	 mlLe669+rXgTrGkIQFgd8pRon3+nDxQTmK/zsbJG+X+KwJycrbyf5j8m6cNBbCvpOnZj4
	 T95M07Qb1vocQUkebNvAj8d1N5V2gMoMYN2HqUipU2pVsl8xfRfzzJs/I3xF5xLuwSVMC
	 n9m35dzvrs6G8QoeeoEP9VXBowj9ZZFWGuzrw+hU3P8X88g+/7UmRcP+7e/vmaiO/Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980988;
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
	bh=2CLmUt7kH4uKXVi+WDI9qemTAxksAUtZROzl0GAlPCs=;
	b=43+2Scu3MeMt7s8RUcPtSh9xZ32GC0TT5rjH1V2Petheuk74Dd4bcK2SVAukQTrPRI8n
	 bTtPSgxxoFH1hsNhPUSCxlMKFlXGiKJ8PEuP/hgPzSLqpF9JKegnAc9ggUXNZkIQ3BuM2
	 m0Rx+3qgFusQsOZhcOt1fLpEDzHtXiqKuEBgnd+JkgKbwiqz6nWsbssjpjsQBfiiUD4iQ
	 wPKvW9O97CnkSPpvDTuBm2owKRT84/nw0huNmLgQPd/pYQX9k2S5CuvM75TDVXCk4BeWO
	 HLdckyZVvUuFBkswpenjE6O1TJ2dxARAi0CJOjuej2yTmB37S2yX7ft6yBj9gPTSOPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hg72YAvq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.32
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013032.outbound.protection.outlook.com [40.107.201.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6464606A31D;
	Fri, 11 Dec 2026 09:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6464606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Hg72YAvq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lhCvW+b07ParVd/OayS+fPpXDpJRhpjwyrwQSVAlhfPB59N/xjXl45VhGJ6OyxRErL9sUzMIkb9MAzAZcKx38iZgAzr8c30z/qQF5Lfz8rnggaUW92ArGY2bHZsLdZJweZM2TIhIlC7SiWts07X/80jB/r0ZO8baRNT0o+d6yS38LJ0QCuLtXKC4OlhBF71lE3K3/ZHCR1cOBGV3jmkjk1XRVmfBJ1+SAPcxRiQcJrNOpciC7/H+4Rly45mKUpH2A1L79qYOTDrAt6aDr3pM45TFkHB2n07wKpuyUMoWItoy+s8zNF+NyNghhgX7rguZaL9BxWKCIVyfh6TMS1oqGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2CLmUt7kH4uKXVi+WDI9qemTAxksAUtZROzl0GAlPCs=;
 b=qyAiAYPw7ivTvZ2fLr4aQ7RcsXLX0e9raZpPwLdhjNPcDPNsIaepPsexw2gtXxI9/8pWnIilqaGTi/zOCjGFOyYE5hd9wqq6la6suXRXA9XtfOnJrFagc5OoxgyR7Wx/p/9d2QLIdibfN5XKr1nmqnuRW7ld6ZyTSeQLK2PmEAundwzgSa+VuYQYAYuYoLmwGOmjRf6A7KLDgngx6pfnvxRPzlgLiRvNVVNv7PnpDlUfWB1Efw6IwBSgYvA2hKEjsiXHrAgAplI6nGteHTcPeT8WNfIIXjqY0/NtsmIfXM4YB1zy7UgZm/JsLK9WdVrU1P96f44R4wrrdntLzWXbVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2CLmUt7kH4uKXVi+WDI9qemTAxksAUtZROzl0GAlPCs=;
 b=Hg72YAvqqwV6FFKisvVaGW0AJw3Recf2x4mWni+zb2HvmYDYInty2MVlQ2X1OjwkUOWYw6GxOvTob9AImnJpAyHTq1d5kUu2bteUk6IZqkhcGFjJLIdM2s+Z1rl7tPSlz35dylHSw/nxY3mpFA3d1fQR8JEqG6aP3mIQ5GN7Xss=
Received: from BYAPR05CA0076.namprd05.prod.outlook.com (2603:10b6:a03:e0::42)
 by LY0PR12MB639115.namprd12.prod.outlook.com (2603:10b6:404:216::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 09:23:04 +0000
Received: from MW1PEPF00018894.namprd03.prod.outlook.com
 (2603:10b6:a03:e0:cafe::4f) by BYAPR05CA0076.outlook.office365.com
 (2603:10b6:a03:e0::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 09:23:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW1PEPF00018894.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:23:04 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:54 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:53 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 03:22:51 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v6 3/5] RDMA/ionic: Add helpers to validate and pin user rings
Date: Fri, 11 Dec 2026 14:52:32 +0530
Message-ID: <20261211092234.1169845-4-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018894:EE_|LY0PR12MB639115:EE_
X-MS-Office365-Filtering-Correlation-Id: fdb7e532-5044-48ba-39f3-08df57685c0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|11063799006|22082099003|18002099003|10067099003|261028144727099003|261022105027099003|56012099006|261021135927099003|261102123227099003|261021123027099003|261009223027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	RXEcNndiMsMfyLaV/tjuHdzMN/7OaFxSSA+HP1yx0enRDrwMT+PMZzVjxXKH46oH0fD38DrYYsT0hCfZeGeyCltmryHZEojYR/RnsQktcFZ9yn3QDYBkh1nX2l71RW4Mq8GZrzvbSwmxgEtTN6CdnHhCYriMPilhBg08ZA9AK8igQNKN3hzqKeEjCUr59kB44OCD07sdwNBN7VvkH5zNlw1eaVcFg/kcMgjmu1KfVeO6P8NokYC8IhYcx4REPxgoWiXXtaPdZQ3m+TPU9nGEH3iOh7QgkuJd2bgfd7Vzrzfo5MLQLKl7PTn9R7fH0tB1hTEJRuMXSTGE5ChsRPAQ4Myj9pomkAnyDeeVzxI0aV/CWzninP0VrqhOOW65pJ/A80iMvxCCBr+79W74jR1ApWbRv2t2i593/dpvZkB5usOtiOQ/aMv3G4ANIRfrxa1MQ6R4decsOgqQQji1RvlfvYCV/pf1foZ8BCT8qyUjE3IrP9WZcOImc4gdej89cxhFH1jdcUGRuR3llHJ0CI8v+lAUMewRLLYusRVZpZZVy4BIe3xJpj7ncz8uDfPr5DPCWKpHyqg+SeRDw69P6rKvGKasd0iTYgR5q91OSnL2uxsgGGcG6483nybH9llbo9iXgKRYTdc2L2mCV3k2vGtfRSJvnMknHoPAaaEMAMxRH60XYY8PquDJPW8dh8iaha1JqKFt4G587yBiKlTbTP0SlQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(11063799006)(22082099003)(18002099003)(10067099003)(261028144727099003)(261022105027099003)(56012099006)(261021135927099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8uUCgCHpu2Z/Af+t7F5VjuY5gg02X2RogyesSuNvzE2cRRe6QTG/XP2+JUBPvWOZAMF91noPOJFZy2Z3pbq+CYke2h5+5iSCqOsKUAp3iSg+CRM3c9ZFW8PN1xjvxjvNnz0DNqv1vO3Va67uesNzu3ClJr4UKGayVqT6MZIAslWTvDDSiJY/O47W6kD4VIcYwfqjK6JfcSefrnKpIZvIVXbyD3LBONN5aHJ4che14fKF6Zq7Cmf3U6fUpALEMqKRGAgNA21TmuWoKtOPuhaUZKdQ10JhJJ07LtTtunSOZDzjaZ0+sOR27D/RMdxkIIqaWgsyexEUETnpsXGR3WZHGtoRwBRCGfui9PXF2DjlLnwcMwq4t69hN9D4nPeo0I7Lklr4D+MWOaUDBGSGdRo9GGYDPfmV1QbZP/XywEEj30kmVHjOHO6QAUKk23tlrQBN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:23:04.1678
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fdb7e532-5044-48ba-39f3-08df57685c0c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018894.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB639115

ionic_validate_qdesc() rejects a user CQ, SQ or RQ ring when the
address in the request is zero. That only works while the request
address is the one place a ring can come from.

Add ionic_cq_get_user_umem() and ionic_get_user_q_umem(), which
validate the queue geometry and pin the ring. ionic_validate_qdesc()
no longer looks at the address.

A zero address is no longer special-cased. Like any other unmapped
address, it fails with -EFAULT when the ring is pinned.

This prepares for rings passed as ioctl umem attributes, where the
buffer is described by the attribute and not by the request address.

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 .../infiniband/hw/ionic/ionic_controlpath.c   | 64 ++++++++++++-------
 1 file changed, 42 insertions(+), 22 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index fd4af41a1d0c..ad821d91a468 100644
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
@@ -96,6 +95,25 @@ static int ionic_pgtbl_init_ring(struct ionic_ibdev *dev,
 	return ionic_pgtbl_init(dev, buf, umem, dma, 1, pg_sz);
 }
 
+static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
+				  const struct ionic_qdesc *req_cq)
+{
+	struct ib_umem *umem;
+	int rc;
+
+	rc = ionic_validate_qdesc(req_cq);
+	if (rc)
+		return rc;
+
+	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
+					req_cq->size, IB_ACCESS_LOCAL_WRITE);
+	if (IS_ERR(umem))
+		return PTR_ERR(umem);
+
+	cq->umem = umem;
+	return 0;
+}
+
 int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   struct ionic_tbl_buf *buf,
 			   const struct ib_cq_init_attr *attr,
@@ -129,18 +147,10 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 	INIT_LIST_HEAD(&cq->flush_rq);
 
 	if (udata) {
-		rc = ionic_validate_qdesc(req_cq);
+		rc = ionic_cq_get_user_umem(dev, cq, req_cq);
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
@@ -1979,6 +1989,24 @@ static void ionic_qp_sq_destroy_cmb(struct ionic_ibdev *dev,
 	ionic_put_cmb(dev->lif_cfg.lif, qp->sq_cmb_pgid, qp->sq_cmb_order);
 }
 
+static int ionic_get_user_q_umem(struct ionic_ibdev *dev, struct ionic_qdesc *q,
+				 struct ib_umem **umem_out)
+{
+	struct ib_umem *umem;
+	int rc;
+
+	rc = ionic_validate_qdesc(q);
+	if (rc)
+		return rc;
+
+	umem = ib_umem_get_va(&dev->ibdev, q->addr, q->size, 0);
+	if (IS_ERR(umem))
+		return PTR_ERR(umem);
+
+	*umem_out = umem;
+	return 0;
+}
+
 static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 			    struct ionic_qp *qp, struct ionic_qdesc *sq,
 			    struct ionic_tbl_buf *buf, int max_wr, int max_sge,
@@ -2026,7 +2054,7 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_validate_qdesc(sq);
+		rc = ionic_get_user_q_umem(dev, sq, &qp->sq_umem);
 		if (rc)
 			return rc;
 
@@ -2040,10 +2068,6 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 
 		qp->sq_meta = NULL;
 		qp->sq_msn_idx = NULL;
-
-		qp->sq_umem = ib_umem_get_va(&dev->ibdev, sq->addr, sq->size, 0);
-		if (IS_ERR(qp->sq_umem))
-			return PTR_ERR(qp->sq_umem);
 	} else {
 		qp->sq_umem = NULL;
 
@@ -2262,7 +2286,7 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 		return rc;
 
 	if (udata) {
-		rc = ionic_validate_qdesc(qdesc);
+		rc = ionic_get_user_q_umem(dev, qdesc, &rq->umem);
 		if (rc)
 			return rc;
 
@@ -2275,10 +2299,6 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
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

