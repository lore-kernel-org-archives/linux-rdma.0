Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932763;
	b=0073u+mA5wMwdRGU7BHhYgidtRX6TvN/eSNcxVju40kpIR+RYra/RGXvrUjmidlJXLc7
	 nM1mpczj0R2W946hXkyS71jE+Lpp2LAiR4fWpcHoyWSBhBWd0CC8JbVPIwT44Y3limaPI
	 kxHBcXbUeV6Z53twtvFx4z73BGKWYfGOTvUOYBAi7MTqPM9Bg0gcMf0qnFw9t4X6g4U/e
	 hlvFerM2DlM7vTAGHbOk7pKrnsRJd0FCiRlVT550EF9DvNxswMbjD2FBxvS9XlDFQjjnF
	 XSUSTxcwl9RZ2rrmjleMOBN26VMssLrYPiFxOzRizXIou5Xx1dIRJkXYP1wcbiIKu2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932763;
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
	b=qgqNjWW7/iayq9sUmhoPWvrj3z4Yrdayk+dpQCb58iQXWyNiXOaNh7uRb5lj8mAc3Zlh
	 O0F3d+yaM6w3a3B3Q1jMzlgDuA5bJ1al5QjXVeMGOrN0IbNZxes+B+3P4gSC9PSc+ej16
	 icFPCG8f2zbC8xMh+G/Yzc/klB/hIEXijs9O9cZ2ni/5wEkQT3fP1KOeEoOqpeVzaBmEh
	 6jVAGwfQAS80bEsTvAJY+b1timguB3SSu92dNWdx+pxFOCriFwS1QWgqtGZ7vaD9VQ+n6
	 iqNFS59t9zYBxdIQbOKgBGNVvv3uHgnBZjn/3482sN0pzlGHO1qBJWUhsN51psnzFkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="LIAj/A8V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.62
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013062.outbound.protection.outlook.com [40.93.196.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1066C606A6A4;
	Thu, 10 Dec 2026 19:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1066C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LIAj/A8V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lEqDizjMYmkMXRENWPJk8N+5JR/dXejwESmtPQYh2yHLB0QshKo62McOY1rGG4/zl3EQRoUIsTrYCESdXr9ZMuAqXI56ofzyjCOR3ya6cE80yzo4QhO0OJfiCmVjwcCMQ36igJrzFadAOcP8wagmrCYjmV1EXAtN7hiCH8yYpUNyzs6nATVuQPvv6YlmXD5sCarFv/bSUaBPWHVYqgBp3gS/1O2XMzarqR3c9xgNJrYV6piYykpdd4HKzK9THoEu4NbNRdkNoiF+ia1+MVTVMzafgZUYJJxX+QPkgrjZzRcI8OlVUF4c29bPoxgPURyV/M62lDYLwJ/qVIWbYtUQOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cJkrren2LO/PyB24s1PDfka4kKzKFI2yRg3pEi4dPl4=;
 b=vAC/1r2/WouNO3/49hIfRaryVyBNuNJ02FRpysvTTRLQiR81HvDJPUBUv2PgTpJaDV3o+woqWy9R7Aqv6VvUTnoRCUORuwOOvezXLms08HAd8yAYU0s+Egp+K7w67N3CWuhUuUBluKfdQm6H/Al5hx1nVGD+5rs8aMG4ds22yq8N3N9qBttBUSqZ53Y5FLu/06nPtPEVxBOvuugYKJ9D6xsRFGltXZJ3Id08aXQmgzwmMkCYhETt4fwHbbAaPfmPARxJX4U6q5lQA5JNzlxA9+y+yvjhctUPlOmdDfDw6sEKgkMCQgh/K8j65bGsYGNzXpLxE4mwMXTAU7snutfsPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cJkrren2LO/PyB24s1PDfka4kKzKFI2yRg3pEi4dPl4=;
 b=LIAj/A8Vp/bqXqRsVrSnkbzjY/jgFiYUWfjn5m2hrkpwjSpb9xklOGzxf9XpzIL+8VYr6YiYoFdDH5DpTf+Mdj3QbYSkJ8js/pc/K21yGX/E1hqx/rxF55YwY6FYdh/CCU1/eGyWD593RbWzD3cL2P5UMHoqaM1eqqRUcQvv0TWCv01sxoE7U68PTWR0VwNyksXgmBynWhSctpVXm3wKNv1FnRIZp8Td7MJa707qRNncR7tv2opm4ANl/trBB5r3PqS+fPMya2Q6gtYp1oUjgMPKt9um0Y20VGARpXhQ3NgcuDeU1/jnJxgogg6AKaWzbp7EJYyIKlTKA8mGaXArJQ==
Received: from CH5PR02CA0018.namprd02.prod.outlook.com (2603:10b6:610:1ed::20)
 by DS6PR12MB934327.namprd12.prod.outlook.com (2603:10b6:8:4c5::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 19:59:11 +0000
Received: from DS2PEPF00006E20.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::29) by CH5PR02CA0018.outlook.office365.com
 (2603:10b6:610:1ed::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 19:59:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00006E20.mail.protection.outlook.com (10.167.23.213) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 19:59:10 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:58:40 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 11:58:40 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 10
 Dec 2026 11:58:32 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Alexei Lazar
	<alazar@nvidia.com>, <bjorn@kernel.org>, Boris Pismenny <borisp@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Zahka <daniel.zahka@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>, open list
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<linux-rdma@vger.kernel.org>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Mark Bloch <mbloch@nvidia.com>, "Narcisa
 Vasile" <narcisav.kernel@gmail.com>, Petr Machata <petrm@nvidia.com>, "Saeed
 Mahameed" <saeedm@nvidia.com>, Shuah Khan <shuah@kernel.org>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Stanislav Fomichev <sdf.kernel@gmail.com>,
	"Tariq Toukan" <tariqt@nvidia.com>, Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>, William Tu <witu@nvidia.com>
Subject: [PATCH net-next V6 RESEND 7/7] selftests: drv-net: Add PSP HW-GRO conformance tests
Date: Thu, 10 Dec 2026 21:57:17 +0200
Message-ID: <20261210195717.2766996-8-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261210195717.2766996-1-tariqt@nvidia.com>
References: <20261210195717.2766996-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E20:EE_|DS6PR12MB934327:EE_
X-MS-Office365-Filtering-Correlation-Id: bf19210f-861c-4988-937e-08df56f80ecb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261022105027099003|10067099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261021135927099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	IIr/tl+Vnn7paMjmNBYKMzOtZZ32fzva0R6pHMJxL4YbBM89UPcPx65tteVKn6wHolIzjIJX+xwa2Qm8icCeIXcaS9aT2hbAIwIM1t9QGGax6H2717AZIbeyaNMRPbdBenNKs0vcTQcVUUXm50xjH+Pg5++9iE7a40e+kM5PAiRu5wcPcbC2moGALDU3VxEiN/qat9DWGx9UoBja8nCj/Uv+I/6h0s/x+J+8a4MrbJe10D0ITlELZ9HCYXut9AjxfCHBKp4KJPNxqzY9ANw23xVkJXlk4K1bGOgpSAI8vgSpGHX+jd4CKN7h9+dP3/P2waF08nO3HgOTYKHFHTSuiIHVMkKCo1xppIo9EaCUhPVunVpBgnedfPCb9IZSfNth+JQ7IX6wq3mrdkSiPZIdGbfZehQWnuuAcD9Q/HUkFZc8AYfEYZ9DW/hIwE8Vw8AWU+PTas8F71Hdxu1ntPViUhGfeHdwe8oqUh2DhIROUYY69kyG6z9H0jNetbEm35hSHMM/4Ioy9xyGIM4cr2DM8ySj4V9mJAnxo2gWNaBFzjeiMoriioFi1/yzcsuj1bumHulW3MAQK2V+T6oiAxqaFsDWwD4thq1lRL9eF1wLMHvRYyN5g/JXWxxwdY/aMx463XN90BneaXF+QOb28QGzkXTKPjBzAqv1r0qRYzqkZZFHJ+Nhi315rbSrehJgybVD/N7Jfcma6uTaKkfXzLodww==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(10067099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261021135927099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zHcfmgGTR8DjhMaYOcFrw+6gooYcEYSqa5FNS6ZRpCM2S0O10aOnamwux9uq7VaSEnfsfbpctURjbuXy5GRdWqPYCovAzTemCz7UooxoGqBNzanLZn2WhyctTto/+dla8ToVskyrxC+E5imni/mj4kX9XCU9/xzUBb+5gE2rABhljUTnFyRtNw1baTrehoyoEsLwLCKzsOuoNqZmXV1DnTm0W8t0UplRoLAGsNN8NRe97e4fvDB02YH036vt8jWpHDexYyXgGT1ZbTHS251MBUVM/Hd/089kr8UK0Y2yn/9oe7TCnlBzy5g7XyoqlI9VhUFRqQe4J0kKH1O940YWccE6lWwHJBlKIO+f1R6e8wzom6J66j9aIaMBMyrn0ykpLb55puTwTn/Vu7sEqhNPN/1lrIDnPkWdIrd/UeTu+s/Om+pU5EX5R1EvmgVVnh1j
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:59:10.8679
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf19210f-861c-4988-937e-08df56f80ecb
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E20.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB934327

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

