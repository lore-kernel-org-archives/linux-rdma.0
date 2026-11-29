Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953884;
	b=nJMzSvM0suBHQ9HLcpgnQpO/hAC2Y+YTT/g5PdZRiFSgZKwv/2X7oCU3MobxY1SOFf71
	 4PlLZ2CfE/o7QnT4AiksrVJ4b/kGqNFYNfy5hKBba0xvKEiaCJv7Wb5bwsLjSvfmnPoc5
	 llgnxqt75/tyPUg3nv4KxbHhpNWgxxCx21V0qAnA9ZPrNl1HixHZS4gGAs1pQrLnFSGwJ
	 YhdNJETtogX+hVBF4ULeR7qsmYL7xGj2vZAxvsGxowZyPBuu7H5uY59dH0lBnCMoedM5Y
	 i6w/3jqRp2HRGTQR6VIqx+lhfx4GR6Ji2E30lNZyUaJX+CvS/Y2I7y0b0CwmHNDxqNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953884;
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
	bh=Y+s1KT9m0fw7MlPCls6cobjoOuw2xZq+JfIVY3vMs6Q=;
	b=sUtL8YJhWYW8qxyDDF/SMiR1UaGAW4OMo6aLSxdLB3pAbHWgm+lxtUg1OBaEdHZLYNEh
	 ebfZX2SjxqTuzoMR846kIKyCSb34qEUS4NrmD1bv8UNkJ7DzoLtEainFnQCtjWNzeYkPC
	 peGChpRkidnHBWpIfcoHANyRqATIh/7zoIq0B7ffUDwKl/zOu6qxtFWD+5nSQiQXmRT5w
	 fOfTw3iY9nZRSBrF5GDGUQ44KAqy07qZmCRhvy931slGuJ0KeYmFxrDcMwMyvPlw5FdTx
	 UmUs6OFrSwXvEh//YzgsGA529dr7UTURC0aMA4YoNHmUzmcvRk4iq/9DFVuxsYn5A7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OGVuRrHM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.14
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012014.outbound.protection.outlook.com [52.101.43.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838CB606A32D;
	Sun, 29 Nov 2026 12:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OGVuRrHM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AAQ9+JDxtXBoLJJh50XMcP/5EK0kapgQYdgMTeRs8gqO4y7QxJIC2Y36GrZv1TStg9ApRRrkm8600Zi28KXjyhfkoNOrwimhlv2d0jhI1Yyy/3qQDuCOEyU32OlAMMu4bM05ENh8ZWuwzLm8+3StXB4XE9ugR+96vIDOSkSyhukK1YdmDZTzUBK8ZkGXDVJBWaiTBlfWg2WGvAkkg2vVFqlvufYaR3tbla7f8SZTFDH9bg9UbFHVHtXeTHZRGp9IdqE8MH6UMcmCwLh53FcOHKlu8C8xETyWlGieA/3pB+8G7+x3cThnEAs19UDmnjrOQbF86zyy2R3y9WZgrTMUQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y+s1KT9m0fw7MlPCls6cobjoOuw2xZq+JfIVY3vMs6Q=;
 b=wjrkseZLijeiEMIBSQsU+5anJR+unGhjLcaSvuDd14uryLnFxKacwA1YhIluBdNZH4hUXFDKkydaYagptrbAbFVHIlXK+GRS0B5RBqJvnJrTyk37mNgxSdesMVI4GutAbPLmzKJobJywkiyP2fYTGficO2Q9sQEU3snPAjaTvabqIa2+SECwOo5EsQRAUXH8D/+9dKbt4ycfLzySt7ms4vqSHqQ3NEqiGXrMVMG/pCPzHzw3f9/9i1JWtuX+z/uLL7/ya2GS6iZ8pBzIHAGE2xoXiALbUce6yfyYWIDlgBloqzvUJRXzBVF3w15FJu5LVl2QgnKT+1BWw1Cnssxvpw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y+s1KT9m0fw7MlPCls6cobjoOuw2xZq+JfIVY3vMs6Q=;
 b=OGVuRrHMMjE6TYPiDo1Q4wNjE8SK9yYJHoq1dqGtL7AxxfPOeTGmVWNjYRUSifSdvteQ1nS4zcY0xJhevGMbeydNiuz6u3lZuONbJrRMzB3T0i+PextaXQMhxZUZBgYE4GzxZrgrbZ39s5BrTpfogtzvx+VXdzSwm+eXOj6Oqb3rfa3aBYzu3ZTTD+Liht50kccbjasn/MjkCgY2vYPKoc9TWpqlpkCOlWdDKnWvAtW/LDjH2KSImz7FFe+QjaQlBaCCD/pPRlSJEn7DcS4BKw4sia5Ga7Rk3Tkj0Hbag44X+4iNTEcdZa/mHkczDve6evKyl9CpIKqdVAQpw858Jw==
Received: from SJ0PR03CA0278.namprd03.prod.outlook.com (2603:10b6:a03:39e::13)
 by CH3PR12MB8910.namprd12.prod.outlook.com (2603:10b6:610:179::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 12:04:36 +0000
Received: from SJ1PEPF000037A7.namprd04.prod.outlook.com
 (2603:10b6:a03:39e:cafe::69) by SJ0PR03CA0278.outlook.office365.com
 (2603:10b6:a03:39e::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 12:04:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 SJ1PEPF000037A7.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 12:04:36 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 04:04:25 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:04:25 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 04:04:18 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>, Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrea Parri
	<parri.andrea@gmail.com>, Boris Pismenny <borisp@nvidia.com>, Carolina Jubran
	<cjubran@nvidia.com>, Changyul Lee <lcy8047@gmail.com>, Cosmin Ratiu
	<cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>, Dave Miller
	<davem@davem-thinkpadp1gen8.ibmlond.csb>, Doruk Tan Ozturk <doruk@0sec.ai>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jianbo
 Liu" <jianbol@nvidia.com>, Joas Antonio dos Santos
	<joasantonio108@gmail.com>, Leon Romanovsky <leon@kernel.org>, open list
	<linux-kernel@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, "Patrisious Haddad" <phaddad@nvidia.com>, Ralf Lici
	<ralf@mandelbit.com>, Saeed Mahameed <saeedm@nvidia.com>, Simon Horman
	<horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V5 2/7] net/mlx5e: ipsec: Block TC offload when IPsec is enabled
Date: Sun, 29 Nov 2026 14:03:26 +0200
Message-ID: <20261129120331.1910180-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261129120331.1910180-1-tariqt@nvidia.com>
References: <20261129120331.1910180-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A7:EE_|CH3PR12MB8910:EE_
X-MS-Office365-Filtering-Correlation-Id: f3681b2c-1f7c-41b7-04c5-08df4e10f043
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	lPOz7j3i31zVcUUnD1NitWWmkjmSr13lAZTTNwBXi9YlwwzuCCybXC0YnIF0iBQu7QzY/PrdC3ruqKaNXBB6yCSBxEl0lACnaLmxLJNMLHfZ2nlD0a7oCpI6q3P05Ok/e92vtw3qC3up7/Lwcrz/nTUuDlsCIFqwhiaKF4lKlhh3ldPOwzfmdj3LasfjJOcsgk7XpeIiHMTrFSKs2UQARgYXHxtWCIU6D1+13HqxU3k2W4ECTxWkOn5p6U3FUMhA6kuB/hQ8sHrTvpFFUcnfDLZGOtMgsweOoHWpC5FLiqhqGNiJKXqtBqSzlf5AjzzcBuy+37kdvh2ijOZ8xFQ6/skX3qmq2ZTI0ONbF+dxR4RPiJcRZYzR6J+hz7vgxFFdF3btLmQDhgQ+qR6cV56KuEScjmXcmMQmbmrLnblz6piqG7UkLnm/HrmO2/yo+2DFnelmpt7t5c6uzfU0Ls0dzIDD4dCdYvxIL2c9GMJ8MRJ0vWRjX3oSuaXtiWVYVWeTVi0ijrugJ7kk4j7bWY53AvGiLOg8C49uAP1Hgezdv8GO7vxLbDc4Eu7hsRWo5iMfw3TbgDQD4HPk4sXN2tuKWguTz9YcE5V35Thfj3UDPxQmB1eFSJc/exul0oemGIBvLKr/K4GZIM292XrOhNwz5tPSkn88IELFePHCic/vKI/lehmrovIISkjURX3l+yz2EpzLf4scweQ0ssdwuFxdOQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ByAunlrCooVp6zVUgz3MeLjRTXUtbDKLwex+jjN4JmPmmIFJPtvTlBJjZJZYtd+1aZCTaRmWsyPwtmxiH+6smX7li6d61lY9iMMj9Pvr/S4mc3bM060+minaZcJMkI42dwvUYowSxd6iT2S9qv92xC3kmZ0q7qRoNo1XOYGKlEZy2ZAhtgGDsPveTS7O2maiYt+DS9aem4rSlgbWoyZkwUzg34BKCugqeKX8T+EgsIl5mpK4m3CeDxmzirRD7SLT9CQJ8Rotwl4UieGWkjidVGhs++QO1cCon49OFaoB53oEfEdMhdFqPOX/erS2dGPN43B9stAywnieqVqXJsJIMjYe0qcYR/6OeYaoVSurz483qRBwP278Qg+4hDCZaFhQo4cOTfa82kzmFOMhP1hHCHndGW68BwkxFUZShwAvtsfpKBXk8dCz2q5FHLAUVj1r
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:04:36.7079
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3681b2c-1f7c-41b7-04c5-08df4e10f043
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8910

From: Cosmin Ratiu <cratiu@nvidia.com>

Currently the mutual exclusion mechanism is only used in packet offload
mode. But with the upcoming changes to flow_tag, all RX IPsec SAs need
to block TC offload, so do that with the help of a small helper.

This means TC offload is now refused while RX crypto offload SAs are
installed. In the other direction, installing RX crypto offload SAs
fails while TC offload is active, as already happens for packet offload.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 468ea6f8ed5e..b6cf5c3eb5ff 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -2588,11 +2588,18 @@ void mlx5e_accel_ipsec_fs_read_stats(struct mlx5e_priv *priv, void *ipsec_stats)
 	}
 }
 
