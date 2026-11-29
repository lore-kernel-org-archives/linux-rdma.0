Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974257;
	b=XkWF5/j1Hb/l2vwiattLsKfAGK91eG9JoykzXXS9T0/S+C/griZT73/M86m2RCpL0b52
	 bUCqMNGvys1wUG5QgzD5tWs1ck3x5bhG/35N5XVHguvpSQ7aplOlhysmaO4uUjc06S68U
	 owUIgWNRQWVfseBmNU7lKHLjEdM4Ukwd/lkLyVXDTHB6PdfgZ0rvHK5M0BWGUqwD4sT5W
	 iKo+raq3f194uUa//C3xDFmPErIP5hSmLTscTfLyaoMEv4ypm/RsiLM8/YFWDU57XWgvE
	 VPLny5ziy/COU1GGBlxYn3+KyXJu9eBx+G1dyg1uAzP82v6Z9iq22h+PrjlQaG0IJwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974257;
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
	bh=gkdO0Oa/VFfCnD02EAo3QJAsbTZcvjwtiCFJYM1EZwo=;
	b=i32mz8ZRO97N1gXOfY/sARJ3ad3/hnrCflypdUkXxc/ME2v/fdiydudke3ZhUgv1mjVC
	 MxbHhVpgAOn55OIDiysNLVSmwpQgFm3UJSAQUyZ0JyIza0wEf++nUBFdj3NixCI+ccRsT
	 HVRNd7sdRM3VoAcRdWjR9f/90fQvNpQGMWwHR3S1OX2ADnik4D8C9mTcHszkKu5f2qy6K
	 2WILTUxhxkhzH0G66mzLbDZK2pACKtkWm+FPma0Vn7F/dBo0rd72+lPj/kPwl4Fmxv7Xy
	 IOj8Ad4ZUcB4DP3GD/2ICN9VmxTTEVmSnQW5fS3k4FDj6rASMf6r5Eu/wO/tru3QmWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ls53PzUt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.64
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011064.outbound.protection.outlook.com [52.101.62.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF8F606A32E;
	Sun, 29 Nov 2026 17:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF8F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ls53PzUt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HKlqS99n+bPjvRhH5g6HzGO4SEu8heU4DfOEaj0Pld+2prNx0tHk7t4Hc0RLwXEK0rSMWDyO3koIt7+lTXe/x7yNOwl99zVuu++nWFvk7ixIxtHz8RUXUVZQWJCgZOveA3z9lIHb9k7jTzK3PZzppD+Mnf7doRX/6npEtnZu9/yKku1Q9zo5oJ9eEh/0QtwXLPv4VjcueC9NgYiOxX3aIa/snfgXaD4MEyxD7L8/7g3lfpgPhwFl8X/HhX6nQgC/cMw9UZTEoUlsZ5kWdBzvBZAswp9crFMjjCPsd4EvvKvwTg1lD4osoiSvHFbuxu4xQeHlvWAw6oWLGDijzMzD/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gkdO0Oa/VFfCnD02EAo3QJAsbTZcvjwtiCFJYM1EZwo=;
 b=DnG2w/kmcwImTbHqoybR8UfFDCby8TnpyNnXxpIFmfh1Lprj9ThW9Vxt0c/ybgAPZ+1DIvtHM5LaZ8JzTT6kdCOT7Yvt3o1HlY8qqi+UcK7XTnNHE9zZ+hrZeDrMal8MRgYbx8htxUTeYeVDdphEVZiGuZC5RUYtht3FwUiG27GaC79ZQNVT3lbyrJMfX146qb78ratAion09cQ59T1g/3oGyKBdrAXfq56huNgsAIPmUpu2WCPanenaU86ePeKQyFb5n36D11HyrkLUgRGEruGQhO2KCyWb82ZugijzbiV/m41TneJTswSC0d+fgFyqylKWl8MAu8VTVSLfx9iYaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gkdO0Oa/VFfCnD02EAo3QJAsbTZcvjwtiCFJYM1EZwo=;
 b=Ls53PzUtRnHrk1oIPJbZozRpS/DH0jgV/bd0VXeDp7r+hZnuxBMAZ+wehiEgZy8c4zi6kwgWG/LOJqhguLqPepZ4ynZqur4olTTWuVK9VVC7CGGhBmNUL+iDKXxkYmnveDvnq3xPYajk2IIFbhdLfYCX6a4HqqKE4+Gj7hghPiIkRH/GIelg2OEIcQ1Wgs0hLbu4WMrqXaLUzz0IWve2Jl1yE/2f1jZN75HdS3OGRMQLFjdEUbuBuDmqin6pM24cGQ+jWIwlM+Nx+a34eAuMN6T+C1pNO525yCT+WLJ8ycsnFOiarkx0redmA8/YOnlql0w25AeOsyGlsLiCu9V/XQ==
Received: from BN1PR13CA0009.namprd13.prod.outlook.com (2603:10b6:408:e2::14)
 by DM4PR12MB7624.namprd12.prod.outlook.com (2603:10b6:8:107::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:43:59 +0000
Received: from LV8PEPF00000065.namprd03.prod.outlook.com
 (2603:10b6:408:e2:cafe::4d) by BN1PR13CA0009.outlook.office365.com
 (2603:10b6:408:e2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Sun, 29
 Nov 2026 17:43:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000065.mail.protection.outlook.com (10.167.248.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:58 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:48 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:47 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:43:43 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 19/21] RDMA/mlx5: Clamp log_max_* shifts in QP and WQ limit checks
Date: Sun, 29 Nov 2026 19:41:44 +0200
Message-ID: <20261129174146.34295-20-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000065:EE_|DM4PR12MB7624:EE_
X-MS-Office365-Filtering-Correlation-Id: f5054860-2b9e-4dfb-370d-08df4e405927
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261021135927099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	dwndP7vhKa9r9NNugGiDT+c5Nzld9slE7yLL6IwT8R2hvxAl/Qt0f8RX2yNI8u8JSQgFnKMyRER/0n+gDxWQIb2AsCaEkTE4ExKlAcq0sbRb0EXd+IeM/uxcP4arMus7Mg4cogRf2wZwdQYN8XWBzF0aJfUKELBmI3lUw0lVQvkv2gvJcMkhhZZx+ejfFv9hi+98n8SAp8otg66/tPHemDreSm+SqXZsky+cd4dZaqtHDpYfLT9U2SgqNwhm+JOxrDteUJ3eDYNM+FnAbml21NjoEgF5wvsDw4CAi1f7LzsHkO1+akiek81It8o5BMiwtPyF3CNSamZQT+S7Zdqc/QOuh47zdKbxnrxl2QHxg4iXpziHgrm0L4GZYN7WW+qvzhrN7SrolUOy8nc+6LtMgLww54kL7JfXjzZCGkTpXWVhUHODfiIB6bMvTEYPJ2Lw33l2q6R+qmKl2d8ojrUcoWDUYrbmN0Kqf3aS0aVbXC0keJWguv4b7tsW8znPl5ST2ZSywkE85ukKaJNN929LTvcOGb6viFUZScKLawrfA9wuxWE+wgR17AwVNbhrU6hi1b8pC9UQRrxbw+y7Sq9C/QaYLOA57aPcUVFAwQqG/dc2Em1tvVINuVo32TVdbptrbrTQDjiEe0xzOp+otme7MJ8AjnXmkIC/ZSkvjw9abOczQqXkbQp32IQsaAiFYzn3zwEY2Jkwe9lfKV1223ZI3w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b6PfahzBBo/IIPZN9CIxMHExGCk2IBB7H38WzMIiBkzkCJhrMeS6xgp0PBKQEfmlFwDyfqOLYs1kgEmS8t7QEDAHBu28bmHqH4x5tH5OZ8jdCMciJDef/FYAEdzP45epQWZifnwG4EOTcnOyJtbq35Ul3i5FZipgQ4o5ZN9y6TPwjEJND8Do9UQo5i8JoomLR1L0H153EKC9Xanh/MwcVLTSSGMZVCkLp26uJGDXWKDH0FLH1h8AlKyEqiAEZGXUHKehqmHoSVM/FxCDAHClKfXRHn4cOYaynw9ampP8rD8Wc8sg9N3L2YlIbORkI2uW4hxMBXcgO7i3507bkfz6+Z101qe8HzgyZ87JUdnfijhAr987AlLIX7Vd6NdZkCBaJunSnSt1LtBAwUbD+6h5miqqb0rOhPt9S/HKAh0CGqMTezVQrlP/dgU2POswu4w+
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:58.8733
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f5054860-2b9e-4dfb-370d-08df4e405927
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000065.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7624

Several QP and WQ size checks in qp.c compute their limit as
1 << cap, where cap is a log_max_* FW capability. An untrusted NIC can
report 31 or more, which makes the shift undefined.

Use MLX5_CAP_GEN_LOGSZ_U32() for these limits, as done for
log_max_cq_sz.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/qp.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/qp.c b/drivers/infiniband/hw/mlx5/qp.c
index 233791696c03..12c4709ecb9b 100644
--- a/drivers/infiniband/hw/mlx5/qp.c
+++ b/drivers/infiniband/hw/mlx5/qp.c
@@ -448,7 +448,7 @@ static int set_rq_size(struct mlx5_ib_dev *dev, struct ib_qp_cap *cap,
 	int wq_size;
 
 	/* Sanity check RQ size before proceeding */
-	if (cap->max_recv_wr > (1 << MLX5_CAP_GEN(mdev, log_max_qp_sz)))
+	if (cap->max_recv_wr > MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_qp_sz))
 		return -EINVAL;
 
 	if (!has_rq) {
@@ -623,11 +623,11 @@ static int calc_sq_size(struct mlx5_ib_dev *dev, struct ib_qp_init_attr *attr,
 
 	wq_size = roundup_pow_of_two(attr->cap.max_send_wr * wqe_size);
 	qp->sq.wqe_cnt = wq_size / MLX5_SEND_WQE_BB;
-	if (qp->sq.wqe_cnt > (1 << MLX5_CAP_GEN(mdev, log_max_qp_sz))) {
-		mlx5_ib_dbg(dev, "send queue size (%d * %d / %d -> %d) exceeds limits(%d)\n",
+	if (qp->sq.wqe_cnt > MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_qp_sz)) {
+		mlx5_ib_dbg(dev, "send queue size (%d * %d / %d -> %d) exceeds limits(%u)\n",
 			    attr->cap.max_send_wr, wqe_size, MLX5_SEND_WQE_BB,
 			    qp->sq.wqe_cnt,
-			    1 << MLX5_CAP_GEN(mdev, log_max_qp_sz));
+			    MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_qp_sz));
 		return -ENOMEM;
 	}
 	qp->sq.wqe_shift = ilog2(MLX5_SEND_WQE_BB);
@@ -666,10 +666,10 @@ static int set_user_buf_size(struct mlx5_ib_dev *dev,
 
 	qp->sq.wqe_cnt = ucmd->sq_wqe_count;
 
-	if (qp->sq.wqe_cnt > (1 << MLX5_CAP_GEN(mdev, log_max_qp_sz))) {
-		mlx5_ib_warn(dev, "wqe_cnt %d, max_wqes %d\n",
+	if (qp->sq.wqe_cnt > MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_qp_sz)) {
+		mlx5_ib_warn(dev, "wqe_cnt %d, max_wqes %u\n",
 			     qp->sq.wqe_cnt,
-			     1 << MLX5_CAP_GEN(mdev, log_max_qp_sz));
+			     MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_qp_sz));
 		return -EINVAL;
 	}
 
@@ -2167,7 +2167,7 @@ static int create_dci(struct mlx5_ib_dev *dev, struct ib_pd *pd,
 	    ucmd->rq_wqe_count != qp->rq.wqe_cnt)
 		return -EINVAL;
 
-	if (ucmd->sq_wqe_count > (1 << MLX5_CAP_GEN(mdev, log_max_qp_sz)))
+	if (ucmd->sq_wqe_count > MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_qp_sz))
 		return -EINVAL;
 
 	ts_format = get_qp_ts_format(qp, to_mcq(init_attr->send_cq),
@@ -2334,7 +2334,7 @@ static int create_user_qp(struct mlx5_ib_dev *dev, struct ib_pd *pd,
 	    ucmd->rq_wqe_count != qp->rq.wqe_cnt)
 		return -EINVAL;
 
-	if (ucmd->sq_wqe_count > (1 << MLX5_CAP_GEN(mdev, log_max_qp_sz)))
+	if (ucmd->sq_wqe_count > MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_qp_sz))
 		return -EINVAL;
 
 	if (init_attr->qp_type != IB_QPT_RAW_PACKET) {
@@ -4837,15 +4837,15 @@ static int validate_rd_atomic(struct ib_qp *ibqp, struct ib_qp_attr *attr,
 {
 	struct mlx5_ib_dev *dev = to_dev(ibqp->device);
 	struct mlx5_core_dev *mdev = qp_to_mdev(ibqp);
-	int log_max_ra_res;
-	int log_max_ra_req;
+	u32 log_max_ra_res;
+	u32 log_max_ra_req;
 
 	if (qp_type == MLX5_IB_QPT_DCI) {
-		log_max_ra_res = 1 << MLX5_CAP_GEN(mdev, log_max_ra_res_dc);
-		log_max_ra_req = 1 << MLX5_CAP_GEN(mdev, log_max_ra_req_dc);
+		log_max_ra_res = MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_ra_res_dc);
+		log_max_ra_req = MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_ra_req_dc);
 	} else {
-		log_max_ra_res = 1 << MLX5_CAP_GEN(mdev, log_max_ra_res_qp);
-		log_max_ra_req = 1 << MLX5_CAP_GEN(mdev, log_max_ra_req_qp);
+		log_max_ra_res = MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_ra_res_qp);
+		log_max_ra_req = MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_ra_req_qp);
 	}
 
 	if (attr_mask & IB_QP_MAX_QP_RD_ATOMIC &&
@@ -5537,7 +5537,7 @@ static int set_user_rq_size(struct mlx5_core_dev *mdev,
 			    struct mlx5_ib_rwq *rwq)
 {
 	/* Sanity check RQ size before proceeding */
-	if (wq_init_attr->max_wr > (1 << MLX5_CAP_GEN(mdev, log_max_wq_sz)))
+	if (wq_init_attr->max_wr > MLX5_CAP_GEN_LOGSZ_U32(mdev, log_max_wq_sz))
 		return -EINVAL;
 
 	if (!ucmd->rq_wqe_count)
-- 
2.18.1

