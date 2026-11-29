Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951667;
	b=2zvJ0VlIQLtLnbj+Bf1XvJNLLz/P3vtQdQeS6W7z/BPPbzkQkAYLykMknWH9vPCZskoZ
	 FkV8/KH363dssvudSW6QjBJnCxmPgH7o+uR2JqbpxALohr3sT42lE2pnfQsIswRAsaURR
	 X+nIAZlJoDlY+7A5ZKJlCkpcw+PQg7Um8h6KEXEa6yAkMXLutKVTphnG0Y3cWyWmlzgul
	 8gshiVT37qij4S+9/xc6FvG36MesrByNhgYRIrgakHbGWZ3F2eb+Nq7H/1quqEb1Sa59S
	 olnItVYZklBWMdDI/EkDgsmqeaFGCkOusLSM9vm5MuzqD66w+ZIn+Evn5G8CAptGlTw==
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
	bh=0d/CS1kJOZQFppkMPKlZ33cOEzlQt4zz/MlyIns5M30=;
	b=vwSg5N58K4BaJvaAnh2fN+YCGtUGdUCAlfyvZ/IiZtcX+XYY6ruVnJOwr9uTwLeqEk4m
	 I8HkW5/XMvSb1JwPmFTTrB1mZvwRejfCGKksjFSHFEtkIz/SoMe735pIVzskqSkTiOxB+
	 5V+GaKwOP6hrZO4iF/bJPyp9ZAPTvZ1M98uw1HeVceJHttO2iP3inuw0/Ku+ynkRvIY9D
	 UE/th1fjZTRyDbhGwYyz5SbwjnX9SyjQXFypomuxD1VZc63QoA1uc9vr+3T9UKXJz7GEe
	 qYUoi0ePsOwhHzvQuzVK0T85I3yN5RnXg/xHHwl5ZkjedIDwiSFBy8GPSLm+PgNc62Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SznD5+Tj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68991606A323;
	Sun, 29 Nov 2026 11:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68991606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SznD5+Tj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rfsgIt/Q9Fl2Yv4aLsQnroakWOQWrTRPG3nMFH1EyR9DCG9FEzf7Xix/7tQHDeWM5xfgyzQ3oU/9/2EkVjljiNGi44kS0BgHpw7E8glRO+hZU8xZTB4BW2u3uxkO5u5qtaDKmz2s+c73NxlXXGdxgpzLQV8fhO+azcLWSSeRUDrfRLvNoPHFu9PUOoO/GljKmQ+gD4iGGYnKwKtjahDnLiEDSaoPixjGzyXbMWTIJEp1tjO0RIcDKvtU5KmrYlLHadtO5D9Uv5n3rXPnFdd7EFvdH7UrUgIYr2hafMp8XFfrKxRD3RkRvErprz67nCfjJnlRQzJj1T6y0uUgCLvAuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0d/CS1kJOZQFppkMPKlZ33cOEzlQt4zz/MlyIns5M30=;
 b=h/fb8r7tdlX3S78A4aahJj4uyWVqI7DKV1wRwxSKZlTeYqoPmOQXWmoVds9GA/3kPU/yI6m/+AfqaQGXY/V+fVP+tltFnCstCPQnzQeHcy5yDyQ8X9LUrvNPvnWtzLeZ2YsO21jEK+Xn37iUH/Fs5EAvnOjYibjhbBQCTprdJFo9bspNueLLzupg2CTocEaGU432ozkYSyB2HoP4S0rQHHuI3mWxUqR1QwmGd86RaJiQxzK4XQJ/Db1EK2nlpVywEyFgY1HqV7vJME7Jx/oMh2sEO85PmJU/cJlNthomEZ3/0zix/WHtsagmB/tarAj52MxCP0PhQ5hpHt+dJr86JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0d/CS1kJOZQFppkMPKlZ33cOEzlQt4zz/MlyIns5M30=;
 b=SznD5+Tj9drwcXrKSCStInUSctCbw30r+2BwWXdIsEdfLeSTAccyyljbejphWSwMsg4DyV0ZbpYWdzOToIPZGtb8+aYf9uH/K/DXSftq9FrMm/fHM8C0SUQ4xez5PYEH8Z7UZw4FZQgiWkBZ+ZEtI5tlsZzMI9pcDfKWrWPTogVuEVszGyjIn3kFhDOSXzBqZT+dhwnws5WIPjDQIoMdnAuN/5Wkao7nO96gD1XDuQsr+1V7s1fyMqVQo8iLOEpgeEwKcB6VqKrTeDUw/hpRJFnw89N32wvqlpcvmT+1EhiMSsmKNPiYs3+voj77GWzmTmwzuO0CIYsNTdJMYqtRVg==
