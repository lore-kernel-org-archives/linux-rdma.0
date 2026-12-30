Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798666471;
	b=Hp8vi9rKVrS7oP60Pf1dxUsupvQWiLCuBJrnBreZSoQZMawT1UGFcxYpWFDcZ+e5Jk74
	 rUCNUWErZR0s/jDvzq5mVZiyj5vf74i6wDRi3bnJ31Jb7njI8KBAfUwWu/Nqq2mig8k/u
	 D1IAey46N6UMz/0V5bjBpgmSrEiVt2Uy1sf8aT5geLeL+9sWCK///wdknnO0SEcLRSMZz
	 wM6aaj6+IwvUFzEnIT0rgU+iX3toHSgRrRQafD2oL4op93FSDj94UL4ckg5ufX64zqpkU
	 oS7Ad0l7Tka7+7rXgeEJtMyYBtK9oQcMxXkc75/Wqnoq9Cc1XC7YLqPCn96CBBA15aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666471;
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
	bh=ajViMQwXbmbxOT8Zd7tzzH+nxJGyAnsyxq2d9p79Ih8=;
	b=yyITDjkNd+7nUha4jQmCCPTLuQ+7wT9+vRtR5QFbGh5THkvy7lAibHveVTUp+q+1GecS
	 qFNez/iwzOjiAIVdiDarCQbCfFDZlPyXa0WXIP/AQWAwco9+URmwuG2K+GAhDAcIu98It
	 yHSLH79wpSLm8mR3nqA4BR1Q9JY7slxZNqzxERJ4rDPx1AswjorbUn7/o9In9NN/P+6Y0
	 420MpHKfjNyM3AnmxH2Wcclmc1ymtuYwV4j3X4xL9MCyWGO1qckJEEZPX8/Gb23QHd7UA
	 42qz2RuwkyBAGLppTXlX5xjqN7A7jZ+4t1TK9HE1FTxaAx+i2Ye4+rEW+58eTGvjH2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nlngezla;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.45
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011045.outbound.protection.outlook.com [52.101.52.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E304606A686;
	Wed, 30 Dec 2026 21:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E304606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nlngezla
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ejCKqPYECNARTf7VdQkm9FNTQRuzRlnLfmTP7Dz0d8V/JV491YWJfgjbP0ITIl9y5XDDKnwyfpEWq13kh4yoj9w4SLvVTSr5FF2l56we0CS6xlU7y6YAHwpOLAS7q3bRumqq+/PqjgG9f9xNWlAWwsxaEHsjr6CzeHjvcLuCGrDJSX26U7XWs3zsLzXZaqYt9PC+IiF+B2EhUZcrZ7nxtR0A39CyPtyTsb5rvw6HJVTuqLFl2t386yu5zBmeeEkPTvcnwO9eSQEFK0wzb+2nOD5TP0xg53ZbQRWS9BxokvsrhQGsG1NO6Wvdta8mYLqirhQm98oBw+Jra+5EVA+t7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ajViMQwXbmbxOT8Zd7tzzH+nxJGyAnsyxq2d9p79Ih8=;
 b=vS5i4e2u3nrooLcnLDgtLju9SDcLFBcuWla4btT8OiKQcPN2dgMBz+gpIfaR4Ot0MXTY4t7C3+T2JoA/NRPRbwGRMITKuXr1dSwUR0KeeCX0btH5AcUScWVD0PhoPUIpFATwcTCMQpoyq8ZOzdhCNnrl01D0RHPA68V4JipsCM0j8NJrpgTfNst1EyoN1TJn72Ff+GUs9wAlYoVLez91kx2/tbpBDpKmZ/pYMwsHMCe+7eFoD0AHzuVA40iYqpqtdPcFHp767PZYQeJ4HLc0SXdchjYyRK2NngTkIuHFl4pekI/s8fq3Flfn3Tfh568IL98KhjkhgjgXPM0Fx2ouvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ajViMQwXbmbxOT8Zd7tzzH+nxJGyAnsyxq2d9p79Ih8=;
 b=nlngezlaolaLahi0k1rrwPPZOl9IZ+1EsZHG28H9cij4NmYaRmDjLDBwzr2zi8/CtJbLsePFHJVNZaOB4t+H1QD6aAdKm1h6XPYe7077wndU0I0HdluzZsuqdVeENRWuaoJ1nrgZq1uQU6AQ6A94xPZbEvXfbrw77FKp42Kawx2rYLsMssGSrodeB9ar1uI2xaYuiurudyjPbP071wrOylFEzBwdSPE4CDv7ZWWMOHSEx1/yb1AI9RlE8Vj2bq1mpJ2q4O0wb2Gs2IXproj0N1OlgHHG48eZTZJ7OlA+WrFPJ895H5lP2OTcYUnbmOfMGAYJNn8/5ggiw7c3CMj4zg==
Received: from IA1P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:464::8)
 by DS6PR12MB324412.namprd12.prod.outlook.com (2603:10b6:8:498::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 21:34:19 +0000
Received: from IA0PEPF00000037.namprd03.prod.outlook.com
 (2603:10b6:208:464:cafe::1d) by IA1P220CA0014.outlook.office365.com
 (2603:10b6:208:464::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Wed, 30
 Dec 2026 21:34:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000037.mail.protection.outlook.com (10.167.249.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 21:34:19 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:34:01 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 13:34:00 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Wed, 30
 Dec 2026 13:33:55 -0800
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
Subject: [PATCH net V3 2/3] devlink: Restore parent -> nested instance locking order
Date: Wed, 30 Dec 2026 23:33:26 +0200
Message-ID: <20261230213327.2076142-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000037:EE_|DS6PR12MB324412:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c85bf5f-5fe2-4009-5c8c-08df66bca9a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|261223233116899003|36860700016|1800799024|11063799006|56012099006|18002099003|22082099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jastJNaEjPja6wXC878C+dB4ZunfjjKCI58/S6gyVnRmJQQ9qDv8KBK1VoGj3e6JL3+Xclhs60oNBZkusIi43KmdcoFl7QHqKEVGJqKmtfutwOuTN8RVVUb+cTOzUXgcaTaTLKeT00gA0scrw8uv8zZPlJHh01Vh2amCeFTZ9ltJfxmijQlm+Q/fwCfUK5MuOiJbyKkPeYmrjQ6S5Cljcc5CZU8oxtLXckxPzUxwze0xVOxh0A1qQHXxzLY/sYy9o22b1P2cO+ntQnGH+B/VUeUoPNpIk9y8v8AeiVntdTVr4tA+6W853YxliG4j/uT4UsBDFF4z1FtqoEr0Ce9I3VRmHCoDzgkYKMu3SUdpJjOwKBGRKiJdZfVutHVcWgZw8u94NG5XvCOENtkoRr8OaY57+LSRafCYT6kTMLdoHPIsA5UTMkzgU0oRYsoY0+SOBf6LpBQ72lhYdZ28IESpxFQHlZW9y2sffJ51GWfx7CIWfZJyXsUnqhujZ14EqErtnfo0/Y/nRmdT9/F8oXPyfwfuiamrw+2jydmljvn0P9JKjogVM+Hh6PiWbSaY8qXK8Rejp1PmWGYjD9rQRjCQI3tuH76KET6kLc+q1ndg/SYs+EJusnjM/4Pqo9CGo4QS9dRJGOO6/WudQ8AuIVos4JkDwBwhsMfVj12PevBk36iCI3t8a9cPhzHp2UWaPzfzZcTntjpcaFqt0X6JG+6S4g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(261223233116899003)(36860700016)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Koyze5i+YpbNWYw/0ChDXKK0yrp3S4A5022Q5kI9fwhm9ZinJHlmD2c3e/vKYRkF0d9PWMxqc+yBm+lHLv91LBOvH482kVVjwtXFLNM0bCYyb1KhbO9al3qzSv8xFFqHLHjHkFv6+0Y2vzb8ohUqD57BLo8IXxNoTMbBq/d9k9/TuDI0pTENrENxS62zv5yIJETNGnEWyPyapb/n+THhop8e6v3Py/0WNWVRkBGQrxs2wZxxCU4IhTXwDYoQAkCAaoh2l7xupcfOAwB8yY2ogx6v4qqtLMezx5ACEIzdCI1F2sMxJrdOtGP/BDbYx8FL0fxQakhWewWfPQTFkxGS2glbvwWQVC6+N8nH1rLc2UFHzqWVrr4/CPvcjKyGr55FwCEBRTcdYnRdOrl3WU5ofKGFm35FQhNs4dXitwgpZzt8dORjwebRq3OUNhQXqG2h
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 21:34:19.3757
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c85bf5f-5fe2-4009-5c8c-08df66bca9a5
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000037.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB324412

From: Cosmin Ratiu <cratiu@nvidia.com>

Commit 0061b5199d7c ("devlink: Reverse locking order for nested
instances") and commit 3bf4c5970ca8 ("devlink: Update nested instance
locking comment") documented that a nested instance lock must be taken
before its nested-in (parent) instance lock, in preparation for
cross-device rates walking up the nested devlink chain.

The previous commit removed that walk. Devlink core now only takes the
shared instance lock while holding a nested instance lock, never the
lock of an intermediate parent. Drivers, on the other hand, take the
parent lock first, e.g. mlx5 holds the PF devlink lock while tearing
down its SFs.

Restore the original parent -> nested order in the documentation and in
the devlink_rel_nested_in_notify() comment, and document the shared
instance lock as the exception, always taken last. Also update
devlink-shared.rst, which described the shared instance lock order as
following the general nested instance rule.

Fixes: 0061b5199d7c ("devlink: Reverse locking order for nested instances")
Fixes: 3bf4c5970ca8 ("devlink: Update nested instance locking comment")
Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Jiri Pirko <jiri@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 Documentation/networking/devlink/devlink-shared.rst |  7 +++++--
 Documentation/networking/devlink/index.rst          | 12 ++++++------
 net/devlink/core.c                                  |  5 ++++-
 3 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/Documentation/networking/devlink/devlink-shared.rst b/Documentation/networking/devlink/devlink-shared.rst
index 22c3f1eb450b..ac8a45e9880a 100644
--- a/Documentation/networking/devlink/devlink-shared.rst
+++ b/Documentation/networking/devlink/devlink-shared.rst
@@ -101,8 +101,11 @@ A global mutex (``shd_mutex``) protects the shared instances list during registr
 lock of the shared instance held, thus must not call ``devlink_shd_get()`` nor
 ``devlink_shd_put()``, and must use ``devl_*()`` variants of devlink API.
 
-Similarly to other nested devlink instance relationships, devlink lock of
-the shared instance should be always taken after the devlink lock of PF.
+Unlike other nested devlink instance relationships, devlink lock of the
+shared instance is always taken last, after the devlink lock of the PF or
+of any other instance nested in it. It must not be held while taking
+another instance lock or while waiting for a nested instance to be torn
+down.
 
 Reference Counting
 ------------------
diff --git a/Documentation/networking/devlink/index.rst b/Documentation/networking/devlink/index.rst
index 74bd75d33378..950f22c74871 100644
--- a/Documentation/networking/devlink/index.rst
+++ b/Documentation/networking/devlink/index.rst
@@ -31,8 +31,8 @@ sure to respect following rules:
 
  - Lock ordering should be maintained. If driver needs to take instance
    lock of both nested and parent instances at the same time, devlink
-   instance lock of the nested instance should be taken first, only then
-   instance lock of the parent instance could be taken.
+   instance lock of the parent instance should be taken first, only then
+   instance lock of the nested instance could be taken.
  - Driver should use object-specific helpers to setup the nested relationship
    before registering the nested devlink instance:
 
@@ -49,10 +49,10 @@ attributes of devlink netlink.
 A shared devlink instance (see ``devlink_shd_get()``) is inherited at
 register time by instances nested in it, directly or indirectly, provided
 their parent is already registered. It can be obtained with
-``devlink_shd()``. Devlink core may take the shared instance lock while
-holding a nested instance lock, without taking the locks of intermediate
-instances. Hence, the shared instance lock must not be held while waiting
-for any nested instance to be torn down.
+``devlink_shd()``. As an exception to the rule above, the shared instance
+lock is taken last, after any other instance lock it may be nested with.
+Hence, it must not be held while taking another instance lock or while
+waiting for any nested instance to be torn down.
 
 Interface documentation
 -----------------------
diff --git a/net/devlink/core.c b/net/devlink/core.c
index 50d2b7cc21fe..9b85b8642ec8 100644
--- a/net/devlink/core.c
+++ b/net/devlink/core.c
@@ -184,7 +184,10 @@ int devlink_rel_nested_in_add(u32 *rel_index, u32 devlink_index,
  * a notification of a change of this object should be sent
  * over netlink. The parent devlink instance lock needs to be
  * taken during the notification preparation.
- * Since the parent may or may not be locked, 'work' is utilized.
+ * However, since the devlink lock of nested instance is held here,
+ * we would end with wrong devlink instance lock ordering and
+ * deadlock, unless the parent is the shared instance. Therefore the
+ * work is utilized to avoid that.
  */
 void devlink_rel_nested_in_notify(struct devlink *devlink)
 {
-- 
2.44.0

