Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607590;
	b=Benk7DJLYoL3TEBo97DN7SbOQG4T0vNG2KR5jM4NDLCP6/tg7M2o+BhBIbTH8RegO4OO
	 QBQbL8ca2GxeN74k5Da5w4GYTGT3eX7zXvsNa4sWs6VhB3AJwSk2POJTf2ELWaEDHzAm3
	 UxAK6zgxoGEjE5nVA0gCRFopsmG+qyDWSUaADZWj3KKVHm8vdEcCKOkH16HImiLfvBnmW
	 LHFs4KZkfREmqMqIre6szgWX2OY2UFsTFEQfxSqzBEWAPfc+Q+MzXrVLmvIgXBJKP+ety
	 Ojk6UYQnFrziAsUKC0WRfWAFu1nHbxjkgxWzCdUAR/guDeBTCxShIZgRzzCb1rwlkWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607590;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=b+RtwiB9YrFMBSS5InPVrwd3lwqALokzSAN2SdIPvnQ=;
	b=sYImkYzp+KZGs18+AXFBFO1j5sKe9SgjS8cAe3UlfXcAhgIf8gJ8D/VdR8Idnsosyofk
	 oRWyaNvgkwWuFmHVP3xWi8B6aK1koWFMaQqa9nzlS3y32IICMEW4CqLz1+Ne0SPPAfKb8
	 hteG23taY8MPBgbQC6fnJwhphBVTrFH/Lt8IsIkswymzNzW0onxszvJnup9SqFyEIcBw0
	 HDZ1dyneyKLYJSQ1JsgGrqkL7pc+B+mUMyIwvK5G+zCrC8/YGcSMGamO6KsgfUymxPOeZ
	 c+cDKGE4RbsaA4EMj+hcWY96ZLbb4j4c8upbRdZa98hmUEiql4KshLFKV5NtJxM4sVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=latlDyek;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.43
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010043.outbound.protection.outlook.com [52.101.56.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE13606A687;
	Fri, 18 Dec 2026 15:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE13606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=latlDyek
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XJRI4VNCSry2h68UYJtohmMi3251feQRUZMaZOcUkVcs+x0RMQaDwBGjAzHYSnyxe6Y6+tFklEB7ATH1KeGcCVvht6TZQ9aHW1MLifvPaHd7BqzqR52ql3kG6F0ngSutd8UJqWVYRc+xLT9s4rHxstuXsMuhkADPf/Vj9Uz6z5VTYejAnvx+kJEOZjZUMfk5W7I+7cOoT29KAHKT1H6goS3QF5sHxAj5PpNhe6XU8GCvyMqVGiwOgCrp3S2wFgsX0B37z3/TmWfh5UeoTKNZIxIr2g4M25/1Mxjm+wFGSvqwSFIi6bduPBh6E+wxKkaiOuAn068XKbdoZndQKy825w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b+RtwiB9YrFMBSS5InPVrwd3lwqALokzSAN2SdIPvnQ=;
 b=Va20lPOFAXSFEttCudLzwKW3GT5K4sq8VCTKocTYuuax0nPOW9jngHEiUxqwa180cHa0xpedJocU/QRakQuLdjZtsLTbUc7DUlX/7pr9nAu6rnHHti/8OwD9xb4rll77VDOSZmomnNVC+vLA7K5a8/9iCTMmMlYzANtz0vZH9LVlGzoaYy1EuQGe5XE9N9ZuqDJuJNK5mBBjYQZmA1wj5OnZL+n9dALgva+ylIav1eLXm9sz8OJCu7VmTcR8an8PYVGyiKluSBe51LjkaiLAa1MDsYDUMfj2DNptTuzhZZaZUeBG32YABwctmd+YWUJNHDjQvvUH1Bd+/6nLnmN4ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b+RtwiB9YrFMBSS5InPVrwd3lwqALokzSAN2SdIPvnQ=;
 b=latlDyekEA0dta7k+VEW0drTenWs8tj2AGx0UNsa3uCUwNv8+Csb6WXn32+UepdhmYhKsn0iY/sCm2F7TiZfUGEsHVKJFAIineeprKC3GfkTdlg2z+7qe3jscfce0yGsHe/rXUuLixrAG30IVHxKbbayrPRgzs1N0PYKgKAoVa/boGmPdboxJtLpBqsPgFVMEOKHo9qcQb/9c/vwu7rTixaeQzTYqFWNbWjmzK9qS19iXX8jh4Z9L5nRKe9oYwOTAd92YsyTRs2iyZ3/ia9ru4sWIarc5ZvGCH8n/plP6I3LvgoZY8bvIgDC0UtZX/ZRXAK1e19rc235yVOSsKro9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by BL1PR12MB5779.namprd12.prod.outlook.com
 (2603:10b6:208:392::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 15:26:25 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:26:24 +0000
Date: Fri, 18 Dec 2026 17:26:21 +0200
From: Dragos Tatulea <dtatulea@nvidia.com>
To: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, 
	leon@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	cratiu@nvidia.com, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: Keep rx_page_size when reopening channels
Message-ID: <ayVQmIXBBnhXgJZA@dtatulea-c5.nvidia.com>
References: <20261216114211.1482684-1-bjorn@kernel.org>
 <179751066351.3147.2428024595471394487@kernel.org>
 <87h5gcovkv.fsf@all.your.base.are.belong.to.us>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87h5gcovkv.fsf@all.your.base.are.belong.to.us>
X-ClientProxiedBy: TL0P290CA0013.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::20) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|BL1PR12MB5779:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fc5a398-fc79-4574-4128-08df5d1b4716
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261022113327099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|6133799003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	ilUxwkYiXITIEZF7476klMUF5qRW5WuOvqT2WQc68X4M2fI8/LcxFOGW4nq5py4uZC1ji/O3EjbGBjO8+qY00rI+c2TMLd5o+8lsaC8hQkie+3pG0BEO+Ph3cT7hTlIK49VU5hh1h1EHRLD1FhIccxDtErhYFHebFc5uvjemO5FE5Ix5U7feiRPicsgnyVVYYGlWvBjyNL4UOu1FuoO4suVEufE+KkpDDimx7kWfQBIbnCC/cpwHUZ0Vdu8ESjiTE7YDX2Xjyt5ndijuykxRRchZ0UKvCYZS6bVlrO4f0Ob0rM3S+xzmRozm4C0oKWm/vMLvRucPaOTPBytyrE9Xb397wJf4f0cIRse/zXGsTLYm+qal0cNRYRLKYPEKeP6qHxCZx4BRXcXr1jiEMpHmbqkb7ECvdi9lt+Rf3rv1qYl2sFH7oEhiN/wNO5tvkA0XXWctAzmI1MACV4vwcvDbqiTljs0OWexq8BlzikzqMU5ZsPo0Ky0MUXiy9md315oUGRUHyqxu4iKJ/ij8HzDVz2QVkQ8J2nh6L0jOvpQdVIBm0SP+Nqp7HV4IMhUZqHa4IBHATRaJyuMca+44OA1PgQ8zWZFbSj8jxlt+tmtSntqOkw758Nq32CsR8+PWh3mQ2kDfHF9KIJ60jL6J96Id9iaCGtWls3GQJR4+BpkXSQg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aEVsTW1JemlkdTA3cEZxa3hNWnFvQ0RKQ1JiSGhqNXhqcUo3K1ZMU3d5QkF2?=
 =?utf-8?B?YnMzNkplZ1gzSXoxMGNiUGhheU1IU0FMM0M5ai9aT1MzUjJrK1NFUU5SUGhH?=
 =?utf-8?B?eXpZYTNQMEtjVXI1dzRoeGVuUklXRmxaOW5pNml2MkkvaWg1OC9ycEJwOGJ1?=
 =?utf-8?B?NXZDRFBLbnpxRjZYZkFDVEhLNk1IRHNQb2l2WlN3S1QwUFJqUmJNazR5cm5i?=
 =?utf-8?B?b21Ibmt3ZGNIYStEOXJwaEVqTTBiS2lGbHloQkRBVEh4cEtQeHhJc3hndTVQ?=
 =?utf-8?B?d1pmNFAyR2xRMlNwVzVtN05aN2M3N09lTU9aSHVmSEVNMkhodzZOYTU5d1ZN?=
 =?utf-8?B?T003Y1RNak81dnRuazVXdmxnQWdSTml3VmJ5T3J3MjQ2Nk5rbWNxWHBHdmw2?=
 =?utf-8?B?L1lwMytwM1FGY1ljZGJ0aUF3aEZLbmxBM2Q4NkgxKy9TajM3aXdCVU5CNHBu?=
 =?utf-8?B?eEU0cmoxMWhheThtblF2KzNZVEdlTWZOekxoT2lIQzdmQW5BR2hrVS9DMWZm?=
 =?utf-8?B?Rk9BMTdhSG9NemhHZnZFTGgzdUFIMnNkR1hzS1hkaE11K0Uwdy9Vd0FnelVv?=
 =?utf-8?B?YWlNOG5qV044Q2ttZ1k0UmhhK0l6eUxGSFozNHRtVmNmVlp6TW9QNVJEOCts?=
 =?utf-8?B?WHU2YjA4ejVUVUNubnBtRXYrMy9kTUsxdS9BckcrdHFoR0RpZjNWaVJBQ1k0?=
 =?utf-8?B?Si9SbUU1c0dsQi9yU3dEQ3kxcmtUemVvWVFYZnc3TGtBRnNVdGhPMHgreXR0?=
 =?utf-8?B?Mmc3SzdJVGpCMWsrc2RCMng4UlVDQWlIVFRsSjVTTVZ2NmQ3S252RU0rY1dw?=
 =?utf-8?B?SFZaT2JicTR2eEJxbExzVUlLUXVVQUFNcUMzRjNLRkZsTWxuU3BTY3RqaG10?=
 =?utf-8?B?eDQ1VXFlRUhVeXZSc2laYVI1ZkJabjJheTFLYXAzcHhheEFDWGpPUVgwNXp4?=
 =?utf-8?B?bWd6R2pIM20ybEdxMm9idzVtbDRBMHY3NG1UN0tTcytDcjdIY2ZwNkZxeC9C?=
 =?utf-8?B?RnlFRW41QWkwLzF5YUlTby9NYVorQlhJc2ExVzR0NVJ1TXJNYlg0MnZHZVlr?=
 =?utf-8?B?UWplQ1pxcDUyS3lraVozdUpXY3d1Q3pDa21VMnhnZWFXcGFyckI0RGhyZ0Iz?=
 =?utf-8?B?UTR3Z20zTHJJOE4xWUNVRkRBZTU2RkF0ZVRTdWt3UVVwUUhOLzFCMVV6NHZm?=
 =?utf-8?B?ZjAxTzZ6QlZMWXhPaVlVemRSK0EzRHhBU25mNFZiWXJPOGlNU3JLMmxHTW14?=
 =?utf-8?B?TU5WekdnL2YvcVZiSHQrcWlBM2Y1QjJIYmpJdmsxS2lraysxM2xnYjFWVTMr?=
 =?utf-8?B?Q1hyaDZGYnEvbExDSi8rcGJGOUt3YVJtRCtmVENoZVlRUTZuRnF6cVZRQXFx?=
 =?utf-8?B?L2REQVJ5MlpvOFMwVmg1VTA4dzNTenN3aElqUm1uMzhFZ3VhQ3BoYmpkZEJY?=
 =?utf-8?B?R3lTcVZXdS82WGowcmcxNnlhKzltd0VFMFpTbUEyWFhWbkoraGk2SG9CcXVl?=
 =?utf-8?B?OHhKZWg2VDF3ZnVsSlNEN2RTYm1sZFRndURqWFZRUGVubnNucjlVL3kwelVN?=
 =?utf-8?B?aEgxRm5BaWxSRzB3ZnRPbXpNRXdxN25Ec3B5b1ExZ2lhcFNuRGp2ZGY1T1h6?=
 =?utf-8?B?ZFN6ekw0dkt5Mmc2N3d4QnpnZ0Q3S0VaaWxTR2d5YjJ3OWVxbUVOUTJtekRH?=
 =?utf-8?B?MDQ0ekU0OGY5SnBwbjBEYzNRSFlTaTNEWDhZZlQ3WDBiZ3haTG54SXlUYUtH?=
 =?utf-8?B?QU9pSEF5NjFlcUtpNkwzemRXN0Urd05EVE5RL3IzNUlId3F4VE8zTWlRM2lZ?=
 =?utf-8?B?QksweXFrUXdYakRkVlJPc1JpWWljaWNaK1c3RnRXV0lRQ25ZR1M4SSs0SUo5?=
 =?utf-8?B?M1RZODdZMkk3OFJuazR2U3V1K2cxTENOblh4K2FtdmpiajRUZ29aaWJwcm5P?=
 =?utf-8?B?NEx6eGxORGFNZXRSQ1BtUmtaQXpmTTBnOU9CaHI3bVRxbjRmM3o5SWpOL2Qz?=
 =?utf-8?B?eFN4NWRUQ1VYZmZxRnh3bEhHQkNUV1BTdnBQajdueXJqbkdVemRoUFF5UURh?=
 =?utf-8?B?UW1waGNjVkVqdTBPZzExc09CWFFKR1AzdElobUE4OHNrTmtUU0pZalo4TEZM?=
 =?utf-8?B?VGw5VGcyMXA1Vk9MTUMxZDNRODhhN2trM294UmNUQlhobG10TlFpV3VTS29X?=
 =?utf-8?B?WkJvbVZjMFFXd2tWZ0FLTFdFQUwyRlllSUJMZnp1bGF3UlFMZ0Z3UkE5TE1V?=
 =?utf-8?B?b3dFWVlzdEFBSGdFeHhIZEhOQW80MVNRR2JoMkhTYlIyNnBnK3lZWVplYUxi?=
 =?utf-8?B?bkY1L3pTdEhVTVhxYkRsbDlWaUYxTzBnbDkwUkVuUlV2ZWtNR0lhZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fc5a398-fc79-4574-4128-08df5d1b4716
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:26:24.9131
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oQBD9SumT7e72HTRwg7feisAek05DMHdYc6aoaC/Onfp5x3ZW1vP5PpbKW1x4Am4dtrB2b+qSR2kSYUTs1JUEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5779

On Thu, Dec 17, 2026 at 03:01:04PM +0100, Björn Töpel wrote:
> netdev-bot+sashiko@kernel.org writes:
> 
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchwork
> > know by including "pw-bot: cr" as a separate line at the end of your reply
> > (one such reply per series is enough).
> >
> > - [Medium] net/mlx5e: mlx5e_open_channels() passes high-order qcfg to
> >   non-SHAMPO RQs
> >
> > Pre-existing issues:
> > - [High] This problem wasn't introduced by this patch, but the patch
> >   widens it.
> >
> > --
> >
> > net/mlx5e: Keep rx_page_size when reopening channels
> >
> > The commit changes mlx5e_open_channels() so that RX queues with an
> > unreadable memory provider bound are opened with that queue's
> > netdev_queue_config instead of NULL. A full channel reopen then keeps the
> > provider's larger rx_page_size (for example a 16K io_uring zcrx queue),
> > where previously the reopen would fail. Other channels keep the default
> > page size.
> >
> >> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> >> index 30f1eaba06a11..8b762d7043c13 100644
> >> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> >> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> >> @@ -2981,12 +2981,19 @@ int mlx5e_open_channels(struct mlx5e_priv *priv,
> >>  		goto err_out;
> >>  
> >>  	for (i = 0; i < chs->num; i++) {
> >> +		struct netdev_queue_config qcfg, *q = NULL;
> >>  		struct xsk_buff_pool *xsk_pool = NULL;
> >>  
> >>  		if (chs->params.xdp_prog)
> >>  			xsk_pool = mlx5e_xsk_get_pool(&chs->params, chs->params.xsk, i);
> >>  
> >> -		err = mlx5e_open_channel(priv, i, &chs->params, NULL,
> >> +		/* A memory provider may ask for larger pages */
> >> +		if (netif_rxq_has_unreadable_mp(priv->netdev, i)) {
> >> +			netdev_queue_config(priv->netdev, i, &qcfg);
> >> +			q = &qcfg;
> >> +		}
> >> +
> >> +		err = mlx5e_open_channel(priv, i, &chs->params, q,
> >>  					 xsk_pool, &chs->c[i]);
> >
> > [Severity: Medium]
> > Is it intended that the queue config is passed here even when the
> > channel won't run with SHAMPO?
> >
> > The check only looks at netif_rxq_has_unreadable_mp(), not at
> > chs->params.packet_merge.type. HW-GRO can be turned off while a zcrx
> > queue with a large rx_buf_len is still bound, for example:
> >
> > - ethtool -K rx off, since netdev_fix_features() drops NETIF_F_GRO_HW
> >   when RXCSUM is cleared
> > - ethtool -K rx-fcs on, which also drops NETIF_F_GRO_HW
> > - switching the eswitch to switchdev mode, where the uplink rep is
> >   opened through mlx5e_open() with MLX5E_PACKET_MERGE_NONE
> >
> > In each case the reopen now reaches mlx5e_alloc_rq() with a qcfg whose
> > rx_page_size is 16K..128K, but mlx5e_open_rq() leaves
> > MLX5E_RQ_STATE_SHAMPO clear. mlx5e_alloc_rq() still takes
> > rq->mpwqe.page_shift from mlx5e_mpwrq_page_shift(), so
> > mlx5e_alloc_mpwqe_rq_drop_page() allocates a high-order drop page and
> > pool_order becomes 2..5. PP_FLAG_ALLOW_UNREADABLE_NETMEM is only set
> > for SHAMPO, so page_pool_init() leaves pool->mp_ops NULL and accepts
> > the order since it is below MAX_PAGE_ORDER.
> >
> > The result is an ordinary buddy-allocator page pool of high-order pages
> > on a non-SHAMPO, non-zero-copy RQ. df5135fced85 only meant to allow
> > high-order pages for SHAMPO zero-copy. NAPI refill then goes through
> > __page_pool_alloc_page_order() one page at a time with GFP_ATOMIC, so
> > under fragmentation the RQ can fail to refill and drop packets.
> >
> > Before this patch these reopens passed a NULL qcfg, so page_shift
> > stayed at PAGE_SHIFT and the pool was order 0.
> >
> > Should the netdev_queue_config() call be limited to channels where
> > packet_merge.type is MLX5E_PACKET_MERGE_SHAMPO? Or would you rather
> > refuse disabling HW-GRO while a memory provider is bound, so this
> > configuration can't be reached at all?
> 
> Hmm, good point. Limiting this to SHAMPO would be the smallest change,
> but does it even make sense to allow disabling SHAMPO while a memory
> provider is bound? We'd end up with a provider that's still bound but no
> longer used by the RQ.
> 
> I'd like the mlx5 folks to chime in here. What's the intended behavior?
> 
Checking it in mlx5e_open_channels() is indeed just patching things up.

How about another patch in mlx5e_fix_features() to prevent turning
NETIF_F_RXCSUM and NETIF_F_RXFCS off when ETHTOOL_TCP_DATA_SPLIT_ENABLED
is on? We already don't allow turning HW-GRO off there.

Also, why call netdev_queue_config() only for unreadable MPs? I'd call
it all the time.

It would be good though if netdev_queue_config() would forward the error
from __netdev_queue_config().

Switchdev needs a different fix.

> >
> > [Severity: High]
> > This patch didn't introduce this issue, but it makes it reachable for
> > more setups. Can a zcrx queue end up in a state where it can't be unbound
> > cleanly?
> >
> > The per-queue restart path refuses several configurations:
> >
> > drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_queue_mem_alloc() {
> >     ...
> > 	if (MLX5E_GET_PFLAG(&chs->params, MLX5E_PFLAG_TX_PORT_TS) ||
> > 	    chs->params.ptp_rx   ||
> > 	    chs->params.xdp_prog ||
> > 	    priv->htb) {
> > 		...
> > 		err = -EOPNOTSUPP;
> > 		goto unlock;
> > 	}
> >     ...
> > }
> >
> > mlx5e_open_channels() has no such check. With this change, a full
> > reopen keeps a >4K provider queue under any params. For example, enabling
> > rx PTP after binding a zcrx queue goes through:
> >
> > mlx5e_hwstamp_config_ptp_rx()
> >   mlx5e_safe_switch_params(..., reset=true)
> >     mlx5e_open_channels()
> >
> > Setting the tx_port_ts private flag also reopens the channels. Before
> > this patch that reopen failed for >4K providers, because io_pp_zc_init()
> > rejects an order-0 pool. Now it succeeds.
> >
> > When the zcrx instance is closed later:
> >
> > io_close_queue()
> >   netif_mp_close_rxq()
> >     __netif_mp_close_rxq()
> >       memset(&rxq->mp_params, 0, ...)
> >       netdev_rx_queue_reconfig()
> >         mlx5e_queue_mem_alloc()   -> -EOPNOTSUPP
> >
> > so this fires:
> >
> > 	WARN_ON(err && err != -ENETDOWN);
> >
> > The old channel stays installed, and its page pool is still backed by
> > the io_uring provider. io_close_queue() then unmaps the areas anyway:
> >
> > 		netif_mp_close_rxq(netdev, ifq->if_rxq, &p);
> >
> > 		scoped_guard(mutex, &ifq->pp_lock)
> > 			io_zcrx_unmap_areas(ifq);
> >
> > Could the hardware RQ keep DMAing into buffers from those areas after
> > their mappings are torn down and the niov DMA addresses are zeroed?
> >
> > The same sequence was already reachable with 4K zcrx queues, since their
> > full reopen already succeeded. With HTB, unbind fails whatever the page
> > size. This patch extends it to providers with larger pages, which until
> > now the reopen failure kept out of this state.
> >
> > Should the two paths match? One option is for mlx5e_queue_mem_alloc() to
> > accept the PTP/HTB configurations that a full reopen allows. Another is
> > to refuse PTP, tx_port_ts and HTB changes while a memory provider is
> > bound.
> 
> Funny you should mention this. :D An internal Sashiko found this, and
> have patch that does the latter. I've reproduced the unbind issue with
> devmem on ConnectX-7. See below.
> 
> This is an existing issue, but you're right that this patch makes it
> reachable with larger pages as well.
> 
> Again, I'd appreciate some input from the mlx5 folks here. Would you
> prefer refusing these configuration changes while a provider is bound,
> or lifting the restrictions on queue restarts?
> 
Checked the patch . Looks good to my vacation brain. I don't like the
fact that we have to patch the driver in all those places. But that
seems to be the best approach. Needs a more thorough review though.

>
> [...]
>

Thanks,
Dragos
