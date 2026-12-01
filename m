Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108842;
	b=k/rPOa3Xr178bLTkV/RHhw1wxDUc8BG5Gzr399cK52TUhsGCkzrrVnc7zqKhThrhVokm
	 AwHhaXLv6pNxZliXTyPvm1cz6K347x11P+8V9ch8vAHhuTGmBnf8xJRE7SG6+MgErH+ey
	 047QjOBzteNqa/Ufo54lSbjHE08h9gcDXwk0T1qYN7HKOseqQw1BzakCvL40q7d191Agb
	 k7ooKeIST54Gr3fl6szfKLg7HBiFBzNPLeWtj9WuxAJbvRRMbpVpnqPzrE640KJgrUMkI
	 M7HG6J3mJgzyr9N/XKzAvIlGL5xczM6K2+64Z+7VnsGf4tl02sdjTN5TT0a22Z41wKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108842;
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
	bh=hOHHg8AZakhOEUfMXbNdpekHARnOKpEGWCtsYJzicf8=;
	b=XH33r2rhmRLu9mYGZwN8eXQQLiAjt3doohKoRa47uFYkBvBlmU/gr7yOoNJs7UktVEBq
	 XlPevk2pVzVfk6/IVXlCm4Vg0Ap/w5FbPu5UqRpYo2vC79hqenXuqxEoXXM+Pzc7wefgD
	 cFmahafUwgO9odwF8KTpRA0+Ke++M/+Z746h94xeJJYGZJeToanv8S7OCtfNBGq0A0qGM
	 9CW3Wata+LOk8eP+6zkezBarIWJJc5F6dcKRCXvZpG4Xk4cnHP+Y8nzr5gJiCRo8g4jxf
	 EtoPdcdqFHA1zHEXAvX3/EJEyFxuuO9/YGR8yfCxY8Mok6+zsb+A6eGetnwgTIOk9Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="SF/tIw3/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.36
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013036.outbound.protection.outlook.com [40.93.201.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24542606A6A4;
	Tue,  1 Dec 2026 07:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24542606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SF/tIw3/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fzmb4zxayeb7qquGijHo5yDhpyaYyYgrr8r2FBjr+Y/OQ8f8X9hBUSETYhWKSStflmgGdGDTXx9EXnivh9+uen8YJAAKPgAnuT3q33ZT8LfpcoiIejjFIR6e/qoYkWAXzwdHIPZGX7MeMJvomKE5ooupnpz+ZNX3mtVLhvkYZjvALIcWPZySgGDOYS/iGDViCtMD842/cFAuo0ljQLGtwV6k7znhSJ7ouocIHC6AIVWBvD/UW+3kb6pky//otyygATwV+1wcUgdFGztQMti/NslmA1LbFICc3HInjTsdIu8Lo+YlfJsk/EkZkkhlk5LgxSTABvD5yGXERr2Kk455xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hOHHg8AZakhOEUfMXbNdpekHARnOKpEGWCtsYJzicf8=;
 b=t/DJ/Sd32xP1odcAt5xzluw/eNzvAP9ARpDNmlWV6T7SnozpoL2JD5niQH9RLnK52SAKBnpDT35MxAWYdKKpnbbTQJAKT4LBFuvmm4SwafigZyh8qgZn3cBV3HY7wkHmGzjHXxGhcF9IvjEQos7BBjV78CcWDwbrbhYNVhpc4ORTm+6EmGDabnGPQke3ZMsC6Wu+saZ3kySzj/4g3UaY+ULO77qt4sq/5z9e/4WoVX2FOHqAW9ES4YRGLq0o9hxJRsedRnm7RkfMud0acOfkhn+Vf7B/clNIpT9VgV9W7WAaEIi657KhgkG8PFTtwIYA0iGWB4cP8gf+u0xE3Oy/+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hOHHg8AZakhOEUfMXbNdpekHARnOKpEGWCtsYJzicf8=;
 b=SF/tIw3/16q31HN5mV1i/EhKDKwEAw2FnS34YeHAPXchqyUSbde4zkU97d7ct+hEmxNycO6kvaNoYMcJX4ENoCH2NU5ev+h4WzzV5cGu129q0VmL8SkwZY/PBo53Qj4MFFHngBmLOyhr4/cFgGQTzxy47qMubaq/bNSk1QlY5Gm816ofvvcO3OCK05WysvXabk4TlTvRa3gX1RnRtKNEXaLi/Wu0WmxK9ZsvsjET6PBE+OReEwztIYTn81uOOeCAobQSNTlmV/B24PSRAJJJEDlBtBJtkzy8mPp8v565923a9hpzrl3orrH0vm5WORR6+QTtHCOFpK8RCOLPcOsFhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:15 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:15 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:19 +1100
Subject: [PATCH RFC 03/16] dma-shared-buf: Add dma_shared_buf_iommu_map()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-3-b672717c7fc9@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=4262;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=fBLr5aX3sSw0RSdy7Kod77HQoaFvPfbyhgxbGKjfWmw=;
 b=4gMcwNVRokpSErEKRhsFLSA+AMFXnY7u+9knqAP5bI1MpdV6+r2iDmam0Ny+qKMwa9qiXUoow
 VaYQw/y2eR8Cxa5Xxbw7P4ZNEg1oCsbCuZPX3Wb8R8Im3/UkgVAOfJu
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0195.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:249::11) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 87a79f4e-3972-46fa-ef34-08df4f79ba82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	LcltM/dSKIIM+44i5JpNR9xGlcDj6fiGnY7GciysK9qrk6RnZSEE++ccwiNtKdbKUoxveW9fCudSjcBo5IMgOmGngylMpPGLiiYemjJultaIQuzFaPb+kHVvoqAPhEw0mS/bOEqysLsaATL4s2nfpMrNBaAi3YjnznaGBS09Q0tHaMzBcNoinZMIUI43hEnTqTN3q8XmnQY+h8zEQ/E5lzCya/SLESC7X+3Wp+lWI1cTjX4GACjErEqxHZLECtYgnYOzGjuB0LettwS8Qar+eL1xraTc8aEXuHkI/gOZ1N2TvJzHW5SQrXL33IEpUNI/W0uw5fcYTUdZDjH2B9zN9HLgIfzdDEY/gidOKmHxunuYbe6Sd1Utd8/Cwhh6WgjQ5IbIeBcAcdCUPaSJ05Q9qenJmckWucK93e6sNSLtNqKjUcGO5IHTUlHizXYdlfV6O4QtNUNlLoFoxNxvMoDpkDrkyO2VQvv7FWGok7oDxB0fgyhi+hz8ZcfgsMCFu/ncfJ0dzDVqH6+Al8bmBDY13cV5qOn/y1ws1dFXnIzIiQKSXHRwaP0YgI2Z0TF4K8fB0cC2wVBlCMllEg3O+xoKTDqM/rAqHZN3OCL27xYzPYEa9TS8iRzHoZhqVLd1WmaKQ+cueuxLZsuT2UWwiFsNHY/+oT/ugs+GVmv3UBaMMUB+PNFUp/SBx0XIZEXN9hyhHubYrkAmaFEr/mmZZ6f+nA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnBiYUVZN08wbDdQeXJZa1hTaXlHd0lTTkFrODNwZW9oWU84ZEh3OUNLSExM?=
 =?utf-8?B?RXlucUhLUVd0U0hQajQ2YnYwT2RzNEhFVno0bllncUR4S21DMlcyUmdRcDZk?=
 =?utf-8?B?N044K3NhMTlmNi9OMHhEa3RJN0M2NDRrOFJQN1NvT3lOUW5yS2JKdDBQOXhm?=
 =?utf-8?B?cEgrRlRKSnA4MTI2L1lrL2V4SlVyVjMwRHh5T0psZzVXUmVSbWUvY3ZZeENM?=
 =?utf-8?B?N3lpcEV2TU9VcGJObExyOWI0bHkyLzB4RDFmUzVHS2dMQVJUSTV0am5TYi9L?=
 =?utf-8?B?NUhBdkF6YmlzMGMzRlRzWVZqV1JTS21YMjNIZk1CUnJRTWNLYVByVkZuc1RN?=
 =?utf-8?B?cFN1anNENDVVMS83UktxelVQaXFzVm9UWEd2Unk1VnZVREdleUltajRZVkRo?=
 =?utf-8?B?cHhmNmhsbVBpWEgrclJHRTYxWDg4NzAxRUE3MlM3YW5jbW11NWF2dXZsTkl3?=
 =?utf-8?B?Y2tsK1JxclpaSlVnYWFBd3RmRFJMK2x1VllLcVlrV0JyM1FmS2tHTWJVRjN1?=
 =?utf-8?B?eFRNTlRlZnUwMXlyMDQ3MThlKzladlh2V1Y5N1ErL0R4L1ZIT1dRaEFqSGhh?=
 =?utf-8?B?MWEwR3R5TkwxeTZsRUpjekhHL0NDMEppVFM5UHoxNVdLRGdyR3A0ZC8yMmpG?=
 =?utf-8?B?a3YxT243MWJoclcvUTl6MkNEV0R5VkxkRkRYaW1DOUxKbHlUYWlwMVQ2ZFJv?=
 =?utf-8?B?ZWxPclhwbkM3d1BFbkRmNUdqKzdpN1V4NnB2LzVQRzk2TnpFUkxnNHNOb0tI?=
 =?utf-8?B?bktWMDVLWVJtSnVkd2hLRWk2akNPd0puelhmRjh3TkpjWWV0cGhDajJqb0Iz?=
 =?utf-8?B?YktOUmRzNEV6cTAwbERybkZ5dllhNGVzM1ZwUnVXb29EVWVjUHhvT3lxZEcw?=
 =?utf-8?B?UmxhU2NlY3BVTkUweXdZWEpaU1ZQeHFoUGk3L05seXpBcDR1SzF6OWxqaUpP?=
 =?utf-8?B?VG90bW10Z2xFbWlFWXR6WklxaVFQQ29jaXhOb1NIaWlIeGx4NEZ5eGtxd0Y0?=
 =?utf-8?B?QkhST2RINFpXcHlCM2hqeUNtRW1sMXdmM1dYOUNYODVsMW1RMng5dEhURHJk?=
 =?utf-8?B?OHFWRkJiMi92N09yYzVKR3RmVTU2MitTbjh4VFBHZmxqVmFnZEZ1TmpYMTFZ?=
 =?utf-8?B?YXlaQ0tQMk5QOXRCOENlZUpzdEFZVEdtZkppTW9lU3JzSUpaUmp5VDRaZFIx?=
 =?utf-8?B?TFAxWTJWM05qVWsrdlZOd3RGOTJLWXNZY3Rrc2FWOVV3cWZIOFdqeUVFWDlJ?=
 =?utf-8?B?QVphTWZMdUgrZ3QrMzJFUDM2eFZmMWVoTlZOYlBvUGl0bWFzSUlOcEo3c0x6?=
 =?utf-8?B?K1J2UVFUYzdRWGdHZG5CVGtQU0NrQ3BDZ2Y4OWhLcUZUS01ubTlCem5ldEIy?=
 =?utf-8?B?WlR0ckwxRThtMmhKVHIzeVJyMUxZUm9sSnpBWTEvVWVHTTVhSTZlSmhTU0hr?=
 =?utf-8?B?TVlZakxCT0U3ZUs0NmRwUnNSZEVIbExUK3hOby9Oc0FheUNkazBEQUcwNmY3?=
 =?utf-8?B?Sis1MXRFeVRPSG04Q1ZZMGFNdjJ4b3pISjZSZDBCR01Ndk5BSE5hclhGUzdi?=
 =?utf-8?B?R1JwRUo2K0phYjIrT1lLUVJqeUNQMkpENmNTVmx5cEJyRlgrNG5jVC84UlQx?=
 =?utf-8?B?WjlCejJHY3Rsdnd1TGRFRytFUXhsbkk0YnBnUHFBdTM5UHNxdVk3bllsNUJv?=
 =?utf-8?B?d3R0S2ZaSldzK2dtQTkzVnI4M1IrU3UwWndQM3BhNDZQS1h0dElVVzlYdSt5?=
 =?utf-8?B?bGF6Y244cWxqemErTHJnaUQxOFVZUlRsV2lpcHdFa0cxc1E0UCt5UWVpN3o0?=
 =?utf-8?B?MTZreGVWSTBPUnZNVHNnZXJEbUxWck1lNGw0aEx4OUpRZ29QaWZSSlg4Tnla?=
 =?utf-8?B?Q2REMmcvaFM3RGNiemtvelJnQmFMRFZqS1NBdGswemJhelVaTVRLWi9MWDZh?=
 =?utf-8?B?dW9FTFkrWHBSRExFcDhaeGRablNpZTNJdEErMGdGWWhNbnZwa2pOK1kwN0w5?=
 =?utf-8?B?ZmdmTEtwcDRrZGdXaHMvK1JEZ1kzNzdBS3BaTlNsM2UxOVhIS2E4UlZUbEJ4?=
 =?utf-8?B?eUhTQXdqV05oOVk4YjRrZ01HNVN4NmZMUHV4emxOZ2YvekZNVFRHeE1KZzFp?=
 =?utf-8?B?cmFTQy83dVJVTlhxV284ZmNqMTc0YUVpd1RZU3o0bWYwME5vTUZ4SmtxcFBm?=
 =?utf-8?B?cVlOand4cEt3UTlPT0NLMjhna3VVU3M4ajV2NCtNYzZpYXlLNCtVWXF3aUs2?=
 =?utf-8?B?K2pYK3p0ZjE4MFU1V3RNS3VadnNlVkVUeWVnQ1NxQVpsa0RrNGZWTGFQcnl0?=
 =?utf-8?B?MnJiTVhTbm15SVNIckpWR3htQThRbW15RTJVN3E3dGJYQmFnUU5YZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87a79f4e-3972-46fa-ef34-08df4f79ba82
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:15.0941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q5/PW8WGMyEyk0niypGf+0P/94y1kqMMe5g8qDNI5mWIpkOvPtOjlXqfdSF0v/W9foHxC6sm+Pew+eQ7wTYVfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

