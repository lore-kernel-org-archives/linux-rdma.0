Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797574625;
	b=28SzgiuD5wrEJUg2AF3RdMIg9ZyKsi/FZP9g9SutNt0pE2jT5WIvbv5DNW54Z1TCd5Xn
	 iii4CaW4wU3yQNNZl/bHF8+GVqCol4IVKGwqdxQwHa26/X42oYKLEOB4wD0jDkjsTk9kv
	 67YDIOE6uA7HJxPPKOagnxMf1wZoI6S2Qt0NpiyvWzE+tdB65+ghfSJzcxhAKpQfVy8Do
	 FbT3R3TqCHO+VsJmzYj39JiyIqTNV4VA/P+ivhp/vX1qKDrEuPuYPvRv0TBxjDx+nG3Ks
	 tTP9D22aPdkcq3DNbX84QisAWWcaM1r2iWCzNOOyQO4dsuEAaBUkCIFBrlinFCKLThQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574625;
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
	bh=aqYPL6Fk0T7fYfUABsxzuT3oxEK/htKDvExIWqMbExw=;
	b=wWrOb7pUA2DcHcuDmM+sV3PnLrshtIrS+rJOcss6wgkqN4eUPdUE+66srbiIRAnNrqIm
	 FK8lflDMLT4rPjY9S06eqw5IuTuY0/LaOcoNDG60M3q2+MzAtiCplUdH/nMbnTI87egZ+
	 Hvim3eeBiuGqeEqc6dkZckcSJ/Fo7Hx53g6WMkNrWS9PjydwXnv6A4VPrayA+BfGtytBA
	 /qcQ0qMUT5LTuawof//yUhG7niJQAc8VmHFj1sB/bltNfmuFTxH6uan2OKGtreqMKbTlx
	 xjUvAB0ACV7BpLyJU/A8bqKfJMg5MdUF7k+SapLchQnmaZGbiKbSBfzLUE0agAzbALA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=m4mewGPR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.29
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012029.outbound.protection.outlook.com [40.93.195.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2136F606A32E;
	Fri, 18 Dec 2026 06:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2136F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=m4mewGPR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dlh8dtG2VMHJivDUe0PpOBNiLYGelsdQro4oYquNaXxtB0lKAfrTI/ffzExirf+/+Y5H5QNBIjdgvjd8tiWG4O5P1c9itPYPn8eReYI0dNMwGcRmr9lT0+sLF2FsZF/piA6pkNRJE3zhShnt4FjWBCLswekJAcvoVDjUL6i/g9lGzdRSxtVT/36GyGYajBQZx62knewM5h+rTx7gXZiGM3JqTrGVjHI+uEnV30AXJyAIPXI739uu7GQwzD84oLZ/C+uQhGt6rT1VoVnyFoJZL+MEaoUWVHiAOgtEhH2FFskevv1kdZryUEODOKjwPflvfzc7OnQPEIuDnZcGYBBWgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aqYPL6Fk0T7fYfUABsxzuT3oxEK/htKDvExIWqMbExw=;
 b=kqO/GzBziyO4qaMVyUZ8G2aWqcwPRVCDVg9PdcXrbS3q7WrK1K+hfTgJmxj1sr6d6BawMii3ik4GIoLFx1kFZW14qXQowAk4ly98Kt9Dgh8Cqy8W9esZDXW9qNvvZHL+KdYilYjtWdB7ucJrAYQwlqOjb7Oxy+o7XeqthKK7FCWYZzOwoxaK+xMFdbm+42pa+q4lJrEl8BZBA3PEFoQ1AY8lRPQTBExLmxMSY4V2sqmZDKrCGQ1Rv/l2RjiRkJ46wMj/ZlzI80CxRn9tfgqQLL56nwOSQKLh54eRiZUaS1spKuBZES/oCEmXJWG8HQNUEAPTftakNTHkljHxCL2NMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aqYPL6Fk0T7fYfUABsxzuT3oxEK/htKDvExIWqMbExw=;
 b=m4mewGPRsMc58eVwveOWfJ3hBC6aHF2UQakENcam1ua1cNh28F+ez/feS+TkRQ+x3+IchUSKa4AeH64zAPFrBqb9jsLUT/oS7vbvOdT2E9qX4Or3E1nTK9Y6SjzsDsrwgmFUud/yWoCFzp4wp0WX+ja0KbJnC5S7S/ltuHSE6CZbfQ2HpAutwV+78RGgVSadn6JVprIflI0Rm+YBbqyDY8DA4CmpW1Cpd3mssciY1XK9RyyROsmsi/yb2RTZSammZv0CgoYoeJLgG0ixZ2glqpstMbnJqMXpYSkLXsE+/++wRWKV3UvPWz49rU3dIlwiYjLTXfuIYiel0ATGRvcrZA==
Received: from PH5P220CA0013.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::10)
 by CY8PPFCF459EC28.namprd12.prod.outlook.com (2603:10b6:93f:fff6::547) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 06:17:00 +0000
