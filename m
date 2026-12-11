Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978000;
	b=eGfNSUp4Gx+y9evTYsNVRDo96dx/+DNyXpRei6WoMSECocYh5PihspH7HNsT2jhv1PFb
	 ZTgMLKOaCoysfnzJJGKusF5M4GBj9LLD7p+++PGsKV3OAffCuXIuC9Z3ZFsfNoEVvWfak
	 Xk+Ba+atHBb0pk1wuP3pzwhOSJsAh+vHkXrFBdt08ClKZAOXh2997iWvSlkw4zYssBLRk
	 N8Td/XxeXPhG2shWFRNjCvXmOZ4an/sluYvZk5a91EqgDFBgRQ7eKvOYsA2aINGi2e2ya
	 rYt8dRK+JKT91xSJ3H//4xhgmayCTHBGcAvnYknuethBfr4Ixuj/zMC9IIDVP7kbwbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978000;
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
	bh=k7DKIrcGs/qsB/uSovn66aeWhGcbbzpVcnlFAwhuIa0=;
	b=4x9EHURXPc42R/OCBU8BNZgJ9tPNmG8uG9ymgg/OaC9s7oIr5zeRIx82suHyBwaTF7ru
	 qmrJ7K3KYpn/LBVZR4lpqdqYP1CekihIASmnMyUK0BFMb1RMBkC71EtBk1GoT0Cg/nnep
	 mgWVh/a60Fxr2JHXCYgqg05QJP46CHg8atCeXmWSz01BWLTVpZSQCRWLRPKtYHD8zfIT/
	 yQIrdFnTG89ZzxoqCoet/Sho/mSUc8TOagoj7/uKm34MqEGyRvQPjEPSMJBwGCy794gHL
	 +h98Jlz0ZJgGdOxKn0nLMFj13nNNUbw3n8XjNtzpA2xzsGbQPgfNMyAugfKesiOYbUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dZAWxZPa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC3F606A33A;
	Fri, 11 Dec 2026 08:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC3F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dZAWxZPa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A3ZEwDZReBDA4GEKcwKDJYaj3hzv9DixftFjfn2WPHqekj5S1TUEwAYYw3Wp6S6jUTmvHb8IFrSAw+bfaiKnTqfNYZkkrBQerBI/szATZNCL8upvBJwseb2HPWRKaVNJTyMpE3K1vSUA6a7xufamoJHXi/s1UlUnB8HxS03zuWQXdMkgi6/E8PqqrkvDnHAUDjccQIXf8bMfLOaDo+xzIypmXdIdJZEWai7lfp1A9NqZcTe/ICt+QAK8sroBcUOEUJG5AWYBEM5bE21ciOlxpuEAkGKYov6bRIGmNaV4gC1RrlTCP2lLqX7GS6oWEnFxnmdKvKrHx56gfekXGsfFBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k7DKIrcGs/qsB/uSovn66aeWhGcbbzpVcnlFAwhuIa0=;
 b=ZMwD6bMLsnym4cYrWKBC96eJKvLLammbQBbTa4dnDgkvkC6jqjsNq6DnzFy5uKaU0SOy2I6v7zLUVEOn06yT5oL1w4g/Jxo1Zy1PnoB+xJTKLvWHekeHOKKBXAO69RVQh+PyOpgal7ak6VQJ3FvqvyPC6cT60z7Nsy/LW+fzsIVDQaYZMaMMjo6Y/lAM1Ic0RjayAtrCtR4oAxl2ZfSpobJfeTL/VD6eTKA6m+uqu1e7fr5qYGvyY2t6J+JEUHHwO92AaMOkYDZFqZ2NIlcQAEImhhpENy+YKAmCZ1yp6A8yq6QmgB1zqtCtyk5b4dZYk2faotFG4LbmfXlk5vfs6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k7DKIrcGs/qsB/uSovn66aeWhGcbbzpVcnlFAwhuIa0=;
 b=dZAWxZPaxywBw2KKNRFOel5A8uS3V3k/keR1TV5n/dcANb0Wv+EV0XoKgJOdRKEZ6PA6XCjYnMV6vKbZlrcYn8wgIFSE/Nolmv7UBcuPt5sn0ar2DZwXjO9Hr4iG79+XEGpILyOZss1OAE2TxGaB70R8AD9VW0vFKjwaHppDuo16mP3QXMaBsglCamqLh1EMPgblq2SyFSMim2+cpc/FVwFF1HV5hPrAP8gvt98MQBeuwT5i3pW2EGl+4wx9+DimL0Syq4cOE4Jzyn2VdZ4EN+Q69TuxXoBopBziLycm1OOo0Fr0avv581HgWyRRVy9S2JKwbxYGDu/D/V3QIUXtKQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:33:01 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:01 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:01 +1100
