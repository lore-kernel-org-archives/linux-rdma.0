Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108903;
	b=Xeh9V0qUp0G1fdf5lxQS6wm9GjIC+X1QCKo0Ptp6A3x0UOYrSzQCJE20zG/N9YQaA3Wu
	 gsGhIn6H1cyS3RnjsqwyUVZ88SOP9m19NmqWCDFlXnHMvQgGYgTjDbsaoE713JamSWNaQ
	 PjKrhMf5eevGN0/NM4lE7RJmj80U2q4Jc9U8kZ2WVjHfgjQ4PopGQnqaHOfxElGqDHZHo
	 0xM0bFoBTt/BUDQe4CrN0vQH6ywqM+T5DR/1ho90oLKOmrlnAMjx4C/7Z/EbS8NeGILnf
	 jDHXDkvyvRDwynbYTNUjvXN3TjZlA8jy5590Ewim06KhFj/WF3MBNnrwUSv2a6iy2CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108903;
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
	bh=ePdxs+Hnl5MpBGZuaOggeImlzvjrrX5897njtoVyb5s=;
	b=WXW4IUe3BRI1WgPk0XLx0vGpXzaycTMAWZflIC/bp65212Kqc/O1M6vapITaMyCRqJvo
	 rhUefrqHE1o4uQtO6cUXkONP7ju6iASG/DEnrRINJ0U7f3YKaxrU47bd107GAYX8o8GYH
	 OG44JhdtsriH+RziAAV6ob6jYoBkZp+ENNG0uqp0MhwT3PBvpUgL1GKtT7+zGA6o01o0S
	 pRImxqUeKNeCRssg/JiA9kbI2zzodJ8uTjGHLGXYvNPagSJV4mncJdV6zrkHqzJJGF8mT
	 Soi9VShQJ4Tv3wyQa/LVZUT8qTHYD2H6cBXi1dvxQAMJIyozN/ILB/ucc4RDsGLQTIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DxTp62mF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726BF606A6B8;
	Tue,  1 Dec 2026 07:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726BF606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DxTp62mF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G8hyPl6skmLSuYBjbjgN4BTUBtIo5SilZJBLqL34LaoWzm/lsr0GBfv00YLio9KVRN/Nr4mkjI/lLxR1XsjMmgCJJrFyiTOm50MadRymMG9d+ydf5QnEj+gsx8h9nIHmbJupow5Aqj6H1EGEvoMFmE5yXG4islCLtMnfYjPrZNw2L/+U0QonxqjnCTjrCXdm6XqJTggBfhU8vcVLtpsLVLCD4R55E8OA9pWTBkbkOo7F5nu0CS7f97iF64mxJ6WrfkSxV5BSIbGWCtpBRLmVPN9XLCWE9Jj+2dVy+vd7ogk9Nj1dMlXg3ZBWw3F0NQFQGscRDPqmCCa2F1cUICPcUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ePdxs+Hnl5MpBGZuaOggeImlzvjrrX5897njtoVyb5s=;
 b=k+axpUbt2GHZ46TIyrm0zWPn+HVDfFg/op19JkM5kK60TrNcqoAr6skPOXYhWrrkttfs+ffVZv9Z6eL2Hqa8VIjKjdUd4FzWKMwiXI/bhkDFFXl9VB6bY/xbmYSQcF0FLQkiOhrTmxRMAaNUmIgu+DzpJjGjGET8fSIifY0iLXuWiWu5sLhvQJesLJqyHYul/fzP15zHOuLreU3vM6yaY8tFQX4BjKSPrMpJVinMyp+yehxhrApJgAzG4uaXTcmIGqKYSntL7w6LEh98cdbj+glFvUSivRq2DaRrRdHl/ucoGzkyCdd5s2PeCcMcZzK2Q+4WV4RRI5iN1poRkS8oRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ePdxs+Hnl5MpBGZuaOggeImlzvjrrX5897njtoVyb5s=;
 b=DxTp62mFUcHa0vbNiEhj5pFWUAwkP+iGDwqMNHyNExA94b/NxqoOnX/oR7zX7JwE9uvd/xAsPKWwlrjE9rQ3psZhusv4mwpl6PeHR4pFrlO2IeBZteQ9caYXKdTGfjI9z1UeFPhZyszVqIXeTJJC62i2WteBVte5NMZkB3p+ZXsN6j0580+XuH+g6Aqj68ES6DDTnqbCHEBkkpl6T6hCIIzZS1rKhAoTa3LBVCoG+SP1Uokv+Siy7SAlUaNoNFjwhglgYGGe+8w3VJ8F1DpL5k4IRveSyh4bg+w3tDmPpVIq6D7kwEHRvFtcVSD1FuRfDFZ8CshugBiO5k4YzhzOpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:08:05 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:08:04 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:28 +1100
