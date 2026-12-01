Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145684;
	b=H6b5K+R/B5Zm+HqNxBzrC4MEoxgKf502XJUBn/KBxtDq9ULtReuNQyeStyX6eCwejBOi
	 mcZn2ttA7qz+oL72DWTgMQOSkydBVk9ZLUn+7y2v8s3iXVS3uAHa8ZXgp84ubTDBT8yH5
	 +8i7XmDdKVZtGtimw1MloJLMEAuIkQtsOIgF0q+Pryvsyjg6TkkJk9aRWuhCspRcfcVeb
	 W+MFpmCmWR89DspQRV+mWMuOJSRvWIWueq8W66lHp3m607M8EaDKTfPV9ZoQqGOE9QAki
	 5TbyqZRbNNgnX04iFZrVmPzaPkQxwfZ/SKTtxjhBbTsirMm4cBlAifB2gZO060XZePQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145684;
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
	bh=+4rQp1QRCpNpJGx0CTjJqsmaI1MEhBZNOqCVHIK/LBE=;
	b=wMgfsrK3KGvlDlKp1q0GCxBPz/uuoLcvfFTlJIQUjlRAayidAP6+bJy5gdDZwUZAVE4C
	 OTPmgnQnSZ/XTIXoerT0qIuLxMqFhmslEXdwC8b6zeWyyQEYZ3Oq4KrN+gWS1FQxs8Lj7
	 Lgbv31XUhpNM1+yCPPwQCCA77LZyEwabY1DvNtc9xXwv8S1sSwOK7JXDqna0040XVhxq3
	 xgo9OVUQPmyPpmYneIf+Do8SoOg5RwlizULu42r/nTj/0bh+mAqJRRHNdZ4odWLCXXbER
	 x6/2Iqd94FIEdZ/I4gPJAy9U9JeC2WCTNSDRgw+/qy3pl23P0WbgFnTJvfsJLDTALEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=njNcqzLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.49
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012049.outbound.protection.outlook.com [52.101.43.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B34606A320;
	Tue,  1 Dec 2026 17:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B34606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=njNcqzLZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kednFYq4nQ7DNJlGtv8UZ6XO+mzrHE9yDZok2CwdqrFJ5ctKDw3EdbVazqxKc3L2hzXZYP7ARVEwRfVTIf9aosoo7KyQYCJwF2k8vmbJqejAjBxGO1tyLBMg6Yy2dPZseTBsmlBWGFWdromk0c0O8jgNtrikkBwVPeJX4Z2MfTdpb3USOgC69id+MHAyqSq2aCt3Ex4qFXKwbR+u1qorMvDNWRkNijXKtlHXbz+VEc6LN0lBzJrLO3RC52eW0n/JRvDfBURDb4x7rnMyN31MHMv6cyw8i0X5pmM6Hvs8kvWNDZm8lztVCV+AQ1+p5QvA0v/x2C2olKIu6WNLJBXDbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+4rQp1QRCpNpJGx0CTjJqsmaI1MEhBZNOqCVHIK/LBE=;
 b=WyP11LBBviIvp9s6p22NpPjLsTzTBmertV6CVoQjmr3gJmtlh34RyoiAusQ6282JSQtgvIUAly2zAV2FnQNTur1qi3nTGO1JfInm1GhdIuUTa0UsiUvyG55pwMSNHpTB8gxFCHGv6cKVm+AJ7CNozwN6zPpffChf9M82nDdjeVz3X9UDESb+zw01mVEMr3LWxx/fbOSyRKxvLgU1zbjF+Gq8Hf1N0hVCWFpg+Tb3+/3H4kuoO/XOcJcKhbztGSERp7OELi9X7cR361+J6OJcuf2nCDxwVK3A00UJgWnMaZ1NxfzhDJjVSlzliQCVWfdcv0Hd5uuk7lEdfpRDcz2hzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+4rQp1QRCpNpJGx0CTjJqsmaI1MEhBZNOqCVHIK/LBE=;
 b=njNcqzLZc7MXWrHpL/uTGnPkZXXqrzuFsTXfddvtFVhujRquRozLi2ku6gqcRt56WMYBV2oEoisuoF1CgLnIgc5zCZIOUcmlTKQ5j1IltszrHBoDSmNodYctu/9VZcQjchAHdRjIrGjkr++M+UKW8CtX1ST14n1Xkd3+YZwrkHGKbE7JQeTd3n8fhGJeqeqPjI1VlY98sLIN6X+AG15Yype6xCwGurZjbsKLYmd3JL9bBNU6OjUzzJa5CAdt/0B9j+53txppg4eCSGn064h+19F4gbemDATD8m/fGjHil8CcfOyuTXvtRP3rg5SRoVHZ9iU5jqKiAn6PALkfPUGa1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by SA1PR12MB7248.namprd12.prod.outlook.com
 (2603:10b6:806:2be::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 17:21:14 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:21:12 +0000
Message-ID: <c63183e5-0c6a-486f-a8a0-be0302a910da@nvidia.com>
Date: Tue, 1 Dec 2026 19:21:08 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net/mlx4: fix error propagation in mlx4_load_one()
To: mdshahid03@gmail.com, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261130024959.13483-1-mdshahid03@gmail.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261130024959.13483-1-mdshahid03@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|SA1PR12MB7248:EE_
X-MS-Office365-Filtering-Correlation-Id: 51bbd5d3-a3f6-4b51-b210-08df4fcf7f31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|6133799003|22082099003|18002099003|261009223027099003|10067099003|11063799006|56012099006|261022105027099003|261021123027099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	5iGJtR8SaSBFZQkaIvGuy8aD3Rn9MVI4CkULULwWGSZCYSOcG1pGL5Y9wc5AAoakjpeJ6iZOQNV7JMj867IwbAI8lVeifqLykkLxUGevists9lSuiiUF6yLa9Hh2sABmztKnKtHTBWkV9FSXqWR+htK6MS/SS+RqciS762nqBMeCKaJOSv2JQTQ1KlgyPZkL8euv46zKcF8VdH6EEn6IAp/7dtyyGLGuBdmbUCZtVec5zOgHrvFcU+6k9jwp3Ph4KgFhyRw1kOERgg6irSeUc20j4nROh1flnEG2iRjXAkmx8yoMP5O5YaYv2CgCqD1g6Zs1jFmybJG6KZFNLeIzERuMQN02IBDQMHTSM7/8Wx4IFdn7OLdYOugpHVUDf9guMG/kPCEZdDLuvHcVhYu6ptyhyIGmG3dPN+ri5eoudH3K90BlcDV6g7LT3GVHS7huwAfcSEDp81p3vZ/mB4VJuYqgY4QaPeeA/OhCSnE7N/oOWoeqwUc5kv5yAp7roxwygk7kJyxgvB114ukT0vyGiXfjGrh5AyWXr04uOwITATvjewW3ohHD+3sQy/zrjSLl9nlMVOTyqB1TFo0Ki4fmcXeA0nvogRboo39Av8VesxKRwWt1uShqkfVfNEnq0/BC1UWyJKdLveBGFFPyf5XZNHd/l/+RytJdFPAQyRC0ioA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(6133799003)(22082099003)(18002099003)(261009223027099003)(10067099003)(11063799006)(56012099006)(261022105027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MVlBYzQxaitWZjdDM3dJMGJHbmNFZzZTRGEzOGJyam53ZXNNb3o0ZTdJakl5?=
 =?utf-8?B?OUZkbjk2V0RYMnFJQVdvUHhlNGZvdGw5S0FWZFJqL25GemtWb3JaaUNQQ3A1?=
 =?utf-8?B?Q05yN3l6enN0K3cvNjg5ak8xNloxUUgzWVFMNGE5VGFUZG9leWNwblBKei91?=
 =?utf-8?B?cHRDRmovZm03OUNBSDBZNldVdXFOaVlTU09IVkU5YW5jTFVlZmlKQ2pqbjB3?=
 =?utf-8?B?dEJBbFBNRWRkYUdvbWpDc2xodEJRK3hSMHRhZlVWYWZISVV2OEtXMm9zYW12?=
 =?utf-8?B?TmpiUTZJMURERkxOMmZqQjBDT251NkIyUlZra3VEZ1ZWNU4wVWpFOHdZTjFB?=
 =?utf-8?B?bG1yeFN2SkhXa2FxUmN3UTJRL0FVcmJyZFQrNUN5UEpKYlZZOXFrZG0xdVQr?=
 =?utf-8?B?WlF2UVk2cVlsYUQ4RUlVdEQzUXFkRmd4OTh1eWRPQVZIQTVZSnIzM25YMDBP?=
 =?utf-8?B?S0RiVHVrOE5OaVp4WlIvdmczZVU5TnhiS1NYOUk5M1RWc0NMWGdDeGYreU9w?=
 =?utf-8?B?TkZtN3Q5MWJNQ2RESi8wSGo3bHpleGRQS3VLZEFiaCtyajFVRXZTZmQ4N2ph?=
 =?utf-8?B?Sm0xbkUrVHZKdkFDeENuOGxFWkxKN2xadFROcmNZV0FwYjVNTFZseXJPNVJU?=
 =?utf-8?B?d0IxbDBUQThyeFl2YmhCeUxwRFE3UkNLNEV2Sm9LQkNubW94T2ZZN3lCMGFa?=
 =?utf-8?B?bFUrODhIYnA3VU9PSVdsUzdOZXA0S0ROTk8rOEFyZko5cGRZZVZqNSsrQnBX?=
 =?utf-8?B?K3BsL25oWWkyTFZ4aDFrWmVKMklQaU8rT0NGRUVPZkFSUmZPTkl1VDlNYlox?=
 =?utf-8?B?WGxSSEp6eExDNnRQbzJEemZGMGU1RWVOcGxVMDNWd2E2Mlp1dDBVOWY3Q1Fy?=
 =?utf-8?B?QU0yTnRSQzlES0pVN2N6cU1OL3BSbU1nUzZ4Tjh5bTVBWDYraDdPajhtbXdO?=
 =?utf-8?B?TnRabTRzTm9Xclg1STQ5L1JNYnJZU1hNZDJaKzVUdWRxSUdabFA5OE96RFB4?=
 =?utf-8?B?TjVJMUlVdDdhVGl3T2pRbFlXeHdwYzM4WWhBZVZLczRHTHNMUWlxd1RTeGFV?=
 =?utf-8?B?SllYdndmNDFKTWNQUDlacXFEZ1U4endCaDVrRENML3ZNeG00YXJ2TWtaQUZ6?=
 =?utf-8?B?bEg5Q2ZlVWM1TlhRU3lwcEFtK2IxbC8veXRFSXdXM2wyUllQQXJTMU5hWVdp?=
 =?utf-8?B?Z3M4WjVWTVF4QU5JYi9XV2R2UzdPc2M2bnpXd0dtUzByT3RRMUk3WWRlRUVw?=
 =?utf-8?B?RFRhYm9BcTdURWRtdXgvQUlXYUZSSlp5TjVnRmlGZHdablZwMEdSNWNYaGov?=
 =?utf-8?B?NDFzSUM5aVA0YkNJeGE5d3Y5U1J1VWptbmYxMlQ4em82dzhDZHp0MUN1cVJV?=
 =?utf-8?B?UWVvRXkyUFpBM0NaUWRRL011MHNjMnE5Y2lXcVRML0dXWkxDdmdpM1Y2UHZI?=
 =?utf-8?B?a3kyVTh2eEphRDZqS1FNT3NTV0tPQWdGc2VoRVh6UmpmU2s0M0Y1LzRFbity?=
 =?utf-8?B?T3dENVI5UGM5R3VXd1dkTUV3cXZVMEhydzZLd1h2a1pnS29Jckx3N3pKcSti?=
 =?utf-8?B?U3J1c1BRT3pyeE1OUFR1ZlMrcndZeFFnTDF0NUVxcFc2Nlc0MkJzZUFBSU1i?=
 =?utf-8?B?TDRhdXVGbEVUTW9aTitYcmt1dE9pellJYitTMFpoS2VXSjdsTEhoSExlVVRv?=
 =?utf-8?B?QlVxSE9UZ3IvenRtdm1SK2dBdkJpWGRxQnpRdktjWk02aFRFM2ppaDFvcERs?=
 =?utf-8?B?azR3Y294Z1dHbHVkRjIzR3g1UFhSZm41MUR1T0JHeUJkbzZMNi93R3JoMUlB?=
 =?utf-8?B?MHh1QjhkYStBbU9pS1hCOHFYZDl4b1E4YytXN0tKdnJXNzFqcHpNQTZwak13?=
 =?utf-8?B?Zzg2d0dtVGJlelRuakhRaVJNMWU3VGZFd2QrRVBNM3pCMW1KalZjSm4rbE84?=
 =?utf-8?B?eGZCQ1Y5ZFhwclk0aDhTS2tFSkZOWEZzMGVOUjFJMmppV2FXSGdyM3VqOG4z?=
 =?utf-8?B?M0lDbW9teGZsK3VudnFCWkdxMDhEaWtGL2daeGxuU0dqVFJZd2FScCtCMmVQ?=
 =?utf-8?B?M3dTTmpKMC9vZDhMNHF6OEdrL2x4ME5hdU4wT3NqZ0xrSmlRcGZKK2U4bm85?=
 =?utf-8?B?clBDVjdhMXdueUZjd0Myek1sNnFvRE85aVhoYThjN285OUJSYXpDZUZCck96?=
 =?utf-8?B?U000QklaSGI3QWhQeGVmWGxRdEJkNWpOVFZ3VTkzQ3RUN20wM3ZqOHJ4NTgw?=
 =?utf-8?B?MlRtR1dzcU5yaTJuWkdIbjhyLytXV2VWYWNQYTJlVUpvcUZxVXA4NGVRWXVy?=
 =?utf-8?B?ZTB3c3pJRDFFQnBXMGUxQWxBc0RXa1lNcFM1cjFralpYb2ZlTmpxQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51bbd5d3-a3f6-4b51-b210-08df4fcf7f31
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:21:12.2344
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: joT+LnGqwPlCTMOgRYUkOVf+h2qKOIle74xqe3KGDs62PFuH9682YKzEEfcvjdjNyn8a47VJbxNk871KTFYrOA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7248



On 30/11/2026 4:49, mdshahid03@gmail.com wrote:
> From: Mohammad Shahid <mdshahid03@gmail.com>
> 
> The return value of mlx4_check_dev_cap() is not assigned to err at
> two places in mlx4_load_one().
> 
> If the helper returns an error, execution jumps to err_fw, but err
> may still contain zero from the previous successful operation.
> 
> Assigning the helper's return value to err ensures that the error is
> correctly propagated.
> 
> Also, return -EINVAL from mlx4_check_dev_cap() instead of using a
> private error value for an invalid VF configuration.
> 
> Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> ---
>   drivers/net/ethernet/mellanox/mlx4/main.c | 12 +++++-------
>   1 file changed, 5 insertions(+), 7 deletions(-)
> 
Thanks for the v2.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
