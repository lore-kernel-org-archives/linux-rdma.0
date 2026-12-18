Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797574621;
	b=aYyhs/hOggywXhCGhCh0VhGGXZEd3M0gUPXerNYWBjVzCBY11W4dwetJXTCABHxElPkr
	 JEdu3e4qh2yBq0pPwClOaId6Gfb72XcE0FlN4bc0DiWIhqvYuVnIRoUl86lmlZByZKs51
	 m+MZjUOdwv9xPyO58KU9iZMRolnIs33sfRVk8ml1Maav5prtFT7NWGPDJTbA8vlyq3MtL
	 97jlmHD2yYrVdJ1W4TaofcwxM424juLFpEpl4r1Fo8hhD0WT7DcgH6CHF3ETFwm4tciFz
	 Srjczu6xFyN9A2ItaqD9/AlhTjQWwoMW7Q4x54Sr+5U1bk+TpuuEAoEc3S587dIVpJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574621;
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
	bh=/rnoOStoCmM6iwyWeXdE5HAHok6cY5KqQbyGPiHQCUY=;
	b=g4BA8JTs3ynbntKGWAP+UAabRRF4KhhW2He+MpsH+OVn69zhSgsm+BI3J2TQUr5KZEs0
	 E7WNXLkQn39lAU49yX2LwNXhxpsP1oClEKJ4GNhlY5hvsr/lHs/Ies/yQWp/9EOxeDCmy
	 /fToRmeItEfRKpj0IA0N/+loHsykHee0fvdk2RHS5W4QQ+/Qsgifi38Vy/gq/KRkY0+xI
	 /zHLea1vNJlgO/xwuyVVqcp1vOtU+hcv6MpNUJ/x8gJqZm4y1Z5gxWCk3uKTNERt/KC+R
	 +GAhTlcYlX3NpxPaumSXGgOOVd7b7GxNYYVU6BjM4tvdmhj+BaSx5nGvXdhvXHE66IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dI+b8Oby;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.4
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011004.outbound.protection.outlook.com [40.93.194.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CE1606A32F;
	Fri, 18 Dec 2026 06:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CE1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dI+b8Oby
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bO6jJUJ2LkcNv3Dp7glOqn1qQ7CcnCuIFHIBEcanIMOhs5+8JHlZRby5+o+IRGCzfamF/yqXycdwOElT4rVtdxw+wPobSDqH+WoY7cRWliojUic+JwLxd8N12eww8VCdigw0585W1/wSrpzNNklZswktwPUoHm8fZASqIV42U5M9t7eY94OzqEvyejSC3lA13MwKcr0yJs4A9a7POZOWq9DJacwBKoJyMjZ9t4vDtQF6/1igL1zYsNIflggmNpvOjO3H9mibRnzHfkWKJXhMaE/DY+U8vvFXe5skEGo8tPWuguWP1zMEkqILoEoGWETZ2U3eAyuDGltjKeZAAWI6Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/rnoOStoCmM6iwyWeXdE5HAHok6cY5KqQbyGPiHQCUY=;
 b=fCPsGscbc5/Fd66aR/5VVfQAuzcZ7kOU4eMrkItyUaFf2qsNrBfUYbalYlFBruk8YbjXnxzwEFNdk/Ct3o7QVqJ5HEZae+g1iy2o373aNQLu6djUrS8XGE1o1k/nI6v+FBV5ug2pITr3Mp9PHE/kPQwxuHUnJ7AQeI5qHuAf/xVCVVpR8yqnVwkcQtrPUeHTvyBtH8IfLq1P1H2xo5BOPjCnGWb08EqcFvkUs4WykEu7EK+xQP2YqwXons2WII/mRsWeaGkodDAqQR9VlA5HI6LIsgK4pmDoh64vMhpHmuAdGXb0vNm6DcQBv1Dt7RkefaxwHs1HCH5pl9U7f30l8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/rnoOStoCmM6iwyWeXdE5HAHok6cY5KqQbyGPiHQCUY=;
 b=dI+b8ObyPFgZkOaENapA7w0sey5/KpS5ZT+x7I7u8m6IOsMQih72bFTSFYXqABIoOFhW2btuKPEvd5a5CpcWSZjVhcQ//UM9WSN/9rzVyl1/s3M5tjC6vvxy2y2wZIuJ5xYPDXEUTiCCL8BWMn38NUQ6wr9dJZtKDWU+wioJnTC+OIwZ1Cmbrw7AhEwvXvGeEnQmz/sEwv7cTpPNiFZNih1ngI2RhzCSD4VHnLhKb7BVTxH/3D/W7HVKxXJbp6tP0rFhHsK2qhUkvhYRL+E5zeu4tkehn7T5xGIUJ11UnRAlkqzsLdP8DI7Bw5WJPyj3tzPxDpuu+xTMJG8AKeGzpA==
Received: from SJ0PR07CA0019.namprd07.prod.outlook.com (2603:10b6:a03:414::31)
 by SA1PR12MB8885.namprd12.prod.outlook.com (2603:10b6:806:376::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 06:16:57 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:a03:414:cafe::ab) by SJ0PR07CA0019.outlook.office365.com
 (2603:10b6:a03:414::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:16:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Fri, 18 Dec 2026 06:16:56 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:16:39 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 22:16:38 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.180) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 22:16:33 -0800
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
Subject: [PATCH net V2 2/3] devlink: Restore parent -> nested instance locking order
Date: Fri, 18 Dec 2026 08:16:15 +0200
Message-ID: <20261218061616.2263829-3-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|SA1PR12MB8885:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ffc6af6-a7b7-486a-5de5-08df5cce848e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|36860700016|23010399003|82310400026|56012099006|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ub2L5vj/El+NdLO6MVJWzImhQKvuDeEKVn6lT8yUbV7WYDsWU7MusZPy3vyzu3D1xIS7WRaq/rPqO4gSOAKK97wWpbWCtPhGj1AY1fi0U7dYxk4TzYHSFYX0SYQZyrKBj/UwFDoRfMMAy591pXxCrefXfsAAVBUt7bvccYIuJ1MhCWpiW8tmINtrZlYfww7Tja3TWLKq/EGE2Vr7eFH5JNPw8f11UseV3yZ+RCAfIVlBUht3TEX83oiFnA5a7SUGTdFNXch58SKwHsRAIOxMoyyjGg+HQqFYiKd+U8KeI5QuaidLMY822VrYD17NBd3xGfUM+yx81+wBtJQMcJu3djXnjIyXrzJBCqoub7zqoe8athYpPYtFllZ+L9YOGGgedYykZqA0Go1qA0oRmHf4rygSLAdL2mD1eJ/QZpE5pBM0djzS77rqrf0DlipOenj6/fqBVO2T6G//S6P/qfh5iXLR5ka5zYtIwtHKJnwRoluXRDaIcvd6kXQkFMUwUmww61dGuCVImtH1yy2MssJBPsXaE285QbmqsJUdzRMwTYnNX8m37WTf8JITsb9YdwW0ehAETn0M2YNnueVM46E8YXkc+PbOZNNht8/tml7Ic45GPh8XRi+QFTGS7kCAh/Aoo2lGz+rsXTGE9vxE/a8OYBy/sGKTiT48Y80OwcWhEPo2b18u9xXXKuRVEDCspHV2Lq/c8yYVpyutynbqBiWMxQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(36860700016)(23010399003)(82310400026)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zEXIt0iI6gyGNYFLKiMmQhvoFbSjg28SzqmKhBDOX//RUbFbd04CYt57nQJaJYhElzgk4J2ZlC+WCpCU2wryA2V6mBOlHT596SkUM2Ga35m/2F5SdNi5RSOhmTaCsWbtxVOehUsHKuahPw4kLukGJUo4/3hR4CN+Y7nXpT29H6xbIQv9pdvqrLhLov3P9YsC1vCz9A3+/lQH3mwrUkKpW3vWOaZPkOR6z3/lLvup7J7xMKTDyHU/MwaGy9iviiGxvqitJUzGVfrvsDmZNKTJEJY+cgr4sIbCBufxiIvTgOj9HFh82W/XMWZN41BEOwcTfa2NZIQ/98PWQGAHWP0bJoaqebhyo902br1TKUCy9xMB+W5WX/JOsIpXsmo6J61KdvuI6LNwPQ4ivPB4bE7Tuc4v55EqLXHGeVhvxb+wdIG5pIjIzsWPVCs6OaBMWGuM
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:16:56.6046
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ffc6af6-a7b7-486a-5de5-08df5cce848e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8885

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
index 5b54737bbf25..c960f7f0cba6 100644
--- a/Documentation/networking/devlink/devlink-shared.rst
+++ b/Documentation/networking/devlink/devlink-shared.rst
@@ -86,8 +86,11 @@ Locking
 
 A global mutex (``shd_mutex``) protects the shared instances list during registration/deregistration.
 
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
index db34d828726d..1f023d1d3750 100644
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
index a07c783f24c4..ebccd592ecf1 100644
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

