Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841856;
	b=1qycUyAliARS3zOHUKvBzgsUiflogPZD4O10X1dQUaIcv+A28FginybsPXmzzRcu82Jb
	 rTq8VBuA4y+4mljD8r2jqTb3CnYD03UC01+dgxlnRWlOzQyWFDLykWSuDc0ULSDXmyxeK
	 7AY9wF5zJ8RDo7vgcI6HFUXe10Nq4PX36oliNycmzq0Nf3w7Yj2dEVMLJjWo4eiDKtray
	 D/0q5YxFUQ3+NndLrAvFK9fqWZoODyrOwGSqE50x2SELpFAd3Rvg48EN6kUssfVIXAGwm
	 6CsPQ3KgTBkmsrk63XYoDQL1fqxyF1u7vOi2pZEhK8oDD8Xmk1pIZd6Ql8/VRjPe0pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841856;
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
	bh=RM5egJR7UebZkJ2yIIL+OLKgR9Z03u7H05CF4v4yyUw=;
	b=XGkxtIaLvqlFbQ+K5KSwlvhpFzOGFpU6xDS4ub+hhgs+a4EYWQYxHY33bjbjnOli44SU
	 TGzTV+gb66Ne4gjawnuixvroFufEvX+40GcU0vEG/MeiOmg56t2hkm0M6uJDWm+Eozuyl
	 qQ69o7vTedNNX7njb+p2U/O+m2CMY4nZ4rdbaXJgLvzOwMg38UV5Uhah8JA7Xdu9mj3ie
	 GgQZ89z9wV0HeerU5Q4WWTre1mJVsm5Pp8HKpNDUTUo+6iU8d0QbOAvps5K0gmI6hKFsH
	 Mgdb9jm53XssOClTYbmm1vj2lweDTjLGTAHUu3TyGlfx3xBSzELlf/v+MO4nfOC034g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XxCvB47V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013000.outbound.protection.outlook.com [40.93.196.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEED606A682;
	Wed,  9 Dec 2026 18:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEED606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XxCvB47V
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ne1IAVf3++5cHtJvHnXJI3hrzA6KJd9oY+x6CHURK3Pf5DMxFXu6h8UMTQhqE5qr3RD9QLyq5cdR/deYkSLvmzlMGvdKJSD9PKkihOnKLuOHkT0Be7mVApZrS/91qTcMpc33DT5sWr3F9OxXtZLYTVRII3l+SXpbQAr/APY/WazTpJXaCxg5LWvrIg5saCPRFpsHnBWPzFiH0qivEmccWl7PyqMdeUJQ3b18Lihc+BZCfhwLg7/70PUPYTP0tG5GZGYBaZatuywsOP/QZTiLpqFfXy8kFb4zS3VLH6CgC7y8qpNn9ZKD4slaV32VlEnY0cV3ft6Kv11UrVZ55x19rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RM5egJR7UebZkJ2yIIL+OLKgR9Z03u7H05CF4v4yyUw=;
 b=JK359QXbW+xsb6LnWMdpWshw3kn4LvHVqb4nssX/LiYuu+vch6BduyZ04TaL79DCQc9OdN/SfmBO0MeC3hPRjaDbC0GyP3SBMbLdtl63eD4dgrxhrCdJpoOoJK5d+UeTA2s4OQ8Hi2qHrfEtTh+t9ocXbjZo6TVOAztO3wjJ5M0deGv4R0iGAx27s7RHW2e328w/HfofJtiEM1WVWik076q9oaXb0sRvg9QNJYyyymEptSXNWExQGbpGdJhE7DvSyIA2tAcRMS02tIImUE3GUkO449Jby9D/+KtNe+HTNOpJfLab+gchDw1BfN8/EXxSLhCQPKtwM6ebA6BEpqIKxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RM5egJR7UebZkJ2yIIL+OLKgR9Z03u7H05CF4v4yyUw=;
 b=XxCvB47VQidP3yJVKZKJDo4eT+ieM7R9Qt+cYu1ArgiRAM6aAmYJ0Lyc7ucMPT3lVoVyuQNtnDyyiL1QbTmJU0/RvM3LQQ7dczt8YzIL1I6571STsWkgqFBxqKeD9uPqZ6iRfIPpiM6ssYf9qXslQeeP8IKgfYSt7eEqnibWnPQl1URm1kCykpghP4YCP7f4v+CNqAt0X17b1O0ZLB1vDfTc8XaItsEZYNGkRX+UT6sq0H6l/sDRlyPuiBKVc4Y8IGwfxsZ6I4pOorHfvsb16sDd/2ovr80GEgzNRZkATiMtD8wt+uZSPMEZj7VMWPsPV1XD5MvqYTrvMLWtbbHgxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by DS2PR12MB9751.namprd12.prod.outlook.com
 (2603:10b6:8:2ad::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:44:12 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:44:12 +0000
Message-ID: <01a606ae-3aae-41a1-a53e-f074188fe432@nvidia.com>
Date: Wed, 9 Dec 2026 20:44:09 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] net/mlx4: fix error propagation in
 mlx4_load_one()
To: mdshahid03@gmail.com, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable+noautosel@kernel.org
References: <20261209021836.8543-1-mdshahid03@gmail.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261209021836.8543-1-mdshahid03@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|DS2PR12MB9751:EE_
X-MS-Office365-Filtering-Correlation-Id: a7363f6e-6245-4f30-553e-08df56246af5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|22082099003|18002099003|56012099006|261028144727099003|261026140227099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	mi56EnfGusGqB4XdofQJuvSHJW5ZyhLv+Jn6yAPDBaF1GPx/k8beT/xKdURZYzUhpgXS0EU3pa4VbTDWTeprY7RM7bdY0DVTRhBMxAAfWgpEJcus1bW/Tw//aT7OXWZrNAybT2qpID2jEgNqDKbbVP5XgtkWcACK4EKtxS5OCU+kDPgqj473OvwS7pqoRzkHHGskrEgVMar3nVIno1vLLQtAojWPCoiPCOlx0mR+j2B8xaheBZLZt82xgquykzRDRfWhpT61CKEhpWzWhQb5t1p2FHnFsoj7WVxXPIo/LAQehBGdymTN7GKvXv5SYwZKGGDBjurh9WBm0XHlYte+QZIguDXksF8RfbfjQneH1A1OygfRGmGxwdhgpFWTQlsfiP3+SgAPLUWIz2CoVBvvI0j5B1F9E/c9HeyWqmA47M0hFsSgruomqChDpxGOSeekdY7atybVcs0kpJomf8BIyGJigGqADaf6kqml7rRYdKKJAlEcWFxVvy0mj746D0ys+62FPovjoWx0wseEKNriXj43A0Foz1dLIlyVeM5XbYdMQvUOIz5Xrqfds4KsW45y7GmcOpfCBuP96xiC/09NxXOPTPaGl5OQWxVyHBU24tp0Rc3UWc9SQ8ZehuGEG2utkiYcenNdw+WZwXi9XeiGcaD52KQDAZBKORl1tXvzOZE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WkEvUjZNT3lUTmZwTHEwT2NTVzZFSUZ2ZVNnZElLaVNEb29aN2EwWDlvOWQr?=
 =?utf-8?B?Z2J2WHlUcjNWNWZiazJ5Mm1jcXI3QVhRMlc1cjNKbHdyNXVVUDFPYzErUmFI?=
 =?utf-8?B?WXdGblZWVnk2YU1LVjhwOVJTdDdIVThwK1htenI1TlcydmRTSW1lYytEUnlQ?=
 =?utf-8?B?dUI4dytZVkFmRFFMNTY0d3E5bDhQVDhmOU50OVlwTEFsNEQyLytGRmx5UW82?=
 =?utf-8?B?dFVGU3N3YTNBamJnNUZ3aDNwM2Z0NS9vQWxWdDUxQ1pVWmE3bkQxU3NmTnVH?=
 =?utf-8?B?ZFZmQlZuQXVFQnRpblI5R09KWWRIbW11U2FFbEZoblJTVWxpOGhvN2RJOWlG?=
 =?utf-8?B?ODJ1WVJBU2dFRm1hZEFFemJqcWJlb21vd011OUVSeUNLS2I3cm9rai9xR054?=
 =?utf-8?B?ZWF0VUoyclk4UHlQQ2lYaTFSRjdWTEJldDRETWZjNklPNjJkdHpWdWFGK3ds?=
 =?utf-8?B?aitKUWFmQ2c2Q2k2Ri9WU0ZqVUZlTnBTcFJDUDVublZUTjQ2dTg0SVQ5R1hS?=
 =?utf-8?B?MWNiN2llWm5OKzNSNGZxZllLRFFpQ2NBbUJya09GczZnSWRSNGxNcnRpaTcv?=
 =?utf-8?B?cUVWbjF4a0lPTllLTDV6ajVuSXdCS0d3QkxlRjdSdHJ2L25Gd1laMUpJZFRk?=
 =?utf-8?B?cTZVYVVRM1B1SjA4Z29BWVFGMXdKbGhkaVlvOEVaam9ERGhPMHZnNzZRYTBS?=
 =?utf-8?B?NjVpUGU2MWducElGZ0pHK2E1eG9HRmxHd3N0WmpIV1I4dGpPaks2NXNNT29E?=
 =?utf-8?B?RUVwMU1ia21LSHBPd0N1OVFxeFdZZUNNa0tGb2h6WVd1OEpNdGN3ZmR6Y0R2?=
 =?utf-8?B?RTNKVERQc0ZyVnBRZ3JrY2xCbkFPdTV6ZW5vUW5uZGd1UGE5T1VwK0xibTVF?=
 =?utf-8?B?aUNVNW5QL2J2TDdnWnpmMWU0akcya3BtZEJhVzQ1MG1Vb3pTS0gvdGQ5dUNR?=
 =?utf-8?B?WTJWRWdzVXVFSUFXRVBxeGYwODlPT3hPamQ0V1RuQWh3SHgwNnJENkpFV1dW?=
 =?utf-8?B?MWllRzQ1T0dVMkNNMmV1UjBjeEt1NnJwSVQ3WGhRRkpmL2Vuc3FIQ2c1N0VQ?=
 =?utf-8?B?RVFtdWRZaFNVcmo5Tlppclp1N3B1V1kxakt6VGk0YlZhR003OGtNMGVkbk1Q?=
 =?utf-8?B?dFR4c3hCMjVrZHdla3ErWVd0V1JQVG9XNHRMSE9WenNybDFhNlE1ZXU1cFNE?=
 =?utf-8?B?WG5XcVhmZnkrd2FmamlqbHJsczRvNDJxdUtJOWZTd2FKNHJ5cFg0a0d6WVpV?=
 =?utf-8?B?YWI4RUJ2QjVpZmo0ODRTRGwzNVA4UURNN1g2ZUx0WXVGSFQ2Q256VUlrRDFY?=
 =?utf-8?B?Y3Qvc1ByVTNDa005MTdzbmN6VTg4eEpTY1JPZ2pSYU1qSWhPcDNBc3p5V2ln?=
 =?utf-8?B?QjdxRXg2RVZmMDUwTVFIWHFqelowU3M0ZFNEbi9CVmVDeFphZXhjK0Y5elhV?=
 =?utf-8?B?aU84S3hnYVVPMmpYV0NqcHp6ektWMDlZS0RuTkRWb2c2bWM2cXpQbHEzVVNq?=
 =?utf-8?B?L0Z5TDBqYjM3LzBMbXRtcjQyeTBzWGNvZ0xnUzV2Qk9penZCVG1sU2FSVm1L?=
 =?utf-8?B?eWtmcGg1SkYwdHZaZWRpTit6VVFaSDZVYVltcSt4SkVwWkFmNWVhVlhFTG1D?=
 =?utf-8?B?dGFaN2sxVEFJRGxqYkdUMmN5ZDRsNkNzSEovOWlhQ1U5SGlDZkhydTI0Mmcr?=
 =?utf-8?B?ZllWb2JhdldSeU04ei9KS1VIeGoycDhrdWwyOVlqNFY2R2xneVBza01MYXp1?=
 =?utf-8?B?YVNkOWRKdEE1QjN1ckxUbFVnUmMvd0NVNVlVaGlRV1lUMnYxa2N2MzAzY0k5?=
 =?utf-8?B?ajl0amFwTVFKSWdJbDArZ1ZVbDdReGhNRU94T1Q1b29Kb1R2ZXdhMS8rRDBr?=
 =?utf-8?B?Q2tHYmo4bTNPbzR6Qks2Yk9ieCtMRFRSK1RXUmE5bzVSOEw0MVNZRlo0SGc1?=
 =?utf-8?B?WjVLYlRJNmhzRzNVOTQ4ZWttUXNCWWtYc2VqVGdWYmFlZmgyM2JyWXJES2lW?=
 =?utf-8?B?MDV6cC8zU3dXQTk4T1RLREtkTFdOUkFlNlliUjhJVmk4TXdJcElteTR6NXUw?=
 =?utf-8?B?U293QTRVTjErT0tzQmJuTlN2SnZQNVRiMHoyM0NXTFZpUTJubU9ZeXYwa3lY?=
 =?utf-8?B?ZEppbk1jZExyMlFyL3IyVytLYVRmS0VyWXZrVmdiNzJPbEhPWTNXNlpsbFQy?=
 =?utf-8?B?VTh0VW1SQlh6RmtObzY3T2dYOXFFVGtvb1BDWnBIbGFSQnRFVHM2UTRPbnk0?=
 =?utf-8?B?MkQ2ajUwUmJYTWtLd1EwWjdDQjU5ODFXM1B4YkhoRVNZSzQ0ZGVIZ1BBdjR5?=
 =?utf-8?B?YWpRY0sxY3hvSDdDMTgwL1NqM21ldm9hcWQ4S2wwaFRGR1NtOVNWdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7363f6e-6245-4f30-553e-08df56246af5
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:44:12.5216
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8Ff09fgub+EYzM4ODRlJ7UbH1i5anSPYc0FNWLj9eHJta4vrV+U4nHCHFG+Xp1UBFf8+mDm1qhrNaePylHQAig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9751



On 09/12/2026 4:18, mdshahid03@gmail.com wrote:
> From: Mohammad Shahid <mdshahid03@gmail.com>
> 
> Several error paths in mlx4_load_one() can jump to cleanup
> labels without setting err to failuare value.
Typo, "failure".

 > Cc: stable+noautosel@kernel.org # untested fix to unlikely driver 
error path
 >
 > Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>

The tags should be one block, with no blank line before the
Signed-off-by. And as this is a second version, it should be marked
v2 and have a changelog under the "---".

No need to resend only for these. The change is correct.
net-next is fine with me for this.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>

Thanks,
Tariq
