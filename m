Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829821;
	b=CNK/GJ02wggyR5B5rasHuVsUCPMpRggXy9L6wtRReIK3SRXDhyuJhYsiiCq6RIZX7jIC
	 JNBTaDAe4zGf4//8igciNpcWUgSAPNht37uJFlm/AGbaAkgTHqyA5gzhxddgaYjMuE2rf
	 v0IG7w/A2stzu9mBfFdwTO9bHhMjzfkKlIJbyXdMJDOn3X6DDaoUyciF2f1xB+OzNABKY
	 tK/7Bv+VdnhPn2YgN5vTrKOP92J/gxE0sGIK13ZbEBHxOOMMbXlzrBxVkWoSuOGLZd+Aj
	 4Fq7hI8XHAesv1p2RY6k1OCE6A45EcniXHO16CpwY4FQebeyb5HsGyBbeLQWOllTQ/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829821;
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
	bh=FZ+CffH/OEVCspqLruuQ78Zhn8dHP96Hx+dBK9q3jd8=;
	b=ReF+b6fy0fzFbFQsblMS/cPE4mLfez5uYnFJJ7rGhebHx12D3b2BlGs4u5/VP0AeuXFw
	 pYiFbAUyYSriE1zODKYDsEcg0OwRiMGPqZAhMyw7Ox8qHfcmmnrjS2Puaw2PqmokN7h6f
	 C/9qgeCpOOkORn+K8Y2RNesrbfswVuyr++ihX+XxRrgGlNON9AHN1rxLkbhpzChu1u0vE
	 RizznuBPhyTh11sma05JG/DyBF+kaPxbp0shsbQtvWDNYamnQ5z/IKdZ0MLdP2UniD4do
	 rUIu9MMiJl1d1Hr+Mr4U+NvKPp5ZkLv82HQSmYg1M+OZguUGCsz6thAVB0F0IzbwX+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YORab0ul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.26
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D57606A33A;
	Wed,  9 Dec 2026 15:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D57606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YORab0ul
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=boQHONvLybyFJ9R13okhGnDh4xikCY4SFJcadyQ0Czgyfl5JC9VfagMWjXXy1YXkBnS2gMSB/VptcOhZz5mBzY8uV3eM+kck+K2L9WpAb1rhmvI0v1rrx7wlxknmmN1iYdlgWc+g6E95zJrXl/NKGDvv3qAHagkNfA8f42nkeloWNEH9cz/HvhZhu2BsuTsCkEADGGqzlw/FQ7jskQ/JlzY3RyntGLGDTpOvaUx6u+uiZMXtzfmJV4YKrnP8Mk1PzOdxSK1dgE/ScPmEvFVAby9Q9WYWhRsPEWR7fvXfuwEQZqXGIkdK76fVFW0mCpWE99vKZIxL72rBoMeGj8mIog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FZ+CffH/OEVCspqLruuQ78Zhn8dHP96Hx+dBK9q3jd8=;
 b=t2aaz6JzIayIOF/RFsIFixkdoWl4EeOL4ypm2AGWsK8bSrTqPfHpEJiu0HE63NMJaAXghja9+/4EnDUTwOZQrxDD4WjAB8oohnJcFdT0a6KGEITokuGjNUVhEwzx6b+QqhtNrhuSaRQkrhMFxFMxzov5+v1/Id1CY8lBeDqNdFcAylphFgw0xSC049tCFdqLuvbsgefLrm3ApbNSZcGB4ZoAy1cOxlKLhGBri+hhl0JWiSsNpFXGJN3G1JFP4Q6aKisMrIfAFRVshrrxo9EozEdV5q30s2oBrIyjfoTASWp6lFz9QJC0UBy+i8TAVD8Uyj0oPTCVTA3suC0D42rfJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FZ+CffH/OEVCspqLruuQ78Zhn8dHP96Hx+dBK9q3jd8=;
 b=YORab0ulhcXUrTH8I5LS2HGbhHREEvNDD/EMMAGIsEu1O2KVD6eWDUXPxq+UzaTIf/OH4y3el/RsmEEI4YGBYynakTuS2BR0jqsqcYRvbJk9pVJTGJjg8ftt9AW/PB56fNpDSQrq2icOGca7iXKcD4Ho3c2bmMobxKN2o19neLAR5lhUQcajEWdHkOAdndefAnLtGKrOYv2ihSNlW9D59dxUaQ3O7RJ0C3nZ4ukZ6Dl4qAzlRTgvuXrpNYJf+M1BsDXDQdRff5GUlKGvcxwaah2u0kGqr0eeTabM011gmWdhyvBoKAglzth2mQ1sWlX6dNunnKzWderHDaCqQPwK9Q==
