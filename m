Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108871;
	b=kvsJqPTi18yLuBDx1PQvxn1K71Yktx5Plm2PLDJ/zps6WRdSaCTXbMGQavdLwvWwIfst
	 2hkqqE8yYWEwPxGJzBdM+/6EhYpXpDbYg6JVAWuQq3DD7D70TK+Hn8pjdSLkqSf8wvRap
	 G/Tc7IQwwSjYSnHSJiRUjY1Prfz8pTUzCwUdF81m4TbreRWrrtpr3AUH0WyvAqnVDKd7r
	 RRhyxHhY8F9XOwrSnhXEKWMoXfGbJciQIE0R3r6qZDuZZ0m5QkPQq7vGtEsO+h/LgV5ip
	 FHbSnkMhyfEM3muQPhukonCcDysECxjr7fiDOgRz+3GDjqw8wyeRpU8xAdBOwf7x6QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108871;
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
	bh=2g7+YZe4fGy5hCRKX2OPhR/lDTtq59E8vwM4UAa0mGg=;
	b=ugX3u2YMe6TolzQw0K67xSnbYxmRIvov7lifFRAxXlYrgLUUkKXxLNUSoKu3ceF9AWM9
	 kH8AtC4utt94UNX/4bFr2E39xwc+RxzEOt3YKiwu/TYCQyXe/2/VhYtmC94f/Z9tp+C0E
	 ZcoeQH9+W6Bm8KX9HspxbAq7CE123vp6KF9GbrMrEA0rbkUh3AGjznv4+G/qcHEEgKVH8
	 mBcC1dG+uZxU/HAH2HQ3XCh/c1qMIPphd9NETLDab6Rv3frylMTtWr+Emxo1aJFLOlGl5
	 GLEBT32ebuZHOLbm41HuVjPg2o63TaTvL7GKnYs0SLxJ1y0X6CN3Anqx8I1TgmpMgqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=swodvQN0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505B7606A6A2;
	Tue,  1 Dec 2026 07:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505B7606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=swodvQN0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZPKPN8urrocaWazCtGazgTRfI+sBjhP+wtl4NVWQDBhlXDmCNSSJKtD6PUNBkSQwKSxv8ZVUsUZmRGYKtl1mS0yor+yY40v1+wvZouZ/277tukBXNC+utWevpgHXhFWpr0HbNKPxchuZdSP75l9h7B70/cWrrF3Qa5I19IqM5mH/EZBHezLVoWwQiBsveXb0RL3aKCqN2y143kLelYstqmcUxgsrD2CwEhsMntt2KNsiqMCmPWbzn1vEDbeYkCQDuUaQq5XFFTIgO8SEx1bDnPcnCmcss181eajwKea9guTdZrZ1k1aHqanaPE/yNLkQUokLtPrRK0km1TtC6GRH+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2g7+YZe4fGy5hCRKX2OPhR/lDTtq59E8vwM4UAa0mGg=;
 b=yB3Rc1LNa+Bdw06mHAgO/AT3fEo7L+oPdQBeOLRKvoGW/m1qD0nmReriADISmqt2ahkVGml92hGwUuQ/uSwcJX+7KyxLjLkc8p1sb1Ce6LXVujSldVdMsspzWoXjXMkbXDouA48qogBSTMYY4cHj3YU128fildIfrzGgsLT3YwLQTTD0xI03zwOJYjOXtpF0pdK3YSxL5fUCVef7ltUMHVDJXmM+o91btvOckiZl1jXtqQoRlGlJ3V7KnZP2vZOz+3EU0Fm2Felz3T1KmErYZVO7rw/+iqejWn1+UqFTv1TJ9717oZ6RKzWd7nmJo4MKQwNSXx+5FHw6otTq5vSTDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2g7+YZe4fGy5hCRKX2OPhR/lDTtq59E8vwM4UAa0mGg=;
 b=swodvQN0cIt1P/fgKhvdq5MuxbPFAQmfotD7Pibqrt0jb0WuwFdQqYgFWWx7MEao8APGIulfO+p3YP7AMw2rqodbv0VccyZZyx7PR+9/djqMjeeiGsj4DD2nNl/w2jB/CrYZgk4ZFw1qrYFfGeV0fzZ90eb+6B4yKVCWDqp9xVUf8ig/zby1QCc9luVvaME5nxiq4fRiaTsduBn6ryP+sRwstz88ew6GDNUOZxd8MB0Yb+blEPAFig5+xGp3BxIS4hbzDgnXzLLzMvS7lF9P0LVGlXI3bPnufk0Nr6lMYZy/qMUsnqzEvp8KiHpGbphHfiV4Vtrst00Q8weJcW37tQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:33 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:33 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:22 +1100
