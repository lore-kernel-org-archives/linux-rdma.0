Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978047;
	b=AemWbuO3T2l0XjgU8oovRXnAhy3llAu79iYYzEsQpsazfx8fxZr0rJEMPrmXiYbFa/Mw
	 UiDlqpYZywgCEADnUF5RQr1c+U8249mfHU8Gc73uoGZW1IAcWOjIgbuG8QCSFJ6mYNmhw
	 jJWr34+m49DJ1n4UGyTTkCyxwKY8pLhQWUbMhW6MnaKFve5Ob1wuMfJegungpliKZ4eDa
	 SI/J/3MbUxhsQPsBtH6+50Acp0fGWTGKC6iQXEU3eEF2NjdYfffb8xHfwGogpaw/0r9Y5
	 uejkO+4HzYaifxz2ycwLbOXSoU8Dkz//ZAhjlDTN1i713IsqqjTJo/r2dsgtues4fVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978047;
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
	bh=qz90kbRlSCiycw/fWXDWtHbSHq0UaKtz/fRjtJJBNj4=;
	b=Eg1vBxJ0zPSFnyqkAcWCWeeEqHTtXaALhFJfNCwIMq9z7HWs/8nQR6EI13afmyGH5cFe
	 VD5VsaEAnYYrH8tI3GiS9oLTDDq/X5F7k6bb3Y3BDA0LYdBLx6DYrlCIq0kltQ8EZElEs
	 A4Tl0Ch6XHQWhVDmOK93aiGljH3ZNS7amV8FSbkY3XWMBxOfR92jGVPYHZgenRejj8+Om
	 Vx6xmh3wNRYZB/7qSe+EHGoNl+lD4iPqX72bKawqxfjRezZyYsBoxA01T9W3mS92jycqy
	 BffaM4dP30TpVI/glKxoMJ48ssPOsUKTXE7PupBTQli/g2hB/jtQX8lp67MYclDm4wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cWgNlU5Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010028.outbound.protection.outlook.com [52.101.46.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C9A60A2608;
	Fri, 11 Dec 2026 08:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C9A60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cWgNlU5Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q11El/ynvMUHi6E47eU6pSXcTlJyCS/KwWspm6xcvlqnx4KnmasOaPAhSx5Uo/MTwA25tW5/MwNWo23tG7O0F2ZsniU1BvJPxabrvgfDXWWTAIqdkhzF8gVtjXnJ4E5459nXk8C85yxozwdhSq3CW5VwL3XH+YB5kDRLswy2lpXtdyhivPZm3a/hTf5u6Slsyl8XauHoXMlk9m63w167o7zgSLMFSH8Rx+WtrIzxKuYeBSbIe+DDlBgLyXD/7KGtxfvxr7xyfJpBUSn+sTT4UoMLxufwNmC1nDGDDpBe+vm5VU7cWIxogaWF+02Ej6weC198ES7coCDph9INM4EZJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qz90kbRlSCiycw/fWXDWtHbSHq0UaKtz/fRjtJJBNj4=;
 b=V/MATMm5zOV2pT0qYLO4We8SWZPQ0RANAhehlLAXdlmK962HWOPd9W+ZODi2qMw8Mfl/CA7dlVJ0E4tfkdiK1DFlE/mbjNfnJUX4sk7vI0Drk/jxywwOR/oilbiT7E0nYVucyJUMCTZxcJ4RLx9BfkA7SOU/dl0n3Ebo5/qKifNRzci4RKvOBhvMr+rHJMbT1NxNXNLC/71fO+xFesBa2hSz+tKj2RzmwiTPNtI8xMquZGWbMNeROHfN+TLvaEm7T4uls9OeLvrbz1YLSh949C8PCj3HLAr6i5uAjG3IbfShhm8mdEOrBeuhrvPgHitknpQzq5goKMhejEVNdcznrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qz90kbRlSCiycw/fWXDWtHbSHq0UaKtz/fRjtJJBNj4=;
 b=cWgNlU5Y9W6g1SQ4Vr6y1fPELaR5Yycw0szGQGAmOoBdVEUsb+gHMBsuZE5MdkkCtm0n8STgSX73Tu32bVe5PAb4aKs8qI1KQ/oajciHxkCXR7vRs8YB9JFRx8fROPGbQTaiUTvsMQMxE7ZIpA2ip2sWiusslfrZnd23fTZcO/es7esf0weJ66IO4tq+E5WLFboEsvdZT9ZO6gCGdaCmviK62kcdhgTXkXR9dIlp8lhKptiJcN68C/hfkLFLmoNBb9yqPwBTSRPJm/mljnn0X3Ww8q3rQ5AuWzCuJ6yPE09EhzFhNlJz6CqtJCE/qws4rhkPpunHZizlnw8eNHH3mA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:33:55 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:55 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:11 +1100
Subject: [PATCH 15/17] vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-15-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=2756;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=3X3KEwsGBL2tzpWuDaBKrTmJiHx4AzMLQRP4epXqLds=;
 b=C2p6GH8a0ECBZmZEPfAFPTEaOEe072+TkSFfCgGPs4XtwSV3/2zM8KIyJ5cPtgTnTikgKIWsS
 rotmuFH8P1GDql1fqD5NGMVVx5hL2td9FujuiWZ41tfAxmiipSzs5EA
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0158.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:24a::26) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c6a00146-6822-461a-d82e-08df57617e09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021123027099003|261102130727099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rvtwxu10SODAz1T0HBPFi/lAPwaZSObNlJYSEjLBfIs9ZwxTyjoBpiQMGzo4fEr8HnylACAeIfRBzMQlQWOuzF4cC6Ki2cMjCxwu7pWZowdBmYV5JVBctfNpYkzpgF6CtfZemtrOdIKZon9HLMunhk70lgCkIDnhBoRerZ/1x1RjYiIwng/t4kIGCN55b1LVd1bokQTREBL7PIBIiZKqFgo5e4x6yK9I/ywbezjUq7zqaGJBfiYnrcc4jsmM4V4Kb+QB78n55qnZAQDbqqdz68QZcn74E5LLYIYaCWn7lFxWiyFunaWTs7qFdeaTfpQJY/KSaOU2ODqreqfYeKyK4D0u333JgSRmnyCl8RNrkqzmV6/yN1M730bsSVX/OQImA7r5kfFfnTT41WoYX7BW8VTygrcZBtZD16eGkPeoL9O84zN7JL9Uh++DEtSeIffshXlAbNzYEQPo3tvdcGbSkSAujlftAi4QcGt5AxMFLR6gror5vMR6tHsKDYMoTrigv4HHKk2pZFPQQMBa04dwTshrPomHcMQsHKeY1id31mQZaPryR30i/kUYxo43ThI5YAr0D9bTgXBiYsmClsTUw39+VKg8D8jtmHOZLdvVrdfnUt0eS3jMBUME40jrsULet/bMEzQRtaZsr4uZCvPLw+y/k9tIQ8UDOi1mWZHD5zog2QXp6POf7V53rqc9UUb2qB/kV8EeKDOJvVnUm1CzRQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021123027099003)(261102130727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dHM0eEVId1F1RlF4UGdxUU5ZUDk0aEVTK1VLRitxU29NanNBYVptdEFHMC90?=
 =?utf-8?B?VlEvajdkdWJkVW5nSWVWY3N0czJBMVB4amVaZUhxVEV3alpzRnJIeU9VN1Fj?=
 =?utf-8?B?SVEwRmplMGdlcjJReU5qcmN3bFdXRkUwWnMyU2VHYmkxdmk0WldoWWxGRWVt?=
 =?utf-8?B?VU9LOGd3S1R4d1ozZjMzbjFjeE5WYmpvRkZaMmtCUWNiQWFZYVg1cUIyRHlG?=
 =?utf-8?B?eXFuNHY1S3VCRkxkWklvd2R6SFM4ZWQ1M05pUTNIblhLR0xpaVB0dDZ0Y3Q5?=
 =?utf-8?B?QW9wbkZQdk5Yd00rM0RXdXdLenU1d0dnU2FYTGc1ek9DYTNNMlpjZ05OQ2Mz?=
 =?utf-8?B?ZW9ZWjlRVGZYL0dJU2pTaVl3cmk5RUdnZUppT0tZYlB4dHdOWHdlcHdqQmVi?=
 =?utf-8?B?Q1dLN1ljTG1JTlFZaVMzV3QxRjFwZ2lPcGw5UDJhY2tFcThyUkZUUWpVbncv?=
 =?utf-8?B?WlltSGJRbFJNbmxhaEJuYitqMWR3bFo2ZTJkaFhCaGp2cGdaaThCSmdLcHJ6?=
 =?utf-8?B?dzRsQ1Y5RThZRUR0UWYvZUlNYTlLYlRjNGxYN2taMTl4eE5CcWZFZWMvbWR2?=
 =?utf-8?B?OE9FQW5BWHZYcEJpOEV2Zm1OS0sxUjhlL2lQeEFaSUR1SDJ6M2tnWHlVNlNJ?=
 =?utf-8?B?dTg0M01UbzhvVnJZYWlCMElYZnZmekRIbHM3LytQRTFHTWtUeVlqaVdiVjZ3?=
 =?utf-8?B?clpKT29PbzhpbXVsMGZyWlhlOW1YSGRvV3RHcTBkZ293UFN5WDNyZmg0UUs0?=
 =?utf-8?B?dE44bHhBeHhKN1UyMHRkZ04xTnhvUlREaGhGaFVmeno1M1d2QjVwK1FucUVi?=
 =?utf-8?B?NlJJeG45aVVEVHJRUEN0YzREeGhzUlY5MUIyQlhVZlpiY2pTeTB5all4QUZZ?=
 =?utf-8?B?OFhiVk5TZ0tsSDNkTG1DMDBpeW14dGZjV0VIbnUyYlduSi9CaU1IQWNJSVBD?=
 =?utf-8?B?WG1sLzMva1ozam1LQkxQTk92TkJhZW4vTlBEaWN3cFZVQnVjTS9tNGpwYU1z?=
 =?utf-8?B?K0ZxdDExcVVsNDc5bUY5ckdYMFpYd01VR25vWUlIdmFpcUJuYXNGdkZrTFZy?=
 =?utf-8?B?ZHVZRWZJWlpNRCtzV1kxTFNRelc4OGx3ckRIY3R3VS85RWorRWdCWTladFAy?=
 =?utf-8?B?Y0dTRnYzeXBmYkFHZlpvcXlZYnhoeVBkMWhFVGRjMUVSdGttR2l4ZGN5cnlp?=
 =?utf-8?B?Q2o5YkJPcWMyZGZ4dTBnR2wvUFpxNjE2YkQ0Slc4WSswbTlaVVlZTVhUZ0tx?=
 =?utf-8?B?OU5UaXZnYkdQT1ErbHlmekJSaHVVRFhCcTJKT3kxME1DTldNK05jZ1piaW5M?=
 =?utf-8?B?V0x2R044QWRCM0gzbHlpOUVBejVVUVYrVGl5UnRWWGVIYThBdXVVSUcvcHZz?=
 =?utf-8?B?V3oxQys5WVdvSFhRODBweWdwUjh1bzRVMWRHWlU4TU1Xa1ZVQzd4elZQUTdh?=
 =?utf-8?B?dVNBM21vS0xLSmFkUTVRS0ZtRmpyUFVIaFBVMGVZRTNUcHJFTlNrTUxDaWpq?=
 =?utf-8?B?WUxlWVNCQ2JHaVZxR0lqVGJUOWt5QXZhemNUMVpIZTcxcVEvV3UxQTg5WHZo?=
 =?utf-8?B?RlF4LzlsY1pNTGZEYU9CbDZYK1lNUkRWODVoUDZNd3B3RFdaajVTdnhYYmRS?=
 =?utf-8?B?SzBEVzNNckdzdnNjNjhUMVNlamsxMFBQblYrQ25RSm52WkZyQTAwQXJEc2hK?=
 =?utf-8?B?QVNLWC9lT2pRaUp2d012QVJsZFJSNHdDbDZCU3RLWDJxWjJ4S3dkZ2dRNGUr?=
 =?utf-8?B?c3pCMG1ZR1BnRzB4Q3pYME5uZDhzUUhnWklNajhGZ1pOdWorL0xVbFBaKzVz?=
 =?utf-8?B?Q1VjUGMwY0JBSlIrdFU5VFFuQmt5K3MrRGdCdDBNcU4wTm8wS0ZTclJkdk1T?=
 =?utf-8?B?V0ZTM0JMTlArazJrbGlBR1dvU2ZZaDV3RitNd2ppbFFWdmpra2h1TElDYm85?=
 =?utf-8?B?aGRUelZPa2Z5bjFNZkRNZ1N6NTBVTzJ1cFFnd0QwUXZHd0lFMkNrME5LdnhQ?=
 =?utf-8?B?L0tDMGhxUEcvcXhCcWNmbVlIalNtOEhEVHMyVDJvcyt2QjB0NHoyTlNaMTBK?=
 =?utf-8?B?RUpDZnJZd3F6TVpZY2V3b3d4dHBBb09jN3NaRWczTjZYaDI1KzNqZUkzYTN5?=
 =?utf-8?B?a0o5V2w4RHEzSWtFeGJ2dVgybG1ma2RHOHlzK1RWQk1IbzM3ZXl4QjdrVzYy?=
 =?utf-8?B?dHZoeW0xKzVvUzVSdmVESyt4S0RQVDBUTzdYK3ExZDl1bHY5clBBSDVTVzVY?=
 =?utf-8?B?RFRIenRrMWpaVk1uRldZVzRzZUFxNHQxbjBNdmdiL3BCQnQrYVEweTNyVmpa?=
 =?utf-8?B?K2VzL29BYkpGOE1HUTdWbW5GUWhnYW1iOG4xam1nZXRnZkZnTE5tQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6a00146-6822-461a-d82e-08df57617e09
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:55.0203
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xyQ/Utfh9BMLZJnLnXGus61Uh8esRg/kdYUspExn/7E92NVRPacuFojipjvPfx6AdkVsqAC0GyCGQ7aObJvfNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

iommufd now gets the ranges of a vfio DMA-buf through
dma_buf_map_shared_buf(), with this exporter's map() providing a copy
of them. The private interface, and its restriction to a single range,
are no longer used so remove it.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/vfio/pci/vfio_pci_dmabuf.c | 34 ----------------------------------
 include/linux/vfio_pci_core.h      |  3 ---
 2 files changed, 37 deletions(-)

diff --git a/drivers/vfio/pci/vfio_pci_dmabuf.c b/drivers/vfio/pci/vfio_pci_dmabuf.c
index c7b7eaa8f5c2..0203b851b4a3 100644
--- a/drivers/vfio/pci/vfio_pci_dmabuf.c
+++ b/drivers/vfio/pci/vfio_pci_dmabuf.c
@@ -106,40 +106,6 @@ static const struct dma_buf_ops vfio_pci_dmabuf_ops = {
 	.release = vfio_pci_dma_buf_release,
 };
 
-/*
- * This is a temporary "private interconnect" between VFIO DMABUF and iommufd.
- * It allows the two co-operating drivers to exchange the physical address of
- * the BAR. This is to be replaced with a formal DMABUF system for negotiated
- * interconnect types.
- *
- * If this function succeeds the following are true:
- *  - There is one physical range and it is pointing to MMIO
- *  - When move_notify is called it means revoke, not move, vfio_dma_buf_map
- *    will fail if it is currently revoked
- */
-int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				 struct phys_vec *phys)
-{
-	struct vfio_pci_dma_buf *priv;
-
-	dma_resv_assert_held(attachment->dmabuf->resv);
-
-	if (attachment->dmabuf->ops != &vfio_pci_dmabuf_ops)
-		return -EOPNOTSUPP;
-
-	priv = attachment->dmabuf->priv;
-	if (priv->revoked)
-		return -ENODEV;
-
-	/* More than one range to iommufd will require proper DMABUF support */
-	if (priv->nr_ranges != 1)
-		return -EOPNOTSUPP;
-
-	*phys = priv->phys_vec[0];
-	return 0;
-}
-EXPORT_SYMBOL_FOR_MODULES(vfio_pci_dma_buf_iommufd_map, "iommufd");
-
 int vfio_pci_core_fill_phys_vec(struct phys_vec *phys_vec,
 				struct vfio_region_dma_range *dma_ranges,
 				size_t nr_ranges, phys_addr_t start,
diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
index 2f3fa2787737..f5e9c1dff152 100644
--- a/include/linux/vfio_pci_core.h
+++ b/include/linux/vfio_pci_core.h
@@ -256,9 +256,6 @@ vfio_pci_core_get_iomap(struct vfio_pci_core_device *vdev, unsigned int bar)
 	return vdev->barmap[bar];
 }
 
-int vfio_pci_dma_buf_iommufd_map(struct dma_buf_attachment *attachment,
-				 struct phys_vec *phys);
-
 int vfio_pci_core_runtime_suspend(struct vfio_pci_core_device *vdev);
 int vfio_pci_core_runtime_resume(struct vfio_pci_core_device *vdev);
 pci_ers_result_t vfio_pci_core_aer_err_detected(struct vfio_pci_core_device *vdev);

-- 
2.54.0

