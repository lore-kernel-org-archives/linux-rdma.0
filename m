Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668310;
	b=zhMYiL2qPD8jpfk5VyIgjLJmSXMFg2No7z7JtOvXyADQJGV1k7YtV2K1EQhbyhfHr4mS
	 Ai1OA9kj2dY1qKp/Ux5rpRdVMfbD6E2gSxKyrVcrBe+8zE18Eo7ItDVa2tFX3MbLaQtpY
	 xWdyJByllM9EMHps8WlzEoqp9mFWTQpnkwsS1YWo2kWebXbzezkGDsKUcJWF+s29k9uXb
	 0RbkMb0vSIMrnP7ssSMoWwZtmN/IbUMwQk6QzthYwwdm2rteEVRGaklpgs5jGcuJiUVh6
	 84+XyVJOzEu3H9FAZ6pF8TyHmsKHmMtuoOk1Qn2Eotx68d9aGhjM/tEftSxXRJpjgsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668310;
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
	bh=PysKaaMoKt12GpRVV0xNtZHMlAp4bKBZ/ARyWn8Pvm8=;
	b=GJJR4qIHBVoI/a9xJCzryvisgpvlriA2IB9jlG7mUho3O5IFAlN+qPT0isIO5qXFPe8r
	 r0cBfOLgRNcMCKmXS18sSo6M6c1hdOQfpDQKbmM7ZumOsqoxzn6V9BdKbVgXvHQ0425Go
	 jpVaZQTCyRsKBBYDj5O9p/nYSYLFEiQb+2VL7ui3lP4EsaN5cSIELRbzk7qCOEAR3bb2B
	 Y8MogB5QsU3u2sTBYfplUoJOWVF906uLkiwoC3WwjMQmjEQqc+ppBtcHob2QOvJ4JDYZq
	 aIfcGnt5LSiBaK8bnMpX5Pxf7oaHg/SyWyl5toDA0eTVNgSOXWTgsPgcWljK7E7w2eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OiPJOboZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.2
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012002.outbound.protection.outlook.com [52.101.43.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E07E606A31D;
	Mon,  7 Dec 2026 18:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E07E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OiPJOboZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vbsrHMaDbCGTLtQglaq037hu1egi3ptf2pTuXXmk7GkSfjkzjjHWBBPFSjvnLvyK5AjUoe39Do7odKFn6geNotEfDbMdMbP6A6Em6Y8SSjBzh4PjgdNnNnqa9dBjl2gKgywrGmNhEbnk76HmRFbfEWPO0mk9oQ+UR79yyk7LUFPbvDhjZgBYan83t007XO5qQQDz6hLBKPADqF42+WzOekqljJgYq3Fky2c51TLo8kGOBNPNBFe5p0DER0NRH3ak+W/caGiWLysEyo8sTBmmlgUlj5TfdZoGqHdh3roTTfhiBlZATSM7G0DQkz4KC7WPyjpqaOWHPKRD0lcZjyh2Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PysKaaMoKt12GpRVV0xNtZHMlAp4bKBZ/ARyWn8Pvm8=;
 b=tfcdEhn/0I6WnCvPJdph2aqb0w/i0jh29b354DEWhR9rbJBi7QOz0zU6wZXnlijQHMJ+g/KJ+AiGN1lfJ/7dptyaJWiUENGp83VXyB3DJZG2+c0swOVrqIADDM/LKrxR3aoTC6KCcdeSKbgf/dQo9/lVEks3T5+ZYKQD5977qRRjBWUEbJpntK7ENCfJ9JXVvAxYBD9NwO1Yaq6x86+cX0QGLpdTfPbjp9AU4S7KygpGJJLEGc4ODjfc70FNI5k8tiOudnfWQYmJsJyMvRsg8rtcZ8lQ7LyIt7o5M+hSM+HvUYc6i3sWlMwcH+nzudKmjtIQwY+tiohTW7ZSKzbnLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PysKaaMoKt12GpRVV0xNtZHMlAp4bKBZ/ARyWn8Pvm8=;
 b=OiPJOboZ9MGz5gegh3Ag/iqQ8V6KmeA1VNJa3mYgsz+rp+UPHnepCLoCupZq3wb3+kiVaIVn0NmtwNXKAHjYC/Hbu3KBO0FxCeg/7zXDijlnaPesSSfcgZrmnPn47/ViDferYPi7Io0yjeBjSeu/FULoh5+47ngTH4rlp4cnll4xCLEQGcrLq9WamURLC1XD58mWAIMIvf1mFlYnHhXQnNnUvCFeVk/0DRzIVMjbpuyhBQDgBbTjlhXPMGXAvSFxJ2xaVtclV+lSaZTRU3vVIp8tL/t+tUac0Lmhs7Eb6B9D1AnuEpE8jWhcGmZfb6NJ/8SFr1rc6wE3MAhp11azdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by PH7PR12MB6809.namprd12.prod.outlook.com
 (2603:10b6:510:1af::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 18:31:42 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:31:42 +0000
Message-ID: <059dbdde-9e0a-438c-9953-369f7c7ca60e@nvidia.com>
Date: Mon, 7 Dec 2026 19:31:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net/mlx5e: preallocate child PKEY channel_stats at init
To: Etienne AUJAMES <eaujames@ddn.com>
Cc: Tariq Toukan <tariqt@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 Feng Liu <feliu@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 COURRIER Guillaume <guillaume.courrier@cea.fr>,
 Jean-Francois LASSIGNARDIE <jean-francois.lassignardie@bull.com>
References: <axEqaGn--mwLclsc@eaujamesFR0130>
 <8a4034fb-64f1-4693-b73f-c3c0eb1331db@nvidia.com>
 <axbL_EEqmyLF4swO@eaujamesFR0130>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <axbL_EEqmyLF4swO@eaujamesFR0130>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0383.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::6) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|PH7PR12MB6809:EE_
X-MS-Office365-Filtering-Correlation-Id: 12369de2-ca81-41ae-7aa0-08df549056db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|22082099003|18002099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	E8sTwpu2an1fUU/JKTZXD9cN7vtdamG4zwtWn80ZXLyjyNPP/xp662EkWYUTOGZdtzrmhHas7kdq20SAgoldMn1nS8tcu5VDXPiVCsM7jidCAHKJMJN6v1a/m0kuJ26mqhGIpqqN/kHIucrjtS6/lgIT4zbQ27brvC/KvAqtpvzLsdNXFxs9VAT6BZGkg7kfwlwwU7dxwB9hvqlVqpiL+2zw1Z535WGDgflQbUxbMSCAPEo/D5AU7+QoL6862E5OvUPQa9P5gnkU/++K1qOmgudpiUtsiHKSejGHr5SA1g9sKhai7u+Ef00Zx1Re+qvVJ7w619Ktpr1qnQMCITm8X1vIV2EEZfs5/Q1gq/FJbGf8kx3Hh3l2xo3vAd9CFE1yBsuq3g9I5jg3WDXWV0Pld7Z2IGJqpTTPk3ad17A+MhoQHKA1ejzeSZbwVhrs0ctvnZvBKXW7G+OiVua3j9sAUZRFeImPCwW9PIJZQasRLjdZYKA/T600bj7BAzP2PDtYBD7n9H7Fs14O9N7IwPP5kdF7VSdCACDcm6XbUevz0n7jPN0og/wgNXAKeZg3e9zTAGrqz9zmxr1NBElJFkSHTHOolEt1jFlW1hANWGGGiZV3TYx7mI46VsfyzbJMo285Naxamn461xplOXBmfCmknyhnL7vP4TgBVEyc78mxPeI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WVlsTTZ2SnMvWmhOZS9tbnErY3JETkRWOTJQbmRRNlhMK0ZMOU92UXVyZjJP?=
 =?utf-8?B?WHFTY0Y1bTJkcGh4aTcwOEZvRVBKSkFwSFlQaDIxN1plSmpadC9xdHNuVW45?=
 =?utf-8?B?emtwMXhjYlpXcHBFcDBCbU5VVVVKMndwSW0yK3RxQ1hHYlRXMUJ0empnMEJ5?=
 =?utf-8?B?WHRwZEVJZlB5SERkR1VQRnk5bFpTK2RuaHFnd0UvblRFRWh2a3Noa1dYT1Jm?=
 =?utf-8?B?SFlhKzd2aC9JTGVET2VsMmN2TStPLzhmazlFcko1S2I2UW5ZYkRJNEtYOWJi?=
 =?utf-8?B?cE1CSmpVdE84c2JVRVlIS1dNQTYzcktUc2lVT1lmQXJWSHlObXZVdktybUpI?=
 =?utf-8?B?eDJ0ZG5wanVNL0NPdzVqL2JCUjdjbFlBcWYwUzFFdURja2toeDViZWQyOVlw?=
 =?utf-8?B?WDJNTUdJMStVQ0JUWGFTQVZaRzFYcG0rcTV2aXlyN0RGbVFjQmphNkZkYThQ?=
 =?utf-8?B?b05RY1BmK0lKSjIvSkNlY21XTmlkSGg1ZkFVQWxRUWUyZjJ2V3oyS2R5d2oy?=
 =?utf-8?B?VW9tRDZibVVrZXVrWWtLTWJORnN0V1lGdzVrVUNIemRQWTk0NXlUektvQUxm?=
 =?utf-8?B?WHhEQ2tYUVYvVWpwelV4MWROK2hmdGpUMnZwM1NQWEQ4WFVXV3BFeHNkUSs5?=
 =?utf-8?B?UXZUdlloUmZxOHVweElSY1pwMXBHMEpYN3F1cCtTei91VWh0eU02amZwLy9L?=
 =?utf-8?B?NjZ6a0szSDIwNXFmaWZMOGZGcHVqWFFkV1VtblRJU1EzSkl0RGtncWFpUzB2?=
 =?utf-8?B?TEtqS0JaRmIxWDk0VnkrUTExL3A2U2dBUW9STzdGd0MycWZkMmNRb3dnVDV5?=
 =?utf-8?B?cVVhblVTbHg2ZVdLZmxNRXR0SW13SUN2dlpNZkRWbDNreU51MlB2aUJJWS9J?=
 =?utf-8?B?U3dhd1IyaUZKSTEwZTg2c3o4THJjVGNXcHd1QUY2ME4yUG9nWlRhcWhXZW12?=
 =?utf-8?B?WGpuZnM2WXFNVE04THQ5Qjl0cFJ1YzIxRnJHRTBTaWc5SVR5M0gzeWtXb3NU?=
 =?utf-8?B?ci90REZlM1ZDVERvSTErd1p3Smw4T1hXZ1Viak1WdURLNHhBN3FDYTI2OU00?=
 =?utf-8?B?L1ZKUDE4OEw5ME5SK0MzaVBYOTNJQlFhQ1h5S3BxblFQSkh0R3FPQUVPaytw?=
 =?utf-8?B?VUs4R1ZBNS9CTEdzekp2QmdLbkhBdVIzWndNeStQa0JUQU9hTk1KcDBINFVh?=
 =?utf-8?B?bytYdDIrTjVKRFljZlhlZzkrOGY4RzNodnZwMnBSYkFRNHJvOTFBRCtySnp3?=
 =?utf-8?B?djU2MmxQWmQyZVcrRVdScVcxbFlxbWVVcEpaeGdSWHNjNlFXTzc2MlhTUXo5?=
 =?utf-8?B?T2lvME1nRm9NMm9aZEhXMTBrLzNuc0JNMnpWSjJhNlcxbTRiQ2xmVW04SHRL?=
 =?utf-8?B?cWxhYmdzdVMyd1hXUTJwU3UrYWh0THk4N3BXc0llWkx0SXE5Rm5aNzhHZ1p5?=
 =?utf-8?B?emdZNlB5YXg1b2hic1Q4WGJOUVRrc0MwWnFlM2txVCtyQzVHZU5FK2ovcHA1?=
 =?utf-8?B?eEFFbzROUFl1aytQTkxrQzk2M2M5T29JNk9WcDh1anprbTZLWlZ3TVhKOTl3?=
 =?utf-8?B?SEc5K1pmV3JzQnlORXltaHRYS2JXVFBaM01OU3lsYU9XTFh3WVNRMUk5anZU?=
 =?utf-8?B?YzEwNTNLbHYvUEthZ3B1eEgxbmZBWHZDTEhSRzczVlpHZFI3OXpRejBsRXgz?=
 =?utf-8?B?WG93N0ZLbFZ2eGxtNFNSTk5mb1ZWSTIxazU4SjhMSTEyMWJoNHRsVHBCQklE?=
 =?utf-8?B?UDRJazljS2dIVnZxYjJGcFBXK0lkOFFRMHQxc1FLRWFzVUdmNGk1aFc2Y2gy?=
 =?utf-8?B?SVM3aTFLSFg3TjR3THo1NU9wVUtyNGxmQlZnd2pmK3dEQy82S2IzbkpYVCtv?=
 =?utf-8?B?WDQ0NlEvNnJ2M3hPVnArL0JhS2R0aFJDbXlKeWM1RW1ta3o5a2c4N3V4Vk9n?=
 =?utf-8?B?NTVZTlRqbUNWVXk0Z21GVnZHWG1RWmZ2KzZhU29NUkpVaVFkb1RiVjg5RWho?=
 =?utf-8?B?U3JENWgzSnphcDNxcDFQZXpqZ2d4eitJaEhyQVZCclAvVmFqaDNaaVF5dnFw?=
 =?utf-8?B?aFNZUXdHSFhpUlFqUysxMkhIZDdtR3k5SG9GMmczQ2ZwV25zNk5LdUJLM2dQ?=
 =?utf-8?B?UU5xQ0Q0OHZtYVZPZURvbkpFZ2tDb0kzWkh4UHY3bUJkejVoWDE1ZUlvY2Yw?=
 =?utf-8?B?ditHcWZBZUwrTVVMLytrTmhaL1J5NDlJVUJlSmFZR1dzN1VIcjFBZWZZc3Za?=
 =?utf-8?B?K0xMdE9MRjdGcEg0ZFRKTnl1Yms1dmxIaU4xN1JBSkc5WmUvSERnNnhWejhX?=
 =?utf-8?B?d25OeUw4OXV3NXh0aDRzdW1mQTBHaVIrWXdYckRKOCs5OXF2Y0MyUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12369de2-ca81-41ae-7aa0-08df549056db
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:31:42.1449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8ShaZehLhQjpOG4YOxPCUp0faickPz+LW56zb5Dwbh1arMlefWz6ca0/E1KS2tXoSVaPcdh8kbWqfmZH5c4vnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6809

On 07.12.26 16:08, Etienne AUJAMES wrote:
> Thanks for your reply.
> 
> On 03/12/26, Dragos Tatulea wrote:
>> This is the type of code that I was trying to avoid. Can you explain why
>> my suggestion doesn't work:
>>
>>>>> b) The thing with the resizing of the parent channels. Can be fixed
>>>>> by allocating the max number of channels for the pkey netdev. AFAIU,
>>>>> `priv->channels.params.num_channels = priv->max_nch` in
>>>>> mlx5i_pkey_init() should do the trick.
> 
> Setting `priv->channels.params.num_channels = priv->max_nch` in
> mlx5i_pkey_init() is not sufficient: the issue is that the child's
> max_nch itself can be lower than the parent's num_channels.
> 
> The child's max_nch is computed by mlx5e_calc_max_nch() in
> mlx5e_priv_init(), and channel_stats[] is allocated with max_nch
> entries. mlx5e_calc_max_nch() is bounded by the child's num_rx_queues
> and num_tx_queues, which come from netlink: either the user's
> IFLA_NUM_{TX,RX}_QUEUES, or the ipoib default from
> ipoib_get_max_num_queues(), min(num_possible_cpus(), 128) for both.
> 
> So the child's max_nch can end up below the parent's num_channels, and
> the parent's rq->ix can then index past the end of the child's
> channel_stats[].
> 
Yes, you are right.

