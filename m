Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797685128;
	b=XRcuIDzWfLpf6EChhYZvT1v5QcFnrC5xKDfZ4ZmNN/Sd72Yc152r/jL+xffDV0N495G9
	 xarEaWeVc4nPJc0jB9nu3TNWzPZVVRmdl9q0WodVDWQ8ZuXVd2jWgmwB1Fbi/ysVSJf+2
	 LJ4V1e6meqjd09rhhgE4YjMIvq7ZiuJkNu5Jx3C9jtm5zwvywBfdKt2RP/TdZR75/ucO9
	 AXXHDTjzXgI/to5d4gkECZlqUyZ+hlZsrPhAHUXvVyZC38/S+nIdEp9r5kU5YpFudWpj8
	 6gGOTcKW5mu7noifuxAWmFkKFSVeBsFllxpN6Sc89nQNaTg0O3R+VOfC9P3c0orW2wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685128;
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
	bh=eKfGWbA2AIBQwjqGGtAURVkekTneAmSG37O0jcGV7GY=;
	b=w9vvtHa2ZMmOQ0qtrbcdePRr5RYskSEZo5OMCXb4X4sLFBPQvU2fzeV9Jl9SJfk6ZTFa
	 Eckrjc2NSh2qomNpqoX7QOXUTkRMFs3OAJyuM//yvlxS8+r09o7Cs33Xyyr9uGHyk6tOl
	 LoKAStPe5Kiw9KL9T+diGS/P1otkNE1tcyKi6vKpFVAc6BRL4iPwJ9J8l2uHopCrYvqQM
	 LXSqy1fP3KHu9qSPKddNIcybUrwxpQINZYJtPIwRG9cfXqsQaYd72x3QCbBlJrrXNn2++
	 F57vQqutmslAUWjXufdjVRVkwtgbQ3OWqPZLjt2NE9uPocpTc1xQRkoFW5Qgq69gf8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=opthpmkR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.35
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB3606A32F;
	Sat, 19 Dec 2026 12:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AB3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=opthpmkR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V2ZZJKFNyaGot+noWepf23Nm0lDqwpBSR+lJIuHSqEeWEOXsWU6k6R0Xy8FsfryXGuCLlQiG7+h7Jcnh95nWi7B84rjuCugnyj96GvsM5BbcU5grZoJFjcpvvfo62yYJE6HxRXKWHU+MfuALbC1zTfIMxiqoo55w0XNMRaRH1DoLa9Hyahh/kxg4mwRvU6Rh7YRf52Mki+K7Lu5F8jKh5HB7Z7JGMv7TFtPkL5WKSlrjWRdT/u3Z+Go95NyAdzRkbwM84oLTcIySeNJ13hLrpusvnMKhzXX2vn0Wxv4xjQeO8gsUDpQ2yMFExIfbchqB5A97oQAKCxj+7xR1A3FSsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eKfGWbA2AIBQwjqGGtAURVkekTneAmSG37O0jcGV7GY=;
 b=pS68iESS/tolI6tNu2r+BZvNBwfvH9ij7pTBWQsaLAVCh02mqfxso0ZCIIh9+5sKPxavn6oysuWfPnJ6ZtAHk4d+6fdeUAWAqZ8B/AyO6hPB34vpLaOsKfhijq5RLsyyfc+k2v7yN0Ap4i8rG+i+QyT3O7fGFTc80jgCn3NcCkInLizbct5u8bKCX9RaMtUKYng/uQShJQTxQq2IMkrK7uvPzEQReQf82YXHnZoG5nT9gh5wU7L0IgHDqM41PPGobzQyv4yThytDNCg+kG4fKLcjOCCK0bI5x1V1CRGca53jk77572B/CdjkA0XWHR3DTkwulc0ribGIx0oBr+0ihg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eKfGWbA2AIBQwjqGGtAURVkekTneAmSG37O0jcGV7GY=;
 b=opthpmkRLkUh5FOnbO/j8mvaWDdbUX6b66OKiFXIs4YLXmGijVYy3ROagwktuZikDoyybtgZCSOwEAojSBDWHRMNOtfZ+wJ7SJGyPvmZwFFYOYQzkfmoQAuuID9YpoG1HY/bUSQ3/V7VKvRANpaXl3w4bjXB6GAR3UXfq0qOgUC9Ojlwa1utclnMSHr8crWSAnTkwiYvMhcPHli2ra71yiJND3gLRwbCaSZdOXasxIMKnpVooSKJqjS/HwN8dohH/G5cMhvi/wr/ML+W4y5JtQeyTRhDfUqpTMM0VQ3u6y16D9g5J2EhIIjqM8xbFZ4a0G1N/kLSYd0gk7DkeHmjdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by IA1PR12MB6161.namprd12.prod.outlook.com
 (2603:10b6:208:3eb::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 12:58:43 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Sat, 19 Dec 2026
 12:58:43 +0000
Message-ID: <567846ea-9626-4343-aca0-cc168edc7d44@nvidia.com>
Date: Sat, 19 Dec 2026 20:58:34 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 0/4] net/mlx5e: TC offload with IPsec packet
 offload in NIC mode
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Boris Pismenny <borisp@nvidia.com>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261217214412.1857499-1-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261217214412.1857499-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR04CA0016.apcprd04.prod.outlook.com
 (2603:1096:4:197::7) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|IA1PR12MB6161:EE_
