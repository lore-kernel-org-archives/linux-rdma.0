Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108919;
	b=DpWmugBwMRiGRaFW6+DYqmdp4lI2AK2NoNqnZ68N5QKHhN0IS1E/2M8e1xiFbQgUPXP9
	 By68EjuydIWUXDlHRYLV4vZvkRJwEKmE3lYV4+ljB5sgJRekAyqY+pmDgrmyk4IzXmGRE
	 7k58xFh9HasFGnNVyZbSrUX1kgz+LCTjHbhKpnE+gR1gkVQ4a7kef47PtDw+oZuad4z9w
	 e3jAFksnE7yKtvuaCbX6NC+lFyNvdbMDubX6ZyGotmWovyzLnPXpBOYUQSzY057lN32PS
	 r0lQPRDz2/INgTU6XXPyKSK+gS6c+3KecN+PXzNZW9tGqvGkxmb6eDxEmF1NK+/gc0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108919;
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
	bh=tNgLKi3EVrjULDkdPrDSMSZ5E6xxZCp+HCa+nsUAzwA=;
	b=sWI4WP6Y0F4g53aM8VOilPczVtZUox26OWxTuksr71Yp9TdzHwROOX2Lh7g3A+9zHtyQ
	 4I/nnwqebzwAjteESj9FUFqNA+pP0N1Zt6PV1Dlqy4vedPDPnbWADWpks9ahWkw9MhiQo
	 whFhy2LaIR2bCy8YxiqXYX0+m33Ee4g5LynFhry6o5H9U3OnQgwkCha2n8bRblICDV2Yu
	 LitCNR/CgFODKrp8oD5TKoYrH2um0tIoFUSwvw8rprt5l+VUpdfgGm75D3E0RAZh6UFIW
	 qpZDgC4RNyyREXwexpxHVgreONjPliAA54dqqpUh0C497JFy22p4w7CMbtyJxQwB7Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pYwilP5W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A5F606A69E;
	Tue,  1 Dec 2026 07:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A5F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pYwilP5W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vc8Au1ErUQxwYgTY7l7WyyTFcI5s2tBXIeTeF7HYw2r9Fr1+79woBwP6JdCTyLneN0kWY4JHaZ1pRPQ4Kf2NySrVqQJXJinYclduFrCtWgSqRrNqy1pncJM2RDQ8iVCrx9krLAdojQShtQf9UVCoJguEHzjv93/4lPZLAKxid+ft2vma3A37bESILo05G0HJ44eLLTwGyG0EhqtwPwsYLM1nsk6E/BuQdNON/SkC9478se524W3XQe4BGhMQ83NZ0xs1PZw5S4js8niso+iTUsYbebbKp/s8zLuMIrE5hO6rUgP6CxWvaEJ8ayDCZk55AWg5GHh2Sl4MB0D7iZhzCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tNgLKi3EVrjULDkdPrDSMSZ5E6xxZCp+HCa+nsUAzwA=;
 b=urjqW9CVljC5NGEOv8CRYXvco3hhyAvVuaHybSiUNd+YCfatdu3vMd/MJd2K7nl4drufJtkmIbVIybYVMCKJ8iao+xFbTEm6sJbgEIJwmX56IqwsaBXOGwKVv84DWM5op26UVvSIeYs+R5Wnyt6JX21TNKKe2Hwdcx3OViRh09+yGsKAJoqh4aMBLO2i6Xq0OyTn80XxvZKy70r2ioHuB7lUbJ3CEW70xjBJOnmWN8q7KyDg8qdDdT9zDDqsLpzeYqNaLkuyRku8Gb6myTe91k7gxa8XfT4qRiFjDaQxs2/qk8bqTrphO5DJPyxZ49H7HYo3puZ3w4pLX53EmpjktA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tNgLKi3EVrjULDkdPrDSMSZ5E6xxZCp+HCa+nsUAzwA=;
 b=pYwilP5WXtzFIxSna8vb9GR6sBBvVWJzHdD7x8E6JaCLnqJbiT0LwAIv1EiYlJcD8QhoqUAp2kXMPr1qCtLGkQB2VxWGBov6rSobK3Gg8lUivYpkk8sNPTA7BLXqR0V/l9fNep/ysAP3taMT3OZjP1lmyifI2BucEe2RvAItnDbbts5+uBu+FPxGTgp8JQkxWrw9u52CWI52QNUIsYVmV9klkzy93FTXOdYPLTH0v/HpFKUHW+Lh7JZG20nHoYDyRb6DPUaa9lboNLQNp3uGIgAneZIshMrK6FxodS6cY7dZuezRtox+lB9O4/wYNyUTmUhu5hSv+RA6Mtbgjuj2aQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:08:21 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:08:20 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:31 +1100