Subject: [PATCH 05/17] dma-shared-buf: Add
 dma_shared_buf_ranges_from_pages()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-5-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=4210;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=S8UeuBJtMVFTX9yWM5Qe+L6HC43QkfuK8zAti0Tn00o=;
 b=9P6MWV+2mlfcsic9UdaCpLlfuYDntap910ksf246C4gDrm9sUzmrx8XtNXKCQydTcroyOBguI
 M3iQ1DPlMzEAYGbxDwvhDL0fnTVndrKVE33dZmrd6pKLY/VyaRtlY1A
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0151.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:24a::12) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 76613848-6eca-4d72-5c33-08df57615e48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261022113327099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EOj5rAKhgP7priNc+lDOxZrIOzuT0qphISpDweXpZBwy8hgzpSK2T14xPT8JXjO1wBJ8Xooeqq4aRPkWJ9mZm+nad9G7Yq9F3PJXvlULCdY1VMF7rKWD/Mm4zZrftPsJ0Yupt/ELFu7DXlApNYN3SH6w0GkQXHYTNrzzlwb3zwJP/hUIYMohjK2eUyuiFXPg6ALatrZF8ujkXSK8h7nDxyiMZgC7lYgl8jRooj/PE+2Qzvn4yLfHPkElckdDXoc/1cIIhJmQcDbRRR4sNrNSZWc3cha6n0korPYWWUEcT8ITNPCzV8wr8Q0SW4qSDeUWd6jH4U1xHVmI3ecew3mEnB73l8s09JxhdTOntz2oyg+qcZ3lcUI21E2Td3GeCzSUC5WGLF4HwJmO78mIw11yrF5n1WSNV6MEsbxoo27q73+aZwIJfEyJ9QCzl9JbBsABH7m1yR6CBc2jQAK//CKS5y9aE3+ZxCkFZ4tpnlkz0tyV78L/DW9bajbb76ktD1RBHzdLwZFF/f8/pl2fZlqa28LdmhHps3SwzOm2Cs10da410zJS5W16wuZiIiyGIMlL1k87yKPYaG4yzNZEuGsxow7/7BvLaPipmtYe2wXtNuiQONRMmhjs6GTrT3zr88mB+oxMxpC5uNGM7iebsaHqxICyQUdts9jM1QEoiSGdRbPl5IxTa04yLxlAqMVNARs/Yy4ciRCXd/kgEiXO4bchFw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RzRpakhiMkZIanBZSGpFemZnS2Q1d3ltZ3lndG84NmxML3I0emsydU0yWE9o?=
 =?utf-8?B?QnRSdTIrV1prMGFyaVdwdGFDQzhzZzFzQWwwWTlWWFIzdlVEYkUydDBKZ2Y4?=
 =?utf-8?B?b1pmSzB6bEo0TG41TVdQZC9QcThoaDRyNXg3MDRtdjNtNzc0elJQUitzdUpB?=
 =?utf-8?B?NWR2VkNQR1diQ2JEd0NUNzhPS1NNcC9GTnAya1UzYmlRK1lhSTBRQ2lKVStJ?=
 =?utf-8?B?QkhUT2RpSkhHYkVJcFVuYm1EeFY0QlRsU0pEZW9wSG1OWHVxZHVWYWxrZDF4?=
 =?utf-8?B?cm5zYi8ybnZGN0UyTklvb3BCRVprK1p1Z3JzT1dLWmthTDMzK3k1RjNyMm9o?=
 =?utf-8?B?VW9Sa05KYVdCRHBINk9VWTRYQ2l2NUZiOEJ0ME9INXhMMGs5bHh6M0dDVzFW?=
 =?utf-8?B?RmlTSWZnMU04eG1mcmdHajRWSkprZVR0WXpTY0hBdWF5SXU0dG1CQnU3ZkZQ?=
 =?utf-8?B?dUNvOTQrL0h3TGFaVkVlMklRMFIrZGo4YllEUnUwTHJndDRMM0hCQy92cW9m?=
 =?utf-8?B?SGFENFU1NWs3Wm45UzUrczkxTk0zaWhUMXArOWROQWIvNE9VYWhsU04wOXRn?=
 =?utf-8?B?ZmNubTVYWUVJaUNIRFczaDBlNVNoRW44NExITWVvS0JFZWhvUmptTlBBc3FZ?=
 =?utf-8?B?STU1KzlYNlpHdmhyUFVvZmo4dDRWY2VBT3ZJeTJMRi9rSWtzTHl6SjA2NGtU?=
 =?utf-8?B?ZWRzS0dsd0ZpdDgwNkk0U0VMUE1hK0ZJaHFRblowNlZyUGF5aWZjMDlUa3Iz?=
 =?utf-8?B?UHplSGJrUUQ2bEhXbU9QTzVha3JMUjJ0eHpZU0VkQzBUQ1ZZSmNOYWNBRGMw?=
 =?utf-8?B?T1BDS2RudHhwU2dDVVl0VEpoTXlJdnJJaHVCbmJKVkNkelJpNnhxRVZhQ1Rp?=
 =?utf-8?B?OGE2ODBERTJJeS9ld1JSdnVHRXhvdmdyNWFnSFE2dlF0V0EwNHNJR3lGY3Fv?=
 =?utf-8?B?L3pYMXdtRC96TXJaWmtTQmtsTjN4dUlEZ1pzbSswUjNJVjRjUThORFJlVVFh?=
 =?utf-8?B?bDJ0YUJoMGZTNklsV3oyQUVidVdxQzhxWWw0eEtJWjZLYnRBNmlJMzdiNHJM?=
 =?utf-8?B?WnlLU0pBcDdlYmpWQmRBUmhaSEhzOEdicS83RFN1cng5ZVg5OXo0aXRyaFZ1?=
 =?utf-8?B?dnl2NmhWSmQyUWVldHpHVWlYV1hqSlg4VjE4cGpzalJwdk5rK2NsRzNTVi8y?=
 =?utf-8?B?ZUhFOHhBSlQyd0s4UFZ6cW96dGVzdkh6cGpvRy9Fc3dhTFRIZFBJSTNhM1l6?=
 =?utf-8?B?NGVNeG8wcFVYeGpuN2NmY0ZqSlhyd0k1SjRXNExrR0o2Vk1MOTJxMDBWOEJP?=
 =?utf-8?B?c3RVMUJTdk9EYzFVTytYR25yMGtURG9aODRZRGoybDdRbWluQW1Zb0JDSGpZ?=
 =?utf-8?B?ejBFZzlMaDdGdUE4UGUrUEVzQ1lBMTQ5aUVwQ0NPSFo0VXNReEhqaUlCcXpR?=
 =?utf-8?B?TzhCYkZwaS9wOFhsQmpmTzdwOHB0cHd2SGxyb1dQeXRmY0RqQU9zNk0vVjZr?=
 =?utf-8?B?OE1vNGwzTzd1NkNEcnMzaXh3QzlIUTFjRGtDUjNUdW1HQ2ZiWk9ubHZGTjVw?=
 =?utf-8?B?V2JwWi9peGRQUExJcjg4T0tQSjJrRTZ2ejZRejJyUXZvYlZNdlRPajFuby80?=
 =?utf-8?B?SjIvcjJ2N3pVMVR1Skt5Q2RCYlh6SXJ4N0t0Z3lqWExLRzNuTkI4S3JEWjh0?=
 =?utf-8?B?U1VBL0Z0MFhvRVRxM1FUWndkRXVRc05VM0FRcE94MEdXc2F6RVRrM0tvTGY4?=
 =?utf-8?B?dExVWGJjbzR4VXFlK05DQ3dIZ0paK2svNFhQenhCVlBMMHRwYjNtMUl5QVVy?=
 =?utf-8?B?eTRIL3RhTTcwZ0ZmcHpBM2dub0ZpaldLTFZsdHppSk94UHZrKzdyOXYvYlRy?=
 =?utf-8?B?NTdhT3hIeURRVmo0YnljL2JsUmlQc3BiREpVZVJESmp4dlVKSkNBREgvQnJi?=
 =?utf-8?B?V216aGFERkY5aDVsMUMxS041TUF5QWN0eDB5dXkwWWlSeGxmNXcwRFltWmU2?=
 =?utf-8?B?UjJ0VDUyQngvQkRLdEF3eGVwR0FUb0dLM2czZ3dnUng2QnFjWC93UzhIdXEv?=
 =?utf-8?B?Q2dEN0tMZmx0NllXaHZzOGNWN3RQSGs4YW5ObWpNSzVWb1lFYWIxV24yT1Nk?=
 =?utf-8?B?S1dBS3BnVjhBVHZ4M0tVU2J0SEFhdFdmUVZyN0k3aTdRUFFoUWZUWXJHY0p4?=
 =?utf-8?B?dEN4endjTWFJWGpzWXZoRTlxZFV4RFpCWFpCTUt1TlNIUnA4b0VkK0VoRXdk?=
 =?utf-8?B?aGhlY2c3OElyd1Y4WDlnbTNxZ0FVMUM2TWEwRFpqbG81d3dzRUJnblRWYkpl?=
 =?utf-8?B?TFZtUUVRc1NpM0lkeUJTN2I3MjJadmZhZkU2Y2xxd3d5OTdTa0hsUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76613848-6eca-4d72-5c33-08df57615e48
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:01.7360
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AOuHsJizdOnvZl1kekbJvGHD5ySgHpg0bQhFa5UNUoYwVyXGpiDd3fT6RYKwv5a5T6F9jTjvGR89fPdaOPLjbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

