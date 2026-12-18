Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584145;
	b=Zia0iAfL9QR4sOrmx3ubH22mzSFyS2LXLA/ZOYbuqSCydju2pEPjbmDvr4qCwiEQBtQU
	 JFhQzdRiK771wDlPYYR+bcV4PpQ/bu8gwUN87/Q78b+hIIUeLhFeWTz9kT1AKXOBbrHxT
	 oGVhbmTTPJs/5zii4/T8yOTQiIJWgp2XRi+vaAf2MdmzfNhsVClDif21iu7QsZrObZTTe
	 4LCz/9/YVVJNhnNkS0VzZ0kvPLRAW8rQ0qVd2eR6dO91vppT4UBH+I4n9NxKjH3WPP1T/
	 WP511R2lN/1BT2SgFdnxTjJp++IJO7n1MqHtJ5k3V4c7XQvt9uDi+niTrTMGmyWa+mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584145;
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
	bh=oKXBYBAttjSm5OVIDA0ZVdxmEFqwoAhw2bgZEQh1oXQ=;
	b=MFJDPSXNSALXnPI7kC1xNMjrMgcOJwfjq3rMj0FvW7r3/KDKL3ABF7hruGIkpODuWPtG
	 xFdmyBev3eDkoM1ZK/1Zgs6C1bjMpRhuW7DfI70AfhmXot6jkky0/Sv1rAgl3SjuQfi2v
	 Gcc7hYK1g687I3/McP+IM9OTmxRQ/nWNGjrgsWNvVPbFDNE0rpWk+hfUliShmtg1xRAYy
	 g/ucULvQSVA8scHKxD6Dsbu185EzD6PwEPoaFKJkc3iltS07ZW/tECKm1SEsp3o4x5l6g
	 9QJ7uJ17ZJppaRFv3K3anawePb/igQeCaP3K/8J63J0QO7EbR6/3yzFApThLec5GmHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=boiI1RnH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.48
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010048.outbound.protection.outlook.com [40.93.198.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD59606A32F;
	Fri, 18 Dec 2026 08:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD59606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=boiI1RnH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iXr3XVRzIIF4VRDH1xLUrxvRfeVj3cmiFbwMPluMaQl0zfWIxnC61GTQHUssMTh9xwva5oYPj1X6LRRYiARcQ1xYVHM3Z9bU38x5EwrWrlNHN9ZVGxqYrnGp2MmP4nXVKTflM90Lf+mF8ZUlTSEnWQtB7L5rCyg4BPxL1W95IJGT7qgoti5N9vvrKX/vKR68lNgwQRfi+ojqtNOYJ0dwrC9qKtenGYl6abm/Hki7dmnRBVKpmJ9XIHnkgMH6d3EC98NhR/zm3uCQpM8iVvcBNd0gVHfU2FMOWXk4ZxZyOfa55cOU8AN9hneTtskb8ZxFmMB5DhIH6EH+P7LsvTm+HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oKXBYBAttjSm5OVIDA0ZVdxmEFqwoAhw2bgZEQh1oXQ=;
 b=wPlShfdSuaqrD5x9Gab1GQXU9cIivkUXv6OZ0NlDxCbgt2hqK2ebcIWHiRp9+QcLu9gcLa9EJJRWW9vH6UCClk39xbiacvN9I6kVho4Jvh+bLbgi3zEx8oh3iv528pFi0cAc/XjUAxZO9vZEqDvMK8Cgic/guTk6sSINDXW0bVJMqIJrkJRrwA+8UwE/qhzwJGxSB4f3ZV4vUr+JWueTemFu7EHBKR1/CAHOsD7Owa1s5Tn4xmx11Ary3niY5dgHfmmoyp4A5Uoj0qlytTyXJObeWv/wJ7E13jRJPvkcV41WT0ZjrYFgwcpDm7g3VuZraL939uym4C5O8qaGigo+dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oKXBYBAttjSm5OVIDA0ZVdxmEFqwoAhw2bgZEQh1oXQ=;
 b=boiI1RnHQ0kpi7secAKzJpT1H/B442OuYEAhZN47Gf4nj3jv9Uc3FjAlaUU/8X9ZQaQAMMKHaoF/JyqJ+6CtJeGtTx6EtWHbuPKQbvLHwSSBomvQzgqXuT97c3mnLYlr2bj5cab5cfM++gojN60ndAe9yhCoC72upgeeMA7FqxQfL3GF/OPv4LsfsvW23/cYvFBxovFZ691Y5m5Wx3vwowmszamhh7K/mfM8cvRskpypxMFnbUFuvmISZMAX2w86YUQPN2w6nvp1pGx7XuHWUjdax5HzIFF9j1mt7zUXkwLTr6OaFDXjT2Dsr5LIoPvp2jStoQSXmwm5TDnloOXpzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by CH0PR12MB8508.namprd12.prod.outlook.com
 (2603:10b6:610:18c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:55:40 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 08:55:40 +0000
Message-ID: <ff22a1a9-34e0-48e0-b95a-97d0548e7a40@nvidia.com>
Date: Fri, 18 Dec 2026 16:55:32 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/2] net/mlx5e: TC, Use the NIC CT context when
 deleting a CT action
To: Wanhui Fu <fuwh1120@163.com>, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261217105932.3833168-1-fuwh1120@163.com>
 <20261217105932.3833168-3-fuwh1120@163.com>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261217105932.3833168-3-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0016.apcprd02.prod.outlook.com
 (2603:1096:4:194::9) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|CH0PR12MB8508:EE_
X-MS-Office365-Filtering-Correlation-Id: caa8170c-9615-44a1-2560-08df5ce4b0e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|11063799006|56012099006|6133799003|921020|18002099003|22082099003|261022105027099003|261022075727099003|261021135927099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uE8iEu2rNThDhJgwi/hVWkNYg6sXc1ZToSwVUeVLXDdQbRtLJXTF/J/KdSrkl+B3MnhHJbMeKif9sdSVafbvq4Z/aQZdw2VhNvU3R/DY322Pf66iW1nMoJdHMagBd6Dr/6+hl34S1hoTVwkU9+HEylvnrIDRV9nod4+vqirsiWiqD0Qf8U6OON9ZRrWHl2EOEVQwuhYp/vOgMPd8hE14C544bd+dy3PkWlQ95uU9lwGGVn52C3zni1WyVG7GCnpRLzJHzXO62gQFLepr33hQRuW0EL1B1dbQ6GdTNFuzfC4bosFT+yq3guOfrO/hdDRYcMjUA3S7xwTeyxBqhT2C5HRjKYy5YhlT5ZDDJUijPMnDR2+yjpFGfUOjTeBpcPZE0l+Ep4Ofw3hox/BM2ni368BvjLC5rcrgAgAeUnYbbybgCxZJglcUeJ7QWvxjE/sylZG2u5TY46Ez+1MC7le5jbWK18OV6JzF42T0cYx67DP3IrPz8WDKfrLxI6leUrVUw2PoyR2R5dCyrjbDoF8FT3sP1uyjGwourrP5I4jV1MumGFRPXV66/LN9xGXp7Rr87o3Rid/ptUpDU9KY8j7zYIv0ymAa+Mg6GRcs6t40NiQjxpQTc8M/GJFUa6BaRGoISAaNjP960Ewy9V+hXfIrm9ikT2eProV1lGRVuZT/6yqA8i2t4a8kl42ig6R0/wgPzbw1RT7dKUSzlwco6Y6eUA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(11063799006)(56012099006)(6133799003)(921020)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261021135927099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OEVGZWhUbzF6RXYrQlo4SnFoVDk2VzJWUmZTOFhSYXVuQ1FmcXVHbGlBakhX?=
 =?utf-8?B?UTd1bGcvakJJMlViYzR1LzJjT1pqUTQ1Ulp0UkRzWWt2TTNTNzRBMm94cFY2?=
 =?utf-8?B?MkdSdCtJM2poZ1NhU09RRjZwdlU1R21wT1I3R1V2aktPaFpMemlONjBxRXR4?=
 =?utf-8?B?c2xYaUNGRFpXMWFRVVFHWXdua2s2RjM2MzNDL0FMcms4U1pVN3pXRmVpU3ZB?=
 =?utf-8?B?aEM1djdtTWRCK2F5cGZGSHFuQUlkbDVGZjBjSlU4SGNXTmxFalg0Z2RFaGxI?=
 =?utf-8?B?am9ORDl3OVhGWW5sUE15cU5FWUt0aGdtc09lenJHVmFkbDZIbXN3TTJST3Fj?=
 =?utf-8?B?MWZabGFKLzd5bFFiNGI2TFhaQ0FxQzlJM1RsWHA3TUN3Ukw4Mmt6ZHljNk5t?=
 =?utf-8?B?MDV5aHBFUUlTOEdldEYyTXdXTmswUm5GTm5iT1ZWZzhjTjhKcjFpVms4K1BS?=
 =?utf-8?B?RFBTSmVqblRXalJnTzBFN0VOSFdjM1ZneTRKNjdqSmxRRERXVWdJOU9BbmpS?=
 =?utf-8?B?OUdYTFFkb0VlbUlCQ0dDVjN2MlR5dlJZMlNpeEZpaW84ZUpMWm4xL3B3Tk4z?=
 =?utf-8?B?MFpldVFwUjQvbmJYek4yUklTMFdBbldrQUFpQWM1YkJiYXFGOXhtQW1reTh3?=
 =?utf-8?B?VlhFZmZHRW0rK0hGdno5YXJGYUd0WnBnVm5GQ0c0TU5admpPVUZZVzhmTTdr?=
 =?utf-8?B?Z09tVEJ6MktPQnJETDB2L0hzU0JodklPdEpDREpPYS9vMURwWDFmdXpFbWpm?=
 =?utf-8?B?ZHhBU2tTeGlaQ2dGMEVLV1BTeEk5UVhicFpRNCtockR2dmtXOUpVYmE1cDZW?=
 =?utf-8?B?NHdYR0I5Ky9tUjYrcVZ3RCtBMTJJSEhURUY3K3hKc1pBc0RNNlNVZmhPTlF3?=
 =?utf-8?B?dnhRR3Roc1NYcVE1UFF0ekFBR0xTU2FqbGJSSHdCRDl3TjBuc01uMEVJbTlE?=
 =?utf-8?B?Vzh4dUtPYkNZV1ZJWW1McUZyODdwWXpaMXhLUHhGcVNmZ3JnSHA5WDIrelo5?=
 =?utf-8?B?N2hrT3ZNVG92Z0JuQklIMXAvdndiZU5NbVZobllrL0xwdG5oS1FrZG1TeGJN?=
 =?utf-8?B?OEJyT2cvMEFEWndLU0hsbGtPNmhJajBHQUxGN2tSYTgvTHNobmhDZXRISC91?=
 =?utf-8?B?Q2dNaktRQnpqSXowYnNhSTdJWjFKa0QzL3p4TGZQRmVybnFiS0h5SG9ibnQ3?=
 =?utf-8?B?VEdxRVVDMk0reXVlVytSNEJBeTkwclB0WHpwa1pjUXFrd1FNM0dCeVpVUXha?=
 =?utf-8?B?dFNTQjFEdkVIUjYzSW1PTzQzWWptb0t6TUtybVRybllLTkIrQ3o5aUJGQWxj?=
 =?utf-8?B?Y1hqSGlpMEZGR1FLZ2RnSmpDeDhQNi9EWlBreStMU1BsdndEcWhGWEN2a0d6?=
 =?utf-8?B?YWEyVlF6bDR0aEtEYVl3dWs2ckRzaVZCTlY1Q0ZJejVnaEpsYUFhQnlDUWFx?=
 =?utf-8?B?aUVKMHdzRU5LVWZJZENvY0hucThyajdNQTdDNyt5K2xDR0kzSjZLaGtzUDlU?=
 =?utf-8?B?MlByUUF4STRsN0VSSE81V3g0bE5YOWw4MGZXaUpXOFVBblk2ZEhyYXcwa3lF?=
 =?utf-8?B?UXdydjczOXZRMzQ2QnlQeHJFVmF0ZERLUUdMSXRVcEhXTHNnWmd4MUVYUTZx?=
 =?utf-8?B?ek83ZW5RWmEvTWVXTWladThHam14eEJrQkUrUzZVeEF2aXRuTEljYU1hS3Vq?=
 =?utf-8?B?YWpQMm9SaUZhaW5WS1NZQU56SXQwRXlrOVdSL1pWTmROdTJ0NEY0WjFaOWZi?=
 =?utf-8?B?SkcxRFVMektXRElIS0R6ZkdOMWNoTkczNjFVMXo4c3J0S2wzSmVkYmlXZVlG?=
 =?utf-8?B?M2lyTExkOWRUL1RYK3ZZN1g2WEUzT1VEZjlCT0o0OEpaL0hDSUpMS0RGTXJj?=
 =?utf-8?B?ODlYS2tZdHQyRTBDajFZQytqVVpZSEVkbmVDVitLdWtzeEovSUF2ci9VNmNO?=
 =?utf-8?B?bG1YbElsc3B5clZZamI1Rlpia1JEd0ZzNHFWd2o2MVFla0l5ZUxRWStzcjJv?=
 =?utf-8?B?TGVYb1JJNUEzcU5pRzN5YmhtWGIxY1Fzb1UzMmJmZEtJWXgrRnJDZzFEd3lQ?=
 =?utf-8?B?c3VGQWg2SVFJYTJzUnA2MVg0QUZBSkhoMVl4dzE3NEQ1ZEtmaGJrYTRKbGFE?=
 =?utf-8?B?SzBHN2JIZmdwU2diNHhjNEtnMS9ZZCtTUDZsR2V6VTJEZ1kxWXlUSUd5ZnJl?=
 =?utf-8?B?ekZmVEtlUG93UG9NQ0xyOHFxeGF1ZmtuY0RiMjRlWVNpeHczM1BGbjNlcVBt?=
 =?utf-8?B?cmRrMVNSTGxidjRGVzlrdDZhTVJtaVoyZEJxREFvaTlUMHZtem8xWkovaUlj?=
 =?utf-8?B?MCtUZVE4NFhLc29jUkI2Q2tnZ3daWG1nZ1owdXorNFFPelk4bmdPUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caa8170c-9615-44a1-2560-08df5ce4b0e7
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:55:40.1229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +O/zoosdHXzyQ81OViYDk3yyylwJBz/4oSuvFFJu+opG4xZWEgUiSQWKKz8N0DUehEuLA10uhhzqKBtYF/Yy7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8508



On 12/17/2026 6:59 PM, Wanhui Fu wrote:
> During a switch from legacy to switchdev, get_ct_priv() selects the
> uplink CT context before it has been initialized. When deleting a NIC
> CT action with an offloaded flow table, mlx5_tc_ct_delete_flow() can
> then dereference NULL while taking control_lock.
> 
> Pass tc->ct to mlx5_tc_ct_delete_flow(). The NIC table keeps this
> context alive until it has removed all its flows.
> 
> Fixes: aedd133d17bc ("net/mlx5e: Support CT offload for tc nic flows")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>   drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 7810de566564..ea4cfa791162 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1457,7 +1457,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
>   
>   	free_flow_post_acts(flow);
>   	mlx5_tc_ct_match_del(tc->ct, &attr->ct_attr);
> -	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);
> +	mlx5_tc_ct_delete_flow(tc->ct, attr);
>   
>   	mlx5e_tc_free_parse_attr(attr);
>   	kfree(flow->attr);

Hi Wanhui,

How did you trigger this issue? AFAICT, mlx5_esw_try_lock() should 
prevent the mode change while TC rules are offloaded.

See also commit 53110232c95f ("net/mlx5: Don't zero user_count when 
destroying FDB tables").

I noticed that esw_create_legacy_table() still resets esw->user_count to 
zero. Installing a NIC rule before enabling SR-IOV could therefore allow 
the mode change.

Even with this patch, free_flow_post_acts() and 
mlx5e_tc_action_miss_mapping_put() still rely on the current eswitch 
mode and could hit similar NULL dereferences.

I think we should fix the user_count accounting to prevent the mode 
change with NIC rules present.

Thanks,
Jianbo
