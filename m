Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114062;
	b=4P9JUeZlmDHRMmNQA1kgTgd5mmS67zlS8jUD8Jkiy9sV8rXU+6NXcazPbTHeSupknl5b
	 5Q30tNrTeEaScFFxg4IYvOBTTm1Wh5TbWVxtnLbqGTVq2SNgdWSv6BGIdZhc4DFmeygF9
	 6KHIJHFUBChIO4klOUVHYVxtUxL2nsWK7EdK7My+PIEgfYK2v0D4S91Bw4olHe6LGdYA+
	 GQrn8JrHHB+bYaEAaAtc5an8unNimrClKse6/Mp0of69ubXaWq8GYLGzFaxpYf0tpGl39
	 zS02RgkTkGTAp/1QnPrbW4eNpxqqEIAy1EshJisY/JEuk8+RKYQZ4odHSseiwPUjP9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114062;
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
	bh=eIZ6OM6yhuJHKBKyukT6JuVBjjmd1Yw27ykUOh6cOug=;
	b=Xfpjsr92LH9vDKyjVZqmcZBVUL+RnsK7RRnp2VqGAdylcx27Y4QJ+TOAIrKJsqc3edus
	 Qf+K45ZoNEXU8MxM4fC3gPvSeupGP2JdqSWjVEqG/x6crz3d8WnjAA+scAKtpUOypdRnt
	 Kz4jiFF90tRqn61AdJR2+Yd7e9XrpXLhNUsv9hpr2q94UFM35lt3A/0seUadiZRq5M2EH
	 cCRAyWBXcfFLTuLvD0vrEZPJD9BZwyOg99hNczLmg0gvnA5O6SINd6I6+Sd4GXgqV8+oJ
	 PthdizTdMYaq55fiXX0zCzu/x2DsP1973Ac73U1pgtBOIT5Te9BZrMmGPyQPFslTH6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DVAmrGD6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.22
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013022.outbound.protection.outlook.com [40.93.196.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A49E606A681
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 08:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A49E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DVAmrGD6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E9n12b4Y7Mg8ZCT08xQzgebW1WGzn3hooU2kgOMSBpMg856PAMg0CDUCpLYIkYTMdVBMbSgM8qKCN/a/VVsBhaRaBolvh+PwmGMZuCNSrc5Dxspyzzh/Q1bqPIQVteuUxtJXYvge4p0XXjWzq+OFaliUDJG0qP7EBkh8ry5mebSGyHRgWwWiXVsvChJHB95JF10CoLoXThlDC030dXkK2uR97FgU9DQlo0uwX9KfoBmSdwYbVdRzzwazqU0SySXHrUtC8SAskQUi7/Y4EcvcDD18pdSc+vIRqOMaoE+EEGZJ6lRvKNMpk7S5u2ayvIDYYhGkNPrQ149IpiDcNET6kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eIZ6OM6yhuJHKBKyukT6JuVBjjmd1Yw27ykUOh6cOug=;
 b=qPxdkpbJdurCxjmCAJP4kodHMXrNt/0JadkNXsA2B8Nzh/mVY3ohYKh0yEQrdU5c42J9D/JMw0ygZgKqoM6rAJUjWw4pf7K+HXhcefXYBqMuXYDuCSXTfWYGHee84JTnBZE4r5ELpRqi23JDOk3e3HSWZLsbpdfZOKzg2BK/nw4enY2V2n8PLIB7is8zUpmgWdSGsFitX42uHQetj+QyMCPsm5jb9ty+6lVava6plIP/6A4p+rlkaD3CUgii7o8cHsckKKgaVLB3LR87+RcWPIV5WqEVDp+rnTum2Ikq42bRLemSYYiUNKPKBztyi+ltCLrYUMBh+lFpz5T/7iZQxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eIZ6OM6yhuJHKBKyukT6JuVBjjmd1Yw27ykUOh6cOug=;
 b=DVAmrGD6LdZqrAyj/5aVyNVhO3HXqJTQpZ/kEpRi3sZX7Boh2rfibHIEtJrIhfYlrScomWwYAw2YZmyZeUZoIsIF4nfisXWHxvJbWrF9PH4LSxbN3Hk/52wwSGxHfTLnF2BIUUy1dnSyxH3XCEMj4GGAf7Jxil0o/03VFCMtoy55zdXTWRHYHTJRH0V72MzP944XiIyRJQQV+c0QHh1QfK911Lhj1kfTnR+jociTDP1XknjWyzW+VrWIRbLoOnqSEqfh+SK58D9nMGZ4OYoAM+g0Fiueyk0T3JDIDyP8EMKs7exm0p/A/mcT/m3ygOkiPpU91QDI07Z3ty+sfIKkGw==
Received: from CH2PR07CA0065.namprd07.prod.outlook.com (2603:10b6:610:5b::39)
 by CH2PR12MB4261.namprd12.prod.outlook.com (2603:10b6:610:a9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:34:18 +0000
Received: from MN1PEPF000793FC.namprd05.prod.outlook.com
 (2603:10b6:610:5b:cafe::1b) by CH2PR07CA0065.outlook.office365.com
 (2603:10b6:610:5b::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 08:34:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 MN1PEPF000793FC.mail.protection.outlook.com (10.167.249.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:34:17 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:33:52 -0800
Received: from [10.221.197.139] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:33:50 -0800
Message-ID: <41ca8af1-1050-4141-b67c-1ee85da4d900@nvidia.com>
Date: Tue, 1 Dec 2026 10:33:43 +0200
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
Subject: Re: [PATCH V3 rdma-next 04/21] net/mlx5: Catch too low max number of
 EQs
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-rdma@vger.kernel.org>
References: <20261129174146.34295-1-yishaih@nvidia.com>
 <20261129174146.34295-5-yishaih@nvidia.com>
 <sashiko-outbox-241712@kernel.org>
Content-Language: en-US
From: Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <sashiko-outbox-241712@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FC:EE_|CH2PR12MB4261:EE_
X-MS-Office365-Filtering-Correlation-Id: 17ad6c66-5b92-4572-b15c-08df4f85e38d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|4143699003|11063799006|56012099006|10067099003|261009223027099003|22082099003|18002099003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	dGq158H9m1sdNoepP9A6aB8z7FrVLYMgPxq7KJojhD1w1ja/pa3OiySdhFItU0rFFe52I3yfZ0N7VifEFylKMGeVP2R+wuknLhxYvuPaNJxVmzzhtszzFlGsKczLbPucaGjPWsX5Y78AxGafMNQRR/2SAu/djHutr13rcw5TZHra16AY9OelT9VxgztBmSbQT7Gs94Rmwf873qSuPd3To9i1J/xtXaWDWaHrHxEPoKj48CNCjiv0tFWhdRCW4hgSRhBq916hothANqlibtA2H951mDVsdcerqC+VeWGIWabhXb2ydZINuQqFWV8z0XV8sYKHJJXA4KupBIbHUWWx6rhm0ttTyq6ubrTC0VdBei6412Rm+h2fnMyBW3zShKr9pzv63jZ2Ukefir+k+8Ix/EeJQS8grRgLQodLQig4pdnE5PGkgwcPWA9UOjBhlAsvqVi6nSioHAuxXkiI2scXCXQvL3bqPp78JCNgEzw7I2l8jrwtcc/mDpV6bE+kkTcy9IUBaYPiZ0922AvZ8FvPmI2+k1t7Fk5tU7SmP7e54mOy1kvwTlbtXl+X3DdhWKMcW3TJse+fhckG79r/I53Dc4KSGsByQo1uXIptVY1sYZU4F7C7lS7dJqfLrIeZFwxKQuwCqUTS28nhUg+7sUAuMu3He1G1hKaa3Fr0qc1xiB5xm7WkDO7VZfLMMOQDc7dy6tgXPeVmr40R1nn0BsCFgQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(4143699003)(11063799006)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UHJulliz0TRstQ3eroU5OgM7hgU28TdGm4up0gTlDm3Rv2sEW3yRN27H8g+ZUqbqny28MGF0LC8wo450+jL8e0PKFMg7wlt3x74FvXu5A9QceuL6Kfeq9IXtk4egO7hgcnfaoCdbMLtzqhygkUqZKHF5TlbXPf+0iJ0UxF4tJD9t40jwttw8kfSnic6sE7rDzrcKR+W8v2i22ZBi+C1I3C2Ch6c/wwQBIfEZiJT172Va6Rmj/i1axgwGFKnEejCESPmIWLsvXfBqZNYvFe5QSfCi+kDh/E2nrQbWTzzuad+RSw1voWwjBoB4JHibvX9I+JHdZ0v25ohY07/sFgVWwuwXRldZe2iBlxW8vKjQs1NiYubN2jyWbNd66CI3/pbXmFLAyELtSd8A2nxUPYGl//ETTLkdMnFIKzxjyQK4rpe1drqQ2DlFb9Ys4kXsDvz2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:34:17.5087
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17ad6c66-5b92-4572-b15c-08df4f85e38d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4261

On 30/11/2026 19:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] net/mlx5: divide-by-zero in alloc_rmap() when get_num_eqs()
>    returns 0
> --
> 
> commit e8727098c000c47151229e65962383ae8dc418d2
> Author: Dragos Tatulea <dtatulea@nvidia.com>
> 
> net/mlx5: Catch too low max number of EQs
> 
> This commit checks for a negative return value from get_num_eqs() in
> mlx5_eq_table_create() and returns -EINVAL before setting
> eq_table->max_comp_eqs.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
>> index d11ec263d53c9..b34670eb037cf 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
>> @@ -1195,9 +1195,13 @@ static int get_num_eqs(struct mlx5_core_dev *dev)
>>   int mlx5_eq_table_create(struct mlx5_core_dev *dev)
>>   {
>>   	struct mlx5_eq_table *eq_table = dev->priv.eq_table;
>> -	int err;
>> +	int err, num_eqs;
>> +
>> +	num_eqs = get_num_eqs(dev);
>> +	if (num_eqs < 0)
>> +		return -EINVAL;
>>   
>> -	eq_table->max_comp_eqs = get_num_eqs(dev);
>> +	eq_table->max_comp_eqs = num_eqs;
>>   	err = create_async_eqs(dev);
>>   	if (err) {
>>   		mlx5_core_err(dev, "Failed to create async EQs\n");
> 
> [Severity: High]
> Can allowing num_eqs == 0 here trigger a divide-by-zero in alloc_rmap() on
> non-SF devices?

It's a bug fix for net with a Fixes tag, not part of this hardening 
series. We may send it separately.

See previous answer on V2 here [1].

[1] 
https://sashiko.dev/#/message/b244b29c-8a42-47a8-9fcb-e741a4f232ab%40nvidia.com

Yishai