The dma_shared_buf helpers take the memory to map as an array of
physical ranges. However many exporters, including most DRM drivers,
hold a buffer in system memory as an array of pages. Rather than have
each open-code the conversion, add a helper to turn the array into a
list of ranges.

Adjacent pages are merged into one range, the same as
sg_alloc_table_from_pages() does for an sg_table. The ranges are a
single allocation which the caller frees with kvfree().

The length of a range is not limited. drm_prime_pages_to_sg() limits a
segment to dma_max_mapping_size() of the exporting device, however the
limit that matters is for the device the ranges are mapped for, which is
not known when they are built. Only the mapping helpers could apply it,
which they do not do yet.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-shared-buf.c | 49 ++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-shared-buf.h   |  4 ++++
 2 files changed, 53 insertions(+)

diff --git a/drivers/dma-buf/dma-shared-buf.c b/drivers/dma-buf/dma-shared-buf.c
index 567d01f1b456..8c4ee6e47021 100644
--- a/drivers/dma-buf/dma-shared-buf.c
+++ b/drivers/dma-buf/dma-shared-buf.c
@@ -6,6 +6,7 @@
 #include <linux/dma-shared-buf.h>
 #include <linux/align.h>
 #include <linux/export.h>
+#include <linux/mm.h>
 #include <linux/overflow.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/scatterlist.h>
