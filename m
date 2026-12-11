Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977980;
	b=FN40+xdhvtCwp5ufXFLDQTgiqiCnk1ahh0aNWELd4U3m4XNKL+ku+SQnoYP2KfuwpJTN
	 9GgPrlUOGuomd0tRRc9+6bMUrkQwI6KYVvR9NyQBE6dGL2GqrNZOnmnSeHg9zo+OpjEk1
	 vLaJWMrJeZWtxK53m/vrCdmY/bCkwWI9Wd/KpTQXQpRh+ir8zELnNE6gUblTFgMmxdEUc
	 auYbXqC+M7mkjxADKiGeejAl9I9oENTRr7AIa7+H2xEUFTtre9gJfEyXbeJiyAH3ibumw
	 Rbg1NHfnGMijNi/TycQJ5mkvl1fp4NItrIlzC8pO+1NFgq175SYDtd6j70AkYPpzFUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977980;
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
	bh=jMMZ18n5IytjDP6qb/ubYwWoTDLxoOnONsSMgkHTO8o=;
	b=SNVVImZvdKtVcMRLBZNQQ6Mif+KGClFm/3FeN9xJ+5vTd9Wi20uloM9XTUVm27QCpPuj
	 d+D0fr2ZewikNDROu6XLKmbkWQ7yrV8uI8S/cm6a6hfVkBvY176YU54631PqJ8M/Ig4Vo
	 qxAHs41PenBsbU/tBg0GlecJ2UWyA86cTg0Wbm1mRwc1oK8avkhJTLwjA4Ane1FP3FnbK
	 qiua46jT6BiHvEsRq0aPAD3cRtIuqlEX1UXbqQdmWNxWIiHiTbSRBW/R+yMBLeOa+22bG
	 qjZtjHKIaLYCSZNzvRD7F8rWXH8KLbfNeA+pSFmde60MAPPHPPMarTD9x7XQ8EJszUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l+W6xPzb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDE6606A33C;
	Fri, 11 Dec 2026 08:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDE6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l+W6xPzb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h/dNXdS/0Wre0yg8Ybgs6Ls1A7IfKhCylhzzdnhTDxZ2KBN/N2s+CZ/J+5ur3/xuhhPq3oB6c18acXnhi91PwxCOfMoYL0/EwYczquoGn9L0/BpUFxxsAR9CMxu3PN7HfXsLxSK0Z5awqy6m+ADPWkH+6F3xbtXILiF5bj4exOAzvQbAWfs9nPdrj9Yz7+SNFrq0gozoDcM8D8BTYzO7lAAso1q+NQksG6MaCDpk1wqVOiM7PgmpvUtm6JY3RfxnXTYpYsFnKAZcuVeI323u91RgAwUcqpKfJ74xyFx2bm5JkfZgvsvoPLwN6VK++TIAilxCAfaqiPPtdKLH2gjRQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jMMZ18n5IytjDP6qb/ubYwWoTDLxoOnONsSMgkHTO8o=;
 b=BBDr4X+vdz96U7n91suu1TZZ5kPKQ9izWTHMXSSUUyBMsuQOeW4j6yQ3RbkxcrR7AbWQRnqJ20TTwhhWZR58zxQAMh0N4YKTKByLEnJQtlGG4h2GF3aKLYBTA2/fmbP2RWEl0BC/OKtN4f+mOWRQNFUNE2yhtrUsWzf0T6VAOW9dXtBftZSnVjU8C73pk7RQgt4QXLzI/+Y1Ez3R2720gyuSJykV/XxZoqHIAMrlV8oIaQ5jaOSXdeM86T61KueXJ8BYvmtZ/Nm76mZyl3XQ0RgscbkWjot36brTm1wpVNZZ3tW9YEsZuyFneNwe+Q5WvJSee8mP8kc1F7APfHGSLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jMMZ18n5IytjDP6qb/ubYwWoTDLxoOnONsSMgkHTO8o=;
 b=l+W6xPzbV5/Gn+poEJh2QYpFXtbYExOcTNXRp8InvTc9oMNI9wfY1+yy90fOrWJtJ5bWBqTG7A/esXElm0qULlOGojz2XUdQwVGYkhC9Dm8Pc+Y6ma1o/hjLFMszJWm6H+HPPpjCnVp3xLd7QKHhufKCJUaNnyhyhkRfG2CAizdMdhpNTHyfdYT/+06fan3x+2l8TT00a860TKRR3lDIYR1Shdv8HSkHDKb8DaQDiP1Dj+lRGaKjnRcUwOGFYGS2Vi7CCmxjDlIB5g0i3oEtmtVPVQATlEyoA07SE7iDKrGnEouXRuiUd0Kd6f92/3FMW3+kZOpbB1L5a4IlMlNSZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:32:46 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:32:45 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:31:58 +1100
