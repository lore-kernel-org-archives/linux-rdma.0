Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843701;
	b=2GDKlNH0KSlrKK22Sca6gbcXWKS8BEN4saSquXjbVAi/6YeRo/twVSrjJmx0PJ16N43a
	 3Qj5O5HrMX1opqHsA8GdE61Qxs18YD2R2Y7XXjchhIK/W2DuIfvftOX26eWdxSoX20wmc
	 U9RB3uDno8DR5I0KLHMBe4Py/pL4gWb+ZD+0r4CTPKyH/Z08CldqL2qvZAaI7nBKO8nD2
	 ybFG7O7Dsu0RdeKd/31uotlM8IJ+0LmsFy9u5UY8YobgDVbUf9xgjPDjiwy4CEai6MeF6
	 BiaSAoZEog8Ygn0JLvrFcYD7BXiYpKxJsFEXrltNwgDIM0XEd+A2yo6TXFpbC/zJuzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843701;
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
	bh=h0FFNPREE80LG85uUHfXgjxL8+VEy7OZKaxtOOUPnkY=;
	b=P2yTT4golTgXT51O7FH7Vzc/01ziqzLEWW5xRVcnormD3/q9XMzNLkgAJlmQeLKNRXUT
	 Qa9Day+BKT15X0b5x35RV/33z7BnEjk/MfryFrZGT93yaZC4AFYWC/9wqRDGNOFJrjLAV
	 Iyj4CcAE572SHPXXEOgbzEl1y5409cd3Rx1X94pGooWrHvTqYagXOeKaUS3S7k36ksaau
	 +XJXJq+Er5q0GNXPkx9eej4wbF7e74krqsxPzNLDuQrlDT8bewuGMmWS66GM5JSy6Jcl+
	 OsUVFtusASUzK+YvVL3TYQZrkRiZieQcR1E+NENaTM8uGggOhSr8H4w71TCff9WyIQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fiRB66Tx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.70
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012070.outbound.protection.outlook.com [40.107.200.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F949606A329;
	Wed,  9 Dec 2026 19:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F949606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fiRB66Tx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uYw/zd8AcrOB5sJ77AMPKRWl48QI8BU6Ww3WLzIfz7KVIgX/aLakLUL9UiA4MXtJ5pCd3uKCRQuXbcs+0bNXufpriBD69QgPyFBJSKEy2KgruHjx9xhANQD8el1a2ORZOrWJ1XqWELzd8b8jAwgwLk5lXZQ42fNrR55QzoISg2NULgvbtgWDNQ+d+7fT7l1wbYsKKE4PA1a2PHmUPtZ5H+hyImzP441v4SNXlVIVCFSWCHrlqSR1vvym5R6+7F6vZQTiTVLWe08wDSjrRVAKvBd1vuWsCNFV8qtY6lu9bDVfRnMXS/3IoxnlKeUpRMjOTmRdmLmMLw8HW+KlQ7bPHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h0FFNPREE80LG85uUHfXgjxL8+VEy7OZKaxtOOUPnkY=;
 b=r7Jaka9mZ9iuDmYVJ8ATEF9svVnoT6gUPljyxsPLHLOfxENZIN1AJMR2M/GAZzZTNTDORFp97AyRQeuVE7sJa9r/jSPXTZH+kdIhRlg2cZVrpzcm8t6M6yVt9siLyXgYCpD464cYOCWJoXFM15msQppTj8kshjMsXuTwy+/otQKUmYZUMiBu6eMaxyJLwbhD/uZb1GYApBDeqazTAkYO/0LklPMrNoAufumhkz6RRgxwb41x6mHExAbpnD6wHJ/D2tZpTGIvGewkIOvCuP+fAMFzH+RdYHF3rpfjZdL5q0hA9bycCeeVdsb31nJ1YAYu5kwNZPjnWijVlI9iLaAOgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h0FFNPREE80LG85uUHfXgjxL8+VEy7OZKaxtOOUPnkY=;
 b=fiRB66Tx2i7SaZ+KyeGjRKcmwg7bMe87rC6veINz0Zl079d6GTEEZsKYzto2VdEXdByesblwzD5PGnNQXj9JYRNiM2lsZqcADsVUrjyf3OuravNGNvTu3XP4jvy4hfxqv0qZ+7RJIaareG+URqxUz0K3FCwQq5Dz5v+sRbIrK5tJjKUgIb2LpOLIizG7fAVQIPLECixgmjytWfK4of/eh2Q9nT99g30Lzx4CGt3DgxjKL4hzuYuGBVg3EIIrW9IapLv1jKsNoHWi+nWf5B+7k5bGAioluK49SqIhg2EzBaB6vpYC0JYrevIuW5Z/qsrJCZ77mwbLHDqLtg/jedWdyQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by CYXPR12MB9386.namprd12.prod.outlook.com
 (2603:10b6:930:de::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:14:56 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 19:14:56 +0000
Message-ID: <5456c996-9989-4a8f-a316-2cc0e0652828@nvidia.com>
Date: Wed, 9 Dec 2026 21:14:52 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: Fix the missing WQE count of large
 striding RQs
To: Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, dtatulea@nvidia.com,
 gal@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, saeedm@mellanox.com, saeedm@nvidia.com,
 tariqt@mellanox.com
References: <20261202121422.3422569-1-tariqt@nvidia.com>
 <179630022795.3146.4180735893350917415@kernel.org>
 <willemb.13e7e16e1d0c3@google.com>
 <a242393e-d159-4be3-836b-f2820220e324@redhat.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <a242393e-d159-4be3-836b-f2820220e324@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::7)
 To IA4PR12MB932075.namprd12.prod.outlook.com (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|CYXPR12MB9386:EE_
X-MS-Office365-Filtering-Correlation-Id: a7644792-6ef2-411a-1b68-08df5628b5fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261022113327099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Uct0gjiaZYrVhpv2Z1C9qvPwwyR1XLvn3Rrtd3VtsZHcGjDMk49goaDClBkrtyiY/ac0KSguF8XUHrlDhPSCO8F+IMGJso41YyKR76zoyXAr3ovlpG5ZNFqyeVQV+m/RaiLPTLgS0qufIOX/ZObcl+2qDu5l9DKIwMwvhLjuSQMPrStKffMSOIWsNyV/7YAcWwKwc2lHtufkJ2G727VGeh9Z8K1WVlqvSZdLbxXQ0vZHzofhW4maccDejeg9ncKFEsU0h53ksVI3QZ5lP3ct5UfMnQxG//WBSH1DCaGFRgKM7ZPxVlu0Z43juoQX6Vejb0GjLaVt/w1im3l/POSxYGNlGUgKbcFPJ01CFkX1koSp+T3hawXdFqvnuWNxywkCjUZjgHL+OtK47bc6gu+XWum5m2d/A2lcpKdMudh49XRxA5+DbDcgYCz0ZfEuJg9b0nejhCck8IHV3x2NoGe3x7M3yAps2M2OVQ9bbnQtkccYK3/kZhJwYb4vRTWpREO5jC4g0scAmobntNmiotD0XDq7roqL9688Pza8BHHCxReoxgxWgdqOQtqhRHH+D7xeVMSpla4ylJgFyIdX+XRGFfZBmDjvsO+e1+e7OSzNfFyBudzuib0X79UE0LWi4x6InWujfy92Hg5RM6D+fo/eeGOJ4S7sKmo6S5ZCZwKRcLM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M1E2NFdlZTlhaVZXRURsNWUrajJhMTE0U01QSU5TMURYM0MyVUthWkdlckU2?=
 =?utf-8?B?blJ4aUMxN2pUcEpFV2ZuUkxWZEpQdjVCVjFSYnBzbnV0MkxLYmQwdkR6UmZt?=
 =?utf-8?B?YzZJVC9jL3Vva2laYWRqMnFUalpodER6RHI0U2kzLzNSanA0VEJRNnBxMUVL?=
 =?utf-8?B?aTlkckZPNTd6Sld3cU4xRVpLL3B3ZGZkR05iZ3dURUV2WlRtUnMzblM0OE5O?=
 =?utf-8?B?cmZ0OHQ2OVorVmUvK1B0SUZUcjlUUmIrNXJRbVE3bXJXUzh1cUtTSXZJTndi?=
 =?utf-8?B?N0FoTHF3VUNZaEdaSUdVVUlFblVGcHNCNExuMEN3RjcrSEIzRjd0bzZMT2Ux?=
 =?utf-8?B?NTRPZnJ0cEtGWEFiaHBTTHhoRHAwNEZPMkZ5bldPSVBMYzFWYmJlNHpvU1ZH?=
 =?utf-8?B?Z1owRHppVkxpb2RCMDJoK3VhNkZFN3NyWUNNNm5qQ1IxS3ExVzQ1N2JEdldz?=
 =?utf-8?B?dmNMVUtkVjVSbGFnNDRDaW5nMFEyNEFTbTE1Ymp6VkRUWmNpeXJPd0k1Nlp1?=
 =?utf-8?B?NnhySm14cW1GQnl3Sm9vREpzdlkzazNLOXV5bTFhMTltK1pRVkFkVlhHUWpO?=
 =?utf-8?B?M0FoaFIzTHZGNUgrTXN6TG5SYWsyaDZmdzRvVlJocVU4eW1HVGxHTzFWM2lN?=
 =?utf-8?B?TVJzVjUwRE1zTlM3V1Y4dTBXSlJYMmVtbTRTakQzcXd5SUZwTzVnY3V1QmQw?=
 =?utf-8?B?VmlITkd3MElXV3JNVUVmUHFTQlh4VWNjMXkxY0pVR0pDMkhkbWRwdkQvNkZq?=
 =?utf-8?B?MDJ5T3JFZW5FUldmWGhFMHZmdHVSOG5uWkhwSDllOGRISlcyOHpLd3FabTUv?=
 =?utf-8?B?dlp4SDVJckFRcWk3YXdsdkI1L1JoaXVGTktpWDBldWlhVFhUWVc5enZZeHlL?=
 =?utf-8?B?Yk00OVBQSEl1LzNKTEIwUTlkUHoweDE1SGkrUXRpUGFCaEFMblE3WnJkOEhB?=
 =?utf-8?B?eXFkdXQ4eTBZclFJVTFyNk9jWnI0OFBrNCs1SDRHZm41SnJLMVRSaURkNUcz?=
 =?utf-8?B?WHJzZEorQVAwYXZBSUJqUEhGMk96NzQ3Z204TDBnWGljUXlMVjVLWjNpMlow?=
 =?utf-8?B?OSs2RHVTUjVJcEdIVkpGYm9sU2pGa0pkamxZQU5YdUIrOEhvT3NLamExM1lR?=
 =?utf-8?B?Z2djVS9aUzNVZFpYMzdHbGtveWNQaWZMZGRMRHhEaU5POVpTWGs2MUI1aXZ6?=
 =?utf-8?B?WVFNMWl6Wk1oWU1rZHVRVkNMU3lPYlJnQmZSZkhyK1VsYWFseFcrMXNpM1dI?=
 =?utf-8?B?YUNvaURNOVJVRlFTQVdMTXJUMWpUTHhUOFJVSmZOSlg2bDVhR1VJNFBEZnpq?=
 =?utf-8?B?NVc4ODZUNDZGR0FBYmwvc3BSdHNXVEY1LzUwV1E1YUZCOExWVWM4b2pnSE8x?=
 =?utf-8?B?VjB5ZEtGSTJyS0kwejIzZzZ0MDJuczJQY0MyaWdqMyswWmlvRkxDelEzWkk5?=
 =?utf-8?B?RVNlWXcwTEFEa0dMdmtlU05ONmdLQlpaMjNrRExPSlBkYk1SdWV6TzBHZDBn?=
 =?utf-8?B?bGh0QXg2d3FzTzNCOWFXc1NuakFjSGdWbHhyZUZQRVVFUU91RUQySmVMT25a?=
 =?utf-8?B?bE1ZU09ndzRtY0VTVU5kTjhVTmQzVFYwSDdMRkIzdStjQzk1d3JkckVpQlRz?=
 =?utf-8?B?WnpNdmlSdXFENkR5OGRCWktYeURPOTV0OENmOVNCWFFZdlp6S0NkbWgydUEr?=
 =?utf-8?B?TkVNb0VzZTNJbFNvY1FHSGUraWdVMXVCRmVZRzFTT3RhdmtHN0EzMVUvdmtZ?=
 =?utf-8?B?czV2YXc2elhxM3MySktFdVZMYWd4VGkrcngzS1VucWRoQWZna09iTjlXNTZP?=
 =?utf-8?B?dzJOQ212VGhsSnZxcmpPQVd5QzVLTlFub2lEaFljaWREcFNPRWlmWk0zVVFW?=
 =?utf-8?B?UEczY1hvUjYxZUFKeEN3OEMxWXlMdjMzR0g5TVIxVWpDeGRRcjdkblM3TE0z?=
 =?utf-8?B?S1dRMzkrcTRLNllWbUV2ZVM1bHVJTVF3VEZrZUw1U3QwMUlJNmFDK2hBM1M0?=
 =?utf-8?B?TVlFQXpkRVNtTXdHdjJGMlM4bGJZNjh0citsckdXNmJMcGc3T0tNVTVneWxZ?=
 =?utf-8?B?RXpkd0JMd1FOQlhCV0RmbzRzLzhGSGwyaFUrQ1hPMTBacnhvVE0zaHIwVkEv?=
 =?utf-8?B?MHhvRnVpMm1WdGxMQnoxMTNQdEdQMlFLcFM5ME5rdFNVQ0FsZEpqUVZ4SGMy?=
 =?utf-8?B?c1JBZjhKZ2N3V2U0OW9SclRjV0xORUd4am9WVlV1Qm5hSGkvcjllWndFRlFJ?=
 =?utf-8?B?K09xSWFsWXc3eUNCWHA0Y2xDUng2enpjRi9pSFgxRHRUMnMwS3J1cXBWZTVl?=
 =?utf-8?B?M2VxR2xiOGYrZlVyVFNKN3g2cjFSKzNURUtCUHBCQ3dZUitjekhyZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7644792-6ef2-411a-1b68-08df5628b5fc
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:14:56.2802
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /ZtJ/MalgRUgqkJgmdyAne3VVaXG3bPBBSR8wO+XPlWcPYdfu9Lg/DRdV/0uIT8lDFOVknayGCO4EvMQo+YXRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9386



On 09/12/2026 11:52, Paolo Abeni wrote:
> On 12/9/26 03:08, Willem de Bruijn wrote:
>> netdev-bot+sashiko@ wrote:
>>> Thank you for your contribution! Sashiko AI review found 1 potential
>>> issue(s) to consider.
>>>
>>> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>>>
>>> If you believe none of the issues are legitimate, please reply to each
>>> issue of Medium severity or higher and explain why the AI is wrong.
>>> If any of them are legitimate and you plan to respin, please let 
>>> patchwork
>>> know by including "pw-bot: cr" as a separate line at the end of your 
>>> reply
>>> (one such reply per series is enough).
>>>
>>> - [Medium] The commit message says "The ICOSQ is already sized for the
>>>    UMR WQEs of the whole RQ, so posting them in one refill fits." That…
>>>
>>> -- 
>>>
>>> net/mlx5e: Fix the missing WQE count of large striding RQs
>>>
>>> This commit widens the missing WQE count and loop counter in
>>> mlx5e_post_rx_mpwqes(), and the umr_in_progress, umr_last_bulk and
>>> umr_completed fields of struct mlx5e_rq, from u8 to u16. Before this, 
>>> the
>>> u8 truncation limited each striding RQ to 255 posted WQEs even when the
>>> ring was configured larger.
>>>
>>>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/ 
>>>> drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>>>> index 1586cb2404c01..63ac293bfceb4 100644
>>>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>>>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
>>>
>>> [ ... ]
>>>
>>>> @@ -933,11 +933,11 @@ static void mlx5e_reclaim_mpwqe_pages(struct 
>>>> mlx5e_rq *rq, int head,
>>>>   INDIRECT_CALLABLE_SCOPE bool mlx5e_post_rx_mpwqes(struct mlx5e_rq 
>>>> *rq)
>>>>   {
>>>>       struct mlx5_wq_ll *wq = &rq->mpwqe.wq;
>>>> -    u8  umr_completed = rq->mpwqe.umr_completed;
>>>> +    u16 umr_completed = rq->mpwqe.umr_completed;
>>>>       struct mlx5e_icosq *sq = rq->icosq;
>>>>       bool reclaimed = false;
>>>>       int alloc_err = 0;
>>>> -    u8  missing, i;
>>>> +    u16 missing, i;
>>>
>>> [Severity: Medium]
>>> The commit message says:
>>>
>>>    The ICOSQ is already sized for the UMR WQEs of the whole RQ, so 
>>> posting
>>>    them in one refill fits.
>>>
>>> Now that missing and i are u16, mlx5e_post_rx_mpwqes() can post up to
>>> RQ size - 1 UMRs in a single refill. Before, the u8 capped that at 255.
>>> Is the ICOSQ sizing really enough to cover this?
>>>
>>> In mlx5e_build_icosq_log_wq_sz() in en/params.c, the comment asks for
>>> (PAGE_SIZE - (max WQE size - MLX5_SEND_WQE_BB)) useful bytes per page.
>>> The code does this instead:
>>>
>>>     useful_space = PAGE_SIZE - mlx5e_get_max_sq_wqebbs(mdev) + 
>>> MLX5_SEND_WQE_BB;
>>>
>>> mlx5e_get_max_sq_wqebbs() returns a count of WQEBBs (up to 16), not
>>> bytes. With 4K pages that makes useful_space 4144, which is larger than
>>> PAGE_SIZE.
>>>
>>> So the estimate reserves no room for the page-edge NOPs that
>>> mlx5e_icosq_get_next_pi() inserts. For 10-WQEBB UMRs that is 4 NOPs per
>>> 64-WQEBB page, about 6.7% overhead. This calculation dates back to 
>>> commit
>>> 0b9c86c78586c2. The 255 in-flight cap has been hiding it until now.
>>>
>>> Neither mlx5e_alloc_rx_mpwqe() nor mlx5e_xsk_alloc_rx_mpwqe() checks for
>>> room in the ICOSQ. Both just advance sq->pc and write sq- 
>>> >db.wqe_info[pi].
>>>
>>> c->rq and c->xskrq share c->icosq, and both can be refilled from 
>>> empty in
>>> the same NAPI poll. Two paths lead there:
>>>
>>>    mlx5e_xsk_disable_locked()
>>>      mlx5e_activate_rq(&c->rq);   /* while the XSK RQ is still active */
>>>
>>>    mlx5e_rx_reporter_err_icosq_cqe_recover()
>>>      re-activates both RQs
>>>
>>> I could not find a valid configuration that actually overflows.
>>> Power-of-two rounding and mlx5e_mpwrq_validate_xsk() seem to keep the
>>> footprint within the ICOSQ. The margins are thin, though. For example,
>>> with non-ECPF, 4K pages, umr_wqebbs = 10 and an XSK RQ twice the size of
>>> the regular RQ, the worst case is about 4081 of 4096 WQEBBs.
>>>
>>> What if some device capability combination does go over? Then pc - cc
>>> would exceed the ICOSQ size, and in-flight UMR WQEs and wqe_info[]
>>> entries would be overwritten. mlx5e_poll_ico_cq() could also credit
>>> umr_completed to the wrong RQ, and this could underflow the u16:
>>>
>>>     rq->mpwqe.umr_in_progress -= umr_completed;
>>>
>>> Would it make sense to fix the useful_space calculation, so that the max
>>> WQE size is in bytes, before full-ring refills rely on it? Or should the
>>> commit message be reworded so it does not depend on that sizing?
>>>
>>>>       u16 head;
>>>>       if (unlikely(!test_bit(MLX5E_RQ_STATE_ENABLED, &rq->state)))
>>>
>>> -- 
>>> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/ 
>>> patchset/20261202121422.3422569-1-tariqt%40nvidia.com
>>
>> PTAL at this Sashiko finding
> 

The finding is right about the estimate: it subtracts the max WQE size
in WQEBBs instead of bytes, so the NOP padding is not accounted for.
The ICOSQ size does cover the UMR WQEs of the whole RQ, as the commit
message says. What it misses is the padding between them.

This is a separate and older issue, from commit 0b9c86c78586
("net/mlx5e: Fix calculations for ICOSQ size"), and it is not specific
to large RQs. We reproduced the ICOSQ overflow with an XDP program and
the smallest RX ring, in a test build that delays the ICOSQ completions
while both RQs refill.

I have a fix for it, which bases the padding on the largest UMR WQE of
the RQs. I will send a V2 with that fix as the first patch and this
one on top of it.

> Also it's not clear to me if the blamed commit actually caused a regression
> or was a missed opportunity for improvement. In the latter case this is
> net-next material, otherwise this is probably worth for stable?
It caused a regression. Before it, the refill posted one UMR WQE at a
time, but it went on until the RQ was full:

         if (mlx5_wq_ll_is_full(wq))
                 return false;

         if (!rq->mpwqe.umr_in_progress)
                 mlx5e_alloc_rx_mpwqe(rq, wq->head);

The blamed commit replaced this with the u8 count of the missing WQEs.
An RQ could exceed 256 WQEs then as well (a ring of 8K packets at MTU
9000 took 512), and since that commit such an RQ gets 255 of them. So
it is for net and stable. I will say so in the commit message of V2.

Thanks,
Tariq

pw-bot: cr
