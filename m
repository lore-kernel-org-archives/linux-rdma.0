Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841324;
	b=hwf82VQ1DMK7lnrfcofYq8URQUMnL2b1d1KV6irJ8gJo4TL8v0tuRUXd1Ng7b1qhOg00
	 TAYFGOSpcuPiKS090GA0nB/SOccJw6S4PBSdkHsmUnkVx+l3CgGoyStWDhQk3OQUVw3LY
	 97ulB5NW5HUdo8FEYsYaU3QW69HWY68CwLPu2DISYp+PyAgoeMVuT1Iu8ksbz4vp/HPwW
	 97YesN92R2eqPKIncjE/e+t4uqbNeR2u9oZYMN8elF4ZpwRyyxYsHIXUmqVEVwYQppTtY
	 NB6soX86wE1Fhzep/NovHUK9mOSPV8iw6w7OA39Hx9gnTL53tIn282+C9Co5yyijvww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841324;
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
	bh=PJWC+CSn9kywAjc7rHrVYQv2gr4zqJ11uFy53KOg2H8=;
	b=28JohkvbTz1V36bTC8EXpkiAj3BTma4QVha+bKbr995uWn2EKBz/sQc2Kn+kvFWAG04y
	 AkaWP44MJ9H9Ca7mB8IW/3zdZYgR60Arnr+IwxFio9vRskmE7q9wAWstlnNNzpKUGVqF8
	 3PO67Vm6FIQek/yyfo4M1jK4HMkEep8XZptnasYijuvmWBTiGQ9B6WTQpg8e9CCoy9ney
	 xy7lhAmK6HsDlxLtrLKf8NG7efTCoOOv4sC5chskEeCjsuhYHiWrQB130nZMOKo/Fm451
	 5cHpiI5kbMn1YR/uoHB+zKppuKAZZwwbKCYoisHezXJFekEp8HvtspTdt1fXDpE4Dpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q8xzsZwu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.16
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010016.outbound.protection.outlook.com [52.101.193.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0714606A31D;
	Wed,  9 Dec 2026 18:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0714606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q8xzsZwu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mS6STJTJNdBPUor0BBMNREr39ClDh0xflyxqJbcWto/H74RqaHF4I0pTabhyMp+otU8nGhwPaIuwEktoomy6azG4mK9H+OY6BI/8TX6btTz5hi2jTNZMgtSKpGA4VtviGb0hzr3Ed8MK3gXM1jd79qiZ85N8+wVB5Ku9eSxPkgdAnuLrILfzfDx4VocW71m4VMJGm8NM1StGBAZnhD6dkFBTwkJ0o/LODSKVrZk73rlbIQCgO4Y2SGFsDkRKy7FI+AC//hUTzXjqZvTxRpMSXHl31nuxYhDIeQ+dS6KZdkXs4gYvMZ5zDoBUH/6zLGXwOpUwZOoYAvklXRkv3tIUbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PJWC+CSn9kywAjc7rHrVYQv2gr4zqJ11uFy53KOg2H8=;
 b=SwZ+LVAICkWicYWRMbgE9PShsHxJ/Qeq5oGurm5iLYyfIMq8IG/3nU5h84iBYcEemUgTV5nbZqFNJdgX809hT9NRod4dq9PfLQhfSCvaOz9LJh57W0BtWshjnL7qfvLD+avNxgMa5V8WhIr5/mXXkVXea9WxzWwil26q0yXKmAkqHAzHfYsih8QJFl7w2Pc6YwFUtL2WSXUCcI1a3pbepQ0TdCW/vPnGKdTM7IW96mi15TYJ8RplYl/ySRzXhXuypQgvtaqvarNlpcq8mP/e6jZj9M7vjMJS71SI6YElyiHNSn7AJkrAGA56gD8NTjMv9HWGXx16QTQYNwixNRTD6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PJWC+CSn9kywAjc7rHrVYQv2gr4zqJ11uFy53KOg2H8=;
 b=Q8xzsZwuoI8cW5UvgjslWbmGvIAPc77nOl8Rw0NJMCSm/bMU+Py6yGwJjQOvv8zNsX5vdZ+0RT/bGKB+S0VE+uDu29GYGGvWl7UJw9q2/vyjK9PTd7Tzxn9qNNQf2Q35vYOVGaoQuqZbmYW7bWsM0TEjhA5pCe/w9jnwX9qyxZgAqAkyrZwXAwpwQjbr17z32G67NCFFs23l28zBELB45yY8S+ayBJTquwnift2kTGcKRcT2HHkEPJ6YbO5M3EYtRjOHK82RNpxRSyEdzbNJPzBlDuzaCEaAHzqZus9n9GPBEZVHNpgTpUoFtKeKNQo5GHwcCNv5/LQnULR5nnfCDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by BL1PR12MB5945.namprd12.prod.outlook.com
 (2603:10b6:208:398::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 18:35:13 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:35:13 +0000
Message-ID: <f409565c-0777-473d-91bf-cc2802d51d13@nvidia.com>
Date: Wed, 9 Dec 2026 20:35:08 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: Fix shared buffer size underflow
To: Paolo Abeni <pabeni@redhat.com>, netdev-bot+sashiko@kernel.org,
 tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, willemb@google.com,
 alazar@nvidia.com, eedmunds@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, msanalla@nvidia.com, mbloch@nvidia.com,
 moshe@nvidia.com, saeedm@nvidia.com
References: <20261202131331.3445566-1-tariqt@nvidia.com>
 <179630377858.3146.2768042714544546840@kernel.org>
 <76fd599d-ba31-4a65-9e25-81ea53fd4e55@redhat.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <76fd599d-ba31-4a65-9e25-81ea53fd4e55@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|BL1PR12MB5945:EE_
X-MS-Office365-Filtering-Correlation-Id: e51eafbe-cddb-4383-25ca-08df562329aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261102123227099003|261009223027099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|22082099003|18002099003|56012099006|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	r4mvv24qutVJr3K3Ghdy23tqboOUNL0L8H8EB4mvtaUstDHm7bpGGa0Ajk7Bf3PttxBWDV+HTlut+EFSwGXlAWfk2CJ2aQ1Op+X3FLpl951r089P+B9jU42vEg49W6mYKWfo7dLgWMy8ueHS6iAH9sl4QmP6H8asjPupNSGBqq1I9PXREA7bNvrYVFgO3CU8N/Jea0OWtM5q3g/BQUweMXnYDCEdr6TOV19oRBKcv51lhNHMKZtTux4AxKWzLNvFzaMPXGmGjiL30Msaz/P13O17m3eMBw0mmzM1MpuWU54Ioo9dyFAyc2V+uy9405YzOAzhYwBzsPDL6r1orE+sBkFsH2/P1JcqnPvjRhtjNcXlsQ0oKQRV2b66VleyAVnjtXeU78De1R8cMjvsBsmJqQeKH97HcXOZYgdh3LfAfBTStVcmEr+DuFPmePFZnv7MJNrX9VV9ni+irswQI0bvmr+y9R4+sEB/bWrzQ/7Zlkj4ZuWEtiVoIUsJjLafpvr7H3yCtJZqkT19rWJ/Dw2/69liOgkI67lpU8KwlJ5LB+uIvTKTqDXSJmgIWH5RyUQ1uln9/7GajsYNJDVRt9BcbGY+d4mp804jPx4dPnTgCaa35a0oBIw+6Pb1v60ntjnEAwdPRaR67wu66pjhkVUxb2RLGrWD04x4vgYA7DB+2v8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261102123227099003)(261009223027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ejd6MUxKQWk5RU5pZlpxUTdIRzJxTlNNYzNHSC8vT1FpcXJxanVHQ280MERP?=
 =?utf-8?B?cGNDRUNSNnFWNmZJYlpoQTZxbXd2emMzVXpwYVd4d1JsdGYvdzBUY2dib3l3?=
 =?utf-8?B?VjVCbnRIWW5CNERJNXhvV29pc092WHBPUFNFMXdGMjVVdGFZWjhoazlIRjVo?=
 =?utf-8?B?WDBSZ0xNL21NTmJNTHh2elRmdzJPK2FXdGhtRG5YWDhyZEZ6eXJNdlJmZlRD?=
 =?utf-8?B?emFEdlFCZWhvL01OWVRSaFUraExMd1poWG9NNW8zWmEzZ0p2WVpiZVhxV2Iw?=
 =?utf-8?B?NnJRUThEek9yQmRFNXVKeDAzU2NKWG4vdGd3d0dkblFhOThuZ3A3cGo1MnRF?=
 =?utf-8?B?bTRSVFR5aStoWnk4TnhaVmlQU0cwclFwVFpKdTFkdHg3dlBvVUJmZ1ppTzNJ?=
 =?utf-8?B?UENqdURqUmwxVWhvTlFuY1hZTkZ0ZjZGM2pvbG5iSG1EdzQzMWZVTHdab3Mz?=
 =?utf-8?B?cmtnZEczS2ViSHA3M3RoeU1Ka2g1dklTV05iTHFRVDArUGdDaHNXSHdjU0xy?=
 =?utf-8?B?UUtZSjlTVE91dUpYSlV3N0IzZVB3dXNPbjkwYzdmaDdIWkcrWEFHL1VKT1po?=
 =?utf-8?B?eVp2ZHF1SU82TG9qNXMrVGQ4MHJSR0Y2QngzL3BQeXR1T3E0U3VjYldVWnIy?=
 =?utf-8?B?K0djeENmeG5mV0s3V00vMDY5K2VDOUk4bkkzbXIycDNUUFJXR1lQRnFMMS92?=
 =?utf-8?B?NDlUUmQyYk1oNVpzU1V2RU1XVFFCb0ZZNXZhc1JGUU1rMkZPRnZxMkk3bHI2?=
 =?utf-8?B?RHA0ZGp5SlZKSVlBUUFPeC9DT1RMRjFHakVRVHpwZUVVYk95VXdpcUVpQWpL?=
 =?utf-8?B?Q1J1WnZyRlkvNHpLR3ZhREZVMXJSZTVuUjlpL3dQdk1QbW1XS0hXOXdGZFpY?=
 =?utf-8?B?UVJwZ0MzN3hFNCtUOFl1b2U1dXUweStBbjdrNzZpbGVjYWNmUy93UUd2MlNQ?=
 =?utf-8?B?SFBIRzBleFNQUDA0eDBZUTJDbkVMczdFUUFGZklWQTc3am5SRko4TmZ0bVBO?=
 =?utf-8?B?WHByK0VwMWMzVEFkU05xNndoeHdjN1o0NTRSYTJyRlkxYWtvck10RVZ4YThT?=
 =?utf-8?B?ZHBFMnVUMWFCREsvYWVscUtVMElIVkwyNzNXeHVFbTBlMXJ6QjZaby85SUty?=
 =?utf-8?B?WXNTTkt4R1VFeng2QkZzZUFqWWFBNmVXZ2dEZ3JUdzA3MmhLbWFxUUVoZnFD?=
 =?utf-8?B?TmlTWGxiaXV5VkxvSjBkUm9SV1JHSlk1M2t5dUtzR2ZlbDlLT3BpOERLckxB?=
 =?utf-8?B?emwyeXVtZGxhcHNXNWlNZURpWFByUHkrUk5aMjhrc3B3M2JKWCtYY3J5eWEv?=
 =?utf-8?B?bnMxNTdWNWQycmM0SG5FcEpnVWwxNDFLbDF3bXVKa3RMeU9rM0NJRVV2Skh5?=
 =?utf-8?B?SEhXSFdIUmIxTDA5Wks1MC9GQ1VuWjV2QUZmNW9PV2dpNXNudVNqSVpSWGtT?=
 =?utf-8?B?WUFNOHF4K01pZ3RvY3Y0OWloVks5Ulk1bVRrVEVwbWhrcjFYYm4zRytGbVkx?=
 =?utf-8?B?Tm92eURDOE80cHNLV3gzaUdSM1l6czFDRy9lWjlmR0F3N1MweDl1OTVlWnYz?=
 =?utf-8?B?OFRVTUh2Y2ZhRUFnL2tmcU9rdDZDdHBnKzNvaWxMbW5nRnZsRTdYTEdhRVNW?=
 =?utf-8?B?bXByeUNCVHpkWVZua1Zabjhjem00WDFxT1Z6c09DSkJtd0xwQW1TWU5sbGRE?=
 =?utf-8?B?ZGVLU0RTV1ExYm81Wkhzd3hPWC9rbWJYSjFWNk81aVY2WW01a1pJM0x5OWY1?=
 =?utf-8?B?UzQ5eitCdXE1aWNtTGwvMWJsVVhDcG1CWmpWNDBuS2hhNUFjUk9aTFA1RGQ0?=
 =?utf-8?B?eUJWbjhWbGpPRExUamczby85YURrOENwTTBsZHhVYmIvc045OHVDWXpxVlNo?=
 =?utf-8?B?b2ZKclBZQ2dVaTkxd0k3TFlNSVprbEhxdXk2YjNLcCtmaTNxZHRoQk1yRGN2?=
 =?utf-8?B?WWhKZEpKZFVjTjNkeUlzZ2IybEhRSVJDbmEweXppUzQzNmxESFdBYUFLdEFH?=
 =?utf-8?B?UHR0KzNrZGlHbm5XT3lTUDRaTUNVUmF3d1BYVVcvWU8xOVd3YVloODY1U0l4?=
 =?utf-8?B?czVtVE83bTlnbDJQaEpRWlBmOEduMEYzQzd6bzhFQjJUd0ZWejhKcmhMSTQ2?=
 =?utf-8?B?a1VsQnZKaEVMS0xJQ1AvanlEbzczL2JZTm9zWXAwU2VSdHdXc0xUeG5rSUNv?=
 =?utf-8?B?RTg4T2VKQSsxa1lGYUc1TWdrTW9UQUtIS05NZVd2ayt2SHY3QjY1WlFLbkZj?=
 =?utf-8?B?Y3lJYUJSaUZFTURQZkI3UnpSRFZFU3haVkZFZHNMVGszbGd3MHpaMnBEVTNN?=
 =?utf-8?B?TjhjZy9xdjQvY3ovcFEwVUJzUmwrUTJMSHZLVXZnRTd4UlJJOWJiQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e51eafbe-cddb-4383-25ca-08df562329aa
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:35:13.3790
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: evrI0rqMlHTl5MBK+Ar0+6MJRy+osq4X8zArkhtaMqGC5d2Q3yq1APPrGvEjqs4iacLFhSAlg1NJX63UPp1IgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5945



On 09/12/2026 13:21, Paolo Abeni wrote:
> On 12/3/26 14:16, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 0 · Medium: 1 · Low: 0
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let 
>> patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your 
>> reply
>> (one such reply per series is enough).
>>
>> - [Medium] The commit message says the request is refused "before any
>>    register write".
>>
>> -- 
>>
>> net/mlx5e: Fix shared buffer size underflow
>>
>> This commit adds a check to port_update_shared_buffer() that rejects a
>> request when the new headroom is larger than the current headroom plus
>> the lossy egress and lossless ingress pools. Without the check, the u32
>> shared_buffer_size wraps and the wrapped split is written to SBPR.
>>
>>> Refuse such a request before any register write.
>>
>> Does this hold when one DCB_ATTR_DCB_BUFFER request changes both the
>> prio-to-buffer mapping and the buffer sizes? More detail is inline
>> below.
>>
>>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c 
>>> b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>>> index 4720523813b97..622ea8d9b12a5 100644
>>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>>> @@ -264,7 +264,7 @@ static int port_update_shared_buffer(struct 
>>> mlx5_core_dev *mdev,
>>>                   lossless_ipool.size;
>>>       shared_buffer_size = total_buffer_size - new_headroom_size;
>>> -    if (shared_buffer_size < 4) {
>>> +    if (new_headroom_size > total_buffer_size || shared_buffer_size 
>>> < 4) {
>>
>> [Severity: Medium]
>> Can a request rejected here leave SBCM already reprogrammed?
>>
>> mlx5e_dcbnl_setbuffer() sets both MLX5E_PORT_BUFFER_PRIO2BUFFER and
>> MLX5E_PORT_BUFFER_SIZE in changed when both arrays differ from the
>> current config. It then calls mlx5e_port_manual_buffer_config() once.
>> In that function the PRIO2BUFFER block runs first:
>>
>> mlx5e_port_manual_buffer_config() {
>>      ...
>>     if (change & MLX5E_PORT_BUFFER_PRIO2BUFFER) {
>>         ...
>>         err = update_buffer_lossy(priv->mdev, max_mtu, curr_pfc_en, 
>> prio2buffer, xoff,
>>                       port_buff_cell_sz, &port_buffer, &update_buffer);
>>      ...
>> }
>>
>> If the remap flips the lossy bit on any buffer, update_buffer_lossy()
>> writes the pool config right away:
>>
>> update_buffer_lossy() {
>>      ...
>>     if (changed) {
>>         ...
>>         err = port_update_pool_cfg(mdev, port_buffer);
>>      ...
>> }
>>
>> When sbcam_reg is supported, port_update_pool_cfg() writes SBCM for all
>> MLX5E_MAX_NETWORK_BUFFER buffers through mlx5e_port_set_sbcm(). It uses
>> the new lossy bits and the old sizes.
>>
>> Next, the SIZE block passes the coarser spare_buffer_size check. Then
>> port_set_buffer()->port_update_shared_buffer() reaches the new condition
>> and returns -EINVAL. PBMC is never written, and
>> mlx5e_port_manual_buffer_config() returns before it gets here:
>>
>>     if (update_prio2buffer)
>>         err = mlx5e_port_set_priority2buffer(priv->mdev, prio2buffer);
>>
>> The device is then left with SBCM pool bindings for the new
>> lossy/lossless layout. PBMC still has the old lossy bits and sizes, and
>> PPTB still has the old prio2buffer mapping. Nothing rolls SBCM back,
>> and user space only sees -EINVAL.
>>
>> This can be reached with mlnx_qos using both --prio2buffer and
>> --buffer_size, as long as the remap flips a lossy bit and the requested
>> headroom passes the PBMC spare check but is larger than the current
>> headroom plus both pools.
>>
>> The missing rollback is older than this patch, since the existing
>> spare_buffer_size reject behaves the same way. However, the commit
>> message says the request is refused before any register write.

This is correct. We will fix the commit message in v2.

>>
>> Should the shared buffer admission check move ahead of
>> update_buffer_lossy() in mlx5e_port_manual_buffer_config()? If not,
>> could the commit message be reworded so it doesn't make that claim?
> Tariq, could you please TAL here and confirm this is really net material?
> (i.e. real regression impacting users)
> 

It is not a regression, the unchecked subtraction is there since the
shared buffer handling was added in a440030d8946 (v6.3). It is a user
visible bug though, so I think net is the right tree.

> Thanks,
> 
> Paolo

pw-bot: cr