Subject: [PATCH RFC 15/16] drm/xe/dma-buf: Export a dma_shared_buf instead
 of mapping the buffer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-15-b672717c7fc9@nvidia.com>
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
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
 Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=12784;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=Ktk/Tk7+Q3kn0JEDACYAzWYLQH19KkI6hI4ahoVOaiU=;
 b=QursEO7bfY+OuXmxigvZA2vZi2AaVPi2t1DdstKDWFuYXQOXJp6xdSmzsS9heGvk3taP1rc2q
 UlxEK2uzqtvAaqVHn/n/CxnNcXalfgqx0YvJhR0/I2V/HMhZL9xyrxM
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY8P300CA0006.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:29d::16) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: 5062dca4-6d58-4d9f-9ae7-08df4f79e1c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	bK6TkOe20JXptAF49qonyCXK2ck7bIaRAz6ovJgQEQnagwaru7byD4CdPnXvrYO/nT2YEDLPNiHJurajfpyl4rPdvsct6/1xKnK3EWc423n4r/kzVFEFvsI6zLiEzTmy7pMIot42glAH3RyqUHYqj9HALrNxdIxdTFj0fN6cZl7NC29Qx008MPoQ0z8Oy4rDwkdUoCta2lQWVnZKAo+mLPs7ZsMag8HZsINqBbdGDkWsNc+LFdTf2BnIJjd5HPNEj+VgMtJPV/rjbNcHFFYZ56HSDNGmIPJ+OI00xLx3icVva19xTJAQrSaqVRN1Zeq5UjGlN+5ehYKKrnfjTCeuf7dgrDkg0wj7y9BE7vG49FHNqccaM6Ttc1IhziQvrCO1NXKan809PgPT5Nm3+WYj7wz+DKTbFlx8bYDwW69Opqqc9eV4nkY2r3ctg7V/fysvHW6glUbIzgNGAT27v1C93JEbeb2V4Fe4swE8WsP64G3GzBSbrv6JCs+F1xftdKwMRUSp0RlVJzZXdVS2w6MF3pDb6rIcBUOEF8SoSuVR6XPHXO9K8AVvB1Yf6z/kliHOPeaUfUmwxHEgzC1ifQ4VkCIWgWWetLPxsHsWTYubjxPKdG1iTaNnxhZX3wQ73NcpDK66yPMjkbFQa/LmEOAJwMPTwdHUwm6I2yuZW4/bbPFH8NmP8N0FEM2WEh89h2BlR3B5bPHufPufQOcf5YT1fw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Uy9ZRHBKT21VT21seHB5bXlFTU1NRHhwMVRnZmwxWUZlNHVuK2ZLSnFTUGwv?=
 =?utf-8?B?dlFLeGYyQm1XN2trQnJheXQ4dUZscTNxT0RQZ1BtTUNvSkhFS0JpVE9ydWJn?=
 =?utf-8?B?SjBUTVNYS1VWMGlVMSt2TEU4UnFPK1ZRQWVORDI1S0dvMDgzK1ZnR3NPNU0y?=
 =?utf-8?B?MEtXRHAzR3FaVmRjNkRTbUhCRVJoamFuamVWSnBobE1FenRRdWtIMXZJMHhn?=
 =?utf-8?B?NmplT0xROXkzUFFOUGwxZURLNndFN3lVU2VLZXc1MzNJWWJJSWZKRkozeSt1?=
 =?utf-8?B?Zjh5aXBnSEVkaEhBeVp3QlN1WnBXaVhLTWlSQVdqQ2QvYzFodE1sV2ZNVnVv?=
 =?utf-8?B?WDRoWXY3eVZnZmp5bndpaFJjLzlkRG9saFN0ZDV3bEc1MzhzcTB1dWVvc0No?=
 =?utf-8?B?cUEwdVVyL2FCTC9nSHd0TFVOaGg2UnRteVBqV3ZsNjJnZ1dYRmtsL2xOMUtV?=
 =?utf-8?B?MERpRUlDY1pxcnQ1UCtjYXRHSFNmOTRwQ09Vd3RPTGE0QTVoYUtIK016ZUsr?=
 =?utf-8?B?cjdINUp3QmJlME9CNXhDVmZTTzUxSVM1ZzJ0UG42b3pFek84S2YrRUZoa2hu?=
 =?utf-8?B?UUpYV1dmdVlYZ0pvcW44OUY5bHJ4d3c3cUxVaFdhZkJKNnNTcjFCem1oenF3?=
 =?utf-8?B?dFFyK0xaZ0g0WUxsNHVUek96UVh5K0REb1hmci9NQXZ0TlE0WENOcldLQUJN?=
 =?utf-8?B?OGk0d2dQbkZ4WVU1NHA1UVJnK0JhcmgzQ1VzbGk0L1hQbVNjVUlXc0ZNZU5J?=
 =?utf-8?B?WGZwRzZwRWxHY25iUE0wRDhGR2hNdGs3NStRUGh2UUdGQjZvanhRYUwvYzhB?=
 =?utf-8?B?Q3phd3MxMnJld3NoOFhRV0FqZjd3S0hmSm1HcUhOUGd1NkxVTThpaFVNckIz?=
 =?utf-8?B?V3NBYjdDcmMya3I3aExUYW1CY0JrbjdXTml3K2xCb1dhQ05KTzRDM3lIZnpD?=
 =?utf-8?B?dXRrOFpWWkZzcnUzak9vL1lFZmFDOGROWno5WGE0SkxmL0gwbDhzTXlyRVR4?=
 =?utf-8?B?bWdwQW0rVVcxd1pFRXpRSWRSOExocTBWVkZXbkJkeEJxL25uR1Q5Qy84S2Nk?=
 =?utf-8?B?aHdsRXk4NHJTMWpnT0QzZERIV0gxVWdrdFRoYlFydFNHWFI5VURWVjZJNzQx?=
 =?utf-8?B?aWQ0NU5lVGg1QTN4MmpkZWNyZEhhd3VCOEpEVVIxeXllVjlCOEpac2ZQcGtl?=
 =?utf-8?B?cXJocnc2WVdmZGdOSGlaV1FnUGVGMjBQYXNZcnBFeTR5Q2hxaXFnS24xbHpj?=
 =?utf-8?B?TTBCQytBQmE2NDdGUkY4SHBSMW84QXBid2ZrdTdpVUdHSFRhZmR2UFpMMmJO?=
 =?utf-8?B?YWl3dGN3Tkh5YVUvMEdWM0p0MFRXWFBqb0dSTnIwaEFPT3VBSmRpZS9neWw1?=
 =?utf-8?B?dm5JZGRwQURNamppY1N1VFc1QkduSHBhUDJxZzRyT0hmZ3NCeUwvWE5wcVl1?=
 =?utf-8?B?dXRpNlZneXJCNkZ1SnIvOFFMMUZuRjhMallvM3FEVTZqUXdGaDY2dTNIMlpH?=
 =?utf-8?B?ZkdxK051MWVja1ZyazBHQWJ6NXhETWZtVldJbHNsaUpLMTB2K0pDSkMyUVdR?=
 =?utf-8?B?aEtCUVlYdXBSZ1RoSW1hSlBISkJSc25tbFRaM0hIWjRrMWNrTzkyaHgrUy95?=
 =?utf-8?B?Y1lwdlQyeEdUamhIbzNvY3ZpOFEzdC9mNC92V0UxdGhnbElCeDN3QUdLa1l3?=
 =?utf-8?B?eFd5MFdlM3V5dHA2VVZLd0RZVFdYL0YySjJKd0NMOGdJY1RoNk9uc0J0UTlG?=
 =?utf-8?B?L3dsMlFyWXl2NWx1V3lKVnJBcC92VFgzYWV2RWZFSnZtMm9UZ1RkeUxkc0Y0?=
 =?utf-8?B?SXR0OTc5SDR2Z2RLMmZOOTQwV25kVmZFTDhiaWFhL0YzUTE2eXMxeGZyKzJM?=
 =?utf-8?B?dHFwM3BTZGlEeXRBbG03MlRDaE9mOGM3RDMwSTdFalZqWm84dmdvbDcxeVhG?=
 =?utf-8?B?VzlBczdjY0tpaTZHSTJxUkJ2RFpoUklXYWtsOWZVRUFKbXFpNUNSVFUrbkdq?=
 =?utf-8?B?WC9jWko4aGEvRDdXNkllVVdvMktHWFl6SHlwcmloWXpYVndqTEpQcmtubGRI?=
 =?utf-8?B?bENCZ1ZmYjJhRHE3ZVRCN1lCWEtHUXZWcHBMWlR2Qyt3T0g5RmpnZVRyU1U2?=
 =?utf-8?B?ak0vUHNmVWVtVmlkczNDTG5yaGw2dWVLbWNINWEvb29DRXd5ODZRNisyVndI?=
 =?utf-8?B?OUxEQ2tQbjI4VjdERGdrZUhqN1hGNDNxMHlPTmdFd0NRZ3djWk5DVGZPbEpX?=
 =?utf-8?B?cmo4d2NzL0xOVXBRSG1pUlIyN1NueWdvWVhBZ3cvcEU1M0ZiUHpTNFJWVFk0?=
 =?utf-8?B?KzBCemdtOUVGdnd2U1NreW51OEZua2Nqc2FiVDFOUFdweEVlMzNqQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5062dca4-6d58-4d9f-9ae7-08df4f79e1c2
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:08:20.8162
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ObdNE3gBdfBknRvgGva5CWeG4lPDkE6tZpUFSGjNefgQx6o6OLe6uimMWw56WorTqKmHNocGxUSK2EkWdp/3Fw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

