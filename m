Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462086;
	b=NZooIs9p1ii3+5K8Ad/PRMQjhcIa74vMU4rkIDz6p0/6jQHrqaw7RRDxwxFEyVJtdMjJ
	 SK8/z7Nu1Nb1ALYHIooIW4wJAz1BJdVwYEr9Sw+0y+S6INoPzRAcLhmAY8MESLBsrFA8D
	 FisoA6cL9YSNj9MlJmuAWdQFCYe69Jo+V947jLqj5uEIliseTqEsOIgzQmp/7YxAeepnO
	 rEDYGZ7N+uEeeMAf/UT46p3/fngXHVF5KQCk6p4yMvAu7SlQGrjCNhgq96bhh27sxGbrw
	 Xlr8pMTj8CJ3sQR+9UnFRmxJcuvjoSBN7uTqqP8z9L1476C8fE70FuWGwXWpCVl+QJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462086;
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
	bh=LUEvyJY6w6FdzMPRtSJ2V7mVoFLGNYO3kezsSYeBFFw=;
	b=gkYi3J4MFShrRLo4kcfgAWSXNyhJLGDoWRhTTmPsgwGUafIsgEdnvcGSd8NMDOk0r8af
	 WIzbGyX5VlfyyzlGNChVzxEKL64FgTktOUBMKPwahWbCTQfjKzBicREKV357lDE1zObLr
	 CpYIDF+3tZNzvTDGYiJciXsw51sFMMqssswrkZmCtn6F3VNYMsdjF7J9TTRyETjUep9xO
	 b1PM7GLrXO4q9/+INGgU8VeYEqNf5HnsPMQXqGA6jQx2neUpK8Xy3jvELwVpDDRVNvn0z
	 2BmMbGtS71ESGGICn0MMyUlWfGkbu3PC28vr6GhBxOFr0S2uIEjTDRQczIWx8Z3JQsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=djwY39Q4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.44
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011044.outbound.protection.outlook.com [52.101.57.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B45606A31F;
	Mon, 28 Dec 2026 12:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=djwY39Q4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OuwMUiKqLlZv392QmbOaILUkdwRo94dXE7kRp8JRDq9cxtPQaWD2eyheMv69xUgC/C6cNyKOvQoyCs4EODkF0z5foNw/+AKGhOmAYgDHNibDKRiscMfzAY9/XMc00xlItzubZMeXl+xpH5YDEBQ5TBW621+mB9vUzzB7rIKtEoLQR5t9+kREKXSsIa+DGBhtVlcoeHkhNjjxGLUPVRAeSacLpTxeIqNi9Guw+3N8F+hcWUxLw02xMwltonQcVFsfSLeIWHOvj8iNmbIWfnRa/CtOiIkN6j0o3FMCyRtDHkPfeBLFNGqHoYdGwgOpsCe/+n2tMrSBfy1NGS7kSVO0KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LUEvyJY6w6FdzMPRtSJ2V7mVoFLGNYO3kezsSYeBFFw=;
 b=d4/ZH3ToF8uJ1+aD99muvbP5fEZpt16wcYFW8mTuRSU1l5eb48Icez1ML6nupus8yGiB41C4MqUb0UGvt/L9fM7wlqNsoZLcBkPtrRNhCQ3NdKvbEgT3eGFgzd0RDIrnzrqPYv8MG4JIpA0Lt/E6bRE3P6FodMj3XlEIecY60o0j/flCIaVGNHmdNF9Qd3GoZBpbPvOtYzm2Z2RsK1jojPDhPbEDslo9JvVe0wNvkysoOsBn39wLqBmmz6AyqJ810/dC8zEmueC9ZgiYXibWANRlP0Rdkj+0K6i5g/o70A2n76aK2zjPyIdsKeyuMLY88toD56cv5GnqWq6L2pzlOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LUEvyJY6w6FdzMPRtSJ2V7mVoFLGNYO3kezsSYeBFFw=;
 b=djwY39Q4M62Ep+ukItcftgUR5PD0kMQ51/T1m9Rb8cnAwfAyNRyHMh8iXLaML1JkXLrYGyfF5tqUORV5kMVlsmWHGi3WnKuFRWw4JhEMgeuHx7VLqyH9tbyA819mNNZWycjYZG1GXybOs7Eg0/GlBJ83Vy99uwrjS3s0OoVxn3VMVqV4QNsYPlPCSy3LewBmrJun55NCatmZmIEXZEuTjoIAAvZbnp0WL9Z1T91J2CTaKw2yK2xrPe87kP+JISp8txlu45k5tjhYa7oadKBH1eSnYXfM9yPlAt+mTV6k29dDYLFqfyJyhuF0xvve0kos3cMwExh6efH2doPY1A4xXg==
Received: from CH5P223CA0017.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::13)
 by IA3PR12MB117221.namprd12.prod.outlook.com (2603:10b6:208:716::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:48:02 +0000
Received: from DM3PEPF000265C4.namprd03.prod.outlook.com
 (2603:10b6:610:1f3:cafe::81) by CH5P223CA0017.outlook.office365.com
 (2603:10b6:610:1f3::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:48:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DM3PEPF000265C4.mail.protection.outlook.com (10.167.23.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:48:01 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:47:48 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:47:48 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:47:41 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alexei Starovoitov <ast@kernel.org>, Aya Levin <ayal@nvidia.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	<bpf@vger.kernel.org>, Carolina Jubran <cjubran@nvidia.com>, Daniel Borkmann
	<daniel@iogearbox.net>, Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman
	<gal@nvidia.com>, Jesper Dangaard Brouer <hawk@kernel.org>, Joe Damato
	<joe@dama.to>, John Fastabend <john.fastabend@gmail.com>, Leon Romanovsky
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, "Nabil S. Alramli" <dev@nalramli.com>, Nimrod Oren
	<noren@nvidia.com>, Rahul Rameshbabu <rrameshbabu@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shahar Shitrit <shshitrit@nvidia.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net 0/2] net/mlx5e: Fix the error flow of opening the XSK queues
Date: Mon, 28 Dec 2026 14:47:29 +0200
Message-ID: <20261228124731.1138185-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C4:EE_|IA3PR12MB117221:EE_
X-MS-Office365-Filtering-Correlation-Id: 76cdd5f2-6ab5-43d9-abdb-08df64e0ceee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|18002099003|10067099003|261021121427099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	8QiPCx24sEuRuMtU1/2TiW8RsdBx6xnYMztsKT/oqeAPbN/vhVUJIJO2AonoC6aNHYmFcPTtTuiAFgzBpJLL5GQRqt7JvEK1796F4xfx0cU8/6cZaBAC+TK37hbgg1UMedWa0f6gcm5/qi8NDAKN5zTqzQIn+NFAHwDJ4PL9iDcUPd48fBXiTMhjykUsiUjHInhy2rM/Ggcqg1PPqYJIvdzx+80zvmdizKI9DqQrZrCUg9Fq67sATzr19BFQvZ354l3CRUm/KKz7RPfGOC4JpjVjcjQDHazhP8M66TtY0nsmS1mX/fI3Koo0kff2CB7FYz7sttOUk208rdqdjuKuBFwz3NDmogpjCLtxWO7D+Gr9dnbsAL7lkL5UmrSZtCByA32+28DcZE7z3PK60Lloi00jD3PAYF8O/dsdqyw/Roqiin9zv5flU4x6S3489UJNhEA9TeaANfNjTaPuvgOtf1ZORzPaDtgElhbm3zzMWmpvGyrstiEZQQAgETavCdQszT0Th1iists9fK50OnY/QusWVf9FWK/Sec2twbJXzoru5wqEepgg5saPwcaDQbxaVTQYYdUvT/Zjm+JH41JZXiq2LrCnaBUnYUmgxL/sbhVeaYUp0rtjYAaOGB6UL3EZlGgChjESEChrEq8W7eZhYMnIGkCpgDrFtosdUrFEUzxSAuzNbOZ1tQgKn8qQZkUBJq3dNTnaKs1TmKZjGUJcVg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	H5nPK2rZP+5s21DV1KNFU2ZWbBhsDJqeoDyPsHbcQPJelFI4nbyarzHKvGd4up6zDBgJKiRfBLopVazNlmHKJKKdtAPCN51gn8py0mkFuB9ojvEv+rgX3dq09bRpwBeDn4IWZJWQerAekCOozRbpe7vEPKlV/G5wGJ/yHm36g3Q+lza/i4OhsbNGhOzbneAykKwk54nKV+DiK8lIypfBHJ8OcRKRwo8HdNEDurfUOXBa4Fje3g3IH69dstMZEFU9jFfzza868VQZVodwyKGPK44sSGLxQk4avu3S+8rp7kmprlNEmrKBSZ/7X72zWJsFrKGGsJv3E2FzJpb8g+XYssgo/QzjeKuOCe/Urk0ntlcOGXb4JUbKwsPlcwa1pRhDXBo1/HAoUZfbwyOweoCXbtuj7EFyVWg8KnEg20ASBKbQ03RrUIqtIhhJPujbGng3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:48:01.5384
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76cdd5f2-6ab5-43d9-abdb-08df64e0ceee
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C4.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB117221


Hi,

This series fixes two bugs in the error flow of opening the XSK queues
of a channel. An XSK pool can be enabled on an open channel, so the
channel stays open after such a failure, and the next enable on the same
queue runs on what the failed one left behind.

Patch 1 unregisters the xdp_rxq_info of an RQ when mlx5e_alloc_rq()
fails. Nothing unregisters it on this path today, and the next enable on
the same queue triggers the warning "Missing unregister, handled but fix
driver". It was found by an AI code review.

Patch 2 zeroes the XSK RQ and SQ structs when mlx5e_open_xsk() fails, as
mlx5e_close_xsk() does. Today the RQ struct keeps the pointer to its
freed DIM object, and the next enable on the same queue uses it: KASAN
reports a slab-use-after-free in net_dim() and a double-free in
mlx5e_free_rq(). It was found by the failure injection below.

The zeroing of patch 2 also clears the xdp_rxq_info of the XSK RQ.
Patch 1 still unregisters it explicitly, in the common RQ error path.

Both bugs were reproduced on ConnectX-7 by injecting allocation failures
(fail-nth) into the bind() of an AF_XDP zero-copy socket, for patch 1
with adaptive RX coalescing off. Failed binds that were followed by the
report on the next bind:

  Patch  Report                        Without the patch  With the patch
  1      "Missing unregister" warning  16 of 16           0 of 12
  2      KASAN reports                 66 of 66           0 of 271


Regards,
Tariq

Tariq Toukan (2):
  net/mlx5e: Unregister the XDP RXQ info when the RQ allocation fails
  net/mlx5e: XSK, Zero the queue structs when the open fails

 drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c | 2 ++
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c      | 1 +
 2 files changed, 3 insertions(+)


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.44.0

