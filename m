Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327494;
	b=ZiLAQLod33uBz5vHCN25r50aJXcY8d9iVsbGTcORee+CMz5yh+oJTlW62uIk6ilMpYO7
	 TMU5BXnjKb7+5ZqoMAuRpCNMLQPEBdNNR/+nEaWJC88komqFF11tG08MKgMSfZvlrSIIR
	 AlfputBqqDbHtNsN1kAN1ayiUROGHZW/KqDq/2we7jdX5ozS5KHgn1t+dIlyaUg2/1ITj
	 sKs/wUxZe//cW58pEwSJQxBic+/26P7ReNost1v3lxVeTfUCjNA9D8Okhipk867EhSZvA
	 TiEoeqEYjvRuVtvTSTzJ2kDeTdjlKp7xqkAbIBMpMlnlbaqQZWMWoUO+878pRHQ5l3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327494;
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
	bh=IAqW/zrCVJNLPuOJLz5PWGsjUrB6sWpMqw68Mz69Nt0=;
	b=txcZ97hFCvw+8qXikUnLrPPsroH8s1yAp43cCOv5TNbEnZSiTgsvKZfefWbFuNQpRndW
	 dV2f7rWFARLWBqmYd4bvZTq+fbITJxgPzU7sF74ZH9kNorRe0P0VP3onuzRte9LV8Z7Qh
	 6iip6EolD4INU5pFPk4MsaVR1FQjseFuMOxc4RFPMHDfilOym4LV4K1fGGPjkUGZ5lVwH
	 n2UA792NQqStZCq46Hhu/vGwa1FC0PttB9xhMXU4LbMVIzaPHfOh1bQBbV2caxZIXMHv0
	 nQvd3yAukqNnsSa1xthZAeXo5QciglNTDBqZnzU6q9D/PKJXz1juOILVw2apdrCiRRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UboZjb2r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.62
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010062.outbound.protection.outlook.com [52.101.61.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640F9606A31D;
	Tue, 15 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UboZjb2r
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LR8iY52+WNaT7vUmgyCDroYCQFAzJB2vyjp6qPVEyknjky61CCGMU9w6ZUcqNbOhQbQIhtU4QEmSCNf5bfXsTgM5MqPrxiuSOHPeGkdG4A41ozRPHNvasSSVzkI3ub9DJc5rAjRK572Vi3lr45fwnY1L+BBRdeEE/rVGBhU5wpTGfRgz0N8BeQEl1g7CyBWhLHgOd5j0H+Z735S0AFjVsQWSMmLatT3IicXYWXdD+P1MJJZaDp3jUkhF2VeFz7d4TNERMGvZJxokinM3PpP+Gc1KTNhfnWRM+nO5gumM5i7RTbMLxTTLfgQicNKS4i8z09EMdo8gs1rRXfTMmgAUHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IAqW/zrCVJNLPuOJLz5PWGsjUrB6sWpMqw68Mz69Nt0=;
 b=wKClLKuaLgxlUZAmZ9PSHsgRaiBG7BJzF+9cR2/CJiW6YNwGDwAyNBTVRP6BioP9yE/8fv1fZVPAX7ofiZimMI5mrz37geJeTZgmbuw+ZxzkG4eg89Irt5Tf2PZOMMA1kMd0ZBuskH5tASShHFDzUBOFW7Iq9KcW4/mq+TSyrq+h5jd8JHD4vAwJLGF8Fg/MM3Smc0HUdHqCxtmd6EJFntEtVAakaURFz12zRCzcY1oqcoRH0a9ZkIT09lNBg8gl00U3cPpqPiGZ5CRJ27Xcm5d/kdrTa1/JeBawQTlstTx+/TfpqjY3f59Fxz45PVRZtFc8NIanAjr5evBG+OVQTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IAqW/zrCVJNLPuOJLz5PWGsjUrB6sWpMqw68Mz69Nt0=;
 b=UboZjb2rHHOqukzMljdKPYO8upo1bgfsR7c2FXrsonTwNxjYsCIO7U6bWJXRzyLbZnf7FiRFyPU95WLgTNxl9UM0BSJlNq/DGFF8jiPlthdhwCzHAzqqcSoO5GcteLEgFpbRUUeRO7945x3Igr6J0avC70YjnM5hjkXTH+MSd+1kyw1+tFY4k5naaH+gk86UMDWItI0QXBJcXLzVul8PWnkKmiWHel4rlstk1RmocVft+QJA9TsZ8w53wbJwC6orDD5DgFBudAvPieSSJJ5W+RCN/RihOBzRZUI3rns5kQKPSrODcu5yYBXj4k7Jz+km9fHYn8pQcHtUsGpT0dQoaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by SJ0PR12MB8140.namprd12.prod.outlook.com
 (2603:10b6:a03:4e3::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Tue, 15 Dec
 2026 09:38:08 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 09:38:08 +0000
Message-ID: <5b2842a6-1f40-406a-9c62-20678d1844df@nvidia.com>
Date: Tue, 15 Dec 2026 17:37:57 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 1/6] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261214180145.1290933-1-acassen@corp.free.fr>
 <20261214180145.1290933-2-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261214180145.1290933-2-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI1PR02CA0005.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::13) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|SJ0PR12MB8140:EE_
