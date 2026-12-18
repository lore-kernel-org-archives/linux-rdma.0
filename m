Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594573;
	b=hGKpjQwwQRK4wK24cWOah1kyUGwmj5+1WdIn1fKP/iHlc/PJ5Z+KYOAVNwYpqH8iI7nb
	 f/agHh6Zj1C4gg6XHMHSgKp8Sj+2y/aXAiHxfPqS4lWkEmKdljsu38vF9r0TC4Os7aM/Q
	 9ugZvrYTRwb26PlxkdK14crbOfrDKotdLHxWCj3NcL2KuQpeD98reKt1du5rFrlFXFaVM
	 HcttuL/a/O1lCobyXHV2u2f1aEOF9cLJSDwaJLiHVbi2i6zDRrhekOs+g7z+sIlfSHmsd
	 tYZEX6abFAwC506z/PKW8qSbVErGr5nzgzsT8rO9SsX1fSs4FFc22HRnFNk3vmCvqzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594573;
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
	bh=ca2sOA8Ir5x9Y27aTDI1+tgY0ygoa+O/0jUUJZdEUDU=;
	b=rUZ8r6QR0kO5ibyxATCA+H4Jr9h9WMLtZPM1qBxv0DFhYS7OeFfFX7yFUSYmX6CZ+xLu
	 mMPvD2Um29NIUJNRAtkr0bAxBXf2dEB+bqKiYyb8brNOms3ZbOg3bb74TYAi7M4i3OQ6z
	 yeZShmg5fO+eTFUKmgIoPWX2LP1vGXY5+pN1HJVGTZ9kxKQbAiif+3oak7wA15HxI6xWC
	 Vg5PfqFOWceH9CW/Lgr9gSteoJeB4wRUSCRt8deokzDg1JX5aU9hXJbklwXINSZGYZKli
	 wIDZQ0mj77OIDh32bB/RpeqauWSUyh8LG2M4KU0TTJE5tuXwEI9KsjhXjNhUiq4tEhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nZdejVJJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.43
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012043.outbound.protection.outlook.com [52.101.53.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD654606A32D;
	Fri, 18 Dec 2026 11:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD654606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nZdejVJJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RNjp5JuAxOy6B60oExavM0SCnVHCYBj72hSUvyh1KFMhBh3i5I0/kKpP3sVBihK1LjN6AcIBN8eP+JJxd3F6OxEtS6Zxp0ufC9vykCJNIzwhNbVcirzc68QgflmpBDazEKcqsxWsohktXTn9WuKgAixBvWvrM6uaCO4cnMohdfDMrKug/xbWKi1+p03U0OHS/SqVo9aqIZFoShfc9cHqTpvh8xMZxf/Z0/4JI7iT352+Uk7/biNWN809NWb9JXQXLZ+w2+0BLx3GW81fI0wdovFcH42UlTploKZNcqZ4LZG1QU2giFjgmb00OKyVaCsuKx2UcrQDV01ZVO6iw8FrIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ca2sOA8Ir5x9Y27aTDI1+tgY0ygoa+O/0jUUJZdEUDU=;
 b=M4OPwIIuCrV8UymDRLgLg7jtWrcF5IS4TvKYdRKCChZ3BId5HIMUh3440e0MT1/UUv2mb0IBagyomyotld3R6oc0S7xGZv30QW+ygdZijYLqKFsDc1cDQ87Vpe1v2HmR397lTfm8xPkQq+V6xBZF1D++LMHkDaOIlcBHgujDV5WaQ6Ye+39hxIWErKGYTlLJ5ROS9erkcvX/YqZrBqdNSFNs14DapVUSpouOuWDTr3CXPxU3XWNWm1IOuzrUHXAHCavEgoDVtF2pT8Zf0WW5R2rZpdnsVczMmZg9MpOIrkCEm2qdwUrfO7GX0Cxx5C5sWZUfw9o4cLyyx9SX39eP5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ca2sOA8Ir5x9Y27aTDI1+tgY0ygoa+O/0jUUJZdEUDU=;
 b=nZdejVJJ0CStRh4mDYnEt9AECXLocAs7cuhM4eA+QscXVwzsuE7UuabgUdTqXU77F+RL4ce3wNFWKje6/VDxRslo0TtT/U2MRp2PIPfP73eNOK/2wPgt2BtnwnFWgG6CS3aLnHKSX+AvDi0FzlViJ67Dg2f8ZCseJKDkhe4AdrU=
Received: from CH0PR03CA0111.namprd03.prod.outlook.com (2603:10b6:610:cd::26)
 by BL1PR12MB5969.namprd12.prod.outlook.com (2603:10b6:208:398::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:49:28 +0000
Received: from DM3PEPF000265BF.namprd03.prod.outlook.com
 (2603:10b6:610:cd:cafe::4c) by CH0PR03CA0111.outlook.office365.com
 (2603:10b6:610:cd::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:49:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DM3PEPF000265BF.mail.protection.outlook.com (10.167.23.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:49:28 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 05:49:28 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Fri, 18 Dec
 2026 03:49:27 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 05:49:25 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>
Subject: [PATCH for-next v1 1/4] RDMA/ionic: Destroy admin CQ before freeing its adminq
Date: Fri, 18 Dec 2026 17:18:57 +0530
Message-ID: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265BF:EE_|BL1PR12MB5969:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b838deb-e902-4006-6e47-08df5cfcf8c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|56012099006|18002099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	F22iTVFK8D/O/rCm6nzN4RPjJlHHv7Jr3zc7XIxGIOHWTCn2lJAtyPZeP5uKTdqBrDeN4emWhFu3jwEuUm4VvRB7CTeCzvDkXwnviyiLBK/3Oi1+8awxJ12Ba+ieFiWRwdEYtdekq3omJM1o4OwVwbYxSbkGvYP75Odw4J0BDIJ+mRjxuxab0bAlN+xCsYHkKBr84Mji3upqX69zzyG/1oEaICo7sUXgai5D0PKiny5CfpJxxtVDLj+l8n/paDwOBFlrve7HGTcKAai4mxUpr5PPSdm3Vs1fr2E5GBAAcFg6HyBhVSiwBd09UiXZhHgqXv2lcbKTWmHnG8JX2IytyQ2avSOQioPRuT6dJcUWmO+Bwno/JDSNVqzOTs11/ZEJhSEMAe+auQ79sXa/IiDHDS5lxO7epllYJFPjtiyJuS3ClKU4fzF5iXWMrxUiuwVo1kU+gqFcSf/6mF7xwPyBNjVPdOuyGrlXkPlxD8lc58nBudPgbnzAhLzfpRLWP92pDiVTRyAjp2fg+zFO9h4j0lAKPrsF9y614MTE5K8ypLgakQRasWZwB/oC0vNH+5p70pgJFIpfaI6RzOLyIcqOpVZygXxrPF0zVK9YdLRjuN2s4GelD5lo98tAbm/WJAo3T3xWH/M61Y1Or2U38zJ0+dFeukDmuMhn422d/579JRU+tQ4Lse23IoEq6XwbExOxdgjNG+t++vKmgTY9N3ETEA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VsEKP81ViC9pqtlIEpta66Io4zw+yPIQ55R0yuYJL5VjYQcPOS151iYwJSgW2DiZqGEEPf6HbhelvYwQd98aI9ukRJ2kAzT2OJB/Fye9X67G1jFPuTL+R3XKrGihuPJGKu4RmLWmDJxqvCASNxfkF/qSPOkt2F4w6xk/r1aZ+9E5IuSMDnkkF6nZm4c5Z4S07TnCHOMlovPgDO+M8grTmr0GjsBll0+/yOeIeKvDLSALKyI2YlU1dDIHMbLqLRsslCXIxBJGFsXr9uofMyBB6fjw/OnhfIHtJ+kDz1ShMneQp27mM92Z8sn0PkLIzFyS5lerpXMYgRAaPX9kEAXf3UWqhfGekQbl4ywvck6ap2yygZudJ2znK0kSIIUMXUwgVjL5+eRhHcjge5ORA0/qierwQVe/V6gB6g1tdiMcIjALLJQl3oCW5XqQ8WbkNF/a
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:49:28.4370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b838deb-e902-4006-6e47-08df5cfcf8c6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265BF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5969

ionic_destroy_rdma_admin() frees each adminq and only then destroys its
completion queue. The admin CQ uses the adminq as its handler context,
and it stays in cq_tbl until ionic_pre_destroy_cq_cmd() erases it. The
EQs and their interrupts are torn down after all the adminqs, so they
are still live in between.

An EQ event for the admin CQ in that window reaches ionic_cq_event(),
which finds the CQ and calls ionic_rdma_admincq_comp() or
ionic_rdma_admincq_event() with the freed adminq. The reference taken
on the CQ keeps only the CQ alive, not the adminq.

The RDMA LIF is reset before the adminqs are destroyed, so this needs
the reset to fail on a device that still raises an event for the admin
CQ.

Destroy the admin CQ first. That removes it from cq_tbl and waits for
any event handler still using it, so no handler can run by the time the
adminq is freed.

Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 drivers/infiniband/hw/ionic/ionic_admin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_admin.c b/drivers/infiniband/hw/ionic/ionic_admin.c
index 0ccd869ad8e6..667a83cca0a6 100644
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@ -1307,9 +1307,9 @@ void ionic_destroy_rdma_admin(struct ionic_ibdev *dev)
 
 			cancel_work_sync(&aq->work);
 
-			__ionic_destroy_rdma_adminq(dev, aq);
 			if (vcq)
 				ionic_destroy_rdma_admincq(dev, vcq);
+			__ionic_destroy_rdma_adminq(dev, aq);
 		}
 
 		kfree(dev->aq_vec);
-- 
2.43.0

