Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798534486;
	b=PHCz77hXf4TL3TLukm0NXg0mZ0Kl0SL1IIgMKorW8wuxHbWdrAmU0qpDyu5SF0MXVNGf
	 wOXPwu5Xs3VpjF0oyJ2WbZL/ESRBDoOF0FS3OkJSRmMJ3m/DJcCWkQ2+r3slI9nUpJfK/
	 5WSIqdr/FdaawhckH/sqtW/E7ONzl+1QEl+h5X09ouzeojnR6bGSf1eja4sT3uG9XqvPI
	 wIKyStHOKWFwfv/7riAmYTwkL9d3bKUcLU2RncTC3C7lRE4a7cvAVn6AQ6X5RQwU9A5cn
	 dQaQ8Gcbi2ED8sPZ1UIT5STAcMJI65DMfoNCwsreLPTtpV0Q8yxVXuk6ULG+2oa4FHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534486;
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
	bh=MyAx8fhxfHh8JDReX/8j1/unXDypVjV7iCQMrujNAmM=;
	b=JYIxMFlbGXo9DzMygrhBFeAJAiZI6eZhL88rgoiW/9kFiB85eZEAHi3ZL+yr5fcYvwAf
	 LaCGDTlPAPXMD2LbOhnnFvNoGsgYT6XYOWQh+qvoQNTvZxPVCIw8cKml4ZfXylCKDN/fw
	 aPrVdgIGHiRflWGCNBD8ah0T+Fh9kkgL7HqpB8BXUGI+eme4IBWv5HxSabq2obZ5kZlWK
	 8z9AwK2A8ZyHvMJnHY4HL7fwKVoAZWcwki9995+3QJkTtFJZGeVMKKIbT8VUzrJ1HLccO
	 3W8Isy3yntnshrJIe9zl4EnpvqzY3l8lFF579C9CBjxY3L79durkmpQOFwZZOO2Zc3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kWM45+yu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.28
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011028.outbound.protection.outlook.com [52.101.52.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858BC606A692;
	Tue, 29 Dec 2026 08:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858BC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kWM45+yu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZiHh3Lh6K/oGnJw7s+gywgsEZoVUBvO7lGg8lMvzk3beY3L9D4OpxBxHohovlHks9TVJvqhu4AWm/iUVR5Qvzgz+wm21ZeJ5MZuoPgG+cIxGvbB4drwoxu8dboVxryFEjnA9btnDr2uUt3GzRUCa/se6QKSvPswqJJtWPtvMesrkkRa24tiUdIEUG1MRKaumBj4zk/1MNpUtLFxEx1BE+pCOstiF/VAPCHcw0VzMVk6dQKuUiukNZW3GhTS3K76jWJvcNozqcWbPrvuKUCpOSbWeN+clabgPBibwnUt7EF/OWxDo6HqRAtqIetpyns2C+WF5OCZu9ZX6s3LaTGftMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MyAx8fhxfHh8JDReX/8j1/unXDypVjV7iCQMrujNAmM=;
 b=SHposR3PnR5f6nR587VoPkNAavBWeiNmv6jVL+YGHkf1r/WbSOfv8J5RwXCdCcBLWs4tLDV3hrd1SJhBeYExudx1C9SDh2ta9VLKXANIBND0mRVkAGxsqcm7otTsLvGRO3PhzmNnj4wCXVzNCOQe+5Ra7xQoiyhlz03idl6WwhwsINTkY2B4c0J3uHtG/7v+gh/Tsk0fHbAupRvsxYAsplv/XKPR789pm4se2Tz55zTDPWXCd108U4rXtAcxc5+f7HVxpm7uYwuiDtA1XKCSYMk9752l0q+PDxCL2eDvv6yQa5rnizNHIGCItpGiuCKKsQ6v/Jd2+e3EWYNuPAx39Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MyAx8fhxfHh8JDReX/8j1/unXDypVjV7iCQMrujNAmM=;
 b=kWM45+yu4xHPascQto6mCdhR5bLIUc3xI3v9PYA9AViTNd6dk9lrhN0o/5cBNeGn0FLKHJq4UP+7qu8lcrdHmfegh3z6B00B3TLgQK4XB2vcXC0iZDKlIc+U22ZwT6xzpu5qOIUuGJ4DoeSWwZCmCl7MuiVtDgKupHZCdJf961NPnrfyvUhb+F5bta5hD/PHJqgxMpGzL+zG069jJlEqmFrmtY3zcRK5aazoMvfNJxm1fRPfwS+Xf5uwGhA8E5+Nbt6UHxKbiFGqeL/YF2BAoOjhYzFAVKCZV2Xh1QdJRE+b7kaBu/HCZA1bAMfkFTAnnQZ/1ArXJBJVnz/X238hpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by DS7PR12MB9476.namprd12.prod.outlook.com
 (2603:10b6:8:250::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 08:54:38 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0755.011; Tue, 29 Dec 2026
 08:54:38 +0000
Message-ID: <2c99cf74-41c1-4b29-a75f-305a8d4ab4a7@nvidia.com>
Date: Tue, 29 Dec 2026 10:54:33 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/2] net/mlx5e: Fix features that should survive a
 profile change
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, bpoirier@nvidia.com, cratiu@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, roid@nvidia.com,
 saeedm@nvidia.com
References: <20261221094359.3187621-3-tariqt@nvidia.com>
 <179797585873.179043.7900298962082861973@kernel.org>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <179797585873.179043.7900298962082861973@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|DS7PR12MB9476:EE_
X-MS-Office365-Filtering-Correlation-Id: c65fceb0-7853-4ebd-3a53-08df65895eb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|7416014|366016|23010399003|1800799024|4143699003|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DsATE8YpvWyHcM0Ifyn6Y1XCdlF9b2rHcpDt2nanWan3ZG60VECaiWadGJ19cadiKDYmcYqkram9Kn36Kd7uX0l+kzYzjRFCLB+j3e8fU7RNBlOYgHSw668EPb9AlaiHwIWe2XjGO624X8z3IGbZHeui3HVZLi5xAStqTMxKB4Nz+TefqF7D6BgkMmGuYyOeUBdSoMePUf9UNBtOe28GxlhS6I5A3/0EeEYydBhCL3YO6NdCLk3sEqbso0WsNMMWcSRo18MXIdtrNbWxmO/WT/AMC/Lm1gSflnzqTouLWSbFsPl41nuMo6LV++H9iQVGnzkloHf1/DqlSe0AnP88YrXmhT4XzhTwCWxnJnzYPLFhE1Fy0Y+tdA9nEd9aA5kmqPYkJorQO89Lz7Zv6IcAJ1ndlV8k4XhPOXjqw5H5eWkVuIG5KsBce9yCFM/BhGw9IxIADaSxISswTmmlvvi1jHSafqld4mcQ52eDHVDQy2Eze5ecM/2PluNNSee9kYRiqCfrMoJMmxBJjoSN90B8sd9Zl+LGAegvqn+HYwYvJCCg234+2yYkv2TeSKGCS/sucmnJnZx9cvD9TX94aSpio+FVXhpAsmhK7Rhe67b4QWWNNQej9fi8x0JVMO3ldO3CKD5fe/8XgGBa+vSQ3e9S/q0891Ud3RlvaffND/IAYVo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(7416014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZXlhTm8yNUI3NnZzUzk5K2puQnN2dWtHOFdkdUJIWG5VT0lHMjV4VmkrK2Yx?=
 =?utf-8?B?dnFLNy9TQVdKZW5yYUthbC9iOGhEVVNnSnk5cFNuYjBMdzMvaU5FWW80cWFp?=
 =?utf-8?B?ZEdEOGlMVnpKbVFMSEttYUlJaTJaOWVwWWpENW1nbVdDUUhyRk5RcXMzYVQy?=
 =?utf-8?B?R3hKRmR1bzhiWXJTenVpS25iSkM0RitKUmdBdFUwTXdPTGtnL0xRTEYwa1lG?=
 =?utf-8?B?cE0wZHhSNk80ajBqYWFzMGtzUUU1d1VTZ2hGYXlreVEwbENnVU0vOWJhcXl3?=
 =?utf-8?B?YmZWKzZsNEFITkFEOHBUenJtbVY5WnVRZUR5bUJvd3d3QTRmbjFDQVlXN3hw?=
 =?utf-8?B?Z1dvVGMxZmFjYTJuelIyL25HR0hSOC9jRWJNYjZmeHlFOHdDdE92T2M5VlFR?=
 =?utf-8?B?OExoQWtqRzNQb3NRd3NsWi9JaHFTUzU5d1hKZjNjYkFIOE1VZHRHRzlNRU1G?=
 =?utf-8?B?N3hLcVlGYkRXRGpsMVhSTTVIYkRWVDBJanJiVmloZ1Nub2Nhb1hCbis1R001?=
 =?utf-8?B?bXEzS3IvbDZPNFg3MVI2azM2cmdoWlpzRldmYWlURm1GUVJMV2lKZzRSTVhP?=
 =?utf-8?B?bDg2OC9sM3NwaTh4UlA5a0NuSzBJZ044dXNObW5UL1JodmFqMS9sMGQrS0ZK?=
 =?utf-8?B?eFgrY1UzeFViNDBVbTJNa24reVZkN205MW1ISEFWQ2pjblJBbXp0d3JudGlC?=
 =?utf-8?B?ZGFtVU9STTE5dEV6NnpYOXpHQTVydnFhR3BLU3NIb1BPbEhEK3c5azhrZ2ZT?=
 =?utf-8?B?Ym9PQmUrMFhENFRaL0kyYjFrM3RaVVV3K0FYY3hjV1ZJdXlVdFZxU3FrMlZk?=
 =?utf-8?B?cjEyS1gvRm1NS25jTFptWVRYQ0g1YjRVdVpyR2RuRmZYRVdQTE9va0NjVi9I?=
 =?utf-8?B?cUFlNFRiNmtZVDVjZkRZbUtHRTZVQ0hGZDYvdDJhaUhpeWpIakJUajI1S01N?=
 =?utf-8?B?VGZpQkxENDgxV3JFL1Zra3dEVms0eU1uTWoybDRwSndyT29ZdGk0RWRoeEgx?=
 =?utf-8?B?YU9iUXZ6dWduY0lXQng5RWRNQSs5L3Z6T1FpVlo3b2k5MUxnZTdqTGFnYmhL?=
 =?utf-8?B?L203REE5c1planJabTZQU0VxcnljY3RzUHdSY3BnWk9LbnR0NmpLb29WMjJi?=
 =?utf-8?B?Y080N0RqZk1rM2ZNRHR5RkdHS2NEN0NxTDNodDYzQjB0a055TGoyMll5andR?=
 =?utf-8?B?TVNNRDlCcnJDdGVRTnJCRU05YnN3SnRkN0wyN2RVSWpLVDlTM2oyNE1MRllI?=
 =?utf-8?B?cnZZUkZwUUE1OFpqbmJjRFZrUzlSSUxaZmphRlEzL0grYjFNNkt0QmRiYVBX?=
 =?utf-8?B?RUI5Z1dWaktUZ0RMMm9PeEgyOS9ZVEtkSXFnK2oxK1kvN0tFRlI3RU92ajlZ?=
 =?utf-8?B?alRWOE5qYmdzRzhPTnBNcjRuSXJCMXUwMXFsWFdrS0RUanlOR0VUempCdWJ0?=
 =?utf-8?B?OVFycVJtRDFPd0EvUmhlQ3JBUHNsaWR5a2NGZjd1bWRwSUNHN25mak9CYzNW?=
 =?utf-8?B?VnVWdFhLd0pkZHVUZllpRU80VzFHazltR1hha1ZKMmhaSnZzbUtDUFFtd1M2?=
 =?utf-8?B?Mk42dk0zc3ROZDFOUnl0ZlNqQ2RaZlVhOXFxUUhpLzdtUi9scUhXcTRVOHpi?=
 =?utf-8?B?V0Z2NDFmeW53dnNFT0tSUUFuYzAxcThnWmp4YU92K09uMkNJdlhrNnpudzAr?=
 =?utf-8?B?a0ZXT1UrR0lZZmVYdGRHaWtHZTdXTmJwd3kxSkdYRUlkWDk2UWtOd0UrZFhm?=
 =?utf-8?B?Yld4YXVvTWpCRk5IL2VReUtHZlZVdDhXSm54aURYaHRMZ0tXWmg2ZDRDdEFm?=
 =?utf-8?B?eFZ1V1FEYlYrY245Wnllc0w3QzBGY0trd1l0eWxvTXAwMno4RVBrVklPZG5L?=
 =?utf-8?B?Z212VVJCQ0QvRmlmS3lZZndta3NFN3YwZmpkOTUyTllsSjM2WFJORzZzU2pI?=
 =?utf-8?B?UWZkTXVrdE13V2IwZmFSVVMwbkNXOWwwOUVack12NVhCZTVlSENza2wxTlYr?=
 =?utf-8?B?SFZveElKaDhMbm9BamV4RDJ4SFdFS0NpWVhHT2ZwQnNsNXYvbnZKUmZTMVha?=
 =?utf-8?B?WVE2eEVadHB1cEs0ZnMvQjZTVjFQMW9Ra0lXTVJ0Q1ozcHRUZmFKQlM1S1ND?=
 =?utf-8?B?UUVFRC9QUVc5UlRHVEtFdmR6a3RRK09BOUdiVTcwK3lBbUJhT0pqYzNrK1do?=
 =?utf-8?B?OExZdXd4cWIyaVpBNk0rZVdzM3FnaUl6QWp6MUZUNi93SjBtaTFUd0FjbUZj?=
 =?utf-8?B?c0tuczJNOXZMajNoSEVJM1ZhYXZtdE01Uk15My91VGZiUEV6RnpKZyswSmt2?=
 =?utf-8?B?WHM2bTdqeWNEMFFuVkU2WERMUTZiWFV4WG9lclcwcjBGTEtBWkltQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c65fceb0-7853-4ebd-3a53-08df65895eb9
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:54:38.4891
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GsY3rX0oqd/qXWt4A2PENmwiiGY1nTWSxnlDCY+YD6GAztNxA4JiPzhDrA1FxvrhAoIuXtYkOG3WAFEKKhseZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9476



On 22/12/2026 23:44, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 1 (1)
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete.
> - [Low] The patch suppresses the 'Disabling HW_GRO, not supported in
>    switchdev mode' warning in mlx5e_fix_uplink_rep_features().
> 
> Pre-existing issues:
> - [Low] Concern: RXFCS has two pieces of hardware state.
> 
> --
> 
> net/mlx5e: Fix features that should survive a profile change
> 
> This commit adds mlx5e_sync_features_with_params(). It aligns the active
> LRO, GRO_HW, RXFCS and HW_VLAN_CTAG_RX bits with priv->channels.params
> after a profile rebuild, so that the feature handlers replay the wanted
> settings. mlx5e_update_features() then calls netdev_change_features() when
> the alignment changed the mask, and netdev_update_features() otherwise.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> index 30f1eaba06a11..6600ae9cd74a7 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> @@ -6557,14 +6557,41 @@ mlx5e_create_netdev(struct mlx5_core_dev *mdev, const struct mlx5e_profile *prof
>>   	return NULL;
>>   }
>>   
>> +/* Adjust active feature bits to force feature handlers to restore settings
>> + * lost when profile parameters are rebuilt.
>> + */
>> +static void mlx5e_sync_features_with_params(struct net_device *netdev)
>> +{
>> +	struct mlx5e_priv *priv = netdev_priv(netdev);
>> +	struct mlx5e_params *params = &priv->channels.params;
>> +
>> +	if (params->packet_merge.type != MLX5E_PACKET_MERGE_LRO)
>> +		netdev->features &= ~NETIF_F_LRO;
>> +	if (params->packet_merge.type != MLX5E_PACKET_MERGE_SHAMPO)
>> +		netdev->features &= ~NETIF_F_GRO_HW;
> 
> [Severity: Low]
> 
> Can the "Disabling HW_GRO, not supported in switchdev mode" warning still
> fire?
> 
> On a legacy -> switchdev transition with HW GRO enabled,
> mlx5e_build_rep_params() leaves packet_merge.type set to something other
> than MLX5E_PACKET_MERGE_SHAMPO. This line then clears NETIF_F_GRO_HW from
> netdev->features before netdev_change_features() reaches
> mlx5e_fix_uplink_rep_features():
> 
> 	features &= ~NETIF_F_GRO_HW;
> 	if (netdev->features & NETIF_F_GRO_HW)
> 		netdev_warn(netdev, "Disabling HW_GRO, not supported in switchdev mode\n");
> 
> On this path the condition is now always false. The warning no longer
> tells the user that HW GRO was dropped, even though wanted_features still
> requests it.
> 

Right, the message is not printed on this path anymore. We noticed it 
and chose to leave it: the state is consistent (HW GRO is off, and 
ethtool shows it as "off [requested on]"), and keeping the message needs 
a special case for the uplink representor in the new helper.

>> +	if (!params->scatter_fcs_en)
>> +		netdev->features &= ~NETIF_F_RXFCS;
> 
> [Severity: Low]
> 
> This is a pre-existing issue and was not introduced by this patch. RXFCS
> also has port-level state that params do not model.
> 

Agreed that it is not from this patch.

> The PCMR rx_ts_over_crc bit is written only by mlx5e_set_rx_port_ts(),
> which runs as the preactivate step of set_feature_rx_fcs(). The RXALL
> fcs_chk setting is written only by set_feature_rx_all() via
> mlx5_set_port_fcs().
> 
> On _mlx5e_resume() -> mlx5e_attach_netdev() -> mlx5e_update_features(),
> params survive with scatter_fcs_en true. NETIF_F_RXFCS therefore stays set
> and there is no feature delta, so neither handler is called.
> 
> If the resume follows a firmware or PCI reset that puts PCMR back to its
> defaults, could the port registers stop matching the advertised features?
> The source does not show whether PCMR is actually reset on this path, so
> this may not be reachable. The old netdev_update_features() call behaved
> the same way on resume.
> 
>> +	if (params->vlan_strip_disable)
>> +		netdev->features &= ~NETIF_F_HW_VLAN_CTAG_RX;
>> +	else
>> +		netdev->features |= NETIF_F_HW_VLAN_CTAG_RX;
>> +}
> 
> [Severity: High]
> 
> Does this cover all the RX features whose hardware state is rebuilt on a
> profile change?
> 
> NETIF_F_HW_VLAN_CTAG_FILTER and NETIF_F_NTUPLE keep their state in
> priv->fs, not in priv->channels.params. priv->fs is recreated on every NIC
> profile init:
> 
> mlx5e_nic_init()
>      fs = mlx5e_fs_init(priv->profile, mdev, false, priv->dfs_root);
>          mlx5e_fs_vlan_alloc()
>              fs->vlan = kvzalloc_obj(*fs->vlan);
> 
> That resets cvlan_filter_disabled to false. The rebuilt VLAN table only
> gets the catch-all rule when that flag is set:
> 
> mlx5e_fs_add_vlan_rules() {
>      ...
> 	if (fs->vlan->cvlan_filter_disabled)
> 		mlx5e_fs_add_any_vid_rules(fs);
>      ...
> }
> 
> Consider "ethtool -K ethX rx-vlan-filter off" in legacy mode, followed by
> legacy -> switchdev -> legacy. The bit stays clear in both
> netdev->features and wanted_features, so set_feature_cvlan_filter() is
> never called after the rebuild.
> 
> The hardware then filters by VID with no VIDs programmed. Because the
> netdev does not advertise CTAG_FILTER, 8021q never calls
> ndo_vlan_rx_add_vid.
> 
> Would C-tagged traffic outside promisc mode then be dropped while ethtool
> still reports rx-vlan-filter off? This looks like the same pattern as the
> C-tag stripping case handled above with the |= NETIF_F_HW_VLAN_CTAG_RX.
> 
> NETIF_F_NTUPLE has a similar gap. mlx5e_create_flow_steering() recreates
> the aRFS tables, but it builds the TTC with RSS TIR destinations.
> mlx5e_arfs_enable() is only called from set_feature_arfs() and
> mlx5e_ethtool_set_channels().
> 
> The commit message mentions a failed switchdev transition for HW GRO. On
> that rollback path NTUPLE stays set in netdev->features, so
> set_feature_arfs() is not replayed when the NIC profile is restored.
> MLX5E_ARFS_STATE_ENABLED is then never set on the new tables, and
> mlx5e_rx_flow_steer() rejects every request:
> 
> 	if (!test_bit(MLX5E_ARFS_STATE_ENABLED, &arfs->state)) {
> 		spin_unlock_bh(&arfs->arfs_lock);
> 		return -EPERM;
> 	}
> 
> Detach/attach on resume looks like it behaves the same way.
> 
> Should these two features also be aligned with the rebuilt flow steering
> state, so that set_feature_cvlan_filter() and set_feature_arfs() get
> replayed?
> 

Both gaps exist without this patch as well. The patch covers the 
features whose configuration is kept in priv->channels.params: LRO, HW 
GRO, RXFCS and C-tag stripping.
These two keep their state in the flow steering object.

We would like to keep this patch as it is, since it fixes the LRO case
that was reported to us, and to send the flow steering part as a
follow-up fix.

Still, let us know if you prefer to have it in a V2 of this series.

Thanks,
Tariq

>> +
>>   static void mlx5e_update_features(struct net_device *netdev)
>>   {
> 
> [ ... ]
> 

