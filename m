Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974210;
	b=Bz5U/H4WR5FQn3AYOvBN3HLdOaUWFTJzsPtMn0CkiigZ9pQjDz/wiU9H+KkMkaAH8QBE
	 EHVAk+/4yfzMNo9KjFOKmMraejksQGal2KR3/n5tRBoSR2tjNufCRyjFqfgM2h3U48djK
	 XdSqM+yvYDED4Q/e0O9zjySJS5F7CeLd1UiyCa1YAVT68JScagy3wJa7V1gmLSy2rd0wd
	 7Pr5OTTe+osxRC+M2Phh17kv5Naqerm357n+2tdYAjxM9zdXQmdFh7LyPpd34YqmJYigI
	 BEEEuBqYMCHrpTrJaoUAfDHyKcJ4nr3pl4g//AFoJ2hCdsGxXn0dm9R1JKDF0Eqz1hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974210;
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
	bh=l4WGicKIRqIUET+JbazQrYSRbyVbb0EXu01lZde3q34=;
	b=k64Fn81vBJbH9BwZLv/e23bBzDo7RsWUby1y15+YrfLnBqHixH1OWA3w2wKbzTsAx9rS
	 rXTkvOVjUQUSZjxBbt8983Z7oZVMJBOHSuvRVsQU8XsdQcBhoJA1PfOrznWK5TtmLzavw
	 iLoxqB4Wwkx+wJahogYxw3JocDeQII58acOM2lQtXSIYCb1wj6A09eE7UU0unsdvkV4AQ
	 zTG30lPLSTWlOEu2C7gMtkIMFK3ZzcJNUsZcxF06A+lzcSHoGh3DcjJRwXYsmMfa+BkUX
	 LRPi7EMLdoIndSUfI3mMuR0FQZE/RZGqHtPQ+2Th1KneqJ/ULpldxoJ7j9PRmchyknw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pTAZFO7A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.16
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010016.outbound.protection.outlook.com [40.93.198.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3F8606A31C;
	Sun, 29 Nov 2026 17:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3F8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pTAZFO7A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cJ30KRgH1jjS37k4jVkVZhF7yXnGgRu1dd74hIvgVbRL0QckbCAu0/+IUJhCL3qLMCgz9bE0CzHcd0qKtfg8za8R5h7XgPTaff/khqb9MIYQXKN3g6AivX9EzeGUJYbBP7uWWH4MsChPsX0MVG9PYjPHQ4sXzD/OU8s6t9KlASKpD/YeVc4SdGP6NKge3ThZmi2osTFIc4b0/q/ff/t3Qu95UgXKjq5BjtFqI0gjB/+GruJWkLMKOZSbzXsLEkQ6kRj/lLJh+V/kf9rBMnLQshnwryP2OGlEBi9+YG+jQoWHE/F0tKF1PQpERBolu5XbiS4CcaoX70f4FUxyp+2LFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l4WGicKIRqIUET+JbazQrYSRbyVbb0EXu01lZde3q34=;
 b=oppI474gpLFs+1dSbcHUo6mNMVqN1eL9Oa6YlFrc3+KvPBwhAqzTMq2vtguNah9SBU+f/BJKHAE3aI34OyiAFrPJYU3Semp/zLiB2V+oYJe1eabqPXV6GadCxLyXJvlE3Dhl1/BtEeqcAojG0e2cLz6WNXM6YF5epGtgRzvVHmmfYQ4E0Egf4zIGNWerEjZsajgmjTlw8RGYsLJjbrehsQuOcH8vSsKuSFHLcgMbqeu01T1Tvm+ZHfIqdho9ORoXB28MYa5rimOM7RDc9TjzeaiDD5sB5FF2rD087hwb9AUw2HQqHBKw8sY1YYefHGp8GEJxH1V0/5ZF2A7OrjnzPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l4WGicKIRqIUET+JbazQrYSRbyVbb0EXu01lZde3q34=;
 b=pTAZFO7AJUHZL8Fnmzmal12KY6H6TRbDv0OXR73j/hyzAxwYOzjcWnVxCYbe3uOtTBHX6YlYHIsHswcq2qTBZ+t0X3S//F0aO3OQ4ijcDeReqKeg85wg4FdNa1hyOZUUkC3l0EVe7J3HmQ2/dy8IamCKDBdRPnm+fJVe3ZRG4bTMnYVGZiH0YeWquzdN4mjBH06Z7WTl5xCZ70w6Iin50fAY8RyjNdszngBdfr2OoO6VGT5c3IOpuLi5qdCsL90uZOjMicZ2+OruEDaWAIxLKL/6RhKslyGjBHx4sqcrzPKdQQqfVOIQhXcequsTNkXwuO/xkAH3p3YMVVgD3/uHFQ==
Received: from BN9PR03CA0225.namprd03.prod.outlook.com (2603:10b6:408:f8::20)
 by DS6PR12MB586850.namprd12.prod.outlook.com (2603:10b6:8:410::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 17:43:25 +0000
Received: from LV8PEPF0000006B.namprd03.prod.outlook.com
 (2603:10b6:408:f8:cafe::9b) by BN9PR03CA0225.outlook.office365.com
 (2603:10b6:408:f8::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:43:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF0000006B.mail.protection.outlook.com (10.167.248.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:24 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:13 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:12 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:43:07 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 13/21] RDMA/mlx5: Keep the UMR QP failed once a forged CQE is detected
Date: Sun, 29 Nov 2026 19:41:38 +0200
Message-ID: <20261129174146.34295-14-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006B:EE_|DS6PR12MB586850:EE_
X-MS-Office365-Filtering-Correlation-Id: 0125cf33-7bbc-495c-6c03-08df4e4044f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	yvSqS8CgTgBkL4KHzvvr0So1v9egVF1d1tsWvUG6vew/nNNZtiv68B9Kou7pJWfL95bzGOm5bmCZ+yB5pOgd2UmZomPX38EQXFj7h+3/IstG45qTEiM/JzQxHnJfzbCTVNdGL0bsMxW+WNXSy6+Qi2+NKo0GfopV9H8GZ0zBhuy8XM5zZ2e3/SDxo1GfiufTjLnVFuT3sZvp7js8F9fISTFu6ZeiHF57TerEuLBb82v2jJCLtg4kauZTuFyUrq3p4cC/XZC+uiJ08J48CK2I9xS/6RVV6SJ0d0NR7AQUMLFXnQf04TTr9MuXjI0M8L1XrH5VceBSM6tY9FETNKdimicbjsF+Frox7ek4eaMsXzUhk8DRef0HnBLOA4WTwCFn/rRuqqY9KjtXGUc2Cn4jBH753u4CgjgK47RsBdNvj+A3owxw5HYjT6N4MMECldS98fV0hHE0MSfuYt/WjoOpKg/BEwx32X1hWlIwMH2HKeNSA+yeVu+JBUkIn4LyTs7crTUONCSDJMvxu7e1CopU48WomsBWddPHwTNLOhdFeNROjbnHBDDIbf3Jyc4Z7ELpfqrz3gmAJHf1glkiv1c3sK0T2w/nQKh8C9ghqgNOkybwISPI8+Z2S3qxrjdmGWeaoS07GcGBf9l2UIMiuE5asycJ+6ZSO+8Q0RczqgYYdASBgos46ztovxLn+pwUgorBVvdqpYA4qJ45L0LKn7e6LA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	N8o6ayNJKBqYyLxkvNNPJxgfRn7F+AaAeXd9s9/dqSJUL/qafnP1ksfdzqaWeHaJswEImj4IEfCPDqxEcMJOX6cYdop58v8K/pBram+j6c/sQU+2gpPYjB1WUi1AdGssFE1fPxPNXyr3jdtnv5BR8tHu4JT3XQiDqigvh81Q3suWCmbRVyQ6zlFsDkS5CFgzt0tFrkzhEj83iymvjAc5De0JP3mb6o82FYhyrlHdvFn21Z7D2RcYkzmSHaW0CvZhnHGr/u4DSt8ZsYr8NK6yf4gzASkDZa6CrvNrMgii8IMAXCcvRvdtFkKHSdxD3SqT6A8jKs+XLeN++5RAukUXC1t5050iL+v4T3v3Y/enAUD9t923ppH5ohaQIDA69N/jjiLFDYuZ9hZpzT9mQKyuZFD3F3IbRGKIH1p/M3KyZ9WuQvbFtuv9uPBhSvQNBij1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:24.9714
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0125cf33-7bbc-495c-6c03-08df4e4044f0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF0000006B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB586850

In adversarial mode MLX5_UMR_STATE_ERR is a final state: the poller sets
it when it rejects a forged CQE, after which hardware polling is stopped,
and it stops mlx5r_umr_post_send_wait() from posting again.

mlx5r_umr_recover() runs concurrently with that and moves the state with
plain stores: it enters RECOVER from whatever state the path is in and
ends with an unconditional ACTIVE. An ERR set while a recovery is in
flight is therefore overwritten, which opens the UMR path again for a
NIC that was just caught lying, with its poller already stopped.

In adversarial mode move the state with cmpxchg() in recovery, ACTIVE to
RECOVER on entry and RECOVER to ACTIVE at the end. If ERR was set in the
meantime the transition leaves it in place and recovery returns
-EFAULT. Outside adversarial mode the transitions are unchanged.

This keeps new UMRs away from the NIC until the forced health recovery
moves the device to MLX5_DEVICE_STATE_INTERNAL_ERROR, after which posts
fail with -EIO anyway.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/umr.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/umr.c b/drivers/infiniband/hw/mlx5/umr.c
index 3c1f52ebde62..56d8d56d1360 100644
--- a/drivers/infiniband/hw/mlx5/umr.c
+++ b/drivers/infiniband/hw/mlx5/umr.c
@@ -335,6 +335,25 @@ static int mlx5r_umr_post_send(struct ib_qp *ibqp, u32 mkey,
 	return err;
 }
 
+/*
+ * Move the UMR state from @from to @to. In adversarial_mode ERR is a final
+ * state: it can be set concurrently by the CQ poller, so the move is atomic
+ * and does not replace it. Returns false if ERR was found, and true
+ * otherwise. Outside adversarial_mode this is the plain store it always was.
+ */
+static bool mlx5r_umr_move_state(struct umr_common *umrc, unsigned int from,
+				 unsigned int to)
+{
+	struct mlx5_ib_dev *dev = container_of(umrc, struct mlx5_ib_dev, umrc);
+
+	if (!dev->ib_dev.adversarial_mode) {
+		umrc->state = to;
+		return true;
+	}
+
+	return cmpxchg(&umrc->state, from, to) != MLX5_UMR_STATE_ERR;
+}
+
 static int mlx5r_umr_recover(struct mlx5_ib_dev *dev, u32 mkey,
 			     struct mlx5r_umr_context *umr_context,
 			     struct mlx5r_umr_wqe *wqe, bool with_data)
@@ -353,7 +372,11 @@ static int mlx5r_umr_recover(struct mlx5_ib_dev *dev, u32 mkey,
 	if (umrc->state != MLX5_UMR_STATE_RECOVER) {
 		mlx5_ib_warn(dev, "UMR recovery encountered an unexpected state=%d\n",
 			     umrc->state);
-		umrc->state = MLX5_UMR_STATE_RECOVER;
+		if (!mlx5r_umr_move_state(umrc, MLX5_UMR_STATE_ACTIVE,
+					  MLX5_UMR_STATE_RECOVER)) {
+			mutex_unlock(&umrc->lock);
+			return -EFAULT;
+		}
 	}
 	mutex_unlock(&umrc->lock);
 
@@ -387,7 +410,9 @@ static int mlx5r_umr_recover(struct mlx5_ib_dev *dev, u32 mkey,
 		goto err;
 	}
 
-	umrc->state = MLX5_UMR_STATE_ACTIVE;
+	if (!mlx5r_umr_move_state(umrc, MLX5_UMR_STATE_RECOVER,
+				  MLX5_UMR_STATE_ACTIVE))
+		return -EFAULT;
 	return 0;
 
 err:
-- 
2.18.1