> That is why I replaced the num_rx_queues check in mlx5i_pkey_dev_init()
> with a stricter one:
> 
> -       if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
> +       parent_priv = mlx5i_epriv(parent_dev);
> +       nch = parent_priv->channels.params.num_channels;
> +       if (priv->max_nch < nch) {
> 
> The parent's num_channels cannot change after mlx5i_parent_get():
> mlx5i_set_channels() refuses while num_sub_interfaces > 0, and both run
> under rtnl. So this check covers all cases. However, as the sashiko
> review pointed out, the read should be done under the parent's
> state_lock, to serialize it with mlx5i_set_coalesce(), which runs
> without rtnl and can rewrite the whole params struct.
> 
This works. You need to hold the state_lock when reading num_channels.

I would propose an improvement though. Just use:
  if (priv->nax_nch < parent_dev->real_num_rx_queues)

So you don't need the lock and makes the diff smaller.

> To avoid rejecting such a child, it could inherit the parent's queue
> counts at allocation time. The queue counts are set by
> rtnl_create_link()/alloc_netdev_mqs(), but they can be overridden with
> an rtnl_link_ops::alloc callback. I experimented with something like
> this:
> 
> +static struct net_device *ipoib_alloc_child(struct nlattr *tb[],
> +                                           const char *ifname,
> +                                           unsigned char name_assign_type,
> +                                           unsigned int num_tx_queues,
> +                                           unsigned int num_rx_queues)
> +{
> +       struct net *net = current->nsproxy->net_ns;
> +       struct net *link_net = NULL;
> +       struct net_device *pdev;
> +
> +       if (!tb[IFLA_LINK])
> +               goto alloc;
> +
> +       if (!tb[IFLA_LINK_NETNSID]) {
> +               link_net = net;
> +       } else if (!tb[IFLA_NET_NS_PID] && !tb[IFLA_NET_NS_FD] &&
> +                  !tb[IFLA_TARGET_NETNSID]) {
> +               /* The target netns is the socket's one */
> +               link_net = get_net_ns_by_id(net,
> +                                           nla_get_s32(tb[IFLA_LINK_NETNSID]));
> +       }
> +
> +       if (link_net) {
> +               rcu_read_lock();
> +               pdev = dev_get_by_index_rcu(link_net,
> +                                           nla_get_u32(tb[IFLA_LINK]));
> +               if (pdev && pdev->type == ARPHRD_INFINIBAND) {
> +                       num_tx_queues = max(num_tx_queues,
> +                                           pdev->real_num_tx_queues);
> +                       num_rx_queues = max(num_rx_queues,
> +                                           pdev->real_num_rx_queues);
> +               }
> +               rcu_read_unlock();
> +
> [...]
> 
> However, ->alloc() does not get the netlink socket, so this looks up the
> parent in the current task's netns rather than the socket's, which does
> not cover every case.
> 
Ack. Also, this is a change in core ipoib for a driver issue.

> Regarding point b), your fix would handle different num_channels set
> on the child and the parent, which is not covered by the current
> patch. I agree with that: the child should inherit the parent's
> num_channels, in mlx5i_pkey_dev_init() where the parent is known.
> 
>> a) Packets shouldn't be steered to the parent RQ before the pkey netdev
>> channel stats are allocated. Fix by moving the flow steering setup
>> (mlx5_fs_add_rx_underlay_qpn()) after the channel open in
>> mlx5i_pkey_open().
> 
> I was not sure about hardware dependencies of this reordering (the order
> has not changed since af98cebcb3e6), so I preferred preallocation, as
> before fa691d0c9c08. I will test your idea.
Thanks.

> 
> Did I miss something? Do you see a better way to handle this?
>
So to recap, there are 3 separate fixes:
1) Move mlx5_fs_add_rx_underlay_qpn() after mlx5e_open_channels()
2) Init num_channels to priv->max_nch in mlx5i_pkey_init()
3) Do the (if->max_nch < ...) check

Right? I was tempted to think that 2+3 could be merged. But they
seem to apply to different commits.

Thanks,
Dragos
