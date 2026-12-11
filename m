Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980977;
	b=kbbaL9AUcoUzXzVcFVucG+jpuTzjAthJd5FBVTNVZQhsvCSP+Twj1hoaINmE7Pw5R6yK
	 c/62dA+3D2JnfKOGLEEMLz6NwsdCl9Pe4D1SZqBZE+72voh48XKaJLqYC6uqjqfWrQO6h
	 wXcXNZrBqU580oZty6HZl5ty6sOJ9saCukDs+uUl8hfEqbd34nfkYAbX23i6RMMlyOAH5
	 MhFjGRYDkQx/R2UDn8U1Ab4yVhc9yLKq4fXIgF0XWYMY1MHPulPMqEUjQ1pRWCKL4eShK
	 zm7tpWODc1mVpPJuaezG5t3cOGFTwB2aSFJPDtlN7iKBLnq9jVERSG5t0aoIRD5jRqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980977;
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
	bh=SoWGkpycguIjsvdo7fFvHdWlA7gxR5BzAQWc3yXUF5U=;
	b=OJ54w+wuUergKZOrC82cu/Aco/rzYmfz69rH/WYKW7pYS3S8+wOmeELIF8z0+ot57WPD
	 nONNrafuImvkrFVG/6GnlluxzIV0c7Cr/NPW6xuZt25GSSDJ/xSlbzCHgAKeVNFpsaDEg
	 GHk2ktPfg471LdtbBaTRweBEoctOORdLoxjfdhJkMZtW0AkxchNzDj6j55dXO7RU92ZHK
	 Sju5Lk43Abke+NGeRUZFdJ+kpekP9aE7X8fwQOqD1ks+1vEZuwSxaPhdaTpyAZ7CUDNKV
	 FlMhAvJWINGOrXqKztRGP6M3jKoC+XBK/JOBZ6eA/RuXog3cQgaVPm0Ad0Kc2l3bw1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VpzwDAdy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.56
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010056.outbound.protection.outlook.com [52.101.61.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E97606A69A;
	Fri, 11 Dec 2026 09:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E97606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VpzwDAdy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cLLIqHS6YX1E0wlcJ4unwP/5DHOafP26CPvKcvBuCQuF1vozM0EtPQYPhMlPoQL5bU6mFNJPQEB7JV49l0+zzq2puDi4ZJDfqMgGR/rtVhrrdtHKyTOpj42sD9MNxlI/LSB8n6knWwkv6Vhnf1ySs/qU75rmpwuPJ0vXMvXd8oGCEXDYqJHPos6APrIRwpfWyiW7ec1sXlU9tl4S6fw5SwavjMoC013MyWu6OjTkx9hI3NoNnbHQ6cgYfpEK9debdWW2nOTf272uKlQSR3TFTjOguXSCknam7jcxY7bosw7cXFGR7uSHxz0K+i/mj6x0ZoF9dcrGGPV1E0sKcE4wjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SoWGkpycguIjsvdo7fFvHdWlA7gxR5BzAQWc3yXUF5U=;
 b=OHWboRnF+h2lZKAw+iGCL+6Z82PLw/QS1BXtwTZuuxv7SVZTzPNuALVhLa7pHgncoYV0gQLz/kgeR1fhrsGpkK/t2mX/RG4+6ZF5eUHPf2/AMO6lErxso/7J52v0eJs/Oe16+laitMDJCpJ7CUxmlAiAowg9WehNzC8FufiIs2776jl3MCJpABKaFP0lZCBlFcPlZPS/xzavwFadKFk8bXk8VhaO6oaJRuNicSeiVHyL52ZpPSUWkCMO6vqx3tc9KvtOpwyuJf5UiCesv+05gxu4f053joZs7+DzLFP/ZoFuBuREfPbYb9OjB3qszRtxkHRfsvd7CdErU4nx6dg7Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SoWGkpycguIjsvdo7fFvHdWlA7gxR5BzAQWc3yXUF5U=;
 b=VpzwDAdy9WZ1q5FREk5qzVbmjMvl6BptMu/pdZDLrk8MxHAYqVnMAlktijoL7kZD1EfLTmF2MHrryZ3Jb/Q2/XhYeByhdosAMmeEemYdZ6kxZaxMl/RJCspJvQcnmtuMrRqwHVjpb+BchbYol4CU8DjmxVoOGyg2b4iNEUpDFLg=
Received: from BN8PR04CA0045.namprd04.prod.outlook.com (2603:10b6:408:d4::19)
 by DS0PR12MB6415.namprd12.prod.outlook.com (2603:10b6:8:cc::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 09:22:52 +0000
Received: from BN3PEPF00022BBB.namprd04.prod.outlook.com
 (2603:10b6:408:d4:cafe::7a) by BN8PR04CA0045.outlook.office365.com
 (2603:10b6:408:d4::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 09:22:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BBB.mail.protection.outlook.com (10.167.248.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:22:52 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:51 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 03:22:49 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>
Subject: [for-next v6 2/5] RDMA/ionic: Use ib_umem_find_best_pgoff() for user ring page tables
Date: Fri, 11 Dec 2026 14:52:31 +0530
Message-ID: <20261211092234.1169845-3-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBB:EE_|DS0PR12MB6415:EE_
X-MS-Office365-Filtering-Correlation-Id: 64467dc5-95fd-4745-b00c-08df576854dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|376014|36860700016|11063799006|6133799003|22082099003|10067099003|18002099003|261021121427099003|56012099006|261021123027099003|261021135927099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	9AaWG50pCMNz1yXfoguLGkluQ1RAsOi1t1qtgrKn23KVtYsAwkkfFiQprRQQv4vgBbIMafSZUWeJOGpI0aas3YzJACFVLyn7OUwURT6LYFv1qkozRWJRb2NGPbYxQGln0XVqgwykp6lwOFmHEabXlxNXK7glj2V2jAcgRdlQTvpfwsgLag4ecUVYhmB7zKrStQ1k9/k4RqEsVbM+sjzjHPLGPUPor4HyK0VBj6hUc54WtrTduyP6cqrOB1DisBGdXU/J4K9usrLhYnlTS8/yQfSmEHDrt6YrK1+q6YdwQayNlD70YLnKChPQzJLSm7NlPtn9HZR5IXstTJwJ5m307+Ad75MN1r0y6MimM60n9AFx+ayKMHAUgNT4MyPG7JYxiiTS2S9TJlkFbKiurNMvxTZwLHGvcoNXr3YhodhrW0OXK0wXZp+WHO2pBi6ZvQMRzyWTwEpYszSvpGIF22WohtKb2xqdlgzRZzjYH6blx+TBf/ppSn+OVKm3VrQWk150Gqmse51zHcaRJYsK9f0r8/KSiIKrwW6XRZW6lkfrkEiklTpUUcBcqmTm4Z4yBNIVV+CCK5tFImsqz19g3ZEexXhZo1dZNYX/3MUY2OC7DauKNKwMfcB/s0jg2111ZODg5IUWInSinHI354JRgMtjADbqlluYYAjg6Ks4lhZlWZgEHHfg+P3vwMQNLiG5nD8qey1cRUN2aEbGvT9b1qdd6A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(11063799006)(6133799003)(22082099003)(10067099003)(18002099003)(261021121427099003)(56012099006)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	eeRr47MkJPF6aB+p0M9O9yHdoWw9Mwhpd5m3ROIqoLHe5/UgPZPxWBGu2so0v5HOtFybxWf6ryo4eDUB+63sCWOiOpj9S7pfDvMOhezhd7vnL7iYkYbPSi0SIh3z6g+FxAQUiXEo1NWrq+N078wpfqEpPymjRL5L3iTENuEObbEqHcW+9azKNpWYKBHbiycL5k/0yhqbADueodP7Mk/aJ7/Q2nFKVMAx2PFzdxsY8p+v/0Hyomu5lMBTz5Z1oZncocDOWi0OS6rU2KRbiw3+V22xpQX17ACR5LMrfXoVe+q/3HIMfi6RvV+9SjYjX3vv3uwE3vQ7aYRFnNnjaaMTHDcFcr9gAzbOesjKsSHTWn36/W0Nv4Jmsj5ybDmFWZFCNcGWeNGpxRqhakpklOPy2itdsPtUJypirmvv5OyHX8FdCfi5/SjVLQVnsOiaxGmY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:22:52.1504
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64467dc5-95fd-4745-b00c-08df576854dd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6415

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

Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 .../infiniband/hw/ionic/ionic_controlpath.c   | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index f1d88f52c6d5..fd4af41a1d0c 100644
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
 
@@ -2079,8 +2095,7 @@ static int ionic_qp_sq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
 				      (u64)qp->sq_cmb_pgid << PAGE_SHIFT,
 				      1, PAGE_SIZE);
 	else
-		rc = ionic_pgtbl_init(dev, buf,
-				      qp->sq_umem, qp->sq.dma, 1, PAGE_SIZE);
+		rc = ionic_pgtbl_init_ring(dev, buf, qp->sq_umem, qp->sq.dma);
 	if (rc)
 		goto err_sq_tbl;
 
@@ -2308,8 +2323,7 @@ static int ionic_rq_init(struct ionic_ibdev *dev, struct ionic_ctx *ctx,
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

