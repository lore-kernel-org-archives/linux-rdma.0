Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797409513;
	b=UcLXUKnQpplfVstUo5wWHgTNFlpXqJLtTBELxMBnGgg5z4LmgPTW8bZZICrB1UXwSlNe
	 66l9CpdMGL+ID3xUobjONL0JMvXtqYBHLfBQ1DhZyT5+wkAuNXF//ZY+qTR50OhQMMDls
	 bEAOrvCXwjQpzvEBVuxd05uJ8rBU21uVICvqVgy2FYxpRYtmljKLCJberxbNkvynUdLsp
	 KqITI5xlYrFONaVxrlTwDGF7TIzEIydudA5C4sfnshxGqTceorVkgnkhq4alPssRVk+dH
	 XL4yY4awGZiEHAuspvA2Q+F3JtotrGKpVG+3dvRaErc+PPlqo9KrfnPwd38s/3SEZ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409513;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=VCSTmBjsRRn6sZN8akheAblGaRPtd+RdcnkFiX8pbxs=;
	b=yirdPcS+rFWyOjkPIAryreUvz9SMWPKXZ7nd7AgqoW6zxy8G0XQb5S/rc/SiW/xTfsKM
	 C0SFFfLCCo/ChxWCvb9bij4vWz4jGZzmXlkNyhtTVK6stu6T9oclqjOczapWmMjzMeEi1
	 g2RpNab+1PJ9JrPVRXjntJRQyS6GOg7UgEjfT+Ulj8kny1CVv8kotSkfrPXpuKRF6vsZ5
	 9uJKCRBs6DIAcTox1HVQAuSqbTW/QI5EbvD6CYbFRQNSGPhrSMEpJFHSDRffyvQl9hira
	 YpUZGAmfoSNsvDHT1t/zDInIE8z76R3P0JRJ3Qu/UsJ07nBKmoC9ZaSdu6Ec7dIQEqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NzUKScJb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.34
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013034.outbound.protection.outlook.com [40.107.201.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F86C606A31F;
	Wed, 16 Dec 2026 08:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F86C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NzUKScJb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IZDiCja050+5OmgmILSpgkqeyUuPLBJT5R45psxcvqymRUBMYg6duvG31/JsL+yCbYBg2wf3KqtIrtMK6Fxf2rE1FBVwq9UZaYnPPUDg8Cpe95aUOQ938AQCRhH5rKoAVMQHAuKBjqsX/bhHWHxdwwr+0Nte3VCxX3fOFenCkYIc0/cKliv0v7SeQ+SeCxbQ7j06akz3wyDfIxshyqOh7ibmidAmVR0u+91KsaNAhV3Pv97vB6soPp3Cr723psbAOE3asCi4DruGj6yhu9fWxd5zGAykTOkTS83YBLbGGebkpwvBIDvGt1AHxr1ECOtao4Clpkzn8ILmY3xZf1Z0sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VCSTmBjsRRn6sZN8akheAblGaRPtd+RdcnkFiX8pbxs=;
 b=hS9jRyioOqY5ySwUXrFWDbpTBHit9kXEXeud8frrxjmfiPThu3+4DQznGLyeUrHE6AzjKOsrtsefUNZ3OmKcjEMC8YP/BXfOP6PCdoK9P0TmdDIiZd8PBUUf9PwQj6W/Iu4X6Tj/XiQN1G1EVn0OHbgFsTNHXjjN0FAbM22MYN/tNH28T0iB0uUIFyxyL50BmBmh58Uj6488pqEcvPKv3Kxa/9Mg1cgfW12rjGG3g/tEEqwfKIDCpHq5RNAvKihGBo6OBti1/IFa7DH+YOuPt8KlrXjYw9ONdB4osl2nwgVvqivVtrUSWvOg1FHyCBDNbDRCWBd4QrHzRvNaXItMXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VCSTmBjsRRn6sZN8akheAblGaRPtd+RdcnkFiX8pbxs=;
 b=NzUKScJbTP6aBq0p86HDfv36ueEMjkS/EMfJLTjm8oI9DUruoMtqkm4P5Cspok1gxYaNGLJOXj3M8ImYk6yCVZ6A+Suzg+i9e+Jx0b4epLXHSp6T1egxARIlTKhqaHtBCYD1o41jcbAydgIdGsOn0RNSoFzwOLVMgyA33CT5/kk=
Received: from CH2PR14CA0036.namprd14.prod.outlook.com (2603:10b6:610:56::16)
 by CYYPR12MB8871.namprd12.prod.outlook.com (2603:10b6:930:c2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 08:25:05 +0000
Received: from CH3PEPF0002457B.namprd04.prod.outlook.com
 (2603:10b6:610:56:cafe::42) by CH2PR14CA0036.outlook.office365.com
 (2603:10b6:610:56::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 08:25:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH3PEPF0002457B.mail.protection.outlook.com (10.167.252.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:25:04 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:25:04 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Wed, 16 Dec
 2026 00:25:04 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:25:02 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <nikhil.agarwal@amd.com>, <linux-rdma@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Abhijit Gangurde <abhijit.gangurde@amd.com>,
	<stable@vger.kernel.org>
Subject: [for-next v1 1/1] RDMA/umem: Fix pinned_vm accounting when the IOVA page offset differs
Date: Wed, 16 Dec 2026 13:54:53 +0530
Message-ID: <20261216082453.1212095-1-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457B:EE_|CYYPR12MB8871:EE_
X-MS-Office365-Filtering-Correlation-Id: 78834d37-a454-4b52-1aa1-08df5b4e1655
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|5023799004|11063799006|261022105027099003|6133799003|261021121427099003|261026121527099003|261026140227099003|261021123027099003|18002099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5yBf0FcSjQMbZslmB0RCSwFtPkQTyywWlFmztxrDoloh3LmVpo+VzWHafArEX/5/m53vJwpn68odajFSOrq1ua+sj/1EMQ7u4aT2t5RRLvSZANyNO9i7IQFyWKBOSTt66hTpX+cih3VMocsr62ugR1ZYmAbrOKvrjFhLTeLQo/QPuxSTxUArS6s3WfQ9qoFdM7sasdAp6Hmecr+ZmLegM4BOFu1KA29irkszQI9ry33/AGq0NTFOCNAD4BvyA9B8jxqJdMQkgjDOINkGq/ugenhYjvsKLRrSt9EI/iueYZEQt6WAFCvx2fStNBY5L45lYKYsDU6E3cFXOKGy+e6yMyDAfORgtNHb69JYRZtKuJkVsZFWT/BC0L0ivRfxIAGa1UF8oC+z4Ypa/HVsCRPFCng9yqteLWv9LexnCzqLwdbaIKNzpvQK+1BHfXlIuT12cPkJxrhxSKE0qeWPgKNnhkf8cUs2nIyif0/25s/3RbdPcxWXKD6Dl1ELSvZ2QT6j2O4rjo9UDHvxoAHazaTxaIECvXFfw7pOlRFAMVULsUt+g1rnOar+wDqicJfVOnK3oZql88Uo7l0sEjdSqCxTDua81141msJXWjpVvOZRK/2FwTxlFcbmGkU+YdpnHhlYewreeYvqRJCIebLWb8J2ZjLYRteMdU3N+YW2gDtQsS1V3p6yfWG6pZgyVNzMkLTGtPAsZGEw06dTUDj5kM/4mw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(5023799004)(11063799006)(261022105027099003)(6133799003)(261021121427099003)(261026121527099003)(261026140227099003)(261021123027099003)(18002099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0hBuW+D04YaFrCh3pdjrCn2LnjYrPbR6cUBPnjXvAbhlHSXDWM/P0USw+BdML8N/o7qmgUPT50amaNQru1vIdSRjrG2Icl7t+TXe1AACvio60ItWYXLr5zfl/5oSqEZIX5T4VsBVAx4ixPT/4sLM4EhK9ItCINch0CYqeyUQub9diP2g+CldiAgizQmw7LdUPrX0IcKQLFcYVRLsh1f+SnAaMG+6+R3W7q0c0OFB8RjKPHBTsqSNJkd+hrEhF0w7PBDqC5SleQM4Zqjwe5c0Y0xcixIgEXB1FTjb718DQQqZ22jqIAaR9d98XgG/lgwIF+Prdi/g3D6T7vhNud5gAqLN8FxL3w+xcIHERD+xjEgtcAkXjv7BnCJdC36UNnG5+uqxx+qGLeLnhvnu29ArNABZv2GDMqJzow3kfuCu5nwH1c0G7rhWwdF9dWZzB6wd
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:25:04.9882
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78834d37-a454-4b52-1aa1-08df5b4e1655
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8871

__ib_umem_get_va() adds the number of pages it pins to mm->pinned_vm and
ib_umem_release() subtracts it again. Both take the number from
ib_umem_num_pages(), which is computed from umem->iova.

umem->iova starts out as the user address, but ib_umem_find_best_pgsz()
replaces it with the IOVA the driver asks for, and does so before it can
fail. When that IOVA has a different offset into the page than the user
address, the range spans a different number of pages, and the number
subtracted at release is not the number that was added.

Drivers that need a user buffer to start on a page boundary ask for an
IOVA of 0, for example mana_ib_create_queue() and bnxt_re_setup_sginfo().
With 4K pages, a buffer of 0x1000 bytes at an address ending in 0x800
pins two pages. ib_umem_find_best_pgsz() sets the IOVA to 0 and returns
0, the driver releases the umem, and one page is subtracted. Every such
call leaves one page in pinned_vm until the mm is destroyed, so a process
can reach RLIMIT_MEMLOCK with nothing pinned. The count can also change
when the call succeeds, if the device page size is smaller than
PAGE_SIZE, because only the offset into the device page has to match.

ib_umem_num_pages() is for callers that work on CPU pages, and the pages
that are pinned are those of the user address range, whichever IOVA the
driver picks later. Compute it from umem->address and umem->length
again, as it was before ib_umem_num_dma_blocks() was split out of it.

ib_umem_dmabuf_get_with_dma_device() used ib_umem_num_pages() to reject
a zero size. That only worked because umem->iova is still 0 there;
counted from the offset, a zero size at an unaligned offset is one page.
Check the size directly.

The remaining callers have an IOVA with the same page offset as the
address, for which the result does not change.

Fixes: a665aca89a41 ("RDMA/umem: Split ib_umem_num_pages() into ib_umem_num_dma_blocks()")
Cc: stable@vger.kernel.org
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 drivers/infiniband/core/umem_dmabuf.c | 5 +----
 include/rdma/ib_umem.h                | 8 +++++++-
 2 files changed, 8 insertions(+), 5 deletions(-)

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
index dcb645419692..added17a6e3b 100644
--- a/include/rdma/ib_umem.h
+++ b/include/rdma/ib_umem.h
@@ -71,9 +71,15 @@ static inline size_t ib_umem_num_dma_blocks(struct ib_umem *umem,
 	       pgsz;
 }
 
+/*
+ * Number of CPU pages the umem spans. This must stay a function of the user
+ * range, umem->iova is replaced by ib_umem_find_best_pgsz().
+ */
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

