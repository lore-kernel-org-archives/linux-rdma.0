Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108823;
	b=Dgk47kBWzPNsZ22SesDJlCrsRZm0SjZKiOZYzPIP/RvCfdjaLTCxXcqRnmgGH8ECmLa+
	 N+LD4ERMWzjreOpyH6DcsA46eTjmiF8ji5yKZwlPZD4Cmp+EihwbKl0OoqgNYNKVffbWQ
	 w9WkJrrCbsdDUrEwMX71YclfI6w3CfIKwheix1DQ0b3O+O7GOcDINPgVEhljBMGetvCRV
	 krboqLfUH8nYqVpnOEW+ngej8ID7k+O3U6+2E+JQqy9RUUeRGTpTwf/lXJbiJ+Gy769bK
	 4Onx9D91JKWjdYplwVKV++x3hV+eKRULJy56RcRqUtXcSgbgei9e4NTeuXbODxXrOuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108823;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=vT7tgetKw4Nrcjvi4rge7+22u1U5ikhlXNnnScb00s4=;
	b=r+wBlmMKnoTkRHAMo5DvzOD2frTjyvuGuak+b7cueGxlT6Swm766NOSsJCAMsI2OeFby
	 SCN8gWrNvxF6ezAA6tl/d1wKLAhDturGS5uQlxA+RVUpg7sW098B/GctoS5bgdYO+b5KX
	 bWEJ7kqkvs0jKSmsUJvXE+y0QSaI1QA+ODY7oF2ImS/oCXfpyvbO5wZJojkKrRiPRPRFi
	 eElrN4xQM3+/E0AQR5/yJLCClztWovXQ3PjgvEOjOh91JybV/Pf85YEvd35/uecOrFcBc
	 ninwG+iMvokBn/xDKkajF2ymNvVHjSUxn3mmykRTfK7Xkm4TeDebLJGgN5hxkhW5wyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lWBqy65d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.47
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011047.outbound.protection.outlook.com [40.107.208.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8EB606A31A;
	Tue,  1 Dec 2026 07:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lWBqy65d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=psPujPyiMdK367l8nsTf2CBMEKZS1ObAjmyC3+KTmeJ8k78JrcrKxnCM7LHUctdP9VL1G8a56EqB0+uHl/NyOkIZIHz14RCdS7aIiCM0Ph7NVUU/dbeNSdsDElL7CI9QXJqTJGUINluxxO4q0I6gtsxbia4bYlz0hLhvtXlZdor1VlIoa3peNfXQKnoSEwHqwyIX7ceia1/IHHCRfYJwQxwQvBy98OmE+bJdwQQn9eEbhe+8iBaIMrQDaC500pA7rxznx95iCeH2J3ticpfToiYTaQBC5PDbCRBZFTsQ8lJNYUKKqAnTUuNjvmk9n6tlFkHs/639jkQIdRCqUDLunQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vT7tgetKw4Nrcjvi4rge7+22u1U5ikhlXNnnScb00s4=;
 b=gToQkUeQkWMK/FWVHyqNZzpmsTw7DLMUJ2do9UENC+uc/9D+uul2Nn4t9fkxLzPAAtqX5Ciurajg/PWUoPHynXqyNirFzWJScHCK1OItbBek/7ZJZ6S5yM3odRZyt2grk7zPI35G+ItIHbxnzqo+72yjoHZ2Q3TsnErWY3uiLmIAeQ9RSbw+Squ9PjSwmaWH2fIt4XKKmjcTXrZRnCyVnmTmssKIhwg/XxWE/WaAUyA9x2X0lpoCO7a4AKZMD/7gOLjw+67g6a1EGJqKPAsXMPRzpzF+vFpigQD+XXjlIZZ0oxrtNQ0ohlUzpy1e0I3qMtr1zfmHvKhSWOSmK/VnHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vT7tgetKw4Nrcjvi4rge7+22u1U5ikhlXNnnScb00s4=;
 b=lWBqy65dfR17FssTRx6E2ZvFgPXeuyoxWP9CRZPHsxS6ExZ2J+zvM+Nkn+TPOrwBLstjwJH6hq7MXqRb7Ju1GEgUTWBkaCzvX9DXRqw+W443LWg1IOgwTnPFYC376gTp1AMP87A1LSX/d5IgdvhP/FWFKZIWFUes7KtlaIBWMxho1osK8wQOVw6m2wlMzvhi1koS0mf9cofpqvoUSF61lZhmP9LCa0AC8n0JeQixthYweGP97dAIivO3sLYnU0m9vym/F57kIkfSSjANEubc2uis8rQqE4+AD/AeYQppJHQYNZV5NJgcqTadf4r3oaJ9rNd140WuJBSV3C3qoEBk7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS4PR12MB9564.namprd12.prod.outlook.com
 (2603:10b6:8:27e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:06:56 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:06:56 +0000
From: Alistair Popple <apopple@nvidia.com>
Subject: [PATCH RFC 00/16] dma-buf: Introduce dma_shared_buf and
 dma_addr_list to replace sg_table
Date: Tue, 01 Dec 2026 18:06:16 +1100
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOlxDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3ZTcxKTStPjijMSi1JR4ELPMML4iNb4o2VTX3MDMMhVEmCeaKAF
 NKChKTcusAJserRTk5qwUCxEsLk3KSk0uAZmrVFsLAAvFJyqEAAAA
X-Change-ID: 20261201-dmabuf_shared_buf_v1_xe_rc5-7069e70697a4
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
 Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=8011;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=Twbem3TCwaKWIkE647LJt9DY635YonkoMw97dYeBC2Y=;
 b=YB0zzYgDz5SCz13gbTpay+q+PuG+50CpnXuzJZYrjeNkP5UBQvXXNa79Gsu6SuZ4aMexeM8R+
 tv6sD6VuiL2AK+MMFCpqBVvmn2ni6iR2HIHLzmAA6Wapt1a7/2CZP8w
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY6PR01CA0148.ausprd01.prod.outlook.com
 (2603:10c6:10:1ba::12) To DS4PR12MB634945.namprd12.prod.outlook.com
 (2603:10b6:8:514::7)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DS4PR12MB9564:EE_
X-MS-Office365-Filtering-Correlation-Id: a1f7818c-432d-42a9-5964-08df4f79aee4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223327099003|261009220027099003|261009221727099003|261009223027099003|261009221227099003|18002099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261102130727099003|261021135927099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	glCZSqeFf61hqUFkGqWcxYMALELJyBJeOeUz4vplmmmr7qY6SEUd/NsRKfk2vr06jOcOTmlUA1ahdEREaGm+z4BZAR9Pjq6ytetVfAj8Kctl4lDYr5GoArUgJBaUNfgIhrc3A033NJBO4CxVkkWIFjtRJrgc1Jgodk7SgbUqb/RLfGq77XLpFDPE5AxkNrQtzG1gxyXqHDp/XEwabVkBbn1IKubFJXVu1+b95MVAytkcGZ5OW2YEqP1Q8nFM1TAahkzkM9NIhtGxpXmLlXxPTeOktLIo3ARu3C+tXCC0omb/9NMS7OnSh4/N63J7/QNB4wRWTNhFSQ9NakXKn0ZRzCfsQApK74va0GY4UYJUtUXlVmdn2pSgrVB1zaGTcAA5yCq/ux29MPixAxqgU4Z5Yu9FBCLFQsvXHYalpZg5g2n66AMVd+NPpd7iaOUTWFeqeyVHWwSIPBBeanEbd6kdlFiLkun7TjpI5Tl8i5x8UXrNMjSWdY0Xw/4yY1GfiwnHLTu8TgcuiO5esd75lrDv+tuDoIBuhKxIhcUmmM7mNUtO+pHoisOK7ghLBq9YqY9/74naH8cP9Iqq30aNqvPB/uvU8baT1wsjri2AQmx3sK4BBihbzjQNx1+BMDsLJx6DdOCQALeoWL22fko9ej7SDsx7/d0ka2bsDYGV4YrpY0wIgtoSOebXxrDZFIpVb7YFOIKu/VX5R3zLEz2QOYfwXQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009221227099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102130727099003)(261021135927099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b1VnNmVzelFaWDY5d3g2ZkZ6VVVzdU9PeXVBMjIyUkJETmp1TkJCbWZQMTN2?=
 =?utf-8?B?ZTFQVm90YTQ2M0t2V2VhMTBOeWVkNk1DcE1xMkVFNjRMOWpFaXA0dXhqWEN1?=
 =?utf-8?B?a3R1UXRPZEpodGpMTTNETEFGcGxqKzRZWUp1bGNUUXl6bHIwdVUrcUZiQThT?=
 =?utf-8?B?NnBJMjJmZEFLN0hDT291NG1DdU9YUU9GRUR2elNHOGx5Y1dob0JPSFpCNlJL?=
 =?utf-8?B?czl2akY3QVYrdmZqN0RLOG5zWDk1cVp1aUtIbE8vazlUSTE1ZUhlVDV5NG5E?=
 =?utf-8?B?bVZ5VmRBcnBPbnhLTjh5ZU41TkxjSUNHUlBiQkRWMjN3L2NwNHJBY0R3Si9J?=
 =?utf-8?B?eHJNWHNmZjZ2Um5zSElDVzNDZWFadThPTzJFbVFXcVo3TVkrNE5hTlh3UlF3?=
 =?utf-8?B?aVQ1d1lNWmZlc3MvcW1WUFVwOUJkTXExQng2dk5wSjg5TTkxV0JIczRqckVh?=
 =?utf-8?B?MHpBVW9KQzIreGZvQ2dDOFUwSzYyYzNTVkZjc09TQ3M4UlNUVmloS2hhM3ZT?=
 =?utf-8?B?R2ZSNmJmOUZTRUxlVE9IQnZPU3YvcElubXkrRTdDQVhWY0JGYXdvdUs2b0hN?=
 =?utf-8?B?NEorYWtzN0xxL20vSUs1K3FSdlhLbmtMc0dyNmNJbXgwYmpTR3pzZjVYSlpx?=
 =?utf-8?B?MmdTeUVpTXBLNUdMdTZVbWhGMmpIeFhQcVpxN1hpY2NjcUxRdFQ1RHE2WFFo?=
 =?utf-8?B?alZ4SDZMTndjYVNRSHMyRzJrQUZuQ0Vabnk0M2dEOTFoc1I4cEx3SzhjSDA2?=
 =?utf-8?B?MERLNUxjRTZOYityL21TNkw5Zksxb0t1RVl3cGxhbUw0cElWVGFzQm9XZms3?=
 =?utf-8?B?bzFuZ1dLZ0tFcHl0UkVKMWY1OFVVSHh6U2ZnREt1OHJaNUNEYWhwZVFyQlEx?=
 =?utf-8?B?ZnRlMFJuYUhYOHNadVhvZCtYbjF5Uzc4NUM2ZWczdUJMd2pIUVBpVVhtY0I1?=
 =?utf-8?B?ZWtsYmQ0SldGWEdkT3F5MUMyQ055V2o4dEdId0RTS01vV2lmWmc4U0h4THBq?=
 =?utf-8?B?Q04zcTRRMWVFbi9mWnQ0cHQ3N203SE1xSWhaTzJwd2tIQ0oyenk0YjBxcGRJ?=
 =?utf-8?B?L0diMzJuNk9FcmFRVVp5cTJud3A1U1BnVHY1SnBDZEhIUUZQQUxmdmQ1c3FR?=
 =?utf-8?B?TzdNRjdDK1V4NTE4YytPMmczSCtIcG95V3d4eXM5NGVQMlVuZlBZODFLRXFT?=
 =?utf-8?B?cGZ6SFRTYVhUMDJoZEtDdjFVckRYbEh6RXo5em9mZVlEYWo2cmdBZW9RamV1?=
 =?utf-8?B?UFZkb0grVzhkSERkYVAzUE0xUlVyN2NSM2d3TDFJeVpmNGE5ekQwYXQvYlFw?=
 =?utf-8?B?R0NEM0pHLzFJc0l0anZwdEFUeW9lTkc1WStyWTAzd2wyeGUwKy9jQXhmaS9M?=
 =?utf-8?B?bHFrZGZDVUIrN0hPcXd2d3k1bG5SUklSNnBoL1BKRzFpUndDK3pSNXFPSWhK?=
 =?utf-8?B?ZEV2aE8xYnZRSkw1aTJpSWRDR3hpNi9mT241aEJzRlRxenoxR1p1Z01LNC9U?=
 =?utf-8?B?MUFIajNDRnJhVmNINHd6QmtEU0sxYk45VlZGVmN5Q1FUemlWcmd2SXRZdHVr?=
 =?utf-8?B?OGIweE9iRXZNKzR1V25XbWErVWRRdk8rV1ExV2FIQlVXWUJFbVR0L0xrNnBX?=
 =?utf-8?B?ZEM3dnlreW9XYjRnV05iMEE0RWpKMlRnOFpicUFhbVBlTFIwMlpFTEYvVVFz?=
 =?utf-8?B?WDRMakdFejBCeURNdzJhbEc0SHdlMktuWmNXUGhVQjIyVTdIUzBLb2xrYjF4?=
 =?utf-8?B?ZFZSYlVuN25GcXJYeGQxWm9sN1lnN1JPSTNReGFlbWdsNG01Zmo0cnRta1Jq?=
 =?utf-8?B?SlM3RERteHVad21QZ3ZmYlM4QmorM1diWE5sTHl1L3FsMStQWEpTNURzazAy?=
 =?utf-8?B?MkwrdHlLQ1k0STE0Q3d4eXlLUWN6S3VEc2x2d2FhNGJYRnlGMDQxQVp3Y2RQ?=
 =?utf-8?B?ZDZKc0JHWG11RHd5UGljTlRaUlI0cDR2S24vUDVkYXptSnN6RXYrQ1d4TkxD?=
 =?utf-8?B?TFpmaGErOE5VY0lEOHlmaThYQUdkN0xxdmhwQkc3MWwxUVQzSEo2aWE4bEFi?=
 =?utf-8?B?SUpsRDRjS0JlNytPTGJCSzd2SGY1SjRJUnR0VHI2VzJjUmVjdlZUd0xKNVNM?=
 =?utf-8?B?MEY1RTZkZjA1YnRjVmkvOXRSaVZId3V1TStyRXhCeHpXZGRJckdHWGFqZXcr?=
 =?utf-8?B?VjRYQ2JGTHlVZ28zdUZWa3g4L21WNkVybDVIa0tKQjhiVWRES3dUUzFuenN4?=
 =?utf-8?B?NTJaM3FjYi9WNnB1UUF5YUZDdDRHQjBzMWhrZ2Y0alFINmJPYkZjN3NzNzN2?=
 =?utf-8?B?VXg0M29xWFhzemhVZ000dWpwN2hOc2JRcG1rc0V1Y1k5NXhtMG55dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1f7818c-432d-42a9-5964-08df4f79aee4
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB634945.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:06:55.9448
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xJyQooLmbCuNawKxxHtdbXqW6Yqn0rYI2lI/CTGI6SXt2dDx5eNvO37Qb4QN1Kux2t3FUR/HMNHLgJfwRJjY/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9564

This series is an RFC to assist with figuring out a path forward for
removing the sg_table usage from dma-buf whilst also removing the
private interconnect hack in iommufd. This also allows iommufd to map
other dma-bufs. As this is a prototype of the design I have not fully
tested it nor polished all the details as I'd rather get general
agreement on the direction before spending too much time doing that.

It is a simplification of the dma mapping types series [1] following the
rough plan from [2] which was not immediately NACK'ed. Instead of trying
to solve both the data-type and buffer placement problem in a single
series it focusses on the data-types and the usage model for those.
Buffer placement can be dealt with at a later time.

The Intel Xe driver is converted to the new interfaces as an example of
how an importer and exporter can be converted to not use sg_table. Other
exporters are converted as well.

The basic flow of the patches is:

1) Introduce a dma_shared_buf data-type to represent a buffer that an
   exporter wants to share via dma-buf. This contains:

   a) A list of physical locations (PCIe MMIO or system RAM) to export.
   b) An optional P2PDMA provider only if PCIe MMIO.

