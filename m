Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927985;
	b=pHVcPpEd5pbOBWlaRysj3l8VdWiTqEmz2QELpmFU75tqKk2JFNxTH2DDE20xNEMTwaoU
	 k2uL71i0ViAnBQqQWb7lb5+Tua7LXDZ6CnN/95AKh5PHzrnO1strO2NjOVJVwT8TzsNZ7
	 CxZtBf5WvmTX4VuWtF77QwFuKK5C9QTuEHfGLE9tV95x3N9sb//1nFuCQ9AXVnLVYum74
	 sVK/S6BwOewsscvLWoANv7i72W4TKL2osaMAZQDk3e4N7elWcIev3eWonk7UWLpd2BBDZ
	 pt2wc83e6Ait/qmXlJYiNKGct0TBnkyYyA2Q+gXVoi0CMXRaCI3Wjhg4Xd484Lyv4gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927985;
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
	bh=9eE0cAFk7N7Xtq/l4P8uk2e82nX/s+HtywamHzHhsPE=;
	b=JJkAQdcji4vWQS05Gb4UxsnR8tZI7otPxTfSDMAgI7pI5d9COhb4jhTCQHyySrL5nrsE
	 sfVq0qPo4tpL48JTHhmyaURhXr/yzQxpAjeULxtLK9SfHb72nlb4V9/oxN2eRpjhAieCW
	 pm78uDdRg/JcitfrwsQkB4XNEiSIG+CunkGWM4f3ofYWvZ1ZihV4BxtU/pfDOHjt4amfM
	 aaDKabl4ycJj5UD1IqCVvKaQIJuEXR07/qrsITr7BD7YCWAWiLbg5vsopRb1z/UXethhp
	 Y5A+hXB7EKTUhwblXuhwUS0bKqW3kWRlKjHMOzDgo+Is+JjVae5lRYZ75SeKFZVpC3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ivm9uMeg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.26
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011026.outbound.protection.outlook.com [52.101.57.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB274606A31A;
	Thu, 10 Dec 2026 18:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB274606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ivm9uMeg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fE9QDtlJG6FZgBvEepsYgvqnFAe32zBG7YIOcFPRD/TEHM/z+PaFyE3gm41eOakOubUSEl2IX8rDI7Sobw5P9siguVB9a3t3n2FWWY8wu1s2w1Dumi8cFmBWDQLimnV1Z3sLBRbZsUmac2Xzi45HT+LViY2WyiyDnTcWOrkNRAMjjtW5rBySOu9WIfQaWvk255XlEZSHmkrTb+/62z7ZjbnPlXrKP+57mPPIUCWyvsxS03PJjVhW611k98cQWoyOzUDn7VdfasCuLJ3ejUV+q8eOWwElyCDNBsDUk7K9v/HbQ9k2wipMmvqVO2u7eJOfrNg0JPAh3KmDCRTEcQT3JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9eE0cAFk7N7Xtq/l4P8uk2e82nX/s+HtywamHzHhsPE=;
 b=i0Mt9zUlGUWlOPIBuNC6+EMGG417K9+xhZ1TIwzE/BJN44GDmDIk132FbuGw5crdz3ayeSc5BdzyKVdccrTrcVPI8iD65zW+zezCk3+JRZewI2EH0Bx8F0KAibUBLZbkJqrnxqEa6M71RcH9adYFiV+RkAbtaI3wlWpQ1lT3u4fpGD0ob6A2XVaECD8ZWea++2cwwO6/YOktMA8uP+i5VKJK2CcMms3/ijXSXw2CsC34N+XNNo4ICTBBf84CG/wrmSbdOCzLn/FIvrqM3Nxor9rp/lC7/KKBKgo0MQDiC05Ygn805BDQC3vzQCLml+gmShzigSN023HabIU9IDu8lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9eE0cAFk7N7Xtq/l4P8uk2e82nX/s+HtywamHzHhsPE=;
 b=ivm9uMeg9w+RHb9GKHZBG0lAn53yzITyG4zKxQKizQhuPr0DwZMaErNk/xYE6K6rBLn7pIOF6Q2iKrjm/kvhaxrQP52KQolXsbacg7sOO0zb3tvAo/83qDRGnM+Wh1EDckCz/2EhgF9OfX3yjtslpmx2gjsZRafuC/GehbOnGTrzDqNVugkZMqcvF3gx1lHGXgqAqmmyb+V5COXANnkXPhHD6SjPFxdMgq1PYRZIwk6iT6fphLA+bjkCxK+cSh26Y08XeTsiVGreiEafmnJhBfFBNc6mWxIzgBTm5jAtZAlW+Ek7FzHiKDwpspQ+CPW2STgj26f6/ISbmjUTmL9vDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 by PH0PR12MB7863.namprd12.prod.outlook.com (2603:10b6:510:28b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 10 Dec
 2026 18:39:29 +0000
Received: from SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c]) by SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:39:29 +0000
Message-ID: <9a2bb8f5-693e-4339-aa2c-9db84c20617c@nvidia.com>
Date: Thu, 10 Dec 2026 20:39:26 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: TC, reject tunnel keys without a tunnel
 device
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Vlad Buslov <vladbu@nvidia.com>, Roi Dayan <roid@nvidia.com>,
 Jianbo Liu <jianbol@nvidia.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261209154503.252869-1-acassen@corp.free.fr>