Received: from MN2PR15CA0047.namprd15.prod.outlook.com (2603:10b6:208:237::16)
 by CY8PR12MB7754.namprd12.prod.outlook.com (2603:10b6:930:86::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:23:23 +0000
Received: from LV8PEPF00000065.namprd03.prod.outlook.com
 (2603:10b6:208:237:cafe::a9) by MN2PR15CA0047.outlook.office365.com
 (2603:10b6:208:237::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:23:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 LV8PEPF00000065.mail.protection.outlook.com (10.167.248.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:23:23 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 07:22:53 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 07:22:52 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 07:22:45 -0800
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
Subject: [PATCH net-next V6 5/7] selftests: drv-net: psp: Extract shared helpers into psp_lib.py
Date: Wed, 9 Dec 2026 17:21:54 +0200
Message-ID: <20261209152156.2122708-6-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: LV8PEPF00000065:EE_|CY8PR12MB7754:EE_
X-MS-Office365-Filtering-Correlation-Id: daee968c-02f2-4921-96f4-08df56085d1f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|7416014|5023799004|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|10067099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Y9mDCdiCGx05ZdWnFeZwfadYR7owvMNBDJE3mfoaR35+iOK7QnvvQYh+Ni7rY8Y6t7qzoaoVQwoNNhrA05vP31lj4OuS5M1i2DC13xa48BteVSI/ZMLN31+DqszyK5Ww2L/ftx7HjBetVNEYIbfHVE1vceL6hs1IbYXDaktGpxEEdbtQn6oPLV0AEPWsXU12SDL1pwyNf6AQaIs/m2fjb6KXochHOQaM69N7LWEYLgNkJuHx3Ug2YeOV3Q5o1NtrkSgeHmSxsS24a7YYM/WuYPjWq1ifEQ7WO8RPlCfFYFIas2N4HkM0wDk5ZCYqQ3244+nwTi7H3VV9fLsNkF96Rb5Y8EZOMHY9/57XPPGR1E79dGUVtBl3r3o7RAdSGzagvlNrNa9qjOA5UokKiUJt8IsHJ/CNVsU2pt7jJgp/OXJ21XJoTOX9/p+hxtH+WjER96mJRl2SXWhuuGtT000tWTGf6Zy9QAr1VheyC1oQsOs9s1jRWBDbAmsH2Yjb9Q9l7ljzOfCBFsdfy1UJZQ+AbI2EZGFoJFKmz9hSoN85Nj1IYguJ/WSzqdCrr8Ypx9UQSyeSTq7OP0ARu6EdrUBOkv/Vhue/lhILEGMOgrr07pFYv4jHpuIN7jNyFgZzCS74xVqKnGWrnQnQyLHe6mzhxSO4ehIuyGe0with2FMNSjS1hgQZQD9l2wFRxCYgur38ZfbGy7jzM3i5p0vBa0cV1w==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(7416014)(5023799004)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Z7b4xW1yBHe6cweB9pB4ym6TU/POLjWjYAl3gmq2wCViaS1sU0V2g1MZkaIKZpmKEPxtfel0eWnOByjOMVIqThuyIlYdX3Np9NmGLln+dBqwqymQgV3w9DVz8VmlNW1pbEnqY0p4WaC98xJoOioKVcqUYbXshiJus9NuCQFyIX0cuFzvXv9DUz7IVvnnZUQOXmZeZXJ0e8zZ0vf/Z4RehJDbJT+7TBjAwOFa2tM5MLNfFn4hBH3lmzmguhjJguOHn6b6nm9JmCynX6xbe0s8fIFlQo6gjovDTo+zReDiGwdanBckoF5texIhhbatY4uyUsdmLeSTKVegJz6s6bTkiV8YaFnSNkzIAEPhWezVqC7r8tlRGL2KfEa20SwRBPx9sRD1HfgUhXn27LlLQCGygbf4PhN/HQKTgDkrxAwB/jsPji4UQGNiWDgGw5Mpac7o
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:23:23.0079
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: daee968c-02f2-4921-96f4-08df56085d1f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000065.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7754

From: Cosmin Ratiu <cratiu@nvidia.com>

Put init_psp_dev(), make_lo_conn() and the logic for requiring a psp
version into a shared lib, since they will soon be used by a second test
file.

No functional change for psp.py.

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 tools/testing/selftests/drivers/net/Makefile  |   1 +
 tools/testing/selftests/drivers/net/psp.py    | 141 ++++++------------
 .../testing/selftests/drivers/net/psp_lib.py  |  70 +++++++++
 3 files changed, 117 insertions(+), 95 deletions(-)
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
index 67577f722b3b..dfb4e1dc3233 100755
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
@@ -189,13 +178,6 @@ def _psp_txrx(cfg, s, rounds, sent=0):
     return sent
 
 
-def _require_version(cfg, version):
-    """Skip the test unless the device supports the given PSP version"""
-    name = cfg.pspnl.consts["version"].entries_by_val[version].name
-    if name not in cfg.psp_info['psp-versions-cap']:
-        raise KsftSkipEx("PSP version not supported", name)
-
-
 def _get_stat(cfg, key):
     return cfg.pspnl.get_stats({'dev-id': cfg.psp_dev_id})[key]
 
@@ -203,34 +185,13 @@ def _get_stat(cfg, key):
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
 
@@ -242,7 +203,7 @@ def dev_list_devices(cfg):
 
 def dev_get_device(cfg):
     """ Get the device we intend to use """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     dev = cfg.pspnl.dev_get({'id': cfg.psp_dev_id})
     ksft_eq(dev['id'], cfg.psp_dev_id)
@@ -261,7 +222,7 @@ def dev_get_device_bad(cfg):
 
 def dev_rotate(cfg):
     """ Test key rotation """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     prev_rotations = _get_stat(cfg, 'key-rotations')
 
@@ -276,16 +237,16 @@ def dev_rotate(cfg):
 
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
@@ -296,9 +257,9 @@ def dev_rotate_spi(cfg):
 
 def assoc_basic(cfg):
     """ Test creating associations """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         assoc = cfg.pspnl.rx_assoc({"version": 0,
                                   "dev-id": cfg.psp_dev_id,
                                   "sock-fd": s.fileno()})
@@ -315,7 +276,7 @@ def assoc_basic(cfg):
 
 def assoc_bad_dev(cfg):
     """ Test creating associations with bad device ID """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
         with ksft_raises(NlError) as cm:
@@ -327,7 +288,7 @@ def assoc_bad_dev(cfg):
 
 def assoc_sk_only_conn(cfg):
     """ Test creating associations based on socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_clr_conn(cfg) as s:
         assoc = cfg.pspnl.rx_assoc({"version": 0,
@@ -341,7 +302,7 @@ def assoc_sk_only_conn(cfg):
 
 def assoc_sk_only_mismatch(cfg):
     """ Test creating associations based on socket (dev mismatch) """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_clr_conn(cfg) as s:
         with ksft_raises(NlError) as cm:
@@ -356,7 +317,7 @@ def assoc_sk_only_mismatch(cfg):
 
 def assoc_sk_only_mismatch_tx(cfg):
     """ Test creating associations based on socket (dev mismatch) """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_clr_conn(cfg) as s:
         with ksft_raises(NlError) as cm:
@@ -374,7 +335,7 @@ def assoc_sk_only_mismatch_tx(cfg):
 
 def assoc_sk_only_unconn(cfg):
     """ Test creating associations based on socket (unconnected, should fail) """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
         with ksft_raises(NlError) as cm:
@@ -387,7 +348,7 @@ def assoc_sk_only_unconn(cfg):
 
 def assoc_rx_unconnected(cfg):
     """ Test that an Rx assoc is rejected on an unconnected socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
         with ksft_raises(NlError) as cm:
@@ -400,7 +361,7 @@ def assoc_rx_unconnected(cfg):
 
 def assoc_rx_listener(cfg):
     """ Test that an Rx assoc is rejected on a listening socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with socket.create_server(("localhost", 0)) as s:
         with ksft_raises(NlError) as cm:
@@ -413,7 +374,7 @@ def assoc_rx_listener(cfg):
 
 def assoc_version_mismatch(cfg):
     """ Test creating associations where Rx and Tx PSP versions do not match """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     versions = list(cfg.psp_info['psp-versions-cap'])
     if len(versions) < 2:
@@ -422,7 +383,7 @@ def assoc_version_mismatch(cfg):
     # Translate versions to integers
     versions = [cfg.pspnl.consts["version"].entries[v].value for v in versions]
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         rx = cfg.pspnl.rx_assoc({"version": versions[0],
                                  "dev-id": cfg.psp_dev_id,
                                  "sock-fd": s.fileno()})
@@ -448,7 +409,7 @@ def _require_tls_ulp():
 
 def assoc_psp_ulp_exclusive(cfg):
     """ Test that a TCP ULP cannot be attached to a PSP socket """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
     _require_tls_ulp()
 
     with _make_clr_conn(cfg) as s:
@@ -465,7 +426,7 @@ def assoc_psp_ulp_exclusive(cfg):
 
 def assoc_ulp_psp_exclusive(cfg):
     """ Test that a PSP assoc cannot be added to a socket with a TCP ULP """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
     _require_tls_ulp()
 
     with _make_clr_conn(cfg) as s:
@@ -483,7 +444,7 @@ def assoc_ulp_psp_exclusive(cfg):
 
 def assoc_twice(cfg):
     """ Test reusing Tx assoc for two sockets """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     def rx_assoc_check(s):
         assoc = cfg.pspnl.rx_assoc({"version": 0,
@@ -495,7 +456,7 @@ def assoc_twice(cfg):
 
         return assoc
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         assoc = rx_assoc_check(s)
         tx = cfg.pspnl.tx_assoc({"dev-id": cfg.psp_dev_id,
                                "version": 0,
@@ -504,7 +465,7 @@ def assoc_twice(cfg):
         ksft_eq(len(tx), 0)
 
         # Use the same Tx assoc second time
-        with _make_lo_conn() as s2:
+        with make_lo_conn() as s2:
             rx_assoc_check(s2)
             tx = cfg.pspnl.tx_assoc({"dev-id": cfg.psp_dev_id,
                                    "version": 0,
@@ -516,19 +477,9 @@ def assoc_twice(cfg):
 def _establish_psp_conn(cfg, version, ipver=None):
     """Establish a PSP connection and return after key exchange
 
-    Requires _init_psp_dev() to have been called first.
+    Requires init_psp_dev() to have been called first.
     """
-    # Version 0 is required by spec, don't let it skip
-    if version:
-        name = cfg.pspnl.consts["version"].entries_by_val[version].name
-        if name not in cfg.psp_info['psp-versions-cap']:
-            with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
-                with ksft_raises(NlError) as cm:
-                    cfg.pspnl.rx_assoc({"version": version,
-                                        "dev-id": cfg.psp_dev_id,
-                                        "sock-fd": s.fileno()})
-                ksft_eq(cm.exception.nl_msg.error, -errno.EOPNOTSUPP)
-            raise KsftSkipEx("PSP version not supported", name)
+    require_version(cfg, version)
 
     s = _make_psp_conn(cfg, version, ipver)
 
@@ -547,7 +498,7 @@ def _establish_psp_conn(cfg, version, ipver=None):
 
 def _data_basic_send(cfg, version, ipver):
     """ Test basic data send """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     s = _establish_psp_conn(cfg, version, ipver)
     data_len = _send_careful(cfg, s, 100)
@@ -582,9 +533,9 @@ def _rekey_tx(cfg, s, sent):
 def rekey_rx_incomplete(cfg):
     """Test rejecting Rx rekey until the PSP connection is established"""
     psp_ver = 0
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         assoc = cfg.pspnl.rx_assoc({"version": psp_ver,
                                     "dev-id": cfg.psp_dev_id,
                                     "sock-fd": s.fileno()})
@@ -612,9 +563,9 @@ def rekey_rx_incomplete(cfg):
 def rekey_tx_incomplete(cfg):
     """Test rejecting Tx rekey until the PSP connection is established"""
     psp_ver = 0
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
-    with _make_lo_conn() as s:
+    with make_lo_conn() as s:
         assoc = cfg.pspnl.rx_assoc({"version": psp_ver,
                                     "dev-id": cfg.psp_dev_id,
                                     "sock-fd": s.fileno()})
@@ -635,8 +586,8 @@ def rekey_tx_incomplete(cfg):
 
 def rekey_rx_version_mismatch(cfg):
     """Test rejecting an Rx rekey whose version does not match socket state"""
-    _init_psp_dev(cfg)
-    _require_version(cfg, 1)
+    init_psp_dev(cfg)
+    require_version(cfg, 1)
 
     s = _establish_psp_conn(cfg, 0)
     try:
@@ -653,8 +604,8 @@ def rekey_rx_version_mismatch(cfg):
 
 def rekey_tx_version_mismatch(cfg):
     """Test rejecting a Tx rekey whose version does not match socket state"""
-    _init_psp_dev(cfg)
-    _require_version(cfg, 1)
+    init_psp_dev(cfg)
+    require_version(cfg, 1)
 
     s = _establish_psp_conn(cfg, 0)
     try:
@@ -679,7 +630,7 @@ def _get_psp_ver_variants():
 @ksft_variants(_get_psp_ver_variants())
 def rekey_rx_basic(cfg, version):
     """Test rekeying the Rx key of an established connection"""
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     s = _establish_psp_conn(cfg, version)
     try:
@@ -696,7 +647,7 @@ def rekey_rx_basic(cfg, version):
 @ksft_variants(_get_psp_ver_variants())
 def rekey_tx_basic(cfg, version):
     """Test rekeying the Tx key of an established connection"""
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     s = _establish_psp_conn(cfg, version)
     try:
@@ -713,7 +664,7 @@ def rekey_tx_basic(cfg, version):
 @ksft_variants(_get_psp_ver_variants())
 def rekey_both_sides(cfg, version):
     """Test rekeying both directions"""
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     s = _establish_psp_conn(cfg, version)
     try:
@@ -753,7 +704,7 @@ def __bad_xfer_do(cfg, s, tx, version='hdr0-aes-gcm-128'):
 
 def data_send_bad_key(cfg):
     """ Test send data with bad key """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     s = _make_psp_conn(cfg)
 
@@ -768,7 +719,7 @@ def data_send_bad_key(cfg):
 
 def data_send_disconnect(cfg):
     """ Test socket close after sending data """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     with _make_psp_conn(cfg) as s:
         assoc = cfg.pspnl.rx_assoc({"version": 0,
@@ -786,7 +737,7 @@ def data_send_disconnect(cfg):
 
 
 def _data_mss_adjust(cfg, ipver):
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     # First figure out what the MSS would be without any adjustments
     s = _make_clr_conn(cfg, ipver)
@@ -826,7 +777,7 @@ def _data_mss_adjust(cfg, ipver):
 
 def data_stale_key(cfg):
     """ Test send on a double-rotated key """
-    _init_psp_dev(cfg)
+    init_psp_dev(cfg)
 
     prev_stale = _get_stat(cfg, 'stale-events')
     s = _make_psp_conn(cfg)
@@ -1105,7 +1056,7 @@ def _check_disassoc_ntf(cfg, main_pspnl, peer_pspnl, ifindex):
 
 def _dev_disassoc_notify_multi_ns_netkit(cfg):
     """ Test the notifications dev-disassoc generates in both namespaces """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
     defer(delattr, cfg, 'psp_dev_id')
     defer(delattr, cfg, 'psp_info')
 
@@ -1132,7 +1083,7 @@ def _dev_disassoc_notify_one_of_two_netkit(cfg):
     Disassociating the second one takes the device out of its view,
     generates 'dev-del-ntf'.
     """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
     defer(delattr, cfg, 'psp_dev_id')
     defer(delattr, cfg, 'psp_info')
 
@@ -1217,7 +1168,7 @@ def _psp_dev_get_check_netkit_psp_assoc(cfg):
 
 def _dev_assoc_no_nsid(cfg):
     """ Test dev-assoc and dev-disassoc without nsid attribute """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
 
     # Associate without nsid - should look up ifindex in caller's netns
     cfg.pspnl.dev_assoc({'id': cfg.psp_dev_id,
@@ -1293,7 +1244,7 @@ def _psp_dev_assoc_cleanup_on_netkit_del(cfg):
     Creates a disposable netkit pair for this test to avoid destroying
     the shared environment.
     """
-    _init_psp_dev(cfg, True)
+    init_psp_dev(cfg, True)
     defer(delattr, cfg, 'psp_dev_id')
     defer(delattr, cfg, 'psp_info')
 
@@ -1339,7 +1290,7 @@ def _try_disassoc(cfg, psp_dev_id, ifindex, nsid=None):
 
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

