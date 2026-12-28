Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798465777;
	b=ZkJLC6zq+KJmx5KoQqx5bcHfoN7XoEJBHZRR5u4QmNNKiuexmwS1kgMZM2opFWqTiG5v
	 d0/Dc9UQCv2XLl9+u1VtCGaHNb1wCY3cs+c4CK6QICcO22vua/Gg6WqaBo+k35QOu7SBq
	 y9Nz6oP53A3tmlyOFNz/zbZsl0ZDNy8yCkSi+yvfdVtu2sxrkYWXnv0MvahUsda0wdwJ5
	 2ZPSnzLONhN4aLpCot7/fn3HvoUI048ECyx0iysOaT7mCz1t4/QYjCBVkgdTlaKOcKy9Z
	 2xG5x0yJRhXCFg8oHWOElxLPumt1ZD2WkYC8MygtjfiaU+85mslKI1NCHfE9pW0hkmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465777;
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
	bh=Vc/Q9lEaoele0qLfKeEHnEj005RMF2JE8XjaUEFc9xs=;
	b=0DNV7KvVMVLrm3TtnOU6381fRLd2vexf1rZHn5vyh+raH2pFsiXtY649//rnjmnjeKUd
	 jqaJwOmbqIT9wAphs/e7iK1Bk8Do6MFwar/4LWSdIezL6RvbszfygYRdl63o/2h+/e5Xm
	 MogzFPFxytmG6jkSrwyQPd52Jj6Iix8D5UwaDq/i3zpSUeW78/ll+tuxZdup6t/179Xrg
	 WGsFm/YAXTxhWuomoIYBLmKRFwWk1jo3HpwKVV+qfoc/D1kKo0qoqhbm6oZ1gRgvElBJL
	 Er3v51x9S7k1YvE/GefGzPR1L3hhSTuYJe60L3H7ZxqWiedhyvT0c7e9BZSQBLDrvBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=piE8fgeK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.60
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010060.outbound.protection.outlook.com [52.101.61.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50F8606A31F;
	Mon, 28 Dec 2026 13:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=piE8fgeK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x40cbw18bzNYRHkNA3bs5I20z4ox3XTJlpV3C7VYV/2Aj7DzlyhhDuzKHPAuchJFG7Ewiq3AMMQZsxNaSyYba+4DsepCRCPrIeKzC57diwFWMs3datzxAaAWVeNGqVbWOKTLMC3cUxDmWvzT79WhzxdQxqFCGxpd3Jpt+06h+bQ2g/aHaRLataDDKCHNtPCXJiwq/HUXbpqms6MWHbisgRkbO1GRMmQ5YfZcW/Ef8e0imKYTk786lmaYyIkuxqN4CuND0t7HcEuBSLkrEV2w0Nh28Bx/NFoiOacf8rKMOdqGzAYbpsxsziI8+0d0fRIbciCzSyCP0PzGO74fOBwlmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vc/Q9lEaoele0qLfKeEHnEj005RMF2JE8XjaUEFc9xs=;
 b=uziT3B8SKzPZXBL2SLe8SZwrt72iRJ7Y86Nv0b8cljZdLvCyfQCYyv5h+gHuU1xaYl12kPfDyCPgYPZIHMmgSkW9OoqlWhww8QXi0xKxiUJa+sGIXRovT3XCdH7Ru59bsshh4xryohfSouLQael0vZS+LO5RKJDu1quuTriD9dzMrx62wDpS8n8UUbKgreGYEJhTbSfbxuIKbsQBHcA3c4k9ej1Um0cXz8Nql/shuUtx4eC4sc12iDfsu+qM7A5pdnGIKkEqO57BXz1056F4JQ7z0QGZ9GP5e3YUb/M9Ip0V0uCkbNuqV1slMR1I3q/ENOY/LfoqGETTyXD8SH84BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vc/Q9lEaoele0qLfKeEHnEj005RMF2JE8XjaUEFc9xs=;
 b=piE8fgeKTxcisPaRJI/loZRwk+TKnleDxpk074bge/rlxZh3aF/m1QjiZPXtpGdoAShg2qZRxiO2nr3xC8+FFBgEqdveLt/julLHck/qpW+6vTJZckZNXQUNdVKg/FIyxhKeuZlznhPeWMrGsFlCAJuoEvJRpQlSLx+PMyI/mM06xzYA/1p+jwD7mmOyV+FDwJD2BFncc0QN/VH9kyB7EQDYFtxK5HerIHdsmYVMe5b262k0hD89+jaJ4DBZXpiger4aQ+u8FSYEKwUB4D16C80tRQ1qfki7YssLAmUYMR0SpG1D1JlERgi3Gl43rL4grU+7KIrjd29c1PnIJ6Sc0Q==
Received: from MW4PR03CA0163.namprd03.prod.outlook.com (2603:10b6:303:8d::18)
 by CH2PR12MB4214.namprd12.prod.outlook.com (2603:10b6:610:aa::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 13:49:30 +0000
Received: from EA8PEPF0000000B.namprd05.prod.outlook.com
 (2603:10b6:303:8d:cafe::8f) by MW4PR03CA0163.outlook.office365.com
 (2603:10b6:303:8d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 13:49:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 EA8PEPF0000000B.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 13:49:30 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 05:49:17 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 05:49:16 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 28 Dec 2026 05:49:12 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Cosmin Ratiu <cratiu@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jianbo Liu <jianbol@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Parav Pandit <parav@nvidia.com>, Roi Dayan
	<roid@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: Tie esw & accel blocking refs to a tc flow's lifetime
Date: Mon, 28 Dec 2026 15:48:58 +0200
Message-ID: <20261228134858.1161490-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: EA8PEPF0000000B:EE_|CH2PR12MB4214:EE_
X-MS-Office365-Filtering-Correlation-Id: 952d85e4-0ef1-4c92-5ef0-08df64e96565
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|261223233116899003|82310400026|18002099003|10067099003|261028144727099003|261102123227099003|261021135927099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	Pq8OknvV0KSdOqHW8pRk51HAn40qheFu4+kUVN0TfsJPCtLTFowQyNkCK5eKqLanODd9+ZjDiEztgYvlR+zU/rk3Efaz7b4fiBVtF8dGu8QpERcWyAszfs2uuz7J2T8Eg0GmRPHbx6jIqFUvXhUNPS60FSVGf5cz6ccGxrDSZ9rQtGY89nyL26pnqJSUZXqJTp4eR0Xw65PqbXcUnjZTnQUUcyltw3mpJwz3L8dFGMj6Ule4E3iG7qauJRjh186Q+Zs2bgj/WDvURQ8K1x0cIodEqkpTedyaKvJgrUYVZB4DUhUz/PD4mZrfns0otYod8bexEgKBOMeqbf13+5hh1GEp5Kau76z9Kie+FtENZZme2Fby/xPYV75CYV6y/3sEAJ7Sxlwv+uO645hBz4qCCus44NFepdqAbotq0EHkplFBXqBfyLIHPJZlJgfu+pITAuK0Rhp+3I1G07oWV9Gcg0V26ZJtmMN6xtqCzHktkCd4Jy+lKXaOWAfu0GxtxWvf8j/c9bbLe/JXcr68H4z3MgDnZszzjBPu1VdOCfag16X/dUzH8xsIZJtlS37a3vpyDqDu0+5VoPePzAja+H48VgrCj64jfIPvi8HH/QlgYDdWLa2ijREV8++IJeH68lp3Z7qvaXwT4fj6Cx2K9m7s2/SXbFnWgjksF2Kh1GfDRakH3kq9YgbFKuPTLRG+5BUxinhvblU0Celw4UoegWlnyQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(261223233116899003)(82310400026)(18002099003)(10067099003)(261028144727099003)(261102123227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HiABvWUkp4HqFQQ5hu54stMUJdd4XzKdcJfVAxj5+R/po7Ekeu7jfdPUyjmyU5q1K8aAUN+BziQA3c+nKRl9ONLLIj3RS4geGIYX9+5UPS0uF9qG0WuxJWIu+4NzLsCaDKIXlHcIZWyaiNI9FBzKoB+mrbbZodLC4ditTdnyoIIH13jBSxzEEA0qM/0Zl08EFvHCj7U27sgYsbbN6qCubqvGr0R35SDmKc6kbPhmMQGL3OolzJR2zJXz72fM+k8lsTWiVMTG2XoBRKogDzI3Crdaq8jNb8+GqGa96J9tnFezoNEQ7AeOftYLTd1zvzjFnsUfIcroNYOlZRxnyI6R5ALgIREvxstXULJuo6sXCuARZGckSCuaJ/RRySuRMva9BKisuxk0CucVx2wSFmBkag4xcVhnVSY++hq9F0eJ8Tm+qHE7eYwMC9OPVe22oeR2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 13:49:30.0163
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 952d85e4-0ef1-4c92-5ef0-08df64e96565
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF0000000B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4214

From: Cosmin Ratiu <cratiu@nvidia.com>

TC flow creation acquires an eswitch user reference and, where required,
an accel-blocking reference in mdev->offload_block. mlx5e_delete_flower()
releases these, but bulk cleanup through mlx5e_tc_nic_cleanup() and
_mlx5e_tc_del_flow() doesn't.

When bulk cleanup runs during suspend, the core device survives with
stale esw user and block counters, which can prevent subsequent eswitch
mode changes and IPsec offload.

Normal deletion releases the references too early as well: The delete
callback drops its flow reference, but asynchronous users may keep the
flow and its hardware resources alive. Dropping the exclusion references
at that point permits a mode change or conflicting IPsec offload while
those resources still exist.

This patch fixes these issues by acquiring the references in
mlx5e_alloc_flow(), before hardware resources are created, and releasing
them in mlx5e_tc_del_flow(), after those resources are destroyed.
This applies to non-peer flows only.

A leak in mlx5e_add_fdb_flow() is also fixed (the "clean_flow" label).

Bulk cleanup still bypasses flow reference counting and can free flows
that remain referenced by asynchronous workers. This pre-existing
lifetime issue requires changes to worker quiescing and resource teardown
ordering and is outside the scope of this patch.

Fixes: 7dc84de98bab ("net/mlx5: E-Switch, Protect changing mode while adding rules")
Fixes: c8e350e62fc5 ("net/mlx5e: Make TC and IPsec offloads mutually exclusive on a netdev")
Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
This patch was posted before as patch 4/4 of "net/mlx5e: Fix offload
lifetime and exclusion bugs" V2 and was dropped from V3 to be submitted
separately:
https://lore.kernel.org/netdev/20260930121119.141953-5-tariqt@nvidia.com/

Changes since then:
- Rebased over "net/mlx5e: Serialize TC and IPsec offload exclusion
  counters" and "net/mlx5e: Generalize TC <-> IPsec mutual exclusion".
- A flow flag records whether the flow holds the accel-blocking
  reference.

 .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |  1 +
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 71 +++++++++++--------
 2 files changed, 43 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
index 1ceebab4ce08..6eec5666ce21 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_priv.h
@@ -31,6 +31,7 @@ enum {
 	MLX5E_TC_FLOW_FLAG_SAMPLE                = MLX5E_TC_FLOW_BASE + 10,
 	MLX5E_TC_FLOW_FLAG_USE_ACT_STATS         = MLX5E_TC_FLOW_BASE + 11,
 	MLX5E_TC_FLOW_FLAG_PEER                  = MLX5E_TC_FLOW_BASE + 12,
+	MLX5E_TC_FLOW_FLAG_BLOCK_ACCEL           = MLX5E_TC_FLOW_BASE + 13,
 };
 
 struct mlx5e_tc_flow_parse_attr {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 363557971732..209b38d1139f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -603,6 +603,9 @@ struct mlx5e_hairpin_entry {
 
 static void mlx5e_tc_del_flow(struct mlx5e_priv *priv,
 			      struct mlx5e_tc_flow *flow);
+static int mlx5e_tc_block_accel_offload(struct mlx5e_tc_flow *flow,
+					struct net_device *filter);
+static void mlx5e_tc_unblock_accel_offload(struct mlx5e_tc_flow *flow);
 
 struct mlx5e_tc_flow *mlx5e_flow_get(struct mlx5e_tc_flow *flow)
 {
@@ -2161,13 +2164,15 @@ static void mlx5e_tc_del_fdb_peers_flow(struct mlx5e_tc_flow *flow)
 static void mlx5e_tc_del_flow(struct mlx5e_priv *priv,
 			      struct mlx5e_tc_flow *flow)
 {
+	bool peer = flow_flag_test(flow, PEER);
+
 	if (mlx5e_is_eswitch_flow(flow)) {
 		struct mlx5_devcom_comp_dev *devcom = flow->priv->mdev->priv.eswitch->devcom;
 
-		if (flow_flag_test(flow, PEER) ||
+		if (peer ||
 		    !mlx5_devcom_for_each_peer_begin(devcom)) {
 			mlx5e_tc_del_fdb_flow(priv, flow);
-			return;
+			goto out;
 		}
 
 		mlx5e_tc_del_fdb_peers_flow(flow);
@@ -2176,6 +2181,11 @@ static void mlx5e_tc_del_flow(struct mlx5e_priv *priv,
 	} else {
 		mlx5e_tc_del_nic_flow(priv, flow);
 	}
+out:
+	if (!peer) {
+		mlx5e_tc_unblock_accel_offload(flow);
+		mlx5_esw_put(flow->priv->mdev);
+	}
 }
 
 static bool flow_requires_tunnel_mapping(u32 chain, struct flow_cls_offload *f)
@@ -4482,6 +4492,7 @@ mlx5_free_flow_attr_actions(struct mlx5e_tc_flow *flow, struct mlx5_flow_attr *a
 static int
 mlx5e_alloc_flow(struct mlx5e_priv *priv, int attr_size,
 		 struct flow_cls_offload *f, unsigned long flow_flags,
+		 struct net_device *filter_dev,
 		 struct mlx5e_tc_flow_parse_attr **__parse_attr,
 		 struct mlx5e_tc_flow **__flow)
 {
@@ -4516,11 +4527,22 @@ mlx5e_alloc_flow(struct mlx5e_priv *priv, int attr_size,
 	init_completion(&flow->init_done);
 	init_completion(&flow->del_hw_done);
 
+	parse_attr->filter_dev = filter_dev;
+	/* Non-peer flows own the reservations until final destruction. */
+	if (!flow_flag_test(flow, PEER)) {
+		err = mlx5e_tc_block_accel_offload(flow, filter_dev);
+		if (err)
+			goto err_free_attr;
+		mlx5_esw_get(priv->mdev);
+	}
+
 	*__flow = flow;
 	*__parse_attr = parse_attr;
 
 	return 0;
 
+err_free_attr:
+	kfree(attr);
 err_free:
 	kfree(flow);
 	kvfree(parse_attr);
@@ -4577,11 +4599,10 @@ __mlx5e_add_fdb_flow(struct mlx5e_priv *priv,
 	flow_flags |= BIT(MLX5E_TC_FLOW_FLAG_ESWITCH);
 	attr_size  = sizeof(struct mlx5_esw_flow_attr);
 	err = mlx5e_alloc_flow(priv, attr_size, f, flow_flags,
-			       &parse_attr, &flow);
+			       filter_dev, &parse_attr, &flow);
 	if (err)
 		goto out;
 
-	parse_attr->filter_dev = filter_dev;
 	mlx5e_flow_esw_attr_init(flow->attr,
 				 priv, parse_attr,
 				 f, in_rep, in_mdev);
@@ -4735,7 +4756,7 @@ mlx5e_add_fdb_flow(struct mlx5e_priv *priv,
 	mlx5e_tc_del_fdb_peers_flow(flow);
 	mlx5_devcom_for_each_peer_end(devcom);
 clean_flow:
-	mlx5e_tc_del_fdb_flow(priv, flow);
+	mlx5e_flow_put(priv, flow);
 	return err;
 }
 
@@ -4762,11 +4783,10 @@ mlx5e_add_nic_flow(struct mlx5e_priv *priv,
 	flow_flags |= BIT(MLX5E_TC_FLOW_FLAG_NIC);
 	attr_size  = sizeof(struct mlx5_nic_flow_attr);
 	err = mlx5e_alloc_flow(priv, attr_size, f, flow_flags,
-			       &parse_attr, &flow);
+			       filter_dev, &parse_attr, &flow);
 	if (err)
 		goto out;
 
-	parse_attr->filter_dev = filter_dev;
 	mlx5e_flow_attr_init(flow->attr, parse_attr, f);
 
 	err = parse_cls_flower(flow->priv, flow, &parse_attr->spec,
@@ -4854,13 +4874,13 @@ static bool is_tc_accel_check_needed(struct net_device *filter,
 	return true;
 }
 
-static int mlx5e_tc_block_accel_offload(struct net_device *filter,
-					struct mlx5e_priv *priv)
+static int mlx5e_tc_block_accel_offload(struct mlx5e_tc_flow *flow,
+					struct net_device *filter)
 {
-	struct mlx5_core_dev *mdev = priv->mdev;
+	struct mlx5_core_dev *mdev = flow->priv->mdev;
 	int ret = 0;
 
-	if (!is_tc_accel_check_needed(filter, priv))
+	if (!is_tc_accel_check_needed(filter, flow->priv))
 		return 0;
 
 	spin_lock_bh(&mdev->offload_block.lock);
@@ -4870,19 +4890,23 @@ static int mlx5e_tc_block_accel_offload(struct net_device *filter,
 		mdev->offload_block.num_block_accel++;
 	spin_unlock_bh(&mdev->offload_block.lock);
 
+	if (!ret)
+		flow_flag_set(flow, BLOCK_ACCEL);
+
 	return ret;
 }
 
-static void mlx5e_tc_unblock_accel_offload(struct net_device *filter,
-					   struct mlx5e_priv *priv)
+static void mlx5e_tc_unblock_accel_offload(struct mlx5e_tc_flow *flow)
 {
-	if (!is_tc_accel_check_needed(filter, priv))
+	struct mlx5_core_dev *mdev = flow->priv->mdev;
+
+	if (!flow_flag_test(flow, BLOCK_ACCEL))
 		return;
 
-	spin_lock_bh(&priv->mdev->offload_block.lock);
-	if (!WARN_ON_ONCE(!priv->mdev->offload_block.num_block_accel))
-		priv->mdev->offload_block.num_block_accel--;
-	spin_unlock_bh(&priv->mdev->offload_block.lock);
+	spin_lock_bh(&mdev->offload_block.lock);
+	if (!WARN_ON_ONCE(!mdev->offload_block.num_block_accel))
+		mdev->offload_block.num_block_accel--;
+	spin_unlock_bh(&mdev->offload_block.lock);
 }
 
 int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
@@ -4897,12 +4921,6 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	if (!mlx5_esw_hold(priv->mdev))
 		return -EBUSY;
 
-	err = mlx5e_tc_block_accel_offload(dev, priv);
-	if (err)
-		goto esw_release;
-
-	mlx5_esw_get(priv->mdev);
-
 	rcu_read_lock();
 	flow = rhashtable_lookup(tc_ht, &f->cookie, tc_ht_params);
 	if (flow) {
@@ -4946,9 +4964,6 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 err_free:
 	mlx5e_flow_put(priv, flow);
 out:
-	mlx5e_tc_unblock_accel_offload(dev, priv);
-	mlx5_esw_put(priv->mdev);
-esw_release:
 	mlx5_esw_release(priv->mdev);
 	return err;
 }
@@ -4989,8 +5004,6 @@ int mlx5e_delete_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	trace_mlx5e_delete_flower(f);
 	mlx5e_flow_put(priv, flow);
 
-	mlx5e_tc_unblock_accel_offload(dev, priv);
-	mlx5_esw_put(priv->mdev);
 	return 0;
 
 errout:

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.44.0

