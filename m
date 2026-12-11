Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977985;
	b=x2VdR/FdmiiCzhsfT2R2Efq/uqvlFL69jfdAh+uNhADZSlsDEYG3w6JwRT1uqepgnNIS
	 rz5Vg9U+NMdWx98KmCLUt0uKqsaqLml6ZuUp2CHjXhLHpdBy/WyfVrJ65uYxoXxCvjBEe
	 4lYfjsK88NmKmP1OrqtCQmw9wgdn0Pnbcpt5Qdr8gtt6QygtgHh1XFo6uPVrV/cHl2Dw3
	 /axJDvtd2fXGNG1mEMT6DJIDneAWjFUkpNT+Q+p3RbHKFGCCdSCmEH8NXLgSt6o9r2w/d
	 /FKSOsR7ELS4HCZLa50npI7P/oJdEYc4srCfXQvzQTGb8ZNKi3MzGaQjBEyAzAk+57A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977985;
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
	bh=P1SDwCW53aMekwJLbVFZo+lMOeAVE7KmBoKHgcbm6DI=;
	b=sqa0wRr2wxVRhxgiKjiVtW8hPdQ3WC7y75sxPI2GDh4U4N5EWXFmZNeV3PA83tjIml6i
	 GcPifb2NunW/dbqlboWFeWxYVaRcVF2B1h/HklDfmlNRZCSmsXkYjdJwYPmR0MlC6egr4
	 4/uumelt4OLNdWT4B2lBeTYv98p3N+fL3i8qtEklj+KgGY3aErTXtSdZxi9vQU3+Kqf3V
	 rR/2RAb+2g6b8j+JnobWlknDRQrFN7Z37SKVfnibPFaRtjK2BUW/9dJmEcJvJ5ZcsklI2
	 HXjmg2e7hlA4usm8wRrXjafo5Vjm9eAebvzgbvuUVLDPWchLtNYc0onOwduEZwqBgLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="pZj/iIFA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE3B606A69F;
	Fri, 11 Dec 2026 08:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE3B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pZj/iIFA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htShckO45y6C2YdqEc/QPaRPNov08klgIwCstDmmKRZiIIy3LLpYxwMne7CpZxOgDRyAETk2BDQZWXdScX2azEfx/EflipBfyjN70ndKQEBj+RDFZGnLepRH10WY1uS0dFZNWP41eUIhVzUhTmiqgZAryOA46SyhEvfVMSP1Q4KY6DWHfSOkhlNcl19OHRu0cOEnlsXcROINfgSbwFtRs5anWwrq0FONdHtURd5r9EiROVjnbrR4dPBP5aicWatP9Glb3JTXbneEVyVNNtRZqVXoraf1SgIuGXh2kxoVBkCrzalDreMXjUG9Sr41zeLRjqowEfa3yJP1hKDAIk2MBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P1SDwCW53aMekwJLbVFZo+lMOeAVE7KmBoKHgcbm6DI=;
 b=aMutnFWFoga3v+mN6yJhVppi1XPMtBKmJTE/a4WxJ5iIMCdL5ijYGjU0dXlAxJJeRlnOCTUAvc98Gt+ah/Wj1bPXI+7CIBgtPYto7VPKK0xvqcvWWatHIr/A33aKDUxPTtu38h9k7qgvZf/3IgqTkq644ijbc9yOM1Kgv0YDpghwrS8ioOPPpKy1E74BZrYVe0vmL5lKo+hxGXdUD+nlnue7/YNJglGa/vF461gDAJwkZuEdJh6DS1ipK26sP12nGx66BExT0kIuowzAbVTt4MGCO+eHSraw/YQOfVaETyi7OwEQsEiWeV7ZmfaKLNzQRpvuk+biGS3vLz80GY6OXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P1SDwCW53aMekwJLbVFZo+lMOeAVE7KmBoKHgcbm6DI=;
 b=pZj/iIFAnsB96xXrLm9k3aUws930abRDLHRdnKnoSQeYKv70RkuLghCiYSs6F521nH3iOM4nJ2FjxD76bqsV3+v9vCL4XAOBLzrA3o/okj7/KUJGv5PxPWIEQXfybzaefqTVc1iuCOxCqbyjHXvXQHGn573CQ/alPCL9xRttcnHT35ujzYshoiM7LuHbYaT0yGiiFNTP5J6TrXzqrk9iNi/m02Y2tFoIkgUuKN+LV5D9GLb3JzZR8+j+Ol2GrObClkq2Lq5utd6RNagpP7w0HwLaYwl3WReo9ANtP9+Frb03t+Pe4u6B6/OoOc6dxRWReyNbJDyuapxSWmTPEmFwdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:32:53 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:32:51 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:31:59 +1100