Xe DMA maps its DMA-bufs for the importing device itself. A buffer in
system memory has its pages put in an sg_table and mapped with
dma_map_sgtable(). A buffer in VRAM has the address of each of its
blocks in the VRAM BAR mapped with dma_map_resource() and put in an
sg_table without pages. However nothing in either path depends on the
driver other than where the buffer currently is, and the VRAM path
duplicates what the dma-shared-buf code now does for exporters of MMIO.

Instead hand out a dma_shared_buf through map_dma_shared_buf() and
unmap_dma_shared_buf(). The dma_shared_buf for a buffer in system memory
is built from its pages by dma_shared_buf_from_pages(). A buffer in VRAM
is a list of its blocks with the p2pdma provider of the VRAM BAR, so
call pcim_p2pdma_init() at probe to have one. The placement is still
decided when the importer maps, and importers without allow_peer2peer
still have the buffer migrated to system memory first, so the
dma_shared_buf always matches what the core will hand that importer.

This removes open-coding of VRAM mapping, instead using the PCI
peer-to-peer core to correctly map it, and allows iommufd to create
mappings for GPU buffers.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/gpu/drm/xe/xe_dma_buf.c      |  55 +++++-----------
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 117 +++++++++++++----------------------
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  13 ++--
 drivers/gpu/drm/xe/xe_vram.c         |  21 +++++++
 drivers/gpu/drm/xe/xe_vram.h         |   2 +
 5 files changed, 84 insertions(+), 124 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 97299ca8f831..8727ca456f2f 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -111,14 +111,14 @@ static void xe_dma_buf_unpin(struct dma_buf_attachment *attach)
 	xe_bo_unpin_external(bo);
 }
 
