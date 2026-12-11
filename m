Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977999;
	b=ZLjX/LU8x9GRkI77MnowX7h+qrpHL/NG8vLmSLrdoC+kti9UhIGvvIaXHxpeSCgFEN5Q
	 xsFoPuup5Qa3OySZsbMoxmz9vEkxw4F+2aCTT7JD+RVoM6skKecZZcQ5sWnDt/WwmTfNP
	 sXCPBtzSpx5pHH6T9AvXYNZn1QINuvYiUSjf8DHpWSVZc8yHmntV0iTts/XuoeJ5QxrLF
	 9/hnc+3JAii+41ZGPZyLBFtCFCnRIV0OBGh5rz6ZaayAG9BqbBoRfDOxsi0bJCcWu3NW0
	 DsrsovX0+G16piBnLx/OwW5yZ/Fz9jsdkSo4ZaS374efHHl1p+4z7MUg6Z/Z5MvYOpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977999;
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
	bh=fHUcd8BzZdvUylKJ5lHr79NcFuvAmmEL5QyV+ll/Chg=;
	b=Qz8GZPyk60G4/B1l8IhgLB8+zH4txEZBcVt0ETWU+wTvp46QUfe4XdeyeFHwZRnG0erK
	 tI9p4+Qxi35iCqXGUWC9MafJfu+Ej6GNz0KiRJlvNHskJc4SoigmuHqpnzjGmqk+YJQ/p
	 qM+Q1/laNgna+o+9Filoe3nuNRHjZ25lqoU651txrw5006dQESc/dJkuAiop+orfG4G9Y
	 1F+nKn53e+/BVuQyryaflJRA2/ABuFcMmZQR1JVoILoAYbn0VG8jpZhhssUFpGpG2FhX/
	 DsZKGmG7Jf5/Ml0y4dXXPAP0G1ViKQCj0n2/fA9HXwgiPMPmA9aTD6SOmZigH4aNStQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="q/U0FpP9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EBA606A6B3;
	Fri, 11 Dec 2026 08:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EBA606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q/U0FpP9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SXPFiQYw5rqkMnN0JkqcnGO+WAPfzixxewwMSX8pubKGILV9+CTpjPifa6AGQzknwSV5eOznKCXjrCHQoznlesNaSqGp4B+zGgH03+Uj4WyelRy66U1p4OlUDyUnxC1dhk7JxOyX7nTFmvbQBz62DeqY+SgNLgZx4DWlyJ67w8tUBu0CZO6dnArUnTcfssxqlVUWbiAYVR/e4vsUujPVLy7rawXq9VEHK191UZiOgCIIQvrQLOJuiLEwxQGo+CNdO4y++FftOOCbIzXP8BuZoUnz8jNkrid9cS3h/0Ff7GCq2mccZNl1soJRY0VKj6iO/Ajz16aRuXSZ6Q3cAR5FxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fHUcd8BzZdvUylKJ5lHr79NcFuvAmmEL5QyV+ll/Chg=;
 b=jO7MJ0s5Q/fJJE7N0s/hNbtMsY23tbGyv+n7qfnzcs+s7+wFfPlmpwu22Sluf0ckEATEYJRW2YIAzPwMjObHMUphRnFNTTaVTggxBd+s2L0LzYelx1FL0jeHUHO70lwKHASKR1AGcM80TXyFJvwfYs/3Zg2DqsQCPCcD9vxx3NO6SpZ36Da/o2T98Fbe2akJEEZawxDOg0s0Zdv+8AvBDe3q3SxgfNEoZD8cVPzayrriyCSb7JZV6eSMgoe7e9DGwXJJ78mY1/NZUY6eT9Hlqb95foWLj00qEGmXB+gZxo9JesziqsGzUvaWBPX6jXuGJiC5slIIPH+t2xxXH9RJcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fHUcd8BzZdvUylKJ5lHr79NcFuvAmmEL5QyV+ll/Chg=;
 b=q/U0FpP9tpnLLcrhAVvWOxYsvAqQZg37MHtUm8CtY4bSzzpP6VqjaNx/EXXVAWwfiCnCSYlVy5F1W9yxZs3YtWSI4s/CkUKrlojAH7l4+bkR1u4RMaZngmokwXKhRMmjOOlpK/I6YKzMMPNQ80Fu/hqUsxu7h59MhEKuhZnIyBQdySG1yndEDxEOwJhcrwe/jEDmreKfmrlbDpVl+omj06g+K90Iz9y77GPaj+ROWMcNQ2PyH7lFQBlECJWBguZr0VSKmDBeiQJBxVRz1szEdS60sqWMbEIHfHfXhsZMG8dafLM4DwbO63VMVw7XFml5AgKr1ukTuIiY9qMK4fUluA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:32:56 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:32:56 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:00 +1100
