Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796582751;
	b=3/s/P+fxRLaOWEPfS4eOinzqMK2P03rrs7mDoIDceUo6Y9l1LrZ3rIbIKiy6XP2M7DhC
	 C2jmbyX4e8AzE4rziIOvK4z1WJI6Q1ehN2tVufV4ggu4y6yOGjQYiry1xl3ePnvMT7CmY
	 vgBkxMlfzi7EPj5eb90cpE+2h3+cWmDWLAqZI7kJNPJ37PLpn03TaXHUTC2SAZWMKnd38
	 HjpDGztSLMoEJ0SuVUa8BAZb0/4A45G8Wczc5r/67O0fOqy86on8e3auOowDD+oRWTGol
	 1b0Q/ZTj1BAWQRY0gTWHfp1vt7v14eQZEhwYpriItjnywgutxdH+P85fYs718xvAU9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582751;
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
	bh=Uv0+Z4GGLhVdkcC8hV4NTnju9uw3zzsgjDssKNUCr+Q=;
	b=2InMp6vl9D6psratlhZNe3+yNLZDFyEPVsKRmQNAezt5LdLIKVXaE/yCzuEeMRp2q/1Q
	 ayflefNI0mXIbNeLdUqEsCfXnhYwiTrt+qQwC0JY1bx7pB0nJqi5RpPmeABgNY0h7nAHF
	 wHmvFCVRTfwgdhIB7M2aKDttcZkygUTENGMOG19gwz7mtSqihHvsP2u6Bymdrr4hr9oBd
	 SCF3wf8qmJ1YFVaPmJC0t6jXjCszGylPjXTLSvoiQ7KhEOLcfcb1V1DqvpuqbilwD8eTG
	 4MKlXPvpYkRzozoF0tlZ3ruO6IJkiBRsDJclCry/zx6T4hmQ/QdlBCcSlDen+rLgICw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S33GDxAJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.18
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011018.outbound.protection.outlook.com [40.93.194.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCA8606A332;
	Sun,  6 Dec 2026 18:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCA8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S33GDxAJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dhpxnge/9FKyjl3FfjeWPGYGoiueRItaVAEzR35c4MmK2ckqy7C8oWiiyXeee7pUmuZZT0rCt8d8eiYFSq3a5305Agl7SN1w2TA6Go9yjjzA7MLvUGVHzFg/rTviWE0iMnTPzX6b5rtX3GkrHXkWTNzG/OTp/9gYt1HqEgcnvOOH+IkUyWwPl/fNe3EVXMV0A0XZmqiSU/+XloSdQ9YbXGoGclKaTqpj6twQT8DxbQo+/bHdDWMLm3b9JKKIwxYP3ilu8SPvE4nD1rNs//g4tiqUMp/N36a+WEfM8BtIcihwkbeOdcdZNaqhe82nudbMC4aQhwwzRH3R/CyxkvE/Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uv0+Z4GGLhVdkcC8hV4NTnju9uw3zzsgjDssKNUCr+Q=;
 b=YK+se4gqyctlvsbqQD9Hu8802ili4Hu4oxmSSLfvN+3Ik4E3xd9eVyUe9Y8GFeW2H0QckJMvTukXYKUW7eVwJ038IGVZjYdA+K5kdaEXOr6eceWCAQtOBymrwEZALPqIbEn/NjnQC59Wmf/4m0Cv3I+lzhdfrnOuojP2fPAyC/jKFii/XqFctr3fQ2bUozHAN6WbY2awJIHf3+R1x7uyME8P1KEjFFZMkqV3ddy9MvINCHRE1bcZKydQfR2L20tC/emtdQse5xVJ79iOXk/6o6gk8yngmPsHqmxXsRAOr6DtV0u8dw6KJUDxGdYFltTfwtHDaCOHtWN2gM5HzHkEzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uv0+Z4GGLhVdkcC8hV4NTnju9uw3zzsgjDssKNUCr+Q=;
 b=S33GDxAJGuvOngvYxyHqjqK41gW8kAXb5M7cy7k1kAsXo6VnNqVVvTUd3KgoJT6z8PhvfHDdSk9AwWQ7ZaxyFA03uewsBYp9bgNI6SJ0JRLqUWeQm4AiXorRpMv5iZVsU6F9qbwPrdhTXH3X/NCewEq3m3AFUR3Lmqd8dmOAsF+VmpfEHPX2H+mr9CzjymEugklvr84F4HUZ+FTW6CKIX6EyPegpIDyIcKJtTSsRdhvORLlIoZRtX18oiXSFL7rpEYvjhRDSbkHQLV5tucBv1i92MsXRGtqaa/GDNlXfcMwFuc9RmrcjnTOCtFThlK7Q5G72lqqYxmEIX/ufZ1/gYQ==
Received: from PH8PR05CA0021.namprd05.prod.outlook.com (2603:10b6:510:2cc::9)
 by SA3PR12MB7998.namprd12.prod.outlook.com (2603:10b6:806:320::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 18:45:45 +0000
Received: from PH1PEPF00062F29.namprd02.prod.outlook.com
 (2603:10b6:510:2cc:cafe::76) by PH8PR05CA0021.outlook.office365.com
 (2603:10b6:510:2cc::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Sun, 6
 Dec 2026 18:45:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH1PEPF00062F29.mail.protection.outlook.com (10.167.243.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 18:45:44 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:45:30 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:45:30 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 6 Dec
 2026 10:45:25 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet
	<corbet@lwn.net>, Leon Romanovsky <leon@kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Or Har-Toov
	<ohartoov@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drori <shayd@nvidia.com>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net-next V2 1/2] net/mlx5: Move vNIC diagnostic counters buffer off the stack
Date: Sun, 6 Dec 2026 20:45:08 +0200
Message-ID: <20261206184509.892910-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261206184509.892910-1-tariqt@nvidia.com>
References: <20261206184509.892910-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F29:EE_|SA3PR12MB7998:EE_
X-MS-Office365-Filtering-Correlation-Id: 37c71421-186a-4774-7e0d-08df53c922a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|7416014|23010399003|11063799006|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	siR62p1UnnqR+IJTUzaoLBmDKnxJePrdRnlXBySUV1xCF+bR10OHHo8he7ymnPxXN5ZlFgtWexUOJclq9/w5cycpgiHqgZD3oKoRjnAAHwSdNwrYQlbef4BuR/0nvCAiGt38ft9BnHz+2LAf4VhdSMHU7Q+L51Ulz/fTin0+GTv/jxf8YBLILq2rs+Noco81xu+S5YBn50hR/XeWmoZq89x4RIl+DiL6F05AlhI91bman9UjSNxRrCgJbnvvaUpkJHO+5IYAx0n50V7eTSmdBUK6dKQ5ywRGwZ9Vu5Fa1MnVazw8pP9kyMhoVo7lQ0bQ8DsEb5jhY5p6+jzMtiR1pEiWH0uWKIxy8AaGI2x7CIwpeJjhnPSu6zfQ5Ge3UyN8CLDM36Gdjudzcdv/Ker2PpQKcKsra1Hkj+8CMa7WGJXF7OlidDVNJf9+7tR4rbrhmCgGfYVlWWrw1pXHPZgmVZOQgyVtQJffWtYhEKhqdfcq7eBZck7hV5JDkRqUKiLPSID+ceJE0Neaen15BdeiSmvSZPHTRlQN2zD1tmAHeEuULoOCVvSI03jbLxeUAPyuUhkYA1wO9jKxXCIt+5yBHMIjHGV0hD3FIUFdRmUoWHKzk9UpI/HsIkwtQgppt5H+P9Q45PDJ6FJoGyyzUdJRWUv/5xyLXmzl87oAjs7N3WsB68Kmm3uwTwAVRdLHYc+q/oD67TaDjXtIlgS6FeSqBA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(7416014)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fLKMcpwjUOsbcPzzhVaOYfn9FpreuAzKPA+CR6UCsgX+QadpByimHs7+no7388eId20pWESxGUHDKR0d+5agNflyp/UQj0Hr2BxaK6Qh5x0FgPxTI/GvBGibqfLZAz/c20tyn2hekv+MR4ZBwxsV7CMqD9pQT5uzSRqUU2KBhyIkhKRmJ1x7e+3uLYLEV3SG8zQ1tGB1iycaqk/qMRoMu5+77SfwnUewMcFGU60kwx4CzAT4Y08oDdBA0u61gIoTFs2Qikax55FObZcAWUen682W3bvAlTYLxDrAUXUjDVHRsN4jgLMnecF44xNLeydaVSh40PloRs2580Uho3UivlSgEUo8sVhsxSZm3k11o+olsWZpI6uOZaHLZMwRcZXxQPGVkRPaGdaqku4O7HJQa/RxijqlGkPjBtJLQx5v30qSBacQVQF9qlDEv8KX+Inj
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 18:45:44.3899
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37c71421-186a-4774-7e0d-08df53c922a6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F29.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7998

From: Moshe Shemesh <moshe@nvidia.com>

The QUERY_VNIC_ENV command output buffer is 528 bytes, too large to
keep on the stack of mlx5_reporter_vnic_diagnose_counters(). It is the
largest contributor to the stack frame of this function and leaves
little room for reporting new counters.

Allocate the buffer dynamically instead, reducing the stack usage of
this function by 520 bytes.

Signed-off-by: Moshe Shemesh <moshe@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/diag/reporter_vnic.c   | 47 +++++++++++--------
 .../mellanox/mlx5/core/diag/reporter_vnic.h   |  6 +--
 .../mellanox/mlx5/core/esw/devlink_port.c     |  6 +--
 3 files changed, 32 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c b/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c
index 7cae0c6e5e8a..225ee97a2253 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c
@@ -59,66 +59,74 @@ static void mlx5_reporter_vnic_diagnose_counter_icm(struct mlx5_core_dev *dev,
 	devlink_fmsg_u32_pair_put(fmsg, "icm_consumption", cur_alloc_icm);
 }
 
-void mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
-					  struct devlink_fmsg *fmsg,
-					  u16 vport_num, bool other_vport)
+int mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
+					 struct devlink_fmsg *fmsg,
+					 u16 vport_num, bool other_vport)
 {
 	u32 in[MLX5_ST_SZ_DW(query_vnic_env_in)] = {};
-	struct mlx5_vnic_diag_stats vnic;
+	struct mlx5_vnic_diag_stats *vnic;
+
+	vnic = kzalloc_obj(*vnic);
+	if (!vnic)
+		return -ENOMEM;
 
 	MLX5_SET(query_vnic_env_in, in, opcode, MLX5_CMD_OP_QUERY_VNIC_ENV);
 	MLX5_SET(query_vnic_env_in, in, vport_number, vport_num);
 	MLX5_SET(query_vnic_env_in, in, other_vport, !!other_vport);
 
-	mlx5_cmd_exec_inout(dev, query_vnic_env, in, &vnic.query_vnic_env_out);
+	mlx5_cmd_exec_inout(dev, query_vnic_env, in, &vnic->query_vnic_env_out);
 
 	devlink_fmsg_pair_nest_start(fmsg, "vNIC env counters");
 	devlink_fmsg_obj_nest_start(fmsg);
 
 	if (MLX5_CAP_GEN(dev, vnic_env_queue_counters)) {
 		devlink_fmsg_u32_pair_put(fmsg, "total_error_queues",
-					  VNIC_ENV_GET(&vnic, total_error_queues));
+					  VNIC_ENV_GET(vnic, total_error_queues));
 		devlink_fmsg_u32_pair_put(fmsg, "send_queue_priority_update_flow",
-					  VNIC_ENV_GET(&vnic, send_queue_priority_update_flow));
+					  VNIC_ENV_GET(vnic, send_queue_priority_update_flow));
 	}
 	if (MLX5_CAP_GEN(dev, eq_overrun_count)) {
 		devlink_fmsg_u32_pair_put(fmsg, "comp_eq_overrun",
-					  VNIC_ENV_GET(&vnic, comp_eq_overrun));
+					  VNIC_ENV_GET(vnic, comp_eq_overrun));
 		devlink_fmsg_u32_pair_put(fmsg, "async_eq_overrun",
-					  VNIC_ENV_GET(&vnic, async_eq_overrun));
+					  VNIC_ENV_GET(vnic, async_eq_overrun));
 	}
 	if (MLX5_CAP_GEN(dev, vnic_env_cq_overrun))
 		devlink_fmsg_u32_pair_put(fmsg, "cq_overrun",
-					  VNIC_ENV_GET(&vnic, cq_overrun));
+					  VNIC_ENV_GET(vnic, cq_overrun));
 	if (MLX5_CAP_GEN(dev, invalid_command_count))
 		devlink_fmsg_u32_pair_put(fmsg, "invalid_command",
-					  VNIC_ENV_GET(&vnic, invalid_command));
+					  VNIC_ENV_GET(vnic, invalid_command));
 	if (MLX5_CAP_GEN(dev, quota_exceeded_count))
 		devlink_fmsg_u32_pair_put(fmsg, "quota_exceeded_command",
-					  VNIC_ENV_GET(&vnic, quota_exceeded_command));
+					  VNIC_ENV_GET(vnic, quota_exceeded_command));
 	if (MLX5_CAP_GEN(dev, nic_receive_steering_discard))
 		devlink_fmsg_u64_pair_put(fmsg, "nic_receive_steering_discard",
-					  VNIC_ENV_GET64(&vnic, nic_receive_steering_discard));
+					  VNIC_ENV_GET64(vnic, nic_receive_steering_discard));
 	if (MLX5_CAP_GEN(dev, vnic_env_cnt_steering_fail)) {
 		devlink_fmsg_u64_pair_put(fmsg, "generated_pkt_steering_fail",
-					  VNIC_ENV_GET64(&vnic, generated_pkt_steering_fail));
+					  VNIC_ENV_GET64(vnic, generated_pkt_steering_fail));
 		devlink_fmsg_u64_pair_put(fmsg, "handled_pkt_steering_fail",
-					  VNIC_ENV_GET64(&vnic, handled_pkt_steering_fail));
+					  VNIC_ENV_GET64(vnic, handled_pkt_steering_fail));
 	}
 	if (MLX5_CAP_GEN(dev, nic_cap_reg))
 		mlx5_reporter_vnic_diagnose_counter_icm(dev, fmsg, vport_num, other_vport);
 	if (MLX5_CAP_GEN(dev, vnic_env_cnt_bar_uar_access))
 		devlink_fmsg_u32_pair_put(fmsg, "bar_uar_access",
-					  VNIC_ENV_GET(&vnic, bar_uar_access));
+					  VNIC_ENV_GET(vnic, bar_uar_access));
 	if (MLX5_CAP_GEN(dev, vnic_env_cnt_odp_page_fault)) {
 		devlink_fmsg_u32_pair_put(fmsg, "odp_local_triggered_page_fault",
-					  VNIC_ENV_GET(&vnic, odp_local_triggered_page_fault));
+					  VNIC_ENV_GET(vnic, odp_local_triggered_page_fault));
 		devlink_fmsg_u32_pair_put(fmsg, "odp_remote_triggered_page_fault",
-					  VNIC_ENV_GET(&vnic, odp_remote_triggered_page_fault));
+					  VNIC_ENV_GET(vnic, odp_remote_triggered_page_fault));
 	}
 
 	devlink_fmsg_obj_nest_end(fmsg);
 	devlink_fmsg_pair_nest_end(fmsg);
