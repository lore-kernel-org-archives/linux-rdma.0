Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108861;
	b=a5ontuDS76UQ78FBsy2pzEtdktfCzz95Mb1RplFmNtklNtCB33H0q0Fiy30CnhHA9F0/
	 JWn3htMDqOm3hi/IrcoDovAC7K+emhyjbUvBcjC+4yqNatid7YrQRC7+OypchDbQBmf5s
	 K4zzsDqwymhUaSRzwkL8nn6FcdDmMSCyaCqvN8XpN/xzAn8A+YP4bTVuYaKZS2wGmPMvi
	 ROmMFjMH+wobWNRAKd2s+tRB/EKnsNyTEBKB0lLPP0fFIgdCzjtf5h2LZF3+o3AlQPPx/
	 hX5f7q22mfwpaNTlRg/LDBLQgmFXdaMciqGQCJQbla9+bQg0IGZdbss+WuldS9I5cVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108861;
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
	bh=DRKuXODq45wfZYBy+fFsoOnZCBiVKRK7N44qHlYyqUc=;
	b=alRG2QGD1Cqg5wWg2+/2QOtC9qz/FtuNT0T3nQBtBJ+Y93nF0umwSUpiIMxW4JKerbM9
	 M4rhA1yC6Tg6ZagEIiEox8HMpiyu16LC5MsiXGWdzKx71DbFsm2WoM/DbIOJRMdTRemyY
	 Mq66R6gZ0XwWhJ9BXWAWK2OdYtGquWzdC/TBvYvHEfp/Tpomqp8sS/8TmqIv8FQRcLQB9
	 ByjBSYtcqA6DmE16hT+5E2mhyPj/tLSVzmJSV8c6Pl+zWWWYk8Yo8/qGfTETGTGvxlGWT
	 dQwD/sT6powOdb9lEaU2/rehliHhPPDU+1h0NNPE1Fruz6ltCiBrLjb2MnHr3ud0/BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UCk2ZOdi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF921606A68D;
	Tue,  1 Dec 2026 07:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF921606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UCk2ZOdi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SZKfdq1SKqit+dZll1UdDBotFCuv+/FhRecA/Ji7xVKTeFJv1Qfju5oxYkpXz6S0vmgsqfa5P7zp19qCV2vKLv2t0qz6sX2RLsZ0RZF+l6nqX31eyO8O5xKKIp8ip+8/K7fNR2Bgs2VcadeNfsaJn6G/gBnIpvqt5+gVYBNeFb+OPp2edfrZgPrZDPrtky34f8QpjVI2kdIkd/75wZA7SjzQfyeDvEkKTcItZyJ71FVxApgk6l04QleaZliWGz5gfouFl/1iZFYoCxobpr5B8tiGRUFJhR43INnIhJjNhtA9PyhlY0uX/NRY0NNWJzFaqTw7L1kfIoYUrbWnMtG0Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DRKuXODq45wfZYBy+fFsoOnZCBiVKRK7N44qHlYyqUc=;
 b=rgZOPsewz2kBDBOClKxqVSqvxFO8kC9KPshO5FwAEw3eGA/6dK1iMj+ORkux0MymovF7SieiuqBprtUyD2PUIFqmZx1u3Ygrmz8+XGJsPqudAS6vSqa5F18lZGp6niMAKoH0XWqUQvkEKfOvJXOMKH12tWTmDnrSVKnnsLKs9yCT2iy09+KDs2QYXtTuRCbgWhsCMPPZAkj+1oJ03ikY4zMKxgAUbxZB2H826aGA9GeI1l2RSA7RsTNn9d7FIs80JaR/k7HJgeMqtI+itEr4qkfZosn57kfwIE96Z6pCzUBn3kFG36jvb1T3vOvoW4YrufTRvxiJZvDUP1Gw5lNDXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DRKuXODq45wfZYBy+fFsoOnZCBiVKRK7N44qHlYyqUc=;
 b=UCk2ZOdivfLZLNSWfS81EQrIR1YyReizwqgbAdhgCNa2BX3spsp4lRiEa51/+xfw8bV7ZRnjNLLy8sZeq4RUsUQQPfyrIFkzn1LIhUWzB7D2vmAge/9OVqHNg1WqmdV2aRA2kCMpD8xYERd/zEIqTzXv+hTL/SfcOII1xb3okBof27GDN4fN833P2kmuGkwhuX2FaqtbqfGgsd+9QpXxhwQjt7Zn469hTEnrdx3lCy202qveVeWmopJ0pMEDzGrcqcp3KjaltTWA8zBiXxnaBeP3Tjn4KKcwx+vymSGLQfGB3f+Xm9AMBQZL6d7Yna3RgK8BM+upN1ba3F4yWVvcoA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:26 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:26 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:21 +1100
