Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798575541;
	b=Nr/6Q2vRhaxBXtSxLgmdJ0xXpCZejARiSjB2T+o3JbhIjxV53Ubgc1OSCEoQZu44elFo
	 W6RvQs2Apg6tZbeh5aoH/Xk+lR0GQk3bvwjNt4izLCLPUc9zKgIWOAZC4i+DkGVFnkcV4
	 mPlzLZ5T/8F+mgJcfcTd26SbN0dIukGfzyL9zdWyMj1k5WEIcaLJZwj7xccsRr4HSRj77
	 PPLYo6QMyhRotwkcvan+/Uuw52r7xQmZMWx51eVO5gV1H9AeCqjgtboyAp7cJbW5a87Vy
	 UjRbORL95iBNTUGAUJaB9IhAl5MO0NR4R+0UO8eIBgAVd8vT3U9mZEjk80mppbSW+Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575541;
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
	bh=vvra743NFNUoQWlSFejzkjAKedFqxlLPzYBd3lmLKJY=;
	b=jjBKvjWHf0xXFioZdRCqXUluZ893ogJA1qbr+4jMazoePK76t4XXb1pV+o2xCeBgcdU1
	 bDhwlHLIUiDHGt/boPM3DyNkyWeLkM7PSVu/C3QTkQdwmhKNJbDLeu1Ty+TmTyU1uo5Z1
	 yLjIzwNGVMS7CxjPIBuoahBjP5yz584S9ihL1lbsa3TsZuFLXVxWtPnYEeMYiC+MObwkW
	 TaKjEz1CbvmtjFigTyliGqQygihHM4FXU8KESD2ESUUQN5sJRMYE1FsSTehcS72Kvy6mX
	 tfNGK1F2iBLUIY5QG+t06QBg/rx7fW7uEF1Ta1tD4vCR/HR3FhhxLbEsL+mVxFwMlcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VxeiZKha;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.21
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012021.outbound.protection.outlook.com [40.93.195.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF8B606A31F;
	Tue, 29 Dec 2026 20:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VxeiZKha
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ULpReCZ1A9gjZoom7cEUb1x8Iz3JsQJb670k61BxMLiNlocu+5wagZxU1NOQweZIaIFnjTQLzjrCGQFtQCruZ3cKXOxlD6ksb9PGKScIydj05G6qZUxfFyHrsiWC78r09QW5MwY6gRWUUM5wRyUpLFsPhnY7rHhd3eUOp3/B9jomwFxFN5IuUiTIn6s4W3QKJWfAgsPaa03HLX/JL3qK32Zsff8ogz+37fVpmPmrklXXxQ5kNIgLDwZ448UGeuTMMHVXIV7N8uDYhImCYLVwoj3CKXjpxlMAk4+wj6dMFV3KZOtzfMRCoyAkImNln/aaJoS2DDs7mVc7+jOj+P6vog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vvra743NFNUoQWlSFejzkjAKedFqxlLPzYBd3lmLKJY=;
 b=F0RDBhbxsMoKtaCLFkq04uWLW+3VJjX+tRn6e5c/XRADqlFaA0jBEI6OyHpNOlj/pzpzO8zhIOVUi4XwcHHOylOFYQl+mnXqvw4LjwrNrK9IQTIT9Y3erhxPv+iYSbDbr0WTVRhcRyWVrHJobqqzYsADRsovsYW6dmnQ9cHhHFgKnSqqqeTmSGqfnExHLlsjDmMgl16QCW5h3oNBXTaj+Cvo2+afR0nF87Jgeh4l+AYN1d3T3CE8pVBILFQYz8Kzz0Z8WwgPnYHuguowzhIHT3SHRREbmbIcMMgS9hIe+IuIZ8RHwnpJpcATRqCH41Kz5KAZuIVGiCRg0RIU9JSTLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vvra743NFNUoQWlSFejzkjAKedFqxlLPzYBd3lmLKJY=;
 b=VxeiZKhadGAhX2gPLrH/DRjJpCddPe1AphSX6jXgqR9W2ldcgIyYdTIfnr8YHRCaXbWSDWijw97kllhAAQeTpXtg6JRaDqcKxdJJAXXp78wuFMUYi7lTEcdkQk8o/IEtqEldvfnoGwGU+Eo2Xyp7eK5ZGY9LWg2pFvZRD2Pib9fo7Cs1rRDCNhNFKFrZv0ZoTV3XpFQPPWbKwvFqipjlv09ER7TahyYYLq9YbWOIgfbVgyXGm7JktI29YLXVWVWVdLEIP3h+FRRF/EXZMDf2EVQV/6SqeMNgZZoiWgwlLub6F4rp6TOlcNzk6H8bSvCXgSBAlua5GOzaNFyFbxcSgA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by DM4PR12MB5865.namprd12.prod.outlook.com
 (2603:10b6:8:64::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 20:18:55 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0755.011; Tue, 29 Dec 2026
 20:18:55 +0000
Message-ID: <e24859ff-a03d-4635-849c-b49a0c14ea5d@nvidia.com>
Date: Tue, 29 Dec 2026 22:18:49 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net V2 2/2] net/mlx5e: kTLS, Resync TX fully after its
 WQEs were lost
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, borisp@nvidia.com, dtatulea@nvidia.com,
 eranbe@mellanox.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, rjethwani@everpuredata.com,
 saeedm@mellanox.com, saeedm@nvidia.com, shshitrit@nvidia.com,
 tariqt@mellanox.com, witu@nvidia.com
References: <20261228113918.1124862-3-tariqt@nvidia.com>
 <179854517759.2435140.14780914307573001308@kernel.org>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <179854517759.2435140.14780914307573001308@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0022.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::6)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|DM4PR12MB5865:EE_
