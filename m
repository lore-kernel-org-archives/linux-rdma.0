Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798006136;
	b=KdSIKlhG8iuLifl7b1TFzDPPP0YQji3WLfxldDTYhpUs1gO5jx7DZjtEiHJBmnFAKq+n
	 EjgzafJyC2vnXmMju87aBsq5Ii++vi0jo4iDHCMlY+UG3wP24BPg/Jv7+rCiXQcHUG72h
	 uf5aVLrpN0FEuigxtgEuAdkAg/8OIxeJsoQBgv3vC1h2D6YxeLWFtC6b0oBz50LBF6CYZ
	 Xd8DWUtqan2khA+8fxfRrms7F/nekJV2LPXF1u6vq1DiJ+vMCKMWKS3O24ewnfiTPizF9
	 HLu+CV6OH4sOU9MWqWUEiu2CTNA2kzQThWvsmQTPF3wDSdrs5lb5qdgEHCDA9t8wmjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006136;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=14yc3mJcPLQG2lQUrQvaWcwTqdHzRnxfppWL+07XszM=;
	b=WztiV6D/j3r6lHtQDHfEUGD8PiTo8kcc9AU+zpJfJEOeWb/q68kjSoodUuy8MwJkm/z7
	 wZuBBS+kZbr8Mv22ywE7ZIRRbxFNGJs0dF9+qb9sUYQYSrA7OIPRhNMCHkdjPJ9f3nJoB
	 gLLB9fNYmZ2x4mL4InXjA3DBFU5Wqre4jLVICKVMHj92XrKf0uBxFUXX2ijEHf/jgW04j
	 v2ZTUxpETd0YDMv8yKz5PXAgauj91b5+Akv+V4bWcEIEOgJmmuvx+Kwq0Kv/qPSMM6zHy
	 KUNZrvJFgdDWnrPPur0HxSWK1YaCz9ovUTInlckXo1xpEocIUhYupU1eaVdwjd7lO0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eGUFrPnc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.5
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013005.outbound.protection.outlook.com [40.107.201.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE13606A31A;
	Wed, 23 Dec 2026 06:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eGUFrPnc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YKA7iAKilgpihnftkGY9dEMSroKeCx3N8xEis4ER8OWRxuGFiPF3qPxOt/4BuM3SV6LUH+vGR8V2eRnnkSv+UDBujeOl/xkEP6ShgRSkeoSeKLNyfajKIpad9d5XHHszzVFB3SbrgBIiUd7jbQc6w8BxEnU143C29fv/7VfhJj8Ubjm4ZSdpdaBwpTHNx0888PeOtsFi+H6RK3YgNEr/zLIViqRNCawSAd5VHUH8mK/rE9AjmaMxvTOOFJp3jwH6UZD4aIGsTg3fdJkgMolf0k024vPuhxgdUOi9oGhIdt65qLF1Stky6M2uxcI/2Q2pVzOSTgcqOoLhBYuxsI+S/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=14yc3mJcPLQG2lQUrQvaWcwTqdHzRnxfppWL+07XszM=;
 b=LATVB05LdpAnB3KznpquDcGEFH2yURY8e13c3vyAHfAfAFkvX/P3qkE7Bd0ykgHWbLTlPCut1XLWbciBVgRSWlYO8RUwvIu6yLK+pesGSkN4jF2xJjQa3pLnc1rmf5G+ThFYK3Nah6br+tJwMaS60eHqh+tpnC5dH6ChvMlPHVj8RT1XuYjzK+dorYEaV7FQjwsi11Ceqp0IDFzzEojPc45aSHI67X416m2igKpG8OBJi2+pq+2fXocTQZNm/0vXTBkrVTQqu19GqQ0IX13GNwd1C/okA21eqYpgxq/sm8WfhlvK/pAsL3sXYLE99zFameTj3mZpDAnYqM6VRvI60w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=14yc3mJcPLQG2lQUrQvaWcwTqdHzRnxfppWL+07XszM=;
 b=eGUFrPncvV0ktBJYqGv6ryqTbzifVDJESUFo7RoOrW/xKx7OJQ9Xw7jWdRBOa27ZJD5vgNXXBb/TJ/wsLAvK0ukc/zSX4WTrRYzzVj0K0Ij22zVTeH5dY598K92a9orluSr3nF6+ehGA0Rg4CLapgmD2AXT6jqqca/DWgQhmplE=
Received: from BN9PR03CA0161.namprd03.prod.outlook.com (2603:10b6:408:f4::16)
 by MN2PR12MB4390.namprd12.prod.outlook.com (2603:10b6:208:26e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 23 Dec
 2026 06:08:51 +0000
Received: from BN1PEPF0001854A.namprd05.prod.outlook.com
 (2603:10b6:408:f4:cafe::46) by BN9PR03CA0161.outlook.office365.com
 (2603:10b6:408:f4::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 06:08:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN1PEPF0001854A.mail.protection.outlook.com (10.167.248.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 06:08:51 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 00:08:50 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 00:08:48 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <nikhil.agarwal@amd.com>, <linux-rdma@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Abhijit Gangurde <abhijit.gangurde@amd.com>,
	<stable@vger.kernel.org>
Subject: [for-next v2 1/1] RDMA/umem: Fix pinned_vm leak when a driver rejects an unaligned buffer
Date: Wed, 23 Dec 2026 11:38:15 +0530
Message-ID: <20261223060815.3468858-1-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854A:EE_|MN2PR12MB4390:EE_
X-MS-Office365-Filtering-Correlation-Id: b5423e7d-2202-4461-2000-08df60bb373d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261021121427099003|261009223027099003|261021123027099003|261021135927099003|10067099003|13003099007|261028144727099003|261102123227099003|261026121527099003|261022105027099003|11063799006|261026140227099003|5023799004|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	BqTH+lV+IL2TR63fwfGQTJ4SDLz6ZM1Nzp+rrBND9L+eZnxyr2CoBe3GR6Hj6NYmvpSwmqMJrx2UXyf6LBLPQbILq0XZEEEVwf9geF+p4cX9X2X3+5gXbbZwfj1stmXBH0/0lG7Po7MBxaT0t3TiY+y4yyKpgi/hJ8BX7HoEAAhBFUWhCFDqyqO4psn/UWUUhwX5xKuAMmV2H34aXg6bmfem5grrbg91cJ10123714u7+7H276JiEm4MnLrBtDYxMDvJto7vMazN0LP3iJ/dvOW9elYYDv88IFb3olPbE1ZUF2R0O9jq9sFFBPuGb/expIiRTzbq48/aavigIVYZ3WyD+xxcyd9MN/JrDpgEKwi/kTgfjdp+UZ2eudfSH0D4S0vvGXMW+a6TSosGCnATPO+4w4HL6CqNh6+gx/63Ir811FZj5gL1Qu0OySEFKJMf/mFkHoVtmltrZccOQYUJ23i2558t0D95NxAM6uQVvCCplzMlKF7eCsW+WGjHRn7e5n5ydofyUBW2naGfS+Oor1CnvkKvRBjHKIJ0nxM52Ky9kPX6BWRE4G2L3b3wJnGRsE+Z+6J7/K49x4ikgcnLz23P2v+ZCB/3Oil+4enXyougahbRzdPX5ZVRs1tBsIwvgk1igtnh1XPWXEGM2BXIxg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261021121427099003)(261009223027099003)(261021123027099003)(261021135927099003)(10067099003)(13003099007)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(11063799006)(261026140227099003)(5023799004)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+iQrXF7qxWWZ4C8hKavH7iqfaZcrM5dDm/kYbcFZOoYDTOMSCopxHs7JHAgtFbq+q3/dNGFJ68k9/RtjozkpqWzZ3rEpGhxq6yeQfdxNW/vXUFhYTEZ0idh33iS2jtwdvLdyrCRpqw6xtti0BFFQdsmsS95+7mqOqkTCDTzdqy55rdsd3HbpJerJcY+JS2p2dZUBxx4maGw69wlA79B0J4wSa4iKtkYi9ySVI9PQ4B684OU5xZeOaNsfLthTSAGuf7lMi6LjmJTWsy+2ymtdiZzqf0C5PLoM7u+7VQIpAV7ooth0qouV70T/RlHJj+AxrUhnMvPd1y01CLXl28wW+ZnVEOILnTs5ZUyXIYFF+5js+gWtGIk9vfiv85nw5SsMUaXfXVkboR4lENluJiAi0W33GD601BTtCXLHeAv/YISQOf/OMDuAhO1oH6aj+ViI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:08:51.1391
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5423e7d-2202-4461-2000-08df60bb373d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF0001854A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4390

A process can lose a page of its RLIMIT_MEMLOCK budget each time a
driver rejects an unaligned user buffer.

__ib_umem_get_va() adds ib_umem_num_pages() to mm->pinned_vm and
ib_umem_release() subtracts it again. Since the commit below, that
number is computed from umem->iova, which ib_umem_find_best_pgsz()
sets to the IOVA the driver asks for.

Drivers that need a page aligned queue buffer (mana, bnxt_re, mlx5
CQ) ask for an IOVA of 0 and release the umem when no page size
fits. For a 4096 byte buffer at an address ending in 0x800, 2 pages
are added and 1 is subtracted. Each such call leaves a page in
pinned_vm, until an unprivileged process reaches RLIMIT_MEMLOCK with
nothing pinned.

Sashiko flagged this for an ionic series that starts doing the
same [1].

Compute ib_umem_num_pages() from umem->address and umem->length
again, as before that commit.

ib_umem_dmabuf_get_with_dma_device() calls it before umem->iova is
set, so its test only rejects a size of 0. Test the size directly,
so that a zero size at an unaligned offset is still rejected.

Link: https://lore.kernel.org/linux-rdma/sashiko-outbox-281637@kernel.org/ [1]
Fixes: a665aca89a41 ("RDMA/umem: Split ib_umem_num_pages() into ib_umem_num_dma_blocks()")
Cc: stable@vger.kernel.org
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
v2:
  - No code changes.
  - Reword commit message.

v1: https://lore.kernel.org/linux-rdma/20261216082453.1212095-1-abhijit.gangurde@amd.com/

 drivers/infiniband/core/umem_dmabuf.c | 5 +----
 include/rdma/ib_umem.h                | 5 ++++-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/core/umem_dmabuf.c b/drivers/infiniband/core/umem_dmabuf.c
index 39b5564a4c35..8dd4ecf2dac0 100644
--- a/drivers/infiniband/core/umem_dmabuf.c
+++ b/drivers/infiniband/core/umem_dmabuf.c
@@ -126,7 +126,7 @@ ib_umem_dmabuf_get_with_dma_device(struct ib_device *device,
 	unsigned long end;
 	struct ib_umem_dmabuf *ret = ERR_PTR(-EINVAL);
 
-	if (check_add_overflow(offset, (unsigned long)size, &end))
+	if (!size || check_add_overflow(offset, (unsigned long)size, &end))
 		return ret;
 
 	dmabuf = dma_buf_get(fd);
@@ -149,9 +149,6 @@ ib_umem_dmabuf_get_with_dma_device(struct ib_device *device,
 	umem->writable = ib_access_writable(access);
 	umem->is_dmabuf = 1;
 
-	if (!ib_umem_num_pages(umem))
-		goto out_free_umem;
-
 	umem_dmabuf->attach = dma_buf_dynamic_attach(
 					dmabuf,
 					dma_device,
diff --git a/include/rdma/ib_umem.h b/include/rdma/ib_umem.h
index dcb645419692..0166e74a0f3b 100644
--- a/include/rdma/ib_umem.h
+++ b/include/rdma/ib_umem.h
@@ -71,9 +71,12 @@ static inline size_t ib_umem_num_dma_blocks(struct ib_umem *umem,
 	       pgsz;
 }
 
+/* Number of CPU pages the umem spans. */
 static inline size_t ib_umem_num_pages(struct ib_umem *umem)
 {
-	return ib_umem_num_dma_blocks(umem, PAGE_SIZE);
+	return (ALIGN(umem->address + umem->length, PAGE_SIZE) -
+		ALIGN_DOWN(umem->address, PAGE_SIZE)) >>
+	       PAGE_SHIFT;
 }
 
 struct ib_udata;
-- 
2.43.0

