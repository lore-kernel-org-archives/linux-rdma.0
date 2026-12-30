Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798666476;
	b=suA/hWvibndQdfmS+oitBn6vBTWrmPxnjb9oyRxqgbmMkidhvClv/phqngvxdpc7sXPr
	 IlOBbzUc67qY93mmEKfJv2sR/4F1OLkyuihbbkAzODhUtDs+VNQzarqhdtWV9YeyczLU3
	 1Lp3aWs5m4XyD7TSaHPBKqgxxc1Zizhh2vpmASuCQKRFX4FmSc/h0abXXjLUxJDwVkmIf
	 jnhSs+sauuoe0Xt8G7sJaOa/d0WwtUF9Qzf+fdWBOjtyPLMJFIggk2j/rj+gZTNU03C8C
	 tU3MXFcnEOJqEunePU1yWlSDAB4otm337xdjn3tWb9QA369lA6kuAPTfEr+Pj3A0YBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666476;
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
	bh=eS6wHXyaPQycchXSlwo9NW9vOvghecJqB17FnP0XFcE=;
	b=wuef8hTRfDVlwT9+IfKyMYvRfn4KvFZ+cRlDFmS/o7/0KQNJixtv/j38uImTBgvigAjL
	 PuG731dpBnsZh9ZgqS82kilWIqU0qJYZZ+qsPrtTJ+IcCVpIIrj+jZFKTho/yCulUw4RX
	 Fdc3MKDrbPKybXdQ9UpHKRDTmlpdD614EBEVj9UeLr5zKbA7xdR71knjFffhuvTQUbuZi
	 mL8MGK3640ZfXU/Ozjoc1n9oq9OujJ4eshdwra/ESO5Sn13MnvBN4lU4TqnV8TS4L4Har
	 jUJJXVtMAHYAZSfwfVuLqhXCuoegR+f2FjDf/1XKLFjBn1rQ0eykiq1wh5plSXBEU2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kERQqK6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.52
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B8F606A68A;
	Wed, 30 Dec 2026 21:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B8F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kERQqK6O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r1cpQzPK+zC5yUPnFt/dn7d6RsUWxftlTC+9erDlniW4/tChNh71zZaNPY2SDBJeRyx3OKEGXrpKrc2Ejq/vVhLN0lyhqLTuDHiqs8X/NEluMzE9hazFDl7/eyeR+mhsulxQcBXUuHc9MJErdjKVM6MMqVU1rcQup9qB/A739JwYOwnhkvJ96GvSWec47xT3cHUaAlOVNfxGci8JGuyzE6AVbKk7eKRT8/MF6bun3ZzbJhy9Rd7Eh5BvuZf/AEWM5cCudeZ0CNlLX8XDsHxOT1f+WFOnoWYQwXySdqFjWFa2sBVLDgGNyD6t93VhN2tkUDk2Au+4HWlJqOV80/FW+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eS6wHXyaPQycchXSlwo9NW9vOvghecJqB17FnP0XFcE=;
 b=AE4mzEaWuH0mW6dVknQg/48MAAhwurVrGz21sxqYA5O/pPdXLKntEmWCrjYBRr4qTP5L+l1BAVS35WJAD9OlQAw7GWNQjtgUTTtLUe/MbQtXmtXIcYfy6N358J0LuSloAZTS4v7AOjShZILnrnFwTpZyAiGMJMvFIHni7O+T6FgwaoHCboDaJpWtBFS+ba+cMtNHtbyJ7rNDGeklYvg5Kd29pN0NGKNeVpKtX1R1uMHhfUMloztHTSnznK8Sy94CzXZX9ybC+V92ufHDYsF+h1l5hkjpdINP4N6tWlEaWvGZoKQ6ejJF2DKuRRsIWQW1fT2LyXLbf5gkqo9TWFtz7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eS6wHXyaPQycchXSlwo9NW9vOvghecJqB17FnP0XFcE=;
 b=kERQqK6O6NCAa4r/hTRW6o94fYYr/m/6J8Cg2r5/u7079u5YWnr8ecLtMwsvTy9v/hG0/6qALivbGdGVUYFn7zHojh9lSR5PnbfKrXoEjxp5fPDmsVw5vnFHa1xWXg5gnvPsRP90SkbaEM0bf6AEUoVbOH022bNuocwtH4GokgXKlM6ZJrP5VfeWiTNLOgtZSg8ptVYvqWIqszh2RWoy72FL/PkiZlpfYN91IKRr62yy4rqEtjamYFJ0MgTG/U3OCMFyeus407uDGcf4vkp997QfYk5jnpUPndv1sjOvRg2qKi5BesuOSRaXEhA0OV7ki7pdZXbOLVYAulu2aTJ0Ew==
