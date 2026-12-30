Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798669088;
	b=3j4xY1kK49F/P3ONXS/fPCnoMdUA72H2C7YJYk8x236nwu1hpbBuiHBXFGkYweG+mTmE
	 7dtRySufEzTNahJkqb8faLdwQyAHiMpYkk6BsyPU/szuPYGs3Oi5oa2pThz3soaNxO9yR
	 v0ZDXX12CDaYXgCbcjm2aSlxcTjTOO83BTvP0LNztdu6sQgkUsGTEDWNhBPExGQdu0abs
	 lzdwjjqsY2m/wYrH1cWcYdGKmk5fnB7S+NXciagDos6nNhM8qMOmMDkq9k7BQJ4zP6TFm
	 R56Qg1lO57VdOqTI2rep1I9JUs5CFtR33g08oRZYOKqTryBDuqMp4NJ5hfJRFh4hH9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669088;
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
	bh=hH/Nb6gWOafaF5CQOjmO+wF4KMJaQMCbADHQDSUv3Ek=;
	b=cIGVHwijfKmqhmHUZAx/pLSA0XmsL1Bwf0EVTNU2tvfAgMOgOrnzN0lTGR+fOTwY4jvC
	 jnrbtuTWxKv+iRUbIyc0UdOCI8brZy4bvo9UIvP9+bHrC7JiUQqreNXkntDVnp/2d60gX
	 8g0qws7K6onTBT5nkXkgnAI2gFgCq+Hq38yqGCOdbQeepVIc/TQ7XJhDxN0QuFO6z0gVK
	 rY2geh3lL8LdZ5Xhpger2hAWxe0OMpU7hBhpfKDahWDCsWd0UO8EDhIylVZXeb2443cDA
	 SAvwQMtq9Fiw16ElTDe6qjP6Lh7aodObAciWD1j098zEtXxa3MniIR6FvUM4HTMMFtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Tq2yTyt8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.45
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012045.outbound.protection.outlook.com [40.107.200.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE072606A31F;
	Wed, 30 Dec 2026 22:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE072606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Tq2yTyt8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WinLfR/RKLM1tS27SUG7T0P6jd4IxNiRcDLLcwLvXEPkASHdZjRW+YTBY0WqyDPOiY9L7HC27w1DRQabA6BASe2ud75ctI1WUmOcCX00DDJJzNEeEyZcqAnmhTSki9+M3hdC5fVxflPvUFVaseIqssoECew2dLxeool2ZEjXMDgx59SMtm95C1Ha1h6STcOu4MS/rQfOWaFLP3TCsHOMzB0UEdqAbzRoyS9CYChiWzdydLgKnPWCb65C/yFL/6Lu0pYGZXtN5vm1PWjPURWa6Cyhhv+wOZIZc9eS5ud+HrNTUcdUex1JyQm66Xm681bnWjZxbm6GJ5cM2hA4o1L7vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hH/Nb6gWOafaF5CQOjmO+wF4KMJaQMCbADHQDSUv3Ek=;
 b=jc3B4Pjcj4Te2/8Gh91TL+kuGbXQQSY2ImHXmXefZFx3Px1Cpkg0i3KE7DBtf8DgSBjbj7lQfvzW7keXoPyIsNuoeDCh3XD+dkHHjYCPD9XAtODuNqSQrFdh34OaBM/klUD39cbmv+B28QF0msbUzlyhuTYYLedHsu2qZA7TsTwTvJJL334HotUHhnxA+ZpGsPdDtPNGI9XvRmXxgfZ1zsH32j15ZsgzzXxHH+8T1xqFUKOo8N4GKPuHV6mQMpX5fyeppY6r9IrAfUqdiby+/ZyOFA/IIrsdPdV0jseb+7VH1nzAtOAxpkXkJZswC1dDZ9tMIT8DPNRkzKPrN4Hm5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hH/Nb6gWOafaF5CQOjmO+wF4KMJaQMCbADHQDSUv3Ek=;
 b=Tq2yTyt8L4I+8nr09wSdFnFY+Dni0HXG3StXZMAJ8JMezsBjWY6kww3nWDZIvgnj/WKptIlfZ6VA0Pzl6yUJFOlz+rIGcqDE/EWKvFZA4a5F8DTNRVK8YjmHWb3cYqyqt+l77JR1DnrjVLGC2RUSXQ4iC4/YXw8z8OZMWoqqu/8g+6LyWBpwr6A02UeM4F/CxKicQWpAXvx3ETNq30cTAqpqwYSgkUS8kDngJah4KROy5Ass5LrGyjmxr5bBH6Z8uLnnktc3gtGNamZBjWicNfzqbNN9UaECdxvq8cGJqzx/4n5ZWOJKfVbQNtujYNcXeW7a1T0xK2YLx3VK9VUUWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by AT6PR12MB026081.namprd12.prod.outlook.com
 (2603:10b6:170:113::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 22:18:02 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 22:18:01 +0000
Message-ID: <65ad1c34-cf38-41e8-887b-7a7d12a2f6c1@nvidia.com>
Date: Thu, 31 Dec 2026 00:17:57 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: kTLS, Disable TX pool resize works before
 list cleanup
To: Sicong Huang <congei42@163.com>, netdev@vger.kernel.org,
 saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org
Cc: borisp@nvidia.com, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
References: <20261230135313.599979-1-congei42@163.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261230135313.599979-1-congei42@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|AT6PR12MB026081:EE_
X-MS-Office365-Filtering-Correlation-Id: f67a8dda-d597-4388-fa07-08df66c2c48e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|261223233116899003|376014|1800799024|23010399003|11063799006|5023799004|56012099006|6133799003|3023799007|18002099003|22082099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NZPI3tRUPyjJNhbBpHiIA1KdN2+M7ZTHeoMq8EZXYjzKKtd2rc3UU1GruN1xvRfytq9lIqsZWnkas56Ho72AfxZhwID73qsGG4Vb5H64jjAqcigez60TbVVYujCSUzdFcks5XpQZDYzljBMR2amIU6j2A0+CZet/tppTCwtziDce86RAqjN943PXH7oe16uC4lOIRyw60g/lKhG/wNMn1VeU7Bxa0sEvmfvW2Y8KL8ZDuCzhxRmbBeSmWKsMxD4piAkVghdlkWNHbC5rKzQHsugnVhtBS6lW7gayQwBTnLV04wHqU0Undc8RdrMALutwYc0/WMV+hx37TGWafLRtMmHRkcb4NUxcQN/PKaF1+CjKjDBe2YK/++oeWsy+qPzZuUtKXMaWIG7p6Kj7/oYutTvuimX16H9nuXWjqDM8NNyq3R15dF2iWH9WBvQtY3cxhjdvOLDjQW01fcy+Rb1Hz6FcSHGVjQAD4bngczZyoGdjDC9bSwQnESd7npK5+T/YrbEFJOMPAlZ2rS5Uz3YnKRfraPkYx3on34RdDnuts14mnzd7taqyckjGJRomITtwbc0XsVX2Zj/JWnv/t3g/Dy9Mn4PbPRl3YZBF+umRPpgcsXQtI/J+uW85TyEk44AzJbsrp2l0W+Yh7XZLSyhMehyw1pjIAuL1GTmCBT5GPg0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(261223233116899003)(376014)(1800799024)(23010399003)(11063799006)(5023799004)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MlROeTVyOTdZK1pvZmdidzZDQ0xRSURZUWJQMzFCbVlQbFJQWlVmaHkzSUVh?=
 =?utf-8?B?VkNoaXdaRUxkV3haUWVxejR2VEw4OS9xQU02S2FTb3E4V01JQzRBSjc5MXJ0?=
 =?utf-8?B?eUQ3RHVXNG16M2gvTlY0ald2RC9RdzNCTk82eEdiNml4eUhCYlI3WGdzQmNz?=
 =?utf-8?B?VlRZc3Z3TC9lOFgySGpkMFFzYUJ6dUs0ZFFYL0JPUGlZcFExWnhSdkNjUGdO?=
 =?utf-8?B?Q3hER2U0cU4ySk50S2hVS2loRXQ1SHZGZlVzblc3MHM4ZXRBSVhJTDBmd2k1?=
 =?utf-8?B?cTZPUHhEV0tzWDR2K082aTRDcUJyVnk4RVppRk40eXYvaFhQZzVJOVp2WCtm?=
 =?utf-8?B?MUh5Q2RvZ05nMUQycDlTb2dBYyt3Q1IwcjlEeFk2YmVEOWJMaG5PSGlBVSta?=
 =?utf-8?B?dm5PaEkyajNPWTRPeDFvZHBpN0oyK1dUR3ZhSTQxMkxPUzVicU5vZHFrUWZw?=
 =?utf-8?B?NUdoSmJ5RGFlTVhUb0JRVVAzaWdMUlRqOHlYc1FSTWc4Z1oyd05iL3lmR1VT?=
 =?utf-8?B?TVVlM2xrQkZZUTRlOXlORHFscmVlYXZiRnlRSExlaVY5UFVVWFRIdjN2Qy9N?=
 =?utf-8?B?WGF5cEVBQTdoQUtlNlZVQzBoQ0F5T3BQM3ozZTl2NTJreUlLMlVxeUdHazlp?=
 =?utf-8?B?QWE5TXNpNkhnZ0h5OWJFUkFwU01BZHhuam1GMHhyT0hIRzh6N1dGYnpXdkx4?=
 =?utf-8?B?RDBtai9SNlNzY3ZVVnJXVGc1b2p3N0hmU0hMZlhOWE4rK2QrL3dqYURXRWgy?=
 =?utf-8?B?SDJtT3pJT2FweWQ3KzVaeEFiNDkyVVVQd0lvU3pJSlliTHZ6emFReDNqd09i?=
 =?utf-8?B?K3dkMkp6cE10Ym1QRlh3Mm1ZVVpZaHVrRzBacW1XMkQ2RFN6dHVUODlJZk82?=
 =?utf-8?B?VCtBK1VRbi9NQld6c2FldE03MnZrYitUUDM4c1VIb0tkNlNCWDV1ZmtJWjh4?=
 =?utf-8?B?Zk13QW5qUEY0YThpV1R2KzJ4eEVRWWkyaEZCSzdVenQxeFhndDV2cSszeE03?=
 =?utf-8?B?VDZkN3pYQklHMno3VFo2NTExcTZZZURIUnhhR2dqSHZuQzgzZisySkpmZ2lT?=
 =?utf-8?B?U21aemVOZWc5elFicGpHWk1sR3hYUVRUQTZ3SmxZNnl6UTdFakRWM3ZLeGFw?=
 =?utf-8?B?T1BFVnJBMU5yd2FmdUlqYk1ObzZsQjV4SXhwREUxRGIrZi90VlpMUHZFVjlk?=
 =?utf-8?B?ZlJaOUR3MFMyMlcxQ3p2ZmU0Z1ROVi9hV2tLbFJBVW56cDhacDIza3BLWG9R?=
 =?utf-8?B?RDJlZ3FKQmxLK3AzdmkzTERWVTJHOVFaUzMyRi9adldINXk1LzN1bFNYZUtI?=
 =?utf-8?B?NHNiRHliOWhGY0hGN3UrQWhnQVRMcFJwWEJyYW80bjhUd2dTcjd5YitlN1o2?=
 =?utf-8?B?TDNJMzhVZUphQjdRdTQvWXljamwvRXB0TlBWc3gxbTFiNDVVTWt0THUwUHZ0?=
 =?utf-8?B?M0NZaWkrWmQ1M3EzUzhuYWNQbnFFU3lHcVEzL3hjUVNMaDYwOEMzVE5WWGdU?=
 =?utf-8?B?cExSTFdlekJ6NXV6TlNjdFVWOWNzRStJeDBCRUlxL2V1ZkFVeUROb1FBa2p4?=
 =?utf-8?B?QWN0UWdQc3pVNzV0Q0pTMWNPUU93bVVkZnYxU1dSNlBwS1FhT2l3dDFrejAv?=
 =?utf-8?B?Q3lSeDcwNUFvNmdWRFl6Rkg2bS9jOWNueENIaG1hZ0ZKK0ZuWjZxZUExZE5L?=
 =?utf-8?B?aitBMWNOM3BLYjByMWtFbU9VVldqNStsUGhOQTgycTRYZkdyNlJ5OHhndjNv?=
 =?utf-8?B?VlVTNUpNQ0pqN3V6RmhNSjVNcGZ6WnhqUXMrM3VGMmFqbEt4Zi9qcDdjYVI1?=
 =?utf-8?B?YUdlbW1BUkQ1WTFpNzgzR2E0RFkwYTQ5Z1JpVkM2Y2JtREd1Z0xYS2Fwbk1o?=
 =?utf-8?B?eERadW5KeVlockxXZnQxUm5SRFB2Z1d6V09zdG9wYS81NWwxNVpYR3ZrMG92?=
 =?utf-8?B?dGZaZWRuVVNicHNNNVB3SkdWY1hHQ0pNdUdjQllFUXV1eDdqd09uR3R5TExB?=
 =?utf-8?B?RnNld0FYUEJrZEN6VlFPa0NKTTFnTXRBWThTeEkzNm5yZlNlZEVabHI1T1pl?=
 =?utf-8?B?WlFyMXFuYkhuK1JzbThJYzI1SnpMR1hJNFlGZDZIRmQvRysvWkZwdmhBb01I?=
 =?utf-8?B?SHRldnRTakliREF6Mk5zVE42VUwzbFhpVnpIMXA4aDNrWG5iVElnMEhFUUVh?=
 =?utf-8?B?ZjlpVFRzN05SZlJldVNZVitMdnU3elFtY0ZBK1FXbU9JcVg0TkgyaUZSUHlX?=
 =?utf-8?B?aTFTVG0zL01JWVZqbXhscDZGNjVQMy9ZU2xyS0VFb3E5QzVvTyt4UnZ3dDQ2?=
 =?utf-8?B?R0xMNm5QaVBNYkIwNmJHSmZheThuSzU2a0lLN1RoanBIajBQWWh6dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f67a8dda-d597-4388-fa07-08df66c2c48e
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 22:18:01.9213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MGloRItyWH/5TRMOxKazGKy83mCmcft0qkRA7zlOz6lxbQkiEEbBrcy/Ctnu3ZzFJ/wAYMRbVc06POfnUE9IHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB026081



On 30/12/2026 15:53, Sicong Huang wrote:
> The mlx5e kTLS TX recycling pool dynamically adjusts its capacity via
> two work items, create_work and destroy_work, executed on a private
> ordered workqueue (pool->wq). Both workers serialize list mutations
> with pool->lock and requeue themselves while pool->size remains within
> their respective watermark thresholds (<= MLX5E_TLS_TX_POOL_LOW or
>> = MLX5E_TLS_TX_POOL_HIGH).
> 
> During teardown, however, mlx5e_tls_tx_pool_cleanup() invokes
> mlx5e_tls_tx_pool_list_cleanup() without holding pool->lock before
> draining pool->wq via destroy_workqueue(). Because the final pass of
> list cleanup frees entries directly from pool->list without unlinking
> them or resetting pool->size, concurrent worker execution violates
> memory safety:
> 
>    CPU0 (teardown)                   CPU1 (pool->wq)
>    ---------------                   ---------------
>                                      create_work()
>                                        mlx5e_tls_priv_tx_init() x16
>    mlx5e_tls_tx_pool_cleanup()
>      mlx5e_tls_tx_pool_list_cleanup()
>        /* lockless: kfree(priv_tx)
>         * without unlinking or
>         * resetting pool->size */
>      destroy_workqueue(pool->wq)
>        /* waits for CPU1 */
>                                        mutex_lock(&pool->lock)
>                                        /* pool->size + 16 < HIGH */
>                                        list_splice(&local_list,
>                                                    &pool->list)
>                                          /* UAF write to freed
>                                           * pool->list.next->prev */
> 
> In addition to this use-after-free write (and leaking subsequently
> spliced contexts), create_work can race with the cleanup allocation
> and traversal to overrun bulk_async->arr[]. Similarly, a concurrent
> destroy_work can traverse and cut the same leading entries as
> mlx5e_tls_tx_pool_list_cleanup(), causing list corruption and double
> free of TX offload contexts.
> 
> Fix this by calling disable_work_sync() on both create_work and
> destroy_work prior to destroy_workqueue() and
> mlx5e_tls_tx_pool_list_cleanup(). disable_work_sync() cancels pending
> execution, synchronizes with any in-flight worker, and keeps each work
> item disabled so subsequent queueing attempts fail.
> 
> AI-assisted code review identified the race by tracing list accesses
> in the resize workers and the teardown path.
> 
> Fixes: 624bf0992133 ("net/mlx5e: kTLS, Dynamically re-size TX recycling pool")
> Signed-off-by: Sicong Huang <congei42@163.com>
> ---
>   drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> index 29769fc99..4030bd8a9 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> @@ -408,8 +408,10 @@ static void mlx5e_tls_tx_pool_list_cleanup(struct mlx5e_tls_tx_pool *pool)
>   
>   static void mlx5e_tls_tx_pool_cleanup(struct mlx5e_tls_tx_pool *pool)
>   {
> -	mlx5e_tls_tx_pool_list_cleanup(pool);
> +	disable_work_sync(&pool->create_work);
> +	disable_work_sync(&pool->destroy_work);
>   	destroy_workqueue(pool->wq);
> +	mlx5e_tls_tx_pool_list_cleanup(pool);
>   	kvfree(pool);
>   }
>   

Thanks for the patch.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