Subject: [PATCH RFC 12/16] dma-buf: Remove dma_buf_phys_vec_to_sgt() and
 dma_buf_free_sgt()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-12-b672717c7fc9@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=8864;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=nHNJQABWK8QVx8+152E3r4Y3nq354h6dVZT49wNryaQ=;
 b=qHRD2EOsfBDY3K3hx+xwkuYoPwHUfkyGohIN4ueP34j4epDGB7+XrkQ23AOH4OAFE/cC1N3RG
 azaST/WBLlnBijMuEJTQ7negs/yp/kuHnCy5xBIwFVnRHE5s//kIhHi
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY8P300CA0011.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:29d::12) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 6112b41e-3c66-4fba-1029-08df4f79d854
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	9k2S5kg4xF9uxXvtrVpMWY4eKMrRPI5/YNNc4qYoYUBUX4d7R6XgCgjDHpohbU8+UVXGjFfst2s5gxhiQuQx5HXTFESKyo6n1jPdgtYGv1dQ3QRvUOQjYWaPS3cM+4tHXMVOZDHupEE88e5uI4rOxvayutvwPUgqR8WDsIxvox+v6WyPGxWBTufNiOXrXm27VBgTAIZ/qRZFQ7mVMaP/SzBpsGnTlWBnhDPy9NkhPrUYOPdXJEPb5pxY014PhODuJWXIeRtVknh8p5YLsZJxuiHUm3WHY03cFLcGtoks+3zsXXOPtIzQcEZN9jKXoyZeXiYNQJqzOcDjZ04LfvWBLLW2T3rsMK1QPD6Ln/ZYiJXf/QUlLCcE7dHC6lNEtqaHy3sIJprieQ4OLUpTuu1widfFY3E5hIJ4lZ4wlnfHjSTtdfrCw93Qn0gReyn+FZ4S6t1Y+t2Cz/0Tby0G77ZzY183bz2eJOL6PTq0rpgf+mS63/eQ/6Viy+uyQsTyfZihc17VZfDGObhlBZ5430FO7+oE9ZoWbd5XhyxUbV+kI7AG2jLP/yK3j23hbHvYUMmItLJ0O0UtMgCfiYbZRdLggoIVK/nU/3ubdmNEU413zsS4O9F78uMRhflhm/taNHs65/StmOGbj2gHwgY85xa68GdcLPG/ALS+P3H4dK7vqoqIIXAj4EJJR4EWxtAbu4Py+9ihM1Tqi0UUgADV0kGL9w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2tvVEk4SUt1SVNkSW5nbHRZd2ZPUXYzcGhuSjlWTERUMmFNWlBpQzJiZUMw?=
 =?utf-8?B?WTFiQnBHREJ3Q0cwdkNlWEk4ekFkMENoYWZBNHBWOTBzMlNqRk9yMVNTTDBm?=
 =?utf-8?B?TC9uWkxhcXJtb0g0NDFFQlNPYVl0M2E0WnVsNGo0MmJBTlE4N0NqM1NBcFFp?=
 =?utf-8?B?THI3OVBsdzA2TmFuUEIrb2YydDFobm1IQk1xWFJCS2tkdXZEbUlEZENQSm9U?=
 =?utf-8?B?bFZ6WVB1ZlgzQ2xQN21QSHJQSG94Y1lGWmJlUC9oeGgvMGlEQ2c5ZkFuWU11?=
 =?utf-8?B?WllJVmVwZ3NUWHpzU2U1THdHd25QZXZPV1RTMGRWdnNrTW55a2xZYXQvR2lH?=
 =?utf-8?B?MHEvbHFSTTkyRWM4R2M4SG1WNGZQcm1wNkZpQnBteExuQ0RuZFZFeDBzYmRO?=
 =?utf-8?B?QlVrZnZhOHp0anM0SmFTaVVsWEc1dm5uRk1OejBhOGtBRGIwZnM0aCtMTVFt?=
 =?utf-8?B?alFRckExVjk2WmIzblBZczlONFVqK09pTUVSRWsxNHZ4WmorOHBSblZMK3Y3?=
 =?utf-8?B?Q1R4VEd0eHBVOGx4ZWt1Z1VqekwxNzYzNTd6dTJjYzNRd2cxc2hya2xIb1pZ?=
 =?utf-8?B?U2JLMkJiQlY4MmU0UVlRdGc3dGRpL3ZlZlVVS0hpVzJVMTljYzR6dmlzUXBa?=
 =?utf-8?B?YUdleUsvQW9FYUplWml4TFgwZXpZaWxOeHdZbTg1cjFVMloyR3BrNjE2VXZR?=
 =?utf-8?B?eXdwb1dpYW5MUjYxT2lEc1VRVEZsQ3hMc1N3Q3J0TjBhK04wQVpnSGJ5THJu?=
 =?utf-8?B?cHM4VG8zbVEwOTRzcDAzTWxUTi80TWU4bEQ1a1h2WUpOTVRzNXFRa0ZKalJt?=
 =?utf-8?B?T2cxYU9PMVFHbkxjd0RnUzNIZkNwS05HY21qbTJzbHRNdHFrdGdSYVRpbW1B?=
 =?utf-8?B?djNEQkN4NEFsWk9jaDJrZE9rL0Q2SUQ5MGpNUm4yakd6NTEvMmZRM3M1Zm1s?=
 =?utf-8?B?Z1Z2WkMxOHFGV2psWkYrRStHZU9GWGVwaVFONU5Fa3dsM3NzK21CeWtlejE1?=
 =?utf-8?B?U3RBeGhLV01pSE91bTNPWGF1cGplNTdhODAzSnRsWEdoQUZmUGVRNHJwSVVQ?=
 =?utf-8?B?bjZiTHBkbk8zekF1czVCQkY0TTFFclJidU83VWNIOGgwYXI5YndMMWVtb0h2?=
 =?utf-8?B?NlZjNjNVWFhOdngzNllRSWJ2Z3U2dm1ScldMRzVnaXppY01DR2hwU3lMZk9p?=
 =?utf-8?B?R0JSeUlieFRDRDhGQ2o2RzNFdTEyMTdIY1hOWDlpMy9kc3JxdDgrT3YwRUow?=
 =?utf-8?B?WHd4Q1p0RmMrZW9tM0pueTcvWUZKcUJyMytEYkR3TnB5K2kveUVFKzd0c1lJ?=
 =?utf-8?B?eGVQc0lESHFjbk4zNEZqbkJYZTZ5Z0N5UXR1cFRkSCs5NSthLzc2ZGNNQmRC?=
 =?utf-8?B?a2dKOE5aeEQvT3RCUFdEWVFacEZ1ajNVZlNzY096NzdZMTlyQ2FPWTBUMDVZ?=
 =?utf-8?B?ZlJna2JRaUJvaTlFWEU3NUZXSVM1UU5QUlR1Y0xnL1UwYnNtUUh4ZjczdFlL?=
 =?utf-8?B?bGptc0Z5UzFnbHlJU2VSMjROSDlpZUh5a21rUTRyZ3F1Q05lZE16eng2WS9I?=
 =?utf-8?B?a09UOGNBL2V5ZmV2bWd3eDJhcGlMY0xaS1JCM2RCZGZodDRLbFNRQ3ZiRURC?=
 =?utf-8?B?UmNTbWJQaWdwanV2ZnY5dHU3L2pZNlY4Vi85MDVBR0I1eEgraDNmSzlVNWV2?=
 =?utf-8?B?SUIyc1hhckVwQXhBMlBkVjVILzI3Z2lYczN0SkdFSGhyN0FETGRiZnpUbDJM?=
 =?utf-8?B?NEpWMFFsNGpCMzhSdnhwOW5OQ3J5ekIrMWpTbkdFK3JDemltY2drYlVrL0FY?=
 =?utf-8?B?VDZ5eUtvclI0TVg5YVNmVUVHaHU3M0Z4MWhXN3JDQkNpbTZ1cHFMRXRnNkZq?=
 =?utf-8?B?QlNLOFErVWdNWGhwQktnN2pTakJ3SUFwNkhzWjN2TXpRZFlVaEs4cVc3aGtJ?=
 =?utf-8?B?UlB3VjNnVDBiMG1nRGUrQzRoYzFuaTl3a0hlclErUzZzY1pMYXpGMzVKYktK?=
 =?utf-8?B?VG0ydXdjV2lBZEtGbkNxVmZhWkJ2T0tIdUNhQ0k3TlBGNjRIT1FjMWNsd2I5?=
 =?utf-8?B?Wkk5NFJLZFk5dzFnYmV1ZEtEeG9GMGVWbzEzMXNsOHNpVGpYT3lSaURwSzBu?=
 =?utf-8?B?enh3U2pMVnpwWnZVb0EyckVQVVhHN0lMQURxblZSSDNvRUFVeVF6YTJEeHBz?=
 =?utf-8?B?alNUUkxDVFozNVBMQ0kzNzdKVXRGYkx6TVMrUW1DRzVYalNjOXdaMGRwUTQr?=
 =?utf-8?B?YmxwcXBsYXh6cVQ2RWpxdG8rcGJpQ2dNb0FCWTJDWkF0VEN1bzR0U3U3eGRH?=
 =?utf-8?B?VkJVY29UQTY2UkNrVkdwdG5FWmNGZ0JGUm50UDdZWStOZ2FZdzRQdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6112b41e-3c66-4fba-1029-08df4f79d854
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:08:04.9588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Glfz41X2K1xPaVPjgPi4bM5lpGIahejigzyNdHz3MjBIeJ1hCbTjbqNac2CMSWYM/Ww5khCAw/DqzX9p3jScBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