Subject: [PATCH RFC 05/16] dma-shared-buf: Add dma_shared_buf_from_pages()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-5-b672717c7fc9@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=4128;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=iJzk6wI0MvTNVMeHTmOVDziI5ugssXB61Fjx7zrkG8k=;
 b=GzDhorgH4fkQb7uz8AjwHlfFNzcSTwuRp7M+XCcYRW9snL8seDFUMzwdvriOp6wpYG/cQlVm4
 hMY8bvMDxv7DtuyfKQRqWNep499zVKJ0yLJNl39RvCQsfWId/wVvHQI
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0131.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:209::12) To DS4PR12MB634945.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: c8376133-8074-4d39-6732-08df4f79c147
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261022113327099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	7eu9pdQiaFE8IWfvaPh70d0FoZcyd+fTV/XRAQhdImwUnYZYTVMvlk2hm4FuVU+nNMtOtuSZmbdBTt1hFM1V7uMihfKJx6RfvE23nsm9OJVtyK5p/SwBTF4jvGl6M8ZLYzFp7i/iWhgO8LLx2C737deOe+wHqSmGp61cy9/ZUsRZHcko+sGYiT4AjJIFHzxwn6xadkm4wkJLEWxdFvM8U+EB5Wo/TJ/9oRSGtn1xdVrWGz7X9Pvgh4LsWZBErAaN4eGa6q70U9bsuQlL7r/7xXHQ1Or9LvhR15cFy0lweyo2391a5jCY5wBXKuw5tjr3eD6i/yl+Nk7Nyua5PCbtgsntovMQB4+vv/e60uaKci1Nd2llWW0PZ4gMz7DMQMnV1FCRdH96uUIikHUBpwrS6h/7O0QE9p9tHrOkJp46sVsGk7pkA2L4HLlGH/I2/tptF4rlVBQtUSAHzrdHQqoVctj91NVSACxGHdScxGN7T2MIttVlIYhGU/8u0V3zqfL7umUWxqfYCMdkfScwNVRIOuo+95z4jI+U22Zft9HzCIX7RQoHiLDB2utkn1E7asZi6R9mybDXO60tvo+G6bMy3xuj/6WNTFqq/ExWqKbeZdaMQgeoiFBGCqSJm6Qv2o8hiDAoW0KMO60XSZDg3IgedIKrCmgk0FQ9nSLnRvLuMZ2GfK30EPa1dRe9u9WdqwWdCUQT1IOe1VNv7OiRP1dp7Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261022113327099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aUJzaUJyOXNYZWVSZ01IOXVRcDVTMWZ3N0lzOWQrZ0FqTHNEZitSSkFQQkE3?=
 =?utf-8?B?NTE5Q2h1c3hmcjFXSGJMT0pZd3hEVk5jemgwSXBhWHpGcWljK0tCY3NVSnMx?=
 =?utf-8?B?YVR3TkFGdHlPSzF3N2YrYjVYSEhJdFJjcE4vdnRrcExLaWgrTGtVMDZSZWVG?=
 =?utf-8?B?R1NBa2lRVHBrNDN4U2hRZkhOUmxmdUMySTNZWmdSKysvd0k0NVMyeEgrUTdD?=
 =?utf-8?B?OTBpdE5zWW8zOUZjdmUvb1U2cnRKeWlNTkx5MWlBOThzbHhhQUlMNUpwbEJF?=
 =?utf-8?B?K3dHbzhFN21XNXRheTZKRmtFY0pWdVc1eDRvOHJkSlAzTFNJbmpzbWo0OFNF?=
 =?utf-8?B?dGoyZlI1NXlKMmFPQ3U4Vmx2TmNGUE44UjZqaXN4TWRxbmxkcGQ4RlJLZ1cz?=
 =?utf-8?B?RkN2c0NoRWtiTllrZXQ1d2pMQisxZ25SQkFTODM5WXh6VDVUMnVHeE85Sit6?=
 =?utf-8?B?VVIxOXkySjc3dEJYU05QSkx6UEt0dXZUT2VQVmJUNzVnK3R1MCtJcjBnaG9u?=
 =?utf-8?B?cGp6WC9IbDJ2Nm1QSUFONEQwNmZXZlRiQW00Yk80aEVzZ3I0Rml0c3VhQnhZ?=
 =?utf-8?B?QWpLWDBLNFpJeHlpSkRsQUYvSU43MGQxNmNaOTN5VFM3dW9tcEtpa2RxVHhM?=
 =?utf-8?B?MUxuMmNnMEhuWVQxVWl0bEdGcXNTemJnS2s3RTZHck9BY3RDNk90aEhoM3do?=
 =?utf-8?B?dkFOZVcvaFJCSWNwRCsvd1cvTHdwc3MwU25IQkxXNDk3Q3R2dERNMDJjM2x3?=
 =?utf-8?B?aVkzT3VXSGpjTExIZ3JXMUZPL2NHU2JkZGY1L3Izc01XTEtyVzdpNkNLcEhI?=
 =?utf-8?B?clBSYlVaVVJNMTRFY2hnZjlwUGw5Q3JqdFFVcGRtVEhNTG1XVExELzk5Zzk1?=
 =?utf-8?B?ckZVVEtaQjVxeWNrQzBWV0I0Y3MrYUFtZm9XaitMejlSb0lMdzYyYVRwakdF?=
 =?utf-8?B?aFFXZHhhV3JIZTZId3FEb0VZSmNWUmZ2bWp1N0NWQVRpTEVuczBKQVZKdUUx?=
 =?utf-8?B?MllKNy9uWERYcEkyZVg1RVd2bm01ODdPQkFiQnZvaXJ0Qkh6K3BhM1IycnBm?=
 =?utf-8?B?Q3BYT1JEM0RzNHBYRTk1aEdXWmtFOFgrYWFSdHg5eDNNV1ZTV2duaC9lM1Aw?=
 =?utf-8?B?Vjk1M3c5eUFIZytRZWsycnZQKzhKV21Ea0JPN09BNG1wby9HZGN6SG53ZmRv?=
 =?utf-8?B?cjBzYkdlWWc5Q1Bla2N2WGRBT3pDRXEvOEhEY0hiSTZOaU8xRXdBc0s5aVZT?=
 =?utf-8?B?c3dFbXo1SVAydlNUdDAwa0pvcFNYeFZmTmU0aW9zd1hac3ArZEgzd09Ua0I1?=
 =?utf-8?B?U0VlZEF3WkZQYjZrU3Q5NHAzV0VDZng4NTd5T3U4c2dGaEl1T2NUYzM3NWIx?=
 =?utf-8?B?cHdLaHpSdmd4ekpqQzNhUGFtZjhSaThRN1pQanh3eEpmcEtROHNmWHVNaTNh?=
 =?utf-8?B?T2xrcy9XYmE2UEsyVkQ2S2g3YkVsQzBJb2ZvMjRkbk14ZWRDam95VkNxd0I1?=
 =?utf-8?B?SHdpUmlqWG1icnJlSHpoSTBQdVNYdGYxNEdBRS9vTmtSb0R4ZDZtOUptTy9N?=
 =?utf-8?B?WTQ3MDdRa0JrQVI1MERTMUU2TzgwbytBVWsyZ2lFS2VGNWxjeFl5RC91WW5B?=
 =?utf-8?B?V1gwMkRrWUJsVUNMcXFUdFJQcEZzcEZtaEhiMFpIZ3BkMFFMcnVHNnZvR3po?=
 =?utf-8?B?bXE5V1pZWmlXdG1mSGZPT3RSdWlzTEFDbHhMTVZ1YlpiSmUySEJrUzl5Q2cw?=
 =?utf-8?B?aVMxRlZDSlE3endEc0hHbDFmMHZnU0VYKzVzeTJ6RXR5Vkc4NXJxTXhMR2sz?=
 =?utf-8?B?TVp1NFVCRnZSNEowSFdMVzJJQ1dYNWRhZnVGeW1uVkoxVWtFUDBBZzdXVHYy?=
 =?utf-8?B?MW50MHczREd6aUMrRk1KNy9uVTBiOUhvS1MzQXpSRTVIcURBaDhIY3J4dzha?=
 =?utf-8?B?ZkVZVjh5Q0JWd28rQkJHektieFIrZi8rS3llNXhGWlE5WmIyU2pVWk1wV0dn?=
 =?utf-8?B?NGlaK1FGWWgwR2hFUDBubUJ5K2JpWFJZMXlTcGJYTjZZT0l6NWdUb2lJTmZr?=
 =?utf-8?B?ODA5dkorcUlsYlZBZDRuY1RYSHNHcUJLT0lDcmtSK2dhb2JNaGs1V041cm11?=
 =?utf-8?B?RlBOZ1YxTm13N0orWDUwQWs1MWI3alBUZVFzSWMzQW43NW5WaG4xMzYxeC9C?=
 =?utf-8?B?bC9lejg1Q0RRT05rOEFMTkxMdW1PdXUydkZ1RS8zOU1taTdsT2xLZzJmdy9W?=
 =?utf-8?B?enRBM0RWd0QwaFNhUUxJZ3AxYmdrdVFxTjNPTmcwS2d4a0VUcUJra1pxc29E?=
 =?utf-8?B?QU9NM0J0NXFPNm5TaTNTcUxHYXZqUmR6MXp4dzJ6ZG4rci9Ndmx0Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8376133-8074-4d39-6732-08df4f79c147
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB634945.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:26.6345
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /zgSk5LJ56Mr3C6iMclzf+Rn9sjgRG1KXuFilcisumGMw5o2rcXAyB4a45Bk/3xAaEP36CDNuncPCTg65w66Mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

