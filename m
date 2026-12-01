Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108839;
	b=dAcFRwmi9d3t2p9v3I/LF8dC8a1a800n7mkUEokoy2Et09rO7ipD/lyexXQnS1g2kMiq
	 CuOWI5ktKV6X6N9nvxaJEord040Hksd/FEycqyLCCk1XLO2fq33ML4G0M9gPSCoN2edS3
	 CWGlVixX4WmMuUMFYGuLXY8JiysyMvpPEyY/+01tgnxadWaj8rzUsBcWbMRVh7ZlLRV7j
	 J3OG1crrB/rD5jMGWrtk+/fExArnRn1XriAEor84DSF4OorJ87pbJkRWICB/erTmx00tu
	 tajFbxRo9dFZ5rfYWkq364fijh9MvMKJXfyL8ZboMUHtXl0xTnFTv1cjOdtFrdVIanQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108839;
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
	bh=knTrxU72mlu9eLiSZedTuEocFk1HrNuc+f75Jub0rCU=;
	b=WHBk/Irp4vkv8O9LDBBf9F3APJYNp57MynDdW7mGcu6pRP4J8304hBejHlPC5NeHjHCF
	 u7KxwW+jFEjvdz3ZuYNo1p+WdY694gvjb1nkppt4kVMP2t+Tl09qKvZnmJbEloSEmhFbe
	 a1fvwnmWzwucTv8BaW6VHyljMnwBGs3x8YrX6BCcXGMPJOgFmfbOEJuX5ETWQUGB5mx8G
	 0A16kSkp443YYC7hEkhquHBmu8vDViznuB+SiF7ix6ZldQF8VXsObjb9GgU7Kpjf9zUmd
	 Ys/5eOOr2zV1Pc4/GMo4Uo23CUXoI1efcdhfrY2aM2erxm4Gz45CoQM60XUCFbkqjAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OWX6YvF8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.28
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010028.outbound.protection.outlook.com [52.101.193.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE66C606A695;
	Tue,  1 Dec 2026 07:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE66C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OWX6YvF8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KFarno866Ct7F7LvZXlH0pfBCoX4rix9Lh49VlEEonbRBG2jRrEGlrRJZa/pgB2Tqq1lft9o/Gy5uOmrVVBzGLxM9+ycnkRxlFpFsVVUakJA2Tzi6bvj1aYARwBLaybKvC+J5QDTXAQGGmXpuNOYx6dXW2qdP+5FWowmyrxT5iqymvdiSfDnqWRBOPlbLld+zzGSdoPZgaSQHCDXyfuR0TMF6rsgC9P7nVczfLIvxPSHq6m/x8HWXvIH09pYgl20CrUc5SKJBmxYKwEeB8GK0JV2eiUG/A/3GV2UquQEJKM2iXuwr/hYTciR96nmI8dbn3omSGOxC2FBNA550W2Q3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=knTrxU72mlu9eLiSZedTuEocFk1HrNuc+f75Jub0rCU=;
 b=BmERNp1ltCa0bjE3Y0Td9axCwM/shxpGLrwtcO1haEpf+m60pMCUqx9owhtRPLvjEgbmqeFOna0Ble/iZNPZr012HgUXXFgL7HB3yE88anpUzvcKBpVuHRYzYXEW8+2PUXRMaWLZm+W4euc7NNSSBhfe6P2/2TgKfou7IWAYu7tAL04CXuMeYeZJKtcuLMdRpa7feUfH8xsjewwl5aW9ngqqe0yZE8z5H/QobDmv6If5q9HBbsVAhhmxL0FErQyt3hIbNObFbCSGSC2M/LOHNPLGWIscejUJAexAtbXKCdqkYkTx2cDjbdOEpWylbvM66Ah3d3g7scUWo43jjawj8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=knTrxU72mlu9eLiSZedTuEocFk1HrNuc+f75Jub0rCU=;
 b=OWX6YvF8OFdcrp/ISL0MXgTlEuAS8OKL8Wvc+9BrkBytKAJoFqQSdGFTmDC55vraKtOCwJR+MpjaH/LXrdk7UgUuxrefyE+yKYCGiVa2OxH+LGWDEl2q1clJoR8WmGy83gnSRpHwCi/zgHxsAgLHrZe85N/s/iTaSOAc8LRt0zShTfCKRjXGYmxCtA3pG+AA/kcs70mz2SpTCsCe0aYI/EWsHUCEaTGJuqx4PxjSl5STsapcKr9AthjALg5wyMFczGoyVES2NdkSm7xT32fTDS14FffbW6LjEYBsGtC+5Erw1/zhExD7Atj3KCQnrR0OE77r8CMub5D7/wjsLQS9ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS4PR12MB9564.namprd12.prod.outlook.com
 (2603:10b6:8:27e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:09 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:09 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:18 +1100
Subject: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=10194;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=CNwYbEvRGdVxQy7pnBfqZcx8iggYVBbf6BsCDujsruQ=;
 b=8loBy5Z01t/iuQfM+SIopjO5SOzpRVwxQvk0HkSp04WcrBZ7nTWa1qM5PgBl7YjYVlYH9d9Zz
 AF5Y2NVv4aWBb7AT7/h+IsTtHWIEnfti1aeTu2wWRSe+YGWkddaBwlh
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0158.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:24a::26) To DS4PR12MB634945.namprd12.prod.outlook.com
 (2603:10b6:8:514::7)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DS4PR12MB9564:EE_
X-MS-Office365-Filtering-Correlation-Id: 802b4ec1-9583-465d-619d-08df4f79b72c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261102130727099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	QLcPqz99IbZHgGQ3dneqgamhqJRulKnkpjprNqw/mJc7riM1QeEUmy1Je5kY5J/UtcSfriA1nFzhEV/UnEiHdqTRP3GDduWnhTSNGrt8Bsye+JQsNE8CLAn6kb3qsSfow+mhzs5465iWDYLHYE+cM4zl+oKmiU3+jSW/nO8iUeE/kmrqQ5NH5BvEvmX7z0cf5Sc3LKYmLuSoiRCMBvZEC8d/92Na+DsH27MP+/eChWG6g/RU4QSCQErZgeGce6TT8Sh+Wm7011aIrfE3za0qTVkldxekoTQqflSWWIuB2U3a8WwZSx98ZJ6FzsmttN4/kUY1jE/jm72TE25tm12f3OVSY1nodgLxka6SeHXl+d7P/dQ8BO8ikBzT8hQb6CwgETiIXiXfMDCLcHgvt2g5aP1pej6CUh9/xHh7EsaLyQbYuGNS5UnIoIfgcpM0dBoKvMTqoAQTtPbFFOUt9OTpHnvFwkhcrNuXRoIuXbSat5Zvdm+FHQLleznQjL/Vicydk1c0kx+I1+8VqoP8xTq9nx9nE8XexoxSk4Sie0NZ7prA6bDSczM9oW6UOBOY2NEkl9LqfDRnCnb8z88CZkbi2qbmjTf025fzYABe3AcykmKbRH6kPsN24KTltNaqfGCrEyScAkrb0dL5GLkqk1rYKX5XpfXNT7dnobSGpQWKvwfWoP8Hnc5B4XR9z/wb52PQxVd2KQX5Gx9vI2j+vQbJYg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261102130727099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVl4TXNPV2tnbXlVZTNNbDRkVE1yellpaytCaDV3OVVQcUdydk1wWW5yakhO?=
 =?utf-8?B?RitMTkpZVFZ0Tzg0RnNETmFyc3B0Z09FQjZ5MlBjY1ZIOTFEems5Vzlvak84?=
 =?utf-8?B?NS84ZmJVaEVHbkxGTWllcURhbVB0TXBSRzVFV0J5WkNPZHUzWWZHbWtWTURH?=
 =?utf-8?B?ZmlYL0dWUDdibmlWa2FTNGlnZno4b3pnWGpFQ1lSU3VZNzVFVmcrN2luR0Zp?=
 =?utf-8?B?eDN4ajR3NzVuYjdwdWhUNFQvQ08xOXE5YVNBeWkyMm1nVnIxSTdIOFFYYjlV?=
 =?utf-8?B?UTA2dWhqMjlNR3UycExPTHZ5ZmdoL0VEZ3NKemJoWFZNZWFTM2xhUU9KR3F2?=
 =?utf-8?B?TjlhU2NCa29lZytidEhoMzJlV2FERnRJY3lYdjZxME5QM0xEZUdlUHczOWpB?=
 =?utf-8?B?Q1N6OG1FdGc0VVhNbkJMT2wvS2p2N3pCS1dXY1VWVDZ2ejZJSXZHZit0YzNO?=
 =?utf-8?B?dDY2Q1p3VVlRSWMwQ3NkRnlFVVd2aHRMOTVzWGx0dDE1ZUVOdElWV0k5azJ0?=
 =?utf-8?B?c3M4dzRTbCt3dHI4R3NNUEQ1THRScnJUdHVKcDFKZVdiOS8zSFMwNG41RTk2?=
 =?utf-8?B?cFAvVHVZVm82Uy82cDVmQ3R1QnRGZ2VTK0R4aFRyMis4d1VKZDQzMFM2NXRI?=
 =?utf-8?B?WGRhNVdGMWkydDk1d1JCaGxTUG0wak5BbzEveFFVek9wMlV2UnNsc3BPb3gv?=
 =?utf-8?B?ZlpDWEh4QW9EWmxESmtxWjkvcmJkU1R0am1reFJNZWtaTlZzOGlXa25BSDVv?=
 =?utf-8?B?TmR6RDgrdTNzazdnZU9sNUZUUmxEK2FHZHkxTExBcysrcHcxVEZZZlBvSzg1?=
 =?utf-8?B?RzU2T0lFUTFwVFl0MzR5WUd6Zjl4ZGVtbVFyWmZxbnVZOSs3WHkvdG5LbUQr?=
 =?utf-8?B?SmU2Zy83T09mWGx6MTNGQkNTQWZpRytKTzhrT2RJWWl6c2hMaEFKVkNaMlhR?=
 =?utf-8?B?WldlUTk4emdiZHJhZGlkZ1o2dXk5bmVjU1BRaVlFaU02djNtSTF4UGc5OHhQ?=
 =?utf-8?B?ZEs5QTN3WFBiUUEwQ3ZqVmlWQUNoY2NJdEZvUFN0dEdIMEhjQTZDUWFWcE5s?=
 =?utf-8?B?Rm83OWRWYlZ1QnpvQ0VsK3hFZWhiTXV3UmdPMC8xcjJDS2tRRWVEa0hNZzVn?=
 =?utf-8?B?U3g1dXlYY09NQnVhUnk2Z1NLSXdnTzNvNlJFVFcxellCQUNyemFHNkdnNTYr?=
 =?utf-8?B?aXpTN2ZTUU91RGtGdHlCV2Q1aGpwMlFPZzAycGNXaEdsMlpwcnhlTjVDc2Zn?=
 =?utf-8?B?VlA1Y1pUZ0pLaW90bkl6K2Mrb3V3OCs5OG91SWpyRmRBajNqYnlhNEdGdWY0?=
 =?utf-8?B?eGxwb05mRzlueVhXRm1IQ245bStnSTdXZE5odHh5Z1dzdjdwUVZ6QzZWY2Jx?=
 =?utf-8?B?eEY0a3lzYkJpQWRSUzU0UEQ1VUkvN3ZoZlFSSzNHYlM5akpJVGxXbUxNbXBv?=
 =?utf-8?B?ekRGSSszTlNsMXBHUmlRQlYrVHlkc0JHT0E3bE9vVEtGZnJEaHh2NkJnNE4r?=
 =?utf-8?B?U2FnclpmUmNtaUovUkh2ZHBjYmRwMkFiWW9Deit1eDJneGNoSWlicTI3Tm9M?=
 =?utf-8?B?ejZiWU1MRnA5a0tUNm1wa1FBZFh5SEpvcUdGbnpDWWtXblg4YlVBTk1wdjYy?=
 =?utf-8?B?N013ZGpmT3k4RVRqNlE5Q1lLVS9DVDFzUFAzQ0c0czltZ2ZPeUNTZTNHR2VQ?=
 =?utf-8?B?OGVZVVh1dVZHZllJVEoxWEVZc3V2MDN5a2pFdjNLTW1iN1pNS2JzTzJsS2s3?=
 =?utf-8?B?RUV0QVVGYjZQVGNrZXZ2WTlRMVgyOUJKQThXZFBUQk1BbkNmQlpzWlBIN0N4?=
 =?utf-8?B?WVdwNUFrd1VzVDF4c21JUW5TRnJPZW5UV2VSMmlQeUJRTUVtTFJjNXhLKzBx?=
 =?utf-8?B?aENTMXF6Q1doZVU1eUZLZUpGdksvSm02NXVTQ1BvV01IN1ZjdVg1UURzQ05U?=
 =?utf-8?B?LzJBS2hPTitKZm9IbDhlaUM5dGVHR1NqcnBoVTI3Y1lLQjg3T0JOamtUWmNW?=
 =?utf-8?B?R3VjU010Sk1rU0JVaDJWT05zd1FSM0xzckViRThKT0lJK3BHaVdUQ2crMUtZ?=
 =?utf-8?B?YWpkUW42R3ZJOWdFb01ONm03ZGpEMXcwNHJKTkhEenNpU0N3ZG90M1RmL2tL?=
 =?utf-8?B?Q0xCUFgzSnBJNHp5a0d1QUV2R0dwQkJpNnE3YVkvTVpQVjBQUUxaTEpFckRS?=
 =?utf-8?B?cGhPcGFobkpIM3g4WUFvUVA5V1dTMzhSby9QR2ZPdUd6YWlETWdMR09Damh0?=
 =?utf-8?B?bDZLQTBpRjlBNDRuMUlkZFRtaDJHNmszTWs1eERKQml5d3ExbEJVbmpJR0xo?=
 =?utf-8?B?TjA0L2pWakJ5MDlNUnpCVWxtWm5pQ2xuRTBQR2V1clgyWGwyYXVEUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 802b4ec1-9583-465d-619d-08df4f79b72c
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB634945.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:09.7117
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a5KHRI6GBur0nsTgOrwW0vYVkn5MDdM4xjPV3o0N5sryilGAtl5fpNQ875KjhoIRCIMe5ej1ANYle3KDOCNqRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9564

Currently the sg_table is used by dma-buf exporters to describe the
range of physical addresses to map to the DMA API. This is then passed
directly back to importers.

This is problematic for a number of reasons. It exposes exporter side
information to importers and doesn't have the capability to describe
memory that isn't backed by struct page which is what MMIO such as PCI
BAR needs.

Add the dma-shared-buf as a library to handle this. A new type to
replace the exporter's sg_table, struct dma_shared_buf, is added
to describe a range of physical regions for mapping by the library.
dma_shared_buf_map() can then be used to map this for a particular
device.

The mapping function handles either direct P2P mappings using the PCI
peer-to-peer core if a p2pdma provider is listed, or system memory
otherwise. This allows dma-buf exporters to use common logic to
create mappings instead of open-coding it which is hard to get right,
especially for P2P cases with complex routing and IOMMU requirements.

This is kept in a file of its own as none of it depends on a DMA-buf and
it could be a library elsewhere.

Signed-off-by: Alistair Popple <apopple@nvidia.com>

---

This is supposed to be used as a library for dma-buf exporters/importers
so could be moved. I don't love the name so happy for suggestions or
alternatives.
---
 MAINTAINERS                      |   1 +
 drivers/dma-buf/Makefile         |   3 +-
 drivers/dma-buf/dma-shared-buf.c | 138 +++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   |  77 ++++++++++++++++++++++
 4 files changed, 218 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..679986e43aca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7879,6 +7879,7 @@ F:	include/linux/*fence.h
 F:	include/linux/dma-buf.h
 F:	include/linux/dma-buf/
 F:	include/linux/dma-resv.h
+F:	include/linux/dma-shared-buf.h
 F:	rust/helpers/dma-resv.c
 F:	rust/helpers/dma_fence.c
 F:	rust/kernel/dma_buf/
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
index 000000000000..75ab08828ee8
--- /dev/null
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * struct dma_shared_buf. Memory described by its owner as a list of ranges, to
+ * be mapped for whichever device needs to access it.
+ */
+#include <linux/dma-shared-buf.h>
+#include <linux/overflow.h>
+#include <linux/pci-p2pdma.h>
+#include <linux/slab.h>
+
+/**
+ * dma_shared_buf_map - Map a dma_shared_buf for a device
+ * @dev: The device to map for
+ * @shared_buf: The memory to map
+ * @dir: Direction of the DMA transfer
+ *
+ * A dma_shared_buf with a p2pdma provider goes where the P2P core directs it.
+ * Bus addresses need no mapping at all, otherwise it is mapped through the host
+ * bridge like system memory with DMA_ATTR_MMIO. Either way the ranges are
+ * linked into a single IOVA when @dev has one and mapped one by one otherwise,
+ * so the result holds one DMA range or one per range of @shared_buf.
+ *
+ * Nothing of @shared_buf is referenced once this returns.
+ *
+ * Returns: the DMA addresses, to be released with dma_shared_buf_unmap(),
+ * or a negative error value wrapped into a pointer.
+ */
+struct dma_addr_list *
+dma_shared_buf_map(struct device *dev, const struct dma_shared_buf *shared_buf,
+		   enum dma_data_direction dir)
+{
+	struct dma_addr_list *addrs;
+	size_t mapped = 0;
+	size_t i;
+	int ret;
+
+	if (WARN_ON(!shared_buf->nr_ranges || shared_buf->nr_ranges > UINT_MAX))
+		return ERR_PTR(-EINVAL);
+
+	addrs = kvzalloc(struct_size(addrs, ranges, shared_buf->nr_ranges),
+			 GFP_KERNEL);
+	if (!addrs)
+		return ERR_PTR(-ENOMEM);
+	addrs->size = shared_buf->size;
+	addrs->nr_ranges = shared_buf->nr_ranges;
+	addrs->attrs = shared_buf->attrs;
+
+	if (shared_buf->provider) {
+		addrs->attrs |= DMA_ATTR_MMIO;
+		switch (pci_p2pdma_map_type(shared_buf->provider, dev)) {
+		case PCI_P2PDMA_MAP_BUS_ADDR:
+			for (i = 0; i < shared_buf->nr_ranges; i++) {
+				const struct phys_vec *vec =
+					&shared_buf->ranges[i];
+
+				addrs->ranges[i].addr =
+					pci_p2pdma_bus_addr_map(shared_buf->provider,
+								vec->paddr);
+				addrs->ranges[i].len = vec->len;
+			}
+			addrs->bus_addr = true;
+			return addrs;
+		case PCI_P2PDMA_MAP_THRU_HOST_BRIDGE:
+			break;
+		default:
+			ret = -EINVAL;
+			goto err_free;
+		}
+	}
+
+	if (dma_iova_try_alloc(dev, &addrs->state, 0, shared_buf->size)) {
+		for (i = 0; i < shared_buf->nr_ranges; i++) {
+			ret = dma_iova_link(dev, &addrs->state,
+					    shared_buf->ranges[i].paddr, mapped,
+					    shared_buf->ranges[i].len, dir,
+					    addrs->attrs);
+			if (ret)
+				goto err_iova;
+			mapped += shared_buf->ranges[i].len;
+		}
+		WARN_ON_ONCE(mapped != shared_buf->size);
+		ret = dma_iova_sync(dev, &addrs->state, 0, mapped);
+		if (ret)
+			goto err_iova;
+		addrs->ranges[0].addr = addrs->state.addr;
+		addrs->ranges[0].len = mapped;
+		addrs->nr_ranges = 1;
+		return addrs;
+	}
+
+	for (i = 0; i < shared_buf->nr_ranges; i++) {
+		dma_addr_t addr = dma_map_phys(dev, shared_buf->ranges[i].paddr,
+					       shared_buf->ranges[i].len, dir,
+					       addrs->attrs);
+
+		ret = dma_mapping_error(dev, addr);
+		if (ret)
+			goto err_unmap;
+		addrs->ranges[i].addr = addr;
+		addrs->ranges[i].len = shared_buf->ranges[i].len;
+	}
+	return addrs;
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
+	return ERR_PTR(ret);
+}
+
+/**
+ * dma_shared_buf_unmap - Unmap and free the result of dma_shared_buf_map()
+ * @dev: The device the dma_shared_buf was mapped for
+ * @addrs: The DMA addresses it was mapped to
+ * @dir: The direction it was mapped with
+ */
+void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
+			  enum dma_data_direction dir)
+{
+	unsigned int i;
+
+	if (addrs->bus_addr) {
+		; /* Bus addresses: nothing was mapped */
+	} else if (dma_use_iova(&addrs->state)) {
+		dma_iova_destroy(dev, &addrs->state, addrs->size, dir,
+				 addrs->attrs);
+	} else {
+		for (i = 0; i < addrs->nr_ranges; i++)
+			dma_unmap_phys(dev, addrs->ranges[i].addr,
+				       addrs->ranges[i].len, dir, addrs->attrs);
+	}
+	kvfree(addrs);
+}
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
new file mode 100644
index 000000000000..53f506e0cc85
--- /dev/null
+++ b/include/linux/dma-shared-buf.h
@@ -0,0 +1,77 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * struct dma_shared_buf. Memory described by its owner as a list of ranges, to
+ * be mapped for whichever device needs to access it.
+ */
+#ifndef _LINUX_DMA_SHARED_BUF_H
+#define _LINUX_DMA_SHARED_BUF_H
+
+#include <linux/dma-mapping.h>
+#include <linux/types.h>
+
+struct p2pdma_provider;
+
+/**
+ * struct dma_shared_buf - Memory to be DMA mapped, as described by its owner
+ * @provider: The P2P provider of all of @ranges when they are MMIO, NULL for
+ *            system memory
+ * @attrs: DMA attributes to map with, eg. DMA_ATTR_SKIP_CPU_SYNC when the
+ *         owner looks after CPU cache synchronisation itself. DMA_ATTR_MMIO
+ *         is added when there is a @provider.
+ * @size: Sum of the range lengths
+ * @nr_ranges: Number of entries in @ranges
+ * @ranges: The ranges, in order
+ */
+struct dma_shared_buf {
+	struct p2pdma_provider *provider;
+	unsigned long attrs;
+	size_t size;
+	size_t nr_ranges;
+	struct phys_vec ranges[] __counted_by(nr_ranges);
+};
+
+/**
+ * struct dma_addr_range - A run of addresses in a device's DMA address space
+ * @addr: Start of the run
+ * @len: Length of the run in bytes
+ */
+struct dma_addr_range {
+	dma_addr_t addr;
+	size_t len;
+};
+
+/**
+ * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
+ *                        space
+ * @size: Sum of the range lengths
+ * @nr_ranges: Number of entries in @ranges
+ * @priv: For the owner of the list, which is whoever called
+ *        dma_shared_buf_map() or built the list itself
+ * @state: IOVA state when the list was linked into a single IOVA
+ * @attrs: The DMA attributes the list was mapped with
+ * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
+ * @ranges: The DMA addresses covering the memory in order. For a mapped
+ *          dma_shared_buf that is one entry per range of it, or a single
+ *          entry when it was linked into one IOVA.
+ *
+ * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
+ * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
+ * the list to reads @size, @nr_ranges and @ranges and nothing else.
+ */
+struct dma_addr_list {
+	size_t size;
+	unsigned int nr_ranges;
+	void *priv;
+	struct dma_iova_state state;
+	unsigned long attrs;
+	bool bus_addr;
+	struct dma_addr_range ranges[] __counted_by(nr_ranges);
+};
+
+struct dma_addr_list *
+dma_shared_buf_map(struct device *dev, const struct dma_shared_buf *shared_buf,
+		   enum dma_data_direction dir);
+void dma_shared_buf_unmap(struct device *dev, struct dma_addr_list *addrs,
+			  enum dma_data_direction dir);
+
+#endif /* _LINUX_DMA_SHARED_BUF_H */

-- 
2.54.0

