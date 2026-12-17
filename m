Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506896;
	b=MvYkWcCsm1n2pT4h2PmMhMxxJQgCStczrL7L67zu1prIm/8uAjdQMNG8M910dRObg2Eq
	 eG2gMwW3tM7Lmh9Qfq0zoC3wcg7PN/CpGPFM1DhSpFf6Hcswl5P03VJYIeSTNsXRd8mQh
	 +qPq5JkRA1/xAmWmzcORX+5k1P0fqMFfNKyG1KdjQWeGIE+/e74UcwnN6Gcq/qRtmoAZC
	 Vlq5Unx4AqvBh5l8so2hqXIcPqwfHaHrroGdA5M++4VsilF/x0KYzojJ8uXmE5z/JJ7Iw
	 6VCrh8SZ10w6SchQfbV/Q7jGSZPjK4cNFxxfdk0fX/gRTRHcUc/Kdxmjk8EtrR+LQYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506896;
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
	bh=fNXWfltaTqIqm95z27xrYvypHd2lqVioxFqIVS3py9o=;
	b=vZQadc0/9NT/yyoAWT4ZxACxYSi6RjsalEELcfI54LkGdJ402RdbY/7mfybR/345lnWr
	 vuAfjv0wxhh5uL4GU2eS7kWASDWLvlI5bkvCh9iGmZVd/jEyAAqI914ZeuVbWN0y+uFRC
	 6SxF6mIRfrAuIANok6CIHxq6Wg+Drd/3hCoElauwUs8ZxzC9dJ/WR1DDxp/JmcSxEit8N
	 QVMM5+/9Y9PU7q8S+cXWz9A0JFRWRbNsLB1StB1FkiMlUsFQynYWpo64yjsWMuvFhBZ4F
	 UltLXa3KgfyDlF3N5hxyq28HQMkEKF4hsr4/WK7baulCrE5QIUQNg0EY5uhFgMy+QWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BvHETB4x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.0
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010000.outbound.protection.outlook.com [52.101.201.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFCA606A31D;
	Thu, 17 Dec 2026 11:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BvHETB4x
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qT81/kUZ3RiGt1Ud+J40RdMNHFZvOFy/H3I6FLDSN3aQaD+mc4UYXGOvfuuIMolkRCyB0XOOHTpaVn0JQrxT4a5wQqIQ5TYWuiHJsSaGSXSEVowktqprQ+DGOdz7SgXv5OBcS+et1BZl/Nen8fe+yLbBNvlxgGef6r0TfKNxyQ6WHUIiLz+7r9PNdZIs1FFie3TGmssYAPoplXrsCqAPdv0GyTqzTMASXhG2kKZ8zajfaY8ZwRtyyxqbfMu3V0M2xlTYAq52ZhSyianG2YAdCfCrIdKy4yNBLRW1xNT5UdOKrmD0NFw/3cNbseJqYuauqLEQAnltjQHIVZ4J2ZzNbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fNXWfltaTqIqm95z27xrYvypHd2lqVioxFqIVS3py9o=;
 b=E9pEbQWIIfwXtItc27OwuCfkM6ko8jG/67WciDARdCfH2TEL3KRAT89qxy+vZjnwfoPWPA+63F9EAX4aCfbjll6+AIYOJ5qZQHvomsXhsDvj01hcAY8fomcRsBE3/RihY0vq3xCm4J8vfsUPMLTKNWt0fzypap+9lgkm9xqKS3QKWTkfict1sRX8fXoLbRHEsVx3YfsK6bJ8n18yRyWf1rtjsx6LrlLl9D1m6ghibN+xY14w1dpZeR5nxloAD4IQk54TSk5mWV1dcha+jR773pnHGlSbyU0fDnP46SNWUUvqmrZIskdaCc8DeljdpxQUJth1pjRiAZKS4eFZF4oYLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fNXWfltaTqIqm95z27xrYvypHd2lqVioxFqIVS3py9o=;
 b=BvHETB4xARsi1D0eAHtCedrBciq4utoXFzsuhkTAIrJLPFK3dskW8E2UBN69GXZ48hpAeKRHgd+kNGW4DDqzB3qN+Mdxk98sDtahHwxk8tOfAex6c2306MQT79H6KhAXRH7bcjuDcO+3kxuATZkh7uATCnvjDsu3zqAXL9laqZYO43uKRjIcQTmXnld9Kvuy5qkoAYKN20LW6L+hOWzR+yG2AdMD+E+e8G1AdWU2fhuKbdL18OxYcTKOmbd9ZEXl4zz5l5WxJl/f+JuoE9etb3ErZEXD39P21aQviYSPcVaDFQ2zyj5ZDg9DAw0sRqQtSPwebv7RVpFFvdLQbrBc6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by SJ1PR12MB6099.namprd12.prod.outlook.com
 (2603:10b6:a03:45e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 11:28:12 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 11:28:12 +0000
Message-ID: <b9fdc5b4-1c7a-4ef4-9cfa-e14a12fcd05d@nvidia.com>
Date: Thu, 17 Dec 2026 12:28:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net RESEND 2/3] net/mlx5e: IPoIB, compare real rx queues
 when creating a PKEY child
To: netdev-bot+sashiko@kernel.org, eaujames@ddn.com
Cc: tariqt@nvidia.com, saeedm@nvidia.com, leon@kernel.org, mbloch@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, feliu@nvidia.com,
 davem@davemloft.net, guillaume.courrier@cea.fr,
 jean-francois.lassignardie@bull.com, kuba@kernel.org
References: <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
 <179743595677.3136.5567375763989414108@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <179743595677.3136.5567375763989414108@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM6P191CA0084.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:8a::16) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|SJ1PR12MB6099:EE_
