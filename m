Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108884;
	b=alWpeFcsrvQbnrj+d9PRnAjPznA6hRuyvUAWU2I9Ps6YYLH97JYLrL+cpVC8kapgsq6n
	 qxZv377rfmyY7hSftjqFZy+dGVMq6a/8pxpfTEbYjPKdOlhD0bzmwSqe9BEVsUD8YbRSS
	 Xnu/I789M65S5jKyD2bANV54b8NqB/LCMCLAHMAahQjqc+mxciSDTKhWfgqAVQxYdP7pW
	 /GK9Ko3I/WtSY+S5oOD8b+p3VoOPhouMe6FE7AcQ/DaDmX/HSQuKK5/se1mtANtZGA7DO
	 dHxUghycdC4vMNQ8B/toS27juy/xoDG8WkD0Rfa9sjH/0MUWblv9lrnBJQrNCp4u73Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108884;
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
	bh=Kh/CphwLEDclf0e+dl9U3bdXAG2j1a1qt9my+oQSd6U=;
	b=F3c8denx3baF5FtIgKF6LcjZ0mF8VUVwU0QntS8jWfp5Yo6rHOLX8LBQ5EEGaTf8xKx9
	 52229FWv8eKfV9p2P0D+P6oizVDrfjZXWHdLwscCqqFISw+E45OiqLsC3FtlI9LFOM1hr
	 y6HfCuDvLoCZ03toK122XwJzVIBCYgq+76XLt+JBHzPxoIGX5CEi/fLFexpaCCLP+2bzd
	 fVNm1hONzLfDIP89vkVH8UiHmBVOCNeDbQNtf1BvHBEVQeWVk9arWU6FMDZPpH1bvppEL
	 7AMPkPNo1gd9qoArl1bWeqmmziBxv33p75fHutcbAH1ey5iqKcqBw4MC7Ytr/PHA8Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gvknp++y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26712606A338;
	Tue,  1 Dec 2026 07:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26712606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gvknp++y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xlN8sRSdPKwFw1f7g5VtD18UhM6ZHQhWt2UTjvdcyriHZuEyy/quMLiaWc7m+Mhww2Ixwbq2anIDH3SV7LJW1HPUTMtGKLm73i4XDlPTYMOP2OP/6zX/f8846mfpNfZt9BK4c8kfvl3PINv/MVJ3Te/bCc1Zu6jg/bJE186dPZ2cXO74hf2nAGEU0xcOP3d/E6LmVRoKQpeabS8BO9taUQjt7tiwb8Aq8qPy0UWJo/AdkseHQaAL2s59LO0yhRZnxtqj1MA2kPb4qooj0J3S3/q+btyjKWt8hSxNBxxSeSk/nJY+2Ra78a/ReCsRgeK0dW4JEnF/TJRbghPP1xOZzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kh/CphwLEDclf0e+dl9U3bdXAG2j1a1qt9my+oQSd6U=;
 b=SX8wRYUmuFRj/dC9Fvai49wV9O+a0BdTiFJ0VRWCbpPPJQQvH6GAAM3bKhyoevzeZH2i1ypQu9gCeokxFq48Mwg8YU5In3SkL6NlTFsOoH68afdORjhvl3JmLJvdUuMHe/D1lM1gUoYWTGtREg0eMl8hIXiglagqyIuBHIEXiQug6cTu7YTuFErKbYFx7dn4A1w10b1dtwLRkh3AyRRKl+fTUSbaGC27uVvK2MK77MzZDOrSFKGPY7oGVIoYUZqRCFJMZz/u227JebZP5DnMOtmwghQ5WvPnTCh3JV7UKqIjdJFk+qN691/gtOika5qGAkOBkq9OnMmrvXNWMyXYUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kh/CphwLEDclf0e+dl9U3bdXAG2j1a1qt9my+oQSd6U=;
 b=gvknp++yBqBkWDp1sPo/Og0TDCu5IuzhQINeZ3BTqRYkjxOnbb72hwClLUV6qYcLfQYHbjUoabZ3T/YEBd+n9ExOQkMxhCHmJpoPt2k1eLiWnl2AQc1/+GWobSVBpn8mbFPb6ecrTs2G11qwbzOjop0pibzibNYAGYngfzuOSTd4byNeoxZplVJNI8rDJjdLk1/KpGtsacfmyPZwT4UoKzmvwjGB8sUmvdhxeuPu75CxJQWWVhOpRhoefRcacCEEZmMfh6DIGGH75AgdusCapUB17INfOh/YBHcAMjIWFz3rZYsmLDH/xUk55Zl1c1v7OotoImj9zTwuWgfpwQb+sA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:49 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:49 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:25 +1100
