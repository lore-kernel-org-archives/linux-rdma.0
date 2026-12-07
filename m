Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675892;
	b=HGawtjqXMiLlxWARdB1ncScWmhEu42OiovaOlBkf0egWXjPlAlcmRuZ/68QMC3G+gHyk
	 MJ8xQTmRKu6PfTTkU/zBCHyiNiLOIFnegEsGi+pt3czCoNSgawji+L/K1qpjF/P4+NrGf
	 XmB/Jo4vNHJPyiM+a0NMec9dDbLAbK5+VEKZleHV8QKydwkk9Vk4LpeAudoXVJt+ah/SQ
	 +As1rTyq4KKo+YBkVFrBMKkAxJLola6wdCAZd1RcKn0XoIml3shba5z4I4NqeyGDM38Fx
	 BsU43YnDPK8N4TAd2OdvNbsD/JuRHEqClUMzCClStmcWx5Ip54SIg5fSaDY03rYlUSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675892;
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
	bh=wlnnnSwpavNfCc9VBtr5QUZCu78qXWiqsrzWyjkG03E=;
	b=dbqky692CQw/pKRhMVM49/nHZEQEJmz+flFjo4S/y2yMnHLrUTKZrSKZJxZG2+4mnd3R
	 d66S9KY2K09K/YvzoaHLvCACcotwebqGXM6oUYlOmPArvmSnj6UvoFaV6zRIUvGsWHCY1
	 QcK2co//s7v61tGDpxIge3FhPQ0fGt85bd3lgzu+h3NlfoB0q2qRoD7suF6Sziq0Gr/W0
	 dguT/50rt7J3mgnF9nnXZeIhCOHkH0ZGV07cgitmSFZdt0T3/eFIUNyxeK8bvREmCKiBO
	 WBZ3br529ujEbZHP/Epu8iVtnZSpKf+OQQEFd2eh09U730BYB+faaQ2IKGuHmFSfKkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IfiIAJI7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.69
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010069.outbound.protection.outlook.com [52.101.46.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25852606A68E;
	Mon,  7 Dec 2026 20:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25852606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IfiIAJI7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I4+3KKaRL594++gZu3ri5P/pDH9XAQs2VqzH8an2f5LbdNKZkguFSSndbIVka2lDET82PKv2my94RNmeMsI6AzeGAfBP4IgOyWUqZXObgmIdaoryMmeQCyFzsxwndD5ZxvdZP8uG++NHCpMKKzeP3MTxm79aNbLEci5B8LCu8vIehuUbmbeAHvpNdR78jRRYGMv2CiceoCzdvMuu9mWjVzugHWx16M7VnpGOvdBGb93H3CZY6t+Cqwo1xnpOCq6BBv0S1ViEowE/EnJ7tGlScT3+fwEFCG3sLuG6/hXB1mSDh/vV13yUfWabXSU1j5P1o21SzBHsPN72w+q3maRqZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wlnnnSwpavNfCc9VBtr5QUZCu78qXWiqsrzWyjkG03E=;
 b=J3EVCwPsPmQIKqMax+Xr1Y+Mij/NqWvjgd/RBNEx/yykkBeQ+dRdaeSk0VcdFtLTuLHIaokj9bWG54lPjrG4X/koICvzmRnOkd2gCMJGmYg0I4Doc9b32yTuPIx6abXfNuq8OrE4H5EiR6FqjdPMZ2EmwYvjWTyzsVNY5owI7jnjh83gIuhM5X52z01Q1dB5KpJZUa04xeJYjoccAzFNoqWJyj1/ZdE2vyTrEtjlVeK3/AoXwObL9tOKWmfBodexRYRMY0uk9IkvdHNXcB5oUVpykGq3CCe2F3R8CswHw0OhIesVWQrzzSciCoAXq6plAxYJtP2tq6/LxhyZa7skdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wlnnnSwpavNfCc9VBtr5QUZCu78qXWiqsrzWyjkG03E=;
 b=IfiIAJI7eU/vWoX57Aazy+8BWBDU9h7tXCLplM/6DUGyEC1BtXo2GdYs9LNVRnSQAgdqHH09ecaoKH0siHE6kQyGKUU29Pavh1we7zbiEfZJlx6Xmn52GBV+P6V8RKJqjOnuZS9VjIv7b+tBS9R2UrQkY5K6D/34hABdO7NuQl53tzKUpfIrZfKHjYIBlYRXkAo7dy+vYCZZNvCOSET748lptnVwuxrAdsMkq4z5J43SruvoPXxJJZScSOJmJQHv7MzRNxyentqupeOYolG6Wr15i641VVzn4UM9LBiouWPbB5oaT/8HMT1hgdT53tAjqRPChcOPgFMD8GR8fXkUUA==
Received: from CH2PR17CA0007.namprd17.prod.outlook.com (2603:10b6:610:53::17)
 by CY1PR12MB9602.namprd12.prod.outlook.com (2603:10b6:930:107::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:37:47 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:53:cafe::2a) by CH2PR17CA0007.outlook.office365.com
 (2603:10b6:610:53::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 20:37:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:37:47 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:37:23 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 12:37:22 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:37:15 -0800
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
 Fomichev" <sdf.kernel@gmail.com>, Tariq Toukan <tariqt@nvidia.com>, "Willem
 de Bruijn" <willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V5 5/7] selftests: drv-net: psp: Extract shared helpers into psp_lib.py
Date: Mon, 7 Dec 2026 22:36:12 +0200
Message-ID: <20261207203614.1309090-6-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261207203614.1309090-1-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|CY1PR12MB9602:EE_
X-MS-Office365-Filtering-Correlation-Id: 7913da96-514e-46c4-0357-08df54a1f41c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|7416014|5023799004|11063799006|6133799003|10067099003|22082099003|18002099003|261028144727099003|261021123027099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	sdLUzQ7MPuBEb//ncYoMZ5a7HdxHSN/eUvaNcDAmXtcJMVOMCIFf+UvIUYOPPlXsj89hh8+i1eTQcn8Fz+1DM+fvIhImYgRG8hsjSbyQjRhUokhQL0xe9i9SB6wDbFQRcpI9IzSr4b8g9yuDduKmOPD3H7kCK6QxJjuA2aZdKy7mTBRwXJ6aKq0NehK0+3lVrxNcyHH0kpQNLpZDXDRYDywKoiT+BgV5H/RjzBfr2S24RiD89/+f7iO9yAC1A17jywDUiE5zTAgKzpdM7Wo6IjaXU7augud7DQWy7k3YiSE2ng9U3q7nCCrcwQj5F3O/b7e7Nffq9ZCYupa+Bh4ZSQvZGM2CMkhXHuZHyDcjqbhdbpXgIjLrU/09JqHBGqyu5ZhdmeQolZzL4Km44WT4rnybyOMg4HkyZWssov1hlmhpejGMysyzpFgvKZDk+TsI8De20nkbwYQIUWt64olC/3LdqAeaOvl4xbs5ML63KHMx5HBw7OtpRzrBis2HsWJoHQ4xlUAA29tVbf6mpbKzX/ptqythshuXpnVHE1dTlsg5t8LK94ZXxtpEDTMqxPkifxxycqcoNVCUvlAvA2Ni3SrQ/QC0boa2Fq2DcEz+layJCYffQSBqkRMnCN/OdazhmlXz6xKQE1VJ3K9wEtrFrMYUov6PnRYHVaYQXc7iEJKG0Aj7n3RyX/+I1uidFVPoBQp0GvS6z8kuR02ETsCE9Q==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(7416014)(5023799004)(11063799006)(6133799003)(10067099003)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	R4zOBBY7A2FaIk3WCM5VxEkl48ELIseE+mJZak80a4/QB8tQsDpyeTpVh8FLRnN3+IfwZcZ6EX8IeGIPD/vlL+9B1tkvJ9XrWlQUp80y/hHRg1kUjZZrGWPi18y5wVIRhdqdbw5YebV3B4rpw72WGG3vrUwtA7XNXStksQJ3lGQRAEoxvKPscuygzTE54WldZ1QdGgUfNL2tBZA043TPyQJvHmflYFZrZWqA1+oyBhRZK6Xh9fcdqTu/QeFc7WaIqzhrGp/pFrYfdFCMUnWdcpk8Pg/JfZHlqSjlrgzo/xIb6cucI2jWTwdYeqb3HtS9kig+8DKEa2/oJLJFCT0qQkGpYxbRyOyLw8rH7xWr5fR9cWJDCsSRNCZLj8t6ZMLUnzE6NHaRWTIE464ipXfIrGOg9cE8Rn9fzsfg0+KdlqZ+6ACdBTndph5wtW2STvJJ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:37:47.0372
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7913da96-514e-46c4-0357-08df54a1f41c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9602

From: Cosmin Ratiu <cratiu@nvidia.com>

Put init_psp_dev(), make_lo_conn() and the logic for requiring a psp
version into a shared lib, since they will soon be used by a second test
file.

No functional change for psp.py.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 tools/testing/selftests/drivers/net/Makefile  |  1 +
 tools/testing/selftests/drivers/net/psp.py    | 96 +++++++------------
 .../testing/selftests/drivers/net/psp_lib.py  | 70 ++++++++++++++
 3 files changed, 103 insertions(+), 64 deletions(-)
 create mode 100644 tools/testing/selftests/drivers/net/psp_lib.py

diff --git a/tools/testing/selftests/drivers/net/Makefile b/tools/testing/selftests/drivers/net/Makefile
index 81e0f4a9499e..0e5f99a98477 100644
--- a/tools/testing/selftests/drivers/net/Makefile
+++ b/tools/testing/selftests/drivers/net/Makefile
@@ -35,6 +35,7 @@ TEST_PROGS := \
 
 TEST_FILES := \
 	gro_lib.py \
+	psp_lib.py \
 # end of TEST_FILES
 
 # YNL files, must be before "include ..lib.mk"
diff --git a/tools/testing/selftests/drivers/net/psp.py b/tools/testing/selftests/drivers/net/psp.py
index 67577f722b3b..da0e697e08cb 100755
--- a/tools/testing/selftests/drivers/net/psp.py
+++ b/tools/testing/selftests/drivers/net/psp.py
@@ -11,7 +11,7 @@ import struct
 import termios
 import time
 
-from contextlib import contextmanager
+from psp_lib import init_psp_dev, make_lo_conn, require_version
 
 from lib.py import defer
 from lib.py import ksft_run, ksft_exit, ksft_pr
@@ -64,17 +64,6 @@ def _make_psp_conn(cfg, version=0, ipver=None):
     return s
 
 
-@contextmanager
-def _make_lo_conn():
-    # After tx-assoc, the client's egress is dropped, since lo has no
-    # psp_dev, so its FIN never reaches the server. Closing the server
-    # resets the unaccepted child, and the client accepts the cleartext
-    # RST because it hasn't received any PSP traffic yet.
-    with socket.create_server(("localhost", 0)) as srv, \
-         socket.create_connection(srv.getsockname()[:2]) as s:
-        yield s
-
-
 def _close_conn(cfg, s):
     _send_with_ack(cfg, b'data close\0')
     s.close()
@@ -203,34 +192,13 @@ def _get_stat(cfg, key):
 # Test case boiler plate
 #
 
-def _init_psp_dev(cfg, use_psp_ifindex=False):
-    if not hasattr(cfg, 'psp_dev_id'):
-        # Figure out which local device we are testing against
-        # For NetDrvContEnv: use psp_ifindex instead of ifindex
-        target_ifindex = cfg.psp_ifindex if use_psp_ifindex else cfg.ifindex
-        for dev in cfg.pspnl.dev_get({}, dump=True):
-            if dev['ifindex'] == target_ifindex:
-                cfg.psp_info = dev
-                cfg.psp_dev_id = cfg.psp_info['id']
-                break
-        else:
-            raise KsftSkipEx("No PSP devices found")
-
-    # Enable PSP if necessary
-    cap = cfg.psp_info['psp-versions-cap']
-    ena = cfg.psp_info['psp-versions-ena']
-    if cap != ena:
-        cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
-        defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id,
-                                  'psp-versions-ena': ena })
-
 #
 # Test cases
 #
 
 def dev_list_devices(cfg):
     """ Dump all devices """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     devices = cfg.pspnl.dev_get({}, dump=True)
 
