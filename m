Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675919;
	b=Yo+z82yAIXVN9Wy5SC7n59RiMMwxSfXy15kqvcYlQtPViSfp9RyfrRL9IZdgxoHzApKZ
	 3gEIuuzLsgrYRzTkxgx+aHvVcuao4NYZyTmGSUQI4UJybGjlcftpFH6OpoF5yFjgSNA0s
	 5uZqo2V91W6FiT9AjwjAF1TuX58RAQKsF1w/V/Lkr4okDx+O36t7AUQhIVH2Qo/7QiOu+
	 o5SOeoEGu2LMf8pvIEm7s5gr4T5GsICWNgnq+w63awy3kCc3/JJkw2LO9tNDNhGLr+Xzq
	 7/PYAfeSx4EX9ZH4daCn4lnBHXPW2si2xpeOJGDKNVy3gqZbbgkhG0iHuxEho6eG4SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675919;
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
	bh=dbkOU3vE4DYtgM64aAlknMVA95ryKnjBIgBtr1dum0Y=;
	b=YpCdOdmEVPg4havLwJEgh6YsYPSPzwZS+mNv8b1ttibsDqjgGT0dwIq8TQuJutzfh5b3
	 O4LIWM+DjWAD9u0RAt1PDK0IczENwidO5oSKi3m0BP8xaro/U5aWm/ST1He4+DGUBolSV
	 6q/lmIBcdLeaY09zKQGorL8Y8cm0VkN+zL9PzuXolzNQ5fM1KsnB9WU0Y3dZBLRbjMmi2
	 r2M6R387AP+KSc53Ecc78uD/XCqBHMEtaIMICxQFVpgXDZ9Hbbu9sGyUoEu8U50Z4RF/8
	 BpFryubARkuUMRV4GwgOwDzlicdOCEmMXw4DxsA8RqAKT8tQGJN0076eaFKwMjs9r3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vwa8fFDu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.32
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013032.outbound.protection.outlook.com [40.93.196.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B00C606A6B2;
	Mon,  7 Dec 2026 20:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B00C606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Vwa8fFDu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s3TtJpqd3aE/bIynkcRJHM78ZO7dIAV7ocmu+PHlAHKU1AqVb2aftUUBVPXq2l5+o8wacGvIibQSKqRB88cww87wXYUbOToFXPXWmQJ47bxELwKOrizWqnMBj4Zcs3J+9Hm4g7jj6q7dxMNYkO+7g2S912Go+ScUxC/VfBejOUPskSfQnR+UD6TAneALMrgtu9v1UL/uLL2lFhvmGpMkWpvf0ci7jgo10Oe7OWfFVlE4htM6tEpFq5GU+x25niFma2IzNW+w7cJ8CwLTrYQHSsGaTQRayUETP7cR00oYXP97bHUvhrC33Z9axsqkJ+huJITGeYDLOpP0ud4xdvzmIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dbkOU3vE4DYtgM64aAlknMVA95ryKnjBIgBtr1dum0Y=;
 b=MvqEYEP/Me3FWfuPn2St+XEUSSsdUMx1d81+yVGIDgzieIdD7r1uVfZOnYFCnl80gHwPCVMSv1f8AsLn/lRy4SWCOKQAjI3c8SqI1RugdpVCmt0Zz2YTYUdTcaqbWKcHZXrc/PG37sgCjbq2LaJAtSamJTMZgdk71r1VksGRFdtPq7n33G49fd8oLMAeeJRtgPEze2khJRv/YtKUnBB1gP+S4gp+nceeoYIScgzd69rEIs6FDkc/eNkwDND429dpF5x3SFLsd9tejE0kPeCKnaSe5B/4d+/uQLgz15JTgwoAaza7WBhIDLB9BFCX9a3LyS6ld8RxRF9G+/x5rEj3mQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dbkOU3vE4DYtgM64aAlknMVA95ryKnjBIgBtr1dum0Y=;
 b=Vwa8fFDuMgChWwczA48dyLWHc0vGYnW4/1G5pte2RnHY1065cS+RjrtzIXJxgfK/6e9U/hBKHamNO0fgRi1EpzMuVh14yRVdShR86XY4TcInhM74TLnTe6RNwbnQ5c9uSMWIw96EmpvYmAqR7bJ+H40gbvnnzlgqJ3yqK64/aIS6uiHdMkWqFpzWdNbF0Zbum5RZg0VCdPQsa8eYNG9iFk7881VqEDY2j435Dwr80uEMcZNpPf1FDZku51zIXxjRQgqwpgMq7uqnbBS0vbg1yKKqgrrRTJZN1qfosLyR3pAR55f4yn8PUPqd3dZdH2Bn18JJuOOQwCXNE58tXLwvmg==
Received: from CH5P221CA0017.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::17)
 by PH7PR12MB6881.namprd12.prod.outlook.com (2603:10b6:510:1b7::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:38:08 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:1f2:cafe::69) by CH5P221CA0017.outlook.office365.com
 (2603:10b6:610:1f2::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 20:38:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 20:38:07 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:37:38 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 12:37:37 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:37:30 -0800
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
Subject: [PATCH net-next V5 7/7] selftests: drv-net: Add PSP HW GRO conformance tests
Date: Mon, 7 Dec 2026 22:36:14 +0200
Message-ID: <20261207203614.1309090-8-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|PH7PR12MB6881:EE_
X-MS-Office365-Filtering-Correlation-Id: b8b992ed-993f-4d31-9118-08df54a20032
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261026140227099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	e27bGHHNuBeHCYtf4dHPfzDLlG+eSPHljvM9NJ1AtZ640jcDjX9QJZlCfm6fUVbQAaZI5IVRFhKNV7jYkp4UQ8MCVaGzvtGc3c3mwPTrwprfo231R1zYiEh2DPwLNLfDMIoLUCgEFqlSBfVs+Mnl8zpModfhHonhTBkxPBF2G8NDaPSeQBTbYYTcIeB2+3bspvBaBQmV4eTMUieWDHky9jhpK9XO+SpNaeqPs0JERBASQ6hwMQ2/ZZ0203DFgAfpyuAYcvE4292uLiowCULc2LrOsC5Uv9uetWv7Mn7cYFhkYCt/4WcqAiaCQFVYtt+yIMPSIAoyTraH9RKlGexkUbG3qJG7NIzn9ySBVRzLbh51DmGzCwLA0uUxUxGAtS+JAjKNa2ihz+9YpL/0AXXZfnOxkZs84slRVo/m2dhMD6ynNwWf+AB9D7MDBXxOJK1JEv7rQicjaKMec3GevjylMDBFX4WVhXyRggXpFhLcyqKhHnp9HQCSn3vi76dI1iZaqVAPHPAj2Vf669sMvGcLMROGbqoZLrED5SH60r4FULkvAMlEp7mLVo731oXtNT+fmkEMBldvGjLJ6eHXBXF/TrfahqPBaJizkx5ltFVU5qjBPmxoyCI0DgDI5TpAajY5kN2pDLCDqxu1RyoNgovZTca/lAITpHTPFCrqdXxL8aO1o4bMn2osv3OWzBfbbHya4wEqUwTn4keaUoF6M8iYoQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZvkbMSQqpbnIY1iGZj+q1QdZLa1PSW7zOk9I5wJx1N4DhXbKpHU3aZUNXUtRJBy4xk9E8Z04jcO2CnQnW/E1cuo78oTpNEhU1mE+RnY91qlxJqn6QwdVuzMLaCicG/8E06BY4DOOGPM9ZbpHh+WTzUCv/RYzhJG9MIBJrWMZUo7eHdlcboQWu0r+CmfEJoXEfrddGsw6r19VLxUsy5aqrV2r7DbCWaraqd3E1NeUUV2qrNfqPlzG+RlAdV3k7zfhml2ZVf60wTiuHKibMfv/XqUgAhu2rV998oCTkdup+ci6/cFs63hNWOOBByZ9VST/s9gQB9wInTG7bCdDacCCs02qFoM83YSQfOvl7Id6AYmfmwjEThG/l7piOBkuwrI5v/vnRXq76c84zRzYBog1+CzlFTtIkZbBjoDPp0XhV30ukNrgv+j2gfm6g5iZwqtb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:38:07.3065
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b8b992ed-993f-4d31-9118-08df54a20032
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6881

From: Cosmin Ratiu <cratiu@nvidia.com>

Add PSP conformance tests using the same gro helper binary as other gro
tests, but in psp mode. SPIs are procured by psp_gro.py from a real
PSP device and handed off to the gro sender & receiver via the
--psp-assoc arg. The sender crafts and encrypts packets in software, the
receiver relies fully on the HW to decrypt, decapsulate and do HW GRO.

Because the NIC decrypts and decapsulates before the frames reach the
receiver AF_PACKET tap, the gro receiver sees the plain frames and the
assertions remain exactly the same as other gro tests.

So these tests verify, at length, that the device does PSP HW-GRO the
same way as plain TCP.

Additional PSP-specific tests are defined to check that GRO doesn't
merge packets across PSP versions, SPIs, encryption-status, etc.

The IPv6 extension header gro tests are not included because they don't
work with PSP due to header ordering (IPv6|PSP|IPv6ext|...).

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 tools/testing/selftests/drivers/net/Makefile  |   1 +
 .../testing/selftests/drivers/net/gro_lib.py  |  19 ++-
 .../testing/selftests/drivers/net/psp_gro.py  | 127 ++++++++++++++++++
 3 files changed, 141 insertions(+), 6 deletions(-)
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
index 000000000000..0f82fd0102ea
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/psp_gro.py
@@ -0,0 +1,127 @@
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
+    for ver in range(4):
+        for proto, test_name in gro_variants():
+            if proto not in ("ipv4", "ipv6"):
+                continue
+            # PSP doesn't support IPv6 extension headers.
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
+    """Frames from two different PSP versions are decapped and not coalesced."""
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
-- 
2.44.0

