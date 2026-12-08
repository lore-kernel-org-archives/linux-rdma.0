Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773699;
	b=UJlxVDMMUM6UgCDDqJ7feK5daVx6FP4rZDnrpFJtw7dlbmT46GcTcAqkNyxk+wM7cdKK
	 1USgRMJt13sgYWvvz+zna7rs4Hr5ucN8r2niIH+UgyO56Gde0cKkxCLBBfx8cIVyDIPdW
	 SbQf818oKYp2orJvisvNtQyzF41SoLwV45OokhugkRvr4w/SXpyiPpCobZpXbNuZAVuu2
	 96SWgGDMR/K6TUsm9xmAF0fhnevssp4iym/hHp2Tv10uMZyxuo7gCJ3j1qKgicCoD2Yhm
	 uNCqz/YJvarh6zuQjC31Rbz3Fuui9CLNJ+snT3T0kTF0j6VWmdP4OjmbEXCpLrRTaRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773699;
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
	bh=gX+qbViGp6wbhXOWuk0MpGvhiCA224LHw8pfk9xZJcA=;
	b=sHNX3G3JU9e7C2DVwAxAIZuRDbq0Tmy9D6Wi1NzxBlYL1zZGV2MN29ERlZC36Fy0cn/M
	 zvsNkdl13WHOiJBlhodgP/IRw7JlRnULJ+may/vDBfRnyNCY2WNhOv7/0z1Uv+lgQQlsa
	 lmAzFHeb/h6RtZ6szBbWnWb9P4fRZ2wdGJ2Eurl43tnuJ1sro9ojZUecOxM2Y80bHN+h9
	 BFtj2YVUQ9mKrxiljdZIV1hkJg2egeWReRTVYczcItJOa9q1R29PWw2+vgsnHBysJb962
	 XW5UBVco0BlxpSHeFe/KGlNHE+kw3jK1Jcv0jSQdi1AqNmOSMFoiSrRpSqHTzrNe7Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e0j8fBRH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.17
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012017.outbound.protection.outlook.com [52.101.48.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A36D606A686;
	Tue,  8 Dec 2026 23:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A36D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e0j8fBRH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xX9yvaOpmwqet6Ao0AhofFFNJu6yx0BEeptZjUSOHrIl9DY9Uza4Yl4s9gSnogFtfHm8LkRnPxWa/O5ZaWIsP8Ca9EgyprbjFPDbnJs4oDpbcWR/0UJZ1ujepKQC1w+9H3aq/w5b/Pgc1uD1aaw12ZFNmFw4l/TMnrsRdON6A2lf1FWEvlr1SMENs09QfGmnJQxytbAxsy9TaZcrsEojJkkjYQjiOJgjqFRoZUKtu/kJ4AtQRx74LdJjWYiCn/xJETEl3cXAqsA7k6euOVnho5DO/mQ/NRZ3HzhzQKmGYO0uBYLKmJjtT3LlaREtSr/49n4Ow+ro7hbj+qVcNIZYZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gX+qbViGp6wbhXOWuk0MpGvhiCA224LHw8pfk9xZJcA=;
 b=ZILfpvO2XcAuzlDl+ITM1gngEz/sNjQsPLE4mz7pPx+q6d5AlGSTkvCOKZ3n5Cr+gQHGmWBmyhTbMS9ACYFAY5mFa1E87AtI8EdpcYBhhYe8d1pdDmY8KeAtAUM43MLZ3Iejg4zR72kRDnqDTShS5Up2jTDCpCYr25/D1KCk75y6maV7luHzIIBmo7iM9yAAqeimoa/oPM0VtTJOt65K7eVf4X2gyyI1rqoZOvm0ELvG+hTrQFlwAnWKVJvb5Wo8Mmgsi+C8JE6tN+2G+/LBS00akJzRNmlyFac3Eugbv8dgeN4HCEhjmr8M80So6rlIXOsTFvS+RMrRBM3ztHvMTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gX+qbViGp6wbhXOWuk0MpGvhiCA224LHw8pfk9xZJcA=;
 b=e0j8fBRH2Bz5x4myVc2a5KNo2v+Ufxtxw/1TcBHVd5/5OBK8yfa+lp1n0yF5SRn5cc4Lb3y7cYdISLelHcm7pVPp/3z/pObljYibKmsAHBXmgxKhujL/MY7VeRPgrWtTeUmQ92Mu8IKggfr2CedlNL24bw7C1pVCp3lzH2MXOFsp57/SGcdvsLgCrocukRw4jq48apAf85iNA1mHJ/EfLRVcqGkA6CvLIOI/2G8vFWEuJ/lNox6WGKTK/jqT2XVlTD88/vnkMkcHrxQx58tW6qdhDCzWRHzkXx1E188ze9RPCtueaBKkGJKAVm5wToOZpVpEuD7mroKeAnltGV633g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 23:48:16 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 23:48:15 +0000
Date: Tue, 8 Dec 2026 19:48:14 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Bernard Metzler <bernard.metzler@linux.dev>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-next v3] RDMA/siw: Fix overflow in inline SGE length
 check
