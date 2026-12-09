Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804584;
	b=0y7YiqM5Llyl2N13b4VXNn3ejK+AKHzoyd9RUcS5z58D+r4KdVY7J6/YrRAgnT1CvWDT
	 kd1mk7kw+OV/OcYD0+j7IfsewXqFFFerx9wUFye7PUO89u3vbr2MMs08e23loN9wtDQnj
	 TjGwpegbG5gd/iZQ1U75D9bR1qIu8gj7FH/5wm2MUBr2uVSMGIS0Lbm7F0plKrqzGHNUd
	 UTLYx0PRn+GjAjzh4fbuWoHlirDWUiQt9gp4iIMZT+5CPIXxh6y3ZgDwRJ5dm5zs/1E5i
	 6HphknlcTuYEgY2yl/UuJ4jiNckHcadh4pGN2xLX33Ndt8U402kv4oEdPuswFIzcglA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804584;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=KzH1B8rz9I0V0KS4hI9azwp4fDiHVQ8P95YI2+Y7mpA=;
	b=EpF/t7Twl5wmGq/NFrC2Z/Kr7T5/vBO665y1+774m6aVe8amfreO5RInbEftButdhOwp
	 wAM2iMdketkO2AB2u9srTMIeeQYh4FVYxU07aLUpt12qHdt6tHIeWqDP99i0pjgt6Rv55
	 jXUdUP8wMfF88rXyoGkiiCnWU14F6SIHRWiTpbTKQo+vjlFcrjyeRbROde5Ju2u6DcdgL
	 wlaWrFi2OTgIfbBw4dXRekS0MQq1PeCWMVSQKt+zoSdZY3myDurw2M3BbsPk5V6KIp9Qi
	 EI8q0c5Zq8WourgjzGDRrPdmT25sKxXlHuDMIWxJi0cmiKs8E4EbB0a9EQYAv7I+EMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="tHb2V/tw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.35
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011035.outbound.protection.outlook.com [40.93.194.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACDA606A31D;
	Wed,  9 Dec 2026 08:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACDA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tHb2V/tw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kb81lRZ4oXRU3Q3Aiw0TVQtPk+Lzyo1RwKlBw9RH/laYE4zimUFbpLDNsq9rGay3Wh7MtHl+aekOIUwc17xS7zWBTncamBQBFcaKUS++mztsDRWuICzlKgyAi5PkJzik58WH2zMQQOkjA5qB5un4QYwZ3F8w1Gg722mP88zqeop9etiwj28JxWkka8JC1kkIzOHzmrGTVXiuRi1I5DbyKmU2gntbc05UV5SgOK4q1d3r/gfrv0Z9kfMUaRZN6YvocpeM3aymccvT2/KVv14gp8r7iJ8pd169y3woDFXClfs5EJiN1qPRb6V52777yJbr/WHjfaf5i5pz4aU4nZxCgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KzH1B8rz9I0V0KS4hI9azwp4fDiHVQ8P95YI2+Y7mpA=;
 b=a24blKipNa1NQT3PCIhpwODWwIydISz4qr/slv+O5JYyEE46hv+ia/FumphIA4fqYtr1iP8RoWEPmFnHKT/IhUquDftT51RhPcZ2oTO5UdFNZSrsFr+JzBVCHnx7ULf4ts6S3YabOKihEf7S3H1jkF/8EMlOLP7s//31IpPgAKJ1pJEbi+UOGEG2umMdG3gkrZgo0SA2Mx2nGkBIlZo8IqM+hj/qVKBngYknoeN3btudmOJTTbI10cFFSKVATckuGmBe9nlwr/No8qxXeFuaOzG+lgPvmv4g70FYsJOX2M6JJocI5q9ABwg3vpf8DK681wcnBl5U3a8sMSj0NnuGRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=google.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KzH1B8rz9I0V0KS4hI9azwp4fDiHVQ8P95YI2+Y7mpA=;
 b=tHb2V/tw0361IWH1s+NtDxnPmtqqPJfPIi1LEde3ggXDQfrzjYnZ5yISBkPo+2QMbquVBR0X7cgahpVY2EKwo+Uz3V29SjOvoAXYj4VGo2Ue+roLWW8fhgwUwKOimJI3PcIEZBDjUAFmUGNSxiImMOo2Md+mrPHtvZIBvSHr165+BRFzng3f4tfK2U84bWzAX+C2KlCB3KgEttmCeLfY0Ku3TmPnqo4DTX0LI4oNPIWsG8ColIRjoPVxX7PQzd9vpJ0r0zeBkAb+Zd700NuCuBH/RykWMGOwOg+g8WVg8VapoDMwnJVzN1D7jfWM2zOqCrH3Qml4KZPOUEf4PCo/Ww==
Received: from CH2PR11CA0005.namprd11.prod.outlook.com (2603:10b6:610:54::15)
 by PH8PR12MB6916.namprd12.prod.outlook.com (2603:10b6:510:1bd::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 08:22:57 +0000
Received: from CH2PEPF000166C0.namprd04.prod.outlook.com
 (2603:10b6:610:54:cafe::35) by CH2PR11CA0005.outlook.office365.com
 (2603:10b6:610:54::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 08:22:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CH2PEPF000166C0.mail.protection.outlook.com (10.167.252.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 08:22:57 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 00:22:43 -0800
Received: from vdi.nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 00:22:38 -0800
From: Uri Dar <udar@nvidia.com>
To: <willemb@google.com>, <netdev-bot+sashiko@kernel.org>, <tariqt@nvidia.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <netdev@vger.kernel.org>, <pabeni@redhat.com>,
	<gal@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>,
	<mbloch@nvidia.com>, <moshe@nvidia.com>, <saeedm@nvidia.com>,
	<shayd@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: Serialize command interface flush
Date: Wed, 9 Dec 2026 10:22:21 +0200
Message-ID: <20261209082221.828456-1-udar@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.e1bd7d63aeaa@google.com>
References: <willemb.e1bd7d63aeaa@google.com>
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
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C0:EE_|PH8PR12MB6916:EE_
X-MS-Office365-Filtering-Correlation-Id: 34042a9e-a348-41ab-04a7-08df55cda17e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|7416014|376014|11063799006|22082099003|18002099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	GWcHATUWOTWklHyNVHiDw1z1EhvLFoUeavz/cU0cwSfnZQwpUcWS2Za+P8tMdiqLYZvQogk0MNRobXaIrIBYeTUNhHBOqAGTGXEH2EhhVbvSpsp1o0NZbz9CtQkc+UuhlICVZ1verBMfj824KKHkbroslVGP0/WhwxVeuEdMCz6KK8zQ9BhJFANNBnJbnvJIshnFwi5NtkQcv2oSynoB7o9MbMAcC+qU9aFF9KLbEv641aVlVY/KZ38e2S6SY60DnLBAjIkrPhNHDOZYgm3uifnMKuzkKr/mJoUXyoRWx4VTAKrSkuKMPXuox1tuQqT5cEZ0Q+1lTw48RegmWt4a0SlN04Y9z6FSQZ2ZQEKyLiKpsvBpPNc0q/UtXuYXBLDvot/Ug/c+pmO3dfd6Z1HVzEAkMaxUNOWxvbNpI9NND5728byIHNeN0zi50DJZrlOvxa+v7V6xk6Omc01LzibVwudcX2jlCyAr+zytEJkAZBS6yw78WxP6vBkd/gJgUqcmgZ5o+nmFmg4cCWflfmAPWY5WC5hJ9zCxbPbFwVILUMWXumirnqhvjdkoB10K901wIye/8p5hLbhNBs6oxPaiUxADa5PLn4ppal96nyigoMFor50UGBIm0tD2QQKHHNLrvbZBZfNV+iRSFSn0oUDJ1hhid+JB+qEwU/bF15ZR2d9tJtHnc89k7frcaitdYowVsSY9FRMi8krUTqcN55F1YQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1iCmjLsCJV3paRAVjt13nMlPJswB8IA3cXYPMvWAlf6fkm+YmJLVGiKoR0Ao625IFa4udno2WfGzQ6CdDywbZnnWsHS8rs9nNQ9u9NwKI8oj3td3bwYN5cCBe3qnyjK2rhF01u31W4apcq3oga+cEzvJlhQfbqqNPeU86H9ZyQ9uX9R2scvNhDnqU3znAC0P88tRWggCcRGBUvEKF6MQgipaPevjHQC8BfkxRgbXAxkvwUgoMnI67y8t4u9mnKcuGLW9vYqh+FePjlBK8rMgx+4DOfEFpBQ/GxyWQCSm9mPKTqUhE6sJ6xHmf7Z2/aekkdb8PTdd7DYC3Em9uMMd2qMP9ee4fm65DQ74prv3CMPht4IGuSm3LblkuTn7mTSIEvD/xX3LUy+bQ0waPivmHR/7o41j9GcmTL2Q8yVYQQregQqotb06Nimny+KfYCtX
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:22:57.4529
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 34042a9e-a348-41ab-04a7-08df55cda17e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6916

On Wed, 09 Dec 2026 03:59:46 +0000, Willem de Bruijn wrote:
> netdev-bot+sashiko@ wrote:
> > - [High] The patch only partly closes the permit-splitting deadlock it
> >   targets.
>
> Please respond to this report

The finding is correct, will send a v2.

pw-bot: cr
