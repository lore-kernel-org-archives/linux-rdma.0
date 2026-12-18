Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594577;
	b=t/Yemse6faNRC6HgdWIJ0qMp1yN0xySwPa+fcFXmr6KFK8Py5Cl4rXWsAQkkkGdWVcfX
	 Lu33pqNUlzFEa/vjchI40UXstoqdr0e/FjarbmJ/ubq4w1QJwAdEiq569fhp3aG6Idk/9
	 sy+yw2ki1tANE/UB3nk9+EanNiUdolxHEuFZmjsukX7Zjw97n3M+v6dXAuSNhq5CHZ/8n
	 f57Q832h8BU6vwwD6rDxIlFowdfPuMnXcfIKIwx63r11cl+2toVShfvf6uDB0o3T1Jgim
	 CERhtAQW+9Z8Di6L+Nmu+FEB3rkY14rpB4Lqapk0vx1cQvslLuE/e/Zm0qwy0bugX1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594577;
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
	bh=+1YTMrciNeWgrpplmDtoHeOi1nfNPpAfXk+A1pxC2aU=;
	b=eqpXKz5+gTWL2Z3Mhvp/YzpqlWobV0bZkJJPE9a0/lLqNLrPHm29VwoarPG5YJHmi72z
	 Z8xEbYRi1dT6oIpKxzMfTewe/q9QkRpQncP6NJKK9lqUlDkKdXzpYGQaRYIfLBDgnUQyI
	 GI4gV4mOjPYRmMAJQ4jQa7PuHi+VKYmwo06ayf5thppUganC40x47PQphPEO1KUZY4Cg2
	 FLo8xiFJxGnRjasOCB7DN4OC4KKdb+zvfTTipVMj48hfczeN4qnqgK0PtykrtDhRrGnLS
	 49pUQFxVnCuL4v0VLT6VCkWAaMLDip60S6kY9Ey4+4k9Q2jAg/fO9zN0ph11Ek6kzZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cYTaBbju;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.68
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011068.outbound.protection.outlook.com [40.93.194.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6D8606A336;
	Fri, 18 Dec 2026 11:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6D8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cYTaBbju
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QvrdMiz0cqWvPJ3TFHG9o9w/HPfs3nFomRVHl3GGlpan25i/7/cJshL1D6nvU1IRXr7bx8Xq2LZkHQkP865xna4mHEJcrlq3hll+lTrdztn4BNx1Eu4OcJQUlJfRKWk5cluUXI+z5x79zsceBPvsVTwNj8eEXWhjjrNJrKSI7k/bzvllbn2jOp9lg0uRj/ZqRgaQFwkHsr5cL4j36HTxVRa09T9ob/msf2h3jng7YuKdGyA6FRBn9lAvMk6R9En4mkhjhBkNBGfLLpn0QYEdDkkWc/dSBtEue3tRAix2Xctl0l20dGsSPU+oDh21/Cug9PAsqeIR6fZzMvmQac6MeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+1YTMrciNeWgrpplmDtoHeOi1nfNPpAfXk+A1pxC2aU=;
 b=ipBzvPLJyJ6BlsnF83AhvMrM9QQzkTgbUAlEOa2Y6GPonjBybCpp1sLF7QkMV+voyDpIDKtgN9A2fgoJCW26pGWJ8/qKwCqpsttBzbTTXWNklcAgh/fvQSlkpy0mez28nZ7Nhv30f8g2WPO34sBxckDqOwtXNNTtct3/4op6RWopCTHXFhOehhbJq2vw+xMLXhTMY5rVjilfrG9YX37+PHdfAwlMeYDI8FqxtoZgMapxa4RInrB6hZbvzj+ylrfy/wTYQWHCOrXR924kQE2h+cyNzoeYPbZ6+TWrLCEBayV5fbR8NwgsmnnzM1PXnvCki/q0CO6Qkvtbb3slFXQrfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+1YTMrciNeWgrpplmDtoHeOi1nfNPpAfXk+A1pxC2aU=;
 b=cYTaBbjuu3CmXX8PbWTycm+o3bheR7RPjZwGWyNpFeOg49hydlSskdQNoeLrY4LX5SxXsJTgvoZmoyyeiq0cMOkz39eD+FGEJDAz2eFvSszAoGM5I4Py3JV7kPYxcKAI4sA7bzWruw1nOrM/csq0mRtNAwIgqHZvtcBqR3GjCJw=
Received: from CH0PR03CA0114.namprd03.prod.outlook.com (2603:10b6:610:cd::29)
 by SA1PR12MB8888.namprd12.prod.outlook.com (2603:10b6:806:38a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:49:33 +0000
Received: from DM3PEPF000265BF.namprd03.prod.outlook.com
 (2603:10b6:610:cd:cafe::5a) by CH0PR03CA0114.outlook.office365.com
 (2603:10b6:610:cd::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:49:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BF.mail.protection.outlook.com (10.167.23.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:49:33 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 05:49:32 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 03:49:32 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 05:49:30 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH for-next v1 3/4] RDMA/ionic: Unlink flushed QPs and CQs before dropping the reference
Date: Fri, 18 Dec 2026 17:18:59 +0530
Message-ID: <20261218114900.3835251-3-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
References: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BF:EE_|SA1PR12MB8888:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e69fee0-b640-48d0-a239-08df5cfcfb8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003|261102123227099003|261021135927099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	5t0pAcrhzYX8w2k1U/x1Nup/gKpT7Bfq5EGX+SoIkxqPbjZ15vFICsV/1Uz5K11JdZdIWtd6PQ7AobJYMqVF8JO04ZUA4604KWYrFKeDLpjXER2/gL6+fMXpVOgIPA5U/O4SolE9murxACRu2VpdbfeZGa6Wcr2UeMtceqkKAOocCjAvaKej5ywGumZ0BBiiPxljBviHPtFNXjB+XU4ErikUXDoa8GFC8idfo/gJWn88YBSOmK8WUBBROAIe4Bh7SSbPOsMzf0fTgtbJCcsW07Cyul2hC546XoUfHRT8CxsxD3u6rYuR1z1TC6ntr2BzcZPRB87Rs0PcUwaiOm3/2RyPSCWl5BcQm6bGelyv1ofizGDPpZDYSPIhGO6yXdkRHRphjIlPSxXH+p8zEt1qQfW8vNZikq9onLXxYn04FaNWeq7GXUVrRbQXJAfA1mSARSDSIK5fkkHMeVHzt026sHO1kYeC+Uj4TK5E1ioKt+YeVGZj502LEd5QGUtjHlx+iW2eUA8eygMo+m/tSbZzhyFXhucHf/HyxwrAfsT9ZPoo1OJDmvOcQVucp98TeVCeRh7PIdo1xboB+tvkgQKznUwpJW11mX0ogta4GNQulsIb0n9uBVC1G+IJJHXQJx19irGJl/p1tjJFJgGCfx4gprqb2cmc19hN7i3RBKuoqq3PNy1GEZ8oGszSA6T/wAqdNy9TeSFGPlJdbxSeaVojgA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261102123227099003)(261021135927099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iOCOUs3vGXVNfWI/3pRdKZjGfrOF+i46dIboR38CEx47bHBnV1sw0k7C5RpSkuuegzBI1LcXj/FE8RQSVwQucsSnlSCIRDQtZEL5ofHzD2YlJjRmJmrxr/GElHqqhc8TJxvfxfK3lZv4JKnQRPq3tpeTZDOaoO6c/cmujGqsXP3lT2iNETWTeD5lt+8IoyBhexRQFa/2vGiNyqjgA/UIa4IBTJvVJZlkOxMeCEopEPZfuxghOb1gCVP4pK4i6WKouJ5v2YeHXRtbFvPbSacEsrjrcXiaRryP0Sl3ScP0tHSmMLJ5tExgG8kt2rxrStaBH3SeknPHmK1dcAI4IM52I6JnEpp/GzSosVKYzKpNdwWjRjDhssil2cUSgefLLgRvfqfS9nCyMJHl8U+C2LAZpViFIEBLftwT4oZyNbB04GGLLGvcYDNze9y65fFFSl9y
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:49:33.0902
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e69fee0-b640-48d0-a239-08df5cfcfb8c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8888

From: Nikhil Agarwal <nikhil.agarwal@amd.com>

ionic_flush_qs() takes a reference on every QP and CQ, links them on a
local list, flushes them and then drops the reference before it unlinks
each entry. Destroying a QP or CQ erases it from the table, drops its
own reference and waits only until the last reference is gone, after
which the RDMA core frees the object. If the destroy runs on another CPU
while the device is being killed, the kref_put() in ionic_flush_qs() can
release the last reference and the following list_del() writes into the
freed QP or CQ:

  destroy_qp                         ionic_flush_qs
                                     kref_get(qp), list_add_tail()
  xa_erase_irq(), kref_put()
  wait_for_completion()
                                     ionic_flush_qp(qp)
                                     kref_put(qp) -> complete()
  return, QP freed
                                     list_del(&qp->ibkill_flush_ent)

Unlink the entry before dropping the reference.

Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
Signed-off-by: Nikhil Agarwal <nikhil.agarwal@amd.com>
---
 drivers/infiniband/hw/ionic/ionic_admin.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_admin.c b/drivers/infiniband/hw/ionic/ionic_admin.c
index 644e6c107a46..6b0c01dfb7e8 100644
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@ -702,8 +702,8 @@ static void ionic_flush_qs(struct ionic_ibdev *dev)
 
 	list_for_each_entry_safe(qp, qp_tmp, &flush_list, ibkill_flush_ent) {
 		ionic_flush_qp(dev, qp);
-		kref_put(&qp->qp_kref, ionic_qp_complete);
 		list_del(&qp->ibkill_flush_ent);
+		kref_put(&qp->qp_kref, ionic_qp_complete);
 	}
 
 	/* Notify completions */
@@ -716,8 +716,8 @@ static void ionic_flush_qs(struct ionic_ibdev *dev)
 
 	list_for_each_entry_safe(cq, cq_tmp, &flush_list, ibkill_flush_ent) {
 		ionic_notify_flush_cq(cq);
-		kref_put(&cq->cq_kref, ionic_cq_complete);
 		list_del(&cq->ibkill_flush_ent);
+		kref_put(&cq->cq_kref, ionic_cq_complete);
 	}
 }
 
-- 
2.43.0

