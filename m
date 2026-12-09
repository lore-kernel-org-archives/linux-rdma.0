Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842267;
	b=iudE+zGouO0AEubYPaAo7kfaN+ckNReAr1a7SRKJ4HRZHfcezo9U8v3vPJ3JAHETZltU
	 hxVggNd2sORkCG/ji8eB0CtPNbprqGTN1zOJpDJ1KS4Xwz8GsC1ltuL8Ny1y39JVwu12m
	 reP2oeXBDnI2hncsBDV4VQaxw4E0Ju9n5QhybUYM3qaYP6kq/ixmtjaV1j8x4kwJNk5ds
	 8im57Cg7E1Pj3UVzoBHdjrcoWZ1BaxsbAP1aL4QbXR1YGOzTBSZ5Vo+cBEKlHqlRHAans
	 5fy0NmdZ+5pDBcmZwCFwfP5sQALkzfRb8VjXRPkr+u9GBgEGhrGtH7KBdVtxUn0OTww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842267;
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
	bh=yR13U14RKaJU8RgS58v4fAr7h/HuvRsoQ6L5KVZSEUQ=;
	b=3NKi+Y826k6tHSQvClebSR8s7m0ZOiGyxcC1KSkcb/W86zRgeHefQ8qt7baCW+z6RkY2
	 +QXmBZN/CYg/8c0+PmMyUK1gvy2Nd7dSRgbmAWGe8l6ljCWiBIc4xQbWBCC3m5PkMa4kV
	 a6+JqrGyELT+AI5C3/YYJY23MAlpSeN5QswqfMccREQ2FxXb+j4PmfUCQ3o8oBsxOZfKP
	 0sF8XluDssQ39fhd/dGclpOEFQRPAimBjXmXGRy1HU9A1FDqBXs0vP5H7TbfZc7/sCA5H
	 1kSR28INB0yLL/EF2O25Oo2l7jnLoqlKErEGHpIUUctEo7/vbCy6Utcgxw+jriHKl2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PB+ucb1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.31
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013031.outbound.protection.outlook.com [40.107.201.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9D6606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 18:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PB+ucb1h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kXf61WyioFrrzbXaotavAcCZSgVpxqoAh5p+8ptPyz0JhslrxrfJSTkY9A1PkF+2e6tN18cf1Oel+kHna//5/+/uPDYXeWzWDEbQD7KmjXc+PA9R60L8yn750B8sWjRQ3XmDrLMY5iN0UzJjOAOZzZkLeq6z5a9THkaVdlD5qIsSGzy+OUvx1z4TnRTDE7fnrqhbFJABpaKG0TiWNrnAjgJyWTvo9Md3v641LEqD5EQOYjJrjmHxE1LPU2gavT8Y2/opzLqO+pLkdaNlOmbUbudT9+OzFIGYZFJe7ZU61LfhtbIVCcQv0RjCJuUe98KAUuQQ8qtkDfT4TJGrTUj0qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yR13U14RKaJU8RgS58v4fAr7h/HuvRsoQ6L5KVZSEUQ=;
 b=rr5nVF1x6S4RJ1soUxWsOl67kXLO07E+160kI2zcRfL4Netl5uSewc7DHwl/fCxlyUOMy4IhvXKX+WTWXSjzTBmfchccUTYK9OiDAvui+djqjRRBallPGU/khMk6EF23hMKf1ylz3pizA66s2+bS+vzTU1a41H1KCGFSBl4qLf/Xl9UBBIwMH5mDlgRe3bsGTV7DkwdWkEHCi9ytNoflZCQifDyb5hSgzxrFvpqO838QtTUyFvVzWfREH4zdNmwnVNKEv4HlHXChfrSSeaLU2ynh7iPOWafmsxidhWl3e2VhDxhYCS8KrKm/999dlIiT/4ExXh6ggZyVsE3Ho3QT/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yR13U14RKaJU8RgS58v4fAr7h/HuvRsoQ6L5KVZSEUQ=;
 b=PB+ucb1h/miNt6v+xjRaXbs1IgLoOCOxySxpgX1m9dm8vcTR1tqcbMZIBl6gYaulntSkajmGVPLtJobmf/5d8J1NlUkmnMDBOWkZA7xnvW66pscXjImxfJ1/Vc8bhFpeP1xRbNGFjLvnugVAwntj6rIrQidS9BZMNSYA+MArdIhzW0FtAALcN+8B/wsX50jTeJWTgekLyv0nYSKMihPIGphpzzoBMSIlJeIPvxCu8iL/UJp4pEHIjJrZBLZlHoBp0K0Dm/9NiBe/FTtGDwtLw+R6lp/C3Fn+vcmfHQAL3yLBR2Kfeppty4XmGXErzlblBlfeZ2JfoYAr+13xx73/Pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB6089.namprd12.prod.outlook.com
 (2603:10b6:208:3ef::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:51:03 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:51:03 +0000
Date: Wed, 9 Dec 2026 14:51:01 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jacob Moroni <jmoroni@google.com>
Cc: tatyana.e.nikolova@intel.com, leon@kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-next 1/2] RDMA/irdma: Do not flush WQEs when a RoCE
 QP is moved to SQD
Message-ID: <20261209185101.GB1860667@nvidia.com>
References: <20261208015538.1050656-1-jmoroni@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208015538.1050656-1-jmoroni@google.com>
X-ClientProxiedBy: YT3PR01CA0038.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:82::9) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB6089:EE_
X-MS-Office365-Filtering-Correlation-Id: aa262c06-7e10-48b3-be9d-08df56255fa8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|18002099003|22082099003|10067099003|261021123027099003|261021135927099003|261028144727099003|261022105027099003|261102123227099003|261026121527099003|261022075727099003|261021130227099003|261026130827099003|261022115727099003|261026140227099003|261021121427099003|261022113327099003|56012099006|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	iazaD0DyJMjRMJxcVL9zsOllqw34LNLCCSZYWSzodc/kTakE1XnUo1hdqFsB1GIviQMj9LaX9eOLtTZisKba9AXrtf9wgp+ikLQT7xqqVFpoaEvNR2cTwuUClJ0t8WPEqbUYQw+bnQJ4FK8umbm7mh0LrFN/QWF91Xwn8YB9GJNRZfefzCtuzRw6rYSBAdD0oGmLq2yakM8wgguywihGjnaEHUfgC/mwGiAtt1wG4wy/A9HB0fV0kPC/wdlNn+hRTf/td2BQKNb16dpA1A6/7ULQyPNUV5dHoHn9wO62xkgQe7tFj+85I7TmtBao+VULMajAxPAiUZWAHDK3Ta3Nm4iz7uedWTiHGIka1lXWP8A5mvgLXBvXn1fR2FJyRNsfYuyK47wUfeE13a9LiFpU933KTNjHDQOeZm1yJVCVKX2MEIrhG1+S81vPJ6ZZieK3fDS6ez78SX3J5/ea1nGUpHAoZkCzciwmjtgRUW3zAXyEYXe9hRCHPEEMH7p1Vpn6ZZSIx5t0X/oRYhkwJEQZKV3WU47URRgEbj4dHHmoEg4hmJTInFqmGZHKiegFzfFU2nFOlpOi5uSoBBNDIE+YxlBI1cZK8UfdNJWMu+PkFNf9wEU4tODgXInxpHEJ1DagxgSdHcfI88xt36Vi3Hq0+n8aOfLDmPB2caP9tDIdtbw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021135927099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021130227099003)(261026130827099003)(261022115727099003)(261026140227099003)(261021121427099003)(261022113327099003)(56012099006)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YMvgf5YPonAEcnbTfroi+Z9zLaTM5W9ai66vd1tLVUIhQpeEgqbmNrE7fHia?=
 =?us-ascii?Q?GQ8+UkqX0l6mxtbXeuj5kCcbN5yLyy6X5Yd3TdzmArLpBe6SdIcr+8GPRjVL?=
 =?us-ascii?Q?vTw7ELmtgz25NXNYA1d0zG2ZQ3zzeH+RK2C2yFLSSsc+KopUFxtlxuMYkess?=
 =?us-ascii?Q?+vculKxQp7sQ5pElGO2qRNZqQlm24OsFgvUAeoztDd/G51uGBqHE3cYJim3K?=
 =?us-ascii?Q?52QfMjwtj/mRl5OuFJ1tJUKv4C3SLLJGaPfLIKBTVdmjuSo+DVayR24IthIT?=
 =?us-ascii?Q?zdPf1ElGiGQddBTdMAeWS/dHXVVmGGcGIj9pDThXggTjT/nytiDyh0AaOK87?=
 =?us-ascii?Q?JtL9eF9+MBt7BT/H6KISrTsbv/a+JrQHMHHb0oSwAoXuVa2Wm9rAMAz8udbb?=
 =?us-ascii?Q?ktsV4Ei+udGgENPP2MKSAOf3FB45Izc/fe2L/0TJTeBbYDGcxlIv34l1RNl8?=
 =?us-ascii?Q?6UWbmmWBP+Cz6XER3K69lDQEpPHOSnlKhOJ3DgKDu6l5sCesS1MWMruwyBT5?=
 =?us-ascii?Q?4L7wov4iA034K1Kvqa83proKeEGWvo99GWZukLDfjxBlkLaMW4I6jxoAywZu?=
 =?us-ascii?Q?7VCWfojcaOQCJMziUt8AV0lUbUbxdX7TfGZQPR9DclBQuhvwfvShfcH5t4wy?=
 =?us-ascii?Q?l2lN9gfnIAmFpNGnKT7eFB0hJC+vFJRKSJ6xqDiPacemo+rc6828wAIvppP2?=
 =?us-ascii?Q?njzh8hoLs4DpNpAKJX6+0vJ1F+E3w14cp0+fNICeEA0SbDUhNDkoGY2eaEt3?=
 =?us-ascii?Q?xgLII36rBYHq0f7hqHgcIHCnnFMbO/PXCdy6QON+4EGWDdXnOQHqKqJDECU5?=
 =?us-ascii?Q?EUa6b/F4frHTloTYfJSv9qE1dPhEcSEuJqiJfq6eu4PMY24bLKmV7uIECW/0?=
 =?us-ascii?Q?sbwnkpdMHXo7cdkmUNTDrY4Ovf39WnnSqc5wjbhswPpCgP44uJWJ6FiJxlcy?=
 =?us-ascii?Q?JMnx7nF5tepAqgE/wnn56K9I6Uh5wNp03cmElOCPr8LZ288mvMv34UUHySGH?=
 =?us-ascii?Q?Ho1t8bQmz7BNZ98TtAmNVwvA/Y8L7Bf5+8yGX+JDQnE0CZ5uZcmui8Bn3p+W?=
 =?us-ascii?Q?qyaxu6Gaqcu/cEUwFFfdP255sCbSU+JCBjaKf3JHTYAP3XkWC7Q2F8HbLoX/?=
 =?us-ascii?Q?j2YH4o9Lmv/0mXz3BN0rPW5NEPAVkTdofeIdpsPVmqIpUV0j4/Oq/4+QuFYt?=
 =?us-ascii?Q?wMkK4qKx7tRgOTqw04n3dQ+i9PMDHefXuc289IYtq+E6HH3KqQZX3JbaOSdc?=
 =?us-ascii?Q?rid1roqgN6oURzC+PSu5iiiqYKkwQxcykb+Qs/ub/IYKkWq0GWMdvP66yREE?=
 =?us-ascii?Q?55BmoW0MROFj3qHLj7hxqErBs1f+f0EirWo3gR/KHeyDZcriKNQy5T2pJkNZ?=
 =?us-ascii?Q?rAq3BqGpREm2dq0FAH8iYqGYoWSpWUSHlY0Y1fQQOu7DrFXo1heHPIMf4Yvo?=
 =?us-ascii?Q?BT2e5Wt/vBmq8BlLZPAZEMLSae3U713w2atLOttDtuxNJJnU8q4ge9VBuxAO?=
 =?us-ascii?Q?BSUY2ECxBOop7KfDMahC3bSH2YErqg7oeE49l8MrYBznDBL9iKwOy2T40u7o?=
 =?us-ascii?Q?8ycPzmN8CcMcoCI/R1I1emZwdTFWDniRWkwOhwphS/pvnd3G6K4wMzMBUTq3?=
 =?us-ascii?Q?2w3pHc0lYJpFnuOlrPUJTAWKCv34jWg8ws+kt3iZrDXQEWhZaYmSPEzIP/Fo?=
 =?us-ascii?Q?0VDBoVsS38ZMYN1EDqoTut6wptLhMjqODN8FaayS0UlnUy4u?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa262c06-7e10-48b3-be9d-08df56255fa8
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:51:02.9496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2rSAeB1jvNijweYu39HLBmzUHJZnBW9qr1s4kvyWa1itP89usPgVwiu4yKNd5a/c
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6089

On Tue, Dec 08, 2026 at 01:55:36AM +0000, Jacob Moroni wrote:
> irdma_modify_qp_roce() flushes the SQ+RQ and sets flush_issued
> for every state above RTS, including SQD. However, for SQD, the
> SQ should just be drained and suspended (not flushed) and the
> receive side should keep working.
> 
> However, the current behavior results in all posted receives being
> completed with a flush error upon entering SQD, and no WQEs being
> flushed when the QP finally does transition into error because
> flush_issued is meant to be one-shot and never cleared.
> 
> Fix this by only triggering a flush for states above SQD.
> 
> Tested on an E830 by:
> - Posting receives and then transitioning the QP to SQD to ensure
>   they were not flushed.
> - Posting additional RQ WQEs on the QP while in SQD and then
>   transitioning it into error to ensure they were flushed.
> 
> Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
> Signed-off-by: Jacob Moroni <jmoroni@google.com>
> ---
>  drivers/infiniband/hw/irdma/verbs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied the two patch to for-next, thanks

Jason
