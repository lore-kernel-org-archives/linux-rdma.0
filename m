Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796582757;
	b=J3D+2b0sclTSBibgDCI0KZFwhzMmCaocSC+FJTDRyPCblf14doT5YD+YQNUnkmTKxyCo
	 QH1JAyNHFpzKqgTQfrN/c46/smRtnS2xqD6OXyKnYKvc8h1GbUBILWVvpO1K/vW5ttf52
	 EgaoXKLSQ9EQii/N5HhHTC5h91uiC428cyQx+2CGbQzGx9lXH8/scNzcJrBwWPfOUv//Y
	 fa6iBZplmWDje/+MW7kJwejxVVv9TqgHwgqnI/a/UXbRwa8yMcfPDfSghO9lDPi+IoOeq
	 9Q/A/nBZtuoNvd6yR2nzQtIfi7fnyke+qzcb8ZT02/m2nwtQNB3+DsF/41grWNnSoBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582757;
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
	bh=WVUXqQ1qjFHojBShl45wUy4P0I675DtBbEt1nEvET3M=;
	b=EELc578sUXGDO3uvPdDxcrO/9CVH2Vrff7NUL8StubmVvyFeRnTwJVM+efDYf156VSYh
	 Bu2p9X1n+hH+2gghvc7Z2GUyroXeehhPxxFCBa9dLeNjWpHKLxVO9K7s1DPfKUnfgv3CG
	 5ll11ofF7kvfG5ohKohC/EeYl/DuOtM97KDlpwMW7ErOqqGf9U8lydLco0rNOGpZCf7N7
	 DTmEq45D075tPO9vkJoLIelv4FgDAs3Ey18VDwduN84FbKMy2c6FZFHNYppF+jeN8Pepk
	 jKgbV34/CX4ij0Cv58HbfPDFdjIbuwezNJ7POgNPrBObDP0KE7wjYqGCfG83GFAtkNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hCiS4g9m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.68
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013068.outbound.protection.outlook.com [40.93.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6F4606A322;
	Sun,  6 Dec 2026 18:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hCiS4g9m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LItwEKjGcSdp49+uJiaEXal6ZY/G+k7KzGCqCgSV1MLrslKvdyVUgSWd69G2cSXJ+pZ6s2s8yi16DNo2InMlTOhGWd1pl8kWq3kggc6LwcvPiqAE0pquLgGOHje352c4uYJW7agQ+YJ96orUf47tX8UZT4MWqpxfuT74L18ePDhpE2lTzk807McmMINRP2JYfFIn+4sEHQgal1XhCp9VWfTC6H5LsUfpTPbz9h8bkHMBaO39o1TMvC360e2KItG5xL13Q7Gi3PoSQTuaL8fcLNAZmQDFGUfTMYnL1l5Ux45tBIpVoHOidexnW4Ao61MPuatKd83BR83ZhSOjKReaSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WVUXqQ1qjFHojBShl45wUy4P0I675DtBbEt1nEvET3M=;
 b=weVK5iUH96E2ZDW7Hhm/6w4LUFnW5CYUXT6mZzpwqYIDdJVHNPI9QCaZtIqKXyEIzjexF8vgK51YDTtHM07nNwuLZ8F/PcfRfubcwt2aiV9M5MlIjiHv97MVQmmjt1WRaW/Ur3MVUm+fETCYv+SHAoLADfwruilU7Sx6pfFUWHLIZo93SKpOhDAzqffgNr+wGdjjvI+cXsvckqQUWFW8C2MbsonZ0RwbuOe2UsDlT9y0LvmvJSBHzGXh7FdJB8Y05/1MtBn6TMYKnDtUHJGeG72pxVjMDkWdpJSu/dphM+S9B5CM8sLUK18O1HGyc8Ig+BLLkth4prhOfPX2ReBJlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WVUXqQ1qjFHojBShl45wUy4P0I675DtBbEt1nEvET3M=;
 b=hCiS4g9mHDpnbYCrFbIHMjxav7pjtZfxJtj8rX2WC7ALMuAugSJ4kxzJd4bqn7o2lstiKbfjZPf+jyHyruiQMfkieLgbyrPRK7wsk2ZteIo9Fg9N5f/yBu0zmOhL8Zu3gHC/upYC2Bg/kKsx53E+q84iIrKjZHO+qloDVJ4RswOobSA8OImuaYsr+3VtyAFU3QFdScRDk8UNtf6DdYUpW4EaP4F78oyGxwDhPmYIkOMVGMOTAnyxE2zZ1ST43sziWH7VEyJUuh6xHlKTq0yhcMzs61bkfdm+jtDV9xIicV8AMrOue3SHftDbFjNdeqdjQDX69auddn4FNrhfvQBL+g==
Received: from PH8P223CA0023.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::11)
 by DS4PR12MB9634.namprd12.prod.outlook.com (2603:10b6:8:280::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 6 Dec
 2026 18:45:49 +0000
Received: from PH1PEPF00062F2A.namprd02.prod.outlook.com
 (2603:10b6:510:2db:cafe::85) by PH8P223CA0023.outlook.office365.com
 (2603:10b6:510:2db::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Sun, 6
 Dec 2026 18:45:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH1PEPF00062F2A.mail.protection.outlook.com (10.167.243.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sun, 6 Dec 2026 18:45:48 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:45:37 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 10:45:36 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 6 Dec
 2026 10:45:30 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Gal Pressman <gal@nvidia.com>, Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet
	<corbet@lwn.net>, Leon Romanovsky <leon@kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Or Har-Toov
	<ohartoov@nvidia.com>, Randy Dunlap <rdunlap@infradead.org>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drori <shayd@nvidia.com>, Shuah Khan
	<skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net-next V2 2/2] net/mlx5: Expose SW RoCE monitor matched packets counter
Date: Sun, 6 Dec 2026 20:45:09 +0200
Message-ID: <20261206184509.892910-3-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261206184509.892910-1-tariqt@nvidia.com>
References: <20261206184509.892910-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2A:EE_|DS4PR12MB9634:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a89564e-5f30-4459-8656-08df53c924f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|1800799024|82310400026|23010399003|261021121427099003|261021135927099003|56012099006|10067099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|22082099003|6133799003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ToYUcRi7kGuX1gM2DyNaE40bscoWqApWFGc6/0+tNsB9SCO3Gsu3qYZlNz21rcVGiSQYLe5L3d6T+Y0HZyTJiJn1CZ7sC8K1IsJhbw306v1J++GdDDPCkXy92J5qvpURcBcPYv1cgW7Upmw5NIeMjmZC1fp5oIxSFfTIINR2tI5EBDdVNvbqzMspTv/oenN9/SqTyPVwQvVQWpHUwHnEZnccfpDBCpf+JNkwKr7JwfDk/rD5o4DBeBo8bHfX0R6yB0DB14+hznhA5AvQ/peMWLz+fdei+m9pP6y0P5tH9t8UXlulyn+U9i4x3fGqUQcE63Faf/eTXQkELkbUO8YEMlxU+EyGtCe8Y4A2JU1PS/AjS/fXQkhTiU5eqVGTgW7m+0KuygehB0/ul8I1s86UpCKQzDaPuol+6LiKM+MJXs7MIEb4yeqf6Ju/K4H81hcfh20a8jjeS5UD6mqnokaLwv2u1Y84O18gFref5T18cYw7RyKQXDI31Qdkxy+vdwYkDLhj6tfko3YHF4Hw4i79ZlJj4lZS2waS2O8Py2qVcfA73AqFiWO37awoZmU2vbDe6HlYF2leZLkYFBK0OpOfclvXVW9jIyZkA9VVOKc5c6/5lpfw+D+P5AgIbqPl3cvPmL4Uh29nu/SKIfGfMsPT5UM4V/R9OxjOA656JYZcy2rLsv8/itKVibYrGAYe2VX6gyKpbDkR5KT61EQuUcGPvQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(1800799024)(82310400026)(23010399003)(261021121427099003)(261021135927099003)(56012099006)(10067099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(6133799003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rq7B2dTDl+KLgihlfgpVklk4Urq07r6yKqXcmlXFyq5G83CoxOjeHQLe07QVFXFBO+DraC+rkMNbt7QHgukfCw1BL9T/s19RAAiXwMHIuOM9l0FDTc1lrSl6OHmkchkb+4d9P6Vi2vSVHs0rb3H2V9j8RTEWOfGXfUNCfTrlcMmzN00/Mirw4Uh6mXgBVnrI3/o2OGKMq5C2lBZT78/dtSjPirMRrZ/GmUTLRcKuP+FUuSsenbe8HBksAZh+Kj2drqt/OJwcKtvBf4o22DDRKidp1rmIw3NEMPrbz9EXfliYTupWdn9eRsuuqbxkptwbyJHSx8l2r1nNMz81JkXqqLmAjqErbsKU84nzp0eMJu7J+xH+AgmF4ZxCnR1BOjGi170FFiXMAs7CpblEvoB5bc0eEF0LbPyM8HNsEVxRCp1E7nYiSmFEh3lTckrzQy0x
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 18:45:48.2911
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a89564e-5f30-4459-8656-08df53c924f9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F2A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9634

From: Moshe Shemesh <moshe@nvidia.com>

Add the sw_roce_monitor_matched_packets counter to the vnic health
reporter diagnose.

- sw_roce_monitor_matched_packets
    number of packets generated by the Ethernet SQs of the vNIC that
    matched the configured SW RoCE monitor classifier. The classifier
    is currently set to RoCEv2 only, so when enabled the counter
    collects statistics of software-generated RoCEv2 packets
    transmitted from the Ethernet SQs of the selected managed vHCA.

The counter is exposed only when the device reports support through
NIC_CAP_REG.sw_roce_monitor_classifier. As NIC_CAP_REG is now needed by
more than one counter, move its read to
mlx5_reporter_vnic_diagnose_counters() so that a single read serves all
of its users.

Example access:
    $ devlink health diagnose pci/0000:08:00.0 reporter vnic
	vNIC env counters:
	total_error_queues: 0 send_queue_priority_update_flow: 0
	comp_eq_overrun: 0 async_eq_overrun: 0 cq_overrun: 0
	invalid_command: 0 quota_exceeded_command: 0
	nic_receive_steering_discard: 0 icm_consumption: 1032
	bar_uar_access: 1279 odp_local_triggered_page_fault: 20
	odp_remote_triggered_page_fault: 34
	sw_roce_monitor_matched_packets: 17

Signed-off-by: Moshe Shemesh <moshe@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 Documentation/networking/devlink/mlx5.rst     |  6 +++
 .../mellanox/mlx5/core/diag/reporter_vnic.c   | 39 ++++++++++++-------
 2 files changed, 31 insertions(+), 14 deletions(-)

diff --git a/Documentation/networking/devlink/mlx5.rst b/Documentation/networking/devlink/mlx5.rst
index 9421c89951a0..eedb6d1379b2 100644
--- a/Documentation/networking/devlink/mlx5.rst
+++ b/Documentation/networking/devlink/mlx5.rst
@@ -410,6 +410,12 @@ Description of the vnic counters:
         number of locally-triggered page-faults due to ODP.
 - odp_remote_triggered_page_fault
         number of remotly-triggered page-faults due to ODP.
+- sw_roce_monitor_matched_packets
+        number of packets generated by the Ethernet SQs of the vNIC that
+        matched the configured SW RoCE monitor classifier. When the
+        classifier is set to RoCEv2, the counter collects statistics of
+        software-generated RoCEv2 packets transmitted from the Ethernet SQs
+        of the selected managed vHCA.
 
 User commands examples:
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c b/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c
index 225ee97a2253..c0072161dee2 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/diag/reporter_vnic.c
@@ -15,29 +15,31 @@ struct mlx5_vnic_diag_stats {
 	__be64 query_vnic_env_out[MLX5_ST_SZ_QW(query_vnic_env_out)];
 };
 
+static int mlx5_reporter_vnic_query_nic_cap(struct mlx5_core_dev *dev, u32 *out)
+{
+	u32 in[MLX5_ST_SZ_DW(nic_cap_reg)] = {};
+	int err;
+
+	err = mlx5_core_access_reg(dev, in, sizeof(in), out,
+				   MLX5_ST_SZ_BYTES(nic_cap_reg),
+				   MLX5_REG_NIC_CAP, 0, 0);
+	if (err)
+		mlx5_core_warn(dev, "Reading nic_cap_reg failed. err = %d\n",
+			       err);
+
+	return err;
+}
+
 static void mlx5_reporter_vnic_diagnose_counter_icm(struct mlx5_core_dev *dev,
 						    struct devlink_fmsg *fmsg,
 						    u16 vport_num, bool other_vport)
 {
 	u32 out_icm_reg[MLX5_ST_SZ_DW(vhca_icm_ctrl_reg)] = {};
 	u32 in_icm_reg[MLX5_ST_SZ_DW(vhca_icm_ctrl_reg)] = {};
-	u32 out_reg[MLX5_ST_SZ_DW(nic_cap_reg)] = {};
-	u32 in_reg[MLX5_ST_SZ_DW(nic_cap_reg)] = {};
 	u32 cur_alloc_icm;
-	int vhca_icm_ctrl;
 	u16 vhca_id;
 	int err;
 
-	err = mlx5_core_access_reg(dev, in_reg, sizeof(in_reg), out_reg,
-				   sizeof(out_reg), MLX5_REG_NIC_CAP, 0, 0);
-	if (err) {
-		mlx5_core_warn(dev, "Reading nic_cap_reg failed. err = %d\n", err);
-		return;
-	}
-	vhca_icm_ctrl = MLX5_GET(nic_cap_reg, out_reg, vhca_icm_ctrl);
-	if (!vhca_icm_ctrl)
-		return;
-
 	MLX5_SET(vhca_icm_ctrl_reg, in_icm_reg, vhca_id_valid, other_vport);
 	if (other_vport) {
 		err = mlx5_vport_get_vhca_id(dev, vport_num, &vhca_id);
@@ -64,7 +66,9 @@ int mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
 					 u16 vport_num, bool other_vport)
 {
 	u32 in[MLX5_ST_SZ_DW(query_vnic_env_in)] = {};
+	u32 cap_reg[MLX5_ST_SZ_DW(nic_cap_reg)] = {};
 	struct mlx5_vnic_diag_stats *vnic;
+	bool cap_reg_valid = false;
 
 	vnic = kzalloc_obj(*vnic);
 	if (!vnic)
@@ -76,6 +80,9 @@ int mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
 
 	mlx5_cmd_exec_inout(dev, query_vnic_env, in, &vnic->query_vnic_env_out);
 
+	if (MLX5_CAP_GEN(dev, nic_cap_reg))
+		cap_reg_valid = !mlx5_reporter_vnic_query_nic_cap(dev, cap_reg);
+
 	devlink_fmsg_pair_nest_start(fmsg, "vNIC env counters");
 	devlink_fmsg_obj_nest_start(fmsg);
 
@@ -109,7 +116,7 @@ int mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
 		devlink_fmsg_u64_pair_put(fmsg, "handled_pkt_steering_fail",
 					  VNIC_ENV_GET64(vnic, handled_pkt_steering_fail));
 	}
-	if (MLX5_CAP_GEN(dev, nic_cap_reg))
+	if (cap_reg_valid && MLX5_GET(nic_cap_reg, cap_reg, vhca_icm_ctrl))
 		mlx5_reporter_vnic_diagnose_counter_icm(dev, fmsg, vport_num, other_vport);
 	if (MLX5_CAP_GEN(dev, vnic_env_cnt_bar_uar_access))
 		devlink_fmsg_u32_pair_put(fmsg, "bar_uar_access",
@@ -120,6 +127,10 @@ int mlx5_reporter_vnic_diagnose_counters(struct mlx5_core_dev *dev,
 		devlink_fmsg_u32_pair_put(fmsg, "odp_remote_triggered_page_fault",
 					  VNIC_ENV_GET(vnic, odp_remote_triggered_page_fault));
 	}
+	if (cap_reg_valid &&
+	    MLX5_GET(nic_cap_reg, cap_reg, sw_roce_monitor_classifier))
+		devlink_fmsg_u32_pair_put(fmsg, "sw_roce_monitor_matched_packets",
+					  VNIC_ENV_GET(vnic, sw_roce_monitor_matched_packets));
 
 	devlink_fmsg_obj_nest_end(fmsg);
 	devlink_fmsg_pair_nest_end(fmsg);
-- 
2.44.0