Subject: [PATCH 04/17] dma-shared-buf: Add dma_shared_buf_map_sgt()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-4-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=13023;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=vABL9sJBNuQM0lXcDcIZWy0R4LH0kn68anCmcAgHiqo=;
 b=x4OQd6OocgxOzupqf/jUNkkc/W2s/krZa7BjHhGDY34p7LlnJ3mj37SRgJ9NRuI67/O5lfoIJ
 AWx2O90Qh1BCiTQ1Yn06qiQl2A5OH4quRIL287EHrA0k6Ve6rfzHzOx
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5PR01CA0040.ausprd01.prod.outlook.com
 (2603:10c6:10:1f8::6) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: de150be2-e71e-4ea4-27b1-08df57615b43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|5023799004|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Sk+Akkr7DbqWta44UK/4f7+8kLQGrAo+Ln32yz7VIpbQDOTNEaC8wx9IHh/7Fhd+oxWfkp5i+QUbXCfKhmkyP6nr3hwWMO0rFoea/3LB2cK45e3EQfWh2KzAZCMguyO19z+tJd+7MGC4NwHGjEelzUvPvJdkfOPSS8WRlMj0L67kPAj8GUraR/CBKsZV4yKH/9dxwOs5FSfb6MsTGPiPk8eGPncqdGcE98H1hbcRswCk12qDTSFEJz/9XRtJAcG9jOj3e0O/+Uv4BNeZfxWHOO0KYYMuXnWmy72xfy6jzAfilJKvnSuJ0RSU75u1fXt0/vbuABIB1+8pzZW1H/sxKoQ7IEDLlvrcd6NNRdCkOp5LOiamTV5NrySdoihBQkt+xjrI9/t0zlD3yfQgZVnWDSSRHmRCz25bFMx9QBGz9tu492bSszsVvacghHmi9tYqQngzrUaUAUKRIwiBKZOtAuhpwGZQx80zFAqPyVJgjrK0pHJ10sp9ztVktQUMtm70SDD+6h4hhF0E6CRoCT5pY27pmR+d6YLPl4YA8tFq9mKbz5gnP0wbAt0MGxUSwh0Ylm/z64rQKlZXCAr3JMiIKHZFkFbcwkOMawzwk33t8Lu1TQQZGHstkdIJTJlqTh8tdyBOQrNA5Kr+asqAPSnOz+VydEazrnIk0S1AppARYsGbTY/aYLh7zRjnuGVi0jJYAaBXh46LgcecdOn6bMpWwg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OTFPNWNTb3BjTVBJYnZoVEZrMXczaHNkV0JzNmR2cksxNlZBdUtISFlQOVBQ?=
 =?utf-8?B?RFdRS2FVQUU5em15YVRUbmF1V2ZGV1N4bHdTa1ZyaFJodk5VdEJ1RklhVlRo?=
 =?utf-8?B?QW5NNmI0WjE1RnBDVjh4cEl4Uy9IeGtWNG5ZZEl1U29lUzJ3UUJtZVFNQ00z?=
 =?utf-8?B?YkppNDVYOUxjQy90Y0d1VTE1UjN2L2dFSXE4SmJDY0N2TGoyZnBPb0RiMkpU?=
 =?utf-8?B?aWJMb0xtc2ZXRW00bXhQRVg3T2RKb2tDTzBaV0ZSWUZublEzQ3lBRFI1OFRO?=
 =?utf-8?B?TkZNeGMwbzJOdTBpM05DREg1K3puQktHZmo5cE5HM1pHSlpJTllPVzBlZjdU?=
 =?utf-8?B?Um9SaS8xMU5BSGo5RXR3a0ZGTElCaDMyaXIzb2NzUTdtWVU5YkZuOWllS3ow?=
 =?utf-8?B?b2tpWkQwdW5yY3ZZekMyaW1qS2Z3K2M4RWh1R2ZNMktqM2lTZlRwVGs1K1ox?=
 =?utf-8?B?cklxWm4ydENrU1JXalpEUWJmcVNKdmVEZDFZN1hjcWNyQVNuUVNaSXZHVzNh?=
 =?utf-8?B?UGQrY0dydWwxYWdoUkpFbDFhYkQvWjBkelpPck51MGhXSGJ6a0RMWmlMa1ky?=
 =?utf-8?B?NGdMVGJUTVhTUmViT2JLSU50NDBBR095Nlhlcm1nYkhvZitUdFAxa3oxRFc0?=
 =?utf-8?B?NVZXeUowK1BJeEpVNGxBM0RyZXlzTlNwN21BWUljSlgzZCtyRC9uc1JkR2JZ?=
 =?utf-8?B?VEp0TGUzS0FNS3VRMGYzc2FNbjU0c09ZK2pNK0FhWHpSS1dGclp6SkdSVVdq?=
 =?utf-8?B?SDQ0U1dUYVpDeElkSXN1cGdBWVhhUU9NdjF0VTBQRE11SlY5UVZScEFTbFd1?=
 =?utf-8?B?N1BjaXJtbit5aGNXWFZUNXQxU0lzTXB4WEVwbHFTK0N3ZVExa3I5ZWZIOTNN?=
 =?utf-8?B?cjRpYlovZXFodFpyZWtwSHJRK1Q0UWFYbHZpbWFkMjBKSE9VMldYV3FxSk5r?=
 =?utf-8?B?TktQbDlreDJTdnNFdDZpYlJXWjhaRm1zQ0p0Zlp0U3RkTEdvbjI5NjZKOXE0?=
 =?utf-8?B?dy91MTVqVk1OVitXZTEySlg5a1ZIT2NIY1pjMlRBTzlVWEdMcS8xaEwzc3k5?=
 =?utf-8?B?SytkU3NOVFZjOExFNjVlNWtJVHRsRDVhTE5lRnVjTFl2eHlnaHdUdnNhODFP?=
 =?utf-8?B?OXdJaE5OTHdtOTN3U2xCbkgxaVkvWGpPQkVjNHZHTU9RZFVSYWVZWjNUdDRu?=
 =?utf-8?B?N2t4MGlZelZpeUhsTis0RmMrM0dUZyszVHJOQi90bm96eENUZWNidy9aZTJv?=
 =?utf-8?B?ckhQbEFwNCthV3ZpVVltQ2tmTlNLU3JTQnJ5SWdaUDFaK25pZXRta1NVK0xD?=
 =?utf-8?B?YUtlVy80WVJNQ1FlRjkwTEtNd3hKb1NnZ2c4T1pDd2Fya3BOWmNZOWt2bCtq?=
 =?utf-8?B?OUx2UTRxWDZiTXorMTNGWHU0aWZtdkVTTHViMXg1azNEN2JRVXpKN0pBRWVh?=
 =?utf-8?B?UHdRbE5wVGZpNDJoZ3JXWFIvbXI5YnFWQUpxZEQ0MXBTdTVEUmZvL3o3ZWQr?=
 =?utf-8?B?V2p0VjM3RjMyaWJTQzkzb2JtSVB0WnBheFQzY3RjU2xaZEJEYVNxcnlpVmFZ?=
 =?utf-8?B?QTlWNXByZWNkQjRuS3JSWGpzQXJuU0RFMCtLQm05Y3hCUVE0Wm0zdm1NNmtq?=
 =?utf-8?B?UWdETGFCWE9IZnEzM1FuV1hEM1ppUTczT3lscVVFZ2pUY0I3R2hrN3d1U2V6?=
 =?utf-8?B?ZmxTZ3ppL1ZUZUI2ZmRqajVFTzFsVmxnaVFteDJrNU1kcGhQYmx4Tk9zTHZv?=
 =?utf-8?B?YVNJQTUrMXdJY2Z2Q0hOMGlJWkd4aU5wbmhJN1ZnT3poQ1g5M1dkOFc0VWVR?=
 =?utf-8?B?Z3ZLSld2NUZJbHM2Wm4vQ1lTV08yU3crN250akV5WUpJZWx2MzNvT2JGRWpp?=
 =?utf-8?B?S2QwN2VwdkxGVUd2eC9Zdmx4U3JwWEpPakNhL1N2bWN4T212WVAwb2dzYmd6?=
 =?utf-8?B?QU1od0xLMW8ycmZHOGNQVUJIak5Kc3RGL2FlVVR4SVRIS0VwcTR3Y0U4R2w0?=
 =?utf-8?B?bUZKZ3dSVEdFOXprT2JoTG5tMThpU3R4UDhYWDZseUVLNTZ5RHlzV0ZtM3ZX?=
 =?utf-8?B?b2pZcUZsWGR6bmRQMHQraENsQ0p2MDM0Uno3aUVOOXRUd1dmS2hYZ2QyeGxB?=
 =?utf-8?B?RHc5SmpGRUJ4UmRtbTYxYis5N0xYOXZnSGJTNkdsbGlnRW9vY1NlNWhab29W?=
 =?utf-8?B?TGRHMEhjKzBPdGRHa3BINi9PRWJQejA3bWhSMFkrUXVaN1FuS3U0QTdtanRS?=
 =?utf-8?B?N3Rxdk9DVTVacjJxcGhJTlB6STRJM0wvMXdnOWZtSnl5ZkFwampTRWtibERz?=
 =?utf-8?B?VmVhTGRXN0tERDh3b3Q4T2h5MUU4WVVlV3ozSTdkalVXeGlOSVVmdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de150be2-e71e-4ea4-27b1-08df57615b43
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:32:56.5438
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5DCJIVxN0B6+3VURKl0iSy9IoM/LpYTKBMoQXD8wWNDWm32R0f6aW0cMHIkYxGOWHte2FNakgxhI9x3w9FHYOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