+
+	kfree(vnic);
+
+	return 0;
 }
 
 static int mlx5_reporter_vnic_diagnose(struct devlink_health_reporter *reporter,
@@ -127,8 +135,7 @@ static int mlx5_reporter_vnic_diagnose(struct devlink_health_reporter *reporter,
 {
 	struct mlx5_core_dev *dev = devlink_health_reporter_priv(reporter);
 
-	mlx5_reporter_vnic_diagnose_counters(dev, fmsg, 0, false);
-	return 0;
+	return mlx5_reporter_vnic_diagnose_counters(dev, fmsg, 0, false);
 }
 
 static const struct devlink_health_reporter_ops mlx5_reporter_vnic_ops = {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.h b/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.h
index fbc31256f7fe..eba87a39e9b1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.h
@@ -9,8 +9,8 @@
 void mlx5_reporter_vnic_create(struct mlx5_core_dev *dev);
 void mlx5_reporter_vnic_destroy(struct mlx5_core_dev *dev);
 
-void mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
-					  struct devlink_fmsg *fmsg,
-					  u16 vport_num, bool other_vport);
+int mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
+					 struct devlink_fmsg *fmsg,
+					 u16 vport_num, bool other_vport);
 
 #endif /* __MLX5_REPORTER_VNIC_H */
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c b/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
index fdc960ea5331..5ee294bab8e6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/devlink_port.c
@@ -13,10 +13,8 @@ mlx5_esw_rep_vnic_reporter_diagnose(struct devlink_health_reporter *reporter,
 {
 	struct mlx5_vport *vport = devlink_health_reporter_priv(reporter);
 
-	mlx5_reporter_vnic_diagnose_counters(vport->dev, fmsg, vport->vport,
-					     true);
-
-	return 0;
+	return mlx5_reporter_vnic_diagnose_counters(vport->dev, fmsg,
+						    vport->vport, true);
 }
 
 static const
-- 
2.44.0

