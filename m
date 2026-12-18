Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797574620;
	b=OTQDnhX3+uKHRAdArXZzR9gKMZeyvmttiFPt3s3/p4xJkTTqquqQ+RtYCJ+iGxtHG6XG
	 94TahyF6OqUtj5DDj2mF6rkZuFeB2rkxBLNIJ+oBXK6xjbC/tvZ80A7LVHg7zhLeMeFWc
	 phMzA/UWUNJLsfIa2kp4qDPqCf5YFV618xzwuDo9n3qOUtFKiO/Ad2R2GJrn1PH1tTA3P
	 cqgkltG6K/Pvvx3HPNkTMaZK7YOA+LzMCJAgdlTwbU+2LioqkWtLy+swZOu39sf84HD4x
	 2yzPNdT7FWRvdaWHJGmlXVN36Owv959pCWA8tbdQTWhQgEWroiVxO2xAuE6g0vrroyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574620;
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
	bh=Ut2/Dr7znSDSGzU/F3+B9R7OkS03vxMoFvSIqBk3meg=;
	b=Abhf4oHWQV62pYNSPCBqdpCyo9RHDXhYM12IjfwIBel/uznSZrUn6XN5Aprt8v9+4Vr8
	 yXHKKWXJxAyqxybrbGrumuwTkesbWaUzM0bYA6cSMgZVptk7kYGTMpl7IauxfvTauhGCT
	 gsJpRB5KMryjPwCQLTCIdLF9EbNxbSILbZ/lzWmtToze0GDACrELbi9PTEx61wVK7JDTq
	 ECgl6MgLsCWuAAnRey2qvBwdXd5yNMGKUQuFMd4HsZDDTT3GvxrcJmy33zsLo+BSLLXqn
	 1a9w3YkjAbXeYa77dditv/Jdp1F+d/W3ZGFc7OXXGek5amhLxtzEEHZlKtSr5eWap9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dLYEOXFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.2
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010002.outbound.protection.outlook.com [52.101.46.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0EB606A31D;
	Fri, 18 Dec 2026 06:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dLYEOXFh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q/czmbC10jYkuKLLRoqfzUgjS1etlmlTGCXEP/tl3zcDvm9KebFaz8xNXJlWbEpy+b2jWDNjx8GulCH1CasOHi50e2hCftG1IoVF4iXLKtFopsd4APg3uQJRcpWdLqUoDGj2RPFB/9jFE6nnIJr4uLRSP75L3ZvK+hNjUhYtb2CT9NMxZDs7fGEbNNszatsrxl71rPOaBK+WCQuynJ+kYVaJ6CjyGYCh80gRrSgEbBN3j9IKYPWQAqfb7ZtiHztuT5CDLwr55yL2CgkkNmFMsbHr+qUEOkLIMYvIO5LGW9GnPJ8mamUNwpaK5cxLThrY9OLPcs51urHXopl59YvL7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ut2/Dr7znSDSGzU/F3+B9R7OkS03vxMoFvSIqBk3meg=;
 b=iiGJ/3obinaUJVd3qgvN0mgnwqMaLgfD6I7dNm24+WysneXpBxOrs3iZF+MCOUKt+zzzciwv3pFw7ERHjbbiDVqjff2WgDcZscqCJhKd/A+6Urgj2dRj0sQZXNhidvEnNsGuP4gLaEaKLTol7tlcNu5uZmr2KE2uumHtolPBoQUbY5jupN94etqPDlVlgpiAQyrR9VqBqHhph0H4SFWq4Up6mO2CS8u4sfxfZ+BOlzWRy5If/QzfqtMma8Vr73qrEge3QS8EhcvZKuTqMt7L6irrJdK4FG35Db9vu0qMsDX/IWmEFZvW42aDH0qg5nJ0n+gkrgduAQ4NZ6tpdE0b7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ut2/Dr7znSDSGzU/F3+B9R7OkS03vxMoFvSIqBk3meg=;
 b=dLYEOXFhOv/uwMf3mZBqjtMj1CYd8Zh0F+b5H3RIpPwYte7dKNNZd0TTTP+2Tb0AUTr3On0CCL/z71jbxA22BwECqPrrvJBx9K6WC9JbJxNrGw7GjJCTLQP8r7lLmWaooPVpT5tiM55QHVHB2KTbwn7yX6bu31t1n9PuLeoBEcDvQHZ98WaIlQPxdiPwmQoWZaJ/s07MoNdRa4PVU9rGjNYyYZ5RBckfk4kQ4QIh9MANFRK1ng2V2l1GKPUPY3vJrLm+n4wBRHDdPbSApvdjsUjZu3aIicSKwXkUpm/MBMhTsYGsX+cFrdWzd0mvY5rDKqFrOYNA/9CyMbV2/c6GtQ==
Received: from BY1P220CA0044.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59e::10)
 by CY1PR12MB9698.namprd12.prod.outlook.com (2603:10b6:930:107::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 06:16:51 +0000
Received: from PH7PEPF00000014.namprd21.prod.outlook.com
 (2603:10b6:a03:59e:cafe::6d) by BY1P220CA0044.outlook.office365.com
 (2603:10b6:a03:59e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:16:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 PH7PEPF00000014.mail.protection.outlook.com (10.167.243.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Fri, 18 Dec 2026 06:16:50 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:16:33 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 22:16:33 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 22:16:27 -0800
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
Subject: [PATCH net V2 1/3] devlink: Lock the shared instance directly for cross-device rates
Date: Fri, 18 Dec 2026 08:16:14 +0200
Message-ID: <20261218061616.2263829-2-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF00000014:EE_|CY1PR12MB9698:EE_
X-MS-Office365-Filtering-Correlation-Id: 99f356a9-4a7f-409e-69ea-08df5cce80b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|7416014|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261022105027099003|261009223027099003|261026121527099003|261021123027099003|261102130727099003|261021121427099003|261102123227099003|261021135927099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2sEwnJLhzAjV5JdOmkymN26a4o/m+2RFBqM9c5CyhXjN0t2A9Db2Rde+DmxIki5uZqv8jBMsLKrpjSKt+YQYCFxqA54e/QDUSKJwtm19PCwbcguKF3T6mmkkmq/kklWHdac+UjIiZKWnElBn6HW/Qhe8PPc4PDMCmOXZMObaXobt8rok7xRS93uHSUbZU5RPwDAlARPchw2Use2s/xcOMc2Ng7HlIChaOTq95XBEqC+j9Fo+DJ6PA85jELfPcnAy6xIpNZgvrWuSHXBSOUY+6zhmO0osn7whCddhV+O0PgrFNmONTQJAcyY6FTO1s+t0rLli7U3EYksFnqUCkHVbAq57DG5pjgwEh9avvu4OXONAdGjdebQ81jUiydM8qqI7Oqk3xhfmvMIlxXL0eQe+hVDLFteCd0yx3OQKMhLQDFOFx858hOYhs3aMtm+gsJA7B6ME3UbJiC/1JYVN/5e4NH6IQnsgvBywzjscwPGKeOTHzvUieaIuEvKXB1l2KvQYMCOJh5Nfz7D/Nk5sG8jppFbtc0D3+8TjY/WCUWd367T+ip5+fE9xo5EuKsqVSleQOo1/bpio9XFJPbU5E363gC+OQqWTbMcNnFALgYRrHM4VxG+CgeWBHviHfTJYg3GOXjAbMuZPvMFn8z8PBUPNbpOxgXF5dZIad6wSUYXcSzmecJiLJ4WamQ/z7iaNci8AbyDREatxkT1AATSjKdLr1A==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(7416014)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261021123027099003)(261102130727099003)(261021121427099003)(261102123227099003)(261021135927099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vGhGaTc5uyxNQ8FG0l7VdKIzws9LiVbzK/ppkA7JT025kiDChfpQ6MpiNjrB1biJgDWnLRJVck46anWNldOGZ0Kb16mzdiORozbOFjci90D73wsRnxQd6FYrbLXIZ9Tm3bgpj5dFUcuWhfBUfEVOfQMAKILOLRUxQgIJ0OMboI1W/5sgSKpC+RnXayxDnG82ImrbrZbTEKBkeoFHqFHLtf4LfGAMIP7KuFiRZMdoeLrqwgilmKnnJwkujxArAksmYC4BS7b8vqM73NXYXKmBn00M/B3oSW7vXHzx4bPLqa9c15mj1gPN1ik89yNSb6X2aNHgcgQMxSic3uTvOUyg1YQ/E9Ved+Hk/5K42EssUbKqFBswztaYka0sfh+uN6K4lfx5iY9loIvJ3EfeC2rcZcMwcz65xrEEeqFkliEVuSaSOM9mmZL+DEq5fbbmwS6t
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:16:50.1288
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99f356a9-4a7f-409e-69ea-08df5cce80b2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000014.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9698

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
index 16bf6a7d25d9..5b54737bbf25 100644
--- a/Documentation/networking/devlink/devlink-shared.rst
+++ b/Documentation/networking/devlink/devlink-shared.rst
@@ -45,6 +45,7 @@ The following functions are provided for managing shared devlink instances:
 * ``devlink_shd_get()``: Get or create a shared devlink instance identified by a string ID
 * ``devlink_shd_put()``: Release a reference on a shared devlink instance
 * ``devlink_shd_get_priv()``: Get private data from shared devlink instance
+* ``devlink_shd()``: Get the shared devlink instance a devlink instance belongs to
 
 Initialization Flow
 -------------------
diff --git a/Documentation/networking/devlink/index.rst b/Documentation/networking/devlink/index.rst
index 03f49389a755..db34d828726d 100644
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
index 7abd23376319..a1d02c957219 100644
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
@@ -1675,6 +1675,7 @@ struct devlink *devlink_shd_get(const char *id,
 				const struct device_driver *driver);
 void devlink_shd_put(struct devlink *devlink);
 void *devlink_shd_get_priv(struct devlink *devlink);
+struct devlink *devlink_shd(const struct devlink *devlink);
 
 /**
  * struct devlink_port_ops - Port operations
diff --git a/net/devlink/core.c b/net/devlink/core.c
index 9b844e0c1bd2..a07c783f24c4 100644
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
@@ -401,6 +385,53 @@ struct devlink *devlinks_xa_lookup_get(struct net *net, unsigned long index)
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
@@ -410,6 +441,7 @@ int devl_register(struct devlink *devlink)
 	ASSERT_DEVLINK_NOT_REGISTERED(devlink);
 	devl_assert_locked(devlink);
 
+	devlink_shd_inherit(devlink);
 	xa_set_mark(&devlinks, devlink->index, DEVLINK_REGISTERED);
 	devlink_notify_register(devlink);
 	devlink_rel_nested_in_notify(devlink);
@@ -544,6 +576,8 @@ void devlink_free(struct devlink *devlink)
 	WARN_ON(devlink_rates_check(devlink, NULL, NULL));
 	devl_unlock(devlink);
 	devlink_rel_put(devlink);
+	if (devlink->shd && devlink->shd != devlink)
+		devlink_put(devlink->shd);
 
 	WARN_ON(!list_empty(&devlink->trap_policer_list));
 	WARN_ON(!list_empty(&devlink->trap_group_list));
diff --git a/net/devlink/devl_internal.h b/net/devlink/devl_internal.h
index 798e707002b9..28fdf945de1a 100644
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
@@ -306,6 +309,7 @@ void devlink_traps_notify_register(struct devlink *devlink);
 void devlink_traps_notify_unregister(struct devlink *devlink);
 void devlink_rates_notify_register(struct devlink *devlink);
 void devlink_rates_notify_unregister(struct devlink *devlink);
+void devlink_rates_shd_move(struct devlink *devlink, struct devlink *shd);
 void devlink_linecards_notify_register(struct devlink *devlink);
 void devlink_linecards_notify_unregister(struct devlink *devlink);
 
diff --git a/net/devlink/rate.c b/net/devlink/rate.c
index e727c8b8b33e..260224132100 100644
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
@@ -999,10 +1010,10 @@ void devl_rate_nodes_destroy(struct devlink *devlink)
 		     devlink_rate->parent->devlink != devlink))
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
index 85acce97e788..d4e376eca1f3 100644
--- a/net/devlink/sh_dev.c
+++ b/net/devlink/sh_dev.c
@@ -50,6 +50,8 @@ static struct devlink_shd *devlink_shd_create(const char *id,
 		goto err_devlink_free;
 	shd->priv_size = priv_size;
 	refcount_set(&shd->refcount, 1);
+	/* Shared instances belong to themselves. */
+	WRITE_ONCE(devlink->shd, devlink);
 
 	devl_lock(devlink);
 	devl_register(devlink);
-- 
2.44.0

