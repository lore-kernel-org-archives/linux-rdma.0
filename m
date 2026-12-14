Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274729;
	b=FYt3IhreQAuDco0HnfB3OjepzJsT+ApPQ/7BoJ77K4GG79huFVcpl8r08ld/f0MUZNmA
	 huwUVOaCYaLhkpTQqErzcdW44HiLWyMIL7vsIVlf6bqEuyCJbDFKAToG3eXIgsnIqFHp3
	 2JHaqT/EclLh/TZCjU75bGa9nVuP1h2Xu3crPyF4fGQB+czL564kpY178khOoOiKdzawO
	 EL6O1/PXtgGLXvie9n0051AOQQTABh+SLVLeOj0FeKj8Lnz4LGFuvPlbGwYHYxiOtFqdo
	 b4DT4gFPG88P1NsAj4K+0KFq54wM/TVJBpbXWeErHXI9XUHLeQWHaAGlvKe4YmIbNSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274729;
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
	bh=Mm3wIOXKYrRzp+nDNXA6RRUDCI0Gdyeh4lNBCWYhnHs=;
	b=s7pJg55zl+veSIyKgMpQMBOm/SQ2CrdrNO5gTg+JgkW9ie+T04IfJ/cS6NKkQHTReU9l
	 kv7X6ACAyO41K8msgy1j8H+55+5jgjn23TelXGzYl+YxFbogKcgbHKq/pvoCCT+jJNkfJ
	 4gO2shzKwqITyKH/5OchSBbpYH1BV5wj523ohO3uScxs8cM6/sfb0tzLxA1zy3XTxX1XS
	 6LObqx7a9pF0RWJoH8uyKAAaC7g2C2xw08oE81HckC5BH9qU37zF9DeubvBuXVUCGW5M+
	 EzYvQs7kGDvyAE6jOyjgHlbu+7v4S36N57Jw5ryhgv8tbo9c7qFTZ66B0tvLKtpSPtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=edZIk7z6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.49
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013049.outbound.protection.outlook.com [40.93.201.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEDE606A339;
	Mon, 14 Dec 2026 18:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEDE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=edZIk7z6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yARiSsehVgnmqdVytjUO4DEiho/rrX8pHho03xuKFwuCANBr1Q8LysYaXz4nFuMzqqIUUMlNKaJ/X/fVOx7fF40i0qHvYr2PLCD8ixiBaz7n93zzfLxlt86HP4Dq0RHqALsn4dV3ncjjFHzUKtBzDKxC7ClwR3d6293u32aXxw0cwAAeNMICoi45pNF7Iw6HGd8Ssbz9XsWN2qCwxwTK+moPAwCpdKMTW15oOqEx7hawrH1KwZW0JMmuqZBfvyXyWRvN9gaPhamVDlY6fYGFxUusduI2hiyrMCjqCi/jOLtLctXkpsrkY+tN7WwngcmvTMbMcrl+252ism3cOyLMEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mm3wIOXKYrRzp+nDNXA6RRUDCI0Gdyeh4lNBCWYhnHs=;
 b=CDNUxfTnRxZIlLqqnTlEyZ2ae4//J5xmFYFw4rRG7z+4ohaWLFmqZygL5o882NpyfAmbIk2BBkAppcyF/JX0wlfUzutZUaeqGZUaVzOPM6Bhvouay9IphIrp8xsty+d+B3ZYdUVbHPSI5mKVO8fDWsMff6CmcqabDxbsoG2QOfKEUEsbSko9grPMaNex4/gdzFdMqDSZ5Qq5hQnXwnNooFfrMzRMBmrkfAv8wDTBCSlWVNvbt4TeApZQRHwhb9JvERq2ftYzMPhITleqzSri8DR6P/Vkkdo651khed/8pjN+vldwP0DU7Q5GK8qOJ5Q96Xz/WLr3cedwDvpU/dYWrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mm3wIOXKYrRzp+nDNXA6RRUDCI0Gdyeh4lNBCWYhnHs=;
 b=edZIk7z6OvBpLj484T5g+R8VDsLH7OGAiYdreABysGwEj2V9RqMfXzz98ZqA+v4IoR3W/5QA8j1cK6IJzO5nR5gcqDINILxlB/VLi+WMQPHHSxwj+jYMqxdSaJTYqUatUtQ6J+qhl+zaNPPGl9eVTvNShpdC2HOEwMxSj6mGpPS4qc5edKNFiRtdy7QcqgIiNHTg4CyC6B1BavH7t0VUC0Q/Q4KOyAhI/BKzz5njdw61TI4TOurA9KgrbgDegj46Asj2bk+OqK2Lof69oDqjDEgGvg4fWpwBAQrgxQCTLyl1jX9T6Rs4A21m/xguQdeGIcXwJKmZzVMs6KV1cD+wng==
Received: from CH5P223CA0022.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::12)
 by SA1PR12MB7197.namprd12.prod.outlook.com (2603:10b6:806:2bd::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 18:58:43 +0000
Received: from BL2PEPF000352D1.namprd02.prod.outlook.com
 (2603:10b6:610:1f3:cafe::a1) by CH5P223CA0022.outlook.office365.com
 (2603:10b6:610:1f3::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 18:58:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL2PEPF000352D1.mail.protection.outlook.com (10.167.249.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:58:42 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:13 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:13 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 10:58:09 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 0/4] net/mlx5: SD, fix the vport metadata of SD devices
Date: Mon, 14 Dec 2026 20:57:34 +0200
Message-ID: <20261214185738.523873-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D1:EE_|SA1PR12MB7197:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d2c1a6c-fb88-49b8-baa4-08df5a1445ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|261009223027099003|18002099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ppEqfBRHdiYAGBqgM7yAvjROnXRE/vC+IKNAgqyeWIGBYy3hL9+gf9JnfLGPpcTLlODy6v7LaOelQOsZbYDzcSo74GlyxYAhaw1qwejU9WjWkwsecEZ+/CODVij+0LL9I1AqORQbfsaFaQJRs6UK6C7IHgvAnx32YY0vO48xugd7KJQ8fQjKx0am3kZE6CusBXC7y0rsrzyuNv323d4k9slhWrwWv9PDcx26mp4Rmgt8u0Z0oFCHoWK2U4KL8782UtRg2+Q8nLNPkicd8Wq838wW77OBkH5D7VqF8cjd/mFIXn4NCFKvoKkzPAVSX1+bLoSyxZLJVKgg+E/Z+huPLhOtD+opTGinsLI8RfzKXDBPYhSvnZS1qk/GfHhytNKgjAZsCXrgv3Y2t3zhrfmbHmy7//MTFj347HgbrpvkaBCFhG9mbv4Yc1caNGhaAq3zRAf7EP4ChL1gU0/xJ8VoemVSfB5alokStixFxsiBK5eBhIgdmxnOh5pHjFN1sLNLPVSvMalG0b0qj2UTEnFrAHhnlBXu7YQI/9aSThv0fFpntklM5MWsDFYH/B6CPqC9NjAAzCANJ8dmNkD/GjfBTnjaGRvYeEp/T2uwHugzIuInePXy4UWN6cW7gLBNe/oENr30XxAe/G9xjkdMgku7dugujiC6n1Mx9WoNJ/qqxJa3+kpiVe0+mKLAIIzIxag035xO9HXkv0fUfF1ccMMr3g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(18002099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ujwuAn6f18hTTWKctfwAODbRYs//9su4/PqS9pFQbf4Y5Z1RtBEY3r2g0gCDbYsjHjieT55BHdJxfEYB6IFUUg7AeuOmCgt0tzr51h5N3Jz4icESkyo/GNi8PpyPfiMu5ujxNF3OMTu7uA5b1EW51sv5KOQQWIptpqkmUz1NHMnU6lR751rC9X7zi95SMnILS1MeO2R28RBUGE77lOLTo4XsZLU3GKuZcADaaAPz7SI6LLI8xFqSU2vhYtzAqDSgMDwxtZR9Z/qjnt4yV8F0xugigs5LNZnkTB95fpIWQwtxS8MDIhFzG6ppFU3m+LhSVe7WagPMdlCpRcxgI4B8vXae5a4VAlC868XxD41jBVx82nDrWcv4M5wEABGMXkyvIW85KfLhH93+4ibJjkPSB17o2SevKe77QAvoGyUDtvmIiUw7i0OMJl1xIiC3z1E1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:58:42.5205
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d2c1a6c-fb88-49b8-baa4-08df5a1445ce
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352D1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7197

Hi,

The vport metadata of an E-switch vport encodes the pf_num of its
device. mlx5_sd_pf_num_get() derives a Socket-Direct (SD) device's
pf_num from its position in the SD group, which is known only once the
group is ready, and reading it requires holding the SD devcom for
write. So esw_offloads_enable() defers the vport metadata of SD devices
to the SD shared FDB activation. This has two problems:
- If the SD primary moves to switchdev while a secondary is still in
  legacy, the shared FDB isn't created and the metadata isn't
  allocated. Setting the uplink up then programs the send-to-vport rule
  with metadata 0, and traffic is dropped.
- The pf_num strides mix. Non-SD devices use their dev_index as is. On
  BlueField-4 Socket-Direct with HIDE_SECOND_PORT, port 1 has a two-PF
  SD group and port 2 a single PF, so the SD secondary and the single PF
  both get pf_num 1. Once MPESW shares one FDB, vports of both devices
  get identical metadata.

This series by Shay sets the SD group up from mlx5_load(), before the
E-switch can move to switchdev, and makes the SD pf_num valid from SD
registration on. The vport metadata of SD devices is then allocated in
esw_offloads_enable(), like that of any other device.

SD group lifetime (patches 1-2)
  1. Track the eth binding and the eth auxiliary device per device, so
     mlx5_sd_get_adev() no longer relies on SD readiness meaning every
     member's eth is bound.
  2. Set up and tear down the SD group from mlx5_load()/mlx5_unload()
     instead of the mlx5e probe/remove.

SD vport metadata (patches 3-4)
  3. Derive the SD pf_num from a devcom index, valid from SD
     registration and read without a lock. Give a single-PF SD group the
     SD stride too, so its pf_num doesn't collide with the SD devices'.
  4. Allocate the vport metadata of SD devices on E-switch enable.

Behavior changes:
  - The SD group no longer follows binding of the eth auxiliary device;
    it lives from load to unload.
  - A failure of mlx5_sd_init() now fails mlx5_load() instead of the eth
    probe.

Regards,
Tariq

Shay Drory (4):
  net/mlx5: SD, track the eth binding and adev per device
  net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()
  net/mlx5: SD, derive pf_num from the SD devcom index
  net/mlx5: SD, allocate vport metadata on E-switch enable

 .../net/ethernet/mellanox/mlx5/core/Makefile  |   4 +-
 .../net/ethernet/mellanox/mlx5/core/en_main.c |  28 ++---
 .../net/ethernet/mellanox/mlx5/core/eswitch.h |   1 -
 .../mellanox/mlx5/core/eswitch_offloads.c     |  78 +-----------
 .../ethernet/mellanox/mlx5/core/lib/devcom.c  |  19 +++
 .../ethernet/mellanox/mlx5/core/lib/devcom.h  |   1 +
 .../net/ethernet/mellanox/mlx5/core/lib/sd.c  | 116 +++++++++++-------
 .../net/ethernet/mellanox/mlx5/core/lib/sd.h  |  22 +---
 .../net/ethernet/mellanox/mlx5/core/main.c    |  10 ++
 include/linux/mlx5/driver.h                   |   1 +
 10 files changed, 126 insertions(+), 154 deletions(-)


base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
-- 
2.44.0