vfio-pci and uverbs were the only callers of dma_buf_phys_vec_to_sgt()
and dma_buf_free_sgt(). Now that both hand out a dma_shared_buf
through map_dma_shared_buf() and leave the DMA mapping to the core,
neither function is used so remove them.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-buf-mapping.c | 254 --------------------------------------
 include/linux/dma-buf-mapping.h   |   8 --
 2 files changed, 262 deletions(-)

diff --git a/drivers/dma-buf/dma-buf-mapping.c b/drivers/dma-buf/dma-buf-mapping.c
index ec9776b1dff0..fae2f435e67d 100644
--- a/drivers/dma-buf/dma-buf-mapping.c
+++ b/drivers/dma-buf/dma-buf-mapping.c
@@ -6,260 +6,6 @@
 #include <linux/dma-buf-mapping.h>
 #include <linux/dma-resv.h>
 #include <linux/iommu.h>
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
 
 /*
  * IOMMU domain importers
diff --git a/include/linux/dma-buf-mapping.h b/include/linux/dma-buf-mapping.h
index 04fab6bd5dc7..e73a90c67fa4 100644
--- a/include/linux/dma-buf-mapping.h
+++ b/include/linux/dma-buf-mapping.h
@@ -7,14 +7,6 @@
 #define __DMA_BUF_MAPPING_H__
 #include <linux/dma-buf.h>
 
-struct sg_table *dma_buf_phys_vec_to_sgt(struct dma_buf_attachment *attach,
-					 struct p2pdma_provider *provider,
-					 struct phys_vec *phys_vec,
-					 size_t nr_ranges, size_t size,
-					 enum dma_data_direction dir);
-void dma_buf_free_sgt(struct dma_buf_attachment *attach, struct sg_table *sgt,
-		      enum dma_data_direction dir);
-
 struct iommu_domain;
 
 /*

-- 
2.54.0