2) Introduce a new dma_addr_list data-type that contains a list of the
   DMA ranges importers need to program hardware. For simplicity this
   contains fields the importer shouldn't see, but that could be fixed
   if we want to proceed with this design.

3) Add helpers to convert a dma_addr_list into a sg_table which allows
   unconverted importers to continue to function with converted
   exporters.

4) Add two new dma_buf_ops - map_dma_shared_buf() and
   unmap_dma_shared_buf() - which allows exporters to return the new
   data-type instead of a table.

5) Add functions dma_buf_map_dma_list() and dma_buf_unmap_dma_list()
   that converted/new importers supporting dma_addr_list use to create
   a mapping. This handles converting the results of unconverted
   sg_table exporters to the new format.

6) Convert some exporters (vfio/pci, RDMA/uverbs and Xe) to use the
   dma_shared_buf instead of sg_tables.

7) Let iommufd map dma_shared_buf through the dma-shared-buf core.

8) Convert an importer (Intel Xe) to map via the dma-shared-buf core as
   an example.

Once all the exporter and importer conversions are done this would
permit the removal of sg_table from dma-buf entirely.

Overall I think this ends up being quite nice, and I _think_ other than
where mapping happens it addresses most of the feedback at least as I
understand it. So I would be interested in any code level comments on
what specifics should change to make it better.