A struct dma_addr_list is all an importer needs to program its device.
However existing DMA-buf importers expect an sg_table from
dma_buf_map_sgt(), so an exporter mapping with the dma_shared_buf
helpers has to be able to provide legacy importers with one.

Add the DMA_SHARED_BUF_SGT and DMA_SHARED_BUF_P2P_SGT types. They map
the same way as the DMA list helpers but instead build an sg_table over
the resulting addresses. Only the DMA-buf core reads that table, which
it returns from dma_buf_map_sgt(). The table carries DMA addresses only.
It has no CPU side, so nothing given the table can reach a struct page,
and orig_nents is zero so that this can be detected, the same as the
tables dma_buf_phys_vec_to_sgt() builds today.

These are explicit types of their own rather than an implicit
conversion. The table is only a view of the mapping. The addresses stay
mapped until the exporter unmaps, which also frees the table.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-shared-buf-priv.h |  16 +++
 drivers/dma-buf/dma-shared-buf.c      | 191 +++++++++++++++++++++++++++++++++-
 include/linux/dma-shared-buf.h        |  17 +++
 3 files changed, 222 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/dma-shared-buf-priv.h b/drivers/dma-buf/dma-shared-buf-priv.h
new file mode 100644
index 000000000000..46df728069ee
--- /dev/null
+++ b/drivers/dma-buf/dma-shared-buf-priv.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Helpers for the DMA-buf core to support legacy importers which use
+ * sg_tables. Not for use by exporters or importers.
+ */
+#ifndef _DMA_SHARED_BUF_PRIV_H
+#define _DMA_SHARED_BUF_PRIV_H
+
+#include <linux/dma-shared-buf.h>
+
+struct sg_table;
+
+struct sg_table *dma_shared_buf_sgt(struct dma_shared_buf *shared_buf);
+struct dma_shared_buf *dma_shared_buf_from_sgt(struct sg_table *sgt);
+
+#endif /* _DMA_SHARED_BUF_PRIV_H */
diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
index e89c724753eb..567d01f1b456 100644
--- a/drivers/dma-buf/dma-shared-buf.c
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -4,18 +4,24 @@
  * ranges, and for importers to access the result.
  */
 #include <linux/dma-shared-buf.h>
