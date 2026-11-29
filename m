Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974251;
	b=srHM7ME9CnAOrMleStCk6eFysd1PlDK9Tc5qzdLaLvf8FJ25sTVBXcpZAYBhfn/ZtQDe
	 tIwq05drsxKCRupZT63W1/+t7Ng4Vo6wMvNmBXwoAyW0uxmIC/Jd68l06pg/VJaa610Rf
	 sMMwX26lhM5YN9bpsOjDNenUz66vvVRnhaF1ux4LDGZjW1wTlr72gMEUIBky7cG6Y2gUo
	 5kBj/Ae/QxgdLygkgPPQhgtBgTZugEHqRMJ8dGMHsc+ogmMYzgkXJAZ6onIqJpzRSyihv
	 wT0EAj0IlUBss+9vgAXfSuOBzm8DRrOEZ+/5a16LWFP6IcH3L1f0bwUjvAWisVQrLfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974251;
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
	bh=s6xcoJuHmjqJkrNyHwNJJeqoHv7Zz6eTusLqg4xA/wE=;
	b=VBI67Zl0zR7HqveH+Szdd6FETdP/fOLruuIDIW7e2SDLFXYuT077MuYsl2j0/I7UL0hY
	 YbBB4o7CZiWSWGoXkslfdNMR1Yw5JgCAfUdp5N19A+j2wSGj2+CoIwA+FpqVUaHw+0Akr
	 CDXyaPOM0wipNDxkNbahPPD4FxITJvsj+yop8h53UDq4onZnP7/IIEIOszrtfNoUCPaal
	 OqiZeAmAdntF5Kofg+NALEPDtyjmUUgDIRXVzL68mM+4ywq54cpOECQiTK2AjDXy+lZPH
	 /nSJQh3sFAm4haFEf0+wRSBr1M0a1bJ5VmhI6H5ve1UCQQeDHWFlumbrUCAJJATeylg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pe4LZauW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.13
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010013.outbound.protection.outlook.com [52.101.46.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAAE606A323;
	Sun, 29 Nov 2026 17:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAAE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Pe4LZauW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=li4g6alo8yx62kewYWdl0E7Q1Zpl9oWqOooxJ/k69/6pjwubMm0qsoI5Gg+uManWE+29K0SWNvZnIM3U2r3zmzfQoO1JZuH9B/imp3etQYi4DZytmCQswLkrA5WHxB4jqH+N29sxH2DcMWcKhqr/lpGpgvMkpOTQHaZQaKc+EK9QqR/VRKP7pTOSGAfWsGLQzEQ1s7UcStGeW8DqKb1kEnNZ+YAEtLzceYshN0ZFCo0qTdyV0ZwTnB4L5hAyJHfU01wGj9+4TwH8ZTK4r/UvLPrWrrCkSbeluxwgw4bFd56w7pMY7iF5wjoylu6nZ9qu7NgcYjuUsebh/frix2UCdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s6xcoJuHmjqJkrNyHwNJJeqoHv7Zz6eTusLqg4xA/wE=;
 b=ymd0ONc+nUlCOkgU6EPaTAOybSLcZcJvknctfYEbesnrr1lm3KBPgm2nhB5cP+IrOgNmZjPhWEA9PiX19uu0nuV1tN8rMGoM90RQakN1EnBfclnXUoTfzMiCXReDWYzc941Ty0wN5NjOytJBWu7T3WGDH0SdQxJzjckpkdJhRWQSRyF2Hed0JsAO8v5Fp7Vh3zosL/pVcZqiWbYbH4BZQ4DVkbIV8bSo79QPkPi0HO8xLdF4PnkAhRM/pDQIizeBx+iVAiW3FDuORrLc8jwKsJHgTUQ++QEsf35jwhPwaN/dSJapui+dd3THN3Gmr32XJ21FlPBYI6j3+LewkeHhzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s6xcoJuHmjqJkrNyHwNJJeqoHv7Zz6eTusLqg4xA/wE=;
 b=Pe4LZauWUloIBoqWhu0MmVTIueQ9Wx97+X7jR5789O48NqNduiplehMrcEQ+PgIynbOfg2BMWGEjLqfDJApNv5bd+J6VzpSEEq/6yHXOKIoJ/lnRnBt5OlvuVHK9Z3Cqmt6YXZyY9oRlTZopnt4+7C/NJhthF19OzKTpw/jSV5pACuxxqXNcUNQa638EhZDye5jk7xEfVFnXBsECboeTDR+oYDxIw3GvJmmEvfChQSM1db92t93++tYYHTiINHFuG2+COLJ2FSpLMswZtvbk73kxlfka1tjDfLkpxKMuhqLnQUdWxERYSuug7tmdcmiDe07RpvRTmWg1H/3R8+5+tw==
Received: from BN0PR04CA0015.namprd04.prod.outlook.com (2603:10b6:408:ee::20)
 by SJ0PR12MB6808.namprd12.prod.outlook.com (2603:10b6:a03:47a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:44:05 +0000
Received: from LV8PEPF0000006C.namprd03.prod.outlook.com
 (2603:10b6:408:ee:cafe::18) by BN0PR04CA0015.outlook.office365.com
 (2603:10b6:408:ee::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:44:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000006C.mail.protection.outlook.com (10.167.248.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:44:05 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:58 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:58 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:43:53 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 21/21] RDMA/core: Report and enforce adversarial mode via GET_CONTEXT
Date: Sun, 29 Nov 2026 19:41:46 +0200
Message-ID: <20261129174146.34295-22-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006C:EE_|SJ0PR12MB6808:EE_
X-MS-Office365-Filtering-Correlation-Id: cba392ca-073a-45dd-275c-08df4e405d00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|5023799004|11063799006|261021121427099003|261021135927099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	jeFDVJtzQbTg74IFgAn8cTCjD+VD5z9I/2cxKaJ5k+MW8NxgAT5MTBd/s+AVzsz7WxJCDv9LAUT1pmnrJK6aMOZoBp8W0iH4KFZuIihFDcVivE/Ip4ZuxTkQO6PS7as+LbphFtsYaZwi8oSFcfCmLPUIvyIAnEAXOUZJ9VO+FzA9muLOYl/HcvVJm3e2P+gElGVyRpmwvdiY+5ZP0HBU1NUUSM9jFytk8e1IFJlNFOdxCGlbAPa9QOVRKoZFEetFyaCtgSseUk6XgrbcjZqzkv2jqesn4ApblF3eNsJ4p1sVtD1JvBXG1Tvo3ODWvmW8OL+DONXTIrnuUnoN8zWvPuYVgNIWkAXuOQHaGI7JlgOZkgUeyJcd16bng8CubZkRdqxeCRJRUl8uQBmOra/o2la8n9imN3j4ih60BStFTsmtaiZOQlaC9R9EgHKqcu+PHCDy6HfRPSruEECXR9v0wvjGcN+6emi1ZBPhBONfQ2jaAUsj6zryyfc/gdSIfxdYkH0T00ZdOJ40cNQtKVoJ2U94W9pSIyxxEGa9p9yz+kIA7/CSRxMerrumzZ9v24rL+PcOAOIf5Y+FBTb8iiXo7kNrGs3aX7yzlXNkgrpOtkxCpo2dQIC35nmtmDdSKivdkT6c9WkNKCJVxDRRPgi/lyzffcQlQfpRJcpaOqtmxm0oKlrqXSrThssA7bb/vkArlSJHD+98LvhuSjNXwJdYrg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(5023799004)(11063799006)(261021121427099003)(261021135927099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qjQXo924likZYT6ZXmCnGnYEuyYM6T8jtcs4TjbSjs4drP2oodh2TWIAz0nuLQobzNzfb+HdZu0jk1CqH8ie284Nif8VeI5gK+Q0IbHOs88QgQqrYud6I23eF3wtKlDaWjpwYCUYIBLK3bIAzO3zJJiOTFwnYI8aEwUYZwohq6DBs44Dmgatnwl73qYLHREmRk2JLatx0dJfjsi1lX4FQAfp3f5+bD3An+tpgd3hcw2xr1kVph6LCeXId1VeEU4geSquyogmOMLdbkRxMM4xrx0ex5riDjJwpxCFVNsiENFc55eu5LJjrMfDHmGZW93+2BMQDCbcOp0MLkkAs4PRsSLN9GJOKaeJ7qMKvOloJDCSrRfupaDeadz1jKWTRYWtb3+SVV9AMmJSoh3YnXIqtm2L40uzsxztDOsrBm3ZS0cmC/QczdwItPnWwY5xIZYB
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:44:05.3343
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cba392ca-073a-45dd-275c-08df4e405d00
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006C.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6808

In adversarial mode the NIC is not trusted. The kernel protects itself,
but user space has to protect its own memory as well, since rdma-core
parses HW-written data, such as CQEs, directly. Hardened user space
might use a different data path with extra checks, so it has to know
when a device is in adversarial mode.

rdma-core would like to move away from sysfs files, so the mode is
reported on the ucontext rather than through the trust-level sysfs
file, which has no generic path from an IB device, is unreliable in
RDMA containers and races with device renaming.

An rdma-core without this support uses that data without validating
it, so on a device in adversarial mode the process runs without
protection from the NIC, a silent mismatch. Such versions are already
released and can't detect this, so fail GET_CONTEXT in the kernel to
turn the mismatch into a visible error.

The kernel reports adversarial mode in the GET_CONTEXT core_support,
and user space declares its support with a new optional GET_CONTEXT
flag. In adversarial mode, a GET_CONTEXT without that flag fails. In
generic mode, nothing changes for older user space.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/core/uverbs_cmd.c             |  5 +++++
 .../infiniband/core/uverbs_std_types_device.c    | 16 ++++++++++++++++
 include/uapi/rdma/ib_user_ioctl_cmds.h           |  5 +++++
 include/uapi/rdma/ib_user_ioctl_verbs.h          |  1 +
 4 files changed, 27 insertions(+)

diff --git a/drivers/infiniband/core/uverbs_cmd.c b/drivers/infiniband/core/uverbs_cmd.c
index cb8532225322..3e65dafbc89f 100644
--- a/drivers/infiniband/core/uverbs_cmd.c
+++ b/drivers/infiniband/core/uverbs_cmd.c
@@ -292,6 +292,11 @@ static int ib_uverbs_get_context(struct uverbs_attr_bundle *attrs)
 		goto err_ucontext;
 	}
 
+	if (ib_dev->adversarial_mode) {
+		ret = -EPERM;
+		goto err_uobj;
+	}
+
 	resp = (struct ib_uverbs_get_context_resp){
 		.num_comp_vectors = attrs->ufile->device->num_comp_vectors,
 		.async_fd = uobj->id,
diff --git a/drivers/infiniband/core/uverbs_std_types_device.c b/drivers/infiniband/core/uverbs_std_types_device.c
index db65032e80b4..72c67f09533e 100644
--- a/drivers/infiniband/core/uverbs_std_types_device.c
+++ b/drivers/infiniband/core/uverbs_std_types_device.c
@@ -248,6 +248,7 @@ static int UVERBS_HANDLER(UVERBS_METHOD_GET_CONTEXT)(
 	u32 num_comp = attrs->ufile->device->num_comp_vectors;
 	u64 core_support = IB_UVERBS_CORE_SUPPORT_OPTIONAL_MR_ACCESS;
 	struct ib_device *ib_dev;
+	u32 ctx_flags;
 	int ret;
 
 	ib_dev = srcu_dereference(attrs->ufile->device->ib_dev,
@@ -255,6 +256,15 @@ static int UVERBS_HANDLER(UVERBS_METHOD_GET_CONTEXT)(
 	if (!ib_dev)
 		return -EIO;
 
+	ret = uverbs_get_flags32(&ctx_flags, attrs, UVERBS_ATTR_GET_CONTEXT_FLAGS,
+				 UVERBS_ATTR_GET_CONTEXT_FLAG_ADVERSARIAL_SUPPORTED);
+	if (ret)
+		return ret;
+
+	if (ib_dev->adversarial_mode &&
+	    !(ctx_flags & UVERBS_ATTR_GET_CONTEXT_FLAG_ADVERSARIAL_SUPPORTED))
+		return -EPERM;
+
 	ret = uverbs_copy_to(attrs, UVERBS_ATTR_GET_CONTEXT_NUM_COMP_VECTORS,
 			     &num_comp, sizeof(num_comp));
 	if (IS_UVERBS_COPY_ERR(ret))
@@ -262,6 +272,8 @@ static int UVERBS_HANDLER(UVERBS_METHOD_GET_CONTEXT)(
 
 	if (ib_dev->ops.uverbs_robust_udata)
 		core_support |= IB_UVERBS_CORE_SUPPORT_ROBUST_UDATA;
+	if (ib_dev->adversarial_mode)
+		core_support |= IB_UVERBS_CORE_SUPPORT_ADVERSARIAL;
 	ret = uverbs_copy_to(attrs, UVERBS_ATTR_GET_CONTEXT_CORE_SUPPORT,
 			     &core_support, sizeof(core_support));
 	if (IS_UVERBS_COPY_ERR(ret))
@@ -303,6 +315,8 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_CONTEXT)(
 	if (IS_UVERBS_COPY_ERR(ret))
 		return ret;
 
+	if (ib_dev->adversarial_mode)
+		core_support |= IB_UVERBS_CORE_SUPPORT_ADVERSARIAL;
 	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_CONTEXT_CORE_SUPPORT,
 			     &core_support, sizeof(core_support));
 	if (IS_UVERBS_COPY_ERR(ret))
@@ -519,6 +533,8 @@ DECLARE_UVERBS_NAMED_METHOD(
 			   UVERBS_ATTR_MIN_SIZE(sizeof(int)),
 			   UA_OPTIONAL,
 			   UA_ALLOC_AND_COPY),
+	UVERBS_ATTR_FLAGS_IN(UVERBS_ATTR_GET_CONTEXT_FLAGS, u32,
+			     UA_OPTIONAL),
 	UVERBS_ATTR_UHW());
 
 DECLARE_UVERBS_NAMED_METHOD(
diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
index 816b3107464f..3e482a4338f9 100644
--- a/include/uapi/rdma/ib_user_ioctl_cmds.h
+++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
@@ -101,10 +101,15 @@ enum uverbs_attrs_query_comp_cntr_caps_attr_ids {
 	UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_SUPPORTED_QP_ATTACH_OPS,
 };
 
+enum uverbs_attrs_get_context_flags {
+	UVERBS_ATTR_GET_CONTEXT_FLAG_ADVERSARIAL_SUPPORTED = 1 << 0,
+};
+
 enum uverbs_attrs_get_context_attr_ids {
 	UVERBS_ATTR_GET_CONTEXT_NUM_COMP_VECTORS,
 	UVERBS_ATTR_GET_CONTEXT_CORE_SUPPORT,
 	UVERBS_ATTR_GET_CONTEXT_FD_ARR,
+	UVERBS_ATTR_GET_CONTEXT_FLAGS,
 };
 
 enum uverbs_attrs_query_context_attr_ids {
diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
index ca8b8b8d28f2..0abcbf1c3973 100644
--- a/include/uapi/rdma/ib_user_ioctl_verbs.h
+++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
@@ -47,6 +47,7 @@
 enum ib_uverbs_core_support {
 	IB_UVERBS_CORE_SUPPORT_OPTIONAL_MR_ACCESS = 1 << 0,
 	IB_UVERBS_CORE_SUPPORT_ROBUST_UDATA = 1 << 1,
+	IB_UVERBS_CORE_SUPPORT_ADVERSARIAL = 1 << 2,
 };
 
 enum ib_uverbs_access_flags {
-- 
2.18.1