Subject: [PATCH 02/17] types: Move struct dma_vec to linux/types.h
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-2-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=1935;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=ssFfXBzWcyzz2+/KFMK31tEd1u2iRj0KfiVcvwUJuh8=;
 b=tspbpC81CV3Ce/Rb3oWK5LrknnwsIJ47bPtaFe2ZsC33gSgMJ4f5+zbbXQjVvnM9NrrlTNwDr
 CAWlYjPZc+wBmBiNe/lDJQsiUzegT77iNsEEiaqk5tzOfGrPu5GMN34
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0083.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:201::9) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 493eeb38-9713-4da5-d682-08df576154ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261021135927099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HX+gPvoTLW93K2xaRKGDTCd6iISsUn9UCmimt8IhrBDC47cAeKQoax0awpiRVXNyLhSQ/ZGtVz6xhS0EHILqdMKGigzOF7JNsm7Jz2Ab/BFL+7uq5+FkuovUnKDpLa5lh5R3beMWLxaUDqnwsvzAlHomzAIiPOHexzoaUFs8bLgRNpt7ZFSHlj/d/ODnl8AmWw/N7xc2i/1tiPBV6HRkZ9XkZ1b2fP4+6Zlh1aRIQ24iAooLq5vU/U2kSh4m5Qbp/JK+a7l+Kswhc1sVrrLwtjG6Iqk3E40oPw2v+yPEmNNaqi78dYebhYcGNRlFdv0W9hhz/VJ237x29Zxsof/e/HSH9FzUcBP9YwCeBe7ETn4umlqAfAr/fwBGX28rCQO5BEIJDp0MKIpC9pMMmERX65U+MT0SfU679U40MMulSbQQTqh3SwM6tYXdQjJCpUZWIzErNZtvOBW0YZiAw7LkIeek15YMLtfMPu46MIYvAYQRkNNvrFXWbl7bchodtXfcOkOYZl3zPRipNchCHwbBsqLjflF7sNWLMZsIcoMaeEj+CXrYZx9q5UEqi5sdqTldWgau4v5LBeW0ZA5CJgjvLkr7IDj8exJ1m7ZV5ys4NXb9JXW25Xi+wqbuLVqkAiC7lDo7tS04RRhEYUN807hJ1E+8cnA9RWHzyu+1iPnASyGoAsgn3VIoXv6vTL0HG7ufbc8MgFPKr58SA6eLVB9b5Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261021135927099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?akxCRmUwV24rbnpHVU9wVlphdi9EU2RXQ0NuYXpLOHZDemNYRWlwUTVRMFZ6?=
 =?utf-8?B?aFFpUkE5RFlBQkVnVlVVbm5UbE9JNjgxRE0ySkRoNFFDamhreFdhTlByTXNl?=
 =?utf-8?B?cHcyTkJXcDNCTmlIamNOOUJIR0pVeG1pZHJVaEd0MEV6QU03RW1VQzRKWHE5?=
 =?utf-8?B?czU4RXpvSG1mZEVOeStxNmt0dkFlRmxPREpoc3hHSEFjT3JvMElTVExPZEkx?=
 =?utf-8?B?b28waitwTHpaY0dnOGtmZEkzVytoY1RkMEwzTUtSdEVyamZJejAwUk5PSFlL?=
 =?utf-8?B?elIwZGJxWTZZUUt4cTNjRDBxTWFqbFcwalJHQXA2MVIyaXlIVlhBQUpiSkNt?=
 =?utf-8?B?MGh5anpOS3dqcm54aWc4R1JhQzE0VWhuWDB6eEx1eWdQc3R3YktpaVlSYkxF?=
 =?utf-8?B?UTZQR2plWGJrQ3NhSjdzK1crcWY2eFkyWG5JYjN6NVI2UEF6WEpublNDOHZo?=
 =?utf-8?B?K21yRTNiRGlPbGFiL1hpTjJzT2NHN0UrLzNmSU5yY0lLdE9nM0JSZHZVUEtB?=
 =?utf-8?B?RDJqSVlhcjNacnltOTc1R2c0d3B1ZVMveTVzTXl6Qlk5bHdYajJqQmNQK3RW?=
 =?utf-8?B?U1IxK2Noa2s4b25yWmtrMjdyVkF1aHg3K2NCTVBrZkgzdG8vQ1Rhc1pLRzlR?=
 =?utf-8?B?RDVmVzAycGQvd2ZtbkxnbzRseW9lYXI1WWtxVlhLdTRyQXU0ZjJMdWdkWitB?=
 =?utf-8?B?cXVUdys3Y3NOQy9MVVY5U2FMY0VmeXNqVkcxRFRFdGF6d1prakdQY2Nsakp0?=
 =?utf-8?B?T01NblZPYXpCLzQ0YmRtRkRycDNQcW9TNG9OM2Zpbk9tdkxsM2V3WTdLaWp3?=
 =?utf-8?B?ZnJNYW9GZUh3TUVZY21uNXMzT0tpMjVLc2dNbnk5dCt1YjEyOUlqYURRNm9C?=
 =?utf-8?B?UStuSUFNUHdrMTJXV1h5V3AyendCQ1JQem1ubzdoYm02QjU3am0xOHZrZjBs?=
 =?utf-8?B?WWl0UkhHWDNnRjRCazRXZTl0V1piN1Y1S2Zuem5aamdLYzVHTGZob0k3ajBR?=
 =?utf-8?B?dXdKMVYxS2FqWmN5NVZPeTRGS2ZvekVLNXdxL3ZiemkrVnlWSVhiUTh1eUhR?=
 =?utf-8?B?UUMvRUlicTJKZkYzdGk2TDUzU0ZnUGZmMWhZUjlxU2JBdnZPNmZ1MHpxeERQ?=
 =?utf-8?B?elh0K0pIT2tJRnN5NTlzUmVTVWZQeXNhcld2Tmk4R2RSakVkc1JtQ0hNZG5X?=
 =?utf-8?B?eDRRYUdQOEk2VzYxWG1tQXd1SVprQVF1cjZpTmw2cHIwM01rSUlicnh5Sy8w?=
 =?utf-8?B?RGNjM0Y4WUErN2xhTXcvQXNQd3crYVBrbTEvLzF1eGFvR1loa1h5NkwxMStS?=
 =?utf-8?B?UDR1ZTBNZ3h3akYzV3JyUThyUkJjTnl5ZlBIaE1udERYRmM0d0VtcE84V3Rh?=
 =?utf-8?B?Y0NwM3RvLzN0TlhnS05sMUE5UDdxSW4vZUNLa3ZqT1VNMXdCUGdycncwTlFt?=
 =?utf-8?B?RTlnMTM2Q1o4RjlZZGVQdzMxWUlES2dqdDZ1Umh4NHV2VWFCODluT1pLTnVJ?=
 =?utf-8?B?aHJ6bXRMQWt4Q09QMFNVdlB2TE1vN1pETkJiemxybkt0clNmSEVpdERyVUFr?=
 =?utf-8?B?QzY2eHJ1a1JESDFFb1dkNmVJZHJNVmNkTlc2L1pDSlNOU3JhSzFScC9FL3Rv?=
 =?utf-8?B?U09NR0JycU5sMWpNbDBwODV3UnI5Q1F2VGNpSGYxbS9CNmplVFZrR0VWZXRJ?=
 =?utf-8?B?dlMvVzN6bUE1MEZhNXUvUStFd2x2OVBpZ1lWM0ZnQTlyYnk1SnI3ZWFENjRq?=
 =?utf-8?B?SFR3NzJHTTFyWWpNa1dZcXoxYlVodSthR3RnNHVOWEZacGVGd3pIUE5zU2FL?=
 =?utf-8?B?bW53cXUzYnRLT3VPMVNFT2ZxUkF6a3V3ZlhyV2wvVkJMQkRsM1FkNGlFc3Nk?=
 =?utf-8?B?TlRIVnhoQnVOWnFHaVJQQ2ZUMnJSTllEcUNPYnIva3dQdDh4dkZnR0JtYmZX?=
 =?utf-8?B?aWFYRDh2VXNLSmR0NE1LUnRuNG9ERnRhMlFUdTRob28zR1NrVmJ3anFkVGl0?=
 =?utf-8?B?dnpxS3o5NmNDb0JZbWozeGYxRm5JWmVJQ2hkMEhDWXVEOVFNNjN2QWIyRU9X?=
 =?utf-8?B?UTVGcVFRTTY3NFJuM2s3TnZOSGkxR3lVTURVZGduQWhhL0JDQmhQUGM2TWN1?=
 =?utf-8?B?cTFLSlVvSEpuZUlLQ0VnOHlMd2VMbzk4VFIrVVFxbmh0UFFyOHZJNktnYmM3?=
 =?utf-8?B?R0wvQks5U2xDRTArL2ViZkdKZ0k1NEJiZys2QnBTeDNndXpPNXR2SWh6S3E0?=
 =?utf-8?B?ZCs1ZjFhQ3J3cEpjRkQ4elR2WUJRTWdFVXJtQ25GUHVQa3N5VjBDanV4YUNT?=
 =?utf-8?B?QlpCTVg0NC80TTRpRGdpT2tXejRxUkVaVmJ4YmdvSVpoQ0VlSTJsQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 493eeb38-9713-4da5-d682-08df576154ca
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:32:45.8198
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FmUz2tCFNeX0Qi/MvYG+9dTxjWAJArykmEC4jN77yZkwxxTx8IXWsOLMFtCJscFIx7VSKXe6uAceM7KYrP+aeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

