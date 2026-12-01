Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108895;
	b=MePogYgXRlS1B9ZrkpfRJ0IZAjzbwVj6LQ+ClbSjru5git/Dh1CAuX3xmYJ59jR6eOFI
	 qaEVrakRx9FlZD1tAYj7YGyLDWDtvIeMywkKRkxReFgRj9+AM0+kUHezZeuiDqnr+eazb
	 1pNX3CQn356TY4i8JmXZ6OfQggdM6XFoj3I6p193rASd3BYqsza6caH9FT4mceOhUPGdh
	 EEPXwK3E9zuHwawo3dRtZ2LpqgIqe2G7iZkf8qxidza/Ihfr39BZecoyx7O2y28FPKpBd
	 WmoVpvOQWhB8Vg/jvtQBPMmfFIZTqUAlx3r7aIj+wlv3VBkcQiM6SY1dIFv5IhkB1kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108895;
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
	bh=3PqK5QJqU0xdUwJhfIT3M7wgmWTFNZ7reo3totsvC0Q=;
	b=WS8sQm16NQAiuD+AZNjk7BH2R/EC9gGDNgy59x75+EwWXDisWEFm/EfohspSs81Z9hMt
	 CcX7EpsPT+j/I3Tjns7ZwlcV5gQ4XFeI3+9sNFolHvmqE2O/GTL+HXGseFiOE63MBrVce
	 aN6oVq74FgC2xGu+XEY4yzZKEJ2FNJ+GM8lx6SW/EXmz713g35dcGKR6QnalidRt7GbQ+
	 DFubUsVSsszsVl+Z4QUDZd6+OAVgAeM5mwmtc16+/O5hif5xL8skSOxs7lgMVLREDgfud
	 YyI6XMdGOq7zq7RRC67jMAm6zPJ0AAO0ioGPngNq+652zcszBpmJfk6aXaLi5x74Z5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tKl7ycM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F0060A260D;
	Tue,  1 Dec 2026 07:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F0060A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tKl7ycM7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mBJE/Kiwbb34g5puz/gdloQf074NpZXERMiaKxNzNbvrJ87bg69LzE297coDNYWPgI0BGz83fFXFfO3Gh07N92Xte2BWVd05PUOu2fDxjlQtyZ6icQSoE0oNNH+8VJgU/fqx2BVhQBoZxiuO2nd9LEqEpFlBNFmxXxiRJrNRYdKwMRklaQtjHT15jsDEYq0IA/YodjyjskcK3TMaBxlV2Ky2w8VgRyiTZKt8CKZ/RB51QqX6reHekdtWvGnSSjS14Kkydr0aJ66on+8NOuZlKwRLWItqZL5xzULxHio5PMfiT7jDNwVC2yLfGPdOUzdl43bPoRWO7cAp+rGsm/potg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3PqK5QJqU0xdUwJhfIT3M7wgmWTFNZ7reo3totsvC0Q=;
 b=iaUb6bfyx9b/0PpSafA8yRjy1XkxWnuShhHhPg/+VHQigPRLC2/VufIUSp4FhBGICvFCEPjVkPeSOYi6qUOoT+BbQ1U8tMSLx4R6vKnnhbULZ/907A2ay9l7/CpWxPOUKdDKZLKvtXODvA6mikWTMqUAxgq0dB3IFqbic0eO6QR324l3SIm0komE3FE7qFxPpsEnqNsV2Ui+Q9w83b4pBZBO6Lv5qslE6GbAgXsmWuH+iGe36XRJBYl7aA7eW4x1YiJEDvHds8wqC+YYwWCmlgfKlYEWrS9k5ovJ6nS6DCMwsFV3ebwjUbeto9V9vMX8tqL33c65EjKMHyIVzxDQ4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3PqK5QJqU0xdUwJhfIT3M7wgmWTFNZ7reo3totsvC0Q=;
 b=tKl7ycM7jd1jxrhmd2lGQdDgjXFaRyDR6pwtw4Qumi2Wdlz5VkR0yzoFhMqgSLwoq4jpWooIbxqILXPhkisspXD5GMoximT3//y8i3eM7JK0aeLDutpxitwo8oej935MY+tLWxcKjPkqO/8mfi4TlDO1WmarOwLAQ2nRZKJ2aNvkU5X6fSOgYHeAAoHb78u8cL0Q1GdRwUBq7P6Y4RfZgctTGXMH8CHJeQo82+sfx0pEMUn5gNtzuhCi5p37+ooqKY/NDlof/5LdhAD8biR7/Ui52eYoR94At7Q8gjFGzyYbiKF3mytgBO35VyhaurXpJuFHIgvuIk99K3iYzs17rw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:59 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:59 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:27 +1100