Received: from PH7PEPF0000000E.namprd21.prod.outlook.com
 (2603:10b6:510:34a:cafe::98) by PH5P220CA0013.outlook.office365.com
 (2603:10b6:510:34a::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:17:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 PH7PEPF0000000E.mail.protection.outlook.com (10.167.243.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Fri, 18 Dec 2026 06:17:00 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:16:44 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 22:16:44 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 22:16:39 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jiri
 Pirko" <jiri@nvidia.com>, Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet
	<corbet@lwn.net>, Leon Romanovsky <leon@kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, Saeed Mahameed
	<saeedm@nvidia.com>, Shuah Khan <skhan@linuxfoundation.org>, Simon Horman
	<horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net V2 3/3] net/mlx5: qos: Make locking consistent with devlink_shd()
Date: Fri, 18 Dec 2026 08:16:16 +0200
Message-ID: <20261218061616.2263829-4-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261218061616.2263829-1-tariqt@nvidia.com>
References: <20261218061616.2263829-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000E:EE_|CY8PPFCF459EC28:EE_
X-MS-Office365-Filtering-Correlation-Id: dd2fc223-2f57-4d33-c82f-08df5cce869f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	mAqAE6tgjzPdruX5YdyNzxF4h290iyBFXN74MwFF2lOQZ9nvK13UXbMaMC+HZzk/eRPjTtxKc/AZPo2seJj+jarG8hSlOJIYtm1dXu8lE1LFxAZgkryJpQYvdIbywxAGQpJR7x0sdIaKr2PmDK5olFHn90vrLcFNOa+BpwJWltw9JTTqMmLfoJDciNrsa/0AyQLsqCtlGWnJzni9LlBg8eYrKJXTrrSSy1J80frJQMRblojmsJxQZkpHfR99FIYDd80u8eyLjERl/fdUfiD/FAjFkCdPuoiPDEQf4nF+/XKdJ4gcLyn13TmFAPtlHoPIN3cSHRf9/WGzvRK/24bGDAqkB12cTUSXk7S49+qdt+n/kZ91M7+h7hgBBf73fuOJK+6JCy55BpjvpVHIzbfdxzPIo91rMKPfuB6stsMMaiQCFM56twGe5mLb5W68KAU3n853LD0PhXVQB3hYIuvgnYPQoNscgo7I5e9EjrDq7KIbOPJ5hWVV98+lxAqDJSJHzpwi1gieNl58fYFukK45wTsMDXMr/I2NYkKWrAtIhOZKOcCLsSk4+4yiSMrIDPKy3ea7rY8/sF4q7Wx43GwCqBr9bHqgn+I6HJk2fPkHA4y48p4ocCGOiJKinHZWEf9ETVyINbPVgLUglf8GeIuV3UwPJbcX6xZwK38N+x8x6fkMQsGufI/I/s3i/nTunYyMUAlrHrxgS6zh6psScGpDEQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yvdyUak4JacmNoT/6cRXvWzpjPa1knVQ3l2eoBlp/NZ9Qjt7T9zzVKqPKZxArmvk5emSnX/k8F8Ek0ROEJiCN4mUN1TP3+dzrpEJDVeNRJqUhNzAsBHh7QYjdoxhWB3i5LCJmwuPzBAFtOM7giCAkW60bV4KkWYmj0SnIThNilyeaHwUANK4ukMHVhDHeqE2AXL9pP8oJniixuTs5n5FsXmOdp1MRIV+DOH1HH0EEMzsMYHfRnGlo446yMZbvVNilxygelHQ8UWtx2qM66/VSGGL66lUD1J6/GSriwspUAUnXvjkwBJIPAripcQUSoioqjs8/Bx9nfnSxnq/q9n1222LPFKvwtpaOBkSfx41dJbusxIMawXQcJJSVhSpFsGhWuARJxTONNhZb7JZkyjRPsKanxql/+F+ol/QGGdL1Orn2jNufykgg+xH8lcH+OEK
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:17:00.0746
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dd2fc223-2f57-4d33-c82f-08df5cce869f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PPFCF459EC28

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
index 48eb6acc1e87..44504087b2b6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch.h
@@ -235,7 +235,7 @@ struct mlx5_vport {
 
 	struct mlx5_vport_info  info;
 
-	/* Protected by either the shared devlink (dev->shd) lock or by
+	/* Protected by either the devlink_shd lock (when available) or by
 	 * esw->state_lock. See esw_assert_qos_lock_held() for more details.
 	 * The Vport QoS can either be disabled (sched_node is NULL) or in one
 	 * of three states:
@@ -413,9 +413,9 @@ struct mlx5_eswitch {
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

