Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856099;
	b=zzcF55CxD0LLNPgdzS8hVntqYqC1yv935HL0GxrFBzw7g7+V2RYJuY3JtIPELG4rr2Zj
	 uqAEVuR1TKec39YQa0NBZR7m4g1SSFlCGefH0u/C6WVRUq52t0oxXp16hDib9FrlK9AST
	 jILanzscXzVvJCJHuFkoZgWmEetBzzmAiAaL7qhG/sK04SDVVLfeLwuu1RUhldaXJW3Qd
	 +wJtEUpPdSTh3mqwaXkuC7b5NeRwCC2SCAmIfV0/IfpGAY8bhp6Km93evyKeRFUpxTLje
	 fP5vOzJROgGBy1HcW5Ga+9tN2iSNUyZ9kqO0Ul85tXvFHfjMdoYujY91ffb2q08hqbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856099;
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
	bh=HQm84rV48/TJ6Cn2y+5kCaz4anbgdV4fgJFJsYDvZkk=;
	b=Km4qdhH8YxVlsItK/QPYl1cvQSeZsgd+WcKfJ5+YPTU/Q7N3CC3RePfXhoXQSNS5JWG4
	 p2QkZJ+4+1Civ2ATaXdA+1wRb6qzUCd39yDgBhpYTgmaCdRsd47hlUMwBJLV8r1cWEuV9
	 Z3rOfzFhQq+4mEKfxrJqoYknVoRkvdks+/D04Ztf3SJxB05aNziZUISL7FHPuc9xaYyLU
	 QZsPPqggmG9nv95uh7c4NPYe1Y75yh/3R/U0ER0OMO7KAKamRIdkuS7r9OnNrIfcHq9rJ
	 w0ZZEdxt0TD4RSvLrlLdZEkdMszuoMjSP3fmYnrsp0MSD4CP6KcqnNeTUiP2nq0P14w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="0/l0hCQd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010028.outbound.protection.outlook.com [52.101.46.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC99606A333;
	Mon, 21 Dec 2026 12:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC99606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0/l0hCQd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=arQ/6UqatM8J++F9Tqa3r2zTV8NQZQWpVOmSjrA97rLkuF5Ekvr7mucDkDaMYD4y0aLBxoadcoBfKyug/TR9rZhS08jG6jbbwTf2hUYRr7OG9sgo37xbEzGDFKbMqWBauxo8sfWJrCWoT8N1R7KiPciSibdz6crLu0BcVzXiHHHfhrND+QcAZ0f3gsb1qA3X5bB+4VXlP8e1AAo2C7uJzFBFPbtYoAK8+tX1+QSikgzw9UkZ6bahcqffPJwOSwar/5kTtP/nsQNFQw29cuyvKfcZUcXwh9rqIXlRxlP7qIASUNpaY8j9D/ybBa80DEpm36XraTjYbUeNMkxGjEXG9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQm84rV48/TJ6Cn2y+5kCaz4anbgdV4fgJFJsYDvZkk=;
 b=Mrm2aU0kk+khSTWWEMFciGtobyz6b5DR3uF6gcjZC9fU4fgF/p+Ne4Z+uB3WpIzIkigU8C+GI5sqqP8bWGYZNBjWesUW3ViKwu6ptukZr5jmyLCLPu0+XKBGWTbO0bc67z8CBRovA/CylvkBI5wDYDbGWFKY+tHSce5yJNbmovt039i1eXDTUeODe4sQLb0rFRRsXeU6qn6DrqrAZmqGkcDHDWmerULW+O0AZcYo/1OJrvjTJm+PcZzGj/2eE7UyQFSQTjFpZdcslimkFJh+xyB5GrB6Esh64r5SnBTAu7UN3neYQ/WwMzJuEw2ztcEedSZG6+7f+KfqxefOsjlEBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HQm84rV48/TJ6Cn2y+5kCaz4anbgdV4fgJFJsYDvZkk=;
 b=0/l0hCQd0Uk5e/zEXx6h+dgXHOzABRO3DUZbvghTtcjYPrF3riHkxxkAqaC0pqRyNrFdjIowstUMucF/DlvsHsTLIdCiOipIl8DGWuJn9TeAN1+n7EkiC/X1SpK99+jmWro0DcAVjTgQGEJM1xiI2atDHXR1clMDONxGaf92yx0=
