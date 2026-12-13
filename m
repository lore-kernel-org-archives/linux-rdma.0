Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175388;
	b=LFHP7fB0+84lyPZoH7ioHATWTiUywgcUPIJ+SAQ+iE9TIXCisECL6AboQV65QRtOhxrC
	 6oSf/coYHgoJ/fJVYfilkEziPygyfbOkWvwWQPIWfrnlzev5bTAvXDfnOyEd17oheeRVI
	 RZIBNeDHbYIbSPhqZjCvi+bNTmwedBhEOV6NZ8WES0CBS+RhRWwMVC1prazqS3ZKV4YFV
	 o0jeP30AXxEF7aSqxD+7orXihK1iQaCpdWdO8e6Jy7324hXeCEw9yRSx7YnWv3UhRojqP
	 swPrCsEdAJmLBlKgiHiXwaSOocFDGpGY4whckP5M6K6iyuAF8MD9uoRWXrO3fZI8CqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175388;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=PCBV0MnRit+Y2FeCFhGE5Wd2F1pKonvy5JcLW4FehTE=;
	b=3jfJW6oW2tDUSpGmwQJvtfKGLsI1fDwdePqYZ+9bHscgeNLA8+I23EJSO3fyAQuav7O0
	 ZC9mLb9qsI6fXNsPS8x/bERcZFgan2MmiJPE2PFWeZjj1Ov80hhrqYCypRFmFJFdz9RTQ
	 3QP49lCG0wb23GazKQkPc2ImPLCKMT78oZQSaPa+D3p7aMwiPV31kt+xnSnBRdC6Yy6uj
	 XhBQVeEF8XR3Bx81jqt0qYVcucRdMi9yCJbkixAvFwxCvEAdjk0izU+WZeslO0iglGuCk
	 v348t5prNRxCCDBwjj97VEv7BNUza2kPOr89TTdjnCWrz/09HyHGq/x7sji9mYXsmrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I3gWsLsZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.59
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010059.outbound.protection.outlook.com [52.101.201.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7619E606A31D;
	Sun, 13 Dec 2026 15:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7619E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=I3gWsLsZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ePtw+Jb1WYxcDzUUuhpQRB/t21Zejtw5aT09ofp11MkV46DH0ducsEFpbLu2UqY+L6fbSlgJKW4E9OODOCWT7LsY3o4UmYNqkxMdLzFk3qzpQoGZ0/MRqMhw2LJjIUg9865FlqeRpoho8hZ6Yl9Ds9UuGQUv2vMQMzOQyBFvNDo0a1WCraM3qhtqjudE/4oJLl88lGEmSDb59EWFwYv94m9P6u8sKBqnZkAahQxJrEnyLofrr1YCn2lFK57NrKLxVTZJVJZt8+R4kvd7FW8K1z4h85iEN3IZ7KJqwUX9kzE6Aw3xhHXpvx6yYf4kv4pH2eWTFWW7Zwyu5cn/jlvjTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PCBV0MnRit+Y2FeCFhGE5Wd2F1pKonvy5JcLW4FehTE=;
 b=AOw/Zb/hVY58sXkrUY/nUh+3zbGuXZDATlJTRIwvT2r00iim2zTIS6CQdnnBaXgMxuLpWh1Pt5+F1osJSGe0n8w4XFjq3jFG3TeTqWVWVvwm9TTXZ5NZTn28mhF7Jj3QuBAu7KhE2HvptTfxH3Nu7y0W4bWq4geJBF4EH0sEPjgJKbTD5NJsoDWAHc6U/+9mKqDgzyG2QAY59rSH86qNFu1x1kZ1XE7+fe8PEGNHJimfRv1r7veB4WSZcahfJDpsDj9iiYS2PPLMd5QetHAEo/LKRd8lxM+12nO1h1RRf2+FEUXBZPYB7IvDV8rVe1/iDcj3bmVQsV9+pXP+/QMW+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PCBV0MnRit+Y2FeCFhGE5Wd2F1pKonvy5JcLW4FehTE=;
 b=I3gWsLsZUfGYSgUnZhUt2BqyR1PGq01monwdLdFLgNrOhRcjkt2JfTKTTL1fNi9YFpZN4EcNLBtr1wuxd+YYqhmZLjeDijnN3PuTpfZ9AuztE625ijBX0niLXOQ+/nPJHKZ3J5Mu0SZm3WaVVRe42Bmcu0lL++8hfdI4zUY1eZq96xOszc2+5PActqzVUrrHS+vJeJn5UB52bRbV0sHidFTjAlmnRAnaZHUSJvBN2UXwm6Dee6YFsELOg7tyGzd7lGgybPvmzYBizc5OCk5EUlr5aawNh9oj4kxFBQP8IEZ0lvTJzYBQFlCcwPBk9laKBQFRMAzkuNYgitbgUOnTtQ==
Received: from CH5PR02CA0023.namprd02.prod.outlook.com (2603:10b6:610:1ed::24)
 by MN2PR12MB4205.namprd12.prod.outlook.com (2603:10b6:208:198::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 15:23:02 +0000
Received: from DS2PEPF0000710B.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::13) by CH5PR02CA0023.outlook.office365.com
 (2603:10b6:610:1ed::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 15:23:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF0000710B.mail.protection.outlook.com (10.167.23.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 15:23:01 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 07:22:53 -0800
Received: from yoav-mlt.nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 07:22:51 -0800
From: Yoav Cohen <yoav@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>
CC: <jholzman@nvidia.com>, <omril@nvidia.com>, <ofer@nvidia.com>, Yoav Cohen
	<yoav@nvidia.com>, <stable@vger.kernel.org>
Subject: [PATCH 1/1] RDMA/cma: Don't write the CMA header for AF_IB
Date: Sun, 13 Dec 2026 17:22:39 +0200
Message-ID: <20261213152239.13928-2-yoav@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261213152239.13928-1-yoav@nvidia.com>
References: <20261213152239.13928-1-yoav@nvidia.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF0000710B:EE_|MN2PR12MB4205:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c6c3fc5-96fa-4e68-475e-08df592cfa1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261102123227099003|56012099006|261009221227099003|261021121427099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	b1JLN3vuEzdP1ADPJJ/ExGE64gibz16jVJzMgsgFgHNBnU8+iVS3ofnrJ6le8Y3lt7Os82mQFcsGw7IwTetQU2O5LYQdlj0eerxtbxbi8RUq6lAgPmSbySuqNPLNk+RiRwyCAV/3abALMexK4BWJoj8oJnwteMft5DmPVmTvvTeSesHOZz1WtBE66CKYORNtTzFpJzjERJiXNsElqqqKc5F044btBW5vVMatrMBtSzcwF0qRkmRUk7T1DktR57MivGKrtYaiZpeyzTSPr9hNSOXrVRcEOd/i8YpJm56jaK7lAQ+Boh2CpGefhH7f8uW/6N3dzzjMG8FjqVGD1PISvez4+PvV0mPOGolQudp0tQ5SiVn7tD6Cz4UL87+olsdf+rRAXFl5N39H5W/M9C35OHBKnEmy86AL8h3DxitJ7rtvWpEZQdifEkV07uix9YSYr1I2x52B1AB3eIIxeNmRAYYh3iz2sONnO1MuVSo3qvMxLwYIuXDf3hdvjq88geFaK2lQcw+VnAB/pZPJP7TU7HzthJWWvw4QWt64Rx1FPxUvZkk9v2FEY9ChBeUCC+FvXilfOrPG4xDKEbrFosEWBtiAx8osW084OZYR4JAadG06NlHKBG1SXHSLqWVaS6UEKMaKNGXh03PGOT2/Zc0lZYRwRhkHD3Fbrj78TWjM/qBAlHrERPM1Qag/LX8ek5I8MBS+VN0vEGAKYbrNe5u68w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261009221227099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RyNoPNkVpn2oMylD4sYOyjB54Y+bmSeuv/dI17zMSZlc9F6tck9OSOptDMDsWCSlZ3bUPbNYEu4gQY87aYBysjc710s/OzU4rAiDZgPDWDm/WCQHwrDbvskmJFX2A69PifswA8xE87vy5GrhTLVKetVL5SvU9SMQEcsTH2hXNCWVeb/1yysyoEqnAVJBcN1sGU8LOG3sEPnO0IsQRTCtXAoCwoO6OaVkAswUCwRyfDejSNU3gb4PNwucgiPkctQ7u/3qHgL01p+NIuFbtOvDFlStGELo2ZdkuPJssNcblkMaIFdA39ZNtbdsKebSAS1kjR4NM6h9NMG8dpepa1E8iNiEQgrRk4TTgQWW3ZdvFiJtjqiCHOKh/hMf5tsRJXM7hEWY0NsFad6k9Wr7FzKSeAyu3sKqFLkCOXWv26u+IKvM9ZVeB1K2x7qIkh8TNULT
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 15:23:01.8302
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c6c3fc5-96fa-4e68-475e-08df592cfa1e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF0000710B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4205

For AF_IB the private data starts at offset 0 with no CMA header
reserved, but cma_format_hdr() still stores CMA_VERSION in the first
byte before checking the address family. The first byte of the user's
private data is sent as 0.

Skip the header for AF_IB.

Fixes: e8160e159309 ("RDMA/cma: Expose private data when using AF_IB")
Cc: stable@vger.kernel.org
Signed-off-by: Yoav Cohen <yoav@nvidia.com>
---
 drivers/infiniband/core/cma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d1acf7..0da1dbc3a987 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -4223,6 +4223,9 @@ static int cma_format_hdr(void *hdr, struct rdma_id_private *id_priv)
 {
 	struct cma_hdr *cma_hdr;
 
+	if (cma_family(id_priv) == AF_IB)
+		return 0;
+
 	cma_hdr = hdr;
 	cma_hdr->cma_version = CMA_VERSION;
 	if (cma_family(id_priv) == AF_INET) {
-- 
2.43.0