X-MS-Office365-Filtering-Correlation-Id: 789b1bd2-cda6-4805-deb0-08df5c30d578
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|261009223027099003|10067099003|261026140227099003|261028144727099003|261021121427099003|261021135927099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	+fp2aZWDVbUGFa1mhOZBX8/FkD1a+PFZz8zWqExXTCaWl7z81dGF/cuUs302nqWoipAEwA/otXDuA8XZpu4g4RH6P5cdZMUTlmevP0RJE2kVUfMS7wC5Wrhf1yZAYyWW3ovm8THvtG0jotUGNguFnI962+GEqvsEEwwugkbn3wHKVd3Wr0BPQRkRkrkYTzRpqKPghX8oKZUGxFSRC9+uCvESy3razVxVmSNtXYp6fS7DEeNL90jyJrcXruvI7rzz3HEfOjQ1qDXcuwR6lVI5Hz0KyTyKWaLkvPCRT/IH6ARM5h2lv5Ir/kNU9p3YKoocbZAOnDAEegkx3UVR0xhGkoDfdZcCFZSNfsC2hJFOklEgREcpy7nSfOwn/12duyWSmF1YFWcYPS/0RSQdM45/LNrR/+kx5yuCPyRz68z+k9P8HYTjeCxg5ni7g1oLtky26BBGpEzwcw4bFckTO4rVguPHTmMlhfKufauSIOhNpTEJhoNKTkOlTqoAS5sQmmQEkD72TzUX5DeaOhbPbOPRKdi3rTBFQY8pRYgBoIQ0PrjXZgvYV+jwuLl3vA9vcDAG2IZewH9HRDmZJcZwDpXy99WFfh50fNqPyAR5UIhIsSe3uyD6ZlIiGxJZ2247ICDAXzjphNtCRVsqwcHBGz4+e1xTPaF7BxOXhTr08IH7xMY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(261009223027099003)(10067099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?enlVMlVaUVNqQXNLS2haaDhnaDRuR3U0ZzRTWWh2TldwMW9wbGYyUFdXS0F4?=
 =?utf-8?B?K3o2c09oOWNlcnFsWDJlRTVKVlh3bzdiWmZYbWRVOGVRbEJVK3NTWFN4YjU5?=
 =?utf-8?B?YWl1ckc5MVFqbTI3WUFsZjRrNzdhT0kzTnFERDI3UWNPeXF5TDdxb1R6K1Vp?=
 =?utf-8?B?OVBlRkZXZzBVb0lCR0tEOFo5UktvbEdXSVplODdvNjBKbXU0WS8wdk5ncE92?=
 =?utf-8?B?Tis1U29oREVCSUNKZTBNcytrVGo5RkRwN1lqY3NiN2NOZTQrd2pob1haSXA2?=
 =?utf-8?B?TDY3UEo4VEhweC9Nd2hHS3BMdExsYkc0K052dTcyMktpSFRuMFRpcFFNaUxC?=
 =?utf-8?B?ZU5tMXhEbE9mdGt0ZjhmYW5lelkyd3NRWlhVN2dQdkk1cUg1SGU0dzZabWNW?=
 =?utf-8?B?d0NRQ2l6MHZYdXQxQkx2RUJKdzN3UEFLNjdGbDB2aEYxWmNxR1NHYW5NdnJp?=
 =?utf-8?B?b2lvVzhaZUE2UnBmTitsdHJTSWQzL01JNm9ZS3BEdC9ycEZJVWVVRTZlZGdV?=
 =?utf-8?B?ZS95RzBUOWJvayt1ZVRwZHZkdmZnYWZoKzd2NXc1YU82ejh2R1B4MzJJa1FT?=
 =?utf-8?B?TTFYYmUyWXYvOTIwdkZwVGlhMnBkN29lQVVIV2diMXd2Q2tWbkdKS0FvNnRh?=
 =?utf-8?B?WUE0WlFNYklIaFJwMmlkbUpJMm9xY0RoSUJtWkR1TXpRK0xJdFlBM3owVnNW?=
 =?utf-8?B?ZkNkamNQRm40dldtQjRxcmVKVndwNlA0czZBUlcxVkJMV3hUTDYvdnNLbHMx?=
 =?utf-8?B?b2Jxdk5wdXhWL0lEcjVGaWxpVi91NUo3aERIaFFaTEp2U00vS3IzdzFHcnJY?=
 =?utf-8?B?Sk9zcXN2SGw2TklSM2M3N0U5N1RZN0hRRndKWHVVNnVFRDFaRkhDMlVTYnJL?=
 =?utf-8?B?R28zM1BMWnArQjQ2Q1ZraGlZQjNkZmYvODVTOUVZWS9pQmJFaVlFQXNwR2lP?=
 =?utf-8?B?WG04citkRWEwbndlWUFGUzZqN1RNdTk5N2lYSGgzd3VqcVRMQ1JqTHBoZHBp?=
 =?utf-8?B?bEQwaEF3SzUzUmN0bUVLMXFzdE84dnBxTDNBMGdZZTBCQ2hQbjhaTHdidEVz?=
 =?utf-8?B?SlB3MUE1VEF5MWpuNm0yUHRGQmRmdDlmMUw3MGlkQ3JUSzVXMkY5OUVhd3JL?=
 =?utf-8?B?akEvcFp2aGczQ05qbkREVFVSSVpsOWpLNTlLbDU5WGMvK2ZVaWNCZk5Ec29Z?=
 =?utf-8?B?VW1KbzZIVWcxVG1rZmlxdzZNUXBGN2lLUVdoOGdBVXBnTXg0dnlhcmYyRHdm?=
 =?utf-8?B?ZVFFU1lBTlZtSTZWSnFwMldXMFlsRGtHMXRTRVl0cWZsK3pJYzIyQUEvRUth?=
 =?utf-8?B?cjdEaWp5VnluM1NxR0ZtdDc4bGc0VEprd0crRWluYy9mMXZYUVJXKzZlUnNE?=
 =?utf-8?B?QzVIL1V1T2l4MHd4b1VmSlVob2ZPd3dXbnFpNElsZDNDMVllWjlpcXZaajFO?=
 =?utf-8?B?UHNVVCtjRmdpMjY4dmFTNTZhQkRIK1E1dVJKV1YrclU1WFNYd2s0UUJtNHRD?=
 =?utf-8?B?T3dPbVVHVExKNU9PY2N0eGgxa0g5L0U2L2NWM0grSTBBSkJnNHZLR0R6VXE0?=
 =?utf-8?B?NFMxL3hOR1dVbmNOa0FmTlFQUThRa0lmMkdXQWVWUUdDd1FGcGNBWmhZZlRw?=
 =?utf-8?B?KzUrZGlQYk1FbVFDNkhaZ3R6bnorVDhqa3NhMmJ1bnRlcFFnY0d2SlFoVmVl?=
 =?utf-8?B?Z29OTkdPemhkcDFkVnp0WFFGZ2hqMXpDdHZLMlpPYktnanJWWU1QZU45OXdn?=
 =?utf-8?B?SXBvaStnZERpc0xwYW5HbmxYWDR3RXF2bC9BWW9QYjZSOHRuUk1Dc3RFRjla?=
 =?utf-8?B?aFdiS0xjRlVYV2QyaHM5UEJHa0dhTnRucFB1NlhURmpqL3JnaGd2V2tZSERl?=
 =?utf-8?B?eDZrZyszSXNlUDNUYXFTSFVFY1dMQ1E0V2tzSm5RbldHay9qR0o5c05ZeWtJ?=
 =?utf-8?B?bkxSeTN3WnJkK05hTUM1M0ZpS01jNFZrbW10VHlKWWNlRlE5MjRrWWFnaDBO?=
 =?utf-8?B?bXkvdXE2NmMwVG8xSXJtdEFHYXFvL3VVOEw2TWN1ekVOMmFwOHVHRElwazQw?=
 =?utf-8?B?VXVOSTREdVJsVnVNc2RHV2lLSVRIT3VqdysxMmNjY08vMUZKcFg0eGJTSG5B?=
 =?utf-8?B?Q09mamxjMHg4Z3lNLzZKdExJUzhIS2NyVFI3bFNNU2VuMktFeUVtczdHZkRF?=
 =?utf-8?B?SC9GTUhLeGNrSXdVZnROM0FOSUJTSHFDVk9TTWExZzRGcHluaDUzSTdSZjRu?=
 =?utf-8?B?czRMZmJJV2c4UC9VN0I2WW94RG9SMmErUmV1U3ZlOHRFMzRKR3ZkMGpTcFJX?=
 =?utf-8?B?MlJFbXdqMDc5eVNXSjhET3lmTWNUOG55RHpuVzhGNVo2c2NEcndtUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 789b1bd2-cda6-4805-deb0-08df5c30d578
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:28:12.1409
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JTOl5t1/55KG/yZPJdXoBjB9P81xN0CIfejF/khri7BuNGrVg35E/g5ayFybnfBnUqCLLViC2HbMAA+p8l+jnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6099

On 16.12.26 16:45, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] net/mlx5e: default netlink IPoIB PKEY child creation fails with
>   -EINVAL
> - [Low] The code change in mlx5i_pkey_dev_init() (ipoib_vlan.c) is
>   correct: it now compares dev->real_num_rx_queues with…
> 
> --
> 
> net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child
> 
> This commit changes the check in mlx5i_pkey_dev_init(). The child's
> real_num_rx_queues is now compared against the parent's real_num_rx_queues,
> in place of the child's num_rx_queues. The goal is to reject PKEY children
> that open fewer channels than the parent has rx queues.
> 
>> mlx5i_pkey_dev_init() checks this against the child's num_rx_queues,
>> which is only the number of queues allocated for the netdev. The
>> channels the child opens are capped by max_nch, and mlx5e_calc_max_nch()
>> also bounds max_nch by the TX queue count, so the child can open fewer
>> channels than num_rx_queues. The check then passes, and the parent's
>> rq->ix overflows the child's channel_stats[].
> 
> [Severity: Low]
> 
> The code change looks right. Does the commit message describe the trigger
> and the failure accurately, though?
> 
> The TX queue bound in mlx5e_calc_max_nch() gives the same result for the
> parent and the child. Both netdevs get their queue geometry from
> mlx5_rdma_rn_get_params(). Both profiles use max_tc = MLX5I_MAX_NUM_TC, and
> neither one sets max_nch_limit. So both end up with the same max_nch:
> 
> drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_calc_max_nch() {
>     ...
> 	tmp = netdev->num_tx_queues;
> 	if (mlx5_qos_is_supported(mdev))
> 		tmp -= mlx5e_qos_max_leaf_nodes(mdev);
> 	if (MLX5_CAP_GEN(mdev, ts_cqe_to_dest_cqn))
> 		tmp -= profile->max_tc;
> 	tmp = tmp / profile->max_tc;
> 	max_nch = min_t(unsigned int, max_nch, tmp);
>     ...
> }
> 
> The mismatch seems to come from the default set in
> mlx5e_build_nic_params() instead:
> 
> 	params->num_channels = min_t(unsigned int, MLX5E_MAX_NUM_CHANNELS / 2,
> 				     priv->max_nch);
> 
> By default the child opens at most 128 channels. The parent can be raised
> past that with ethtool -L, through mlx5i_set_channels(), up to max_nch. The
> mismatch only shows up when max_nch is larger than 128.
> 
> About "overflows the child's channel_stats[]": mlx5e_priv_init() sizes the
> pointer array by max_nch. That value is the same for parent and child, so
> the parent's rq->ix stays within the array:
> 
> 	priv->channel_stats =
> 		kcalloc_node(nch, sizeof(*priv->channel_stats), GFP_KERNEL, node);
> 
> The entries themselves are allocated lazily by mlx5e_channel_stats_alloc(),
> and only for the channels the child actually opens. Wouldn't the failure
> then be a NULL pointer dereference in mlx5i_complete_rx_cqe(), rather than
> an out-of-bounds access?
> 
> 	stats = &priv->channel_stats[rq->ix]->rq;
> 
> The message also doesn't mention that the old check could never fire. The
> child's num_rx_queues is mlx5e_get_max_num_channels(mdev), and that is
> never below the parent's real_num_rx_queues. The check added by
> 31c70bfe58ef was effectively dead code.
> 
> A later patch in this series, "net/mlx5e: IPoIB, open PKEY child with
> max_nch channels", does describe the case of more than 128 channels. This
> patch carries its own Fixes: tag, though, and may be backported on its own.
> 
> Could the message describe the ethtool -L trigger and the NULL dereference,
> instead of the TX queue limit and an array overflow?
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
>> @@ -172,10 +172,10 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
>>  		return -EINVAL;
>>  	}
>>  
>> -	if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
>> +	if (dev->real_num_rx_queues < parent_dev->real_num_rx_queues) {
>>  		mlx5_core_warn(priv->mdev,
>>  			       "failed to create child device with rx queues [%d] less than parent's [%d]\n",
>> -			       dev->num_rx_queues,
>> +			       dev->real_num_rx_queues,
>>  			       parent_dev->real_num_rx_queues);
>>  		mlx5i_parent_put(dev);
>>  		return -EINVAL;
> 
> [Severity: High]
> Does this break the default netlink path for creating a PKEY child?
> 
> Take a plain "ip link add link ib0 name ib0.8001 type ipoib pkey
> 0x8001". rtnl_create_link() sizes the new netdev through
> ipoib_link_ops. Both get_num_tx_queues and get_num_rx_queues point at
> ipoib_get_max_num_queues():
> 
> 	return min_t(unsigned int, num_possible_cpus(), 128);
> 
> The child therefore gets N rx queues and only N tx queues. The parent
> is allocated through mlx5_rdma_rn_get_params() and gets
> nch * MLX5_MAX_NUM_TC tx queues.
> 
> mlx5e_priv_init() then runs mlx5e_calc_max_nch() for the child. That
> function takes the tx bound from netdev->num_tx_queues. It subtracts
> mlx5e_qos_max_leaf_nodes() when mlx5_qos_is_supported() is true, and
> it subtracts profile->max_tc when ts_cqe_to_dest_cqn is set.
> 
> Unlike mlx5e_get_max_num_txqs(), it does not check
> mlx5e_profile_feature_cap() for QOS_HTB or PTP_TX. mlx5i_pkey_nic_profile
> sets neither feature, so the deductions apply anyway. The parent has
> enough spare tx queues to absorb them. The child has none.
> 
> On an HCA with ts_cqe_to_dest_cqn, the child's max_nch drops to N - 1,
> or lower when QoS is supported and the leaf count is below N.
> mlx5e_attach_netdev() then sets the child's real_num_rx_queues to
> N - 1.
> 
> With all CPUs online and enough MSI-X vectors, the parent's
> real_num_rx_queues is N. The old check compared the child's
> num_rx_queues, which is N, so it passed. The new check compares N - 1
> against N and returns -EINVAL.
> 
> The default ip link add then fails on such hardware. So does an
> explicit request with equal numrxqueues and numtxqueues. Patch 3/3
> sets num_channels to priv->max_nch, which is still N - 1, so the
> series does not recover from this.
> 
> Should mlx5e_calc_max_nch() gate those deductions on the profile
> feature caps, as mlx5e_get_max_num_txqs() does, before this check is
> tightened? Or should the IPoIB netlink path give the child more tx
> queues?
> 
This can't happen because on a IB port the firmware reports neither
ts_cqe_to_dest_cqn nor.

Thanks,
Dragos