In particular it deals with isolating importer and exporter data-types
from each other. Christian quite reasonably didn't want importers
obtaining physical addresses, and Jason didn't want importer specific
context being available from exporters. This creates a single layer,
called dma-shared-buf inspired by Dave, which is the only layer handling
both importer and exporter data thus isolating them from each other and
minimising the risk of abuse. It also deals with converting to/from
sg_table so that importers and exporters can be converted incrementally.

[1] - https://lore.kernel.org/dri-devel/20261120-dma_mapping_type_v4-v3-0-c0183a409bdf@nvidia.com/
[2] - https://lore.kernel.org/dri-devel/awZ_Os1pXelOGaFP@nvdebian.thelocal/

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
Alistair Popple (15):
      dma-shared-buf: Add struct dma_shared_buf
      dma-shared-buf: Add dma_shared_buf_iommu_map()
      dma-shared-buf: Add dma_addr_list_to_sgt()
      dma-shared-buf: Add dma_shared_buf_from_pages()
      dma-buf: Allow exporters to hand out a dma_shared_buf
      dma-buf: Add dma_buf_iommu_map() for IOMMU domain importers
      dma-buf: Factor out the pin and fence wait around the exporter's map
      dma-buf: Add dma_buf_map_dma_list() for DMA address only importers
      vfio/pci: Export a dma_shared_buf instead of mapping the buffer
      RDMA/uverbs: Export a dma_shared_buf instead of mapping the buffer
      dma-buf: Remove dma_buf_phys_vec_to_sgt() and dma_buf_free_sgt()
      iommufd: Map DMA-bufs through dma_buf_iommu_map()
      vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()
      drm/xe/dma-buf: Export a dma_shared_buf instead of mapping the buffer
      drm/xe: Import DMA-bufs as a DMA address list