Subject: [PATCH RFC 11/16] RDMA/uverbs: Export a dma_shared_buf instead of
 mapping the buffer
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-11-b672717c7fc9@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=3591;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=lO5oFWdLnyYxbFkFNfqP+z8GwCPjrqIGmeB1A1ztCtg=;
 b=DLFcCWUfj7o8cTk26ZiNIH0/yPQWUIE9N+36oH3QWytQ0txMGB9aKcBb4H7iGYpIkA7YqoFEQ
 mG09khtU/bVCRvWiPY3T+VuY0fRQZ9SInWWVmbAS7nr5tSavOUZorXO
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P300CA0074.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:247::13) To DS4PR12MB634945.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: 0011edd8-2a02-4315-8828-08df4f79d4d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261022113327099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	N51x/wSTrcL6RcqA6SpWekUXSkKSFGMmDjzIo5Ire6Ch/YVd/gZW23I/49hoP6qZ2+ODfMRSgHRNflO/IfIpZVY13jWkahqxbrMg4WaYA6o4BXviQaV0VqQQ0UozYs5WBJeA8wAgCkzum3NRNYPu6OwuCVEgbLxFrVsB73iBFEb8uaWY4kRgPR358Gb3Zr1B8fptp5JBB3O2jyySn4tlJZRfMf+cPyKsHJRAzXcte4G4COJ+M0ZPEKDyA5gQ7N1uKucLctSpWXWkSv/AepXCgDcvMNjqRBqjey+2C54MONvtlb2I/CQcoyRW11lVwPnzi/7vLXs/COKrp1xE5D2vk+hdSSJKYjFePJnL83NOc+8pD2oveD7eV338TnpVwM/FVhL3G3P8VHwG4ui2EXgcclhciLUelkwDtPHUIG0WMBsCznOMX/HjL/vZhfCHQLdqZxNGShthKA8TudSqLuEzbN9Mfu28fXlLpnOlQdhX69kgCzjCirn/pq0vkLcpUXUrpfs/SeyeW9EvhwS6G9eyCvJ3aNP2L24nf6QxxSIYD+k9307/YKKkS89SqkRturuybB2FNL4Txdl/ysE1pLKxeIx65aU0gfUaXtXI7OYGoDB1rZgCzXHVDyeZ4Rzyv2EGnMfw5MzGtchpKoZ48GrKRE0UKr0W2DKmXZpuEw0MErFeWqszMQBwK2Z5wUTtU3BKIwPnpvl2WQTVVlb6tTvOHg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261022113327099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dldSR0lTQ28zcE9mTDQvcVJCZHN4TmZhQURNY3lJbC9McGROTnZ3eGdnVXMw?=
 =?utf-8?B?a0o5eWVMdlU3T3RBL0tPbTBlZU9mcHRvS3BQOXd2RG1PUmNack5lNnp2K1Vv?=
 =?utf-8?B?cFBoTE0ya2Znc0xvQXJybGFwa0E0UE03MHBoc0ZqTEtwWUxUTWFrYWV5L1Z3?=
 =?utf-8?B?VlhORGNWanZVZmNpZjBJbGJ2Ung0dTBIUEV1S3R3MHlPNUpBdFlWL3Q2aEM0?=
 =?utf-8?B?V2RCakgvRGc3YmdObGdWMEJxTzd5b09lN3ZrNVhhRThaL0pPZi9raWxyUDVw?=
 =?utf-8?B?b1Z3MlI3RUhiSjZkS1FONWlFbkZoK1JiaktqQjhlODg0ME9rL2hJR29wWWUv?=
 =?utf-8?B?K3BVankvU3JsVURUbUxNOXJYREo4Qno0eVFBUTUzQnduK1NrSXhuZlViV2w2?=
 =?utf-8?B?VlphcXdQRjF6YWJnVWFQZUx4bUtFL0JTS0ZMVFJwdXNkQmZlaFdDRnc5VENj?=
 =?utf-8?B?cFFRUUUvbENRTDRrcWFxdnBKL3FPU1JESkx2MU9hWFIyZmpuU1Z2L0tocWtB?=
 =?utf-8?B?RC9JZmFkenJ3Wm5lbnNOYmJwTjFURmNMV0ZNWHIvSmp0OVNGbjhzbVVIL3dn?=
 =?utf-8?B?Vmx2cGxkT3NDM2N3TVV5NUs3N3JCV3U3d2xnNjM5OGJ6L0s0Y0xnNTdoZE9P?=
 =?utf-8?B?N29qazQ1NHJvUDAyOTl2dkdYVTFVSXNGVzJYOExLRk9HdWZIVUxkN2tPM1E4?=
 =?utf-8?B?eHNVNlVEUU8yMkJlYitoVFMwcVltMFFUNFAwVXJ6QTg5TjlvU2pGZ0g1Zkt6?=
 =?utf-8?B?b29tOXVGc2U2VC8veFhNN0JjODNJaDhySDk3L0t2WFBEaDdQb3VQVUN3RDlG?=
 =?utf-8?B?OFh6WDJncjZ3b3Q3cDN3S01ObmxxTmkxWU9YZlBaOEI3TmxZbndvSnBYbHRo?=
 =?utf-8?B?ZldQOGZ6cmtCdTlaVEw5b3VDWXJCUVE3bnVQVGx5MHhlS1dmV0NuRlU0T3Vm?=
 =?utf-8?B?bnI2SW1heXFwUWo2aVg3M3pVWldmTVlDUEZKcmpZWEFQSE9hVXJ3cWd2RGFP?=
 =?utf-8?B?YXhJWkFzdzhNeldMTWhURlVjQVhQQ29RcGdNZkowbjhTeFJjZFJSNGhrZ096?=
 =?utf-8?B?KzJ1NWhiQS9OT296WkFYRjJib1REYzBtYTNJUVVZUHdCL3FKczRDVjdVL2R4?=
 =?utf-8?B?Q3BqdG9ZN05Sd0RYNFF6NmM4ZXVGRFM4eEZBWHNwdW9YbldoY3FTVmcxVkNw?=
 =?utf-8?B?SktWM2dJRUV3OEpHMXNMamFUeEhEYWM2TmIyVFFzUFhQbng1LytqaytwSTY0?=
 =?utf-8?B?aGtpemQ3allUS2syWmMzZm5CWFM1Rlh6TTl1Vm5xZzdNekl4MUhRenY5ck1o?=
 =?utf-8?B?c2tVelUxU1BaZmdWTmNsb1RTVUptcGhXMjhaNWVKMjMrY0hZYXVTalFUL3F5?=
 =?utf-8?B?UENvbGRYb29KR1JESk50K25tWWZaVEovZk96WXZVcnFXc0ZIeG1RZlBVV3hu?=
 =?utf-8?B?MGVSWTV6bHRmdDhVeGJ3U0VLZzYwcElNOEZ3QmtVcy91cElhU1FuVElEbUJQ?=
 =?utf-8?B?TElOVitRb21VVVQ4ekNrQnJNcW5jZ21KcnN3T0pTOGJDZzlXQ0QrSDQ3SWxJ?=
 =?utf-8?B?QzVzSDczcHFPVVVRbm1vRGFpSFpjT2o1M2FPSnhPaEFERnVmS0kvQWExdFl1?=
 =?utf-8?B?MFJXUGhvZzgreGpLNExtbzFEZVM0QTVYNjNnNVBNVm5zT25zZlEveTUxZmZm?=
 =?utf-8?B?R0doeHFkVXI5OGJTTXAwYkdSeUhhbVgwTUMxeXVCTTFONTlnY3p6VEJTaVpV?=
 =?utf-8?B?dUlHb3QxbC94V3NsTUM1NDRMcWcxZlhsMEpoeko3cUF3bXVXaFBaak44VFY4?=
 =?utf-8?B?VEk1NTNDZ2lCbHdQQ3ptTWtoR0hId0NqbTVDTmZDeUlnMmZFTm5aTzZaQ3Zr?=
 =?utf-8?B?R1R1QjkxeVlGNUdFUFRuYlFkZUtWbjBsQkdqSGdXU1NZOVBrR2FsSlcyOEQx?=
 =?utf-8?B?S3U4SGtEdjNOYzQwU3RidGd4TDJSbXRVTVoyVEFYMDh5aktkc05mNHN0aDNI?=
 =?utf-8?B?bUlxMEtYZU9tZ1FEUVZZbjM0aGxraDBLdjI3NGhKNFB1VFc4QlozVlJ5bzBO?=
 =?utf-8?B?TXJSaFJoRGhoZzltemV6RTBMbGFieGg0RjRMdkZTSHc3R2lkUnFoNFhoSm9T?=
 =?utf-8?B?RXF6RVhiYmlXdTdkeEZLVERHdS9wejlFeHBXcHhvSmJtNDVrM25VeHNXVkh6?=
 =?utf-8?B?em1xSUkwSFIxNnNJcWJ6Vk4zMnZCSmlZNTJiV1dudmdtdGFPcE1oK1JTODFW?=
 =?utf-8?B?Nkp6b2FWNkhQMDM3dnppd1NNSkpLL1NSNDJHQTV6UUJ5bHl0VW5BbjkrMnYy?=
 =?utf-8?B?MSswRzdqWEJSaGlPY3hHN2taZ1E5MkI1TStSY1JiSUhzWTdidkljUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0011edd8-2a02-4315-8828-08df4f79d4d5
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB634945.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:59.4433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YiNxP3NEcMoMMd6PKnyr1k2xWwh9xHjt2gPmBuKtqTJ5aeNK+RLAi9xXCo95XtOaCSwV67fem7OEWNGxdMwV/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

