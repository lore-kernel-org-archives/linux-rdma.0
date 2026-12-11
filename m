Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001793;
	b=SAvaZAysj50bmXJ0o8fNR+D/OP/B3/r4HwK7eME6huyHJq/N+YqgKAh5LXx00C1eIbx0
	 ogrH/Rw4sQr8RGml9I9dd4EEtoHhU6y6BRBASISW5a+Er4gWTdpRB1mkfdeVRCwdW2Lbm
	 BPMQtqiSg3ac1QqhV1KL7aeSlWELMaXHLbS2Y+sTNyPdN7kuh9cNfTq8lzJXtFh8uZS+Z
	 0RLFx0tpIQLFynfsh38kfpw4T8lO8Kj+CYo0A+lUuazyxXixfEbrmhCDGBuzm3hYYwZr+
	 rkIFGEJYM3SxCik/cYcKCSZdv7hfrFvVUyk/0XA0AyUVgO0bCOIjAfXM2F4XULiruXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001793;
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
	bh=mimHX/rlJj0y8jyWieZFDrkrHiZ3bRwELve+GgAxjYg=;
	b=0QLAo6Vkrj3fsNvnfgG/8nMu08LaTRbIieSPADjPnvKI9ig5S58UpfzBQ9OTrhoMLNjV
	 1ybYsvZsAx2Np0ExjAouPwGAlZ4Ah+ckAs/gONsu2UcOv382ocg02UK7XSA5+6knQ1Am+
	 jQUHUC+o9+B+dzMbom1+Kg12M7jie5kJWLh11GfEAcXVkjK8fzjJfcMYmgimrG6CEKOfq
	 h1D5hpD/eGSw+lA8Vu6u9aih7G9Q+FWk1+FlQk1hZPfPiewXVUdGagKnfRGlzVkT1715B
	 shtcucLOZtvXtqWYBL4avrXBQXgCEP/jcTXIqyU0fTzO+M/Z6ejHzSCQvgDCBExha0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HD28vLZp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.31
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013031.outbound.protection.outlook.com [40.93.201.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549CE606A31A;
	Fri, 11 Dec 2026 15:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HD28vLZp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=COTJLzHJQ3uHm9DEM+8dc/CVV0CEAflLGBZeYEfE59WhCW4gn+HQdw1XvD+/dn2EWKybr8qVgQuNuVyT9DfScw0E1iZ7o3UZ78tSvt1Y9FJR3eop3cTq4A/466UMFp8HiQBMSUahdcH98+gHa4Qypna1YdFbQkNJ/iCy95koA7R6J2+3lblEHsYxhg3K3WP6/JUIcNYfK954brXqi3Opx82ff57Jkkf//siEmT+S08QOXdGPzvV99Kzs/E1YGhu6j+EJNRj9TrJ1gP8ZZGhr3YXOMDz1K1PIR76YWWech1mNKgNyRBj/6xhNdYyxeDyQi0PDlwsOAAfdXYt4/N+9gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mimHX/rlJj0y8jyWieZFDrkrHiZ3bRwELve+GgAxjYg=;
 b=K5+spmH2dTmuz1o9hEDmKGRKul0lV2MNz0VoQ4N9cZeoxMQjehyiy2uInkRWUmFM5IweNwbCp9GgPBChg/SJJOYUOXUaoisVWjmIJJ8TlIuevR+pGox22F3FiDWtszrX4sO20SC0IOBaVhuEb7R2sbX/ZxTqtWneaEY5Bu9HgSZjop8DGV34D9PiGDAV5OcMkpzgvVeR2nbN4etXa6TnMUp0G3Chkv0ARhuIH/7F2IqQePsHX/rr3wm9Gq9XKfre06v9A+0lNkAVnANhzH81Zv+3hN/ouXRUQhjPDOheGD9Ev/n99GY3yQeE0X+OfUIdndi2LFJDVCd+Wa71SJjd/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mimHX/rlJj0y8jyWieZFDrkrHiZ3bRwELve+GgAxjYg=;
 b=HD28vLZpb+gbFPIMQXbPc0ESVTpF7XzqXWTydKYEngp3VX9y0NhUu2IBlJvvahlVDmsZWTKZ5HAGp3hJ91LluXlYfSz9NCCZ2jaXFXSE0dkeEzRhnyaL5FCgZze+jJxRYva5WF2lZ+EQ2Ai7rATDAoR6u0UUzHDC/IfnLRkNCDc0PLhU8Pqmub9uYM2dFAI2ljxGrGc3aA+J7qgHKmKUP4BgIyML2iHznLfsre/j/1Rs8JZCbWUHIsDVpqRywSzJSJ5npBZ/axwV1dl05MtyR6cSUEPrTZZeQweCwID1SU9kT0wQ9OiKDSiqUd3ufMJdFrzqd+69SVjfPhqbqC5M6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:09:49 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 15:09:48 +0000
Message-ID: <3fd8dea2-ff48-4c46-b49a-6a0b99364fda@nvidia.com>
Date: Fri, 11 Dec 2026 16:09:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 1/2] net/mlx5e: RX, Count frags freed by XDP on every
 path for striding RQ
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, linux-rdma@vger.kernel.org
References: <20261210192746.3190572-1-bjorn@kernel.org>
 <20261210192746.3190572-2-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261210192746.3190572-2-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0213.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::13) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|CHAPR12MB999224:EE_
