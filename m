Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978032;
	b=Jnkz5kwgJoOqaWYWrfq3mrvuq0JVPnBnIWLhswaXgnozA6JmMuMBPfY1hgnn9rLzv0IB
	 1RTL1TwSmtnGUxiUQsyE91cnGOiHHamp47Lsz0RatpmB5McUCJXLB8z117IxDCLz1LvVv
	 3d12bKBBOYvY7rLcmTvURUH0Kf4wfOPjjRkVAp96UbkQrljzBWrDCqDU9LTIihtaWztY6
	 mYPLBqaCn2i9EdXIaQGv6VMBSx6rq3wfoxjo9PjZXUnRr9bYDhxQNFSdZwvmENUDQywTl
	 r8c1xj8Dv7hZA9NdLaQ2Z8NshNKpe55gSssHcJilRhFvdFona4VyES0YvKPNgqyX6Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978032;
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
	bh=fBMJWnAQGxhY4GHmYfNJrOdpCCEIdrsjEc6Jq8C7d5o=;
	b=WaaxJBza4IltRlM9VajuhCHemcAyhFvEURTToT3V2Y9aIBLEw+51+qO9eMPMmeKS/aif
	 2ej5jFL+6oenmBwA9cMxW8hUQ+hLdj5MownQc/0zyDiNtGQBUuWPlxiefCtlHDZpHgMvM
	 wzLYh4zVQTXzQCRZbm0vYYsvGtQwHKZEDLE3B8S3VeeUP9Knhm0HNApdo6bZdS7kgHlAV
	 2EFKzMptmyMb1srOgnBE0cEKRe+0YmBZVuxo/BfMNWPj3Md+PeA3IaY3qNogzoSPh61M/
	 289uKG8OHnLfqf0BmNv1KWo5Y54QfeLmBBGEB3ThVB1JsNva8BZRngUo/jhtIpvJKlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uplvruvx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215F460A2609;
	Fri, 11 Dec 2026 08:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215F460A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uplvruvx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TSxYDWqVdMZbjfj820ttIqC8v0hYNxon+ToBiimxxLCq1QbHhmjQoJPI5ZbDy79CIlYniIrUkXe/yadBmDZdw0zCG+KD8I8qXXgl7/nnTWVm5TI/o9wfvQgvsJEcV7rRbxnfaFXoEZB/FIKGllu7P3YOjm1KB2m1DqRj3KTNDIDTb5w1jStDuhkO4bWXChJSd1jNFzwRTYZJEXU7VKG4cP9akt4E7fLlyX2/r7xYWd9l9inzAPRjgSkd7r81C0bi2ieftXQHN2nHPz9FxfmozeKsyJA2tfbw4LD9EPVHZTcd2eRal0nMAM3CdFnDmSP4l5X1pkc1g/1hly1LP2W9EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fBMJWnAQGxhY4GHmYfNJrOdpCCEIdrsjEc6Jq8C7d5o=;
 b=TAzM8pfZaXO72tepnJtQ1UyHudbjDK94byowG0HaLTlop2f8RIZ3Tq2DGcP+1d4Z5a1OqnGrI7RyWx3MZV1ISc6TZPPM+jde2fy6fQoR0is3A4lW9ewGCYDBayas/XQTe4pVjZViEjhZgIEMiVI1a0tqOmnzgL9uu2QjseKDtK0+Q0yaf6mhcbQAnCVur6nDIwhz6xVO1NxTziACdc5pbc/KRjQ2VUa74wcGiXufdjMN8bLbhBoDfPYxHYsbgn3yLScgmj+beQpr02Ok81hh2zkxy7AI8VUn7MhDV6tfDbH+PTo5Y6EvWYOyZ0AwERotABacMemQ7X72+t/aWSgTrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fBMJWnAQGxhY4GHmYfNJrOdpCCEIdrsjEc6Jq8C7d5o=;
 b=UplvruvxcmzC1SlY7LXNgsbNr/1Vx7du95HDrKYKCh667tZxZ2j7fHLsT/O7B0oZyf40DrYTS1rCdhEc/2WkqFB76iIIJVeJ1N3ZY0xIuxxcVG/wUQc5oqfPHV9LG8Ke3g4RSd3KCske2Owdn3AatxHmFfNArG8VlVPgyeO7hzqpj749QEx+f9dYTBExj9UXpcKFDmRAjj8ks5ubZyL1fF1WNbS9bJGgRy0u4tRTWKJrFTqFHVsTga+Mbi0WiP1w71w4aURVb7m67rOsLKylE6ltithUoDH2MMNxPH2LC2Qp9l7hq8E/hJB1rEW4LUhv0nFfdbKrGYI6q5pyOGolQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by MN0PR12MB6317.namprd12.prod.outlook.com
 (2603:10b6:208:3c2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 08:33:38 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:38 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:08 +1100
Subject: [PATCH 12/17] RDMA/uverbs: Map with the dma_shared_buf helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-12-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=3321;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=MezwcWYMQHYy941Vwiy/znRQTaZDfs4T7r215eI4sKo=;
 b=XlcBHctl9NZ3ShBWYV1rN/e3ZMiDbsL3PZRDC1MxIJ+9JZ5GEdZ1P+VYPHR1PCSLoadperKFs
 fq8j6A7YRiCDGQbMnG93i0nTG1YcezTU6dWhpxLcv0tacVIj5XLS20L
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0178.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::23) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 74a5dd51-1310-45c5-ce77-08df57617443
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|261102130727099003|11063799006|261009223027099003|261022113327099003|261026140227099003|18002099003|22082099003|261026121527099003|56012099006|921020|261102123227099003|261022105027099003|10067099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	um8+LPoDG1JQKDV+f0pvsKy4JJNJObAH6IJhEEAn5/PE5ndz7EdFG8d8bWD0Bq9+dgmUwkdaqSjP14K61zNE+1uakgrikMEtWuX07aGVPsC3NpYmdUUjtaVwromwg1E6yu01IyyqW6sGOHnLSCoCnIMrSGgJsAggZtDG4i/DGrM1UJwXPsz81coY/hFEZm1Okar8xICpNj7kPwXcBioGRP4YNaMysuNgzelUMq8ezKVRDqNZTeQS1dEcltnFA1UkKSakalI1rEqldbN3Ojdk/kGRd78hrlp6iJpWnFjKxrlm+tmcSvRZTZZht9Y4kywM9Vlo5C8E/MNiIroBVaDyLU/zLYnbhOOkqaSFlmtKUjFFhnN4D42aIVEsW1caiuZugfM0DZIWz7ydAsp5aSSWtikcfCGh1UiIqI+FOfqCUI+qrOhWa5vBwi4BioyWidDcaMMQMbpwqANahbLm4waxsLvO9MeqIK+vQU764FFClr6iFjpo1wIdMD++KxkvthWoLC65sR+tvtLbn99wWcn03i0/vwigKhvbJvv2RXxqOr+ilFCsxS5HmcaeP+HECYYFC2wdxoV/pXjRYr8OxrBNgUugdguQR5tr+meG/SPfWETxrde1vPtnUbUDqHGl+Xz7GX2iuDOijE+TtqyaCphz3wqt9Y6JCzN0gyAwaWQJdezyJxxzw3FhitfCVF1V1spgp2o7ntp3NnQauw3ToBc1ZQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(261102130727099003)(11063799006)(261009223027099003)(261022113327099003)(261026140227099003)(18002099003)(22082099003)(261026121527099003)(56012099006)(921020)(261102123227099003)(261022105027099003)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3kvMkJvRVQ1eGlEMFJZdmZIVkd2am5sQWpLY3hDSENHcldYbHoxd3cvRWEy?=
 =?utf-8?B?U2p4dW9IRGI3SFVBUmRiMVB0TDhnNmFIMEZDZFhDY2JDSUN2Zi9DeDF6QVRU?=
 =?utf-8?B?V2JONk5wQ1F5S1pPMk45NER4YmpZM2NLWkZaUVl6ZDZWM3ExTGFkenZRMkdB?=
 =?utf-8?B?dXpxdU9ob1czQTVKSEpOTW45aE9FRW84Tk1aeHBzbDNKOEpCZFNMbXZRZloy?=
 =?utf-8?B?amZ0VXM5WXdaTlhvalRxNWY5RXd6VFJWQVoyTFpzZXdkM1dYaXZhN3cveUVk?=
 =?utf-8?B?bnVLWkxaK1NoZjRRK1U5dTVpMlBoS0VERHB4dkc2alJpZklLRFd1RmlpTjdH?=
 =?utf-8?B?UmlJYWJxbkhZT2swUGdRWlk3RC8yWGYrVzlKQ0NFUGpSckJvUEE5VVRzeW0r?=
 =?utf-8?B?aDJRN3Q5cFRLQUc5aXVCb05WNDV0NjUxWW1zTjdLUC9mSEZOOThtS1FLTmsw?=
 =?utf-8?B?UXZEQ0NjdnNodngzaStZTWdYUzlhRUsvUnRPRW42ZkhBK2V3Z0VrNGFRTXR5?=
 =?utf-8?B?ODhrSVNKK2pXL1VQd2ovNkh0ZmM1MHM4NG5jYmRYU3VZZEhpVWxRNk5tdG5y?=
 =?utf-8?B?SkpjU2Rxa2RJS3JEQmUrSlNUaUZNL3VYbmJaaTh6MnQwZm9Wb1YxL3JNbWl4?=
 =?utf-8?B?d0xKOXdJRjNoZitwOTRuQkRpeUVVVktKM1ZvNDgzZE1QblkyQkNXNmc0VUti?=
 =?utf-8?B?MGZNekREeGlmV1lRVVhiT24wVXRJYjJDQjU0TnJpNCtxOVFYWlhGSGhmYXhG?=
 =?utf-8?B?dDZBNWRDZmZMMFlLcnNxaEQ3UEVsa1hERzZzTDY1UklqNll2VERFcmZYdTRq?=
 =?utf-8?B?emlaODVIYlNib2ZwUzBWeUVJa1VpQloraHlMQ3dVQ3NMV2luRHJhYndNTkR2?=
 =?utf-8?B?OHdGNE9wcjJ2cUs0TEJqWUNKNXFJZW1nUjVFUS9sb2g0L0t5ZWE2UkNUYzc2?=
 =?utf-8?B?L09kazFDZTlHb1lUL3RzMG5mZTZDY2ZOSXdPVm40akZJMW80cmo5UnRlb3VE?=
 =?utf-8?B?N2d5N2JPVkxacURPY3FZNW50Nlg5eTFLY05PQ0J1T09Tcm16Mm5YenNxR2wv?=
 =?utf-8?B?ZXJwb2dBbkk0dVdGbDJOa1U3Vm1vbnUyVG94UlNsUlZheHU4cnNJNmZIbWdR?=
 =?utf-8?B?NVlkNkZ0cjY5ZFExQklMNzlYWGFPaTBOekdVKy9acDBQMm9yWHZSNUNNdjFk?=
 =?utf-8?B?NmxxYW9pbkVXRFh5SHYwVTlQR3lOVUFLRzhxOEN3cm9mN0JkVzdCVGp3NzlV?=
 =?utf-8?B?aVNOWitOakw0WmZ2TTFMTWtyWmRsdDNHeVQvMWZOWWxQUGVpVUpNTXFDbVdR?=
 =?utf-8?B?OTEvdW5sd2JDSmZwTXhXSUg2enVCcnRnSTZRTUFnbGpmL0ZmR2NGMSs2TjdC?=
 =?utf-8?B?RzN0NnZuMCsrbm1NcUFDeEE2QmkzL1lOT243bnhScC9ocEV6aUo0YXZKVFlW?=
 =?utf-8?B?bGhIUG9wdnQyU0RiMjE4aDZLZWlDZjFLa3hHU0Z5aHBobGtuM0diMEV5eEM2?=
 =?utf-8?B?cVVGRlJXRDlPVU0wMXRVME56dkY3QU5lNnZtYThqaVo0elRtTnhJanNuOGFp?=
 =?utf-8?B?d2prNm5tZTk2WFNOaHV4V3ZGZ2d6THYzcTFVVGZDRDBCaGxuRm5jdjA3WXFD?=
 =?utf-8?B?a3B5eXpXNW9PK1o1WUt6T0ZlRFNRZUJwb2JPMVdpVmV2eUlXVmU3VnVtRjRX?=
 =?utf-8?B?TjZVTGROWnFvS1pNSDZsTHJRaTdtQ0loeDROdHJ5cmFvNWg0dmhRNmVoN0oz?=
 =?utf-8?B?aldaaUZnR0lNVnFhZ0FWd1d2UXZSalRZNEJkT0xQdkZaRXIwQWI0ZU9KK0pJ?=
 =?utf-8?B?WEdqY0NZYnUwN21sZytxK0tuRjlTVDA2S2hGUTJQVTkveDIrcGN2TU5DdS9l?=
 =?utf-8?B?WndvcHZGUUEwS1k2WE1JbEJhMythc1FoUlplRWJoMXQxaUc4VWxTZThQTXVH?=
 =?utf-8?B?WUM3dTFVc1YzQ2xzZTZsZ0djM2FvcVB2empueWcvNVczUE5PRE91eFZZVkll?=
 =?utf-8?B?TzhENzBmRjFiZzQwUkcwNTRWbVlFdkNMZEFWbk4ySGtFWTBrZ2NvdWJaaS8z?=
 =?utf-8?B?Rk9wKzM5TGFvb2JzejFRMCt5dnVub1FpRXgrRjJSZkkrY0ZUVlppS1V5bDhJ?=
 =?utf-8?B?MFVWTGRJYWJ3SDlsMGQ0d3FES2g4MjNqQ1ZJOHVSVzNkZytVam5CTXl2bGo4?=
 =?utf-8?B?VHBlWmVzSE9kZC9uWU00TVBSSjlHSTVFdm44aDBzUFEraXNzOGVURlNlSWVW?=
 =?utf-8?B?eUhoRWpqUU5CUkhEalN0bjIwMzE3bmpGM2IrOVpGWUxiTXlKb3Yxakc3WWVt?=
 =?utf-8?B?SHkwa1FkanlWOHErNTNzVHo4TFY4bzlRUTdUUTMrSUt5ZDcwc3d3Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74a5dd51-1310-45c5-ce77-08df57617443
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:38.6388
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SnXcEUP5/2zsn9bvoPjp/QBezC2DRW+Jk6k2vnHTUIt4kqNAyL0Glz8bfpMRE6Z97OwMMda9XQShyxPu+uveKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6317

