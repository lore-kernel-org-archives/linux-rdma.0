Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329378;
	b=R3gsv+0Q0aE956bnaHwCpyupPP59tY80n8QdgiBZokXV7roGBnpLEao/jTrLJPNa5tsB
	 LTnRynmm9VYIVRYBQRtC8iekt+TTL02C7DRTsNZwWs4o8qEMv0pXlRmsPIczJ6jsIuw5r
	 z5vA6apQkmvi1CbsCjrUNq5Y1lsRw1eiyvoBdZ9rtxVSg6XIlqwptV6UMgqTRnXwSiSN8
	 w7XQaUMty8KwAHsHMaxSoQ/Z7l5Fqri8adaFrUtQECMx1c3XvpNcQ1rCBXP9g2QiPke5t
	 kpA3dRrD0nGZ+5wRUyh8KMWkGkrB39sBZE741GGRvZ3P6kP/S1jxNcBXDV/3J+jjezg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329378;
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
	bh=A3LrH/HUGBIBMxU6pfnt8JPH8flA383hQXbMJgSG7hU=;
	b=20Wc5SuhwwcjW+TZE+5D2cIbkEpc6clqKvhHSYFPvQFfMRzTLgAUEiWI0fRCh+7S2e15
	 5G45GxbevzMSLZEvwjz7kEtkapgMPrZqaSeiw7h/YLKqpMDO5+oz1mYyXL6yLBg1qgs6J
	 mQW5+1fEonef+X3mQxMVO1D4aJ3DeEXF5fUhtEiU3OdtA4BRqU0/aSy8l6nQruVMTzozO
	 LCBwK4QMyKwVVrPwoGnuIWw7XhFSqc3SMNFv85+I+oCSjeP+RiUmvaYbJvwJQ1w9bitVD
	 OrIudgqQcv+vAXfyAqkwUASoLRZQ1VZ0v5CgajREJIFP0hsSdMlmtt/odJVbei/Km5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BS+sb9sL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.65
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013065.outbound.protection.outlook.com [40.93.201.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E8B606A31D;
	Tue, 15 Dec 2026 10:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BS+sb9sL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ukPVJBfea6p7gd0rKZeCT/P/XGI0MGE1FdqZxpzeLuKsZ+M7ppvlOqQR+PRzStEDsOZxXApJgWuThTJzdxPNGIQFWbygrfRgsb6mIxdVX8Y4b8az6y+l99sYMChwsbK70uJ98DN9JobJyTFWnLX33GGf2bk6pKp/obMvVNUH5gaAZ2k/Oz8N6LMiQrRM/S1pEszYNTSl1xs7WpSZjq3ZsjppP3ACUQCylaXhCste0oiIrIodd5YeHo5lEoMFBxbN5yIBboAx4ln7RD0TTtVca6BCwinuFft+JTP+2+37x9kVV4ExI1I3jTt0VassoX6Dd138Comurej1B1fnV9qpMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A3LrH/HUGBIBMxU6pfnt8JPH8flA383hQXbMJgSG7hU=;
 b=n3gstJR3rKgOgr/oi9UZsyQJkJZKJvXRXYU5nY2ko6M4SIAuOVy9tSoW4aKAK1SiDA4jgbbHMZXOa/yUF0zYUO4dVxYibKvtZbMsO14fcBBx0j+/mzVuChiAyZs619bqR4fFftXxHeWNOWPKXJJi3HR715INjgtiiaLBu3jTYEvbIZHVP4o7brFUGbNmDIcgH6lKOV6TdO/8nXDasJWz8w7smp03PqE4Dut64KSdT/UNrkbSNPaQ21xvHIdycCq8Cg99/AZ1huMupDvwze0jZT93TUXFVvcuWhqp6RuLIuuDJrpHMR5pqpLW0A9BK3QFyNScpFg7d4f3G9r+DcINaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A3LrH/HUGBIBMxU6pfnt8JPH8flA383hQXbMJgSG7hU=;
 b=BS+sb9sLO34rtGjKvJAlJg6E7ZfrO3zApgPlwArzgpjBMdOLxGmSYkWREg2Vkmc8delzhCT82j9oEH1Dlc6rMlIvvrbZoNtix44z9R3btYS8Ll4mHUi7t2/m1QhR/i5p9a7zwTNtDkAmC1vbUVU0CdxYfDyQ5twXwQ9Cu+fSl7922yBMocOxR3jyINS/rAbuj2imoYM5bTKYtfL29s2CWsXHcuPfqqGxB7PrVVuvlKPSrgoHMGy/ABht5o/xjBGJq+JdzUrcVvkLpBhVFY/ZXo7SSmEkdEWlYhagFYoYgOzJE+sIbYc9ojXSuPda5ylaYR8ax3KAMU1keiXApdBGqg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by IA4PR12MB456107.namprd12.prod.outlook.com
 (2603:10b6:207:128::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:09:32 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 10:09:32 +0000
Message-ID: <86a9a301-4c3f-46c5-b381-27374aa3b519@nvidia.com>
Date: Tue, 15 Dec 2026 11:09:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/3] net/mlx5e: IPoIB, add the PKEY child underlay QPN
 rule after opening channels
To: Etienne AUJAMES <eaujames@ddn.com>, Tariq Toukan <tariqt@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Mark Bloch <mbloch@nvidia.com>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 Feng Liu <feliu@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 COURRIER Guillaume <guillaume.courrier@cea.fr>,
 Jean-Francois LASSIGNARDIE <jean-francois.lassignardie@bull.com>
References: <axxVgU1P0CoosPAr@eaujamesFR0130>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <axxVgU1P0CoosPAr@eaujamesFR0130>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0443.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::17) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|IA4PR12MB456107:EE_
X-MS-Office365-Filtering-Correlation-Id: a76bd650-6b64-4d45-5114-08df5a93834c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|56012099006|11063799006|22082099003|18002099003|261026140227099003|261102123227099003|261009223027099003|261026121527099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E6Be9BjLjGpfGn21K9oKnKQDThNhy3AQJcN4W2JWTdEMI8m15V8OY/EuUL9K2dWPLMybRkqHwm2I2RjEjvyoFCZy3IsPR1FHZpOM9AtLeGjYNYITUb0Tt0DdoXZhqOGs6MHPQrnVtq1eb/Hytzbi0gOOJXuI0TZLLgVJ78wWpCTC49bUkfjHbMYv+grdbv6GotbsSuilEbEK+W7ZOKgaekZVqgdq3qsgvy7uFJkB+Cxz+eG8nqdSfbRoQVCqqd5i5fv1VaVxSWPE4i5Y9R4IXAIwW/1FB8FbtT7osxdfHUvVwwVrkRdOzx6whCdMIVUGmA4oI5Idg2twgbeobOfwMRYrtWzqrxTr3ZeOzwrgLXOAL3O/81yQHR5xGj9jxN3yM8d6uUsPItO9rJS5CTt+XsUCJj9by3TEMIwl4KCuupxkYW1yvaTOZ6qSPOLrvI3eNE2ne8C776dSCn1e21WZx56qVuzAsOcOCyigcP+z5smRjM279bjlUvgqtZ9LHZwcRDpuxEm0y598N60F+WUBE++jKPQCDQkJfHi579Ck/3iuM9CXm7MpOT9njttNPR/mdPvOt61NQ4iobeBo1/9VP4EMyvobwU3TWGahdggu0QlfG+c13pcNkAl6loSYAcwM6gN10C4ccfAnavOAEoxYuAdswyasbAGjqZx5KmbIl+8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261009223027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R285VW1ZODRKbllsVDlaYTNFMUpzcUFOTDZwNjlkcHdSLzRKWUpMRnBiK01T?=
 =?utf-8?B?SC9SV1g5NUZGMm5rYVNlQkZGUjRONTFuVkgyUE1PckFQS2p1NGRMWkpaN1l3?=
 =?utf-8?B?VlRMU1FTVngvQVJObnR1T1paSzAwMHlZOTA4eTBUSDVLNXUyNncvdlhpVTg4?=
 =?utf-8?B?LzduWUw2Sk41dU1jaXFBK0M3TFNwQXR1NXVCUDZ0U3VvVCt0UHBYUFcwOEp6?=
 =?utf-8?B?OW5iZVRhemJ4aEF6RWgyVElDYXkrQjFEenNhRVFtQlBZOE1BOW5EYUd3YzJD?=
 =?utf-8?B?ZmJZOTVtNFpDb1crSkgwTkZTTFhGcFFSQlNZdzlVcnJTcDVTdlFjNWttV21R?=
 =?utf-8?B?cGI4aHFpaUZiNEV1dmtXNm8wdVhRMUJIcm54eHFmVG9RSHkwRGdBWURubGVn?=
 =?utf-8?B?M2Evb21NU1BqaHorWVRnTWY0a0Ftank2WC9QUFkwalp4OG4yNngvZGVHRmRx?=
 =?utf-8?B?MXh2STZnNVNsSkdpSW5CNUFmUzR6UHpBQmZWWlhOZFNjejlkWDlaOWUrQWNq?=
 =?utf-8?B?TnY3ZDNVZFdxb3BEU3F6QXRBelFPQjlOTTNMci9ibThWK3RNdHdzYldoNFZ5?=
 =?utf-8?B?T3h2b3FvelNJdU9CdkZsQWVwaU4zTk95dHI1cWpFUGp5dUh5Nk1vTi9TMk90?=
 =?utf-8?B?Vm5Va1g4UmM2NmNHcDlwMjFITTAxU3dGaC9hdjlkcU5UcENkSElPbHlrM0pq?=
 =?utf-8?B?U00veThwblFyVlZuZlc5dnRrVjF1VlFLa1ZqQTN4eFppNXNpazYwcnRHTTlZ?=
 =?utf-8?B?SFlicFdIeVB2azhWdDBnUytqQlBUY0FCZU1DaFY3TmNia0lwSDl0WFNmVm95?=
 =?utf-8?B?Sm43MHI5L1B0dGlFWW5zUytHZ28ybSsvc2dUZG9SdHBLR3BLZzUzUUVIbUNO?=
 =?utf-8?B?K28xbkdxQlhRZldKK2o5d0JZNGFTYnZSaGpwNnFNeE5ZYVhiM0htb2JVS3Jy?=
 =?utf-8?B?VFYyWUJJa0xaaEZzbkU4czVnOXIxVDFtQm5hbzJLb1BaUURITmlEVnhIZ3Bw?=
 =?utf-8?B?d1l1aUxwU2Q3V01PRHhZc3hmRHlaRkpLNGJuNWhLNXNCYW9WcmJLTUZHaldh?=
 =?utf-8?B?R29QZUZyWExObXRLNW8ya3hhSCtya1dXUHU1Q0ExVGo0aXlMVzhueG9OQkhi?=
 =?utf-8?B?MGcybGJTT1VidUR2QnpWQ0hTaC9iTE5oM3YxelB0eGZ4dTRseEgwUlk0dnpj?=
 =?utf-8?B?RjlOa01YRjZiemRMejhlUnlnT21zZTExRTk5RzNSN2l4aExYSmhaR3lTazIz?=
 =?utf-8?B?OXZzSStSQWhMMHppWGFoNDFId25DWERnT2xmZk1jdmZrd0h3THh1Wmp5aldM?=
 =?utf-8?B?bmhQWTVzY0pmODZKVGxOdTMxTFBFMDNoQUZyTXJwbldBYVFESllPUU5JcXpv?=
 =?utf-8?B?VTR1Y1VzWjBPaDhlZnJCcVBzNllJeDJmTElyWGUydkFxTTRWRGlWL0N2VFJl?=
 =?utf-8?B?TG9aQjdpR2xZVDk0YW41NUFxK3Z3d05Fb0NqVE0zTlMzMUR0UDNCc0xpbHdE?=
 =?utf-8?B?bTFXanZLVkNCckh0aWE1NHVoMi92Q012MTcySVpXL1ZyaitNMUNRakNpTkJZ?=
 =?utf-8?B?dCtpczBPUjVJeTM2VzFVR1Fob053NmhHUGJqSG9wUGk3NFp6ZWwxRGNVTUNI?=
 =?utf-8?B?aEh4b05lYUE3Z2ZncENscXR2Nnh4SUhldC8xQWpKcjcvRXNkNi9UY2ZVdkEw?=
 =?utf-8?B?eEFrOU1yVng5ZGo2eE82K0s2OTBmVS8xbllNdWwwNzRCb0hVUnowQm42Vkps?=
 =?utf-8?B?OFB1QWxaaWlOWDZ5WjBjS0ZGaVE3cUNKMzdESG93L2sza3I3V2x4aURNS0o4?=
 =?utf-8?B?cXBRWDFOcUZXV0M2bkhPeTQvWlM5bm5xZGUyRXd6elVlL2E5ZlAxVVJlWmRu?=
 =?utf-8?B?bmdKN1RkemNETTlNOVBUektob01Hb0o2TFZOeExObHExVzdBN0Z6V3BjUm11?=
 =?utf-8?B?RHVKRm9kWjdZRVgwZEJjT2t1Q1pwTmpqbVNWbXdCRytVMm9Pb3ZZcjByYVlL?=
 =?utf-8?B?UEMyMXdFdDBRb3dCQzRzRU1ndGV5NjgyTHZwdmJSRWlBRGpDbDdtK243MEZz?=
 =?utf-8?B?NFo0eHpra3M2b1FiSUppOHpJWHdOZHZXUFFsdkl2VWlnZ0I4OEdCMmxKTUdE?=
 =?utf-8?B?VDVPUEtrZi9maUJ4U2VTRmcvUlpNSWVUQTJsUjlGYW5CSkdJa25KM08vYjkr?=
 =?utf-8?B?K054b1ZueE9Bc1V2ZEVhREZ6cGdQMXNpTmZxdjczTlYxcktqMWZQSU4yTFcy?=
 =?utf-8?B?VUpPMGw0K3JLNk40bFJ6eUthVG9GalVBeldFMUdKQ2dMbWxFTFN0UDBMTTlW?=
 =?utf-8?B?QVg4SXdXdDhFaVdtOXRFZ0NsMTdQT24zMjNIK0N5Rml5Smo2OXh4UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a76bd650-6b64-4d45-5114-08df5a93834c
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:09:32.0411
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6rk12Ta6ymTfsXK/haksFanftQlhZ8qqR98Dg26Zaa+bQr0NFuUXOboqqLlJIeIXLhgWRz3zit5NbpQ8YKCi+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB456107