Subject: [PATCH 03/17] dma-shared-buf: Add struct dma_shared_buf
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-3-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=18735;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=9ijXinYgtG3Ilb03ZceoF4ucQo6tNDBSRxWnRQtKVyo=;
 b=i0J0mnJ01FvFVcQLznRPVetJ05MgYCwK4BXUFtFwsoObL70QKgCy0rw+UkGFLdcjzZXrNTEWR
 amsXKgVJdHOBkonNW1NgY36Mcng+19O1HyCVf+fqC6kt4msm/3DbE/I
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5PR01CA0010.ausprd01.prod.outlook.com
 (2603:10c6:10:1fa::19) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 896aca50-2bcb-4b44-4092-08df57615803
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|6133799003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RwaU4QIbCoeogeJkWiayc/tvOE4kVsf+iiZ5s5G9BYhoJ79F9n8x4AdoN8GNOLeSrlQrPo+Tne6hZEf6zlIaahEuZcxZGtKUqXeU8zJunNr52TpMYhKjssdowoWVDClp9fP097GT7cD6CKYSKqzvRukBiz5hMnhAQYjv1Xus87FcL1V6zZDhKZf1LLvrWv7b3o5AL2krDh62U7V0Ap6Z7ER9Sah76pqreCfoIkTOFFFURE6d9Zvd1bIT39W3xp3id6hnleNasNL6l3L2QGHAyBh5lYkC9WJYORsrRBNNqSOaiDpvhs74nW39pJGNgSGV9oakkmoXIe5uzMuHHBpY9G+If4GD1mzDZFai6mA8VCW7sPA6E5SMrLA+vOBfnT+pYUWp8X0MtPRKk4t1hIA3E7j2imR2vnQThuAQ3bOCudCYwvwcPvWS6RrWxPqFCk/kIh+tnnhpqcE/SZ4RHqPcIm3h4VQK2T1eYQWsC25aAlQwLFzFnp/DkvUgTs4nYom6HDjUViOUIl7btVVqwSiEjGYJb7Bt+zufjn3pg/8GPDleSwtaZ249yAmB2lJdUs+RZmWuK4Ve+zTUK2O1LprYBOb0ck5pRabmoDC42TzUjQ6BxoxQMGOkK4bwQKXGLp1oLK89P/W/uA1nQzLn6cOFLOsi1V79amNQhFT3SNRmv+0TZVoyIYcqNI9Y1Mn29OqqUgDnHpLDQlQIRfD8RPqizg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(6133799003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MDFKbXRTNUZkV1pFUmNRTHBWc3k2SXdzenIyZ0tqUldFQy9UK0tJNDc0SVFC?=
 =?utf-8?B?ZXllVlhYZ1RFckJSNTNzNzh4UEVVeHZkMktxV2xjdDNBOHFpcnFRR2xqZk9w?=
 =?utf-8?B?dmpHNTVGM1V3amVyQjB5eHA0V1VxOUIxeHEvR1A1R0F3eEhicmMwVUsvcnFy?=
 =?utf-8?B?cWlzaXIyaTh2eGc4YUxKMzhHOUNzRk92OEl4T2hGMmhJMzM3OEJHL1pxaDNl?=
 =?utf-8?B?cm8ycUp4ZEQ2YnVRdjZIN0dTSE1pcFVRaXVLRFpWa2wvcHpHQTVBOWZzdGZt?=
 =?utf-8?B?MmRWYXFNZTg3c1Fia3gyUEt0bUF4MzdGNUxRUkFZUm4yM1o0UW5LbmNtamFI?=
 =?utf-8?B?a3lIR3hpTERZNGlXTTV4OStkRW10MUpVcWFUTDJ3VDAvM1BKalgwOVVsNkNM?=
 =?utf-8?B?cUlGbXpoT2JVZmFNZ3FSbVo1TzJNK0QxMThEMXpMLzVzZVdGTHhtblQrZDZn?=
 =?utf-8?B?S1J0ZEVrNFNqT0RuWXZkdEl5WkpESm1WeE1vT21ITzN6ZkFFZTJEaGZUM3Ux?=
 =?utf-8?B?QjVJWUdpN1lFU0VObnNFb0w5NitVUDhRWVUvMnJ3eXBkbmh0ekcxNWJIL3BJ?=
 =?utf-8?B?bkg2T04rRGRGZG5SSTA4SzA3Ym1VcHlOVExsM1lTNjhmL0JIQ3ZRNy9Eck54?=
 =?utf-8?B?blJLQXZTUFZKaCt4T0JLR2JqaTBJcFpwSDF5QjJLSXVIeXZ6QTRYM0tlc3oz?=
 =?utf-8?B?K293cG80UEVUTHNiZlJZNDdXRmRpdUZRMmVzRUNMaGpqRlBBLzN3YVk4dEhx?=
 =?utf-8?B?Zjk0K2lrOS8vTUtNMnFhRG9DQnhleUUzM3Q5S1VTUTB4akdUR21ET1pJdW8r?=
 =?utf-8?B?TTRxU29BNkNhQUZodVdMVEhUeUhRcGFaRTU1M1V6Q3RJV1Q2dko4NDZQMjl3?=
 =?utf-8?B?NXZQT2RwYlA3aGYvQjhRRDA3V0FvdXpKblRhem5mRDVRRzlZSURUREhKclEx?=
 =?utf-8?B?WkN6OVNpQStPclhEa1ZYOEFaRHh2SUlXWml4YzU3YUg1WGtGcktERjlrT0c5?=
 =?utf-8?B?N1VGdSszMFdSd1k4VlNyd2RyQmFYRHhRS2kydWlTZ0NaRnZxcVRaWmxsZm4y?=
 =?utf-8?B?VDJTMTI3bFd5b0hDWXJKd2tFRnA3eC9zK05RcW5zbDRnSHM0NHIzb21oSm5o?=
 =?utf-8?B?aVREblM4NWZNRmtTd1ViU25oRW9qdjdLdFpJT1M0aFN2SmF6MXZOU05yVDdk?=
 =?utf-8?B?bXJCNWxlSjArRVNPdUtpam9LZHRmZm9CQVV5SVNBaUxsWS8rWXNQVTRxUno5?=
 =?utf-8?B?enF4aytEd0d6YnNGU0FsMXBoUU8ydVUzK0xlU2x2amMvakhSczkyMDNGWEtq?=
 =?utf-8?B?RDREVC8zQlBqZTFETWRad25oVFJaMWdnWGhtUlVGMS9hU0JJNXlOQkhkaDho?=
 =?utf-8?B?OWdsQVFHZ21EN1FnODRyNTNWNS9EUFQyNTl5eWVXYkJiM25XZ0o3ZVV3cVhv?=
 =?utf-8?B?dEJWMWZiL1NBZ0swbDV2TWVDcCtzb2dVNW9EYmhvL1YxaDNueTBTR1hjYVZB?=
 =?utf-8?B?NUIrdFQ3L2grWjgxVHpWLytxWE1jaURvcTY0UG1PSW9zNml0TG0xSkJRNk5G?=
 =?utf-8?B?VnVBRUtWNFp3Ly9iMGpJNzArZFo5ZUVzUVVzT1pKSStaYlVORG9JNzE1Nmh2?=
 =?utf-8?B?NDVlYzNzNU94SWVjQWZuSVd3ZFRVb250RHR5eDl2U1F3cXVxWFZURkVZOEF5?=
 =?utf-8?B?a21XNzMzZnpEM1BIcWtGZ1djOEpaeS94blBKSDVvQXNRdStBc3YrcEtuK2I0?=
 =?utf-8?B?ZHNDblVscWgvM2Y2b21keEU4YkFsS01pWXpOa0RvRUk1bm9hWkF6dmhpZHo5?=
 =?utf-8?B?a3hJdkM2TDN6K2ljeWg5eTJpc2QzeGR6VGJpSmFrRkpNcG5VT3U3enA4ZWZE?=
 =?utf-8?B?a0RwNVoxL1FIeDNNK0xjK1BXTlpLUDZRVTBaRjU1cUhkTll5SnRnOTBjcUJC?=
 =?utf-8?B?dUNFYmZlOWtNTkxCeXBoa2FhSkdFclJMZDhNcVFRY0wycDk0ZVV1cWpya0s5?=
 =?utf-8?B?WmtQa3lRcDVzRVBRK3V5STBIa1BjVGgwVVdxVXNqWkRXcTVUSVpQdUpWLzBG?=
 =?utf-8?B?NDBtdWxHMTI2S1RZUmlDZ3NZSlE0aFlCQ2tiQkxuSXkzZmg0d0xrcFBxWWRl?=
 =?utf-8?B?bXl0REowQTE4ci9JcGtaU0JnekQzVUNhemQ4TnQxNTVzampyUUVieUR3OHl0?=
 =?utf-8?B?aW1Pbysrc0tpeHVFaDRRY3ZYZmFUOGpBWXZFbU9uVFpsN1o0Uzdrc0dyc1Nm?=
 =?utf-8?B?SUlJRXUyQmJlNVFtbUxOT0dJK2RJSVBVbDRrZTJhZE9Sd1Z0aHpHMHd2SzdU?=
 =?utf-8?B?Rkt5OWlqaDJOblA2SWdVdTYydVFlUE1xR0NRWloyMGwrczNnMTJCQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 896aca50-2bcb-4b44-4092-08df57615803
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:32:51.1032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x/xLvuAkW1BO6zEEzjxFQN5IL/edXOc/KEKiFzpQe/Z2vm10GYoUymr8il5fU97pIDdvcQ6qlqtxPoAos5G3Lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

Currently the sg_table is used by dma-buf exporters to describe the
range of physical addresses to map to the DMA API. This is then passed
directly back to importers.

This is problematic for a number of reasons. It exposes exporter side
information to importers and doesn't have the capability to describe
memory that isn't backed by struct page which is what MMIO such as PCI
BAR needs.

Add dma-shared-buf as a library of mapping helpers for exporters to
call. An exporter passes the physical ranges of its memory to the helper
for the type of mapping the importer wants. The helper maps the ranges
and returns a struct dma_shared_buf holding the result, which is opaque
to both exporters and importers. The exporter returns that for the
importer and frees it with dma_shared_buf_unmap() once the importer is
done. The mapping types are separate bits so that an importer can pass a
mask of the ones it accepts.

System memory and MMIO are separate types so that an importer can
explicitly opt in to supporting MMIO. The first two types are lists of
DMA addresses for the importing device. dma_shared_buf_map_dma_list()
maps system memory and dma_shared_buf_map_p2p_dma_list() maps PCI MMIO
using the PCI peer-to-peer core, and the importer reads either as a
struct dma_addr_list with dma_shared_buf_dma_list().

This allows dma-buf exporters to use common logic to create mappings
instead of open-coding them which is hard to get right, especially for
P2P cases with complex routing and IOMMU requirements.

The exporter remains the one doing the mapping and owns the result, so
it decides what types it supports for each importer. However the
definition of the shared dma-shared-buf object is private to prevent
exporters accessing private importer context and vice-versa.

Signed-off-by: Alistair Popple <apopple@nvidia.com>

---

This is supposed to be used as a library for dma-buf exporters/importers
so could be moved. I don't love the name so happy for suggestions or
alternatives.
---
 MAINTAINERS                      |  11 ++
 drivers/dma-buf/Makefile         |   3 +-
 drivers/dma-buf/dma-shared-buf.c | 338 +++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   |  85 ++++++++++
 4 files changed, 436 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..51f98d9a2992 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7954,6 +7954,17 @@ F:	include/linux/dma-heap.h
 F:	include/uapi/linux/dma-heap.h
 F:	tools/testing/selftests/dmabuf-heaps/
 
+DMA-BUF SHARED BUFFER HELPERS
+M:	Alistair Popple <apopple@nvidia.com>
+L:	dri-devel@lists.freedesktop.org
+L:	linux-media@vger.kernel.org
+L:	linaro-mm-sig@lists.linaro.org (moderated for non-subscribers)
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	drivers/dma-buf/dma-shared-buf-priv.h
+F:	drivers/dma-buf/dma-shared-buf.c
+F:	include/linux/dma-shared-buf.h
+
 DMC FREQUENCY DRIVER FOR SAMSUNG EXYNOS5422
 M:	Lukasz Luba <lukasz.luba@arm.com>
 L:	linux-pm@vger.kernel.org
diff --git a/drivers/dma-buf/Makefile b/drivers/dma-buf/Makefile
index 523731b0f83e..ea24bd1bd75c 100644
--- a/drivers/dma-buf/Makefile
+++ b/drivers/dma-buf/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-y := dma-buf.o dma-fence.o dma-fence-array.o dma-fence-chain.o \
-	 dma-fence-unwrap.o dma-resv.o dma-buf-mapping.o dma-buf-io.o
+	 dma-fence-unwrap.o dma-resv.o dma-buf-mapping.o dma-buf-io.o \
+	 dma-shared-buf.o
 obj-$(CONFIG_DMABUF_HEAPS)	+= dma-heap.o
 obj-$(CONFIG_DMABUF_HEAPS)	+= heaps/
 obj-$(CONFIG_SYNC_FILE)		+= sync_file.o
diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
new file mode 100644
index 000000000000..e89c724753eb
--- /dev/null
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -0,0 +1,338 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Helpers for exporters to map a buffer described as a list of physical
+ * ranges, and for importers to access the result.
+ */
+#include <linux/dma-shared-buf.h>
+#include <linux/export.h>
+#include <linux/overflow.h>
+#include <linux/pci-p2pdma.h>
+#include <linux/slab.h>
+
+/**
+ * struct dma_shared_buf - A buffer mapped for an importer
+ * @type: What type the buffer was mapped as
+ * @dev: The importing device
+ * @dir: Direction of the DMA transfer
+ * @addrs: The DMA addresses the memory was mapped to, used by the DMA list
+ *         types
+ *
+ * Represents a mapping for use with the dma-shared-buf API. Allocated by an
+ * exporter when a mapping is created for a specific @type and freed by the
+ * exporter when the mapping is destroyed. Generally allocated from the map()
+ * callback and returned to the importer to obtain the mapping results using
+ * the @type helper.
+ *
+ * Defined here to keep its contents private to the dma-shared-buf API.
+ */
+struct dma_shared_buf {
+	enum dma_shared_buf_type type;
+	struct device *dev;
+	enum dma_data_direction dir;
+	struct dma_addr_list *addrs;
+};
+
+/**
+ * dma_shared_buf_type - The type a mapping was mapped as
+ * @shared_buf: The mapping
+ *
+ * Used by importers to determine what type the exporter mapped and therefore
+ * which helper to access the result with.
+ *
+ * Returns: the type.
+ */
+enum dma_shared_buf_type
+dma_shared_buf_type(const struct dma_shared_buf *shared_buf)
+{
+	return shared_buf->type;
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_type, "DMA_BUF");
+
+/*
+ * Used to allocate and initialise a shared buffer with importing device
+ * fields.
+ */
+static struct dma_shared_buf *
+dma_shared_buf_alloc(enum dma_shared_buf_type type, struct device *dev,
+		     enum dma_data_direction dir)
+{
+	struct dma_shared_buf *shared_buf;
+
+	shared_buf = kzalloc_obj(*shared_buf);
+	if (!shared_buf)
+		return ERR_PTR(-ENOMEM);
+
+	shared_buf->type = type;
+	shared_buf->dev = dev;
+	shared_buf->dir = dir;
+	return shared_buf;
+}
+
+/* The total length of @ranges */
+static int phys_vec_size(const struct phys_vec *ranges, size_t nr_ranges,
+			 size_t *size)
+{
+	size_t i;
+
+	*size = 0;
+	for (i = 0; i < nr_ranges; i++)
+		if (check_add_overflow(*size, ranges[i].len, size))
+			return -EOVERFLOW;
+	return 0;
+}
+
+/*
+ * Map ranges for the importing device. Ranges with a p2pdma @provider go where
+ * the P2P core directs them. Mapped through the host bridge like system memory
+ * with DMA_ATTR_MMIO except for bus addresses which don't need mapping. Ranges
+ * are linked into a single IOVA when the device has one or mapped one by one
+ * otherwise.
+ */
+static int dma_shared_buf_map_addrs(struct dma_shared_buf *shared_buf,
+				    struct p2pdma_provider *provider,
+				    const struct phys_vec *ranges,
+				    size_t nr_ranges, unsigned long attrs)
+{
+	enum dma_data_direction dir = shared_buf->dir;
+	struct device *dev = shared_buf->dev;
+	struct dma_addr_list *addrs;
+	size_t mapped = 0;
+	size_t size;
+	size_t i;
+	int ret;
+
+	if (WARN_ON(!nr_ranges || nr_ranges > UINT_MAX))
+		return -EINVAL;
+
+	ret = phys_vec_size(ranges, nr_ranges, &size);
+	if (ret)
+		return ret;
+
+	addrs = kvzalloc(struct_size(addrs, ranges, nr_ranges), GFP_KERNEL);
+	if (!addrs)
+		return -ENOMEM;
+	addrs->size = size;
+	addrs->nr_ranges = nr_ranges;
+	addrs->attrs = attrs;
+
+	if (provider) {
+		switch (pci_p2pdma_map_type(provider, dev)) {
+		case PCI_P2PDMA_MAP_BUS_ADDR:
+			for (i = 0; i < nr_ranges; i++) {
+				addrs->ranges[i].addr =
+					pci_p2pdma_bus_addr_map(provider,
+								ranges[i].paddr);
+				addrs->ranges[i].len = ranges[i].len;
+			}
+			addrs->bus_addr = true;
+			goto out;
+		case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
+			addrs->attrs |= DMA_ATTR_MMIO;
+			break;
+		default:
+			ret = -EINVAL;
+			goto err_free;
+		}
+	}
+
+	if (dma_iova_try_alloc(dev, &addrs->state, 0, size)) {
+		for (i = 0; i < nr_ranges; i++) {
+			ret = dma_iova_link(dev, &addrs->state,
+					    ranges[i].paddr, mapped,
+					    ranges[i].len, dir, addrs->attrs);
+			if (ret)
+				goto err_iova;
+			mapped += ranges[i].len;
+		}
+		ret = dma_iova_sync(dev, &addrs->state, 0, mapped);
+		if (ret)
+			goto err_iova;
+		addrs->ranges[0].addr = addrs->state.addr;
+		addrs->ranges[0].len = mapped;
+		addrs->nr_ranges = 1;
+		goto out;
+	}
+
+	for (i = 0; i < nr_ranges; i++) {
+		dma_addr_t addr = dma_map_phys(dev, ranges[i].paddr,
+					       ranges[i].len, dir,
+					       addrs->attrs);
+
+		ret = dma_mapping_error(dev, addr);
+		if (ret)
+			goto err_unmap;
+		addrs->ranges[i].addr = addr;
+		addrs->ranges[i].len = ranges[i].len;
+	}
+out:
+	shared_buf->addrs = addrs;
+	return 0;
+
+err_unmap:
+	while (i--)
+		dma_unmap_phys(dev, addrs->ranges[i].addr, addrs->ranges[i].len,
+			       dir, addrs->attrs);
+	goto err_free;
+err_iova:
+	dma_iova_destroy(dev, &addrs->state, mapped, dir, addrs->attrs);
+err_free:
+	kvfree(addrs);
+	return ret;
+}
+
+static void dma_shared_buf_unmap_addrs(struct dma_shared_buf *shared_buf,
+				       bool skip_cpu_sync)
+{
+	enum dma_data_direction dir = shared_buf->dir;
+	struct dma_addr_list *addrs = shared_buf->addrs;
+	struct device *dev = shared_buf->dev;
+	unsigned long attrs = addrs->attrs;
+	unsigned int i;
+
+	if (skip_cpu_sync)
+		attrs |= DMA_ATTR_SKIP_CPU_SYNC;
+	else
+		attrs &= ~DMA_ATTR_SKIP_CPU_SYNC;
+
+	if (addrs->bus_addr) {
+		; /* Bus addresses don't need unmapping */
+	} else if (dma_use_iova(&addrs->state)) {
+		dma_iova_destroy(dev, &addrs->state, addrs->size, dir, attrs);
+	} else {
+		for (i = 0; i < addrs->nr_ranges; i++)
+			dma_unmap_phys(dev, addrs->ranges[i].addr,
+				       addrs->ranges[i].len, dir, attrs);
+	}
+	kvfree(addrs);
+	shared_buf->addrs = NULL;
+}
+
+/* Allocate a mapping of @type holding the DMA addresses of @ranges */
+static struct dma_shared_buf *
+dma_shared_buf_map_list(enum dma_shared_buf_type type, struct device *dev,
+			enum dma_data_direction dir,
+			struct p2pdma_provider *provider,
+			const struct phys_vec *ranges, size_t nr_ranges,
+			unsigned long attrs)
+{
+	struct dma_shared_buf *shared_buf;
+	int ret;
+
+	shared_buf = dma_shared_buf_alloc(type, dev, dir);
+	if (IS_ERR(shared_buf))
+		return shared_buf;
+
+	ret = dma_shared_buf_map_addrs(shared_buf, provider, ranges, nr_ranges,
+				       attrs);
+	if (ret) {
+		kfree(shared_buf);
+		return ERR_PTR(ret);
+	}
+	return shared_buf;
+}
+
+/**
+ * dma_shared_buf_map_dma_list - Map system memory to a list of DMA addresses
+ * @dev: The importing device
+ * @dir: Direction of the DMA transfer
+ * @ranges: The physical ranges of the memory, in order
+ * @nr_ranges: Number of entries in @ranges
+ * @attrs: DMA attributes to map with, eg. DMA_ATTR_SKIP_CPU_SYNC when the
+ *         exporter looks after CPU cache synchronisation itself
+ *
+ * Called by an exporter to allocate and map the dma-shared-buf to the provided
+ * ranges when the importer accepts a DMA_SHARED_BUF_DMA_LIST. Freed by the
+ * exporter with dma_shared_buf_unmap(). The importer reads the DMA addresses
+ * to program into hardware from the mapping with dma_shared_buf_dma_list().
+ *
+ * Only for system memory. Buffers exported as PCI MMIO use one of the P2P
+ * types instead if the importer accepts one.
+ *
+ * Returns: the mapping to return to an importer or an ERR_PTR on error.
+ */
+struct dma_shared_buf *
+dma_shared_buf_map_dma_list(struct device *dev, enum dma_data_direction dir,
+			    const struct phys_vec *ranges, size_t nr_ranges,
+			    unsigned long attrs)
+{
+	return dma_shared_buf_map_list(DMA_SHARED_BUF_DMA_LIST, dev, dir, NULL,
+				       ranges, nr_ranges, attrs);
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_dma_list, "DMA_BUF");
+
+/**
+ * dma_shared_buf_map_p2p_dma_list - Map PCI MMIO to a list of DMA addresses
+ * @dev: The importing device
+ * @dir: Direction of the DMA transfer
+ * @provider: The p2pdma provider of all of @ranges
+ * @ranges: The physical ranges of the MMIO, in order
+ * @nr_ranges: Number of entries in @ranges
+ *
+ * The P2P version of a DMA_SHARED_BUF_DMA_LIST. Exporters call this when the
+ * importer can accept a DMA_SHARED_BUF_P2P_DMA_LIST type for peer to peer DMA.
+ * The PCI P2P core decides based on @provider and importing @dev whether to
+ * route via host bridge or directly.
+ *
+ * Only for MMIO. An exporter buffer in system memory must map via one of the
+ * system memory types.
+ *
+ * Returns: the mapping to return to an importer or an ERR_PTR on error.
+ */
+struct dma_shared_buf *
+dma_shared_buf_map_p2p_dma_list(struct device *dev, enum dma_data_direction dir,
+				struct p2pdma_provider *provider,
+				const struct phys_vec *ranges, size_t nr_ranges)
+{
+	if (WARN_ON(!provider))
+		return ERR_PTR(-EINVAL);
+
+	return dma_shared_buf_map_list(DMA_SHARED_BUF_P2P_DMA_LIST, dev, dir,
+				       provider, ranges, nr_ranges, 0);
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_map_p2p_dma_list, "DMA_BUF");
+
+/**
+ * dma_shared_buf_unmap - Unmap and free a mapping
+ * @shared_buf: The mapping to unmap
+ * @skip_cpu_sync: True to unmap with DMA_ATTR_SKIP_CPU_SYNC, false to have the
+ *                 DMA API synchronise the CPU caches or bounce buffers
+ *
+ * Called by an exporter from its unmap() callback to unmap and free a mapping
+ * returned by one of the dma_shared_buf_map helpers. Only affects the DMA list
+ * and sg_table types. Exporters which map with DMA_ATTR_SKIP_CPU_SYNC and
+ * synchronise with begin_cpu_access() and end_cpu_access() instead should pass
+ * true.
+ */
+void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf, bool skip_cpu_sync)
+{
+	switch (shared_buf->type) {
+	case DMA_SHARED_BUF_DMA_LIST:
+	case DMA_SHARED_BUF_P2P_DMA_LIST:
+		dma_shared_buf_unmap_addrs(shared_buf, skip_cpu_sync);
+		break;
+	}
+	kfree(shared_buf);
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_unmap, "DMA_BUF");
+
+/**
+ * dma_shared_buf_dma_list - Get the DMA address list of a mapping
+ * @shared_buf: A DMA_SHARED_BUF_DMA_LIST or DMA_SHARED_BUF_P2P_DMA_LIST
+ *              mapping returned by dma_buf_map_shared_buf()
+ *
+ * Used by importers to obtain the DMA addresses to program into hardware. The
+ * addresses are in the DMA address space of the importing device and are
+ * valid until @shared_buf is unmapped.
+ *
+ * Returns: the list of DMA addresses.
+ */
+const struct dma_addr_list *
+dma_shared_buf_dma_list(const struct dma_shared_buf *shared_buf)
+{
+	if (WARN_ON(shared_buf->type != DMA_SHARED_BUF_DMA_LIST &&
+		    shared_buf->type != DMA_SHARED_BUF_P2P_DMA_LIST))
+		return NULL;
+
+	return shared_buf->addrs;
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_dma_list, "DMA_BUF");
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
new file mode 100644
index 000000000000..69ed6d09ee4e
--- /dev/null
+++ b/include/linux/dma-shared-buf.h
@@ -0,0 +1,85 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Helpers for exporters to map a buffer described as a list of physical
+ * ranges, and for importers to access the result.
+ */
+#ifndef _LINUX_DMA_SHARED_BUF_H
+#define _LINUX_DMA_SHARED_BUF_H
+
+#include <linux/bits.h>
+#include <linux/dma-mapping.h>
+#include <linux/types.h>
+
+struct device;
+struct dma_shared_buf;
+struct p2pdma_provider;
+
+/**
+ * struct dma_addr_list - A list of DMA address ranges for a device
+ * @size: Sum of the range lengths
+ * @nr_ranges: Number of entries in @ranges
+ * @bus_addr: True when @ranges are PCI bus addresses
+ * @state: IOVA state, used when the ranges were linked into a single IOVA
+ * @attrs: The DMA attributes the list was mapped with
+ * @ranges: The DMA addresses of the buffer, in order
+ *
+ * Represents a buffer mapped for an importing device. Created by
+ * dma_shared_buf_map_dma_list() and dma_shared_buf_map_p2p_dma_list() and
+ * obtained by importers with dma_shared_buf_dma_list(). Importers only use
+ * @size, @nr_ranges and @ranges. The other fields are private to the
+ * dma-shared-buf API.
+ */
+struct dma_addr_list {
+	size_t size;
+	unsigned int nr_ranges;
+	bool bus_addr;
+	struct dma_iova_state state;
+	unsigned long attrs;
+	struct dma_vec ranges[] __counted_by(nr_ranges);
+};
+
+/**
+ * enum dma_shared_buf_type - The types a buffer can be mapped as
+ * @DMA_SHARED_BUF_DMA_LIST: System memory mapped as a struct dma_addr_list
+ *                            for the importing device. Mapped by exporters
+ *                            with dma_shared_buf_map_dma_list() and accessed
+ *                            by importers with dma_shared_buf_dma_list().
+ * @DMA_SHARED_BUF_P2P_DMA_LIST: The P2P version of DMA_SHARED_BUF_DMA_LIST
+ *                                for PCI MMIO. Mapped by exporters with
+ *                                dma_shared_buf_map_p2p_dma_list() and
+ *                                accessed by importers with
+ *                                dma_shared_buf_dma_list().
+ *
+ * Each type is a separate bit so importers can pass a mask of the types they
+ * accept to dma_buf_map_shared_buf(). The exporter maps one of the accepted
+ * types in its map() callback, or fails if it can't map any of them, and the
+ * importer determines which type was mapped with dma_shared_buf_type().
+ *
+ * A buffer is either system memory or PCI MMIO when it is mapped, so an
+ * importer able to handle both must accept both a system memory type and its
+ * P2P version.
+ */
+enum dma_shared_buf_type {
+	DMA_SHARED_BUF_DMA_LIST		= BIT(0),
+	DMA_SHARED_BUF_P2P_DMA_LIST	= BIT(2),
+};
+
+/* Helpers for exporters to map a buffer from their map() callback */
+struct dma_shared_buf *
+dma_shared_buf_map_dma_list(struct device *dev, enum dma_data_direction dir,
+			    const struct phys_vec *ranges, size_t nr_ranges,
+			    unsigned long attrs);
+struct dma_shared_buf *
+dma_shared_buf_map_p2p_dma_list(struct device *dev, enum dma_data_direction dir,
+				struct p2pdma_provider *provider,
+				const struct phys_vec *ranges, size_t nr_ranges);
+void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf,
+			  bool skip_cpu_sync);
+
+/* Helpers for importers to access what dma_buf_map_shared_buf() returned */
+enum dma_shared_buf_type
+dma_shared_buf_type(const struct dma_shared_buf *shared_buf);
+const struct dma_addr_list *
+dma_shared_buf_dma_list(const struct dma_shared_buf *shared_buf);
+
+#endif /* _LINUX_DMA_SHARED_BUF_H */

-- 
2.54.0

