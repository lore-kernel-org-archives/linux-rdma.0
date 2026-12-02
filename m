Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.201.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796219288;
	b=lUNeuXxwkwyHleTlCiKGE7aJ6tVUAThlAjal2wQVwNvB8onar8q2EtidG1XhH5f7l4zZ
	 lvu4Wn1iQOJBBsvVZZSoqF0nndsoYtGjwV7e6TMEVYUiF0LmxbHYEn4v20T1zOep/iZzw
	 wtUlHPOI4su0aoFno+xXpkFyAhOuKJRhzxG0cQi00hL2y3qytTjXh5IJbTuZLxPHIQO60
	 7oTHLGCoqFX/JzF7PKDJbhvBHESVoNSOkP3DysfB73vHVXbZJYMipi2lBW6Wxwep3Udsi
	 LFzUe+qRMLvG6zUCXJoU6G44Bqo5uql+7rJUceolB12Kgk8OCXYYCDW1RhxDCN7dXeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219288;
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
	bh=Cw4N9IGBk0LTn6xBGBdEBVPs3vYSct/bhqEkX01H0aU=;
	b=i8F7hNAdmXFO8PqSYaTm6DAwnfVMrS9gA13Fjbmnoli0azELAiEDtnh5LGW4no5GLNgE
	 bSWMMFjc1z17ona6tNS1Y72Nluq69uJ9ANcQa+jnqaehqlOTgr28X/qmliTI+mQIbICTm
	 BFrvRP0NVUmieuVWGVMQjhufuhKWdL9qk2fhMr/heDc51gc91ux/Hm4VSAN+KHgDK+z8x
	 b0Pu3t0K2HcveGN00H0rIlfvwAvTuGdlEPDTZVfAoI+sfiesTfSmPhZGcv1MAUpIVzJ+j
	 T/YwgRQ/IfsyIR8DLYCAnqSJEEd52tpnw1Yvv1DOPNRWZKlqjMR1nNiQUCnp70DKrVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="m04b/0Bt";
	arc=fail smtp.remote-ip=52.101.201.19
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010019.outbound.protection.outlook.com [52.101.201.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4342606A31A;
	Wed,  2 Dec 2026 13:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4342606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m04b/0Bt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G94uFrQVVRM9H7adFFPOU4nk3uZamSm4xsf85pY6ix0h3QK/TFSCVim0EOrXE8vtcpQhxpE0ctmzOu48zljNUkXPb7qh0QPvUzG6xRkdo+Kc4sJhc1IRkLd9qk8G3Q/olrw0lRBdvh/G2tiQC6zvM1OFGl45Cv8gPtqq3bHtfH40Y0fd5mKyccLqmt2O8MSDO9aNzHaOe/Q0wUXleDEXjhKMu9RGEyLa/bdZaMLSqMMpuvwbAc1NKRv1TZeFFTC5E5Z0NFS1xo/cSu/rcEW1bmYYCyCYO4Wr33rI2MM1q9Fg+gaQxCt50rnxOHQiERmvOhOOlk4RlI1qn3s8nG7FQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cw4N9IGBk0LTn6xBGBdEBVPs3vYSct/bhqEkX01H0aU=;
 b=HIOjKQy8EMIPOdiJnX2EA4ylr5Qsje0myMy5TAhfmS9fjca/sMAo8VGzyBsnoNB/Y/UqsUl+Ys3wS4K76Fb+DCG+8HkqIPY3N4mSHdlkQ+mFGEtMfOxJzWDeQYbJiYYeFi+cCm8l90f85sGVpySHYqKgc2DVsx70zIEw8OhbwKnSLDD/RG0kl3QJbnAZhwVGDVyqJKw/TP3zLbBKIgyJ3Eco5SD+Wf98QnwzP8Oq4i0GU2yMZ70f8RxAoE7ReEJgWP5PhJXgikakwFwv6Oq2BhKGV4n3c4krItruMMWWL9RGCS8g55KbaOt2+R6L1ZmCA/Y5D6Z+9d50SsUxpJQbGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cw4N9IGBk0LTn6xBGBdEBVPs3vYSct/bhqEkX01H0aU=;
 b=m04b/0Bt/eR/yWf1c/Ntx3xX+/Xb82wvBdQHwau21ldCi/Jm9N93O8YOcWbem1D5Pd6CZCAc0Rl+xOeleCdq5z0lmHsL/N46mwla8gxwKjrhHtESl03ooWi9uESuXEhxgThcpDbBXDGVAGeHIjDIGkO6WdVn9VWaWmcFWS61lks=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DSVPR12MB922022.namprd12.prod.outlook.com (2603:10b6:8:3e9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:48:04 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 13:48:04 +0000
Message-ID: <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
Date: Wed, 2 Dec 2026 14:47:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Jason Gunthorpe <jgg@ziepe.ca>, Alistair Popple <apopple@nvidia.com>
Cc: Dave Airlie <airlied@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Simona Vetter <simona.vetter@ffwll.ch>,
 Matthew Brost <matthew.brost@intel.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dongwon Kim <dongwon.kim@intel.com>, Kevin Tian <kevin.tian@intel.com>,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Baolu Lu <baolu.lu@linux.intel.com>, Felix Kuehling
 <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 linux-nvme@lists.infradead.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
 Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com,
 jhubbard@nvidia.com, chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
References: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal> <20261202132810.GE351887@ziepe.ca>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261202132810.GE351887@ziepe.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0152.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:98::19) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DSVPR12MB922022:EE_
X-MS-Office365-Filtering-Correlation-Id: dc73db51-8cf5-4ff7-4f20-08df507ae340
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261102130727099003|261021121427099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	O1Wy6N8obyfQKLkPU5sgLEFXJnRE3u/5+3pVPv+VIOsktjziAM4FIrXWdkpLSyEsdD0sYG3ZzeW+7oxvU+5zq9NuwpaqhvUXeoShCODdKJRTH8QVS43HeW+a4vYSjditf51fxGcKvMcE8rpr9Z+8wrx2V14nKJm2U4d8FVyVMFoHXappwT96Atg/FumAHJoL9evPiP7UvBgSk/LDbElpjDPEeAoq8HCk8qcZjYViZVytZH54mM/2mZzz3xelKbEOB6NjF+e0XF9BWXtBWNuK5EZPxgUwHZARqyExdkBCHMISEbhaMbtp2Tuf9q0EawiSViOT0siTsdOM2e+wJiA7fvXJ+EuLS7q5uiPNwf3nDgVj361lVSKMpsyHveKSV0p3p9xncEhQZWBTtev2+XiphzI0f0ExEntdGSfjRGZ49Z3yqhltposphqChuGKr8NqBd6HSfooQu32tA/Da6sT1lRP0okDnMzchNHi4Xya3rLJi6ePzaoL5JRb1bDzrMtWmkV5aBzH7QuMgiY2EntD/PvpQdYfCj0GOXWHf6UWBOHMp26rYoDaRaTKnpPslDol784/Q+xKJrXzxuhqmgsmETHyC0kFheb3u3FWzSrRChotSlne9wr3VqaLKmGO1VpT0qTe3Zs2LPrxvqGQy0dsKbBEZAj3kjE6/n2CzpMFOaDI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5685.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261102130727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVBrM0JJREFpUE9Mb21tQUVRam1BLzQ0bkFNYUFiYnhUOExnb1NVeUU2dk5Z?=
 =?utf-8?B?MS8zckpLdmdiVXJ2NG9hWmVLejRJWEFjTXBYVnFBR3lPNU5PVEYweU8vVEh3?=
 =?utf-8?B?dzI4VFIydVBBRm11M1Y1dkZ4UzdZN2ZYTFZoTXhpakZQdEc0VEV0dGtoUkxK?=
 =?utf-8?B?Q29HTlZxMWF5QXh4T3FGWTA1aU5MS1Zjdlg2TE4xczRIdGNneTlDSXlOeU1L?=
 =?utf-8?B?QWpiejRoSUI3RDVoZTB0TnFod1JYRUlzSzMvalZnenJSVlpYSldHUVdaaHJm?=
 =?utf-8?B?OHBRaWVtamlzR0Y1Nnc0ZUJjeUNoWlhmY3FLTTJDMFFjTkQrSjlRRDVNUzJ3?=
 =?utf-8?B?aUI0WDlnaEpWOE1OY3hFMWZtNEVwdVN1MzltdTJOdzhnRnM2bTVEQUlUZytT?=
 =?utf-8?B?SStLUGpsOHhTcGM5VDVrVnRVZVJxbkRIRkJZenhWWGhPQzV1c2lhbU1IeHl2?=
 =?utf-8?B?WmF3eVdQTVlpL2hzVmtaaUlHWlBBNVNlYWhlRnBkU1E5czVRdkkvcE9XMkFl?=
 =?utf-8?B?dU5MbU5mMXRIREVHOGRVY2xMK2h6cWpjejJibWJFN0Rzdnl5RzQzL0NtZ2NE?=
 =?utf-8?B?cUlETVRpV3E3S2xLeklkZjRSa2x0YUtBcU9kK1B1QTFYWE9pS0V0TTBzQ2pG?=
 =?utf-8?B?VHlvR3QwMVJEUjE4YjYzMjJ3RVRsUzFrQkpEbDVOYXBXNkR5MXJUd3NhUmth?=
 =?utf-8?B?eXNpbW9DZkZIclljODFEWTJvRkdwY2djcEs1WTg3VGhmYzd5WUdFSEw1Y1ND?=
 =?utf-8?B?UTFXS0l1RGp3N1NmZ2pnSnkyL3UrTllJaG1LeU9ZaHdZSHJlLzUyYU41SG1r?=
 =?utf-8?B?NllNeHg2QXpxZ05qalkvRzczWHFucjRVTUFnUTlEMUJoVS9EY3dDczcvMTA3?=
 =?utf-8?B?eHI1RzVobkZJQjFHWllTckVGU2tKaWZTWFNIVUxOeHhKcHZOM25JeXhxeHNM?=
 =?utf-8?B?bFpzVTgyRlR6bk9BTWZSZGJMKzQ1KzY0WVN6cDVnaThTaGNwY2ozRlhSZnAr?=
 =?utf-8?B?U1E1d2tMelJzWC9qK3JocGJjNDRhK0hIRGtXZHhGZHF5KzcrajExdmFROTVs?=
 =?utf-8?B?N3U1a1FkKzh3bS84S3k1cTNZSVNxaXpqUWxUT3B1UTJhblRWcDM0SXBxc2dV?=
 =?utf-8?B?dlo0YkFyZE1USllKM1RUK3lRRnVXSmczQXJuUjFWZW5UUzEyUU9IQWVFczhI?=
 =?utf-8?B?STBlc2VOMjFFdkF1YTJiRFlYdzdlMkFRSzhEUEY0Y1pxdTBnbTZTZGVoZ1FZ?=
 =?utf-8?B?TE9yTWQyaDBnRzZCek9CYTFZTU9FdkRqS0ZFUndRLzhwK05pcVMwN2RUQi9E?=
 =?utf-8?B?LzVTL1Fva2R0dExUWnZDOUpxM3luWHRUNkM4cUowWmhVN3BDVXk2eUVjRGhG?=
 =?utf-8?B?Y1ByMWtIb1EvWXZiQWtNaXd5djdad01nUVdJMnFua1ZqNXNXVHV6Rk5jUlJ6?=
 =?utf-8?B?ei90eE5ZcUFQdk1peENCc0xUZHhYRFVKMGt2SnlEVk1kT012dzNoRklKeE1M?=
 =?utf-8?B?Zm5LejVUTUhOMGR3Nk1jdGNtMTRYbjZMdFdtYkJyMFl2R1F3K2JEZFYyZVVw?=
 =?utf-8?B?cHhCSU9XMTVsRHV3OE9wZ3lFMW8vcWlYbFQ1d1NIRE5qOGpwa0FTdTltN0Za?=
 =?utf-8?B?NmYzcDVOcXg2Slc2dGVhUGRYUHhuVENpbTJvSWdha2o4RDc5c2tXdUVTVHRm?=
 =?utf-8?B?WkthVGVTUG8vczhhK0RZVzJ2TFQwMno1NEVyV0czdGd4aFVMSWdSWlkxSXVB?=
 =?utf-8?B?SldCUHQvd1lkNG9sMy9jZXEvZ05HSHRGOFJmY09VOXgyRTNOSHA3RndiM2pT?=
 =?utf-8?B?NHVaeXVGd2crdHVWa1VneHQydTFkMXZFWmo5U0xqano3R2NtTVRua29VTHhJ?=
 =?utf-8?B?Qk5RajhBdlFTdEFLZC9SNnhDYWlROWNscWdxTVZwZytTZlZQQnNvZENPeGNX?=
 =?utf-8?B?UlN5b2QxbkRtVzNidk12UHBoVkthOE82T2xSS0xjYXRXaWh2QlBJRmhaV1RC?=
 =?utf-8?B?OUxxZjFYL3JkMnNGK0tqQk52SmVFL1V3a05XR3lxUUY4ZEFqb21Ddjdram05?=
 =?utf-8?B?R2xOWDRUclExaVMxcDNXcGVaRXRESGhPM29iNko0djBjdkxPblg5NTRuUWNw?=
 =?utf-8?B?dXduTExhYWhzMThQd2p1Ny9Oa0kxYU53RHlqSFd5aDRRcGlPRzlMOG9URDlG?=
 =?utf-8?B?cEZtazBrU1hsb0RnKyt1UlZYOFhsNnVxdFZZL0thZWxrWDJTUDNVYVIxY0Y2?=
 =?utf-8?B?TDd1WEt5cTA0Tm9BMDUxNlZuanVubG14MHdxT3NjOE1xUHFCTkRIWk9VV2Vr?=
 =?utf-8?Q?3b33/N8TdBMbIf1wSF?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc73db51-8cf5-4ff7-4f20-08df507ae340
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:48:04.0865
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ktvmqBQHlVXmyR2h81iITRl7pUf92WBDLEFIpzz9tfC2QL94wIEy6hefig6Rl/dy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB922022

On 12/2/26 14:28, Jason Gunthorpe wrote:
> On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:
> 
>> So what I'm hearing is that the exporter should be unmapping as a defense
>> against bad importers. I can definitely understand why that might be useful,
>> especially as some kind of debug thing, but I don't think we should be basing
>> the whole API design around the concept we can't trust importer to implement the
>> contract correctly. Especially as that defense might not actually exist in a lot
>> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
>> trust the importer got things right.
> 
> +1
> 
>> I also sense there might be a deeper belief that the mapping of a resource
>> (ie. the IOVA) is something owned by the resource rather than the user of that
>> resource. 
> 
> Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
> API is owned by its bound driver. In the kernel it is *never* owned by
> the memory object being mapped by it.

Yeah I think that pretty much nailed the disagreement.

IOMMU was invented in the first place because both HW as well as it's SW driver is not trustworthy.

So for system memory the IOVA should be owned by the core memory management and not the SW driver who wants to use it.

The same is true for P2P mappings where the exporter who provides the backing store should handle the lifetime of the IOVA for an importer.

Letting the importer manage the lifetime is like putting the fox in charge of the henhouse and IOMMU pretty much looses its purpose.

Christian.

> 
> Jason