On 11.12.26 20:56, Etienne AUJAMES wrote:
> mlx5i_complete_rx_cqe() indexes the child PKEY priv's channel_stats[]
> with the parent's rq->ix. Those entries are allocated lazily by
> mlx5e_open_channels(), called from mlx5i_pkey_open(). But the underlay
> QPN steering rule was added before that, so the parent's NAPI could
> receive packets for the child while its channel_stats[] were still NULL
> and crash.
> 
> Seen in production with MOFED 24.10:
> 
>  PID: 0  CPU: 42   COMMAND: "swapper/42"
>   #7 page_fault+30
>      [exception RIP: mlx5i_handle_rx_cqe+308]
>   #8 mlx5e_poll_rx_cq+154  [mlx5_core]
>   #9 mlx5e_napi_poll+240  [mlx5_core]
>  ...
> 
>  PID: 4970 CPU: 49   COMMAND: "ip"
>   #4 cmd_exec+2460  [mlx5_core]
>   #8 mlx5_core_modify_cq_moderation+107  [mlx5_core]
>   #9 mlx5e_open_cq+249  [mlx5_core]
>  #10 mlx5e_open_channels+1437  [mlx5_core]
>  #11 mlx5i_pkey_open+157  [mlx5_core]
>  #12 ipoib_ib_dev_open+102  [ib_ipoib]
>  ...
> 
> Add the rule only once the channels are open and activated, and unwind
> it accordingly on error.
> 
> Fixes: b5e23931c45a ("net/mlx5e: IPoIB, Fix child PKEY interface stats on rx path")
> Signed-off-by: Etienne AUJAMES <eaujames@ddn.com>
> ---
Thanks for the new series. It looks good now code-wise. But it should be
sent properly: it doesn't show up as a thread. Did you use `git send-email` ?

While you are at it, please add a cover letter.

Thanks,
Dragos
