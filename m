Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845837;
	b=WBRT2Vaa9Q7azi3XnTk/XLzMsYxiviWvrJUIwp0CDH1c9s9XiJVtFpmzrQVQNrTQYq9+
	 H5LRCiu0bSns9Ftyj7vxAXj5MJOWSjsETytzw986kaMiJHEZegKLDkMGjJyBC5Cpu5rPP
	 PGE2AJHmz917Jl8gMG9vlKJ0sDKLdPq8XGNjkIuWFkyavaVYRxVyknMaLiEKNa4NfvQP6
	 OsDac/ka0CtG3GcVixFt2wP+DYZ8GQosfwYpBrlKstZA97cp/kSmGY6HNKAVbc0MCViUb
	 ZHw+dInGroUlcOhZ9XQduwhoN2UAkLu6HJgnwTKMNoVm7Ap7jD1QmaZ9gKITfLJsQGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845837;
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
	bh=d6Mw1p60DC9JmO4iw50C56ugi1kUJIfOwmUUXjYx+v0=;
	b=uenoLinEHJ4Sp1qyPqUYnNbTm1FfIlZC1/wC13j3Rl1JKpHiagcdKrYTbuWMHUbH50/+
	 pw+5PG15+s4iQy4Vcp20UOf2elfQCvADT+yKq8Vs7bSq3SAws1C/2eFyFUVd/T5t9wn4H
	 5m1JNKzXr1P5cywMRoZBvJpv2Hl8Eau9TluL+UMwOr8XYnL0u8ZybvwRh7iOoFTFbSGaH
	 VPTsinb8fUH19TnE8Wg2wS1c1xK8EmA3aaTb4jgC8PX89MTcuk/Wy0y6pY/1l/+SHN513
	 qYbyQCHwa84oAld5Hih940K/VeynztLI55XBr4JpRzqVGUfoqSgulDyaP6U1VIb037g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AVuVzM4e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.2
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012002.outbound.protection.outlook.com [40.93.195.2])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B0B606A31A;
	Mon, 21 Dec 2026 09:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AVuVzM4e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QKww8XEfnfIkK6YZswpuKOlQgGY8mWVdDxSdmP9cOCxPypI/NynQE5FAtu+02IGcy3n5HW/vgQrz9k5M8NrYVZxIO19fXx050fgzx6MZjJT76tM3mRl+fr5eJsgVntGC7l1D2x1VO/dWcoDtqx/Wb97/E2olTFWmOD3QmQ8yZ2u5DeAF+zupSyjFs1MMWxXCWyAZR0BKuxZc+Ue9wE7zLtQzxBgdzRQXvi1COX+onq3mU+e30R9A3F6fOEWWWwiG7NtaaYqzRRWFkrSPI+evD+9KnhZdeGlHbOb5W788LVSDTdU6yUNtkaes9FraX6e2kqHcO5729kUHIfhw5zFXpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d6Mw1p60DC9JmO4iw50C56ugi1kUJIfOwmUUXjYx+v0=;
 b=MZVleyzCixOx3HpSEcdrnavVe6O5Lff+5jrHDtO0sNHTiIKHhqTcUsrEqByCBIVQUY2AN+Ya9ZFwxLcgArf9FHMrEKuByfZ+z9yfFGpsM+ldTpSZ7NDdBiT1VzKk6kcOO2AUMT2IWl5J4I9km1KZQ+IIme2ctJBUwKUlhtzkaPIO3hzN1LjLM4kYstAohsGxRYEjK1MkVyjcWY3M+/NXqQY2RTqGrfNTaxt1xR3vKdGH8HFRbqP7XwtVyPwwhkJZ43ORw0aGR8yIQPxAonyWLJK101h5S9VaEB3Wk5PB1QWkoq0EoRY65kVgAvOY+aWnsI4uUzJ8hAYmT+W0qe1Fwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6Mw1p60DC9JmO4iw50C56ugi1kUJIfOwmUUXjYx+v0=;
 b=AVuVzM4ehuLSBXe6K5+5FsKK7Crphh4eursyfgsejE0FyBAg21+bmsht4n1F8bYlntOr4azuriRpuRPb/1GpfTCh6TrC//EZarZmuoO7hvH5uWDtZPEzGPEtYU1pdG5+sAv+bHeIdBCmcAH8D+AOhdNwc/8dpuHMxASWvrpRfwHQCnNkDAxa2kACcyCzzGalIBj0WAqo5QJCvl+KFJDFJb5ZXW9/685ue4MF8Lc6u4FO1aW8uTeCVC8FEh8+4ZlQu7vIW9iwQSjGRG2wyGWhF0C80HZS04RQhukaIZS1qLZLZavBTN6LNuB+ng3ASWGmJZerfZbgtEdaktGYdCGo7A==
