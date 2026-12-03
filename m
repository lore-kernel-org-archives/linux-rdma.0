Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296212;
	b=Zbnt1IjGnTFiJ2qQNlb4mc4Rtw41TODPEZVhawIPZbWNu+wg83fUZHJsygHqB+fD7zfc
	 ZQFx4YC2yUYEN4AG1PPwn1LcDRFHcWUDF7/BTH1+TaKwyBYeDCQmHqjmM+FL5Z90fOyLw
	 KPqmbiiSFd/lQQ4uAs12LtuUOanE6AvjM7jhETqypq08NpfdcAvwoaJ0KDrMpvK2gN9hq
	 Nnvmox3c2neqQuooLsaIFsGrlqXJZWUBnCofUMFMih0OPYZnMS7mS4XpBb1n/WV6sB3Wa
	 SOCsJYwjIH5jJQA9O81GBlBlSBEpxImJ92EzC7nSmSi3czO5+tRgda5a9+3hU0GMIXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296212;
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
	bh=D7yUTswlX1r7fvW4tRsqt8Zl44Hl59+sirft76HqP7E=;
	b=h7Wia3VH/oTu+Rl6LjEffTtzEPnl55wqijYdBjIBAhyMnaGLjWMl4H3eIrG1cJNOwOtc
	 D4S0+fXnIvo9QvXgbiSyWcWd9MpkZnPR6eAbQWdAVBuY9og7NgLeTf7pN8Otou334NH+f
	 SxVOMx7c6nYwnJO6JWDvRb0765qhDMY/4cIy/T8vetzcGkVFIEuH2JKiheorzquYJiR0U
	 TCOn0XjpBN83h06AYWcFuog63Hl9bwrikjKfG8kNIIHSZ6epStlj9VMEMD+zCh2i3bBdQ
	 XV4g84nL7vM8i4Zy2isuHAL3Z2BvcWWZuW2/e689FiyIuMCpSgYgwfCIQsnP0nXVzsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tnnRYaqT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012051.outbound.protection.outlook.com [52.101.53.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC5D606A330;
	Thu,  3 Dec 2026 11:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC5D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tnnRYaqT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTANxn7+BZ8C6ql8SFzWTtyISCBOZEMyaEslHB4aw7dQaMAwyVudpf/J03Y9QiTJqO5KEW+DY/6Lkcc3JVtdkMhc5T7f5qm1u+Z2xhtkhZmM4C/mC2mk53xnIPEzSUzbzE0PtApY02kU6VM2i7gvTwA8LYiWhiUZe8yzteAFzIB1a/gGM2KS/pxA8T2EoH1wTpnHmZeVWmZ9sJbOedTggSsOY1HZg8uuWm6TYY1Z22y5ZJPbRUnocthIoSqvsWVggtN3JuT6b+D/Ft0tvoMuQvQ41YR28YYJp4S79/HpP4BP/IxGEq/DMLCIT3679NUA+G6IxOPpDW9AzqQBunLjjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=D7yUTswlX1r7fvW4tRsqt8Zl44Hl59+sirft76HqP7E=;
 b=bbN8zMpbJ2fQSUdKYzsr+37cOrYVLHbrJjnRUpW61FRR0WljQWBtefojUOe3/X6tRtLguGcFy7Y9pgm5mgUNpN85yHaLNN+7IrTEu6ImSzHGwYIzqDuf3uhhxfZ9wUSxJUZUKndiZa37YVRFIVhIm4O8tMrX18/kheqjsrm6iiufzglsbhEEhQyYnAJXrTtA+399jgaW2cChPUv5KsPGm7xi1W6v58KmK/HSLJPpYkKu2sP/TIfFqwxE9/YJtIAuGLALo7USadb5n/mO80sG/K9cP3dNFmy4C+6N7Po2slCBiFkDxJFKUwrWTRxoul7HHsLAB/mAaecUGiqYc2tapw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=D7yUTswlX1r7fvW4tRsqt8Zl44Hl59+sirft76HqP7E=;
 b=tnnRYaqTZeqBi6LuiwKyDgn46HZc1Hx8HC5OU0i5m8Iy8MnnApFNKadpmisutaAfqWnyU8J8Ay/ksVEwLJPCwIGypiJccXmkKzKlRXGCTgGYXJXMpCStrMXA0DcVSsRGemPtdVZQKboObRET3X7/ylA7pJE7L0rnh2iKtX5Jp0xdJ5xja+lPHVQDVhmH/t8N5lqBZ09gkdCEjGuowIh9mi4mO9REBnvw/4o5VV8vM1sqcOTaBFz9vZstO2jJoYFd7THW7QTsVoqCnKLsYmanL5uv0PSW7hbwbSy/7kMVx5gI6eyGnGc5PJLTOHBoTtIu9MMp5ETTpVzROLqTM3VxAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by IA0PPF6E99B1BC1.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bd1) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 3 Dec
 2026 11:10:08 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 11:10:08 +0000
