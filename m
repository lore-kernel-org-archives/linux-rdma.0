Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974228;
	b=dHuMdB3AJa2e8uXHwv2Mgy9nw/LY03/wo2u+y57YUS55rUcP5rB6oqZyAcgNSaqpahCD
	 n5Q7wbNBAHWju97WTbpBYDRxOUkUB0D0Ufl0gttRVqvFj25F9pTK6K9WY+lfXzeGjI6Up
	 sTH3aJ2iDFSxLLIhS0zPQGktp0Jz2oMGl0XRitbUUMFFiLVz0t+C7rawoAwnSnJ9mn1qE
	 kAQq/kYGve/3ccOQIoIXLomjbqorz3ZIN9sd6P/EISf92XEv7KjL00dTLCWG47mxNQAxf
	 aMqMdQAC7eEnseeZ8Ru2olhlByYE8ccweOW1dlGOvNswpErCWlfpHOqaqwId9aTrzeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974228;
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
	bh=YQKSGfMSevKakU/BGtTcOMPqOMLA3HthP0oear69Dyc=;
	b=UE/eCfp4gwdlNNU1Th5CT4N3wAdCLOZqON1OPFEFjWS5KLOGAYFYb62n0Ffm9tKpwvx3
	 QZ75PnII4Rmbb6OyWOMa3zzb59f7i922xiNVmMvRI/RX3/Rt7Lyibi2RqMM2PKUhu0DJZ
	 MtBuwC1z899l2e8rd0bP4dDwvw9jCWJVoPshZF7GYI/Wm14h3Y85t4t1iUU0P0y9XkDjZ
	 Nog2QD4HyoUkSMn7t+JRDNdYZTYZCn+1eVnnK8SZBX4M+gn70WBuGhdmXFr8wqWTnuX5Q
	 rueHat/2m66HIkz60+g1okNHc2rwYz8Rzm+U31IDoZLshy12cdNKj3htm1/wz+byDZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RLidRLhw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.57
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010057.outbound.protection.outlook.com [52.101.56.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3474A606A327;
	Sun, 29 Nov 2026 17:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3474A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RLidRLhw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rw+d9YIUzZL7AEql/vJGqUbNgZtObLbXp+bY538KCsXoZoYcJh35Ark9SiVS7+73M5xuMip/vIcbvTnB/FPm4wsyCtiKmySJBxPQ2/Mp/djTeGYmMmSKRWvKsDuD4EWVg1SsJ91wZnsE4uV5Pfvy132Qrmfb0QAZjcU4GF1ZTaKLNGFyQvGl3l45HnrPM1dPWEBkTUOlt9usN4Ucg5CkeGiyYmi2wvvbq9qwmOBlzQLgAPFEhYJ+CkLxBMCwt+mCwD+mGOMkVv+jwteWpdISO09MS4As6NAgpIJnF5GIX6kSrXjSrpL3rwoxfAUJ0DoCu9IZqiJ2dnaYyjhnktcFsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YQKSGfMSevKakU/BGtTcOMPqOMLA3HthP0oear69Dyc=;
 b=wLJqkdyRoiKiKM4WBRgRNwjBgJcTlITGrLadNR5qMZuf/QrbhA3WpQGAVHA4M9vGVpm81IBBLUM/09iATWxSExScidFdGcSa6f8DjxvJ1INPN5LUC+jceh1XGFYe1Uq5o+s+1PWSYaLUqM+AzCG53//EYDfmbL6jDk3tYiWop3GOvAZ6X8rwzy/e5MviKUaUJa2TaGTMgjl+rfItLCWynFmAE9OF8ESX8+H9ePb+GdLWMTovnPMd0Ry0Jdiip3J+5lmAY504eC4tYb4ym5JBG5bCb4STd+nL4cjkmWz1pKmFfO69yKnk1vUoogMUvWpCRfQar9+fInliT9BcUGLlKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YQKSGfMSevKakU/BGtTcOMPqOMLA3HthP0oear69Dyc=;
 b=RLidRLhwRWtqf7WJRqOWBSePS+8NT3fFEVwS43p4nhCFbQ7rPjRRuxzrakSPutkBKvgTU69iPWIN1eWhGYhs27rQiaYcgJ5O240eBnMo57yHJof/fJeaZDtJaOWXxgf07alfwjN2NGsTFuVvldEjOafGZXNNmJOWHEOB7hgEsOpOH0IjGsDfQGIxMQ87DTSMAotwG2WIxYVcE6/Jl2WGiFd6JmU0gr2jIyzmS7OjRmsuOxJc3q5xMWKnN9wpSSXhXjRV3jg1oZYoFVFtgdwOvf3lZf+W2QPDzeEq4xJIIVBDAmCBSkwF/QMt/WLMeN5V/s9n3KMc4v8iFFEYvvzpug==
Received: from BN9PR03CA0377.namprd03.prod.outlook.com (2603:10b6:408:f7::22)
 by CYYPR12MB8924.namprd12.prod.outlook.com (2603:10b6:930:bd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:43:44 +0000
Received: from LV8PEPF00000068.namprd03.prod.outlook.com
 (2603:10b6:408:f7:cafe::9f) by BN9PR03CA0377.outlook.office365.com
 (2603:10b6:408:f7::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:43:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000068.mail.protection.outlook.com (10.167.248.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:43 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:34 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:33 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:43:29 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 17/21] RDMA/mlx5: Validate firmware RQ/SQ state before sqrq_trans[] lookup
Date: Sun, 29 Nov 2026 19:41:42 +0200
Message-ID: <20261129174146.34295-18-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000068:EE_|CYYPR12MB8924:EE_
X-MS-Office365-Filtering-Correlation-Id: 157dcdda-068e-4fa1-05ad-08df4e404fed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021135927099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	cMZ13zRw6nefJmWyPIdzgcR6+NUmmCC2EV1BUllZJCtsnzkuVqlSXxMJ/aV+fI5tmsB0144Z5kiUjzUhCHIhAEC4GwhjFtaL/69K1AiT/TrmqGTL07lq1b1EI2a7tALc1wn2dM6nx/agaWBv2pxcfXNoRy49sAfQhuofBN51cSnhFQaJKXKAPF05XxHarSsDN243AkFqJxKwoeJCRvF0c99KDWpGjX20FUu3JuZh+YoX1TocdJVe0jfJn71ClZnoEUp5j+2at04xdbIDdsGHQl8TQ33bsRfFD6Rs0JnH7Q1cnax9TNmXq2cDFuEvaTfkXn03mlmHpHCDd+HIjXehSi03a0GFEtZzZuHHIl1LeolsefnJpLA5MpRE4BFQ9JVoIq2GWht8xbmiNUho6Pm5Qe13h5gHnzFOuFHbTGuHdMoHc2KQpE/0g854qtqSz4VEG2Sawk4+/qKq6XSDo2TjRmsP8om1OaUCCe5qLGnLEhAqANqh/PjtMvZfTBme9EAnlasUTAAfuVaKRf8BiOo3zo+YwJQJC2i4e/rHO0avmDeVFlxgmwzRSLYtb8Q9SKy7UsTTd2miZGQHJ2+293XBZ0J5iPJEIFKBGgExPcnn2+ttvt6bZCCrkk/wikTxssbPigt0HfkU+gvYjHz0+oBPdNh/YdmPr8Ofe7Mqp3U7GWlSLYpbUWaIx9hdMZRvwcJ2yUhlPLhcCjoq1zVSzxMW6A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021135927099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wYtlIE17lWdgY60rIiUOyl7qHiq/9LRNz3RQEyTmC2302EwhPoRwmvHf2cAGb3XVpAsuH8MrFGRotivCVLsO0IAEIxYfQdKqrQM8JhaX1Yg1Y3RHdlaOx0wQ7rtktSGt8qP3Q/Dx821HdhOPrEXu36tvGhjRF+YMty1qT6y7+4e5d3IkW8EU7lgnNS+gpdDSz1ss2pciMDbSPSTllyly8wO6BpMQ4jf6s+pfLi0edLIxSfeQ9Y3mbDfSX+E3p6XhaI8NsAznD2c84BtPf2PMz7WGWNM6K5utDdYCTky40EWu3mfsOdY0OdfUSjxHXlEz1HQ4VdZH+TLeK6L01An5IeY6YGbpqjpBqEvEAS7368539eAOvoQduSyR/Jp74ap7dadcZrIj8Qa6gbmVDTtu3GlWn0NL+9kjg2T96/95lihqZTr+QmBUfwTQCUaWYjMg
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:43.3983
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 157dcdda-068e-4fa1-05ad-08df4e404fed
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000068.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8924

sqrq_state_to_qp_state() indexes the 5x5 sqrq_trans[] table with the RQ
and SQ states returned by QUERY_RQ and QUERY_SQ. The state fields are 4
bits wide, so an untrusted NIC can return a state above 4 and the lookup
reads past the table.

Reject out of range states with -EIO before the lookup.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/qp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/mlx5/qp.c b/drivers/infiniband/hw/mlx5/qp.c
index 2f239ef6db82..233791696c03 100644
--- a/drivers/infiniband/hw/mlx5/qp.c
+++ b/drivers/infiniband/hw/mlx5/qp.c
@@ -5107,6 +5107,9 @@ static int sqrq_state_to_qp_state(u8 sq_state, u8 rq_state,
 		},
 	};
 
+	if (sq_state >= MLX5_SQ_NUM_STATE || rq_state >= MLX5_RQ_NUM_STATE)
+		return -EIO;
+
 	*qp_state = sqrq_trans[rq_state][sq_state];
 
 	if (*qp_state == MLX5_QP_STATE_BAD) {
-- 
2.18.1