-static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
-				       enum dma_data_direction dir)
+static struct dma_shared_buf *
+xe_dma_buf_map_dma_shared_buf(struct dma_buf_attachment *attach)
 {
 	struct dma_buf *dma_buf = attach->dmabuf;
 	struct drm_gem_object *obj = dma_buf->priv;
 	struct xe_bo *bo = gem_to_xe_bo(obj);
 	struct drm_exec *exec = XE_VALIDATION_UNSUPPORTED;
-	struct sg_table *sgt;
+	struct dma_shared_buf *shared_buf;
 	int r = 0;
 
 	if (xe_bo_is_purged(bo))
@@ -138,49 +138,24 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 
 	switch (bo->ttm.resource->mem_type) {
 	case XE_PL_TT:
-		sgt = drm_prime_pages_to_sg(obj->dev,
-					    bo->ttm.ttm->pages,
-					    obj->size >> PAGE_SHIFT);
-		if (IS_ERR(sgt))
-			return sgt;
-
-		if (dma_map_sgtable(attach->dev, sgt, dir,
-				    DMA_ATTR_SKIP_CPU_SYNC))
-			goto error_free;
-		break;
-
+		shared_buf = dma_shared_buf_from_pages(bo->ttm.ttm->pages,
+						       obj->size >> PAGE_SHIFT);
+		if (!IS_ERR(shared_buf))
+			shared_buf->attrs = DMA_ATTR_SKIP_CPU_SYNC;
+		return shared_buf;
 	case XE_PL_VRAM0:
 	case XE_PL_VRAM1:
-		r = xe_ttm_vram_mgr_alloc_sgt(xe_bo_device(bo),
-					      bo->ttm.resource, 0,
-					      bo->ttm.base.size, attach->dev,
-					      dir, &sgt);
-		if (r)
-			return ERR_PTR(r);
-		break;
+		return xe_ttm_vram_mgr_alloc_shared_buf(xe_bo_device(bo),
+							bo->ttm.resource);
 	default:
 		return ERR_PTR(-EINVAL);
 	}
-
-	return sgt;
-
-error_free:
-	sg_free_table(sgt);
-	kfree(sgt);
-	return ERR_PTR(-EBUSY);
 }
 
