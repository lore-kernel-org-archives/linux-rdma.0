Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175385;
	b=nLA6mKm+vDDG8FrfhLZPalUHkn98JIbpF28AH0LSzleTQXSWUO5AtuCpP+r8gRje8JBR
	 yWROtBu8s1nw6MZzhhlvNnue/lYBlaIcDncFc4A950fkAuSxF6cjoSYY/tr2H+OZ3cyoj
	 hvsjiQYCvVVuIZveKUN/q8U9I7uhVR4UxunACwPLGiMzzEo4VXXrTMPP+qHmhbwEHAZb5
	 bNxzBGmQ76Gvrr/PQZCAtFW7x3h50aocmT5VDKTUGWvqNouNNm1Vmt/ZukTGEuxfEq3+o
	 ngC6MLu4Ex0TdxpQKvF7TTSHx8gWvarmwwkPmARUy/n0JSnLX1+mNcx58dhZVLsvFfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175385;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=lnhxSh3CesF+MEcBM3XNruEglxhJuynKPg00v5r8hGk=;
	b=sRFNN0p5WbCccg2toYtIQHqavC9Vyeo3qpWo08hxNqnsCdSjfQA8M1JaVmJxfYwXAjV6
	 +lr2/oAW1B9FIUdjmEVdk4pFs242H4QlhmKeHAQ3I6mDYWKJhRY9zIP+XCcBPEvB5KkvI
	 uSY7HBvbO/LGC37by6pH9e6S+nD0dyBuUUTMwk/HfubrnouMzMkDxwH2ErhXQ9TP5BJ4f
	 c1a5Hxcq/VjX4QzKRz56gy5RESAQtYUkLoK62gBUuWwA53e5J75lhKZT5iXQYvYsblJro
	 Ya3Yj2q1w0rBO2lQHUyj+p91Q2maDJV8T5Ub9W35AaqgJDbIdWRnPW5SZBOrioiRTOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i74Rfaij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.4
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012004.outbound.protection.outlook.com [52.101.48.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89E3606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 15:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i74Rfaij
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qBBpg1eBivOzSshL2mIgCEHD+dCLcGdaty/KVyf8hIyHCr87TFWcgjobbD4LUdq5a1rRZeVYmmJf6bVfIKeuF8WGala4DO9uCTreaBIyKwXwRffhbMyj+nHU9GDrkMoD7Obyq3WT/hceF0csZJIU5OMqpLWyOmYbbMQUk/ff+ncZicC5i+eleTpmdwBYQvwZlhZEIA7fW7qZV+PJ+VvwyPk58C5+Z6R+IEhwE3lodankouLtD5HUrqW0KX1Oe/97lI2ffo4owoaYr8ZO2SttWw9pAtY4UudVakCE6s5j+H7+lbDG+7KvIURTP1pY1k4pAe2SLqsLwz3vNVboJfn9UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lnhxSh3CesF+MEcBM3XNruEglxhJuynKPg00v5r8hGk=;
 b=W4tDggAwaCYpNTX1Zb2pMlZtOTozSOXX46akMzZmWk7ZcA4JBeGJunNBN7XnO07v0i+7WBHD40JB7Om6XIm0KxE4bZFIQZE6YBjyFeSNkAPYGT0V1+uYDD4e1BF8FRHECe9dOjs7Tfiqg9hCPnSyv/MSPtD3ov7vTPs5hUtudwjnY7sfLFhmw6kKi2spIxCE9a7rP6udUvuOD911gOkxyiMwpvU5KUsX+SEybi6vNfhOhjbJDrpRbkY4u69ocD7YPiwljOUHf/OfyqPuWJVrpWZ7oUpg4YTIe5YmDd1mY7n/mL15Psu4Vk+Q6Nr5QCgoBS2SG9lsem8yIB8AqM9hFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lnhxSh3CesF+MEcBM3XNruEglxhJuynKPg00v5r8hGk=;
 b=i74Rfaijko/03xhN5AJLqNa/KPevRGU+A/n0y/vqPQ4dVzzc0zGPSuMd5D5eKNNLHCi+uM6yMbebCg3HIMumFZOYm1sk1vzfaue2QQOEnB5vA4bfo1NVDcePUmA7zRuNsImSWazLANwM2KrE5dP5vM0KaAUDRUFUXOhpRVmpBvqzOIvCKR/ZusuT2BcYkLrlR6zVYr7Ly3hdcBj7P7gfA1Bx5P5p9pzKbm2Aos7j9/z0cjozGr/QIwnz6EblIjuZtQdh5h653JCHo1+VTIWiwRvU1/jaoiRRB2nh2JWpdoX5rVoXaHIm/RHbXa4fSExNJz1yfNRtAF59aAz6Vgei5A==
Received: from PH8PR07CA0044.namprd07.prod.outlook.com (2603:10b6:510:2cf::12)
 by IA0PR12MB7529.namprd12.prod.outlook.com (2603:10b6:208:431::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 13 Dec
 2026 15:22:56 +0000
Received: from PH4PEPF0000B60B.namprd21.prod.outlook.com
 (2603:10b6:510:2cf:cafe::15) by PH8PR07CA0044.outlook.office365.com
 (2603:10b6:510:2cf::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 15:22:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 PH4PEPF0000B60B.mail.protection.outlook.com (10.167.243.86) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.0 via Frontend Transport; Sun, 13 Dec 2026 15:22:56 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 07:22:50 -0800
Received: from yoav-mlt.nvidia.com (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 07:22:48 -0800
From: Yoav Cohen <yoav@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	<linux-rdma@vger.kernel.org>
CC: <jholzman@nvidia.com>, <omril@nvidia.com>, <ofer@nvidia.com>, Yoav Cohen
	<yoav@nvidia.com>
Subject: [PATCH 0/1] RDMA/cma: Don't write the CMA header for AF_IB
Date: Sun, 13 Dec 2026 17:22:38 +0200
Message-ID: <20261213152239.13928-1-yoav@nvidia.com>
X-Mailer: git-send-email 2.50.1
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
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60B:EE_|IA0PR12MB7529:EE_
X-MS-Office365-Filtering-Correlation-Id: 5aa3bb75-a439-4188-9f68-08df592cf6c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|18002099003|10067099003|261026121527099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	bZJB6dFruEnI3K38E5TqcYaZtNKyYYK3dQ+tjZw+K/X16fMlVMgY/S+a2uirKoLvBQuCTpVDwLG4z5ZBwzajdCh2PQlgh43TlvXPbDSM75UY8eDFCHaCdob3AmJNaYeFY4fY5S6eoozIhRAykTG+ij47k/c1VKuDX4eJiFH9PQ911zHzllhemuwQ8jmywNXqFjvGvUWdD9vTTdC+sLpCax3WyZZixs9qo7dY6tSTiz/66g5VWUGCXziD2bhQZlfDJyIvdV+tGVQw60rRl+eVdDXGnjbXLNa9+wPCzc8gk6MR2IOrgp0tIVhqbasbdEvUV1NUOAWllDUTwCJ2Wxo1dNVlp45SlU/vcOjVq/L9shp+c41t+hmsbuOcICsvBI96waKkyg5TE/m8vPR2xmrznxsky0PKbnEOK5a/0fG0mreMMSRWU0BPzHvcISWgxKvXlN4CIfOtT5Nj70NDoMa+bu1XH1sRJt5HDadJomCPSoIry8/38cxBrn0piTzjRekz5rj/jNvA7GuNnvvfRg6HfRgV/2jSFYvC2Lac0VfHgUcO+6SlENajfZ9DTm2JiDh8ueT2uWTcsLzdEYWxIcE6CePisCkZq8Va92gGbykzIur7YDvMTwMdcslZnYWcIYXMR0z6PyUdYrcsmcY5YABh1OLwVBfa+UrJsDGxYmaR2OACJmdJNhiPCnN9AueE/k47msif0pf65RJ6fni5qGDxuw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(18002099003)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/WI+N16H3050/L/p08zwlmNtYeb6Wk/oBAbRm1oT1UOUN3zFnEp1SobYrP3YCtwm6VkPr/tqgikUTQzotHaG6oWCwM+VgVDIpkPYn8lInLyz/W++Jw5mOxdz3XDNsMxPTEODk60N9GH5vBNwBSJx0l+wvO6yCJg2wVPNwa4fEfuYjmzUzP7aWbVmIdikEYvmb5djBxtrEZIC34pdGHy41ITwVpNXrjLd0RtEfeh1fsHlK+28miD7nWozxgWGNY5jgqcQOmK8OEjCtWxtbHfZrSNaMOkwvRBXK4BTHww88VR8oQbfRlsZD+17eFv71BlGGOTHLUQyEvuOMrPnSI0MQMZd1+JttQIpP+CPiSbziWgAqoJa459GbR5YyF0dlzOgMlUMCpJeJj0OkNuEbrRJ9XL4zFBemYItsWn+qu0jaM5cKmPgpUXaySUKsVi6br2k
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 15:22:56.2748
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aa3bb75-a439-4188-9f68-08df592cf6c3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7529

For AF_IB, rdma_connect() sends the first byte of the private data as
0x00 instead of what the caller passed, in both the CM REQ and the SIDR
REQ. cma_connect_ib() copies the private data to offset 0 as there is no
CMA header for AF_IB, and cma_format_hdr() then stores CMA_VERSION in
that byte.

This affects both kernel users of the rdma_cm and userspace users
through ucma. Users whose private data starts with a zero byte, such as
nvme-rdma, never notice.

Yoav Cohen (1):
  RDMA/cma: Don't write the CMA header for AF_IB

 drivers/infiniband/core/cma.c | 3 +++
 1 file changed, 3 insertions(+)

-- 
2.43.0