Subject: [PATCH RFC 09/16] dma-buf: Add dma_buf_map_dma_list() for DMA
 address only importers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-9-b672717c7fc9@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=9496;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=GTaIvx3WDoL+5+vdBiiPXfT9wg603tLlocW2G3ZvErU=;
 b=lHAugkphDg+dUyKhoZS6Jc/e+EcpOXu6LOCabwLBeKiwtjcs1BP8id1OulsJ3N3CvDCGCzSLR
 A6nWyKCA9dlBgaijdJ/db3StxtdFpcPq01rQepJgucpeYLj1jg4CoGv
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0040.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:206::8) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: de437056-e927-4b11-b80b-08df4f79ced9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	PI0fSIcdHwnaVHgKvE18aJJw21+V55S4E0yhcmJWfmhKk9SIW2pD0Kw+qKwr5lhdScvF9lUCzobfTL60WKTFFJ2VU7y2SPVadUY+grFpwBQyxQJdRLUbANYGBZ4HpXnoZo4R5Ll2Z2qWHB4ghwkMMEE5y4jdz893O2lrTD531vEKU1jaspVY6yx9k5fwnjI5J0saFoVSG+JX0WGqQUshFmUhPVB0dBGVD6FJKru55cMLcL00mImSJ6qeFrnqpCtTXlSnckwh38xSezbCwzeTLOz11QnyeO9tNS78iF+NMA30HgN0SQPKeG5U0gnOxwXAx7n/vZC5F0mjsJRyPdKkRD8uBtZFl8lADcy/lXleaXbV/RC0e91alBBIfOUefyA3yRQ4cAsHmNcYnbrcFMAEfmXiiXwCzNo/yFUiLyAdF8z8/xOaQ7zT38WsjEmpKsUTWUNxqx32hD+xyX3X0n3zYpO4Tuxhp9XRUen6Tc46xgpimZpjby1+MMPqC9MZyAKZBUs5QY+aq9dLNnRaBhZgRNX1kIuwIeB+3sGtGlbdLlnp7NGYvf9H6Op1o5z3tEBBAg6sOyKLhR2E5wBtl1VlVF/74LyuZX0sk6NhdH3ZIAwfRCo495U96qRsfffQL/a7ICJYD4u+Z1TqOBtPCyDCsU18tMXhdx5dNrf0GGJq4CjqrdJFW1N2KUhJvAJstKbHb6wTtZBjGwbO2mradDEaXw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R2RFZCtjTFFVc0doYVYwdHlyNmpoUTNlUDRaTnM1UmJYYlE4a2l2WGkzWUVq?=
 =?utf-8?B?dlVRd3pNMUxHTVBHVFlNU1dnV1lmWnJvUmxxV3FYc2grTldtcEdLNVVYdUJP?=
 =?utf-8?B?Qm94NzRXY3FMVXlLaHNnMGE3cERxU1BLK0o1SmU1bVVtYWdmdDVFMDJHNjRT?=
 =?utf-8?B?MVBZeE00MXcrQzB4bVlGaUpMaWFzcVl2eUx1MnM2NDUrTVhMaXlCVmlRR0lu?=
 =?utf-8?B?em9jTTRIdlVpNXFxdUdlZ2Z6ck1nWnNoRk94RXZ6THBuYm14eEZhQnoxb2RM?=
 =?utf-8?B?Mkd0aVJqeTFoMkMzNHRjc0luaytVdTZXa3JMc01xQlc0ZVJEVjBPbStOaHZj?=
 =?utf-8?B?WStqWktRUVkwdzUxY0QwRzlOaGVDM3k3cW0xSDR5anFuNTVvVU8xbzhGUWk0?=
 =?utf-8?B?ZEg4L3RmM2tTdHMrbnA4eW4yOHZveUZ1ZFBSekkyenVDTys4cWE1Z1BFUkJn?=
 =?utf-8?B?dTBSd0RiTUg2ZDUrZmJRQm5kZHd6VmRhTHErOFdhS1h6VjRCMHE1L0Q3d3Ji?=
 =?utf-8?B?SytPNXJ5UktrWXJEYmVGais1OWxHZEdvbEgvZHVDaWs3MlFyTFBjRjJNVXpC?=
 =?utf-8?B?WFI3dDBpL3J4QnRlZXNnSE5uSENnbDl5U0poTW1BOGdKUndvcjVzejJ6YUxn?=
 =?utf-8?B?a1RuSlRLYVJCZVQ3ZG13M25yK25SMG5JcW1BMXFneGJIUGhoM1hYZFVpYWZi?=
 =?utf-8?B?OUN6YXQyTjJRMlpUdEVUVy8vcTkyZ3UreHM3dFVOcnhROXNST3FOSWp4cVlQ?=
 =?utf-8?B?UXB3ZUtKRUpBWUIwMzFpZDhmUCtOc2tMMHkrTXFQSVZVRDNKMldyM3hIZHJq?=
 =?utf-8?B?THZuRFhaeHRtSnIyaXJJdlo1S042ZytoUlBTUjNURnZVVzZvZjR2NDZlMzIy?=
 =?utf-8?B?SGkxampwNUFPZGcwVXVKQkpRTm9PQjhQSDljQnN0OHRRbFZDMUxPVlVHUWhG?=
 =?utf-8?B?TWsrQlFTMkpPNFR0SnczQ0pUdWNJY1B1V0pLZEVKajR4d2dDRlBNTllQSFpM?=
 =?utf-8?B?cmpIeFFweTZRc1EvQ2lveGdhMFdYQ0t3Y2k5WllBMEVSVlI3bC9SbFY3RnAx?=
 =?utf-8?B?b0lNYTJRVFBLUnFzKzg1K3NoOTlkWCtUTU5EdzkyK3ltMGc1eTdJdi9SbXNC?=
 =?utf-8?B?dEhTQWNnc3pRTmRDTVFDSHo2SkxiamtEdndETGNYMkRYRG1qdmpMVVg5NHJu?=
 =?utf-8?B?UHViL1Z0UStZNTBSbnZOVkVlSm5Vb1lwSW1RZHdGTGY0TmhJK2tSSTFtUFV2?=
 =?utf-8?B?RElYdFJrc1VEWTFQUlBzOW5meDNKOWRtajN0UDFiOVQrWWRSd0RYUlJOY3lI?=
 =?utf-8?B?STMvL1E4OGk3TFBzb3NtZ0FHWXNNSHoxa2tIWTlIZisydjV1ZTIxZkJKUWds?=
 =?utf-8?B?alBGT2p1anNQbXZyenkzVGxSTlVKc1BMR3dNYzBYeHJwRmF1M0FyTnVheU1r?=
 =?utf-8?B?a1BXa2U3RjN4cTY1RWtRd1V5RXg3WC9ITHg1UndBY1AxbmhqdWVJdEhDd0Ny?=
 =?utf-8?B?SXFrMEQ1UWtBcWJCK0h3MTFVS0JHVXRubktlMkQ4cjVYYnZ5ZmVVSmJMNzlm?=
 =?utf-8?B?RWwzdUJmUjZXN1pjdjZaMnJFdlJDZEtQTmZhcm5IalIrTzZXUlYrSE1JbE10?=
 =?utf-8?B?cGF2WXc1bzdIbXozd1VITlJLL3N3Y3BDQkZ6NHpva3pjR0k2L1lBQWZST0Jk?=
 =?utf-8?B?cmFZWlp1NU9hSjY2TzRzcmgyWHFJUi9PRWpRQ2VIRWtJNGtFSFQveHNCeGhI?=
 =?utf-8?B?bE00NUZIeHBxMnVkMTlxdGxES3JwS3dLbnlwMW0xRTlhMGNJRmQ3OGxVVC9E?=
 =?utf-8?B?M2tVdEx6ZUhOVzViNUx3TTJFU04xbS90SlV6UTlkc1QyTGxlektLdDhKUWFo?=
 =?utf-8?B?d3ZNMlJGS3lPL0gxVTlTc1l2dVdUVDlZNG5XSm5Ud2ZXZ1dacFIvZVpKRm1w?=
 =?utf-8?B?Kzc5Lzl5VDNZOUFrWUNDalNwTzRFZ1NmVWNramttK0xQMkF2d21vMGN6ekpK?=
 =?utf-8?B?eEI0azVSdmRzb011ZlZUbEoyVE1KSkEzbFdtVkVhL0p0UE1jTHV2bitjbXB5?=
 =?utf-8?B?QjJUS25weG5VUEd2dSsrMVRtS1pKRjNHb0QwekttQTZ4cFBSbkdYeHppbDls?=
 =?utf-8?B?WFpIbGp4VGRzSWVYdThHSElkc1VGczk4eHZxcWVadXhQUGxTRGRvUDNNN01q?=
 =?utf-8?B?UDROendOSUtHVkEwblYrVEI4MW1kR3ppZjkzQk5GZm8zYmZsU0JtQ1NWWFJU?=
 =?utf-8?B?QVEraURhaThzZGR4MEh3NXVhdGpvMS9aT0xNajZEVHJ1UVZOSUZWcktZWk4w?=
 =?utf-8?B?TXdrSUtEMVlrRDQ0ZUFlSllYQjZ1QjNJd2F6eVEycU1ZNVNIUTBlQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de437056-e927-4b11-b80b-08df4f79ced9
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:49.0932
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dqevTgRIxsCbaoh2tN53A5SPQuok/CKsSeL8sp7chdInRLqKuTLDxtStClQgqkUTHmmeEew6IOtpBU4+3VzAFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

