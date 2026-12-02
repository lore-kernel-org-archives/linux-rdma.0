Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240671;
	b=LVqf700WpjV/+4eVPg+beIn2ieCpXd/2PUTGamVmVArucgGe7at3fEocstqj5EA/jHhy
	 IoIS/9Gti/DRn55pU3oLBr4c0NWyI2WN27+EGciPP62k25jCb1EvRjieEGnDIyUf9wyVM
	 ylMppT+QNmoy25eGXHTiX1vsyVjp/c0VdMw30TcVvmrTVqU6tgVNBXsgUrvq37VJ1sxmQ
	 XezuW5UtNGmn2+07bl3je0fhZesXWzg3JdC9NsqVDlV6Fds4fY8J350VliPIacUSVR2lY
	 5vDJsG+2tLkoUjKnFFLeCk18C6wtGgm78dSi5ZE/6U1eP3b3+8vuuIJyuSUNI3tWtjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240671;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=ifBmPE7ZI5cNl3LClBXLJgd+TPpzmdynzjOQe4morEI=;
	b=zhKIOjlgL25hIfzvmXmnZQuZinIFRccn8OKB9gRELFE9NrL4uGOrS0OHs3MlWHhXJj1T
	 grrADSwTZKWTLhrKJM9+VTHzZrrNYPv9wQxxKPxzaaqXMgKl7ixmNhC19e/Xei6DNGhox
	 389qqX+8gJ7dl/BpuUkL/6UprsUIcRmqC69mgvW7lSgRXzPt3zVRTWYB7V136Gn365aMy
	 nz8Eds8XX8Ik9HtCzfrB2N+iklve3sc05PyPbPn2450M5IMI/iBsf3oi6XEtaOX2HDvmP
	 9cfobycai8X4ok55xp9UJ6qveEhGDQsQH8k4QwFbLdXYjNuq/UttJJJpmpKibyCjGBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gYJLVOqv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.56
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012056.outbound.protection.outlook.com [40.107.200.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC68606A322;
	Wed,  2 Dec 2026 19:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC68606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gYJLVOqv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hThh84cWiStdjleZad5E8VaA6rqBoV6nCguLRGQ84IUJhS/w4quKLLH7pXx5GMvuanLGtpSJ5bof3f9zAZuifOzqpum+96yKsX5mwt2jb34r8twexsWZEm3sU1NaEdAJwflKyI3pEcod1zayBnp7FXRPyCCFSDpB9aCIDoEGSumVvhmlJdiYsQanZHJ5TwK/TC03o3aOyfJzBqu2eOVAUiPloa62BgdDfBZ0dADW+7u/bsI1A6yTOeZqewSBC2c5xRzDfmSdw1nQmUMr8EubWoBdk+ViC/Ag/nPASP8yrlMHdD2CRggzLRbWKwGx/7L3089Tw23n1ar7z4ekzTE+AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ifBmPE7ZI5cNl3LClBXLJgd+TPpzmdynzjOQe4morEI=;
 b=QhTkP9l3C55qyTrJyLV5y4KVeFolTfNeyMSZst4R2LB6Y0WRJ7nTN4zlj2f+/Lyyr/TfDK2D5Co/hNZe+r5V2UsjfxqDbDy00ZkTHeXGrGhbKHwC8MVEx5fk1Wj6L8uosTOe+NHgOJNsOiEJJArzev3Gzjh+aNScOaZplASEAUTSvO9H5u1Z17FdHDI2wABHOZN6oxJJTIOSM8zhhqea/mbJrsQzg7daDjO8HJGZRKXR2RJeziqbf8381tfQEjLlJWo5HiUqZ4E4W/xrCjv/6L/xqDOLSceJCKOzbsfbecE4vSIAXmPeyIxbSHvDWzIezx/BAzOUXZGrWMrEw2tWeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ifBmPE7ZI5cNl3LClBXLJgd+TPpzmdynzjOQe4morEI=;
 b=gYJLVOqv/DXqBxEloNDyIfEWJ0Z7jIP0sPx1YUhb1k0zYwDZzUMvuGlD42396CZ5eQaGB4N2ENs2Vuv4Z2xMroZ5WYueci4fnCMX3y96xzSLZBIxy7+zJPY0zadD+8um7LmiF0gmJtDLpkCFNYOfnIlNJWTJhtn1OJGtGEm+qp80m/NuSX1vzyoRTr68r3qmX//xIxf1x0a1Lbtf8xnqVhucGsdyzjPkUzeYGk2nlgNt3RBUWLDMX6dFSqlQFWW35lGS7lLkUADp9HmTM+WNf8eFbrDm7RVvitzoPlC4xPRXgB9f01cHfFkKXyzFIDPS1MWDNIOKYTSbQNLLgopaPQ==
Received: from MW4P220CA0006.NAMP220.PROD.OUTLOOK.COM (2603:10b6:303:115::11)
 by BL1PR12MB5875.namprd12.prod.outlook.com (2603:10b6:208:397::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:44:25 +0000
Received: from SJ1PEPF00002312.namprd03.prod.outlook.com
 (2603:10b6:303:115:cafe::4e) by MW4P220CA0006.outlook.office365.com
 (2603:10b6:303:115::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 19:44:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF00002312.mail.protection.outlook.com (10.167.242.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 19:44:22 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 11:43:50 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 11:43:49 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.10)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 2 Dec
 2026 11:43:45 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>, Moshe Shemesh
	<moshe@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Uri Dar
	<udar@nvidia.com>
Subject: [PATCH net] net/mlx5: Serialize command interface flush
Date: Wed, 2 Dec 2026 21:43:38 +0200
Message-ID: <20261202194338.3593396-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002312:EE_|BL1PR12MB5875:EE_
X-MS-Office365-Filtering-Correlation-Id: 582f1a74-b84c-4c86-25ac-08df50aca9a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022105027099003|261022113327099003|10067099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	9WcN8QAKuBwjzoIpi+ciO6/8FVrgzprddjRFVDollCR17e3989NyWVzmxUsBKcb99gj9vZLtjXw41mYmkUbtq/w1bS7CFZGte31r4BaPz51k5uZo4YyXhoJzE7CreqE63Zq7QSjfORqqWm0v0i+GU9lwXUGYZegFXld4aQdQUQGeUfJqzVbmKp07EOlpF+mGttCEUUvcYlfgJgv74mwwO7kL4y8iCmTwSmBvJK7fz/a9pg7/v1MvATAxFMdcZAgFHM+XFsRNK7W8w+IS8oDwDDhC8ybVhHxPK/oz7LCMuxAq2ITsWgxnDBixwgHkTeFglaCZuvBx3cq4229nvRbKDkYlpj11HXfJhS/ucmcGWp5k3tcAJKjebVnigcSyrCPCUD5vZOJvqXZuGu9BOyHdP541/JzZ21gf2g0nvfG4FB2gEO0R1Pi5AOXyZBge/cK8kNfDUeaMJlgWRyBQ+J0gvD1sVR7wRTfhgxUKK0Lb/b7vx+MdT6icWbVbu5LIecJI96+4oG1lID4E4ylH0uCdVs60LcC8ki2Zhqgp0E+0nRRbpxDRadTJq/9eERfjDqqlaOBoL5VHwn0RvpLF2LvgtsHAame7ZULPf63YOK1rcCg7sKS4O/2bCUda8xrKQZU+bTuvhrd7Gw6bOPpIReIuVo/wTUSNmI2+AHOAmHQMS0amYyt7JnIQJcjBOWqfde1I+r5KVzRoBopET33Br2MPGQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022113327099003)(10067099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ncwtjZAq27LraUMcAAB9Wc0uHUcpJzc/CmMhrvr26lFusGM17uJTKFzQ2B8vHSxDDI0uG2Ijk18fRFNlFhQLq9+esfFVf/wyVKYxh6+xAPyB7pQiNUz/9hMVvd549QCGOnjH7jPRuBp1hppXq4qjuSLIgSjRz86ww6XCorimy2kCdD9MGPpUAypOoblMdd2tbQt+EBxYrHJ6H+21qKSKxKCXRPyHsYgi8ZZ5IhudCPWg/YPb/OW7u+AoX38kA/P4mujxpVNayZzjv+RuR0Ex8Sha3lfqKeu3mA4VXfAXCfqsJjae7j1fGyONpH1PyQS+XafSSxp0hI5wyD/m3c7MWKe4qllnt33MpGbinFjAKRuXFDjQ+FZt4vluwmJSj19tJmkAxpV941o05hZTp6GmxRJGNEKyaIfmwyPwG3nFkwVukgCNzNRZOmATC5mDi+QD
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:44:22.0521
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 582f1a74-b84c-4c86-25ac-08df50aca9a7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002312.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5875

From: Uri Dar <udar@nvidia.com>

mlx5_cmd_flush() takes the command semaphore permits one at a time and
holds them until it has all of them. Two flushes running at the same
time can split the permits between them, and then both spin forever.

This can happen as the fatal health work calls enter_error_state()
without intf_state_mutex, for example while the PCI error handler
enters error state.

Serialize mlx5_cmd_flush() with a mutex. A second flush now waits for
the first one, then finds all permits free and returns at once.

Fixes: 51d138c2610a ("net/mlx5: Fix health error state handling")
Signed-off-by: Uri Dar <udar@nvidia.com>
Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/cmd.c | 5 +++++
 include/linux/mlx5/driver.h                   | 4 ++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
index 84583dc5eb1c..4874c81b642a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
@@ -1876,6 +1876,7 @@ void mlx5_cmd_flush(struct mlx5_core_dev *dev)
 	struct mlx5_cmd *cmd = &dev->cmd;
 	int i;
 
+	mutex_lock(&cmd->flush_lock);
 	for (i = 0; i < cmd->vars.max_reg_cmds; i++) {
 		while (down_trylock(&cmd->vars.sem)) {
 			mlx5_cmd_trigger_completions(dev);
@@ -1892,6 +1893,7 @@ void mlx5_cmd_flush(struct mlx5_core_dev *dev)
 	up(&cmd->vars.pages_sem);
 	for (i = 0; i < cmd->vars.max_reg_cmds; i++)
 		up(&cmd->vars.sem);
+	mutex_unlock(&cmd->flush_lock);
 }
 
 static struct mlx5_cmd_msg *alloc_msg(struct mlx5_core_dev *dev, int in_size,
@@ -2438,11 +2440,13 @@ int mlx5_cmd_init(struct mlx5_core_dev *dev)
 
 	spin_lock_init(&cmd->alloc_lock);
 	spin_lock_init(&cmd->token_lock);
+	mutex_init(&cmd->flush_lock);
 
 	set_wqname(dev);
 	cmd->wq = create_singlethread_workqueue(cmd->wq_name);
 	if (!cmd->wq) {
 		mlx5_core_err(dev, "failed to create command workqueue\n");
+		mutex_destroy(&cmd->flush_lock);
 		return -ENOMEM;
 	}
 
@@ -2457,6 +2461,7 @@ void mlx5_cmd_cleanup(struct mlx5_core_dev *dev)
 
 	mlx5_cmdif_debugfs_cleanup(dev);
 	destroy_workqueue(cmd->wq);
+	mutex_destroy(&cmd->flush_lock);
 }
 
 int mlx5_cmd_enable(struct mlx5_core_dev *dev)
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index 84e9f6bdb7c1..e336187c1091 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -325,6 +325,10 @@ struct mlx5_cmd {
 	 */
 	spinlock_t	token_lock;
 	u8		token;
+
+	/* serialize command interface flush
+	 */
+	struct mutex	flush_lock;
 	char		wq_name[MLX5_CMD_WQ_MAX_NAME];
 	struct workqueue_struct *wq;
 	int	mode;
-- 
2.44.0