Subject: [PATCH RFC 06/16] dma-buf: Allow exporters to hand out a
 dma_shared_buf
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-6-b672717c7fc9@nvidia.com>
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
 Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=9288;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=E7GHpf9wkr4db9LQ4SpwrK44xVWtrBxJXBB0qQMDPoM=;
 b=+QqPj0V65ysVbj0iwXoOJ+4OpZm9xNF4MAPvARMRZt3dTi7htoPpRRv6VPTZ75OjaNbMIMMQ1
 B7cirmqBZ7BDVh/hpqeP3Ytmu5UVosrr8tgJvK7nxL0VzfuYM0XeZuL
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY8PR01CA0021.ausprd01.prod.outlook.com
 (2603:10c6:10:29c::25) To DS4PR12MB634945.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 454bd12e-c49d-47c5-e6c2-08df4f79c50f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	Iizk24xaJmlK3OzRvsKtbGN2aDWGOcRa5WI6U9obVM859e50uuFHIhF0YVHuXmyVQctOqV6fhXFiQkyZvQ8nUpacreRg0s1EHbpqUm0r0XcDhq1xjbkZz0yWXlDf0mK+nKcIzOq3+B5EzVzegNedD9wYEU9XYUKD4JKQ1zNN/MD1ifwDwMbxI/cfDPiD5AT2lbDbaGVma6DgO/trfx0Wn9KELcjoTSeLYj3qw8UbM0/fzgLWi/tbE/bo7segGadpRyxrnDsN4t2HWZuFiqiDOWoBAAGrw7kJcqP3qloYryP6mrgJMhdSA4bamMOKbqVTly87JlHRtp+XZ9//W0ZOqH3oRQcrD6m8JbVLr3HjteHpcguh70gCtcIz/FIIZElTK4bFxRaW2Z89b4d0ZUArV3n7/uXugxWVvpBPFTY1VHfhJQAHvMlozs/ingcJmiPzNyDfY9PCZVZHtYoWeEZ5gtprXc8a2hn3wNQoRrp5WK9b4k1TMgiRcYenBBJgIk8PVVSoztn6M5IWzsi/hjDU2XyQnkWCgH83W9KYu6GpG18BuxduoWz39qe094xLoEhCiAfcSjAwSlfrQkEmFPM/djjE882JAS6ycxigjWL4oMa0EY6VzpLi76FyCYsgpLryDEoN1SQAixLJdk2H9WPdhdW5zhbvwOjkOtBmrIhNks+AO/Ta/Blbt+F7xtZNtd9F7cIPTK6g2KbMj9vnX4Ddkg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UDZhdTQ3OU9YWk1RN0xDVmdIek1oZE1Xd2ZkTGZWZFpwTk9jVlo5VnJENzE5?=
 =?utf-8?B?dDRyUGdQZzQ3WEdqenpCTmY3S0ZDZ2pmNkFHMENuTnVUcTJBZ0ZwNHJwWlFo?=
 =?utf-8?B?dWgxMmJZSkhDQ2p0c1R2NDhnYVRMS1RpQzVsa0JvZEthR1VEUUNJQ2FPWGh0?=
 =?utf-8?B?TXlvVzgyMVUwQStXWnJ5M0pYYVpYdlcrVHVWQ3BIWVRWTDlxb3NVQkllM2V1?=
 =?utf-8?B?ekdndkRqUkcrMG1wcVA2SDQ2am51SzdmU3lTWWNqa0VRRys3dEkzaUxaUkZl?=
 =?utf-8?B?dzhxU2Z6YTA0MEpYWmxYTDNqcVNyL21BNVNtWEpHV1A3STMyMFlodWd5V2h1?=
 =?utf-8?B?UHRDYzltVEVkc1A2Vm1TajQ2d1J0UUlQQzdkVitNMVNheE1BZmZ6VnpHYWZZ?=
 =?utf-8?B?MFdLdXE1N2N5U3cxL2I2REhXTkpUUlo1clJQamRYNVI1MEFiZVE3ZkVnQ2ZJ?=
 =?utf-8?B?Ym05blZIbTNjRzBIUDhEUTFuQmZqcGNOcUNGU2M3djJSU2JBTVZmZ2FVOWRZ?=
 =?utf-8?B?MFNlWVhscExwM2ZZblZYd09WSFQ4UEVqMjdtQVZSdTNtNnpzNEFjWGZPSmh4?=
 =?utf-8?B?L2ZBeGQ2aWlQcThKMXdjOHVKbDVZV1p0VkFWUVg4UEI3alhPRFFhTkMwOWlH?=
 =?utf-8?B?NmZsekl1bTNpU2k0NlQvWHBhN0c2aXdNYnY2QmxZcTVwVC9DKzdhTllMZFZp?=
 =?utf-8?B?MU9JbzRXQWpReGxZMDAwU2U1UGVKZmdrOUc0cTV2S2dqVFd6MXFrMHNsRTc2?=
 =?utf-8?B?UlBWcUxXWXBLSUczYmxmQzRYZEJRbjRUNGdDWHY3d0RPRnRadzRPNHIwNzk2?=
 =?utf-8?B?d1NjOWxoNDJVWHJFVFk0UTlRUDVzazkyZmxXdjB0WVZVcFRDWWQvZDNDTjN6?=
 =?utf-8?B?ZmlySnZhZjZ5Z2luQVhwamoydUdtRGU4d2FWaFBrSVFQUE5sN1Y2WXg2dlY5?=
 =?utf-8?B?TjVIS1UwL2Nsc1lveEFEN2pSL0w2akZjMWZsWGtKUVYxNjhlZkhvYThOZVNC?=
 =?utf-8?B?eisvK1lmSzdDOTc5M29wRk4waXNkNlU2TnhiYXZmVjErb1lJR1lHR3lBdDZq?=
 =?utf-8?B?NXg1Q3d3d3FFVm5lWGZhRTFTQUhqdXdQM3pLRGxZMGhIVUJIWG9vQnVzLzZH?=
 =?utf-8?B?eFpUaHBaSVZpUFRCNTZRZ1VqYlNLMkZXWGNCd053ZHI1VDNmb2RlU0ozd2lF?=
 =?utf-8?B?emMzZ05nRVFMTXc3OHpMRGRBK1BJT09YM0tERzQ5TzhlMFQzOTNRNSsrRjBk?=
 =?utf-8?B?SlJGamF0dFhjRTJDNWVQejhBNW9CRDM2TU9hcWNSWjBtNDNtWUkvbjc4bTZ2?=
 =?utf-8?B?T2tXb3Fwek9HQWp4WjZGTU9SeWQ0TzloTjVYMDV0OWxTRUZiY0lJQ1o3Tlc4?=
 =?utf-8?B?RHJIeVJJdmUwa3J0c3ZOaXBYUWhvemFxOC9nMUc5ODVCcVZUZ0Q1dHNWaHg0?=
 =?utf-8?B?eFp1MUpORlFjYXZRb1o0Um9DWGZES1Z2Qy9hMUJwYVJqUUVqV2cvbmhGdm93?=
 =?utf-8?B?Z2JiRmNZS01PUjNscDg1Tmtwc0lTdDhKOUh4dUpjUEpZUXlXdW1LbUE3Lzd3?=
 =?utf-8?B?M2hIZ3RHT0ZIQlIwMC81Qi9Gck1LVEhpd0dKU3ozYUtEV2s2OWtWTjZRR2Nw?=
 =?utf-8?B?QUQrclpDL25TY2d4MGE2ZGtZY2JtOTFSVnVNMCs3NG9neVBDYkFVaVhLUTFW?=
 =?utf-8?B?dU5EZUZFTGVNbndGS0FuTUUrZWRTTmJpUlc5Ylp2bytWa3JGU3NRcVNPWTBj?=
 =?utf-8?B?VFpJbTdHdUpMT0MxemdhQUdIcmRnMzBzLy9uTEM1RHVidGptWE43eXVWUW96?=
 =?utf-8?B?RmpENHhCY3EzWEVQL2JrbVptMHp6aUJtdGpIbUduUTJqaHgyeUs0cVZmaERi?=
 =?utf-8?B?dXBEL2c2TDhJUXYyQmtQeGZiWHJya1hWZkh6Qzh4S3Q1ME5YbW9PajRvVE8r?=
 =?utf-8?B?ZnRZRkgwM3YrWGwxN2JJK0JqTFhVU1hkSWFsNW40aUNjQS9qVGxNT0FsY21y?=
 =?utf-8?B?WHdabDZjSWlET211NjU0WDhUdURTalBtOTZNdzZiU2ZpeGJLOURucll0bjI0?=
 =?utf-8?B?bVA2M3lqcVMxbGsrbDcwdWxEVU9ZOWwwaTVjSk83OXRxTDNXTzlrUmVURXpU?=
 =?utf-8?B?Unpna0g5cmxMc1crMm1oYVp4OXBla3VVZFVyWENCL3FSSmxBc0JQakh6dlNZ?=
 =?utf-8?B?QXo0OUREeWtNVVJrUlpheVVac2gwRVhoWTN5b1k5TGdGOTFUSUxHT0kxbFhp?=
 =?utf-8?B?S1RyVEpTTjRJQWhaZ2lPRjJrTFR0aUYxVXFlWWVObTdlV282WHNTRzgyL2Mv?=
 =?utf-8?B?UHNFaklZZjRaTEd4Z0hkZmlTSEFSTVhkVndzOVpTeXFKeE1nWEVEQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 454bd12e-c49d-47c5-e6c2-08df4f79c50f
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB634945.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:33.0162
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z3XZmq/QUocXD6raMC+9by2tCS+2iEDtGcrrxXItsZXU6LvzvIf/ZDzwt91mYZrK5pRn+ADAZJ0BZrNUqsL84g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

