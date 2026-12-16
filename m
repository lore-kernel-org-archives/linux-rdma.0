Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391641;
	b=J1DuZiGg0C6EqvphGmW+2/XhEzLG/DsUPV8FA/ToT2F7AwmKYrQ8Sx1xX1uUbutdXtuA
	 aC4vqiNv6b5l0oRblHmvtNRjK/Fgx7CQhbrj5K4o66OcX079Y4SwRu/I+ICGOvXoHXmF0
	 dETVRbqP0Whm70jR4Fd2m3TiHx+QwnuoG8iB1ax2T0p0RKQHVqpr9Muk/F4vuB509FOcO
	 9mCU7LwvPYNZsjSeVyaFKKUc9pJdyMJzxIYO8a1S7GHqfnEiC+3lBsBWMl3QkltQAFdN3
	 4bN2FDB5W68tX/aO65DzHhGuSUKBgvP+I6VXDMtJwORCBWsj1owiwzqhinAXe6jxtVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391641;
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
	bh=ZZPH6PGh1y64aRGy9PLSIBQkBZ1MMbSBOYcQmLWx5LM=;
	b=Fmmfq12gTqMPgtVsBoRsO4dHGWU1PsPoe9IxqYetivnBav5/71dZqzAyNBs+tvV7Gmht
	 tQvbxSjAvvKA9XMLlVTU/F5mrBAGJ5WoIXI6ST2rM8Zlmu/qrA3QV/GdRjpMCFzZHaTJr
	 +Pi3Z/a9zTdsMiQlImoesmYXoF85A4/9iutZP+N7cV7ktsIa/e221tAByp93V45aTyx3W
	 MsIsL03eXVRfM4KDhAnixrsHlbZYqY9R++QITg6sER+2rd13iZCpg5HRJ69m7baRr3PvF
	 iPcP8ziVH2bPixGW/N3xAju63odSxrzsXWNQUHJaoDLMM4GjBY4agFydsTObCDxL1NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t9Qj8jjm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012046.outbound.protection.outlook.com [40.93.195.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD56606A31D;
	Wed, 16 Dec 2026 03:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t9Qj8jjm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W6lJD4aYvhWxiIQQCHFh2S25gC5ZJNm2Gu0qswRIazRMiv51eaUD84NS8rCMoBILY7b8F000zaGMSPbBq6oW+TC+eWggNDI6fPdORM7mLXYusaj54asgR+cPqRP+ZL+1VU/sU/OsBP64HBJ3K+6+h9c23fxZDCDIfLbuSVxGkS8wH1irxxqAoSM1UhcbnwKlbkEdOcAOYu/CMN0pbrLSTDZzBNsNc2+hINfe+TWOQgtDk9ih4qI5YwMCxFw+wXfNjE+JsD41pvXkFWUud2pkxO3+X6KN6GzgZ/QZ6In4o/Cfk8/9az4kYHWZPqG0nIq5ElMKV0I3XxJ357BBYm8teQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZZPH6PGh1y64aRGy9PLSIBQkBZ1MMbSBOYcQmLWx5LM=;
 b=lG6FxIevgeRLQryNLIHPooXFNyW1dpZDBAx2fL+l+keOP8KaBwymf3b76IgYqPFyYRqo/rzhjhyHOGypWn9ZshgVk+x+0eZZQ+IcM/Ci8kJj50q/EvSxULtx3ALTeOXciz8/kg8DX4wmMqeiLzEyZPAhiL05hAXRDatozTuVUBhBOzaFO+I2lOP/8KBjD8FuysM3o2H2rZEzncMFHeyIOGamPUdS5LMWLzYzxvV0gzfsSlgKe2w+XmxG+N2OIQsejZeG2jAeCw7hl8hbrBCnn1y140QeLgqFG/4L/s6+C5UTbwH2AuKIs7geG8SJ6Ughe//gA+gOF/niTBDqhs4qBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZZPH6PGh1y64aRGy9PLSIBQkBZ1MMbSBOYcQmLWx5LM=;
 b=t9Qj8jjmel1K1VHcxJm9VHj9hO5s7A9Xlu+ELaXArD/l96MyYVv5ykzzgl9+Mxrj4ihnJ31ujX7GrKjO6jBLmSLypTQF764Wr6T4LnOAaRheJ9+4HISYguCD1bRa/9vKBVZEOCd/j1m07gl3gVH/fdhw72uBXwMYq/r5eQoTjiF3ScTxcybzryujQjKQsnM4G1cur/8Byn3aTSaCYPsUdqq26wDTr638qVFP8Davv+KQ1fmT7sk2Hs4Cz/Sw0285tRj9u5Dc5mtBa4XsVx+F5y6Tt9l559uiytKDwAiEkwGfa1BmkPjStpCw0cciKrnYxPO9ls2WXQG9RoXT8naZFQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by PH8PR12MB6820.namprd12.prod.outlook.com
 (2603:10b6:510:1cb::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 03:27:11 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 03:27:11 +0000
Message-ID: <2f8b8157-fb99-42fc-b7b0-358ab083008d@nvidia.com>
Date: Wed, 16 Dec 2026 11:27:01 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/4] net/mlx5e: TC offload with IPsec packet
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
 Sabrina Dubroca <sd@queasysnail.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261214195423.1399212-1-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261214195423.1399212-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0050.apcprd02.prod.outlook.com
 (2603:1096:4:196::11) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|PH8PR12MB6820:EE_
X-MS-Office365-Filtering-Correlation-Id: 76675ec9-8018-4872-88b9-08df5b2478c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|261026121527099003|261022105027099003|10067099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|5023799004|11063799006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info:
	Kbz8F1jmT8B+ZM45fe+caUXhY1CJBQucj4naP5wkySZFB1NrpeyUo+9f84ixVWmSZ8JPHl/Kq6GKURSc4UOPBN6lM5UzS5UyZP/DLJ1b7bjzNCYYTiAkmh+C4YI5OrnQgbHejmfqgVS6qs6KnmWfKd9LoiJgHpivOnuHqJdu9DLw/0rrYcEDyMmaBWRVXsC0xux/vREim/WTY9xxrxjqHgTDhwz2itWW9mpeLhbiyp/wfRMBD4eKrvd+O/dxq8GnGAE8dfA5OZN9utkUCu9BI1xTwVPRzkkHXdqc1wVgf2mgnFjBzyqcNnHTTCuws5YziM0cO35OQZBn1zzTnRY5x7Vu/mtdMgZnarmINGbYx9qnnz2Bd0TNsB6ge3wMxqm7f/M0TtzV3BAKKHZiQSOz6SZdcCf5etu46Vk0zEYYD9njNal/LlfcnhXkLZwLj763/25uU7qJUGlP/WGhBtxw/zKH/FOLOOjiZwaqRgopHz7WJKcYd9yOaWVGEaafnp13IBtojv7/b3dJgvwg2EL/45wDzCeFyeR+HXyTfYUYsIjDrOlGleJl5eTzY21tBhtDQyNh+msvjczYHEBFT5/OX6pK0fE0hoXsWiMmITi6V6YD+2X0um6Hd4fod/BHjP7/C/zzK4Gl5v4+8BG5p3tFA35nzSnFkYuOWDQwcgaUQwkkKmNQ6zW1zho7WLKgBN5dKtDQESqznMUoVUnlLfZjt+rDEUgKukwWXHnG3Sgw+a8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006)(3023799007)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0x6ZDJURTkwbngyYTVSVTlRcURLSXVwdXlkRHZXWUMwV2tmazJQTFl1WjVD?=
 =?utf-8?B?Y1AzaGhKNDBkS2hvdUdSRkg1S2Z4bVNMZTJFaXo0VkpKcUhnbk1lcERyQ3RC?=
 =?utf-8?B?MTNGSzNMa2JBZWVhRFNRUnU5bUd0VnFDeHlSZWNYSkRqVC8vcVhkRWRBOFY3?=
 =?utf-8?B?RTl6cStSZ0U0Q1dGVGxac1E5TENDeCtCdDdCeHQzMFU3NjVxSGNoOUdRNm1L?=
 =?utf-8?B?dVkzS0QxbEJuU0JPZG1LbUM5eVhOSEdtZ2pEb3ZQY3kzU3gzN0FhNm02RUVs?=
 =?utf-8?B?aWdUZkdwdjZrd0tOZThvMDAraTJzVzF6YnZmZ2hadlZJVlI3OWhwb0dVV2tO?=
 =?utf-8?B?dEFacG1SNVNsVFVlbUROYUZpcURtNDhsT0ZRcndSMEFHa3l2MWtQVG02OU5W?=
 =?utf-8?B?THJJbHhGOCtzV0M2dEhmVkY5THlKRE1aQXNUWkY5ejVPZ3FNVDJPRDJkdTBH?=
 =?utf-8?B?MmhjZ0NGY29DK1NkMG1hNU1xdUtNanlXS1BEcTVpUWdVdlVGRi85bVd1Q1U5?=
 =?utf-8?B?c05sY3hTTTRRc2FDdWFxejBXcGNtaXNmVktTWUV2U0FVYjJPMllpTFBPY0tX?=
 =?utf-8?B?ZFl1aTY4K3dlc2oxMFlKUlZmeVVTaEQyR2tZWWNIcHN5dVZuMXdjUDdTMlRy?=
 =?utf-8?B?elUvK09mNndxdUxpYkxNSjBkN1hsZHRRcDVtWkFDcXlURHFKcDZzQytnZVhL?=
 =?utf-8?B?dHFSeVY5aC9tWlkvL3FsUHlHekx5cGFsQ2VlclE2ODJvVDRzaFFCZXpBSmZq?=
 =?utf-8?B?cExOckNVRXBrNUV4Q3JQS0NCVXV3cWIvdjlrenhYemIzcVpzQWFKZHRaSmpu?=
 =?utf-8?B?dk9uVkNKanVBbEVvMWhqR0hKUFRNaW5KdWlHajJtSkt4eU81VEp4NGdRdTBZ?=
 =?utf-8?B?aHZtS2tkblB2ODNVVVhDT3gzQWdHc3VQRStxcXpkbHBZSmk2TTYyTkNkZStO?=
 =?utf-8?B?ek4xWGVoY2RmS2N0ZmI0ZUpaQ3E0eDlMVnUwNWwxSjNLSUIraGFmM1lNZUl6?=
 =?utf-8?B?T2lPa0NRRzgzTzA1N1F2WFNRMXJSV0VQVDlmbndvdjZlcW1rdW9IanBvVkJP?=
 =?utf-8?B?WkhNQ0NPMERWMHh0SmhiZkhEUmVYWGtCS3NnelNyWVRTaXNaeU91L1NBRGxW?=
 =?utf-8?B?ako1bjc4dWNRM2d1SEw1ajdkSVY3QzVjd1lackZoUnRaRUoxMlUrUDIwRHdV?=
 =?utf-8?B?bjBES0hWYjZid2VrMjhTWG0raXZtWloyNE9GcjMydTd2Yk00cVV3NFVZK25D?=
 =?utf-8?B?Z3JUN0grZG9lRGxvMXRBMC9lVFBWOVN4ZFh3MEwvZW83MTRuRzNBQ0tVMzQ4?=
 =?utf-8?B?cnpReDVta0h1ZGM3ZkFKRk94a2pvaXJIUUF0VEpFLzBoVjFmbWgxRlVSaUdn?=
 =?utf-8?B?UEl6MWxVb1E5cGtjakRUdEViT0NaaHJyOC9oTUwzUGkvRGk4bS83MWJLaTh5?=
 =?utf-8?B?alN1Vjdhb0d6cGVWY1FZUUV2VmNaVkpqY00ydlgxd1BCS29ZWFBSNEJ2ckp1?=
 =?utf-8?B?MnkvZ1J3MWg4RVoyV0hFOUtkTWxtQlFEc1J0QVFVMjZqNXgxdTFvRTRXVGV5?=
 =?utf-8?B?UDNWZ294YzdvOFg5Um5ENjRiSHVtbkR6UkgzQnpVYk5ISEdud1JINFl3Z0tM?=
 =?utf-8?B?OG5hTXpvcVRmTm92d1FLaGY3YVFJLy9GWWZScW5iMFNKekU3N2VlcFdnS0RC?=
 =?utf-8?B?V0g2am1KaVVGRTg4VDZsT1I0K0NxSHU1SysrMWV6c0FBMFZvdkd5VXNaTnJr?=
 =?utf-8?B?emx2TVFhMEZDSzV4V1hZSUtPT3orOUlzU1hydUVzMXFNcFFkcVA4MTY5S2Nj?=
 =?utf-8?B?aWsvdG9DV3ZXaUxoaUlXNnpZRFJEaWlFZ0FkUm8zTEI2b1dVdmdvR0Y1b2p3?=
 =?utf-8?B?dTdBRWwxbHBiM3JIcGUrdjFKY0ZwZWxiM0kzSUFVVXdEeGp5c2JrWGxxcFFI?=
 =?utf-8?B?cEF5aFUyMTdYaTlrTEFNdm12aXlKS0JreGFXUDM4MUdhZVJiZk0zT0FyaVJ0?=
 =?utf-8?B?WDlBUEpOR0w4YThvcFFuVUEwaW1yc040SHpweTErU2JyWHhGT3FGeGFFRTg2?=
 =?utf-8?B?N1hSV3MzYXBja2V5SFNFSWNiTjlCRldzTXdRRUVvT09pWTZWbkFOUFpYMy9C?=
 =?utf-8?B?a1hMMTB0UkkyelUrSDZxTkNCR0gwMUVPUzE5bFdqbzRiY2s5ZjVlTytLVXky?=
 =?utf-8?B?bUh2elo0T2RrelE2cnZVeWdiQkY5UVZZTWFseC9WVmJJcDdNYmpiMTBBaFAy?=
 =?utf-8?B?R1BnOU8zWjBydlppM1pScytaYW9GdlNUQTdJamNPQlRHMitwcjVOZytqL3FV?=
 =?utf-8?B?WVBKMm1YTkI2bi9GUjlQMWh0MTdyNkpNbmYyMVlGQkpQL21obDNTdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76675ec9-8018-4872-88b9-08df5b2478c5
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:27:11.6037
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JBF/Vnd0PDF3WxOpNjDC7i7tjFmsiCmaDk0A57D3Aa3sYbvYcVoYrg7zS0Bedb/7BHLTcUCaBOgVzNzeTIitsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6820



