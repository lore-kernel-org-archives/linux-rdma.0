Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978005;
	b=28CC4jbiOIWA3RObYmkECo8rpSei/9fAOCOF8Q5JQow1sPoyqWeuPgotrl6xl17R/pMf
	 vOVTtqyXAWWp7tFZKb1RxRKTOECV8+fzw3zN98HvbmrPnbxlyItcK12yqhLSdMPY9iq83
	 ClHKBLE9MnHA7dnZFyVuamEp047oIsKb8el0wZnd3yr+a1ilB7F7U7C3SF7iWyQb1jRzX
	 wal/nVIVIu8T20w5hgFLF1UZ/0XDlZ7qLDAD+SGxIuio3pn0qd7PHtvBylI5cWPUnZUQw
	 4Tnlk0qxPUMiDxzaC1IZmrM3ldc/03dD4a77AfzfhUNC8v9//JU2/fQ8yWqTtpSAS2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978005;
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
	bh=oOpN1hWT0bve2p/ziwzXN9RWwLDjCCHIY90j7KV4wyk=;
	b=Qv0ZQU2WvJabHwbcDlzCxCaPvOjIZbYI7h0WLck9FExtS6/UKfei66gZSE+4PP+KuTeF
	 4rDTk6bgMQ0BG5pQThpoQ6/5SNAm+eLg2aL0KvEqUv40FhbfL9zg5fZF1f9C+8xnLODDW
	 5peztopctLngIzaoFhrLyA03bgx2foioKdm6Gqo8q9TidQGZ4029p2jTDsSHDsGHV4WRq
	 v+wnUknzrZtKJHitdnXUk7njPBGkJD876ZmGds1g+UsAsSdInqe9/qKoHIDOTY2sO1dCb
	 6vF4W1bGyRKelARgrxXu0ZiE4hRz8palIDOzAQkGpZpn7d3zt3oF7mrJJUhCnmOidJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gCqbFwu3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A294606A6B7;
	Fri, 11 Dec 2026 08:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A294606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gCqbFwu3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=efZfFlDQXWArd1T03YuNN42H/0JTaea+Sh3ewftWOxz+iUrxh22oSfi9sNVxcNA+KzQ3u2MW31B4MMaoyVbhi2u1aas+ANJJDv1Kk2kng5ED9Ei6YE+g3B73+5un0g8NYqll+JRlp7WmiD2qw7ckvFkkXWnTGAdkrvYxEs+IwizL9no2+Gd439dS009h7B3dLxd0W3a+yxdqM25M1HL86UAcjjQGJTGlDHO45LMZ+mCOdJQPFRrelqMTdDFskApG1NnCuT6Yv5+RnlWQij9euy1C5Kg5nesGhO5UAHq+3L6gif8GeTIV8ZcHWFne/GGgNCXjBqhlcW5rXDDwOHyBnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oOpN1hWT0bve2p/ziwzXN9RWwLDjCCHIY90j7KV4wyk=;
 b=MmDd49tTq2W7JV9AMTyk3X3AUo/GT6xj4EMnrIDsGd1X14kTCg8QkNknt3u/3KYtpqBLN3+6shr8Vct4iKLS+JlE57z5h8Rf1dTPMUUEKsziw+wB0AXcuCVZzoYHN/dY0P+ZUTAKD0T5la8C4fliCKvrUM+0evs2foqUGw3sIeku42v0+uS3Fn3ik35JG8t1g50tpIUVS4rVbCikvPT2npYPxLrNSXPjMuhQViKzD9UiQVWYcGxpQGEw3pN8EaaJekSYgN1qUsr32MV2PfF/Je0DDrKJgjSyOC+G9OsdP3Zbpwfk5CTEQgL7I9/AkAW5lsJPaJ7efr6vaQ43FdbIGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oOpN1hWT0bve2p/ziwzXN9RWwLDjCCHIY90j7KV4wyk=;
 b=gCqbFwu3ikcELYP3ARHg1zmFtYeri6yJMtS0QPUhGy7oy/x4ea5RyCpC0uwS4KqHbhAeJ9d0Vy+9ZiLA+e9w6ngba1VImYN3PXGZquuoAJJPn2v7qbP6Wz/tXAzPklAYOaF6lRWVzswMTMOtLc2yNDC+t3tOrxjn36RD8llEUNn3oIXXEgP8LkDcbFZmGDBKMc5GxI3/vBYH7LcMK03ujYEOd90ZC3VyWaUSs4swNF4g7SqOio+rZ5XQNcn/TKwQ5YqnBKiRAJFD0jMrn7424j/0x0u4XuokWSuLschu0/N89g8Vvq0FzGX0ARMwkeNkC+fwpE4fcVMvyFW4d2g30Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:33:07 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:07 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:02 +1100
