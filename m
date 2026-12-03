Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296116;
	b=k9yFf57K92c8CwfH/ukSVrT/cWHDpcZzufhfr1NYNw/Vd7WSOrxXGajsYEtKE4R63lCc
	 bgmbrJsF8Xm12FtbT59oJnfDZHyJKkxx7JsI314lxu7KuTBOY07bN6yEsp6UwXiDrz/4e
	 exosvjxkOyfoQtpGCnQQP31qENZXbJy+p4TMQcV7yXsWyd2Grg+8/vo1SruEw1DENZoGK
	 CaImk2zyxqxyUfh5WU7h1hHCbLXJEqAiEeUJXzGEOeF8e4B13nLL6d2FQ87PUaHHF5/zE
	 WHwZ6+wF6o8biEhEtGDCRec3bikt1NWXviqX/CSM6hFKCOJx8uxwLreVSrXuumM9SHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296116;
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
	bh=6FhKQxdfKPEor1L87IM5EOXRbqWo264wO1VEh0QXUG4=;
	b=FAmWKdSOBp4hlx7PYOIBE+g04eM3buruqxUy/3mypwGfaJTQ1gnTGhtH6gOQ3u59D4fJ
	 cax58JybY5LFb/7UEvIEumMnbPE9B5mLnwWNHe+2YGuKxltBXbeRunSRhFJ8LSVOKR95e
	 bOkBuxnkuJikaDAQAAkO9GOHpfogbTXh4wLECKR6n3dxJuGuWrNrdEhfK8NZIlLtf7BNV
	 +HDhREFxz2zytK/ZxvtgRfY5BXIol+3pLGr0YtA2l0G6RmwogLpJYemYpLrdF5kuzH07e
	 HISZ6g1utvQSBddxc/0DS4ScwKTnqCyCj4kG1uBko3lmBCVnRXgfPApeoHKpCSmh61w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XUYmOfRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.59
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013059.outbound.protection.outlook.com [40.93.201.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E42606A680;
	Thu,  3 Dec 2026 11:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E42606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XUYmOfRa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ErvlS0boHcMBXyy5KrxnLzNa76k9zopxSHB3swaKn4kdsPnq7ZzUSkf+jltYRryd2dLVUHn0dY73a1yt+VmneGlILKegRjm6SZ3dGE5OPuWzJkFrAAF3UPsdelX+D05CIbUg2hOHlkybt3rNj8gnE9+XYcWwn9Y70m3yE+4B10kvLx/d/uN/hF0kmH+DREeWbJEcZxxKmhYfJ68VDVEnis2rlyli4Uo0VVzuuTfaQTE0Q76cP0UT5nYtY9ArXAzN9qcSv8TFR+vY621PpmGtNo3xnVl2FmCMgzyzYid54Q2Pwp92gszpXKTs5/oidZOyOpP3UP7pVYMSJ2ldP2kq9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6FhKQxdfKPEor1L87IM5EOXRbqWo264wO1VEh0QXUG4=;
 b=F6chKO7PU0VGq6PwI3mwGpGOwWO79+k9Iwok2JeJ8HWeY5/leugOoBeKDDf+Yc9TPbU6YvsziAn7CuN+Hb2ibw858dKXod8MjcprGh2jU2kA4RY2ildTU2wArjBh6b5yL5kgLSeTXnc8laY0wlJMzrf+NHHTiZN3OVbR4oXZAhMxg1Q64p5EEQIy0bqR/OQZXvEmGoMheckoXtONUvY8UamWAEJGiQTYE8/0ZO9YXsfTHuVIjbMg7UQF9XpKAMFRVZfnRwhyJzJGch6fyt3U+wE2oVoJJ8H3/oWh5eQiW+7u0BOuowYZRUjcA7kM7Pm0leluirojB6LeCOxAqYRIDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6FhKQxdfKPEor1L87IM5EOXRbqWo264wO1VEh0QXUG4=;
 b=XUYmOfRaWEO3XHHlx1Eu1QUX8Qm+zqsAiOKT3BCL6pxAxjdZI0RQ2UF6PeczQY52xc3IOS+apmq+mX/2VSNxwzMS3O59vp1E9TCXfsVfJTYBasDgMKFx0cas8IpMEcpa1KL49FqkA4zQo19d9y3Doe/lbd/skyzdTU20S8GCWMo=
Received: from CH2PR18CA0041.namprd18.prod.outlook.com (2603:10b6:610:55::21)
 by LV0PR12MB514732.namprd12.prod.outlook.com (2603:10b6:408:609::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 11:08:30 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:610:55:cafe::58) by CH2PR18CA0041.outlook.office365.com
 (2603:10b6:610:55::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:08:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 11:08:29 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 05:08:29 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 05:08:27 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>
Subject: [for-next v4 3/4] RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes
Date: Thu, 3 Dec 2026 16:38:04 +0530
Message-ID: <20261203110805.2577721-4-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203110805.2577721-1-abhijit.gangurde@amd.com>
References: <20261203110805.2577721-1-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|LV0PR12MB514732:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b5fadf8-f000-4b1d-859a-08df512dc330
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261021135927099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	pHtUcrFcKMEoyuTg8lMnAR8DZW/Y+t73HUv0CEtf7WFIwp66mekjZxhVLjtB9zCNyLjfjN5ct5/Q3a85p2jHC9McIgdS9WvsRh/UY/vV4Zjt9BXCcA9MHFd+D7vYjR3aJsPGzfySq21q8fXbjTAWkNxjGLiZrhbE3MTG3iAsZFkJhQcG1aW0m0vFN/hUkbdfhjJp/8taEHXhvcRBbYFOowlCVO3sikkeYxWbgh/k38mIRHrY/eF7+CPP3lFscOg/VfeimAZMYmkB5Q9eu+OOw2J7iC4BNAXCRfs/zkyAmtCRVGIJmVLlsYPCgr2YjmYW3BfpM+xbJN4fsb8CyUja/5+JI5R+c5+KleyrCqEIk9IYHJNr1KlzwOUYcMHiRVQ7w5B66M8jkscjaFioRGWaKW9eUR+sX0LFRSVZKpgVIq6w+ZjL5Lx1ZEbUPqxkamrHH6e+sPP07JhAFUZ4L9W6Tzjr3lt7D+B7+oQHqcgcVta+rgZoAvZgZRBNydzqO+FCHdTA3t1RxLRN2ionXieRmwa1msBsVXqecvT+ORhWJymdw4X61fWOdUj/Z8nt1YBQI+guic4dL/ysLWUlmHoy7Uu+fQDHhG5P6GWGljQXgMLTo4jXRHsU/tKSoIE0Ua/5762KR3R4nD7i7YBHnHfmRIutdAK8MIXPx7lkUxsXKab6ps6b48ZPH1b5H4F/JXNqMNHqIGnUnRE/HEap6lhCLA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021135927099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	12qP83UBnD4l3Vgc5FYNRdf9+rI5LEhG6eCToucP5EJ9Khg6ZHmFWUvDaIsfSo8fBWgzL8hTb98S1on//Kjh21D2x1i7Ut7ru9/2+h/8Bd6bfzPv+OQr8l7VYcKJwrG1Fb4dYMzi6fT8O4vTWOqgdzqXuYcIcxC033UR0G2w4hyU7oQDYI/lxrg0/63EtJs1izeYWaCZsbai4BV9WbhRBpby+zvhBBEaOXm/x4k/lTD0Sy/fQL7rpKw9Mls8qzfJGpdyR6NBwRJFa3QdhUtrMJp2YqFbIQ5GzbcDQkNaaipQF1ptxvso8r0ttz1RaN2O3gTue1PU3KaJpg/T3xmVhdfOLtlQHL01iNeV67gGBCxUFbpnimyzov+KQnaoIsP5etYeysRMNJgbyPbZB3smWjzWqHxhum4EzbEQ6ds8MUL+b9L1BLF92oDgKzkdkSTt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:08:29.9615
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b5fadf8-f000-4b1d-859a-08df512dc330
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB514732

Userspace can now pass each enabled CQ ring to create_cq as a
struct ib_uverbs_buffer_desc in a per-UDMA driver attribute, instead
of only as a raw address in ionic_cq_req.

Advertise support with IONIC_CTX_CMASK_CQ_QP_BUF_UMEM in the get_context
response. Register two optional UVERBS_ATTR_UMEM attributes,
IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 and _1, on UVERBS_METHOD_CQ_CREATE
through ibdev->driver_def.

For each UDMA index in udma_mask, ionic_cq_get_user_umem() pins the
ring with ib_umem_get_attr() on the attribute for that index. The core
resolves the descriptor, so the ring can be a virtual address or a
dma-buf and the driver does not look inside it. req_cq->addr is not
used when the attribute is present. Without the attribute the ring is
pinned from req_cq->addr with DMA_FROM_DEVICE, as before.

A ring passed in the attribute must be exactly req_cq->size bytes, so
the page table given to the device covers the ring and nothing else.
Any other length is rejected with -EINVAL.

A ring passed as a virtual address descriptor is mapped
DMA_BIDIRECTIONAL, because ib_umem_get_attr() derives the direction
from the access flags. The core CQ helpers that map DMA_FROM_DEVICE
only take UVERBS_ATTR_CREATE_CQ_BUF_UMEM, not a driver attribute.

An attribute for a UDMA index that is not in udma_mask is rejected
with -EINVAL. The kernel admin CQ path passes no attribute bundle and
is unchanged.

ionic_cq_req and ionic_cq_resp are not changed, so older providers
continue to use the write command path.

Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 MAINTAINERS                                   |  1 +
 drivers/infiniband/hw/ionic/ionic_admin.c     |  2 +-
 .../infiniband/hw/ionic/ionic_controlpath.c   | 56 +++++++++++++++----
 drivers/infiniband/hw/ionic/ionic_ibdev.c     | 17 ++++++
 drivers/infiniband/hw/ionic/ionic_ibdev.h     |  2 +
 include/uapi/rdma/ionic-abi.h                 |  3 +
 include/uapi/rdma/ionic_user_ioctl_cmds.h     | 15 +++++
 7 files changed, 83 insertions(+), 13 deletions(-)
 create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..9d79cea2ab84 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1293,6 +1293,7 @@ S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/pensando/ionic_rdma.rst
 F:	drivers/infiniband/hw/ionic/
 F:	include/uapi/rdma/ionic-abi.h
+F:	include/uapi/rdma/ionic_user_ioctl_cmds.h
 
 AMD PMC DRIVER
 M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
diff --git a/drivers/infiniband/hw/ionic/ionic_admin.c b/drivers/infiniband/hw/ionic/ionic_admin.c
index 859893568538..ae2a67daa9e8 100644
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@ -575,7 +575,7 @@ static struct ionic_vcq *ionic_create_rdma_admincq(struct ionic_ibdev *dev,
 	vcq->udma_mask = 1;
 	cq = &vcq->cq[0];
 
-	rc = ionic_create_cq_common(vcq, &buf, &attr, NULL, NULL,
+	rc = ionic_create_cq_common(vcq, &buf, &attr, NULL, NULL, NULL,
 				    NULL, 0);
 	if (rc)
 		goto err_init;
diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index 3abb8c01daf6..c3a47aa108e4 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -76,23 +76,42 @@ static void ionic_put_cqid(struct ionic_ibdev *dev, u32 cqid)
 	ionic_resid_put(&dev->inuse_cqid, bitid);
 }
 
+static const u16 ionic_cq_buf_attrs[] = {
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0,
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1,
+};
+
 static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
-				  const struct ionic_qdesc *req_cq)
+				  const struct ionic_qdesc *req_cq,
+				  const struct uverbs_attr_bundle *attrs,
+				  int udma_idx)
 {
 	struct ib_umem *umem;
 	int rc;
 
+	if (udma_idx < 0 || udma_idx >= ARRAY_SIZE(ionic_cq_buf_attrs))
+		return -EINVAL;
+
 	rc = ionic_validate_qdesc(req_cq);
 	if (rc)
 		return rc;
 
-	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
-					req_cq->size, IB_ACCESS_LOCAL_WRITE);
+	umem = ib_umem_get_attr(&dev->ibdev, attrs,
+				ionic_cq_buf_attrs[udma_idx], req_cq->size,
+				IB_ACCESS_LOCAL_WRITE);
 	if (IS_ERR(umem))
 		return PTR_ERR(umem);
 
-	/* The ring is given to the device as whole pages */
-	if (ib_umem_offset(umem)) {
+	if (!umem) {
+		umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
+						req_cq->addr, req_cq->size,
+						IB_ACCESS_LOCAL_WRITE);
+		if (IS_ERR(umem))
+			return PTR_ERR(umem);
+	}
+
+	/* The device is given whole pages, and only those of the ring */
+	if (umem->length != req_cq->size || ib_umem_offset(umem)) {
 		ib_umem_release(umem);
 		return -EINVAL;
 	}
@@ -106,6 +125,7 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   const struct ib_cq_init_attr *attr,
 			   struct ionic_ctx *ctx,
 			   struct ib_udata *udata,
+			   const struct uverbs_attr_bundle *attrs,
 			   struct ionic_qdesc *req_cq,
 			   int udma_idx)
 {
@@ -134,7 +154,7 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 	INIT_LIST_HEAD(&cq->flush_rq);
 
 	if (udata) {
-		rc = ionic_cq_get_user_umem(dev, cq, req_cq);
+		rc = ionic_cq_get_user_umem(dev, cq, req_cq, attrs, udma_idx);
 		if (rc)
 			goto err_qdesc;
 
@@ -448,7 +468,8 @@ int ionic_alloc_ucontext(struct ib_ucontext *ibctx, struct ib_udata *udata)
 	resp.udma_count = dev->lif_cfg.udma_count;
 	resp.expdb_mask = dev->lif_cfg.expdb_mask;
 	resp.rcq_sign_bit = dev->lif_cfg.rcq_sign_bit;
-	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS;
+	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS |
+			  IONIC_CTX_CMASK_CQ_QP_BUF_UMEM;
 
 	if (dev->lif_cfg.sq_expdb)
 		resp.expdb_qtypes |= IONIC_EXPDB_SQ;
@@ -1393,7 +1414,7 @@ int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 	struct ionic_vcq *vcq = to_ionic_vcq(ibcq);
 	struct ionic_tbl_buf buf = {};
 	struct ionic_cq_resp resp = {};
-	struct ionic_cq_req req;
+	struct ionic_cq_req req = {};
 	int udma_idx = 0, rc;
 
 	if (udata) {
@@ -1412,13 +1433,24 @@ int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 		goto err_init;
 	}
 
-	for (; udma_idx < dev->lif_cfg.udma_count; ++udma_idx) {
+	for (udma_idx = 0; udma_idx < ARRAY_SIZE(ionic_cq_buf_attrs);
+	     udma_idx++) {
+		if (vcq->udma_mask & BIT(udma_idx))
+			continue;
+
+		if (uverbs_attr_is_valid(attrs, ionic_cq_buf_attrs[udma_idx])) {
+			rc = -EINVAL;
+			udma_idx = 0;
+			goto err_init;
+		}
+	}
+
+	for (udma_idx = 0; udma_idx < dev->lif_cfg.udma_count; ++udma_idx) {
 		if (!(vcq->udma_mask & BIT(udma_idx)))
 			continue;
 
-		rc = ionic_create_cq_common(vcq, &buf, attr, ctx, udata,
-					    &req.cq[udma_idx],
-					    udma_idx);
+		rc = ionic_create_cq_common(vcq, &buf, attr, ctx, udata, attrs,
+					    &req.cq[udma_idx], udma_idx);
 		if (rc)
 			goto err_init;
 
diff --git a/drivers/infiniband/hw/ionic/ionic_ibdev.c b/drivers/infiniband/hw/ionic/ionic_ibdev.c
index b4d4544bb7ac..e64c8e891f30 100644
--- a/drivers/infiniband/hw/ionic/ionic_ibdev.c
+++ b/drivers/infiniband/hw/ionic/ionic_ibdev.c
@@ -11,6 +11,9 @@
 
 #include "ionic_ibdev.h"
 
+#define UVERBS_MODULE_NAME ionic_rdma
+#include <rdma/uverbs_named_ioctl.h>
+
 #define DRIVER_DESCRIPTION "AMD Pensando RoCE HCA driver"
 #define DEVICE_DESCRIPTION "AMD Pensando RoCE HCA"
 
@@ -217,6 +220,18 @@ static void ionic_disassociate_ucontext(struct ib_ucontext *ibcontext)
 	 */
 }
 
+ADD_UVERBS_ATTRIBUTES_SIMPLE(
+	ionic_cq_create,
+	UVERBS_OBJECT_CQ,
+	UVERBS_METHOD_CQ_CREATE,
+	UVERBS_ATTR_UMEM(IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0, UA_OPTIONAL),
+	UVERBS_ATTR_UMEM(IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1, UA_OPTIONAL));
+
+static const struct uapi_definition ionic_uapi_defs[] = {
+	UAPI_DEF_CHAIN_OBJ_TREE(UVERBS_OBJECT_CQ, &ionic_cq_create),
+	{},
+};
+
 static const struct ib_device_ops ionic_dev_ops = {
 	.owner = THIS_MODULE,
 	.driver_id = RDMA_DRIVER_IONIC,
@@ -376,6 +391,8 @@ static struct ionic_ibdev *ionic_create_ibdev(struct ionic_aux_dev *ionic_adev)
 
 	ionic_stats_init(dev);
 
+	ibdev->driver_def = ionic_uapi_defs;
+
 	rc = ib_register_device(ibdev, "ionic_%d", ibdev->dev.parent);
 	if (rc)
 		goto err_register;
diff --git a/drivers/infiniband/hw/ionic/ionic_ibdev.h b/drivers/infiniband/hw/ionic/ionic_ibdev.h
index 8e7e52c9f492..6cf8bad98672 100644
--- a/drivers/infiniband/hw/ionic/ionic_ibdev.h
+++ b/drivers/infiniband/hw/ionic/ionic_ibdev.h
@@ -10,6 +10,7 @@
 #include <rdma/uverbs_ioctl.h>
 
 #include <rdma/ionic-abi.h>
+#include <rdma/ionic_user_ioctl_cmds.h>
 #include <ionic_api.h>
 #include <ionic_regs.h>
 
@@ -490,6 +491,7 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   const struct ib_cq_init_attr *attr,
 			   struct ionic_ctx *ctx,
 			   struct ib_udata *udata,
+			   const struct uverbs_attr_bundle *attrs,
 			   struct ionic_qdesc *req_cq,
 			   int udma_idx);
 int ionic_post_create_cq_cmd(struct ionic_cq *cq,
diff --git a/include/uapi/rdma/ionic-abi.h b/include/uapi/rdma/ionic-abi.h
index ac48fcd19a4f..f499f083059c 100644
--- a/include/uapi/rdma/ionic-abi.h
+++ b/include/uapi/rdma/ionic-abi.h
@@ -24,6 +24,9 @@
 
 enum ionic_ctx_resp_comp_mask {
 	IONIC_CTX_CMASK_IONIC_FLAGS = 1 << 0,
+	IONIC_CTX_CMASK_UDP_SPORT = 1 << 1,
+	IONIC_CTX_CMASK_CQ_NOTIFY_IOCTL = 1 << 2,
+	IONIC_CTX_CMASK_CQ_QP_BUF_UMEM = 1 << 3,
 };
 
 struct ionic_ctx_req {
diff --git a/include/uapi/rdma/ionic_user_ioctl_cmds.h b/include/uapi/rdma/ionic_user_ioctl_cmds.h
new file mode 100644
index 000000000000..98bb8d7238e6
--- /dev/null
+++ b/include/uapi/rdma/ionic_user_ioctl_cmds.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+/* Copyright (C) 2026, Advanced Micro Devices, Inc */
+
+#ifndef IONIC_USER_IOCTL_CMDS_H
+#define IONIC_USER_IOCTL_CMDS_H
+
+#include <linux/types.h>
+#include <rdma/ib_user_ioctl_cmds.h>
+
+enum ionic_ib_create_cq_attrs {
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 = UVERBS_ID_DRIVER_NS_WITH_UHW,
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1,
+};
+
+#endif
-- 
2.43.0

