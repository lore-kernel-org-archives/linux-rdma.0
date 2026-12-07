Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657009;
	b=DaXpPLXpJHn+4iwgm0hmdf5xswxhU4gPoSQnF5UZK6Rr/njYAl634wdzLwAB58hQULle
	 qvjD0wxM+t09K2LY41ZNpV/sj8bje9mDEAGfVudSyqwAhcr6b2hMZ1dflKGH4DqSs3+0t
	 p0O5SEjKQqA+pYscJTGPhU/Y81nJ/TLKbDUpIPK6urcJAQbH9KjZdhcATqYyLKgBXyiVo
	 HYkAkEaZYuJu10btuktEfQO+Mm5OumIG2I/Um5ZgkjlG36c+/0o5F6erejCoQbVN2+2QZ
	 XKaQ2sARTvriJKvQbKZumKW+w/cgjkgTeAeNevC1veVAzVmrJiDsedMa2L16VKnnF/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657009;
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
	bh=degUsmo0e/HK2M2VOtNj3b94FRXiO/ukQPRvWTdQSPU=;
	b=u33Ar+rkYbS4rmaNwXyhbixsTP78GYFuMkJoVLL5W5MpitIFZo6T1Z1FZvPomVRYEpew
	 jL7o9QZ//VSC74fByWeHyTLnrQ/feOxD+4kHz1SrStGOpeNjZ7TYs6LNE1jHEQXfQsVQn
	 z/Se2ISksHOF6yoDig7JvbNgJDRxksOqEZENVwZX7S5HuJno+fY5/IFtWj8+3j60Oi0qr
	 2CseJlM2vMYe59FerZPaWm9+/KSA60+9oj5tcnaoiBONoCMhZ4o7Vc1ksxheGd2FYq4E8
	 K6kGh2LUb9TKBodY7d9W7AZY7M1bIGzOfYhGlyXu6XHA+wFCmaDILQAwJtZZn+O5dMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UdY95eOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.14
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011014.outbound.protection.outlook.com [40.93.194.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FD4606A324;
	Mon,  7 Dec 2026 15:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FD4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UdY95eOU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o1d/HCHvGEbxJzQVz/3bOWq9cR3DZrw6ntQNR/00CWBCFOS7yzheeASspt+eHBtvDwtT+QGiRwdjhaM2Bp6cASeyMiuHi2LSnZVHowZaOFqlpkzoezh/ju/qmU0qUmdB4XZViLG7TA/QnGt4lkDjMYGooA8sZ9JNcQWznF2pVXkAx4L6RVZ1uqajvdI1n19wZ7lDPrZ2XFCnhXI0Y+m0AyHGdm0/H2PhvBPX5aHvdb4lHqkUHdYGtRrDdy92tL/JRUtmlkvuOWDI+BLH+/HrVs3mgC5KY4kaiExZ8I3c4P3/yGj18pctug+5GzVOZDsoPfIK3MEHbXgvXYhgOjoVvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=degUsmo0e/HK2M2VOtNj3b94FRXiO/ukQPRvWTdQSPU=;
 b=JlyOL01qoU1qXpDPd0p9TISNbifxgHZyD1UwygLgwhBbIgETu2Qtxyom7JljzQgI58xlB+VswThBpXM/eZctwoB/yFSljt9/PP29Z49dAKTHSMLce53EgcwuSAeR+8/h48clKhI0rX2FLaIlqz+cc/FvowHMz7z8oYzxTJaWMqJBV1NWozJnU7QPLRkgLlgUSyjmvlFO8pb0nlDYDFe1ewnUxhzRjg5MOkIE9nyKzs4fEeiLzN7jhHcHBdkOfVVCjeZwR+bN8wNzb/Yy4mazqk5Pta0NXVHaVSSalix0K1O+Dwb9ip3BIxNOYjlLDpomTEh5IO+sEaG+x1AceaqYLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=degUsmo0e/HK2M2VOtNj3b94FRXiO/ukQPRvWTdQSPU=;
 b=UdY95eOUDqI57P1gwQnjhNDiNigA7gdtuFPJCCCPd8BqqhUXXJ9sDKfyRAL1sQvA9AfWr2f42nE9AxngIyziYiEP/oyLLcbhkNWKKDNtQBG88s4OmwFWRn64Ru9M+Es795VqGIC29pCPQ1tRlr0jDalNKTt+DDgk5C0r+h+Ye96/BrWXAELX2GmL3Pwsx8B+dEtHdv0xRgelNwaJGXEZXbz3kswiTZbeU/rb4WFwDV7Nu2tIgAblN0OCfyI77V/AwjCN85mYdY8TbgtT2ovPnGp0X4Y8R2MhH5yMlZEosd7ABPCuHsJWbFuBPuXVUhzGRmT1KX5DLID03QI9eNHC9Q==
Received: from PH8P220CA0022.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::16)
 by CY5PR12MB6324.namprd12.prod.outlook.com (2603:10b6:930:f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:23:25 +0000
Received: from MW3PEPF00001654.namprd21.prod.outlook.com
 (2603:10b6:510:345:cafe::3d) by PH8P220CA0022.outlook.office365.com
 (2603:10b6:510:345::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:23:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MW3PEPF00001654.mail.protection.outlook.com (10.167.249.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Mon, 7 Dec 2026 15:23:24 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 07:22:47 -0800
Received: from vdi.nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 07:22:42 -0800
From: Uri Dar <udar@nvidia.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <tariqt@nvidia.com>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <netdev@vger.kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <gal@nvidia.com>,
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>,
	<moshe@mellanox.com>, <moshe@nvidia.com>, <parav@mellanox.com>,
	<saeedm@mellanox.com>, <saeedm@nvidia.com>
Subject: Re: [PATCH net] net/mlx5: Enter error state on surprise removal
Date: Mon, 7 Dec 2026 17:21:32 +0200
Message-ID: <20261207152132.445021-1-udar@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179632709835.3146.7657185898438703939@kernel.org>
References: <179632709835.3146.7657185898438703939@kernel.org>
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
X-MS-TrafficTypeDiagnostic: MW3PEPF00001654:EE_|CY5PR12MB6324:EE_
X-MS-Office365-Filtering-Correlation-Id: 2baf8c3a-d25e-43bf-f14b-08df5476095e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|7416014|1800799024|36860700016|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	VJXr4o+WcUtO/GJQU1Aab6RbtU/5eJh7eqJNj4IdM+l4A7syh9VNekIBgFsCa9Av2YQXXfS2owXUZd5Luk32q6/JUOmvdFx6JvByNb7aTS+WDtYqJKY313z0k8Bh40wk8NjjLBmvfVeE7ikz8trteoRKnfbOapmsGLa8xYVBBRFegRl/Iplm6k/jDgZYddpuzhtae2gNzASHAndH2cQiGPCkcCYrjrPIqi7mX8TUdeouAmjivprA1qmHUuo95Xrz1ZF7iBr6FguJk8UjYE0MT8s74Gltuk1qwmhRz6qQxgOfHq9/dn60vnfZ6905Nc1FTZC9WvxyQRp6mffyhJ6CIATLa040DXKOlAdRCc9CUVEJiIolgtim9DtjSu0N0AgG1DJhzZhBDN3o6azLWciT+ZF4pbVr4fh0ud9y+ftq1OkWWAFsq7v0N43pVhbdt27whR2YKp7QsQnemhvAjJO65uouZa7BgiEv0OMyc4+EV6kK04pLyPI8kSu2GDeQOAa8fnFtNj5VFEUyavmNpvtvi+ltppmYlf5d5SZu3xW3D9+qiXUYypN6YVxWuqrHAlCXYyRD98741oB6+J2Wf2VRdY7sHMv1//Im10M36YWPAiXHACLliNbqJZIoMMGKhjbqq0RA/ipeD282PQAcLmZHpctCu4mURhmP4t5YQtLwv+ILng8vE6wUnN7GOWEqTj2TcLE2cALfAYpxfhEMl8srXA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(7416014)(1800799024)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WemWt3tyKcDE0ak0ayaVFf2uMwso89F2drXDXba8Bp6Ow9TrfARP3NeY2MKCwXft9yyEcnML49tWoqCew3SU7sTCTttIHrhgoPuADenNi2/FtJrp96YcYbDF3vUY4MQBQhPFclrsQUMwyFp6xXGdf5PC5RBy/9LzVJvNaTHStIZtZXNu/be8/+K/6mUcgZF4m7Tot8pz1avsG2QV3c8eNfwdGjZvkDlRDG4oEupBaoVrRT/45bhMHbZtLo5MZ+J6C3X/uCmzjuMmzws/rqZr9SzymCSsH8UNfi7HpbPTmgDZ/lYtnFbDoe83iSCB26y5lQKWS+nRTPkRILa+EiQMSqyg8uMZJqAVpG/oCpoK+ftDMBNjG6WeHh+0ivv6pLM0HtBurLpK318HtiTFEUfiRANK5dtb/oebQTKNd27CmwcIZ6gsXp4/hIEgAigyLz0g
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:23:24.8904
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2baf8c3a-d25e-43bf-f14b-08df5476095e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001654.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6324

On Thu, 03 Dec 2026 19:44:58 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] remove_one() now calls mlx5_health_enter_error_state_drained().
> - [Medium] The patch only fixes the error-state entry on the PCI
>   remove_one() path.
> - [Medium] mlx5_health_enter_error_state_drained() (health.c) reads the
>   fatal sensors only once, right after mlx5_drain_health_wq().

All three are pre-existing issues, not introduced by this patch. They
need to be handled separately.