+#include <linux/align.h>
 #include <linux/export.h>
 #include <linux/overflow.h>
 #include <linux/pci-p2pdma.h>
+#include <linux/scatterlist.h>
 #include <linux/slab.h>
 
+#include "dma-shared-buf-priv.h"
+
 /**
  * struct dma_shared_buf - A buffer mapped for an importer
  * @type: What type the buffer was mapped as
  * @dev: The importing device
  * @dir: Direction of the DMA transfer
- * @addrs: The DMA addresses the memory was mapped to, used by the DMA list
- *         types
+ * @addrs: The DMA addresses the memory was mapped to, used by the DMA list and
+ *         sg_table types
+ * @sgt: Only for the sg_table types, dma_shared_buf_map_sgt() and
+ *       dma_shared_buf_map_p2p_sgt()
  *
  * Represents a mapping for use with the dma-shared-buf API. Allocated by an
  * exporter when a mapping is created for a specific @type and freed by the
@@ -30,6 +36,7 @@ struct dma_shared_buf {
 	struct device *dev;
 	enum dma_data_direction dir;
 	struct dma_addr_list *addrs;
+	struct sg_table sgt;
 };
 
 /**
@@ -291,6 +298,162 @@ dma_shared_buf_map_p2p_dma_list(struct device *dev, enum dma_data_direction dir,
 }
 EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_dma_list, "DMA_BUF");
 
+#define MAX_SG_ENT_SZ ALIGN_DOWN(UINT_MAX, PAGE_SIZE)
+
+static struct scatterlist *fill_sg_entry(struct scatterlist *sgl, size_t length,
+					 dma_addr_t addr)
+{
+	size_t len;
+
+	while (length) {
+		len = min(length, MAX_SG_ENT_SZ);
+		length -= len;
+		/*
+		 * The scatterlist has no CPU list, only the DMA list. Always
+		 * set the page related values to NULL to ensure importers
+		 * can't use them. The phys_addr based DMA API does not
+		 * require the CPU list for mapping or unmapping.
+		 */
+		sg_set_page(sgl, NULL, 0, 0);
+		sg_dma_address(sgl) = addr;
+		sg_dma_len(sgl) = len;
+		addr += len;
+		/* Unconditionally advance. On last segment, this becomes NULL */
+		sgl = sg_next(sgl);
+	}
+
+	return sgl;
+}
+
+/*
+ * Build an sg_table from a list of DMA addresses. Only the DMA fields of the
+ * table are filled in, so users of the table can't access a struct page. The
+ * caller must keep @addrs mapped while the table is in use.
+ */
+static int dma_addr_list_to_sgt(struct sg_table *sgt,
+				const struct dma_addr_list *addrs)
+{
+	struct scatterlist *sgl;
+	unsigned int nents = 0;
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < addrs->nr_ranges; i++) {
+		u64 added = DIV_ROUND_UP_ULL(addrs->ranges[i].len,
+					     MAX_SG_ENT_SZ);
+
+		if (check_add_overflow(nents, added, &nents))
+			return -E2BIG;
+	}
+
+	ret = sg_alloc_table(sgt, nents, GFP_KERNEL | __GFP_ZERO);
+	if (ret)
+		return ret;
+
+	sgl = sgt->sgl;
+	for (i = 0; i < addrs->nr_ranges; i++)
+		sgl = fill_sg_entry(sgl, addrs->ranges[i].len,
+				    addrs->ranges[i].addr);
+	/* fill_sg_entry() returns NULL once the last entry is filled */
+	WARN_ON_ONCE(sgl);
+
+	sgt->orig_nents = 0;
+	return 0;
+}
+
+static void dma_addr_list_free_sgt(struct sg_table *sgt)
+{
+	/* sg_free_table() frees nothing for orig_nents == 0, so restore it */
+	sgt->orig_nents = sgt->nents;
+	sg_free_table(sgt);
+}
+
+/*
+ * Map in the same way as dma_shared_buf_map_list() and also build an sg_table
+ * from the DMA addresses.
+ */
+static struct dma_shared_buf *
+dma_shared_buf_map_list_sgt(enum dma_shared_buf_type type, struct device *dev,
+			    enum dma_data_direction dir,
+			    struct p2pdma_provider *provider,
+			    const struct phys_vec *ranges, size_t nr_ranges,
+			    unsigned long attrs)
+{
+	struct dma_shared_buf *shared_buf;
+	int ret;
+
+	shared_buf = dma_shared_buf_map_list(type, dev, dir, provider, ranges,
+					     nr_ranges, attrs);
+	if (IS_ERR(shared_buf))
+		return shared_buf;
+
+	ret = dma_addr_list_to_sgt(&shared_buf->sgt, shared_buf->addrs);
+	if (ret) {
+		/* The device has not used the mapping so there is nothing to sync */
+		dma_shared_buf_unmap_addrs(shared_buf, true);
+		kfree(shared_buf);
+		return ERR_PTR(ret);
+	}
+	return shared_buf;
+}
+
+/**
+ * dma_shared_buf_map_sgt - Map system memory to a legacy sg_table
+ * @dev: The importing device
+ * @dir: Direction of the DMA transfer
+ * @ranges: The physical ranges of the memory, in order
+ * @nr_ranges: Number of entries in @ranges
+ * @attrs: DMA attributes to map with, eg. DMA_ATTR_SKIP_CPU_SYNC when the
+ *         exporter looks after CPU cache synchronisation itself
+ *
+ * Called by an exporter when the importer accepts a DMA_SHARED_BUF_SGT. The
+ * memory is mapped for the importing device in the same way as
+ * dma_shared_buf_map_dma_list() except the result is held as an sg_table
+ * rather than a list of DMA addresses. Only used by the DMA-buf core to
+ * support legacy importers which don't support the dma-shared-buf API. Modern
+ * importers shouldn't use sg_tables.
+ *
+ * Only for system memory. Buffers exported as PCI MMIO use one of the P2P
+ * types instead if the importer accepts one.
+ *
+ * Returns: the mapping to return to an importer or an ERR_PTR on error.
+ */
+struct dma_shared_buf *
+dma_shared_buf_map_sgt(struct device *dev, enum dma_data_direction dir,
+		       const struct phys_vec *ranges, size_t nr_ranges,
+		       unsigned long attrs)
+{
+	return dma_shared_buf_map_list_sgt(DMA_SHARED_BUF_SGT, dev, dir, NULL,
+					   ranges, nr_ranges, attrs);
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_sgt, "DMA_BUF");
+
+/**
+ * dma_shared_buf_map_p2p_sgt - Map PCI MMIO to a legacy sg_table
+ * @dev: The importing device
+ * @dir: Direction of the DMA transfer
+ * @provider: The p2pdma provider of all of @ranges
+ * @ranges: The physical ranges of the MMIO, in order
+ * @nr_ranges: Number of entries in @ranges
+ *
+ * The P2P version of DMA_SHARED_BUF_SGT. Only for use by the DMA-buf core to
+ * support legacy importers.
+ *
+ * Returns: the mapping to return to an importer or an ERR_PTR on error.
+ */
+struct dma_shared_buf *
+dma_shared_buf_map_p2p_sgt(struct device *dev, enum dma_data_direction dir,
+			   struct p2pdma_provider *provider,
+			   const struct phys_vec *ranges, size_t nr_ranges)
+{
+	if (WARN_ON(!provider))
+		return ERR_PTR(-EINVAL);
+
+	return dma_shared_buf_map_list_sgt(DMA_SHARED_BUF_P2P_SGT, dev, dir,
+					   provider, ranges, nr_ranges, 0);
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_sgt, "DMA_BUF");
+
 /**
  * dma_shared_buf_unmap - Unmap and free a mapping
  * @shared_buf: The mapping to unmap
@@ -306,6 +469,10 @@ EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_dma_list, "DMA_BUF");
 void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf, bool skip_cpu_sync)
 {
 	switch (shared_buf->type) {
+	case DMA_SHARED_BUF_SGT:
+	case DMA_SHARED_BUF_P2P_SGT:
+		dma_addr_list_free_sgt(&shared_buf->sgt);
+		fallthrough;
 	case DMA_SHARED_BUF_DMA_LIST:
 	case DMA_SHARED_BUF_P2P_DMA_LIST:
 		dma_shared_buf_unmap_addrs(shared_buf, skip_cpu_sync);
@@ -315,6 +482,26 @@ void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf, bool skip_cpu_sync)
 }
 EXPORT_SYMBOL_NS_GPL(dma_shared_buf_unmap, "DMA_BUF");
 
+/*
+ * Get the sg_table of a DMA_SHARED_BUF_SGT or DMA_SHARED_BUF_P2P_SGT mapping.
+ * Only used by the DMA-buf core to support legacy importers calling
+ * dma_buf_map_sgt(). The table is valid until @shared_buf is unmapped.
+ */
+struct sg_table *dma_shared_buf_sgt(struct dma_shared_buf *shared_buf)
+{
+	if (WARN_ON(shared_buf->type != DMA_SHARED_BUF_SGT &&
+		    shared_buf->type != DMA_SHARED_BUF_P2P_SGT))
+		return NULL;
+
+	return &shared_buf->sgt;
+}
+
+/* Get the mapping that @sgt was obtained from with dma_shared_buf_sgt() */
+struct dma_shared_buf *dma_shared_buf_from_sgt(struct sg_table *sgt)
+{
+	return container_of(sgt, struct dma_shared_buf, sgt);
+}
+
 /**
  * dma_shared_buf_dma_list - Get the DMA address list of a mapping
  * @shared_buf: A DMA_SHARED_BUF_DMA_LIST or DMA_SHARED_BUF_P2P_DMA_LIST
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
index 69ed6d09ee4e..a32d261c4634 100644
--- a/include/linux/dma-shared-buf.h
+++ b/include/linux/dma-shared-buf.h
@@ -44,11 +44,18 @@ struct dma_addr_list {
  *                            for the importing device. Mapped by exporters
  *                            with dma_shared_buf_map_dma_list() and accessed
  *                            by importers with dma_shared_buf_dma_list().
+ * @DMA_SHARED_BUF_SGT: System memory mapped as a legacy sg_table for the
+ *                       importing device. Only used by the DMA-buf core to
+ *                       support legacy importers calling dma_buf_map_sgt().
+ *                       Mapped by exporters with dma_shared_buf_map_sgt().
  * @DMA_SHARED_BUF_P2P_DMA_LIST: The P2P version of DMA_SHARED_BUF_DMA_LIST
  *                                for PCI MMIO. Mapped by exporters with
  *                                dma_shared_buf_map_p2p_dma_list() and
  *                                accessed by importers with
  *                                dma_shared_buf_dma_list().
+ * @DMA_SHARED_BUF_P2P_SGT: The P2P version of DMA_SHARED_BUF_SGT for PCI
+ *                           MMIO. Mapped by exporters with
+ *                           dma_shared_buf_map_p2p_sgt().
  *
  * Each type is a separate bit so importers can pass a mask of the types they
  * accept to dma_buf_map_shared_buf(). The exporter maps one of the accepted
@@ -61,7 +68,9 @@ struct dma_addr_list {
  */
 enum dma_shared_buf_type {
 	DMA_SHARED_BUF_DMA_LIST		= BIT(0),
+	DMA_SHARED_BUF_SGT		= BIT(1),
 	DMA_SHARED_BUF_P2P_DMA_LIST	= BIT(2),
+	DMA_SHARED_BUF_P2P_SGT		= BIT(3),
 };
 
 /* Helpers for exporters to map a buffer from their map() callback */
@@ -70,9 +79,17 @@ dma_shared_buf_map_dma_list(struct device *dev, enum dma_data_direction dir,
 			    const struct phys_vec *ranges, size_t nr_ranges,
 			    unsigned long attrs);
 struct dma_shared_buf *
+dma_shared_buf_map_sgt(struct device *dev, enum dma_data_direction dir,
+		       const struct phys_vec *ranges, size_t nr_ranges,
+		       unsigned long attrs);
+struct dma_shared_buf *
 dma_shared_buf_map_p2p_dma_list(struct device *dev, enum dma_data_direction dir,
 				struct p2pdma_provider *provider,
 				const struct phys_vec *ranges, size_t nr_ranges);
+struct dma_shared_buf *
+dma_shared_buf_map_p2p_sgt(struct device *dev, enum dma_data_direction dir,
+			   struct p2pdma_provider *provider,
+			   const struct phys_vec *ranges, size_t nr_ranges);
 void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf,
 			  bool skip_cpu_sync);
 

-- 
2.54.0