struct dma_vec describes a range of DMA addresses in the same way that
struct phys_vec describes a range of physical addresses. However it is
defined in dmaengine.h, so code outside of dmaengine which wants to
describe a list of DMA addresses has to either include that header or
define an identical structure of its own.

Move it to types.h next to dma_addr_t so that it is available wherever
struct phys_vec is. dmaengine.h already includes types.h so existing
users are unaffected.

Suggested-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 include/linux/dmaengine.h | 10 ----------
 include/linux/types.h     | 10 ++++++++++
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 805668fbe437..15f4c9b60abf 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -160,16 +160,6 @@ struct dma_interleaved_template {
 	struct data_chunk sgl[];
 };
 
-/**
- * struct dma_vec - DMA vector
- * @addr: Bus address of the start of the vector
- * @len: Length in bytes of the DMA vector
- */
-struct dma_vec {
-	dma_addr_t addr;
-	size_t len;
-};
-
 /**
  * enum dma_ctrl_flags - DMA flags to augment operation preparation,
  *  control completion, and communicate status.
diff --git a/include/linux/types.h b/include/linux/types.h
index 53e0adca4b9f..2c338491637e 100644
--- a/include/linux/types.h
+++ b/include/linux/types.h
@@ -160,6 +160,16 @@ typedef u64 dma_addr_t;
 typedef u32 dma_addr_t;
 #endif
 
+/**
+ * struct dma_vec - DMA vector
+ * @addr: Bus address of the start of the vector
+ * @len: Length in bytes of the DMA vector
+ */
+struct dma_vec {
+	dma_addr_t addr;
+	size_t len;
+};
+
 typedef unsigned int __bitwise gfp_t;
 typedef unsigned int __bitwise slab_flags_t;
 typedef unsigned int __bitwise fmode_t;

-- 
2.54.0

