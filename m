Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108908;
	b=PmZkVeMYeGzjzAzxGMPShQ89zBUJEhN/GM+dKBz9jVI18tQHP+OCGdEoVj31WTU6qe4t
	 2pZbU2NTvUtzuk8nygdERqBM2vMN7HPXw3zZArW1ceMtB/dqSXVEN2zAL8N81j5QjmKB4
	 wguLaweTjKoa9s33Of+sLbV/sKABbGArlk6AKf8JVt7yZK4P9R3Mj7zCpN8oQqQk45jW2
	 hUs2bjhBhCVMVtUKw0kaP4Im7S0NKEy6egbjh3+ZNrQEdeYDTGIfEywhh1Ygz8S36K5Iy
	 5CCY6TnbUEA5CFeVJBqBn5kGf43tfxi7P/5ZAtY9VyNuhi/3aKBKK9gLthn1LaHhblQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108908;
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
	bh=o0VF79dPH0ckmwX6yXFQlj4EAbc6vdzvERpIBGnxbfk=;
	b=cPAD1DjnRYxx4ohkgwjG0YWV6qME1PufX8wuDoYbWpFhzixCT9+pt9qbmEC2iJft+bZ1
	 wZUigdm7nzol/T5yw1VZOHmUqa+gaganYcN8CsaFRvuckycgOkqVhgG+zdlCUGsFWdfFF
	 pMaLXjqcgx39XoKeFMoFloHBl2Zedch6APseDJcepSZ3jfVyVtbyvOecjf7KhQoK/5DLR
	 EQoII9VSUrUWVHCTtSp1C8bny3JE1ns/HJnlPzkUTILtXhGSnCYSAx54VA3Ddo2wn5Hra
	 13a1MoU1+1Au8DKvE817J1oohxYr8DKNxfHXQQ+HcsOxTKHVtxAdQB4Pa8l7AOFjumw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F60ljbfn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8BC606A68B;
	Tue,  1 Dec 2026 07:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8BC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F60ljbfn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tMdUnyOsUeKWdxp5QOvdO3GlFRrq2y/+7hsf/U1q0KN7NItFpf3TKa3w2lhnw52wC9X1UIMTzdOmTZD7G7M+zs+E9xtGptSHhJj79FDjjjmxT8jSmZos5rsb3P8hxHW22pvgJMPZMNBaDHvoI/kxNbqEWdtVII0rYpf5jDeOwbG7JmORNvnc7KXXUYgy7L/WqH3j6dk+MGBqmxKZMs1ACCq53lIQyEmD3rVOA7HgZkKCdMqiqMDPzWaOdJNqAghO4ICG1IfExdlTZBj4fVxq730YF7FvhTNzumZryKDI8O/Zzvw+6v0kDIg8duIWMJcte43Xw1NtcHswyfaHlRZRxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o0VF79dPH0ckmwX6yXFQlj4EAbc6vdzvERpIBGnxbfk=;
 b=lJBrCSmYHTGxvJUbPzR7ZlDFODca2UkF4xbYZgFOdfgsIKNje4bWgO2ksfaQPmbqZJH661XUq2hnwWTTSZ/vEokWn5lrV7qLK27w0y279DFjw5w6XSv3C9bOITqTTkxP4hWLoG0C/IdDypIGUF/d9RLsmTUmz9XBcaGguG+8QDPrQGpUfxDNFiOR1Jr5vJGhglYeDOx6UQ425ePrkLgxujR5XgMoN6XH+m6R3jxdzeQ4XSCGgi51tJZKYNFFzhDBSfbHT2k25SFe3y1A+GlcEywR9nRXCsSqO6BIqiKsGEQkZAjcVL6qs1nnsHfpV6eKxCkb+hsECLpLAjgIfkum6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0VF79dPH0ckmwX6yXFQlj4EAbc6vdzvERpIBGnxbfk=;
 b=F60ljbfnVA8MsRGXt8kg8HNcuvlu0bW74M+3IyAQ0keBFZ+Klr4sZlmLOqoozoJm5z0lYjf4Iujl5i1GMwFD3eZ2gQZwghKVXjlzxy2dZMTV95hSmk8yD6s/0tPsyJt8lUaQD2ephGeWE5wHVrlZqopzZlxDUvDSoYDTGQ/q4B0EQBqkamG5OFqr+1U/NZ+Htvz+mVzQSmvXnZVxiDQsb8WWYF/kxGVAsThtyqEGG3fG1bWSxNahisYUFOWmm2c56uH4ROtGK8qBbYSRvYYdykMklqjKux45MTLcHkefJO1EfuCKeBuVo1yq3nVY79yGDzP2rlPeEiSrh+rfZQ9/iw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:08:16 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:08:16 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:30 +1100