Like vfio-pci, the uverbs DMA-buf is a single MMIO range with a p2pdma
provider which is mapped for each importing device by calling
dma_buf_phys_vec_to_sgt() from map_dma_buf(). However the dma_shared_buf
helpers now do that mapping for whatever type of mapping the importer
accepts.

So implement map() and unmap() instead. Mapping for iommufd is not
allowed as the importer has to pin the buffer for that, which this
exporter does not support. This removes the last caller of
dma_buf_phys_vec_to_sgt().

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/infiniband/core/uverbs_std_types_dmabuf.c | 35 ++++++++++++-----------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_std_types_dmabuf.c b/drivers/infiniband/core/uverbs_std_types_dmabuf.c
index 8d8c997a4883..02dcae4ee6a7 100644
--- a/drivers/infiniband/core/uverbs_std_types_dmabuf.c
+++ b/drivers/infiniband/core/uverbs_std_types_dmabuf.c
@@ -3,7 +3,7 @@
  * Copyright (c) 2025, NVIDIA CORPORATION & AFFILIATES. All rights reserved
  */
 
-#include <linux/dma-buf-mapping.h>
+#include <linux/dma-buf.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/dma-resv.h>
 #include <rdma/uverbs_std_types.h>
@@ -21,36 +21,37 @@ static int uverbs_dmabuf_attach(struct dma_buf *dmabuf,
 	return 0;
 }
 
