Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978062;
	b=Xw8Z0lIifRCbILe7/cWKqodtb1GLJ/bTxxPR9XWSB+t7gwfft+8QbIB4z0U57sJhZ+pS
	 lzuTamuWDDwtvPHubknvGha4z4KjZzjh0QO/k118D2uRwr+J2mKb6zjLF/MnvkilpMzEo
	 WyngAWOb0pxXf2yUlT/Th4tYPAWs6WyShsZkd1rFprEa4XBjbLy5e/CuR9pW7BR4Xko8a
	 JcuX2WDRVN6rvlrBtW0c8TVkEq7PbbkV77B6f3DLaURRumVfYbz3cv6aedbB3MkA81lAA
	 nsBsIi5iVgFbo+8ZfEKNeqJTZiysrDkjCjxLvknJSQa4yJAGd5ZhxcmARGzjfiX2oKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978062;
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
	bh=z2q3LAQOQeHWN3etYa0bFytFy4oy2pyfAE9C/Cilg/w=;
	b=y/a8FZttD54rNeMmkpfUcFQuAoyH7CNbHhfkiI5cOyD+yuUub2DWD1c+hHYqQ/7HnOYf
	 V47TosZ6fleJzf/NHyqBjVB1hFsiaDYL9Szx+oQ4EovI/BSsCQp47zMtY5jJgpZTXRwIs
	 rwVTp2291dy3l3GR6HVtqMdWk2eTVplsRIe+vJT1LzcDPguJWVkwwOiNZxHq3jkFQdtHa
	 xIIZB2KsOLItxPPKOTI9ld1S0udhdq2dd/nBZDU5hug9GOgtVRKe9u4tDp+tCJ8DPyvGm
	 il8Iw6z0Vzq4Hok7T4s101SldKb5hW39S6zzF+N3c/nnyTBo7hDV3SfM0bcmHWCIVVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="mDqbI/Ws";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010028.outbound.protection.outlook.com [52.101.46.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B5F606A68A;
	Fri, 11 Dec 2026 08:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B5F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mDqbI/Ws
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BFkzdzelt8ohNZ7rkRCnPqPtPS1Onb1k0dAKsRx9iNjeXHyjDH33zIhLkNFjat9pNvGXPFxFPPRe3Y07Cnayd79aa0hHRxcjvqexbFF8gNrzwNxmnsI5jJbVwScBZV8v07UpuToE7U0mTGSLFRrULiK1AQUC7t2P4CVW97ULEUFclvHDFYVin5TEy37nZSj+ASEIhsRLlutM4S0DQRORnsnAgAvU2MQEUvfMVr1IKaLl959H9N9aziinpY2cKpGSWBa65MAJwWtJ0BgAmV9E6DNYHKpmmaknaY5s7npBdm47Mh3k/xE4JDGRAe5qzsXTbGwugIiZmxzAorjqbrTolg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z2q3LAQOQeHWN3etYa0bFytFy4oy2pyfAE9C/Cilg/w=;
 b=eI4ct15rTTOxI4DJJj3RpZ0+3l0OTSHE/m/8qt7AoI1SJP2VhUQgtoOBjZgPx+Md9MHl7rPylHc5gtsxZ4fCLTkxPVfuOI1C5RQ1uHvb2zOv36dDAO/RzHkJqSfMCHUGsEi0FICRk4cjirSAOPizrJ9Phq/IQQ0JgomFUPDoa8BwOm90GO27SaMR5TACSR78zDO/km2BHnZK1xXQPM2w/3U+jlrWzq27b2f8SocHR1vvGYfLItl8LgNiZ99+bBBgWXjkKWZb1gLxkrcorCMoyTYf+mtaG+FIU5jyQ6CKM2To8pnzXnkBBKOh8Q6i/j2R7Qo0kbPGAj7xYNFj7Jg9UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z2q3LAQOQeHWN3etYa0bFytFy4oy2pyfAE9C/Cilg/w=;
 b=mDqbI/Ws3RygxwDcFygtjxR1DKhX5hV4EzDhayJDx0AdoSpdV/EJa4yl0RtyH99gpAGUjne4uxZBlHbHkMjswY2rHb+PNFgU8sf/uiIWs4kl1PwK6pb5eaQvUdEk1QsgUFTXlbHILp651y+HqeKdHjDhQrYRryt+MMbmQGAZObWraMT7q5/JmHTf9zUFgKxVTd2/xJj9BadgviaZlO/z/E42uNGYTwSIYoZXBar8jc1x93GjY6WMGHmwUHai6kitMnffkTEu/xvTAb1N2dEvwcF/qHCASpEz4V/58NQ6lUPVnCaCjPrrzD0LaK+dSKK13xIPYIl30MheIgMxRPdCnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:34:05 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:34:04 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:13 +1100
Subject: [PATCH 17/17] drm/xe: Import DMA-bufs as a DMA address list
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-17-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=13523;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=fmQGQWYm/woOkJeE4RZ/g4Ps+DDBiF3GoK0NxeXzEiM=;
 b=Xk4xD7J80EU8b/mWjpathVbosCrTfddJLL70li7n7gZ/EOU3wholf3SFfcoOMl2ZQL5QlGMMJ
 cbNKdCRFZ5DCclRjD12zFd/CC3mDszXV3pc4HEQIIHcTia7PH7jNyUO
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0026.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:202::19) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DS7PR12MB6357:EE_
X-MS-Office365-Filtering-Correlation-Id: b685dd70-f7ab-4f53-0cb3-08df576183d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|6133799003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	a1ix+CkCSRM2VnpIpwV0EobHXZ9Z8ajCPuVtmERNvVyyL2EB26bR9faqHbdBA8DjVQWLqedn8WsbA5zLW8C87oKsrLLApAYmSEVmXLQeodlgo1YSJbpTts0xwHTC3qpWFZ6o8L1fzTJBAtJYZF+XrwK3+XtMxXLvEEDMidaZlgLlGvUpxtjWqYGaGwPzosgDITpiLulvBiIY7dSJqMzvwleRbqzS1cfc5zKhcu7aolZJV2kcqCTrsN0DFLMFQxH/RhGMmu0oj39F2VA0H3g/0bdaQ36LuVMlwyY7LupueQoNDjdAZIwA7bV9UGAV3lekxRxZ5y72j7t5rFLRBMvfQtenc+EGawoEdGZon4Siz3b3B7jeoZZ4QQRIJwSI4ClhjkUKhf+KhbXwbVEhyuywZWI21le3N2u5qixYPVE2rESUWFmvsPhHqyw1BxfQId9faN8pb+Yuli4ddwol3KRACw4+FfvOcL/uH0EvZh50bllbpTpzthlrRTsweLuHBcDk4rR/ZKunA2YuxXVSpl6Q8cBUKEP8I8PFA1CTaDPKIutq+dHvUCe/HWSZR4/1q7GxNtNlRUiuTrvs1fut8kFlf6NhpsahWOnnrvrqAdruQLGOFrURAURgUUo/1/WDtcbLBl67Gp+HMt7Tgo7IPkThaXI6MyUNBdwIT7yrm5IrbmA2Tcx7/rYG5w9h1THTHanwMxUaWnx56YUhKvla0S3FAg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(6133799003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dlhoTzZLUGlNbkNiUG1FWlF5bW1JczRkVStWNHFpRXY1SmVOWDI0UmJ2RlB0?=
 =?utf-8?B?STJiRFJnd3BQbysxbkMvT0xLZTJyUGxSbWIyY0gvb3JZN0xCZ1J1R2ZkckVN?=
 =?utf-8?B?LzcvZmJ6c29vMCtuSERiQThneXRlSCtsRCt3b1B5QkNUU09NUmM5a1BGeUgv?=
 =?utf-8?B?VDYwODZuUjErUFNRYVBFa1NBU2ZERGYrN2l3RUREV1V6Q2c5cEw3elB2RHov?=
 =?utf-8?B?T3J3NjE0R2h3dUpCOVFQRUxyem0rNjFXZjdkRzhWZ090ZkUzS1dMcTdPUys5?=
 =?utf-8?B?WW0rZEZwVTdVM1l4SmRad1Y3MytDc2dTRWtMbVc4V0c0ZDd0U2ZTdFNDUUNO?=
 =?utf-8?B?aFRjcUhNQzNWN2xubWhOeFRJclY3OVkzWStXc3dNSkc1N1VtR2hFSVJYRlZr?=
 =?utf-8?B?RURya09YaHVldGxiUWlFYmlWWHpDOFRoQTYveGxuVEJZTTQ2NU51eUd0Wno5?=
 =?utf-8?B?V2VXS2lweDlVaHBxbG5FeXZrN2NCdS9wdDhVWk93WHVkT0dOKzF0UUY2eU5E?=
 =?utf-8?B?MmRNclNkSG90OHhabjFGWG93QlV6MHk0WVRvempqemdYcFVpUHFrTDdzMWl1?=
 =?utf-8?B?ZTRnZDhOVWUxM25oZ1gxMEhlb09qTWJxRkg4L2FScVRRS1d5OVhNdGFtV3Fp?=
 =?utf-8?B?S3hNVEJNZUV4ZzV0Yi8rbm9aaVJ2cEVOR1hWS2duL0VSNzlobjBPUFkraW5l?=
 =?utf-8?B?Y0psS0JXbGJaOEtvb2hEWUYzRlhJdldTU2U4b1QzamFpMVpiK3lQTTl2RDhr?=
 =?utf-8?B?QXhuUzF6OUc5YmhpbmdVdzRpZVlQNW1kSGxWN3BzQ2NwU1dabFd3dEYwZERs?=
 =?utf-8?B?Z0d1UkR2NkhwZjhZT3h6RncvUmVXZGhpa3grczE4Q2ZmWGVpSjZhbHloMFJK?=
 =?utf-8?B?bG9iaGxGZkg2K1VPbWNxbEpxZWEzU1JMakxvcUIyQTBoczNUSkpPMk5hNE1k?=
 =?utf-8?B?ZVkwNUxlcE9yUjVTczg5V3dpR3l5L0ZXbGdJVVhSTU5PZ3ZCamIrNmdobDRw?=
 =?utf-8?B?N1JabXk0SFVGUnhaT0dtZVJtTE56QWs1WGhDc2Y1WHhIUThBSHUrTThPdVh6?=
 =?utf-8?B?RVdoK3JRN0wrODJEWk1mVU9YM3oyVGpNRjA2ajZNSkVZblpuNkZEay9VRmZi?=
 =?utf-8?B?TGF6dDNSYkRpbmpZaFVyT0tVWnlYSGlxYXdiWE9mWWdYejVLaGdwSUZscjhW?=
 =?utf-8?B?UkFDT2tUN1kzTURsdW44QzdHOVA2bXM3czFiRCtEbHc4TzVGSlpReFdYNWRi?=
 =?utf-8?B?SVF5UlpkMUw0dE9jUmlndlFTMUFZKzFiUFhXMU5SY2x4cUl5NS8yeEFlMHVO?=
 =?utf-8?B?aW9mV05PLzlVNGtJN1ZMR0Rwb05QdHdqVmJ0WmViNTZvbGZTcEJoVlhEbThl?=
 =?utf-8?B?dytQMGh5RVdaRndHUmpyT2hIa3dqTitXZERRNUtjeWdGRHp5QjdJbXExNm1H?=
 =?utf-8?B?YXU4a05TeFdZbENNczAzQUZNMEpsVkRwNXZWUzY5Y3Bmak5NbzdKSC8zZmpH?=
 =?utf-8?B?TGZDaVE0OWV1OU05Tk55YjhyOTlvQVpBcURKQ2xXUlFNM3JsdTRFWGVrTUtz?=
 =?utf-8?B?bGVzbTM5UWRNQ0RkYnlRWHFwNU9ZWWpwd1pmYVBxd3g2QW1kQVorRXh3MnFa?=
 =?utf-8?B?MkJTWDc2b2lDbzk3QktuSElYNWtReUFSd0YrWXJBSzdyYS93K29MTE44WEJk?=
 =?utf-8?B?M01HTWdXN2s3RWk1bjdCT1ZOL2lnaW9NOTFMczdENUVBYVhReldnaXAwT3Yy?=
 =?utf-8?B?KzRKV1dncU1zRGpHcm1CNXVWQm9qWnZNVk9PaU1XaEdZampFY09ORENoVXp3?=
 =?utf-8?B?c1FoQkttY3JJS01xRjNxeXl1UGVmd3FGWW9mZEFSMlVnbjB0Z0JiZHJrUFRJ?=
 =?utf-8?B?aUp0UDZpejI4Z25BZjRBVE5GTHdIOTJVTHFvZnhKeDZsSGJLRjV0em1Cb0Rr?=
 =?utf-8?B?S2Rmb0Z4RHpVK0JpaTUyM2ovM0JROFFBWGFnN0pCa001bjZwWVdyMk1ZR3Rq?=
 =?utf-8?B?OThQMW1sY0hHSnJyY0NKU0dPU3lqOUxKcHIrcjVzZzRnM2NhRmxXSlN0TWZ5?=
 =?utf-8?B?L28vMG5IN0REVGZPS0YrTGZ4bUhQb3YyaTBOVzd0N2dwNHVBRGVad1lqbTl1?=
 =?utf-8?B?ZlJVbndieVBIK29YbmRYWDJ4V0pOcFo2U3RmUlhiQnlQU3dFRzV5b01nK01n?=
 =?utf-8?B?Tk4vMWdrdlpYYkZVMGl2L3VNdUk1K01VWk41VWp0dWtWL0NFZzB5RVlZUGF4?=
 =?utf-8?B?aGtXN0IwNzZHdG84RElHSGQ5NUFSSTV0cXdiQnJIWjZ1enZTUVNHRVExL2xH?=
 =?utf-8?B?MEtCZUFJSXlhZGwxbTUrSE9DWnpiMHdJbHVzN0s4VGNCdUV5NXBpdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b685dd70-f7ab-4f53-0cb3-08df576183d6
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:34:04.7439
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h/3KPVj29433B0jjPfWKwx36eByTpIRcoNxHwZzxFPyfXN9Muj7htM+4N635RA0flR/xHyu+JZCg7D8RyZXIcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

Xe maps an imported DMA-buf with dma_buf_map_sgt() and keeps the
sg_table as the backing of the buffer object. However the only thing it
ever reads from the table is the DMA address and length of each entry,
which the resource cursor walks when the buffer is bound to a VM or
mapped into the GGTT.

Map the attachment with dma_buf_map_shared_buf() instead, accepting a
DMA_SHARED_BUF_DMA_LIST or a DMA_SHARED_BUF_P2P_DMA_LIST. Either is just
the DMA address ranges of the buffer, whether the exporter has it in
system memory or in the VRAM of another device. The mapping and the list
read from it are kept in struct xe_bo for as long as the buffer is
mapped.

Add xe_res_first_bo_dma() to start a walk over either the list of an
imported buffer or the sg_table of a buffer's own pages, and use it
where an imported buffer can turn up: binding to a VM, mapping into the
GGTT and xe_bo_addr(). The other users of xe_bo_sg() only ever see
buffers which Xe allocated itself so they are left alone.

An exporter which does not implement map() has no DMA address list to
give and fails the mapping with -EOPNOTSUPP. Fall back to
dma_buf_map_sgt() for those, keeping the sg_table in the TTM buffer
object as before, so that Xe keeps working with every exporter.

Signed-off-by: Alistair Popple <apopple@nvidia.com>

---

Note it wouldn't be too difficult to remove sg_table usage entirely
and instead use a dma_shared_buf. However this change is meant as an
example for how drivers could be switched to the new interface, so I
haven't done that.
---
 drivers/gpu/drm/xe/xe_bo.c         | 90 +++++++++++++++++++++++++-------------
 drivers/gpu/drm/xe/xe_bo_types.h   | 14 ++++++
 drivers/gpu/drm/xe/xe_ggtt.c       |  2 +-
 drivers/gpu/drm/xe/xe_pt.c         |  4 +-
 drivers/gpu/drm/xe/xe_res_cursor.h | 78 +++++++++++++++++++++++++++++++++
 5 files changed, 154 insertions(+), 34 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 14b71d951659..0a447bd1fe23 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -843,6 +843,35 @@ static int xe_bo_trigger_rebind(struct xe_device *xe, struct xe_bo *bo,
 	return ret;
 }
 
+/* Returns true if an imported dma-buf is mapped as a DMA list or sg_table */
+static bool xe_bo_dmabuf_mapped(struct xe_bo *bo)
+{
+	struct ttm_buffer_object *ttm_bo = &bo->ttm;
+
+	return bo->shared_buf ||
+	       (ttm_bo->type == ttm_bo_type_sg && ttm_bo->sg);
+}
+
+/* Unmap an imported dma-buf if it is mapped */
+static void xe_bo_unmap_dmabuf(struct xe_bo *bo)
+{
+	struct ttm_buffer_object *ttm_bo = &bo->ttm;
+	struct dma_buf_attachment *attach = ttm_bo->base.import_attach;
+
+	if (bo->shared_buf) {
+		dma_buf_unmap_shared_buf(attach, bo->shared_buf);
+		bo->shared_buf = NULL;
+		bo->dma_list = NULL;
+	} else if (xe_bo_dmabuf_mapped(bo)) {
+		struct xe_ttm_tt *xe_tt = container_of(ttm_bo->ttm,
+						       struct xe_ttm_tt, ttm);
+
+		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
+		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
+	}
+}
+
 /*
  * The dma-buf map_attachment() / unmap_attachment() is hooked up here.
  * Note that unmapping the attachment is deferred to the next
@@ -856,37 +885,49 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 			     struct ttm_resource *new_res)
 {
 	struct dma_buf_attachment *attach = ttm_bo->base.import_attach;
-	struct xe_ttm_tt *xe_tt = container_of(ttm_bo->ttm, struct xe_ttm_tt,
-					       ttm);
+	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
 	bool device_unplugged = drm_dev_is_unplugged(&xe->drm);
+	struct dma_shared_buf *shared_buf;
 	struct sg_table *sg;
 
 	xe_assert(xe, attach);
 	xe_assert(xe, ttm_bo->ttm);
 
 	if (device_unplugged && new_res->mem_type == XE_PL_SYSTEM &&
-	    ttm_bo->sg) {
+	    xe_bo_dmabuf_mapped(bo)) {
 		dma_resv_wait_timeout(ttm_bo->base.resv, DMA_RESV_USAGE_BOOKKEEP,
 				      false, MAX_SCHEDULE_TIMEOUT);
-		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
-		ttm_bo->sg = NULL;
+		xe_bo_unmap_dmabuf(bo);
 	}
 
 	if (new_res->mem_type == XE_PL_SYSTEM)
 		goto out;
 
-	if (ttm_bo->sg) {
-		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
-		ttm_bo->sg = NULL;
-	}
+	xe_bo_unmap_dmabuf(bo);
+
+	/* Accept both as the exporter's buffer may be VRAM or system memory */
+	shared_buf = dma_buf_map_shared_buf(attach,
+					    DMA_SHARED_BUF_P2P_DMA_LIST |
+					    DMA_SHARED_BUF_DMA_LIST,
+					    DMA_BIDIRECTIONAL);
+	if (!IS_ERR(shared_buf)) {
+		bo->shared_buf = shared_buf;
+		bo->dma_list = dma_shared_buf_dma_list(shared_buf);
+	} else if (PTR_ERR(shared_buf) == -EOPNOTSUPP) {
+		struct xe_ttm_tt *xe_tt = container_of(ttm_bo->ttm,
+						       struct xe_ttm_tt, ttm);
 
-	sg = dma_buf_map_sgt(attach, DMA_BIDIRECTIONAL);
-	if (IS_ERR(sg))
-		return PTR_ERR(sg);
+		/* Fall back to an sg_table for legacy exporters */
+		sg = dma_buf_map_sgt(attach, DMA_BIDIRECTIONAL);
+		if (IS_ERR(sg))
+			return PTR_ERR(sg);
 
-	ttm_bo->sg = sg;
-	xe_tt->sg = sg;
+		ttm_bo->sg = sg;
+		xe_tt->sg = sg;
+	} else {
+		return PTR_ERR(shared_buf);
+	}
 
 out:
 	ttm_bo_move_null(ttm_bo, new_res);
@@ -1749,12 +1790,8 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
 	if (tt) {
 		struct xe_ttm_tt *xe_tt = container_of(tt, typeof(*xe_tt), ttm);
 
-		if (ttm_bo->type == ttm_bo_type_sg && ttm_bo->sg) {
-			dma_buf_unmap_sgt(ttm_bo->base.import_attach,
-					  ttm_bo->sg,
-					  DMA_BIDIRECTIONAL);
-			ttm_bo->sg = NULL;
-			xe_tt->sg = NULL;
+		if (xe_bo_dmabuf_mapped(bo)) {
+			xe_bo_unmap_dmabuf(bo);
 		} else if (xe_tt->sg) {
 			dma_unmap_sgtable(ttm_to_xe_device(ttm_bo->bdev)->drm.dev,
 					  xe_tt->sg,
@@ -1863,15 +1900,7 @@ static void xe_ttm_bo_delete_mem_notify(struct ttm_buffer_object *ttm_bo)
 	 * Object is idle and about to be destroyed. Release the
 	 * dma-buf attachment.
 	 */
-	if (ttm_bo->type == ttm_bo_type_sg && ttm_bo->sg) {
-		struct xe_ttm_tt *xe_tt = container_of(ttm_bo->ttm,
-						       struct xe_ttm_tt, ttm);
-
-		dma_buf_unmap_sgt(ttm_bo->base.import_attach, ttm_bo->sg,
-				  DMA_BIDIRECTIONAL);
-		ttm_bo->sg = NULL;
-		xe_tt->sg = NULL;
-	}
+	xe_bo_unmap_dmabuf(bo);
 }
 
 static void xe_ttm_bo_swap_notify(struct ttm_buffer_object *ttm_bo)
@@ -3453,8 +3482,7 @@ dma_addr_t __xe_bo_addr(struct xe_bo *bo, u64 offset, size_t page_size)
 	if (!xe_bo_is_vram(bo) && !xe_bo_is_stolen(bo)) {
 		xe_assert(xe, bo->ttm.ttm);
 
-		xe_res_first_sg(xe_bo_sg(bo), page << PAGE_SHIFT,
-				page_size, &cur);
+		xe_res_first_bo_dma(bo, page << PAGE_SHIFT, page_size, &cur);
 		return xe_res_dma(&cur) + offset;
 	} else {
 		struct xe_res_cursor cur;
diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
index 8ec4a01a0092..7e5376ec5901 100644
--- a/drivers/gpu/drm/xe/xe_bo_types.h
+++ b/drivers/gpu/drm/xe/xe_bo_types.h
@@ -17,6 +17,8 @@
 #include "xe_device_types.h"
 #include "xe_ggtt_types.h"
 
+struct dma_addr_list;
+struct dma_shared_buf;
 struct xe_device;
 struct xe_mem_pool_node;
 struct xe_vm;
@@ -39,6 +41,18 @@ struct xe_bo {
 	struct xe_bo *parent_obj;
 	/** @dma_buf: Imported dma-buf ref to keep its resv alive. */
 	struct dma_buf *dma_buf;
+	/**
+	 * @shared_buf: Mapping of an imported dma-buf when it is mapped as a
+	 * DMA address list, NULL otherwise. Buffers from legacy exporters are
+	 * mapped as an sg_table stored in the TTM buffer object instead.
+	 * Protected by the BO dma_resv.
+	 */
+	struct dma_shared_buf *shared_buf;
+	/**
+	 * @dma_list: DMA addresses of @shared_buf, NULL if @shared_buf is NULL.
+	 * Protected by the BO dma_resv.
+	 */
+	const struct dma_addr_list *dma_list;
 	/** @flags: flags for this buffer object */
 	u32 flags;
 	/** @vm: VM this BO is attached to, for extobj this will be NULL */
diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index b7c55dc8a0bb..21ea116a5f1c 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -741,7 +741,7 @@ static void xe_ggtt_map_bo(struct xe_ggtt *ggtt, struct xe_ggtt_node *node,
 	if (!xe_bo_is_vram(bo) && !xe_bo_is_stolen(bo)) {
 		xe_assert(xe_bo_device(bo), bo->ttm.ttm);
 
-		for (xe_res_first_sg(xe_bo_sg(bo), 0, xe_bo_size(bo), &cur);
+		for (xe_res_first_bo_dma(bo, 0, xe_bo_size(bo), &cur);
 		     cur.remaining; xe_res_next(&cur, XE_PAGE_SIZE))
 			ggtt->pt_ops->ggtt_set_pte(ggtt, end - cur.remaining,
 						   pte | xe_res_dma(&cur));
diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index aeeac0f1ab83..b745de5210df 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -887,8 +887,8 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
 			xe_res_first(bo->ttm.resource, xe_vma_bo_offset(vma),
 				     xe_vma_size(vma), &curs);
 		else
-			xe_res_first_sg(xe_bo_sg(bo), xe_vma_bo_offset(vma),
-					xe_vma_size(vma), &curs);
+			xe_res_first_bo_dma(bo, xe_vma_bo_offset(vma),
+					    xe_vma_size(vma), &curs);
 	} else if (!range) {
 		curs.size = xe_vma_size(vma);
 	}
diff --git a/drivers/gpu/drm/xe/xe_res_cursor.h b/drivers/gpu/drm/xe/xe_res_cursor.h
index c3a037e5f34e..9fa7f8524ea4 100644
--- a/drivers/gpu/drm/xe/xe_res_cursor.h
+++ b/drivers/gpu/drm/xe/xe_res_cursor.h
@@ -24,6 +24,7 @@
 #ifndef _XE_RES_CURSOR_H_
 #define _XE_RES_CURSOR_H_
 
+#include <linux/dma-buf.h>
 #include <linux/scatterlist.h>
 
 #include <drm/drm_pagemap.h>
@@ -57,6 +58,8 @@ struct xe_res_cursor {
 	struct scatterlist *sgl;
 	/** @dma_addr: Current element in a struct drm_pagemap_addr array */
 	const struct drm_pagemap_addr *dma_addr;
+	/** @dma_range: Current range of a struct dma_addr_list */
+	const struct dma_vec *dma_range;
 	/** @mm: Buddy allocator for VRAM cursor */
 	struct gpu_buddy *mm;
 	/**
@@ -93,6 +96,7 @@ static inline void xe_res_first(struct ttm_resource *res,
 {
 	cur->sgl = NULL;
 	cur->dma_addr = NULL;
+	cur->dma_range = NULL;
 	if (!res)
 		goto fallback;
 
@@ -172,6 +176,21 @@ static inline void __xe_res_sg_next(struct xe_res_cursor *cur)
 	cur->sgl = sgl;
 }
 
+static inline void __xe_res_dma_list_next(struct xe_res_cursor *cur)
+{
+	const struct dma_vec *range = cur->dma_range;
+	u64 start = cur->start;
+
+	while (start >= range->len) {
+		start -= range->len;
+		range++;
+	}
+
+	cur->start = start;
+	cur->size = range->len - start;
+	cur->dma_range = range;
+}
+
 /**
  * __xe_res_dma_next() - Advance the cursor when end-of-segment is reached
  * @cur: The cursor
@@ -222,11 +241,61 @@ static inline void xe_res_first_sg(const struct sg_table *sg,
 	cur->remaining = size;
 	cur->size = 0;
 	cur->dma_addr = NULL;
+	cur->dma_range = NULL;
 	cur->sgl = sg->sgl;
 	cur->mem_type = XE_PL_TT;
 	__xe_res_sg_next(cur);
 }
 
+/**
+ * xe_res_first_dma_list - initialize a xe_res_cursor with a DMA address list
+ *
+ * @list: DMA address list of an imported dma-buf to walk
+ * @start: Start of the range
+ * @size: Size of the range
+ * @cur: cursor object to initialize
+ *
+ * Start walking over the range of allocations between @start and @size.
+ */
+static inline void xe_res_first_dma_list(const struct dma_addr_list *list,
+					 u64 start, u64 size,
+					 struct xe_res_cursor *cur)
+{
+	XE_WARN_ON(!list);
+	XE_WARN_ON(start + size > list->size);
+	cur->node = NULL;
+	cur->start = start;
+	cur->remaining = size;
+	cur->size = 0;
+	cur->dma_addr = NULL;
+	cur->sgl = NULL;
+	cur->dma_range = list->ranges;
+	cur->mem_type = XE_PL_TT;
+	__xe_res_dma_list_next(cur);
+}
+
+/**
+ * xe_res_first_bo_dma - initialize a xe_res_cursor with the DMA addresses of
+ * a buffer object
+ *
+ * @bo: buffer object to walk, which must not be in VRAM or stolen memory
+ * @start: Start of the range
+ * @size: Size of the range
+ * @cur: cursor object to initialize
+ *
+ * Start walking over the range of allocations between @start and @size.
+ * Walks the DMA address list of an imported dma-buf if it is mapped as one
+ * and the sg_table of the buffer object otherwise.
+ */
+static inline void xe_res_first_bo_dma(struct xe_bo *bo, u64 start, u64 size,
+				       struct xe_res_cursor *cur)
+{
+	if (bo->dma_list)
+		xe_res_first_dma_list(bo->dma_list, start, size, cur);
+	else
+		xe_res_first_sg(xe_bo_sg(bo), start, size, cur);
+}
+
 /**
  * xe_res_first_dma - initialize a xe_res_cursor with dma_addr array
  *
@@ -255,6 +324,7 @@ static inline void xe_res_first_dma(const struct drm_pagemap_addr *dma_addr,
 	cur->dma_addr = dma_addr;
 	__xe_res_dma_next(cur);
 	cur->sgl = NULL;
+	cur->dma_range = NULL;
 	cur->mem_type = XE_PL_TT;
 }
 
@@ -296,6 +366,12 @@ static inline void xe_res_next(struct xe_res_cursor *cur, u64 size)
 		return;
 	}
 
+	if (cur->dma_range) {
+		cur->start += size;
+		__xe_res_dma_list_next(cur);
+		return;
+	}
+
 	switch (cur->mem_type) {
 	case XE_PL_STOLEN:
 		/* Just advance within the contiguous region. */
@@ -339,6 +415,8 @@ static inline u64 xe_res_dma(const struct xe_res_cursor *cur)
 		return cur->dma_start + cur->start;
 	else if (cur->sgl)
 		return sg_dma_address(cur->sgl) + cur->start;
+	else if (cur->dma_range)
+		return cur->dma_range->addr + cur->start;
 	else
 		return cur->start;
 }

-- 
2.54.0