dma_shared_buf_map() maps a dma_shared_buf for a device through the DMA
API. However a caller such as iommufd manages IOMMU domains itself and
has no device to map for. It needs the memory a dma_shared_buf describes
programmed into a domain at an IOVA of its choosing.

Add dma_shared_buf_iommu_map() to map a window of a dma_shared_buf into
an IOMMU domain. The window is mapped IOMMU_MMIO when the dma_shared_buf
has a p2pdma provider. Nothing is left mapped if it fails. There is no
matching unmap function as nothing is kept for the mapping, so the
caller undoes it with iommu_unmap().

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-shared-buf.c | 71 ++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   |  4 +++
 2 files changed, 75 insertions(+)

diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
index 75ab08828ee8..d5d179b771f2 100644
--- a/drivers/dma-buf/dma-shared-buf.c
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -4,6 +4,7 @@
  * be mapped for whichever device needs to access it.
  */
 #include <linux/dma-shared-buf.h>
+#include <linux/iommu.h>
 #include <linux/overflow.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/slab.h>
@@ -136,3 +137,73 @@ void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
 	}
 	kvfree(addrs);
 }
+
+/**
+ * dma_shared_buf_iommu_map - Map a window of a dma_shared_buf into an IOMMU
+ *                            domain
+ * @shared_buf: The memory to map
+ * @domain: The domain to program
+ * @iova: Where in @domain the window starts
+ * @offset: Where in @shared_buf the window starts
+ * @size: Length of the window
+ * @prot: IOMMU_READ/IOMMU_WRITE/... for the mapping. IOMMU_MMIO is added
+ *        and IOMMU_CACHE removed when @shared_buf is MMIO.
+ * @gfp: Allocation flags for the page tables
+ *
+ * For a caller managing an IOMMU domain itself rather than mapping for a
+ * device. Nothing is left mapped on failure and nothing of @shared_buf is
+ * referenced once this returns. The caller undoes the mapping with
+ * iommu_unmap().
+ *
+ * Returns: 0 on success, -EINVAL if the window is outside @shared_buf, or the
+ * error from iommu_map().
+ */
+int dma_shared_buf_iommu_map(const struct dma_shared_buf *shared_buf,
+			     struct iommu_domain *domain, unsigned long iova,
+			     size_t offset, size_t size, int prot, gfp_t gfp)
+{
+	unsigned long start_iova = iova;
+	const struct phys_vec *vec;
+	size_t i;
+	int ret;
+
+	if (offset >= shared_buf->size || size > shared_buf->size - offset)
+		return -EINVAL;
+
+	if (shared_buf->provider) {
+		prot &= ~IOMMU_CACHE;
+		prot |= IOMMU_MMIO;
+	}
+
+	/* Seek to the range holding @offset, then map up to @size bytes */
+	for (i = 0, vec = shared_buf->ranges; i < shared_buf->nr_ranges;
+	     i++, vec++) {
+		size_t len;
+
+		if (offset >= vec->len) {
+			offset -= vec->len;
+			continue;
+		}
+		if (!size)
+			break;
+
+		len = min(size, vec->len - offset);
+		ret = iommu_map(domain, iova, vec->paddr + offset, len, prot,
+				gfp);
+		if (ret)
+			goto err_unmap;
+		iova += len;
+		size -= len;
+		offset = 0;
+	}
+	if (WARN_ON(size)) {
+		ret = -EINVAL;
+		goto err_unmap;
+	}
+	return 0;
+
+err_unmap:
+	if (iova != start_iova)
+		iommu_unmap(domain, start_iova, iova - start_iova);
+	return ret;
+}
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
index 53f506e0cc85..2a3f6297d23f 100644
--- a/include/linux/dma-shared-buf.h
+++ b/include/linux/dma-shared-buf.h
@@ -9,6 +9,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/types.h>
 
+struct iommu_domain;
 struct p2pdma_provider;
 
 /**
@@ -73,5 +74,8 @@ dma_shared_buf_map(struct device *dev, const struct dma_shared_buf *shared_buf,
 		   enum dma_data_direction dir);
 void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
 			  enum dma_data_direction dir);
+int dma_shared_buf_iommu_map(const struct dma_shared_buf *shared_buf,
+			     struct iommu_domain *domain, unsigned long iova,
+			     size_t offset, size_t size, int prot, gfp_t gfp);
 
 #endif /* _LINUX_DMA_SHARED_BUF_H */

-- 
2.54.0

