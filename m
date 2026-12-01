Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112926;
	b=ZFEby0WzCXZlF5tTgBZEmzFie0KfNWbCUSNXiey8LVN0fHOMfUY/cDxY26eGDqyJgkdP
	 3pncVyLPhynVYKEuLDNHUyMBZhKWN2yJ1yXijB7G98Ew5Rv67qvP3rdyD4+3cKzBK1yhZ
	 Oqc1fg2qGnojN70aCPtNx3LEp5p4FbwcxK9iofR49nny/OiGfrOKCns14ZagWlpvf3rxU
	 5qQSe2o+WXgSdiU/jyM4dK+giTO6wvB3sY/DRQPxmwk86mcUszpL3NKuhI63/++S6Zc3D
	 CL3PBO7tBecxBdEzBM3zFVkqnsu3duBadXMhzi2OE22s3S2vRkGXe5oXvfBY0q5qxxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112926;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=PPseU7Vq9OtPSfhtDGG4+aPuY86L/XCPzZcZixRGWXk=;
	b=FTsTDBnRqnF27OX1yxk1X8br7Yil3GN72a3qj/AIqg0uvtMmJx51fGBNVO0gIHh3qs37
	 16NH7Fc+ocFjVsNXu75Uud/+uJUiu6lea87ESs+E1rSnixC6YwBEsh/GoRVIa6g25wjJZ
	 ZJXmhdzwL/Eo3cAK5hBQC+NosErrnNblRhwL9urxvpM4Ruc6PNG5OVdFJRt+DM66P0MYO
	 bapZW1K55hRsMD4J7vIn2Ow6vW8z0SYlYNqvUlVRyogqZLImH1jUl2wXtTkPhTs7C+jGs
	 ddbrh9PbwfbKc+m+Mz2KkkaKyiMewMs+2LaMfH2nBaCMzXn0h2w5a+O6j1Qe2eStCDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tjI82ay8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65559606A320;
	Tue,  1 Dec 2026 08:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65559606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tjI82ay8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oxZyLnxrk2SgUhCwaL5awxyGyE6Vvvs8AEpyX8QqmI/8Y7j9U8k0EKLfkPwBtXny1EnvIzEwxM8yJLXqe8pMZWq8lZX5lVGO8jXJsnSHXztKHYkOVFGzmMeFJr9TNUqW1Ewt3HUIH+cWXkbR126bT66L1bDhp4YHB5W4lnQyzwI6sLASjIiZpBrbOh8mw7lLm2boV/fUXxbrP8RUNlOg+MV3B9J0wli74nhcUrV7LE8D31fv3Q8x3aEAr/DANa4YrDh7OHovTJMK5Qyvgnx87kifGZbFW3V8iJGCsUCYUAaGf9ZFxxpDpSRAsLzVtHvNE59n+QbCdXVUMw2TYmjG6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PPseU7Vq9OtPSfhtDGG4+aPuY86L/XCPzZcZixRGWXk=;
 b=TawHqwr36ol7lEwAxObbNgcDtQNX8sByGG+T47BG0IKQmPdBlr5du+5ilqc16Euq0mTmFXN9K4rEf1mL3NV8Vara6lhUEvFi/xryBvau8Cf26ZdOqPva9GC/feIVwCWZd2a+pyjcEBbFnbhCZRaYGkRrKNqVePbPTqGtOuAGTO+olM0AIJaZO2nLFXFoPB8AbX7nzsoST3dx+HjIi0/gHb5jhChaJp5ghdUOH8IkQs7xsuRmN53eFybKa9SFGy1ue3zlfk5nTOZDe2adw6Lz/gepysiYqxNqXP0rOQgQa6sxaGzNgOzGnkoAigVpF7ltl5aPV8MXvFheQNhZVIUIsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=google.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PPseU7Vq9OtPSfhtDGG4+aPuY86L/XCPzZcZixRGWXk=;
 b=tjI82ay8wa9GFqzPclQiohZXvhA4M7T9sva1m3WgJsbJgsTtqHVBwACp1v5yn1uuCzqm/iUQNa3nL/GdLVokl4Wa1T7N3s9dkc1nSPcGCYRkU45P+GdURBpjdGyk9m6NHORDoizdmvlqmAXtz3Glgu+OHsWyqVABGN5cH5G2Db+ebzxO30k+W4/MUifhYjg3Smz97iRmy6HQh4JrOQzmaqbzjDQlIlZBr+iAn9q0lPfebBcNMPy8iXrDSOf/BamOEdp7/V/z4wFVWNTpOTZQajS7kDvpB7vMtn2UvhfTXrxZGBqYh8NYWujD+m81XAqO0DEW7d7OSE5CAkKUWlyJVw==