Content-Language: en-US
From: Mark Bloch <mbloch@nvidia.com>
In-Reply-To: <20261209154503.252869-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To SA0PR12MB4367.namprd12.prod.outlook.com
 (2603:10b6:806:94::13)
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
X-MS-TrafficTypeDiagnostic: SA0PR12MB4367:EE_|PH0PR12MB7863:EE_
X-MS-Office365-Filtering-Correlation-Id: c151b0b8-5411-40c8-2933-08df56ecec8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|6133799003|18002099003|3023799007|261009223027099003|22082099003|10067099003|56012099006|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261021135927099003|261028144727099003|261022075727099003|261026121527099003|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	Rjgz4VN4f/2lIIdbrI+QWd6aZkA4biTfs2lUQUlgv5ijPnPMYJeAqKkkOaIL19BvwIsCuEBdLbdemq4dKITG34DETNEGY/y06ojuDMNVoki4QZwRQE60mcT+jwkgdqmSwT5ugqCajaiB9Vt68VT2/ZUuIFBJejB3G1aPAjZpxtpKmjxik43DOCL1YoxDBYuApjuwmKLm09vsytVXqKu7Z36FYuApUPL9P5G/7i4yaWbvrUuCGw5Vp97JY++8qehef5oBO6IXrSW+d8x4koi1fcssznDABgI71UiJP0/yuFNU963m6xDr4US701lXnY15AprSt56fP7R8pehPheME4eB7EDjiENqFUnfigw2YH5tTDwtg2nNXFqTbX7XazNMy8WEDRv8MLTWY5tvTqul5aPyfqatpuISgldaRkQ3Zk3zAxc3zRojgwQ3zx56KfN6q4zGI2r3mVgSbmCbsQFBrmhrNqACUKsrLKHOgb9ozJPH8OXd/JI6IEhKnBLVcaZYR/mpvYgbbrQw6gVq0P3LRIqU+pT07bA2Nf/t34yXCXadmsuFklK7yimnm612OfETGxlFzEQXTatB2bzoMsugWmx2SGuidPUpAutznfaHi6UD0L9Gz5dQm70x11MWKYxELlIy38H37oBHjldqkEUt5WvECY0CNQyKcvVAE1S8I4oDlr3YxoW4b+OkWSSDUKXqE2jkYmRiUa4M0c0pkBqSIKxFSiUGixMq/Qd9YAfxItcq7P/dFX8YPWS6bq+ARPvN7uzglem0DyO359rcLo0iT3A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR12MB4367.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(6133799003)(18002099003)(3023799007)(261009223027099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021135927099003)(261028144727099003)(261022075727099003)(261026121527099003)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TUd1R3JiKzA5WjdyaEVZNEYxQ2Z6TW9USTM0MlgrOVZiTVk3d3kxaEx4VmdI?=
 =?utf-8?B?NEs3RG14MC9MVEZTNlNmY1NLblZWR3FnYklwZnJzUjFxeUcxZlhCOXp6ZFM2?=
 =?utf-8?B?d2Z1TDZyQnlHUWVkOHFTMWlTNjFUbEs4amxudGc4bm9aSXBQcGlwbnFzeitI?=
 =?utf-8?B?TG82WDdEQzN0eGtFUFRZbTJBam9lUStYV1gyTWxSbE8zRDVONWFXdU5XOXVh?=
 =?utf-8?B?cVhQdVVYckJhc2tnc2l5bzJkTUFJby9JOGZ0L2x4SjRnWFU0dGFVWDNiM2dZ?=
 =?utf-8?B?RTFzZUdYUExJeHIzaUFta2d6TVRTSmdUNDJsVktzcnR4UGVobzBYWW9zaGJ3?=
 =?utf-8?B?RmhWbGhPdmhLNmYxaGNDRDhMVWdkMlpNQzlCckg4NjMxQmJUNUdkUHFjdDFZ?=
 =?utf-8?B?d0NrbDIySmpiVTZJNUZna0RhQjJjcDB3UVZtMlBZQWRBR1JtNDNPSkgyTHRM?=
 =?utf-8?B?WFN1OGIyc3BjRlBSeDVhTUZ4TVNka09iUXh2TmNpdVdHT0o3b2d5QlhNRk1C?=
 =?utf-8?B?b1J1VzlST0ZYcUlKM3V2SnE3eGNBSWxueGttK0M0V21jYUxmcUZ3QnlsaGFI?=
 =?utf-8?B?L2I4ZndWT0Vnai9tZ2pKUnNkdDdsbE9zVWxCTXFQb21BNUpNdTE5OHdjc29T?=
 =?utf-8?B?WkdUZmVWdmRxZnMzZHhyWWU0NWpDbGF2N0NFNkpHK0pmMjd0TzhEN0hkcmk5?=
 =?utf-8?B?d1Yzb255Y2o2V1JUc296K0taRERaUUczdW5KQWh6dGorbkVoNWVpQTFyWnVo?=
 =?utf-8?B?YWVFcVduWlN4Nll1VEFKTkpCb1FZSzlNUlFNdDJIK1UxQ1FET3ZYZHI1S21x?=
 =?utf-8?B?Y1BCcDdDSmRSa0pwUGlLMUF5NWxoMDBGSG5OdzVGaW1meWFlMVpYMmw2akU4?=
 =?utf-8?B?V0lvMnN3NGU2SUxIdGxkcCtVdzhWTGQ3WHpzWVZLdUhYNGNGT1ljeWlSQ0hW?=
 =?utf-8?B?bkhlSkV2K3NHVUxna2YycmpMT0dqSmQxZlpXRk94b2J5TVY5NXhrSVllN3pP?=
 =?utf-8?B?NGtJTnUzTW1Bc252Ti9TK0hXMjZhZ0RVQy9vaFplZ2liRXowMVBtTGlPV3JT?=
 =?utf-8?B?WjhvT3ZWUENLMnZIOU5CUlN0UFZVOWJ2WkNPZkZ5ZzF1Si92Lzg0STBZZWwz?=
 =?utf-8?B?bVU3R0V4TGJSSFhsS3I2Znk5bWF2K3lXK0lITGdLWW5IV2d4ZU9XNlVzMGxX?=
 =?utf-8?B?djNRYlZMM1FaVjBpRDNUYXZ1ZDFsbGxaOFRyNjArUStBWnVqWUE0UXhGYXQ0?=
 =?utf-8?B?WXpPV05BSDZsYzZuMm5ZUGJHcnY3b21nMGVlNkp6V3ZGUjE0L0NnRU5kUkNs?=
 =?utf-8?B?T3kwVWMrdm91VVVLMkFzVUsvVlBQb3lDYVl4dDQyV2hNMmljdmhTMndKSGkx?=
 =?utf-8?B?QkxWS3FMSnhKWE9zOVdvVFdkZzBjOHc1azhBUTNEbC8rQ2ZSWHBLcmh2NlMv?=
 =?utf-8?B?U1RMZUdBZTl2RUgrVVJGeDR6cUtqWmRiUitXNU5rdUR6QUpYdlpnMUtrOFJX?=
 =?utf-8?B?d3U3OWluTHk4TWZqUmFFRmxhWEJ5MnFHQ2R1djNva3pqSnJaQXlXV3M4TFRJ?=
 =?utf-8?B?Q05PN0MzY3VBWmtXaU5RWHVjWEd3a2pvMm8rbW90U2p5S0g3NnAvSDZsNlFM?=
 =?utf-8?B?djBoYlBoRk1PQzdZK3NsWnUwTitkOTB3TmtuS0YwaDVHRE42cXlBSXBIeWkv?=
 =?utf-8?B?SnNOenlnS2hCRXNBK1IvQWh2L0FNbmZaVDlLTVh3Zkc2eU9GNVZJVk81ano4?=
 =?utf-8?B?Nm1VRml1dzBlNmZ4MGFaODlJOUhGaVBybzRhVFNyeHBLYjNnTkFQTitMVWQx?=
 =?utf-8?B?ZVZrOFJqWFZ2T2hrajQzTklWY3d1RWhxdnlkeVhBUzRwbmxDQkRRdE0wbzZs?=
 =?utf-8?B?UVlna0gzV0d2QU1RUVZIaGcyV29rQmJqUG8rTndDQVVPMU5qZ2duYTFDaEdy?=
 =?utf-8?B?ME1xVzBhQ0ovMmM4TjJTY2FmcjVCWCtWakgrQnNJOHBhQ3NMTU0xdFBleWpO?=
 =?utf-8?B?Tk5QUVhmRkxZOFZZUVVkYXl4TUJZbGRHazMra0hUVnJvVTVMSW1EOFdRdWY5?=
 =?utf-8?B?NHhONUdaMnNtOUsvMzlwNVNkcThRV3NkM3BwUE9BemtraGNGWThORXgvd0No?=
 =?utf-8?B?bWZ0Szh1TVl6N1pTSkpQR1VFY09uZkpUY1BzR000Z0NNSUQyc3ErU2hoblFk?=
 =?utf-8?B?c1JmdTBMNlZoTjdmMTJPdmEzZjNsejhRWlRpTk9GVG1Sb2U3YnFuc0s4QkdI?=
 =?utf-8?B?KzZhaEs1SWJOK1pVeTlJN0djWWZQcWRwRDJOZnpaWXFFOVlUemdqSzdwY1hz?=
 =?utf-8?B?Rkh5T2g3Nkx5N0pBd2U0Mk85N2xrTTkyQmYwZmxIYXZicmw4Y2JOdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c151b0b8-5411-40c8-2933-08df56ecec8f
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB4367.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:39:29.2829
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WIfO+/EciXT3dhsZoJqli5WOiY97oQ34kOlh5Z8O0M1IRxezvMBEYhOTe3+sh66+Wv6CEn/n1FOuM6zfOgap+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB7863



