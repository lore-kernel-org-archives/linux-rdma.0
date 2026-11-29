Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974173;
	b=ESXEmK7OZnMRx+GM+taoHaPj1A+IUoCZpoJNUk4rYs5JIIH8p1bfxjhfSwEgX1xiD/7e
	 qiPIqTAyV3GAKANt97fFnRW8bWQfDaQ2Ru8W9CWJUYGMagtmq09Y2iaEjp+SfQB4EtdoY
	 fDhyXL4LkxBaEkczMGZhlYYBEwkTjp1ba66nNjBxH1M9qiqCvLma16vgssNK2plyMH0D8
	 E4EGotY/qd8NzR2DnRdc1S7NXbz1POODW30G+Bj/FxA9fUbINJhkqQnrNNfOMvEhA0drw
	 NSxctX6XAN7+4rmhy8iKgUSMMvZ7nTWsSjwRcRKI0pK2M2orZ7+tz+E4Y0n/ZfIclDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974173;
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
	bh=7bH87wgi0Pu1eEniuhU+dxq3rxflLmXEZrtMENaH/2g=;
	b=uEr0i0vdrSIe2PM9v2RYJCecr/5zZzwdzrXEqpx5M3rFEQOQH5H0AImjbY9BbSY0C3k2
	 FGsn/bqOcleEJUlbE7I0241hp03zA8NehnOTM+YQ34eNbVnIZuDunf69aHrwhHo8GB54u
	 A3KJuEN+yEY8wjb4IqZw6La+yTVDfVP8hzQxZ86yjlUbIICToj/vFT1sstUaEUwGvg0TW
	 7w5OVWgX5Jj+4zIdpFYE8mTvbaNJWMqpUq5TNzlvMJj5zcfJSKmuEEmkl0X2FsEdGuKcN
	 0hcHjuppj0kLu+22pAov4bYl7PUXHveGPrF59IQIhTKKUsIdhqOL+rExK1z5IWJ1F8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d3rD87ka;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD82D606A333;
	Sun, 29 Nov 2026 17:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD82D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d3rD87ka
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=paJ50A777CAOo9CLW7QgVBInIWIgjy5n+K+rYQq/RtWIOO+iceRc41NsaKxJa14izenUqwXt1oRzWKOEWzS8vNHzma0mjTGhJfn+aKnhWtckRHeb/YG8Y0Y5ft4/1NpoMn4HmDqKG1UNl2BNm6HoJs3tt3SRaeOARFhDkIsoHTPvyIcfonl7OJSz/UQ30DKZscKBdjOepnw/Bvtf63aA7Ld2MY/AgkRLbKj139dgPLsn+UeXLrvI9hmzq7aJWyeD7H3J6eokPddg1e4I2FXcsgmzqtP48mFYtKWm0OMjGUsvS8DWTWnEuKEMMUGBM2ayd+oGL+HDqpTtYwUMny5QUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7bH87wgi0Pu1eEniuhU+dxq3rxflLmXEZrtMENaH/2g=;
 b=pMQ3+wIPdnrD8fAw003ZEBLe4vzGO98lSPwoFWhbf36AXSb51ohbS+rVH9Loqfh2J6wAT+5Yf2rZf4c5TqabHO2hgGEg/1Xlr0Ir/b19cjHHpNEiG7PiydmVzPG6nehjxtACyQmw+Hw5efOlBncr61viPTQW/YgqkgrbAil+2tLRFnzHfmuMsjQ9IKUscFf0YnOaUGgnFyJwebB7eaETLTcc9IfNAwY/oYAu/BF1E0xBXvhdcvRbGdrMrD0IvLmSVbx3a0UG5kJMVo84v035lK8On6AQQ1Bf1KMA9Rm+1+kNfVqQBkvu0ZYj/eHGKvZsddpq5i+KDuepLITylVN6Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7bH87wgi0Pu1eEniuhU+dxq3rxflLmXEZrtMENaH/2g=;
 b=d3rD87kaiqhpRMQS4F79y0OWdVOhij9024F6uR26FacVu29XnHNSONFDbZGeOPia9Ugbkk42R+FKLzf1wGhtLYvzv39Lq29B8H2tVt8fGsP74H1hfIDgypP1eypOY/3hkJeShX9e7roL2SjDeYoQCxqsSkxvpboDWjakkh0Ji50TizK7zqYeu67hUCfRN5MIfnkyl07xqkKOOUBI+RQ3goj5PqXuJQUBmPBOXSOzMV2RRY/HIYZStv0zdD/V7TTiHIJ6cyagtS9SqhxI3UP2kvhIzGAuK5RWyZOjygg3/1t2mFcq658Y+nxnio5t+uF7bOF++waxN0pUEwue5VtBMQ==
Received: from BN9PR03CA0763.namprd03.prod.outlook.com (2603:10b6:408:13a::18)
 by DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:42:49 +0000
