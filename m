Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978028;
	b=eBK6F03VlVQLdx84cvlpaVo+k8clSaoMpk14X/8NUBr22hI+jDorJ5RpDh8VIUVx9Id7
	 QxgbiYYa9CAxPXm9fePxJrSmdfWzTvKoCoy5RMLNlTZ69n+ZkIDRtFkKT1oOEljCUQ7xl
	 1swwW+ecEFj60A+cilS+CWwWzp2GzHIxHYYL5g1Ug8KMNRdoKghmIqdv3+OKmGBzgkUXk
	 XUNwVM3C58DEBE3mEyOKh9jfkYe+9Lfx5Kdak/u+v18RIfET+9zLeYKQg6OvGNTP0XmL5
	 biK5b2lylCFiGp2YDsLwZT9yuDWwVkEx6Zl1yRgrAdob71p7dqbNdHpqw13xNRS3AeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978028;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dXvD8yaqrRRmIgYDKKf4yMKYvILbKe2I0fsuXQqox3w=;
	b=sIJZyT5VyHIDkeJvWIjrtXUcLO+j519WXphzalbZaHQtgqccuR06AwgIqon6oerZn/pB
	 0H8Nwu7FvDCrXTPiOrvbO5SYQs42Px3Kzvis0u8D9LQi+W2apg91jB6Mj98tlN3sVd3/z
	 oYnCZWfyUvL6w1r7VPKImMArzSjZGsa7VgEoYmrMnwd+UNJ3kdixzv6Y6GR+gaIGYUGQw
	 GZbvm98B1Z6/gYUZBN7FDXkRoEPyzypNRwvAKMtSgMd1dTv6GAQg4IwBAfch4gcd5r1LQ
	 jlxFHyfmpUgTOWt99dXWMZW9H9ZFQss5SLa+4YaiiVjflcXwCXUcpo9tpfY+S1Yw9yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L5MHJSES;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C024606A6B6;
	Fri, 11 Dec 2026 08:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C024606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L5MHJSES
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c1PRKfHYseALaHJ8SGlR9iMbDtS/MByFxTwvtWkN5yCvlLJA+RDjGWGoEFSgArBM6RpXNQDl8SSzIb06xZgK33zkPaBdxAWD1MQRYpQwhqvhzjWJEPQpAXTqbqku5vDZrwQ93QCAbGr1cU/UbsEbRGsmzXe/hq2b4qxY4JwRHtRc3BW9aVpM2rlZJSIuYiOvbABka9SaDN3d66Luep4CVqnLcP3l2fDA18/S9rQDvAJEL/mP0GhKE2Ql6Hd9JOpqa4LkgJ9ltSqzbb4sTCWdgSYLhdw+hsL6MMfTJfkX1cHOExnjBzHMRUPdqXeHIo1zNBP0HbkBPSS/oDxmUh1h1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dXvD8yaqrRRmIgYDKKf4yMKYvILbKe2I0fsuXQqox3w=;
 b=CDA+uOxJbO8Pj8BsluDCdly++OmsSZuOL15cy+LhV0h9l9ziQAcjT/znrDgPtU46SBjmS84/E8B6Jpil2aU6vjpGOy0YaAsHld2JwJBnRcQjh09lBmecsc7rTTs+WzUqLHovWnWwyFDm2zVNCeYpMK2UX0L/cTdplxjCblT1emVHQHgYK9vbrKSHRjXvSf2DN8ueMg8AqXBetjxoAtU8ZhP7khDqOT1HIfW3x6zqubqAPC4DHr6ZWlmgNH4OHBPbw5OBiT1Br6sW8/z5+rZSQ7NmBhtqBmdqEPS1XXbFakql+7YrCh227rb1QHIGnRKjPOMtl7XQJnsAFSq7hHHiJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dXvD8yaqrRRmIgYDKKf4yMKYvILbKe2I0fsuXQqox3w=;
 b=L5MHJSES19jQdJWJ6GZfZDKLpHYxtXfRJUorM83RrCuLTV4hrIKe1bEKRCtfKGXT1pbSvEacA1t+TVCPAq/kqp4Gcy15fkrDBX2yQV2j8pl++S74Ia6uIMrGm0vtT4RA4yM1YN4o1vcQledYCpBIdpsRYwl1516AWaBPnEt8srzHkt0BoDAm7B+ttri+rKMmerlJReWyw4j/ADiPOH3MfpMM9We+apsDix5Odi46BcsKAKK+Z879Lh4o9vQkr3De6XH3V5tO4GdbwLBMoh7u/vwUqK1zrg6q+LFl+f4vmN+HgTlkGniF0rWd3Xl+LuUCxsJYG02tBh6XsHr5PxFRPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by MN0PR12MB6317.namprd12.prod.outlook.com
 (2603:10b6:208:3c2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 08:33:32 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:32 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:07 +1100
Subject: [PATCH 11/17] vfio/pci: Map with the dma_shared_buf helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-11-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
In-Reply-To: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
To: Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alex Williamson <alex@shazbot.org>, Kevin Tian <kevin.tian@intel.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, intel-xe@lists.freedesktop.org, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hardening@vger.kernel.org, kvm@vger.kernel.org, iommu@lists.linux.dev, 
 Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
 Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
 Dongwon Kim <dongwon.kim@intel.com>, 
 Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com, 
 Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, 
 Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=3089;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=kbPhifIPw/IOybpz8Qh02hshowzP6/6Ki1jb/8+Pbxs=;
 b=pwJeArlHwSiiI/Ku3KPXYOjaGYJ+nFMmSgLcdI9ZRtxtaodkOhmF7X41dsm0jb3SrfWu95W2l
 YnFn9ER3q3CCmuPxmJlMctsVOYZea7nmbYmoOWrqZNQ26+Tz/Cjk46/
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0087.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:201::20) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|MN0PR12MB6317:EE_
X-MS-Office365-Filtering-Correlation-Id: c4717f6a-ce55-48ca-37d5-08df576170cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|261009223027099003|261022113327099003|261026140227099003|18002099003|22082099003|261026121527099003|56012099006|921020|261022075727099003|261102123227099003|261022105027099003|10067099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	S5lB9/3FkEPbl1SGLJOODpAfJAEql5UKxCUNKsYqHvXxro13uTMRMyRK2TDsIuRgs2HceePu/HKajWo9VOYtFG+KXwMeGoWCYCDF1Zna9+vR2PDJHAz9KblMWhsvYB0LY/YsW5XOx5E9Vnig881wF3EMbylYFUqx0gSIFnjxUObJNPryyfs/qxHWP1cMVXVi2tqYJu1r9JRHu1tzv8MpMK1Qfl+JOvlX50LP0d0iEEmp+JM5YiArYwkVtrTub4iRcYbTSW5F5GJMAaQwINOspQwc/IiOmMUYm3+35ci4T9RadhrA2K6NlRNrqCKVVIQk86uIMu9lZItBqp+MaKZ2VgigAux/u6KYyXp5vqTbfg+HQoyo40jjtxQEkHFB6jU2SNb5SK2DzP9GXT6Hwqbcdj6GMfFKh4B7HlMj28COp2Sdk4PxUP/DiU7iq1Bmy2ElxT10WAAq1zZK6HZ2+a+ApH15EBVcTBWe9yZbg5j5Ju72FBm5a0ebpjiKHw+t/j2yeyQ/f7qZztbScbYUUWUUSCs4MS9zATq2sneaFdoYZ4Qj3tYah8udWEZGc+1MIZZlCLbKtVbsTm+5KuBr2Z1hLForThtqdVhds66PuU8XVycRE3tfoQXq8aaBVDYwl64ISlajfWEnWE4CkqzIHDPJSfZ6DgYYUkVqNBig4bxMtKxv72J7Bys79C2BtfZ/2FYux+QRQJjBDA9m0XCsbEVQow==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(261022113327099003)(261026140227099003)(18002099003)(22082099003)(261026121527099003)(56012099006)(921020)(261022075727099003)(261102123227099003)(261022105027099003)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWwzdVZRaTBTZGZXUXF4ay9WYWo1d3JiTlJ6enREcVBGM3oyZjZLWE8yUXJI?=
 =?utf-8?B?K25RV2llNk9VUUo2dkpKNkJmdTRMY05vaFlFWTdxYWN6c1A1SUE0L3l1V1VH?=
 =?utf-8?B?empKVkhhTDlUTGdVc1R4WUN2QkRVZjhNQUxWNk9ZTmI0SUNwNzV4VEhwNmN4?=
 =?utf-8?B?N2wzNHYySFV2UjBZUkErcFlZSmhvUmtiak5tN25ZK1FlZWRqNmxlQ3J6MWs0?=
 =?utf-8?B?NVltbUlIZ2gvbE8xdTR6Uzl0RWN6bUpEa09OMzZsUnYwT0Z0RG9hZmFmWmQ1?=
 =?utf-8?B?QklOallpRUJJSWZwMENxenJxWTI1VWpQcVdhQkFRcjZOK0NEMFVRcHZTVWNC?=
 =?utf-8?B?UVdlOU9yVHpyU2ovLzdCOGMyQWZ6VDlLdkEveXNhWjdhTFZDci9YMHU1bTBU?=
 =?utf-8?B?dlVTVjVLaGRrdzRGZWg0V0JNUzNoRllEZkl3WTlCeWVMRDVKeS9yRTRoR2Ns?=
 =?utf-8?B?dllGb1FaR3RVcDc3dVA2bFpHTjFlVUJwNHFIcHFaYzh1blNWVDMwNUExSjFu?=
 =?utf-8?B?RVBmSEN3SmN3R3lYOGhJV3ltMG5POEd0aldWVFg0Rk1pY1JVK2JocFU2ME5o?=
 =?utf-8?B?U3dpcTJJK1JVd3VPQkpnSHUzbGZ2RnNGYmtPdWVNeUM0cjNZanhQTGVTK3pP?=
 =?utf-8?B?UGJiZ25BNjNYNGV4ZTVZQ21hUmpaNnhSaHhMeTVWZ3BIc3VpN3pNNXZsWE5o?=
 =?utf-8?B?MFRZdm5ibWU4MDJmVzk2dTFTb2Q0N1FqS2pMNDdySkhMVXoyOGV4NnJnKzlr?=
 =?utf-8?B?UzFxcHpsTGVpeTVDNWRmK1NwLytxT3h1UGtiZnpwZ3U2MFdqZnhUeXNNSVVp?=
 =?utf-8?B?dEZnOTFZOSs1TzZpZjVQUTNCZytTYWZ3emdIS01wZXFEdENtUUpoMTJBcXlu?=
 =?utf-8?B?bFZjaVBmeWhXbkxhV0ZmeHRYaHBhSEJWUGdrMTdwM285dHRmME1TWVJmZWlr?=
 =?utf-8?B?SG1qenh3YUxsSmF2NjhVWGpxT1dvTXVzOTdaVXVQNGNMNngrZTdqQ25GK1V4?=
 =?utf-8?B?WjRWMkhEbkhhM0hIMzBjMGtxZFd3UTNlQ2ZCOUxtODdINzVFQUJYeHRxVURB?=
 =?utf-8?B?UGdhN2h0VnJLcXBhay84bGNwWVIxOTUyRVo4UCtkYTNnMU16eGFyeWJYMjhw?=
 =?utf-8?B?QjhIVnZhMld3VjR6YWVLcGlBRmd0bTkyVFZhWXVma3NwUjJVL0dpMWlYQkxq?=
 =?utf-8?B?RmNqdktrTXZ1N1NFTHJiTmZvQkluZ2ZiM2pKVU8wMEhuWDhKU20vckVEMHBh?=
 =?utf-8?B?WncrOGlxZUNJb0pXNzNjSCtRQ2E4TWs3ckpoTDF1bm5pNFY4a1lHYmhQN0Rk?=
 =?utf-8?B?MHNSaVdic3BMVWRnMG9RN0pjT0w2SkZmMW92a1M5ZERtZUovWEljTDVTUnlW?=
 =?utf-8?B?aTBDOURzNGhpajkzck5BUlJhNUdFc0t1c3ZHVG1kbWp6eitLMFJldGhhRkEr?=
 =?utf-8?B?WUVDOHNaeGp4TkJUMytMSFJrYVpuVmZ4emxUcUxkSUxGT1RmMzBaeCtSNFV3?=
 =?utf-8?B?R3hqc2hSRFIxaXliQW4yZk9pcWg5Zy91N1gxRWs2SVRCVVllQXhSNzRCZ3Jt?=
 =?utf-8?B?MHgyVEh2NEdOMnJrRDA1Rk1rOFhYQzltRzZmZE1kWEtSb0pLaWtmbkY2c2U4?=
 =?utf-8?B?dDlKRllGN3lIZGZ5MjcyNzdSQTdyUVVpeENqWVhjOHJ1bUtmQ0Z6ZjYwQVoz?=
 =?utf-8?B?OVhGejlCc1h2L0g4TStLYlhXUk03Z25BVDVUVkNSNWxGMHBkRGk4cW9OVGJw?=
 =?utf-8?B?UTFIU3AwNm5ONE4yTEZRU2IwWmlRZWR4eExFcW9MeFhONUIrWFJVdkxPOUg3?=
 =?utf-8?B?Y3Y2Z1RncUhTRmRURFduMWhTR3N2TWE3b21kNHlXN0RtMGErdFhZNCtnR0hF?=
 =?utf-8?B?NGV0QmtxMVJUcStxNGoxbnFtMWoxODlvQWRnL2FWSzlSNU12SVQ4Y3BLcy9j?=
 =?utf-8?B?U3FudWRmU1JVTkxWaDN1NDFEOGM2Z2g5VG9BVmhKeTgreXRSb053dGJwTHFu?=
 =?utf-8?B?NTlxbndlRnhDcFZjR3hDY04zNzVqZjcwYzBoNFZqTEw0dCtVVldpTFJFdE9t?=
 =?utf-8?B?ZmpydG9jdmxJSFBiNStkY1RISHdMcHI3Kzg1blppNjVERzBla0ZHemFlRFZP?=
 =?utf-8?B?RGFtRGZFQ3JwbXVzOThSeXN5UWxUUnFyQ1BnTVdJb0R0eTVRWU9hRmVVTVVW?=
 =?utf-8?B?SjE1amwvUHFWcElxbUdFRDU3RDJCNW5EU1YxY3RETmFVL05jN3IxZTBZTHY1?=
 =?utf-8?B?MERlNDFpbUo2YTN3Sld2UXprQ0V6STNKU255WGNlbytMVk82czlLTWY0cWYr?=
 =?utf-8?B?U1dzRGZvOWpmczJYUnZmaWdjQ0JpZ1l5L0lQZm1DZFhpc2NWREt3dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4717f6a-ce55-48ca-37d5-08df576170cb
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:32.8221
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HwDTo8Y0SGdcIF7Rb6YDS9mwuBSrORqgWBpKVxiQoX4fql4zQjrryIkcsWAQBw5+xQREaI8V50RCLD2WZREKhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6317