Subject: [PATCH 06/17] dma-shared-buf: Add dma_shared_buf_map_iommufd()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-6-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=9000;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=eb6Qa0Slpwnehb9y/F6VhUogdnnMv+FHntf91rLeqBs=;
 b=ORl5GLBkSBSQYpBKXsd5Wsz1HYNYBjQ5Ks8pO6D9hXsuCi2aVmCPJl0Tz2Qn06J2FCJFke8AL
 mwWJbXAdYaDAc/BsvCp5QoKvurVX5u+ttUWldKZUbUYNgtRoXAVMzss
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY0PR01CA0007.ausprd01.prod.outlook.com
 (2603:10c6:10:1bb::15) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b37b0ab3-f626-416b-96c5-08df57616172
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261021135927099003|261028144727099003|261021133027099003|261021130227099003|261022105027099003|261022113327099003|261026135527099003|261022115727099003|261022075727099003|261026130827099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ebUJu/5XR9+9Abo0oNXfB5WAVFIYyZLQFCBRMLXhKZ8IVYQAHrmsuCaIq1wdHFNVVwKYxx2wAuYtTnlGw0gKrNWosekpRMcwpLTE46k9+CzTDVLZIcXxozLG0ONXfsULUI8ib6y22itYGIXIubKIQ1xxSBYwReIAJRVvuRiIugNRVEduf+dG6vzdCDPw3O2FBEW0E2JR/H2LwakGPGJBR5VMrYUP2BpGooQKBqvRTp1y0/ZGcDsuFA0ZviF4yKR0QLqAekB7DOcXPoG0NCIPa9gVJaLuT2SaoLt4FLU6GorqN8ziFppnPh6ya55Ls021aD7DhohSMPRS43qobhzZWhrpPXyMRkXVERedxrq63/bpoblvc0yDmNwA86UqZ7PJ/cxRU7422vcib/uziX31QJd+d6fl+wv5CRUjWbMAQMwa2KNvsiVlChOyF+sLCsyqyF2zANV/cfGskaTNzLPMZrXM3pgz0NwDqiMiUJ1lfYAswS/mzOgx2H2LGgmImXDq/uDo9jFKco70JkazotdfB/5wmLk5ZELIWFd6gv6roL9aPTfKyps93tP/25zsBv9HVQV2Q5RhqYPf96gsUR49r0P7sxeIiWvOLeH4xxXnpVLAGv3DiAmQXLdrueNCU8p9HSM+YD3J0nndgEGdkioA5AMSzXNiDLhC6R5f9QEocuB6yT2CuL3i0/JnHwx5kYYNvNeOSHWqadsegnD2nIT+hA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261021135927099003)(261028144727099003)(261021133027099003)(261021130227099003)(261022105027099003)(261022113327099003)(261026135527099003)(261022115727099003)(261022075727099003)(261026130827099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q0kwRFRhTWNPZHFkSjluSEdPOWc3RE5aZWc5cmQ1ck1MY0hLYWhNQlVSbW43?=
 =?utf-8?B?SkRwN3huL3lpU25rTEZwS2FOUTFYYk1sUFg0WGlFWWRnYmRmeEEyZzNkb2d3?=
 =?utf-8?B?RWkvZzdKQUZVVExxaDVsUUtaR2NYam5JaG9uUXpKa1VZNDdtZ21YNEFoTnkx?=
 =?utf-8?B?SW5vYitUUkJ4aFVxMGdIN2QybWwrWEJCaUV0dG5IVDJTTjFyWVVjUExzajF0?=
 =?utf-8?B?bktCeUtONjVTV0l0c2NoVTRSWDgxMW02OGRrNnRMUEdXd0VjM2xscFZXVnd5?=
 =?utf-8?B?OXRVMDBxemxtU0JveDFKeVZJTnFGZ2hsOEZHaml6Zzh3SVNlOWpIcThGQWpj?=
 =?utf-8?B?LzRQb09YNTZqYmQxM0dQQUx5VnlDMlpTNHNtazRVeEIvRzgxV2tQY1dmeGp4?=
 =?utf-8?B?SXR3RnlaSVRLVjdzd3RPZm9FMkFDVnBxVmx1bEx5RHNnUkl1ZGRad0E1NzFC?=
 =?utf-8?B?S3hGSjR0aE5wUUNuMllQK3pXSzNFa3Z5b3A4QkIwYUlacExCNW5BVC90YmFo?=
 =?utf-8?B?NWZ6clhKVFhDM01WOUYrVmQvOEpjZ0ZlbFN0bENLdGo2TTZsZ1ErWUdHdlk4?=
 =?utf-8?B?UHBTTS9EZFJrcWJzVG5vNTQ3LzBpcmhZSU1UWmYxVGtKRnRXR2x6ems5TjBw?=
 =?utf-8?B?dHNlaVdhWVp2bGlNQWF0a0JtY3dueUpIb0dwVFNhOXJMMXFHSEJ0R3dlQjhR?=
 =?utf-8?B?cDN2VWFlbm9xb2s5NGFqSUs0ZXF3REhQYUwvemVSN2dSa1d2WW8rb2JxQTNC?=
 =?utf-8?B?REVRVVVOS1UraGMzOXkxRlUraFRBWitNbWRmNzQ2VWd6UWtnT1FnMGs1TEto?=
 =?utf-8?B?bGo5QnhsM1k4eHZLMnRjWVJXM3R2ejB4VDJDNnZPRG5ib1htcy9lbFZUa3l3?=
 =?utf-8?B?YVkzQW9jYUdCQVhsUDVvNk1KbjRvZVRhSUM3TFlTZDhZMUYrOExOd0Qwa3ow?=
 =?utf-8?B?dmszaDdaNW9xQXc2QVljMVJCNzQ2cno4VGxJa1JjNlpaaGxlOEJkeEtzWGN0?=
 =?utf-8?B?ejBRaFpZOUxQMEhhdXlzQWVZYnh6d014dGExdEdaQXVLNEVEUkVYWEhLSFRq?=
 =?utf-8?B?MzhYcGc5RWh2VlRtaDVSVlIxMU5UZWRmTHhJcWNVdkhEODVLWTlPeHd3Zk51?=
 =?utf-8?B?K1hsZkZEbHRDTFYrNllLcWVtcUdKK0FnR3hickllSERWYTlMbXVybXo4em9u?=
 =?utf-8?B?RUs4WjE4RTkrV2hNODUwQ09nQ0NUQ1RtdlZPcHN1ZmNHSWdleVBUVjFRTzJm?=
 =?utf-8?B?cEpzOGpEWE9CQ1I0VzBMYjk2b29GZ2xDbGxUNVA5YVdsUmFOTWhibCtrMWxL?=
 =?utf-8?B?RnEyQklhTURjRW45NVNaUU5LeEJIb3FHMlZ5MERBTXYwamhIY054QVYyUTUx?=
 =?utf-8?B?MXBJZkVSMVFidmxYbkdIRmc3UUI2RjduRlpSRksyY1FaU2k3ZHRJTGVvektn?=
 =?utf-8?B?T0VDVENMc3dZeGFqVHhaR1lBa05vY3NVZ2FMUGZ3UDBGd0RMU3dHRGUyMzNY?=
 =?utf-8?B?Mk54emdmZnlJWWthcFE5akM3WTNWQ2lYNzdnY1VjYkI3RUVVSXVGTlhpMVVi?=
 =?utf-8?B?bWsyUmp5SnJyNzU5NWNibjBsZ0o4eFBiaVFBajBXNHcxeHJTNCszdTdOVUdT?=
 =?utf-8?B?dXVXLzJvTmlYZFZac3hBblFLZ1hEZ3M4clBIK0x3a1V1QkZsZEVhZ2MyWEdh?=
 =?utf-8?B?S1FQSkFKbDJYdGFZUkt1MkFyR0JqSlBQOGJER3owYVY4UE82TXNFVFlHK3lI?=
 =?utf-8?B?b1c5RVRlbHpvVnJEZ1VUVVI3MzBNSE1Mam9jZW90VWhpMXpGMStJanBGRmNM?=
 =?utf-8?B?Qzl2WXhGdHBuUFAyVWJuMHo1QlVCdTBjSHo2aTdDRFZQVjE1d3ZCNGQxb0dW?=
 =?utf-8?B?V09ZTk9HNlREOE5hSkNNWk5jeTB6THlYbHIreDd1VFExNnpENStvMTl6cFYw?=
 =?utf-8?B?ZkUybGtZV0YrbXZxaHQ1Wm16QXRXbzZ5TmpCK3l5eGFRcStlZDN5NEk4b3FM?=
 =?utf-8?B?SU5UVFpKSHVaYnEvOGRIeEdpYUs3NS82S0xEUm8yMlRrZ0ZvcS9pVE54Zk91?=
 =?utf-8?B?d3VRcEZMU2NoMStTVnlQR3huSmhWaVpjNmxtNDJOZ0c2YjVhZ2ZSazg3bEd6?=
 =?utf-8?B?aHZvb2NQejhMQ1RYTmhqMm00dXh0WEgwaGdoSHNnd2phNlUwMlQwUXFMZ1Zi?=
 =?utf-8?B?Z29nTi9RcTRJM1RjMjZUSjA3dXNPQ1A2V3NnbjZzbnlpTDBML1ljUkUwMUUy?=
 =?utf-8?B?U08zN1VrQmlnVEFCUXBkYStUNzRQdEFjckJsUXdHdFNMYndNYXZnSkxsNFNy?=
 =?utf-8?B?MUIyWjB2RW53YnpNckdGeUs1eFg3T3JHc0tiOFdCN3h2UG1FbEs2UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b37b0ab3-f626-416b-96c5-08df57616172
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:06.9225
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cLGDaA0E3vFOOknXFsZ1IsbJVAlpET3CwnL/oY6mNPL6s1M7+JMhxtGSGhBkWg/J1ngjHudb+FXtU1BkLejDvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

iommufd maps a DMA-buf into every IOMMU domain attached to an IOAS.
Domains are attached and detached for as long as the buffer is mapped,
and there may be none at all when it is first imported.

The other dma_shared_buf helpers map for a single device. This would
require the iommufd importer to call the exporter multiple times just to
have it build the same list of ranges and map them every time. That is
inefficient and makes locking and synchronisation hard.

Instead add the DMA_SHARED_BUF_IOMMUFD type for iommufd which allows
iommufd, and only iommufd, to obtain a list of the exporter's physical
ranges. There is no separate type for MMIO as iommufd handles both the
same way, so it is up to the exporter to only map MMIO for an importer
which allows peer2peer.

iommufd reads the copy with dma_shared_buf_iommufd_mapping() as a struct
dma_buf_iommufd_mapping, which holds the ranges and whether they are
MMIO. iommufd then uses that to program IOMMU domains as they come and
go and unmaps during revoke.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-shared-buf.c | 94 ++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   | 28 ++++++++++++
 2 files changed, 122 insertions(+)

diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
index 8c4ee6e47021..969703f1c47a 100644
--- a/drivers/dma-buf/dma-shared-buf.c
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -11,6 +11,7 @@
 #include <linux/pci-p2pdma.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 
 #include "dma-shared-buf-priv.h"
 
@@ -23,6 +24,8 @@
  *         sg_table types
  * @sgt: Only for the sg_table types, dma_shared_buf_map_sgt() and
  *       dma_shared_buf_map_p2p_sgt()
+ * @phys: A copy of the physical ranges of the buffer, used by the
+ *        DMA_SHARED_BUF_IOMMUFD type
  *
  * Represents a mapping for use with the dma-shared-buf API. Allocated by an
  * exporter when a mapping is created for a specific @type and freed by the
@@ -38,6 +41,7 @@ struct dma_shared_buf {
 	enum dma_data_direction dir;
 	struct dma_addr_list *addrs;
 	struct sg_table sgt;
+	struct dma_buf_iommufd_mapping *phys;
 };
 
 /**
@@ -455,6 +459,69 @@ dma_shared_buf_map_p2p_sgt(struct device *dev, enum dma_data_direction dir,
 }
 EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_sgt, "DMA_BUF");
 
+static struct dma_shared_buf *
+dma_shared_buf_copy_ranges(enum dma_shared_buf_type type,
+			   struct p2pdma_provider *provider,
+			   const struct phys_vec *ranges, size_t nr_ranges)
+{
+	struct dma_shared_buf *shared_buf;
+	struct dma_buf_iommufd_mapping *phys;
+	size_t size;
+	int ret;
+
+	if (WARN_ON(!nr_ranges))
+		return ERR_PTR(-EINVAL);
+
+	ret = phys_vec_size(ranges, nr_ranges, &size);
+	if (ret)
+		return ERR_PTR(ret);
+
+	shared_buf = dma_shared_buf_alloc(type, NULL, DMA_NONE);
+	if (IS_ERR(shared_buf))
+		return shared_buf;
+
+	phys = kvmalloc(struct_size(phys, ranges, nr_ranges), GFP_KERNEL);
+	if (!phys) {
+		kfree(shared_buf);
+		return ERR_PTR(-ENOMEM);
+	}
+
+	phys->size = size;
+	phys->nr_ranges = nr_ranges;
+	phys->mmio = !!provider;
+	memcpy(phys->ranges, ranges,
+	       array_size(nr_ranges, sizeof(phys->ranges[0])));
+	shared_buf->phys = phys;
+	return shared_buf;
+}
+
+/**
+ * dma_shared_buf_map_iommufd - Give iommufd the physical ranges of a buffer
+ * @provider: The p2pdma provider of all of @ranges when they are PCI MMIO,
+ *            NULL for system memory
+ * @ranges: The physical ranges iommufd is to map, in order
+ * @nr_ranges: Number of entries in @ranges
+ *
+ * Only for use by the IOMMUFD importer.
+ *
+ * An IOMMUFD IOAS maps the buffer into every IOMMU domain attached to it, and
+ * domains can be attached and detached as dictated by user-space for as long
+ * as the buffer is mapped.
+ *
+ * The copy is good until the exporter invalidates the importer's mappings, at
+ * which point iommufd unmaps it from all IOMMU domains in the IOAS.
+ *
+ * Returns: the mapping to return to an importer or an ERR_PTR on error.
+ */
+struct dma_shared_buf *
+dma_shared_buf_map_iommufd(struct p2pdma_provider *provider,
+			   const struct phys_vec *ranges, size_t nr_ranges)
+{
+	return dma_shared_buf_copy_ranges(DMA_SHARED_BUF_IOMMUFD, provider,
+					  ranges, nr_ranges);
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_iommufd, "DMA_BUF");
+
 /**
  * dma_shared_buf_unmap - Unmap and free a mapping
  * @shared_buf: The mapping to unmap
@@ -470,6 +537,9 @@ EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_sgt, "DMA_BUF");
 void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf, bool skip_cpu_sync)
 {
 	switch (shared_buf->type) {
+	case DMA_SHARED_BUF_IOMMUFD:
+		kvfree(shared_buf->phys);
+		break;
 	case DMA_SHARED_BUF_SGT:
 	case DMA_SHARED_BUF_P2P_SGT:
 		dma_addr_list_free_sgt(&shared_buf->sgt);
@@ -572,3 +642,27 @@ dma_shared_buf_dma_list(const struct dma_shared_buf *shared_buf)
 	return shared_buf->addrs;
 }
 EXPORT_SYMBOL_NS_GPL(dma_shared_buf_dma_list, "DMA_BUF");
+
+/**
+ * dma_shared_buf_iommufd_mapping - Get the physical ranges of a mapping
+ * @shared_buf: A DMA_SHARED_BUF_IOMMUFD mapping returned by
+ *              dma_buf_map_shared_buf()
+ *
+ * Only for use by the IOMMUFD importer, which maps the ranges into its IOMMU
+ * domains.
+ *
+ * The ranges are valid until the exporter calls the invalidate_mappings()
+ * callback. IOMMUFD must unmap the ranges from every IOMMU domain and unmap
+ * @shared_buf before the callback returns.
+ *
+ * Returns: the physical ranges.
+ */
+const struct dma_buf_iommufd_mapping *
+dma_shared_buf_iommufd_mapping(const struct dma_shared_buf *shared_buf)
+{
+	if (WARN_ON(shared_buf->type != DMA_SHARED_BUF_IOMMUFD))
+		return NULL;
+
+	return shared_buf->phys;
+}
+EXPORT_SYMBOL_FOR_MODULES(dma_shared_buf_iommufd_mapping, "iommufd");
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
index dce7393e61d6..de8e5646efbb 100644
--- a/include/linux/dma-shared-buf.h
+++ b/include/linux/dma-shared-buf.h
@@ -39,6 +39,23 @@ struct dma_addr_list {
 	struct dma_vec ranges[] __counted_by(nr_ranges);
 };
 
+/**
+ * struct dma_buf_iommufd_mapping - The physical ranges of a buffer
+ * @size: Sum of the range lengths
+ * @nr_ranges: Number of entries in @ranges
+ * @mmio: True when @ranges are MMIO rather than system memory
+ * @ranges: The physical ranges, in order
+ *
+ * Represents a buffer to map into IOMMU domains. Only for use by the IOMMUFD
+ * importer, which obtains it with dma_shared_buf_iommufd_mapping().
+ */
+struct dma_buf_iommufd_mapping {
+	size_t size;
+	size_t nr_ranges;
+	bool mmio;
+	struct phys_vec ranges[] __counted_by(nr_ranges);
+};
+
 /**
  * enum dma_shared_buf_type - The types a buffer can be mapped as
  * @DMA_SHARED_BUF_DMA_LIST: System memory mapped as a struct dma_addr_list
@@ -57,6 +74,11 @@ struct dma_addr_list {
  * @DMA_SHARED_BUF_P2P_SGT: The P2P version of DMA_SHARED_BUF_SGT for PCI
  *                           MMIO. Mapped by exporters with
  *                           dma_shared_buf_map_p2p_sgt().
+ * @DMA_SHARED_BUF_IOMMUFD: The physical ranges of the buffer. Only for use by
+ *                           the IOMMUFD importer, which maps them into its
+ *                           IOMMU domains. Mapped by exporters with
+ *                           dma_shared_buf_map_iommufd() and accessed by
+ *                           IOMMUFD with dma_shared_buf_iommufd_mapping().
  *
  * Each type is a separate bit so importers can pass a mask of the types they
  * accept to dma_buf_map_shared_buf(). The exporter maps one of the accepted
@@ -72,6 +94,7 @@ enum dma_shared_buf_type {
 	DMA_SHARED_BUF_SGT		= BIT(1),
 	DMA_SHARED_BUF_P2P_DMA_LIST	= BIT(2),
 	DMA_SHARED_BUF_P2P_SGT		= BIT(3),
+	DMA_SHARED_BUF_IOMMUFD		= BIT(4),
 };
 
 /* Helpers for exporters to map a buffer from their map() callback */
@@ -91,6 +114,9 @@ struct dma_shared_buf *
 dma_shared_buf_map_p2p_sgt(struct device *dev, enum dma_data_direction dir,
 			   struct p2pdma_provider *provider,
 			   const struct phys_vec *ranges, size_t nr_ranges);
+struct dma_shared_buf *
+dma_shared_buf_map_iommufd(struct p2pdma_provider *provider,
+			   const struct phys_vec *ranges, size_t nr_ranges);
 void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf,
 			  bool skip_cpu_sync);
 struct phys_vec *dma_shared_buf_ranges_from_pages(struct page **pages,
@@ -102,5 +128,7 @@ enum dma_shared_buf_type
 dma_shared_buf_type(const struct dma_shared_buf *shared_buf);
 const struct dma_addr_list *
 dma_shared_buf_dma_list(const struct dma_shared_buf *shared_buf);
+const struct dma_buf_iommufd_mapping *
+dma_shared_buf_iommufd_mapping(const struct dma_shared_buf *shared_buf);
 
 #endif /* _LINUX_DMA_SHARED_BUF_H */

-- 
2.54.0

