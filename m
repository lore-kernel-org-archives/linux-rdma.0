Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974214;
	b=gxoPi3fzKylzRe1DqAy+yafAFcETknwP596ECf8W+V9N1Pnh7peKS3G0ac7+ERNGZ2Z0
	 JdP+WR73Bc49EQm5EGLfwTRA+VFS3Lj95vKNW8MfTW1qyhoyLde1ap/ixOk1udezkPZjF
	 gRK2Huglxtm4y2D0s8oFgjklrnL3QKNDe+DlyKjBag4HIGGsu7Rta2N1QsyE3J/wC5U/3
	 U5lQ9HT4AFmn+AV81oeVhFTdQCl/xhwPtLOcTz4jJE9tOC185jgkg9DyYZOLqwZaO8enN
	 7ZfzyvEjp0x44jrZnx63faFEMxdTQcBPnhLf4Lrexweh1L9pLzpFQIgSLOxNEh/9q3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974214;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-NV-OnPremToCloud:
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
	bh=xZjMDJyqr+zQ1C3iYq6kKLn6mJ/KqIY761Y74rjsoRI=;
	b=BpR0fRZxa0Lnj27WNhINr38arK/XVnC565gcYBYUPoBoipkxLRtEaOZYXMOpo/Jqi4oK
	 5HNZlLe+BSP/QI6f2WS3AEd4UnqpCUSv7QUzPFxJz5G8dHX8wlsMkCiXA5Pv3gIgpwLKe
	 o68frjik7iRvI5IqIs31B1U1NoOIRl/w7T2JnUeTtqo0wJc99w/rsjJyoENvmrDjxmYPE
	 ws7iX+llke/GJoPFFZO0uDsH4a4OKqWPLMkgkme1qMJyjYvkld0qvhao0RnGHfzHwoFHP
	 qm/Pes/F7NqneOpG4r84hyL0WQaebWngEygrStp4Mvb4LMEO61X54kU7cDrDmAge94w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p+8ppuoi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.58
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013058.outbound.protection.outlook.com [40.93.196.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A47606A325;
	Sun, 29 Nov 2026 17:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A47606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p+8ppuoi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xU+UGGhQqb7Z8X0Tpmvdr7O9B7MmXPQDyjKA2nAmE8PH1Qf/Y9FaKIrMoKDfGRoaA/mRNlUvNsROswUQ23Dfy1l4K8uRG56mzs8G0I39egWrqrx7h1RJ0y+qGn39kuIxCFPHC/9qcoQzWOw4c24k4A2hB2eZp2t5p04vJ/wVOpRhwCpdPLOQo+dmp+Y9hB2HmzqcsJCiTLT2iy2LRngQ4rFOK8To56NfgNqeuBSMfZsqK0DF+DGpbT3Sa/hj6vLz/xJOzN+nKOC5gnQtyaBSk5N7iD3xoG2x+PIv9gHBR+bhcKVGPW2m3fJDwEHIvXDCdRQZi6CLpGisMlpEhroD2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xZjMDJyqr+zQ1C3iYq6kKLn6mJ/KqIY761Y74rjsoRI=;
 b=uaGJMFmGpJJcRWku11+METqV6O9z5ilWgBwTb0/vnRGcMggSpEBLIO6QpzHDA0QkoMWJe7fZtoG/nM9GBbhWzwOUEuIUjDM75oXI1PnsAdh1gHzA4rVmKT0l3NTco3mhPIKJOaqnHjn8Fj2wayJ6VbcmFKr63DVZaV4rSCr7r+YWQA0HPyehA4fMy7HNDVF0caYO0lBb8jNk1ghx7dVIc2w2AY27DKrnLJvFix5AUsM0hGXZU0oOXkLjttuRGxuSCOaTJbXTtISO++Ze8kmhqxP8MnLCPNwkuZ9GJjw1nE+RhKDq3AJF1Rfs+SNFTgcG1eXeL8vufxERuuiBp7Mpmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xZjMDJyqr+zQ1C3iYq6kKLn6mJ/KqIY761Y74rjsoRI=;
 b=p+8ppuoilgofAbrj7nwBmVKj4R2wMJc8Z9HTZZzy9eVuLQvGJSvp05Biwg6Payoc5ST8d5YUxMf4SwUkj0YHxf7OijArd7pbe0Y9WLKl8MpUW6YmHw0KOfgDNG4mJPpbL9Hs+VTl7zUKKYqxis51qRfjYh4FFBHA0h337wLFyyO4Xk5v6fCjxeMN6rYqtnmmJESPxFlptqDZNOer2v843P787ANwmeufvthU9aax7tz0TB4O/X6sesE+DDmQLNWeF6V8SuDTRjz4Oe3O/FBLzJLURCH9odYfV2pUDUR6qI3Pi0dkqfl9rmk+93rdqNGmfjlHnYNdBV2vPXqaAzpHlw==
Received: from CY5PR13CA0021.namprd13.prod.outlook.com (2603:10b6:930::21) by
 BL1PR12MB5731.namprd12.prod.outlook.com (2603:10b6:208:386::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:43:29 +0000
Received: from DS8PEPF000000DE.namprd05.prod.outlook.com
 (2603:10b6:930:0:cafe::a9) by CY5PR13CA0021.outlook.office365.com
 (2603:10b6:930::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Sun, 29
 Nov 2026 17:43:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DE.mail.protection.outlook.com (10.167.23.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:29 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:18 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:17 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:43:13 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 14/21] RDMA/core: Set the CQ comp_handler after its poll context is set up
Date: Sun, 29 Nov 2026 19:41:39 +0200
Message-ID: <20261129174146.34295-15-yishaih@nvidia.com>
X-Mailer: git-send-email 2.18.1
In-Reply-To: <20261129174146.34295-1-yishaih@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DE:EE_|BL1PR12MB5731:EE_
X-MS-Office365-Filtering-Correlation-Id: 59cd4698-16bd-4c7a-2096-08df4e40476d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|22082099003|18002099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	6EIOPNI+6HOaYxkkRU+Bxj7Pe44y3pvNwTzDQUCZIYSBlMiMr3+gTpePjEmzi2inCP8wnwmJkw3A27nJZXaXj8c13Apj5iH1Vi+qKaqH7CPnr4eQHtre5mKAM/EdMpbnAb4Tw/26bXYFKG9m9Q3qIN/oEzDa4MgfQ/hP/u4WLOcQ0sreVWkGn8fDdOXlHqXmvVw7Ra/SNcPqXt+khh+ngfuVH2DNeu49Szfh55bhFx3vWJQ7i7gyiJYTdnEvwZ0mzEK+BxanFQZ63PcHpqxLkQhmBp3tsIxAHBdyr5zKm0oonjiOIyJbwOkJ6F8H+V7dE2Uh1OVd8QeRWOEXsiKQ84MhAmA9DWRGjkYww+br88F0UbztCCncdAAu9+ay70N4qbwbgMuycsPiFeRO/6nRb/ZwMDBlwJxFWIBlFnDTdk4AIR5Wlfkq97Q3ox24NB7ZuOBGprzQHa3t4TB1V+bwETFbBX4WO1jOsnJm5D4zuWvzmxNLBbhVBsYXp/JgRYOz6jHnFIP3bnvmnSZxUaU+QicoEd2IxEC/kzFHCLvoqbueg/yk8quaNMYqXN+Hx7+jplbH2LpuUMnvMGZeFNTlTvpSkHOQcUxxeZv3ngvQXJ4stZ0pLBBVtXVxqrYkVcU4BNOLn7zftoEaSopfbCfjQOcdb8vsbAkIKbNRjHT3napaVpgCxDH6CatL4dzzoU08JhqwtJXkegT6xaBG5tDUow==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UTbV5AElx+3N5Kr6mM5riK+YslxsgWHwYgGwZdiRuq4wqanMM0/xQPnXtUDbevmNikGatvIHSod8IgWZiTrNEv3f9IPtnwjRL6rjh7zjInADPPOPlKrGVUwzAOS/5NZn34g7MhdFs2eeoxvVgTC/6+LIG3POEhOkgNbfS8u5lPl+xmtTd5bFU60YreB7aPRJuXOrLUmeWvsy1PjqESZ8vYdBiUNxVeBfi/kEsXUnIc4BFxf0aNXioLFHkZws+P+GcJ0fV5EuZYr5XKtutESHNwX+jAHZderC9rZRN3kk1ElEuuwE6NmbcGAPgv5dk68jhkQOG9Pu7+dtWDbpX1QjlM1x6XrQNf0+62EEOdeRAcHn5d/DAYOtv5CSvrdWeiiIqvBfCzW2jRQMaBwnbnxxI8vRFGefRiDzkN1DWlOWxhcd1XnGvCq1A0T8MeNkRT5m
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:29.1803
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59cd4698-16bd-4c7a-2096-08df4e40476d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5731

__ib_alloc_cq() sets comp_handler before it initializes the poll context
the handler schedules, and for the workqueue contexts it arms the CQ
before setting comp_wq. The CQ is reachable from the completion
interrupt once ops.create_cq() returns, so a completion event raised in
that window would schedule an uninitialized irq_poll or work, or queue
work on a NULL workqueue. A conforming device raises no event for a new,
empty CQ, but nothing in the core relies on that.

Initialize the poll context first, then set comp_handler, and arm the CQ
only after that.

Fixes: 14d3a3b2498e ("IB: add a proper completion queue abstraction")
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/core/cq.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/core/cq.c b/drivers/infiniband/core/cq.c
index 12304c9a9403..42e4d272f5ad 100644
--- a/drivers/infiniband/core/cq.c
+++ b/drivers/infiniband/core/cq.c
@@ -217,6 +217,7 @@ struct ib_cq *__ib_alloc_cq(struct ib_device *dev, void *private, int nr_cqe,
 		.cqe		= nr_cqe,
 		.comp_vector	= comp_vector,
 	};
+	ib_comp_handler comp_handler;
 	struct ib_cq *cq;
 	int ret = -ENOMEM;
 
@@ -248,19 +249,16 @@ struct ib_cq *__ib_alloc_cq(struct ib_device *dev, void *private, int nr_cqe,
 
 	switch (cq->poll_ctx) {
 	case IB_POLL_DIRECT:
-		cq->comp_handler = ib_cq_completion_direct;
+		comp_handler = ib_cq_completion_direct;
 		break;
 	case IB_POLL_SOFTIRQ:
-		cq->comp_handler = ib_cq_completion_softirq;
-
+		comp_handler = ib_cq_completion_softirq;
 		irq_poll_init(&cq->iop, IB_POLL_BUDGET_IRQ, ib_poll_handler);
-		ib_req_notify_cq(cq, IB_CQ_NEXT_COMP);
 		break;
 	case IB_POLL_WORKQUEUE:
 	case IB_POLL_UNBOUND_WORKQUEUE:
-		cq->comp_handler = ib_cq_completion_workqueue;
+		comp_handler = ib_cq_completion_workqueue;
 		INIT_WORK(&cq->work, ib_cq_poll_work);
-		ib_req_notify_cq(cq, IB_CQ_NEXT_COMP);
 		cq->comp_wq = (cq->poll_ctx == IB_POLL_WORKQUEUE) ?
 				ib_comp_wq : ib_comp_unbound_wq;
 		break;
@@ -269,6 +267,15 @@ struct ib_cq *__ib_alloc_cq(struct ib_device *dev, void *private, int nr_cqe,
 		goto out_destroy_cq;
 	}
 
+	/*
+	 * The CQ is reachable from the completion interrupt once created. Set
+	 * the handler only after the poll context it schedules is set up, and
+	 * arm the CQ only after that.
+	 */
+	cq->comp_handler = comp_handler;
+	if (cq->poll_ctx != IB_POLL_DIRECT)
+		ib_req_notify_cq(cq, IB_CQ_NEXT_COMP);
+
 	rdma_restrack_add(&cq->res);
 	trace_cq_alloc(cq, nr_cqe, comp_vector, poll_ctx);
 	return cq;
-- 
2.18.1

