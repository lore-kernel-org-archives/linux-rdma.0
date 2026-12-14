Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274740;
	b=CfqeG4E/Fd1BunWX28n3kV1wdYOIYpr5PWPJyBWoPRbpM+JC/lHcMgquMnvQsIVL5zzv
	 rgyQ/DmhZ7QBpbXLh8uCL+s6mKw54NfzwhQHgSaZ090i9vtsT260SIdjMRMKht/IK/Wgb
	 w+Jn7bWr7fUuJI0htfmEQqeIMJ2yDx4sF4f3drkQLkgoF6uLB7p6l/5j+sG1NGrcwVlR4
	 eVWLMZ2HtL/Yb2nQUsmsH+xXVv9jgyggwMgkZ5rHkEK1HSlVrKMt2GnHC3YXogKzjBEYN
	 RtiU1pVQLiW+Qq1Dsn1lJVKVNuPqsFCDoui6ZHqU57tb++0KXkB1a17Hj3aVs+aYX4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274740;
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
	bh=7VoDB1zONETlbRtwVKjhuUlmqv8G5wAwSn7eWNQlFoE=;
	b=OGYdvSAFEfzxuLBLA81s6uxenZTPOGBA5jKPCpb4Y5TQTw7bTH4y75XLovDDx/UZHeM0
	 rnwrGX1CTqzj7uko1n72ZX1UVi+sI9mK9+Kt/HNFudMpRZ9QFaUN0ZJajwUeVcc9yM4lD
	 PGxiCeoQLRjEWQtg6IvEXOV1ewJWZaJ0qwC4Mu76Dt46lqOZQEFCr3cUDPUqiagwm/Y4Q
	 sTmGRkUlmU9ONHOymxIl7SBMgBUfzf8RyYXmoi9D9jeQWn/HQZWsHuV0aaZU+bHGu/Io0
	 ThsSS5TBDY5hTbu43e+NebZw07DmwWn1Vx5+dHSnOFiNS6C3TavhMqSVLHHOSpugsug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=f7RUxVI6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.33
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012033.outbound.protection.outlook.com [40.107.209.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4766606A329;
	Mon, 14 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4766606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=f7RUxVI6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sa82RUGpZgY3UlwOhqgrQj1TW4bYGMg4ukW+3w3yyHFUEC8MXPvKGbOoeouqI0pZTuQMuGxyKGuF69ClqNgqAnKrcZkEmm511zJCGIJp4d5twmlZxJgbgJgVr1YPj7EWf5YUhcs2IdLXBGPHwnMNzJTvR/mI/TRjWLLDGE4A4g+WCYkDi/J94J0Wlyhpnyu5DIk38ohNG6YdwM3B6M0NEPvicmYjcIhzynavqZ0wYpNuvbQlHTKZiW3FANWqHsedP7h0TV8j+SNtFx8+prz5HZq/YkqpJqs/QWvEfad1MnwaNeRp0M5f8i7N0zrb/llT0A4m0r04Izvr8BDPP0LROg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7VoDB1zONETlbRtwVKjhuUlmqv8G5wAwSn7eWNQlFoE=;
 b=WZfelHaM9DqE7jMYOFS4JtI9YkJNQT49GA5mjMgc2TvVF8MnmL2LuxUhGjmM13mKSnsbIOtDHNXe3fVUIUyzObFEcXSCNGeipABxrEOWqS4KQO8i7B8JMfEk6t8/Ft4Mq1tQ395FpHv5Ks0ET3FzSnlo0NpDLJOjwD3ulvdh7rpX6pl02w2HNdK49pBgXfYMCxSPrF11RYkKZmmV1BwlwecD54Q71BsLpb8OrGp1CHrCYNl52prz8sqZUm59JOWP+wsLM73Emn387eSuJDHOAyR81zrxOw2KkaSxdVEkXHo5OAqjbLc7laDv7ekwhD8ECxfE2W9uZ6SHDle34C0VPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7VoDB1zONETlbRtwVKjhuUlmqv8G5wAwSn7eWNQlFoE=;
 b=f7RUxVI6tEs3Jsw9x9jiRqV9S7S/EVPHL/9qnAqR7TZ1PcOikmbO/1NkOElr5xUvR2Yy9GKOrOJ/Q2lua/u3F5mLW03OHqjn33mFhCSqTff2biZ984Waak+a/z1zVvfIWpA0H2Q9P5KiYpSN1ZP6+fT5faITTR92CNRCaMh/OGRzTAqDMatVB+67BeQiBllvRsXqif3dAfVbZ54myCBGX+Eptj4WZ3qEWa1ytyMuUrKD0OqxMdtNdc2dkOfF/Vx3Qn18LR0zDxPFrGGK2LKEDectk9a9LrLRjRHNuSjmny74v9PjlrrLD47OOkprFeR2R5SeefO1p1xnZAG8EASisQ==
Received: from CH8P220CA0026.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:25d::16)
 by SA1PR12MB7365.namprd12.prod.outlook.com (2603:10b6:806:2ba::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 18:58:54 +0000
Received: from BN1PEPF00018548.namprd05.prod.outlook.com
 (2603:10b6:610:25d:cafe::76) by CH8P220CA0026.outlook.office365.com
 (2603:10b6:610:25d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 18:58:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN1PEPF00018548.mail.protection.outlook.com (10.167.248.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:58:51 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:22 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:22 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 10:58:18 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 2/4] net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()
Date: Mon, 14 Dec 2026 20:57:36 +0200
Message-ID: <20261214185738.523873-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261214185738.523873-1-tariqt@nvidia.com>
References: <20261214185738.523873-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN1PEPF00018548:EE_|SA1PR12MB7365:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c2eae64-3393-400d-07fe-08df5a144b68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|56012099006|11063799006|6133799003|22082099003|18002099003|261009223027099003|260925021911599003|260925021311599003|260925022911599003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Mt6NzR31mAcApd5OmijelAZLk4n6JwneefgCGKG+BJ8myUgDJzeTvafSk9WWHi5yaRuewKhb4SSbuAyzJjHCUrkJlQ7lv5+bRQLoMSVw20g9D53keTLDET5vI7gRyNB7LPOoR1FGJN5E5c887LyKFenTN2BJM/MzI93oYZgP+r/P174xD9Uz4PqgroNzuDYrmabALKc188T73PNsYZzpvW5N2wU7bKpKbIKWcLQiVWoLCkvFKHg6oYRn93NI0frSjZhIBo9Sdy/VB2FooxTRqitfwkFnnKHrjC2+8pJFEZhEScQKmrZB/0QmTbxwzB+BdI7FSjsKIbaAycH2BFuvgfBB+Xfh2MBL+QIJ1yC2oLCk8NpF0LA4tgSi4oUiV5lnJb96JUE4JSH4QLio/ZIRMrrPHISMu+ot7pGaE+SvOn/FWib9pa3jcLrZL80S3Ljrah+qCk8OaIcQVQnrFusXMTdn3teexUENs/SPRUM5brdFhXxd0uuRp+KxSMWqdlP9D+ida0bCVI01524lRBWn3QW/CrhPlTp5Ls96+pOdZ6jVXry7LNdYWrg4n8rhsuCkg+UY3/P1GRPXZP+4v302qYn2RiJKe8rQhrlVVTTI9+9OJcpavMZvBuCothOMK62vcEpOjzleDsohK1beS7+abjB9h1/StjCCV443nxJCQfcOjoZTwiAk+8D+WbBjOtEoIbbm6AaDHS+v4FVZj3ijqg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261009223027099003)(260925021911599003)(260925021311599003)(260925022911599003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GIadzfnmr8fd1WJGANkuh9g2FNn73EmEgDYLIxOO6/Snq3PZuLg5hTk0JWMjuIR69GKrDcqdaCzE8ucbkDmCPZ41+igoRmKNbUhxlwvnSfp+JEhxc87Fbqqfwpd3qj1dCjaFQ0jbpkyYHnuelRiTqZ613zjMQm4bkT60FSpqQimx0m3817Kcdq6sQG5gGd6ZB+tsmHYByvFGhJCkpdGSIL0qk12/CmFd87z/ShVYmzw6WNgXHaq5jv7kAmFBykrJO/l4J+2lfyGmtzfGErTdAQOrLf5ZBe/rv2lbZJQk76ItPT9pUQaOYt1WTQg/WrhNplvnTIE9baf9TU2lqixWDPEW2CKe1Y1luxe3ZOKebnhOIaeC467O0yaWKCXEWPsAOsxKTUBWNz1l5qB40DcEknobNeMXDuo+KG8KcKxYxqy1NBesYP0B8j4z3bsk0tS/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:58:51.9137
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c2eae64-3393-400d-07fe-08df5a144b68
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF00018548.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7365

From: Shay Drory <shayd@nvidia.com>

The SD group, and with it the SD LAG membership, is set up and torn down
from mlx5e probe and remove. Those can also run from userspace, which
means user can split and re-form the group, and change the LAG, at any
time.

Tie the SD group to the core device lifetime instead: set it up from
mlx5_load() and tear it down from mlx5_unload(). mlx5e only tracks its
own binding, which mlx5_sd_get_adev() still relies on. SD is still
formed only on PFs with eth supported and enabled, but lib/sd.c is now
built regardless of CONFIG_MLX5_CORE_EN, since the core calls it.

An SD init error used to fail only the eth auxiliary device probe. It
now fails mlx5_load(), and with it the RDMA and the other auxiliary
devices of the PF. SD init fails only on a FW command or a memory
allocation error, which the other mlx5_load() steps treat as fatal as
well.

Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/Makefile    |  4 ++--
 .../net/ethernet/mellanox/mlx5/core/en_main.c   | 15 +++------------
 .../net/ethernet/mellanox/mlx5/core/lib/sd.c    |  3 +++
 .../net/ethernet/mellanox/mlx5/core/lib/sd.h    | 17 -----------------
 drivers/net/ethernet/mellanox/mlx5/core/main.c  | 10 ++++++++++
 5 files changed, 18 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/Makefile b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
index a1871259210d..c329188e3b8a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/Makefile
+++ b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
@@ -18,7 +18,7 @@ mlx5_core-y :=	main.o cmd.o debugfs.o fw.o eq.o uar.o pagealloc.o \
 		lib/devcom.o lib/pci_vsc.o lib/dm.o lib/fs_ttc.o diag/fs_tracepoint.o \
 		diag/fw_tracer.o diag/crdump.o devlink.o sh_devlink.o diag/rsc_dump.o \
 		diag/reporter_vnic.o fw_reset.o qos.o lib/tout.o lib/aso.o wc.o fs_pool.o \
-		lib/nv_param.o data_direct.o
+		lib/nv_param.o data_direct.o lib/sd.o
 
 #
 # Netdev basic
@@ -30,7 +30,7 @@ mlx5_core-$(CONFIG_MLX5_CORE_EN) += en/rqt.o en/tir.o en/rss.o en/rx_res.o \
 		en/reporter_tx.o en/reporter_rx.o en/params.o en/xsk/pool.o \
 		en/xsk/setup.o en/xsk/rx.o en/xsk/tx.o en/devlink.o en/ptp.o \
 		en/qos.o en/htb.o en/trap.o en/fs_tt_redirect.o en/selq.o \
-		lib/crypto.o lib/sd.o en/pcie_cong_event.o
+		lib/crypto.o en/pcie_cong_event.o
 
 #
 # Netdev extra
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 213f15d28532..9cb108abffeb 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6934,11 +6934,8 @@ static int mlx5e_resume(struct auxiliary_device *adev)
 	struct mlx5_adev *edev = container_of(adev, struct mlx5_adev, adev);
 	struct mlx5_core_dev *mdev = edev->mdev;
 	struct auxiliary_device *actual_adev;
-	int err;
+	int err = 0;
 
-	err = mlx5_sd_init(mdev);
-	if (err)
-		return err;
 	mlx5_sd_eth_bind(mdev, adev);
 
 	actual_adev = mlx5_sd_get_adev(mdev, adev);
@@ -6985,7 +6982,6 @@ static int mlx5e_suspend(struct auxiliary_device *adev, pm_message_t state)
 		err = _mlx5e_suspend(actual_adev, false);
 
 	mlx5_sd_eth_unbind(mdev);
-	mlx5_sd_cleanup(mdev);
 	if (actual_adev)
 		mlx5_sd_put_adev(actual_adev, adev);
 	return err;
@@ -7080,23 +7076,19 @@ static int mlx5e_probe(struct auxiliary_device *adev,
 	struct auxiliary_device *actual_adev;
 	int err;
 
-	err = mlx5_sd_init(mdev);
-	if (err)
-		return err;
 	mlx5_sd_eth_bind(mdev, adev);
 
 	actual_adev = mlx5_sd_get_adev(mdev, adev);
 	if (actual_adev) {
 		err = _mlx5e_probe(actual_adev);
 		if (err)
-			goto sd_cleanup;
+			goto unbind;
 		mlx5_sd_put_adev(actual_adev, adev);
 	}
 	return 0;
 
-sd_cleanup:
+unbind:
 	mlx5_sd_eth_unbind(mdev);
-	mlx5_sd_cleanup(mdev);
 	if (actual_adev)
 		mlx5_sd_put_adev(actual_adev, adev);
 	return err;
@@ -7151,7 +7143,6 @@ static void mlx5e_remove(struct auxiliary_device *adev)
 		_mlx5e_remove(actual_adev);
 
 	mlx5_sd_eth_unbind(mdev);
-	mlx5_sd_cleanup(mdev);
 	if (actual_adev)
 		mlx5_sd_put_adev(actual_adev, adev);
 }
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
index 39cd0777adb1..37e2a05fac23 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
@@ -252,6 +252,9 @@ static int sd_init(struct mlx5_core_dev *dev)
 	if (!mlx5_core_is_pf(dev))
 		return 0;
 
+	if (!mlx5_core_is_eth_enabled(dev) || !mlx5_eth_supported(dev))
+		return 0;
+
 	err = mlx5_query_nic_vport_sd_group(dev, &sd_group, &group_size);
 	if (err)
 		return err;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h
index 64f36b783c69..fbdb4bd6919d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.h
@@ -25,27 +25,10 @@ void mlx5_sd_put_adev(struct auxiliary_device *actual_adev,
 void mlx5_sd_eth_bind(struct mlx5_core_dev *dev, struct auxiliary_device *adev);
 void mlx5_sd_eth_unbind(struct mlx5_core_dev *dev);
 
-#ifdef CONFIG_MLX5_CORE_EN
 bool mlx5_sd_is_supported(struct mlx5_core_dev *dev);
-#else
-static inline bool mlx5_sd_is_supported(struct mlx5_core_dev *dev)
-{
-	return false;
-}
-#endif
-
 int mlx5_sd_init(struct mlx5_core_dev *dev);
 void mlx5_sd_cleanup(struct mlx5_core_dev *dev);
-
-#ifdef CONFIG_MLX5_CORE_EN
 struct mlx5_devcom_comp_dev *mlx5_sd_get_devcom(struct mlx5_core_dev *dev);
-#else
-static inline struct mlx5_devcom_comp_dev *
-mlx5_sd_get_devcom(struct mlx5_core_dev *dev)
-{
-	return NULL;
-}
-#endif
 
 #ifdef CONFIG_MLX5_ESWITCH
 void mlx5_sd_eswitch_mode_set(struct mlx5_core_dev *dev, u16 mlx5_mode);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index 6e9c4fb2f85d..cc334dba4d6d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -75,6 +75,7 @@
 #include "mlx5_irq.h"
 #include "hwmon.h"
 #include "lag/lag.h"
+#include "lib/sd.h"
 #include "sh_devlink.h"
 
 MODULE_AUTHOR("Eli Cohen <eli@mellanox.com>");
@@ -1331,6 +1332,12 @@ static int mlx5_load(struct mlx5_core_dev *dev)
 		goto err_sriov;
 	}
 
+	err = mlx5_sd_init(dev);
+	if (err) {
+		mlx5_core_err(dev, "SD init failed %d\n", err);
+		goto err_sd;
+	}
+
 	mlx5_sf_dev_table_create(dev);
 
 	err = mlx5_devlink_traps_register(priv_to_devlink(dev));
@@ -1347,6 +1354,8 @@ static int mlx5_load(struct mlx5_core_dev *dev)
 	mlx5_devlink_traps_unregister(priv_to_devlink(dev));
 err_traps_reg:
 	mlx5_sf_dev_table_destroy(dev);
+	mlx5_sd_cleanup(dev);
+err_sd:
 	mlx5_sriov_detach(dev);
 err_sriov:
 	mlx5_lag_remove_mdev(dev);
@@ -1379,6 +1388,7 @@ static void mlx5_unload(struct mlx5_core_dev *dev)
 	mlx5_devlink_traps_unregister(priv_to_devlink(dev));
 	mlx5_vhca_event_stop(dev);
 	mlx5_sf_dev_table_destroy(dev);
+	mlx5_sd_cleanup(dev);
 	mlx5_sriov_detach(dev);
 	mlx5_lag_remove_mdev(dev);
 	mlx5_ec_cleanup(dev);
-- 
2.44.0