Received: from CY5PR17CA0003.namprd17.prod.outlook.com (2603:10b6:930:17::11)
 by CH8PR12MB9790.namprd12.prod.outlook.com (2603:10b6:610:274::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 21:34:27 +0000
Received: from CY8PEPF00000050.namprd05.prod.outlook.com
 (2603:10b6:930:17:cafe::62) by CY5PR17CA0003.outlook.office365.com
 (2603:10b6:930:17::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 21:34:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY8PEPF00000050.mail.protection.outlook.com (10.167.247.53) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 21:34:26 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:34:07 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:34:07 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 13:34:01 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jiri Pirko <jiri@nvidia.com>, Jiri Pirko
	<jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>, Leon Romanovsky
	<leon@kernel.org>, <linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>,
	Mark Bloch <mbloch@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, "Saeed
 Mahameed" <saeedm@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, "Simon
 Horman" <horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net V3 3/3] net/mlx5: qos: Make locking consistent with devlink_shd()
Date: Wed, 30 Dec 2026 23:33:27 +0200
Message-ID: <20261230213327.2076142-4-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261230213327.2076142-1-tariqt@nvidia.com>
References: <20261230213327.2076142-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF00000050:EE_|CH8PR12MB9790:EE_
X-MS-Office365-Filtering-Correlation-Id: cd7df66f-87c0-4ac8-040f-08df66bcadc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|23010399003|1800799024|7416014|82310400026|376014|22082099003|18002099003|261022105027099003|10067099003|261022075727099003|261026140227099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	1piROuQ6FkBFtMFKUp+VZNZMD67eu42sAvna+pQZdL0Pccnihk+qhqKpqRnG6P9rJ0IegOQTmQcD1hLa+iokD6JShVUjEPS8b6hmPcfL7DTlXES9Jub3q08ieFjQ4daQGCKcfD+8Cag2GpYNj1bLHIzCsyoancvMBNav4xj7+sOQFCdzFECGy/y0eKH18SNT/dwKm3EmOprYcLfptZWJKguXNHU/XNmoOS0rqMl9b/t7/5VEUrR+CtJ3y/xfQ32f4HEHCB+89tsmUcNnIElzSk7F/VayYFTM8zqErLQZHx31GnN5+I0ADn599PFqRwOd2CU7XdJVZ8jOFgTHAiAkoBRutmarqkq4q92P9jTcRSreLfizL+cFj/+mAgmUJEcgDlWVr3MdXYERfI6fV4bdfCvpC6Z3kHuHyN/XyDDD0PdugYOjvQ6OM85+QMDNte7HH7iqhbn9y1187gm8UT9TzmpYgDdSH2cgnvNm2StORjTcaow4NFfVvHb6Ow/wt1XCPXsG04GzwePF5ufao4yyZy/KVzxZcdioDdHvnzETp0Hq8qmUmstD+iu9smbFqKmqoZSa9pJ+B/TbFjwbrTJOwpa1l8E1/8ztICpQGIWSk0A5ONvWO3Q0HXXcdiZT3r5+p8nNC0cMNE+sLtfYzXxRINapmIkYaxj7zmnFwOywBEkI3Vsg/bpesHJIh0m9JmujxhBrOI7Fd48YUTM1i6Fu0Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(23010399003)(1800799024)(7416014)(82310400026)(376014)(22082099003)(18002099003)(261022105027099003)(10067099003)(261022075727099003)(261026140227099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Oz/zEy03art63dese0thlElLJnrMpSTihM15x4J1NTUN57kojokvk7WF7CEPmzh2kRDeEoFY+ROI2mQbp1U6BdDfHNW+t5PHU98W2q7xbABrfe8a/pjn4w/39uzwE6pLXerY1E1GzNNzvBKiIKvFXwho8ow1XVOhHIyXr0mNLGn6839nG+zZ2CRkfa3swxLpkhSlKUKfTAdW561cjM54EeJ8arCXZOTXXamHmpwtC0AczWsMXu9w2vEC6txR5vlyL1aouEa4a/h4nmNYdo87gBj2k+V97mynuKTheI3iiRdGDlwh/64S0+Z4T8Bz1v7KkIrVShMmREKschg3RSX7AaTzVTXY6pVXkQ+YoXvp/c1z8iuHUE0vxaHVL9SJOj6/pdMhQKrFRnXG5tY5X+rH3UB1D/MLhjr29OdbmjsdYPWW6v7kysn08cADVx+x17LN
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:34:26.4279
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd7df66f-87c0-4ac8-040f-08df66bcadc6
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF00000050.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9790

From: Cosmin Ratiu <cratiu@nvidia.com>

Commit 450ed6b182de ("net/mlx5: qos: Remove qos domains and use shd")
enabled supported_cross_device_rate_nodes in mlx5_devlink_ops, which
are shared by PF and SF devlink instances. So devlink core serializes
rate operations on SFs with the shared devlink instance lock, same as
on PFs.

E-Switch QoS, however, determines its lock from mdev->shd, which is only
set for PFs. For SFs, QoS asserts and takes esw->state_lock instead, so
it ends up using a different lock for touching the same rate hierarchy.
Likewise, the cross E-Switch scheduling check added by commit
2bc38232047c ("net/mlx5: qos: Support cross-device tx scheduling") never
considers an SF to belong to the same device as its PF.

Use devlink_shd() instead, which returns the same shared instance
devlink core locks for rate operations, for PFs and SFs alike. The
mdev->shd member is still needed in mlx5_init_one() and unregistration.
There's no functional change other than making this work for SFs.

Fixes: 450ed6b182de ("net/mlx5: qos: Remove qos domains and use shd")
Fixes: 2bc38232047c ("net/mlx5: qos: Support cross-device tx scheduling")
Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/core/esw/qos.c | 45 +++++++++++++------
 .../net/ethernet/mellanox/mlx5/core/eswitch.h |  8 ++--
 2 files changed, 36 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c b/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c
index 0d20f51b9702..44f508fd2537 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/qos.c
@@ -59,6 +59,11 @@ struct mlx5_esw_sched_node {
 	u32 tc_bw[DEVLINK_RATE_TCS_MAX];
 };
 
+static struct devlink *esw_qos_shd(struct mlx5_core_dev *dev)
+{
+	return devlink_shd(priv_to_devlink(dev));
+}
+
 /* Locking notes:
  * QoS changes are normally protected by the shd lock. But on older HW shd
  * might not be created at all, so there needs to be a fallback serialization
@@ -72,49 +77,59 @@ struct mlx5_esw_sched_node {
  */
 static void esw_assert_qos_lock_held(struct mlx5_core_dev *dev)
 {
-	if (dev->shd)
-		devl_assert_locked(dev->shd);
+	struct devlink *shd = esw_qos_shd(dev);
+
+	if (shd)
+		devl_assert_locked(shd);
 	else
 		lockdep_assert_held(&dev->priv.eswitch->state_lock);
 }
 
 static void esw_qos_lock(struct mlx5_core_dev *dev)
 {
-	if (dev->shd)
-		devl_lock(dev->shd);
+	struct devlink *shd = esw_qos_shd(dev);
+
+	if (shd)
+		devl_lock(shd);
 	else
 		mutex_lock(&dev->priv.eswitch->state_lock);
 }
 
 static void esw_qos_unlock(struct mlx5_core_dev *dev)
 {
-	if (dev->shd)
-		devl_unlock(dev->shd);
+	struct devlink *shd = esw_qos_shd(dev);
+
+	if (shd)
+		devl_unlock(shd);
 	else
 		mutex_unlock(&dev->priv.eswitch->state_lock);
 }
 
 static void esw_qos_shd_lock(struct mlx5_core_dev *dev)
 {
-	if (dev->shd)
-		devl_lock(dev->shd);
+	struct devlink *shd = esw_qos_shd(dev);
+
+	if (shd)
+		devl_lock(shd);
 }
 
 static void esw_qos_shd_unlock(struct mlx5_core_dev *dev)
 {
-	if (dev->shd)
-		devl_unlock(dev->shd);
+	struct devlink *shd = esw_qos_shd(dev);
+
+	if (shd)
+		devl_unlock(shd);
 }
 
 static void esw_qos_devlink_lock(struct mlx5_core_dev *dev)
 {
-	if (!dev->shd)
+	if (!esw_qos_shd(dev))
 		mutex_lock(&dev->priv.eswitch->state_lock);
 }
 
 static void esw_qos_devlink_unlock(struct mlx5_core_dev *dev)
 {
-	if (!dev->shd)
+	if (!esw_qos_shd(dev))
 		mutex_unlock(&dev->priv.eswitch->state_lock);
 }
 
@@ -1834,6 +1849,8 @@ mlx5_esw_validate_cross_esw_scheduling(struct mlx5_eswitch *esw,
 				       struct mlx5_esw_sched_node *parent,
 				       struct netlink_ext_ack *extack)
 {
+	struct devlink *shd;
+
 	if (!parent || esw == parent->esw)
 		return 0;
 
@@ -1842,7 +1859,9 @@ mlx5_esw_validate_cross_esw_scheduling(struct mlx5_eswitch *esw,
 				   "Cross E-Switch scheduling is not supported");
 		return -EOPNOTSUPP;
 	}
-	if (!esw->dev->shd || esw->dev->shd != parent->esw->dev->shd) {
+
+	shd = esw_qos_shd(esw->dev);
+	if (!shd || shd != esw_qos_shd(parent->esw->dev)) {
 		NL_SET_ERR_MSG_MOD(extack,
 				   "Cannot add vport to a parent belonging to a different device");
 		return -EOPNOTSUPP;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
index fc86723df922..f43da133f45f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
@@ -235,7 +235,7 @@ struct mlx5_vport {
 
 	struct mlx5_vport_info  info;
 
-	/* Protected by either the shared devlink (dev->shd) lock or by
+	/* Protected by either the devlink_shd lock (when available) or by
 	 * esw->state_lock. See esw_assert_qos_lock_held() for more details.
 	 * The Vport QoS can either be disabled (sched_node is NULL) or in one
 	 * of three states:
@@ -416,9 +416,9 @@ struct mlx5_eswitch {
 	atomic64_t user_count;
 	wait_queue_head_t work_queue_wait;
 
-	/* QoS changes are serialized by either the shared devlink (dev->shd)
-	 * lock or by esw->state_lock. See esw_assert_qos_lock_held() for more
-	 * details.
+	/* QoS changes are serialized by either the devlink_shd lock (when
+	 * available) or by esw->state_lock. See esw_assert_qos_lock_held() for
+	 * more details.
 	 */
 	struct {
 		/* Initially 0, meaning no QoS users and QoS is disabled. */
-- 
2.44.0

