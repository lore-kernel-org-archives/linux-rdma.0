Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951667;
	b=dKulBtlfr0rfSoqqpZ74rr0WqgniLX5GmUEeqz+64ju3uh+O27Tv6/SkzG2mmyXFcQVM
	 AFNHhPx1Dg0LgA7A3DnwoqhyZHJgKAAt8kABmj57SqK2oAYPcBO52IzgcoIlet4bVUIDa
	 Y/NBW6ltseTQ9KtS3PV2sGxIGS1mAJA/yArFFIvMGQFhGq2r4GPjehOEzu7tYBT1YKG1+
	 CKxv+/mcO4mQEHBH796rCwfKRUc/UMlYbcLUTfdI2P2PHMN4XEeHTW+sPbR31WkTQWLAv
	 tTTsFmRmhZsrsDWZgP54PF8Q6N+95Vom8lQC1iE1C5O83ivlz7cR9A8RH1g0mhZb5tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951667;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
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
	bh=IdqXB7eg1A8Ojjbwv6UnDnXr8xPIsMM/jBXg+e+PxWE=;
	b=kpJ5/m2hOTU05FH3QsFxnC4RfFVwt7D4ikbFpM+UR7hc9ZGWPLHYv7irxAvKFgUnf2/P
	 PAV/0HTQbLwGfQod03/Bpo+mqwl6p7A6dF8vkur8udnEyN0JUqo7qSmiwEXc+qNj9mYOD
	 XIjmZn1wx300ytbiqhawgW0vkNFZe7xiXvks9vqlVes3pnEbL/OAdX8sFc6Ri8P4qruOS
	 Bmg8sdbcHe5WbXqsnahvjYqfBtLbmoRWHNsqNJlCKh2AjH8VR3uMJp8MEY51n7wPly7Mc
	 SmGe21yatItc10XdbLTXspw8aXnzH8/v1mgr+iGrnooimX27SymxGZ8SpxT8UoQnzHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K6h204mC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.30
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010030.outbound.protection.outlook.com [52.101.193.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341CB606A31C;
	Sun, 29 Nov 2026 11:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 341CB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K6h204mC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S7D4AJDGzl7+dmE0lTKRwdrrRrLkxltXzVdi2E1kh028TvGdPyLM/gVr2+PVi3Ed76cjMQZxm4qmZAuNf1vLFKMqvSwo2beR6pKsffM9ac6N2l7S48IhKUwbwbA08vLvKK+V9hisJa6G5ZxP1U+uibiGa/u9LDIBKjhCyYKUOrQDcBZ7Au5oMGraGxIsiWs950/FpfcTlA38kngSQCeA8D945nQSPrHQqNQtMnv3M9BxzZdgnWBR34JnSfvHMLL5BnYVVtHKfTZNGWIi+Up/wqKCf2iYqgX6IxGB0dJ25veBtUgAUZje4c8SKcpYeovPk56basrpTUim7kA/mUkdlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IdqXB7eg1A8Ojjbwv6UnDnXr8xPIsMM/jBXg+e+PxWE=;
 b=AnBdawA13jRTPy96DQt4jEERp1W0BdBX5PrnrguUr6oGkhS8jz38XiGqCgumgj8dMYyM03LnRVOVJvar4/tfGTWQcQ9P36w5hk0Emnv4EBsElCkiU3M205PSVeaXg01VkYCfI89ZQ6G/El7sf/v6EUayXOMLZOhLkYhvcoCbZyh/mV3rcyI2KuFADtZ+WF0bmhTej6nAppUiGbLQxpHdqvcksdfVQpvpLhipj1ORgTx0mwVfJ6dDEw5crrCLfvarAOgcBrV/D53rfTkvHaI//b3MTK6WRYXxwGxXKFjgD3fUviInQ/aZ+zGjp36suX4VMHoF9ekAKF4vZFaCb2Xf7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IdqXB7eg1A8Ojjbwv6UnDnXr8xPIsMM/jBXg+e+PxWE=;
 b=K6h204mCuRwSJy6Ke3QKOh4RkBp6kPJyQAbcv0eqpFiNaKffuQrDboCM+8yOIZoh2KxoWWWjhm0buJgb1PLWKpHgc4j6QMnNs7nKC828VD589511x/9ENnu53pvAKtsAaBnuRuM9HjXGr+Z3v3nDDMYqMH9A1XMb4wSNFEQde7vlhekmRazerA02WWyfNcgRWE+yFpSAYDcUcqXqMOjXNydhOClIRR+Iz1PJqAgML8A3NmvzygNzi4pxE8c70m+fMxEH+IZrVM9xq/Knu+j7Kk8kj/FtKOVU5p/DgNfDSZ14vH2nXbcH6tgBAhiT6t93cHWhvJn/+pXg9+FcCV9dEw==
Received: from CH5P221CA0006.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::19)
 by PH8PR12MB7352.namprd12.prod.outlook.com (2603:10b6:510:214::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Sun, 29 Nov
 2026 11:27:40 +0000
Received: from BL6PEPF0006C3DC.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::8b) by CH5P221CA0006.outlook.office365.com
 (2603:10b6:610:1f2::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 11:27:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BL6PEPF0006C3DC.mail.protection.outlook.com (10.167.249.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 11:27:39 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 03:27:28 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 03:27:27 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 03:27:24 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drori
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 1/2] net/mlx5: Avoid RCU synchronization when detaching IRQ notifiers
Date: Sun, 29 Nov 2026 13:27:05 +0200
Message-ID: <20261129112706.1797994-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261129112706.1797994-1-tariqt@nvidia.com>
References: <20261129112706.1797994-1-tariqt@nvidia.com>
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
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DC:EE_|PH8PR12MB7352:EE_
X-MS-Office365-Filtering-Correlation-Id: 76004f37-a4e8-4689-c451-08df4e0bc6b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	BSvpAzaCrcfHW+K+CCkQiWgDTUsKYY4HnrHq0lxHIxsYrZnBJ7JSJ871xaybxQdHrJloocKyxNVO393I3xufxK8w+FtqXu526Py+Ywes4iTleqDlQt2UnjAHo0kQo+vgXLMBz9NEK9yl0DdRTzMxdq1gJky3tT1snZ6pmJ9F+g5zJF7RSct1DoljEop9f4iGbdAezk6ccfeoMe/hUu/hdS/mc0j83nGQ22aE9O9qNQmXpypc20QgSTar0ORlhE4N3mFLK5egDGmeenJds3Fbn1zuN5M9WOTQQwxSWl4hMiaa2KBlQ6UmXaGx5J2U9wB1HnhoHLP7IBDobSbw/SBmQTPU2pbM+YVEbY6pN5WA34F6prRQd61kYS+UWtOTU6OwgCjZEIz2sh/TKoNBrX7OQ9VI3/L40zO308jGVj0iiMGNDQ6khfNXdeJ7knawX1qVhyMRJhBa+Qkdl+DUyoCHwrI1ssvlzrx9OtzSUKXY+gs8L72wXHcXtHISiJ7w6hS7Yw5vuBWP7ssh4NrBimW1xOYtYwC4FXGCikGjXecwq0GaA7yeM8Z6woWsWKzOVgcVE42l3lFtoKrQydaJTVqD7x29DaYzBqc25qZec5PGstnAjiebkpMowtSvTPqhIWWkoYME+IfZsLQyGCdlBgtdflxhixlVaqRz+a94XxacVynfYAxMVbdr4VGRQcCriWEVH06Y67wrrz+8gBOyNIdRug==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tvD1e+4yV8CO6n3GL5/lHTaAzrU6aG9aWyqEx3hUoNSmnbIZgEE3fTBNrrbBxPo82dXcRjVs5T+V1DUjSZAYrVz35UumdAiP6o0O4wu7gPUYo9xwTtc9UsuYzLKHw6WVtOEXu3r2gw2CmBYbLOOrKnlw1ynJsfcwcNYy4TFn6Obd1th4g10PB/OL7TC/9i3Qa7x3fYVGrxCJFSXFTnpzrmE8MA3oQS9oMTcgHwcL+BBRArQ3QMiTP4rD89YdEufVurQsawJw2NTVDezb9chYXKSnkA7MqlUtrPBgDPeRvb/9L33Y0wDGLyxuDJTLO+W0jAisLrT8uzx5c9VrT34TbimJaHjirLxg3pD1BOBcl76WJQe6hg7rV/Ll5sJoBblPBhLsck/t7w7VogT3yIlLqep2Y8nSyDsPPKPa5R12zEyuFKsdpvgZtKZyitfvgaiH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 11:27:39.3580
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76004f37-a4e8-4689-c451-08df4e0bc6b5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DC.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7352

From: Carolina Jubran <cjubran@nvidia.com>

EQ teardown unregisters IRQ notifiers individually, with each
unregister waiting for an RCU grace period. This introduces
significant latency when destroying multiple EQs.

The IRQ notifier chain is walked only by the handler of the same IRQ,
so once a notifier is unlinked, synchronize_irq() is enough to ensure
no handler still uses it.

Use a raw notifier chain and synchronize_irq() instead.

Measurements of "rmmod mlx5_ib mlx5_dpll mlx5_fwctl mlx5_core", with
rcu_expedited=0, two PFs, and 72 channels per PF:

Before: 6.316 s, 239 synchronize_rcu() calls
After:  4.287 s,  89 synchronize_rcu() calls

Signed-off-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/pci_irq.c | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/pci_irq.c b/drivers/net/ethernet/mellanox/mlx5/core/pci_irq.c
index 2bcafc572a42..4bf1af8ef205 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/pci_irq.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/pci_irq.c
@@ -4,6 +4,7 @@
 #include <linux/pci.h>
 #include <linux/interrupt.h>
 #include <linux/notifier.h>
+#include <linux/rcupdate.h>
 #include <linux/mlx5/driver.h>
 #include <linux/mlx5/vport.h>
 #include "mlx5_core.h"
@@ -28,7 +29,9 @@
 #define MLX5_EQ_SHARE_IRQ_MIN_CTRL (4)
 
 struct mlx5_irq {
-	struct atomic_notifier_head nh;
+	/* Walked only by irq_int_handler(), see mlx5_irq_detach_nb() */
+	struct raw_notifier_head nh;
+	spinlock_t nh_lock; /* serializes nh updates */
 	cpumask_var_t mask;
 	char name[MLX5_MAX_IRQ_FORMATTED_NAME];
 	struct mlx5_irq_pool *pool;
@@ -213,7 +216,9 @@ static int irq_get(struct mlx5_irq *irq)
 
 static irqreturn_t irq_int_handler(int irq, void *nh)
 {
-	atomic_notifier_call_chain(nh, 0, NULL);
+	rcu_read_lock();
+	raw_notifier_call_chain(nh, 0, NULL);
+	rcu_read_unlock();
 	return IRQ_HANDLED;
 }
 
@@ -281,7 +286,8 @@ struct mlx5_irq *mlx5_irq_alloc(struct mlx5_irq_pool *pool, int i,
 		irq_set_name(pool, name, i);
 	else
 		irq_sf_set_name(pool, name, i);
-	ATOMIC_INIT_NOTIFIER_HEAD(&irq->nh);
+	RAW_INIT_NOTIFIER_HEAD(&irq->nh);
+	spin_lock_init(&irq->nh_lock);
 	snprintf(irq->name, MLX5_MAX_IRQ_FORMATTED_NAME,
 		 MLX5_IRQ_NAME_FORMAT_STR, name, pci_name(dev->pdev));
 	err = request_irq(irq->map.virq, irq_int_handler, 0, irq->name,
@@ -325,6 +331,7 @@ struct mlx5_irq *mlx5_irq_alloc(struct mlx5_irq_pool *pool, int i,
 
 int mlx5_irq_attach_nb(struct mlx5_irq *irq, struct notifier_block *nb)
 {
+	unsigned long flags;
 	int ret;
 
 	ret = irq_get(irq);
@@ -333,7 +340,9 @@ int mlx5_irq_attach_nb(struct mlx5_irq *irq, struct notifier_block *nb)
 		 * on non-existing IRQ.
 		 */
 		return -ENOENT;
-	ret = atomic_notifier_chain_register(&irq->nh, nb);
+	spin_lock_irqsave(&irq->nh_lock, flags);
+	ret = raw_notifier_chain_register(&irq->nh, nb);
+	spin_unlock_irqrestore(&irq->nh_lock, flags);
 	if (ret)
 		mlx5_irq_put(irq);
 	return ret;
@@ -341,9 +350,16 @@ int mlx5_irq_attach_nb(struct mlx5_irq *irq, struct notifier_block *nb)
 
 int mlx5_irq_detach_nb(struct mlx5_irq *irq, struct notifier_block *nb)
 {
-	int err = 0;
+	unsigned long flags;
+	int err;
 
-	err = atomic_notifier_chain_unregister(&irq->nh, nb);
+	spin_lock_irqsave(&irq->nh_lock, flags);
+	err = raw_notifier_chain_unregister(&irq->nh, nb);
+	spin_unlock_irqrestore(&irq->nh_lock, flags);
+	/* The chain is walked only by irq_int_handler(), so waiting for
+	 * in flight handlers is enough to stop using nb.
+	 */
+	synchronize_irq(irq->map.virq);
 	mlx5_irq_put(irq);
 	return err;
 }
-- 
2.44.0