Received: from PH2PEPF00003858.namprd17.prod.outlook.com (2603:10b6:518:1::7a)
 by CH3PR12MB8546.namprd12.prod.outlook.com (2603:10b6:610:15f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:28:15 +0000
Received: from CY4PEPF000392DA.namprd03.prod.outlook.com
 (2a01:111:f403:c936::2) by PH2PEPF00003858.outlook.office365.com
 (2603:1036:903:48::3) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 12:28:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CY4PEPF000392DA.mail.protection.outlook.com (10.167.247.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 12:28:14 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 06:28:14 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 04:28:13 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 06:28:11 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v7 1/5] RDMA/ionic: Bound user queue depth and stride before shifting
Date: Mon, 21 Dec 2026 17:57:46 +0530
Message-ID: <20261221122750.2050493-2-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DA:EE_|CH3PR12MB8546:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b70e987-4de2-4190-a12a-08df5f5de281
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oWiwp978ftP9ERBrNsZ6yj2Rkg53jESA+C1BI7XiEG1WrdeSD5s0kw/M7tni3/5JvUk64AX0Ltf86VVucZP1TTA42KHaVQgOoRN0oF4QuqcpuJA4+nmUWSizAMswwDSiDIbPIf4aCWWugmfeCH1NpOz6fHyieKWOjkYKkqDXnWr0hrzpUtRDMb+ULPSJAcZUDVlJOPVEhy3y0hmntUeJrPxB52mrQKVwbDn093vibsYbYNheEWxh8foMobnRt5xZhjYaWf6jlI7PNACvut+Z9ptnuy9Op3eKVeLTZZMhLar2K9thfSvcBZkws0cEOzAnQK7ifHsAF//8Enia1yX0jL/iYFU8AaEWTOeUynI9u9Btg4GIh6AJrjU7cvmnMlSLs4GWmwqME44ievm2XqcPQ2x8FjUxGjjRH+MFa5Zm9Wo/8tkcyNlwy5D3VXTYrCBZeGOVD0ZT9LMWYWkenX40u6jRydDSFLgG1Zea2UjHwWG63WjsZ2J9hw6WhPjWYemuihqjRoRp9BNmOQModgAKbwFauRW/Qv06X/R51FlGRjCnX8syGwkPqMJuY0ck93UkN4Q+r2plXHaZnvk68P34QA+/+InC3pqr5JV9TtL5lJDoZgwbvYq0NcTYHhICGCZvPLr+c2ZthUM2/K6R6SnZLix7vWw1lL2FZaRSA4/FXQOJF5ENuW80zC/OF8I8fFKhn9NT6YM09e6/DEIFugKj4Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+fgITMhuSA5xkda13fM4klBiFwx1Mc4Uk9JXZAx08sH2rOIIvmRSwv7MZ0VsvcGGbO3fhlcMoN3tp7BehJene9UCOc6m7mdoG/qWUMdTfpubp1JGXVGIM1s6zeCbVrPicWb6KumnzZ0c/BtAv8ADe9kUZy4JXIj53aDdj+Zs2Vd+SZlGeFx0LXU+2MuK/2NieQLUQJE6AYjilBJM6Npa00POs5HznBzsBMQG8a697AboflJqeuWpKQDWZspnD2bD5WZ+/3BPsXV1x7xQbQIT7cfLUsEwxD9PSaPI4DB6bsIVrgVSQ02j4A85+XTgTBs3zPzZGGiY2nLLH8VFnj6DXrpHA6uWRFrs8jZeHUgqzjrknE7PHwzmXQyhWjYxubh/ZBQqAJ1RovY6SyLjR+ilXqWxWMvfHLpVfCAIzYxF+oe9fK367y90K2+btnykeyeS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:28:14.5745
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b70e987-4de2-4190-a12a-08df5f5de281
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392DA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8546

ionic_validate_qdesc() uses depth_log2 and stride_log2 from the user
request as shift counts without an upper bound. Both are u8, so
BIT(depth_log2) and BIT_ULL(depth_log2 + stride_log2) can shift by the
width of the type or more, which is undefined behaviour.

Where the shift count wraps, as on x86-64, the size check can be
bypassed. With depth_log2 = 4, mask = 15 and stride_log2 = 60, the
required size BIT_ULL(64) evaluates to 1, so a one page ring passes
validation with a depth and stride it cannot hold.

Reject a depth_log2 above order_base_2(IONIC_MAX_DEPTH), and a
depth_log2 + stride_log2 of BITS_PER_LONG_LONG or more, before either
shift.

Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
---
 drivers/infiniband/hw/ionic/ionic_controlpath.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index d9ba5bc9307c..81bce49bf1ed 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -23,6 +23,13 @@ static int ionic_validate_qdesc(struct ionic_qdesc *q)
 	if (q->addr & (PAGE_SIZE - 1))
 		return -EINVAL;
 
+	/* Keep the shift counts below within the width of their types */
+	if (q->depth_log2 > order_base_2(IONIC_MAX_DEPTH))
+		return -EINVAL;
+
+	if (q->depth_log2 + q->stride_log2 >= BITS_PER_LONG_LONG)
+		return -EINVAL;
+
 	if (q->mask != BIT(q->depth_log2) - 1)
 		return -EINVAL;
 
-- 
2.43.0