A struct dma_shared_buf describes the memory to map as a list of ranges.
The DMA-buf exporters handing one out so far export MMIO and already
hold their buffer as a few ranges. However many exporters, most DRM
drivers among them, hold a buffer in system memory as an array of pages
and each would have to open code turning that into a dma_shared_buf.

Add dma_shared_buf_from_pages() to build the dma_shared_buf from an
array of pages. Adjacent pages are merged into one range, the same as
sg_alloc_table_from_pages() does for an sg_table. The dma_shared_buf is
a single allocation which the caller frees with kvfree().

The length of a range is not limited. drm_prime_pages_to_sg() limits a
segment to dma_max_mapping_size() of the exporting device, however the
limit that matters is that of the device the dma_shared_buf is mapped
for, which is not known when it is built. Only dma_shared_buf_map()
could apply it, which it does not do yet.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-shared-buf.c | 53 ++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   |  3 +++
 2 files changed, 56 insertions(+)

diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
index c346d4c05de8..7e198d0b17e8 100644
--- a/drivers/dma-buf/dma-shared-buf.c
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -6,6 +6,8 @@
 #include <linux/dma-shared-buf.h>
 #include <linux/align.h>
 #include <linux/iommu.h>
+#include <linux/export.h>
+#include <linux/mm.h>
 #include <linux/overflow.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/scatterlist.h>
