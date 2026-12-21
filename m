Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856107;
	b=DD76whqvdw/mvzUHODwqz4C9y66m6yuN1jTHirXvboI2Mr6UcX9Gti7Jib8ILiD0KmXI
	 zD6JJalvWAix7V3JSFidTJoqRYjfHLVlFHoPv7FdQLz497phGAdPKPvQbwCEvBBFTF2UY
	 EmXsRfcesAPRJRjphHlx4I0HR+9qDKvFx+U5rKTxc3zUjb2Bx7GVQ7yhSWmct0mPRffTq
	 faQyLwgj5/Hx2cAzc4LtxUfjaD7gi+PoFj4lEIOidWn5GaQ4pDzmV5Njvy66IEestZFPt
	 kx0FNOutvlNeOb5OKF1RgZMMGeLU74NF6UarKjjyPh9LMew1Aepd+eX6a88e2MnVIgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856107;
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
	bh=IiQbkKIj39/1v8eWXkjMPf5GG3qrwIbBD566Yc6flxk=;
	b=f3aGqttRiotlS0hOJM2wOtcSMZMofhgbCxUOI6kncPjBRotsUQBnm1X+qA38bkaAXOx9
	 0C0Qx+0pMRviC1y+uUOBGb6irzXqRTUTH1fvAVkclj6LX+b0HTzY/kiqHb9v4zqjRl9wg
	 X4nTCoQThm3/fEtxN+88au/Ft82a2+zuksLcNQM8JBnyOoJLSViNroCkihqLCDhpqz2+E
	 2ksb0kKwY1oBYbzisCYkQodcZEWQZLGAEJue1NQvERmNHmR+JluDaAyiyz+fl2Ciq08wc
	 1Jglo+lex4/tpwsJgFKFHNQrkdc2cupUijLscQSBrKd6KjFWkQWoZwWQc+y6miVE5Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MWNQs8SS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.12
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011012.outbound.protection.outlook.com [52.101.52.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5D4606A337;
	Mon, 21 Dec 2026 12:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MWNQs8SS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E1z0OUnLfflz6nao3lqR+lLV1eoi7gse6tgErZV56QnU65PzLNPMQOLWQs1U9L/mYDppyDt8oBumOF9kNFUqy/YAZhhPERmfgPHRriPDqOBC3LdErRAYm6aWLLYZvKXLR6OCmOf3eovqFXvpL3j/g2YJpHyf/rAjUx63+tCjaFd1KIFhzoWrSXptkPLQiTtyfYPpoPXq/VQsoYOitSgkPMz+ZgKmTgcDSkBWUclgEbUabPhpgRDLTf5lP8QKhNCgm9YelJrMYsIlzQmP2wGlEAN2V1nVNbbYEOc83S5eWiD3g8Ad8X0Qgo4NMCLvNrX9ljxe5qNHOXX1Ra5MRrtv+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IiQbkKIj39/1v8eWXkjMPf5GG3qrwIbBD566Yc6flxk=;
 b=v6iTI6npvt/CPfDxRaCdgA3znoflutLFTejxyYMCXnBpvaHruWyHt/aldzQ1EfNhKvR0C0e/tGttX4YKP81JFonfQtKcuzCEXWJkPjbQ1T9nNzqWUeulDrxTzUlHAfkB8WyRa2ckSwJlFpb7Y8TQMHCsqbPfRpzC5NvaRu1pKz4cDC7Q17qC7h31eRlUO1VrYTf9beqd5qFq4RWS/fZZ52d2+TkNmoGZMpGnyC7Cf8oD9wNEneN8JB0BLu+bQChcI0EmXv/oVAw6zpyTxfs+qQbGvZXklVvg6Xl+/9/GgKcFR73GE2q9wzgVWEATqx9J+y28QbYnIepct32GwRWseQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IiQbkKIj39/1v8eWXkjMPf5GG3qrwIbBD566Yc6flxk=;
 b=MWNQs8SS8lFAYB+67dxzRZ8Vh5LcI+43gdns0FcgLsqF/JHpGipl9vAVErar8Na0EpJmq2tMQyQyTqgoYq0aG6g/pVUXcWgFen0lSRt2mQ+IvyxGm8aQRqJU/acOhvVzHzU9W+hlVzjq2xfcHGi31C8r5D+M3mXHoCcBrSdm7oA=
Received: from CY8PR19CA0048.namprd19.prod.outlook.com (2603:10b6:930:6::8) by
 IA3PR12MB497638.namprd12.prod.outlook.com (2603:10b6:208:626::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:28:22 +0000
Received: from CY4PEPF000392D7.namprd03.prod.outlook.com
 (2603:10b6:930:6:cafe::50) by CY8PR19CA0048.outlook.office365.com
 (2603:10b6:930:6::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 12:28:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY4PEPF000392D7.mail.protection.outlook.com (10.167.247.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 12:28:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 06:28:21 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 06:28:19 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v7 4/5] RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes
Date: Mon, 21 Dec 2026 17:57:49 +0530
Message-ID: <20261221122750.2050493-5-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392D7:EE_|IA3PR12MB497638:EE_
X-MS-Office365-Filtering-Correlation-Id: ba8f7a35-8357-47d0-0fb6-08df5f5de6fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261021135927099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	PwI5xvN4SbigPKJ4OMhLSm3YKQCkgHLJ0ZO+wxKTvzXLgpv95NYIFgXjyrNFdvz4+7Vfyp0A5qNYFQqegGBZzYGdGw+o6bc+inp7qwWIf8z/65npyQMHvqMVrzvO5zy2m2bwI3dEiinlSovVgqhh3tOsP8vYRxrXLhI6O2P7XjNbLEkqQr3juiv79VqNogX+hDYOe4MXDTmRH3ZqRUhE1EI5Qcq0J0Sa0ppWbiY1azsIC00/VQplYOcE2jrxwkLLsnYOwa++ju520pt/kKCaNXKzPAGcDuUmLVnMFCa0SOkoLDHQMGI9bGv63Fh4wk4rEfwS7Td6kMLLYzaefiB0fWBbix/GYTL9/+6JNJk4yLL6py/G/+DePKuWRiDDVeuKok5szQyZuIKUJ4MSvMq78MoPG9u1Gs+czoWOb3+5bQ08owRGvizj/Spx08Cc48wXKb0VNGXAmjkOqif5DgkoR72ghQCrY7OzLLauhkg3ziqxWh8WJkCeTBXOZG2sHoTCa0gmprgg++KLMWs1Ra/8WKcJv9GRLAaxDPzDkws8tKoz5fgD6N1dIs2MM5D7YnqbmTfHnmrGwjQxDHaYIIYtH3hKcOOnvJHpPI3HdMxOwf2WQk5JNd5e8Lbe3FDD7os3rvqzfDBgzTEfjz99qYjjOBjFPkz2atfthcUjAh/aZmwhVxoPlBNK5CeevqKyxuqsrYxymEU9TsXYXzYzoMeeMw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	L0nFChfrsRTlsOCD+Bcisy3mTMfKGwxcFIldNIsjwQWgiZQZRBRVPDBKFuc3w2kVarAQtx1oyPilsDCx9a99KUSL5MxHUDrD0bKNj3WlnKe3CfakbhLIvJpJINzgw+zdG8ncUubFmocSZDXoM8Jpbsru7j35gBNG9lYDWz5NmIGQ88iFkz59SppMRkGahz9E2FXqZo5+qMGXg0QvO7u8aoEHtqUpwRq/0P40FCf+Lf6wtnK0IM6Uz2xxqhmB7LvIBr1WQ0zCFGjJsSUuwI6uXR+KEHqR6R+fM0BI53B2jLKqB8LIDMkxqNq4MslNr8n/1xa6bpxUMxHUtp9vEfLZrdRKj7y2EXIrGM/y775NLxfUnr4fGJfJOCv9D5nb84RW1W6L/5irfkIIElxSmb6ETeo0VbEatPmMYYe7FyLSaD/OZjB+4VxllDVdso0azqpz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:28:22.0816
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ba8f7a35-8357-47d0-0fb6-08df5f5de6fb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392D7.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB497638

Userspace can now pass each enabled CQ ring to create_cq as a
struct ib_uverbs_buffer_desc in a per-UDMA driver attribute, instead
of only as a raw address in ionic_cq_req.

Register two optional UVERBS_ATTR_UMEM attributes,
IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 and _1, on UVERBS_METHOD_CQ_CREATE
through ibdev->driver_def. Support is advertised to userspace in the
next patch, once the QP rings are handled as well.

For each UDMA index in udma_mask, ionic_create_cq_common() passes the
attribute for that index to ionic_get_user_q_umem(), which pins the
ring with ib_umem_get_attr_or_va(). The core resolves the descriptor,
so the ring can be a virtual address or a dma-buf and the driver does
not look inside it. req_cq->addr is not used when the attribute is
present. Without the attribute the ring is pinned from req_cq->addr,
as before.

ionic_get_user_q_umem() now checks that the pinned ring is exactly the
qdesc size, so the page table given to the device covers the ring and
nothing else. Any other length is rejected with -EINVAL. A ring pinned
from the request address always has that length, so only a ring passed
in an attribute can fail the check.

The ring page size is still chosen by ib_umem_find_best_pgoff() when
the page table is built, so a dma-buf whose DMA segments are not page
aligned is rejected with -EINVAL.

A ring passed as a virtual address descriptor is mapped
DMA_BIDIRECTIONAL, the same as a ring pinned from req_cq->addr.

An attribute for a UDMA index that is not in udma_mask is rejected
with -EINVAL. The kernel admin CQ path passes no attribute bundle and
is unchanged.

ionic_cq_req and ionic_cq_resp are not changed, so older providers
continue to use the write command path.

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 MAINTAINERS                                   |  1 +
 drivers/infiniband/hw/ionic/ionic_admin.c     |  2 +-
 .../infiniband/hw/ionic/ionic_controlpath.c   | 41 ++++++++++++++++---
 drivers/infiniband/hw/ionic/ionic_ibdev.c     | 17 ++++++++
 drivers/infiniband/hw/ionic/ionic_ibdev.h     |  2 +
 include/uapi/rdma/ionic_user_ioctl_cmds.h     | 15 +++++++
 6 files changed, 72 insertions(+), 6 deletions(-)
 create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h

diff --git a/MAINTAINERS b/MAINTAINERS
index b0793bdcfbc1..49e4ef9509c0 100644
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
index 383888462d04..bad6e4033c38 100644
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
index 9d0ce76a066b..4ecc884b8cca 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -113,15 +113,27 @@ static int ionic_get_user_q_umem(struct ionic_ibdev *dev,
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
 
+static const u16 ionic_cq_buf_attrs[] = {
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0,
+	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1,
+};
+
 int ionic_create_cq_common(struct ionic_vcq *vcq,
 			   struct ionic_tbl_buf *buf,
 			   const struct ib_cq_init_attr *attr,
 			   struct ionic_ctx *ctx,
 			   struct ib_udata *udata,
+			   const struct uverbs_attr_bundle *attrs,
 			   struct ionic_qdesc *req_cq,
 			   int udma_idx)
 {
@@ -150,7 +162,8 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
 	INIT_LIST_HEAD(&cq->flush_rq);
 
 	if (udata) {
-		rc = ionic_get_user_q_umem(dev, req_cq, NULL, 0,
+		rc = ionic_get_user_q_umem(dev, req_cq, attrs,
+					   ionic_cq_buf_attrs[udma_idx],
 					   IB_ACCESS_LOCAL_WRITE, &cq->umem);
 		if (rc)
 			goto err_qdesc;
@@ -1400,6 +1413,20 @@ static int ionic_destroy_cq_cmd(struct ionic_ibdev *dev, u32 cqid)
 	return ionic_admin_wait(dev, &wr, IONIC_ADMIN_F_TEARDOWN);
 }
 
+static bool ionic_cq_unused_buf_attr(const struct uverbs_attr_bundle *attrs,
+				     u8 udma_mask)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(ionic_cq_buf_attrs); i++) {
+		if (!(udma_mask & BIT(i)) &&
+		    uverbs_attr_is_valid(attrs, ionic_cq_buf_attrs[i]))
+			return true;
+	}
+
+	return false;
+}
+
 int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 		    struct uverbs_attr_bundle *attrs)
 {
@@ -1410,7 +1437,7 @@ int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 	struct ionic_vcq *vcq = to_ionic_vcq(ibcq);
 	struct ionic_tbl_buf buf = {};
 	struct ionic_cq_resp resp = {};
-	struct ionic_cq_req req;
+	struct ionic_cq_req req = {};
 	int udma_idx = 0, rc;
 
 	if (udata) {
@@ -1429,13 +1456,17 @@ int ionic_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 		goto err_init;
 	}
 
+	if (udata && ionic_cq_unused_buf_attr(attrs, vcq->udma_mask)) {
+		rc = -EINVAL;
+		goto err_init;
+	}
+
 	for (; udma_idx < dev->lif_cfg.udma_count; ++udma_idx) {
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