Jason Gunthorpe (1):
      treewide: Rename dma_buf_(un)map_attachment() to dma_buf_(un)map_sgt()

 MAINTAINERS                                        |   1 +
 drivers/accel/amdxdna/amdxdna_gem.c                |   6 +-
 drivers/accel/ivpu/ivpu_gem.c                      |   6 +-
 drivers/accel/qaic/qaic_data.c                     |   6 +-
 drivers/dma-buf/Makefile                           |   3 +-
 drivers/dma-buf/dma-buf-mapping.c                  | 316 +++++---------
 drivers/dma-buf/dma-buf.c                          | 452 ++++++++++++++++++---
 drivers/dma-buf/dma-shared-buf.c                   | 348 ++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |   4 +-
 drivers/gpu/drm/armada/armada_gem.c                |  16 +-
 drivers/gpu/drm/drm_prime.c                        |   6 +-
 drivers/gpu/drm/i915/gem/i915_gem_dmabuf.c         |   8 +-
 drivers/gpu/drm/i915/gem/i915_gem_object.c         |   2 +-
 .../gpu/drm/i915/gem/selftests/i915_gem_dmabuf.c   |   4 +-
 drivers/gpu/drm/omapdrm/omap_gem_dmabuf.c          |   4 +-
 drivers/gpu/drm/tegra/gem.c                        |  14 +-
 drivers/gpu/drm/virtio/virtgpu_prime.c             |   8 +-
 drivers/gpu/drm/xe/xe_bo.c                         |  52 +--
 drivers/gpu/drm/xe/xe_bo_types.h                   |   6 +
 drivers/gpu/drm/xe/xe_dma_buf.c                    |  55 +--
 drivers/gpu/drm/xe/xe_ggtt.c                       |   2 +-
 drivers/gpu/drm/xe/xe_pt.c                         |   4 +-
 drivers/gpu/drm/xe/xe_res_cursor.h                 |  78 ++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c               | 117 ++----
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h               |  13 +-
 drivers/gpu/drm/xe/xe_vram.c                       |  21 +
 drivers/gpu/drm/xe/xe_vram.h                       |   2 +
 drivers/iio/industrialio-buffer.c                  |   6 +-
 drivers/infiniband/core/umem_dmabuf.c              |   8 +-
 drivers/infiniband/core/uverbs_std_types_dmabuf.c  |  37 +-
 drivers/iommu/iommufd/io_pagetable.c               |   1 +
 drivers/iommu/iommufd/io_pagetable.h               |  27 +-
 drivers/iommu/iommufd/iommufd_private.h            |   8 -
 drivers/iommu/iommufd/pages.c                      | 219 +++++-----
 drivers/iommu/iommufd/selftest.c                   |  66 +--
 drivers/media/common/videobuf2/videobuf2-core.c    |   2 +-
 .../media/common/videobuf2/videobuf2-dma-contig.c  |   8 +-
 drivers/media/common/videobuf2/videobuf2-dma-sg.c  |   4 +-
 .../media/platform/nvidia/tegra-vde/dmabuf-cache.c |   6 +-
 drivers/misc/fastrpc.c                             |   6 +-
 drivers/nvme/host/pci-dmabuf.c                     |   6 +-
 drivers/usb/gadget/function/f_fs.c                 |   4 +-
 drivers/vfio/pci/vfio_pci_dmabuf.c                 |  73 +---
 drivers/xen/gntdev-dmabuf.c                        |   8 +-
 include/linux/dma-buf-mapping.h                    |  21 +-
 include/linux/dma-buf.h                            |  69 +++-
 include/linux/dma-shared-buf.h                     |  88 ++++
 include/linux/vfio_pci_core.h                      |   3 -
 io_uring/zcrx.c                                    |   6 +-
 net/core/devmem.c                                  |   8 +-
 50 files changed, 1462 insertions(+), 776 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-dmabuf_shared_buf_v1_xe_rc5-7069e70697a4

Best regards,
--  
Alistair Popple <apopple@nvidia.com>

