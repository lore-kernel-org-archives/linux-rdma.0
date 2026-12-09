Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834781;
	b=Or6ZjsfN2xAFZ/VYgg5yrnEOApBRKy6X5nYtgPX3xLHcufVkV08NPY2NBzy06fbeAT83
	 bFHbGH4MJEA7ePr9YEQLD3Qns32FTtwAvcTJbU9AcLHbJJuQYvNnVhHnz0wvaF3vH2tpW
	 6WN42Ch6eEd5BxEBbrBi0aZrtL5ZxAEgmVXWzSUEj3HOtW6HLzKDhY2BqB1CzwaAD66XL
	 sS1eniQ8yWBZdpADFbotGhFOM+TjsMPMhipg36Ad7R6K4r8L+gB3g5Uqu9F8e2Hps8kQP
	 mcQXLSu3LGlWfYtRFQ+OGzkWn2Axof1pvnOzv0USlg2tUPxCy8b+j6XOsvvT8R3nLog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834781;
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
	bh=7aT1Hh4gVUFotqncc3EkEku9MchnUF+QHnbqI71nL+k=;
	b=HxUpaz2KXdtYTNpXYItRnsGjr/HiwLxcT6MHwLezC0zz7WomiOM62oap1/eOIT7SbrmO
	 Kya4KliNl9PTOzMqgWNhajuF3oH95ZuLURo5N3mDsnE3czavBOy4w+C1y851GF/EZExbW
	 48BKD1s74iNGS8+KYOIwXhEb8NFt2hvdxwn9QoiY8UTledFNxodcGLBD444njf4zOGBOE
	 SemuJMqY3LRxUl2Ic5/SeimiKfcUakQ1I/glNnhbIWCKuOQBd4wU4hwuwzIfcEflSns58
	 5iA2WwA9tT+t4sdQKnTURNz5Umhzr17w35MMPaWTwaxDoPEPHDyqWF9je7BaV8O8mRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JuJ+gc61;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.16
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012016.outbound.protection.outlook.com [52.101.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A618F606A335;
	Wed,  9 Dec 2026 16:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A618F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JuJ+gc61
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eCcZSPyEKVfW6/XviDWsOFA9mrScg9wGUAOtJkY/yLbDYS97VWw+Ws9Q6eobTo/IOCO9DAFfhdhXEcFnUqgqEVNvuSazHLu6EQZjcxchMRkGvChgAMNfgG3LDQJeIKCBEt3DJnmJvppbzoKiEv9UVy1Ew+DauMDbWW3rv2t6ChKu2hKbHTDix0xgGswqmgPlv8KmGr3qegqYadZnidnMZbaIkIRcQnHElyG0wmuV94WzkhtReagww9InVLr7h15gnqGmGyI5KL+D1KhvVJgAdqg4GDEGTlW17WDVDpIdWkIkZoUPT3LXjpoYQce2aGxued0O2sq3cqQ3853H5Z1yXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7aT1Hh4gVUFotqncc3EkEku9MchnUF+QHnbqI71nL+k=;
 b=elIgBbwyYCO2gBnJlTylQFnNOqGhCBKwZEoJPVmo04rEiq+wAYkfhqCz5TN3FztcmgocKcXr83v8BW4q7alzjZBKmayTmomy+lD6x8tx0FpaAARkzJ3NiJ/2C8AkIeoxLiaEIMFygA+rxkp9boj8AnbPj3M0Zbg4mGgO0SadDxGEiFAc+VjiE6JCiQHnJvdW1N3Z6avSvBXeBti/XYTHW+Fz2ROwt4ikTCW+ywuu+E5WTqlztvqzve4oy2Y6UXmwdSgW6htfdmgz/2D9bcukq1FzlpIq2hWC9SRQL5eg40S6wrZ5hpUyQWk2nVQo9wsimgVgqAs8nsEyK6iWgE5l0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7aT1Hh4gVUFotqncc3EkEku9MchnUF+QHnbqI71nL+k=;
 b=JuJ+gc61oNAeP46ZGislieIcVRNx2mhOO1CF2gwiOFJ1SUIPz6gE4b93WmYIS7xcC5acDbmJhs9kZUF+yvymjbNI74FPTmMqmRJJI+bMbthnlVlWGgN6dkGeGRh187I4I6/nmpHM7WiRim1HuqmXfoV61CXfm7xfYWCEcUFedoCdH6eSETXOZlTt4OZ3OUs6vUcGsGDCCWItBSIYUq0vtEbIVjx/nNLj9JcbozKp2jfMlYqjDEt3cg8cecFyiUplnYgNZYzg4Zk/FTmsl2ERyaJbDtkdFvVfPsJbPOQJWjMIBOTr3LxIycYeUttO41TaP5cBFKVbdgYStUeAvj1TrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by IA1PR12MB6185.namprd12.prod.outlook.com
 (2603:10b6:208:3e7::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:46:02 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:46:01 +0000
Message-ID: <6e54f2ce-e151-426e-bb66-4c46ea97f29c@nvidia.com>
Date: Wed, 9 Dec 2026 17:45:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 10/15] net/mlx5e: Handle restarts with
 XDP-only providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
 Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, "Mike Marciniszyn (Meta)"
 <mike.marciniszyn@gmail.com>, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-11-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204162723.755897-11-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BE1P281CA0129.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7a::19) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|IA1PR12MB6185:EE_
