Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974178;
	b=I1WUU4cmWmfnEw588o6OzxLmpRA4s6CDEFJTolxVrEerX4KyN1EmAH3dg4VQwPD8++12
	 BNm8Wj87OBssyT4zONRIRqKJdFkCjDIL/YFViTwYUiPrv/8JEfy5gZC3cFq9O72n5t4zT
	 TfQtBOlxtkjCK4U5m10msr3DNfNPvRuMuGKtKOSuuE1i7POzFxPWzDgCw/hj25ycIb2++
	 KSFmFVTG2egPPvjZOy96qFSrjuy3QAaqCZ5YgqyRGV8CuAzwvRwxEZjeXrLrE7RiCpCyQ
	 /ei7wSDsDg9Lz34OTYIF9KznU1CH1W2KLCSPy1qZIZu8do419R2bavh396S5GESsTdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974178;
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
	bh=mjJ6OaztNuPjouCdEoIagz0h8VownXFeLn2tFDBb/qQ=;
	b=lnFzY3qCEEiTFpdfQRMMpiteYbvtppPIO/JG8vvC+uxkScWekrul4PtNL2WHHQ5qJXn9
	 3W/C5Yup5kcjIBRTUOFdrJR0O4ijeSkO6PH5HXPbsIYhOjSX6gbAkl9/uKn3BdaCOO8RD
	 ++klGk1Sx0KD5kw4nFrgxs9prRu2X16evnoSAIJ9UlhBO1f4LfJGo9ES9CuDBc8afBtK7
	 +yRwrGFYyJueYi1Wl4mvbeLZMDgZJ+wQTP+MfHtljkCM0/h4dXeL5uJzxaJiP3zVAea99
	 FAo/uBL1zkoxKDGGY1Pmksc5ej7uw8DubOBnNo7DR5tgBxGFTfJQF8np6gtTcBrj8ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NxgD4fUF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.36
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012036.outbound.protection.outlook.com [40.107.209.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE417606A327;
	Sun, 29 Nov 2026 17:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE417606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NxgD4fUF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VEkycM4gdjgGgoFCw0v9S0BBiBEIa07QeDFyTVNN8esNN4Od+++XOeDJ1b66cHjUdSnt1bsKLN82K2pxbtG2TOORQ8ViyK1tobwjhYJCO4iKCazi+HdALyGPYCj/HUAu4fYprRbmvdDOEpc922odyLqlB1OdElOySMadjZBgkBqNr8XKlU7IG79e1ODhfni4Lo1lQk5wpB34343UXmyPb3+irgtp3BQ8CUbC1QAUhntjI6hjpIAyQiOJgPy0hMzjkVnYe/begBrTH44F0dY5ytzjvR7aEQzn9P5GDPHtAWVXobVQIfc6kbFr6ERPGe0WT1zt7om+pF9oeGivox7pYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mjJ6OaztNuPjouCdEoIagz0h8VownXFeLn2tFDBb/qQ=;
 b=ofsgHE9IPEjReoezAgPrX8Rgq9SPk/N+fJxb7RmUWiF+bkfXcczNjEQWsgKManbUncSYV9xOr1AE9qnYWaCVDOrOYzpKBPCNjHqZAjGDOEMjXieNn+9BvTuWkAKSLPDJIWHoYp1YLpn8PDjvRUJ9yfXzxBqHH5JYVFAfkSW2pXtkaCoCF2jJk26kCOllZOIE8xrnskvLOrl7EX/8GrZoUgc6fHE3hx4A0UuXT2ovaYRyGQ1lViU5KJA1cMhBxIv+AoGyx5E1XGQxhR3hnqweBOKW+SktKp3mULLjfXXe0h/afknKGdPlf3TeUAU5i+oux1M5tHaMHS7dSRRJuImwnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mjJ6OaztNuPjouCdEoIagz0h8VownXFeLn2tFDBb/qQ=;
 b=NxgD4fUFuWPUPYny7H88Q18nvHgBlKlg7RClqBl6EBfhQ1SQjAF+mCl6eBuGc4cIASpBY+j5NaVVQkWyd7Buea8IkB/yeG3hzRMkTk9D+SkIXrobcb7uQmeBRTLRkPVjZcSqUgffQ70e4sgJxvuQsFpcVUmXpmGDcMxaoVHnfgJAoUehye1924wT6ehs7ESsdt6QoYcsA4c9ebEhD8BWJKUDXpg+UvCx1DdeHQ2/b+qiLONSnqeD31Ig/chZPTsXZI85nJyouSAcjvupd6/UfdPyHWgSpQCsun9OSuhLwq27UnesEDxW+MVl711lOUFtvJT4inOmPV4Vs52VTWhO6A==
Received: from DS1PR05CA0025.namprd05.prod.outlook.com (2603:10b6:8:23f::15)
 by PH8PR12MB7325.namprd12.prod.outlook.com (2603:10b6:510:217::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:42:52 +0000
Received: from DS8PEPF000000DD.namprd05.prod.outlook.com
 (2603:10b6:8:23f:cafe::22) by DS1PR05CA0025.outlook.office365.com
 (2603:10b6:8:23f::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Sun, 29
 Nov 2026 17:42:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DD.mail.protection.outlook.com (10.167.23.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:51 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:41 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:41 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:36 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 07/21] RDMA/mlx5: Require IB_QPT_DRIVER for the DC vendor QP types
Date: Sun, 29 Nov 2026 19:41:32 +0200
Message-ID: <20261129174146.34295-8-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DD:EE_|PH8PR12MB7325:EE_
X-MS-Office365-Filtering-Correlation-Id: c8ec745f-1b4c-411d-39f4-08df4e40310a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	SEsv+mtgrcAJFazixt9sTNIaGcxVeQ52jlMcYidDQuDVYzTG4t6vQSk4Eb+H6kaJaeabfVvuM2lrsqXLiOgM1XEs3RMV3oEhFinHf41UsOk35YEtFX3E1aEuf9Q/KjcaZ11oemzH5cbXCLqwXxJsTJIy0MxrFE7EIVM63T0No76RgBRJQttaHRAUWh1lprLyERm9/vA7oMUGiI4LSTfmSMsTeYLVdF52yYk3kmjegQgTST169UigJ2ChqTLU0bnjJPW2MThVXwIE9yUqyafAFakbeMbet3zqpHOc3bum0R9t9dl3naJgFBzWg2rJJS+i3OuC9y89aOqZEChjpnunSfK5RQGdFC94ER+5Mu4mIbOoRNHdGoxHyt4pnpnUHwJmw3dVgIaPQ5RHt3Vtpbu36mqKVDZ9Cr+8/XY1uobaeLT3HtkmaEZwJoxg5rMDAOYWAu/bEqEzANhk10l0XoepymwBDlLzQpJ956a9qOcSSXOD1wjb9IFkQVCfFvT4mDeV7kT8tgXggRP5OjIwaXpArIHdVx2eHYQVrvnhZ1RVkGM1CdPg+4gXVnJARJlrOMKgsQ72LxQNjsJtf2YXMs8l+xwo7Nl+IDta3QiimG4WwZIa4OPFzBmUsBssaisqmcoAEOOFRHUdJ7ZaptdUWjQA1e8tClWSviF1M0PIVIDphIVFvWQFP3dp1UndUopQ86PoBvsRAQPzu6UVpxMS7LGkqA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4EckpwwnIZ/L05eJYPI7Nz8+zWtoPcpHJOt9VfFy20ouBehPiNFvlJPYTGfQEihj7LgNFR52oK5SzDOWiVBv7kdnYhx73toZjpmhSrCAcxYs6zmSWu+RnE6Gd9bqtt8imtmv2XFpGin1Yv55AcuxOgHO77l1KaG6MomY02lUb/Nt+eBzBqiMrLTqyWgbcWynV+9Z6QoIknVz7zndKYI4/wf3hXoI6Ip8jEvbXkXG+Smz5Tk67CjhE3Lg6mij8//xItsmG3vrnMj62k12prgDY1zhFUTOBlCYXwj+FZtThuumM0xEYTd6wQPF9+zZmr7P2h1wEzCjGuKNnY65U8JWCicRA5cuuQgE36V7CePk6WINg1k6i2AjDtcK3TdVjVEwzgXDzE4tfIKExLSpWVBklf2BLJs2i5Bt+WHKIhA/fubG6mKA3iSf2aGjAR1J3Uj4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:51.6154
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8ec745f-1b4c-411d-39f4-08df4e40310a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7325

check_qp_type() checks the dct capability only for IB_QPT_DRIVER, but
process_vendor_flags() turns any QP that carries a DC type flag into a
DCI or DCT QP. A QP created as, for example, IB_QPT_RC with a DC flag
thus becomes a DC QP without the capability check.

Accept the DC type flags only on IB_QPT_DRIVER, the type userspace
uses to create DC QPs.

Fixes: 37518fa49f76 ("RDMA/mlx5: Process all vendor flags in one place")
Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/qp.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/qp.c b/drivers/infiniband/hw/mlx5/qp.c
index 49e3e683b68b..2f239ef6db82 100644
--- a/drivers/infiniband/hw/mlx5/qp.c
+++ b/drivers/infiniband/hw/mlx5/qp.c
@@ -2982,18 +2982,22 @@ static int process_vendor_flags(struct mlx5_ib_dev *dev, struct mlx5_ib_qp *qp,
 
 	switch (flags & (MLX5_QP_FLAG_TYPE_DCT | MLX5_QP_FLAG_TYPE_DCI)) {
 	case MLX5_QP_FLAG_TYPE_DCI:
+		if (qp->type != IB_QPT_DRIVER)
+			return -EINVAL;
 		qp->type = MLX5_IB_QPT_DCI;
 		break;
 	case MLX5_QP_FLAG_TYPE_DCT:
+		if (qp->type != IB_QPT_DRIVER)
+			return -EINVAL;
 		qp->type = MLX5_IB_QPT_DCT;
 		break;
+	case 0:
+		/* IB_QPT_DRIVER needs a subtype */
+		if (qp->type == IB_QPT_DRIVER)
+			return -EINVAL;
+		break;
 	default:
-		if (qp->type != IB_QPT_DRIVER)
-			break;
-		/*
-		 * It is IB_QPT_DRIVER and or no subtype or
-		 * wrong subtype were provided.
-		 */
+		/* Both subtypes */
 		return -EINVAL;
 	}
 
-- 
2.18.1