Like vfio-pci, the uverbs DMA-buf is a single MMIO range with a p2pdma
provider which is mapped for each importing device by calling
dma_buf_phys_vec_to_sgt() from map_dma_buf(). However the DMA-buf core
now does that mapping for an exporter that hands out a dma_shared_buf.

So hand the range out through map_dma_shared_buf() and
unmap_dma_shared_buf() and let the core build the sg_table for SGT
importers. This removes the last caller of dma_buf_phys_vec_to_sgt().

map_dma_shared_buf() refuses while revoked and holds the kref for the
life of the dma_shared_buf, as the SGT map did for the life of the
sg_table, and attach keeps refusing importers without allow_peer2peer,
so the behaviour an importer sees is unchanged.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/infiniband/core/uverbs_std_types_dmabuf.c | 37 ++++++++++++-----------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_std_types_dmabuf.c b/drivers/infiniband/core/uverbs_std_types_dmabuf.c
index 8d8c997a4883..10d7ae9918ef 100644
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
@@ -21,36 +21,39 @@ static int uverbs_dmabuf_attach(struct dma_buf *dmabuf,
 	return 0;
 }
 
-static struct sg_table *
-uverbs_dmabuf_map(struct dma_buf_attachment *attachment,
-		  enum dma_data_direction dir)
+static struct dma_shared_buf *
+uverbs_dmabuf_map_dma_shared_buf(struct dma_buf_attachment *attachment)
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
+	shared_buf = kmalloc(struct_size(shared_buf, ranges, 1), GFP_KERNEL);
+	if (!shared_buf)
+		return ERR_PTR(-ENOMEM);
+
+	shared_buf->provider = priv->provider;
+	shared_buf->attrs = 0;
+	shared_buf->size = priv->phys_vec.len;
+	shared_buf->nr_ranges = 1;
+	shared_buf->ranges[0] = priv->phys_vec;
 
 	kref_get(&priv->kref);
