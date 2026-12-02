Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241070;
	b=oL+gLXrvPmc33h3RFwY/ompBCriiErOvwMhygp7uP95NqcTQb9scLi0XBBoSZJUgxx8b
	 qScxbZtRn03+F/BIY/pTPwn0DtjGSFs/2UtfOE3A8T5ZrKix7LtvJ84YB7gtGQP2KK1Ay
	 cffqgvgk1z1IbX4OUvuu7Z8+Ie/uqqk4p4Kj+R0HnGqfaMqNaH5uOrwpkTkaa7siBoxPm
	 UYk6rCvrZDylq0D28Vju3AKIhRbcHfyQn2x6R6JstU4/aQipIfJ2Mv/cylds4bgp8z604
	 LCWXXobk4KPY1V2tuxvtyo8v1PGdkf9/miJUGHUh+68OpHfkNAm6TY+oOhK8mfDUMzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241070;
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
	bh=YecMZ15TqyIWLEnaZc3iGlyRksEYOPsrli6XZIV1/58=;
	b=RbLy3R7TgQvivMp9JOooRHvLhgtaasBx1/3JY9t9/JIMJA2lcJqNtw6lFqlY6LKrSiq1
	 9l3AWA+4XHv9h+c6UXjY+Hm+WcYV1RJyE1JE0jqQ1BgvT7iRpETLNlxnBDcbsHndVgI75
	 UfuTrHlRJqF3DpsPrM2bX1Ym71NAODebPvpJjyuRVHASlDDek1jTAEABfXN5/WgFA3vD3
	 W7itpO3XJ3ccWgPAtqzMqabQayTtLSJWPGuWzZYvk9l5jB5/yb37+R8ui/7OzsguIkl91
	 sXdsY0HBlNWRCBfW2IYeZ8poiuQ/gWuWrx8ZBZ4CX3lyqzLu8UIyncLHDyuudFTaVzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V0lOUKm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.57
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010057.outbound.protection.outlook.com [52.101.56.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D31606A32C;
	Wed,  2 Dec 2026 19:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=V0lOUKm8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MLSaeKzlvAog+LvyjzJhxGetOxgEk+u/5g+pmDsuDhFuPRMGgIWLAGts44dlul9YMw8LGoqe+02g3EQoQMHvi+MxHn28m+w9CjtuHCJPOkmpZNSLxBNwpSoOQeCMv+3/zKsZNtf+7VpNkzDzh7J5FSp4zSVAT0LpGIO8IOlITikK9GnTz8RYkuwIn7E2A7KKfDZ2dDiOAFa0n7FuU3bYTupQ74966PnTObAJQQ0epY7W1i7/NxpLVXbUlLXWVSACdY+9d0dpuaIup9Cbw4ABV/KFh6bdm/trzJSJxwZwm6EpfrEK014yhnVp6eLildcm1sfEQR+sMzRr5gbyu4o+PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YecMZ15TqyIWLEnaZc3iGlyRksEYOPsrli6XZIV1/58=;
 b=LdVLYj8DJH/XnJ5I4iSvFHa+nMFni81yti/kl9M1KIQ5Pev478iDveiGxJQQzCk3Ov7MqCqQvmhQtLu9XMu/jUl+QwsOR3Y1ZAx6nnaaePj0sRScY85+JcruZ1i46T9w5vNFnEgqYsKNzvR6Y+f12nVyiuZS1ZJ48Rb5jS6JlNFRV4mwoFTtDkfK76G+KMCH9QlsaU1YiZnUlrKeIuVgt5yCk8zPcH4mULeF1xG/BoGDgFpMgUffez+/yMbwfRUDk/w56RJ2QM/k58YuzuOaPV9eLs876GdS4rSWLGYB80oh5eNdpiavpAb0iXU2N9a3YUezeXdKOzKiUKaLAwwn4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YecMZ15TqyIWLEnaZc3iGlyRksEYOPsrli6XZIV1/58=;
 b=V0lOUKm8kuGirSTPamL0hcA+7QrHatcPmlU8bPBmaWPiNul683nqqyaq8XVTuYnicUz9Qnr2vUrw7p9Dnywq9DxLhsPexWE4yZDVIjlRgomxr590U8TXTuETr+LqdY0a5uxmn27xJXjyBwzrwo/oiY7QEctZrKyHLCMcf5Q8M5c+rCQqfbK6QhTIT7ScSP/xkD3meRZoal7YsmHhDhRfigSnSld+Ayqaa36yhO7AUJ5NB9BNM7Z48+VZUuACWExUkBik15tE+q4LZqbuibhKIYYaFo6jz7K1hUIseo9R6OwNJiV7bFJKE9lvfSCksN/HqmFRsC9w1iFWbJ+4N2uLVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by PH7PR12MB8014.namprd12.prod.outlook.com
 (2603:10b6:510:27c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:51:01 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 19:51:00 +0000
Message-ID: <9ac4726c-ddac-4edf-b2d7-78b300816c1a@nvidia.com>
Date: Wed, 2 Dec 2026 21:50:54 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V2 0/5] net/mlx5: LAG over VFs/SFs (virtual LAG)
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>
Cc: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Moshe Shemesh <moshe@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>
References: <20261120075959.2533702-1-tariqt@nvidia.com>
 <f104b1d4-16b1-442f-87cd-140a895eb2a4@nvidia.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <f104b1d4-16b1-442f-87cd-140a895eb2a4@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0024.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::8)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|PH7PR12MB8014:EE_
