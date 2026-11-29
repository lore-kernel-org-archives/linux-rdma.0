Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974182;
	b=WBdHaP+juRj8HAqtmlJhbzGHwwNSGR9j/bzlxhTKwkCWEObjQV4aJUpvL+/yfzlIQ8yc
	 2bsfYAA9yOnnEk7u3jZ02tFEaYnkgiHOjjPdhRyRkABCJS0SnPvpdfYfrnuyfXg9Q1MR/
	 onbWBRTWmqSBWQoR+7EwC3Obc9IU+8pNibTZ3YICwQbG1ewUH22DDWLvt29+dXcgYMsKa
	 0oZgczEdz6e9vNRSUzrL5LL+y1Uc0VVMKD1XinkjhPkxepQhAcbRLIfYywsEPzVe3zZKY
	 8lFzOUd63yYJHqXhTcGY0+w2bqgfTrN+GXJ9a7JmUf/ic1WEz4F2tNozCfB2XqNespg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974182;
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
	bh=IOSJwgQQhy/IPwmVzlwJ0T0soTVxzd4W+lLSVTkaUSw=;
	b=34UuWx0fHlqVO4bJ87WzQvxTvTRATWCB1i9bO4d64pk7KOm3zIuIEKguH9AURTTOayuh
	 Kb2gjlQitcl3bp478SWDjNmp6qaNNRyPw976hm5ivp+1XDl8ptFTvPZZPMlgLSKNblkz0
	 98uLd7SJs6EM/gRRtDfxRuKjrtNQk7pZ+XrxzHTyRAhlt46GwwH0UXJ0F45cDmm2AD7L2
	 9uFDCLnF5PWKuZi1V/6wR7z0CJSLHDom/8jjEbH8j28ta5HwkiSju1wlWwmm5MUtt8gJA
	 +iWCP297igiE6o/djk9fdF0A2UXsdg/B0+in1kqjoe9CnebFNS9PATEnlzE2+L4MXBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mfit4DDN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.34
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010034.outbound.protection.outlook.com [52.101.46.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24A0606A323;
	Sun, 29 Nov 2026 17:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24A0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mfit4DDN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mImZPHKrTOqp9cnDOqUb1hoBPM0qqmWVr6SkAG2WLRoGWyYzwklZa+FA0ZHq1QvFJlIW8cqPjRnsqRok0qfZlpb8iod15uC3B1M4Gia1cm5sME6kP/7UgExoG1pS50sBfrvC3HrtOY6MmNKb/8WWh1a0H53Qpu7KyYMCj2h9ApmQXmh77swMJ07qH+URcq7O+Zux0z6xnhrKagHH3l6wyGiU8iW86SY+17IEzxmPal3Z5QGkrOIwuZ6psNWvAbDT1hpXmMWH6JPFQCxDBKpeQFnGlzA0pICgTLlKKPTAnmm11vdf20J8MZkCKvsvpa8top9S75ZydF3Zs7pNBr8yfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IOSJwgQQhy/IPwmVzlwJ0T0soTVxzd4W+lLSVTkaUSw=;
 b=FwB/Wb3ePd03b9UHvakvJXZPehMlVxfatCo8fg5CGhdbEZ1WDAUZtBEqnGx2ELUYXWzey+yRGopR/wpHSavXKQT0ApRetjMzT+RI3/RV7iWGc7qV9vs2M08kPmeBZmshsmyvVphQlZzppyJXudBaLn96TDhq9Q5MJyVvuu+/hcDdDA/MawudzNLKoOFREzqGJREHh8M3ukJKg7zSgf+M88sdAsC2al8SXs/hBLS25IeVij0pd3LNQn9XTSvmDkgJDOnuP61zvRjQu4RZCOEoNmj3m8x17ZYwYP5dtDENSLX8lE4X56iL1ZtRrZuxYjO7zkYQALoZX+LSmbxBpsQOCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IOSJwgQQhy/IPwmVzlwJ0T0soTVxzd4W+lLSVTkaUSw=;
 b=mfit4DDNhWR0vmOWVyQ9bTfIvAvUa3RC72X58qH1nthJACJiNelBnMnSMgmD/FNgnkveKAKP4R7FA0csqqVdn18MaPd8HbIAIpSdG2Dlx8UZ2OOKg+/SXvuukihXQxWRunjfSVpeO3weoF4vZjARc+v8lrfHBzAqwQnbFLLVILDoeVBhp7VPzI141L5tsR5ZOvdlNO3YdHdfijCFbJzhJ9UDMKWHUsmVD0GxMDniR5kwvayToKiZbitlMVd+IbNwevCOQqab4JEHUAwe196NsraUJgKU/XwX5TNCCuQu/uRytVCz3K3VaOcHJPWd4knrDWPeRF07AJfTl9SabglCig==
Received: from BN8PR04CA0044.namprd04.prod.outlook.com (2603:10b6:408:d4::18)
 by SA3PR12MB9178.namprd12.prod.outlook.com (2603:10b6:806:396::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 17:42:58 +0000
Received: from LV8PEPF0000006A.namprd03.prod.outlook.com
 (2603:10b6:408:d4:cafe::12) by BN8PR04CA0044.outlook.office365.com
 (2603:10b6:408:d4::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:42:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000006A.mail.protection.outlook.com (10.167.248.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:58 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:47 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:46 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:42 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 08/21] RDMA/core: Suppress kverbs_provider for adversarial_mode devices
Date: Sun, 29 Nov 2026 19:41:33 +0200
Message-ID: <20261129174146.34295-9-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006A:EE_|SA3PR12MB9178:EE_
X-MS-Office365-Filtering-Correlation-Id: e52f6680-c0eb-420e-f858-08df4e4034de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021135927099003|261026140227099003|261009221227099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	TFt1glPNhig+EsGJK3xNzhu8BUIqQL8NYOTl98D5vFFbLiOGHzetY0TQmb/I3r24PN+qWd+gq8Swf68D3oBPWungKUBrIgucGi16zAxOs8/1O6OFSC8DAGYyE7xX1R5yXyhqcgyUtIOixDkV7qOYUCnRojR9JwyH8rxP7kBRPmi4DtyvqdgHt8gpRk8mb1ME+ih49DirnnAemHwaJYjMn8v3lOUBZP/tuetb21xs77PZR92/9cz52GmCirvGXj8duthgUbqVN7jVb36w7pctxf5LrIri9KHOkTX5ekAwmVtekH6IKtAESRuUwCk1sWkx3Y9azEpwGTws5NzNTWw3IO0NFbRCJSu/2fKo524slmLPcerNRCY2vVhNklm8nO7B1zN8GeS0+NpT8jpPLS1QxvO7LJ3DfVWvn1vJNK2AXk/06I1bIAtiEObjSuii2KHQj9KLHvzMAutgpgiMFsOLJjM5qUBRT2CAH/FvjMZsBn2Q5HjDNAXwzXA7clLOZAbEXxBFo/E/Xv9zZCxsQaFvN4uDHcSl4rvHlbp0ZolhA5gHaa+2akWx8YF/m4SJ/73ia+KnMNQaFiJemQrra/SY14GybLmHU/P91mVzbSmqnhW7+FR8n9W1U2a4L6rttILZdfKKqWCA0fHjjJMHmkmRbuDKAETZ1hgXyOpIQ0xwJBHS+dmxncEteQVTipxmuOz9QJtF6ikM1wuLuizUQjkHPQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021135927099003)(261026140227099003)(261009221227099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Yy88WYpU76JSLBpvQSdBsx5928XNH8lloesGE4oSWzGDoNuYHxnEDnbrNciv4YMzRzNU0eT2ulo6CqhBDFDGBOZgFuL6PqgMEQqswb30C2CCZ6coz1aFCbKbtXFdgO2ysSamiH+EEnCvLlZVByXfLvoXoot64bzjn1ttXtdmLcoGMvmfFcMFQETe4gT/oYPsv21ineroHeO6mNJv8vCR9Hp0PZKp4UClgQ5xvL/JbA47k011ikFBNc//XvQ7Bm2OXr/dSPm67U40kgbIY8XxhGXURioTbEETccXOhJ7DQKq7UTjuxkm0PLVmSY51eMdTMpDqv/CjBtkTwmFcJW0QA9icMncT1ya+m3UWps+dwvpTcVwcA7AUd+eufBTGEYTc2j6sarhnOsz9j2iomQVHD/X1ijLG18bQWBtMBZjMpKDSqW5FjzgeGR3FgRculsBf
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:58.0135
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e52f6680-c0eb-420e-f858-08df4e4034de
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9178

In adversarial mode the NIC is not trusted. Kernel ULPs such as MAD,
IB CM, rdma_cm, IPoIB, SRP, iSER and NVMe-oF trust what the device
reports, its completions and the data it writes, so they must not use
such a device.

Add an adversarial_mode field to struct ib_device and clear
kverbs_provider when it is set. add_client_context() then skips every
client but uverbs, the only one that sets no_kverbs_req, so the kernel
ULPs never bind to the device.

The driver still implements the kverbs ops, as the uverbs path shares
them, so kverbs_provider can't be cleared by the existing check of the
mandatory ops.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/core/device.c | 8 ++++++++
 include/rdma/ib_verbs.h          | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/infiniband/core/device.c b/drivers/infiniband/core/device.c
index 29af9fe860e2..eb6aa567d365 100644
--- a/drivers/infiniband/core/device.c
+++ b/drivers/infiniband/core/device.c
@@ -312,6 +312,14 @@ static void ib_device_check_mandatory(struct ib_device *device)
 			break;
 		}
 	}
+
+	/*
+	 * Kernel ULPs must not bind to an adversarial_mode device. Its kverbs
+	 * ops are still present, as uverbs uses them, so clear kverbs_provider
+	 * explicitly. uverbs sets no_kverbs_req, so it still binds.
+	 */
+	if (device->adversarial_mode)
+		device->kverbs_provider = false;
 }
 
 /*
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index ab6b9af1a6d3..1a27d7e515b1 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -3009,6 +3009,8 @@ struct ib_device {
 	u16                          use_cq_dim:1;
 	/* CoCo guest with DMA bounce buffering required */
 	u16                          cc_dma_bounce:1;
+	/* Untrusted-NIC, adversarial mode is required */
+	u8			     adversarial_mode;
 	u8                           node_type;
 	u32			     phys_port_cnt;
 	struct ib_device_attr        attrs;
-- 
2.18.1

