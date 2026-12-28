Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462102;
	b=NN7uVNQ7693imy5yCJfn3E6yj9DN+sV5l2RJmB2Ve61HwRz4GxdPstp69u6ALudGt6jR
	 vOOs+M6Jvhnsx8cZFIsY/upyl6gUST050+RyOuelYK0vHWJy/mqDHL+GsKONGt17JtUka
	 E5qA+OwFpOfEwIkvuHOc7gQGMK3n9JoaItqteykZhu07LkmjOfFg2xJl9iSdtNqfMrX59
	 KvgqpYPaWKYwPrOBIXNjV4d8GG2Bl5uNlEpBUEo1OFRHR9/9OkPaXETMcOjs1YrlMAxdU
	 PiS+HzPdOlHDjCoU1NGkfrVXIFrerRIygL8B3KCfJjIAOte5MLkPF4/8TTWC96aEQ+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462102;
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
	bh=1Sks0t14/GX14Dqr+YMaXVQyTegpI50f8tll9SYI6S0=;
	b=f7sjBO0doDloCjtrB2GUUqD4AV2MfX7cgyVMyVV2YIEbBf04q7DlqPabw30WBFWfHEvh
	 l0QQftg0C9p4JxvhYr3XQsjBKVYKgabfmSIqFyb1KhbmkKXk0vycG6uOmM9wkjfN2FTXq
	 G1HMqF6oS4Qr3gBV0ZNs7/NAhUsTKhaINbtVT0OKB3XuXknztVcyS32aq2Z5VII3aRVIv
	 NfGaiqC8hWwsQJfydef1QhfbIW79BU8ep0cZx1gdfi4uS0AgL1ZwhvhQl5wowFBCDllC0
	 m9c2RGr0/3eIaMajR8f0gKx5aAk2nclPrIMGswpj4IqYK/+3wPCsQoHbjivc4ed9Tyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kj52DaCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.27
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013027.outbound.protection.outlook.com [40.93.201.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254F7606A68B;
	Mon, 28 Dec 2026 12:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254F7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kj52DaCk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sabx/8wERudxULcUodz9O33NA1YEAoaE08J41qsCdLgXjOZ7MCJAOa7K7/0MPDd0oE9ERj2vuobmaT5dhrGhwX70HPLPq29hWvMADRgV+0nXA0kKgx/s4o+pZaUOPcqXV7EQnTv2nOmJqpRQ88xTHjCzEdPLcccqq61YjhWqkKp5ycuCWH0gijMmMrB5Jc30M2zey/4RtdG57aZpMJl31+JXBPtXGMO01ZyHMukXDM0aoa5h1naPbIOTBl2SCcY4ayc77Enjf016+3H4HZ2+/fX51IGm190qxd0jyuWQyNaaB/o0mn4eLvuhnkPvCm3sLpM5S/615ijSQdsmRmI5Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Sks0t14/GX14Dqr+YMaXVQyTegpI50f8tll9SYI6S0=;
 b=HxprpV+D6YTTg47b7DyJj44+DCZOOmmsbzPraPfXXlJo0G1bXtscX4oHCWKp+LwyUTilN8DsW53NusZya9/W7pSNXD0fhjgFA6BVV3Y1EmmKmmq34mSHPjg1KJ9i5jhxB/fuCCIjT6DXdBc8evn4HsZ8szHmb1581A/MJBTtovzAWPf6mwVKkyS+lCj+6WBtzPmOZ8y7uP7PCQhAtWbQAsezwOJqAUMmJu86G26SJbb+UqJM5BaB4DuK478egmCJJRPTtb1mrDcNBtcsUhX/Qq9ZgvWrpYwepc6HTCSXQtk3238SFy3Ou6UvkbMJbYwxYMryusUj/ohL+SIlGUnt7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Sks0t14/GX14Dqr+YMaXVQyTegpI50f8tll9SYI6S0=;
 b=kj52DaCkia63i7j7iFr2Dcby2MYjQAXi0mBzDybRrtqJPwukBDyAH7ds/+8eSKyau7dUIIdGCrU7EXgW/vfRollrqGIBE7O7+UTpL8wGcPqo1v6c3XAxKdPOUcVLZFT6Ovka6BgilzmOVJ3rI2y4CzZv+Sw0HY6PU7clAi+6EjimluyJjX+mTaDA2BDgjvxvQkrc1knNSW1cj1zFcwp8Y7mICZh5b5sHPdMKLEhGr4hMsvj+Kz6sV6oT/oMIbNY1/63CfMgTS+ubfKcjxp+aHIw7bRzF6bJEaiwuqA4jgr3ANh2eCC8M36VXesOKI1e5mgZmGAUPo7vTPvRvlAT47w==
Received: from CH0P223CA0028.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::25)
 by MN6PR12MB8591.namprd12.prod.outlook.com (2603:10b6:208:471::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:48:14 +0000
Received: from CH2PEPF00016D48.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::6a) by CH0P223CA0028.outlook.office365.com
 (2603:10b6:610:116::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:48:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF00016D48.mail.protection.outlook.com (10.167.244.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:48:13 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:48:03 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:48:02 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:47:55 -0800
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
Subject: [PATCH net 2/2] net/mlx5e: XSK, Zero the queue structs when the open fails
Date: Mon, 28 Dec 2026 14:47:31 +0200
Message-ID: <20261228124731.1138185-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261228124731.1138185-1-tariqt@nvidia.com>
References: <20261228124731.1138185-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D48:EE_|MN6PR12MB8591:EE_
X-MS-Office365-Filtering-Correlation-Id: 30588055-fab9-44e6-0972-08df64e0d652
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	25I3Qn/l9BGHMleBDUNFGJbjy/dUzv6odhDntafRvIgj51q93nUiVaOIrq5Tl+/D0QtO0m2Z3DnnS0MhTS4ezWPbI8myqjKgrUERW0vz/7IWGgBBnzyFAGdveVWzhNZrv/EcI5lZyLGUL1/ZdE5ofHdbQ1xPnDcBsIOK6RL7o4bvPEKrUsTwVLKdyaF5TvFrsFPpsyGQFK/lSwbUXhVslLSG9aFeCXEUcDklgKGGwBmCkCckQeDTWfvwD+ckCs/B0DzYX0WqR3Elzr2uBxyb2g0sIF+yUv5iE7HJCfIACzY+C1qjCjHqUiiM36k9+CbMqBm5fwYp3vTBjsUYuBZSnqZclqXQ/cOobqTbd0OD8ZPCJ03dOCgcurl7ESCW7MreNNyGrWJLlLkpL621J1GnxoIgGyRhsDgLHN3EUK06xRGX9xmuXu88JGL0ialWwbVylIbJF57/bwS0cRtPm5Ot+TGU9zNTp6RIfGMapXDTV2jRLKtR6NmeQzJRLir1eWOOhK9b62a255uuEnljE3vZQmKEKOL9ggmfUDB3edbjNFn+s0feduKfBGk2iOQFm6yFHYpjHRCowcT154tcFj6ifjFqv26+vn7bWl97TxcCK76Ul/56znpMdgyKD7dqI09fElJMTgXpOVOuKT6RIvyjYTSKFzMHITO/Q2op5lecV0gYSA52ZLf7In3WtEuQf+59ZeBsanGnpKe9wgbpMViv9A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rvS/iIo4PtXc3f7mmg5jG1w3fEhFDKEyP0gLP3Vp8LxZKqCoE2mkBRBbjTPROLe9+/lammvXSXLDnnHdzesxJ+kQW0ZFw4a4LPicg4rPpsnebHSZZ5zEMxxgla1DWuYhtmiFuUNDv2SJ5Ue+PlkH8UulFdl8673+kyEch/ozLq9OS7D13EVE/wAoH6e+ar02y0RWyDgJH2Y3BAz780N/t06w8VsA1TDvNEvX+w83gmdJicn4FUOFvWJSLZN+WaDXa62a43f/DTaBMfZ/PuL33XNxI04BU8jAfQuX3UUiaD2J09eQ6QkXqP/BT6STgq5z/uIms51Pw/IsYstoDHRlVUjnOMLqObuQArcgw21sdX2xRvEow/EmDq8St2QFsfVexQBxjM0RWtLuFDc+30oy0SCqoNY1h+WwDDMSAxHyig0aPEltxHnCCBeGPGUdUSay
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:48:13.9605
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 30588055-fab9-44e6-0972-08df64e0d652
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D48.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8591

mlx5e_close_xsk() zeroes the XSK RQ and SQ structs of the channel
after it closes the queues, so that the next open on the same channel
starts clean. The error path of mlx5e_open_xsk() closes what it opened
and leaves the structs as they are.

An XSK pool can be enabled on an open channel. If the open fails there
after the XSK RQ was opened, the RQ struct keeps the pointer to its
freed DIM object. The next enable on the same queue finds rq->dim set
and allocates no new one, and the RQ works with the freed object:

  BUG: KASAN: slab-use-after-free in net_dim+0x34e/0xd50
  BUG: KASAN: double-free in mlx5e_free_rq+0x44/0x450 [mlx5_core]

Zero the two structs in this error path as well.

Found on ConnectX-7 by injecting allocation failures (fail-nth) into
the bind() of an AF_XDP zero-copy socket. Without this patch, each of
the 66 opens that failed after the XSK RQ open was followed by these
reports on the next bind. With it, none of 271 was.

Fixes: 445a25f6e1a2 ("net/mlx5e: Support updating coalescing configuration without resetting channels")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c b/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c
index c7ef060194dc..45ae61f50a96 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c
@@ -159,6 +159,8 @@ int mlx5e_open_xsk(struct mlx5e_priv *priv, struct mlx5e_params *params,
 
 err_close_rx_cq:
 	mlx5e_close_cq(&c->xskrq.cq);
+	memset(&c->xskrq, 0, sizeof(c->xskrq));
+	memset(&c->xsksq, 0, sizeof(c->xsksq));
 
 	return err;
 }
-- 
2.44.0

