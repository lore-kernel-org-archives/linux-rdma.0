Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847591;
	b=dz+V6dVuzPPAjXP30ycdOG3mTge2S4QrVN5jJYRBBriY7MMAf5l+6FOXIlgFXvR6R3eC
	 dORHgZfQtPHrU7oTpgHQ0Ry7wi9Aa/CFMrRpbajhDSqapdYisXgVwxP92ECXHeKGlSblc
	 Kxaajj0QRWa/3+pyEITuVl4L498i79BUnVbbN4Bk4QZsUb1JgmIq07LbArhPNXNwvScWB
	 v6CYDoJlTLqdTyVaMvl9etnTxMjnL68njOrjfZxKSBR47//pstnOe+mPjlimW7MAtxCRo
	 P6OirD0a4AzX+RK6oLYvcBW7bwzzh4BaiOULM3/visniciyJmVTP5nlBuFXmfC3OjLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847591;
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
	bh=oIDcdkr3q/vZwvyhZH9yplGr/HiHnreoNaoGjMiVrH8=;
	b=YvCBsCMx08BZM5LEWfl6nt2h63HTnnOMGyAgXAaIWko98cY0r/uIT6mXZMYx05gI2ReI
	 vkz35+38gLQ4xEq0gxlfa4FaCGgl+wMrgPXiqwphrC8glTSWuvgfPzbgCTgHAH3w42hkB
	 HlPq+zg3XG+oNEGCdDiyITY7frz5JdLP/o7OZyts0Mr7LXNJC+o7CHNVgFRs8WQKdZ7ks
	 aJNZmGY4sjyLrGvSyd7VoOV7JWtxW7C32117j8nCiFio5po6+pd++rvA20/bEb9YdJVm7
	 gTXoF8k3qqgfLCVfgVIqDoyIh3oPe9AWAaDFbJ96uKYgJWdu9uh4Ed4ZJFNYbt48xbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NoWgclYK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.41
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013041.outbound.protection.outlook.com [40.93.196.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5738C606A31A;
	Mon, 21 Dec 2026 10:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5738C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NoWgclYK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GUOQvBsDiJih5VB2ISO9cKfU1GYAOw33KwMufvlNs0cE5PD6hLswTKv210x1LQK9ne5AssCiVPFEavdY+XDVe3Dm72nFdvHBVe5pV7+FZl00Lzna3iuc9jyf27eWalKjK/Jo9IDKeTSE6ruwVIaSsXdoS/uuaxsYCZE37bcCMadWxILAgPOAZZS1QG0CigHYUPJ+JacUmY8PX2nlJ/mvSU+JJxMqhZsBjjy5sywMoSOujEwjlziDfeNHpTCY1UgMfWEMzGKC8IpTA+RFJn6Yaix3thbwa2S2fSLyPpvp8j5OL8ITbIE/xtUf1sfZ8of5ap0yhj9tIvhLtglqIxZ0JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oIDcdkr3q/vZwvyhZH9yplGr/HiHnreoNaoGjMiVrH8=;
 b=WXNAwwYcL9rBPfVyEVFddLzS7jyeazjiF9DEWp5GCTmTdTDyV4SFR6s4l90C4FQ9kANTUrwGXWgDaJDKOzwe8W252In9mhhuJyyKp0Gq10ZeIxxXDulWV9wcEtGlsKPaPhbFpCfANQ57WSJGmNb83ifTSttqvYY67PWa45rrS3s+aCa3H8CHXtP9IaY2fEfD6p6MXFFtCJ+1BaHHByNWLP6dW5MU03t5gxRyKcguLHs/Wy7NPbI97MLrG7eFLwwQ3ms9AVRpla4EUA+4ud6YdAjMz4UyV2sSQbo4qYkX1pDExbNZPLAaHsSIvu7v0bZPF6MDBPjdYu5s43+ET1y2uQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oIDcdkr3q/vZwvyhZH9yplGr/HiHnreoNaoGjMiVrH8=;
 b=NoWgclYKm6XT8ZLMOnwMZNl6r0b7Q45+jK41sRouIlGrPtPZUK2M/iaZrn79RNYRMJ8PYUFAXh5hkvsM30a1dbOz4KvyRjhoH2XpRBDAfdXpI90FtiHZ8wyuttnyggE8EEeFuw5vRCV7pZtDI/1Wm+IrgiR0iFh4pKZQb4rGh1BYJlqql9E2PkVZ12HJf+Wxa3NcfeXlogWauTZMFOX/mG8/ho++C0v9CAmhw3P3hLBpoZQjAwf0XCA96EWq0qegV2mivhGLVtPFjlzMQrlpDlhEIpPEYCnmf83MEEmhSbcrOko6NXz9P8FkDsrFbwyBNK9bAW3yeyJUv4EDMCBr7w==
Received: from SJ0PR05CA0208.namprd05.prod.outlook.com (2603:10b6:a03:330::33)
 by LV3PR12MB9216.namprd12.prod.outlook.com (2603:10b6:408:1a5::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 10:06:26 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:330:cafe::4a) by SJ0PR05CA0208.outlook.office365.com
 (2603:10b6:a03:330::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 21
 Dec 2026 10:06:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 10:06:25 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:06:09 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:06:08 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 02:06:05 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Cosmin Ratiu <cratiu@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: Fix check of Socket Direct queue counters in ethtool stats
Date: Mon, 21 Dec 2026 12:05:59 +0200
Message-ID: <20261221100559.3191430-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|LV3PR12MB9216:EE_
X-MS-Office365-Filtering-Correlation-Id: 8442657c-e880-4801-60d9-08df5f4a1273
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|11063799006|18002099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0Yp1uFy2hRyfS27oIY5WTA3tSBwdd/2ZV9OPvUQDoULDy4gzIRIVX+/LJWzsNXu/z1pHbAt9FV+heJWvr91hNG3hcL5VLZMDeCNm3lNn01RUgcSH5ZMf80rRxHXQN7PCYkk7qcxV6F6KmJeuRLQvwByY3HyZKhb7E+tU3gSS0bsuRXeTyL+9yYmScsRh8lJGqwhTnirfk5LVOwMt8qpgG9kSMK5SK9jqAqy/b3SC2pfjiccRYeyE//yXjr3I/j5YRuzFBkWlSyLJKpaTjrqB5p4kMQ5vbNuT8jDynIZeNpbHAZDohX+gvb1vOf036uB8Eo6cI2asGzf546LAy1+rGnZnrYEEqj3oyg1ZmBQmb70UMDgRfx1WT5pKJ+mRv8LociuDMbLgryDml7asd/wZhO4ybEmuQde250bWsvdnb6268QAQALrOBG/ill9SGpEl+JCeloq6dHESVy0Yz7s5hieBVSk7YiM7XtJs2p4LUGIK3hfxme2gyInzokOQ+Y6yHYWz2ugDnr3FIw9uaXPEeP/nHAmWszwfduKFegoDyD7yFJolK1xUiAZ7kfCR9TrWi2Y5uH4h9H2u5G1ZVCHssxYCAkGl5rjDeGXxw7eezAgIt/IHoHeT6w4WYzoHRyWUyQZa/jcDGEYvTv5n5d1W0M2vMXt/e2/AHrzHJOOXuQuqjJvHW/t9HRas7CrfBwLVLQKpLJNqStbZX+PhlfRbnA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(18002099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Iz1JsChcTNt6isLNP1BmZ5BJmiEZ/g5zLHoq8zLxVhjoWgZ2oN73JkNHt67WFQ0mB6AT6tSfsBjHma3JNDNagwpOo+Bsv0NLfBPuLAfuXdlsVEXVkBNi4NlTuXLNpaYQ8UMHqhG6jABBK9xskFGNqhBMHG5UJbj+9F7A/o2uY0gsbiXZB1S2xCTQA0MQhun+7UBI/lgVMSOlKDC2uuM3yQdXYTp8g4dtgdPlks3+HUAeNqj32MbYVbcYQBS3uV29UHSpKKynhqygXP3jXQG1T7MAswnC0aiIxKj0xjUckmrgWgj4iKDjrkibRuW6+4RvmtN7vgEeV2abpEyuEC2guEsMJR8zCwClbPZPAZ59Xvboas13k2xCocNH1SD4SPUXcRHpyuKCOT1fSdRrw04EGnBV8PmsZHGWnJZoZ2WBPdD7LL9OV58IRp18VzhnYBJ1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:06:25.0635
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8442657c-e880-4801-60d9-08df5f4a1273
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9216

q_counter_any() increments the device index in the loop body, while
mlx5_sd_for_each_dev() already increments it. The check skips every
other device, so with Socket Direct the queue counter of the secondary
device is never checked. If only the secondary device has a queue
counter, rx_out_of_buffer is not reported in ethtool -S.

Drop the extra increment.

Tested on a ConnectX-6 Dx Socket Direct netdev of two PFs, in a test
build that allocates no queue counter for the primary. Before the fix,
rx_out_of_buffer was not reported while packets were dropped for lack
of RX buffers. With the fix, it is reported and counts the drops of
the secondary.

Fixes: 7f525acbccdf ("net/mlx5e: Support per-mdev queue counter")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_stats.c b/drivers/net/ethernet/mellanox/mlx5/core/en_stats.c
index cd94bb44f6ab..98a4796d32df 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_stats.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_stats.c
@@ -566,7 +566,7 @@ static bool q_counter_any(struct mlx5e_priv *priv)
 	int i;
 
 	mlx5_sd_for_each_dev(i, priv->mdev, pos)
-		if (priv->q_counter[i++])
+		if (priv->q_counter[i])
 			return true;
 
 	return false;

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

