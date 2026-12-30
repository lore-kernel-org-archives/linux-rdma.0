Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798666461;
	b=poddIZXzE3UiD4S1kJD3sw5VA1p1p6cZEYWCFZdP5aYgE5zjfZjUSAEHPjRd67+HAsTI
	 qR3LZPcarM7dCU3LvB5tDzfUhenO8AU/VRHmK8iM5kyXfu+LLP7Kqwplx4rHujXz9DcZ7
	 /WEMCfVoWbgh096KsZb1xyOqPOi/qeXnoG2HFBffgX9LBI3EcDhJ3jZZv9staK10TCYwC
	 q6hQLRpMyJps1I1nQ8UZ2p3/8AAfxSbrOJ4Y5Fk6NUGJl58F1NLKXwmzZoWXP9d1UwEIe
	 NGlibPgRzwmK1LipZpeRuUjEb+9HBEWjluccCRVvM9bZBUe00R2O34L8066OwpCWYMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666461;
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
	bh=X4wHfz8x9bZ9kcoYquI6LxPcUQ6EtfLfj68TTtQlJ6I=;
	b=P4X6YsZgENESn7/TDPlQBC4rRuLTTJpSZgQO6Xbpp95ET1POnFC6FoHhpsLrHtePpk37
	 +4EssS8kuZyXQxxtk1RSPzFeA0HKzc0KibNhm6L64yNurbcgwIjrDGRcKSJkddHqU7aql
	 sa76LLDd6WC52j8vfThxWE2ms5XDtLSYujgacAMle7fu8w2Y7Ofa2C8QoN/2GRzzeszcr
	 AIO7uO/UGgHDpEM3t/4fixz9kaFuRO2+RIFhddxAdF+pn4UplSb6wX+G2Hs5FYAJp1vuo
	 /2Bqy6XQkrCp7uflYbiIYjLvLyKB5ms+4TBgqabMiV0F9n8otCPUxTF+npe5z6f72dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YVzqTJ9l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.9
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011009.outbound.protection.outlook.com [52.101.52.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C75606A683;
	Wed, 30 Dec 2026 21:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C75606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YVzqTJ9l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LuWZGAqWSak74V9wuDHqKAlOJjE7/1fBsV/GKqdFAfhIES1WCxShbM2dSPTd61yl3arSv7Xp0MkyqzgfGkHqSLbU47Ro2GGpAUPICsY+VQmIykgJ/E5n76puvSWVFrmE43nTimS4CzcKmId231l/SS/rqaRCWJNI62HeAkvlisz4GMCsAUtxDLxZuQ/G1ZuIwFSY7chj8YwBnhsCUjH1RyarzNKUmfuN73jyw2DRoW9B78uoYQwoNH7HBp0QOnsAY8ojuxxQOLNeEUaoY1JUCIHeSlyA2F7TMBJ8fkAza/VobOx6RSvo8wT9b10u0SSl+9JkFUR3sedoViEoj8Aaqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X4wHfz8x9bZ9kcoYquI6LxPcUQ6EtfLfj68TTtQlJ6I=;
 b=d7A43YKVz7myAoDLLX/29expCfaqbe/H1MF8Gu2fuRwkCLT4Q6J7RDeVqtK67RnsM/VS8cyeCoxplg880vSjydCVqTqgyojworCMYBWCMQEhz4Q1lsfK8EOHCrfN0MTqNF9zzx+2eZWTiU4YRcE80ZQv/e7PgvqXnYO+oVNqeXaVUNn59gnMk5DvdXeogoHUdT+igokwFAoJa4VW4Fl66cVs160vWVAY2knYYYI6IgyL9umFeXSl0Kd0l/hhfe9y7FjoGB6LCOpLTUGD3KfDDiI1Z0uHJaapXA71TpuymxzcLk6Y5u9uEHU8eYxx5NEoFPw4qx2XzMKsH72Hgh/5vA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X4wHfz8x9bZ9kcoYquI6LxPcUQ6EtfLfj68TTtQlJ6I=;
 b=YVzqTJ9l22OPtJWQlbMi+eNzB1V7NZV/DkH6Z8ueOaeDBnrQ9kBE6NGlxivL/zUuaQCVYPC2+og0HRBk6FhkS/P+rW9PIPtR2hhAJ9CMwhd8gLYxPEZYzfgWZxGxxFZIPyY0Y1LSKzcQnv7jM1R6Wd96w57sSJIEgDSuLfXjRKi3sJMsxnaEK6qW6MG1/TbePDa8sOn0STwQTP2foD5Xtra7VkyP7BnfB29Ful35IDEj1FHFE1ysn+sH/kRsfkROnCypsWFD099O+uk4mAqyG8d5dPPa/Pk3vGb/WSmw84FW48qy/vV7y93OGVsUyhHGDOKOSTzZjAzUBjs5ofa5vg==
Received: from IA1P220CA0018.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:464::9)
 by DM6PR12MB4314.namprd12.prod.outlook.com (2603:10b6:5:211::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 21:34:14 +0000
Received: from IA0PEPF00000037.namprd03.prod.outlook.com
 (2603:10b6:208:464:cafe::49) by IA1P220CA0018.outlook.office365.com
 (2603:10b6:208:464::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 21:34:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000037.mail.protection.outlook.com (10.167.249.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 21:34:13 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:33:55 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:33:54 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 13:33:48 -0800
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
Subject: [PATCH net V3 1/3] devlink: Lock the shared instance directly for cross-device rates
Date: Wed, 30 Dec 2026 23:33:25 +0200
Message-ID: <20261230213327.2076142-2-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000037:EE_|DM6PR12MB4314:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e0966cf-0711-49a4-dd22-08df66bca64d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|36860700016|23010399003|376014|7416014|1800799024|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261102130727099003|261026140227099003|261026121527099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SJKXHcSX8kkx3vCDNgblIEo1DRQGjPcvg5Ff0ZzUx4ekWpzt42YzXx4OgJDQeSDlKeXZig1Sjwz0oCVYO+ongFtK6eBfmYUzKlMvi42eZmiD443bLNwAFlu9/DnP5cZmxDtu93j1K0x7Aat9GoWWdA/CjCxdiIo4mnBihHynQ/2Yq7LnOBhUfzd4jQzwPzEu9tOhjvqY+MWKyhtIAfudnXVd8FaaJqFIH7z4pAgD2WahS757z0jBVYPnWHsvga+LxKyvU/irF7cbgvN3xaCw55UyAkxCitJwkp8MC7RU1ns9JHmgwyoALPBQjwEC2ROM7Gx/znrIQuqpwZ8CNNOxmh3Gv1e2+8OHcZTr1Ra5ThsDtUtP+q8reC/v4tqaEJRsGYs+RZtiuiHhrmHzARrFB8Qs+U6TgJR4qsE0t0ovsjZAZ0D9I77NvfM3GaDCPctjDpfOqj+ocsocHzGdpjdyot9uo/oiKJ0gJkgl77RSwyEnGp5y76lDiyZu1B0OQCaH3LBMLsUorQXuBFKsQi1kjkAbCxn6JQjxwy/6dpeYEsH3UX9v3ncYPDWLv8Oz2FN/tjo+kGRq+t9TCtfZ8Khw8rr5bnTizE+dr3VLsoal7IBwT/8BocUgjjPWhAFBIDXR82qd1331pCZNMYmbdbBaNPfLiPRUq4S4w4jkEzD2mlspxEwggM+4oUJFNGrs+7/BGTNY2G1lWbpNC9RMZEo+nQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261102130727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VzV1LqPsKinIu5b2QU46VR1Ij4i6gILqhfRZj8qwiNNPi72v/pte4wfC4Lu3JHGXQ6kAM2CZug9b6to96EYT2SJid/P4NuKhTZ46AkVGuX6aZayV5i9LuL34ug6Vloh9VAh722dW/1+/J8He7+xOI8ipW9oYJNdUeiGavWPzGPVDaKWK588LprQ70reXzafOV3w8PZuGQLPqzMpsMx/nRQ2VwM22hYBFwq4/K0WhBzF/xuf6OD8Pz0B2a6bmW6OZce+7PnIjKYqIXB464t8FxQSE24VXChoRSqKL9EUWtivl/DSdrby8Yt4M8+Y3tjIKy1huYYhMDU04d+fuHJlM3AnfyroYpBwc/Yo2iGfTdZesF79G+B2u1cVkcPydw/FGUCvpOcEiLlFs2Q4KRE4eYj+z8iSTuzp846S8lEANmQzOktLzrnDiGF0AEYHOueTH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:34:13.8162
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e0966cf-0711-49a4-dd22-08df66bca64d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000037.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4314

From: Cosmin Ratiu <cratiu@nvidia.com>

Since the referenced commit, devl_rate_lock() walks up the nested
devlink chain, locking each nested-in instance in turn, to find the
topmost instance where rates are stored.

This deadlocks on mlx5 (where nesting is SF -> PF -> shd), when a SF
add/remove concurrently runs with its parent PF unbind/reload:

  kworker (mlx5_vhca_event0)          PF unbind / devlink reload
  devl_lock(SF)                       devl_lock(PF)
  devl_unregister(SF)                 mlx5_unload()
   devlink_rates_notify_unregister()   mlx5_vhca_event_stop()
    devl_rate_lock()                    flush_workqueue()
     devl_lock(PF)  <- blocks            <- waits for kworker

Intermediate instances are only locked to safely walk the chain, while
devlink rates in shd are protected by its instance lock alone.

So fix that by removing the need to walk up the chain and avoiding the
deadlocks. This is done with:
- making the topmost instance explicit as struct devlink::shd.
- providing an accessor for it: devlink_shd().
- inheriting shd from the nested-in devlink at register time.
- refactoring devl_rate_lock() to use the saved shared instance directly
  instead of walking up the chain.

Besides avoiding the above deadlocks, this fixes a couple of latent
issues and makes the devlink infrastructure more robust since the
instance storing the rates is now fixed at register time instead of
depending on the registration state of the chain of instances between
itself and shd:
- devlink_free() runs after unregistration unlinked the instance from
  its nested-in instance, so devlink_rates_check() only checked its
  own rates, missing any rates stored in shd. It now works correctly.
- devl_rate_nodes_destroy() could in theory miss destroying rate nodes
  if called after unregistration. No in-tree driver does this currently,
  but it now does the correct thing since the instance storing the rates
  is now fixed for the lifetime of an instance.

Rates created before registration (technically possible with the current
API, but not done by any driver) are moved to the shared instance when
it is inherited.

Without a shared instance, rates are now always stored locally, so
cross-device rate parents are only possible among instances belonging to
the same shared instance, as originally intended.

Export devlink_shd() for drivers and document the locking rule.

Fixes: 6bbd1bce3099 ("devlink: Allow rate node parents from other devlinks")
Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../networking/devlink/devlink-shared.rst     |  1 +
 Documentation/networking/devlink/index.rst    |  8 +++
 include/net/devlink.h                         |  7 +-
 net/devlink/core.c                            | 66 ++++++++++++++-----
 net/devlink/devl_internal.h                   | 12 ++--
 net/devlink/rate.c                            | 61 ++++++++++-------
 net/devlink/sh_dev.c                          |  2 +
 7 files changed, 109 insertions(+), 48 deletions(-)

diff --git a/Documentation/networking/devlink/devlink-shared.rst b/Documentation/networking/devlink/devlink-shared.rst
index f8b2a3d8aa82..22c3f1eb450b 100644
--- a/Documentation/networking/devlink/devlink-shared.rst
+++ b/Documentation/networking/devlink/devlink-shared.rst
@@ -46,6 +46,7 @@ The following functions are provided for managing shared devlink instances:
 * ``devlink_shd_put()``: Release a reference on a shared devlink instance
 * ``devlink_shd_get_priv()``: Get private data from shared devlink instance
 * ``shd_priv_to_devlink()``: Get shared devlink instance from its private data
+* ``devlink_shd()``: Get the shared devlink instance a devlink instance belongs to
 
 ``devlink_shd_get()`` returns ``ERR_PTR()`` on failure.
 
diff --git a/Documentation/networking/devlink/index.rst b/Documentation/networking/devlink/index.rst
index be0d59cbaa3c..74bd75d33378 100644
--- a/Documentation/networking/devlink/index.rst
+++ b/Documentation/networking/devlink/index.rst
@@ -46,6 +46,14 @@ sure to respect following rules:
 The nested devlink info is exposed to the userspace over object-specific
 attributes of devlink netlink.
 
+A shared devlink instance (see ``devlink_shd_get()``) is inherited at
+register time by instances nested in it, directly or indirectly, provided
+their parent is already registered. It can be obtained with
+``devlink_shd()``. Devlink core may take the shared instance lock while
+holding a nested instance lock, without taking the locks of intermediate
+instances. Hence, the shared instance lock must not be held while waiting
+for any nested instance to be torn down.
+
 Interface documentation
 -----------------------
 
diff --git a/include/net/devlink.h b/include/net/devlink.h
index 98bdde4f72ca..6f7968b4efc5 100644
--- a/include/net/devlink.h
+++ b/include/net/devlink.h
@@ -1599,10 +1599,10 @@ struct devlink_ops {
 				    void *priv_child, void *priv_parent,
 				    struct netlink_ext_ack *extack);
 	/* Indicates if cross-device rate nodes are supported.
-	 * This also requires a shared common ancestor object all devices that
-	 * could share rate nodes are nested in.
+	 * This also requires a shared devlink instance (see devlink_shd()) all
+	 * devices that could share rate nodes belong to.
 	 * If enabled, rate operations may be called on an instance with only
-	 * the common ancestor lock held and *without that instance lock held*.
+	 * the shared instance lock held and *without that instance lock held*.
 	 * It is the driver's responsibility to ensure proper serialization
 	 * with other operations.
 	 */
@@ -1705,6 +1705,7 @@ struct devlink *devlink_shd_get(const char *id,
 void devlink_shd_put(struct devlink *devlink);
 void *devlink_shd_get_priv(struct devlink *devlink);
 struct devlink *shd_priv_to_devlink(void *priv);
+struct devlink *devlink_shd(const struct devlink *devlink);
 
 /**
  * struct devlink_port_ops - Port operations
diff --git a/net/devlink/core.c b/net/devlink/core.c
index b565db8ec793..50d2b7cc21fe 100644
--- a/net/devlink/core.c
+++ b/net/devlink/core.c
@@ -67,22 +67,6 @@ static void __devlink_rel_put(struct devlink_rel *rel)
 		devlink_rel_free(rel);
 }
 
-struct devlink *__must_check devlink_nested_in_get_lock(struct devlink *devlink)
-{
-	devl_assert_locked(devlink);
-	if (!devlink->rel)
-		return NULL;
-	devlink = devlinks_xa_get(devlink->rel->nested_in.devlink_index);
-	if (!devlink)
-		return NULL;
-	devl_lock(devlink);
-	if (devl_is_registered(devlink))
-		return devlink;
-	devl_unlock(devlink);
-	devlink_put(devlink);
-	return NULL;
-}
-
 static void devlink_rel_nested_in_notify_work(struct work_struct *work)
 {
 	struct devlink_rel *rel = container_of(work, struct devlink_rel,
@@ -414,6 +398,53 @@ struct devlink *devlinks_xa_lookup_get(struct net *net, unsigned long index)
 	return __devlinks_xa_find_get(net, &index, index);
 }
 
+/* Inherit the shared instance from the nested-in instance, if any. */
+static void devlink_shd_inherit(struct devlink *devlink)
+{
+	struct devlink *parent, *shd = NULL;
+	unsigned long index;
+
+	if (devlink->shd || !devlink->rel)
+		return;
+
+	/* Registered mark is cleared under xa_lock before devlink_free(), so
+	 * a registered parent still holds its shd reference here.
+	 */
+	index = devlink->rel->nested_in.devlink_index;
+	xa_lock(&devlinks);
+	parent = xa_load(&devlinks, index);
+	if (parent && xa_get_mark(&devlinks, index, DEVLINK_REGISTERED)) {
+		shd = parent->shd;
+		if (shd)
+			refcount_inc(&shd->refcount);
+	}
+	xa_unlock(&devlinks);
+
+	if (!shd)
+		return;
+	devlink_rates_shd_move(devlink, shd);
+	WRITE_ONCE(devlink->shd, shd);
+}
+
+/**
+ * devlink_shd - Get the shared devlink instance a devlink instance belongs to
+ * @devlink: devlink
+ *
+ * A shared devlink instance belongs to itself. Other instances inherit the
+ * shared instance of the instance they are nested in when registered.
+ * Once set, the returned pointer is immutable and valid until devlink_free()
+ * of @devlink, but the shared instance may already be unregistered by its
+ * last devlink_shd_put(). No reference is taken, so don't pair with
+ * devlink_shd_put().
+ *
+ * Return: shared devlink instance or NULL.
+ */
+struct devlink *devlink_shd(const struct devlink *devlink)
+{
+	return READ_ONCE(devlink->shd);
+}
+EXPORT_SYMBOL_GPL(devlink_shd);
+
 /**
  * devl_register - Register devlink instance
  * @devlink: devlink
@@ -423,6 +454,7 @@ int devl_register(struct devlink *devlink)
 	ASSERT_DEVLINK_NOT_REGISTERED(devlink);
 	devl_assert_locked(devlink);
 
+	devlink_shd_inherit(devlink);
 	xa_set_mark(&devlinks, devlink->index, DEVLINK_REGISTERED);
 	devlink_notify_register(devlink);
 	devlink_rel_nested_in_notify(devlink);
@@ -557,6 +589,8 @@ void devlink_free(struct devlink *devlink)
 	WARN_ON(devlink_rates_check(devlink, NULL, NULL));
 	devl_unlock(devlink);
 	devlink_rel_put(devlink);
+	if (devlink->shd && devlink->shd != devlink)
+		devlink_put(devlink->shd);
 
 	WARN_ON(!list_empty(&devlink->trap_policer_list));
 	WARN_ON(!list_empty(&devlink->trap_group_list));
diff --git a/net/devlink/devl_internal.h b/net/devlink/devl_internal.h
index ba3798fee416..7487760d92b4 100644
--- a/net/devlink/devl_internal.h
+++ b/net/devlink/devl_internal.h
@@ -62,6 +62,13 @@ struct devlink {
 	struct rcu_work rwork;
 	struct devlink_rel *rel;
 	struct xarray nested_rels;
+	/* Shared devlink instance this instance belongs to, or NULL.
+	 * Points to self for shared instances. Otherwise, inherited from the
+	 * nested-in instance at register time, if that is already registered.
+	 * Immutable once set and referenced (if != self) until devlink_free(),
+	 * though the shared instance may be unregistered before that.
+	 */
+	struct devlink *shd;
 	char priv[] __aligned(NETDEV_ALIGN);
 };
 
@@ -136,10 +143,6 @@ typedef void devlink_rel_notify_cb_t(struct devlink *devlink, u32 obj_index);
 typedef void devlink_rel_cleanup_cb_t(struct devlink *devlink, u32 obj_index,
 				      u32 rel_index);
 
-/* Returns the locked+referenced nested-in instance or NULL. */
-struct devlink *__must_check
-devlink_nested_in_get_lock(struct devlink *devlink);
-
 void devlink_rel_nested_in_clear(u32 rel_index);
 int devlink_rel_nested_in_add(u32 *rel_index, u32 devlink_index,
 			      u32 obj_index, devlink_rel_notify_cb_t *notify_cb,
@@ -308,6 +311,7 @@ void devlink_traps_notify_register(struct devlink *devlink);
 void devlink_traps_notify_unregister(struct devlink *devlink);
 void devlink_rates_notify_register(struct devlink *devlink);
 void devlink_rates_notify_unregister(struct devlink *devlink);
+void devlink_rates_shd_move(struct devlink *devlink, struct devlink *shd);
 void devlink_linecards_notify_register(struct devlink *devlink);
 void devlink_linecards_notify_unregister(struct devlink *devlink);
 
diff --git a/net/devlink/rate.c b/net/devlink/rate.c
index 66c2a47605a7..c8e5ca77c4eb 100644
--- a/net/devlink/rate.c
+++ b/net/devlink/rate.c
@@ -30,34 +30,27 @@ devlink_rate_leaf_get_from_info(struct devlink *devlink, struct genl_info *info)
 	return devlink_rate ?: ERR_PTR(-ENODEV);
 }
 
-/* Repeatedly walks the nested devlink chain while cross device rate nodes are
- * supported and finds the topmost instance where rates should be stored.
- * That instance is locked, referenced and returned.
- * When cross device rate nodes aren't supported the original devlink instance
- * is returned.
- */
+static bool devlink_rates_cross_dev(const struct devlink *devlink)
+{
+	return devlink->ops && devlink->ops->supported_cross_device_rate_nodes;
+}
+
+/* Locks and returns the instance where rates of 'devlink' are stored. */
 static struct devlink *devl_rate_lock(struct devlink *devlink)
 {
-	struct devlink *rate_devlink = devlink, *parent;
+	struct devlink *shd = devlink_shd(devlink);
+	struct devlink *rate_devlink;
 
 	devl_assert_locked(devlink);
 
-	while (rate_devlink->ops &&
-	       rate_devlink->ops->supported_cross_device_rate_nodes) {
-		parent = devlink_nested_in_get_lock(rate_devlink);
-		if (!parent)
-			break;
-		if (rate_devlink != devlink) {
-			/* Unlock intermediate instances. */
-			devl_unlock(rate_devlink);
-			devlink_put(rate_devlink);
-		}
-		rate_devlink = parent;
-	}
+	rate_devlink = shd && devlink_rates_cross_dev(devlink) ? shd : devlink;
+
+	if (rate_devlink != devlink)
+		devl_lock(rate_devlink);
 	return rate_devlink;
 }
 
-/* Unlocks and puts 'rate devlink' if different than 'devlink'. */
+/* Unlocks 'rate devlink' if different than 'devlink'. */
 static void devl_rate_unlock(struct devlink *devlink,
 			     struct devlink *rate_devlink)
 {
@@ -65,7 +58,6 @@ static void devl_rate_unlock(struct devlink *devlink,
 		return;
 
 	devl_unlock(rate_devlink);
-	devlink_put(rate_devlink);
 }
 
 static struct devlink_rate *
@@ -264,6 +256,25 @@ void devlink_rates_notify_register(struct devlink *devlink)
 	devl_rate_unlock(devlink, rate_devlink);
 }
 
+/* Called at register time, before 'devlink' starts belonging to 'shd'.
+ * Rates created before register are stored locally. When cross device rate
+ * nodes are supported, they must be moved to the shared instance, where they
+ * will be looked up from now on. They can only have parents among themselves,
+ * so the hierarchy stays intact.
+ */
+void devlink_rates_shd_move(struct devlink *devlink, struct devlink *shd)
+{
+	devl_assert_locked(devlink);
+
+	if (!devlink_rates_cross_dev(devlink) ||
+	    list_empty(&devlink->rate_list))
+		return;
+
+	devl_lock(shd);
+	list_splice_tail_init(&devlink->rate_list, &shd->rate_list);
+	devl_unlock(shd);
+}
+
 void devlink_rates_notify_unregister(struct devlink *devlink)
 {
 	struct devlink_rate *rate_node;
@@ -1007,10 +1018,10 @@ void devl_rate_nodes_destroy(struct devlink *devlink)
 		    devlink_rate_is_node(devlink_rate))
 			continue;
 
-		/* This could destroy rate objects on other devlinks in the
-		 * same hierarchy under 'rate_devlink'. This is safe because
-		 * the shared common ancestor is locked so there can be no
-		 * other concurrent rate operations on devlink_rate->devlink.
+		/* This could destroy rate objects of other devlinks stored in
+		 * 'rate_devlink'. This is safe because 'rate_devlink' (the
+		 * shared instance) is locked so there can be no other
+		 * concurrent rate operations on devlink_rate->devlink.
 		 */
 		ops = devlink_rate->devlink->ops;
 		if (devlink_rate_is_leaf(devlink_rate))
diff --git a/net/devlink/sh_dev.c b/net/devlink/sh_dev.c
index 4f1b2f24b755..6843fc8a2b63 100644
--- a/net/devlink/sh_dev.c
+++ b/net/devlink/sh_dev.c
@@ -53,6 +53,8 @@ static struct devlink_shd *devlink_shd_create(const char *id,
 		goto err_devlink_free;
 	}
 	shd->priv_size = priv_size;
+	/* Shared instances belong to themselves. */
+	WRITE_ONCE(devlink->shd, devlink);
 
 	devl_lock(devlink);
 
-- 
2.44.0