X-MS-Office365-Filtering-Correlation-Id: 069f6453-1432-46d8-f062-08df50ad96fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|11063799006|56012099006|261026121527099003|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	jzt+LcfHzv2xL3H7wQfUBZHVY2UpzZYmTIkrSQ2QcDGMPPHDz3H7Hb5cKU+zZLUY/evIMgzVKu3d+7kBSfZ1LH7bmsiZ1vCLY0oSrqFIB69pdfB75PPeR4tmL8FxK14TkqtG1/nhdZVrqifabCrNQIGaNJXSXVc2RtFdgSSZazhbKVYGqjyKiJzqa7Cn2bEfpDmZOabSyYk0/+ls965nZACRTNJwUkOoO8mUk7QCZlCXsATvGf4dEWeVNgtRFp7LR9ybtmBe/sf8yQFIi+U95F6xSGAJCHlVzKNdA5oOJtWeH3MfJ0a0U0Ng0xy07For/R4UbTyYyCOJx5zZV4vUz0F5y7t1mk8znzpDWkry5SNEM6yIycl/yuVgSPb98LXWICfcpT/pGrTbdg/CNo91cdpbXp+dgSChbGtVqZ9+TegGqBbxVLulkovVJR2k1zObc9LrQZ+9MVE2QelequAJ/mNqpzB1GzPQyWsW1+dFdgMYeYH/9RMQ8PZyxILAmfco80/8JG/Cn72NPknp4JuhmGzVnCjT2lt7LGO5j/GdzSF3xPBGp6YouJPpehyuSuQrfm52jNdzrfEIQkprE120orqKlQcnF0LcSpTZ3aH3FF4pBIS9nnXapeBzBfZGjTbrCONMZ5BZ0xDNtDsrarBcCNVYixfzp2qXy1EVR4ILZu8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(11063799006)(56012099006)(261026121527099003)(4143699003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Yk1SbTRlMU15NmZCbTB3Z2VyQnlkcEFQanZudUc4aVF5cUlsNlQ4Tml2MEJR?=
 =?utf-8?B?Z2JBUGFQTzQxUElxOUIwVE5NNzlSMEl6V1FrSytOckFtWGk3UUVnZ0plNllP?=
 =?utf-8?B?NklkL2xqdVFPWEdPZStoRGl6ZjBOZTRzR1FiSmN6ekluWHJ3bjRBcldDM3B2?=
 =?utf-8?B?Yk1XWnREMW1HdCt2RG5MUXZ0ZzVMOC9idXFYdWNLc21yVnBNYk5sUHZQSklC?=
 =?utf-8?B?akNnWjhBUTM5dWQ3azUwQXZRbi9mWjQxVHpnTW9oenlMVjN4RkMzeHNrekg0?=
 =?utf-8?B?Z2hMdjBjQ3laajBXejRnN2Nib2JTUjZkb20xbUFzRUh2ZmwyZStENXNKeTdq?=
 =?utf-8?B?S00vdmU0RG54MnViRHZYSEI5VktySGFURGJIcXY0bm43UnNlZVNRUUpyamNN?=
 =?utf-8?B?M3VDYjdzMDF5RUEwMU5ja1NYS2FQYWZNaXJsakVwVFlJRWdET2lkVVprbWhy?=
 =?utf-8?B?ZGxmSzVXWDFveGt4bElVcENpYVdGS2lBeDZyOTdlbGdPYnpvTUZ6aHhBczU1?=
 =?utf-8?B?OXNOd1o4WTF0SGViQ1JsUGpXeUYwU0d0cVk2MWVYT3RVSWwwL3M4SmVaRy9w?=
 =?utf-8?B?VVBZb1J0WkV1WFYvY2JQQkRqM0xBb3BsSE9OUFVoMmRkczZub0cwTVNGc2Vy?=
 =?utf-8?B?Y3JrMC9Hek96V3V4YVM4TUlJNFMvV0FxTFlLRkxIaDl1NUlsWHBEV0MreWdI?=
 =?utf-8?B?aUJiTnlvdTAwM0k4ZHdSaTR5SGFZaVF4WVlONi96N2l5QlJnNnhIQ1liUjdF?=
 =?utf-8?B?bmdvbzY0Q1ZxeVlzZS90bmFwQy9HLzFZaWwxcCtYQlBEMUtieDVYZVdUUlhz?=
 =?utf-8?B?SW5PNzFWeXNKcUY4cVVab1hTZkk0dVBTUHhBeHlXYXdCbGFkdnJPNk5YZ3VP?=
 =?utf-8?B?VTdEWWVqbk94UXdFUWNsY1A5cTNPMS9yZkV6aFRDTEQ5Z2ZnNkY2ZGVMZGZv?=
 =?utf-8?B?NmpRSHBqMEhuc2pxcE1IdWN5M3Ryc2N1UWRkQy9VMGp1NUVGR3U4WmR5a25U?=
 =?utf-8?B?S042ZW82dDE2dTZZMkVqRmlVZXg1WUdmZ20xQWcwUytEY2tTaVhZbWNLRDJo?=
 =?utf-8?B?cDg1d0Jpc2c3RTh5UmpZcXozTWkvbzN4MUsvZXcyTnMwWUNvVmlkNVdhVXlt?=
 =?utf-8?B?V1hSN2EvdmZ5RVZmbytRaHZzVUlQRWVBU3M0c2hPUDlHU3o3d0VweUpFaXht?=
 =?utf-8?B?clhLcHFRZE5ab3NoZkFXWUxuY3RMRGk5THZxRnlyNDdFaEtibWlHTkYzS0xp?=
 =?utf-8?B?OGViVFFONGVYM01SQmkvTlNYbThMb0hNTStBSnlEV1Y5QmxYSEx5VHFFM2Rm?=
 =?utf-8?B?YXJYcFA3M0U1cnlJcldHdWVocUZVR0dmU3RTNWdpaXhqWm9EeEhoVnZUeGda?=
 =?utf-8?B?cGhVSkFYRmR4UlVjbzJBcEFmWVdZdENXQnZwODVSSEYzWng4Njk5aHA3ZTk2?=
 =?utf-8?B?SmM2MkNFd0lqV2YvRkovQkZIS2N2Z3lJWFVYUWVMNmJ6VXdTNjFhajIrUjgv?=
 =?utf-8?B?ZTVVQVZJcSsyTE9QdDZ5UEV1T3V4OWZnQk1ZaWNvL2QxNFkzZFovVjhMVllM?=
 =?utf-8?B?dUt5MEM2TGd3U3pvUUN0aFBXdEJtSTFZWjhHbVc0bUZYR3R5QjdXWjl1ZHpH?=
 =?utf-8?B?cWJDNlA5M25YQjZ4bmNYQ2lKTXJ3VElSMWN1VXp0ODhoQ2h4QWJ2aGlMZElJ?=
 =?utf-8?B?cHNXeDRQWFJQNFdTQ3RPN1J5VERnUTk3RE5VWkRYNGZtSEx4RmVpMS9BSkVU?=
 =?utf-8?B?VGMrY1RsVEFFWk5ibXhuUzRVN1JCVjVIZlFxblRCWndyaS9WU2NJbXd3Qm1k?=
 =?utf-8?B?TmpEcVExSzluMForbGZjemZzVS9WZDV2LzBQampmaEU1UXhIcTRkdUhwSnpI?=
 =?utf-8?B?cWxJd3pDVFlnTHdUMVZocjNsallKRUMyVzZleXNuTmVpQWNJdFVDV3g0U1ZT?=
 =?utf-8?B?bk13UWxLRzR3YTRRSkVManJFMldZeE5ONnBkK3VZOG9NQVR3aXh0a0JDZWR5?=
 =?utf-8?B?dVNGVy9YcVNlQkNrQmtuZE5QMXZvRkNKNE5VdkJOL0E4QWh6STZEbkNHSG9q?=
 =?utf-8?B?N2ZldmJQN1VwWU05VDlpUzBOTk5ZTlZrV0hhVkNkU3hvM3B2SmR0TjRIRXJE?=
 =?utf-8?B?L3p0U3Z1aW9BaTkrK3dhYmh1WWNrZ2txSWVaZE40U0JpaUZLNGY3WWQ4SVdS?=
 =?utf-8?B?VDRSYlNvRkNQNk4yS1lrc1p4MC9tTjhSUDNpdVIwM0dlcTJaMmgybWVCMkhY?=
 =?utf-8?B?eG1XMUgxeURaU2dqYVBjSjh5bE5PMTByTytwY3l5TUI3NDNuTVJCZDVqa1Yr?=
 =?utf-8?B?S2tTK0c2OFVVZldqTmQ0TUVUWlUxZkkxbmxmTit6MWVpY3lpcHg3QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 069f6453-1432-46d8-f062-08df50ad96fe
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:51:00.3881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QyhjmwgIdxvhwSd3IDhSQQu2E0Ox4ZrEksfnr8/7YwHP3vgkwmz4QtQi9gYZbH7QKouI5OyUYSOAD3X4iQ3XEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8014



On 30/11/2026 11:14, Tariq Toukan wrote:
> 
> 
> On 20/11/2026 9:59, Tariq Toukan wrote:
>> This is V2 of the top patches submitted previously here [1].
>>
> 
> Hi,
> 
> This mlx5 series (and a few others...) are still marked New and wasn't 
> reviewed for 10 days. It also doesn't appear in Suie anymore.
> 
> Please let me know if anything needs to be done from our side.
> 
> Thanks!
> 
Kind reminder.
It got reviewed a few days ago.

I think tracking of this was lost for some reason.