On 09/12/2026 17:44, Alexandre Cassen wrote:
> The list of supported keys accepts the tunnel ones but only tunnel devices
> parse them. On any other device these keys are silently dropped from the
> match. Following rule is offloaded as a match on all IPv4 traffic:
> 
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>       enc_key_id 5 action drop
> 
> Commit 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector
> keys for tunnels") stopped parsing these keys on other devices. Reject
> them there, for NIC and eswitch flows.
> 
> Triggered during code development while preparing a generalized version of
> earlier GTP-U work [1]. Reproduced on ConnectX-7 with firmware 28.48.1000
> without kernel changes in NIC mode and on the uplink representor in
> switchdev mode. With this patch the rule is refused in both modes and rules
> on VXLAN and gretap devices stay offloaded. Not tested against kernel
> selftests because none offloads tunnel keys on a physical port.
> 
> Fixes: 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector keys for tunnels")
> Link: https://github.com/acassen/research/tree/main/UPF-flow-steering [1]
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 142cccba907e..453e3cc728cc 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -2771,6 +2771,17 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>  		err = mlx5e_tc_verify_tunnel_ecn(priv, f, &match_inner_ecn);
>  		if (err)
>  			return err;
> +	} else if (dissector->used_keys &
> +		   (BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) |
> +		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) |
> +		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) |
> +		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS) |
> +		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) |
> +		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) |
> +		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS))) {

nit: the same seven keys are already listed in the supported keys check
at the top of this function. Maybe define one mask for the tunnel keys
and use it in both places, so the two lists can't go out of sync. If
they do, we end up with the same issue you are fixing here.

Reviewed-by: Mark Bloch <mbloch@nvidia.com>

If you do send v2 with the suggest fix, feel free to add
my Reviewed-by.

Mark

> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Tunnel keys are only supported on tunnel devices");
> +		return -EOPNOTSUPP;
>  	}
>  
>  	err = mlx5e_flower_parse_meta(filter_dev, f);

