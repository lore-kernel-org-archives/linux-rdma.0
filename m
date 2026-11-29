Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965786;
	b=Uhu2Z88iav1P8fhV6KzlZwKG97OFCMAJKHH6G/6KKtu6EUYghA7gPKQr+JnuFiHEFYgQ
	 6CP7ECEi7U1hhksNMUxe1q5eFFNuPfjDonu4vi9yacXf7lDmV3wikh6OcAuqllGsM9KI/
	 4PCP4apw/z0My/KbMKy/OLx2kkfJhCDN44muYyVZymICAdvCna2x6NhlF5b7SRuh7EHfB
	 DH3ih1MwLA5zI7P4/cP51nnfqsChtReKz9KB+1J8/rhi3Qr8vbgGfwb1/azeyO8jy66kg
	 mpqdcDCNMhPkb+QWdxz37ISvL0rYzIdPMVJKw8Nmdh8ZILVPUiienghC24VEowamrRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965786;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ukThYwGmShoreR3SW32SMwYvQpJYYk6gyhfT8vZSZHY=;
	b=ksHkvJlSWoA1DA+1ZGD6OZLB/5NAKDAY7fL1NSfoUJlmFg48hQAHNBlMMJhh1GVdGIb5
	 nF0ZKRaDQo+G4mzggA3kNNUJEw6LfG0QOmfRY5DODBpAA9e8GPzi7UFRjdDMyCc160ahf
	 ruid0FgnAraI1Kd+JFIPIU5jOwdlj1UaiFJwmm7TPD2mReUQMMIz1D4ps5TX2MRZvUHME
	 BCiubgyXvAsVup70yv641FkhZ1qVdup9Cu1JMICgjDyr/GhwCiaK1+6doqsO6yNcwglfX
	 EZR4+WPhrdpQ51jDhFgecqlpfSOGzRk1YWoBjjxSe1zKNCyqRhvj+CjoJ7ZD8fq94DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BP593NVz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011046.outbound.protection.outlook.com [52.101.52.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA66606A31C;
	Sun, 29 Nov 2026 15:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA66606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BP593NVz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JhEJzhvDhJUDV8azz5LBTASQzTLT+Kusjy3lpl1ZArF8EmZAisuuoDz6GOdD6pYIkUpBgFMyKnxYLWrYIJfmskqZO0DY9ROfqxmSkJSg/0wGiuPAv67zgvBpMjNkysCZ2nHLf/zDH/kGLk05ye6UPiLEOjxM+NeU69Vt6fxcYjw/S/n9HjS9ylyLawDEWGTq3qt3PoWWv5asSyBkliOoEA/WIe2Z88MALq9Cx7cedBnmJoZ20ZR86zjVbjhqdJI+OrzQgn9DKA6K4POqt/YZMeZXJI9/DlV22l4DedPDsiHPS1R35x0n6G4rkGhnFnYCuxjviWV38BqpNtwqZttqAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ukThYwGmShoreR3SW32SMwYvQpJYYk6gyhfT8vZSZHY=;
 b=daTasXLqgyywMmvSOIVBNjMbLGEUhFw+gEIR1pVjMC+YpssuFcDLXf97djBquGCo7Fi0a2u3zfnLXok6UlTMUWf48kYI68qPUZfmBEXRgtel9W55liV2ikMJMSP46AznoRT5mR1JkA+Ink3ROPqIrEbQHNHa/9AYyJlyhKn6bTmvyutMEPd5JQlua0I0dIzD2kbJ59dSJCz2uAvcw02Em+bDzNmcBKzJ/yqU7KfNnuE/OHD1knyLPJD32s4Us5UlHdxTlWvPsBGc2VnLbG6pN9yki/LgwH3b1YT52n4QAWWI3tthuc97Y816M8CgKcGywz0AU/xDdFblBIlcvTIPeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ukThYwGmShoreR3SW32SMwYvQpJYYk6gyhfT8vZSZHY=;
 b=BP593NVzNviIPEEecz6c6zX9nQW9z1JwLkTGLcugviv6Hu3sCM2EvUZKH3IZ5JW6Ydn0GgDLTnui7DA5xjeDQ7zM7futw0y9g/YgdXth3XKC0PEZ+fbRBXSjawIxYS42E9R96zs0qeufmb/by2F+rHDkK3mhwyzDsN7RjOT1WyIoIJEwZMbhCD0ZFruTZoTj6Sr9Ze15U9xlKgzLfoJa179pPryJKx3ehggDiJFMD3vLrwMiBwKnOpPmHmhokVDB6gj2DUeHe7OnMX0gdFUNjwRdNaSnZYDyYsrsRw4QV7o2o0bY0JiFMCLpC1NSsHOuch/KVkfkJRGfrnFUkyW+tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL3PR12MB6473.namprd12.prod.outlook.com (2603:10b6:208:3b9::16)
 by DS0PR12MB7948.namprd12.prod.outlook.com (2603:10b6:8:152::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 15:23:01 +0000
Received: from BL3PR12MB6473.namprd12.prod.outlook.com
 ([fe80::778:72e1:e792:df81]) by BL3PR12MB6473.namprd12.prod.outlook.com
 ([fe80::778:72e1:e792:df81%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 15:23:01 +0000
Message-ID: <22927f31-0733-4909-9794-b3db9e2fe912@nvidia.com>
Date: Sun, 29 Nov 2026 17:22:57 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-rc] RDMA/mlx5: Don't WARN on a user iova that can't
 be mapped
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yishai Hadas <yishaih@nvidia.com>
References: <20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com>
 <20261129141957.GN774860@unreal>
Content-Language: en-US
From: Edward Srouji <edwards@nvidia.com>
In-Reply-To: <20261129141957.GN774860@unreal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To BL3PR12MB6473.namprd12.prod.outlook.com
 (2603:10b6:208:3b9::16)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL3PR12MB6473:EE_|DS0PR12MB7948:EE_
X-MS-Office365-Filtering-Correlation-Id: a229e29d-68b0-4810-1f1b-08df4e2ca7e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	FNDFcgwEpz9oxM5QrRHvWH6PSc1IWm7N0bOMmONxvJ+r5BTbwsGSdvXwh49V9Wcja57oxBOwsi/D1eOpM38uKlYTp5uTU70PZ1oE5XY05hWGSNw9ZGinXwmjVCUWWaQvG8Ag5yp2oZ3YcJf2rpjqPouZ7LHZHH1pA0TmNG6t7Y7ryGNZBYKe0bNLnEtZFieMaT+EdQ0y9h+m+keBD0BejSK2ZfhXTMinl3XrGKff5NWczqfvqnYEAmcq1D3E3MdLGj3O+p4mPKObRsTTUNWezIYyZBC3lZ7NcRlLMbQBb7uLys3GWQzI6IAK6YOGrCUDWnSSJVcL/XWHzibXU457SmvUwRhSr6zuEWLEMQG86lCjQNe7ukmNyDyUvamQ/hKSStpL/dq5yQ/YkmnWu7B5oBW5yEhoumfLesVhWekPpiCYJhMBAiUOdAOO0Oe3dWPlNNK/Wp0OV1lF7mjZPYzf3xRSkLGQ2CVMr9BWUIwLBAF0KP8xOUao4V7YxG/JCgQdemUajtyQ4XK1OTNvemWyU04d/OFFCv/8yAVH6lNkyyySbip3MQhW23nX2ob8pCGieftPCGdqj6UfJEhpHIa/utgifDhDAOezv8LZMt17YtnuV0GL8ejdvk7Krh2RcidgZ8o6BS0/Dprqf2srHyY741UkDuUTffwBlIIL1PsL4Ig=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL3PR12MB6473.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VndmQkJBd0RJVHpaUEtSeDE0bkRrQTFsb1N6RTRDYWZKZG5Fa3gyZFJ0MmxR?=
 =?utf-8?B?SVVSYzBjQklIRk56V2t2UXhsQU1JaXV5aVVQUzZkaFB4VERPUXJLQXlUa1kx?=
 =?utf-8?B?RTBKbGc4T0xpdituWFdDa0NiR2JHcE5XRElYR3JEYVRKY3dYc2pTa3JtSk1Z?=
 =?utf-8?B?V3JMM0dncUtpZWdGdXVlclpuSmQydTU1blBOWU14Y3VJQlg4TUdEeVNocmVY?=
 =?utf-8?B?WjE0NTREaXQweUp6TVN5azIvOXdpNTQxcjV0T3NlRS9DSkZqTXdIaGhKQkRz?=
 =?utf-8?B?QXlkak05NGE3ZUFQZnpEK2ZRWnp6dUFlVWNZNUpqRmdqenZJYWpYRUhBVkNC?=
 =?utf-8?B?Q08xL0VYdnBid3Z4Uk45K2Q0c09iNWd6RS95S0wzYzg4bjl0MG9FQzdmRDhB?=
 =?utf-8?B?WEFvbGRsUm9qYXU1YjdvcUhwbjZOcnlReEJPeFplOE5xWmFQY2d5TlExb3Z1?=
 =?utf-8?B?ZUpxNXpZSjc5bEtST09LSVZuV2dWSVZhZ1VBZUw0MFNFbE45Ty9ENTZFRW0y?=
 =?utf-8?B?QWpYMzkxYUlZSGhuS3hMNjFJaEhhRDMwbm4xTXljeEhPNkJ5ZmNoUmVXZGs3?=
 =?utf-8?B?U3FBUmViUHVGVmkrUWt0dWFabTZUcUtnUkgzYzd5clBMbU91TTZNR2MyT0xl?=
 =?utf-8?B?KzN4QkNGei9aU0VmbUg4OUVmZ3dtRkRPTW5XMlI2Rk82S2habHQzbE5OUEdx?=
 =?utf-8?B?WE8yUms3N0Zsa1k5RjRuUUF6UDJFcHF5NDByeDBpUnJONVZHVzhiakowNSs0?=
 =?utf-8?B?Y0Z3eU8vWFJiNllFWHZzS2lnQzFvaXBTRTFjQXFOaVJHd0lxL3VPMDd3c3lp?=
 =?utf-8?B?VWRObzRCaVJKQVBwSUJLc3lPamYwRWhRdTJWTDlIVkpjRWVFQXVZL2lkTisv?=
 =?utf-8?B?a3lYRDUzQUVnbFdPQlZ0R0xNNHFrdi9COCtrMWQ3Q0Z6VDdUbjdxaytNUmRx?=
 =?utf-8?B?blJmNmZpRXdkMDhXT1JReEs5d1VzaHhrSlZhVzlXTE9UVWd3YnZqNkdMcjlH?=
 =?utf-8?B?TWx5TEpaYUUvdjNlVXNWVStGdlZJcHk1SXBUNHNYVXhsZGQydTcycFdVSFJP?=
 =?utf-8?B?Wjk4c25seGxuU2ozWU5tV25aYXpiNXdNRXI0TlQyR3ZzMG9aQ0pYUWJQSzB4?=
 =?utf-8?B?eDVsSUNRdWRUeWNvaEl4VlQ4UXhrejlJSmJqSnYyNE1MNW04VG55cm1IblJZ?=
 =?utf-8?B?ZzM5NUxqVzBTb0RvcjJ3RjBMOUhPdElmWE5xRXVTRXRRS1RPZ3d4OFcvUDBi?=
 =?utf-8?B?YWYxaVdYcHBSK0FjYzIwb0Rua1VldVRKNzNOSEE3SEZ6Y3ZIWHhNREF1SUF1?=
 =?utf-8?B?UExsUnlKVVdZQjJZS29TWlNWcU9ZTDMxblFvSGpzRUhKWkduOGx6YWVVdFhV?=
 =?utf-8?B?aWFiL1hucUxkNVdMOHhVdUdrNHZ5ejN0YytkMHp3M1Y2WllTWWpEMks4MVRu?=
 =?utf-8?B?QUNPcHkvUFVmc1BhbmZxeVZkS09WSDBRWUt1ZXNCMnRrWUs5aThtVlFaSXlB?=
 =?utf-8?B?MXZlUk5WdVFWWENsNjhHWTBnMnpYMHdGbGRzMkUxM1pCN3AzR1FNQ3NNUVlW?=
 =?utf-8?B?L0lIQU9vSWZpcDYwK2FwYUNjdVZOUnY5ZUl2bzd0YWFGUGR3ZTV3VW55R0hJ?=
 =?utf-8?B?UjBqOVNDeWFTYjJ6SGZBTkcrZC9QQXBQd3ErdlFzK0hicU9UUGo5Y2FhckI5?=
 =?utf-8?B?enUydVZSS0xXcGpQYm1wcnlaVkFWWUVQOElKYWgzRDlBb0tUa0ZqOTJ4YjZ0?=
 =?utf-8?B?YWN5bmNLVHRuLzgxMnlYSmdXSVcvR0VZejF6ZkZGNHdDZkQwWjFaZ1FSeVhD?=
 =?utf-8?B?aGZjR2Yrcmk5OXp3aERIbUhNNEFDTW8xTVM3bzQ1Q2QwU3dNVklacGFKVC90?=
 =?utf-8?B?MllFa2RVT0JoYUVpeVpieGFnSWJ2ek52a2xESndyMXI2dW81U1paLzNVeVI1?=
 =?utf-8?B?Z1hKYlB5a2x5WVBQSTRQY2drM2hpZjA5TnNSSFczdzJ5NmxxME42emErT3NE?=
 =?utf-8?B?dVBNNWVkU1dyb0ZzeTJHMXk0MDVkNWFzVE5YQzdySFNvYWZxV25jM2toSC9X?=
 =?utf-8?B?cHRjNTFxa2FFTk1vZVN5c1RJUWxHMWJmWmVuWDlXYXlhUitrWlVURUJ3VmFO?=
 =?utf-8?B?UDhvU2lEaSs3UnlWY3FMTGFWMlQvdElkamQyVWxDd0hUdi9SZENDc3RXSU9q?=
 =?utf-8?B?c0VUQlpubU90MmQvTWhZZXFKVGJWdGR5NUlaOXYyOUhnOHNXcHNjRTdCZ2hx?=
 =?utf-8?B?eDlUazFabGcvU3l2b3pibzNtODN5b2dYaFVZbFRaNjN0TXhvM3ZaV0pQRHJR?=
 =?utf-8?B?VWZ4TFRoeDQyK0J3YmZweEtoWXA2aWwvbDlFbFlJNW9mS01RZ2V0Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a229e29d-68b0-4810-1f1b-08df4e2ca7e5
X-MS-Exchange-CrossTenant-AuthSource: BL3PR12MB6473.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:23:01.4529
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6GkenNYWqujRRfyRAIE0Ub/1J4cGcxurSplmPJHZvDURahXhdeLYAJtHgL7Q4IpfdQuB5KY5FbmV08LiltgJOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7948



On 11/29/2026 4:19 PM, Leon Romanovsky wrote:
> External email: Use caution opening links or attachments
> 
> 
> On Sun, Nov 29, 2026 at 01:54:13PM +0200, Edward Srouji wrote:
>> From: Yishai Hadas <yishaih@nvidia.com>
>>
>> alloc_cacheable_mr() and can_use_umr_rereg_pas() warn when no page size
>> fits the MR. The WARNs rely on ib_umem_find_best_pgsz() never returning
>> 0 for drivers that support PAGE_SIZE, as its kdoc promises.
>>
>> commit 09ea6837a043 ("RDMA/umem: Be careful about boundary
>> conditions in ib_umem_find_best_pgsz()") broke that promise, the
>> function now returns 0 when iova + length overflows. The iova is
>> provided by the user on MR registration and rereg, so any user can
>> trigger the WARN and panic a system running with panic_on_warn.
>>
>> Drop the WARN in both places, and handle it as any other bad input.
>>
>> Fixes: 09ea6837a043 ("RDMA/umem: Be careful about boundary conditions in ib_umem_find_best_pgsz()")
>> Signed-off-by: Yishai Hadas <yishaih@nvidia.com>
>> Signed-off-by: Edward Srouji <edwards@nvidia.com>
>> ---
>>   drivers/infiniband/hw/mlx5/mr.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> This does not apply. Please don't send multiple patch series in parallel unless
> each series can be applied independently.

I'm aware of it, and was tracking the SD-prep[1] series, I was planning 
to rebase other series/patches accordingly whichever is first accepted.
Since SD-prep series touches many major mlx5_ib files, it would have 
blocked a lot of mlx5 patches if I've waited on it.

This patch applies cleanly on wip/leon-for-rc though, and trivially 
conflicts with *-for-next.
Do you want me to rebase on *-for-next and sent it as rdma-next?

[1] 
https://lore.kernel.org/linux-rdma/179595548593.1476292.12697977062439372489.b4-ty@kernel.org/ 


> 
> Thanks