-static void xe_dma_buf_unmap(struct dma_buf_attachment *attach,
-			     struct sg_table *sgt,
-			     enum dma_data_direction dir)
+static void xe_dma_buf_unmap_dma_shared_buf(struct dma_buf_attachment *attach,
+					    struct dma_shared_buf *shared_buf)
 {
-	if (sg_page(sgt->sgl)) {
-		dma_unmap_sgtable(attach->dev, sgt, dir, 0);
-		sg_free_table(sgt);
-		kfree(sgt);
-	} else {
-		xe_ttm_vram_mgr_free_sgt(attach->dev, dir, sgt);
-	}
+	kvfree(shared_buf);
 }
 
 static int xe_dma_buf_begin_cpu_access(struct dma_buf *dma_buf,
@@ -230,8 +205,8 @@ static const struct dma_buf_ops xe_dmabuf_ops = {
 	.detach = xe_dma_buf_detach,
 	.pin = xe_dma_buf_pin,
 	.unpin = xe_dma_buf_unpin,
-	.map_dma_buf = xe_dma_buf_map,
-	.unmap_dma_buf = xe_dma_buf_unmap,
+	.map_dma_shared_buf = xe_dma_buf_map_dma_shared_buf,
+	.unmap_dma_shared_buf = xe_dma_buf_unmap_dma_shared_buf,
 	.release = xe_dma_buf_release,
 	.begin_cpu_access = xe_dma_buf_begin_cpu_access,
 	.mmap = drm_gem_dmabuf_mmap,
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index f28550b29f6b..6e41af57ef78 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -6,6 +6,7 @@
 
 #include <linux/cgroup_dmem.h>
 #include <linux/debugfs.h>
+#include <linux/dma-buf.h>
 
 #include <drm/drm_managed.h>
 #include <drm/drm_drv.h>
@@ -27,6 +28,7 @@
 #include "xe_res_cursor.h"
 #include "xe_ttm_stolen_mgr.h"
 #include "xe_ttm_vram_mgr.h"
+#include "xe_vram.h"
 #include "xe_vram_types.h"
 
 static inline struct gpu_buddy_block *
@@ -500,98 +502,63 @@ int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram)
 				      PAGE_SIZE);
 }
 