@@ -482,6 +483,54 @@ void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf, bool skip_cpu_sync)
 }
 EXPORT_SYMBOL_NS_GPL(dma_shared_buf_unmap, "DMA_BUF");
 
+/**
+ * dma_shared_buf_ranges_from_pages - Convenience helper for exporters to
+ *                                    create a phys_vec from an array of pages
+ * @pages: The pages, in order
+ * @nr_pages: Number of entries in @pages
+ * @nr_ranges: Set to the number of ranges returned
+ *
+ * A convenience helper for exporters that can be used to build an array of
+ * physical ranges for use with the system memory helpers. Adjacent pages are
+ * merged into one range and exporters must ensure the pages stay pinned for
+ * as long as the ranges are in use. The caller frees the ranges with kvfree().
+ *
+ * Returns: the ranges or an ERR_PTR on error.
+ */
+struct phys_vec *dma_shared_buf_ranges_from_pages(struct page **pages,
+						  unsigned long nr_pages,
+						  size_t *nr_ranges)
+{
+	struct phys_vec *ranges;
+	struct phys_vec *vec = NULL;
+	unsigned long i;
+	size_t nr = 0;
+
+	if (!nr_pages)
+		return ERR_PTR(-EINVAL);
+
+	for (i = 0; i < nr_pages; i++)
+		if (!i || page_to_pfn(pages[i]) != page_to_pfn(pages[i - 1]) + 1)
+			nr++;
+
+	ranges = kvmalloc_array(nr, sizeof(*ranges), GFP_KERNEL);
+	if (!ranges)
+		return ERR_PTR(-ENOMEM);
+
+	for (i = 0; i < nr_pages; i++) {
+		if (!i || page_to_pfn(pages[i]) != page_to_pfn(pages[i - 1]) + 1) {
+			vec = vec ? vec + 1 : ranges;
+			vec->paddr = page_to_phys(pages[i]);
+			vec->len = 0;
+		}
+		vec->len += PAGE_SIZE;
+	}
+
+	*nr_ranges = nr;
+	return ranges;
+}
+EXPORT_SYMBOL_NS_GPL(dma_shared_buf_ranges_from_pages, "DMA_BUF");
+
 /*
  * Get the sg_table of a DMA_SHARED_BUF_SGT or DMA_SHARED_BUF_P2P_SGT mapping.
  * Only used by the DMA-buf core to support legacy importers calling
diff --git a/include/linux/dma-shared-buf.h b/include/linux/dma-shared-buf.h
index a32d261c4634..dce7393e61d6 100644
--- a/include/linux/dma-shared-buf.h
+++ b/include/linux/dma-shared-buf.h
@@ -13,6 +13,7 @@
 struct device;
 struct dma_shared_buf;
 struct p2pdma_provider;
+struct page;
 
 /**
  * struct dma_addr_list - A list of DMA address ranges for a device
@@ -92,6 +93,9 @@ dma_shared_buf_map_p2p_sgt(struct device *dev, enum dma_data_direction dir,
 			   const struct phys_vec *ranges, size_t nr_ranges);
 void dma_shared_buf_unmap(struct dma_shared_buf *shared_buf,
 			  bool skip_cpu_sync);
+struct phys_vec *dma_shared_buf_ranges_from_pages(struct page **pages,
+						  unsigned long nr_pages,
+						  size_t *nr_ranges);
 
 /* Helpers for importers to access what dma_buf_map_shared_buf() returned */
 enum dma_shared_buf_type

-- 
2.54.0

