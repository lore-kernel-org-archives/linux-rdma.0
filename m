Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797938700;
	b=XTgI63fX7405lV+dJc5BkdXMNkrrum2YF4/oaNai0qN06RE3WUOsJ/3DtqDZqPi4xwvv
	 bDv7Pqr0mMSk6xq5GkjA6QSrFdcyvbvtvuJ0fmfIpUl2bc9jwiqc4Vr4iXaV9UvpnUHku
	 Uwt4BlIB+Y4QOGJS+12+DNUCACnPjWgTNBnF6BYOcE4IqK29cIHz73jDt0QuBvafIzwn7
	 4twrUdY2lza+H5Y0gc1yBdT9bpCqX5EDPBmnBMrCImnp4b4nJbfDzZCo/aoHm5N5J1keE
	 EtU7AAqi5X6EcabQikNlsd5ENtLbBfGAQdu1fAPzl52IKTIzBUXOXiFqfAAR3UIx5rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938700;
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
	bh=+aFBHu35mP3Z1IIFQKztcs1tdvBDexvAITI2cA+bATY=;
	b=Lu4puihT6NcFzKzGiXSMb+ewQFa8Nk1meW+c7BVJFAEIXg1kyRNv0OYS2tm1vjCUxC3n
	 CdU2wtcfKNbi9cDF+eUEnUYiJwWTLSeQJc0xy3YHlLc9PHfSJFN2xu9GiZ+307XiHOY0M
	 gK2XqFVrmDogbLlWqRdUEuKx2e+ZKrFTYJ5usPL/5hL0pmWoGRbWqFzHC1FFHWxml3hMq
	 Z/0ImA0TCHk7LRKH6GUBrBMTpmKCTbIXbXG3OR7nHGe6A3WWpOSEWF55hxaRACyxR22UL
	 m0XMGTZjVXryusq3lToqM6uqF9WoerDsn4lzvrbhbAQLOfCATFcF+OhCd0IKth8UtkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P+pylFFe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.17
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011017.outbound.protection.outlook.com [52.101.62.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F27606A31A;
	Tue, 22 Dec 2026 11:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P+pylFFe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bxmGWRoZhoRVNpjVezgsMZd2NzFDjC4G5cFl+AIpzZPxyUb2SpaPgAfEzH4ztUHdDD9qJ32qjD3TpWzUlAk5eXREbsyPaF1Qc/NpYJ4Ujbn0O+ADY2qDgrRCKgzPt+zJWXkIyORUZEaflXYlNP6IK2yhHmkP/XU2i1Sm3MJwV8Qpwjj5abaniD39BlJHAPVO1CUlTXaqlW/T1uNnp8hWaTvhbz3BuQLA0iTH63yXNjIgDOw+Ug+krKv3eyahGFs+NsIiQhSX8j1nCNoUYENNjnhv6+Q+LXHAedgebwkkd3L5Dd1ZtnkmhwRk/lKH5FHbRJcRh95o3jS5jkprhm5/fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+aFBHu35mP3Z1IIFQKztcs1tdvBDexvAITI2cA+bATY=;
 b=kti7TmOm9/tSQ5WyeSZPajNvU6f6/vMsI4wpPSKFXI6wp9l+7yDqVwczKWmeM7Ou2uysycLQ+GW4a1elwiUJmEyI6TftuhkdYEURTepLiKSynKSj3Hmo+u1FD/o1xSoz0K32yBnKsZ3fiQCKyBwpMfV2bzY2CYUa3irxbUNxl+UQcE89f8YaqofSBP3mo9os+UG5rSZsFtM2OedfHXa3e77TZiveibd03rx16dCdnl9xTmwZ70Ml1wbD9E2tX80g8Lq1FZ8d/b5csLrWNtr+nMGMqI45xKWnZUmtY68CfzcTvUSW1Mxf3cXl5EEgx0splHCumyFaQ0KDfEGXgY8mxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+aFBHu35mP3Z1IIFQKztcs1tdvBDexvAITI2cA+bATY=;
 b=P+pylFFeZYwLVB8yMD9EMYdmthJmmZALOTEEBN+yo+6mDo7Jxa7C9fU0zd6FvUrMi3QwpX5aS5CVQ0kE7ges47eKfQmZGxlIIGWrbuZijlpqSibDquUTKlAte5v+1MLi8L/vogbt1BZdhmrKzxyxPmj1Uy9PeEOlTpjdbT5lC3H9cMe7ecTalrbVn4+QmcIGyaJA/GUAqBL1OOV9I8ZjFKCkPEf5QtFuf8lkuau7hOOciLCVuqbWfkvTvsT+7Zj3nAqbaTpGOLhIle+yAoJLne0XztjbfJTnXu99hsA4qe/CON0ygO1/b7ppbA3w0CnB5tc8v6oRoN0ZVxMNtUlgCQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by CY3PR12MB9702.namprd12.prod.outlook.com
 (2603:10b6:930:103::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 11:24:55 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:24:55 +0000
Message-ID: <c48ef512-3804-41aa-a7c1-4b892d2bb61e@nvidia.com>
Date: Tue, 22 Dec 2026 13:24:51 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, Dragos Tatulea
 <dtatulea@nvidia.com>, linux-rdma@vger.kernel.org
References: <20261218094821.965419-1-bjorn@kernel.org>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261218094821.965419-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|CY3PR12MB9702:EE_
X-MS-Office365-Filtering-Correlation-Id: f3adeda2-7de7-422f-fd86-08df601e346b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|7416014|6133799003|18002099003|22082099003|921020|10067099003|261009223027099003|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	r/Eokx6+iCSRYgBp8EvEF6KQISAMcpvsGn1bYT7wsyRzgYKi6M6CU2UTtQy7e27B0t2UBBNAMo0YNABAc5i91X5g2Wuj/uYxuCzIWOYcYOwRij60hkhmFyDeE/Sbqrd7A4r0MxSkwAGKQ2Mv97JRiW0X2tvZfc22wzb2h+RgDhvGD5cZesvEqbHrvw5Gjsz5KUukAgpyEslrZv8tXAeIRbysbql0hvpc83qh94vO2/56xAOJIqV+MCfsV2YUzG1oCwRhGuANlE/6hmQxp8A1QuPGoQ4WB3jJWOOiMsxmTzUp4WEzh+BFyO6L6KmS/CoLZmkL8nWvn5Tupo7CPYG+FNFDysB7Lwc+qcVjdXGWrBa1xopbVBgJsQntP5DD+kqQz7sw6AUjiA5FYfh6KzmC5JELivvcwkgxd2Fq8wmEAEedYTwFFV9QbUk0XVpkzBG0PQnLdu/p3ZeNquI/XwjEcyN1XTx9GbWXASGR9MBdHRPxgI/+oZWJUbr42SlVyR8lGwr7H9GsBzDO562b7EaEDBJYB4X+6/AgQkJM7S9NMvMS95sk7K8tl6QHNU4C4Rf+x0HU/Kzt9GsUO2UfKz9dHYlQGeIeJRM/NQMH8Vsc/bYG949DGxZ7jmpV2TBz2u+R9/2yO4uKVCKgBIEyAtpiDHfcUqn4oz/zhBYfVV7HKSVUp4T64eT/puBtK9i9KiMUXwFOaIF0W/DJyZIyGH44tA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(7416014)(6133799003)(18002099003)(22082099003)(921020)(10067099003)(261009223027099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z2tNN2FKNEdsUTRQU2VoT2ZXd3ZqVTBPN0VjVEdoekU0WURqRzBteTRhNFpo?=
 =?utf-8?B?YWM2aTRRRTFIN0dDOGJlVkxEM0hWYmxFNmNEbFlXUnlJM0hmRFVsWTN1ZDln?=
 =?utf-8?B?WkpRMFBobEhCRUl0NDBUSEdjUG13azNzY1hlOG16Z0RnMDAwazVmZ1F3WGtz?=
 =?utf-8?B?OTBEV21EdXJyMnNDZER5MEdTQVRGWUxtbGhRT2NFeS9YVCt0bWJlTi82Y1Nn?=
 =?utf-8?B?RGRuSkF5WkdDUTB0d1UyRWl3L0FISG9pNHpkTFlOSUpBdWZsdzZRY09TMWQw?=
 =?utf-8?B?elFXcG85cXowZTR6aGlFTlVCQW1JbUpFdDk3N2JQTFIybjJjMS9sV2NnRTMz?=
 =?utf-8?B?ZDh2TEp6MGZSdVkramsxSzlYOFptc2hMb0lXbGRKaGFEejQzU3pnQWtJM2Vl?=
 =?utf-8?B?dEtOQ3pXdW1zQm5EamxmMlp4SVJqT0lBeDV6VkZVYnIycmNIUm9tUFhSMDhX?=
 =?utf-8?B?VDdlV1ZWTzBEbjhuUTRrLzhoRnhnTCtTRW45Nm9uSFZ6ajI2d3BrbEF6T0wr?=
 =?utf-8?B?ODVBMTBYRkR6VzNjMHpjajZLZFR5LzVTR2Yrb0hHZG1mc1k3enBXV1VzM1N1?=
 =?utf-8?B?YTB0UUJXK2IxQ2lkYWFNbldRVVFWeFNmUkxDVDhuanlFWHlXR1h6YW8xZGJ4?=
 =?utf-8?B?dExFb01vak1YTVZrdUZkMGkyN25NZjlXNStqSDRCc05UWGpEekNoRVNVQ0dU?=
 =?utf-8?B?b2hOQVdMQ21KNDFiWUtLdXJQOVBPYVlnd2Z1R0gxOEJBZFRsaE5HWGFPbVFw?=
 =?utf-8?B?ei9Cdy9lb3pjTEw1MTIzbEF1dTJoRllhSGNSc3pHUUkrSm11WnZuVVE0MW1B?=
 =?utf-8?B?SklUemtISWY2OFN2cXBZUnBNeVJwSC9MSEdRYklpRkZvdkNWc0hNS3J3eWN5?=
 =?utf-8?B?cTFvMndiTlNKcVlSQVBsendHSDAwWGlMOG1tOGJzdCtmTVVoQUh2ek5iS21a?=
 =?utf-8?B?VXcrY1RlZEhDaEhpUk8zaVloaVJzM1RvUXZVQS95ZUR0LzFmU2Y4QS9aTFZz?=
 =?utf-8?B?VjdNbXZFTTliSW5IRXVMWmp5ZEI3aUpYSnBqdDFwcU5rMk1neTdkWFBDOG5P?=
 =?utf-8?B?YlJJTC9WNkxnQ3R1MndYZDB0SEhid0t6RE8rYUhBZnlGMVVoQXB1bVhJbGht?=
 =?utf-8?B?RW9WaUVHcTlnS2VPcWMzQytYd1RDVWFlTktEdUhJNUd2Wjg2QUIxRURqWllL?=
 =?utf-8?B?STFpd0lYdzV3end2eEk2ZHIrMFZKUHpkb0ZrYnZnYWw4MGFtdXF2VzZIY2E1?=
 =?utf-8?B?ditJbnFSMWNyWkFyOXRGaTdZbnVSN0RMTDhxcWk0N0NNeVMvSFFWRjBoWDVO?=
 =?utf-8?B?QzJIcS9nWER5eWNwcVdIZStRSmtCTXpxVHFpYW1oQ1NLUXROc0VQYTVvd01r?=
 =?utf-8?B?Tnc5T0xZZ2ZPLzlGTGJxN2dFUmV5UDhObXBuUHRxYkNqeUllNURlejZTR0Q5?=
 =?utf-8?B?cTY5WGdCcGx6b1c2WndjS1RhSS8yTEFleUdyajB2Wjk2VWc5bVAxWnNpRVlZ?=
 =?utf-8?B?ZjRhWnpMeVR2OHZhNU12dDExaVIvOGplMGtLcXZPOHZwdzlONTl4bnNWQWVn?=
 =?utf-8?B?L0MrU2lwY01FbXBMMUVnRlRZb0JzbWgyU3Q1WXVnajBwNWxWMnVUNEVleUY1?=
 =?utf-8?B?cmFEa1o3K29HSEk1QXMzODVoNWpwellJdlRiOGhXOUZvVkVQcVhUUTI0bTc3?=
 =?utf-8?B?cW5xa1RkL0dDNWw3YWZObWVwS1Y3VXB6MlFSR2lQM1k4S09WQUR5akdEbFBC?=
 =?utf-8?B?NG56dGI3TFNIb0ZvRm8zOTVaRDhVV0g3UitFdE5mUEZuTDhMUit2VXhqaDJk?=
 =?utf-8?B?dEJINzR1eS9qUzNHVzQxOFpPMTc5VHRIUEJ2cnJkUjkzM09qelROTEhLUjha?=
 =?utf-8?B?STc2ekN2TU9DaERmczRJNnM5WDdHZXZJZDNWek4yK1VhMUIzL1h1Y1ZPdTF6?=
 =?utf-8?B?Y0FtcXJBK3hnSXBNUk94YXQ1eUh4MXFqcmFvcnpsTkRkNnRDQk8rY1RKMk9U?=
 =?utf-8?B?VUMvcnpnVTRRS2V1SG10d1BvWFpIZEJHTDlvUWFmclQyWDIzL2xvTFNJSXZX?=
 =?utf-8?B?RmFISW43eTFhSUcvWElvbWlham00WmJ3NE1TOVR3YVlIYlEwUEV2STIwYmZi?=
 =?utf-8?B?VjVJRFlyMUNWbS8zemtDOE5TclU1ck1xSHdENUdheG0zM0ZkYVBiRno0V2RZ?=
 =?utf-8?B?OXAzbUw5cDhBR0lFbVkwTlpHcEVPTThidkxsU1RUaDI3US9Cd1VGK3BZY0dD?=
 =?utf-8?B?N3V0UUJqd2RoSFVxSGZuTHlmR0puR3pWSEViZVkrNW4vT09SdStCQ2NvdXVu?=
 =?utf-8?B?L2xjYzZIR2NCWHNlTkEvM2YrY2M5dmVLd3Rjb0NWdm1nVFU0eXFmdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3adeda2-7de7-422f-fd86-08df601e346b
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:24:55.5556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yBHF3sIpTpUkfc8SR8uOu+if2B2xUN8PVKwWe96OYMiT3mUz/ZRA6oPjqzS9aghTXUJtvt4gTRGKXyBnDKTW9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9702



On 18/12/2026 11:48, Björn Töpel wrote:
> mlx5e_xmit_xdp_buff() calls virt_to_page(xdp->data) before it checks
> the memory type. On an AF_XDP zero-copy queue, xdp->data points into
> the UMEM vmap(), where virt_to_page() is invalid. The XSK path never
> uses the page, but with CONFIG_DEBUG_VIRTUAL=y on x86-64, the
> translation alone hits the VIRTUAL_BUG_ON() in __phys_addr(). Any XDP
> program that returns XDP_TX on a zero-copy queue triggers it in NAPI
> context.
> 
> Sashiko, an AI code review agent, found this while reviewing a similar
> AF_XDP fix. The AF_XDP selftests have no XDP_TX case, so netdev CI
> does not hit it.
> 
> Look up the page only on the page_pool path, its only user.
> 
> Fixes: bfc63c979690 ("net/mlx5e: Remove redundant page argument in mlx5e_xmit_xdp_buff()")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
> Sashiko report:
> https://lore.kernel.org/netdev/179754629455.3147.9179560257079764002@kernel.org/
> 
>   drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c b/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c
> index c7995821a2f7..e6368feb6ca7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/xdp.c
> @@ -62,11 +62,11 @@ static inline bool
>   mlx5e_xmit_xdp_buff(struct mlx5e_xdpsq *sq, struct mlx5e_rq *rq,
>   		    struct xdp_buff *xdp)
>   {
> -	struct page *page = virt_to_page(xdp->data);
>   	struct mlx5e_xmit_data_frags xdptxdf = {};
>   	struct mlx5e_xmit_data *xdptxd;
>   	struct xdp_frame *xdpf;
>   	dma_addr_t dma_addr;
> +	struct page *page;
>   	int i;
>   
>   	xdpf = xdp_convert_buff_to_frame(xdp);
> @@ -129,6 +129,7 @@ mlx5e_xmit_xdp_buff(struct mlx5e_xdpsq *sq, struct mlx5e_rq *rq,
>   	 * mode.
>   	 */
>   
> +	page = virt_to_page(xdp->data);
>   	dma_addr = page_pool_get_dma_addr(page) + offset_in_page(xdpf->data);
>   	dma_sync_single_for_device(sq->pdev, dma_addr, xdptxd->len, DMA_BIDIRECTIONAL);
>   
> 
> base-commit: 210f0db78707eca357ab77be475bb32593532aa6

Thanks for the fix, Björn.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