On 12/15/2026 3:54 AM, Alexandre Cassen wrote:
> TC offload and IPsec offload are mutually exclusive on a mlx5 netdev.
> In NIC mode, this series lets TC filters run with IPsec packet offload.
> They match the packet after decryption. In switchdev mode, TC offload
> and IPsec packet offload stay mutually exclusive.
> 
> Example, in NIC mode, of a filter of one TC chain that a devlink param
> selects:
> 
>    devlink dev param set pci/0000:31:00.0 name postdecrypt_chain \
>        value 5 cmode driverinit
>    devlink dev reload pci/0000:31:00.0
>    tc filter add dev p0 ingress chain 5 pref 1 protocol ip flower \
>        skip_sw dst_ip 198.51.100.50 action mirred egress redirect dev p1
> 
> . Patch 1 adds a TC chain for IPsec decrypted packets and its devlink
>    param.
> . Patch 2 offloads the ingress filters of that chain index to this chain.
>    This does not depend on skip_sw (Cosmin req [1])
> . Patches 3 and 4 let these filters coexist with the IPsec packet offload
>    SA and policies.
> 
> In software, a filter of postdecrypt_chain is only reached through a
> goto action. In HW, decrypted packets enter the chain without one.

Hi Alexandre,

I'm not sure a devlink parameter should decide how packets enter a TC 
chain. Setting postdecrypt_chain to 5 effectively adds a jump to
chain 5 for decrypted packets, but that jump isn't visible in the TC
rules.

