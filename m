Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978034;
	b=zXkxxcKwcOmvV/Oms4asi9EfE3/5vZzS0u08wP96ZV/FfC9xPcy8SHZvw2leWc8fcQOn
	 nSwRyHQ/F+RIaadJOzjShlasF0GphRnk892wVsJSMI58pZ9FyYnJxaocZ7FiFhbGVFMX9
	 eF0VQ+87hkmeVBQ+4YriK1we4XbqYkpIqhvyA1jKQQ7e8+/1f1MErtE/OWh4Bq3FQ0qpk
	 0m84/kIedM+UnenNNUlo2KUmrS5kY6MbGaPioMUfHqqjYTUaRr2zmA2GE0jfijaTsr8cG
	 8pRSFyMa4lLhf+O8DbRrF2STi3r30gbQkicM8cUYeF19O6tiiQsVwk1yaDgORcwEuQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978034;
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
	bh=M204SCmKdXL6HiGCazCECU54Vr0CWUi2z0K62yiu6i8=;
	b=muf21ss0oYiiMUoor20lnGfzYYTRgpV/ZtH8iM7S0zJIy4tiRbpLxHsOguFLgFRTTOaZ
	 20k9Raaq0RNAWMQFSvatHSyvEvDL2BIXG2ag6jbPcwjn2WIx87eFXD1a/sRI2gg5mvWT8
	 c/HtF990V5l/W1QbU5+6OtVFwpHkDuEugSoM75TkppXjtfkEnHJdGGjbt8Pav4JkY+94q
	 sIlAEdeMBZfPBoRmapaS7B8H8G0iLhb84VSd7uW9mO7iNhP3qZLXMklH8fvIWHvhRmMAv
	 X5Ubu8Lzc/Tho6MkMip/EFUvpd9DnIiUVQP9eQWDPXEBFdM8a/GMnHpihLI1WvvGukw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EAoRPVdu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9D3606A336;
	Fri, 11 Dec 2026 08:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9D3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EAoRPVdu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pyibOfHkGvuKtcSybaq1IckZhi3TzOHsc1HJUgRfd6NNrKxYD5cphsmRWe3z2yWG/q/XTfZDH86hhQjOidGDT/gpo3Dc9XNMXrJMkigtIpRrMeS0sMKW39/BS0aRFzZO6TfUWgNnsGGGgM2kwlP46HnIp5lE7a816QIMjTLcwBVRKam2u/mzJClgslwtfQ0WYRWEyLgOvxs8hu9As9XC1LG0Ca4xmYsmMZoa72AgvnhuQ6SrSmsArULEpwXoyJ3hykw9s0LVJbQB0TQclziOKqMzVJXcvQQcNAx2/Mj8ri2e94U6Nrhuo+wuow8WCahNnHKX0/YE/FbrIsck3F4+1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M204SCmKdXL6HiGCazCECU54Vr0CWUi2z0K62yiu6i8=;
 b=p2D8uQ1a0fX0WjWk+jmHgm8Snpul96zCWTa2f9BFji6WO09VHXhIrNzcVNEyG41NZMWxPrK933jYsfDsTdJv6vPUOx+EPWsEl5wkBzXayvrrGE4BXgOSMI1FLwiEPpMqZ4YYlV+fGRqgwCzgbyLdshtgImy0tv/cod/t+6Iml2p/s1ldjSSFDpEGqrxefpFDyCEqcdrJJDLCmuQpOZ9daqrNnJfRNdaSY7Wdh+7o21yp9ofT5NsssRqmN9iYfAFb8fEHNp09LuNC7Ch9vZFT9YeFN0389TfV0fRPiSxFxOqIqrm1BePJ4yIPoUNshtare/QrYgCma3qN1ncF5yVKaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M204SCmKdXL6HiGCazCECU54Vr0CWUi2z0K62yiu6i8=;
 b=EAoRPVdu5KZ8p+QfuStMsfJnHbTblZM7tKuCJ33Kq/VwSFSqZMKaVVVnfgJP1pdcqR3LOmOB3/XPp2xWm8YsVgNWqW2BYUn+6Iafo+s2K32qFH8gok8hSwQd0XC8yE4vU1t1dsLIbhXSLy6rXExIIBrN5nf3yG+8/A5V3iMxYeFpjb+uLcOkPZb/UM1dd0EO8sCiSbc3RcZo93x5rnNe3jjA7HCbc8uXo8oXzhd1B6+ynegP7mrro9EQgBjmuge8HWzx8bj9h//+rnxHqY+8Ck9Vg0G7Dl9vGM+Kr5KVnS2aRnA0aOx5vRsDtHgV0w4kR3MdgSobnMQjKTCFJ6dX6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by MN0PR12MB6317.namprd12.prod.outlook.com
 (2603:10b6:208:3c2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 08:33:44 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:44 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:09 +1100
Subject: [PATCH 13/17] dma-buf: Remove dma_buf_phys_vec_to_sgt() and
 dma_buf_free_sgt()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-dmabuf_shared_buf-v1-13-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=9590;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=bRD47jBcTPNFOwgzwvVUjaBl7/kct/6jlP9HftsMXWk=;
 b=LjmYb+WDCXCbUvlrOAoQ8Izyo1ZjUYFQcqLf3Vsrm3t4RAIMnpUEmtk5wchtwcgx7Mr5t5w3S
 HMKNFE5V1XNBqjkIpSztRPjZdI4hbtr6V6F4bUAnAGzsnaOMdc9s88f
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5PR01CA0026.ausprd01.prod.outlook.com
 (2603:10c6:10:1f9::19) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|MN0PR12MB6317:EE_
X-MS-Office365-Filtering-Correlation-Id: ec11961d-d997-45ff-cdfa-08df57617772
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|5023799004|261102130727099003|11063799006|261009223027099003|261026140227099003|18002099003|22082099003|261026121527099003|56012099006|921020|261102123227099003|261022105027099003|10067099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	OORwSqmolk2qOjwosyhZFv0uDPayNyHnBZgjJHIDYogLa69etN0TDikHwbiOoIWYxEBXaOiFRoC1ZYJBJY/DbncVhtdlmJak5mlhcAKzSx/xX2UQ/EIS3lbxnFyInpSDoDtxpfVq85hZsmCR4jmBFpxmlf2Udgmf8v4qJ0DxIz/jtGBC9HpOfKOG/viZNMvc2mGtH7BtNDA84F7+dn5hPXVuNZb22zRKg3CDdhUmMa/lUaKXZATKD/+jCDpMU1+sBhISb9ivtVQd6ZKr8crbYLA5vBJCdG6Eyvwi2UqgtRfK8dlRQ51nbPU2z+PIZmKysUrD0aKG8iUpIkfRPPOdywTGPsBKoIvG8hq/y0CcjUDio9JhMtIcMVxryX1Y5F2y3oPASejTYxoDoBIKgmRzgGWq67+Yj/WDg8bUR/FMDOJYy5VEahAX7j5SIM2kqeDtQZhs8xTZiss1pU2DVb/3B9sdWvWv6cN8gWyS+2s+XTQdDFrb4bKytLxBe9MK7HRXfWbcUEURAOMry4gmEMwbJ7DbkTfcUNXTBPfgx3mx6M4Vhli9n28A9cfngLz/7VIE4H76tlZLecQkWGzbJMQtZ+197HKLsc9Buv8+AOLYJEoSO2a/5KtejSsqXWoxsLth4StVcMvCT9awm/HHItf0ygdZDuGJUkJ/WWvnqVsaSzFnE80W1h8Y11OqT4e97xUbTErAOKvbz535fe8Nsy5NQQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(5023799004)(261102130727099003)(11063799006)(261009223027099003)(261026140227099003)(18002099003)(22082099003)(261026121527099003)(56012099006)(921020)(261102123227099003)(261022105027099003)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXdhOWcvMHhtaksvTndETlZ3WXZqTUovcFRGelpuZUczMWZNM1BWaWVWM2w2?=
 =?utf-8?B?c01Dd0M4Zk1rTU9wNkRGRkhSMnNLVnNVbXRWZ2FUOE01SGlCdVBnblZyT1NG?=
 =?utf-8?B?V3cwVDRYQ05zem9qOWxGS0lvTzVZZlRIMU1relJiaG9lQ21TQjN6SVMxSVhx?=
 =?utf-8?B?RmwySlpMV1RVMVVZWjhLMklSeWRLZjYwS2VaeDg2czZ6MFJhdU00Rk1pRkpq?=
 =?utf-8?B?eXRMOURLV0U0eGlQWlVtTTdIZTdVMWRrOWZXTE8ySzdTdGxCY3B0dXpQeUxD?=
 =?utf-8?B?YmlwZCt4cC9xVVFpOGZjQ24va1Y3NDlvY2N0ampYRzlKY0lmci9paFd3N2tD?=
 =?utf-8?B?YkhSdytNUXZqOUx5RTlVWGhsMlNWM09GOGxldStxYmtaYnZ4WmpQZ2ZFWk5R?=
 =?utf-8?B?dTRyaGdHWGt5ZmVITDBzalpCVHVDSit5bGIrU0dxdmRIdjRNRnNrNFJpTEVz?=
 =?utf-8?B?Mlp3Qm5Ja0duV0hHeGNSYm9CNXRlU01tL1IrM1Iza1J3TkRxUTVQYSt4ZFJw?=
 =?utf-8?B?MUNjQ0Y2RXlUaHlGWFhpM2Y5NkJoSnk5d3hSdFlGNi82S3JjbkhZQ2JuOHkx?=
 =?utf-8?B?T0Y3bG1EaTVCeHBaQUk0MG5LcGZXZEdRVFkxRDJmKzdyNndpamZwVlZxM1c5?=
 =?utf-8?B?NjhnNkJReXlNQWpRYzZtZy9TQlg4V1MwRmFwdGVrVHVIRGZnT1U0c0tnTWJK?=
 =?utf-8?B?OGYvL2lIWWFNRmN0bkNIUUltL1Fsa1p5akgxRHlrdmo0Zld6cXc5RFpzcngv?=
 =?utf-8?B?WmszdHRVYUpaV2kzdHhJMjM3M1pwOUJVY2wvWURZdzFlanZ5RllzN3hDMytT?=
 =?utf-8?B?dXFiMTNRSmh3cnpSMnYzWWkxeFdqWjRrUE1IaStZT3JJWExaTFRiZjU3NFpO?=
 =?utf-8?B?NWd5RTRYSkFPeXl4dktBOHVwREUzN2dLbnRSMU9DZXR5ZkdLM1RRbEl4b1hr?=
 =?utf-8?B?Ylo5VU94aUk0djhuUWY4Q201SFdGUnhDQkRsc2ROeU8weTZaUWlDYUN2L3Rp?=
 =?utf-8?B?ZWdBWVdmUExiQTNUSldLamVaQUhPcXEwaDZ2RHQ0YmtjVFFzNDB2MXlYWXNG?=
 =?utf-8?B?MUZYaUZMRlJYenFubWFyZ2VvcTdjSzVrMmZlV0toRktqTXgzNkRId2ExOVVD?=
 =?utf-8?B?dW5PQzg3b2JzbnFsdmk0NHQzWHVPZ0lkUzkxYXNTZlpwREdkaFNaRFVNem5Y?=
 =?utf-8?B?aEhzRHpuYlZjWjNUZ2hWd0toQk9OY05BMXZpZzRTNGk5cVkvdW9Qc0xHem1z?=
 =?utf-8?B?eVNkdUYvcnNOK2RPMFVkT1J4aWcvdlpCVFF1WkdqSkdTRUd1OG85akcvUW9U?=
 =?utf-8?B?emo2TWNMbHlFc3U1TXEweExDaU5JQUUvZmxxL0Q2MU1LK29HMjZreGNiQWU0?=
 =?utf-8?B?WlZ5d3RVYlBLK0FWelhuMVEydys2SFNpWGRGanhpNkdtcGkvdDJhWElzYk5Z?=
 =?utf-8?B?S1UxQ2M3ZGNpQlVzSkc1dGtzY2lzRzZSUWthQVFCdE5KdFM0VWlLRkEyRjhD?=
 =?utf-8?B?SHpjeGk4TzV3L0pHNGFaVC9YT1BkaDF6YkpaYUxLSEVDUHhGQS8vbmdWSlZo?=
 =?utf-8?B?aXpXV1o5Vi9vckYrblBsV0xZdlN0VmZRQXdBSExEWXJDOCtMZGhwa2RwczFD?=
 =?utf-8?B?Lzg4YWpOM0Ivem1iZU5mQVlUcmJyUUN4WkMvZ0VhSnRlV0pJM2JIc3p4WVJ0?=
 =?utf-8?B?akRRdHAwZkxxU0U3WHN2NFZrL0JUTXY5UmtRMStxZVdseURHTHlRc1hZR25U?=
 =?utf-8?B?SXcybFhvV2dqWUZya0lCblRyTGhCV2FiaUVlTlp4U0hheVlJY3d1ZEptc09O?=
 =?utf-8?B?RE9ML09QdlZZSnZRZ1pIakM5UWVreGp2M0h5S25GQW9MOWNoVVhsei9jTTNG?=
 =?utf-8?B?QW9SV21ld0FYMHc1aFV2Vnlna2svVUJXMUlPZmZ6NDU2aUdINnVkT1owZjND?=
 =?utf-8?B?WVJPWkU0WThmcXUyZlVGNWNaR3dMOU1DMFlTY1dKTWpRdkdwMENSbXQ3bjZ1?=
 =?utf-8?B?S3pPL1V6SGZlbThhbUNPeXhaSHU0OUtSZnR1eHdvWDI5WEJ6NlQzbG8rSm9v?=
 =?utf-8?B?Z2lCMmVBMmVodk9PU05pcHFYelFzeFBBY004blVuemd1VlQ2KzBJSGMvOFdF?=
 =?utf-8?B?RHJIL2NGeElwMXJCZmtacHZwb2FFMkp3a3RoL05yVFRBRGd6akpRYjdMTmlG?=
 =?utf-8?B?cUtIQ3Z5ZTdybUFwRFFQenRMZzVxdkdKdjBPUnhrbWFSb0g3K0U1a3lkbzZL?=
 =?utf-8?B?cGRuRCtpdGJtY1lVeW5XMXNRUnc0T1hXQlp6dS9lWWNycEpLRWdtZk9UcjFM?=
 =?utf-8?B?bHJ0a3o3cDAzdVkrN0k2VTZ6NXV2NkJVNDF5SlRXeThCdCsybFdCUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec11961d-d997-45ff-cdfa-08df57617772
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:43.9863
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /tS0QSiLOxRjuEM7Arx785QPLDeAG60X7pTNLFQ9sF9uooA9Ash0nIEmDKGUPwbYkvumnGO8iX6MbBjKV6hO9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6317

vfio-pci and uverbs were the only callers of dma_buf_phys_vec_to_sgt()
and dma_buf_free_sgt(). Now that both map with the dma_shared_buf
helpers instead, neither function is used so remove them. Nothing else
is left in dma-buf-mapping.c or its header, so remove those as well.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/Makefile          |   2 +-
 drivers/dma-buf/dma-buf-mapping.c | 261 --------------------------------------
 include/linux/dma-buf-mapping.h   |  17 ---
 3 files changed, 1 insertion(+), 279 deletions(-)

diff --git a/drivers/dma-buf/Makefile b/drivers/dma-buf/Makefile
index ea24bd1bd75c..fe1a96a8a590 100644
--- a/drivers/dma-buf/Makefile
+++ b/drivers/dma-buf/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-y := dma-buf.o dma-fence.o dma-fence-array.o dma-fence-chain.o \
-	 dma-fence-unwrap.o dma-resv.o dma-buf-mapping.o dma-buf-io.o \
+	 dma-fence-unwrap.o dma-resv.o dma-buf-io.o \
 	 dma-shared-buf.o
 obj-$(CONFIG_DMABUF_HEAPS)	+= dma-heap.o
 obj-$(CONFIG_DMABUF_HEAPS)	+= heaps/
diff --git a/drivers/dma-buf/dma-buf-mapping.c b/drivers/dma-buf/dma-buf-mapping.c
deleted file mode 100644
index 5167cda7ea21..000000000000
--- a/drivers/dma-buf/dma-buf-mapping.c
+++ /dev/null
@@ -1,261 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * DMA BUF Mapping Helpers
- *
- */
-#include <linux/dma-buf-mapping.h>
-#include <linux/dma-resv.h>
-#include <linux/overflow.h>
-#include <linux/align.h>
-
-#define MAX_SG_ENT_SZ ALIGN_DOWN(UINT_MAX, PAGE_SIZE)
-
-static struct scatterlist *fill_sg_entry(struct scatterlist *sgl, size_t length,
-					 dma_addr_t addr)
-{
-	size_t len;
-
-	while (length) {
-		len = min(length, MAX_SG_ENT_SZ);
-		length -= len;
-		/*
-		 * DMABUF abuses scatterlist to create a scatterlist
-		 * that does not have any CPU list, only the DMA list.
-		 * Always set the page related values to NULL to ensure
-		 * importers can't use it. The phys_addr based DMA API
-		 * does not require the CPU list for mapping or unmapping.
-		 */
-		sg_set_page(sgl, NULL, 0, 0);
-		sg_dma_address(sgl) = addr;
-		sg_dma_len(sgl) = len;
-		addr += len;
-		/* Unconditionally advance. On last segment, this becomes NULL */
-		sgl = sg_next(sgl);
-	}
-
-	return sgl;
-}
-
-static unsigned int calc_sg_nents(struct dma_iova_state *state,
-				  struct phys_vec *phys_vec, size_t nr_ranges,
-				  size_t size)
-{
-	unsigned int nents = 0;
-	size_t i;
-
-	if (!state || !dma_use_iova(state)) {
-		for (i = 0; i < nr_ranges; i++) {
-			unsigned int added = DIV_ROUND_UP(phys_vec[i].len, MAX_SG_ENT_SZ);
-
-			if (check_add_overflow(nents, added, &nents))
-				return 0;
-		}
-	} else {
-		/*
-		 * In IOVA case, there is only one SG entry which spans
-		 * for whole IOVA address space, but we need to make sure
-		 * that it fits sg->length, maybe we need more.
-		 */
-		nents = DIV_ROUND_UP(size, MAX_SG_ENT_SZ);
-	}
-
-	return nents;
-}
-
-/**
- * struct dma_buf_dma - holds DMA mapping information
- * @sgt:    Scatter-gather table
- * @state:  DMA IOVA state relevant in IOMMU-based DMA
- * @size:   Total size of DMA transfer
- */
-struct dma_buf_dma {
-	struct sg_table sgt;
-	struct dma_iova_state *state;
-	size_t size;
-};
-
-/**
- * dma_buf_phys_vec_to_sgt - Returns the scatterlist table of the attachment
- * from arrays of physical vectors. This funciton is intended for MMIO memory
- * only.
- * @attach:	[in]	attachment whose scatterlist is to be returned
- * @provider:	[in]	p2pdma provider
- * @phys_vec:	[in]	array of physical vectors
- * @nr_ranges:	[in]	number of entries in phys_vec array
- * @size:	[in]	total size of phys_vec
- * @dir:	[in]	direction of DMA transfer
- *
- * Returns sg_table containing the scatterlist to be returned; returns ERR_PTR
- * on error. May return -EINTR if it is interrupted by a signal.
- *
- * On success, the DMA addresses and lengths in the returned scatterlist are
- * PAGE_SIZE aligned.
- *
- * A mapping must be unmapped by using dma_buf_free_sgt().
- *
- * NOTE: This function is intended for exporters. If direct traffic routing is
- * mandatory exporter should call routing pci_p2pdma_map_type() before calling
- * this function.
- */
-struct sg_table *dma_buf_phys_vec_to_sgt(struct dma_buf_attachment *attach,
-					 struct p2pdma_provider *provider,
-					 struct phys_vec *phys_vec,
-					 size_t nr_ranges, size_t size,
-					 enum dma_data_direction dir)
-{
-	struct dma_buf_dma *dma;
-	struct scatterlist *sgl;
-	size_t mapped_len = 0;
-	unsigned int nents;
-	dma_addr_t addr;
-	size_t i;
-	int ret;
-
-	if (WARN_ON(!attach || !attach->dmabuf || !provider))
-		/* This function is supposed to work on MMIO memory only */
-		return ERR_PTR(-EINVAL);
-
-	dma_resv_assert_held(attach->dmabuf->resv);
-
-	dma = kzalloc_obj(*dma);
-	if (!dma)
-		return ERR_PTR(-ENOMEM);
-
-	switch (pci_p2pdma_map_type(provider, attach->dev)) {
-	case PCI_P2PDMA_MAP_BUS_ADDR:
-		/*
-		 * There is no need in IOVA at all for this flow.
-		 */
-		break;
-	case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
-		dma->state = kzalloc_obj(*dma->state);
-		if (!dma->state) {
-			ret = -ENOMEM;
-			goto err_free_dma;
-		}
-
-		dma_iova_try_alloc(attach->dev, dma->state, 0, size);
-		break;
-	default:
-		ret = -EINVAL;
-		goto err_free_dma;
-	}
-
-	nents = calc_sg_nents(dma->state, phys_vec, nr_ranges, size);
-
-	/* sg_alloc_table will cleanly fail and return -EINVAL if nents == 0 */
-	ret = sg_alloc_table(&dma->sgt, nents, GFP_KERNEL | __GFP_ZERO);
-	if (ret)
-		goto err_free_state;
-
-	sgl = dma->sgt.sgl;
-
-	for (i = 0; i < nr_ranges; i++) {
-		if (!dma->state) {
-			addr = pci_p2pdma_bus_addr_map(provider,
-						       phys_vec[i].paddr);
-		} else if (dma_use_iova(dma->state)) {
-			ret = dma_iova_link(attach->dev, dma->state,
-					    phys_vec[i].paddr, mapped_len,
-					    phys_vec[i].len, dir,
-					    DMA_ATTR_MMIO);
-			if (ret)
-				goto err_unmap_dma;
-
-			mapped_len += phys_vec[i].len;
-		} else {
-			addr = dma_map_phys(attach->dev, phys_vec[i].paddr,
-					    phys_vec[i].len, dir,
-					    DMA_ATTR_MMIO);
-			ret = dma_mapping_error(attach->dev, addr);
-			if (ret)
-				goto err_unmap_dma;
-		}
-
-		if (!dma->state || !dma_use_iova(dma->state))
-			sgl = fill_sg_entry(sgl, phys_vec[i].len, addr);
-	}
-
-	if (dma->state && dma_use_iova(dma->state)) {
-		WARN_ON_ONCE(mapped_len != size);
-		ret = dma_iova_sync(attach->dev, dma->state, 0, mapped_len);
-		if (ret)
-			goto err_unmap_dma;
-
-		sgl = fill_sg_entry(sgl, mapped_len, dma->state->addr);
-	}
-
-	dma->size = size;
-
-	/*
-	 * No CPU list included — set orig_nents = 0 so others can detect
-	 * this via SG table (use nents only).
-	 */
-	dma->sgt.orig_nents = 0;
-
-
-	/*
-	 * SGL must be NULL to indicate that SGL is the last one
-	 * and we allocated correct number of entries in sg_alloc_table()
-	 */
-	WARN_ON_ONCE(sgl);
-	return &dma->sgt;
-
-err_unmap_dma:
-	if (!i || !dma->state) {
-		; /* Do nothing */
-	} else if (dma_use_iova(dma->state)) {
-		dma_iova_destroy(attach->dev, dma->state, mapped_len, dir,
-				 DMA_ATTR_MMIO);
-	} else {
-		for_each_sgtable_dma_sg(&dma->sgt, sgl, i)
-			dma_unmap_phys(attach->dev, sg_dma_address(sgl),
-				       sg_dma_len(sgl), dir, DMA_ATTR_MMIO);
-	}
-	sg_free_table(&dma->sgt);
-err_free_state:
-	kfree(dma->state);
-err_free_dma:
-	kfree(dma);
-	return ERR_PTR(ret);
-}
-EXPORT_SYMBOL_NS_GPL(dma_buf_phys_vec_to_sgt, "DMA_BUF");
-
-/**
- * dma_buf_free_sgt- unmaps the buffer
- * @attach:	[in]	attachment to unmap buffer from
- * @sgt:	[in]	scatterlist info of the buffer to unmap
- * @dir:	[in]	direction of DMA transfer
- *
- * This unmaps a DMA mapping for @attached obtained
- * by dma_buf_phys_vec_to_sgt().
- */
-void dma_buf_free_sgt(struct dma_buf_attachment *attach, struct sg_table *sgt,
-		      enum dma_data_direction dir)
-{
-	struct dma_buf_dma *dma = container_of(sgt, struct dma_buf_dma, sgt);
-	int i;
-
-	dma_resv_assert_held(attach->dmabuf->resv);
-
-	if (!dma->state) {
-		; /* Do nothing */
-	} else if (dma_use_iova(dma->state)) {
-		dma_iova_destroy(attach->dev, dma->state, dma->size, dir,
-				 DMA_ATTR_MMIO);
-	} else {
-		struct scatterlist *sgl;
-
-		for_each_sgtable_dma_sg(sgt, sgl, i)
-			dma_unmap_phys(attach->dev, sg_dma_address(sgl),
-				       sg_dma_len(sgl), dir, DMA_ATTR_MMIO);
-	}
-
-	/* Restore the allocation count cleared for the DMA-only table. */
-	sgt->orig_nents = sgt->nents;
-	sg_free_table(sgt);
-	kfree(dma->state);
-	kfree(dma);
-
-}
-EXPORT_SYMBOL_NS_GPL(dma_buf_free_sgt, "DMA_BUF");
diff --git a/include/linux/dma-buf-mapping.h b/include/linux/dma-buf-mapping.h
deleted file mode 100644
index 09bde3f748e4..000000000000
--- a/include/linux/dma-buf-mapping.h
+++ /dev/null
@@ -1,17 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * DMA BUF Mapping Helpers
- *
- */
-#ifndef __DMA_BUF_MAPPING_H__
-#define __DMA_BUF_MAPPING_H__
-#include <linux/dma-buf.h>
-
-struct sg_table *dma_buf_phys_vec_to_sgt(struct dma_buf_attachment *attach,
-					 struct p2pdma_provider *provider,
-					 struct phys_vec *phys_vec,
-					 size_t nr_ranges, size_t size,
-					 enum dma_data_direction dir);
-void dma_buf_free_sgt(struct dma_buf_attachment *attach, struct sg_table *sgt,
-		      enum dma_data_direction dir);
-#endif

-- 
2.54.0