Received: from LV8PEPF00000068.namprd03.prod.outlook.com
 (2603:10b6:408:13a:cafe::8d) by BN9PR03CA0763.outlook.office365.com
 (2603:10b6:408:13a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 17:42:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 LV8PEPF00000068.mail.protection.outlook.com (10.167.248.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 17:42:48 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:36 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 09:42:36 -0800
Received: from vdi.nvidia.com (10.127.8.12) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 09:42:31 -0800
From: Yishai Hadas <yishaih@nvidia.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <netdev@vger.kernel.org>,
	<saeedm@nvidia.com>, <tariqt@nvidia.com>, <mbloch@nvidia.com>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <edumazet@kernel.org>,
	<davem@davemloft.net>, <andrew+netdev@lunn.ch>, <dtatulea@nvidia.com>,
	<moshe@nvidia.com>, <yishaih@nvidia.com>, <maorg@nvidia.com>
Subject: [PATCH V3 rdma-next 06/21] RDMA/mlx5: Reject QP transport types not enabled by FW capability
Date: Sun, 29 Nov 2026 19:41:31 +0200
Message-ID: <20261129174146.34295-7-yishaih@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000068:EE_|DS5PR12MB052986:EE_
X-MS-Office365-Filtering-Correlation-Id: 967e9070-758b-4e4e-be4f-08df4e402f40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	wdIb4O2vFPPoYHpIGVAz+htFz6uyEk9W4PhPZShFE5Yf/mkjk/ASjPjnVk1lraBwuxC/oBjjeTTMRRZkn0ww/rj0/Xw3E5nSBEw6lAJhwAb/qWtvUpGocCkDHrNHw9Bd2VFCUewMLV+EK6pf6JjVIN/pWf02IhfV+Up9opm4Q+qfeVgMyj4nOegRlq0hbR0ftKqJsLOx5NlYphNo56J0Fdln9GXv75PTE7cb/7wfqqQt5dMGNfsB8J5XDiz5YdwrigJhNBy4K03xMxNBln3eH0x/k/ca7iBz0DkMXIsal3ZP7RebXiTqB/vOeZ3HsXrwMbSetKXab18KK+yKaDHd6ZhBDLFFVbAeaprCivSsCCOq7p5ulgcgOSBMlPlJ29WE6LZOoPiG5t4yyNxhhqn3QxYQr0ZKb3wSWtHpxMb0CE/2iyBExVDk/dQqND+auTBFp48EVnoKaTr7E+9B1muHSUKXPnSe7uTzLURM1wNoC1//wNXBfrk+iNeLEHe2xbojeY8VB6ut4mgMAYsDE/4TBPzFOSKDXaV28m1AQ9YFa2RiLsIKcd+pVxsaK4YZblb6U0LoKUesMTKLW46C0Ki+8fjRvd7Wr2TKI0k2IV87rHpV/z+1SeuFKL8mzoed8/E7TPHUEOeZ0QmZBtTHrVu7r20jccvxH6n7Goghu870OTK63l0kA35rDi14mV723DzPSLReBp5lpd3y1HKXl6DiAQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7rSnPXnbEhdTvDjwkUHjCtyiK9ClD7Qfieqj/tvVYd59CoZI6NKyKzPlmnxLXRTQ//FrAvBEF/Mnk6BN15Kb3wS+Rj7dJC4hLFEy3e6JoPLeEyehrO07TY+iSZH9PhEkfdBOt+FOTi6MCKNO4MC/4ZqTuEtPe66Ox5Z4zAtMavtZZz2DWLw/1f3SxH0HIlzZSyQjZ3tMi1pgk59hdyRiIubI8m+gGt+trEERkwNL4cXcPaUdcnfHPDst7Le0xlz4a21tA24gXa4+EjqvqaXrNw/DlOLKUcFtxQIEcy8WiIwq1tNLE+Da/liDCXGsQWs7N2JiDSlWoTu3QLGRaliK1QnNHQnG9wfd3qmrgt1JPfTR6xXb6rmPsq4yKiAZ+yCgUztWwtDGD8abbfRcr5Rf35LH0wGPM8ZirPko79A2knUZv5/75keZVNrurw33Ofb4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 17:42:48.5891
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 967e9070-758b-4e4e-be4f-08df4e402f40
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000068.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB052986

check_qp_type() checks the FW capability only for XRC and DC. RC, UC
and UD QPs are created even if the FW does not report the matching
capability bit.

Check the rc, uc and ud capabilities as well, so that QP creation is
refused for a transport the FW does not support.

Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
---
 drivers/infiniband/hw/mlx5/qp.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/qp.c b/drivers/infiniband/hw/mlx5/qp.c
index 9bbd3c506b9f..49e3e683b68b 100644
--- a/drivers/infiniband/hw/mlx5/qp.c
+++ b/drivers/infiniband/hw/mlx5/qp.c
@@ -2841,15 +2841,24 @@ static int check_qp_type(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
 	case IB_QPT_XRC_INI:
 		if (!MLX5_CAP_GEN(mdev, xrc))
 			goto out;
-		fallthrough;
+		break;
 	case IB_QPT_RC:
+		if (!MLX5_CAP_GEN(dev->mdev, rc))
+			goto out;
+		break;
 	case IB_QPT_UC:
+		if (!MLX5_CAP_GEN(dev->mdev, uc))
+			goto out;
+		break;
+	case IB_QPT_UD:
+		if (!MLX5_CAP_GEN(dev->mdev, ud))
+			goto out;
+		break;
 	case IB_QPT_SMI:
 	case MLX5_IB_QPT_HW_GSI:
 	case IB_QPT_DRIVER:
 	case IB_QPT_GSI:
 	case IB_QPT_RAW_PACKET:
-	case IB_QPT_UD:
 	case MLX5_IB_QPT_REG_UMR:
 		break;
 	default:
-- 
2.18.1

