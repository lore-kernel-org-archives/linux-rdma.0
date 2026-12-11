Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980974;
	b=o1BzthCTukbGfNMN3GZohtP/q82A5iferLE+EZJPN50dVCGjDbjFUTJ7GAfSLffBcVft
	 4P5HPZPolAmSvUooeJ5tNL2ET5mVHuMb1zN7YgG/IYWftkT4QmL68bnx4tZEF2995Mpb3
	 U5Bp9AbiLearY9ovL4H7OGMB3bhmbYYV18p/IdJmeN7+ft8XIp3F6kaEc+SiI21eNH9t1
	 APVTmX0X9kQ+eNkL5ymOr6C2bLnR3KUc/6su+JrKGuJBuVXUHuvP56+DHh32Xrjbdtqoj
	 v4sk8DuST2+26qu4+gZBrG8pxZPAfGodqdcfhjAj1z9eA8fayC34zLKBfaqFDIuRDVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980974;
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
	bh=O6/JbSE67kFpFn0wZKXHrN9W8KF9L88WdlZF5v2X9Q0=;
	b=x/XMLJ7ZNehwsKvnd8ddhjIp16LmwejXEnV811ztBFqsr9rnHF9ODbTBIWaB0Aku6NJt
	 y3NCk6NcLP82UwjCWfRBTbiYjdSng2IAcYSPliNT15kUmh6YE7oYqI7K2h9DeyQxLDtPn
	 1+gn02vPwvMCY2eyWJpG4vbCBZQalG86FAPhaWNkMQ3ejTTYMqyPME1XgE2QBXD9LuF4Y
	 H9iMlVOWRiqbUa/McHzf33DsPHI65YMKL8HhGv/WUHjuvHlieh/WtWz0uLIOofbC9791I
	 S5xIleU5fEbEDfSsavtYo/v959vUCzF4EY/ar1AbksWpPKqtrHfomdkpesPUrOA/1AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VAHcYIq5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.8
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010008.outbound.protection.outlook.com [52.101.85.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DCB606A31D;
	Fri, 11 Dec 2026 09:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VAHcYIq5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rwz0D3TXerVq8gxYO4KPhAyiEfXQD9SAazK3CcrLN2iT98dYKOcx5YfkwCWTN/mtzIEId8TTOFPQS7z7tO2qCk8TVSIonw5XAv8XlMUuwDy4TRiRF1jWkvy/RUyB0TRN7PnyjGmwU3cJVaKW3ErEpi32d9MSPGnvRw+noYsV1kcnyiO4hsh3Lznve/RiCL/ixj+sLFx1TWLHKhwuF4IbEVkhxqcK8UdOsnOLNsNQdRtw8tGzpgj8FwrazH6BUPnjk45BvBLiHjsnHpcHCD9/uu1BFysOL5MM9tRGe/hYpxMJFj9bsRf7IosD44QOO0YjSBxoHcrsCThUpGv+xfnbnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O6/JbSE67kFpFn0wZKXHrN9W8KF9L88WdlZF5v2X9Q0=;
 b=EN4J0G5+S8EkcEQMKAJbOY5KAPFoTKLUhvbqqWhFCYiJ01BOdhcEVv7jQsKmEmQkAYBmI7ysBpvGvHzwXcba5BeM5CoYbZF3EOJab2bfr6UwdgwGpGiXwi1DgIKxCd6yrmLaUbJwREJu6aond8x7PGTR1SDORHeeWSZWTk1uYuFXz0Hvy5w0dhzbZfVPRKqfLh1Ro3BDDHXRvOv2SLQ0bIfrdaybJlNh+5+6ehCGknlOjUH4GcTQjC5mvqh1uVKywZc88ZxwMeHfp7nalm71EdGPHo7h38Djh+I1Kst75Fuev8gdQVwBcoajCGcSeZfe2HgNJ8PgJzrV+n0OSQXfZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O6/JbSE67kFpFn0wZKXHrN9W8KF9L88WdlZF5v2X9Q0=;
 b=VAHcYIq57XmjuVuJKDJA3PZzJ1n5WLSV5kil+fa8qvUz45nQn7J7m1NlJl7QV9CpeLW/MbDjrK/PvdPTcutUtDTsk1TjhJ+Tgim9sz5irmuPrMwiQiaZTVLl0xtbM0k+W9yGXUxRYINKDbcUXH+5xkgl7PhKp43xTCPAMqYU7KI=
Received: from BN8PR04CA0040.namprd04.prod.outlook.com (2603:10b6:408:d4::14)
 by LV2PR12MB5896.namprd12.prod.outlook.com (2603:10b6:408:172::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 09:22:49 +0000
Received: from BN3PEPF00022BBB.namprd04.prod.outlook.com
 (2603:10b6:408:d4:cafe::a) by BN8PR04CA0040.outlook.office365.com
 (2603:10b6:408:d4::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 09:22:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BBB.mail.protection.outlook.com (10.167.248.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:22:49 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:48 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 03:22:46 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>, Jiri Pirko <jiri@nvidia.com>
Subject: [for-next v6 1/5] RDMA/ionic: Bound user queue depth and stride before shifting
Date: Fri, 11 Dec 2026 14:52:30 +0530
Message-ID: <20261211092234.1169845-2-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBB:EE_|LV2PR12MB5896:EE_
X-MS-Office365-Filtering-Correlation-Id: 71da7452-2ed3-4e4f-5897-08df57685372
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|82310400026|376014|36860700016|18002099003|22082099003|56012099006|261021135927099003|261102123227099003|261021121427099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	D3IdjDcvo8DEYtEa2BVF+KSlTee4/Im2SA04SDR7p2vbxnG1NOsnKiBgRjk+kjdywtf3bcy3POi8jPDQqk60ymGOuFT062sBuDonZepid/TQ7ipMFR+euQR2pNrvOETFR0KCPyJOt5KalfBPAWspHx56iYZImTUIiA0peQcMAPiDQ+vcWRPvrJ24LQFCO/GDlKw2tgq8pWpa5F4rPahJVMy9k8qIZUGq0tFL3kdtqiUcRaVrPSDd7D8wjIwyW08f8SyZY1R4dAQd65rpyZdxuT2E89ollOLte6MjJkrTpQIuSxKoVBe/FfZRrFjRUQ9FG0pie9yXmJsaFqcQQxzR2rhNB2fCpbFyU63buUbiwBWVPzPQiA6bqHK4cfcqS4AWUMuKTExrLgiEP/gZQxOJWiZIhKXe/7EMTgGWlc9/pr7QV4bGbU2AmbGo387I1mucWvTJPNbQtNLdZGFsh17sljvr1JDJlMUN1aDyW/Ma7nyZfmM8FwSx2d7t6ZWBMBhRRllbqbEgTutO0Ko07btTV+xSU8qwGZaVSIUKeyy5G8Kmgn4DSHQe9HBtsHrgbQXNBme7o4WJxNurRPHEz/9dDbSzpDXz3gm9BmUC2Q5NeEV7kPjIQMMmEunFHYBaiblFy194qxniHbFG34StHtLwS56k2InXu9eLdrYnmdTGgO9BhjtJRk76/UQNTqEChtGqb7/4mg6b70GVR+F8qfubRA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(82310400026)(376014)(36860700016)(18002099003)(22082099003)(56012099006)(261021135927099003)(261102123227099003)(261021121427099003)(10067099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Q1oy0OAcJPMuvl6YEWaEf3tWLib1JrdjJyJnvtKFMkb/JgETWoP/j0aDeU6dB1G0w6zdHRkWFQM1GC5jvXFKJDt19Qo5WQgIidcxjLSA7IK/sY4T/iigGDME2FT1PXtBFZHKDpvM9K3Uu54WuJfHLDbq4/XMA+ai5TqWiZCTzfi68YfWo0XxtU7+5Atnlh/kEd+bZeC689M+Gll+xfyTq14cLDM9FXd3sQcsZchP2gkiYjEKEhs2nwGwzQ4Z9F4smPVvY7cOCiVkEUlSbji2KEaxdfxg/G+ywzNJ80Y4ntkRUPMSX5h2uDcZ0bBH/02FT1kFbIsQzrmEZkYxJE3g8IwKtUFHE5RdryTE6koeyYqIvrM5CIN9Eq9hIEfbTaofIauFa4vG7PmO2TRrx+LXzZjls2WxeYbHlLxlzB8M6mGZHgdLFpM/7FH+xQ7Ebyl/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:22:49.7681
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71da7452-2ed3-4e4f-5897-08df57685372
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5896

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
index 2a9a9995e7b5..f1d88f52c6d5 100644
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

