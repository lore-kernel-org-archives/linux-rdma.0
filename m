Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978042;
	b=zqGwOa/SASpvK6quXmPyo+5M3/p5jrLMLm1x3C4tdIeQ1CXrFELVTjfV0RsR97uUQfsc
	 7VXS8IOJNV3TjP+Iopw9pkjb3dEV8GWWaxBDNrIBJVdoR39a3xEnddS8nOMzmRIz88d5W
	 djKw+WgKPh0n+0iGU6wRuJ6ZH7h6p/Uletzw/VNqUK6qsmVZ7PXkEvf7B5u6KgWbaibcc
	 BMTRxARnzulunOssNMQOI8ZdNFdbpm+uSOFSRbppuWl5cByn/WRvlYS/S01gLWMZvEXtR
	 GAVMAcskjH2pgY+BWjJURyf6V5tTubTWLYXiF88uQWIfOuVDHFiIaSERFiA+7nzkB9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978042;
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
	bh=5qDZ0eaciSGzDLDQCiXrhFtNIK0wbsFn7whxengTekk=;
	b=bwm8UYqnLNYp4uvh7CZD760BpKBEFN82e2hbZt3YcVvMwvbaTcenr1qbCmQu0q7BKHAU
	 BSbjUVnzmh18bd7Sy1ReLDv+NT5/8HlHI7oBwGfjV8R/h6HjDjG81iX5sQjoZyN8Z7t4W
	 +c214xUji+LPIFrjGQJGpJwmza68F+fOuUgIMHn1jhcJrR3BZmgGYTsyIIeGDiG0dOnAm
	 NXBxmQX1o23GCx4rDRjpaynH/P1xZwe0uIaI77T66bPL7F5quwoFq652h+JNmR8ZVJEZG
	 ssMGqafeNm4kCXrLlT5RfCkhoGlBriuNZl0z5FFuWD479UhsZ4uTYLlBIEChxtbftow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l+Jb1MMc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010028.outbound.protection.outlook.com [52.101.46.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4704B606A6B5;
	Fri, 11 Dec 2026 08:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4704B606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=l+Jb1MMc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZchUt63RMv1mfR3dO1RGHg5lGqQZK61L2nhoD98WH56LZ8jr9U7P1Bt62pVKbbXInPGz997neg1mOUQhw9PSXwTz5HvvCh+hUHwZ7savHdgsN6Wc9fn9Had6RZK/qy0A9E8/V2qOF9oufUP8+aSbq8R5y1yQGoFCpy0Y0jx4qkbwde9xcbTctM5sqKAAF2uKWGR/AWf8H7+4ybqCgLyBsDH5moSpHokxzNvY57JmJP0CFAipGm/yrJgL89cN4oluS/OZOWdmTwFLsMhJY6VIZlXO1035GvmrEon90e88PGILZWfOEVF0SRn8cWKP5NTPDfKPDs+fcxssEYMsJo+zPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5qDZ0eaciSGzDLDQCiXrhFtNIK0wbsFn7whxengTekk=;
 b=d1EkDjyuU3SguEUqrou28SKQ+01AiACc5pMYzJht48SS+0VCYNMjSypF5Ap5V4MTtxxVSEnxDfB76BwAiBA7USki4DxVLZOB2tOlMFvDQD8kqdfSMGsUxus4YmB2TAEhex4DCpg8THdRImgYpeDb8yUkVGh4hE+9cH5D0V2DzdYX5o6KaGHfWn3UkLL/eKsUY0GvoSgCV4tWCVpQVKn5QZE9Aqwxv4Xf2ZPTkKLQctEctvxuigaLdApo4Zc8gLnQqh+k20YnqK5I5DAnhrB6KHek4MzKLfoUt8AZWLp43glwTeI7u1uTJ8Hhr3mY7NuJX8nlV4ePlHcNyPZp9LeIWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5qDZ0eaciSGzDLDQCiXrhFtNIK0wbsFn7whxengTekk=;
 b=l+Jb1MMc2fxu003b1YHPWJFSy0q8b+CL8q+hFl2KfeKf+mYyPRGlysaEjpBZ53q3PmpqckK4ixQCNGp04EnCx0R2uH/LicHcozBfCg2RfN26BiUwwI8wnIBlkRXIX1KtmqoEvqgLt/rC27jGxW0cU/xVy08rca1gfw3r2XcVHRUbQN0N6pfshwVb2wgJS4c+VHskLxh4rU1SQlme+z5vPiFsOLdTDPHQ2kjbOj2MZ1QOJ9RZ/3QsDWXPHDkWRSk/JrrVxP/HILbUWEjM3QVEJHtiN9WBrv8QziYSeTe5cVwz1d9GH3lKRJGL62+sx3XL0nXWVpRPwemzIANipl7IxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:33:49 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:49 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:10 +1100
Subject: [PATCH 14/17] iommufd: Map DMA-bufs with dma_buf_map_shared_buf()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-14-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=20731;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=ABTm0bLFV5FO/glT5aB4sGkys9VKXKCucV2a6rzpGyQ=;
 b=tlchEIqPSRwUo17ft097XeNixpauyKGbSavraqmCa67StLC1xOjhIZnTmMq2V+cLRCjfyyo67
 hkA/IbG9AfWCyev/cDMGIvdCiLYiYUd9QyNb1GG0pjVzg6aTQqtTEDH
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5PR01CA0022.ausprd01.prod.outlook.com
 (2603:10c6:10:1f9::14) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7e2838a4-e7c0-41d4-53ee-08df57617a8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|5023799004|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Uxwn62DFQ2yzn7Lta2YgTdvBLuCuMD7qe7WI6ZwXBbXdD5w4KTeTgUYISbHWK8j7zJlw3WxMm7o0lqT/cBevxb5mfziWQDzkBC5I0dHtFzx21iDCY63/FGPTes2oeHLWEynqL58LYQzgXYGOPgq5Jcc2rMzdSwXYkxcOF9+utSslwKde5fdd+faM+8yOYmM3QMz01WJ7uJ3vUFeGHaFxtBv9fsoocgWsoo9Edmi/caYdKuqwxQSzzkCJe7rfJ/eIBB/qlA7zzAbdBeZq+Jzvt9RMBaVib6Ho9M+rV/fReWRJwRYJM2Gk3JgeVfEDQK3gxDorDuUkKq671Vw5nXpNQNIfNu5Efb7E8uWIMHZU85qQ4/Z6Cr2n/KdMecIvABMRUe/Bn+VsDns82jvBLl3MwHBvh+/N6EZiX0LN/q9j5ePA4q48AH4Aa1JkFSFp2e/fcjWkarAKzdzKrG5GQO3QbVCMcJIWG6Ofe9X40x0j2bRBucaabR3bO3NnKeEuE2v2UvLfNLgPyfIAu0H3qfeTxp4sdJKwaX7wnV3tT8zu69Y3cnxB2MfahsoEVQLsSci1Hj/HGt5U1vi/CylqMfp7XlBq17peezGOhu1kua2/qDeF7czjzVctH7699p6Sg80YPNKvXS016jy2BwtBauBa3++dejNRvGtxfDx4NCYT+0fyES7XvLH85E9LY14Tu5GavGH4bBFCCu5boZVdW9GBOg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dnowTURXUyttOStiUWtEU2c3ejJjZ2FndDNXQmtSZTZDY004OUxSK1M5d0hZ?=
 =?utf-8?B?MFFxclhSZ09BZUtsZWU2Q3cvQlNYYitSMmJEVXRXclo0anRESXBiN3h5WVJy?=
 =?utf-8?B?VjBaU25GNGJkQVJNYmVjQzU2MGVGUis2SkVvNHVXNkc2U0NBSWpmNUtPbFJU?=
 =?utf-8?B?Z01FdWdXbG05YkcwbXpLcG9vZFZEbzNmeFJySjg3UG5JbGh3YU84NUwyRU5K?=
 =?utf-8?B?azgwTWFYc3pkWEpia21CTVJLT3lNVDBKMFVDT3FGYWk5b3BzeWc3MzZpMGps?=
 =?utf-8?B?RUVhM2FNZURRVUt1Y1RXa0U2R3M0RHU0enpQSUU0cUdTMi9keHlDU1g4RDVZ?=
 =?utf-8?B?cWozYjAvUGhpSlFIclZqcExobHh6eWZKckx3bXdXUk5Zcy80WkEzdDlsRHNv?=
 =?utf-8?B?dmhxVG1nQ1FMc1JrdDZZa0VIWXlZdHdxTlhJWEpLbzBjNWhLZ05nLzNEQmRU?=
 =?utf-8?B?WFNGNnhnTnBKYmlqbWRDY1VtMTRodzZOOVNuWFJmVWJQRzRCMDJlVnhDWGZ0?=
 =?utf-8?B?REN4WVRacFNKay9rZlhGWXhmZnN0TTUwVlZ4ZTEvOFJobDUvYlZBNitFS2or?=
 =?utf-8?B?TUYvUjJJQjJLOExjV29aMzF3dTNURWE1UGlwMUN3bDVmSDV5aXB4Mk9nOTNo?=
 =?utf-8?B?a1BETGQ1b3pMcGtpWTdzVXBjcERBZzM5NENsT3Vsbi9Qb1dzcTlPVUNCQjZv?=
 =?utf-8?B?T0tmdC9uUFN6TnA5WWhxT2cvVXVDQUJHVGlzaGhFeTh5LzVCT2FNMS9GYkxk?=
 =?utf-8?B?cnZYS0pHUVF6ZDFCRDJPU0FJSFpNQmVHbzYrcDNtYzNFTXRENnR4UlZRYzM2?=
 =?utf-8?B?aUlPdGZTM2xicUVSamRrQzdHT1RtWlFPY2xUbk0razl3Wm1wWTFqTkl3enRV?=
 =?utf-8?B?UEdQc2NKdENzYmE0SDJPQlRJQXExcExDOWx0K3BwV2hYUjJoV2xsUm5nSXVm?=
 =?utf-8?B?VWVSY3N3ZzY1Mks0eExxNUNTN0YyNFRLZXMzYkVqdXBTYVpmRGNTK2xTMzBx?=
 =?utf-8?B?V3ZyM1hrWXVYZ2Z1eXNDa1Q2cGdyaHJtNm1ranExVWNYOXNnSHEzSSt2eldV?=
 =?utf-8?B?Q2RjMnlQT2ZhSzM5WXZLM3VXVzJxYXVvUU1lYmJmVlFZOTUzWUNwUXN5SFJL?=
 =?utf-8?B?Q094Zm51djZzV0w3cm5ESUY0bDdTK3RWUmRTck5rOHhnankveldtNkpzT3di?=
 =?utf-8?B?VFpxZDg3TytSY052Y1pFcVhQZUZzNkRYdGRuQzBYSVptdy9xcmV3dlNiZ0I0?=
 =?utf-8?B?c1RncC8xQmFuRnQySHFPVVVWRFZtdXhVZXlYSnd6c0p6WllkdjFmSjB4dlJT?=
 =?utf-8?B?R2NDZVlGblNQb2FsdTFZT3o2UlNtZTlUaE5yYkxyWEZ1NHdMMGMzMzM4bmtU?=
 =?utf-8?B?eUZZRjV6TVRKQUphT1llNUgwbzRteHJWOU8zU0Z4Njlnb2I3enhDYXRpeGlO?=
 =?utf-8?B?UGIzZTEycXVuWlRwNkc5ZnBoTTlZZFFGOEJTdkl5VXVFWWdMbHdhNkYrbnVG?=
 =?utf-8?B?UXdPZUhoQmNjbnREYW5qYlVVaFNMTFpiUGxKd3JpMUhDWnhZakpIWEZmU09Q?=
 =?utf-8?B?dW1kdEFZNDZ0Smg0eWE1TlV5MGFlYlFHNGF4eGtZd1pIZE1JVmxRamxmdHRq?=
 =?utf-8?B?ZTBGK3M5K0JweThJZmRSWjdVSVdkOEFtcVcvQ2g1VTc5WWRxMkZLcTN6enVi?=
 =?utf-8?B?N0sxUS9XeEdMSm9HdmRnQXlRajZEdXVGdk9KaDFsUW5NU3dkQnAvaGFYS29u?=
 =?utf-8?B?Yk1EaVhJblFLbVRmRFFBR2NGYTF2UEE4N1U5YnBrZS9xU2pDUlJDa0dPZGJO?=
 =?utf-8?B?ZEEyWlgrOVdqMmRDRVYyQjJWMm5iNjhJdzNQeVZDQ1AxVnhOb3FBOTd0b3pE?=
 =?utf-8?B?Z3RzZUs5TTZBMFVQanNkMjRSSG1uRDc2bExPaG93MlpZUE54b00xSC9BVm51?=
 =?utf-8?B?UzZYeXNiM3VJeDl3Z3gvVEEwM1ExQktnalpGMzRIYXA3U1pEbjAwWXNnb2M1?=
 =?utf-8?B?YjFkcVBFWUVGWHdvNksySGJkQ2lpTUpaaUl1bWxFREtXQVdnUklkcS9lZmE2?=
 =?utf-8?B?YjlZcytPQ0xieXVjd0hxbUR1T3hhWWUyQ3lvOGJoREl6UTUxeCt3dlNTQ3Yv?=
 =?utf-8?B?dHo3TTZpVkRKL2N1b2pncWhQVHZvb3FueG1qSXRnR3JnK3lYMmc3QnVpT0Jp?=
 =?utf-8?B?dFNpKzhJLzlHanVpa0dFRXV0S0xzQmFlVEN0TEFBOWd2Qkt5TDI4eVVheVhy?=
 =?utf-8?B?Z1FwQlZ4Y1IzaXpGR25mUDEzaDNEVnN3SklvUi9wZnhUTTJXZzNhTUJBRlZU?=
 =?utf-8?B?cUd4U3NwVlY2WnN4R1ZGd3ZRSUNRTlBYS01CblkxbHRuRlZkOHpFZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e2838a4-e7c0-41d4-53ee-08df57617a8f
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:49.0795
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bq79tk4+1xaZtU1VTeyrZlznrszg1q4kVrSJ3/1buBt5oOabdk4v4xQG96/ASlDqUkYGxt9eFJGGCDC9Jl3tsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

iommufd gets the address of a DMA-buf's memory through a private
interface with vfio-pci. However that only works for a vfio DMA-buf
with a single range, and leaves iommufd and vfio depending on each
other.

Switch iommufd to dma_buf_map_shared_buf(), the same as any other
importer, accepting only a DMA_SHARED_BUF_IOMMUFD. The exporter leaves a
copy of the buffer's physical ranges in the mapping when the buffer is
imported, which iommufd reads with dma_shared_buf_iommufd_mapping().
iommufd is the only importer able to read it, which the module
restriction on that export enforces. Only an exporter mapping with the
dma_shared_buf helpers can be mapped this way, so IOMMU_IOAS_MAP_FILE
fails for any other buffer, the same way the private vfio interface
failed for anything but a vfio DMA-buf.

iommufd already pins the attachment because it can only revoke a buffer
which moves, not map it again. However the exporter may still be moving
the buffer when the pin returns, and the DMA-buf core only waits for
that on behalf of static importers. So wait for the buffer's kernel
fences before mapping.

An IOAS maps the buffer into every domain attached to it, and domains
are attached and detached whilst the buffer stays mapped. So keep the
mapping and fill every domain from it, without calling the exporter
again. Filling a domain no longer reads addresses through the pfn
reader. Instead the ranges inside the area are mapped directly, which
also makes exporters with more than one range work. They are mapped
IOMMU_MMIO only when the exporter says the ranges are MMIO.

The mapping is given back with dma_buf_unmap_shared_buf() once the
exporter revokes the buffer and it has been removed from every domain,
or when the pages are released.

The selftest exporter only ever maps for iommufd, so its map() supports
that type of mapping and nothing else.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/iommu/iommufd/io_pagetable.h    |   9 +-
 drivers/iommu/iommufd/iommufd_private.h |   8 -
 drivers/iommu/iommufd/pages.c           | 256 ++++++++++++++++++--------------
 drivers/iommu/iommufd/selftest.c        |  63 ++++----
 4 files changed, 182 insertions(+), 154 deletions(-)

diff --git a/drivers/iommu/iommufd/io_pagetable.h b/drivers/iommu/iommufd/io_pagetable.h
index 27e3e311d395..b304505ffbaf 100644
--- a/drivers/iommu/iommufd/io_pagetable.h
+++ b/drivers/iommu/iommufd/io_pagetable.h
@@ -202,7 +202,12 @@ struct iopt_pages_dmabuf_track {
 
 struct iopt_pages_dmabuf {
 	struct dma_buf_attachment *attach;
-	struct phys_vec phys;
+	/*
+	 * The mapping holding the physical ranges used to fill domains.
+	 * Unmapped and set to NULL when the exporter calls
+	 * invalidate_mappings().
+	 */
+	struct dma_shared_buf *shared_buf;
 	/* Always PAGE_SIZE aligned */
 	unsigned long start;
 	struct list_head tracker;
@@ -259,7 +264,7 @@ static inline bool iopt_dmabuf_revoked(struct iopt_pages *pages)
 {
 	lockdep_assert_held(&pages->mutex);
 	if (iopt_is_dmabuf(pages))
-		return pages->dmabuf.phys.len == 0;
+		return !pages->dmabuf.shared_buf;
 	return false;
 }
 
diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
index eb2e85b27e42..6ffc0c22ccfc 100644
--- a/drivers/iommu/iommufd/iommufd_private.h
+++ b/drivers/iommu/iommufd/iommufd_private.h
@@ -739,8 +739,6 @@ bool iommufd_should_fail(void);
 int __init iommufd_test_init(void);
 void iommufd_test_exit(void);
 bool iommufd_selftest_is_mock_dev(struct device *dev);
-int iommufd_test_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				     struct phys_vec *phys);
 #else
 static inline void iommufd_test_syz_conv_iova_id(struct iommufd_ucmd *ucmd,
 						 unsigned int ioas_id,
@@ -762,11 +760,5 @@ static inline bool iommufd_selftest_is_mock_dev(struct device *dev)
 {
 	return false;
 }
-static inline int
-iommufd_test_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				 struct phys_vec *phys)
-{
-	return -EOPNOTSUPP;
-}
 #endif
 #endif
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index fcdbde007a9a..c449f7e7aa00 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -46,6 +46,7 @@
  * ULONG_MAX so last_index + 1 cannot overflow.
  */
 #include <linux/dma-buf.h>
+#include <linux/dma-shared-buf.h>
 #include <linux/dma-resv.h>
 #include <linux/file.h>
 #include <linux/highmem.h>
@@ -55,7 +56,6 @@
 #include <linux/overflow.h>
 #include <linux/slab.h>
 #include <linux/sched/mm.h>
-#include <linux/vfio_pci_core.h>
 
 #include "double_span.h"
 #include "io_pagetable.h"
@@ -250,6 +250,95 @@ static void iopt_area_unmap_domain_range(struct iopt_area *area,
 				   start_iova + 1);
 }
 
+/*
+ * Map the whole area into @domain using the physical ranges of the dmabuf.
+ * The caller must hold the pages mutex to prevent the ranges being revoked.
+ */
+static int iopt_area_fill_domain_dmabuf(struct iopt_area *area,
+					struct iopt_pages *pages,
+					struct iommu_domain *domain)
+{
+	const struct dma_buf_iommufd_mapping *phys =
+		dma_shared_buf_iommufd_mapping(pages->dmabuf.shared_buf);
+	unsigned long start_iova = iopt_area_iova(area);
+	unsigned long iova = start_iova;
+	size_t offset = pages->dmabuf.start +
+			iopt_area_start_byte(area, start_iova);
+	size_t size = iopt_area_length(area);
+	int iommu_prot = area->iommu_prot;
+	const struct phys_vec *vec;
+	size_t i;
+	int rc;
+
+	if (offset >= phys->size || size > phys->size - offset)
+		return -EINVAL;
+
+	if (phys->mmio) {
+		iommu_prot &= ~IOMMU_CACHE;
+		iommu_prot |= IOMMU_MMIO;
+	}
+
+	/* Seek to the range holding offset, then map up to size bytes */
+	for (i = 0, vec = phys->ranges; i < phys->nr_ranges && size;
+	     i++, vec++) {
+		size_t len;
+
+		if (offset >= vec->len) {
+			offset -= vec->len;
+			continue;
+		}
+
+		len = min(size, vec->len - offset);
+		rc = iommu_map(domain, iova, vec->paddr + offset, len,
+			       iommu_prot, GFP_KERNEL_ACCOUNT);
+		if (rc)
+			goto err_unmap;
+		iova += len;
+		size -= len;
+		offset = 0;
+	}
+	if (WARN_ON(size)) {
+		rc = -EINVAL;
+		goto err_unmap;
+	}
+	return 0;
+
+err_unmap:
+	if (iova != start_iova)
+		iommu_unmap_nofail(domain, start_iova, iova - start_iova);
+	return rc;
+}
+
+/* Map the whole area into every domain of its iopt, or into none of them */
+static int iopt_area_fill_domains_dmabuf(struct iopt_area *area,
+					 struct iopt_pages *pages)
+{
+	struct iommu_domain *domain;
+	unsigned long unmap_index;
+	unsigned long index;
+	int rc;
+
+	if (iopt_dmabuf_revoked(pages))
+		return 0;
+
+	xa_for_each(&area->iopt->domains, index, domain) {
+		rc = iopt_area_fill_domain_dmabuf(area, pages, domain);
+		if (rc)
+			goto err_unmap;
+	}
+	return 0;
+
+err_unmap:
+	xa_for_each(&area->iopt->domains, unmap_index, domain) {
+		if (unmap_index >= index)
+			break;
+		iopt_area_unmap_domain_range(area, domain,
+					     iopt_area_index(area),
+					     iopt_area_last_index(area));
+	}
+	return rc;
+}
+
 static struct iopt_area *iopt_pages_find_domain_area(struct iopt_pages *pages,
 						     unsigned long index)
 {
@@ -261,11 +350,6 @@ static struct iopt_area *iopt_pages_find_domain_area(struct iopt_pages *pages,
 	return container_of(node, struct iopt_area, pages_node);
 }
 
-enum batch_kind {
-	BATCH_CPU_MEMORY = 0,
-	BATCH_MMIO,
-};
-
 /*
  * A simple datastructure to hold a vector of PFNs, optimized for contiguous
  * PFNs. This is used as a temporary holding memory for shuttling pfns from one
@@ -279,7 +363,6 @@ struct pfn_batch {
 	unsigned int array_size;
 	unsigned int end;
 	unsigned int total_pfns;
-	enum batch_kind kind;
 };
 enum { MAX_NPFNS = type_max(typeof(((struct pfn_batch *)0)->npfns[0])) };
 
@@ -289,7 +372,6 @@ static void batch_clear(struct pfn_batch *batch)
 	batch->end = 0;
 	batch->pfns[0] = 0;
 	batch->npfns[0] = 0;
-	batch->kind = 0;
 }
 
 /*
@@ -359,17 +441,10 @@ static void batch_destroy(struct pfn_batch *batch, void *backup)
 }
 
 static bool batch_add_pfn_num(struct pfn_batch *batch, unsigned long pfn,
-			      u32 nr, enum batch_kind kind)
+			      u32 nr)
 {
 	unsigned int end = batch->end;
 
-	if (batch->kind != kind) {
-		/* One kind per batch */
-		if (batch->end != 0)
-			return false;
-		batch->kind = kind;
-	}
-
 	if (end && pfn == batch->pfns[end - 1] + batch->npfns[end - 1] &&
 	    nr <= MAX_NPFNS - batch->npfns[end - 1]) {
 		batch->npfns[end - 1] += nr;
@@ -396,7 +471,7 @@ static void batch_remove_pfn_num(struct pfn_batch *batch, unsigned long nr)
 /* true if the pfn was added, false otherwise */
 static bool batch_add_pfn(struct pfn_batch *batch, unsigned long pfn)
 {
-	return batch_add_pfn_num(batch, pfn, 1, BATCH_CPU_MEMORY);
+	return batch_add_pfn_num(batch, pfn, 1);
 }
 
 /*
@@ -517,11 +592,6 @@ static int batch_to_domain(struct pfn_batch *batch, struct iommu_domain *domain,
 	unsigned long iova;
 	int rc;
 
-	if (batch->kind == BATCH_MMIO) {
-		iommu_prot &= ~IOMMU_CACHE;
-		iommu_prot |= IOMMU_MMIO;
-	}
-
 	/* The first index might be a partial page */
 	if (start_index == iopt_area_index(area))
 		page_offset = area->page_offset;
@@ -675,7 +745,7 @@ static int batch_from_folios(struct pfn_batch *batch, struct folio ***folios_p,
 		nr = min(nr, npages);
 		npages -= nr;
 
-		if (!batch_add_pfn_num(batch, pfn, nr, BATCH_CPU_MEMORY))
+		if (!batch_add_pfn_num(batch, pfn, nr))
 			break;
 		if (nr > 1) {
 			rc = folio_add_pins(folio, nr - 1);
@@ -1084,41 +1154,6 @@ static int pfn_reader_user_update_pinned(struct pfn_reader_user *user,
 	return iopt_pages_update_pinned(pages, npages, inc, user);
 }
 
-struct pfn_reader_dmabuf {
-	struct phys_vec phys;
-	unsigned long start_offset;
-};
-
-static int pfn_reader_dmabuf_init(struct pfn_reader_dmabuf *dmabuf,
-				  struct iopt_pages *pages)
-{
-	/* Callers must not get here if the dmabuf was already revoked */
-	if (WARN_ON(iopt_dmabuf_revoked(pages)))
-		return -EINVAL;
-
-	dmabuf->phys = pages->dmabuf.phys;
-	dmabuf->start_offset = pages->dmabuf.start;
-	return 0;
-}
-
-static int pfn_reader_fill_dmabuf(struct pfn_reader_dmabuf *dmabuf,
-				  struct pfn_batch *batch,
-				  unsigned long start_index,
-				  unsigned long last_index)
-{
-	unsigned long start = dmabuf->start_offset + start_index * PAGE_SIZE;
-
-	/*
-	 * start/last_index and start are all PAGE_SIZE aligned, the batch is
-	 * always filled using page size aligned PFNs just like the other types.
-	 * If the dmabuf has been sliced on a sub page offset then the common
-	 * batch to domain code will adjust it before mapping to the domain.
-	 */
-	batch_add_pfn_num(batch, PHYS_PFN(dmabuf->phys.paddr + start),
-			  last_index - start_index + 1, BATCH_MMIO);
-	return 0;
-}
-
 /*
  * PFNs are stored in three places, in order of preference:
  * - The iopt_pages xarray. This is only populated if there is a
@@ -1137,10 +1172,7 @@ struct pfn_reader {
 	unsigned long batch_end_index;
 	unsigned long last_index;
 
-	union {
-		struct pfn_reader_user user;
-		struct pfn_reader_dmabuf dmabuf;
-	};
+	struct pfn_reader_user user;
 };
 
 static int pfn_reader_update_pinned(struct pfn_reader *pfns)
@@ -1185,15 +1217,6 @@ static int pfn_reader_fill_span(struct pfn_reader *pfns)
 	    WARN_ON(span->last_used < start_index))
 		return -EINVAL;
 
-	/*
-	 * Always read a dmabuf from its phys, even where a domain already
-	 * maps it: a domain can only report CPU memory PFNs, losing
-	 * BATCH_MMIO. last_hole aliases last_used, so this covers any span.
-	 */
-	if (iopt_is_dmabuf(pfns->pages))
-		return pfn_reader_fill_dmabuf(&pfns->dmabuf, &pfns->batch,
-					      start_index, span->last_hole);
-
 	if (span->is_used == 1) {
 		batch_from_xarray(&pfns->batch, &pfns->pages->pinned_pfns,
 				  start_index, span->last_used);
@@ -1283,14 +1306,15 @@ static int pfn_reader_init(struct pfn_reader *pfns, struct iopt_pages *pages,
 
 	lockdep_assert_held(&pages->mutex);
 
+	/* dmabufs are mapped from their physical ranges, not read as PFNs */
+	if (WARN_ON(iopt_is_dmabuf(pages)))
+		return -EINVAL;
+
 	pfns->pages = pages;
 	pfns->batch_start_index = start_index;
 	pfns->batch_end_index = start_index;
 	pfns->last_index = last_index;
-	if (iopt_is_dmabuf(pages))
-		pfn_reader_dmabuf_init(&pfns->dmabuf, pages);
-	else
-		pfn_reader_user_init(&pfns->user, pages);
+	pfn_reader_user_init(&pfns->user, pages);
 	rc = batch_init(&pfns->batch, last_index - start_index + 1);
 	if (rc)
 		return rc;
@@ -1311,12 +1335,8 @@ static int pfn_reader_init(struct pfn_reader *pfns, struct iopt_pages *pages,
 static void pfn_reader_release_pins(struct pfn_reader *pfns)
 {
 	struct iopt_pages *pages = pfns->pages;
-	struct pfn_reader_user *user;
-
-	if (iopt_is_dmabuf(pages))
-		return;
+	struct pfn_reader_user *user = &pfns->user;
 
-	user = &pfns->user;
 	if (user->upages_end > pfns->batch_end_index) {
 		/* Any pages not transferred to the batch are just unpinned */
 
@@ -1346,8 +1366,7 @@ static void pfn_reader_destroy(struct pfn_reader *pfns)
 	struct iopt_pages *pages = pfns->pages;
 
 	pfn_reader_release_pins(pfns);
-	if (!iopt_is_dmabuf(pfns->pages))
-		pfn_reader_user_destroy(&pfns->user, pfns->pages);
+	pfn_reader_user_destroy(&pfns->user, pfns->pages);
 	batch_destroy(&pfns->batch, NULL);
 	WARN_ON(pages->last_npinned != pages->npinned);
 }
@@ -1459,7 +1478,10 @@ static void iopt_revoke_notify(struct dma_buf_attachment *attach)
 					     iopt_area_index(area),
 					     iopt_area_last_index(area));
 	}
-	pages->dmabuf.phys.len = 0;
+
+	/* Every domain has been unmapped so the mapping can be released */
+	dma_buf_unmap_shared_buf(attach, pages->dmabuf.shared_buf);
+	pages->dmabuf.shared_buf = NULL;
 }
 
 static const struct dma_buf_attach_ops iopt_dmabuf_attach_revoke_ops = {
@@ -1467,36 +1489,12 @@ static const struct dma_buf_attach_ops iopt_dmabuf_attach_revoke_ops = {
 	.invalidate_mappings = iopt_revoke_notify,
 };
 
-/*
- * iommufd and vfio have a circular dependency. Future work for a phys
- * based private interconnect will remove this.
- */
-static int
-sym_vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				 struct phys_vec *phys)
-{
-	typeof(&vfio_pci_dma_buf_iommufd_map) fn;
-	int rc;
-
-	rc = iommufd_test_dma_buf_iommufd_map(attachment, phys);
-	if (rc != -EOPNOTSUPP)
-		return rc;
-
-	if (!IS_ENABLED(CONFIG_VFIO_PCI_DMABUF))
-		return -EOPNOTSUPP;
-
-	fn = symbol_get(vfio_pci_dma_buf_iommufd_map);
-	if (!fn)
-		return -EOPNOTSUPP;
-	rc = fn(attachment, phys);
-	symbol_put(vfio_pci_dma_buf_iommufd_map);
-	return rc;
-}
-
 static int iopt_map_dmabuf(struct iommufd_ctx *ictx, struct iopt_pages *pages,
 			   struct dma_buf *dmabuf)
 {
 	struct dma_buf_attachment *attach;
+	struct dma_shared_buf *shared_buf;
+	long wait;
 	int rc;
 
 	attach = dma_buf_dynamic_attach(dmabuf, iommufd_global_device(),
@@ -1518,9 +1516,30 @@ static int iopt_map_dmabuf(struct iommufd_ctx *ictx, struct iopt_pages *pages,
 	if (rc)
 		goto err_detach;
 
-	rc = sym_vfio_pci_dma_buf_iommufd_map(attach, &pages->dmabuf.phys);
-	if (rc)
+	/*
+	 * The exporter may still be moving the buffer after pinning it. Wait
+	 * for the move to finish before mapping, as it isn't possible to wait
+	 * once the buffer is mapped into a domain.
+	 */
+	wait = dma_resv_wait_timeout(dmabuf->resv, DMA_RESV_USAGE_KERNEL, true,
+				     MAX_SCHEDULE_TIMEOUT);
+	if (wait < 0) {
+		rc = wait;
 		goto err_unpin;
+	}
+
+	/*
+	 * Get the physical ranges used to fill every domain. The mapping must
+	 * be stored before the reservation is unlocked so that
+	 * iopt_revoke_notify() can unmap it.
+	 */
+	shared_buf = dma_buf_map_shared_buf(attach, DMA_SHARED_BUF_IOMMUFD,
+					    DMA_NONE);
+	if (IS_ERR(shared_buf)) {
+		rc = PTR_ERR(shared_buf);
+		goto err_unpin;
+	}
+	pages->dmabuf.shared_buf = shared_buf;
 
 	dma_resv_unlock(dmabuf->resv);
 
@@ -1672,6 +1691,11 @@ void iopt_release_pages(struct kref *kref)
 		struct dma_buf *dmabuf = pages->dmabuf.attach->dmabuf;
 
 		dma_resv_lock(dmabuf->resv, NULL);
+		if (pages->dmabuf.shared_buf) {
+			dma_buf_unmap_shared_buf(pages->dmabuf.attach,
+						 pages->dmabuf.shared_buf);
+			pages->dmabuf.shared_buf = NULL;
+		}
 		dma_buf_unpin(pages->dmabuf.attach);
 		dma_resv_unlock(dmabuf->resv);
 		dma_buf_detach(dmabuf, pages->dmabuf.attach);
@@ -1870,6 +1894,9 @@ int iopt_area_fill_domain(struct iopt_area *area, struct iommu_domain *domain)
 	if (iopt_dmabuf_revoked(area->pages))
 		return 0;
 
+	if (iopt_is_dmabuf(area->pages))
+		return iopt_area_fill_domain_dmabuf(area, area->pages, domain);
+
 	rc = pfn_reader_first(&pfns, area->pages, iopt_area_index(area),
 			      iopt_area_last_index(area));
 	if (rc)
@@ -1933,9 +1960,10 @@ int iopt_area_fill_domains(struct iopt_area *area, struct iopt_pages *pages)
 		rc = iopt_dmabuf_track_all_domains(area, pages);
 		if (rc)
 			goto out_unlock;
-	}
-
-	if (!iopt_dmabuf_revoked(pages)) {
+		rc = iopt_area_fill_domains_dmabuf(area, pages);
+		if (rc)
+			goto out_untrack;
+	} else {
 		rc = pfn_reader_first(&pfns, pages, iopt_area_index(area),
 				      iopt_area_last_index(area));
 		if (rc)
diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 25387969ab75..dd69630b70cf 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -1959,9 +1959,14 @@ struct iommufd_test_dma_buf {
 	bool revoked;
 };
 
+/* Fail attach for a revoked buffer in the same way as vfio */
 static int iommufd_test_dma_buf_attach(struct dma_buf *dmabuf,
 				       struct dma_buf_attachment *attachment)
 {
+	struct iommufd_test_dma_buf *priv = dmabuf->priv;
+
+	if (priv->revoked)
+		return -ENODEV;
 	return 0;
 }
 
@@ -1970,19 +1975,6 @@ static void iommufd_test_dma_buf_detach(struct dma_buf *dmabuf,
 {
 }
 
-static struct sg_table *
-iommufd_test_dma_buf_map(struct dma_buf_attachment *attachment,
-			 enum dma_data_direction dir)
-{
-	return ERR_PTR(-EOPNOTSUPP);
-}
-
-static void iommufd_test_dma_buf_unmap(struct dma_buf_attachment *attachment,
-				       struct sg_table *sgt,
-				       enum dma_data_direction dir)
-{
-}
-
 static void iommufd_test_dma_buf_release(struct dma_buf *dmabuf)
 {
 	struct iommufd_test_dma_buf *priv = dmabuf->priv;
@@ -1991,32 +1983,43 @@ static void iommufd_test_dma_buf_release(struct dma_buf *dmabuf)
 	kfree(priv);
 }
 
-static const struct dma_buf_ops iommufd_test_dmabuf_ops = {
-	.attach = iommufd_test_dma_buf_attach,
-	.detach = iommufd_test_dma_buf_detach,
-	.map_dma_buf = iommufd_test_dma_buf_map,
-	.release = iommufd_test_dma_buf_release,
-	.unmap_dma_buf = iommufd_test_dma_buf_unmap,
-};
-
-int iommufd_test_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				     struct phys_vec *phys)
+/* Only supports DMA_SHARED_BUF_IOMMUFD as iommufd is the only importer */
+static struct dma_shared_buf *
+iommufd_test_dma_buf_map(struct dma_buf_attachment *attachment,
+			 unsigned int types, enum dma_data_direction dir)
 {
 	struct iommufd_test_dma_buf *priv = attachment->dmabuf->priv;
+	struct phys_vec vec;
 
 	dma_resv_assert_held(attachment->dmabuf->resv);
 
-	if (attachment->dmabuf->ops != &iommufd_test_dmabuf_ops)
-		return -EOPNOTSUPP;
-
 	if (priv->revoked)
-		return -ENODEV;
+		return ERR_PTR(-ENODEV);
 
-	phys->paddr = virt_to_phys(priv->memory);
-	phys->len = priv->length;
-	return 0;
+	if (!(types & DMA_SHARED_BUF_IOMMUFD))
+		return ERR_PTR(-EOPNOTSUPP);
+
+	vec.paddr = virt_to_phys(priv->memory);
+	vec.len = priv->length;
+
+	/* The buffer is system memory so there is no provider */
+	return dma_shared_buf_map_iommufd(NULL, &vec, 1);
 }
 
+static void iommufd_test_dma_buf_unmap(struct dma_buf_attachment *attach,
+				       struct dma_shared_buf *shared_buf)
+{
+	dma_shared_buf_unmap(shared_buf, false);
+}
+
+static const struct dma_buf_ops iommufd_test_dmabuf_ops = {
+	.attach = iommufd_test_dma_buf_attach,
+	.detach = iommufd_test_dma_buf_detach,
+	.release = iommufd_test_dma_buf_release,
+	.map = iommufd_test_dma_buf_map,
+	.unmap = iommufd_test_dma_buf_unmap,
+};
+
 static int iommufd_test_dmabuf_get(struct iommufd_ucmd *ucmd,
 				   unsigned int open_flags,
 				   size_t len)

-- 
2.54.0