vfio-pci maps the BAR for each importing device by calling
dma_buf_phys_vec_to_sgt() from map_dma_buf(), which can only produce an
sg_table. However the dma_shared_buf helpers map the same provider and
ranges for whatever type of mapping the importer accepts.

So implement map() and unmap() instead. The private iommufd interface
stays until iommufd is switched over to use dma_buf_map_shared_buf().

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_dmabuf.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
index c16f460c01d6..c7b7eaa8f5c2 100644
--- a/drivers/vfio/pci/vfio_pci_dmabuf.c
+++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /* Copyright (c) 2025, NVIDIA CORPORATION & AFFILIATES.
  */
-#include <linux/dma-buf-mapping.h>
+#include <linux/dma-buf.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/dma-resv.h>
 
@@ -47,37 +47,37 @@ static void vfio_pci_dma_buf_done(struct kref *kref)
 	complete(&priv->comp);
 }
 
-static struct sg_table *
-vfio_pci_dma_buf_map(struct dma_buf_attachment *attachment,
+static struct dma_shared_buf *
+vfio_pci_dma_buf_map(struct dma_buf_attachment *attachment, unsigned int types,
 		     enum dma_data_direction dir)
 {
 	struct vfio_pci_dma_buf *priv = attachment->dmabuf->priv;
-	struct sg_table *ret;
+	struct dma_shared_buf *shared_buf;
 
 	dma_resv_assert_held(priv->dmabuf->resv);
 
 	if (priv->revoked)
 		return ERR_PTR(-ENODEV);
 
-	ret = dma_buf_phys_vec_to_sgt(attachment, priv->provider,
-				      priv->phys_vec, priv->nr_ranges,
-				      priv->size, dir);
-	if (IS_ERR(ret))
-		return ret;
-
-	kref_get(&priv->kref);
-	return ret;
+	/* The buffer is MMIO so the system memory types can't be mapped */
+	types &= DMA_SHARED_BUF_IOMMUFD | DMA_SHARED_BUF_P2P_DMA_LIST |
+		 DMA_SHARED_BUF_P2P_SGT;
+	shared_buf = dma_shared_buf_map(attachment->dev, dir, types,
+					priv->provider, priv->phys_vec,
+					priv->nr_ranges, 0);
+	if (!IS_ERR(shared_buf))
+		kref_get(&priv->kref);
+	return shared_buf;
 }
 
 static void vfio_pci_dma_buf_unmap(struct dma_buf_attachment *attachment,
-				   struct sg_table *sgt,
-				   enum dma_data_direction dir)
+				   struct dma_shared_buf *shared_buf)
 {
 	struct vfio_pci_dma_buf *priv = attachment->dmabuf->priv;
 
 	dma_resv_assert_held(priv->dmabuf->resv);
 
-	dma_buf_free_sgt(attachment, sgt, dir);
+	dma_shared_buf_unmap(shared_buf, false);
 	kref_put(&priv->kref, vfio_pci_dma_buf_done);
 }
 
@@ -101,8 +101,8 @@ static void vfio_pci_dma_buf_release(struct dma_buf *dmabuf)
 
 static const struct dma_buf_ops vfio_pci_dmabuf_ops = {
 	.attach = vfio_pci_dma_buf_attach,
-	.map_dma_buf = vfio_pci_dma_buf_map,
-	.unmap_dma_buf = vfio_pci_dma_buf_unmap,
+	.map = vfio_pci_dma_buf_map,
+	.unmap = vfio_pci_dma_buf_unmap,
 	.release = vfio_pci_dma_buf_release,
 };
 

-- 
2.54.0