X-MS-Office365-Filtering-Correlation-Id: e430332a-21d6-48d6-b4b5-08df5a8f2048
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261021123027099003|261026121527099003|261021135927099003|261026140227099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|56012099006|4143699003|11063799006|3023799007|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	PPoOe9ZKDZwJ/xcC2Fz60HNvn6Fpa2ib9f/xp0sCJpcwisNw/HUla+8Wfe4X5/vZRoLRfvjxkOgvj6pPAo0TBkBjO0Sma0p6sfYexaz4jHgcaEm7alhtYE7J86qmgtRfVgQHNRv2OpKqeXGj7Imj5SmLelXJk7aRzDDoMMupHKuQx7eNeVqY1y9Ol8smApjGawySa4lSBde82FmcNUC1HnZQoflNH4FRzgkJGlX/uQXPAFa+Rq/fSKSlIqh2HjhdSE5iw0D4IK/bVZh/5272EiELNL3o/N8x2B2/GKvyNTk11y2GbFnQ1S2Y6gpPm+FCnj6eIS2+cznVP398hiKm0WYuIWcwtkR02isRHZQzg/3nuoDB59Ve4i9xWONqFUntEnxPdt3BB6nwQSR3aNiOpIsiIipuXR+KPUnD2VY0EfvA91hFToQsuvVc8ivrbsGzub1rkZ3ZPnXOp0j3A0HKwa314t3k7f9bhs1P3fiVtkYxKyv19YUz7UzqwwNPuHcfP4SLmJU4XW/JMl+cTgMpKxZUGnPgwFUuQqdjr36Pdw5oNyOdZqwptFtyuNLYZSOMZhfaGhI6cWgzh6RHn2WZVDcEitbcw0QELLZQYGfmN6BtRXmng1pJFnrQjWvlaUOW7SkCMjYm80CikCMGn0CDv+jfvyVSnRMv/JkfSOwWmAM/JP78KrsYqqAsPRhA6ns2W9+tTAoPIClkMTuDj9QEYgio8BV0D2hQXG0KDLziHaQxZ/i18EbBErghsbmMiGe6
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261021123027099003)(261026121527099003)(261021135927099003)(261026140227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(56012099006)(4143699003)(11063799006)(3023799007)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cmZEd21tS2tmOWdZakNsRjloNElGMkY3ZGR5Mm5JNXF2T0Y5OUpoVjRRZC9x?=
 =?utf-8?B?dWExT1loUGpsaDBBaHJjRHFmUE5hVnVzMEtPQlBoT3BSUzJqMVpKQkJTMDR4?=
 =?utf-8?B?dEF2V0szemV3TWdWcU9ueVRTek1LV3hQMUhoR2xzTjN4azRHbkVocW5qZm1T?=
 =?utf-8?B?elR3V2ZsdkxHT0JSTm5rOHNReG9TZzJ2RmZvUVdIcDZheU1RRWpjUXkrTGJq?=
 =?utf-8?B?T3l0VEE5eU5wMHIwWkM4Y3JyQnNhWFdtS21lVFFqWXgrc211Rkc3MGpCRk90?=
 =?utf-8?B?cFRsZzA0UUsyQldkU3JncmlwbmpHL2I0TDJzTGlMcThmTllzUlYrbHppSjdE?=
 =?utf-8?B?Q1FUVjVmalhLN09zK0FlcDZrWUNqMVgxVGVNUE85V0xlcUhxTTNsamNETjhT?=
 =?utf-8?B?aGRmN2JvdHdMd2l2TGRyaHlMUW8vaWd4ZlN1c3pjcDZvRmlLT3IvTXFQZEE5?=
 =?utf-8?B?OUl4bnZuTXhBczBKN251QzlaSWhFbS80Yk1YMnJraEExem5OaUhJNTZtcE1p?=
 =?utf-8?B?RElCbElJUlNLd2xRc3B0SnNhY0lOYm1wZjl6TThZc0lHMi8wTHpFQ0JxZytU?=
 =?utf-8?B?eEY0VE04YlAvZW5NbDc5dytzNHBWdzdjdDM2WXFnSFJqRnpGRC9acmdNdU5u?=
 =?utf-8?B?a1pabkxUbVhQVkRQVWZTYVdjTGc5NFNHNlEyNnRTYlBDYSt2Y1ZPakVvVHVn?=
 =?utf-8?B?cldocFVoVVQ2ek5HNHFwL3VSWkpWeHczU2duVnpKWU5xWWpmdjJTbFd2Wk9W?=
 =?utf-8?B?V0F1bXphNnZGRFFkbzR0ZTlBV1JQcFRSeTdWTmtyK01xYnVJOFZ4WDY5R2xG?=
 =?utf-8?B?YW9OUlNIZzJrRU9RNEIxTE9Vcnl5Umo3VUU3bno5Tkl5VWl4K2sxeTU2SGsx?=
 =?utf-8?B?RVhhdTRhTW1LWjFmYW9YTFZ3Z1YwR2xIMjdvWHJqYyt4dzhEOEJaY05SSVNm?=
 =?utf-8?B?MGlVTXRKSDE1UVNPNy9kOW56K2psS2s0WjgvdUZqOTFEMzdtamdCdld2U3hw?=
 =?utf-8?B?Rm53VFpqeGRjdUo3dXBkNlZwYUFIZFlLVGo0L3djOGZ3ZnY2R0lqTWFrM3Ja?=
 =?utf-8?B?NVBvd054dGNpeVJNVCtwc1ZjWEFNMFFuKzJXYkQzdkR3MTNMSnNzRWd3ckVL?=
 =?utf-8?B?Q0lCK0hGYmJ1OG12Wjd2Wnd5SGZjSUowYWVEMzBpenRrQStidjdXRkY3ODdm?=
 =?utf-8?B?ZWlwYys3OWpiN2VneVhQbDJHWjhJODZ5Y2o0R1FwaFRzWmJyVWpWd0R4K2Ft?=
 =?utf-8?B?VDFxRjB0d3E0TUg2VzVsRkdiZEFGNWNJLzBwSEFiRkRUUkcvSjEwSDFKTWtK?=
 =?utf-8?B?b1A3bU5lcjZ0cVZPUlFXakN0azlsL0duR3V3eG9BdXVuQzRJVEZtYmFnSUpz?=
 =?utf-8?B?ZTVOMlRQZ3grUHdpYlBYM3VySHZxTVh3bkxicXNMZnhJNEp4TG81cmhibXNk?=
 =?utf-8?B?eUdMTUMwNHNCVERpb2RmMnp2SFYzazlXWWxrOHQrS09SQUZyTVMwSWhtSEgw?=
 =?utf-8?B?bUNyOUtzME1HTXEvY3ZLVDJEOHFvc1J0eHNncEJjRjAxcWR2dC9KTmxUbXlK?=
 =?utf-8?B?Zk9aTTV5OEhFb3BUVExwY0RKdlM1Wkw3UzdiaHB2YnN4b0w3Wkh5Qy9VcHBn?=
 =?utf-8?B?aFNJcEhjRWJQdkhOa2pKV3NGemUwNDVzKzd2aFZqUHBtYVNwd0lWVlNBMVk5?=
 =?utf-8?B?akkzbXZuQ3d2S1JPWTdETE5QS1lrT1YwVHY3VUxMNjZVUkdTbjNINGM1V09m?=
 =?utf-8?B?MEY3R1R6aUluUVVld0VyUVRiQXIrU0lHKzB4aXNUR1hhcEpNNWdtZTI4ZGpv?=
 =?utf-8?B?azZIU01JN3BYa0hHVEVRcVNHcjR6ZlR1L09VZWxHTjRzbFdCRklySEJvbFI3?=
 =?utf-8?B?TWYzRWl3b2RvY1ltZm9LcmtiYW9rZlk1ajROSnF4M25zYTVQQjJFUGFFTGQz?=
 =?utf-8?B?QzNUWXhiekY4bW5FaG56SEF4N1AwNVFHcFQzblNrcWthZ09XcWJOZkMxRG1o?=
 =?utf-8?B?YzhxdDIzUTg1c0tMMW9wSisrWXVFZ0xUTkQ1SmgzV3A3SVlLRE9adUlhRUdn?=
 =?utf-8?B?UTZBZXZjMnA2ZW9iQTR0ZlppOHovc3d0L2k3Rk0rNUlYUndwRzA1T3ovVlVE?=
 =?utf-8?B?UGYzeG5ud2ZGZnpQcEY5ZHE1dTFqeFVTN2MwU1YzRzI3RVdDTTZEVk5OZlNK?=
 =?utf-8?B?bVpleWpBaktFd0tHeTFCNEhUWElLUGU5WmZUMFJVWGNvZHYxTjZWbWVKcTRq?=
 =?utf-8?B?aUJUczlMQjNpTGg4aFU1UHg4cGF3TzJwcklDd2NESHAxRFpHQ0FxSjEySE40?=
 =?utf-8?B?RVJ4UDVwOEo2ZU90K045dEJoSENrRHRCOHNTUldNMmFOeUI5QW8xdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e430332a-21d6-48d6-b4b5-08df5a8f2048
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:38:08.2238
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KChxJ2W7eSDLb1lyR/rOqCABXQYSPIOowwBkzEpBMNu7qlHKd1vunOGLNnqXsN/v3wBvoWEXJdlmAiqz8QYZWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8140



On 12/15/2026 2:01 AM, Alexandre Cassen wrote:
> skbedit queue_mapping steers a flow to one RX queue. ice, hns3 and
> octeontx2 already offload it. Add it to mlx5e NIC flows. The rule points
> to the direct TIR of the channel and skips the VLAN and MAC filters, like
> ethtool steering rules.
> 
> The direct TIR takes over the destination of the rule. The action must
> come last and cannot follow a terminating action such as ok, goto or
> mirred. A goto would also unbalance the reference count of its chain
> table.
> 
> Removing the channel of a rule drops its traffic until the channel
> returns. ethtool refuses such a change for its own rules, not for TC
> rules. A channel change racing with the range check of a new rule has
> the same result. The check reads real_num_rx_queues. A read of
> num_channels can be torn by the struct copy that writes it.
> real_num_rx_queues never exceeds the number of direct TIRs.
> 
> Tested on ConnectX-7 with firmware 28.48.1000.
> 
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
> The range check takes no lock. mlx5e caps real_num_rx_queues at the
> maximum channel count before TC can add a rule. A channel increase that
> fails sets it back. A rule checked in between then drops its traffic,
> like a rule whose channel goes away. state_lock would close that window
> but the count can still drop right after the check.
> 
>   .../net/ethernet/mellanox/mlx5/core/Makefile  |  3 +-
>   .../mellanox/mlx5/core/en/tc/act/act.c        |  1 +
>   .../mellanox/mlx5/core/en/tc/act/act.h        |  1 +
>   .../mellanox/mlx5/core/en/tc/act/rx_queue.c   | 67 +++++++++++++++++++
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   |  4 ++
>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
>   6 files changed, 76 insertions(+), 1 deletion(-)
>   create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/Makefile b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> index a1871259210d..f8d1696ab5eb 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> @@ -56,7 +56,8 @@ mlx5_core-$(CONFIG_MLX5_CLS_ACT)     += en/tc/act/act.o en/tc/act/drop.o en/tc/a
>   					en/tc/act/vlan.o en/tc/act/vlan_mangle.o en/tc/act/mpls.o \
>   					en/tc/act/mirred.o en/tc/act/mirred_nic.o \
>   					en/tc/act/ct.o en/tc/act/sample.o en/tc/act/ptype.o \
> -					en/tc/act/redirect_ingress.o en/tc/act/police.o
> +					en/tc/act/redirect_ingress.o en/tc/act/police.o \
> +					en/tc/act/rx_queue.o
>   
>   ifneq ($(CONFIG_MLX5_TC_CT),)
>   	mlx5_core-y			     += en/tc_ct.o en/tc/ct_fs_dmfs.o
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c
> index 0380a04c3691..9b5d7d5ee271 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c
> @@ -41,6 +41,7 @@ static struct mlx5e_tc_act *tc_acts_nic[NUM_FLOW_ACTIONS] = {
>   	[FLOW_ACTION_ADD] = &mlx5e_tc_act_pedit,
>   	[FLOW_ACTION_CSUM] = &mlx5e_tc_act_csum,
>   	[FLOW_ACTION_MARK] = &mlx5e_tc_act_mark,
> +	[FLOW_ACTION_RX_QUEUE_MAPPING] = &mlx5e_tc_act_rx_queue,
>   	[FLOW_ACTION_CT] = &mlx5e_tc_act_ct,
>   };
>   
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h
> index 2e528b2c34d6..e6df5f0f27a7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h
> @@ -94,6 +94,7 @@ extern struct mlx5e_tc_act mlx5e_tc_act_sample;
>   extern struct mlx5e_tc_act mlx5e_tc_act_ptype;
>   extern struct mlx5e_tc_act mlx5e_tc_act_redirect_ingress;
>   extern struct mlx5e_tc_act mlx5e_tc_act_police;
> +extern struct mlx5e_tc_act mlx5e_tc_act_rx_queue;
>   
>   struct mlx5e_tc_act *
>   mlx5e_tc_act_get(enum flow_action_id act_id,
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> new file mode 100644
> index 000000000000..4a3f46f134e1
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> @@ -0,0 +1,67 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +
> +#include "act.h"
> +#include "en/tc_priv.h"
> +#include "en/rx_res.h"
> +
> +/* No action runs after a terminating one */
> +static bool
> +tc_act_rx_queue_is_reachable(struct flow_action *flow_action, int act_index)
> +{
> +	struct mlx5e_tc_act *tc_act;
> +	int i;
> +
> +	for (i = 0; i < act_index; i++) {
> +		tc_act = mlx5e_tc_act_get(flow_action->entries[i].id,
> +					  MLX5_FLOW_NAMESPACE_KERNEL);
> +		if (tc_act->is_terminating_action)
> +			return false;
> +	}
> +
> +	return true;
> +}
> +
> +static bool
> +tc_act_can_offload_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +			    const struct flow_action_entry *act,
> +			    int act_index,
> +			    struct mlx5_flow_attr *attr)
> +{
> +	struct net_device *netdev = parse_state->flow->priv->netdev;
> +	struct flow_action *flow_action = parse_state->flow_action;
> +	struct netlink_ext_ack *extack = parse_state->extack;
> +
> +	/* The direct TIR takes over the destination of the rule */
> +	if (!flow_action_is_last_entry(flow_action, act) ||
> +	    !tc_act_rx_queue_is_reachable(flow_action, act_index)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "RX queue mapping must be the last action and cannot follow a terminating action");
> +		return false;
> +	}

This rejects a separate "action drop" after queue_mapping, but what if 
"drop" is the control action of skbedit itself?

   tc filter add dev eth2 ingress protocol ip flower skip_sw \
       ip_proto udp dst_port 2152 \
       action skbedit queue_mapping 1 drop skip_sw

tcf_skbedit_offload_act_setup() only passes FLOW_ACTION_RX_QUEUE_MAPPING 
to the driver, so mlx5e sees the same action for "drop" and "pipe". Can 
we reject unsupported control actions there for RX queue mapping?

> +
> +	if (act->rx_queue >= READ_ONCE(netdev->real_num_rx_queues)) {
> +		NL_SET_ERR_MSG_MOD(extack, "RX queue index out of range");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> +static int
> +tc_act_parse_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +		      const struct flow_action_entry *act,
> +		      struct mlx5e_priv *priv,
> +		      struct mlx5_flow_attr *attr)
> +{
> +	attr->nic_attr->rx_tirn = mlx5e_rx_res_get_tirn_direct(priv->rx_res,
> +							       act->rx_queue);
> +	attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
> +
> +	return 0;
> +}
> +
> +struct mlx5e_tc_act mlx5e_tc_act_rx_queue = {
> +	.can_offload = tc_act_can_offload_rx_queue,
> +	.parse_action = tc_act_parse_rx_queue,
> +	.is_terminating_action = true,
> +};
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 707af8f014e8..336b3c8bbb5b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1270,6 +1270,10 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
>   		dest[dest_ix].type = MLX5_FLOW_DESTINATION_TYPE_TIR;
>   		dest[dest_ix].tir_num = nic_attr->hairpin_tirn;
>   		dest_ix++;
> +	} else if (nic_attr->rx_tirn) {

Zero is a valid TIR number. If FW assigns it to a direct TIR, we fall 
through to the VLAN flow table and ignore the queue mapping.

Can we add MLX5_ATTR_FLAG_RX_QUEUE to attr->flags, set it in 
tc_act_parse_rx_queue() and check it here instead of testing rx_tirn?

Thanks!
Jianbo

> +		dest[dest_ix].type = MLX5_FLOW_DESTINATION_TYPE_TIR;
> +		dest[dest_ix].tir_num = nic_attr->rx_tirn;
> +		dest_ix++;
>   	} else if (attr->action & MLX5_FLOW_CONTEXT_ACTION_FWD_DEST) {
>   		dest[dest_ix].type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
>   		if (attr->dest_chain) {
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
> index 53b6043e33d2..e57f969c639d 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
> @@ -67,6 +67,7 @@ struct mlx5e_tc_update_priv {
>   struct mlx5_nic_flow_attr {
>   	u32 flow_tag;
>   	u32 hairpin_tirn;
> +	u32 rx_tirn;
>   	struct mlx5_flow_table *hairpin_ft;
>   };
>   