Received: from CH0PR07CA0015.namprd07.prod.outlook.com (2603:10b6:610:32::20)
 by LVUPR12MB999138.namprd12.prod.outlook.com (2603:10b6:408:39e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:15:21 +0000
Received: from BN2PEPF0000A801.namprd02.prod.outlook.com
 (2603:10b6:610:32:cafe::1) by CH0PR07CA0015.outlook.office365.com
 (2603:10b6:610:32::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:15:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN2PEPF0000A801.mail.protection.outlook.com (10.167.245.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:15:20 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:15:04 -0800
Received: from [10.221.197.139] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:15:00 -0800
Message-ID: <f875eb4f-a8a5-4e72-8fba-bd79471f8d9a@nvidia.com>
Date: Tue, 1 Dec 2026 10:14:53 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V3 rdma-next 12/21] RDMA/mlx5: Verify UMR CQ polling
 against a hostile NIC
To: Jacob Moroni <jmoroni@google.com>
CC: <jgg@ziepe.ca>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>,
	<netdev@vger.kernel.org>, <saeedm@nvidia.com>, <tariqt@nvidia.com>,
	<mbloch@nvidia.com>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<edumazet@kernel.org>, <davem@davemloft.net>, <andrew+netdev@lunn.ch>,
	<dtatulea@nvidia.com>, <moshe@nvidia.com>, <maorg@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
 <20261129174146.34295-13-yishaih@nvidia.com>
 <CAHYDg1Tnn_V4deya5EorNG0h04Sxx1o0=7tkwaA6S68C-3nkWg@mail.gmail.com>
Content-Language: en-US
From: Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <CAHYDg1Tnn_V4deya5EorNG0h04Sxx1o0=7tkwaA6S68C-3nkWg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A801:EE_|LVUPR12MB999138:EE_
X-MS-Office365-Filtering-Correlation-Id: c5a9bd43-f431-40fa-d473-08df4f833dd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261022105027099003|261021135927099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	+W6L/+VJqXEn8UolxGHWaZtsuvw5aE+S/I/XVe/e0E+/C6Y1B4vMrfhdglhXhwuNaZ/337qKo4zxuPyTP1DuglaTar/KAy7xEumcrf1VkiVk2S8YLFa1r9+KWcFcPeGESU6MPyQNs8mBxeW9e4s0Bj3WJNuOoKQCd3JaWGW0IdXGeyYLJ/KbCmYRwktBKXRuAqT14LhTCKESBUsTtBdk6+zGo0NKzNibBzrL+zRdcypROjvMGITgRYphN7IRSJmqrANO8XdPjZ8Erb0NqLsnEDq/YtfL8Ca562Dm9v9/+MKDf37q6t6y0ZkEmw+152/XZuhoj6NEHyquG89Y91y9V5YDmsjRDdfPFl21nvRdeO6ch3HdFc2GTLJRc8Y72Z1NY3nljLcJMYaVTzT+9kk9Za72zQR9OPzSTU5GDlHZs/g3dRFRVaaNApYGUH/Cm8N9KxisjY5RoP8qqxw3K5NcVx2uaTbhkWTdVXB9/vuQkf2u+wV2DCybWb0KTn0Ai+Weh/f4XhcQufLB6i4ShtD3sqD8m0R5eguAZeuTNKS2D+f26wy4q7QyJTh3/N/B68eZcP5hjacz5T5zJoTOijYUNAcjW4HqNcQfisstlGRog9l5a5OltXpnKZsJtwQvNFXVer340d/6O+8tiMNVmqGPrx59I3ckD/blDI8v+7rzSlZJ/BpHxI9sHlumnIkWABQs69kb0n5aIZNm0kDyO0eIJA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021135927099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dwLNpaXAW3anshXxhiPeDMHrPite0kSsTHU7wrxzrizLObdAKWTx4WL57sKiRjX22XMuo0Ygd5u/TS4Dm8zKe5kXI/QkrggJefJgmDyluIs/QagWn0wohMdcTcIgBauxxbeK0n1jSlC7Ljw0zK9mSulwIeqjmuWhpz/BwPkAOMXodNjsrhHznpMDetegaUVuOPwQiIC9bJkgcJc7zePKnmVm5msPoRFOy0OgBv3L0LdkDozyEivDWLKM6y8FT4qM0YDN9Q20/fqOaY40xJmZzjLjHgeDp50ATT9BBgPpgZEUPPX6Vv2mylx1bkaOwPZGu1KEWE3DZ2EM8BeZd3eucIjExm5ziFug2ktmVdz+z5qfnvgLB3oUveH/C0/AGTrr2KzEeXel4IKRilMHqJ5U8RzC1uBeE2JeGc0+UeJrGT0kpDiVyxdKeLvWvM3J86sn
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:15:20.5046
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c5a9bd43-f431-40fa-d473-08df4f833dd8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A801.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR12MB999138

On 30/11/2026 21:55, Jacob Moroni wrote:
> +       /*
> +        * Read each field once, so a NIC rewriting the CQE cannot change it
> +        * between validation and use.
> +        */
> +       rmb();
> 
> Out of curiousity, any reason this couldn't be dma_rmb() instead?
> 
> - Jake

We followed the generic mlx5_poll_one(), which uses rmb(). Both can be 
considered for dma_rmb() as a future improvement.

Yishai