Currently exporters must create an sg_table even if they can't use the
DMA API to create them. For example vfio-pci and uverbs export MMIO
which don't have struct page and call dma_buf_phys_vec_to_sgt() from
their map_dma_buf() to create it for the importing device. iommufd,
which needs to program domains itself, reaches it through a private vfio
interface since no dma-buf API hands out the address of a buffer.

Add a second type of dma_buf_op - {un}map_dma_shared_buf() - which
allows exporters to return a dma_shared_buf describing the memory to
be mapped instead of a sg_table. The dma-shared-buf core can then be
used to map that correctly for the given device and convert it into a
list of dma addresses for importers to program.

This will allow for the eventual removal of dma_buf_{un}map_sgt() and
the associated sg_table handling in dma-buf exporters and importers once
all have been converted to use the new operations.

Co-developed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-buf.c | 134 ++++++++++++++++++++++++++++++++++++++++++++--
 include/linux/dma-buf.h   |  30 +++++++++--
 2 files changed, 156 insertions(+), 8 deletions(-)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index 0b8da0c0bc5f..70058509c397 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -714,11 +714,17 @@ struct dma_buf *dma_buf_export(const struct dma_buf_export_info *exp_info)
 	int ret;
 
 	if (WARN_ON(!exp_info->priv || !exp_info->ops
-		    || !exp_info->ops->map_dma_buf
-		    || !exp_info->ops->unmap_dma_buf
 		    || !exp_info->ops->release))
 		return ERR_PTR(-EINVAL);
 
