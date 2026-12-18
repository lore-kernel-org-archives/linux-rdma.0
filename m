Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594578;
	b=ZlEA0g2pnNKsxRuje1QjRz0DSnE975U4qR8vHxtoaeIUiptq14T6ykaWYZ+LoqnzZDrG
	 OydAL1tcoCJj1Ay89cnGvDf1VNW4O1A9+rS0/kygcoXhG91UrreZFcbKEwneWRdvzZlGl
	 vIKBFt+LowOMNSw+QdTilqmb75SAdpQtKkk6MLFiUJAb/sBsNO59OYrEH3522ZgdPrnSb
	 Wh7/wTsyF+44Zg0zUaLQc727Myk2r0jzrxaJDON4Ga53Woi9rulsIEFeAX20zjxcXj2bC
	 Ko5vQoNb6Ky1lQuTGA+ZU3z0ihcBF53tPIpwliht3eQyDRAIedvo0XUP5ykEWs11sOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594578;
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
	bh=ZYPnzasxoRycy/+cygFaFb+xcsEQpgGDfwyhYdV2/DU=;
	b=IWYxBzyhrCINddt2oT4orV3XCOmTuqsajPI8MZWIAslru5IDDWkyVjRr+u/OOqjpgmGn
	 kcfJAGAVdbRuuiQv1l5Vt2yZC3mbIUjNCH/4T3VKUpbc7VnK783PkJfDbAH0952uU+pLy
	 pSNnmFhxsVx2AEm+YJCLv7QOEMhL9oLPO1wyrMIe5HRs53ostCCYR8ZxGk4wsB9LpCFBR
	 0rTbbpBT/pCpBn9fU+DvRf+fAARdpdAcju0UyVrKW05IN7m11rhLAbWfUGtWgoba5tJay
	 imb08uBteYOhpsHzqrTClAqxke+XLJmCo6Rs4VcUpAvjQMgWvZf5SCQyitUMK2WGkqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xt3IHJmI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.50
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010050.outbound.protection.outlook.com [52.101.85.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27D2606A33D;
	Fri, 18 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27D2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Xt3IHJmI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dh1S6k/sPRcUUD4mfTp4otWEBM9cslSSJoz078fCCI9OiHF/GffMlnS/5sICaWWDZo2L4AX4+5iLlQd30oeQrVVo420e5VSlhuUcT75+NRkELexKJ25qI0L6pTvtjct0F0w1a5RbgW7bv2Z+etTwdrJmL2S+qaS69OA6PbEf4pTa7e9pUhjJ46bNXLZyZGK4cdja3A7+3rGdzrNjAY7fRIWzq5CIxHIczMRzpW4JWGJUBuU6/Bc4WZNiop2AiOMgleYzY4uYMzVDNXLJkbjUZnyiQiUYruqOysPz+fhVNfD0prFFAvaEhefU5awC/MLZubFkJNwYDcWRR0QfJcQ52Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZYPnzasxoRycy/+cygFaFb+xcsEQpgGDfwyhYdV2/DU=;
 b=mK7yItbnwC3qZtzpOsI14PL8EpG6kmWe0F2qZ4Rt4m8idhv2lWc0gsAm4KfsWmO0mXQdOzzvNe2ZBuFMKMI8sN9iwg02nYR2C7v7bldBXv6b4itXLHfvtOdoDIl2n0FAp6925qkD0dzkOHcv0SnmGtRkocRIS0YgpMT+ZI4HopV4z6ykV+1jGUUJfNCEtQqHG9EddFTbtPlNwbD1qylZtJNnusFozjRh9ZF1dmgwCCuRlo/JdTk9cdvsvrGB+LNioNz4SgmUqvxPiAWO3NOS4AA8209IUL2NL8fYuQNoxksO8eYMoxoTR6+tmP3DgXVMVuIN/Hu54Wu0dh3xuLkw9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZYPnzasxoRycy/+cygFaFb+xcsEQpgGDfwyhYdV2/DU=;
 b=Xt3IHJmIuwO6/YP9RWdYltUVhJbuk3Y4lDg+IM1adm4gb0dBdS3c0EIUsKsRiUX7izJjKfjdaCIxC1aYhf5jvhbfeIASD3rvkEA2esALtrYDN2U6AyCcmz5Mns/7WW0qGA2KW/lluvULsKf80/0G2lhTUADppS0XFUxzRNnhI/w=
Received: from CY8PR10CA0041.namprd10.prod.outlook.com (2603:10b6:930:4b::12)
 by CY3PR12MB9580.namprd12.prod.outlook.com (2603:10b6:930:10a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 11:49:35 +0000
Received: from CY7PEPF000000F1.namprd05.prod.outlook.com
 (2603:10b6:930:4b:cafe::66) by CY8PR10CA0041.outlook.office365.com
 (2603:10b6:930:4b::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 11:49:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY7PEPF000000F1.mail.protection.outlook.com (10.167.247.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 11:49:35 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 05:49:34 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 05:49:32 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH for-next v1 4/4] RDMA/ionic: Cancel the EQ work instead of flushing it
Date: Fri, 18 Dec 2026 17:19:00 +0530
Message-ID: <20261218114900.3835251-4-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F1:EE_|CY3PR12MB9580:EE_
X-MS-Office365-Filtering-Correlation-Id: 849b6813-9c3e-4e5c-637e-08df5cfcfcc3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261021135927099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	5mAmCse/pOZ7wNSr1FxWU9wQJhyBBSdBgJQWu/5mMftzqZTFGxVlM9FS7/0iLjelY4b+59pgAJRxTK5izoAlqN/pvdLio+nBzU4jdnNWT1XzIrnroqcVbkrXPP0vZT3kRupFZJUIqiXWenGQBrYSGyqh/au1qVowHjEcy5V9I1QX0PSm4FggxbHRpqpzYGogCgZdcXIulBNxN1pFQdQZXX5d06RORl9vFRy9u5m1JgpJ2DHn/BNV8ua2wvu194ldqFis4kNqXyPJqafCxY9DgiET5NGW9njoA1gGzedS3qpU7wk9PMVAGuLYXqD+gmXnhDVXzGx3CrjDMk6BNRw2KMGPPOnflJpp8wxrYLcBKuagXPv31kCZwViQ2HkbbJf0waT+drPHBUjEKxPsy65eBSHnNewYPhr9nDotE8ntAlLMOhW234M1rUbHN1PyjOvAPta52ta2el/aJeEzdOXiFbEzoW80kwrsyO+BaXjPpUU4TFKKSyPqgCoUb4P9DXi/OQ5mjMpo/oF0XRkOsDeTWBbovKHHXHU+/tR9m9HD/ZBFzXK3dZv7JFbwhxHwTwV6vTbHVkylkYAcyUzrGgJULMJnYj0AzZR2e4lNG+CVw5Tkvy+j6xlREc0kHMvgy73k9/6LHP991B6ek36S88mjPPbU3YbEt4gTawobF2peYhPXIgZGj/+XJCtExXW7gCe1U51qJY1muywRleSG0beS+A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021135927099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iUmqzcl/Xa5FbHJFI0qO3i9a/gyYtZfmQuE1xuC6xAr9UMCEGsB0Yg4EGHhtZEgQY1QINH+hxUP8I4fwbu8qQo9GLLfqBVT0aG74+XzAC5b55aBLEYQDTp3wWyGL8dDVRiV1BoD9U6vY4tFwEE3Ua4wyPr/srbYr4aTqAUQRqGtAR6wPBrPVvhqJ0t+xCbfnWJQYnOZn2bgYgLeSWKyrbTYF5jACRcN8tG/F0g/BBJqALkWjlBLimXaRFCJCIkRaQU1W71OazwfTSVBjN64I4r2rlGDQd3HSzYdav/P32i8LQd9yETFZX7yyf7gshnUa02gQpMRo/hHcrbUZjYI8UQ+EqyLzJ6gp9hw59uXyd4SXNOMJVk+nLMd6qKwUQUAN+offl68aYFy9ONJvYD6JtfeK9yrwh3igXvDHALTp+TxKifAnm7DO0Qd8jD6lsBIC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:49:35.1181
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 849b6813-9c3e-4e5c-637e-08df5cfcfcc3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9580

From: Nikhil Agarwal <nikhil.agarwal@amd.com>

ionic_destroy_eq() and the error path of ionic_create_eq() clear
eq->enable, free the IRQ and flush eq->work, and the EQ is freed right
after. ionic_poll_eq_work() queues itself again when it uses up its
budget. An instance that passed the eq->enable check before it was
cleared can therefore queue the work again while flush_work() waits for
it, as flush_work() only waits for the instance that is running. The
queued work then runs on the freed EQ.

Use cancel_work_sync(), which also handles a work that requeues itself.

Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
Signed-off-by: Nikhil Agarwal <nikhil.agarwal@amd.com>
---
 drivers/infiniband/hw/ionic/ionic_admin.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_admin.c b/drivers/infiniband/hw/ionic/ionic_admin.c
index 6b0c01dfb7e8..383888462d04 100644
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@ -1146,7 +1146,7 @@ static struct ionic_eq *ionic_create_eq(struct ionic_ibdev *dev, int eqid)
 err_cmd:
 	eq->enable = false;
 	free_irq(eq->irq, eq);
-	flush_work(&eq->work);
+	cancel_work_sync(&eq->work);
 err_irq:
 	ionic_intr_free(dev->lif_cfg.lif, eq->intr);
 err_intr:
@@ -1163,7 +1163,7 @@ static void ionic_destroy_eq(struct ionic_eq *eq)
 
 	eq->enable = false;
 	free_irq(eq->irq, eq);
-	flush_work(&eq->work);
+	cancel_work_sync(&eq->work);
 
 	ionic_intr_free(dev->lif_cfg.lif, eq->intr);
 	ionic_queue_destroy(&eq->q, dev->lif_cfg.hwdev);
-- 
2.43.0

