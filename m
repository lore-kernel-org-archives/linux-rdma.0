Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978014;
	b=NobRDhp3GpQMank+Nl+cEvc/ZtDWbAMK9TOONolHxKDqhJcAmoS+p4MSVZ5RsDP2NRuU
	 1xusghfwa+BmBy/A5m8b/oR6QIGhHqdKxCEMmA++taTwat5iDzwmVFRJcKmfkZ2IRykR/
	 ZUtI7em8EOizUX2NVZopSwYj4qfTye2hf4LqatsKOL5T77WZ4qVkiCQ1rh7ProBrJ6QXy
	 2tV5dq5cW+66sjH5Q/AoJrr7f8A+HJtIpxCWEF5bipJByvyZ7wHYgO5cdZ/B3ifF2d5K0
	 FR+7MpywflycNpo5/7jqVU/gmFGYLIKbXVV+YKA/soT2S+wPNcdsnC/Vlq0R3kDHQTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978014;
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
	bh=neUYclfqBk9z8Ofdklcn7B2u22cakr4+O2JyXDAjjBM=;
	b=siMcc68j0FPELZfcGDWB1dqpxEEEBmL02+o6hUkSEG0oXGjvkN0ko32onnC58d5cqEzJ
	 3uH84qfI2v9720qcYOFIAAdhRDqxt4CHtl+pCze2iTFotmaJo0IiomNkcOllCi1K238c6
	 VLYYYX1Tsv8Gf9hh/WHaqZm6DDR5cUbxDYJ0/nsi3ZgDpx0i89VbgsGZn8cpcrZqt4zs1
	 Ky9cyiLs4uoMV0jKXddIZApl6rIgxaCoZyCmCKrv0kcY6WEsLhKmBw6j3QtAF4EdSzOth
	 uSaAZGM8SD/a0pGRksPCQsg1fFf2uDf20O6Qode5cE0GX5zaeMrglZ6WSPkrX7WqNEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VyHvvOZI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30158606A6B9;
	Fri, 11 Dec 2026 08:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30158606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VyHvvOZI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=te2OUmqZCmX6GNdYK84Xw2SH/d6DC9cy35BqHnrFUkv3vitrkEZdv1UGImCmx4FO9TQYyOpCkIjn2uJ9d/Axf5YTE3Ihp49ESEaKO80lUvEjkCjNL6ZoxhsNV61dxNr/3MpwscUlL1WZshA1eLHlzEoosPeD5XWAhlnPBACXU8gM1xeabtL3nQaoLFfCmS3vTsNhy0SQAfLLCVaapBerZfFkqOCwCGU75O2wYIlvj6p8Id0rYkypFKpRQgv/CFp5tZvxKBwtzF4Ow+CafMMTMEn3HqwtZx9o7b5Q4n1LaTRmzaNSzACDfZUhRWvXlqpahBUUFgkZ3M8sEh0J9dyU7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=neUYclfqBk9z8Ofdklcn7B2u22cakr4+O2JyXDAjjBM=;
 b=zLLfUxykY+NHqHsXVaQ7ClV6QPzaUwOoTjqKP0eUn5MtAcwNA33OTRINkcGRLKeTFXFMNp/3rHMNIYdq3E9gCHy4x999VNcdHfeLTsIlelog968BozG3+cy2SBq83cZECSu1fXcuKUxhahG2Wqyc4E+J6PO1ZeMI1fCDzpxnOiCX0Nt2cqAEDDOdiQmOcbBgJHNitSc3N0nKyMU/3PNweFWPPzEp+gY0XNv7l7g0GaEA1uIfh3oaxL4iT76YBaIURaFMQuMZLcVQuWWEkL1xF7BalqSXKUHjsjsxgyrnwj796A7HEXTSsPQzLRNcuS1bozBLgQ/ZZFY9Ut7Cqm49YA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=neUYclfqBk9z8Ofdklcn7B2u22cakr4+O2JyXDAjjBM=;
 b=VyHvvOZIjhIGcXLcXkkH8DOjpA4LGLnbgMMoApOY261WPAUzHKr+Mv8cKiwyB9BPi60e67Rh3ITJYGO1IphbUYSG0RGFzFS7v+IDyJy+B5M/e6PSHJL/GBYjB3Szn09gcU9lC7ILuV7KJJAQ8EoctF3QpQJS6abuVAhctMsD7sh80JpqPMgc1iU0zOUBEMFkxvyuPAF3gAJiq4gqNzlLF/uhaV/qIMbVBJDmNP+3Ny31Z8ryxYzAGVmqFklXLLZAtY7mZlNzLPPjGaPhujF7CrIYeX8swrHX0+9+14vZu5rHg+IVqcgh6aHpu+nfwgk9O6eVDAA1aJOD03Pa2RD/Xg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:33:18 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:18 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:04 +1100
