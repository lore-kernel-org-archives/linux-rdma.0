Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113481;
	b=FCgTT64PCBjFuUyYFJfBDuRq0EH6Gri8t4t9nbIlHn8/719udhz8LnhycnOhb2974Roa
	 Z8eGVzqLnBBK2ucOsdBAzq3vbA4PHMcNlw0R2KdzmygQXhDIbuXdwmdCK551twzpq2znJ
	 QHmpnsgtqdAaqZ4rW/mZMVpZc/FmTRnobLriCTui7iFGlKY/JG7B1X5oy2yyUwcc+Yaks
	 JT/mrius2u+h3i6g1IAksvw/1BUEVFPExEbOfrhurU8TV5Fs/y8GQNCXPtV5FupOxtneP
	 wB7ZjqZbWpeQ9b7srXKCZGjbG+U/ozmagc1wqSgACq2zUrqNL2HPUGOXqSNFqp7hU+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113481;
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
	bh=iLxFZffqQmF+eihZGcrVKkvJNs/BCdpwo0XYv5mRM3k=;
	b=pnX4HkgcLtGUj3ZCtKwOQLcDSeyg4czU8yaP0xezcuXKUVPFjnckWhplbr5J4i9b6Xzi
	 iKsPZM7IGciD8qjksOFO1iVR8/O1con8/hpSIPJNoQqDoBLAje4zPtS1kAhkkzPmXVwCk
	 I1Z2LPKQSnbu/Jui7PEK6ilhrLgYC2/EC520fEX9gpZ1p/l0TgEe8GA3gVyohnjyHrXm4
	 zjnIt+HLASkpSWU16OFeXm/Cq3y6Zxpk/Jy28YHDwXJpRN3UA9LCwBziU5fnrUXJg/h0a
	 99VCRjhG2lcq7Q0J2jrbavY7YR0PlPNa156kc9q6/DTcQjJ3RXv7dtWePcJ0/eWT9uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ahhSkw9U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.68
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012068.outbound.protection.outlook.com [40.93.195.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAD6606A320
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 08:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAD6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ahhSkw9U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y9mNQMbg7QtutnqXsLM6A4nzOBcDgMcxpWYkPttUwE4SYFQ2LtFsl/Ri1+CHDiRQeX91nSwtqyFLOCauBxe59hrVFb1SDWbj/e6IpAuy89A04QhtBDEvySAmo/YhBxs9l8g5rYzUURuk0G81b3C3eVyZwyLWNYL3Sv0FmZ2UBZ+0A/BHT0frchtunN90H9qJvuccvK/8AZe0nGDSgauOTT+wJsVsjOLRTjL4CyTRBaxMMOV37qNVwMLsImWIqT9q3SxgBMT85IdVzLUIyJh1hNGTglqTdQXyBCEXKWJTAeRZXw+BI0sYRP2aSK1GLGa9oQYnLDwQrtVSvo4iosYAaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iLxFZffqQmF+eihZGcrVKkvJNs/BCdpwo0XYv5mRM3k=;
 b=VVRPLCocSyAyuC2hZWqhOutRmdphZGvLZiXUxXsD5UWcAY9aJxoQL1vdPQCm2TYLUFICdHurNI/I7XJTgMUl0fOC6wRZzuHPqNYmfweHD/+k5C38lw8Q7jUF3tlmDmUCdEww18wWNrNKmNpR4uooulpyzmxDaLJRHiv/EhcPOvyt/KotB5eHXbA4sGGhgv/oFBB6PwOiUi/jGMmrlaDmz58sK93cUXYeq38LRcDjlR7baHdzDMG0gqGhdgzzYUDLgvR/4JiNbpUldFx5+a9qerYcSzQ4AdJvdxHryvwAavLNsBb9V1emptncPmvF9GcxHlcLd3j32ICvEYV0Em+kKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iLxFZffqQmF+eihZGcrVKkvJNs/BCdpwo0XYv5mRM3k=;
 b=ahhSkw9UGTwktnOu2dfVGTLbhXlif80qe89eplCl0hQp0NMCMVwmg8SNCXAbp8b8dq1BGiJzgZERq6LA+SVuMSZl1zrgX/6SyWPjp8G8XXReHAT6rqnDqE/sJNMXwa7A4MohWoeS/4wkmb+mARKM/ExkaAkXFdd6D2znim83aFaAGEg6L5lwKh0twp6ves2MzncvSCzOMCbQLkcSLCVlPSkCk7QQ/B7T3DrPLzIgr3Rjwq9ccU1ireUiaRyuVx2jGjswyOAWe7xxaf3j06yiNiyr3+kC0h946Ixq6eXaK9cy5aCzgT98RCsUR0zuhRUCy7riVJfXrTdVaTiPQJ9Fkw==
Received: from CYXPR03CA0044.namprd03.prod.outlook.com (2603:10b6:930:d2::17)
 by DM4PR12MB6062.namprd12.prod.outlook.com (2603:10b6:8:b2::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 08:24:36 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:930:d2:cafe::8c) by CYXPR03CA0044.outlook.office365.com
 (2603:10b6:930:d2::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:24:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:24:35 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:24:19 -0800
Received: from [10.221.197.139] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:24:18 -0800
Message-ID: <9f1989ef-c0fe-4a73-8ced-1fe5f93e70a0@nvidia.com>
Date: Tue, 1 Dec 2026 10:24:15 +0200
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
Subject: Re: [PATCH V3 rdma-next 06/21] RDMA/mlx5: Reject QP transport types
 not enabled by FW capability
To: <sashiko-reviews@lists.linux.dev>, Leon Romanovsky <leon@kernel.org>
CC: <linux-rdma@vger.kernel.org>
References: <20261129174146.34295-1-yishaih@nvidia.com>
 <20261129174146.34295-7-yishaih@nvidia.com>
 <sashiko-outbox-241714@kernel.org>
Content-Language: en-US
From: Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <sashiko-outbox-241714@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|DM4PR12MB6062:EE_
X-MS-Office365-Filtering-Correlation-Id: 90ea67d5-4edb-4bfd-c300-08df4f8488d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	x3HC+dEuvfqq+/9ty9Tqf3ZBi2ZwkeHLifqZ+U+ChVXzzANxJ0jr4ts6p0++vDh9YfuhYnvWodyS/AZ0SemdGaRU9WleXB/gULwGbP8Kt15KaSY1RtNQA1/I7Zlh+OAS9icESmN7ts3duvKS53Qsne7bipt3AX/mim+cC9XRVubePDD24HiFrddfcwOnaFuh2g8zAv3VtOym1QIDlmrjHAfC3A/c+K0eAFY7DoagGc+Rl5svwozHfYoIrPwArJJEvuLkDwy3Ng10FRhz27kok1ym/jcH6Nxr2XIKuDgoG1c8l8ZEq3x1PgqgdhoVCLxUZOmA4VEUjQjGK6B82sORedQ1twHlsB+SgpGFAdWzXbZk6jQpAVr5tQkplFjtTKpv4VbReHlmYU3X5VZH0frkEVZC65mWjZQizs7BAg35ZNpiKGwdfkYm1r6LGdmAOXD9hnNVoX9AVYGblmMHI1D3P/bpejbLuXX0YgKWO5VzizQImg+sdYftNMBF82A8p3kNINFYbBjure/DFv78FGU0MzZkqu9tg31MZauuqVJxD8dYdJk/WnYzP0lvCNfNHeH6YqX+X7CbRI9mWtb124TDpKJN8Ph5o1cOS3TEGgbSNVTQngrPZa0ip8owVUzEfMxMX+eu23PFhxBypIGigzNwVHex/Xbblk1uMNKPrqkni1eaQiOv7PNP/ehuzRo2NUPnQWRCdzBWKRwzNLWZlHa6YQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	izFvnFR7A0MnlkF2W8KekBsFf/9gbPAYv9cNdOhzESesPFiR2WW9NR8SlE3VlOZypRNVPksHQh0UHfAFVpzAxS2ciU2piU5GmAcxlYBmqkfFfVX6EwmWI765z5u2TXO6JwZK5IHymRiOzhYw5vsZ7r8G64LlVsIWU/c7j2tVgVToBOSeJn1jjXmLTlKUFC3lccDnWFvZBqfR5KeJmJQCy4JwBRhAiz7mOKWNSVd6z7AqQerzYRenUCFcZk2pTeAiolRHW7mNG1MzRo1ZIiOExEoiUHmZs61TrYN1oqLBBMQ4388MCupNPQIodNMdRm7oN7V3sRIP2v8ClobdeghF/QwiY0i4crwApKCnMfY36P1ItL/UgAnubm6sZlHjo8t8NLu1SMVz2LRcOkozKUrCguW+YreqPBFPld/Iu8wKdx637GZUW47vLdGdQGS1wxuH
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:24:35.8882
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90ea67d5-4edb-4bfd-c300-08df4f8488d8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6062

On 30/11/2026 19:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] RDMA/mlx5: check_qp_type() uses dev->mdev instead of mdev for
>    rc/uc/ud caps
> --
> 
> commit 907152164d83f67ba2e02d4f5f693e13d2ac393d
> Author: Yishai Hadas <yishaih@nvidia.com>
> 
> RDMA/mlx5: Reject QP transport types not enabled by FW capability
> 
> This commit updates check_qp_type() to verify the firmware rc, uc, and ud
> capability bits before allowing IB_QPT_RC, IB_QPT_UC, and IB_QPT_UD QP
> creation.
> 
>> diff --git a/drivers/infiniband/hw/mlx5/qp.c b/drivers/infiniband/hw/mlx5/qp.c
>> index 9bbd3c506b9f4..49e3e683b68b3 100644
>> --- a/drivers/infiniband/hw/mlx5/qp.c
>> +++ b/drivers/infiniband/hw/mlx5/qp.c
>> @@ -2841,15 +2841,24 @@ static int check_qp_type(struct ib_qp *ibqp, struct ib_qp_init_attr *attr,
>>   	case IB_QPT_XRC_INI:
>>   		if (!MLX5_CAP_GEN(mdev, xrc))
>>   			goto out;
>> -		fallthrough;
>> +		break;
>>   	case IB_QPT_RC:
>> +		if (!MLX5_CAP_GEN(dev->mdev, rc))
>> +			goto out;
>> +		break;
>>   	case IB_QPT_UC:
>> +		if (!MLX5_CAP_GEN(dev->mdev, uc))
>> +			goto out;
>> +		break;
>> +	case IB_QPT_UD:
>> +		if (!MLX5_CAP_GEN(dev->mdev, ud))
>> +			goto out;
>> +		break;
> 
> [Severity: Low]
> Should these new MLX5_CAP_GEN() checks pass the local mdev instead of
> dev->mdev?
> 
> check_qp_type() resolves mdev = qp_to_mdev(ibqp) at the top of the
> function, as converted by commit 582902d8df8f ("RDMA/mlx5: Select the QP
> core device through its PD"), and uses mdev for the dct and xrc capability
> checks right above. Using dev->mdev here bypasses qp_to_mdev(ibqp).
> 

This is a rebase issue.

Leon,
Could you please squash the below fixup when applying?

diff --git a/drivers/infiniband/hw/mlx5/qp.c 
b/drivers/infiniband/hw/mlx5/qp.c
index 12c4709ecb9b..79f83eaac2ad 100644
--- a/drivers/infiniband/hw/mlx5/qp.c
+++ b/drivers/infiniband/hw/mlx5/qp.c
@@ -2843,15 +2843,15 @@ static int check_qp_type(struct ib_qp *ibqp, 
struct ib_qp_init_attr *attr,
                         goto out;
                 break;
         case IB_QPT_RC:
-               if (!MLX5_CAP_GEN(dev->mdev, rc))
+               if (!MLX5_CAP_GEN(mdev, rc))
                         goto out;
                 break;
         case IB_QPT_UC:
-               if (!MLX5_CAP_GEN(dev->mdev, uc))
+               if (!MLX5_CAP_GEN(mdev, uc))
                         goto out;
                 break;
         case IB_QPT_UD:
-               if (!MLX5_CAP_GEN(dev->mdev, ud))
+               if (!MLX5_CAP_GEN(mdev, ud))
                         goto out;
                 break;
         case IB_QPT_SMI:

Yishai