Received: from BN9PR03CA0750.namprd03.prod.outlook.com (2603:10b6:408:110::35)
 by SJ2PR12MB8784.namprd12.prod.outlook.com (2603:10b6:a03:4d0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 11:27:43 +0000
Received: from BL6PEPF0006C3DD.namprd02.prod.outlook.com
 (2603:10b6:408:110:cafe::64) by BN9PR03CA0750.outlook.office365.com
 (2603:10b6:408:110::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 11:27:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BL6PEPF0006C3DD.mail.protection.outlook.com (10.167.249.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 11:27:42 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 03:27:32 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 03:27:32 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 03:27:28 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drori
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 2/2] net/mlx5: Use a single EQ notifier for core events
Date: Sun, 29 Nov 2026 13:27:06 +0200
Message-ID: <20261129112706.1797994-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DD:EE_|SJ2PR12MB8784:EE_
X-MS-Office365-Filtering-Correlation-Id: b4ce4e7b-4cd6-477b-ffa6-08df4e0bc89f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	2hyiw1FhHgYa59QKRHjbV9G+B4t9DY2D4AyT/lw0c+9Y240Bed0zGfcpsFuYXk/swkefYeTbQjCWgCoyVwt1Uvtj0tTlKtfWHPK547dDpMnqjnyBk6Mr1MZsLsfJMsZYbReqBigRWWu47kCwCKzjyROYAEfyRYiHxawBppns3d8zXlybzEINejt5GeEUDXySqx6KxDk8zt8jf2r8kmFUdX9a0RhDx5iQOyR0dJvQUVfsWXI4Ut2aLEIP4y2lLwkx4toJEreviZQGNwkk+4mvf0C2nbNI7GUY6O7MOtMWkZkQG60Kj8cBB+4HCsC6nU08TcgSie4KqigeiqBbAjuYLrP1QIqika1/UQ+s6h5jzP+w4eDVndMp8NFqhcl684J81tK2op2Xa7bzUv65vmOzPAmJkU50V8gwztUmr/XVK1pm8MaI/SnLsKKtrVQ9hG/XwnJhBsPOw1f8FTryU6r/iC8caoL4gQimGZkHFhsgY0SQtnADRbnXyi3QK2vF3Ef1PK3UJokGDOAPkNjXJIeBjeQGiRAqXQGJILUOh+RTOYYO5tfXxB0kj1SZ1WVonk9S9nX4TrgQ3DOnPBTpE6hHhPWcG62k/wDNwat+nWsvoeathmKayD2YVbbSeHpp6Uq3N+zI8WUEd4FAJHvH0sXGyGLTmrJJGM9UOS9z2vGn8XtGKE0FhNeoprJzsadgeuQPfovfNUEzFyf/aRyNhBk8Og==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hYksmfnnzyrM7NaU+0LoNG66W4jCdYXoX4vi+3lWuVWNyP/LBod0PVDeHjS9mk/a5o7EkSWeJMBW5yrc0Yc8KL1Ng5xELTIUvfZLLnf5iqqLuygyZhpXMhpK97dJAX/MdKOP1Jg09TteVoHa4q+gb/aMfh2NYq2pJHMT5mouNg0PdGKPb7LHJE6txExPPvhIc7iBMRityXGzIUyXZQZdFAzMX3FdKhCKp5IHpeAQucDUNnyieaLaWuFbtjDKDbyhA6hMZ/G/LJQQu4U66XnTLxhR0k+q2HwSdj49+4lSUhKWuMWoy1yr8s86RvA3PND2r8qaWe2BnPma1knDI4NjH0p0C4ETSkMaWoixRcsKZQKkOyFuBG/5HgQvc1c/6YYTVjoENLzQVif8SaeVUQiYzsg4k4MnjzDKmq6/zEI5mNOLs9PUPJWqAnGijZqtLbGk
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 11:27:42.5830
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b4ce4e7b-4cd6-477b-ffa6-08df4e0bc89f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8784

From: Carolina Jubran <cjubran@nvidia.com>

mlx5_events_start() registers 18 EQ notifiers, one per event type
handled by the core, and mlx5_events_stop() unregisters them one by
one. Each unregister waits for an RCU grace period, which adds
significant latency to device teardown.

Register a single NOTIFY_ANY notifier and dispatch the events by type,
so mlx5_events_stop() waits for one grace period instead of 18.

Measurements of "rmmod mlx5_ib mlx5_dpll mlx5_fwctl mlx5_core", with
rcu_expedited=0, two PFs, 72 channels per PF and with the IRQ notifier
optimization already applied:

Before: 4.287 s
After:  3.878 s

Signed-off-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/events.c  | 78 ++++++++++---------
 1 file changed, 42 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/events.c b/drivers/net/ethernet/mellanox/mlx5/core/events.c
index 4d7f35b96876..56c06edd6770 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/events.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/events.c
@@ -27,36 +27,10 @@ static int pcie_core(struct notifier_block *, unsigned long, void *);
 /* handler which forwards the event to events->fw_nh, driver notifiers */
 static int forward_event(struct notifier_block *, unsigned long, void *);
 
-static struct mlx5_nb events_nbs_ref[] = {
-	/* Events to be processed by mlx5_core */
-	{.nb.notifier_call = any_notifier,  .event_type = MLX5_EVENT_TYPE_NOTIFY_ANY },
-	{.nb.notifier_call = temp_warn,     .event_type = MLX5_EVENT_TYPE_TEMP_WARN_EVENT },
-	{.nb.notifier_call = port_module,   .event_type = MLX5_EVENT_TYPE_PORT_MODULE_EVENT },
-	{.nb.notifier_call = pcie_core,     .event_type = MLX5_EVENT_TYPE_GENERAL_EVENT },
-
-	/* Events to be forwarded (as is) to mlx5 core interfaces (mlx5e/mlx5_ib) */
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_PORT_CHANGE },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_GENERAL_EVENT },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_OBJECT_CHANGE },
-	/* QP/WQ resource events to forward */
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_DCT_DRAINED },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_PATH_MIG },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_COMM_EST },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_SQ_DRAINED },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_SRQ_LAST_WQE },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_WQ_CATAS_ERROR },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_PATH_MIG_FAILED },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_WQ_INVAL_REQ_ERROR },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_WQ_ACCESS_ERROR },
-	/* SRQ events */
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_SRQ_CATAS_ERROR },
-	{.nb.notifier_call = forward_event,   .event_type = MLX5_EVENT_TYPE_SRQ_RQ_LIMIT },
-};
-
 struct mlx5_events {
 	struct mlx5_core_dev *dev;
 	struct workqueue_struct *wq;
-	struct mlx5_event_nb  notifiers[ARRAY_SIZE(events_nbs_ref)];
+	struct mlx5_event_nb notifier;
 	/* driver notifier chain for fw events */
 	struct atomic_notifier_head fw_nh;
 	/* port module events stats */
@@ -372,6 +346,42 @@ static int forward_event(struct notifier_block *nb, unsigned long event, void *d
 	return NOTIFY_OK;
 }
 
+/* Dispatch internal events through a single EQ notifier. */
+static int mlx5_event_dispatch(struct notifier_block *nb, unsigned long type,
+			       void *data)
+{
+	switch (type) {
+	case MLX5_EVENT_TYPE_TEMP_WARN_EVENT:
+		temp_warn(nb, type, data);
+		break;
+	case MLX5_EVENT_TYPE_PORT_MODULE_EVENT:
+		port_module(nb, type, data);
+		break;
+	case MLX5_EVENT_TYPE_GENERAL_EVENT:
+		pcie_core(nb, type, data);
+		fallthrough;
+	case MLX5_EVENT_TYPE_COMM_EST:
+	case MLX5_EVENT_TYPE_DCT_DRAINED:
+	case MLX5_EVENT_TYPE_OBJECT_CHANGE:
+	case MLX5_EVENT_TYPE_PATH_MIG:
+	case MLX5_EVENT_TYPE_PATH_MIG_FAILED:
+	case MLX5_EVENT_TYPE_PORT_CHANGE:
+	case MLX5_EVENT_TYPE_SQ_DRAINED:
+	case MLX5_EVENT_TYPE_SRQ_CATAS_ERROR:
+	case MLX5_EVENT_TYPE_SRQ_LAST_WQE:
+	case MLX5_EVENT_TYPE_SRQ_RQ_LIMIT:
+	case MLX5_EVENT_TYPE_WQ_ACCESS_ERROR:
+	case MLX5_EVENT_TYPE_WQ_CATAS_ERROR:
+	case MLX5_EVENT_TYPE_WQ_INVAL_REQ_ERROR:
+		forward_event(nb, type, data);
+		break;
+	default:
+		break;
+	}
+
+	return any_notifier(nb, type, data);
+}
+
 int mlx5_events_init(struct mlx5_core_dev *dev)
 {
 	struct mlx5_events *events = kzalloc_obj(*events);
@@ -402,22 +412,18 @@ void mlx5_events_cleanup(struct mlx5_core_dev *dev)
 void mlx5_events_start(struct mlx5_core_dev *dev)
 {
 	struct mlx5_events *events = dev->priv.events;
-	int i;
 
-	for (i = 0; i < ARRAY_SIZE(events_nbs_ref); i++) {
-		events->notifiers[i].nb  = events_nbs_ref[i];
-		events->notifiers[i].ctx = events;
-		mlx5_eq_notifier_register(dev, &events->notifiers[i].nb);
-	}
+	events->notifier.nb.nb.notifier_call = mlx5_event_dispatch;
+	events->notifier.nb.event_type = MLX5_EVENT_TYPE_NOTIFY_ANY;
+	events->notifier.ctx = events;
+	mlx5_eq_notifier_register(dev, &events->notifier.nb);
 }
 
 void mlx5_events_stop(struct mlx5_core_dev *dev)
 {
 	struct mlx5_events *events = dev->priv.events;
-	int i;
 
-	for (i = ARRAY_SIZE(events_nbs_ref) - 1; i >= 0 ; i--)
-		mlx5_eq_notifier_unregister(dev, &events->notifiers[i].nb);
+	mlx5_eq_notifier_unregister(dev, &events->notifier.nb);
 	flush_workqueue(events->wq);
 }
 
-- 
2.44.0