-int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
-			      struct ttm_resource *res,
-			      u64 offset, u64 length,
-			      struct device *dev,
-			      enum dma_data_direction dir,
-			      struct sg_table **sgt)
+/**
+ * xe_ttm_vram_mgr_alloc_shared_buf() - dma_shared_buf of a VRAM resource
+ * @xe: xe device
+ * @res: The VRAM resource, all of which must be CPU visible
+ *
+ * The ranges are the addresses of the resource's blocks in the VRAM BAR, for
+ * a dma-buf exporter to hand out through &dma_buf_ops.map_dma_shared_buf.
+ *
+ * Return: The dma_shared_buf, to be freed with kvfree(), or an ERR_PTR() on
+ * failure.
+ */
+struct dma_shared_buf *
+xe_ttm_vram_mgr_alloc_shared_buf(struct xe_device *xe,
+				 struct ttm_resource *res)
 {
 	struct xe_tile *tile = &xe->tiles[res->mem_type - XE_PL_VRAM0];
 	struct xe_ttm_vram_mgr_resource *vres = to_xe_ttm_vram_mgr_resource(res);
+	struct p2pdma_provider *provider = xe_vram_p2pdma_provider(xe);
+	struct dma_shared_buf *shared_buf;
 	struct xe_res_cursor cursor;
-	struct scatterlist *sg;
-	int num_entries = 0;
-	int i, r;
+	size_t nr_ranges = 0;
+	size_t i;
 
 	if (vres->used_visible_size < res->size)
-		return -EOPNOTSUPP;
+		return ERR_PTR(-EOPNOTSUPP);
 
-	*sgt = kmalloc_obj(**sgt);
-	if (!*sgt)
-		return -ENOMEM;
+	/* Without a provider the core would map the BAR as system memory */
+	if (!provider)
+		return ERR_PTR(-EOPNOTSUPP);
 
 	/* Determine the number of GPU_BUDDY blocks to export */
-	xe_res_first(res, offset, length, &cursor);
+	xe_res_first(res, 0, res->size, &cursor);
 	while (cursor.remaining) {
-		num_entries++;
-		/* Limit maximum size to 2GiB due to SG table limitations. */
-		xe_res_next(&cursor, min_t(u64, cursor.size, SZ_2G));
+		nr_ranges++;
+		xe_res_next(&cursor, cursor.size);
 	}
 
-	r = sg_alloc_table(*sgt, num_entries, GFP_KERNEL);
-	if (r)
-		goto error_free;
-
-	/* Initialize scatterlist nodes of sg_table */
-	for_each_sgtable_sg((*sgt), sg, i)
-		sg->length = 0;
-
-	/*
-	 * Walk down GPU_BUDDY blocks to populate scatterlist nodes
-	 * @note: Use iterator api to get first the GPU_BUDDY block
-	 * and the number of bytes from it. Access the following
-	 * GPU_BUDDY block(s) if more buffer needs to exported
-	 */
-	xe_res_first(res, offset, length, &cursor);
-	for_each_sgtable_sg((*sgt), sg, i) {
-		phys_addr_t phys = cursor.start + xe_vram_region_io_start(tile->mem.vram);
-		size_t size = min_t(u64, cursor.size, SZ_2G);
-		dma_addr_t addr;
-
-		addr = dma_map_resource(dev, phys, size, dir,
-					DMA_ATTR_SKIP_CPU_SYNC);
-		r = dma_mapping_error(dev, addr);
-		if (r)
-			goto error_unmap;
-
-		sg_set_page(sg, NULL, size, 0);
-		sg_dma_address(sg) = addr;
-		sg_dma_len(sg) = size;
-
-		xe_res_next(&cursor, size);
-	}
+	shared_buf = kvmalloc(struct_size(shared_buf, ranges, nr_ranges),
+			      GFP_KERNEL);
+	if (!shared_buf)
+		return ERR_PTR(-ENOMEM);
 
-	return 0;
+	shared_buf->provider = provider;
+	shared_buf->attrs = 0;
+	shared_buf->size = res->size;
+	shared_buf->nr_ranges = nr_ranges;
 
-error_unmap:
-	for_each_sgtable_sg((*sgt), sg, i) {
-		if (!sg->length)
-			continue;
+	xe_res_first(res, 0, res->size, &cursor);
+	for (i = 0; i < nr_ranges; i++) {
+		shared_buf->ranges[i].paddr = cursor.start +
+			xe_vram_region_io_start(tile->mem.vram);
+		shared_buf->ranges[i].len = cursor.size;
 
-		dma_unmap_resource(dev, sg->dma_address,
-				   sg->length, dir,
-				   DMA_ATTR_SKIP_CPU_SYNC);
+		xe_res_next(&cursor, cursor.size);
 	}
-	sg_free_table(*sgt);
-
-error_free:
-	kfree(*sgt);
-	return r;
-}
 
-void xe_ttm_vram_mgr_free_sgt(struct device *dev, enum dma_data_direction dir,
-			      struct sg_table *sgt)
-{
-	struct scatterlist *sg;
-	int i;
-
-	for_each_sgtable_sg(sgt, sg, i)
-		dma_unmap_resource(dev, sg->dma_address,
-				   sg->length, dir,
-				   DMA_ATTR_SKIP_CPU_SYNC);
-	sg_free_table(sgt);
-	kfree(sgt);
+	return shared_buf;
 }
 
 u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man)
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index d77f067d197b..c1613efde23a 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -8,7 +8,7 @@
 
 #include "xe_ttm_vram_mgr_types.h"
 