If we remove skip_sw from your example, the redirect works in hardware,
but nothing sends packets to chain 5 if the filter falls back to
software. Shouldn't the behavior be the same with and without TC
offload?

I'm not sure if it's correct, but for NIC mode, could we start with
tunnel-mode packet offload and send the inner packet back through
ingress chain 0 after decapsulation? That's where TC starts when 
software XFRM reinjects the inner packet on the same device.

Thanks,
Jianbo

> 
> Tested on ConnectX-7 with firmware 28.48.1000. In NIC mode, inbound
> traffic of packet offload SA ran with drop, mark and redirect
> filters in tunnel mode. Transport mode ran with drop and redirect
> filters. Outbound traffic, IPv6, ESP in UDP, ESN and PSP did not run.
> 
> [1] https://lore.kernel.org/netdev/64935ec449f56b584c3c0a968b13fd019291b51c.camel@nvidia.com/
> 
> Alexandre Cassen (4):
>    net/mlx5e: TC, add a chain for IPsec decrypted packets
>    net/mlx5e: TC, match IPsec decrypted packets in postdecrypt_chain
>    net/mlx5: E-Switch, block only mode changes for postdecrypt_chain
>    net/mlx5e: TC, allow postdecrypt_chain with IPsec packet offload
> 
>   Documentation/networking/devlink/mlx5.rst     |  16 ++
>   .../net/ethernet/mellanox/mlx5/core/devlink.c |  24 +++
>   .../net/ethernet/mellanox/mlx5/core/devlink.h |   1 +
>   .../net/ethernet/mellanox/mlx5/core/en/fs.h   |   1 +
>   .../mellanox/mlx5/core/en/tc/act/ct.c         |   6 +
>   .../mellanox/mlx5/core/en/tc/act/goto.c       |   8 +
>   .../mellanox/mlx5/core/en_accel/en_accel.h    |  34 ++-
>   .../mellanox/mlx5/core/en_accel/ipsec_fs.c    |  40 +++-
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 201 ++++++++++++++++--
>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |   7 +
>   .../net/ethernet/mellanox/mlx5/core/eswitch.c |  15 +-
>   .../net/ethernet/mellanox/mlx5/core/eswitch.h |   6 +-
>   .../mellanox/mlx5/core/eswitch_offloads.c     |   7 +
>   include/linux/mlx5/driver.h                   |  11 +-
>   14 files changed, 336 insertions(+), 41 deletions(-)
> 