Subject: [PATCH RFC 14/16] vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-14-b672717c7fc9@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=2748;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=6ZKYKNBD6S47pw+Sf8vKZ+LinwgeTqNlJnsfrdVXZYY=;
 b=vE8wBvg1fr62ujNT6fd7y4uXsfug1wkkUeIK9kb2iS/+woiE1DFdx8D7hSqU4Dn3m/LHkM7Jt
 hCHNb81PljeAIMCLVi7TVAqSa+CJbNmSiCR/HpuvFckqVL9RoEQ5pxp
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY8P300CA0014.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:29d::34) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e49eb54e-c034-4c9a-ded1-08df4f79dedc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	D0VG43Nj4WzoxdUIB18xxHlz2iz+uBnDF2jJUOkqqyiKzXk3R4l7+J2bH/J89o+UfebF6c9N0qyIsGau9THd6ut+7IWD3r7k1dm305PAflOzLMWY59m/irKX/RH5fwS3GuAprSn6q00/g4wC07tXSfjDfinB8yVY74LheQEpky3tGaSOOQM25GptWdS/8fesrgviZtBZpcrhzw1lbgM0/opwDVlDNVei99D5vimi8X/oV3b3llZqy4XtZC1ZScT9QSs4wOGkHBmIKaM4SR5yjWp15aXDqhhnlblADMYpDl6GvpaQoQ/K/ED0ToXMy+cZxlVobkmHN7iTKmG/tEYmMZoR8K7q6O3sNDaPJnjFWKp6u5+smB4rPD9donuSoQOBh+YNFkKmlGOgNMfhKQpP+kzOB/z76/+Q/lYsTRmcKjI24R6IdNBMQQO3+juypooJg0Lx+qQiBlBALG8l9+mQK89Pof5s73o6uBzystkI2VZLUP3i9A9N+FmGsx7/8R8b4TI1pnNRRKGpR79GFH0KMbtRlvjXODA0TPDc5nPKtgxBQp7a8m+yFKw0sIXqCPXXyL6xuHZmG1Rn4xBKfpl4f8JUfOm6gIo7lSYQYZh9VTDRW99mOmI1Ih2Ajr0+uFjgUK6Yznyd4pArW9zETpDSoamQ++5/DY/X0hXAC2kSwhjCcYzje5ggf+nCgoaB4UmWFGIeTtwkQFBFf/zu8jmRtw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V3YxdDU4U1BVU0tYLzI3ZU51ZXRucVIrSS9EQ21HRzVZMWR5TlptSGZYUkda?=
 =?utf-8?B?NXcwWndkUnZZWXNwNVM2Y3U4VlJhMm4zUy9raDAvVjRoQ2wrSkQ5eVMxNTh6?=
 =?utf-8?B?cUNreElhUTBocXVpb0t1UzNVK2VpSWZnNmtyZnRCS2N2R25hMm5XYVpnLzNH?=
 =?utf-8?B?QjROdU5hSjVvOUJpRkFNMXlpZ0VNM2N1cVNmeHJibFdBT0g4T0JRNzZBRENW?=
 =?utf-8?B?NnVTaFp1YVRSblRuUTJYV1FMRVdJTFpCd1d5MGtOT1RRWGVZNS9qMXJpajRL?=
 =?utf-8?B?eTRPaElWVkVJNDMrUjdaN3F5NTNnZk9mako2NXRYc2dWMHdzbHVzWEhvRUlB?=
 =?utf-8?B?NWp6b2hEYWp4bkdTc1ZnQ0kxT0ozT1JORVV5MUdZYmg4em1YbGV0SnR6Y2Nk?=
 =?utf-8?B?WFJBL1IvbVloUWxOVC9MSGQvczJDWnFQNHc1NHUxQWhqNWR0dTA0WUFsTy9Z?=
 =?utf-8?B?Q2tyU1RJMnliem55SmU3R0ZZZDc0azg5WWZSbWwyUUJVWjZwWmszVUhrL1BE?=
 =?utf-8?B?UnM5U1p2ZStndHJ4dDNSR28vOXNldEkrSEdZeGR4Q2pmdjJQSnZTTTlYMFlW?=
 =?utf-8?B?dVBrOVFsNEdReGhsKzBqbHVtc0oxUlJQRVR4bHY1T1VtcUZzY1dSUFhpWUxy?=
 =?utf-8?B?VndrN2lEYnNqblNrN0xKWHJScFhsT1NNMnZiYXJnb0NwOTFUdVZHN2Ywdm1H?=
 =?utf-8?B?bSthRlo4M1ExeFNuV2FGMHRhVmQ2SkxaVUpYdzBaYjUxcCtBVW5zdEFTSS9Q?=
 =?utf-8?B?bWlMeVlJdWJKNU5TbG9PMDFQbjNFQXEwS2hxdE9sTW8yV1dnWEpzczBLc2N4?=
 =?utf-8?B?K1NtWC9CVWhTQ0taR2U2eDdBWUNpZkRCRVFzQ2JwN2JPdzVRamRFK0xKSVFQ?=
 =?utf-8?B?b2VURlZPdFNDcWFGZ3kyVU1WRnN0YmZuODZieDR4NUxoWkN2c01mZ3RaajRE?=
 =?utf-8?B?QVZKMDF2KzhIajhrMzJtRHkxTGVpSzBzdzFQdjIzSVdMRVBHTmNGTmtsVmZy?=
 =?utf-8?B?NUtINUVXZHNUNE52WFdscE15V01NbW11M1NWMXpmRk1LODhWSkx0VVlSNVZB?=
 =?utf-8?B?MklKWlhnRHVUZDNTZlVjWVZLd2MyRjNYTHdlcUF3Z1ZKZFY1ZE1kbzdHY3Nh?=
 =?utf-8?B?c0hGYjUvUjEvQzdxZWZMeHI2RXFwQk1tdVdIckZsRytIWi9nc0kvS2JuL0dm?=
 =?utf-8?B?UHRDS2RYOVYxemNOUTNCaVVlUGxaREFBdDloNkxYc0JLZmxlTitUVm9ZMjVi?=
 =?utf-8?B?NnFObTJYMUlubVRvL1k5TVp3dWRYcVI2VUg4SlRYd0liaGgvNWdYeEpqWVZ1?=
 =?utf-8?B?UGwxL3p3RzlxNlVZTHZGR2pmR0ZEem9yU3ZJU3BwT3Nwa1VOL0xQM1h4VHRE?=
 =?utf-8?B?WnNudjNoZHVDYU45MTc3RUdTNzJLYVFqQ2pwZUJsZFl6S3lkMUtMSnBjYUdP?=
 =?utf-8?B?UnlVdXlzUWNjY0dPVjE4blpWdDNLQllqMFNMVWM1dENBNCtYVVk0bVVwbmdX?=
 =?utf-8?B?V0FLNHZwWTU5MnhkbXBEMXVoaXBSMytReHZWNnRQRzZIQWV5bVh0aHRrWlcx?=
 =?utf-8?B?VGI0dGQyNmg3NkpNaXIzZVVRcWhIYXY4bWlQczFJUS9SaWU1czQrSmI3SGtW?=
 =?utf-8?B?N1F3SmlvMGtmbHpPWG1pTkpSTDl1OHB2K3FTSllvRHh1MGpleFFtZWZpczcv?=
 =?utf-8?B?TklRY3lSQ2kzQ2tlelowQWFDN0xsa3dpMC9zVDZtWVQ2VzZNejRzclU4VVNx?=
 =?utf-8?B?ZDl1QzYreEZnYXNIOXF1cUlkZ0VxS21SRk5KZWpuT2c0bmJHWHdhVTdJUEV0?=
 =?utf-8?B?eFY1YzhKN3k1N0NPYTlYbWZOQVY1aExNeHRzVU9rRkZSVzB3enlSYmlmMWFH?=
 =?utf-8?B?UVlWR0pUSGgzOUdQY2s5VHQwb1pYR2hLemZxT2Y4a2owS3FwRW1RL1hXbzVQ?=
 =?utf-8?B?cXpHakNXU2pPT1dia1QzMWtoNnJRQnMxTmZxVXpuK3ZLUkFqQ3NJcDlMTVlt?=
 =?utf-8?B?bTgzTkIyaS9ycm5ud1BDRzZPd3p1OE0xREx4MVlQdGxrYkRtV1RLYWYwVUlM?=
 =?utf-8?B?eFpYcC9SdHRnZUwzT1NuOXRkQ3V2Z2xva1QzVkEvTWhBRmJRVGo0V2RIU3dZ?=
 =?utf-8?B?WEhZV2hOUG14eVJ3Q2hhUVF1VTREei9yR1RSQVhnd1JGNytzbTlYRDI1UXBC?=
 =?utf-8?B?N2g4bk9PN2ZQM3VqaEgrVTdUc3UwRnE5WkNLbjhIaWhmeUt1REMyYWZsdjgw?=
 =?utf-8?B?bUVGbWczVHZEcjBwUXV3V2d5eG1HSHQ4UXRPaTVBQkxjcnNDQ09wVzc0ZXNC?=
 =?utf-8?B?dHEzY2dKNkJtMDVUZm84cW9haDB1ZWhyTHUvdVc0b1RWRkVHdnRrdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e49eb54e-c034-4c9a-ded1-08df4f79dedc
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:08:16.0813
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +cJ8+qKO1AXPnbCvxZKKkhSQddc6bql9MUL/8d6TPp/5tCpbejOttW/UyCqjzk0kLZE3hqZGSqHt1nwqc6i4Xw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