X-MS-Office365-Filtering-Correlation-Id: bb0c5ecc-ed07-4223-c0b4-08df5613e7d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|921020|22082099003|10067099003|56012099006|261026130827099003|261022105027099003|261028144727099003|261021123027099003|261021130227099003|261022115727099003|261026140227099003|261022113327099003|261026121527099003|261021135927099003|261022075727099003|261021121427099003|261102123227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	sRUM3UfdL23uDdLeWz7ID1IlLrsgMFcFCRuQFdwoAIVF+Wrsxw3kr7unr4PBirTmR1/Kz2sp8FVYswNd+aSAxIEBBGm04yDDlca+EwxpONrBJsloGJpqSKHLS4yUIatYtEAFdMftPEbXTmgQoLzCs2we1Gd+Ra/Q7rtppuOInnod8MO0SNVo/XlonCgTWO1OWACoOABC/ltDGKOtw64AdpYLGI1LJKXMzCA1wyV55kozbpSX/WEFnj0KMRZA41x5fEzwdArTd90/YPO7cRCstoFhLentIMXtOXhBYI2hjRX/GF8QIRQY4I8emJGiykwoy2bwOo2Ve6Jr7+W2UWWlxyFdByooCdAvVDqXFLgRCeZzmZ+VPUMvH5gkJ30QEu9x9/oHxNzC/3N/JGx24X3/h9wlYX5QwUIW6BNI/8W8nJS1pdvPLhyM6h2ZWoq97/HnuH+GU69gK+92iJmOVEP8kLRdn06L5Bhpk064F1nQbh40tb54OTCTNyD1Y5eR2KUIsWAQXDm0Hho53KgxOS5uuS3LchQw0e50EN2QXwphpLv+S1ObmYFq7M7ZVu4ReXPApRh0ApndLVibeWjNsq3jeki9Z9PRBzB+7BDeIcWLMoSXd+hn1F5/gUNPgeZIILq3u/KRP3UxKfQRGE7DV/i/ptiu8hNSacgoS7Eucc1xKhb0YzeLAmX466QQOO+KzZfakEh24Yb0T0udyL975DiV9A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(921020)(22082099003)(10067099003)(56012099006)(261026130827099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021130227099003)(261022115727099003)(261026140227099003)(261022113327099003)(261026121527099003)(261021135927099003)(261022075727099003)(261021121427099003)(261102123227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UU11UjRtSHdSTzEwV2hvLzJ4T1hhT2VlNTBjbUowd2YrY1J6Rng4a1BvLzh4?=
 =?utf-8?B?cm5IWWliNVpmc3BuNnp4SzdqUmY5Y20vRHJEeVZBRWM0ODRLeVZVOHo3TEJL?=
 =?utf-8?B?aGlJSU5ub2h0NzhrSEZRZFJIRGh5WnB1T0hIOXYvc0doejk1TFdIQW5kcnFI?=
 =?utf-8?B?NEszQ3BnNUs0OGlXd1BaajVtQjBWZ1ZDbDdlcy9WbERjM1p5ZG5lSDEvTlMx?=
 =?utf-8?B?cUljWlBvdmxrc1pmdjAxbGloU3E2SFJmQ1BBV0tFSnNOWC9EMjBidFNleDFM?=
 =?utf-8?B?WTM3My9nZm9Sb0Y0SnRtMnBLUXVtRFE4Uk9XSngyUHNHTndwTWh0SGs1UDBX?=
 =?utf-8?B?YXE3di9VbGxVSENsWWplaUhGZWsxVTRUa2VhVjZPd2cvR1hLMHVIcXlGRWk0?=
 =?utf-8?B?VE9McUVFV041RXlpL3dTYUNCOThwenR3SW1nNkloejlaSHlkUTkxVVRGeDhU?=
 =?utf-8?B?bkRUekNPaXBoKzFiQXlMZmNnR21POHR1YXN4cFhkOW1hWU44OFVnR3BrakFD?=
 =?utf-8?B?NE1vR3RvMmxUc2NNVmtBNWd3Ui9leE5GTnFyaFdtL2dBdldQNnVwTDR4RE16?=
 =?utf-8?B?eHlycG93UklWQkRnTmd6VkY1c3owSUNEeDNXaEwyM3FVMHNOL3NDcE5rL3BP?=
 =?utf-8?B?QTZPS1BVdHNNN1A5M2lFNWgxelF2WWRaUHdxSEtRZ2hmekJxeTRjK2dlejNX?=
 =?utf-8?B?ZTF3YjlzMGh2NlBvN3JKM3pManRGcmVvSDNLNjIyL3c1QW9HY3U2RnFDTnhn?=
 =?utf-8?B?aEY5enJtdGNjeEZ4aEpGWGdraDIzN2tVR1oxV3MrYzRDMFZRQ25heWxzQTV3?=
 =?utf-8?B?SjZHQ3llSGVFbzZWaU5Da0RkVCtUWXQ4V2dMRm9aSDEzVEMzdXFxNy9PcDNa?=
 =?utf-8?B?VCs4Y2hGaGJCNEJWSXNHOEFXb0ZERjlJK3l3ZlpDT2VxaTdad2QxTTZhbGFK?=
 =?utf-8?B?Y09FL00ycThodFp0N3pubzVjazhIQUxwZytwQ3Q5Y1lmMHV4MEt3a25GWmVO?=
 =?utf-8?B?eU95ZHRVbXd1cEFENithOUZ2eWVlWWlTTzU4RHEwbThmVWRNaGhJNzlEeWVq?=
 =?utf-8?B?cFlMaURxbHlmUi9rWUdCUktibDE1ZjJveUl6MnBibm8wTUlDVjl1U21mVkp2?=
 =?utf-8?B?MlRNOTJRNUhLVlBQaEpQMFZLSVpPcjJwY3ZjdjJMWDBRYmd1UVAxMGlzTU5V?=
 =?utf-8?B?SnAwbnhGQlhNYktFcFlnTGhOcGlzWFlUU3k2Q3RUbmllNlQvelQ4R1BzaG5W?=
 =?utf-8?B?WXFNNkFjc1NVUE82bGVBQ2pWNkVTa0lKc2ljWWRnTXU4aHNicTZvYzlmUzIw?=
 =?utf-8?B?Tis0bTVKUzVhOFlHWXRGVTdjaUkxVmw5RUZjVUR1RXQ1NzVWUWVidXlOaW0r?=
 =?utf-8?B?bHpYdis4TWxwTGhzQlViN0hlSU4vOUs4SDBaWTVXbVQ1czZOcEVrZGN1WlJS?=
 =?utf-8?B?NnpORmQ1aW4wN1ZGcEdLbllXNzVpemJwVHVpQ3JCY1RNVUM3djUyY2RJa2Uy?=
 =?utf-8?B?L0s2KzJFak9DUXo3N0lTU1Z5OUkreDgwam1IZkRLdS9WaGM3dEN6bTlOZzJS?=
 =?utf-8?B?Ni9NVU5iRFYraDlWZUp4VDJLTGkrL2YyT2k2Sm5haHRDRkd6RS9ZN08zSnF2?=
 =?utf-8?B?NllsdVpBdXNVeXprU2hGOEd5QVZveWdqcVRDRjZrU1dHUHlFR0hmbnR4ZVZI?=
 =?utf-8?B?aVBQOHhVY21DdDNpdWc2U0R0aDRkMWUzMWI0T2Z1aWpDd1FraVVGb016b3hq?=
 =?utf-8?B?OWlzbmMveFAyY0R3Z3VRa2lZb3VQK2Zjc0s3STJFbFRQRllLOStPTmZFamhz?=
 =?utf-8?B?TmcvYkQ4TGtERGdrdlJ4V29vWmpwSUp4NTlQbHlYTmhtT2h0dFYrVjRodWZ4?=
 =?utf-8?B?RDdYcDB6YlhuQ0tCY1FISVg5MHhlcXQ5MnMrcllLTHJueURSRHQvYndqMC9I?=
 =?utf-8?B?UVd5WWZrYU42M1pxOHM2bjkvUU1NNU9jWlNZaUd1bTk1c3RrYW9zK1YwUHp0?=
 =?utf-8?B?YUpUMDZPd0VQR0crd2tFMkRFaEZHelJhSzdWcWlUOHI4NTJjNmtXMFEvWFdo?=
 =?utf-8?B?Y2VxWmY2cDdWNG42cnlRdEFhc2lzNFY4MC9UeHZzeGFyWk9PUmNoYjZFRDdF?=
 =?utf-8?B?OCtlZVBHZGhlWk5PRUp2UHJOemN2OGlldTNtS2lkL09abkM1aDVDUHVmNG9x?=
 =?utf-8?B?ckhBSGJyVHZCdDkzR3ZlR2lDNGE2a2U5ZWFkMXhkSVVEV2kwY1N6NUxjUGVQ?=
 =?utf-8?B?R3MzTmFyMnRER3VvSUxSMnNtNzZzbXBxMnFtWGI4Q1habzNwQ0tGdGFBaGQv?=
 =?utf-8?B?RDJKNVF1ZC9lNXlubkx3M0I5aWV2TmJRZnJ5M052a2pwYnhHRjZ2Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb0c5ecc-ed07-4223-c0b4-08df5613e7d4
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:46:01.4732
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ouug3GL/nbEe/j/aFMcxP5b+8kvlow+Q/EL/bdP1dgeE61degL6fRm8q3uGJ3x/W/IxCCPDwVHHxH3FHXXBkYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6185

On 04.12.26 17:27, Björn Töpel wrote:
> An XDP-only provider backs an RQ with UMEM chunks that come back only
> through that queue. Currently, mlx5 assumes that an RQ can always get
> more pages, which does not hold across a channel restart.
> 
> While a queue has such a provider:
> - skip its RQ, as the XSK RQ already is, in the wait for posted WQEs
>   on activation. FILL may stay empty, so the wait would time out and
>   the health reporter could turn off the ICOSQ;
> - close the old channels of a switch before the new ones run, as the
>   old RQs hold the buffers that the new ones need, and their last puts
>   must not overlap the new NAPIs.
> 
Is there a reason why this can't be split in separate patches?

Thanks,
Dragos
