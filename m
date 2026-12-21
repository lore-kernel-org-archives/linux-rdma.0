Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856103;
	b=S5e/eLugPHSFFlR3A1yugbEwoLs9l15wE0wYRkGe5SOqFSPt3FXWKTJJ9X/x2BdW8myI
	 P67x4ODvgQ+Audg/t2QXNxvS0P79kItNg5wqxsWWE/79pA7ZJtNMjKddusIlc6YD7BSzj
	 bt6lC0Jm3Fa9RVWqxVm5aURPvRKxgnx5BTCXxx8T/OmBBOjO63iXIwpvRDP8uSCaFdwXD
	 4PpPy4+vQCeKtzXZWNBOeanMUkfoPj0+Bi0YHMkBiOScquFBddpg3QGmgy/hTGtuUGMn2
	 5orh9IN9CzzjsDQ0R+Tsyp7Ty7jmAJ1qAYaMUnSyFx7aHLA5R8FZ2p/zLK8GX6oF0Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856103;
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
	bh=THA62QNjno8RRExGBcPmXNx1KPD2Y+T85C+kSd/jBYI=;
	b=aq+79WOfivyJADItAfHOcqXnt4IzuwgdignSFamge7gXbAMXNq3Zvnr0TKeUiP0t0lZQ
	 hjAOYBVcrwZ08vUqaytMultpOoNE+iUeqBN3i5pxgfqhUNXXEMkxOqGbwc/Wta3IYc1WB
	 4PFOexH1Zyc6fJUjtk8RLhI4aNtVD4F6LAE9ThYVXMUXxmyrcSIXysQE3urgbUfonWvEp
	 UWb+RjUMyHyGxwnBo4URvWGqBmjew+z5rxCdvFf+GlZ1QuO7R5j6s8W+0bghLKGZGtCYk
	 lk/22njeV4Z9eqLEIa895XYs8NSY8PJG88rS42MvR8b33GQekpYIhLdbuDy5UeVjNhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gtJr4bdc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.41
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013041.outbound.protection.outlook.com [40.93.201.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856A4606A31A;
	Mon, 21 Dec 2026 12:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gtJr4bdc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQRFkv7xF/6O+nXiphMgUifH/6fqmBLtwreonyd9rK5YvETOWcqVgkZav8lI7JUFyuzs7djmSGkndfysCHonDBXRskHqkXMdxVvjnL184fyQ+g0dfHWm+HlfgCg5l0EI3fvOtvfxK4+TXRYqoY0WvWBPdC4rpEHOyOcsqVKKzBQdZ2FrvXf039wYJp6rEtRvdohTJuWUFukys4Zn2u0WvgS11jpzYpoJwWm4ZQsJ9eTfQtDC4WTHyBekMSYrN5FOK0Hi/g+43k1bL6R8SArlLaUS4Q6P4y934ad2j3SD8MW4hdkOmbfEJUjgm0swO+NU+/KCtQ0CW4FUo7EKDeTL1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=THA62QNjno8RRExGBcPmXNx1KPD2Y+T85C+kSd/jBYI=;
 b=uYg0UEkKbMeSssa4XZn2veg3kyxBBtXG2V8bkXIjhY9ehm2NvzJNzlcyJoxXnNblX0pIoQvQvfnqOAp1WyrVNM8JHQGf7dL3Fh7pQ5EFzHAL7MVY3fEET954ttxwW0ziP4U1oM1q+WQtDzdUOwnJBAqSkCiu0/KFw+82CMhCEte45XF46Zf4NjMEm8bwBVRqw//oj8k0aTRrKs52n/C4bocURKQr/w+W8wL+NQVRMwmMGpXyIH4Znh/Hr8kmEpG3Vr1IPNaUvLvuOKTdtfofR1basKKaKg3FufWqYyBQ5KIK/VQwwR5ZUF0rjZVThU4yETfTPYS3uPuTaB+w4FHCQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=THA62QNjno8RRExGBcPmXNx1KPD2Y+T85C+kSd/jBYI=;
 b=gtJr4bdcNIB0SQUldfbKZrg/SAmoq8d5QDi5otXBcmhC02hOhe9qy0M4Bsv/545NH7CKGgcqC0WIcXR2HTQwaJaQFJwN8gIug0WuWm7eztkccZE+duK6mje2W6CeN0sk9/Meqxp83PKMLHlyZX3d2TBkLtpV4GO1Efp88YBf+jw=
Received: from PH2PEPF00003851.namprd17.prod.outlook.com (2603:10b6:518:1::76)
 by CY5PR12MB6204.namprd12.prod.outlook.com (2603:10b6:930:23::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 12:28:18 +0000
Received: from CY4PEPF000392DA.namprd03.prod.outlook.com
 (2a01:111:f403:c936::2) by PH2PEPF00003851.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 12:28:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY4PEPF000392DA.mail.protection.outlook.com (10.167.247.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 12:28:17 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 06:28:16 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 04:28:16 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 06:28:14 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>
Subject: [for-next v7 2/5] RDMA/ionic: Use ib_umem_find_best_pgoff() for user ring page tables
Date: Mon, 21 Dec 2026 17:57:47 +0530
Message-ID: <20261221122750.2050493-3-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DA:EE_|CY5PR12MB6204:EE_
X-MS-Office365-Filtering-Correlation-Id: a9685056-8dd8-403a-3da2-08df5f5de45f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vxvC1yuOqWTPs40yMSx1DCOSSPsuvGKyZX243ull0wOY5vXJ4WzMq3S140Xd76k52R0m5ytKluH7NHPfMdlpX+BJVsBfq5ydP5+SvupcueEa95Hvld2NBscQ9UxIEJyX8T1x7aE/uyIoG4kpY9keUXnDpXV+SeBN0m5kFAkfMswcVPPfSKJIIN1hnpQCFBdmVDmUdfKRyi6H+TeBf9Brb8HaeOYfM/dJwrE+ScfQ+oO5+jzhVg4tq0gRyiAgiBTVJNEM2UxTpbhhpHaPb8gBhJwbhl02H5c32GfF6s1UML/QiI/yRrBmQRnR5bTHpgsSLogdU51+CcOIevYSyHldoQ0KOZJ+iKDrMk3oDvOOftW9PF1whJYMSPlJesiJfhvHgSFYp4fvTJTFcrm6yLaODNCM5mAsJk5esEguGmdiJNJF/uxkm/mCkVLvwI5qFbQI6ZHzkWZx3cy3vEiP0/KBtv1bvWNY3FLq0Q+L8dVj6UPrr1H102hvK5GLZPno7Cpuu6TWm7BCthHDWoTeT9Vad/1DgzLLcx/GKSePSeFvlmZG4kXUkevCxon2obkf5YY7FEnVAxSGQrJFI4E3M6yztaX1KpdRh7CHDkDRW5hqt4DqKCubaxRESDNbtK2fN1aJyoFe0s/rPg8fh4AwoJtHLdqJvE1r3obSuxVhdIt8tPyoCPV2NamwlnC9iH9y/IkcFa5uYgKz5XGtTOsgkoqKiw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	37/WBxC4hPyyeO3JDbaIDI+yzb1pTBPLsI3oYXUNyxLqWFNFn00LvJjU/FfnGdA+iNZYQaU7HyZL1uasK7DrrPJalA85R3cjzo0BT+91m0w9CMshk8DzoDI/PEY45Y71OK24GJy2oprEVWSmrCEV5hefuJDBAiy+kKAtNzVLcII1GrGqLpEwVxrnQqiZ4DimQUT1eIIVIl1ILgJkV5dISU6Sq8dO0MhsBgmMzMs8daVKAJyf3uNk2woOmkwocWKITwGuDcHhbmvc4cB3UHljCFAD0ypyR2AGbRTLe6R8LujIeyUXT+oJtbvUZIMdiHbao6zB3wO4Tz8h85pKUvV89H6iG0ciy5QZLGHFm2zUe4MIIIpxD/rtxuNRUZDcVUJ4uOahphNbKPm9u7UjlgrkvCdVvbjXXobeGdCRgm1IMBxPU4VgsY6iBzUVFVCEJmqP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:28:17.7065
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9685056-8dd8-403a-3da2-08df5f5de45f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392DA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6204

The device takes a user CQ, SQ or RQ ring as a list of pages and has
no field for an offset into the first page, so a ring must start on a
page boundary. Today this is enforced by rejecting a request address
that is not page aligned, and the page table is then built with a
fixed PAGE_SIZE.

Add ionic_pgtbl_init_ring(), which calls ib_umem_find_best_pgoff() with a
page offset mask of zero on the pinned umem and builds the page table
with the page size it returns. A ring that cannot be mapped this way
is rejected with -EINVAL, as before.

Only PAGE_SIZE is offered, so the device is given the same page list
as before. The check on the request address in ionic_validate_qdesc()
is removed.

A user ring that the device places in the controller memory buffer is
not given to the device as a page list, so its alignment is no longer
checked.

Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 .../infiniband/hw/ionic/ionic_controlpath.c   | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index 81bce49bf1ed..2b635a21441d 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -20,9 +20,6 @@ static int ionic_validate_qdesc(struct ionic_qdesc *q)
 	    !q->depth_log2 || !q->stride_log2)
 		return -EINVAL;
 
-	if (q->addr & (PAGE_SIZE - 1))
-		return -EINVAL;
-
 	/* Keep the shift counts below within the width of their types */
 	if (q->depth_log2 > order_base_2(IONIC_MAX_DEPTH))
 		return -EINVAL;
@@ -80,6 +77,25 @@ static void ionic_put_cqid(struct ionic_ibdev *dev, u32 cqid)
 	ionic_resid_put(&dev->inuse_cqid, bitid);
 }
 
+/*
+ * The device takes a user ring as a list of pages, with no offset into the
+ * first page, so the ring has to start on a page boundary.
+ */
+static int ionic_pgtbl_init_ring(struct ionic_ibdev *dev,
+				 struct ionic_tbl_buf *buf,
+				 struct ib_umem *umem, dma_addr_t dma)
+{
+	unsigned long pg_sz = PAGE_SIZE;
+
+	if (umem) {
+		pg_sz = ib_umem_find_best_pgoff(umem, PAGE_SIZE, 0);
+		if (!pg_sz)
+			return -EINVAL;
+	}
+
+	return ionic_pgtbl_init(dev, buf, umem, dma, 1, pg_sz);
+}
+
 int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   struct ionic_tbl_buf *buf,
 			   const struct ib_cq_init_attr *attr,
@@ -141,7 +157,7 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 		cq->credit = cq->q.mask;
 	}
 
-	rc = ionic_pgtbl_init(dev, buf, cq->umem, cq->q.dma, 1, PAGE_SIZE);
+	rc = ionic_pgtbl_init_ring(dev, buf, cq->umem, cq->q.dma);
 	if (rc)
 		goto err_pgtbl_init;
 
@@ -2091,8 +2107,7 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 				      (u64)qp->sq_cmb_pgid << PAGE_SHIFT,
 				      1, PAGE_SIZE);
 	else
-		rc = ionic_pgtbl_init(dev, buf,
-				      qp->sq_umem, qp->sq.dma, 1, PAGE_SIZE);
+		rc = ionic_pgtbl_init_ring(dev, buf, qp->sq_umem, qp->sq.dma);
 	if (rc)
 		goto err_sq_tbl;
 
@@ -2320,8 +2335,7 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 				      (u64)rq->cmb_pgid << PAGE_SHIFT,
 				      1, PAGE_SIZE);
 	else
-		rc = ionic_pgtbl_init(dev, buf, rq->umem,
-				      rq->q.dma, 1, PAGE_SIZE);
+		rc = ionic_pgtbl_init_ring(dev, buf, rq->umem, rq->q.dma);
 	if (rc)
 		goto err_rq_tbl;
 
-- 
2.43.0

