Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797846268;
	b=S21i3CzHiW8JHmjgwjMuYqE2NnXebUTP3hU+ABsst9QNYCsVX7/Qn5SLMxVn9fulUYeX
	 pp+1sSI+t1inqrFAPg38j8NAKo2Sqw6/kVS3VMODh00kfR7Soj6K59vRdtHEtmQgWGiLf
	 MwdrYOOb5fOqVw/T9S8Gd8znBTC5Ci56xzNmMWzJi2/Cl88r8vAPnES51M+5V7axgnohV
	 Ild5+MH2YRh5bq9wP9OIhSo6gq9ZU2HBGStOOyEUH+JS5z9eR/dr7iXrGJqrEK5xlekz+
	 eOzS6ic/0JLek4YXhUjO77xRBQUaep3znty81s8ygCNR136kjdweHxnWL+lRhux4rjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846268;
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
	bh=79gXsTqT2ZtbDiyZhkJB6amT94/zrpN89OEN/iB76ME=;
	b=PalZlusbYYySrbgm6SRWe/aUTlfCQbJttJU7VkSQZOg7gdfbDts/WoIRBP+ugOu5f89V
	 26wOKYDkiKsaSrO4fhHpv/HJ55ZXjEqHlU7t4+PK7NuwlezzJj+pwuTkAqS4gT3sfNKE2
	 Te5t/0vROeFLH5tcSwZAXMKoD1ewyIoJ+kqtXd8sEItv4myZgm54gfg+SWvZ5q748n9C8
	 OTCSPg2lca6Pu1xg/wjp3vgnUD5BYgfJzydLQangFzvI2QACRyVXEUoUa8/JGiepTlKn1
	 0x/Gh7xwv09ZsxDZ4YGX0Dz06fW4mLsuW1E7o1BaWvipZuWyw9HwpkzLrKGlEMbA1Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Nv0HwsfK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.46
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010046.outbound.protection.outlook.com [52.101.56.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DA9606A31A;
	Mon, 21 Dec 2026 09:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Nv0HwsfK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X7k1lHVsOZSeb9npv2uZB7J8VG3ckbPI596VgsUyfryAh/Jn8GywASUsCmqtLWR1YN0sPc0fzJs2S9TEZDFU5YxnRqsFU/YvG+bWmKYAllG5qfUgC42wLeJA307fl99jxGQ27LFoOxpKIQkBRJ+JfW/XWzkk4g1h2AGFqV1IN8LO7soBzXbmtRzWaFmmOsh/riAcW1UkyZQYJyONCylsuA7D695u010MZKoohQvarXDpTiDxVEzRhOJX2xPr/YBolFFxG18PLdAfRRbMdkcaolBog8XmMuC9hizV+mNVDlt6+UCE+65PHIhuzjqEvpD5sSuhS0P4gsg+JdZq2TEmuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=79gXsTqT2ZtbDiyZhkJB6amT94/zrpN89OEN/iB76ME=;
 b=jnBb93EikR3oGXZvlKs2sIQX1lWjsRtcv22kX8zcG8TOQusNfzOVjRU0piM6szy+Z08X6HyJBemChyQcEJsMsa8WMSHSo5kULaH1XdufvNCd5MejlD0h8CyreP4+Fobul5VqNB2vkiwaBCJdmrOoQrL/3kJS9cS4z7JU6/Oiixrhb7iQJmH7sGdUZ1829ocUsyAZICxt+98nd4vip66fw1aP+awcmcD3KSZe5fPFdjQ+IfBRYAmo+36258FjTW/15n17oM4x+zQ/oovKUOeM+th29PX/iT25kzZbuUw/MRtryaQ2oFQVhSvuT3dBPLMrHxvwZ187JDCUwaWHKVDeEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=79gXsTqT2ZtbDiyZhkJB6amT94/zrpN89OEN/iB76ME=;
 b=Nv0HwsfKlantq72gIl3NREHiqag1W1xFN7oMXrdTLEi3EMuc9qctv/3F16JgV7F0Akc4ZeFrQLNH2R1/I9wnw5D2EfxlUvfopW/MyVNfNIx/ybcpIg8KewJ0RvzkhdoI95KhDTHRr1O/Kf5jtDHPoh6Hr9unENTkppYmIun7KumU7xGYHFQgUWvpIhpIBfeC0aL+ItKz5FX7a+Yq2UUlgP4aBj9ZGwm7raTpnRb4GCe8ttCuuqyA/JAOk8Q1+SM/aL5rLF/zo3Zoo0HpsVl+iJ9xeu6auKGStHLOjCnPw6aaoNCYTSjWHVL7bAyGq43WgX6gHzpggEPNk0I9ymAW9w==
Received: from BN1PR13CA0017.namprd13.prod.outlook.com (2603:10b6:408:e2::22)
 by DS6PR12MB308124.namprd12.prod.outlook.com (2603:10b6:8:49b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:44:24 +0000
Received: from BN7PEPF00000093.namprd03.prod.outlook.com
 (2603:10b6:408:e2:cafe::a3) by BN1PR13CA0017.outlook.office365.com
 (2603:10b6:408:e2::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Mon, 21
 Dec 2026 09:44:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 BN7PEPF00000093.mail.protection.outlook.com (10.167.245.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 09:44:24 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 01:44:08 -0800
Received: from drhqmail202.nvidia.com (10.126.190.181) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:44:07 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.181) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 01:44:04 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Benjamin Poirier <bpoirier@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Roi Dayan <roid@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net 0/2] net/mlx5e: Fix some feature inconsistencies
Date: Mon, 21 Dec 2026 11:43:57 +0200
Message-ID: <20261221094359.3187621-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN7PEPF00000093:EE_|DS6PR12MB308124:EE_
X-MS-Office365-Filtering-Correlation-Id: 792753e8-2635-4e43-c567-08df5f46ff25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|376014|23010399003|1800799024|11063799006|56012099006|18002099003|10067099003|261022075727099003|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	cNTKBhTFQBzVnjng332VVttVBQsKquJi9NSrezPcqQGcICYhoINMIpFVG7xpt+kXi5EH1vBEqJL9q2HefK/LoKjYJFdzMZKnun31it/kMN5JZkfXJxV1lClWDCni1hBQypadeKoWH3OFk46QfOFc8ipPd13eo0d4WDE3/P7yu/nNPaVP6Gsz+j0WmnuHZ9q5+vdt0lljzGk/hGhHi6j6vmw6sPZPptBSCjdE5oSGQnKwyddGFsWhG3ZXv7g6FRjYmFB0Zw7dzJqA2VphZ73mTMJEhdg8IVd6744Z6Z529/apQhkjvzeY/5jlfSWYz7LFGR0GC3XY5S6EtGKWZEu0cSADFcyJZKgSyV2/2rfXkq6kJFH27+ptUSdxrYrSznC9JQMpF6XWScB7pfS9zEudDyWY8ZaCBUubs+2GK+UO8+WA/u58H/dHnQLbNNBdUZ/j1LQ9SayAFoEBnuywwxrl8BJeYPMJT8ikTZPspaKasSMJkDDEpnQMoF+Q4/DOHaNyRCWp1HHyLytA3LAeGCMGy0uW2MbXsh6EaRZrwjKhrPrv/7Yv459PVonjxTgNoTaygq2qnN601nML1dOOxcq8mlUzR6PoOLnJ2AjmDooAB+Fpiohzxn41QE11YC9eDp1Hidz1aff5n/z3Lay6ED7ed1bOg4EIFsPU8nLlCt5Wyql+puB7riSNMxpC6LNOEXpKUbe4N4PL6DHSGpEuM+K5Eg==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mkRXqjs/XpeFPIrdxPcW9jhr0xO77z/fIthZtx/zN1a0FQVbXqyNmCgAT1aFzk7q0xKgIVp98AHpG9l3SD1ynvhaLRg3L8NWer/QLgBj9AtMfCz7Awn5kBkBVN2TUasXuSvO3anrzsHoSSVevjJrBV0Q3Tx0kw3wxPIrl/ZgHO8CY2Htj6rHuREgFXSFx3yMl+dTvCR7Qsm6KBfcUVVOpMkkubVotSNI44/+M+rDZs6LbMXQJonzNEnwtjYf5326lkvEq+zHOSpGYFEbn41lH3exRJyug/5byDXEidwzqj3NP/hXqyha+n0xBXAHJ734H1qMhVdoGYqr58we4jbrYuaoQthmp7e+AcBZNDqnpl3xz0DBQIx/PViJBbJHHK16asJaagD59Mj1MT0498iK1yX2mtp6g5rqcnkZakTA5J5MqaT7069odCcmJco6xwX3
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 09:44:24.1106
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 792753e8-2635-4e43-c567-08df5f46ff25
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF00000093.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB308124

Hi,

Fix some inconsistencies found with LRO during profile change:
1) LRO timer gets reset and stays 0
2) LRO feature gets disabled and user has to enable it even
  after switching back to the original mode

For the second part similar issues exist for other netdev
features as well. So fix those as well.

Regards,
Tariq

Dragos Tatulea (2):
  net/mlx5e: Initialize LRO timeout for uplink representors
  net/mlx5e: Fix features that should survive a profile change

 .../net/ethernet/mellanox/mlx5/core/en_main.c | 29 ++++++++++++++++++-
 .../net/ethernet/mellanox/mlx5/core/en_rep.c  |  3 ++
 2 files changed, 31 insertions(+), 1 deletion(-)


base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.44.0