Subject: [PATCH 08/17] dma-buf: Factor out the pin and fence wait around
 the exporter's map
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-8-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=3745;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=r/JspFp+FqVCsT6eZ0OqoEalk3AjQG/zlHJA7+FFhKU=;
 b=Am1ltFAqMor7f7mgs863HUPJJg4wKVSHhmQJthk9WNBvkGgqMaYC63nT3rRiWoqF3POJHmD8F
 Lxf6L4Y9snkAkkL5BHtziLclCy4V7YTsFU80jxYXpQt/Jgk/13gh+uT
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0061.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:203::6) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 9d94e96f-01ed-4899-3e98-08df57616801
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hJJ/u+jQahUKXPAxYYpn6O+M1jZGlGKJxYyx/pdpWdJjIjZatmDvWPlA4V1Z6xt+OWtqkCfAdypN69Ufm3CTO7E32zZJste5A4oHFD7/vSgVmMvFHEsS2VczwupdIlMOvYbs2PoahKZNh/mHbIH1M+nFzVwqRJSkN7hX4AndcunxRHzl4BpF5AmF85cvZVG7Csk4C+CdA9//8wT0jl4TEW93uYETu8NM+5rBllD3LquoMFQiL7Rassrg6goQLRA8qtpEdfUzj0IBzUAiar13bF5junobH2oBFrkANSJQcKt6C7HgtuwN1yRyvp6AkTcMAFv4xheo0ZhXmIF9IV2Mr7OOVlw2/0QjZQJihGV6KDzWg0mPAeHp7laF9ZEKSXPn/bxuMCK5YSSnaSjgW3EEr/9fpQWAXjYdgUCaFJ1X8Ar8fc9La/BEBNKRUH8F7Av2UQ1UhiPGoxNwpnK+o0rRnu3I3neXTWzGHm8xZ2ECV1AH+K5mU0OKQDOaXg0lglZKj4sleK+d5qurQh1P8VA3xwJb0Z1QIrZW/T9ZtJMThoi+YKQQO6QXafVdt7rC86aF7LdvyGajooHeMj6qrE39ipX5sUhyu8YQ3T57vkllrMQFGboBSIl1BEsjzJlR6LuGUW8m3SIdSJKns5ubjDJuo6G4gwE5GuXjxL9yWQe9torpesEiq7JNCtQkT/XssNOzYL2XNSBYxo7977wgZ/yC0A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eHhZZlMxM1FmaENrSDZxWHFqcVcycjJwYWptYmRIUHpMQVFEWkVqOHRpU085?=
 =?utf-8?B?ZHQvZjJOVHFqWFZvS2xZYjZtUC9lZ1VtWVhueHVnVXBEVFcwUUQyWC9aRXFI?=
 =?utf-8?B?anV0WDduZmUxSCs0SkJrRXExczFJWWtGM3JmTndDWHAvL3pBMUcyQmtxbGxw?=
 =?utf-8?B?Tkp5aWxSQ2FabXBQTktQejA0ZlByS3lYczNaWDMrVUdDaGtmRFlVRDR5anZZ?=
 =?utf-8?B?aEhlbFZTaHZ5azlSc1RVdG5pUzRTelFVbGhVK0s0NFJQT2gwMVp5bzk0UXhS?=
 =?utf-8?B?Mk9Oa1MvTElUQ04wWWVHTWlvdzNTSm5uais3WCtmaWR4M2h2c1ZPclZqdnA3?=
 =?utf-8?B?YkxRVURJWFpnL0E3TDZ3YSt2ckpBTkVPTnlHN2VyQ1pWOVVPVnFacE56QUVH?=
 =?utf-8?B?U2xhdTAxb3dCc1FNWFN4Q0JYL3FTZ3VucHFBTk9NNkxzNnN2dUNMak8wVEZo?=
 =?utf-8?B?ZVNKUlk3bFVqUDV0Yy9QMGtiQXRkalhoOWFVZGtpeXZkR1pXc3JqZ3RUUlps?=
 =?utf-8?B?RGdDVlBWNWlmOG9ZYnVRK05YbXNxTXQrNGllL21aN0U5bHlBdnlrS2JVUUkx?=
 =?utf-8?B?K0lvOU0vSktlb3FXVUI4YzNlY1RzYnI1VXlmNWZwbHRWK2JGTTRzRDBqS0RO?=
 =?utf-8?B?dERHbmcySGdsYUE3elJ3MGI4cEFheHlrck01TjBaL3JqelJ3Nm5XN2NwbXBF?=
 =?utf-8?B?SENuLzE1akxsbUMrUDJmZklRbWwzSnBEYVUvQStTaFgreTI1VTBJVU9qeFBO?=
 =?utf-8?B?Y3lIWUY2UnorWnFxNHR2RUxYWTl0bmdZdnljallaY09aZWxRMlo5M3RMMjI4?=
 =?utf-8?B?Y2l3czhLekgyUFRMVlhERXBlcDk2MC9kMWZTQU9EYUp6Y2dkNGNoam9yZHBT?=
 =?utf-8?B?eTRRdWxiNnFqVnlQNGRndmxRQjBDVzVWemVtU3Y1MjNHRzB4bFFTNWVIWEkx?=
 =?utf-8?B?QjhGWVVrRnVxMTVrODVRSko5RWlpakp6UzBzZ0k2cytFYUtyTnhZNFlkZzBH?=
 =?utf-8?B?V1ZyOW1lWlNiYWN0TmhvWTFSVU5kTGU4bGxTU0M1SmEyeG4rNU42VTM1cmw4?=
 =?utf-8?B?ZTJFYUF3Lzg0VldkN2U5NHNmZW5yRFJaMWd0emZxK0FaWXRNZzJQeDhWSXNt?=
 =?utf-8?B?Zi9Oa2Nkenl6ejNFWW91dnFjNnNnK1pHZmU3VmZYbTlob2wrTmpDcnZLSUli?=
 =?utf-8?B?RXE1Nzl3aGVYWFJiTFZ0em9YYlhybW9hZW5yanV1WHVndjBuYUtjVXRXM2hM?=
 =?utf-8?B?SWVZM3hqK3lLU0FvSUJyNGFiSUl6QnV3NGc1UjJXY2Uxend0RE5FTVhRaHkw?=
 =?utf-8?B?bnl6Rk9RdFY2dHRDV2FQR0wrdytKMEY4YktEME9vQ3grNlNjSmdPMURwVXJV?=
 =?utf-8?B?bnBWcDhsYW1XY014bDB2cml2Q2NMczR5M2hkM3FIMG1PMElvU09IcFlWdjJX?=
 =?utf-8?B?NzBaZTFLai9ReC9QcVZwakYxaFM0T3BlcGp4bk9CcGRsMlpNMXlEYU51V0s4?=
 =?utf-8?B?aDFLQnVzTGlIRmd0a0ZjRWNqSnlraEg1WnVEdkhiUE8vWG9meWJvR2w4QVJ2?=
 =?utf-8?B?UCtuL05iL0RTZXZrcllhbGh5eEo5dW1xeHI1RmRueldtNmNjUERKRnlwUlVE?=
 =?utf-8?B?eHVBdjI0ZVRhOFhNdENRVFozNUM4ZmVOcCtueWVabjNxU2pXTDBJVmE2R3M2?=
 =?utf-8?B?SFFOeDZTSTVWUFAzZFFVdEpwbS9GUkhQVzYvai9nejJLQVBYWWpVcmZObExG?=
 =?utf-8?B?YmJTN0o0d2xEbTlMQnVFQzhTby96SXlBdG9Uc0hMTFVCNHVBdVNwNjRlNEw5?=
 =?utf-8?B?QXlKclExYzZHcDJ0d3MreWFpUWxpajRlcmVncEZjYzZLd3NZVjBISjgveGVP?=
 =?utf-8?B?UjBab2hLYXlEbHR6Q0NsTytvendmTjkycFFSaU5NM2VWK1pNNUl6OXJLMjVx?=
 =?utf-8?B?elhvRzJ4dXROS0laOFdWd0pOT04wT3pnMk5MdXlCVVJxbFVNaG5TSi85Tkk4?=
 =?utf-8?B?VUpxMnN5ZVAycVZQQjhwckxyUDVkY1BGTG4zTjMrbnAvT0kxb2ZrMktXUnR3?=
 =?utf-8?B?MGRVazgvdFVZVjJ6YlAvTW1kcFg4anFxdHI5ZVZOM1lHT3hnRGNTNmhGUEp2?=
 =?utf-8?B?S0MxcXBac0Z0a1JKMktLZ29GQUZqQkZUT3FPa1JGQjVnZlcvL3ZzM3NXbzE0?=
 =?utf-8?B?M0FwM0FIQTdIOUhmU2U4TnYyMGx4bC9LRitlL0cxbW4vOCt6WWdXNElTNkRO?=
 =?utf-8?B?YTZQOTJyWm1GbjhhNU9Zd0lMZzhhRlNBTFZzSlBSci9rZFNob3l5NlEvSk53?=
 =?utf-8?B?NmxLeG5oZHRhdkZKSzZ2K1luQjhmQk51bXp6TnpkaVpXRlg2OHVpQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d94e96f-01ed-4899-3e98-08df57616801
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:17.9320
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3j996fTMcD0tsMYwCQkeYenDWqsOutLZRHvhzTDwuHcb2OMhHVPgJWopsxWJTStFtcVSX8vIPLJRAsghxqP7Dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