+static bool accel_ipsec_should_block_tc(struct mlx5e_ipsec_sa_entry *sa_entry)
+{
+	return sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET ||
+		sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_IN;
+}
+
 int mlx5e_accel_ipsec_fs_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 {
+	bool block_tc = accel_ipsec_should_block_tc(sa_entry);
 	int err;
 
-	if (sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET) {
+	if (block_tc) {
 		err = mlx5e_accel_block_tc_offload(sa_entry->ipsec->mdev);
 		if (err)
 			return err;
@@ -2609,7 +2616,7 @@ int mlx5e_accel_ipsec_fs_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 	return 0;
 
 err_out:
-	if (sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET)
+	if (block_tc)
 		mlx5e_accel_unblock_tc_offload(sa_entry->ipsec->mdev);
 	return err;
 }
@@ -2624,7 +2631,7 @@ void mlx5e_accel_ipsec_fs_del_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 	if (ipsec_rule->pkt_reformat)
 		mlx5_packet_reformat_dealloc(mdev, ipsec_rule->pkt_reformat);
 
-	if (sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET)
+	if (accel_ipsec_should_block_tc(sa_entry))
 		mlx5e_accel_unblock_tc_offload(mdev);
 
 	if (sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_OUT) {
-- 
2.44.0

