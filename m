Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841154;
	b=Vp24xVugtFGDrNdtD2nPRqyIv4Vx1Zy8x7RyalcyvUZPuZ7Gqw4xZPQlC+bZnVTObkz4
	 GcRlwzc1lhsI1G3fQYGymMDoTI6L9Gp5bKjTDDjgNhAzw4bWTQJ9FUWSHlPnmLjViLYsX
	 xgSpz7jZqFidSdBUKqxN+P/CdYybzeKNfOPMSCXqXYAO0k8iSYsubmZMwcaSlI3YJ0fnL
	 ibOJ979Qu33/rjpYFoKzwFNgxJRFwNCPtpwofcc4XNsttWPtMUWyjddHD/Vk3ZV5KDACE
	 lUf7QKrPVqacYuyaZS62iC70lFGIN/1b61uI9dAJ2H7+nplCvFSdgp5BFkfDSKJGoDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841154;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=LLnZW8WIMQeeQ7LdHvVnAi5mcy18so2CLR95duorRuI=;
	b=UKOjOu3yAB8obz4RN1eiOCVucVT2CI0GTEpI+y28DQaYy5+sWHbuDJib7afWwGzUrGui
	 sa06QZD5yXBWqz95aPspCet5bDBGMuuAtWAHy9hZCdkz4iCURaCxpWBCdhFv8rS8tB6Vc
	 CCTf9myFXh0q7DGP50fAb8nDSgDs1axFeaLSKoZLIVFo6urw7nPkW6GmZXEUhsUsiwsY1
	 5gwm7J8EsJPC0x9JKtmdrOH70qe8Vsgybtv0vacVIvapWk5UpUtIHHo82OFK1eI5Grk4v
	 dlB8GNNj7tBcDZuRLcWnp26ktcNLNfBPDaPEd03PJtZhVs+wEbmAEDYz11bDOYjdHbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=upFiSC5l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012069.outbound.protection.outlook.com [52.101.53.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA43606A31A;
	Wed,  9 Dec 2026 18:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=upFiSC5l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pAbHfgJ8womcvwigUhSXnar4yGOaRY4siF2jYNv5pA3EEE0TcbXcPXk+mQDwaI4SFl6UEe/m2f6iSUOcFD9Wi059j0N2lFZrHcFCkMEfbh0nBBUKmu3YL+YwXqw7Tmht0umiPwXyixhOGvAYtkCO1jKeAvb+7BvOMJxmYg95VC6mJ7VC87eQDBfNsIF1aPK4tS738ZOCEF9625HuhRrMD+Ut9vlNdUShK9Bx5niurJXdp3VwQlK/m3s8qOHaOA/1Uh8M/sez/0LgqGzyzmTjZZUs2SMlv9GJo5xBf0toTGcuxEZM98ZNhn7qMJzYlAJFagdIR8dbW/T4pjfjq9vVbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LLnZW8WIMQeeQ7LdHvVnAi5mcy18so2CLR95duorRuI=;
 b=ZMh874dkIOw2Qjj9TDCcfHVSCMJMJcOzE3Blw8hM69GcNgzJK7DAFMisHcNghH9OSsa7T7pCyyEQmQ6FecC19HgESB+lHS5bXWqpDJXVPst40qEUSgPhWnwwqVJ0hnHblcjUq0GBrXkFWKBR0ZnTBKsxZPkQj4CfzEKJIO48EaKf7+h5LcG9wWzEGMTfHdsuiB9hr48OKu1nNFeqDMkB/jkBM1O/l5wSpWYc/rtjCw2dmTRjb2e/K6qx8CZeJW0nXXiP2h81BP4qlHsEV2mNrPeu0lYbJ2YPnBYVADiz3r008Es+apnRgeAICBiQOomwsBIyCWpis0fH8yZIkOYy2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LLnZW8WIMQeeQ7LdHvVnAi5mcy18so2CLR95duorRuI=;
 b=upFiSC5l+qNHASmNefi4XsOFtc9nvnn8nRZg1Ksnn2b+sGk5sYEHOA9tpNG08tY/pibF0tBAQikwUxNigv0WCGCjOK4mKxzHYGGC2o22HX98xEC0mr3m4twf1Dk6ZxJSxpV/G4v5e9eJWLu/vUNpCdpu6Q731kFCY+5qabedM+oD14QYX7mKnn3mF4esSrBPdjLq1Q29de0P+9/zxR0teCjZWlkiyV1r3K0CdKhN1kxELv5lXB6NSNF5gFxGUnVW18Nxy2Y1nLV+vb/Hu53hBbMXt1lP+nhxC5EKLU7finiIL1q2XzaY1U63SCzcJtkrtp9bwNVkQczxMtv0p/ap8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH8PR12MB7279.namprd12.prod.outlook.com
 (2603:10b6:510:221::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:32:28 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:32:27 +0000
Date: Wed, 9 Dec 2026 14:32:26 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Bernard Metzler <bernard.metzler@linux.dev>,
	Chandramohan Akula <chandramohan.akula@broadcom.com>,
	Cheng Xu <chengyou@linux.alibaba.com>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>,
	Eddie Wai <eddie.wai@broadcom.com>,
	Jacob Moroni <jmoroni@google.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Michal Kalderon <mkalderon@marvell.com>,
	Mustafa Ismail <mustafa.ismail@intel.com>,
	Rajesh Borundia <rajesh.borundia@cavium.com>,
	Ram Amrani <Ram.Amrani@cavium.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Sindhu Devale <sindhu.devale@intel.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Wei Yongjun <weiyongjun1@huawei.com>,
	Yang Li <yang.lee@linux.alibaba.com>
Subject: Re: [PATCH 00/10] RDMA: Fix 10 critical bugs across bnxt_re, erdma,
 qedr, and irdma
Message-ID: <20261209183226.GC1817689@nvidia.com>
References: <20261207115153.2995616-1-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207115153.2995616-1-lee@kernel.org>
X-ClientProxiedBy: YT4PR01CA0497.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10c::15) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH8PR12MB7279:EE_
X-MS-Office365-Filtering-Correlation-Id: a0abe3e1-2ed1-4116-b6f1-08df5622c6be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|7416014|366016|1800799024|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	UgPMs0LyG7qTLNUtVkMQKUkPcZ2NcbF3/kTXouMSTxMiFWv59eRXfcSfeyTQCMg+4smUqEh0QjXpfsD4094H7dWIVwViqxsTTn0Ud721stnJlf6XVqhAVi+0fY8/BYMc+WyNdwRArtsXHZj/uOpE4hosudLwaA/zb0tfmS4q9PddZPZxYNC6pDe1CrWbWdnsHCJx8xCAaXepB6IvHYJefVluup6+CiTolHxsv3cDp3uqDrSVhiQFdB6oN3aM9yw1+E9ElXbsPlHsEcEK9ukoajGRWQeMVVFOvJ75lV7u4O0tpcRkXvpdve4NoENb8b4zQLPIibSQmK2KgXKNeUEoJNjz5XORSdCdrNVUDPIS9odMcmCX4nWE4A7bE1ejj0VaEGTaJ8+tC2zDv+A/AhPAQiygKToQ+BRk9s94zeIkaVO3IhRyUIzILV+bwZIqSLfaWBNWKJvgOlZAvEbFD4GQjfOoW1PvYd5doHp56hpaIL00gmdjZXgvU4ZwtpJi6JsUnXT0ztTH5N5EFnpF10it0/TqjV6vaBKggxvO73U0gkStf8h8W6FeQh2WvLdUsizRudZABWkTi53q2mR5vP1ELfmgVPjbvGBMXiuHcgWWgrriy3XPN52GKeaH/Gz79nOxCs5FBJKfN6aQSLGOPbw8wCdzUW2xqjAuLa9yPR1mMxY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(7416014)(366016)(1800799024)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tEPOVG4LuDxMs4m67brYwQLtmT313dw7tbEL38uAzaO61KE3x5BRlBytUyms?=
 =?us-ascii?Q?LSpueTB4cM1KaCNEQaIXq0SrrnvU7JBl/mqkKQSaeLGSkVvaTm3O5mrTYDvP?=
 =?us-ascii?Q?xv3zbgyommVEKBxFl2M8HOS8Of6YPehMIyZZZXxGczsRyfBda4HsfLGsUgUr?=
 =?us-ascii?Q?uN+KQHiUn2X7zNIu+OqHYJPzDozkMfz2jkEI//4A3vKWhxd03g4iD6eDvji+?=
 =?us-ascii?Q?pw+qStsizs96b5h9Vr0hR1TNbBFEz9W/6TvdqrnS/IkM9SyRWBtjsj/4jlSv?=
 =?us-ascii?Q?0NefAjWihKfBCovNFcZ2ZaN9sA0++e/cEFVYMR0etOkHL0dkh7jUq+02+gLa?=
 =?us-ascii?Q?v2u5l5VBf4iJudvBayIBjqYdo1ikrIaOVCJkrln2Jgk0VwfA/A0Ckf4QNH/s?=
 =?us-ascii?Q?9mbeLeITb1FZD+gaysZRo2uC5g0zm3c9sNGOgXChxofZokgS/vBlfgXt4IAo?=
 =?us-ascii?Q?i3hV3GYEvz2EAnM8OhswOTZpxIAFCeIagJFqcmJK2zh0Kb24HoWiG9/lnRmz?=
 =?us-ascii?Q?6ojC3UtUlg8o/DZhn36/6itN94qPIc6fe7G6ShiDRg/E4MskViAawVN2azQd?=
 =?us-ascii?Q?Q9VyjsXatQOhVC9qUHLGKjfqccvq6a0C00KTHadSbb7aTYhff8UaR9ogkhg1?=
 =?us-ascii?Q?f9KOtLWfZHy+57VeqMDuWDD/OK7o+h3bjRSbEEVv6TEGcOHTvU5Watm6Yrc4?=
 =?us-ascii?Q?QTkBukN5X6KJA5tJEHTE1W9sKeXD9B9tXtBbRXf7D6OqimVXa5yIAQ7tZ0+Z?=
 =?us-ascii?Q?WW+fI9PCQ9oyvm0+dpcdB2uW5V9TPHmxjfyh1uESYcKbXZWdPiV4k+dngzJO?=
 =?us-ascii?Q?U5m1GzFaGv0BU2IOmxm76FHGhUwlScLwgb4eBqDNHRa6JNSiQuhSS2fOyvxb?=
 =?us-ascii?Q?hzzr4VHmYRLG56IteLROFwsDSAgtJxrBeQn9sQXJe1fgug4RE2VYQYsq+lp9?=
 =?us-ascii?Q?9qrf83m4kmJ/0FtmW7pZ2cEcgfnsBPYYqP99mj9G37eKBLfJaD+6ljjyRXgv?=
 =?us-ascii?Q?NIC2xrS/TTeBjHU/+ESgeWB5ete8MCaytv8F8O4Skl7VCBqhOq35odZ5z2Sz?=
 =?us-ascii?Q?UL4IjUoYBKIl4WORWztR6gtDtjel+xrFmhsi1NUm9AgunZS5NUKDnLB7hbJI?=
 =?us-ascii?Q?912Muo/2N4RRQEtk5HWWTjzr4bJjeE/lQLo/Aow9XtWWEU2hLiFyTq01gMWJ?=
 =?us-ascii?Q?nJSl6KWj3Wr5VqhUIqG7tJKuEJa05IKRT0o91cVcirOvEQWTxvSbTAlcoByB?=
 =?us-ascii?Q?TtAlmpa6iV/yUwD/TWWJI29FdfJm6tXNtjWrW6PANNaBj+28jl3a+ZzsZ5AJ?=
 =?us-ascii?Q?nTA87n288xxPQ124iIDST0uDxSZNte9OczbauZ9dbxv3RDm4qSeW6Alm0NjN?=
 =?us-ascii?Q?T61hlAvGUKgCFuxriCHNlVzMW7GXWQIN7gjb/EgNLHcb9yVWxSDiF1rW+EnC?=
 =?us-ascii?Q?wB0B7R21wlEqha4a62z82oDXQJOWdTK8BH8KAldvEdvDvIIVAAcB030JsJjH?=
 =?us-ascii?Q?wgp3TmWYZf3FijdNq6Fe/ajwN8EpFpQcZ/SaB28AeCsCb8nAP1/DhPMsnd4K?=
 =?us-ascii?Q?Umb0fN4FnSALMF32+AaE0PPyGkYHo2rWYCtsxK6tGz8T0tBhXgoxH0txSnrc?=
 =?us-ascii?Q?reKNKuRWtQhLRRfxk7vxkS+Wm8vM4m4VV6kO6ZdR/zoNgG4ByjGV3Qq5p/GF?=
 =?us-ascii?Q?yIVu4fKXMKvDUSOmadBsg6a+UtnABxkhGjP5fP4UQ2UCbqMt?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0abe3e1-2ed1-4116-b6f1-08df5622c6be
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:32:27.4492
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7euSNYo6/FfifQgt+VsqkrrjR4LX6Hr0RFSG3thOm5LOQko5mLEtfXzYEfqvpgWG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7279

On Mon, Dec 07, 2026 at 11:50:58AM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses ten critical issues across bnxt_re, erdma, qedr,
> and irdma, grouped by driver.  The fixes cover SRQ SGE and resource
> allocation ordering, device init error cleanup, umem and user CQ
> validation, QP XArray publication ordering, double DMA frees, QP
> creation error propagation, and IRQ affinity teardown.
> 
> Lee Jones (10):
>   RDMA/bnxt_re: Allocate SRQ SWQ before creating HW SRQ
>   RDMA/erdma: Check ib_umem_find_best_pgsz() return value in
>     erdma_mem_init()
>   RDMA/erdma: Validate user CQ buffer length in erdma_init_user_cq()
>   RDMA/erdma: Reserve QP XArray slot before publishing QP
>   RDMA/qedr: Fix double dma_free_coherent() in qedr_alloc_pbl_tbl()
>   RDMA/qedr: Preserve error code in qedr_create_user_qp()
>   RDMA/irdma: Clear pbl_allocated after freeing PBLE on registration
>     error
>   RDMA/irdma: Do not set affinity hint when request_irq() fails

I picked up these ones and dropped the other two, thanks

Jason