-enum dma_data_direction;
+struct dma_shared_buf;
 struct xe_device;
 struct xe_tile;
 struct xe_vram_region;
@@ -18,14 +18,9 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 			   u64 default_page_size);
 int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
 void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root);
-int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
-			      struct ttm_resource *res,
-			      u64 offset, u64 length,
-			      struct device *dev,
-			      enum dma_data_direction dir,
-			      struct sg_table **sgt);
-void xe_ttm_vram_mgr_free_sgt(struct device *dev, enum dma_data_direction dir,
-			      struct sg_table *sgt);
+struct dma_shared_buf *
+xe_ttm_vram_mgr_alloc_shared_buf(struct xe_device *xe,
+				 struct ttm_resource *res);
 
 u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man);
 u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man);
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index dcedd8cfd731..c0b040582b81 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -5,6 +5,7 @@
 
 #include <kunit/visibility.h>
 #include <linux/pci.h>
+#include <linux/pci-p2pdma.h>
 
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
@@ -320,6 +321,11 @@ int xe_vram_probe(struct xe_device *xe)
 		return err;
 	drm_info(&xe->drm, "VISIBLE VRAM: %pa, %pa\n", &lmem_bar.io_start, &lmem_bar.io_size);
 
+	/* VRAM is exported to other devices as ranges of the BAR */
+	err = pcim_p2pdma_init(to_pci_dev(xe->drm.dev));
+	if (err && err != -EOPNOTSUPP)
+		return err;
+
 	remain_io_size = lmem_bar.io_size;
 
 	for_each_tile(tile, xe, id) {
@@ -355,6 +361,21 @@ int xe_vram_probe(struct xe_device *xe)
 	return devm_add_action_or_reset(xe->drm.dev, vram_fini, xe);
 }
 
+/**
+ * xe_vram_p2pdma_provider - Get the p2pdma provider of the VRAM BAR
+ * @xe: xe device
+ *
+ * Return: the provider, or NULL if the device has no VRAM BAR or the BAR
+ * cannot be used for PCI peer-to-peer DMA
+ */
+struct p2pdma_provider *xe_vram_p2pdma_provider(struct xe_device *xe)
+{
+	if (!IS_DGFX(xe))
+		return NULL;
+
+	return pcim_p2pdma_provider(to_pci_dev(xe->drm.dev), LMEM_BAR);
+}
+
 /**
  * xe_vram_region_io_start - Get the IO start of a VRAM region
  * @vram: the VRAM region
diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
index 38425d81f777..3abe6c6e50f9 100644
--- a/drivers/gpu/drm/xe/xe_vram.h
+++ b/drivers/gpu/drm/xe/xe_vram.h
@@ -8,12 +8,14 @@
 
 #include <linux/types.h>
 
+struct p2pdma_provider;
 struct xe_device;
 struct xe_vram_region;
 struct ttm_resource;
 
 struct xe_vram_region *xe_map_resource_to_region(struct ttm_resource *res);
 int xe_vram_probe(struct xe_device *xe);
+struct p2pdma_provider *xe_vram_p2pdma_provider(struct xe_device *xe);
 
 struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 placement);
 

-- 
2.54.0