dma_buf_map_sgt() pins the buffer for static importers of exporters with
a pin callback, calls the exporter, and waits for the buffer's fences on
behalf of static importers. A second way of mapping an attachment is
about to need the same steps around a different middle, so move them
into dma_buf_map_pin(), dma_buf_map_wait() and dma_buf_map_unpin(). No
functional change.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-buf.c | 72 ++++++++++++++++++++++++++++++-----------------
 1 file changed, 46 insertions(+), 26 deletions(-)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index 0b8da0c0bc5f..9251851fcdaa 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -946,6 +946,43 @@ dma_buf_pin_on_map(struct dma_buf_attachment *attach)
 	       !dma_buf_attachment_is_dynamic(attach);
 }
 
+/*
+ * Pin the buffer for importers with static attachments, if the exporter
+ * supports pinning.
+ */
+static int dma_buf_map_pin(struct dma_buf_attachment *attach)
+{
+	int ret;
+
+	if (!dma_buf_pin_on_map(attach))
+		return 0;
+
+	ret = attach->dmabuf->ops->pin(attach);
+	/*
+	 * Catch exporters making buffers inaccessible even when
+	 * attachments preventing that exist.
+	 */
+	WARN_ON_ONCE(ret == -EBUSY);
+	return ret;
+}
+
+static void dma_buf_map_unpin(struct dma_buf_attachment *attach)
+{
+	if (dma_buf_pin_on_map(attach))
+		attach->dmabuf->ops->unpin(attach);
+}
+
+/* Importers with static attachments don't wait for fences themselves */
+static long dma_buf_map_wait(struct dma_buf_attachment *attach)
+{
+	if (dma_buf_attachment_is_dynamic(attach))
+		return 0;
+
+	return dma_resv_wait_timeout(attach->dmabuf->resv,
+				     DMA_RESV_USAGE_KERNEL, true,
+				     MAX_SCHEDULE_TIMEOUT);
+}
+
 /**
  * DOC: locking convention
  *
@@ -1202,16 +1239,9 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 
 	dma_resv_assert_held(attach->dmabuf->resv);
 
-	if (dma_buf_pin_on_map(attach)) {
-		ret = attach->dmabuf->ops->pin(attach);
-		/*
-		 * Catch exporters making buffers inaccessible even when
-		 * attachments preventing that exist.
-		 */
-		WARN_ON_ONCE(ret == -EBUSY);
-		if (ret)
-			return ERR_PTR(ret);
-	}
+	ret = dma_buf_map_pin(attach);
+	if (ret)
+		return ERR_PTR(ret);
 
 	sg_table = attach->dmabuf->ops->map_dma_buf(attach, direction);
 	if (!sg_table)
