Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274747;
	b=1uyb96Nhh1l8hWRXGfkNZLsG6vC2tG0/ts9kjxQnQ73xxQGaz5yieoUdkIt7Z+LM+6Jx
	 5pQ9VDUYSgl6+fUOBr/aXwT9PhPIKdfi3DW80W4O4Z5AhDHcm/xQmrWGrpGiq1zY9E9II
	 1jZnSenQZ+k73/f8Q58bJjPkpsr2LU8lPeiLpC45pqeujfvhpMhNUjfGT56jt1UG3XVp8
	 UqCD8LjWC/4lyPKdG4Vif178Nbg/4D2vF16Y+xqyDGqGmuzAmyaJMZhKrGkslDle7z8Jx
	 dCRfUJq6Eu3R75nlm73SGdbIt96IODiraERnl8zfXJY6lJRc52YygLoWt2S9SFwyzrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274747;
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
	bh=UrqT8hI7N2jupFcOEcmSIvpZ0II29KyxofYo+Kklz4E=;
	b=BwiO60XTpR+Erj8ym/r/5B8k6HUtTuzcYg15NI573+92sMsEBlRn5VspE1UZfyZ/MjXq
	 kLAi8PY1/Rar/rpeERzJwKhohj5Riuhf233D7KXs9WZdfHekzPxerilMq79JJ1D3j6h27
	 leIGwJx+cenTFJkMND4Ow5oRcwZi/tJRmNLw1KZJpx/1dGPx0qMje+OUk60qpa2kysrd/
	 H5/RqofxNeKP7e5ThB2Q7pFT2mGEiVKWYHiWkZLHVl4ML0JD6CFiKFONKYx3pulWrJF8s
	 JCcc+D/hBwISG3aPKPxJAO+VdVpksq5Ipv3ldFXNdVW/wzv+aZ+hhGx58g+4giIPpqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VuFmT9nI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.61
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012061.outbound.protection.outlook.com [40.93.195.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF841606A31D;
	Mon, 14 Dec 2026 18:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF841606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VuFmT9nI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OltV6NKEv5UbkMxZCwGSSWKUAASDm/QuywOpGJ2POZZ+zCzRWtEqVnkV+RLT74h3LGVa1G5LZqvBgkhI5/NgYaAiB0zHQDtKS0/dnXKYGt9SQCEfbGy+0m2ZeP1bzMIFBa4VucCkFTrhzkf110Mq5FlgjQTHleE+3YTtB2QsAL/GmdyOjs74sD0UalkaRSKen5Bn+wuxKuTl4W1P5b+47Hv8p8qYjqqLNC3qhCfNsaJKFmva5JFOKuA58/xiunrsKbQ+f4G+ceQUM8qyY8S2seBe2DUTybKTFzDZZzBKZWBoUUAXBGy5vwmQ7nJNA1z8fN2y2ygrdrUJ+qyPWC2FSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UrqT8hI7N2jupFcOEcmSIvpZ0II29KyxofYo+Kklz4E=;
 b=gKu54R2pDPyWNHl1JdDvIz92sn4IEuUtuBKFD8fjNubAYWlm2yEjnInND6ohG7r9lmmAz7fHbp0VQ9f0xAx38BUdUItqWo8A03rC4idrYlK0/KOLycn4ZhnsnERPofHQv6IR6kzDxp/D53//fI0b0mIO2pwTdT2fnw+nYZ4nfMnup1Kff3W1ZQpMfrCsme3z1cyYgCqk7Ywsz+WIphQv5s4KQo5XFAi2d6xB4KuPT/qjgzG7urc438DeiLaLjpCHz96mxWWvecUI2gPH3qFHhMTn+TfiAjFHiWOm+t7E5sz9UEGqEe1ar/xdMFf+NLh/OTClwi9EKS+umU23BD7LRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UrqT8hI7N2jupFcOEcmSIvpZ0II29KyxofYo+Kklz4E=;
 b=VuFmT9nIrzA9NOjNZd92HxgIu0EJWyYDO1ESLUhr0C7ZeJ2CX6tuXE6E4lezfzCYhTHryMKMc1ZUPxvmO7GY/YcdlrfGEuFuwzEGb5smhSZSG15WU1U537GYOS6FhuakNqXgtSYB8+MtYquvWAl4TBzp6lr7IrkbjS/eMJz2ftNbfz0HffOPhJFaxST+Sf3W4XdyBYFpT9d4R5j1w8E5MyULmF90kwJ+FxkKFJGwWvnXwO7z0luEF8upG1dpZrlb3z9vZ1yt47AV98loh28sHoIU56z58yXWjtUqOHnPLLcHOlRhGJZ3Dc3Jr5R+BZFVCwkQsdpXUaiNxUmnbxWwcw==
Received: from BN1PR13CA0023.namprd13.prod.outlook.com (2603:10b6:408:e2::28)
 by SJ2PR12MB8062.namprd12.prod.outlook.com (2603:10b6:a03:4c8::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Mon, 14 Dec
 2026 18:59:01 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:408:e2:cafe::35) by BN1PR13CA0023.outlook.office365.com
 (2603:10b6:408:e2::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Mon, 14
 Dec 2026 18:59:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:59:00 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:31 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:30 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 10:58:27 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 4/4] net/mlx5: SD, allocate vport metadata on E-switch enable
Date: Mon, 14 Dec 2026 20:57:38 +0200
Message-ID: <20261214185738.523873-5-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|SJ2PR12MB8062:EE_
X-MS-Office365-Filtering-Correlation-Id: 220c5147-b34f-48a3-b607-08df5a14506c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|10067099003|11063799006|56012099006|261026121527099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|261021123027099003|261028144727099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	7m9ogSMT5glMROKbsmxbjsp1GVDmUXSdmcMN9jYT9ujHF0ZZsbEPn4wnPVzQALLmrfTmp7u1ffShATs2C8rl9SSYZNwBJv+tZa45jbrKuxdPR2pGnoMP+Cm1BXD6DDe88WOgyRtaxF1i/PeBg2v33rBS3rPdf2jvCZHtFLguUCO9Aef4RpWYX3W0T4wxSm11bV18stuqwQmXwwKZHRKvG64w+vkhyg3BhMESek7/szhDZnur3b5V7txtBW8hyXsQUlvO8iVtG6d6Rwj/Xwr93SVA5XSfl8R8KzrNmq/f0tkaF25J3SkL5f5QIeonCwxYjRscsOBceXbnLsKEQBMxfQn+a/nfFkIpFV7EzF6LPQHg+BEqStArGZ0DDw9qA97W5pnA8uEI6GsHRDvREfDKMgXLkL+zQKv1LrQcBHt6zRil3vSwD73QHIsHPOyV2wKz/Gf8RcMQNAxtF+OJ6KdZ6ZtY758hYGlihNQjEkyIWY9qcLKv5PyQ7lnTrNEpgPoSOPgnEMV3uLNJ+TO51n9a63EowQU7krmdx63OKAHLL7nMU8VWLOihlLh9E7J8Sp+j9rVp4nWIY1K0KSh1xXyBtAk7GRCbL9O39OW1J6MYzmbERJHW3zcu+b5VdE14+4ZCtec6+VTSgKDrU7IfeWIhKDWYrsk4ES+Y9pw9GK3YpAzS0RHHgn36fzu56ayVJmwWl9qVwYzVDhViPoDQC1r8NQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(10067099003)(11063799006)(56012099006)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9Q3aDtS/iHCvkpJC+iVronc09wXYEkOrFVqlD6RMLejxy9fU15PvMQ6bnBLxU5cj6knBD3rlsWDG/mQnGUf/8aDb5as77nHUnhLjiUDYPjGUL/RxnvOTKb4RZWTDPTnsKePE8goUiaPp5WyZHWZj3BGbOHYkweFwBqxSFvh/mG3lLpqg1HMb1pSBrc3tzcc/TwasbnTRFd57/31SVToy3bM2F9frVe1mqBG7prPJzEWt1+bDs4Sf1gteHlTU88+okQuG4cpSwIJadJPIrDorCu6RYcUfSEFGDo5r3L3BaVw7BwWyjpPh4D/uaGYimOM/wA55CTBTH0+WgTLa3b8PzoMCVG+qBF3B7a+69kufFnJIcwq5D439FiQmveJPo5YbHZkR6uH5XUv5uBSNe4WNxxKCiUOh/feRsn74IG8qyKSpDifC+XKwNG9Z22vIHNzY
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:59:00.3362
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 220c5147-b34f-48a3-b607-08df5a14506c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8062

From: Shay Drory <shayd@nvidia.com>

SD vport metadata init is deferred from esw_offloads_enable() to SD
shared FDB activation, as pf_num used to require a ready SD group. If
the SD primary moves to switchdev while the secondary is still in
legacy, shared FDB is not created and metadata is not allocated.
Setting the uplink up at that point programs the send-to-vport rule
with metadata 0, and traffic is dropped.

pf_num is now valid from SD registration, which mlx5_load() does
before the E-switch can move to switchdev. Drop the deferral, and
allocate and release the metadata of SD devices in esw_offloads_enable()
and esw_offloads_disable(), like any other device.

Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/eswitch.h |  1 -
 .../mellanox/mlx5/core/eswitch_offloads.c     | 78 +------------------
 .../net/ethernet/mellanox/mlx5/core/lib/sd.c  | 16 ----
 3 files changed, 3 insertions(+), 92 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
index bcf053b0a38d..91643f26c70e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
@@ -445,7 +445,6 @@ struct mlx5_eswitch {
 
 void esw_offloads_disable(struct mlx5_eswitch *esw);
 int esw_offloads_enable(struct mlx5_eswitch *esw);
-int mlx5_esw_offloads_init_deferred_metadata(struct mlx5_eswitch *esw);
 void esw_offloads_cleanup(struct mlx5_eswitch *esw);
 int esw_offloads_init(struct mlx5_eswitch *esw);
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
index 22a8ddb64426..fc9b03a08ee0 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
@@ -3856,73 +3856,6 @@ static int esw_offloads_metadata_init(struct mlx5_eswitch *esw)
 	return err;
 }
 
-/* Deferred metadata init for SD devices: allocate vport metadata and
- * refresh the ingress ACL for every vport whose ACL was created with
- * metadata=0 in esw_create_offloads_acl_tables() / esw_vport_setup().
- *
- * No Rep is loaded at this point ==> no Rep net-dev exists, so no need
- * to take rtnl lock.
- *
- * Safe to call multiple times - subsequent calls are no-ops.
- */
-int mlx5_esw_offloads_init_deferred_metadata(struct mlx5_eswitch *esw)
-{
-	struct mlx5_vport *manager, *vport;
-	unsigned long i;
-	int err;
-
-	if (!mlx5_eswitch_vport_match_metadata_enabled(esw))
-		return 0;
-
-	manager = mlx5_eswitch_get_vport(esw, esw->manager_vport);
-	if (IS_ERR(manager))
-		return PTR_ERR(manager);
-
-	/* Sanity check: skip if metadata was already initialized */
-	if (manager->default_metadata)
-		return 0;
-
-	err = esw_offloads_metadata_init(esw);
-	if (err)
-		return err;
-
-	mutex_lock(&esw->state_lock);
-	/* Manager vport doesn't have a rep/netdev loaded but its ingress ACL
-	 * was programmed with metadata=0 - refresh it explicitly.
-	 */
-	err = mlx5_esw_acl_ingress_vport_metadata_update(esw,
-							 esw->manager_vport,
-							 0);
-	if (err)
-		goto err_acl;
-
-	/* UPLINK is never marked enabled but its ACL is programmed in
-	 * esw_create_offloads_acl_tables(); refresh it explicitly.
-	 */
-	err = mlx5_esw_acl_ingress_vport_metadata_update(esw, MLX5_VPORT_UPLINK,
-							 0);
-	if (err)
-		goto err_acl;
-
-	mlx5_esw_for_each_vport(esw, i, vport) {
-		if (!vport || !vport->enabled)
-			continue;
-		err = mlx5_esw_acl_ingress_vport_metadata_update(esw,
-								 vport->vport,
-								 0);
-		if (err)
-			goto err_acl;
-	}
-
-	mutex_unlock(&esw->state_lock);
-	return 0;
-
-err_acl:
-	esw_offloads_metadata_uninit(esw);
-	mutex_unlock(&esw->state_lock);
-	return err;
-}
-
 int
 esw_vport_create_offloads_acl_tables(struct mlx5_eswitch *esw,
 				     struct mlx5_vport *vport)
@@ -4288,14 +4221,9 @@ int esw_offloads_enable(struct mlx5_eswitch *esw)
 	if (err)
 		goto err_roce;
 
-	/* SD devices defer metadata init until SD is ready and
-	 * mlx5_sd_pf_num_get() can return the correct pf_num.
-	 */
-	if (!mlx5_get_sd(esw->dev)) {
-		err = esw_offloads_metadata_init(esw);
-		if (err)
-			goto err_metadata;
-	}
+	err = esw_offloads_metadata_init(esw);
+	if (err)
+		goto err_metadata;
 
 	err = esw_set_passing_vport_metadata(esw, true);
 	if (err)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
index 76424cb767d1..5ec2e9479100 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
@@ -1037,7 +1037,6 @@ static bool mlx5_sd_all_paired(struct mlx5_core_dev *primary)
 static void mlx5_sd_activate_shared_fdb(struct mlx5_core_dev *primary)
 {
 	struct mlx5_sd *sd = mlx5_get_sd(primary);
-	struct mlx5_core_dev *pos;
 	struct mlx5_lag *ldev;
 	struct lag_fn *fn;
 	int err;
@@ -1070,21 +1069,6 @@ static void mlx5_sd_activate_shared_fdb(struct mlx5_core_dev *primary)
 		goto unlock;
 	}
 
-	/* Initialize vport metadata for all group devices. This is deferred
-	 * from esw_offloads_enable() because mlx5_sd_pf_num_get() requires
-	 * the SD group to be ready.
-	 */
-	mlx5_sd_for_each_dev(i, primary, pos) {
-		struct mlx5_eswitch *esw = pos->priv.eswitch;
-
-		err = mlx5_esw_offloads_init_deferred_metadata(esw);
-		if (err) {
-			sd_warn(primary, "Failed to init metadata for %s: %d\n",
-				dev_name(pos->device), err);
-			goto unlock;
-		}
-	}
-
 	err = mlx5_lag_shared_fdb_create(ldev, NULL, 0, sd->group_id);
 	if (err)
 		sd_warn(primary, "Failed to create shared FDB: %d\n", err);
-- 
2.44.0