iommufd now maps vfio DMA-bufs through dma_buf_iommu_map(), with the
dma-buf core programming the dma_shared_buf this exporter hands out.
The private interface, and its restriction to a single range, are no
longer used.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_dmabuf.c | 34 ----------------------------------
 include/linux/vfio_pci_core.h      |  3 ---
 2 files changed, 37 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
index 667a31efa922..613bf5f5c672 100644
--- a/drivers/vfio/pci/vfio_pci_dmabuf.c
+++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
@@ -111,40 +111,6 @@ static const struct dma_buf_ops vfio_pci_dmabuf_ops = {
 	.release = vfio_pci_dma_buf_release,
 };
 
-/*
- * This is a temporary "private interconnect" between VFIO DMABUF and iommufd.
- * It allows the two co-operating drivers to exchange the physical address of
- * the BAR. This is to be replaced with a formal DMABUF system for negotiated
- * interconnect types.
- *
- * If this function succeeds the following are true:
- *  - There is one physical range and it is pointing to MMIO
- *  - When move_notify is called it means revoke, not move, vfio_dma_buf_map
- *    will fail if it is currently revoked
- */
-int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				 struct phys_vec *phys)
-{
-	struct vfio_pci_dma_buf *priv;
-
-	dma_resv_assert_held(attachment->dmabuf->resv);
-
-	if (attachment->dmabuf->ops != &vfio_pci_dmabuf_ops)
-		return -EOPNOTSUPP;
-
-	priv = attachment->dmabuf->priv;
-	if (priv->revoked)
-		return -ENODEV;
-
-	/* More than one range to iommufd will require proper DMABUF support */
-	if (priv->nr_ranges != 1)
-		return -EOPNOTSUPP;
-
-	*phys = priv->phys_vec[0];
-	return 0;
-}
-EXPORT_SYMBOL_FOR_MODULES(vfio_pci_dma_buf_iommufd_map, "iommufd");
-
 int vfio_pci_core_fill_phys_vec(struct phys_vec *phys_vec,
 				struct vfio_region_dma_range *dma_ranges,
 				size_t nr_ranges, phys_addr_t start,
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737..f5e9c1dff152 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -256,9 +256,6 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *vdev, unsigned int bar)
 	return vdev->barmap[bar];
 }
 
-int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				 struct phys_vec *phys);
-
 int vfio_pci_core_runtime_suspend(struct vfio_pci_core_device *vdev);
 int vfio_pci_core_runtime_resume(struct vfio_pci_core_device *vdev);
 pci_ers_result_t vfio_pci_core_aer_err_detected(struct vfio_pci_core_device *vdev);

-- 
2.54.0