-static struct sg_table *
-uverbs_dmabuf_map(struct dma_buf_attachment *attachment,
+static struct dma_shared_buf *
+uverbs_dmabuf_map(struct dma_buf_attachment *attachment, unsigned int types,
 		  enum dma_data_direction dir)
 {
 	struct ib_uverbs_dmabuf_file *priv = attachment->dmabuf->priv;
-	struct sg_table *ret;
+	struct dma_shared_buf *shared_buf;
 
 	dma_resv_assert_held(attachment->dmabuf->resv);
 
 	if (priv->revoked)
 		return ERR_PTR(-ENODEV);
 
-	ret = dma_buf_phys_vec_to_sgt(attachment, priv->provider,
-				      &priv->phys_vec, 1, priv->phys_vec.len,
-				      dir);
-	if (IS_ERR(ret))
-		return ret;
-
-	kref_get(&priv->kref);
-	return ret;
+	/*
+	 * The buffer is MMIO so the system memory types can't be mapped. It
+	 * also can't be pinned so DMA_SHARED_BUF_IOMMUFD isn't supported.
+	 */
+	types &= DMA_SHARED_BUF_P2P_DMA_LIST | DMA_SHARED_BUF_P2P_SGT;
+	shared_buf = dma_shared_buf_map(attachment->dev, dir, types,
+					priv->provider, &priv->phys_vec, 1, 0);
+	if (!IS_ERR(shared_buf))
+		kref_get(&priv->kref);
+	return shared_buf;
 }
 
 static void uverbs_dmabuf_unmap(struct dma_buf_attachment *attachment,
-				struct sg_table *sgt,
-				enum dma_data_direction dir)
+				struct dma_shared_buf *shared_buf)
 {
 	struct ib_uverbs_dmabuf_file *priv = attachment->dmabuf->priv;
 
 	dma_resv_assert_held(attachment->dmabuf->resv);
-	dma_buf_free_sgt(attachment, sgt, dir);
+	dma_shared_buf_unmap(shared_buf, false);
 	kref_put(&priv->kref, ib_uverbs_dmabuf_done);
 }
 
@@ -97,8 +98,8 @@ static void uverbs_dmabuf_release(struct dma_buf *dmabuf)
 
 static const struct dma_buf_ops uverbs_dmabuf_ops = {
 	.attach = uverbs_dmabuf_attach,
-	.map_dma_buf = uverbs_dmabuf_map,
-	.unmap_dma_buf = uverbs_dmabuf_unmap,
+	.map = uverbs_dmabuf_map,
+	.unmap = uverbs_dmabuf_unmap,
 	.pin = uverbs_dmabuf_pin,
 	.unpin = uverbs_dmabuf_unpin,
 	.release = uverbs_dmabuf_release,

-- 
2.54.0