+	/* Exactly one of the two map and unmap pairs */
+	if (WARN_ON(!exp_info->ops->map_dma_buf != !exp_info->ops->unmap_dma_buf ||
+		    !exp_info->ops->map_dma_shared_buf !=
+		    !exp_info->ops->unmap_dma_shared_buf ||
+		    !exp_info->ops->map_dma_buf ==
+		    !exp_info->ops->map_dma_shared_buf))
+		return ERR_PTR(-EINVAL);
+
 	if (WARN_ON(!exp_info->ops->pin != !exp_info->ops->unpin))
 		return ERR_PTR(-EINVAL);
 
@@ -933,6 +939,122 @@ static void dma_buf_unwrap_sg_table(struct sg_table **sg_table)
 	kfree(copy);
 }
 
+/*
+ * Get a list of DMA addresses to program into importing device hardware from an
+ * exporter that provides a dma_shared_buf.
+ */
+static struct dma_addr_list *
+dma_buf_map_list(struct dma_buf_attachment *attach,
+		 enum dma_data_direction dir)
+{
+	struct dma_shared_buf *shared_buf;
+	struct dma_addr_list *addrs;
+
+	dma_resv_assert_held(attach->dmabuf->resv);
+
+	shared_buf = attach->dmabuf->ops->map_dma_shared_buf(attach);
+	if (!shared_buf)
+		return ERR_PTR(-ENOMEM);
+	if (IS_ERR(shared_buf))
+		return ERR_CAST(shared_buf);
+
+	/*
+	 * MMIO goes only to importers prepared for memory without struct
+	 * pages.
+	 */
+	if (shared_buf->provider && !attach->peer2peer) {
+		addrs = ERR_PTR(-EOPNOTSUPP);
+		goto err_unmap_list;
+	}
+
+	addrs = dma_shared_buf_map(attach->dev, shared_buf, dir);
+	if (IS_ERR(addrs))
+		goto err_unmap_list;
+
+	addrs->priv = shared_buf;
+	return addrs;
+
+err_unmap_list:
+	attach->dmabuf->ops->unmap_dma_shared_buf(attach, shared_buf);
+	return addrs;
+}
+
+static void dma_buf_unmap_list(struct dma_buf_attachment *attach,
+			       struct dma_addr_list *addrs,
+			       enum dma_data_direction dir)
+{
+	struct dma_shared_buf *shared_buf = addrs->priv;
+
+	dma_shared_buf_unmap(attach->dev, addrs, dir);
+	attach->dmabuf->ops->unmap_dma_shared_buf(attach, shared_buf);
+}
+
+/**
+ * struct dma_buf_dma - the sg_table the core builds for an exporter that hands
+ *                      out a dma_shared_buf
+ * @sgt: A DMA-only scatterlist over the ranges of @addrs, built by
+ *       dma_addr_list_to_sgt()
+ * @addrs: The DMA addresses the exporter's dma_shared_buf was mapped to
+ */
+struct dma_buf_dma {
+	struct sg_table sgt;
+	struct dma_addr_list *addrs;
+};
+
+/*
+ * The sg_table of an attachment: made by the exporter's map_dma_buf(), or by
+ * the core from the dma_shared_buf its map_dma_shared_buf() hands out.
+ * Importers see no difference.
+ */
+static struct sg_table *
+dma_buf_map_sg_table(struct dma_buf_attachment *attach,
+		     enum dma_data_direction dir)
+{
+	struct dma_buf_dma *dma;
+	int ret;
+
+	if (attach->dmabuf->ops->map_dma_buf)
+		return attach->dmabuf->ops->map_dma_buf(attach, dir);
+
+	dma = kzalloc_obj(*dma);
+	if (!dma)
+		return ERR_PTR(-ENOMEM);
+
+	dma->addrs = dma_buf_map_list(attach, dir);
+	if (IS_ERR(dma->addrs)) {
+		ret = PTR_ERR(dma->addrs);
+		goto err_free;
+	}
+
+	ret = dma_addr_list_to_sgt(&dma->sgt, dma->addrs);
+	if (ret)
+		goto err_unmap;
+	return &dma->sgt;
+
+err_unmap:
+	dma_buf_unmap_list(attach, dma->addrs, dir);
+err_free:
+	kfree(dma);
+	return ERR_PTR(ret);
+}
+
+static void dma_buf_unmap_sg_table(struct dma_buf_attachment *attach,
+				   struct sg_table *sg_table,
+				   enum dma_data_direction dir)
+{
+	struct dma_buf_dma *dma;
+
+	if (attach->dmabuf->ops->unmap_dma_buf) {
+		attach->dmabuf->ops->unmap_dma_buf(attach, sg_table, dir);
+		return;
+	}
+
+	dma = container_of(sg_table, struct dma_buf_dma, sgt);
+	dma_addr_list_free_sgt(&dma->sgt);
+	dma_buf_unmap_list(attach, dma->addrs, dir);
+	kfree(dma);
+}
+
 static inline bool
 dma_buf_attachment_is_dynamic(struct dma_buf_attachment *attach)
 {
@@ -1001,6 +1123,8 @@ dma_buf_pin_on_map(struct dma_buf_attachment *attach)
  *     - &dma_buf_ops.unpin()
  *     - &dma_buf_ops.map_dma_buf()
  *     - &dma_buf_ops.unmap_dma_buf()
+ *     - &dma_buf_ops.map_dma_shared_buf()
+ *     - &dma_buf_ops.unmap_dma_shared_buf()
  *     - &dma_buf_ops.vmap()
  *     - &dma_buf_ops.vunmap()
  *
@@ -1213,7 +1337,7 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 			return ERR_PTR(ret);
 	}
 
