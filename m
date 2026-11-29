Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953723;
	b=T5xIAdQlwYknJEOJ8+OSoI8JgSdi+q3YadlnFnmsgy2I3BKU7Y0v8bmSmAex/aq6F+85
	 zd4eA4aZicbxzkjLx61zqbcaaJ9+JwK2nfhXt0Nh6QQ7gTwd0ZX0tgapCOa8DUQB43ks8
	 deb0b9qGR1S9oiGBB2t/232VCUb4COVUtF3io8DIZjBEj8wkFJcV9tNpbg4q2ZCor2xN1
	 J8duzO3Xyuv72E3YMN8k2evHnMdByaAe+0vucSXFji1i6M7h1cYyF8ZOFNSBAo4DKY0oV
	 /7ZuWdQU1ov2UZfBkKpVOQlB9pcTlIgcZowTOLI3EdfVPmNjpF4efyM49eoEiFwNYqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953723;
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
	bh=CeTtmh+lmmPTfBRqpPClYKo10wz/xFPQZfuoriZBoMY=;
	b=xahFgNM3OeHpF7Y0heqcUUsyWspjcpOAJ6EvF+/Fdn1lH5SWn89kslkxmwlDUzfjHV04
	 AEffz1iZ1dAhlDpPuKKKiro6HgeeYlR+uZD1Wxl56refm9XYyFBKzHvBs9vkWzSJmndKO
	 S1M87yhjNzccHgYuvNIWanuxN4d7uQon0oH0yuO3emOQrsQ42IoJJ6Iiuk33M2s5MyfC9
	 V8IlaPbLWUmIye/G4wdIvfEMi+dk40nSVQpj02wCp/d9c1B/cjFPrLM6D510wbJzEsObL
	 55ZDloab8fV2NQHwd0VNI1SULrK8gKODm5MnJsZPAVfnsDS6Rm6oIi9Ju8irFmvAQPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cW1HE2IQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.71
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012071.outbound.protection.outlook.com [40.93.195.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7CA606A337
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 12:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7CA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cW1HE2IQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dk1lsxzZjXIIrZPZb8SnQEcm6qmmnGqVLIYhNB5CyE+Eyvp8qFxRcLSNF6FHyaPJ38836xxedYTE5nZzKCRhCxNRY9NrmX9oiLAmyxth1p521NSwiWTr5mLmNBiAzwIQCE8sWn197HJesiF03cOkqefMQHUC8w2kALJkk2s1rwotgJM1pNP/aQLgd8BzoeFpo1DNTd125CnagHs0teflGtwYCWyzv6sPwo3VU0NDcyptLj29q1RKtJrOHT43368c33qZYPCxbf95lGLii3c1E9hvRvvx2cWJSNj9xC9q1IVVOCO/bzR9ST9fw5T1jJCvsIu4jhYASVqAeH7+abLKHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CeTtmh+lmmPTfBRqpPClYKo10wz/xFPQZfuoriZBoMY=;
 b=OovZx+FMZm9g4etOlUW5HS7dpKAws5u68RCHuSp7ICnDcbgKOWjXw/kNTTOO7vKwxjg/99m9RogoORcMR05BNf7Q254NkIR4h5nduiVsz4OGZ6cMgVSdBI3Fmh1y4FP1FVlPATTX0FSJYANHd/Gtuu6+yGaKmTv/iH6NTJsKQ2zu5pGo7tGiXoyXMfiVjxh+4ERHBZj/zBBGdK78wRHzhuF5hZHmirygMwqFpz5HobnkOIqW1DA6kYXu0WXVJz9NDagrkjIkXPqRqNvrRU2eLZftxvc6fnZ2CraIo8pvgs3VW9pK+mZUm3wklQWkZQ1asnj9JvIOxuXJohd/CsBu1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CeTtmh+lmmPTfBRqpPClYKo10wz/xFPQZfuoriZBoMY=;
 b=cW1HE2IQrDdBksInhSnGgl83qJzD7zsWv6rVd/E5iq9caoxEuWor6p5E7YnpilRQ9apljInO9hVjqP+u87TAdPQaz6PAtbc1FD21Sr1i5nHXimDGh1wnKpkpQNzY1tNTUuUUFZSPL0EV1U4e0S/gzQKbvI4BsmZP/8RFB260v5kyEgY6Z1Ak026oee651X0K2cn+ceeS/Fharb1wexnbuv+qpCgWR549lKqaFbPncuEw/sHYGk4g0DHgVsXVPjtsFKZoPtZrJfLKxyAXpz+KL77P9p/om5/DXt6z/pxqqKGlXbMoVPMdKfXfIro47ujnRFeUGk/OqK79CqxCt6KqMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL3PR12MB6473.namprd12.prod.outlook.com (2603:10b6:208:3b9::16)
 by SA1PR12MB6704.namprd12.prod.outlook.com (2603:10b6:806:254::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 12:01:59 +0000
Received: from BL3PR12MB6473.namprd12.prod.outlook.com
 ([fe80::778:72e1:e792:df81]) by BL3PR12MB6473.namprd12.prod.outlook.com
 ([fe80::778:72e1:e792:df81%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 12:01:53 +0000
Message-ID: <c542a788-e34e-4f05-952f-c89be8e268d6@nvidia.com>
Date: Sun, 29 Nov 2026 14:01:52 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-next 3/3] RDMA/mlx5: Try pinned revocable dmabuf
 import by default
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
References: <20261128-mlx5-pinned-revocable-dmabuf-v1-0-a4cde143a58e@nvidia.com>
 <20261128-mlx5-pinned-revocable-dmabuf-v1-3-a4cde143a58e@nvidia.com>
 <sashiko-outbox-238737@kernel.org>
Content-Language: en-US
From: Edward Srouji <edwards@nvidia.com>
In-Reply-To: <sashiko-outbox-238737@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::9)
 To BL3PR12MB6473.namprd12.prod.outlook.com (2603:10b6:208:3b9::16)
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
X-MS-TrafficTypeDiagnostic: BL3PR12MB6473:EE_|SA1PR12MB6704:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cc5b0c1-46fd-4c4f-47c9-08df4e108e9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102130727099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	p1pdIG73UlQG+kT8PK5Zmqydfn8MVQ584E+28M3LJvoZhxIONG8Qokj6gdHsKKfr55Liz+ZojR/bs4xBo79fAqNp2sFCyeNKXbjEmCpOnJ1lrxvH3AS3GJkEFh9uQGlgsoIzRzx9g4qoNZ46YrFz7001tzhhkr7knRacDSHr9PFHcZ/7BteqJOa/PpbiSDDE1NxSRIwGAZcnR5q7FyytX7d3q9PI6m9Zt2AHO8oykIb+48uo+knuXt2ugZj5Iopa2dGYP3H1ckkyLu+t/xRivxu02f2ihoNw/4nZySt4pqw96UctdLPPm8uPWChIVx4PdkL51Z2nSLGPiDW07A2VWaOxPwpoJJ5cjFeyu14eS2llGRqMwpGI5KifL24JkVbD0mAvIWf5G5A07Avr95zmGXHqnleuHmwoa9HJthkGtLKPcgXI6RCZT45nYB4Nrf2CTk+roXlKEWzteXqIoTRd2/7e95GfhdFnO6fHi4lxnv+kTNq6qmYe1FLWaGkzjEidyTmGyP0QWj2vKYSicGZkEESuPkvPfjiVuyGhQbQfggB9rCjZqGzPalzLyv3vA8cMI+RrPMZWAS1HURSWOvXGLmfgoLgqyuhjWAC4HNeYKdkiSHzcC6+ugHLsRAHxw4bWJ45s+rjzVLEQUT+kNcBeVpIIOiCvn5CNeOBdZ1mlkeA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL3PR12MB6473.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V1J6WEJLQzJpeW9QaW9nbzkrTmhlN0JmeWt6K2dhTWxmcUdGamt1Wi8xODBz?=
 =?utf-8?B?VVBzVkp2YSttTEc5L2l3MEtOaGN6QmoxZkdXb1laaHkrYUVYZWdFVVhKSWlm?=
 =?utf-8?B?UHkxV25QbHp1QjBPWnNtT1BNRUdNbFA4MHJwbkQwU0dNYS9ML3RCb0tBclJR?=
 =?utf-8?B?YUgrbGI5UC9aTlR2d1NuWVkybEJCanpUWDcvaGtJalRGMmdUTXJTTzhkV2pP?=
 =?utf-8?B?MHFCeVFKQWI5RmVVcWREdERhUnpQTERrb0VtTTljZ3lxV1BycFRZeWZrUTlG?=
 =?utf-8?B?NTB0YmM1MTF2UWJVcWJtZEMwcTErYVg5S2o1L2UzQXhsdmxlSTZjeW8zZWFS?=
 =?utf-8?B?VU1aSkQ4UlNrM2g1dGVSbDhqZWgzc3NrOTJ5SUs2cjh2Y1A2bEFSU2E1dzZ4?=
 =?utf-8?B?ajBWSHRVcnFxSmZxMVp0V003eWVRWmxpSkVwZEFPWHJ4K1luL1NPMUhMQnRi?=
 =?utf-8?B?Zk9KSWxHSTdWZDdMeDZMSWg4UTh5R25WQjd6TDFSRFZQZmdML0ZQeWp4eVpX?=
 =?utf-8?B?cGRDS1Q4bm92Q3pENVAxZlJtR0pBNWoxUWtoZzBKd2RqOThiU3plK3dDVmI1?=
 =?utf-8?B?ZS81N1hJNjYwT3dLS1NDaCtqZ2dMOTZIaytKd0FXU1hkcGlTWk1paVVGdzht?=
 =?utf-8?B?c29DSWlnNXlWa01OZjFVUy9Ub0FGdmFhckRBUVhYalZRdTIwVndhcW1mZG9u?=
 =?utf-8?B?bnNualZFSmwyK3RIZGk0NUQ1eVdZZmxidUI2ZHBLR3Y5dVcrNFRKY1BqaEV5?=
 =?utf-8?B?VWNsNE5tT0haOHVVVDZxb0R5WnZuZm9paWorQWgyOEZ6SWZNWVNMMkJuTUh1?=
 =?utf-8?B?WVRTTEpQWjJ4b0hpdEozZXN0ZE53cEFoanZvdVI3VFhPTkhEeXhYbTc2Slpp?=
 =?utf-8?B?YkJxdzhiaFNWeW0zWnNPaWJPMkc4RU15WWxFemttbmdjN0Urekdwci9RWVZI?=
 =?utf-8?B?M0h0VFFOR242bWNkSkhXM0lGWVFRN2ZuQXAzamNyazZZeTBUR3duMUhMTnl5?=
 =?utf-8?B?Y29qWFBqd0RBUHZaMnZOTVg0OWltSGZjeTNBZVNnWHZoS0xDaHg4azNRRk8v?=
 =?utf-8?B?bVRXT2o5Q3pGWGhNdHd0WGkwL0hwc2dpdDR0TzJyNFZaRVU0TFRxTjZrblhG?=
 =?utf-8?B?Q1QrTXZDNGEvMklsVjZNZTh3dGc1a3JzYjRqbDVYRThPV01HYmVyL3FsdGJs?=
 =?utf-8?B?Q1lXN2JDZHVQclp1SndyTGVBeXU2ZkExQzYxWk5WeDdoUHRSL1NCbU1oNVRN?=
 =?utf-8?B?Wld4U1BMclNnREd5OENDeDJBc2Njenk1RzQ3WHRwVzVSTmRYc0tKTEdHWkpM?=
 =?utf-8?B?S0ROblRubjhRM3V0K2EvVmMxTmdEUjdEam5EVCt4eFl2V1FYdXA1c2xSS1VV?=
 =?utf-8?B?RGxRZ0w5M1ZQc2duWkNtU0VqY1duSUR0aFVsSTFiQm5SVHVUVXNEQ05qTk1F?=
 =?utf-8?B?STVrdXh2dFkrL0tOQXMzcnJ6MXNOZzkzczlxZU1GMlpNNEp4ajljc3pmQkxV?=
 =?utf-8?B?VXFJbnAxNW1yUU80TmZSUkZYTXVvY2lDUVNMaU9aeXd1cGpGb3dYb1hxcEpW?=
 =?utf-8?B?UmFJZDZKdkR5TU56QzNmY3liRmRCQlpYRjJRcDYwbTZDZjhqNGRSbUxKZ3J6?=
 =?utf-8?B?M1NVK1VXVW9FZGdCWUdnbmZQZ3h2MVV0QjhUOStUeDZkOXB3TG5COVp4QWtZ?=
 =?utf-8?B?dWFia05YN0JXWi85VFp2VUk3ZndGbkttRFRVTlljWDVWcEJhQ292cWI4Z20r?=
 =?utf-8?B?OVljTWVpOG9MdHpQTkdwOEFVdTZlWE55SE15K3RaSVFwZ0QzRnJ0ckRRcVVq?=
 =?utf-8?B?SjAzZ1RxUU51RzJhVHhqeS9UbWF0YzRjNnhHbnNYaytjckR6cENWV0FIOGdM?=
 =?utf-8?B?K3pxUWd1bUlYMDVQQlRES1ZKRzNWUFlSaEhkZkNOUVhBOGNNcDVqOFROTDdr?=
 =?utf-8?B?bG5SKzNSd1A4eElkUnRTNlRZc3JKOHMyTVgrSkFRamY3a1JKSlNQNlZXeVgx?=
 =?utf-8?B?K3lFSUYzd2JieXBvUHBrd0wyY3hsSExocDBvcEZ3ZmJHNk9JWjhWZ0ZpWFk4?=
 =?utf-8?B?cmtUNG9CeWNZNGpVT1lubDBJd2U3TC9oK3drcEwrMEZVTnVPSm5MVHNYZHl5?=
 =?utf-8?B?WlFXV3JtTDExSlo0VDlSWDd3NExGc25MZHBDaVExWHBOTDZ5bmJFWDlZUTB5?=
 =?utf-8?B?MlRFTEYwRTdLNU93TW5oakF1TnRhNDFDY2FQQVp6WllDYnJMMTBYZTdtaURW?=
 =?utf-8?B?eDhuQkZHQVVhd0ttTzZ5b0ZxREl4ODFTSjhFaFVHTFA0MTU2TDJITFQ5Qnk1?=
 =?utf-8?B?QWYrRStGd2JLV2tWeUlsS3lpUVh2Z1Q3TjFJSVN1R1FLOFU2TEYwUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cc5b0c1-46fd-4c4f-47c9-08df4e108e9b
X-MS-Exchange-CrossTenant-AuthSource: BL3PR12MB6473.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:01:53.1332
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1sdsGCmQh1GA7sDp8vmsYsr74qQn1yfxZUjjzAJMGwjyN9QxU6C5QGY2LBtjLpGsfZpEubt/8UZ4sntFPUuRgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6704



On 11/28/2026 3:59 PM, sashiko-bot@kernel.org wrote:
> External email: Use caution opening links or attachments
> 
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] RDMA/mlx5: user-triggerable WARN_ON(!page_size) in
>    alloc_cacheable_mr()
> --
> 
> commit d5740621fb40d604a240c4d889b540a19d43d88d
> Author: Yishai Hadas <yishaih@nvidia.com>
> 
> RDMA/mlx5: Try pinned revocable dmabuf import by default
> 
> This commit attempts a pinned, revocable dma-buf attachment by default
> when registering dma-buf MRs so the mkey can be sized exactly, falling
> back to movable ODP dma-buf import when the exporter does not support it.
> 
>> diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5/mr.c
>> index 4bd911e0596c6..55e6d8656692e 100644
>> --- a/drivers/infiniband/hw/mlx5/mr.c
>> +++ b/drivers/infiniband/hw/mlx5/mr.c
>> @@ -430,7 +430,7 @@ static struct mlx5_ib_mr *alloc_cacheable_mr(struct ib_pd *pd,
>>        struct mlx5_ib_mr *mr;
>>        unsigned long page_size;
>>
>> -     if (umem->is_dmabuf)
>> +     if (umem->is_dmabuf && !to_ib_umem_dmabuf(umem)->pinned)
>>                page_size = mlx5_umem_dmabuf_default_pgsz(umem, iova);
>>        else
>>                page_size = mlx5_umem_mkc_find_best_pgsz(dev, umem, iova,
> 
> [Severity: Medium]
> Can an unprivileged user trigger the WARN_ON(!page_size) right below this
> in alloc_cacheable_mr() when registering a pinned dmabuf MR?
> 
> UVERBS_METHOD_REG_DMABUF_MR only checks that offset and iova share the
> same sub-page alignment, and ib_umem_dmabuf_get_pinned_revocable_and_lock()
> validates offset + size against the dmabuf size without checking iova.
> Previously, dmabuf MRs used mlx5_umem_dmabuf_default_pgsz() here and
> checked mlx5_umem_dmabuf_find_best_pgsz() later in
> mlx5_ib_dmabuf_mr_update_pas(), which returns -EINVAL without warning when
> page_size is 0.
> 
> With pinned dmabuf MRs now calling mlx5_umem_mkc_find_best_pgsz() ->
> ib_umem_find_best_pgsz() in alloc_cacheable_mr(), a user-supplied iova
> where iova + length - 1 overflows u64 causes ib_umem_find_best_pgsz() to
> return 0 and hit WARN_ON(!page_size) (likewise if KSM alignment constraints
> clear the page-size bitmap).
> 

Sashiko is correct, but it isn't specific to this patch.
Since commit 09ea6837a043 ("RDMA/umem: Be careful about boundary 
conditions in ib_umem_find_best_pgsz()"), ib_umem_find_best_pgsz() 
returns 0 when iova + length overflows. A regular user MR, and rereg, 
can already trigger the same WARN today with such an iova.

I've sent a dedicated patch[1] that fixes this.

[1] 
https://lore.kernel.org/linux-rdma/20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com/

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261128-mlx5-pinned-revocable-dmabuf-v1-0-a4cde143a58e@nvidia.com?part=3