X-MS-Office365-Filtering-Correlation-Id: 07c90a7b-3b34-4cbd-77d8-08df5798cc74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|5023799004|4143699003|11063799006|18002099003|22082099003|921020|261022105027099003|261102123227099003|56012099006|261026121527099003|10067099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	/cnVHtY7JUhlPnAApNGu3tlJlOfR4gJ1uYwamv+Vy0A8678neWHr3X2V86Y0Z3YxRAgyOx4eDUTT+tpk7SUhCXQmtQgeNmCxYCTfiElMBMO6U9/qG53MI6vd0POnpHEr86LIv05q7b43a1m1YVHKldJcN2tVqNlDTA6lyI7QhBpjQ5GnhrLat78KEbqYFfr9wzJcka1LBoTmABwt0d8Qu68PDltHTVFpcA3IA7Wdc+6DYWoT28PwxR2AiodSCWlbWWJRH1ugVG4S7XPEPnM/UN564uvpoTBSS1s1L+OtkTQhT3sVVrJ+Z1kRmDnnsEHj6L+biu2LHrahx1O3QS4Lg8lIw38awp5rLQXd0VXPblEgyC983s5RO1SWu2P44eMo7Rv8w/d39/rXRnvok7gUmv2jOONYUz776CknyzT3oOAOw9mHHCKg7DHF/jFiW3OyvtymHvHSN1wZkNU+6PcqgCg4dkbRS9l9zsPJ2YKjrCCyhjXqD7h/FFdIQCwJ8bIC7KtALGGhIADiyb96Rbkt4A+N17SVWcov+qNV1OCrQdNVaGDk0DexIaH2tDPmAvPh9NZOIpK4DpYfpEEeRduOfTHc562KJQfN1lYjF3DKJ5H05QFXrVwAmp2SUIsRWUFOTF/8Up0PbvnO4X027tYOBLlImso/yLeqNnVoequ49mngse2j00OX8SR9VquJeyDWLN2loMyHt8+fbWamchw3qA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(5023799004)(4143699003)(11063799006)(18002099003)(22082099003)(921020)(261022105027099003)(261102123227099003)(56012099006)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?blVXa3NIZVptZWVuR0hjRi92dDQzOHNiZGVicStzWVpQeVpXamh5MjZIN0lM?=
 =?utf-8?B?WjNIQ253VEkxbzltVDAvVlBVSWtLWmpxSFdvQWI5VzBRYXYrUWpyMjRnZkpY?=
 =?utf-8?B?RXBzZzhqNmlOOFBsSFYxM25wQWlSZFJXVU9OelhZR2JQRk9XVWlUMzA0bnho?=
 =?utf-8?B?eWtIZ3lyZFFXNVFDbTczd0hwTFJHMXJGejNuQU83RS9XQnVGVHRVWTdCd1dD?=
 =?utf-8?B?U3NSK3luNVEwYjg0bUhZd0dyQ0lVZVhLdHpqcUpDZTdGdXQ3MHM0NEJzQ2h5?=
 =?utf-8?B?SHpPM3ptcUxiOTV3Mnp3L3ZTdFkwT2FBQmpEM0lhZ0dRWkNBWHNTanFzanFl?=
 =?utf-8?B?T3RHWjhHcldDdDlXTGtCRlg0WGtwMktWN0hkRG5tZitRS0Z0c2hRcWRGcTdS?=
 =?utf-8?B?WS9hckR2UDVzajJXNDZNNVUyNG02UUNyU0tySVAxOStsUjNTV3ExM3B3UGRW?=
 =?utf-8?B?L240endPS3FrYSsva2xnQ0FzVjBnc1VqM0Y4dC83bXIzN3lYSHp0UGRIdVk2?=
 =?utf-8?B?T2pGWS9IM1RaTFU1NzN4OVI0OW5kSEZFY1hqL2pLK3FFaFJhUkg0T0pvYysw?=
 =?utf-8?B?YWFTQnhpMXcxUmVFVXF2VEM5Y1QvQllNNVpWNzhMQkJYY3FxcHFlVDE3RTMy?=
 =?utf-8?B?aGVaZHdncmJhbVduU0s0L0hKeUk4S2t4UzQ5Y1BoQ2ZFSW1MMlR6UFc4bk8x?=
 =?utf-8?B?SHZ6WE9rWStvVVJrSFR4cmRXakVOWmtPbjBvcWhlTUNoaEZMVUY5L0hBM0Yw?=
 =?utf-8?B?Mm9ka1hSdU5vRmxFT056dW9hZzFRZ1d0YWRkV1VMRXBtOS9uNXJWUUV6WE95?=
 =?utf-8?B?VHBmai9hSTQ1Zm1vVE1DODg2VEpla1BGZ2JuY0c1ZEYrVThtSmNsZUFKM2pM?=
 =?utf-8?B?M0N3aEdyZ2h4MllFZ2pwanZtTWVBS1FndVg5VkliMm5tQ3h5WHkzSWR4aEMr?=
 =?utf-8?B?bEZzam5KUExnZFNxVU42VjRkTFgwR3lkYk1uaisrcnF4clA4b1RBaG5nb3Q2?=
 =?utf-8?B?a1pEL29uVklkTHpkQTNvVjNvb1NEWk9ObE1qeVRQZEF6Rm4vZCtQTzhCOGNI?=
 =?utf-8?B?aWRUdjhFRzZNdDJrMk9rTHhvemhzTzdMZjVwckxFVC92ekthZ2JuSGZrK1pQ?=
 =?utf-8?B?RGVFR0Fack5YTmE3d1ZYMFc0VUdtR1RTeXB5cngvekliRWpqc082ZlBZUTUw?=
 =?utf-8?B?OGc4cFlrT2hMK2JGYXROUDhWYnhxUjBIbzdxTGk1YkJrYkJURy82by95RmtB?=
 =?utf-8?B?SVFSVWFNc3A2OENwNzhBTTRPSUpRY2pKcTV4cXZxQ1VkZGdPVlYveGJCWnhs?=
 =?utf-8?B?SGhtTGFrU1BibXF2R0Npb05JcHJDSHhEeC85L1RVYjhuNEcvSWxWWjlVVlZa?=
 =?utf-8?B?UjZmOVBRRmlNRVNOZGdmWUduQ0hsUGpyTVFWN1pCSE4vNTJBdDk1TkJqaHhh?=
 =?utf-8?B?bm40SWJoSlM3RXBuZUhiSDJici9sTmJSdUVTbDhaejNBRVJxNGhhSlZXNXFL?=
 =?utf-8?B?TFFXY21FMWxNZFZ1YVI4Q3hUbmFMaWYreTBqaUhCeGpHZThWMTdneGhwcE9L?=
 =?utf-8?B?T0kwbVpzTkl2MEllOGxRandVZXV4cVpZSWdUbGVJcU5hZk05cVVnM0RseW5l?=
 =?utf-8?B?dXpxNGxCUWplUFJIQ0hmV2VxKzhRYUtyNGwyMjBDeHB6NU9GMjhxVWFoWkxw?=
 =?utf-8?B?N2VQQ1M0NUY3eUY4MXloWXNSUStQb3g4UE9IZm9QV3Jyc0d0QUtnWGFlbnRp?=
 =?utf-8?B?RHQrRzdIeFIzM0pQMjBOTDIrMzY5N0pSV3djaENKNnB5NG9qN0NtZVRBZFQ5?=
 =?utf-8?B?cG1XR21tMDhWczhTNnhKelBPZ2NWdWNUQmVZRTgzWU1ONklpTTJOTVZWV2F6?=
 =?utf-8?B?c3NwdGlJMUt5aTdMeTJnVHRGMGdoK2dOZGRkUXJBV0NKb3hRVWRyYjNJODl1?=
 =?utf-8?B?UnQrSE5DNCtLOUdOVTE0U1EzUUpBTGNqVUZhMEVkcmY4bEU5eHpSckh5dk5u?=
 =?utf-8?B?cUswNmlmS3Z0V2pzc0F4Qlk2VU9RbDRGMW1rVlBwaGpuaHJFbkg0ZmYvb0hJ?=
 =?utf-8?B?TmF1WW8wQUI0WjhjcjJLd2d5Q1UyOThVTVVRdTZLVmRDSkJnVW1GY1ErdWZt?=
 =?utf-8?B?WW9BaWxKUHVqYWpscFozTzFjUnBrLzdFU09SYXlBZ3E2WkZQTnZtcGxxRldq?=
 =?utf-8?B?akJUa0l6WUFEeXVkNDAyVUtZVDRqeWREMHFSbWtuempRODQxNEJoYW1Yai9B?=
 =?utf-8?B?SGRXQWpwY2lwbWc2ekp4cG5CRkt4YVhiaFY1YU04YkdmczhHNG1oM2hHQVNT?=
 =?utf-8?B?YWphNVV4Z0lzbGpkS2xXZG9oSXFCVDJVQXI2WFY1ZnZSMGhXTjJFQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07c90a7b-3b34-4cbd-77d8-08df5798cc74
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:09:48.8769
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +FFG+tn/nkKjBqLKe3mNgR27oriR9GLeZFg3gnFQTF1Fl5iQ40puW4C9aKlgOLlHX2Z8onWOU0Lx2UWLjRnfdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999224

