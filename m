Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974162;
	b=sTgSff9T5Vyu6irWTUd7lnKcwW4PzKewZztZEKOLy8BC3uQnnLdeQ+OVFOIU3wArwWid
	 lsabs3Cnqemrmz1JdFVFVi5J0ZifoAun4dkx++IFuuaVQxOeoTW2zk8u/2lvgxTEmzDQh
	 eLjEzDqNvK2PJUQkwpcAVDaEbIjZwaHzmFkKndkk+eZxmMIENv1gzmFvGPsJ0kQIrJnzB
	 3NT1I1IfOB3Iyf7ZzUmjtFfY4Bf5DTSnPYxij00n2dc3Tj4XvUn4PitLgkBenL7QWSnFq
	 L+/1zprpxXKaBaqdfr5RELhfPr+wZRzKba9FMNZo3yTUTvjmbxabWG2cBuwBF55zf4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974162;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-NV-OnPremToCloud:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=fbGbnt5YiwcM7ajeUc1BWGCvPs8tXJn+Ia5Hl+utOHM=;
	b=VEXeCwEGB9zPWYS/okfWc1IHcID44/ENyiZ9918x3u8+tan9LjNm987ElYDBI1/IEyXu
	 Hto9jWV3Wpj5NV8bWYsU8Kd7CsO6QxXstTymuRy0CvQLVkPEucVOCYZHGs524Bvb0HnK3
	 aG4IIT3xMIowgseeqObqvsVi8EirEXG+hgZcGaM/xsySuQO7ZJFpNkYSidHFiKlBB00+B
	 GBJanogkI/i2N+4lhZf/w0Kzk8kv//fH1j8szSWyOXMECe6FEgdV5olrs58rkMPCGtZT9
	 wzbn5l9lo9UZuM92FYehwjn/LkJNsTsGjz/+Kn3xs6N1YSaeaU0o3DC8UsmofXdosGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dz8kHuPt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.0
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010000.outbound.protection.outlook.com [52.101.193.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5924E606A32C;
	Sun, 29 Nov 2026 17:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5924E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dz8kHuPt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Msbo8qpKPvK54yy/4czbvwNPgI/JwXpOpj712/ht3G2HjbQuUz5o7w3hVNn8tHACvp47atAHIHfmx0VVn19vvVTWrs9eVsbXCfV2ILDTZNTKxHIBN9zpHYaoQrWK2WGYBUky7eeTw4Hpp3RKnIQs443UZEA6WAQD2/5fBbK1QCsaXmuSf+DBKKdUtqDz9GfeDN/CvonXw4GYXK/WKhi7H8keaDNoQdndFpvPJsjcGC4LnzkmN0mk7UPbyDZzmPNYb516tJVEyTecEH7Mfj4QDD/745fDV33A8KV/d6OOfqq6lvJLjw2OGwBVDndkazq5FII52W567epIjQTuWwVlNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fbGbnt5YiwcM7ajeUc1BWGCvPs8tXJn+Ia5Hl+utOHM=;
 b=uE2Tq6nlCB//6ApmBDYARXIpfDDnq7d0aN3g7vUWsqpHRADrRZgvD/prXJkjEIOJi3F3Rns4UEQSqWT3kMvj4qDcA44vZr/kk/noK3b9sjAiJ78T3fOZe4KYlCG335W7U4jdUDv4NBSZH2r4ACZdCjM62Rq2AcaRXjJzlVmfIVgne4ivCkOZKpgmgTeXiR2ICaHu9j/k902ioyroITjGH4EU9iw/8OzHPHNWJv3UyAXjW1Tw2b+aC3CCgd0zM3TjwESyUlvzNadOaHXy//xDLPzzauimFzvjM4iZxRliYjYJSVGLQ7Iewl5Ti/T8Q8Np61y1U0BTRZvdkp1EDvstUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fbGbnt5YiwcM7ajeUc1BWGCvPs8tXJn+Ia5Hl+utOHM=;
 b=dz8kHuPtTo2d9KbMu6WC0wRWeKBwcr5UYYXxN0SOUZ62ho1Dbqv9MOKsh2Yn+2CzxtQgfo5RmWA+y3PBpt8BppVwmEbg0gpj9JIQ9/sV7HHEaO2zzTASrbuCtZpApuA5HlajmbMVC93TY0EJrEUZ9NoYnTaAJ6i56Hlz6hOJoA10i3ZcrTj8A6kSZD+NvzY6LWXYtFHc7Z1bbjDe7SfYFPYcdNTIZqaN+p0PhjGqGzDxzizJFNHTg+VlpsxRUjACez6Z2l4Y57X4RHsKsVvCMDBhFKqc6+MtvsdMz7FW887GT0c/2ymgZwvh6UkFrFte2MgrpcfJnSh7ZXku/ojyoA==
Received: from CH0P221CA0027.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:11d::8)
 by CH2PR12MB4117.namprd12.prod.outlook.com (2603:10b6:610:ae::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:42:38 +0000
Received: from DS8PEPF000000DF.namprd05.prod.outlook.com
 (2603:10b6:610:11d:cafe::3e) by CH0P221CA0027.outlook.office365.com
 (2603:10b6:610:11d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:42:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS8PEPF000000DF.mail.protection.outlook.com (10.167.23.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:37 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:25 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:25 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:20 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 04/21] net/mlx5: Catch too low max number of EQs
Date: Sun, 29 Nov 2026 19:41:29 +0200
Message-ID: <20261129174146.34295-5-yishaih@nvidia.com>
X-Mailer: git-send-email 2.18.1
In-Reply-To: <20261129174146.34295-1-yishaih@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DF:EE_|CH2PR12MB4117:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b20c15c-80d8-47e3-3982-08df4e4028da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|18002099003|22082099003|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	7U+S7/4YfDxh0X1jg9NjuxCDepT0wqSplasmHzkjnc4wPdpqRBqaSf+TmZLFxwuob4RQpv1OwvC22/DYicPUXQA6B98M4B33yevPbMTvBF5BbXQ95OWjRwgAmIujogIdI7aeu2zpxucnvv+KvggPdVFy+rRplLXcDuG2NLMpSz6xn9Y9Wphq1GaOCS9rMwKSuW/3ZMWJvr3V5HcM0SeLLchNATz3lb9lAIdjCKC8QK5OuxqtEyX0iwNBxQgUxbs0ER4R8ZUnsSYISRhhZvH+uK/32h+eNWqScmtol3lJZpJoJ59aOlrcjxy/l70XQ4R7H3QOrvId8Nq2F8Xm5ItTPYIpHqUJs3Rh13kyWnJllGEqYm2rGsBMxGvQsxK0p5f01fcf1OHq97rv/bNx+BC5A6FpeNN/GcUL9FThBn2eiiFhYgbn+DrGADLilEODdGXlxH2Drq5pXejH4T5xS17B6ZM/5AZ12WqhQRofsYwUOPgdGb8Tsss9+FZkO/BIa1WGqzfeyzNUNNw1mCa2RjjzJp/Td2uvwfBcQDgZhRiNuSYwBzjyE1XlUCtVM+9ofjgLMDDOvXDwBGeU48j4E+N4c15W56gc4juI4rgONqDFuA0KYcxrKCBBdBWeNAURfA2HccSyAWcCJ1g8RzgItbEkQkTKgkYK5zl18+GxveLTusEWh4A9XkBbayCs49mzSQYbEFFxmRlXJwH/EaiTjpsoWQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aVbI4ClASBs3rewudO1A6sbrkXb3uBzNyr3r8/QztMSEnAZJMGJBEu3Z/rJ+gxCarbLegQ+1JFNrbgiRHRWAQ3do1Xfa7dciWXvYIpzxbd08eb6z73/a8fX6Cm2aOSOVlqkbWpsJ6492ecHH9RnEyYLud5SBOGuoms292IKadM7Sf3r19I4e+FWXvttR7g9nwnjrnwxrokaDQvS2kME3sfWhk88emFXLN/OKipIGs1sWjq611PelzOHykE1y9zd4mpOVLNoZ1bmGf5FcMy855ClkPCxRUCqWfj0qHuQIGTZncLwzVdl7DzjPUUqzSnh6CDGlJ2gcqGTTcRHaAxFVIEqdz4F3wjE6Vcz7eiP6Yl94HXz9r2kmefxEyiSvKQ5aeSUe5wVv9o+Kvt6cetbhlGlKr7jWwLu76L+1sqmkx98kFAvPP9ia9emzrE/j804c
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:37.8794
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b20c15c-80d8-47e3-3982-08df4e4028da
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DF.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4117

From: Dragos Tatulea <dtatulea@nvidia.com>

get_num_eqs() can return a negative value when an adversarial FW reports
fewer EQs than MLX5_MAX_ASYNC_EQS. Return an error in this case.

0 completion EQs is a valid count, e.g. for an SF whose max_io_eqs is
set to 0.

Reviewed-by: Yishai Hadas <yishaih@nvidia.com>
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/eq.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
index d11ec263d53c..b34670eb037c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
@@ -1195,9 +1195,13 @@ static int get_num_eqs(struct mlx5_core_dev *dev)
 int mlx5_eq_table_create(struct mlx5_core_dev *dev)
 {
 	struct mlx5_eq_table *eq_table = dev->priv.eq_table;
-	int err;
+	int err, num_eqs;
+
+	num_eqs = get_num_eqs(dev);
+	if (num_eqs < 0)
+		return -EINVAL;
 
-	eq_table->max_comp_eqs = get_num_eqs(dev);
+	eq_table->max_comp_eqs = num_eqs;
 	err = create_async_eqs(dev);
 	if (err) {
 		mlx5_core_err(dev, "Failed to create async EQs\n");
-- 
2.18.1