@@ -1219,16 +1249,10 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 	if (IS_ERR(sg_table))
 		goto error_unpin;
 
-	/*
-	 * Importers with static attachments don't wait for fences.
-	 */
-	if (!dma_buf_attachment_is_dynamic(attach)) {
-		ret = dma_resv_wait_timeout(attach->dmabuf->resv,
-					    DMA_RESV_USAGE_KERNEL, true,
-					    MAX_SCHEDULE_TIMEOUT);
-		if (ret < 0)
-			goto error_unmap;
-	}
+	ret = dma_buf_map_wait(attach);
+	if (ret < 0)
+		goto error_unmap;
+
 	ret = dma_buf_wrap_sg_table(&sg_table);
 	if (ret)
 		goto error_unmap;
@@ -1256,9 +1280,7 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 	sg_table = ERR_PTR(ret);
 
 error_unpin:
-	if (dma_buf_pin_on_map(attach))
-		attach->dmabuf->ops->unpin(attach);
-
+	dma_buf_map_unpin(attach);
 	return sg_table;
 }
 EXPORT_SYMBOL_NS_GPL(dma_buf_map_sgt, "DMA_BUF");
@@ -1314,9 +1336,7 @@ void dma_buf_unmap_sgt(struct dma_buf_attachment *attach,
 
 	dma_buf_unwrap_sg_table(&sg_table);
 	attach->dmabuf->ops->unmap_dma_buf(attach, sg_table, direction);
-
-	if (dma_buf_pin_on_map(attach))
-		attach->dmabuf->ops->unpin(attach);
+	dma_buf_map_unpin(attach);
 }
 EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_sgt, "DMA_BUF");
 

-- 
2.54.0

