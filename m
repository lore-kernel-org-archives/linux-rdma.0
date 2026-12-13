Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797148300;
	b=DwGLqWlAslOk3TQF0S2H5lmJvKTwlgN7CNJ3ci27mj1rmuWRTdfOxygz10dF9/gQA2zS
	 Jox2F8VxQH4DjcXXZgk9Ymj5JWT2ifurCiTpZcZ3/eXQ3RfmCch/wmQwdSrjDr3eUEYLf
	 I6l7s+W+3/JOLkQfSomtKceCIOfF1Zo1WzzrUzta0/aCDMEd/6ebUQbngGHUvMg2d1n84
	 y1JpgFfa5I0MyX82sFJ7xqo8qHvSCL7o5RjABv8SHb2O6qD1yytv73Cn40W9+AhBbK6Cz
	 3u7T5+WXbwWFVgnM8qnNC9N6g7yV5jXzfplm8FSEp0J9Tdsk8gJbLgwnHDT1F9JDjsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148300;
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
	bh=IoOgo7yDRT/e9Nm+2o8bqMYfHy9RYEYE5nrIQkSIQH4=;
	b=U+Dhj+TzbBIZv4bi/V/ms7WpVBBFA37zG2BKFPm91g0Cdap0YG5/cPn1FEjxPsYx6WYc
	 65WOD93TTUGwlU5W4JHle5NjKqiQIXZUAhk544el/LQ0/XToCDN39gY3fJtjokQf/ouEa
	 DB8kzubNUxlxSzQ2+rTtT+vsnOO32MYpRDbzdwklxviK3Rmp2ovS27andcWkP1gcXY8yW
	 nxhX8r29wMdjEaThxEa73ylnsSXrbHMH6/FgZE2fv8Znv/1zdpQB4T4wBvll1Do/hpx7N
	 J94tLOBMRKrK5bZXbK+xVm4lq9vT60MnbW9vKnWSsey4vfFp8eoqUtGSwvNSNGXw6iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CblOMRHB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.12
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012012.outbound.protection.outlook.com [52.101.43.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5EF606A327;
	Sun, 13 Dec 2026 07:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5EF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CblOMRHB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YoLQ7he5xe+18FrcfudrfwyG6HaJ39FbxG0LySVSHHlNDtZh7Kzmb5XDBDFn6edJbuob7JPepiObON4IvVjhfhSYie/RPWw6AQXz0WmC23UOFaitzhOtrsH3gHVPadTycnFzfaILNv951qC+Ad9pliNCHXsW0Zu9Qpb5VPIAuGVbqUo4ui45DxnbZVILDvwdA27r9VaYkhYE0d6Suo12lMw1abzLCanKuAgZURUpwSM4WoLod5Gcygusc5glhgG0uGHb+2f1Chun/TB8EZGzaytxcutSuWzvThGEtotAhHCZcF7nvIUdb+rU3erLQtVHG8LPFHPOrQs9vQCMB4I6Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IoOgo7yDRT/e9Nm+2o8bqMYfHy9RYEYE5nrIQkSIQH4=;
 b=xtEBt2U81JkM1MJGaDsQJK5QNUePs2G9OH7ymcprQbiOeHCHKtcvVhWAWWxK56KtT+h61ckxRRB/ctxwwWocz6mpCFDeoD1sVzPL2bUVJtpMAF9QrfHsIPcreSky2mAy0YgMqWIZjFecinsYr//qnB2eh9qzqJ9ADXD9Yj7QvgriaxaH/GDc+SZwbSU9tHku5N9uUXAnuW1HoDW7M9pjnLBlGPsLwRJi7n73QD+TK8lsiXSMlXW1aw1Wuz2TFEXPvG3yir+0qyGfVPX7Vb9NiZ7842XR14YBdWx3GQ0D79T8W8ZrdzjNkVA2jIyGaYYKHoKPD6kvOPMpoJH+3ZlVAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IoOgo7yDRT/e9Nm+2o8bqMYfHy9RYEYE5nrIQkSIQH4=;
 b=CblOMRHBzSq/N/Ks5x/tOTJA1+ArFcmzscnrl7bWx4cvSFNLyuK9Q38UgQoN3DMjY9iL3jLGKxwxP2ewBt09s3mQx3v5Ck1/Z8RMRlIwHH9eY2j46URStSE2IXAYnqd6Q/NJJ/I6rsePnPcFhYFNjOOgZqMc96w0hHCv2/1EHEbwLoDZFGC9+Cxtrf4iwlg48zoyZ017hokvZgw2XVtnJbjsV3J7S/GMxhhK2oeD8rDtYV1c7JhUuHuKp1HwGmJ4erS4TKaqj7gHdU58J68Wd96PUhOuY6/QsYxFqr1ICYipkdYq2iUfmDA1Z2z2r863AZmVz2nw8cWUHOk018EV5Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 by IA1PR12MB6138.namprd12.prod.outlook.com (2603:10b6:208:3ea::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 07:51:36 +0000
Received: from SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c]) by SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c%6]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 07:51:36 +0000
Message-ID: <b0273a19-5551-4972-83cd-a8b771c14d6c@nvidia.com>
Date: Sun, 13 Dec 2026 09:51:31 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net/mlx5e: TC, reject tunnel keys without a tunnel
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
References: <20261211071934.1730398-1-acassen@corp.free.fr>
Content-Language: en-US
From: Mark Bloch <mbloch@nvidia.com>
In-Reply-To: <20261211071934.1730398-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To SA0PR12MB4367.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA0PR12MB4367:EE_|IA1PR12MB6138:EE_
X-MS-Office365-Filtering-Correlation-Id: a72a28f2-8675-457e-82d7-08df58ede9d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261021135927099003|261102123227099003|261028144727099003|261021123027099003|6133799003|56012099006|11063799006|3023799007|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	2X2bLubDCfTO5kt5vRflfCdh5S5IpBlEmZ16nbkgjj/IoyaR/YZy6O40XkPvc/ylL/UW8Vapc4QA+j3JdqIwzYFTrEmMdRAQQFCvmKLh3jCpbZUgh70JUHQPE3ee2cJgwL2rP5OyWuWUHqXRMmPmyaScJlMQWam0YOiuwU60VLU1CYDUzhBeWp3HX1b2HH8DeAmoF272p5LWnlhzuRapjx9xMpyZ37Vqk8Ij/DFLDy/vzzlypnpb7xzRbGF2dfiy4xYHAIwgPPQbHxSADXwn4KnxdoG9qmyOgZXiOYkbvVgWS4lxffqCYMBObNCcu2TkHyiEytozWDNThgQUUoraXkLF9zxBNQoTp3XR/yjIBEFD0aB/YfVZycKK24j0Cb2eCu3nBZBdw2MQxfuVkRdvnIf6aoPyPsKhGwT6fR98YwLw+XUBtJe6uypCU9GCOY7AzpVJ5Xd0nzPkM8H1mrWu8Yqe4Oy2QmmfkKfF51TqnH/tJKRpBIiiTMCG6c7QOaZZ3LIz3sNgH+c8p8M2GlmayVeFdHcn8odE9/3XhEbOL+6BH03qkeDHZKHZj8Tq6BjbI0jer+X/IpQIqbkUMiDp6qhTc+nmSHWQ9WocpHTu6AviJNHjTM0tGL8ZjeSX6F06mb5UKa6klT9Hw9+TQL7PU3KKNBjXEUEDe4E/JqKN5CFk2JM12Hdd3sxp51u44eFqecjjB7OncDW/f1yPAnI4BeaYXEe1/IqhghmiSYHk6d1nQZIOi9SK1pn6YTATInmdZziuVaC212yVCJ4jx+f73w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR12MB4367.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021135927099003)(261102123227099003)(261028144727099003)(261021123027099003)(6133799003)(56012099006)(11063799006)(3023799007)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWRDTzc5VDVLYTdOR2xvRitXOXEvOVBKZW5ibVVPUTY1eVJjUEt6bjZsS0dw?=
 =?utf-8?B?Tm5uYnM0enNJOHRqbGQ3RDlmNGJqNkF3cDZRa2M5d1ltbXpHQmVVOS81Z1Ev?=
 =?utf-8?B?TytpdTdTbi9BblYramJxNHZJM0thZDZlWkJ0MmZVR0lobkp1aUF3dG5ZR0Ns?=
 =?utf-8?B?VjZsSjczRjhQcVE4K09mZ2lSejc4eFZCZDMyTUdNSDYvYjdiUHZmVEVIMWdY?=
 =?utf-8?B?aUE4RmZlRjg3Ujd1TG1wT3JiMTZVTDg2V3ZoWStoSG9ST2tWTzNIWFRlNk1X?=
 =?utf-8?B?UVE0dDNmZCtpKyt2SFpMb2NPRDVpbmtJM0szNnlHaFp4emh4STZiVWc0VUl1?=
 =?utf-8?B?TmRVWHZ5SkUrOS9NZTZHQVRzQmRJUlNxa1h2QmdRWDJZUklRb3pka1NNamFD?=
 =?utf-8?B?S0NDb3dRQ3JUQW80V203ekF0NzhuN1JBQ0JyR1RrUnFyZThpdFBucWdxZkZN?=
 =?utf-8?B?Z21OTmR0K3l6NXExMjNSQy83TUw5SUk5UjlmSWhDNVFsVW1maHFNQjEwVTBF?=
 =?utf-8?B?cG1CbmhmSHNJRThERU9jOWQycG9pTlRHdmpYWnhPT045WUp6UlRxOERJOVpp?=
 =?utf-8?B?bXpDSWxxeHVmWHlpV2FPRmdsaUJFQ3M5MG0rc1hUaktqem5HWEJ6blp6a3JB?=
 =?utf-8?B?ajJBOEswc0NXZFg5cFdqWENiYVZCaFl6d0M2ZVZvS1pYem9JTTByVHgzdkxV?=
 =?utf-8?B?VnhmK0RlWXgzNVR6ZmdZNDE4UXlmZXF3M1hhSzlTc0VsSERFR0hyN3M5NGcz?=
 =?utf-8?B?VFlPbFkxZUozbGNQS0pTL0prNC8zU2I4eEpHMzhwQUwwd1RvcnpOZFV1ZDRa?=
 =?utf-8?B?OEc0N09iZGdYblA1TnY1UUZNbXByWXBRN2ZvdXM1VjNabTYwOElaa3FXQXJq?=
 =?utf-8?B?by9MNmNDL3pTZnE4a2FWYmErbEtWUTBJNVprL1dOZ0tRUS9LVDF4SERselFP?=
 =?utf-8?B?WWhYTUo4WGdydldEVEhOb0JINGVmVXB1QkxmbU5aNDVFVitUVmVPMXVnR20z?=
 =?utf-8?B?UkJhZjBacjJHdHpsMXRQbUUzQUp5K3lORkIwc2hCSkpKYm14NHY5OFR6cyta?=
 =?utf-8?B?UnI4eEliZVlRaEg1aE9lWk11VUpSRUJvY3lXM08rVlRYcmNuaUYyTE5SUHpP?=
 =?utf-8?B?ZTdGcW5XVW5RaGhnTE1aRm5TS3JKYk8xZ1FobjlQZ2lzcGd3VjVzcGtkQ0tM?=
 =?utf-8?B?QTVmWStOb3lTV2V2NzRlWkNQM2J3ZzVORjVyaWI3b0YxRXkwK3JVc2owOEZa?=
 =?utf-8?B?SC9KTDBYc3RoeitubDYyd1JIVC8yZzZsTm9laTVpY015cVloZ28yZSszcmIx?=
 =?utf-8?B?NjFFVEVBRkpqT0pYU1FXT0V4eHV4ejBiRkRHdUg1cUxKeFJoaW9WWnRuNTNp?=
 =?utf-8?B?SW5YckpYS29CdE44ODR4dFdxamdKRGJjdUpvTllRR05DellmME8xejBWc0Jt?=
 =?utf-8?B?YVdpUFREa3VSTTBTZlFDVGJxZlUrbDRRMnQyRUpMTDY4ZnhDbGhoRm1BT3hW?=
 =?utf-8?B?UHlyUU1xaEtaMzZUSHZhQzQwNUtUSTRnVU1JVWE5NFBkblo2WGJCSW05T2ZD?=
 =?utf-8?B?VEQ2RFNyQkxnRmVGa2hkUm00dUROL3V0R3IwSUQ4MjMrazhaaEFYbnFnNktV?=
 =?utf-8?B?MGFiMHBSdkxKMk9wYnJmNkdnSTBLWHhUUkxHaUVTZFRMYWdVRWJaRllBVnVu?=
 =?utf-8?B?aVRsck5iSW5zNVhEQWc4WHhITUJRb3BDSzJXb1F6SjVibGU0QXpoS3YvUzlv?=
 =?utf-8?B?aUhSNVlJWG5DYnVNdVFHcDM3OWI4dEh2dHlCbWFxT29VWDdDSyt4OVBPMEs0?=
 =?utf-8?B?aUg1T05XQkVJbUQrQ2tEL1ZCU3VrMndYSXFlV3Q3ZERCR2p1aXh4YTJEdkZS?=
 =?utf-8?B?NGhJSWF0MGs1d2IwNVkrT1prRE5aajJ6MnJWQlFDNHUwbkw3UHluVXpDKysr?=
 =?utf-8?B?VU9iL2Jsd3JXb1poME14Qk1GVTlLRXlLM3lIS24weWQ5MzJwV1RWOHN0WjIr?=
 =?utf-8?B?bW1ScXZLMnpQQnRiUHM3YUttMUFGL0pVdzk5dzFPRkN0ZzZGTGpKMUFwNEZa?=
 =?utf-8?B?QVowQkxLQW1aazN0VGFiZUlRcW13K3c0MS9LVHlrSUNRWWhvK0dXd2VzVzEr?=
 =?utf-8?B?Q1NuUHhyeDkrRFlxU0ZwSEZzaUVUbDNZc0JSbTdMWG8yeUttVVNEZmtyMzA4?=
 =?utf-8?B?Sjk3WnljTU16d21HWUpCNk0xQ0RGRHdaNFNYLzVORlgyK3lXejl2ZERTYXVt?=
 =?utf-8?B?bzQvOXo0OFpENmI3Uy9OK2g0dmlTVE5memtET1RENjNVL0ZPUVFEZXhDbVVq?=
 =?utf-8?B?STljVHlnLzBxbENSa2RCN1B2U255Rm9UUDlMY3poVGh3TEN4a2xMQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a72a28f2-8675-457e-82d7-08df58ede9d1
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB4367.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 07:51:36.4631
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cHYDbKgnKxd6+WNWF5XPtExzxyRnY0AFQxs5I/ZtSZnRFNdX2geM4QSuFoBoNbLFu6FQt5CdAr/Eb+HLVyjMog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6138