X-MS-Office365-Filtering-Correlation-Id: be9114fd-d283-4355-afcc-08df65e8f65b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|261223233116899003|366016|23010399003|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|56012099006|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	DCmj6T0tsCiA5fqZ6gbSOavqGEzmREwI5wkX9Lkl3kyR6B+1cEv1smqOHjKgjSAE33yYwziMbWYEkY/2DYppxvqHLnwTGYFJgIyb9lSiTkIbz88ldV+eMTf24z0lsixsj+mZJXmHqo7MkEqCJ0f0vOwwAs5FbaTk7z6l2IitPFbQ2CJHE63wfldCos3LbcVMSlTvlO5u1N/lgfQwIMZrfiBIGBl2YG6Gi3JxhKO0rcrxPBCXpG0xZ080NHaGOCFwJ3Jmy1u0qvxAyGQuqDdcXKzqOxsLBJNU2lESDs36y4GYXzDS9BbDuio5zzummC3ktQXQAqHdfkG8fpgHDBvrdfOvPg/88s61ilYQjF4fLWW54gZvS357dBKtpMABZvaOq/W5tVgCks5VWp0aBFL7USFdMr76kBGNkXtdCw2CGx2kqwTuA/JIVn5LQTm57AHAXjoP0oTOzOylFg8crt582id/IQfwln+19mLkugV6iWcwOrXaHpGrC7EgvNlpoK5OIv5EZESDIFRZBN2aL1g/V8m7TGRGWB1mJLDoyiDab9WdrdAsD2zrR3fJsgwX8o67VlfMcq/85vUg8/IDmgSgyvSjqbRyWlNmNCTor6RT/gRXseSdyc3o6z9WFFifEF41hXuvz17zzPnWStEeFttQra93SqxaOeGIBnwlunbyu9M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(261223233116899003)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2JlN0czSXF5ekdMN1hZRWJ2UFZIZ3dTdG93SkJNSkpzenNTMUcvcVJTUEYx?=
 =?utf-8?B?Ui9BQVBwQkZTbmFvL2N4aHloTzNSQk9ZZXV0aDF2RzFrcXJjZVR0NkJldDRT?=
 =?utf-8?B?c2FaS01GZ01JMVF3REdWUm9PdFhNdUN3TUphS3JjZ3pVcldrTTZMdE1NWjhB?=
 =?utf-8?B?NmhWUzhRdmVQR3EwMk9Bam5tZElIbVJMWWt5OHBLa0x1RTBLNnB0TlZZQjJR?=
 =?utf-8?B?dGFIdXRWV1N0c2lYOTVaSEQzRWI5Tmh2K0FzRTZ1V1Fzd1VvWXFod0dWVWpU?=
 =?utf-8?B?K0xGNDRySDM1VnZYRGdEd2V5b3d6cnZlTVdwSVI4b0dyL3B6R0lHcUFoM1BK?=
 =?utf-8?B?QTVSNVJFQ016YWlSekJRZTNXbURqbVpRSURDN0pMdkFxSXl4TElzeVlueUNN?=
 =?utf-8?B?R25RdjVzNnRxQURCb25YUzFGUUNQR1JWWE5WQTZxNXMrbHpuSTE5OW1ST0Fy?=
 =?utf-8?B?ci9YOEJCMDBueFB6ZUt3T2tLcjFsN0liSHRzRHBrZHcxNnA5Z2JIQ3FVOEZ1?=
 =?utf-8?B?UUhmdTdyQnpmZnBPc2R6ZHlTRGJvNWI1T0dnUHJ1d2pRRlE3eGl0Y0NuU1Mv?=
 =?utf-8?B?WHpwRVkvQXBTYiszK1FuZ2M1dlpUeEtrSFZJbjVaRjBJV2Z3MmtVS040dGVG?=
 =?utf-8?B?SGJ3b2Y3alVvdVR2ajNmMUlZQmJYanV4REhqU1JndGh6NVlGQ3plUG96TENR?=
 =?utf-8?B?dHNUeWNiY29WWnRWM1ExdENNL1pzRjk1MVphdkJaZE5ESytkeHlndGFtbG85?=
 =?utf-8?B?RU80bW1DSmRjcTdneDJwSkJtME1iT3pWU1pQZXE5bnhLZ25XU3UvQUhWNkNF?=
 =?utf-8?B?TWIxemNrWXpWUVgwZ1NJYWM5cjhxR05zRXppUWpCTXdDVWs4UHdoaUtiWVJ2?=
 =?utf-8?B?d1QrcUw3Mm04d1gxVmwrR2xnbi9KR3NQdUlMc1Z5RW95YStIZTVsVm9RM2kx?=
 =?utf-8?B?UmRvcndvZHFTUVN1aVkxM1dTMjR6NC8zbUdOeWlpN3RpZE5iNkdFdXBKRHdw?=
 =?utf-8?B?YTNuclpsbjRhak9VZUh5YzdnOUNDRUFtZGZhdE5qM2pJSk82TnY1YVNOd0dr?=
 =?utf-8?B?dmc3V0p2bE9GRDdEc29xRm03ek5NQTUxTjl1ZzBVV3BXVWNQMXFPR2tNeEc4?=
 =?utf-8?B?YmEwa2ZNRDB5dXE5NUozZVJtQWF0REUzMHI5a2dEejRMb1psSWN0YWZPek4x?=
 =?utf-8?B?bkxYdlZSSUtHRjJCVWtqRjRIaVhSK0ZtK09CMGpITStyUGV2WDZid1hibGZk?=
 =?utf-8?B?dkJWcVltME5xWldDVTBMZUx6c0hQUlI1WWR3eE0yTG5EWXI2TXo5bVY5a2NL?=
 =?utf-8?B?SEtaMk9ycW80M1g1MVU1VlFIZDlYSHp2aDZHUlVUY05KQk8rT0RCMUV5K2VK?=
 =?utf-8?B?TkdJYS90dGh3Z25ncnV1L3BDYW9iVCtjSzNNZEd4cVUva2I0M0ZycWs5RUtT?=
 =?utf-8?B?aUZXU1NXWDBudkY4NFpkcVg3d3ZVcWQzN2ZNSGdYdTl4S3FxTWhYVGNiaXpt?=
 =?utf-8?B?SisvRWtWWlJ1ZklPWDk1Rk5rbEF4MEcyeFprWURLc2toSi84aEZLZzAxTFoz?=
 =?utf-8?B?RERjQjN2aWdqUHVoRjRIN1JnTFFYaUNqb2I3TVQ5bGtoek90VnVlZGkxVDhp?=
 =?utf-8?B?SHhLd05PdDdsUkFRYVc1K3VEeUxxYS8wZm05ZnNGVTBWOERqVjFOaUxjWld4?=
 =?utf-8?B?ODQwSDBha29QNUZqaTZTYjcrMWNDZUZaRW9VMTI1TlczTTNveDNWNlNGd255?=
 =?utf-8?B?NTB6Zm5ObU83QlJkWlhVTFhPZ2NmQy9MUW1GaXNsKzFXekk1MkswQmY2bW5z?=
 =?utf-8?B?VDRMTFB2WG5yZTlZKzcyOU05cFI0dUVVSDlNV0d5TVFERWpPc05tVWtlQlZW?=
 =?utf-8?B?aTBENmdYd1JLeTRlUXJTRUdoZG96NFcwQlh1aHB1clBLcE9xSnhQem5XTUZG?=
 =?utf-8?B?K0ZTQUJxTmdwV3R6WUJvTSsvV1M2V2xnbkhLR2IvMTU4STFOTGZrNkRUUExt?=
 =?utf-8?B?WTgyRE1MSHRWN0phQlI0SHdRVDVlODNkMWV1WXcrT296OTBZa0xPbFgva3BM?=
 =?utf-8?B?bmtab3VPWGhqeWFjbXhLQUlMd25uQUxDRFRhNVVQNGR6dmdQanlpSGtNSmY2?=
 =?utf-8?B?WnlvakhTemNudjNINFdHWlRUbGkxQUMyNkVnbkhmYjdycG5Xak1sOTd2V2xX?=
 =?utf-8?B?c2p3d2djQ1hjbjFkZFJpeVYzQXJUeU56ZFdZcmF5dlNoUzR4UUdZQjlhdW1E?=
 =?utf-8?B?MUtIa0JpSk9GcXpja1ZVbExZdFVzNGx5MDZmYVg3NWhmUTBvODBVZmJDSGJk?=
 =?utf-8?B?dVg0anczVFNORjVOUDFvKzFGSmI2dUc0eHBmSEhyRlgwamNMdXlyQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be9114fd-d283-4355-afcc-08df65e8f65b
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:18:55.0982
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cjK7Jk+6zPvvHF47qZoIh/u4Z/cnai7fhGfekQ/KrGCIGpGUkuzUK0AlYGLaE1P1z8B8sCyWQtG7JFxqsmMZpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5865