@@ -293,3 +295,54 @@ void dma_addr_list_free_sgt(struct sg_table *sgt)
 	sgt->orig_nents = sgt->nents;
 	sg_free_table(sgt);
 }
+
+/**
+ * dma_shared_buf_from_pages - A dma_shared_buf for an array of pages
+ * @pages: The pages, in order
+ * @nr_pages: Number of entries in @pages
+ *
+ * Builds the dma_shared_buf for memory its owner holds as an array of pages.
+ * Adjacent pages are merged into one range and it has no p2pdma provider and no
+ * DMA attributes, which the caller may set afterwards. The pages must stay
+ * where they are for as long as the dma_shared_buf is in use.
+ *
+ * Returns: the dma_shared_buf, which the caller frees with kvfree(), or a
+ * negative error value wrapped into a pointer.
+ */
+struct dma_shared_buf *dma_shared_buf_from_pages(struct page **pages,
+						 unsigned long nr_pages)
+{
+	struct dma_shared_buf *shared_buf;
+	struct phys_vec *vec = NULL;
+	size_t nr_ranges = 0;
+	unsigned long i;
+
+	if (!nr_pages)
+		return ERR_PTR(-EINVAL);
+
+	for (i = 0; i < nr_pages; i++)
+		if (!i || page_to_pfn(pages[i]) != page_to_pfn(pages[i - 1]) + 1)
+			nr_ranges++;
+
+	shared_buf = kvmalloc(struct_size(shared_buf, ranges, nr_ranges),
+			      GFP_KERNEL);
+	if (!shared_buf)
+		return ERR_PTR(-ENOMEM);
+
+	shared_buf->provider = NULL;
+	shared_buf->attrs = 0;
+	shared_buf->size = (size_t)nr_pages << PAGE_SHIFT;
+	shared_buf->nr_ranges = nr_ranges;
+
+	for (i = 0; i < nr_pages; i++) {
+		if (!i || page_to_pfn(pages[i]) != page_to_pfn(pages[i - 1]) + 1) {
+			vec = vec ? vec + 1 : shared_buf->ranges;
+			vec->paddr = page_to_phys(pages[i]);
+			vec->len = 0;
+		}
+		vec->len += PAGE_SIZE;
+	}
+
+	return shared_buf;
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_from_pages, "DMA_BUF");
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
index 62e614b50771..0d5dadc8de5b 100644
--- a/include/linux/dma-shared-buf.h
+++ b/include/linux/dma-shared-buf.h
@@ -11,6 +11,7 @@
 
 struct iommu_domain;
 struct p2pdma_provider;
+struct page;
 struct sg_table;
 
 /**
@@ -81,5 +82,7 @@ int dma_shared_buf_iommu_map(const struct dma_shared_buf *shared_buf,
 int dma_addr_list_to_sgt(struct sg_table *sgt,
 			 const struct dma_addr_list *addrs);
 void dma_addr_list_free_sgt(struct sg_table *sgt);
+struct dma_shared_buf *dma_shared_buf_from_pages(struct page **pages,
+						 unsigned long nr_pages);
 
 #endif /* _LINUX_DMA_SHARED_BUF_H */

-- 
2.54.0

