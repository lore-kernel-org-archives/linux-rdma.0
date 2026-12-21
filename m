Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839001;
	b=UjvSZH0mtGed0HlUIJjc3NyRKehRMhq+/j4bnY3YfzHztkvumW9rGKZh1ZutkV0yYDOV
	 Lb5MlkcRpYvI43wgBj2rJxPqyph/1HxvC1qsn27UVlEalnrq/MIB075FAhYiO79ZzjXZ/
	 GClWTcrTZSwh4mRuiz4ns6MFz9r8JvFtulaACOHlar9lIjN1NmWgcBgZn1do+a9TFr/Yh
	 4kxV7cXo6uB5uK4mwMsTVdirmSC3VibepbhXKe5d2nOFSSmVcyIRyWMPe+v4UTAzyoBwL
	 fLGMA1TH0zxxJRORsrGlXWqYvllI3Aydb7b5vWYXjsn0E/85NQ0LumgkZLzSpk4wiBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lXV4EAVGt88fer77uwUxiPUrB7md2pb/JLQxGW1ziJw=;
	b=wLjff4moij851jnUFo1zjH0VSztC1PjaG5TbAX9X3YX+52UMSn49+7eS9T86Nb96OzRo
	 X8FPBobeCujeoBbumuPDzODARX//SwxTvZyAga2BJgME72MudpUCN/2f1aXSKuQWftk1t
	 QIJv8S0I2Ewh64en9IqmescpdpkEGY6abYYi80iaMvtMiWUMO381/0jgsC+NqCcIsJwg/
	 xFdIpe835S3WZu2Ngvsk4kX8cSEnssdn6GGcNZqxqrITAWwILS4IR8matAm+xQXhXWxEF
	 ZZ3KgRK/Z+xIZMy8GeMzbCS9aZdDAqKUlNGDTibhwUPbDL24nYX9lyUFztXAtTSnh6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VpFOU4qH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.22
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012022.outbound.protection.outlook.com [40.93.195.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED77D606A31A;
	Mon, 21 Dec 2026 07:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED77D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VpFOU4qH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=drvvo9APv5Kl0QAqFKXoH0SnZFXH+yBGW1LtaJyjVpyj+V39mIOFjtZDpy2p9/L7Eeee+YS5gF75KHopM4/TXT55JQy9qFOkcbu7CP6oQMLvDqq4ErWtsZHDQUb8HAxl3K1xvG0QvzFQ4zkVm0Xvh07OLIr3eIpjXVnOhMvH5pQcXDPpa2Cb12OR4G9Ewm4u7YO9hTCGH88ju8BvrpVoeZ9WfNMQo1yxSm7hW9s1ZsVvoYfjWLacGkYozfsTJRNEI47UnU5PvoXjYLuZbleevcKB+TZdi67RxnWePoOu7j7LtpjsyRTvnLsDwf+2LNEwWLa3LK1cHwFb/oOWiPRyCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lXV4EAVGt88fer77uwUxiPUrB7md2pb/JLQxGW1ziJw=;
 b=qEagSZexEUwHDqWwxjgA99pEIIGmQkNHRmtOjqVeft3D1EoRIu+c8/G7/S4AbzyANAUBrT8vIMtgomjYJvLxtHWURTtQ2JhzKWBW+z+CUBPGeYxaztDQyNbj0LxjSmxnV9Eom+HMC6XajicvRKjA4EjbcURFMi+Ti83kqkBKfEBYn2BZd3QmX9LQDhKHdhb1YZ2cBlhMOwgCbz9dWJ5NmVyhO0GmrqOn88CEJe+C/evHLo6zpYf11C9OUYxJW1Jy4Q0u9egD1mDaQoFDobgsYLTlTtfxdpQKZzdcVOQyI2fwxge9mqQBA4/pm9M0ACiu8RB/0EvtTQOu8MMeEkf43Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lXV4EAVGt88fer77uwUxiPUrB7md2pb/JLQxGW1ziJw=;
 b=VpFOU4qHjlZaInYbdSHPxgsSqitX7Zz3KQZ1w+aozSbo0JHV5PKnwYVmjXIE7BXTdHFqCeGelXi6F8+mxcLf3VQm9ATHqJdAxyihi15568Zy7BLvTgiOuiWH0Hap05JrRWijHh0iIzx0aUp5++bjg2zxyVVvUI78n73ROrHfrfSG1zVGnyhNsfEh0baAEpiO5OzJuX6PQFE48yg7g/NVXgFnjwjnj3p7VqWKZ03y4DxFYllUzi+zmAaU2McMZvwyirKt5cOQNBH5PzjyvE536mtdQs4EkANzwuRwSJIYQQj9alLthrjgbKkM1MZfETNEFx5nAO5iBEldubGEETqErQ==
Received: from CH5P222CA0016.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::23)
 by DS0PR12MB504719.namprd12.prod.outlook.com (2603:10b6:8:4ec::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 07:43:17 +0000
Received: from CH3PEPF0002457D.namprd04.prod.outlook.com
 (2603:10b6:610:1ee:cafe::7e) by CH5P222CA0016.outlook.office365.com
 (2603:10b6:610:1ee::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 07:43:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH3PEPF0002457D.mail.protection.outlook.com (10.167.252.23) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 07:43:16 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 23:43:00 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 23:42:59 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Sun, 20
 Dec 2026 23:42:54 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Aya Levin <ayal@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, "Gal
 Pressman" <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>, Maor Gottlieb <maorg@nvidia.com>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5e: Fix promisc state when the promisc table creation fails
Date: Mon, 21 Dec 2026 09:42:49 +0200
Message-ID: <20261221074249.3076978-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457D:EE_|DS0PR12MB504719:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b7eed3d-7444-4aed-05db-08df5f36132a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|18002099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261021135927099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MrUmA1DNahj3o0u6fDDWs14frzNN8eJLdr5Bw6dYmdoAzYi0MrfH51lKmMpHamSRtlsrSGIXLlfKWxaapgZhWmSIqFO6V2MtewVLT6H2fOq80pYUaZXCo+LsgNweyd4KHLpQZSCcTePyUp7pB0nbjGbRK6qEC+TJ+XVhT2ueLkxREjNfHMUg800ddl7pV17CnbwZT0pH46hnCNx88xE16H1fJgQrUZxujWZuY5oWmbXj9AGQTUkJ5LoH1jJwoWecCpIzNZwMbZ4R63RZBXKPYpH15/RwOwlXscP8rpJUX2FMQAE1kdUzRcTUnnJkyJ4F+w1YizWtH3G9vf4QmfvfvDpjEpSattg+3AnGb9SJoodY4ZcMLIqptkjhQCJkJvzCYdkIN/tOwF5+a/bSUNkKg+TMIUT51YAuXDQxLBxc9ltn9IQGuH6ur2c0eIbpLi3XuUmo1PtsOlGTIb22DkygiaqadDTFh58lxEtT3mibww1JactU1C1y/PSc30bHjP7nGIVc/cAd/3NdbQfREZA8Ua4bXld9CmakRnElDz4wOZ1VQLcozTev7dhPjrI/i+EBs5bGg/+OOteqPmohnir1psDKzR9leVvkFdLtooVRmShzeO4jlDgRFxrUX5DKUd91hrUejfliIvbucttpPvttSBt75WPD0VrKOuJje/S1+UAK/oSBobYP6z0Rdfic82kpmFUDxXjkIqE2Tq4Rkzg/VQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261021135927099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8P7nm0YTeTfEdeqbWL0ksRGeMBX0erLpCloTh1groICTgsiMGZalj3PdVpOHezBDqokAXzVy4mbrodH8E+INtS+9ZMJb4ltWNbv/K6wOShf4r5ePqM7A7H9KRiKvc/eF8nW0mFXUgUbCgwXSuUuMT5zbEw3xnirevYwAKO4/joRNvx9KiE78V0+t5eDIuE/II5no7eQ0Z1hwzIElFo6xT+S5Kbb+m8Y9lMdmn6ggLnsEoqrMkt0qIhCB9TVMgqbXiAtbqlHQQbEVDyiHjvkKLBIFHmeDKolyHf/Vw0HUuhsZOD0qdWGphSWiJL7EE7ndCVDfmm6rdio6xPNoAnU2CHAMkSe9onTCrN1dUunFTX2cb2eG8/b4BCTtRGnVjOHeoYGVLxuB6+qNX3P7ZBkMUzas3ZURoVfMlWIgaZVQvj1G1iHpdsaOH2ux7ew3OzN3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:43:16.2869
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b7eed3d-7444-4aed-05db-08df5f36132a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB504719

When mlx5e_create_promisc_table() fails, mlx5e_fs_set_rx_mode_work()
clears enable_promisc, which is not used after that point, instead of
promisc_enabled. ea->promisc_enabled is then set although there is no
promisc table and rule, and the NIC vport context is updated to
promiscuous. As the promisc state is considered enabled, the table
creation is not retried on later RX mode updates.

Clear promisc_enabled instead, so the state stays disabled and the next
RX mode update tries again.

The issue was reproduced on ConnectX-7 by making the promisc table
creation fail in a test build, and this patch was verified to fix it.

Fixes: 1c46d7409f30 ("net/mlx5e: Optimize promiscuous mode")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_fs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_fs.c
index 0f263cd06dfa..ab7cd3c35f44 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_fs.c
@@ -856,7 +856,7 @@ void mlx5e_fs_set_rx_mode_work(struct mlx5e_flow_steering *fs,
 	if (enable_promisc) {
 		err = mlx5e_create_promisc_table(fs);
 		if (err)
-			enable_promisc = false;
+			promisc_enabled = false;
 		if (!fs->vlan_strip_disable && !err)
 			fs_warn_once(fs,
 				     "S-tagged traffic will be dropped while C-tag vlan stripping is enabled\n");

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

