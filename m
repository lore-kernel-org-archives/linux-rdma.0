Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773677;
	b=u/UpzqLMEAMGca4iGsn4vZnbkkIyzFyAg38vPo5LkYKRJEBoQvz0h2qByqQ7awZFZgAg
	 N1SI8BDWpiO+SrL9CFvOlG3VTQUv/RzUOobbi6pZfMc4K9jw4M69ih7K3lRTYzabXBv7y
	 rK7s3TQS0x5cneuShQgcXiDsXe07I/02gadilOSAT6PUYLsWbnwur/omZdM5Kz3VIsnfx
	 0DdT9TMd0Wwuqpu2jm6C8sH7P2K7h99Kx13Xx+Wp5VALCpxfFqzsoP24rkfQBWvi/1prY
	 RodSkeVp4/k9CJ2WZEhqXVYIqbzpv2hQaxn9AA4FOi0ndL00lJcYmmaKumVk7d4QwEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773677;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fIk/Z+gylzXQd2qks5clfFGPOIOK5Mzc/69GKDmdlhw=;
	b=DFeR7q6xyAprauzP8bSRdlUSl4kBZSJqGj/gEVMkybhIKElnUk5FDMH2UZ/40i4q3Qoy
	 rGOm6BEotEYMFv8AXSxSRFX8Tp2kHH3INElDiNDDeoud0cKvKiMzS2TUWOf6KGoUXiUdq
	 Nw6yY1jgemWEzGyScffO+XxEdSh5F//HAtjF13tQixsJJCaihSQ8Z+eT3ldhKajLREJnO
	 FXBVbc3hDAwDTiz1eRgn+i2zaLrX/S5RVPSlUJ6Rog6BbTkwEWWKMoFlXvrqFGJiyn6mT
	 wXZS460K1P5wa5b91gbqPDWlujCIH90cywgqufB0fGTMziWtIhSMfpa5VCo5+xrnefQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gw1XjhMi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.58
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010058.outbound.protection.outlook.com [52.101.56.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464C7606A68C
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 23:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464C7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gw1XjhMi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TaTcCxS9FPpuS+Bst2G6TeH89J22l3Vlba/qgNI3x0SzdMhhI1s73HoAKUCIHazftpJ5K7oIfeS8tv8vcdQVNhTrTSyrcG0Gk9UjAd4eN2r0aPoHYW+maqno4N8j86yW5A6D18lOrvOzlHqYhNUFXjqOgvXIfyNJb+7nADIlGpZnOCurpqmHjD+ujq0lhk06OzTh/4zm4JFNYfS7bQFaUNXcG2zbIrZLLLuwsYrB+xNsp0t+LZfAMDOYJS0IJ8RHhD8s8Rfbtc+99vNoICXdZHRhfuk0uU3J4oG8vx5URlxvkkC1py41CWqIhjtV2DlJIZOvnpvEJVtL/IXNExZU8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fIk/Z+gylzXQd2qks5clfFGPOIOK5Mzc/69GKDmdlhw=;
 b=fcXwXsZz2nMYFDSiU8KLRCc0Y3SsPNCd0tLFUhzN4b5pRWDpdoo7OofN6NGTDblSJYSZUDKRR5eaa8o6eLo6GF9SLuQpKnuTk3IDsQYC2/oxidXmNpqdUuIYKaboDSG12Bi3cntm8XQ/09kQw/zLBqjiZP/LK9lTQyOlAHIRaDW3I7gXixGR6O1GsyIO7LWfqhaYWWN1TDWb03camcilBImgpU3bT5fAmAdU2Vkl4NjoI0bPzzX+VXyHtZj1zQswvJ07Vf8cIFumGJp3QISwWWRkK4PsI9ndFwd9a66mp8TOO5vfMIUEwr1cg67iivFzDTwb76Oz5oMPbC5Ock32dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fIk/Z+gylzXQd2qks5clfFGPOIOK5Mzc/69GKDmdlhw=;
 b=Gw1XjhMijUVRCSFiNhMapZTRg4W7csNNcjf5rqHvvlmfy2EHjrNlvMad+GCAmib0UrqZnYWVGmdn2jiMaf+7/8oT3V9cwLsKlwhkXVD+CH0ph4oqNrfT+QGkVzOWc25F06EgXxnp/8QThJGwyNcimqE1CT9Hv9ewyT5vIBJKh3rrWhuGBiVKqLjixAtgrh/kG4no2gET+rcRS33LckXs19biF5iWjbYGvkwGBho2sCYqi5NsTJrh8H46g/hIccnYDbWdszctN7OSPMx29yCjNlG8ep1oiEyMth+1lZZMkJ2uhMC+L5yHQoUAUblw/uKOb3PdyzzoZyyEGOYQw2rB6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB8417.namprd12.prod.outlook.com
 (2603:10b6:8:eb::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 23:47:53 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 23:47:53 +0000
Date: Tue, 8 Dec 2026 19:47:52 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Serhat Kumral <serhatkumral1@gmail.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	linux-rdma@vger.kernel.org, Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH] RDMA/irdma: Clean up resources on cleanup_wq allocation
 failure
Message-ID: <20261208234752.GB1253517@nvidia.com>
References: <20261205134700.13799-1-serhatkumral1@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205134700.13799-1-serhatkumral1@gmail.com>
X-ClientProxiedBy: YT4PR01CA0212.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::10) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB8417:EE_
X-MS-Office365-Filtering-Correlation-Id: 810c97a9-3651-4557-d44b-08df5585acef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|5023799004|6133799003|261021123027099003|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UGwmzBPZi1PVeZ6XhIyivntu6PEyLhZJktZngdexqPnoCEMP9HR27jSSos9/5puAhyA/M6pDcJZGNz2xnuW03PDUNGFcANx9N7vDhFbpdm9IRng5fm/4KLbdtf/+Q3EdoIZiY0pV3xhsisqb9gOynF5PQFmp3bFgETaBRxuujgbdMFIyS0hDwpBdUhAGQgpsNJ0apcOvRAEOgw+pu5mtkc8ZKXV9JviDlJBrHQwGqlqDCgbp6vnDi4hAc45rgNbg7txszk4wvojWWO/qRcONbBEz6ugcRURAhG538X6rX09+TRufi3hxWpY0m8Kn58qLJDG3Fr6/Qu/w0Q/Pe2BH9NSQsLJNUzpIbArB4vqWt9s0YhaqO5dMBEIYseEJ2ZMzDIpe1XfYS4yCQcv8m3PE/JIIgnl49Tg5vp8AbrzKrRBtXW0zxW7oAaQopWDwsVvbK3Z90EfrCON1m29LuoaE8503fPk0fetExnz5klUrpO7H8SK86G4kBffH7P7AcZxJULuboIgcRkr3+xM7dGJN0ZqP/S5WyODxEdgNG0MgGRwVsl0KYbqe33Vb6LvSb8PBXu9bY+L/8z1zFby6chz87e3t/NcyEwayEVh3CMw9n1Z41brkX4/o5XfOybJ9F51M+dp4T0LJQamgLIogkPtKU167uGVMxH246HrW0qgJccU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(5023799004)(6133799003)(261021123027099003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UL8YHLsvoNPrLDH8V3QvuXGS1kEKOBEN65NIyyyxnZNWHca7r+Ta9Z09yBn0?=
 =?us-ascii?Q?hs7eKK2j+ReKxhlWz0YldBKvORS0iTempduu6naLrqcMW6Sc2ZOy5LKCqMiO?=
 =?us-ascii?Q?1CF9oAbNza9lnbT3vLKz/8YCjMUGJ6h3N0hiwR1hdoca16ycfI/VUGHT+Oqy?=
 =?us-ascii?Q?i7BpQAxoKIUldEiGNFLDHUqS+ELzN7JOh/f9apWhCxO0xVCzicRy5KhEwwCG?=
 =?us-ascii?Q?ej4cnaraQVK9i15eIG3OORllcvJU3O0SIgfqyA0wGnCJjlx6YywkgeHU9tmK?=
 =?us-ascii?Q?qbDn+Pp6jG1zvsXqwg0KGEwyqi1EEcNwe5bbWCowCK4j+NxGy2zDyxuW2Xgh?=
 =?us-ascii?Q?qP0yyZjL4YdFDRtLAbYrJZRQfMJQKZ7hGYzcsTLCpkUni/1/Puo9RkupuuYb?=
 =?us-ascii?Q?wSbW+/fGie4j0TXlAQJlaoFtgmW508amcFnR3YXKuLTqb9ePtbz2Ne1RpHDE?=
 =?us-ascii?Q?OMesXNqrUK2VH6ZzAi3cS43gICdAnTGKw6u/Zwm54NOF/T5oOUa1dtw43fGw?=
 =?us-ascii?Q?iMOn26BzW0LBXphvw768FA8drTW3O+KCGcM8knblM291aeiPfzFpg1LL5zbw?=
 =?us-ascii?Q?gHnMmJ5+Uo/w3TMZNc6/rlNksKn+lKCxOsOXpmJ2agzvY3zKIuT3r1SaPUji?=
 =?us-ascii?Q?tLEGpfl1bFjhAKQHa+10HmULH7rrVHFoj2GDLGhO+iUs6yWzVKnXYAPajTLb?=
 =?us-ascii?Q?8bgmB70fAn/3WomYcEn7KFKt65O7CFhHFpjRE/USwXNXfDp9bDqFdDSyXm0Q?=
 =?us-ascii?Q?HfbiHDpWdfV6QwlbJiT6Oo3F58sTunw6CT5WjiXb84SNAhv6XkQ4IXyvTLDI?=
 =?us-ascii?Q?WbEYPnQvIBBLLL5qtwELPoAvZXUEGELHrMQG7gT3AK7I8mzJbAb8+2SJy6y5?=
 =?us-ascii?Q?Nu8PRitrtoVgbzpdImLfwa85Gce5SkgPhgS+MerSUCa3M/rBT2I9Umesx4Pe?=
 =?us-ascii?Q?SgLXf1N9aWu4trIY9kyDe+Tk/UhQszzxvSC/41DUas5p79iCZ5hoBKqRlpoy?=
 =?us-ascii?Q?NBLZhBBcDdQ88ZGnHV4UO2FX6L0awvs9vW9gtAwEqsCgZvcfbJyg8iT9aPXs?=
 =?us-ascii?Q?hG48SDq27PPRNAfmNqJuULHvlFLpqIxqJOjXyzq4omfzxeK1KWFiMh5ZToSt?=
 =?us-ascii?Q?xYMo6+qMKM2ZF0EV9bmIvzurlSEYiHnLvZYWW1Zm+WmStiwPX6TAJBq6Uh6S?=
 =?us-ascii?Q?tR5X6gqqrBSZuNWQTbnm8FuKAF50Vf5C4nrhC73QWSX6EDpyNTKRbQejVaKf?=
 =?us-ascii?Q?MDA3B8zbrc8T3Q0Kjyifh8yHOMJdAHFB5Yvv52mOt+KJrEJsfRr/QLN5P3D/?=
 =?us-ascii?Q?L/JzEG9JqnLfCetIvWQQUERGQ7u5PusV9XrVt6eVLH6YpvZ27vcIy540hJSQ?=
 =?us-ascii?Q?GqsbVzjcxKODP50fMKzIecU04q8F2vnu79oRVpxgNvj5PTNSRMmXeSCiA47a?=
 =?us-ascii?Q?OI5j1JZ4PAzgIPhKLJkdHSi7P5uv1+akTSYKFDQHZMbwza5cTxVmaWZt7Fmu?=
 =?us-ascii?Q?wN/EjPbbB4yi3TPgA9Ps+qIAOVephtFSR3qY1Ook0h6AA1OJFOi5ZTr7x/Fq?=
 =?us-ascii?Q?B49RHqMa95DxJ/prhqkw4XOotLbgX0rryPYPMIRtdEnPc6LLgWOcgmN605+B?=
 =?us-ascii?Q?CzYZGnENCjX5pnQ/eeITCJlfiDrOVcyj1GJ4gZRpAf1jkVwNy1RkgDKAL26C?=
 =?us-ascii?Q?xvZITgoGWrVnbFfxHhbFKY9+0/HiG1MhwtCTimB0jSFn8aDW?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 810c97a9-3651-4557-d44b-08df5585acef
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:47:53.1254
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RltqYZXFHTycen4Ah6woZqFICg74NpLNZqzkzA+QEzjd6r3Y3BtDAXkXxkkB5NFf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8417

On Sat, Dec 05, 2026 at 04:47:00PM +0300, Serhat Kumral wrote:
> In irdma_rt_init_hw(), all error paths inside the do { ... } while (0)
> block break out to invoke irdma_rt_deinit_hw(), except the
> alloc_workqueue() failure for iwdev->cleanup_wq, which returns -ENOMEM
> directly. This skips cleaning up previously initialized resources
> and callers do not call irdma_rt_deinit_hw() when irdma_rt_init_hw() fails.
> 
> Set status to -ENOMEM and break out of the block so
> irdma_rt_deinit_hw() runs properly on failure.
> 
> Fixes: 44d9e52977a1 ("RDMA/irdma: Implement device initialization definitions")
> Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
> Reviewed-by: Jacob Moroni <jmoroni@google.com>
> ---
>  drivers/infiniband/hw/irdma/hw.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Applied to for-next, thanks

Jason