@@ -242,7 +210,7 @@ def dev_list_devices(cfg):
 
 def dev_get_device(cfg):
     """ Get the device we intend to use """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     dev = cfg.pspnl.dev_get({'id': cfg.psp_dev_id})
     ksft_eq(dev['id'], cfg.psp_dev_id)
@@ -261,7 +229,7 @@ def dev_get_device_bad(cfg):
 
 def dev_rotate(cfg):
     """ Test key rotation """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     prev_rotations = _get_stat(cfg, 'key-rotations')
 
@@ -276,16 +244,16 @@ def dev_rotate(cfg):
 
 def dev_rotate_spi(cfg):
     """ Test key rotation and SPI check """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     top_a = top_b = 0
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         assoc_a = cfg.pspnl.rx_assoc({"version": 0,
                                      "dev-id": cfg.psp_dev_id,
                                      "sock-fd": s.fileno()})
         top_a = assoc_a['rx-key']['spi'] >> 31
     rot = cfg.pspnl.key_rotate({"id": cfg.psp_dev_id})
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         ksft_eq(rot['id'], cfg.psp_dev_id)
         assoc_b = cfg.pspnl.rx_assoc({"version": 0,
                                     "dev-id": cfg.psp_dev_id,
@@ -296,9 +264,9 @@ def dev_rotate_spi(cfg):
 
 def assoc_basic(cfg):
     """ Test creating associations """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         assoc = cfg.pspnl.rx_assoc({"version": 0,
                                   "dev-id": cfg.psp_dev_id,
                                   "sock-fd": s.fileno()})
@@ -315,7 +283,7 @@ def assoc_basic(cfg):
 
 def assoc_bad_dev(cfg):
     """ Test creating associations with bad device ID """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
         with ksft_raises(NlError) as cm:
@@ -327,7 +295,7 @@ def assoc_bad_dev(cfg):
 
 def assoc_sk_only_conn(cfg):
     """ Test creating associations based on socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_clr_conn(cfg) as s:
         assoc = cfg.pspnl.rx_assoc({"version": 0,
@@ -341,7 +309,7 @@ def assoc_sk_only_conn(cfg):
 
 def assoc_sk_only_mismatch(cfg):
     """ Test creating associations based on socket (dev mismatch) """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_clr_conn(cfg) as s:
         with ksft_raises(NlError) as cm:
@@ -356,7 +324,7 @@ def assoc_sk_only_mismatch(cfg):
 
 def assoc_sk_only_mismatch_tx(cfg):
     """ Test creating associations based on socket (dev mismatch) """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_clr_conn(cfg) as s:
         with ksft_raises(NlError) as cm:
@@ -374,7 +342,7 @@ def assoc_sk_only_mismatch_tx(cfg):
 
 def assoc_sk_only_unconn(cfg):
     """ Test creating associations based on socket (unconnected, should fail) """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
         with ksft_raises(NlError) as cm:
@@ -387,7 +355,7 @@ def assoc_sk_only_unconn(cfg):
 
 def assoc_rx_unconnected(cfg):
     """ Test that an Rx assoc is rejected on an unconnected socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
         with ksft_raises(NlError) as cm:
@@ -400,7 +368,7 @@ def assoc_rx_unconnected(cfg):
 
 def assoc_rx_listener(cfg):
     """ Test that an Rx assoc is rejected on a listening socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.create_server(("localhost", 0)) as s:
         with ksft_raises(NlError) as cm:
@@ -413,7 +381,7 @@ def assoc_rx_listener(cfg):
 
 def assoc_version_mismatch(cfg):
     """ Test creating associations where Rx and Tx PSP versions do not match """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     versions = list(cfg.psp_info['psp-versions-cap'])
     if len(versions) < 2:
@@ -422,7 +390,7 @@ def assoc_version_mismatch(cfg):
     # Translate versions to integers
     versions = [cfg.pspnl.consts["version"].entries[v].value for v in versions]
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         rx = cfg.pspnl.rx_assoc({"version": versions[0],
                                  "dev-id": cfg.psp_dev_id,
                                  "sock-fd": s.fileno()})
@@ -448,7 +416,7 @@ def _require_tls_ulp():
 
 def assoc_psp_ulp_exclusive(cfg):
     """ Test that a TCP ULP cannot be attached to a PSP socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
     _require_tls_ulp()
 
     with _make_clr_conn(cfg) as s:
@@ -465,7 +433,7 @@ def assoc_psp_ulp_exclusive(cfg):
 
 def assoc_ulp_psp_exclusive(cfg):
     """ Test that a PSP assoc cannot be added to a socket with a TCP ULP """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
     _require_tls_ulp()
 
     with _make_clr_conn(cfg) as s:
@@ -483,7 +451,7 @@ def assoc_ulp_psp_exclusive(cfg):
 
 def assoc_twice(cfg):
     """ Test reusing Tx assoc for two sockets """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     def rx_assoc_check(s):
         assoc = cfg.pspnl.rx_assoc({"version": 0,
@@ -495,7 +463,7 @@ def assoc_twice(cfg):
 
         return assoc
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         assoc = rx_assoc_check(s)
         tx = cfg.pspnl.tx_assoc({"dev-id": cfg.psp_dev_id,
                                "version": 0,
@@ -504,7 +472,7 @@ def assoc_twice(cfg):
         ksft_eq(len(tx), 0)
 
         # Use the same Tx assoc second time
-        with _make_lo_conn() as s2:
+        with make_lo_conn() as s2:
             rx_assoc_check(s2)
             tx = cfg.pspnl.tx_assoc({"dev-id": cfg.psp_dev_id,
                                    "version": 0,
@@ -753,7 +721,7 @@ def __bad_xfer_do(cfg, s, tx, version='hdr0-aes-gcm-128'):
 
 def data_send_bad_key(cfg):
     """ Test send data with bad key """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     s = _make_psp_conn(cfg)
 
@@ -768,7 +736,7 @@ def data_send_bad_key(cfg):
 
 def data_send_disconnect(cfg):
     """ Test socket close after sending data """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_psp_conn(cfg) as s:
         assoc = cfg.pspnl.rx_assoc({"version": 0,
@@ -786,7 +754,7 @@ def data_send_disconnect(cfg):
 
 
 def _data_mss_adjust(cfg, ipver):
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     # First figure out what the MSS would be without any adjustments
     s = _make_clr_conn(cfg, ipver)
@@ -826,7 +794,7 @@ def _data_mss_adjust(cfg, ipver):
 
 def data_stale_key(cfg):
     """ Test send on a double-rotated key """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     prev_stale = _get_stat(cfg, 'stale-events')
     s = _make_psp_conn(cfg)
@@ -1105,7 +1073,7 @@ def _check_disassoc_ntf(cfg, main_pspnl, peer_pspnl, ifindex):
 
 def _dev_disassoc_notify_multi_ns_netkit(cfg):
     """ Test the notifications dev-disassoc generates in both namespaces """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
     defer(delattr, cfg, 'psp_dev_id')
     defer(delattr, cfg, 'psp_info')
 
@@ -1132,7 +1100,7 @@ def _dev_disassoc_notify_one_of_two_netkit(cfg):
     Disassociating the second one takes the device out of its view,
     generates 'dev-del-ntf'.
     """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
     defer(delattr, cfg, 'psp_dev_id')
     defer(delattr, cfg, 'psp_info')
 
@@ -1217,7 +1185,7 @@ def _psp_dev_get_check_netkit_psp_assoc(cfg):
 
 def _dev_assoc_no_nsid(cfg):
     """ Test dev-assoc and dev-disassoc without nsid attribute """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
 
     # Associate without nsid - should look up ifindex in caller's netns
     cfg.pspnl.dev_assoc({'id': cfg.psp_dev_id,
@@ -1293,7 +1261,7 @@ def _psp_dev_assoc_cleanup_on_netkit_del(cfg):
     Creates a disposable netkit pair for this test to avoid destroying
     the shared environment.
     """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
     defer(delattr, cfg, 'psp_dev_id')
     defer(delattr, cfg, 'psp_info')
 
@@ -1339,7 +1307,7 @@ def _try_disassoc(cfg, psp_dev_id, ifindex, nsid=None):
 
 def _assoc_nk_guest(cfg):
     """Associate nk_guest with PSP device and register cleanup via defer()."""
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
 
     cfg.pspnl.dev_assoc({'id': cfg.psp_dev_id,
                          'ifindex': cfg.nk_guest_ifindex,
diff --git a/tools/testing/selftests/drivers/net/psp_lib.py b/tools/testing/selftests/drivers/net/psp_lib.py
new file mode 100644
index 000000000000..9e31047963e4
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/psp_lib.py
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: GPL-2.0
+
+"""Shared helpers for the PSP selftests."""
+
+import errno
+import socket
+
+from contextlib import contextmanager
+from lib.py import defer
+from lib.py import ksft_eq, ksft_raises
+from lib.py import KsftSkipEx
+from lib.py import NlError
+
+
+@contextmanager
+def make_lo_conn():
+    """Yield an established loopback TCP socket."""
+    # After tx-assoc, the client's egress is dropped, since lo has no
+    # psp_dev, so its FIN never reaches the server. Closing the server
+    # resets the unaccepted child, and the client accepts the cleartext
+    # RST because it hasn't received any PSP traffic yet.
+    with socket.create_server(("localhost", 0)) as srv, \
+         socket.create_connection(srv.getsockname()[:2]) as s:
+        yield s
+
+
+def require_version(cfg, version):
+    """Skip unless the device supports a PSP version.
+
+    Version 0 is required by the spec, so it never skips.  Before
+    skipping, check that the kernel rejects the unsupported version
+    properly - this is the only coverage that path gets.
+    """
+    if not version:
+        return
+
+    name = cfg.pspnl.consts["version"].entries_by_val[version].name
+    if name in cfg.psp_info['psp-versions-cap']:
+        return
+
+    with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
+        with ksft_raises(NlError) as cm:
+            cfg.pspnl.rx_assoc({"version": version,
+                                "dev-id": cfg.psp_dev_id,
+                                "sock-fd": s.fileno()})
+        ksft_eq(cm.exception.nl_msg.error, -errno.EOPNOTSUPP)
+    raise KsftSkipEx("PSP version not supported", name)
+
+
+def init_psp_dev(cfg, use_psp_ifindex=False):
+    """Find the PSP device under test and enable all supported versions."""
+    if not hasattr(cfg, 'psp_dev_id'):
+        # Figure out which local device we are testing against
+        # For NetDrvContEnv: use psp_ifindex instead of ifindex
+        target_ifindex = cfg.psp_ifindex if use_psp_ifindex else cfg.ifindex
+        for dev in cfg.pspnl.dev_get({}, dump=True):
+            if dev['ifindex'] == target_ifindex:
+                cfg.psp_info = dev
+                cfg.psp_dev_id = cfg.psp_info['id']
+                break
+        else:
+            raise KsftSkipEx("No PSP devices found")
+
+    # Enable PSP if necessary
+    cap = cfg.psp_info['psp-versions-cap']
+    ena = cfg.psp_info['psp-versions-ena']
+    if cap != ena:
+        cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap})
+        defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id,
+                                  'psp-versions-ena': ena})
-- 
2.44.0