-	return ret;
+	return shared_buf;
 }
 
-static void uverbs_dmabuf_unmap(struct dma_buf_attachment *attachment,
-				struct sg_table *sgt,
-				enum dma_data_direction dir)
+static void
+uverbs_dmabuf_unmap_dma_shared_buf(struct dma_buf_attachment *attachment,
+				   struct dma_shared_buf *shared_buf)
 {
 	struct ib_uverbs_dmabuf_file *priv = attachment->dmabuf->priv;
 
 	dma_resv_assert_held(attachment->dmabuf->resv);
-	dma_buf_free_sgt(attachment, sgt, dir);
+	kfree(shared_buf);
 	kref_put(&priv->kref, ib_uverbs_dmabuf_done);
 }
 
@@ -97,8 +100,8 @@ static void uverbs_dmabuf_release(struct dma_buf *dmabuf)
 
 static const struct dma_buf_ops uverbs_dmabuf_ops = {
 	.attach = uverbs_dmabuf_attach,
-	.map_dma_buf = uverbs_dmabuf_map,
-	.unmap_dma_buf = uverbs_dmabuf_unmap,
+	.map_dma_shared_buf = uverbs_dmabuf_map_dma_shared_buf,
+	.unmap_dma_shared_buf = uverbs_dmabuf_unmap_dma_shared_buf,
 	.pin = uverbs_dmabuf_pin,
 	.unpin = uverbs_dmabuf_unpin,
 	.release = uverbs_dmabuf_release,

-- 
2.54.0

