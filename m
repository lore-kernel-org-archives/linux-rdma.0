Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974191;
	b=stX8N5axBCOix51SYv2JRI1fMJ0qOiEFMLkHuAtkSqh//YU2z2+E/7U1gWTn6sJMrVdT
	 1V+BnfSZoFr4jyMsx1w4OcGoEOv/zAHlmLEclyQBgqm/qVdArA1PcV/88tRn9MEMfPccd
	 NdZHVnLtf8Rqb+77EXvArAp68JfzlXUX4nw94jfoEzETJyS+ABZEtPloJKuDh8Ti5kfZx
	 eohxXfedsHREPZ9WtMu+jAMnzIfl5+PCJ7MR4k4i0Ju6PRMP/X7eLiuwjlbXd5sz4ZXn/
	 mH7ubOiCCcrG/FISj5FqE+NHMr4FkMRlQriZLSBLOJh48otKCAe2fCGxW9+ULlLfOog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974191;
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
	bh=t7quRo58r5u+MIlcNoy0n0lBNIqR8GhfMrEZZcAmnWQ=;
	b=4mmjiypkBPE3ZNpo1y3rtmK6aSYzh3R+tPfS8sMQtYAjCiwG1cR6UTPylbE8I7tLYL+u
	 LHy1iqg+J4geGgQrXkpFRyLUoo0OjN3l5LiBerUqQ7L19H0u6nqki9Fp8mzTDGZqPmqhX
	 Z1lMROUprTEctOXqPyGTGEBCxj1faSOsAI2bXe8L2sdQLXEpIgMkhXhi3OIeZV4nOEhUI
	 xIFD2rCFTakrGwBsR8gpol/iiOeWOXXG19dgRuJM7v0s+q1BBX//7hnDUNGiMObFoOKx2
	 yD/ZHzFFK03a8RWC2g/T16XILdKvHWh6Yq1t269FFyXih6i2iQxmO6londSxC0Tmh6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OfsJou7T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.17
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010017.outbound.protection.outlook.com [52.101.201.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6086606A32D;
	Sun, 29 Nov 2026 17:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6086606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OfsJou7T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XcsANpMlLq/TP0cwWyRyZxccS3gZpKmgpd1U+6fTi1LH2UZE3nELuTaKlkH2QVCaW6FdK6oYtiiFmu4NDnHk28b+V7DmTFxzzC4Sjc6ImdO/OheuVtwp4k04oCrzN2YzbLMjBJ2q5r+ckxrpeUWPjZ7xior2IF0SPPMaNHx5iBh2eB1C0RXRgOoyx+H4BKDybl56emyxRQjFs4hZZ6OU/D3ChQtVd9c2FUf76Fml7vKp7v8IpmYzYEXOHWbecSbErOFhM3o8hj/kdOCSJb/Edv0ZnjTfZXimf2PDDWpanGxXIufsDGhGWCRvPvBHLv8R5QCeR19svYmX8F0OWs/Cow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t7quRo58r5u+MIlcNoy0n0lBNIqR8GhfMrEZZcAmnWQ=;
 b=PjYBazVzrawb0aICSmfQOObaNQQ/667ZV2fFRqPXhLtwXTusl4r57BKT4hR+MPUJpjJHEoE3ZAVvLhLXZkohrGVmbFq4JKESkfUxfMy36110edQr5Q9rsdFt8PO7UVCDIFY2j7dt9pnW0etgQFIpsylp4W3YZZgbkS5xZtCAm66rdxJZNziwmUOJ2kw7N6PYAxZXdk46sUM+04qlPM4hmzjOWV4RQZCqDfu2cGJKsHzNLCm9EwoZyIq8WxXEamvxrBf7aoGQCKdw0FlTJx95NStE9muLhEwObAo11KOVNT6ptNW4gqDJsKx1bv565M3qzIbNA+sJcY4J4Ni6FySD1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t7quRo58r5u+MIlcNoy0n0lBNIqR8GhfMrEZZcAmnWQ=;
 b=OfsJou7TvitI8mxKFi9ligDibElu9AqfZW8kYLz6RaNTVyAEBnwApNSsMTv45tNYx2t/mKrImh14Rdzvx1/8ZQmhntX/4tvyCoHzNVTVNpsuKU+oXG9cE8K3/e2eaiBYum3i6JtV60PryxITp4kvxvKlHVeKQq2WYCslpIu/7sdOai+DuTU9TqIoWnob3PCMhEw2mPla4MCCrBKQhKN9FAIgyvRnC/J6qoXHGVSCJBkmBsKoyXOin8AiMTEerzL3QYUx5QLRyPW1CseBQpAWT2FgliHCWkvbCwXPEAftVIb83oncINX/FVDity7qdJMcVDW60SOwluWGlvf1CRQyzA==
Received: from BN8PR04CA0056.namprd04.prod.outlook.com (2603:10b6:408:d4::30)
 by DS4PR12MB077728.namprd12.prod.outlook.com (2603:10b6:8:506::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:43:06 +0000
Received: from LV8PEPF0000006A.namprd03.prod.outlook.com
 (2603:10b6:408:d4:cafe::19) by BN8PR04CA0056.outlook.office365.com
 (2603:10b6:408:d4::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:43:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000006A.mail.protection.outlook.com (10.167.248.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:06 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:57 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:56 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:52 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 10/21] RDMA/mlx5: Remove duplicate mlx5_ib_umr_context struct
Date: Sun, 29 Nov 2026 19:41:35 +0200
Message-ID: <20261129174146.34295-11-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006A:EE_|DS4PR12MB077728:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ce3dca4-d74b-45da-c1c3-08df4e4039b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	iV3qv9YG5DJVoOLsNM3EIoIq1xzAmAVB53ElViYFxYWBLApPJnyoxgUAzjF4UsxGB4gTiC8hE0j14B9DETHAJm5UShRBd3pCqN5q7wRuun4m0US+2RDjiIU20t5atEj1ILdxASk953otsM+PiExS/fqCTrKrz74mFFC/ayDfBqHh9A009V0fvl7QulCptNxM28aPvKLgdACcG/2rqkqnF3zkX/OBNi0Lb2hAc3tXifzreubYuJJlzadXW67LSF5l3QlwNDa9rd4xADd6SciOTyeDNme3wPaWYGhz9QVSFu6Ecjx9PaonDkriwUHBS4T6byKGag2CGtdxfPII5XN/ZdNUB0aK2iyzfqG6rgeHr2PsO/2F7UM0kEzxDIogVHe/5s/KKG/FQL44YbDM//DTeoWEZV9X9E1RRKUhd1g3Vi2r2iLu9lWrXC7DxXLpndv/zVVuBPg6w6uj/Ii83suwnpQltvKnNihIaiDI+oIe8a8qtQ1xKF3R2KlPKgGQN6DwhwiJ0aFe/T0SS6gX8dWyDZEm9K/xgE4cGPTRUvUoekJI9zXu/gpxRrTD9+63ZsjBZfyGN7QRAxwEbJOcOHVcsHuCBlDWDkx0X7/LDmUxEMAuW3rCIpSLW3B7VMg9qVCpJbp+1HwxchE4xwE6/Jt5LHc/9cDI1sfYk3NaQUvd3pBs6OvPJcKsnCU1DkcjeU+QXFAZ7ZiXgUWmN4a56GGOtw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	drrvWejaw+3zdRTZY+LcrKHxtgOViUNwcdXCuCKjAKocwTBhZn0j/2nwc4wnLU4dfVpx92lmEdyCoUU0IHpnmy1oCWQnjh3E78Bk1ihzfADfrPrToFR65Mhqh2FLNr7IGYRfDzZRl1/7CfavYk+F6xvXijHuGC/fVDw4GmLS4B3q9H94YYJZmB3HTtJhEJ+7dApvUKr/1s12b5bAeFQ5VvOailIsHpmHQ0YiRsKEaPnMP2Y1sREc+acQU8zIzBg2ygYVORA7o5prN4Am5qu8Oa415hf4YlOjifjeUkw2kKcM8S/9bXLop9boFrXfZb40rnuLl7ICD1JYhkiE/2mL7vqQ4z0IN/gAR+Nuzkq7dawIykFfBk4yxcgmIt740mUWLxCErkh7FO3Aa0zHWXNGxwZI7Gx2+6unkD77qrAQ5cfgYeu2IBwmc35EVo4m3da6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:06.1096
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ce3dca4-d74b-45da-c1c3-08df4e4039b3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006A.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB077728

mlx5_ib_umr_context in mlx5_ib.h and mlx5r_umr_context in umr.h have
identical layouts: an ib_cqe, a status, and a completion.  The done
callback used mlx5_ib_umr_context via container_of, while every other
site in umr.c used mlx5r_umr_context.

Remove the duplicate and use mlx5r_umr_context consistently throughout.
No behaviour change.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/mlx5_ib.h | 6 ------
 drivers/infiniband/hw/mlx5/umr.c     | 4 ++--
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/mlx5_ib.h b/drivers/infiniband/hw/mlx5/mlx5_ib.h
index 462166c34d78..60c454a8c6ac 100644
--- a/drivers/infiniband/hw/mlx5/mlx5_ib.h
+++ b/drivers/infiniband/hw/mlx5/mlx5_ib.h
@@ -752,12 +752,6 @@ struct mlx5_ib_mw {
 	struct mlx5_ib_mkey	mmkey;
 };
 
-struct mlx5_ib_umr_context {
-	struct ib_cqe		cqe;
-	enum ib_wc_status	status;
-	struct completion	done;
-};
-
 enum {
 	MLX5_UMR_STATE_UNINIT,
 	MLX5_UMR_STATE_ACTIVE,
diff --git a/drivers/infiniband/hw/mlx5/umr.c b/drivers/infiniband/hw/mlx5/umr.c
index c85e1e38b226..9688b8094e6a 100644
--- a/drivers/infiniband/hw/mlx5/umr.c
+++ b/drivers/infiniband/hw/mlx5/umr.c
@@ -338,8 +338,8 @@ static int mlx5r_umr_recover(struct mlx5_ib_dev *dev, u32 mkey,
 
 static void mlx5r_umr_done(struct ib_cq *cq, struct ib_wc *wc)
 {
-	struct mlx5_ib_umr_context *context =
-		container_of(wc->wr_cqe, struct mlx5_ib_umr_context, cqe);
+	struct mlx5r_umr_context *context =
+		container_of(wc->wr_cqe, struct mlx5r_umr_context, cqe);
 
 	context->status = wc->status;
 	complete(&context->done);
-- 
2.18.1