Received: from CY5PR15CA0123.namprd15.prod.outlook.com (2603:10b6:930:68::14)
 by CY5PR12MB6036.namprd12.prod.outlook.com (2603:10b6:930:2c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:37:13 +0000
Received: from CY5PEPF00000E86.namprd05.prod.outlook.com (2603:10b6:930:68::4)
 by CY5PR15CA0123.outlook.office365.com (2603:10b6:930:68::14) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Mon, 21 Dec 2026 09:37:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY5PEPF00000E86.mail.protection.outlook.com (10.167.247.186) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:37:13 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 01:36:59 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 01:36:57 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 21
 Dec 2026 01:36:52 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alex Lazar <alazar@nvidia.com>, Elliot Edmunds <eedmunds@nvidia.com>, "Gal
 Pressman" <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Maher Sanalla <msanalla@nvidia.com>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net V2] net/mlx5e: Fix shared buffer size underflow
Date: Mon, 21 Dec 2026 11:36:46 +0200
Message-ID: <20261221093646.3176788-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E86:EE_|CY5PR12MB6036:EE_
X-MS-Office365-Filtering-Correlation-Id: a7522a67-0a2f-43f6-68ab-08df5f45fe30
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|13003099007|18002099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DjZRVMEwWagzesJCUgff8fn1t0eeLNrU7FkUOy3FWvRRy0imC+8C52iMmOO0HuT9zl6UB5KLMt9Y8ZGSKcQHjuqi8hyqc6IJ6+LHY80/cjH/KoRoDnIaaNllCLsTZSGKiPJ5zy2fUcdT2gDzfNGuF2eHulRM2b1n8ALx0inQ4YPAPW5qiScz9q7z16JerKAtPxnrIQmmfa9v4Eq/ouxpeHkjfW1AQkiUUYMj02kL3nhFfIxHLXgrZT7HhqVMEkTBUak73VrOYfsqJUI8by5b+wrpvPHOMnxu2Swk4gprNh1hNgQLUkkQGZILskJkFKTOkPEnOkoWjr/86zpSY+S7fMq0mfXn0kcZDLM0PCl6Fze/EAnAlyhMBlEYECt2cBRYCjfQmd5H9nUhJHbrR3UP7t3NT7Hiogo9lyU6EBKpvK0IAl2/vvUIc3+alZtoL69iYdD7yYTblgnr7JeFc8kYlNoydLkfHUji4NdwtjJ+Q03Nk7iYr2Lk6/hMqQvUQIWlmqJXiCG9qe8S6quaprkhDhmp+Zpi7nvNmG2KuFcZhNaiddoXcgEn1jySxJy89sY/jCBuqiVhy5UJm/Jnsc/NKZzxhhC7B5zpOMTeRxaQJl1c6VrIylcLO9PMZiNZCP/yTJSYvjDDCBGmLOFTgqsDUMvngbnu2DpwYZc3dGAJrd4I0WQmKVbf15oW6pE2NaAw3xB3RJ4iLdkRu24PWI3qgA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(13003099007)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6yZP3bu/aag4woW/inllqb+y2EeUc+zKqYoeZxDefayOuBzHp8vOjAB1xVcmeyP24PES9d41N6u1hjnFn0dbJVsmmA8RfhwJCDk8gka4izhwTvMqKqPibZx8Jzegl1jWNzeULjK9pIinljOQWU166o5EWauPsnW9tYN9H3Q3mKgUUsga2ADKsPAr7015YpbFczmqQI1aWkMrAIU8kL7kSu784Dh1LuUFgY27llF2SmK03rm7GpRiz/yfX2sHUUy0CsMmu8KJ7f7LlPRw1XyZ0oHPyPf1ethwkx4PFN3LBgt40YMPp52Kfz8Bmv3/y8nrSFy4NRgUP5cKIFh57n0zSE9ZUuM7d8Jl4GIwfOGghew+4/tEAgFKSJrW+iyenYM1WRFJ7cp2MX7Q014q7GaA/AevWebjBCAJy7GJK1hQdjuC0+RqswsC3cNmORkL4RNF
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:37:13.0874
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7522a67-0a2f-43f6-68ab-08df5f45fe30
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E86.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6036

From: Elliot Edmunds <eedmunds@nvidia.com>

port_update_shared_buffer() computes shared_buffer_size as a u32.
When the new headroom exceeds the current headroom plus both pools,
it wraps, passes the "< 4" check, and the wrapped split is written
to SBPR. mlnx_qos exits 0 with the pools reading 32709/32748 cells.

Refuse such a request before SBPR and PBMC are written.

A request that also changes the priority to buffer mapping may
already have updated SBCM before this check. That is older than this
fix, the existing spare buffer check behaves the same way, and it
will be addressed separately.

Fixes: a440030d8946 ("net/mlx5e: Update shared buffer along with device buffer changes")
Signed-off-by: Elliot Edmunds <eedmunds@nvidia.com>
Reviewed-by: Maher Sanalla <msanalla@nvidia.com>
Reviewed-by: Alex Lazar <alazar@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

V2:
- Commit message updated.

V1:
https://lore.kernel.org/all/20261202131331.3445566-1-tariqt@nvidia.com/

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
index 4720523813b9..622ea8d9b12a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
@@ -264,7 +264,7 @@ static int port_update_shared_buffer(struct mlx5_core_dev *mdev,
 			    lossless_ipool.size;
 	shared_buffer_size = total_buffer_size - new_headroom_size;
 
-	if (shared_buffer_size < 4) {
+	if (new_headroom_size > total_buffer_size || shared_buffer_size < 4) {
 		pr_err("Requested port buffer is too large, not enough space left for shared buffer\n");
 		return -EINVAL;
 	}

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