X-MS-Office365-Filtering-Correlation-Id: ccdc6d33-fdea-42e2-8a3c-08df5dcfcf65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|5023799004|56012099006|11063799006|3023799007|22082099003|18002099003|261102123227099003|261021135927099003|261026140227099003|261021123027099003|261022075727099003|261028144727099003|261021121427099003|261026121527099003|261009223027099003|261022105027099003|10067099003|41080700001|15866825006;
X-Microsoft-Antispam-Message-Info:
	fTqJSM68NJ9EaDZ6zQg0h6FbtCv8nS8lsq7ILHZ4KH6LKg4PJBUtknBOnji8/DewKM+PuRtCw2JVts1IvfaZY0Gn7f4fwHjc9uGq0arF04Gsr2QbIfZB0j0NcmVwCq+61cOAITkZCxcy8qkaLLr7fenyMR2dUtjU0hFEsiPY6hBY3qWe3nQBJ6XlJKEuD1ksz1rbaCZtKKOSiUlYkPrM8hVTkP6ADS0PkJuzdAFuFOskPsSUnKoXUWpoqP9XgJo7+GYRnU4B2CTgBpsoXuoKiAYqQUPAwwCNGNnfNf42PedtSlKjUlmk/r5vL33K1IgLnfbbXMLsO6s6jNJCWMA2KxcHZ49zQ6eqFntTfYLCwMwJ+LittPh82NJS+T5NHpvAeI/8qmVqQ6z2LG55CcYxJfT20uOLE6egua4lZ883KNO8R97lAhWJgEAMurCz7HlEDAEF3qnoMArj8PFwDzQMon7YMchGmHyK5LL73SwlB7WnfjAAXFnw5xHSzKJ8k8dmgoBS0R3TGR8rHa8rqFIJWL09SJdtV6xnTqo0NU3fE9NQef5BRDTK6mA0n4cqs6Qg2bFljahixCTrsKqR55ItWgYB/nX7bqKx/AmvPohcmPSa2j/TN16SJgFs04NkI25sjYV+V1dhNF9XPnhbSQcWVodFfLLnmwcAt290rMe+r32SoPQk2tLXs/yzgSCPvu5GwzGII5MuK1OPJt69AzL25a1rY6UbXzB6n4n85oE0kyuarscFHwxL87ufSYNx4l+S
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(5023799004)(56012099006)(11063799006)(3023799007)(22082099003)(18002099003)(261102123227099003)(261021135927099003)(261026140227099003)(261021123027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026121527099003)(261009223027099003)(261022105027099003)(10067099003)(41080700001)(15866825006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eXhoR1lpU3pubHJRVlJrWWlFVVhITTBLZW03VWFkTlVUMU9CaWY0K09RNVhJ?=
 =?utf-8?B?RGdrdnBGVmpxMjl2WE5DNUVMSWI1YmxzdmxxR1VVK2J2QWN1NFllTjl5MkNo?=
 =?utf-8?B?R3hBcFNDRmpuaTRiYWE4UWNMMy9LT3cyODhzMXg3OEd2VGpWZ1BwVFY1R3FN?=
 =?utf-8?B?K21iMkV0M05Tb1VLd1B6NVhnM3BZY0RaSHBRUDMyTm0yTVhYYjdKTVRuQ3M5?=
 =?utf-8?B?T05rSDRNaSsxaHYvd21lSFBkZXlXcnhzdkpvaWZ4WnRvWW4vcG9RUlRuczU1?=
 =?utf-8?B?aVZMamdueDBoUmR1SE9idjJtNXFXOFZZZTFXakFmei9ESGx5ZkdQOFg5cXcz?=
 =?utf-8?B?WFYzL2puR2dNRWg0K1l1bE5oSHVWSFl5N1Q2YjNOMkg5YUhxTDFoVEdSazdB?=
 =?utf-8?B?dzBRVExJY1RKS0JpanA4S0dMZEN1dFdKVm1SdTlWTitOblZLNEowb09GV1hS?=
 =?utf-8?B?cWpMUmpQUHkvMnFJWTNONytmME1PRWVQcXRaalB0NmtPWHRESkxtd2xidGpl?=
 =?utf-8?B?TDFNQmU5SEtmZHkxaXE4NTlmcHV6WmZ0L3dDK0VHQ3k0S3piUGI2WFdhOENI?=
 =?utf-8?B?b1lSTzNTZDZRUEN6a2o0b2ppdWZ1bWRzSVhGVnZsWWxtNVM5N2lLSnhwMWNy?=
 =?utf-8?B?T2k5MzgzNjZvQldtN0dVTzNIR2hpeTRpUGJTa3l2TjViem9xNHVBSWM1b0dE?=
 =?utf-8?B?b2JOUXBPM0VsYVpXU2JVNU1sdHhsdk4zcVRNSEZ0c2ZYdGRSWVVvQ0pRa3Nu?=
 =?utf-8?B?RzM0WjYrWldxektzSHd6NVpQNy91UlFqSEVZZWJLNmFNMlNRYituRXdaalcx?=
 =?utf-8?B?Z3oyZVZJNmFEbUdyUXdhVDkwZzZTZTZmZnRnbDlVNEJTQnl2SFl3cFdXdndr?=
 =?utf-8?B?aGVEbkozc1QwQkxlMkcyZko0ZWxzejVvZmNTMVJBNEQ0bDJNUnl0NmU4azht?=
 =?utf-8?B?RVF2M0ZkN1BtcTF4RUtyM0ZYVUpVajJQeFM5SzVGMHY1NzFHelV0a0daQ2F2?=
 =?utf-8?B?bGlhdTBsVXpZcEZZeDV5eExhNmd0OGtZeFNLMTBid3RTcnN1MGwvaVpuMHFx?=
 =?utf-8?B?Z3daMjBoeG9nWk9HSlZoUDR2MjRya1I4N3lqMTRENjhTMTNTWWhKbVZ4cjNR?=
 =?utf-8?B?NmgyWGNKb3dGRUVDQkFWYWQ1S3pNeVlQNy8wN2tTY1FqcmRXcFJXVlNNZVZT?=
 =?utf-8?B?dklsVHVUMWgxMmxCUnpUSXBGRVExWlVmajZVc0lCM1Jvb0RyT0JZdDlOUFVn?=
 =?utf-8?B?aTdQb0phcUIzVVZkcjYwQk1SSUdydmRXMHdaMTI4UEJsbEFtYjJTVWwyRExG?=
 =?utf-8?B?V0VHL2JnSjRHMWtTbXk3NFM4S3ExNnZ3dWNrdmpuMGgrYk1YdVpOTmIxMnpr?=
 =?utf-8?B?elBtMVJNOWJrY1ZUemtpZXAyY1VFcENwOVlUZnNRYk5FWThyMml6ZGRLb3VQ?=
 =?utf-8?B?ZEFQazhjWmR0SzZjWjVjalFvUzhESVNlRXN4Z3ZUM2lrTUtHSThZQm1ydjQy?=
 =?utf-8?B?VlVhZmVlNW9nNVp3enZSNVU2U0lWRFN3WEgrZGttb043UkZmQzVLdnpSQlQy?=
 =?utf-8?B?a2FtU3RXR0tUYUR4YjdzcWZUdGdHYkdYa1NrWkVMNUJTVXIzRUlnbGlFY3NR?=
 =?utf-8?B?L2Z5dUJDdFRsTXFwOTdHbk9PZDJCTFhNRGFhMXZiclk3SzVkbVAxbkd0Qzh2?=
 =?utf-8?B?QzJJTmtBemxQL29FL2pJZGdwUWZNZjlmbllMQldYaE54a0k1ZExqcTB1WHZW?=
 =?utf-8?B?b0hqS0Q4OEhMMkdHRTlhZ0p4YnF3Uk03eFhnbmhMRFpTQ0E4TURQd0k4czgr?=
 =?utf-8?B?L3VrUWsxOVcrQW5JQ2Q2Tmd3UGhiNHU3ejVmUEhlb1ZOY0Uxb0VhMUl1cHBO?=
 =?utf-8?B?RlludGQzQndaWUNPNmxsdkQvZ0VUcDh4VEhZSzgxcUF2dkFob2NhenNCWm5p?=
 =?utf-8?B?RVJEMGQxQm93OHcxcXQrOGRBZHMxNUFCYk50cFdISXN0OUs0bG9GWmxiUCtw?=
 =?utf-8?B?RVJwM0NkUmc1OE5vbXIvaTVXbHFwNWR3OXJEK0VoUGxIZzRpaEU3dU92V1Zl?=
 =?utf-8?B?OUxob3pvRWtEbjV5R29ML01oVHp2OUV4dnhEQUMzYkNqMGZsc2YwT3RyWGJD?=
 =?utf-8?B?V0dCOUtwM0xCSHR1UnNibFhaN3hXcExlUDRwblFYQ016WHJaTmg0T09ORk1m?=
 =?utf-8?B?VGRaYnRYYmJIVWVuc1VMdnJib1FCdHhlajNSdG12Ym15UFJkMzZweU50SWQ4?=
 =?utf-8?B?bXFMdDk5dE5wdkRCdFgrSVBEV1lnNzV1TlZjV1J4MnRLc3JMZjh6SHRXVUhu?=
 =?utf-8?B?b2Nnbk02cmVIVTBQOC9IVHRDdkFMN2tvMHNZS3JCRE5qR0hFVzdJZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ccdc6d33-fdea-42e2-8a3c-08df5dcfcf65
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 12:58:43.2061
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jaHFR+JEXygFuE0oWyyCGv/Ic4byW7STX2TK3DfI+SLwDUvNOvDK8n9bq6vW6Qs3LVjb1Im070U0Jg7DwEK/hA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6161



On 12/18/2026 5:44 AM, Alexandre Cassen wrote:
> TC offload and IPsec offload are mutually exclusive on a mlx5 netdev.
> In NIC mode, this series lets TC filters run with IPsec packet offload
> in tunnel mode. In switchdev mode, TC offload and IPsec packet offload
> stay mutually exclusive.
> 
> In software, xfrm_input() passes the inner packet of a tunnel mode SA
> back to the receive path. TC ingress then matches it at chain 0. The
> series gives HW the same order (Jianbo req [1]). A chain 0 filter
> matches the packet before and after IPsec decryption. With IPsec packet
> offload, a filter that is not in HW only matches the packet after
> decryption (as today).
> 
> Example, in NIC mode, of a filter that matches the inner packet:
> 
>    tc filter add dev p0 ingress pref 1 protocol ip flower \
>        dst_ip 198.51.100.50 action mirred egress redirect dev p1
> 
> . Patch 1 keeps the SA handle in reg_b on a chain 0 miss.
> . Patch 2 sends IPsec decrypted packets to chain 0.
> . Patches 3 and 4 let TC filters coexist with the tunnel mode SA and the
>    policies of IPsec packet offload.
> 

Hi Alexandre,

Thanks for v2. I like your implementation.

However, I'm concerned about the complexity introduced by the
offload classes in patch 4 and the potential races when updating
the post-decryption table destination in patch 2.

Have you considered using an ethtool private flag to enable or disable 
this feature?

We could keep the existing behavior by default. When enabled, we
could reject incompatible TC filters and use one of the free bits in 
reg_c_2 (maybe other) to identify tunnel mode packet offload for now. 
The post-decryption table would then have two static rules, sending 
tunnel mode packet offload traffic to chain 0 and everything else to 
TTC. This could simplify both patches and allow different IPsec offload
modes to coexist with TC.

What do you think?

Thanks,
Jianbo

> A filter with goto, ct or mark stays mutually exclusive with IPsec
> offload. Transport mode SA and inbound crypto offload SA stay mutually
> exclusive with TC offload. Nothing depends on skip_sw (Cosmin req [2]).
> 
> Tested on ConnectX-7 with firmware 28.48.1000. In NIC mode, inbound
> traffic of tunnel mode SA ran with drop, pass and redirect filters, in
> IPv4 and in IPv6. Outbound traffic ran with a redirect filter up to the
> IPsec TX counters of the device. Without filter, inbound traffic of
> transport mode SA and crypto offload SA ran too. ESN and PSP did not run.
> 
> v2:
> - Drop the devlink param and its TC chain (Jianbo)
> - Tunnel mode SA only (Jianbo)
> - No eswitch change.
> 
> v1: https://lore.kernel.org/netdev/20261214195423.1399212-1-acassen@corp.free.fr/
> [1] https://lore.kernel.org/netdev/2f8b8157-fb99-42fc-b7b0-358ab083008d@nvidia.com/
> [2] https://lore.kernel.org/netdev/64935ec449f56b584c3c0a968b13fd019291b51c.camel@nvidia.com/
> 
> Alexandre Cassen (4):
>    net/mlx5: fs_chains: keep reg_b on a chain 0 miss in NIC RX
>    net/mlx5e: TC, add a table for IPsec decrypted packets
>    net/mlx5e: IPsec, check the eswitch users only in switchdev mode
>    net/mlx5e: TC, allow filters with IPsec tunnel mode packet offload
> 
>   .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |   1 +
>   .../mellanox/mlx5/core/en_accel/en_accel.h    |  34 +++-
>   .../mellanox/mlx5/core/en_accel/ipsec_fs.c    |  45 ++++--
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 152 ++++++++++++++++--
>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |   5 +
>   .../mellanox/mlx5/core/lib/fs_chains.c        |  10 +-
>   include/linux/mlx5/driver.h                   |  11 +-
>   7 files changed, 224 insertions(+), 34 deletions(-)
> 