On 10.12.26 20:27, Björn Töpel wrote:
> An XDP program frees frags of a multi-buffer packet with
> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and each freed frag puts
> one reference of its page. The striding RQ counts the frags of a
> packet only when XDP transmits, redirects or passes it with frags
> left, and drains the rest of each page's bias at WQE release. If the
> program then drops the packet, if its transmit or redirect fails, or
> if it frees every frag and passes the packet, the release drains one
> reference too many, and the page never returns to its pool:
> 
>   WARNING: include/net/page_pool/helpers.h:305 at mlx5e_free_rx_mpwqe+0x1a4/0x1b0
>    mlx5e_dealloc_rx_mpwqe+0x32/0x60
>    mlx5e_free_rx_descs+0xeb/0x1a0
>    mlx5e_close_queues+0xcb/0x300
> 
> Count every frag of such a packet, and when the packet goes nowhere,
> put the frags it still holds, as XDP_TX would. Do the same when
> building its skb fails. Drops that free no frag stay as they are.
> 
> Found by an AI code review agent, in its review of another series. On
> ConnectX-7 at MTU 5000, programs that pulled 100-byte packets into the
> linear part and passed or dropped them, or cut 4500-byte packets to 64
> bytes and dropped them, warned 7 to 100 times per 100 packets at the
> next channel close. With this patch, none, also at 5000 packets/s, and
> plain XDP_PASS, XDP_DROP and XDP_TX work as before.
> 
> Fixes: f52ac7028bec ("net/mlx5e: RX, Add XDP multi-buffer support in Striding RQ")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
Thanks for the fix! I had it as well queued for submission. You beat us
to it :).

Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>

If sashiko mentions a truesize counting issue, we have a fix for that
as well.

[1] https://lore.kernel.org/netdev/20260812095947.3d0e6ca6@kernel.org/

Thanks,
Dragos