The sg_table is a poor fit for what DMA-buf exists to exchange. Every
importer has to walk a scatterlist to get at the addresses it actually
wants. Replace it with a simple list of DMA address regions.

Add dma_buf_map_dma_list() and dma_buf_unmap_dma_list() as the
alternative to dma_buf_map_sgt(). They return an array of DMA address
ranges, valid in the address space of the attached device, and the
total size. The importer holds the list until unmap. Pin-on-map and the
fence wait for static importers work the same as for dma_buf_map_sgt().

No exporter changes are required for compatibility with importers
using dma_buf_map_dma_list(). A converted exporter already returning a
dma_shared_buf uses that to create a dma_addr_list directly, otherwise
the sg_table is converted to a dma_addr_list.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-buf.c | 191 ++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-buf.h   |  12 +++
 2 files changed, 203 insertions(+)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index 799be8cad3ca..395903fea45e 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -1001,6 +1001,51 @@ struct dma_buf_dma {
 	struct dma_addr_list *addrs;
 };
 
+/*
+ * The DMA address list of an exporter that maps an sg_table itself: the
+ * table's DMA side copied out, the table kept until unmap. The exporter
+ * cannot tell a list importer from a table one.
+ */
+static struct dma_addr_list *
+dma_buf_sgt_map_dma_list(struct dma_buf_attachment *attach,
+			 enum dma_data_direction dir)
+{
+	const struct dma_buf_ops *ops = attach->dmabuf->ops;
+	struct dma_addr_list *addrs;
+	struct scatterlist *sg;
+	struct sg_table *sgt;
+	int i;
+
+	sgt = ops->map_dma_buf(attach, dir);
+	if (!sgt)
+		return ERR_PTR(-ENOMEM);
+	if (IS_ERR(sgt))
+		return ERR_CAST(sgt);
+
+	addrs = kvzalloc(struct_size(addrs, ranges, sgt->nents), GFP_KERNEL);
+	if (!addrs) {
+		ops->unmap_dma_buf(attach, sgt, dir);
+		return ERR_PTR(-ENOMEM);
+	}
+
+	addrs->nr_ranges = sgt->nents;
+	for_each_sgtable_dma_sg(sgt, sg, i) {
+		addrs->ranges[i].addr = sg_dma_address(sg);
+		addrs->ranges[i].len = sg_dma_len(sg);
+		addrs->size += sg_dma_len(sg);
+	}
+	addrs->priv = sgt;
+	return addrs;
+}
+
+static void dma_buf_sgt_unmap_dma_list(struct dma_buf_attachment *attach,
+				       struct dma_addr_list *addrs,
+				       enum dma_data_direction dir)
+{
+	attach->dmabuf->ops->unmap_dma_buf(attach, addrs->priv, dir);
+	kvfree(addrs);
+}
+
 /*
  * The sg_table of an attachment: made by the exporter's map_dma_buf(), or by
  * the core from the dma_shared_buf its map_dma_shared_buf() hands out.
@@ -1117,6 +1162,8 @@ static long dma_buf_map_wait(struct dma_buf_attachment *attach)
  *     - dma_buf_unpin()
  *     - dma_buf_map_sgt()
  *     - dma_buf_unmap_sgt()
+ *     - dma_buf_map_dma_list()
+ *     - dma_buf_unmap_dma_list()
  *     - dma_buf_vmap()
  *     - dma_buf_vunmap()
  *
@@ -1135,6 +1182,8 @@ static long dma_buf_map_wait(struct dma_buf_attachment *attach)
  *     - dma_buf_end_cpu_access()
  *     - dma_buf_map_sgt_unlocked()
  *     - dma_buf_unmap_sgt_unlocked()
+ *     - dma_buf_map_dma_list_unlocked()
+ *     - dma_buf_unmap_dma_list_unlocked()
  *     - dma_buf_vmap_unlocked()
  *     - dma_buf_vunmap_unlocked()
  *
@@ -1486,6 +1535,148 @@ void dma_buf_unmap_sgt_unlocked(struct dma_buf_attachment *attach,
 }
 EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_sgt_unlocked, "DMA_BUF");
 
+/**
+ * dma_buf_map_dma_list - Returns the buffer's DMA addresses for the attachment's
+ * device, without a scatterlist
+ * @attach:	[in]	attachment whose DMA addresses are to be returned
+ * @direction:	[in]	direction of DMA transfer
+ *
+ * The alternative to dma_buf_map_sgt() for importers that want the DMA
+ * addresses and nothing else: an array of ranges, valid in the DMA address
+ * space of the attached device, with no struct pages and no scatterlist behind
+ * them. The importer reads the size and the ranges of the list and nothing
+ * else, and nothing in it is the importer's to free. The same rules apply as
+ * for dma_buf_map_sgt(): the dma_resv lock is held, the backing storage stays
+ * pinned for as long as the mapping exists, and dynamic importers must wait for
+ * the exclusive fence of the buffer's &dma_resv first.
+ *
+ * Returns: the list, valid until dma_buf_unmap_dma_list(), or an ERR_PTR on
+ * error. May return -EINTR if it is interrupted by a signal.
+ */
+const struct dma_addr_list *
+dma_buf_map_dma_list(struct dma_buf_attachment *attach,
+		     enum dma_data_direction direction)
+{
+	struct dma_addr_list *list;
+	long ret;
+
+	might_sleep();
+
+	if (WARN_ON(!attach || !attach->dmabuf))
+		return ERR_PTR(-EINVAL);
+
+	dma_resv_assert_held(attach->dmabuf->resv);
+
+	ret = dma_buf_map_pin(attach);
+	if (ret)
+		return ERR_PTR(ret);
+
+	if (attach->dmabuf->ops->map_dma_shared_buf)
+		list = dma_buf_map_list(attach, direction);
+	else
+		list = dma_buf_sgt_map_dma_list(attach, direction);
+	if (IS_ERR(list))
+		goto error_unpin;
+
+	ret = dma_buf_map_wait(attach);
+	if (ret < 0) {
+		if (attach->dmabuf->ops->map_dma_shared_buf)
+			dma_buf_unmap_list(attach, list, direction);
+		else
+			dma_buf_sgt_unmap_dma_list(attach, list, direction);
+		list = ERR_PTR(ret);
+		goto error_unpin;
+	}
+	return list;
+
+error_unpin:
+	dma_buf_map_unpin(attach);
+	return list;
+}
+EXPORT_SYMBOL_NS_GPL(dma_buf_map_dma_list, "DMA_BUF");
+
+/**
+ * dma_buf_map_dma_list_unlocked - Returns the buffer's DMA addresses for the
+ * attachment's device, without a scatterlist
+ * @attach:	[in]	attachment whose DMA addresses are to be returned
+ * @direction:	[in]	direction of DMA transfer
+ *
+ * Unlocked variant of dma_buf_map_dma_list().
+ *
+ * Returns: the list, valid until dma_buf_unmap_dma_list_unlocked(), or an
+ * ERR_PTR on error.
+ */
+const struct dma_addr_list *
+dma_buf_map_dma_list_unlocked(struct dma_buf_attachment *attach,
+			      enum dma_data_direction direction)
+{
+	const struct dma_addr_list *list;
+
+	might_sleep();
+
+	if (WARN_ON(!attach || !attach->dmabuf))
+		return ERR_PTR(-EINVAL);
+
+	dma_resv_lock(attach->dmabuf->resv, NULL);
+	list = dma_buf_map_dma_list(attach, direction);
+	dma_resv_unlock(attach->dmabuf->resv);
+
+	return list;
+}
+EXPORT_SYMBOL_NS_GPL(dma_buf_map_dma_list_unlocked, "DMA_BUF");
+
+/**
+ * dma_buf_unmap_dma_list - Release a mapping from dma_buf_map_dma_list()
+ * @attach:	[in]	attachment to unmap buffer from
+ * @list:	[in]	the list dma_buf_map_dma_list() returned
+ * @direction:	[in]	direction of DMA transfer
+ */
+void dma_buf_unmap_dma_list(struct dma_buf_attachment *attach,
+			    const struct dma_addr_list *list,
+			    enum dma_data_direction direction)
+{
+	/* The list is the core's own: only the importer's view is const */
+	struct dma_addr_list *addrs = (struct dma_addr_list *)list;
+
+	might_sleep();
+
+	if (WARN_ON(!attach || !attach->dmabuf || !list))
+		return;
+
+	dma_resv_assert_held(attach->dmabuf->resv);
+
+	if (attach->dmabuf->ops->map_dma_shared_buf)
+		dma_buf_unmap_list(attach, addrs, direction);
+	else
+		dma_buf_sgt_unmap_dma_list(attach, addrs, direction);
+	dma_buf_map_unpin(attach);
+}
+EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_dma_list, "DMA_BUF");
+
+/**
+ * dma_buf_unmap_dma_list_unlocked - Release a mapping from
+ * dma_buf_map_dma_list_unlocked()
+ * @attach:	[in]	attachment to unmap buffer from
+ * @list:	[in]	the list dma_buf_map_dma_list_unlocked() returned
+ * @direction:	[in]	direction of DMA transfer
+ *
+ * Unlocked variant of dma_buf_unmap_dma_list().
+ */
+void dma_buf_unmap_dma_list_unlocked(struct dma_buf_attachment *attach,
+				     const struct dma_addr_list *list,
+				     enum dma_data_direction direction)
+{
+	might_sleep();
+
+	if (WARN_ON(!attach || !attach->dmabuf || !list))
+		return;
+
+	dma_resv_lock(attach->dmabuf->resv, NULL);
+	dma_buf_unmap_dma_list(attach, list, direction);
+	dma_resv_unlock(attach->dmabuf->resv);
+}
+EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_dma_list_unlocked, "DMA_BUF");
+
 /**
  * dma_buf_attach_revocable - check if a DMA-buf importer implements
  * revoke semantics.
diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index 719296a3d47e..c20dae88bf05 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -612,6 +612,18 @@ dma_buf_map_sgt_unlocked(struct dma_buf_attachment *attach,
 void dma_buf_unmap_sgt_unlocked(struct dma_buf_attachment *attach,
 				struct sg_table *sg_table,
 				enum dma_data_direction direction);
+const struct dma_addr_list *
+dma_buf_map_dma_list(struct dma_buf_attachment *attach,
+		     enum dma_data_direction direction);
+void dma_buf_unmap_dma_list(struct dma_buf_attachment *attach,
+			    const struct dma_addr_list *list,
+			    enum dma_data_direction direction);
+const struct dma_addr_list *
+dma_buf_map_dma_list_unlocked(struct dma_buf_attachment *attach,
+			      enum dma_data_direction direction);
+void dma_buf_unmap_dma_list_unlocked(struct dma_buf_attachment *attach,
+				     const struct dma_addr_list *list,
+				     enum dma_data_direction direction);
 
 int dma_buf_mmap(struct dma_buf *, struct vm_area_struct *,
 		 unsigned long);

-- 
2.54.0