On 11/12/2026 9:19, Alexandre Cassen wrote:
> The list of supported keys accepts the tunnel ones but only tunnel devices
> parse them. On any other device these keys are silently dropped from the
> match. Following rule is offloaded as a match on all IPv4 traffic:
> 
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>       enc_key_id 5 action drop
> 
> Commit 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector
> keys for tunnels") stopped parsing these keys on other devices. Reject
> them there, for NIC and eswitch flows. Both checks take the tunnel keys
> from one mask and can't go out of sync.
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
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>

Thank you,

Reviewed-by: Mark Bloch <mbloch@nvidia.com>

Mark

> ---
> v2:
> - Share one mask of the tunnel keys between the supported key check and
>   the new check, as Mark suggested.
> 
> v1: https://lore.kernel.org/netdev/20261209154503.252869-1-acassen@corp.free.fr/
> 
>  .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 20 ++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 142cccba907e..01a5d2478bcd 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -2690,6 +2690,14 @@ static bool skip_key_basic(struct net_device *filter_dev,
>  	return false;
>  }
>  
> +#define MLX5E_TC_TUNNEL_KEYS (BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS))
> +
>  static int __parse_cls_flower(struct mlx5e_priv *priv,
>  			      struct mlx5e_tc_flow *flow,
>  			      struct mlx5_flow_spec *spec,
> @@ -2732,16 +2740,10 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV4_ADDRS) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV6_ADDRS) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_PORTS) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS)	|
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) |
> +	      MLX5E_TC_TUNNEL_KEYS |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_TCP) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_IP)  |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_CT) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_ICMP) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_MPLS))) {
>  		NL_SET_ERR_MSG_MOD(extack, "Unsupported key");
> @@ -2771,6 +2773,10 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>  		err = mlx5e_tc_verify_tunnel_ecn(priv, f, &match_inner_ecn);
>  		if (err)
>  			return err;
> +	} else if (dissector->used_keys & MLX5E_TC_TUNNEL_KEYS) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Tunnel keys are only supported on tunnel devices");
> +		return -EOPNOTSUPP;
>  	}
>  
>  	err = mlx5e_flower_parse_meta(filter_dev, f);