Message-ID: <8a4034fb-64f1-4693-b73f-c3c0eb1331db@nvidia.com>
Date: Thu, 3 Dec 2026 12:10:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] net/mlx5e: preallocate child PKEY channel_stats at init
To: Etienne AUJAMES <eaujames@ddn.com>, Tariq Toukan <tariqt@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Mark Bloch <mbloch@nvidia.com>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 Feng Liu <feliu@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 COURRIER Guillaume <guillaume.courrier@cea.fr>,
 Jean-Francois LASSIGNARDIE <jean-francois.lassignardie@bull.com>
References: <axEqaGn--mwLclsc@eaujamesFR0130>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <axEqaGn--mwLclsc@eaujamesFR0130>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0257.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::11) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|IA0PPF6E99B1BC1:EE_
X-MS-Office365-Filtering-Correlation-Id: 545362ed-90c8-48be-0206-08df512dfddb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|6133799003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|10067099003|56012099006|261022105027099003|261021135927099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	MfhW4J31Q40hwCXVq2dviJuQxXmVk29WSLpm/2JvaB+YiUwLml3rZrOZ28gxjDybmeQsze9IChK4nYLSyYfGNqFqiLOl/xfI1ifAtaZnwmU7KGR/N6w/yRSU8IHTB+j0diLici8iRAQDq4ODGtoIDIzjIc9gORs6Jfq5D5f0Dh/Wugzc17H0sbmNUvZkyY1oa0ou7AzQm2lUnWkLwmtbwWy5ntuVB+lUFt9wGdPt74I2QySPFeSZq/kR3QRgYNvDnd8pjI/g4XaqxQorjKmdy06fVRNgWitbYqvj8sY0Qeo1UZa2Cd0wvOyYt9wlXwVKjT8kILblgEq/VW7tnnnSZ+0h0yAciod9o6jqCZLuWVH1t0PhK3UAorKsAXbdMBuMpmTUgLhZzS3eoRatzaprKVn1/klaw6CUHwggR45Ro6wzHd1T4EgTqc0wL0V7wMEqtCGcwvUVucvUjhtaDNaBO02JVPon9gzlmvCYyLqKqkHe83jxi44TvleUQGD3tmsgpYjW9q5i/WzlCXZb1H9vxE+YEAyZkvdpHALff4VTsJqB1c+/3sUpbGHkQSOOKWDR8llY8k+Nmud4EAHN/JqzoytzX6YHbXZk1uM3qnIIeUfCfqCj7jtC8AogSt69d6jMjxGHRrgEpeVGdWDfSeigbkdQHIEAjyOnknQ7ZR62pGY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(6133799003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261021135927099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVpBVG9EMVdkRVNTTzN3NFRBVnA0Mm9hRkJJQm9tc2c4VjNwakFPekxHZ28w?=
 =?utf-8?B?aDVVTE8yWjdYdFdXaHJIVUlRY1prVytwT3craHljR0ZjdjJNMWxvM1hxSW1E?=
 =?utf-8?B?TzRYeXViVitnbjhDZVFMR3ZxWTRjNzVXQkpSQURyNkhaZ3B5VmUzd2x0VXhn?=
 =?utf-8?B?WDVEejBtR2Q0Wk4wUjh6M0ZtNm9LS2kyUjBOMk1pR2plN2dKYVZvaEY5Y1po?=
 =?utf-8?B?M2VKdFgrM3NhWWNRTGRyYjdRc2RnYlJLazEzTml4Y1lnbkxkUzYyckJoR004?=
 =?utf-8?B?KzRaenZQVGdFMWQ4YW5SV0dISkx0R2hpZUhlbXZmRWN2R3FJcWpYZFFHSTFD?=
 =?utf-8?B?VW0yYUNBVStGci8ycm9oNUd0am00VHJkSnArdjZOd3JRSWZOZC9CZTlUVmJ1?=
 =?utf-8?B?MFowdm5adEt5QW8rbjFSeGl1cGRDb3ZCVC8xL0ZFY0NQaFhEdXFxZGE0aTMw?=
 =?utf-8?B?QXlwZk91Uk15c2tUZWpJN2YraW9Nc3R5Y1RNeUswZStUUUNNcENMS0laUEpW?=
 =?utf-8?B?REtTbm9kV3VjYmVLTTZEUkxjZGNCaVE5cXpnNzBicDlWeTRXVVJpbGgyTURw?=
 =?utf-8?B?b2tKd0RXN0JMMlhHSkVpbVZlVTc4bWFvclgvZXBsN2VLbnk0MFk1NitZRU1u?=
 =?utf-8?B?eXozMjhaWENrSkE0S1lrRkdtQlRwSEttWDNhU0VzeGJ2cUMwQVFjd29JY01B?=
 =?utf-8?B?bC9kNDV2VnBnTTRuMTZSWUJwMDNOVVVSSEdUeStxRHpleTVqdGhVUUkwaEdM?=
 =?utf-8?B?Qit4VSswbTRBdFJWbE41NUR2eXdFcFVoOXczVXZmcS8rckRyaUVZWGt3V3ZY?=
 =?utf-8?B?bENpQ0xISWNFM2RGKzBsblhRR0NLN3JhNmhZZTAxbi8xRFkxMEJZaEVrTGJZ?=
 =?utf-8?B?MC9mOFM5VERBci9GMXI4LysrK2tES0VIYy9uTVNNWjVOQi9wdnZGeStDTXhQ?=
 =?utf-8?B?bUMwT3g0RjBWMEYydEZwNUdZQXZYNDVLSUpVVGd2N2RTVUFiREc3RXJuSjEw?=
 =?utf-8?B?d2RuN3p4N3U2R3JDdERrM3E0S0RRU3VtUlNRdzcwdityUzZXNlBrVEl2aHRZ?=
 =?utf-8?B?MEZ6MUxQWC9VbDRTK1lTM0grek5NU0Ezc0dQZTdsY2Q5Mk1sYU42dUlyQllr?=
 =?utf-8?B?bXpCbG90Q1h2dVRjdlcxVTBkRnZZSFNIemZrMG1vZE5xdjRvY0tpQzdZc2Zy?=
 =?utf-8?B?SjdiSnVLMkp3cGhnN1NDbCs3N0pKSGdMY2trQnMrc3M4NG1JT3UyN2lycUpT?=
 =?utf-8?B?NVVzYzVjU05yZk5GME5hUnlpK2I1VXY1VHZaZG5tdmhrckthaHFwdmxjelEw?=
 =?utf-8?B?WnJNQWxkMEVQMjQwTnFJT2hqNmVWTG95eWU1blZPOVRhUG54UDBvZWlqYngr?=
 =?utf-8?B?a0IzMm8wQzhLdjRsT1RidXhUMEFjWk5VNEZBbFZLV2FCOG9HNENVNWFxVWIw?=
 =?utf-8?B?NFpHMDRITU4rWG8zOFhUcmVnYkd2Wk10bm02Zkg0UGxKbGppV2Zzc3JZc1Y3?=
 =?utf-8?B?ZWk2VU1rWmJOWFNCWnJETXIrVFNteCtwQmFHVFB1SHQvNFdMYzFpTkJuWmNo?=
 =?utf-8?B?UnF2WnlKNFFONmU1ay94NW8wL2ZYNXNhc0wwNzFRRlUvMXp4amZXL1Q3aG1y?=
 =?utf-8?B?VXYwOGl4VDFqS0crUTVRWlErZVBHRUQyUlo4Mmptc1BDcCtoMHpSVjVJbUEy?=
 =?utf-8?B?OWExeVN3bFhPd0dPQTJGTWlIWkRtTTNCWnJTMEk3U0xLOFdQNEJhekVoMlNt?=
 =?utf-8?B?ckZOSmVzS3c3K2xwMmZMUnlMWFBpMXkrRXk0akRCSjRacHBjVW9yakplUHB3?=
 =?utf-8?B?eElDNERDRFd0UWY2bXlkY01Sd0pYcnlNYXZ2Tmg3c0RTUzRQM1VyN2ZIeWJG?=
 =?utf-8?B?SFJGcG41MkUraVFJWFFCcHllVWlud2g4RmxlTUZEejE2d1ZSUEVYMXRneThD?=
 =?utf-8?B?alVLOVpMY3BtcDltaFREY2V1MUFqZjA4M21zUFU4K215WnczWW5sOTVaL2hk?=
 =?utf-8?B?V1VJakxrMlNyL20vUXVISjBpRHp3NTNSU0V5OG1BMHdVUGQrcytLQ3ZiQWJv?=
 =?utf-8?B?bkdNYjg1c2JlUy9wN2hyL2YzTXZNbm1LeERYYjRYVEt3Nm5jMGtDZWkwendo?=
 =?utf-8?B?c1JwT1hXQmdFNG12QzVLaSsrd3o3WC9nYUxaU0ZSaUJxNzlwTzVIV3RFZDk5?=
 =?utf-8?B?QXlISEsvS28xUHBLVjVSTFBNZkgwNUhpZmlSZVoyK3c3N0d1ZkpiWHREUWxy?=
 =?utf-8?B?US90b0Qza2x3UXFndzB3cGRiNFRad1lNT3k0VDVFYUJ6cERUK0NCc1hoOGxq?=
 =?utf-8?B?TXg3NEhVY1d3YkFmM1Z1bEQ5S205anZqczZwa2YzY0JrRHhxTDlJQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 545362ed-90c8-48be-0206-08df512dfddb
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:10:08.5095
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gdf1OxJBT7rBTj3FfI7V/BGOhWNzxuwf9TD+cFiYa7hH8cxVArh11boJRlggmRAgN0jzt53AkKpYWV9DPljbww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF6E99B1BC1

On 03.12.26 09:38, Etienne AUJAMES wrote:
> mlx5i_complete_rx_cqe() uses the parent's rq->ix to index the child PKEY
> priv's channel_stats[]. The child's entries are allocated lazily in
> mlx5e_open_channels(), called from mlx5i_pkey_open(). Once the QPN is
> attached by mlx5_fs_add_rx_underlay_qpn(), the parent's NAPI can receive
> packets for the child before its channel_stats entries exist, and
> dereferences a NULL pointer.
> 
> This issue has been hit in production with a MOFED 24.10:
>  crash> bt -s
>  PID: 0  CPU: 42   COMMAND: "swapper/42"
> ...
>   #7 page_fault+30
>      [exception RIP: mlx5i_handle_rx_cqe+308]
>   #8 mlx5e_poll_rx_cq+154  [mlx5_core]
>   #9 mlx5e_napi_poll+240  [mlx5_core]
>  #10 __napi_poll+45
>  #11 net_rx_action+594
>  #12 __softirqentry_text_start+220
>  #13 irq_exit_rcu+198
>  #14 irq_exit+10
>  #15 do_IRQ+127
> 
>  crash> bt -s 4970
>  PID: 4970 CPU: 49   COMMAND: "ip"
> ...
>   #3 wait_for_completion_timeout+141
>   #4 cmd_exec+2460  [mlx5_core]
>   #5 mlx5_cmd_do+30  [mlx5_core]
>   #6 mlx5_cmd_exec+23  [mlx5_core]
>   #7 mlx5_core_modify_cq+99  [mlx5_core]
>   #8 mlx5_core_modify_cq_moderation+107  [mlx5_core]
>   #9 mlx5e_open_cq+249  [mlx5_core]
>  #10 mlx5e_open_channels+1437  [mlx5_core]
>  #11 mlx5i_pkey_open+157  [mlx5_core]
>  #12 ipoib_ib_dev_open+102  [ib_ipoib]
>  #13 ipoib_open+61  [ib_ipoib]
>  #14 __dev_open+209
>  #15 __dev_change_flags+437
>  #16 dev_change_flags+33
>  #17 do_setlink+2008
>  #18 __rtnl_newlink+1285
>  #19 rtnl_newlink+67
>  #20 rtnetlink_rcv_msg+693
>  #21 netlink_rcv_skb+84
>  #22 netlink_unicast+410
>  #23 netlink_sendmsg+516
> 
> Preallocate the child's channel_stats for the parent's channel count in
> mlx5i_pkey_dev_init(), before the QPN is added to the hash table. The
> parent's channel count cannot change while it has sub-interfaces
> (806a8df7126a), so this covers every rq->ix the parent can use.
> 
> Also reject a child whose max_nch, the size of channel_stats[], is lower
> than the parent's channel count (params.num_channels). This replaces the
> num_rx_queues check: max_nch is never larger than num_rx_queues, and it
> also catches a max_nch reduced below the parent's channel count by
> mlx5e_calc_max_nch().
> 
> Fixes: b5e23931c45a ("net/mlx5e: IPoIB, Fix child PKEY interface stats on rx path")
> Signed-off-by: Etienne AUJAMES <eaujames@ddn.com>
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en.h  |  1 +
>  .../net/ethernet/mellanox/mlx5/core/en_main.c | 29 +++++++++++++++++++
>  .../mellanox/mlx5/core/ipoib/ipoib_vlan.c     | 17 ++++++++---
>  3 files changed, 43 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en.h b/drivers/net/ethernet/mellanox/mlx5/core/en.h
> index a3945195f454..069ade83dd48 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en.h
> @@ -1131,6 +1131,7 @@ void mlx5e_trigger_napi_icosq(struct mlx5e_channel *c);
>  void mlx5e_trigger_napi_async_icosq(struct mlx5e_channel *c);
>  void mlx5e_trigger_napi_sched(struct napi_struct *napi);
>  
> +int mlx5e_channel_stats_prealloc(struct mlx5e_priv *priv, int nch);
>  int mlx5e_open_channels(struct mlx5e_priv *priv,
>  			struct mlx5e_channels *chs);
>  void mlx5e_close_channels(struct mlx5e_channels *chs);
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 227695dfa51d..9493964047e0 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -2780,6 +2780,35 @@ static int mlx5e_channel_stats_alloc(struct mlx5e_priv *priv, int ix, int cpu)
>  	return 0;
>  }
>  
> +/* Used by a child interface to prealloc channel_stats and prevent a race
> + * between the interface startup and the receive path
> + * (mlx5i_handle_rx_cqe()/mlx5i_pkey_open()).
> + */
> +int mlx5e_channel_stats_prealloc(struct mlx5e_priv *priv, int nch)
> +{
> +	struct mlx5_core_dev *mdev;
> +	int vec_ix;
> +	int cpu;
> +	int err;
> +	int ch;
> +
> +	if (WARN_ON_ONCE(nch > priv->max_nch))
> +		return -EINVAL;
> +
> +	/* On error, channel_stats will be freed by mlx5i_cleanup() */
> +	for (ch = 0; ch < nch; ch++) {
> +		mdev = mlx5_sd_ch_ix_get_dev(priv->mdev, ch);
> +		vec_ix = mlx5_sd_ch_ix_get_vec_ix(mdev, ch);
> +		cpu = mlx5_comp_vector_get_cpu(mdev, vec_ix);
> +
> +		err = mlx5e_channel_stats_alloc(priv, ch, cpu);
> +		if (err)
> +			return err;
> +	}
> +
> +	return 0;
> +}
> +
>  void mlx5e_trigger_napi_icosq(struct mlx5e_channel *c)
>  {
>  	struct mlx5e_icosq *sq = &c->icosq;
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> index 5edc39247525..577981ae5ecf 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> @@ -161,7 +161,9 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
>  {
>  	struct mlx5e_priv *priv = mlx5i_epriv(dev);
>  	struct mlx5i_priv *ipriv, *parent_ipriv;
> +	struct mlx5e_priv *parent_priv;
>  	struct net_device *parent_dev;
> +	int nch, err;
>  
>  	ipriv = priv->ppriv;
>  
> @@ -172,15 +174,22 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
>  		return -EINVAL;
>  	}
>  
> -	if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
> +	parent_priv = mlx5i_epriv(parent_dev);
> +	nch = parent_priv->channels.params.num_channels;
> +	if (priv->max_nch < nch) {
>  		mlx5_core_warn(priv->mdev,
> -			       "failed to create child device with rx queues [%d] less than parent's [%d]\n",
> -			       dev->num_rx_queues,
> -			       parent_dev->real_num_rx_queues);
> +			       "failed to create child device with max channel count [%d] less than parent's [%d]\n",
> +			       priv->max_nch, nch);
>  		mlx5i_parent_put(dev);
>  		return -EINVAL;
>  	}
>  
> +	err = mlx5e_channel_stats_prealloc(priv, nch);
> +	if (err) {
> +		mlx5i_parent_put(dev);
> +		return err;
> +	}
> +
>  	/* Get QPN to netdevice hash table from parent */
>  	parent_ipriv = netdev_priv(parent_dev);
>  	ipriv->qpn_htbl = parent_ipriv->qpn_htbl;
This is the type of code that I was trying to avoid. Can you explain why
my suggestion doesn't work:

>>> b) The thing with the resizing of the parent channels. Can be fixed
>>> by allocating the max number of channels for the pkey netdev. AFAIU,
>>> `priv->channels.params.num_channels = priv->max_nch` in
>>> mlx5i_pkey_init() should do the trick.

Thanks,
Dragos
