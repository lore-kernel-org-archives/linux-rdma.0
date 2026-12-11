Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977023;
	b=0QrH6r1Ta6bfRAVwgJWUBtXtiFWcFdF+vVBghuktmArsR4Q85Fr345IalNxoqxhqpKSQ
	 U0TOW1T595pbVbTzS/KEFrto4rLyMSYjrtc9iT6KxchPQWj9SiJKupxTYYwk9LBz1X7y4
	 jZpSPB2mrsO16W4oO85rRHuMzl7m2i8dBIGNsp48XclBKenOzUXhd9hFAkmZ4is2Hgcbk
	 jyV1dytCZ1po5vQC8Q+UYaQmAT2zUv9qioGNv3XOBSP2mMBrqzVOAjAOqGba/r8+cX4df
	 IyZXmmemhDjB2uy43PPk+/U4KNrVaE9/XvztuYFgJkhZXPUwTIItkwQJ4gyaFHYhfcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977023;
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
	bh=sk7iE02mMQo9G1puoHCBG8tO0VdhAAcq8OiqhMvSu50=;
	b=RaKCoRT1QozUdH2L9sR1MxBv0rbqaOWgjsqum3juwAXzJ6oDMGFP5oLa60yiwL5QyISs
	 enn+D075kVwGegyy5EE9WMcfwUFAzRILjPZGIz60Iu3c0ZpDjc5ikCtu1f0V/DAPQhSPV
	 O9xNeyXd6SYqbVHBAnWwokmKVdPtgAXCYwuwWrF/+OtY8lCgHidgwJGusFoYoFlr6xpMN
	 SPJGRgeUT85jOQOEWB2q1KxGn44raTa8cDgGPY/P5INSJ7FYproVcSrIkMh9iF+vA/z1L
	 jUB8xUGb+7A7o1Hwl8npIIsVl6g/BcLuazkd4nUvtWaG6ao15VFWUMdKT0GCY8RhqRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LKSePmbQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013008.outbound.protection.outlook.com [40.93.196.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5F3606A31A;
	Fri, 11 Dec 2026 08:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LKSePmbQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FxnSM2QZXlDVP+M0Z7nJiXLX/ZBdGWidGuB5PjFCKBdm1IiORUgbJzcqfovGMglKb7+i2oDnfakYLnwMbSk0iMcR5pOdxMyXTMAAk4XgGnSXH82W9BV86IyP2/PyHWi6Bj/xpq9y46Kww4WIUlJUxn+gMSOg5yIBRPoVWQeu2Bfjk+cmqTot+aN84PR+Je/davpbvLdPMp0YSrvd29FT1pkfZoDioa93Glgf2zIWuyL7NYTpUmEPe30fHroxei8YJGeUKgDXxlAdZ+L3MJgKLqXvKwnoihHVsV+ULDUS37Whb8T+IEnxR1Pn2daY/AgqBHNu9Gt4vErbg7zSxCmMtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sk7iE02mMQo9G1puoHCBG8tO0VdhAAcq8OiqhMvSu50=;
 b=fLfcoJyL4HLIB0rx1pFhYkeqMQ9q2VqsAcCZzQ+P4uNtlLQK/yjU+Q4h76Yqm25cHiDeZVSarUFC/SzgCAOs7VsdahHdpK9yqrsgyRdxqHwp1h+ucmAfYEFiqPEHtI26el8MaCQiV8x9EfCkRpSiCTR0sQdz5DpF3L+KLhAkSTA7ORq34MiPKGucghhyfBc+pDQ9EelE4C9lc2Fa0HBqMt/tD9t0a/EiSg8Y11/Sff8464AjX/OeOOyk19sQeuRKRSAVNEhFDzkJiUKown4nlKJ+xN0y5YUpcYXyqH0vTlugodBUaQFEgO4O92du6xaiBbv+PcNiNyiXrsZ1D6XKaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sk7iE02mMQo9G1puoHCBG8tO0VdhAAcq8OiqhMvSu50=;
 b=LKSePmbQsc27rVc8K+jgOdQ39IXmaEQsQe9hIv6jTHzANGqJX42j4txOg9VZrXkL+m5L+oBhyFRs7iP5mM1psb6WeQWLRxjBFJJ+f9JMFU6i7dp4LDs4nWE3IP3iV0e42bVfJu+nIr4juvIeBK7BAqGHnT3X2BtI9vbPLDBkEgRyHDdJomOedu9Gpsdk7NjPzc6BrmsI10UZOZLY4tcxUKxnIv2C3rNUvrigkIUeAzlRhsbWmDjJyCuYAaRWJeYicGRnvijGMxlESB/onJla/Gz4AjcqZyYVSUHiYjP2+hgm3Pgz+XM/dX52tKtRDX9j0LIxmytNLIe3uw8uihBUWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH7PR12MB8793.namprd12.prod.outlook.com
 (2603:10b6:510:27a::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:16:53 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:16:53 +0000
Date: Fri, 11 Dec 2026 19:16:48 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
	Matthew Brost <matthew.brost@intel.com>, 
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Alex Williamson <alex@shazbot.org>, 
	Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Will Deacon <will@kernel.org>, dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, Alexey Kardashevskiy <aik@amd.com>, 
	Mina Almasry <almasrymina@google.com>, Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
	Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
	Karl Mehltretter <kmehltretter@gmail.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
Message-ID: <axuxQkH1n05FQAKJ@nvdebian.thelocal>
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
 <9ba53be0-ea58-4bba-8b1c-d9b1b508f75c@arm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9ba53be0-ea58-4bba-8b1c-d9b1b508f75c@arm.com>
X-ClientProxiedBy: SY5P282CA0111.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:20b::13) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH7PR12MB8793:EE_
X-MS-Office365-Filtering-Correlation-Id: 4794de92-650e-46e4-b6d4-08df575f1d26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|5023799004|4143699003|11063799006|22082099003|18002099003|10067099003|261021121427099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	LxClc84GDosLyUDpTf9b2ttQ/Tse/XS8OEk02rHx7shjm+8HUIbRq9rtwBKUEveilxIjZ8NljS+rAIj0p+l6oX5Ltkb60AtDz+OVcyI/PQ8QOZX1sTJRUoPh9Yki0FVJBQcd8+bGMEMHj5SQt2FCJeZKzd2N+ZiG3cY5ZJp48E3jIbsMwVRzUS6cjavHxu5QPFfS61FQv8uJ0wHFKl2Hpzo5FQbdfZ+HJRYiOTI8J1mOQS+vI0J5PJMRaZKaz6mSyglnY2GutSDyBPcOGjxZSRaNsfGGJikNsSVTqBWef+fKyGIFGKYcG3sS9m9Z5IiOrNCDy0D0Q4oqDLhSmzdkZpf8fI3NpxUJHMXZtoVQpbI+CDddwTsaaAMlikIe4YpZ3ou32qdBHzeHQjbtOwAn6j/dbM4zEDV0R+GILJiXPUgp4dPrKk48yNv+UWx8qATARe/AH8NGDkJ3s3LhOGjP5GBb7U7jTQhK0xRU/s+2VLHpYMMQaThG2YXa0nTJQL8+MYCzXlmWmeojaaM08DG3D0/yx022w9Ca0vdLg3VHO+hgWPu3kGXIpsstF8muFuF9h33rrW1zcZHVw44pyD8+SpFb6CGY5apFayh1aIbHdjqkcu7nnoc+Rs8KzbzbBh1IK4zgAVEBs6P6SDZDQP4m4u9z27nASHCi+esw6/QblgU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(5023799004)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(261021121427099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K4d1Q+vqYBNFVPAppqp/8RbpeJkd5S+R48u23xh1Nu4yzDhcJTDIng89BHA6?=
 =?us-ascii?Q?VejVmP5vLR/B9mQ39d16/BbqLTLJj4GVqXrs2ggDQy+ZxxizG1a6qycEmAsH?=
 =?us-ascii?Q?Txsk+XbsTwChlRlDmqjd8IbYlgyKwfATN9Om3qW5jrW5Bt7XGEd1bFN9Yt2T?=
 =?us-ascii?Q?HgGINI6scFKasscN+v5m42bFZH9WFA0v3db1RyFBLJmm0dVEk+3ESP4nDNX4?=
 =?us-ascii?Q?j+qVCNdzY8WEnXJJ7GoXe1B8iKF1ArR24C8Zjl3U4Efz3NdausLkCO4lxlWB?=
 =?us-ascii?Q?JAST7GpJg6CyX9WrT9OxQHFuaf0PdmMgr0E8G3Ob0KWkX7XNaGNw7eB6WXQs?=
 =?us-ascii?Q?pFXGlvb5r4W0T7RSokYulwPV+sVCGS556MocfurCWeEL4Bt+dVP/w3L3RjFk?=
 =?us-ascii?Q?Hjc5mcNNyp9RbUXtQl+MJ0WnDV+DWu50D5yllM9g8uRa6xMnmABTLpRjsiFl?=
 =?us-ascii?Q?noLvcmWfNL69tASdzrvQblbrkxxvkg/AN99N9jwyJVHWw+atzzyDF1MHwM0H?=
 =?us-ascii?Q?tmd2s8um6Q44OGKCrT3Tp4o3szrFKtV7Mf2DucRRAyrXVR1A9wQdkrRooZK8?=
 =?us-ascii?Q?0wX8sM5FiPmjMIz4fD84IaA9vYOGtcyRAvFrt0lu6UoxMbffe04g0P0m8Dno?=
 =?us-ascii?Q?NcrCeyV6v6mRlx4+20TJ4wZoQVk3j2r4tGfGs/ImZMfCL79maxViVZTg1uCx?=
 =?us-ascii?Q?Ly6ezh8yGhIN94S/xXIAwxbzhO1F3FVEJgjdbWLAOPnd87vC62dIpcUjUjno?=
 =?us-ascii?Q?dgk5YApJl2Yoj/SUAqNDt8k1cVJfjRaymqjkxW1PIiNu1R1ioMMgEE0/1q6c?=
 =?us-ascii?Q?tbUdopwOx/05ASWQc7OizmBIt1KdySk/6mhwCJSvXSaXmnWYG0ZRDkUClrUs?=
 =?us-ascii?Q?OPYFSBxyiHaQW32N9naPXBllz/uN6bsEVmpUMImbMioIgx/S4hDdI3Y0449d?=
 =?us-ascii?Q?MVNld0HF+8aFjnTRKIBHuuQImrf0fRWDO69az+UfNQF5quE2diZYFgclrDSz?=
 =?us-ascii?Q?UOKvkQCmL7g0QKUiyYXmF0BqXIQ6UPsdZGRuDfB7dI826RlWRXpvnTCsmRb3?=
 =?us-ascii?Q?mhuSXtvgxcyTy78He/JVDyqbx2ip3jVGWE+QkvRRBWtshlgimdOEPA7SYS22?=
 =?us-ascii?Q?xE7y5wBMa3sx2dtabn5xeBQQVymxTSfeFy9HAAG1ynwlNv6hucxnwuPCnzPo?=
 =?us-ascii?Q?qtH6Yq0sPU9MLOaju81PpiWlmPR6IMkinHPQAO2P1EwjoJjexTEhZGmPYRON?=
 =?us-ascii?Q?WVNdFAxf90wrNu7y8yH31ekXR83rfqJ7W591baWHGBXn1M3hXCGlxHlEU1gg?=
 =?us-ascii?Q?0qR1KToeY1yc7Nrcskaiiaj/d3UULOcVPdKdwgShu1CRkwNntUFcBQ2UE+7O?=
 =?us-ascii?Q?z4o/R57Eb0fpgyzib/OffQsjotsJUNWgKBPyjxsBi3D8MVc9Yn9DM2gyymj5?=
 =?us-ascii?Q?VQZgDtA7+j3mJhIsI32xDAPOAHQVIVvx84ZzZU/zIGM3D3mGVyT4CNFq8H1e?=
 =?us-ascii?Q?zD9nCW7oMpR/w8Vh9JjHSn6ikwD/f2VA5JKQhvNIZ07yRiu1fGDqcYQoFPXt?=
 =?us-ascii?Q?p/kDdWrhTi1QN0xpFKBeGgHcBOP4Kl4eohmYb/2JjfY/EHEJY6VZXtR0nTUj?=
 =?us-ascii?Q?/y08nzJwqAnuKGeRJUvGNqF++3XmAxTqBIJT6OXB8QznIGhBIcPuN0qfo3Ow?=
 =?us-ascii?Q?D08tgRYQX64kLAL6T8xswk6qPQYtxuJZyShKrXrUFdzsQOOJytCnd8ObiWoa?=
 =?us-ascii?Q?QXgEDQ0vxw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4794de92-650e-46e4-b6d4-08df575f1d26
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:16:53.5052
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e8yp+7IbFJ9yefkwoAT89ge4Kf91uF0nJ9b8iIPyJq72PntlJ14JQHJYxTAChFF+qBIZAFS1xrbXgmLI8JIpUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8793

On 2026-12-08 at 06:02 +1100, Robin Murphy <robin.murphy@arm.com> wrote...
> On 01/12/2026 7:06 am, Alistair Popple wrote:

[...]

> > diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
> > new file mode 100644
> > index 000000000000..53f506e0cc85
> > --- /dev/null
> > +++ b/include/linux/dma-shared-buf.h
> > @@ -0,0 +1,77 @@
> > +/* SPDX-License-Identifier: GPL-2.0-only */
> > +/*
> > + * struct dma_shared_buf. Memory described by its owner as a list of ranges, to
> > + * be mapped for whichever device needs to access it.
> > + */
> > +#ifndef _LINUX_DMA_SHARED_BUF_H
> > +#define _LINUX_DMA_SHARED_BUF_H
> > +
> > +#include <linux/dma-mapping.h>
> > +#include <linux/types.h>
> > +
> > +struct p2pdma_provider;
> > +
> > +/**
> > + * struct dma_shared_buf - Memory to be DMA mapped, as described by its owner
> > + * @provider: The P2P provider of all of @ranges when they are MMIO, NULL for
> > + *            system memory
> > + * @attrs: DMA attributes to map with, eg. DMA_ATTR_SKIP_CPU_SYNC when the
> > + *         owner looks after CPU cache synchronisation itself. DMA_ATTR_MMIO
> > + *         is added when there is a @provider.
> > + * @size: Sum of the range lengths
> > + * @nr_ranges: Number of entries in @ranges
> > + * @ranges: The ranges, in order
> > + */
> > +struct dma_shared_buf {
> > +	struct p2pdma_provider *provider;
> > +	unsigned long attrs;
> > +	size_t size;
> > +	size_t nr_ranges;
> > +	struct phys_vec ranges[] __counted_by(nr_ranges);
> > +};
> > +
> > +/**
> > + * struct dma_addr_range - A run of addresses in a device's DMA address space
> > + * @addr: Start of the run
> > + * @len: Length of the run in bytes
> > + */
> > +struct dma_addr_range {
> > +	dma_addr_t addr;
> > +	size_t len;
> > +};
> 
> We already have an identical struct dma_vec in dmaengine.h to complement
> phys_vec; I think we could justify hoisting that to types.h next to
> dma_addr_t itself to complete the symmetry.

Thanks for the pointer, I didn't know of dma_vec. I have done that for the next
version.

 - Alistair

> Thanks,
> Robin.
> 
> > +/**
> > + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> > + *                        space
> > + * @size: Sum of the range lengths
> > + * @nr_ranges: Number of entries in @ranges
> > + * @priv: For the owner of the list, which is whoever called
> > + *        dma_shared_buf_map() or built the list itself
> > + * @state: IOVA state when the list was linked into a single IOVA
> > + * @attrs: The DMA attributes the list was mapped with
> > + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> > + * @ranges: The DMA addresses covering the memory in order. For a mapped
> > + *          dma_shared_buf that is one entry per range of it, or a single
> > + *          entry when it was linked into one IOVA.
> > + *
> > + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> > + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> > + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> > + */
> > +struct dma_addr_list {
> > +	size_t size;
> > +	unsigned int nr_ranges;
> > +	void *priv;
> > +	struct dma_iova_state state;
> > +	unsigned long attrs;
> > +	bool bus_addr;
> > +	struct dma_addr_range ranges[] __counted_by(nr_ranges);
> > +};
> > +
> > +struct dma_addr_list *
> > +dma_shared_buf_map(struct device *dev, const struct dma_shared_buf *shared_buf,
> > +		   enum dma_data_direction dir);
> > +void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
> > +			  enum dma_data_direction dir);
> > +
> > +#endif /* _LINUX_DMA_SHARED_BUF_H */
> > 
> 