Message-ID: <20261208234814.GC1253517@nvidia.com>
References: <20261205233234.56335-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205233234.56335-1-bugs@stellman-greene.com>
X-ClientProxiedBy: YT4PR01CA0104.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::9) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA3PR12MB246477:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e2c77a6-6012-4e15-0dee-08df5585ba75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|260925022911599003|261022105027099003|260925021311599003|260925021911599003|56012099006|261026140227099003|261026121527099003|261028144727099003|261026135527099003|261022075727099003|261022113327099003|261026130827099003|261022115727099003|261021123027099003|261021130227099003|261021121427099003|261021135927099003|261021133027099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	VKzqPx6GwbsNKDHmW1VJioZx/NqWtPmeJGJkcSo9K9uNbRSK/9UsguKjC0sZngQFxbrm+/ieQH3p7tSYA+l/bDAjsoserhB8t83m9u63yjNZRjnqDgZkzT9FhIjHhajUiOeIBF4zjPtgSH6ub5/Aw1TKkDXJ7BoFu3Nsm+gq52PiPBNIuaaNRG3gZUPL4ysomjipHj3/AyHl/Xy6C1XhiVUVzYy6TQ8WE996wXQ/aouOfF1iMb8Uu6oz5nyGM5dAITEMVbiM7PfbU8ImrWufKOhVfo0O0gAJb83nQO7NWH2ahk4z7xoqqNdt0uSLuguX4Uq424jcYCFFNF+3JrFsVZn7Fi9bEPJ2LKZyk6iGQYF3s7u4PJTyd29DpXeDeNeZWddtPIZuG7gs/bKzqoxBfgbJdZWgDadluhqvicv8B6ZppXjWb5K2lquNtbc5k/DMtuH+DuH9ApoNpgSMjMqdCYC9UkHUxtz2Csnznq75ZDN0mrE29RPv4vK+il4hP0lgcM+q9oCiWBlEn5Z5XVZaPJe3m55HoHALBY6enidac6Q5GLaMpVK3G2zrrsO1UYrJnP5Kb4kAVPcvDKsO00cInvhETZzqzX59+vebC4BFYutP5GWuFYGvo3eI9rzlEdBYzBJyKI7s6Lb+dKr1KAXaJCYhf3jfbaP2Y0Von9BGJtg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(260925022911599003)(261022105027099003)(260925021311599003)(260925021911599003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261026135527099003)(261022075727099003)(261022113327099003)(261026130827099003)(261022115727099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261021133027099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?I9oP5nEan2FU13wk/KbdSjjMmKaYq/5zydwMVp2zNEfWEqvZF21bUCaK/DfI?=
 =?us-ascii?Q?xubh/jz/LzMwMeX6WJy1WSjQQ5D4HShynCACXFiK3HGmK/aCDOkaCMcWz1GG?=
 =?us-ascii?Q?Rgr1ycqm/Gj/xpGufsbyICO3hHuYvX1XRgTg9bkz2+OfmQ26I9xFJAvvPVf3?=
 =?us-ascii?Q?sXBSzUr0uy3M+ijM3SYJ/oZhqaMsiWk3RioMOIhT0AP3ULafxWjGNQMixE8d?=
 =?us-ascii?Q?TvQU5GK/91D9Vya6RKUirMWL2FQtqSWvYnzfTwfLS7Q6ZC/IcmGb2jSGndVV?=
 =?us-ascii?Q?NFCi27+jBS2PAxwE4KtSZpdkg6zwQudNq/Zky773G/HSu9OyiI+O7YplAR/D?=
 =?us-ascii?Q?cV3QV1AAIVTeXO4hYa1T5zRdupLORXyHyL9g7jeDnSDsZd8NgO64ZFWc71QJ?=
 =?us-ascii?Q?irfGohhKA7lYRsXzmoCcofxvG3zXwikRprg0ayHN7gxM41fXQ/+6d1RYRXoq?=
 =?us-ascii?Q?klm0I2m6/Jl69P7jmNbSeOyB1ewNhMfJAMQUjoKNVA+x2kHJVbyoXtFCgYak?=
 =?us-ascii?Q?xn56IYzPX0P9GmEFYOgNQiwu6PrYsfPIC+pql6HD2vH/rPPD7QdyulQc9FIX?=
 =?us-ascii?Q?/zZ4sshpu4GeAUsZFhf74d4u+f+no+3a0Yz1vtseuSWa9dBkOL8wpdTwhvQ4?=
 =?us-ascii?Q?w9IhdlLHFM57AG+IY7GbmXxO4KwbC+euIFAFFFsOvLbl2YRDfmC2/PyZKhLE?=
 =?us-ascii?Q?Tv2IZwpaPnA6z8R5qtMa9Bk5paHxgkXGROwA0XDC3bZHGUYPzqGvIIUy6gwZ?=
 =?us-ascii?Q?n+bE6Y+kq/MV+elFwvPijx+sl3tXZ3MV22UyIWWvz7Bbqc3Upgxzd8OIRRs2?=
 =?us-ascii?Q?6O219aPbPYs4bVqWW/S/BoAMOh1ELDlzKgq3uu+vcdGHOfiB0WczJ1ql1oWv?=
 =?us-ascii?Q?DEbrsV+U8GE8aRHPwn9ByrufIVFWiNR91rEehEwdXv0AXQzujH6i3L2TUbFz?=
 =?us-ascii?Q?yM2qKuEOqBOkJ5c+r4+Y2YylBLV33PVOhMUtSGG2kLxeXBdsFsR240rcQkHJ?=
 =?us-ascii?Q?xIZCQ8wfFSpQm2wHq6FgZu2IOJ8jld8OqyqkIUTP5FMKF17heBepPp5cUAQp?=
 =?us-ascii?Q?kH74BEl9kfZE3MBEuMXbbM+/O0XT3nQHj/pRKxhKdgMsvV84RCYF+nlEJUNF?=
 =?us-ascii?Q?E/TjvDhDtJFuig3l3diQablFeJa9npnKhrljv+iStAtij2wRXZ+T7S8Msvnj?=
 =?us-ascii?Q?Y3xIX1fSJJhc+yFhdqryuRPRowhJ5gr6PleQGhHCuFxsdm8AG0EIOEGKHcxn?=
 =?us-ascii?Q?UpkbYQ4Pgf16MGOKjpkfUsy9h/pr9s3hrBIJXR5RKiWi7n9tBX2BIMcE7TWZ?=
 =?us-ascii?Q?kSUDArOaT5Vkff/zm0kE89nQAn2QJt+r3RdYBOOoJ7MPU2hfC5GZuGlo1Jlf?=
 =?us-ascii?Q?EUJ6Q4vCf7PYm0xHP47GrjkKbh9TSqH+gAmVQT3KFMd5CuWBk6LVg5A5YfCk?=
 =?us-ascii?Q?xd3ArI8s8kKhVh1JJJncWMrmDXXbhF/6XbJf6g7h119ZrsmGqxs7rl1euc2Q?=
 =?us-ascii?Q?yEiQ/FERvS/4xIcyKkemeqnY6VAoEY8mzhXIIi9xbWArtSHxugcc0tK1hMdt?=
 =?us-ascii?Q?V6rVBr393xV7MP4gPaN8aGjSMjSzNX6Y1ca6FSzwQP7SZpgunkZfi/t2s/Fw?=
 =?us-ascii?Q?6cB0zjHQLU7/zenrkQXYpOVgQjQvoa7xIjmZsn3poth2vTzOfF5BsdKKzMiK?=
 =?us-ascii?Q?nHNvA1Dg/HN7Fh/9SBHSoAVceYRSKlPTIEDbEkf9Bbzz/J1R?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e2c77a6-6012-4e15-0dee-08df5585ba75
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:48:15.8039
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eozCHfkh4kkemaQ+Wo+BcpewMEzROpMJXgh6eHWGTAjYVUdcV2rX+jikfgezvpel
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB246477

On Sat, Dec 05, 2026 at 06:32:34PM -0500, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> siw_copy_inline_sgl() adds each u32 SGE length to the int running total
> 'bytes' before checking the total against SIW_MAX_INLINE, so lengths that
> add up to 2^32 or more can wrap the total to a small value, and memcpy()
> then copies the full SGE length into the inline area of the send queue
> entry. With inline SGE lengths of 16 and 0xfffffff8 from a kernel
> caller, siw_post_send() returns 0 and KASAN reports:
> 
> [   45.087395] ==================================================================
> [   45.087402] BUG: KASAN: vmalloc-out-of-bounds in siw_copy_inline_sgl.isra.0+0xdc/0x1e0
> [   45.087432] Write of size 4294967288 at addr ffff800080069038 by task insmod/418
> 
> [   45.087439] CPU: 4 UID: 0 PID: 418 Comm: insmod Tainted: G           O        7.4.0-rc5 #1 PREEMPT(full)
> [   45.087442] Tainted: [O]=OOT_MODULE
> [   45.087443] Hardware name: linux,dummy-virt (DT)
> [   45.087445] Call trace:
> [   45.087449]  show_stack+0x18/0x24 (C)
> [   45.087458]  dump_stack_lvl+0x60/0x80
> [   45.087461]  print_report+0x17c/0x4d8
> [   45.087464]  kasan_report+0xbc/0x124
> [   45.087473]  kasan_check_range+0x100/0x1a8
> [   45.087475]  __asan_memcpy+0x54/0xa0
> [   45.087477]  siw_copy_inline_sgl.isra.0+0xdc/0x1e0
> [   45.087480]  siw_post_send+0x8cc/0x1900
> [   45.087483]  siw050_init+0x2a0/0x1000 [siw050_kclient]
> [   45.087487]  do_one_initcall+0xd0/0x320
> [   45.087490]  do_init_module+0x22c/0x6d0
> [   45.087495]  load_module+0x3ac4/0x4dec
> [   45.087496]  init_module_from_file+0x164/0x180
> [   45.087498]  __arm64_sys_finit_module+0x334/0x740
> [   45.087500]  invoke_syscall+0x74/0x2c0
> [   45.087505]  el0_svc_common.constprop.0+0xac/0x230
> [   45.087507]  do_el0_svc+0x40/0x58
> [   45.087509]  el0_svc+0x38/0xa0
> [   45.087522]  el0t_64_sync_handler+0xa0/0xe4
> [   45.087524]  el0t_64_sync+0x198/0x19c
> 
> [   45.087527] The buggy address belongs to a 1-page vmalloc region starting at 0xffff800080069000 allocated at vcalloc_noprof+0x20/0x40
> [   45.087539] The buggy address belongs to the physical page:
> [   45.087541] page: refcount:1 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1270e8
> [   45.087545] flags: 0xbfffe0000000000(node=0|zone=2|lastcpupid=0x1ffff)
> [   45.087549] raw: 0bfffe0000000000 0000000000000000 dead000000000122 0000000000000000
> [   45.087550] raw: 0000000000000000 0000000000000000 00000001ffffffff 0000000000000000
> [   45.087551] page dumped because: kasan: bad access detected
> 
> [   45.087552] Memory state around the buggy address:
> [   45.087553]  ffff800080069280: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   45.087554]  ffff800080069300: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
> [   45.087555] >ffff800080069380: 00 00 00 00 00 00 00 00 f8 f8 f8 f8 f8 f8 f8 f8
> [   45.087555]                                            ^
> [   45.087556]  ffff800080069400: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
> [   45.087559]  ffff800080069480: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
> [   45.087560] ==================================================================
> 
> Make the running total a u64 so it can't wrap; such a work request now
> fails with -EINVAL instead of being posted.
> 
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
> OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.
> 
> Fixes: 303ae1cdfdf7 ("rdma/siw: application interface")
> Suggested-by: Bernard Metzler <bernard.metzler@linux.dev>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> Acked-by: Bernard Metzler <bernard.metzler@linux.dev>
> ---
> 
>  drivers/infiniband/sw/siw/siw_verbs.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)

Applied to for-next, thanks

Jason