-	sg_table = attach->dmabuf->ops->map_dma_buf(attach, direction);
+	sg_table = dma_buf_map_sg_table(attach, direction);
 	if (!sg_table)
 		sg_table = ERR_PTR(-ENOMEM);
 	if (IS_ERR(sg_table))
@@ -1252,7 +1376,7 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 	return sg_table;
 
 error_unmap:
-	attach->dmabuf->ops->unmap_dma_buf(attach, sg_table, direction);
+	dma_buf_unmap_sg_table(attach, sg_table, direction);
 	sg_table = ERR_PTR(ret);
 
 error_unpin:
@@ -1313,7 +1437,7 @@ void dma_buf_unmap_sgt(struct dma_buf_attachment *attach,
 	dma_resv_assert_held(attach->dmabuf->resv);
 
 	dma_buf_unwrap_sg_table(&sg_table);
-	attach->dmabuf->ops->unmap_dma_buf(attach, sg_table, direction);
+	dma_buf_unmap_sg_table(attach, sg_table, direction);
 
 	if (dma_buf_pin_on_map(attach))
 		attach->dmabuf->ops->unpin(attach);
diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index b138b77212c9..719296a3d47e 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -19,6 +19,7 @@
 #include <linux/scatterlist.h>
 #include <linux/list.h>
 #include <linux/dma-mapping.h>
+#include <linux/dma-shared-buf.h>
 #include <linux/fs.h>
 #include <linux/dma-fence.h>
 #include <linux/wait.h>
@@ -117,8 +118,10 @@ struct dma_buf_ops {
 	 * @map_dma_buf:
 	 *
 	 * This is called by dma_buf_map_sgt() and is used to map a
-	 * shared &dma_buf into device address space, and it is mandatory. It
-	 * can only be called if @attach has been called successfully.
+	 * shared &dma_buf into device address space. It can only be called if
+	 * @attach has been called successfully. An exporter provides either
+	 * this and @unmap_dma_buf or @map_dma_shared_buf and
+	 * @unmap_dma_shared_buf, see there.
 	 *
 	 * This call may sleep, e.g. when the backing storage first needs to be
 	 * allocated, or moved to a location suitable for all currently attached
@@ -174,7 +177,7 @@ struct dma_buf_ops {
 	 * @unmap_dma_buf:
 	 *
 	 * This is called by dma_buf_unmap_sgt() and should unmap and
-	 * release the &sg_table allocated in @map_dma_buf, and it is mandatory.
+	 * release the &sg_table allocated in @map_dma_buf, and goes with it.
 	 * For static dma_buf handling this might also unpin the backing
 	 * storage if this is the last mapping of the DMA buffer.
 	 */
@@ -182,6 +185,27 @@ struct dma_buf_ops {
 			      struct sg_table *,
 			      enum dma_data_direction);
 
+	/**
+	 * @map_dma_shared_buf:
+	 *
+	 * The alternative to @map_dma_buf for an exporter that provides a
+	 * dma_shared_buf instead of a sg_table.
+	 *
+	 * Returns the dma_shared_buf, or a negative error value wrapped into a
+	 * pointer.
+	 */
+	struct dma_shared_buf *
+	(*map_dma_shared_buf)(struct dma_buf_attachment *attach);
+
+	/**
+	 * @unmap_dma_shared_buf:
+	 *
+	 * Release a dma_shared_buf returned by @map_dma_shared_buf. The core
+	 * holds none of its addresses once this is called.
+	 */
+	void (*unmap_dma_shared_buf)(struct dma_buf_attachment *attach,
+				     struct dma_shared_buf *shared_buf);
+
 	/* TODO: Add try_map_dma_buf version, to return immed with -EBUSY
 	 * if the call would block.
 	 */

-- 
2.54.0

