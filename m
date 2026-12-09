Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829819;
	b=t96tUIzSrrH9IMA9spQtQ1YQQubUqhjac+qNIlLd7xzQ7O5RJ0cY/C/GdWGKa3NNqXhC
	 iXtrvtriPrcj8dsWnmaeavybdFbtxWz0mE0HBL7pO4LCFW43wj7VyYODUC5bz9jGnLxtp
	 +X7vowiP7dmEAPvCErL9rMuzcE0CmvIMeVvegm5lVOhYYlOcwPM+528q01vm+SY06dSlm
	 wZ2dGZOPlKIbkoXToHvHj/WIEu3Yj20JFrTVG+9bUVYj9b/iTXt+pj2nqc3OG/ieRkAPm
	 MXzK+cMejw76OpdS/ClfckzGwTicCUvcBoEaPtDDa4blKoJnczJCTeXRtrkQb4xO4yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829819;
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
	bh=cJkrren2LO/PyB24s1PDfka4kKzKFI2yRg3pEi4dPl4=;
	b=Av7IrOqHqdJb/ZZXk8kT0QGpGIQAH52Qm0YKsTJKoB3hO9PFcG9IcCT45wO8KGQ0X1sT
	 CreOruwTAcNhY2kAK9Pb8hShfraUlPqSeNHNcTrGW6ed4gPshNAt/ZS9LJE2R6Mq01WuJ
	 syvxU7x+BmZbrf0KWDunSgPu02p7jqF5nqyWZlYa9/xfnNqON0iUq/EGYhACYorJiOXRx
	 IChiQ5OoP1a1wXzVMhUiX8R+O25DoWue/+fgjXo9LKz+4tRYWT8+kBBNrH9VA69oIA4Qw
	 awXdh1lvtjJEnbROAvmw+rUiEyF778EdJdBwy+RStk5ndkJq7DznGmVigm6aZUQ0wrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rONRJgr3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.27
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011027.outbound.protection.outlook.com [40.93.194.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3054606A693;
	Wed,  9 Dec 2026 15:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3054606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rONRJgr3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HhfF8rrAZN37q+2Df1AhCnRHw4oJQWZwH45ujUzfJtRyFIfYaF5uw7jKIYOftbJaztoIs7vx8mLluopgIllAaV1Poh1pztBIbQt4N/OVMd3jvaLd7y6RhMI3aXVk/2FYDbTRQuhGx4veLRTrJ9f3tcsZoZcZg0NjXNfRaWaOczeCLPGoTJ+o/0a5YQN1QrM0dcbvrU4se6hsEXBRb15ys2r9dZn2pSP6nfEja3Ea9D/heL75P9zBeB82nw+qRR6fIexC328c4dwsW8/YuWLGg2+6egGoHae2zIwHJbmnTplSOi9S35aIo11tNZXwaOPU31nbw2m/o7rqqCwcnB+qtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cJkrren2LO/PyB24s1PDfka4kKzKFI2yRg3pEi4dPl4=;
 b=gQOoYG3pC7lSytiMhOHfdXWQ/nFJlwbOIF0OczwzH8dZvBS3NRiH9T2tyWP1pPEXw0kXLDwoWufAy2zCQnE6fE9ac34HtzZG7s2J4HodU4/6GnHDdU3c5oCdw7PVh4Z9GP41wnmARaROs5D+jUEKUOYvXZkSwvtIVDN3ddp8A/EWVJPycK6u0hi1MAKWvIdLpy3o8h4DvoDBnF0n4mKdQTTKkfa873/kmgL+N/9Je1LzLPcyJYfrHVFgYtgR/xRr7OE7xMrbhcz95w+g0D2qnz/7cNoKRLyXkloX4w4qOM45LsgDRG9KSdUh9PONhYGW51rmaPYFCpMT8hgRCGc5rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cJkrren2LO/PyB24s1PDfka4kKzKFI2yRg3pEi4dPl4=;
 b=rONRJgr3u4N91RUr+F0OYqZ5r7oiCE5USbYtsuL/KrS6sP3DL/G38HUBTzr4gXB30W9GRnsiZgVgXxh67SKe14L++wWSZ554HxEcGGjb4Y0dDQ68SvsvWCHLOqTaF6shyH9RG4RcaR2B5sTcTPDn5XecWyUvybuh9qhSxb2ES7zJ/mOkhevCptzCJHYPyF12I/s87mL/xkSVzFTMjexdOSn0cjeMRbChylOETJDQGPT/UL+fbOCdbufhVRtfpF4vkvhFB872rgVQr4x6nAO84q1xt/1KHB3WItV26k1k+AXKpXn+fHxd7O/xVp6pSYLGx8L735K8pegiNBRcUIsm5Q==
Received: from MW4PR04CA0315.namprd04.prod.outlook.com (2603:10b6:303:82::20)
 by BL4PPFEC8410C54.namprd12.prod.outlook.com (2603:10b6:20f:fc04::47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 15:23:34 +0000
Received: from BY1PEPF0002696B.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::11) by MW4PR04CA0315.outlook.office365.com
 (2603:10b6:303:82::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 15:23:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BY1PEPF0002696B.mail.protection.outlook.com (10.167.244.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:23:33 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 07:23:09 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:23:08 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 07:23:01 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Alexei Lazar
	<alazar@nvidia.com>, =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Boris Pismenny <borisp@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, open list <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <linux-rdma@vger.kernel.org>, "Maciej
 Fijalkowski" <maciej.fijalkowski@intel.com>, Mark Bloch <mbloch@nvidia.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>, Petr Machata <petrm@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>, Shuah Khan <shuah@kernel.org>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Stanislav Fomichev <sdf.kernel@gmail.com>,
	"Tariq Toukan" <tariqt@nvidia.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V6 7/7] selftests: drv-net: Add PSP HW-GRO conformance tests
Date: Wed, 9 Dec 2026 17:21:56 +0200
Message-ID: <20261209152156.2122708-8-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261209152156.2122708-1-tariqt@nvidia.com>
References: <20261209152156.2122708-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BY1PEPF0002696B:EE_|BL4PPFEC8410C54:EE_
X-MS-Office365-Filtering-Correlation-Id: c05704e6-d891-4ce8-3aff-08df56086379
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|7416014|82310400026|22082099003|18002099003|261021135927099003|261026121527099003|261102123227099003|56012099006|10067099003|261021123027099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	IFLsFmsBOkFaVMFj2cZFsb4ynM0g/toFW+56cHJtvkqNEtU2g1Fb3x8j2u2HQ2dciF2IG2WMzjI38KijkSsBZcqBM2ZB8wTK5GcQ77UsDbfoNq/zv2/MKA+lBvw4LLGSqclB5gg+F2KfNeEaOVMa5xIm3Y6pIdPSO7OxXp/XCJuN2AbQryIMh4vX5sgKyhI1l5MjMPJuvTkwq8jjPS8sN/30K4I/OZkClWWrFcg/UScUUcg9fyZQwCbY0numo64HUGsUqoeMDYPJ9ok61RZupkXIiYB8uvVAmQ7v8/I/+yjIKJi4Bm3GLpqa62guSE9E8YS5xHe3OO+Ig42BSGJjx91gJlXY95n8ZHwn304zEmqWHQSkabFUWBiOqIs15xRXwaLUirK/Mt49G5QDLjTIzoIo2pIqpmuAjf/qQ6vecOBkrM6Xxtdf3lEamnKTYUOrGftKUze+4iVSkrfIPPh4g+VUIBPqrhMwOZ3d80p5EvYZShvGp3TrhvzbyDyoQvlRNaLRFn05UnM4yuLqhU99C4JxivC2ElFrQv813bH0QAGrFVKXNZM+gjifw5HMkpZE/moN4HBq++Xo4ubGwFQAJdsT8gBvs01GvQpnHTjwQWSI5NhiqlUHKtmZSYhluPcj5pco3nzzswk5RqezX/33cCJ+83aYdTLNBuYrmZzm+jQKGgGpUpPEpx9gO8WSdLNC1MqHvFC98sdqEjWEqqEyWw==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(7416014)(82310400026)(22082099003)(18002099003)(261021135927099003)(261026121527099003)(261102123227099003)(56012099006)(10067099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hy/BMDLGdozvcnaJJp2sqfSjV9ZQ+9+3LQ6mrewGraCvHT9KzCQWuQPI1ODfztShzZKHKbotP0F//5sD7zilzAqDSKs0RufStqfItoEhwFWPjYl+vcQLs25Y8014IGsgDuDg/5VLOUSgpCZp3BCgCGo2WJNyC6Hp3N9iqK8tGNLVk62ajk0Zs0oYGPtwfKsXSUa6XKGhovYSacSBWHoXnRgN6n9mt5LDUfHcgcgIfgD8+WDQdMRZvtq47TdHvujFvT464353fpMmMbcD0MXWGzsWWNodj4FJOZTqMjEexHRgN3X8rjQNfKqki+Pg1jxg+VcNVJFBCkWViq4ktvhORo6a8nYl574RUrC4hNS3slCZRApjQJE4DEZuJDdktXQfcjChpwb67uFkQmM6Mf5w60yyT5d54HsZreJGo8hykrQGx9DTVlzpKMIZlIU3KYlP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:23:33.8191
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c05704e6-d891-4ce8-3aff-08df56086379
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002696B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PPFEC8410C54

From: Cosmin Ratiu <cratiu@nvidia.com>

Add PSP conformance tests using the same gro helper binary as other gro
tests, but in psp mode. SPIs are procured by psp_gro.py from a real
PSP device and handed off to the gro sender & receiver via the
--psp-assoc arg. The sender crafts and encrypts packets in software, the
receiver relies fully on the HW to decrypt, decapsulate and do HW-GRO.

Because the NIC decrypts and decapsulates before the frames reach the
receiver AF_PACKET tap, the gro receiver sees the plain frames and the
assertions remain exactly the same as other gro tests.

So these tests verify, at length, that the device does PSP HW-GRO the
same way as plain TCP.

Additional PSP-specific tests are defined to check that GRO doesn't
merge packets across PSP versions, SPIs, encryption-status, etc.

The IPv6 extension header gro tests are not included because gro doesn't
support them in PSP mode, and PSP doesn't really use them anyway.

init_psp_dev() now disables LRO before enabling PSP, since devices
decapsulating PSP in HW may not support LRO. This also benefits psp.py.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 tools/testing/selftests/drivers/net/Makefile  |   1 +
 .../testing/selftests/drivers/net/gro_lib.py  |  19 ++-
 .../testing/selftests/drivers/net/psp_gro.py  | 130 ++++++++++++++++++
 .../testing/selftests/drivers/net/psp_lib.py  |   7 +-
 4 files changed, 150 insertions(+), 7 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/psp_gro.py

diff --git a/tools/testing/selftests/drivers/net/Makefile b/tools/testing/selftests/drivers/net/Makefile
index 0e5f99a98477..7e167ac4570e 100644
--- a/tools/testing/selftests/drivers/net/Makefile
+++ b/tools/testing/selftests/drivers/net/Makefile
@@ -23,6 +23,7 @@ TEST_PROGS := \
 	ping.py \
 	pppoe_gro.py \
 	psp.py \
+	psp_gro.py \
 	queues.py \
 	ring_reconfig.py \
 	rss_key.py \
diff --git a/tools/testing/selftests/drivers/net/gro_lib.py b/tools/testing/selftests/drivers/net/gro_lib.py
index 875a715b2ae1..7af52c78a929 100644
--- a/tools/testing/selftests/drivers/net/gro_lib.py
+++ b/tools/testing/selftests/drivers/net/gro_lib.py
@@ -187,7 +187,8 @@ def _setup_queue_count(cfg, num_queues):
 
 
 def _run_gro_bin(cfg, test_name, protocol=None, num_flows=None,
-                 order_check=False, verbose=False, fail=False):
+                 order_check=False, verbose=False, fail=False,
+                 common_args=None):
     """Run gro binary with given test and return the process result."""
     if not hasattr(cfg, "bin_remote"):
         cfg.bin_local = cfg.net_lib_dir / "gro"
@@ -215,6 +216,8 @@ def _run_gro_bin(cfg, test_name, protocol=None, num_flows=None,
         base_args.append("--order-check")
     if verbose:
         base_args.append("--verbose")
+    if common_args:
+        base_args += common_args
 
     args = " ".join(base_args)
 
@@ -307,7 +310,7 @@ def _setup(cfg, mode, test_name):
         _set_gro_size_restore(cfg, BIG_TCP_GRO_MAX_SIZE)
 
 
-def _gro_variants():
+def gro_variants():
     """Generator that yields all combinations of protocol and test types."""
 
     # Tests that work for all protocols
@@ -356,8 +359,11 @@ def _gro_variants():
                 yield protocol, test_name
 
 
-def run_test(cfg, mode, protocol, test_name):
-    """Run a single GRO test with retries."""
+def run_test(cfg, mode, protocol, test_name, common_args=None):
+    """Run a single GRO test with retries.
+
+    common_args are extra arguments passed to both gro sender and receiver.
+    """
 
     ipver = "6" if protocol[-1] == "6" else "4"
     cfg.require_ipver(ipver)
@@ -371,7 +377,8 @@ def run_test(cfg, mode, protocol, test_name):
     for attempt in range(max_retries):
         fail_now = attempt >= max_retries - 1
         rx_proc = _run_gro_bin(cfg, test_name, protocol=protocol,
-                               verbose=True, fail=fail_now)
+                               verbose=True, fail=fail_now,
+                               common_args=common_args)
 
         if rx_proc.ret == 0:
             return
@@ -392,7 +399,7 @@ def run_test(cfg, mode, protocol, test_name):
         ksft_pr(f"Attempt {attempt + 1}/{max_retries} failed, retrying...")
 
 
-@ksft_variants(_gro_variants())
+@ksft_variants(gro_variants())
 def test(cfg, mode, protocol, test_name):
     """Run a single GRO test case."""
     run_test(cfg, mode, protocol, test_name)
diff --git a/tools/testing/selftests/drivers/net/psp_gro.py b/tools/testing/selftests/drivers/net/psp_gro.py
new file mode 100755
index 000000000000..8d0e2b4b4889
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/psp_gro.py
@@ -0,0 +1,130 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""
+PSP HW GRO conformance tests.
+
+This reuses the gro binary in PSP mode:
+The sender crafts encapsulated & SW-encrypted PSP packets with receiver's PSP
+rx-assoc, and the receiver's device decrypts and decapsulates the packets
+before an AF_PACKET tap gets to analyze them.
+
+All GRO conformance tests which could run with PSP are included.
+"""
+
+from gro_lib import gro_variants, run_test
+from psp_lib import init_psp_dev, make_lo_conn, require_version
+
+from lib.py import ksft_run, ksft_exit
+from lib.py import ksft_variants, KsftNamedVariant
+from lib.py import NetDrvEpEnv, PSPFamily
+from lib.py import defer
+
+
+def _psp_variants():
+    """PSP versions x GRO conformance cases which apply to PSP."""
+    for ver in range(4):
+        for proto, test_name in gro_variants():
+            if proto not in ("ipv4", "ipv6"):
+                continue
+            # IPv6 ext headers aren't supported by gro in PSP mode, and PSP
+            # doesn't really use them anyway.
+            if test_name in ("ip_v6ext_same", "ip_v6ext_diff"):
+                continue
+            yield KsftNamedVariant(f"v{ver}_{proto}_{test_name}",
+                                   ver, proto, test_name)
+
+
+def _ip_variants():
+    """IPv4/IPv6."""
+    for proto in ("ipv4", "ipv6"):
+        yield KsftNamedVariant(proto, proto)
+
+
+def _psp_assoc(cfg, version=0):
+    """Creates a PSP rx-assoc on the device under test, returns its key."""
+    # Loopback conn receives no traffic, exists solely to own the rx assoc.
+    # rx-assoc requires an established socket.
+    conn = make_lo_conn()
+    s = conn.__enter__()
+    defer(conn.__exit__, None, None, None)
+    return cfg.pspnl.rx_assoc({"version": version, "dev-id": cfg.psp_dev_id,
+                               "sock-fd": s.fileno()})['rx-key']
+
+
+def _setup(cfg, version):
+    """Enables PSP on the device under test."""
+    cfg.require_nsim(nsim_test=False)
+    init_psp_dev(cfg)
+    require_version(cfg, version)
+
+
+def _psp_args(cfg, versions):
+    """Produces PSP associations as gro binary --psp-assoc arguments."""
+    keys = [_psp_assoc(cfg, ver) for ver in versions]
+    return [f"--psp-assoc {ver},{key['spi']:x},{key['key'].hex()}"
+            for ver, key in zip(versions, keys)]
+
+
+def _run(cfg, test_name, protocol, versions):
+    """Sets up, associates and runs one gro test case under PSP + HW GRO."""
+    _setup(cfg, max(versions))
+
+    run_test(cfg, "hw", protocol, test_name,
+             common_args=_psp_args(cfg, versions))
+
+
+@ksft_variants(_psp_variants())
+def test_psp_gro(cfg, version, protocol, test_name):
+    """Runs one gro conformance case with PSP encapsulation."""
+    _run(cfg, test_name, protocol, [version])
+
+
+# PSP-specific GRO tests
+
+@ksft_variants(_ip_variants())
+def test_psp_spi_diff(cfg, protocol):
+    """Frames from two different SPIs must not coalesce."""
+    _run(cfg, "psp_spi_diff", protocol, [0, 0])
+
+
+@ksft_variants(_ip_variants())
+def test_psp_ver_diff(cfg, protocol):
+    """Frames from different PSP versions are decapsulated, not coalesced."""
+    _run(cfg, "psp_ver_diff", protocol, [0, 1])
+
+
+@ksft_variants(_ip_variants())
+def test_psp_mixed(cfg, protocol):
+    """A PSP frame must not coalesce with a clear text one."""
+    _run(cfg, "psp_mixed", protocol, [0])
+
+
+@ksft_variants(_ip_variants())
+def test_psp_after_reconfig(cfg, protocol):
+    """Verifies that decap still works after PSP off + on."""
+    _setup(cfg, 0)
+
+    cap = cfg.psp_info['psp-versions-cap']
+    defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
+    cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': []})
+    cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
+
+    run_test(cfg, "hw", protocol, "data_same",
+             common_args=_psp_args(cfg, [0]))
+
+
+def main() -> None:
+    """ Ksft boiler plate main """
+
+    with NetDrvEpEnv(__file__) as cfg:
+        cfg.pspnl = PSPFamily()
+
+        ksft_run(cases=[test_psp_gro, test_psp_spi_diff, test_psp_ver_diff,
+                        test_psp_mixed, test_psp_after_reconfig],
+                 args=(cfg, ))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
diff --git a/tools/testing/selftests/drivers/net/psp_lib.py b/tools/testing/selftests/drivers/net/psp_lib.py
index 9e31047963e4..6790527a4d02 100644
--- a/tools/testing/selftests/drivers/net/psp_lib.py
+++ b/tools/testing/selftests/drivers/net/psp_lib.py
@@ -6,7 +6,7 @@ import errno
 import socket
 
 from contextlib import contextmanager
-from lib.py import defer
+from lib.py import defer, ethtool, set_ethtool_feat
 from lib.py import ksft_eq, ksft_raises
 from lib.py import KsftSkipEx
 from lib.py import NlError
@@ -65,6 +65,11 @@ def init_psp_dev(cfg, use_psp_ifindex=False):
     cap = cfg.psp_info['psp-versions-cap']
     ena = cfg.psp_info['psp-versions-ena']
     if cap != ena:
+        # Devices decapsulating PSP in HW may not support LRO. Disable LRO
+        # before enabling PSP, so that LRO is restored after PSP is disabled.
+        ifname = cfg.psp_ifname if use_psp_ifindex else cfg.ifname
+        feat = ethtool(f"-k {ifname}", json=True)[0]
+        set_ethtool_feat(ifname, feat, {"large-receive-offload": False})
         cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
         defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id,
                                   'psp-versions-ena': ena})
-- 
2.44.0