On 29/12/2026 13:52, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 8 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 2 (1) · Medium: 2 · Low: 4
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] On HTB QoS SQ teardown, a kTLS connection is marked lost too
>    late.
> - [High] Loss marking covers only skbs recorded in wi->skb and misses
>    skbs sent through the MPWQE skb FIFO.
> - [Medium] mlx5e_accel_tx_begin() runs mlx5e_ktls_handle_tx_skb() first,
>    which may post kTLS WQEs, clear MLX5E_KTLS_TX_RESYNC and advance…
> - [Medium] net/mlx5e: unnecessary full kTLS resync on tx_sync_info_get()
>    failure
> - [Low] The commit message says posted WQEs do not execute 'when the skb
>    is dropped after they were posted'.
> - [Low] The statistics no longer match their documentation.
> - [Low] The comment above mlx5e_ktls_tx_handle_lost() says 'The skb's
>    WQEs were not executed: resync fully on the next skb.' That is wrong…
> - [Low] net/mlx5e: flags field grows mlx5e_ktls_offload_context_tx to
>    kmalloc-192
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the TX resync
>    path leaks pages.
> 
> --
> 
> net/mlx5e: kTLS, Resync TX fully after its WQEs were lost
> 
> This patch marks a kTLS TX connection when its WQEs are lost: on drop, on an
> error CQE, and when the SQ is freed. The next skb then does a full resync,
> posting the static params even if rec_seq matches.
> 
> Closes: https://lore.kernel.org/netdev/CAKaoeS1hj9XuM7ojLBCjGA=EXc2M-b+eRjC2Sk=8L_8XYeJ18w@mail.gmail.com/
> 
>> The driver tracks the TIS state of a kTLS TX connection in software,
>> assuming that the WQEs it posts execute. They don't when the skb is
>> dropped after they were posted, when an SQ error flushes them, or when
>> the SQ is closed with them pending.
> 
> [Severity: Low]
> Is this description accurate for the drop case, which is also the case used
> in the reproduction?
> 
> When the SEND DMA mapping fails, mlx5e_sq_xmit_wqe() in en_tx.c goes to:
> 
> err_drop:
> 	mlx5e_tx_drop(sq, skb);
> 
> mlx5e_tx_drop() holds the skb on a NOP and calls mlx5e_tx_flush(), which
> rings the doorbell. The static/progress params and DUMP WQEs already posted
> for the skb should therefore still execute.
> 
> What seems to go wrong on this path is that mlx5e_ktls_handle_tx_skb() has
> already advanced the sequence, while the SEND was never posted:
> 
> 	priv_tx->expected_seq = seq + datalen;
> 
> Could the commit message separate this from the SQ error and SQ close cases,
> where posted WQEs are really lost?
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
>> index 9b97b06ebe37a..2f61a7a3097d0 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_tx.c
> 
> [ ... ]
> 
>> @@ -786,7 +794,7 @@ mlx5e_ktls_tx_handle_ooo(struct mlx5e_ktls_offload_context_tx *priv_tx,
>>   		 */
>>   		return ret;
>>   
>> -	tx_post_resync_params(sq, priv_tx, info.rcd_sn);
>> +	tx_post_resync_params(sq, priv_tx, info.rcd_sn, force_static);
>>   
>>   	for (i = 0; i < info.nr_frags; i++) {
>>   		unsigned int orig_fsz, frag_offset = 0, n = 0;
> 
> [Severity: High]
> This is a pre-existing issue, not introduced by this patch, but can the
> resync path leak the record-prefix pages referenced for these DUMP WQEs?
> 
> tx_sync_info_get() in ktls_tx.c takes the references:
> 
> 	page_ref_inc(skb_frag_page(frag));
> 
> mlx5e_ktls_tx_handle_resync_dump_comp() then drops them with:
> 
> 	page_ref_dec(wi->resync_dump_frag_page);
> 
> and the error unwind in mlx5e_ktls_tx_resync() does the same:
> 
> 	page_ref_dec(skb_frag_page(&info.frags[i]));
> 
> page_ref_dec() only decrements _refcount, and does not free the page when the
> count reaches zero.
> 
> Suppose a mid-record segment is retransmitted, and an ACK covering the whole
> record is processed before the DUMP completion:
> 
> tls_tcp_clean_acked()
>    destroy_record()                          drops the record's page refs
> 
> mlx5e_poll_tx_cqes()
>    mlx5e_ktls_tx_handle_resync_dump_comp()
>      page_ref_dec()                          1 -> 0, page is not freed
> 
> If the prefix is on a page that nothing else references by then, for example
> because the record crosses a page-frag chunk boundary and the page frag has
> moved on, is that page (or the whole compound allocation) ever returned to
> the allocator?
> 
> It looks like commit dd6e972cc589 ("net/mlx5e: kTLS, Fix incorrect page
> refcounting") replaced put_page() with page_ref_dec() here. The new
> loss-triggered resync goes through the same code.
> 
>> @@ -840,6 +848,22 @@ void mlx5e_ktls_tx_hold_skb(struct mlx5e_txqsq *sq, struct sk_buff *skb)
>>   	mlx5e_post_nop(&sq->wq, sq->sqn, &sq->pc);
>>   }
>>   
>> +/* The skb's WQEs were not executed: resync fully on the next skb. */
>> +void mlx5e_ktls_tx_handle_lost(struct mlx5e_txqsq *sq, struct sk_buff *skb)
>> +{
> 
> [Severity: Low]
> This isn't a functional bug, but is this comment right for the
> mlx5e_tx_drop() caller in en_tx.c?
> 
> There, the params and DUMP WQEs already posted for the skb are flushed to the
> hardware and execute, and only the SEND is missing:
> 
> mlx5e_tx_drop()
>    mlx5e_ktls_tx_handle_lost()
>    mlx5e_ktls_tx_hold_skb()
>    mlx5e_tx_flush()
>      mlx5e_notify_hw()
> 
> The wrapper mlx5e_ktls_tx_try_handle_lost() in ktls_txrx.h has a weaker
> wording, "The WQEs posted for the skb may have not been executed", so the two
> comments also disagree. The comment on MLX5E_KTLS_TX_RESYNC points readers to
> this one.
> 
> Could the comment also cover the case where the TIS state was moved to the
> dropped skb?
> 
> [ ... ]
> 
>> @@ -872,24 +897,35 @@ bool mlx5e_ktls_handle_tx_skb(struct net_device *netdev, struct mlx5e_txqsq *sq,
>>   		mlx5e_ktls_tx_post_param_wqes(sq, priv_tx, false, false);
>>   
>>   	seq = ntohl(tcp_hdr(skb)->seq);
>> -	if (unlikely(priv_tx->expected_seq != seq)) {
>> +	ooo = priv_tx->expected_seq != seq;
>> +	/* A loss reported during the resync marks it again. */
>> +	resync = test_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags) &&
>> +		 test_and_clear_bit(MLX5E_KTLS_TX_RESYNC, &priv_tx->flags);
>> +	if (unlikely(ooo || resync)) {
>>   		enum mlx5e_ktls_sync_retval ret =
>> -			mlx5e_ktls_tx_handle_ooo(priv_tx, sq, datalen, seq);
>> +			mlx5e_ktls_tx_resync(priv_tx, sq, datalen, seq,
>> +					     resync);
>>   
>> -		stats->tls_ooo++;
>> +		if (ooo)
>> +			stats->tls_ooo++;
>>   
>>   		switch (ret) {
>>   		case MLX5E_KTLS_SYNC_DONE:
>>   			break;
>>   		case MLX5E_KTLS_SYNC_SKIP_NO_DATA:
>>   			stats->tls_skip_no_sync_data++;
>> -			if (likely(!skb->decrypted))
>> +			if (likely(!skb->decrypted)) {
>> +				/* Nothing was posted, keep the mark. */
>> +				if (resync)
>> +					set_bit(MLX5E_KTLS_TX_RESYNC,
>> +						&priv_tx->flags);
>>   				goto out;
>> +			}
> 
> [Severity: High]
> Is it always true that nothing was posted here?
> 
> If this is the first skb with payload of an offloaded connection, and it is a
> retransmission of pre-offload data, the only initial params were posted just
> above in mlx5e_ktls_handle_tx_skb(), and ctx_post_pending was cleared:
> 
> 	if (unlikely(mlx5e_ktls_tx_offload_test_and_clear_pending(priv_tx)))
> 		mlx5e_ktls_tx_post_param_wqes(sq, priv_tx, false, false);
> 
> The skb then leaves with tls_tisn == 0, so mlx5e_tx_wqe_inline_mode() does
> not force header inlining for it, and mlx5e_tx_skb_supports_mpwqe() has no
> check for kTLS sockets.
> 
> If the skb is linear and xmit_more is set, can mlx5e_xmit() put it in an
> MPWQE? mlx5e_tx_mpwqe_session_complete() records that descriptor with:
> 
> 	.skb = NULL,
> 	...
> 	.num_fifo_pkts = session->pkt_count,
> 
> If an SQ error then flushes these WQEs, or the SQ is closed with them
> pending, the num_fifo_pkts branches in mlx5e_poll_tx_cqes() and
> mlx5e_free_txqsq_descs() free the skbs without calling
> mlx5e_ktls_tx_try_handle_lost(). The params WQEs carry no skb either.
> 
> Unless another WQE of the connection with wi->skb set is lost in the same
> flush, MLX5E_KTLS_TX_RESYNC stays clear. Would the first TLS record, with
> seq == expected_seq, then be encrypted on a pooled TIS that still holds the
> previous user's DEK?
> 
>>   			WARN_ON_ONCE(1);
>> -			goto err_out;
>> +			goto err_lost;
>>   		case MLX5E_KTLS_SYNC_FAIL:
>>   			stats->tls_drop_no_sync_data++;
>> -			goto err_out;
>> +			goto err_lost;
> 
> [Severity: Medium]
> Does this also force a full resync when the TIS state was never touched?
> 
> MLX5E_KTLS_SYNC_FAIL can come from two places in mlx5e_ktls_tx_resync().
> One is a tx_post_resync_dump() failure, after tx_post_resync_params()
> has already moved the TIS state, and there the mark is needed. The other
> is tx_sync_info_get() failing, which returns before any resync WQE is
> posted:
> 
> 	ret = tx_sync_info_get(priv_tx, seq, datalen, &info);
> 	if (unlikely(ret != MLX5E_KTLS_SYNC_DONE))
> 		/* We might get here with ret == FAIL if a retransmission
> 		 * reaches the driver after the relevant record is acked.
> 		 * It should be safe to drop the packet in this case
> 		 */
> 		return ret;
> 
> As that comment says, the second case is expected at runtime, for
> example with a late or spurious retransmission of an acked record.
> Before this patch the stale skb was dropped, expected_seq and the TIS
> state were left alone, and the next in-order skb stayed on the fast
> path.
> 
> Now both cases go to err_lost and set MLX5E_KTLS_TX_RESYNC. The next
> in-order skb then goes through mlx5e_ktls_tx_resync() with force_static
> set. It takes tx_ctx->lock, posts the static and progress params and the
> fence NOP, and if it starts in the middle of a record, also maps and
> posts DUMP WQEs for the record prefix. All of that rebuilds a state
> which was still valid.
> 
> Could the mark be set only if tx_post_resync_params() was reached, or if
> resync was already true on entry, similar to what the
> MLX5E_KTLS_SYNC_SKIP_NO_DATA case does? Perhaps mlx5e_ktls_tx_resync()
> could set it in its own err_out path, or return a distinct value for the
> two failures?
> 
> [Severity: Low]
> Does tls_drop_no_sync_data still match its documentation?
> 
> mlx5e_ktls_handle_tx_skb() can now get here for an in-order skb when
> MLX5E_KTLS_TX_RESYNC was set, in which case tls_drop_no_sync_data is
> incremented and tls_ooo is not.
> 
> MLX5E_KTLS_SYNC_FAIL is also returned by mlx5e_ktls_tx_resync() when posting
> a DUMP WQE fails on DMA mapping, where the record was found.
> 
> Documentation/networking/tls-offload.rst describes the counter as:
> 
>   * ``tx_tls_drop_no_sync_data`` - number of TX packets which were part of
>     a TLS stream dropped, because they arrived out of order and associated
>     record could not be found.
> 
> and the mlx5 counters.rst attributes these drops to retransmission of TLS
> data.
> 
> Should the documentation be updated, and would a separate counter for
> loss-triggered resyncs make sense?
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
>> index 502fde064dbc9..f9ed253183f46 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
>> @@ -376,6 +376,7 @@ static void mlx5e_tx_drop(struct mlx5e_txqsq *sq, struct sk_buff *skb)
>>   	if (IS_ENABLED(CONFIG_MLX5_EN_TLS) &&
>>   	    tls_is_skb_tx_device_offloaded(skb)) {
>>   		/* kTLS WQEs may have been posted for the skb. */
>> +		mlx5e_ktls_tx_handle_lost(sq, skb);
>>   		mlx5e_ktls_tx_hold_skb(sq, skb);
>>   	} else {
>>   		dev_kfree_skb_any(skb);
> 
> [Severity: Medium]
> Are there drops of kTLS skbs that don't go through mlx5e_tx_drop() and so
> leave the connection unmarked?
> 
> mlx5e_accel_tx_begin() in en_accel.h runs mlx5e_ktls_handle_tx_skb() first,
> which may post kTLS WQEs, clear MLX5E_KTLS_TX_RESYNC and advance
> expected_seq. Later handlers can still drop the skb, for example:
> 
> 	if (unlikely(!mlx5e_macsec_handle_tx_skb(priv->macsec, skb)))
> 		return false;
> 
> mlx5e_macsec_handle_tx_skb() and mlx5e_ipsec_handle_tx_skb() free the skb
> directly, and mlx5e_xmit() then only calls mlx5e_tx_flush(). The connection
> is not marked, and the skb is not held on a NOP.
> 
> The IPsec and PSP handlers don't look reachable after a normal kTLS success,
> but MACsec might be:
> 
>    - the route of an offloaded connection moves to an offloaded MACsec device
>      on top of the same mlx5 netdev
> 
>    - tls_validate_xmit_skb() falls back to software but keeps skb->sk, so
>      tls_is_skb_tx_device_offloaded() is still true in mlx5e_xmit()
> 
>    - mlx5e_ktls_handle_tx_skb() advances expected_seq
> 
>    - mlx5e_macsec_handle_tx_skb() drops the skb because there is no fs_id for
>      the SCI
> 
> If the route then moves back, would the next in-order skb match expected_seq
> and be encrypted with a stale TIS record state?
> 
> This needs an unusual configuration and was not confirmed on hardware.
> 
> [ ... ]
> 
>> @@ -935,6 +941,8 @@ void mlx5e_free_txqsq_descs(struct mlx5e_txqsq *sq)
>>   		sqcc += wi->num_wqebbs;
>>   
>>   		if (likely(wi->skb)) {
>> +			/* Destroyed with the SQ, not executed. */
>> +			mlx5e_ktls_tx_try_handle_lost(sq, wi->skb);
>>   			mlx5e_tx_wi_dma_unmap(sq, wi, &dma_fifo_cc);
>>   			dev_kfree_skb_any(wi->skb);
>>   
> 
> [Severity: High]
> Is this mark set too late when an HTB QoS SQ is torn down?
> 
> In en/htb.c, mlx5e_htb_leaf_to_inner() redirects traffic before it closes the
> old SQ, and the old SQ is not drained:
> 
> 	WRITE_ONCE(node->qid, MLX5E_QOS_QID_INNER);
> 
> 	if (test_bit(MLX5E_STATE_OPENED, &priv->state)) {
> 		mlx5e_deactivate_qos_sq(priv, qid);
> 		mlx5e_close_qos_sq(priv, qid);
> 	}
> 
> mlx5e_htb_leaf_del(), for the moved leaf, and mlx5e_htb_leaf_del_last() use
> the same ordering.
> 
> Once qid is MLX5E_QOS_QID_INNER, mlx5e_htb_get_txq_by_classid() returns
> -EINVAL, and mlx5e_select_queue() falls through to netdev_pick_tx() and a
> regular queue that is still running.
> 
> The mark is only set after the grace periods in the deactivate and close
> paths, and after the hardware SQ is destroyed in mlx5e_close_txqsq():
> 
> 	mlx5e_destroy_sq(mdev, sq->sqn);
> 	...
> 	mlx5e_free_txqsq_descs(sq);
> 
> Can this sequence happen with a tc class add or delete under kTLS traffic?
> 
> CPU1 (tc)                            CPU2 (xmit)
>                                       skb A posted on the QoS SQ, pending,
>                                       expected_seq advanced past A
> node->qid = MLX5E_QOS_QID_INNER
>                                       skb B selects a regular SQ
>                                       ooo == false, resync == false
>                                       B posted without resync params
> mlx5e_destroy_sq()
> mlx5e_free_txqsq_descs()
>    marks the connection
> 
> If so, B would be encrypted with a stale record state, or with the wrong DEK
> if A carried the first static params. That is the "SQ is closed with them
> pending" case from the commit message.
> 
> Commit 26db42b8baeb ("net/mlx5e: Drain old TX SQs before activating new
> channels") handles pending WQEs on old SQs for channel switches, but it does
> not appear to cover these HTB paths. Would they need a similar drain, or the
> mark to be set before traffic is redirected?
> 
> [ ... ]
> 
>> @@ -87,11 +87,17 @@ static int mlx5e_ktls_destroy_tis_cb(struct mlx5_core_dev *mdev, u32 tisn,
>>   				out, outlen, callback, context);
>>   }
>>   
>> +/* Bits of mlx5e_ktls_offload_context_tx flags */
>> +enum {
>> +	MLX5E_KTLS_TX_RESYNC, /* WQEs lost, see mlx5e_ktls_tx_handle_lost() */
>> +};
>> +
>>   struct mlx5e_ktls_offload_context_tx {
>>   	/* fast path */
>>   	u32 expected_seq;
>>   	u32 tisn;
>>   	bool ctx_post_pending;
>> +	unsigned long flags; /* MLX5E_KTLS_TX_* */
>>   	/* control / resync */
>>   	struct list_head list_node; /* member of the pool */
>>   	union mlx5e_crypto_info crypto_info;
> 
> [Severity: Low]
> This isn't a functional bug, but does the new flags field push struct
> mlx5e_ktls_offload_context_tx into a larger slab bucket?
> 
> On 64-bit, the struct was exactly 128 bytes before this patch. Placing
> an unsigned long after bool ctx_post_pending leaves a 7-byte hole and
> moves everything behind it by 8 bytes, so create_err lands at offset 128
> and the struct grows to 136 bytes:
> 
> 	ctx_post_pending   offset 8, then a 7-byte hole
> 	flags              offset 16
> 	list_node          offset 24
> 	crypto_info        offset 40
> 	tx_ctx ... dek     offset 96
> 	create_err         offset 128
> 
> mlx5e_tls_priv_tx_init() allocates each context separately with
> kzalloc_obj(*priv_tx), so every one of them would move from kmalloc-128
> to kmalloc-192. That applies to each active kTLS TX connection, and to
> the contexts kept in the per-netdev pool, up to MLX5E_TLS_TX_POOL_HIGH
> (4096).
> 
> Could create_err be moved into the hole after ctx_post_pending, or
> ctx_post_pending become another bit in flags? Either should keep the
> struct at 128 bytes.
> 

Working on V3...

pw-bot: cr
