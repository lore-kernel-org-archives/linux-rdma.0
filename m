Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496539;
	b=Hh/UPvXyKv5enJ09LWBTr3YM2MBtU+Ggk/NogqERAZEsxDMLBoW4B8f45GsCA6DGRKzL
	 g6BZ1WpX0YhRTXzL1392Dw4rwsvrRoMqe7Hr8rygyjuydzagTkuP1naXCC1Sy6hMV93g0
	 ycBWGxtDNkJk5jbm9fsJaq3Aep+TWuSje+Uck/qaAMQXLVs4393MqP6trhbqSeZZe54d2
	 wcV/zBU6Ut44cldZKJ5AwT6f334Ny5t7OMDkJt1Ju7BoU3uoeKMWW8G10wLaKmxgRfGcf
	 ZtwgGbHE7Jo5kPyxkpKS83jl8UBn0xsrsPiUn2SG/sCqHzb5j4y4uE+LMbExEbNrz6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496539;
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
	bh=0pkpbgbbnxtVaDdW7UrUVMyW58YLFpt9CNuOoZt4mB0=;
	b=s9qik4s5+S8WKdn/C7WHS4uEBDh2noGeZhLjEMYIv4tinBwm/CvDJP7553LCjAppoW66
	 q+XAE7wbYXWiFgycT2pBZKEZxon5fwXMzKygezh9nmJIObUlymxArfJPIx+hwb/xKwiR1
	 pjxRuQUvmaTlloHwN9uQVmBtny4x4VI8Y7hHgyMWpxVWTjSHsE2lfY8PLMk9wsXuCDQwx
	 bnLAraU3KpAXMaoXJPEsztivX/3yYmx/z65GkQXb5Hs8+/lIvm04act51/b/YsvSoM8lR
	 5qi4y7Jte7NdVtsehWW0ZHkfFJB+1DCab1zY7Y7v0kwlFHRA+rgB+SrgZVcmn5BIpQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N9guBRFH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010059.outbound.protection.outlook.com [52.101.85.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD52606A696;
	Thu, 17 Dec 2026 08:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD52606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N9guBRFH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xf6I/5+9F1vMtn8PRQnZWiD8SSV6neXlGOcM868hp2eRMJgwiPkGnMbhcrfUaibYqhihQHGtoqQ01fljrfvIMJTRNoj9vSXe0c7o+b1zzkH2WX5PzxxAIO+0djKbwrTBTKaOTvFqbl+G/37TzW34HKN8f/r7HbootiQ86XYGlvsCtAqHEiePKVrl6rLBop/ykJiH0tkhh3er7LBSQyHrWRE9JnbyYIDYdYqHL4Pgexjhh6CEyZUWDbLpGSCGyM/FzKUR+LAxAzdqYdKBG3G0UNF+MJ0rlV3Yalss8SX44izShJGHgAvZva3JH+FG4JTnRCMI8Itk+0xBO63E/hK+Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0pkpbgbbnxtVaDdW7UrUVMyW58YLFpt9CNuOoZt4mB0=;
 b=yRz+vOHgoCgOJ7T+TxrCHN17iigouJY+gu/1EUJZhgzLuQnJ3g7w/Ua8CNOqUkT12YcrgwkvK6Z5sgq5AEblvsOoQbH8E2aKNGZtylyqbwugmaq57iYlq0qqY0SJTnoAqzcG/COOMLsG8UpiGi/RVjFNW4akHV0JmxniSzKg7/Cey48Zdv6s61lVqyYRbG6BrZRnbg6Favv84h3ccGW3C3pCa3JEsoEDytiBe2aLE6gQNLbHc7KK16YaNKrsE+sQ+MGycvXTSMsPzxuC9QiqH62iPPANvPhnttd1ENMZYESmkZOrjaPQQs3F9vUkLNNwaOPNa/59KSJNeyFNWR4SnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0pkpbgbbnxtVaDdW7UrUVMyW58YLFpt9CNuOoZt4mB0=;
 b=N9guBRFHH359srlHwaTmDfCfY4rtH0Nben0Tt8BVyMayvtscoa6qzqL/IHxb9eS4kSeU7Mdy+XENglDFPzK6XMtMJquWz4giAYtu0awoJ+gI/T+3aFoS4fHDsttmdZt2hXG1UJ1lYTmr62wJu4BEn4XYG8QuxT67YkUDrDNFdimTovkut0devM4jKTvt8eabCFBrz+cgtgasvTZa1R0Os8hyHtkA/k2+sw7PaVcNRvNLcLru/277oCydW5hw6LkjoVfspngQSZR5WvG6KDzOhsKUv5SPdy2FVUao16aNPRn8aI43PH+kV3Haa4ycOoel1wXl5ZjUsEA4m4vBnajIYA==
Received: from SJ0PR03CA0137.namprd03.prod.outlook.com (2603:10b6:a03:33c::22)
 by PH0PR12MB5632.namprd12.prod.outlook.com (2603:10b6:510:14c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:34 +0000
Received: from SJ1PEPF000037A4.namprd04.prod.outlook.com
 (2603:10b6:a03:33c:cafe::33) by SJ0PR03CA0137.outlook.office365.com
 (2603:10b6:a03:33c::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.10 via Frontend Transport; Thu,
 17 Dec 2026 08:35:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037A4.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 08:35:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 00:35:21 -0800
Received: from [10.221.229.87] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 00:35:16 -0800
Message-ID: <73a05023-9043-481c-84c1-b45e2a394149@nvidia.com>
Date: Thu, 17 Dec 2026 10:35:14 +0200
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
Subject: Re: [PATCH net-next 3/4] net/mlx5: SD, derive pf_num from the SD
 devcom index
To: <netdev-bot+sashiko@kernel.org>, <tariqt@nvidia.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <netdev@vger.kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <agoldberger@nvidia.com>, <gal@nvidia.com>,
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>,
	<saeedm@nvidia.com>
References: <20261214185738.523873-4-tariqt@nvidia.com>
 <179744747043.3136.17636752443841345696@kernel.org>
Content-Language: en-US
From: Shay Drori <shayd@nvidia.com>
In-Reply-To: <179744747043.3136.17636752443841345696@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A4:EE_|PH0PR12MB5632:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b4194a3-3ea7-4e53-e99c-08df5c18b7ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	gYz7sAhjp+zBCzmDy2m/YRXpZaTZ83WUX8jPlzZWg8vXn+ioiTVosbG3FQTVWO2RBHz5S9dhoLcIFE6nh5wGER2fD5u97a0Mx77nZW91ZTvg8yQAF6FDzCHm+mpPI/1FPRYfZjwo7L0PgyjXgfhEP5KhrBl9+Ne324bQO5LMs8jl6YJd3oTIHaaS74897yEU2ql0UL1t7zM/dv654zd4zL6LaG+Qq1NnWSLvsh16OKWXN8RsA9bTK4MG3HFXwGcyre0BkswmiG5oERJDDf5RDaJf8OL+e57UN9QtPTiZ/HPI1Pla02Q6FdGbMy6OoyUCh+7uVusuwHGnOGAy51PhMJTvWS6TgxBpXGOVgKcLYG9W+Y/S4sJ3VPH3A9eO3i33DRWW5LEWMUWSxJR0xWfOR9+RdK/lQ6JV6RJHB5X04Q49UYCkSx4bZFmtithrS/KMy7AXt+PidfWGCD7GsJBaWgzkjXVbctLa2GJQHrCYLtytgweKO3fr/VKR654FzflUWMFI9EX4LaxySBi/BZQM3OUANYRm7h7fTOxiMTrL32kCh2puXxHA2BU4zYL1PzufdtUfhPbZ4bzrgF1c4BfjeKd2sO7qf7pZZqvvsLhOQQmooZdcR3v7m9x6UoKmiq+ye3nEEHxaK5XLujCTEP8uGQJ15HJ+j1yi2uBDcCDgv243bBWJOJvJmvZg/EGm2Hw9QxjBgfAu4v0ikfgsZdkSXg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	saxSJS5Acty0wCqeuiEU3BF8aXU0ErgvvEd8LWvFm1kbWxOtW/hHjCde7T8S6HWZXuPN9v6Dx3UNFSCROCAsJzpujCKdzrXUWnb+6FHsyZfZWa8PG1d037axVHA52WZDoO4QNKkWXi5iRV5+teNEW1TBZYoM0YBTQjpNY3QtSOVNDTdDbEWApSYP7b1N0qH5xk7qASbsNLoMHHLowmEVBrLAWs5tbODnudDq5pzgqKzSlQwlS2pGJAL1DlazqJn56KDDwR2Bzf9oR7hSfAQ/Q6c4sYalYQ/KCkhilOL342q6TZ0ryKJujUYQ672wg1kXyqq1+xQNjeXQYWSVK9DGDhNp+1/1nWHS49qfH5JUsy2NWS+XrC/rUp/2b0d2Qhp8yjZgPLBAY/smxl9X5KP7P4n72D9ejO6i1Cu3B4tq+7dV3BvBnrvFRId4wDgiMFb4
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:34.4475
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b4194a3-3ea7-4e53-e99c-08df5c18b7ee
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A4.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5632



On 16/12/2026 20:57, netdev-bot+sashiko@kernel.org wrote:
> External email: Use caution opening links or attachments
> 
> 
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Strides are still mixed after the patch.
> - [Low] The commit fixes a real bug, but it has no Fixes: tag.
> 
> --
> 
> net/mlx5: SD, derive pf_num from the SD devcom index
> 
> With this commit, devcom gives each component member the lowest free IDA
> index when it registers. mlx5_sd_pf_num_get() uses that index as the SD
> group position, so it no longer needs the SD devcom lock or a ready group.
> SD members also move to a fixed MLX5_SD_MAX_GROUP_SZ stride, and PFs that
> firmware reports as an SD group of size 1 (sd_single) get the same stride.
> 
>> The strides also mix. Non-SD devices use dev_index as is. On BlueField-4
>> Socket-Direct with HIDE_SECOND_PORT, port 1 has a two-PF SD group and
>> port 2 a single PF. The SD secondary gets pf_num 0 * 2 + 1 = 1, and so
>> does the single PF. Once MPESW shares one FDB, vports of both devices
>> get identical metadata.
> 
> [Severity: Low]
> 
> This fixes duplicate vport metadata in a shared FDB, but the patch has no
> Fixes: tag. Should it have one?
> 
> The mixed stride in mlx5_sd_pf_num_get() came from:
> 
> a1bfe9f1da83 ("net/mlx5: SD, expend vport metadata for SD secondary devices")
> 
> The colliding PFs first shared one MPESW FDB after:
> 
> de464720489c ("net/mlx5: LAG, add MPESW over SD LAG support")
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> index 37e2a05fac23c..76424cb767d1c 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> @@ -95,21 +95,16 @@ int mlx5_sd_pf_num_get(struct mlx5_core_dev *dev)
>>   {
>>        struct mlx5_sd *sd = mlx5_get_sd(dev);
>>        int pf_num = mlx5_get_dev_index(dev);
>> -     struct mlx5_core_dev *pos;
>> -     int i;
>> +     int idx;
>>
>>        if (!sd)
>> -             return pf_num;
>> +             return dev->sd_single ? pf_num * MLX5_SD_MAX_GROUP_SZ : pf_num;
>>
>> -     mlx5_devcom_comp_assert_locked(sd->devcom);
>> -     if (!mlx5_devcom_comp_is_ready(sd->devcom))
>> -             return -ENODEV;
>> -
>> -     mlx5_sd_for_each_dev(i, mlx5_sd_get_primary(dev), pos)
>> -             if (pos == dev)
>> -                     break;
>> +     idx = mlx5_devcom_comp_get_index(sd->devcom);
>> +     if (idx < 0 || idx >= sd->group_size)
>> +             return -EINVAL;
>>
>> -     return pf_num * sd->group_size + i;
>> +     return pf_num * MLX5_SD_MAX_GROUP_SZ + idx;
> 
> [Severity: Medium]
> 
> Are the strides still mixed after this change? The MLX5_SD_MAX_GROUP_SZ
> stride is used only for SD members and for PFs with dev->sd_single set.
> Every other PF still gets plain mlx5_get_dev_index().
> 
> sd_init() sets sd_single only after the PF and eth checks, and only when
> group_size is explicitly 1:
> 
>      dev->sd_single = sd_group && group_size == 1;
> 
> So sd_single stays false in several cases:
> 
>    - sd_init() returns early because eth is disabled
>    - sd_group == 0
>    - group_size == U8_MAX and the mpir cap is missing
>    - mlx5_query_sd() returns !sdm
>    - mlx5_sd_caps_supported() fails
> 
> mlx5_load() calls mlx5_lag_add_mdev() whether or not mlx5_sd_init() set
> up SD. Such a PF can therefore still be in the same ldev as SD-strided PFs
> and share an MPESW FDB with them.
> 
> Can two collisions still happen in that setup?
> 
> The first one is the case from the commit message. A plain PF with
> dev_index 1 gets pf_num 1, the same as the SD secondary on dev_index 0
> (0 * 2 + 1).
> 
> The second one is new with this patch. An sd_single PF with dev_index k
> now gets 2k. A plain PF with dev_index 2k also gets 2k, for example with
> native_port_num 3 or through the PCI_FUNC() fallback in
> mlx5_get_dev_index(). These two did not collide before.
> 
> mlx5_esw_match_metadata_alloc() puts pf_num in the upper bits of the vport
> metadata:
> 
>      id = (pf_num << ESW_VPORT_BITS) | id;
> 
> Once mlx5_lag_enable_mpesw()->mlx5_mpesw_metadata_set() shares one FDB,
> the vports of both PFs would get identical source metadata.
> 
> The code doesn't show whether firmware ever reports such a mixed setup
> within one ASIC. Could one stride be used for every PF that can share an
> FDB with an SD-strided PF, instead of special-casing sd_single?

SD is per adapter, so all its PFs get the SD stride and never share an
FDB with a plain-stride PF.
As for ETH being disabled, in next version sd_init no longer depends on
ETH.

> 
>>   }
>>
>>   struct mlx5_core_dev *
> 
> [ ... ]
> 
> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214185738.523873-1-tariqt%40nvidia.com

