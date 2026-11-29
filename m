Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974221;
	b=KttripMuOvisAckm4g9hRvhPrTlumCyW41O0k5qCWJIYAxgfn3Gj585RCuCW9KeMS2gY
	 EJhDqP330z+aOEpThsgVAdM3DxjExeFJqHZC1NAspMm4IpTPK4VjNr3JbPqIdcBH6rvJy
	 MpmGxXqMJJHd6y05TiuZyuCpr5XrWgCQtiMSq7I+2MN7c5ydEjhKosZHcSJa9h587BNT7
	 pxFNqAdqrl7tWcMJSC/xKu2l1bKziLv4nrGM4CvFSUoE7iPnFzPbv568KxNjPO5YiFijQ
	 eczBTeeFDNlIlbC1Rp/Bgw+wODHShf+9iE4Y5/h36wfdqmM4cwSn0Iy8O3pjeLnuYmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974221;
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
	bh=qFF5sm7Dss8Q5s0r3goRwpO+4TN5KYVYLk8R9ID57u8=;
	b=gBEEUp/CBLpHzujE/UiwFaGiq6Z8jLnaMujsFq/eX5MRoQSig6ZCfYH6liPJ8HTjiWUo
	 jw2JsnONqpQg+Pn7QZLACVDNPr2fNP1wSS/f/vnKzzi3t5eigF73uHN3GQllPOOMOVnzl
	 s19RobhOENBL7T8BMGaQ1oflEdLN354B01X46HuaZg7i0QyQxeiz1vVtOoI3YtrHzkseR
	 n/cDbTFMRHVTse3UHpGovnlcIV9Ej89//+ykC/EPrvenm3K9NI9/ljtXpZUeyFYqoTa1x
	 mp+8kY0Xv2UyiQbrgSVt8utcCsXOkfLMvU4TB6kGVCSh8sRwT8eKu04h+odV6i5eaKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qcmytZUM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.11
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012011.outbound.protection.outlook.com [40.93.195.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834BB606A333;
	Sun, 29 Nov 2026 17:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qcmytZUM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mMMOH7t0aVIYGjUjiyRTNUs1ZkhAlRzCSttTtOzriRiY5YYznlfj1hNJlJKH1q/X6sv8FB3gb0SLml1bCKbfrkmhEhtIFQfvhmb7q3BTbW1Qfe7/ZsMh3U82/5c1UX5+H36KSG9pA+vGYJIKHBKQx7dUHKP1yri5JimEoBl/yV8cmzazr1trE0A+HBmCbQl9eHqLRoUcHHmeMbRrbey1vlsN0xXLDKyYJiB5DriE/lPwIuytVZ/y2YBZR9vaP/HsEU+TFtbKcWMOuvlGGNLj5S5v4Vmin3pnm719iw/9yDPwrOhpM76oDu6NlOalT8E98T1rwbkyds3Q9qOX7r1CFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qFF5sm7Dss8Q5s0r3goRwpO+4TN5KYVYLk8R9ID57u8=;
 b=NbKsUb/ELVkXR6nsjj7AOnCPWPAxiZj4bG7kn6Y6aml0Ebs7tenYAJEWqtAkJFWPKOqUjBExCvfkpABW/KCOwsVerNkVdD84jsHnl/VLcahjqVeMGNtBesgBfm6bTEH+VxKBKjCP7KIQQ7rpqsavyzabv6O1zSs/Wc9Nyj/7IQaPFk5/BdKxWm/E7K2YaEHpZ0saPOK+JNYKqO0ZtHjCxdL/9yUdnVHC4Dz7Vdt0Q77ajACYqD6SS3sb9nrtlCcL3CLZZAtT8/umkSRZtr569bpF3lsicoN9PK0oyhKtjuE8ige6qjkBrWU4pCUNIj6sniq7Qwk/V5EymSY1IIJF6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qFF5sm7Dss8Q5s0r3goRwpO+4TN5KYVYLk8R9ID57u8=;
 b=qcmytZUMRqvRlN9l/ZqvphvgKtVC+Fo9eppgvALy/zF0elfGuAhPMF1LqYpuJpMFBcpqWyvlc5Hpfuuu4Nv2qdXHkSUia2qPEx5HWJLuKFZP7mi1GKEtZAjGEud55o6lU9C4EkFF6+lXroVtFDM+rLLkYoG4145nZIi7UhtC8aHE10/p4NOlB4/U3omqHNQgt+NrZaSWjh1vbi/ViOx2/nYfDlDQY1FUvpnoni6brHruO6LY8ZYAWVyuKlgu+uXMITZIV3/pSDtNsdgg5C5huc6u0mAOkRg6IhdyMbqHvVG/dM0IU4wNMyzydVly6HlHZS4f5F0Tk2E+ChgHZNJDOw==
Received: from CH2PR02CA0016.namprd02.prod.outlook.com (2603:10b6:610:4e::26)
 by DM4PR12MB6592.namprd12.prod.outlook.com (2603:10b6:8:8a::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 17:43:35 +0000
Received: from DS8PEPF000000E4.namprd05.prod.outlook.com
 (2603:10b6:610:4e:cafe::1b) by CH2PR02CA0016.outlook.office365.com
 (2603:10b6:610:4e::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Sun,
 29 Nov 2026 17:43:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000E4.mail.protection.outlook.com (10.167.23.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:43:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:23 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:43:23 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:43:18 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 15/21] RDMA/mlx5: Ignore completion events for a kernel CQ that is not ready
Date: Sun, 29 Nov 2026 19:41:40 +0200
Message-ID: <20261129174146.34295-16-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E4:EE_|DM4PR12MB6592:EE_
X-MS-Office365-Filtering-Correlation-Id: 40f1f15b-6546-4506-29d5-08df4e404ad6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021135927099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	O3TwGljExEHFAK0JjQ3Fn+Ux5+cD6i3kzM0i1FSt2L+zDwlcEq21rkw2T/0jjFjErFAATqzYX2rwTTC4qdk3idDMDCC60jr0t4Dx0tvkFSwG11rG+7wupNyPXLfQ3hxYi44oO6VHANwPSl5PS0mqz7um4xhn9BLCbKWRt7m6TFsntaB1W0sTJzJrz9k94EP0cb2EC31nIzJKZmdfocv+SSEy3L2Ul3VmI2e5cVyf4pxm+fPFG82HgK71E5KdUHycDP3uJn0lYjuxvuLgPY3earfDdcBLJRRwodQKU/7f7xJhP9lb7WHgRXF8Uc58dTxjc/SIH0+xvX6sfIoKrNH2q8nxr1NJxHodRBanhVYHiK98N0ZZposyVE8y/ehVvmAhtagwXfFPitLFrVfnKHOvK7whsfSpeE7zlNEWCWqk7HJXp6AqveUbqMfZMkA0KCz6/f8Bia/Xd06katYWrERpeCMdKnNZxwMfCwgE5+5g4BVq2+9tlI8Xd4m7EGro6WSDTZDwDnfcb59vdSJFnNx37fAFgprJV9OpTiMuThW/ruBZnWFEK6bSL9DXYM+8iM5/pRWxj8/bITM525i3bPeONjev0v/TZ07V0kQIOHY7fP1yMVkOZ2cJYZG523qf1dgHjTNENGiuJOd6EhFHCq5s5LQ65okb1pZEuENmEGVuYnN8r+jUvfwwW5zD4WAacYOhhWGFBjsqmGy/m1ouFf/utA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UfawXzbuK1QmUglAxzu3uaMGrVF2aYkfx5g686lJTmFGREGzDscbK64n3QfA8ho+4eWoragpJUtCj/L59oHs7P2jtaY7nTB+QF72qmFiMnufYnZnWpr8L6gayUeKzV9GXpnhG8z3Fjh4ToGBitsasA/oQVUI1rDXoExqFqTXiPjHcCv6xHhvtvlRMFPorzB1ThVZf67N//0UXwPwI8JUycC7PdlflvseUJCbSXYwOejNwlLeW1f5n5w0rZzk902B2kz2pxxF8L40AWFKlKRsnCT1/elPxwY3fTvQ4nmkoa9tk1Nu1KXT3wz4us75G79CO812K0bDhknPuHKEuORr0WyDVZR3JSsS3R+kHQphcs8Hu6D/Yvq5+7bGsLfsk2RllTDz75ppMGoMqyYA7tfD8MZdzkASXp7VEDqUm+XRXPFIyEfNdiO8cC+OVKudMBpN
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:43:34.9042
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40f1f15b-6546-4506-29d5-08df4e404ad6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6592

A kernel CQ can be reached from the completion interrupt before it is
set up: __ib_alloc_cq() sets its poll context and handler only after
ops.create_cq(), and devr->c0 has no handler, as it is never armed.

A trusted NIC raises no event for a CQ that is not armed, but a hostile
NIC in adversarial mode can. For devr->c0 that ends in a NULL call. For
a CQ from __ib_alloc_cq(), on a weakly ordered CPU, the interrupt can
see the handler but not the poll context, and crash in irq_poll.

In adversarial mode, give kernel CQs their own event callback, which
ignores events until the first arm, the point where the core has
finished setting up the CQ. mlx5_ib_arm_cq() marks the CQ ready with a
release before the doorbell, and the callback checks it with an
acquire.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/cq.c      | 31 +++++++++++++++++++++++++++-
 drivers/infiniband/hw/mlx5/mlx5_ib.h |  2 ++
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx5/cq.c b/drivers/infiniband/hw/mlx5/cq.c
index 4c82b8a37356..ae350bb0d120 100644
--- a/drivers/infiniband/hw/mlx5/cq.c
+++ b/drivers/infiniband/hw/mlx5/cq.c
@@ -49,6 +49,24 @@ static void mlx5_ib_cq_comp(struct mlx5_core_cq *cq, struct mlx5_eqe *eqe)
 	ibcq->comp_handler(ibcq, ibcq->cq_context);
 }
 
+/*
+ * A hostile NIC can raise an event for a kernel CQ before the core arms it,
+ * when its poll context and handler may not be visible yet. Ignore events
+ * until the core finished setting up the CQ.
+ */
+static void mlx5_ib_kernel_cq_comp(struct mlx5_core_cq *cq,
+				   struct mlx5_eqe *eqe)
+{
+	/*
+	 * Only the first events can find it unset. Pairs with the release in
+	 * mlx5_ib_arm_cq().
+	 */
+	if (!smp_load_acquire(&to_mibcq(cq)->ready))
+		return;
+
+	mlx5_ib_cq_comp(cq, eqe);
+}
+
 static void mlx5_ib_cq_event(struct mlx5_core_cq *mcq, enum mlx5_event type)
 {
 	struct mlx5_ib_cq *cq = container_of(mcq, struct mlx5_ib_cq, mcq);
@@ -838,6 +856,16 @@ int mlx5_ib_arm_cq(struct ib_cq *ibcq, enum ib_cq_notify_flags flags)
 		ret = 1;
 	spin_unlock_irqrestore(&cq->lock, irq_flags);
 
+	/*
+	 * The core arms a kernel CQ only after its poll context and handler
+	 * are set. Mark it ready before the doorbell, so an event raised
+	 * right after it is not dropped.
+	 */
+	if (ibcq->device->adversarial_mode && !cq->ready) {
+		/* Pairs with the acquire in mlx5_ib_kernel_cq_comp() */
+		smp_store_release(&cq->ready, true);
+	}
+
 	mlx5_cq_arm(&cq->mcq,
 		    (flags & IB_CQ_SOLICITED_MASK) == IB_CQ_SOLICITED ?
 		    MLX5_CQ_DB_REQ_NOT_SOL : MLX5_CQ_DB_REQ_NOT,
@@ -1274,7 +1302,8 @@ int mlx5_ib_create_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 	MLX5_SET(cqc, cqc, c_eqn_or_apu_element, eqn);
 	MLX5_SET64(cqc, cqc, dbr_addr, cq->db.dma);
 
-	cq->mcq.comp = mlx5_ib_cq_comp;
+	cq->mcq.comp = dev->ib_dev.adversarial_mode ? mlx5_ib_kernel_cq_comp :
+						  mlx5_ib_cq_comp;
 
 	err = mlx5_core_create_cq(cq_to_mdev(cq), &cq->mcq, cqb, inlen, out,
 				  sizeof(out));
diff --git a/drivers/infiniband/hw/mlx5/mlx5_ib.h b/drivers/infiniband/hw/mlx5/mlx5_ib.h
index 6430f507f036..c2f8f5c5a36d 100644
--- a/drivers/infiniband/hw/mlx5/mlx5_ib.h
+++ b/drivers/infiniband/hw/mlx5/mlx5_ib.h
@@ -592,6 +592,8 @@ struct mlx5_ib_cq {
 	enum ib_cq_notify_flags notify_flags;
 	struct work_struct	notify_work;
 	u16			private_flags; /* Use mlx5_ib_cq_pr_flags */
+	/* adversarial_mode: kernel CQ events are handled only once set */
+	bool			ready;
 	/* adversarial_mode: polled by the verifying UMR poller */
 	bool			umr_verify;
 };
-- 
2.18.1

