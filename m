Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773663;
	b=EstLC8DQqHsYTicrm7HiZX41iklTYOUDZkvDbGOkNN7d673eR2v5qPCNoziS6vGKRP75
	 QxzvB6YLL/yr9vh9tGAmE3ohAfU/nOJ65+tRqAEZ1YPOOYbN6l+Un36JKi2eFvQ+hwRvb
	 U/Dv8NC0XfX/ICgLUa89HaOkJRjaOtPF1j4HRGrnIvoNVdApAL9MCrvJ7w5d/eW8Ap84K
	 ccRBNa9jQfX2DcdXhMupYVixZ4/c7DDMfIItdZ6p71HOdJ0+7+Wt4OCLbPVf90OuUvq8y
	 jGjxwuzo8P6mpQt4v5lNx2fQ00mRJGWjJYM09LNZ/07C3m+w6ImbRMKVS2uBBSS6I5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773663;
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
	bh=HpDgraZrS6niR08oDcqvKgieXQdOli/sNannFdrglPE=;
	b=pV36nt7cuEQYVUViL5i+K+IM9Grf+agRksJam5/vw1XvYDZ8zWtavTkTXu3sCynMpQTu
	 Lu9Pg6KkqLbgVc0FYjH8i/rLPexgeqjShYtbDGWU+Yr56AIn+Y7wnJN+ENhoz63WpZvKQ
	 LJbv1Kt5hjXT5M7oVX+MAMhNJqwpP5CNlHKsDKvVQzdqOD6r28CnC/kds+daay1TaBJJN
	 pTnVkKLFn9P35mAe4MwkJDF2G38Osv6lMp2UejHm8DO3RMic5E21pX/PQczMm/3R+am9I
	 cyV7JG4dEGlh0hZdDjc0DH1wi4tK/sQA0OhK4zwVvSgDFiH7Nb0PmOF0I6qTittKmIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=trso69qK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.11
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010011.outbound.protection.outlook.com [52.101.56.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B659C606A32D;
	Tue,  8 Dec 2026 23:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B659C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=trso69qK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wysuck3j9QetKXgLdBn5LMSStdYXSs2YyEeS6Jb5K5exPnAfTgcy8kIHpkLPTMFkXoyuiDcTz2IlsdHDI5f2wtKu+JP9yzxPXBEsV0VowQ81cWQAcbEMeOVLnmWmlDn7OpcoxuC4duBuOUNu/4r/Yz0Btm3prAGXWtCquTosqJVPnbR6XO5QHMYPtcPgh9OURgKLg+XBIs/VPSDXfgyJzur5JvcKTmDDAtfFG1/7IHVkQ58Kz3oYADyphRVCsQKWWgZO1YMhO5msmV2ExhMw5p4L81C6a284+2E46l6E5oQ8rcSEZK8F6UwnLa7zbSC63cxX/pKVe8tm0R0byV2fCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HpDgraZrS6niR08oDcqvKgieXQdOli/sNannFdrglPE=;
 b=fAkgIf0BQZgygwerF6Xbg/XSKy4g2mYxEOfyo5fatlwy32H3NawcgImOoSMeUMp3icaHVhk9QCwOhx8gMp5+S8EYbE9zs6fBUCLhzo4GTfHPfRdPHW9t0QD8rF5wxGAaQQwqPNGrfMmvKLWZ+w5VjnmatOwA/gUYSu4S8UzWevbZ0fyvm7qxrJtyMWFClAqrviAraoHH0UoGJfnXIyQ8fOMAGhTgtcCOjRrty39/oM58dU33z1KlY13CFQs/Bm4vgfwtAhf0dj7EOsM9MFpQcw43STNU0EIttubt8ejXbREI3SJ7Pqjh4yzuvoo+cpH4TML8KcWq3q1pF35Y2VkvAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HpDgraZrS6niR08oDcqvKgieXQdOli/sNannFdrglPE=;
 b=trso69qKSgkJzyBp/4h4r9DaZqx36SiYP1FAW+PS3aRmg3dpO+/EFH/yUWDaG30AX2+c44Mcd44T2JuRMt4X81twQ2bmMmgYF9hAPDTAwZCLf98Z9EqgI2dLjcEOvfIbIuIfed71yBgZ3o6ci8T+HwDuSlpAwo3MMSfdjJAb5YyJWsXPHneMiX6Ry+YH8iIszmm/FSIy90oKc4X+ev7SY8SJsyp27jzmt36WNN8DKQQcGoTPQwO13Oofwqs3Nizhj6jOIix7l30BEq03i1zRsFXnP7Fltcc7HAs53fOzbaVVd+hPuolqYjLkTj8NSi+5rGap0sCM/83dxqUqhX0v0Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB8417.namprd12.prod.outlook.com
 (2603:10b6:8:eb::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 23:47:39 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 23:47:39 +0000
Date: Tue, 8 Dec 2026 19:47:37 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Shuai Liu <847807867@qq.com>
Cc: linux-rdma@vger.kernel.org, yanjun.zhu@linux.dev, zyjzyj2000@gmail.com,
	leon@kernel.org, rpearsonhpe@gmail.com,
	syzbot+fef38133c495aeb48297@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com, linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH rdma-next v2] RDMA/rxe: Mask the SQ producer index read
 from user space
Message-ID: <20261208234737.GA1253517@nvidia.com>
References: <tencent_5B9FB1BCC8EF36C5E2128B7D4D54B867480A@qq.com>
 <tencent_BEE58D9BBE7109C47C2796DDF5A4B958F609@qq.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_BEE58D9BBE7109C47C2796DDF5A4B958F609@qq.com>
X-ClientProxiedBy: YT4PR01CA0219.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::24) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB8417:EE_
X-MS-Office365-Filtering-Correlation-Id: 2083bf78-f875-42a1-4910-08df5585a46b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|5023799004|4143699003|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	l/rOb9AyRUsXXqTxp/F72igtle+SQyQFDGVZacd2qD/+hSzXyKKIk59a7yu+X16KLkey8GPGMe2INR45mAXxASIsO9bWMhBCBcBkO0Ry/cUaf3xaIFESKD/I5j+cbKiFd9aG1nsBMIKz+OKm3Ct+5/A9nbIgpPVy/ebxh3XgYaaS3PBMDN7bgxqzG+ayw8NM9RElLs3FIyeN0NIBbBUcKC1JGj+LT0ST88DFnl3XFlBFLLu0rU03VkJ8fcCvUEiHAStGiNhNCw0OkbDQU1HDoKFJxxD4zOkgBxeM/o4/4gqsQQiH8Laqm9YGnlZn4zdvfq6gv6P34JBiyeUn9z47nAsIsb4HnTZ/g/j6YV7178VxWA5D0RiCd4fxFbsI39RTHv4xqnVNT3WCem8mJpBc8VqtDz7XyUAy60gr79na7Z3Qljp632U+b3zaOoohT1VTrmoY0whmoCFkBwbCUJtFk7KlimYNt+7kJg0XV6T6tTZpU2yrW2Sj+UZN1I/X6s4xu3cN8n1PT9gzEzkbcuN6vmhOslGHFUdCKyBcF/s7D2dO/770kmkgcgGySi1VF0YZg63Ldwofvch44RW2LR1CzcLilTWd+L7+8U8gbN7h78Jws8pTn68qh7dsMGviy7yoTJUiOCNIc7IsW2YbXSfL9XXKqetv95HC1lEqpDQJ83k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(5023799004)(4143699003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BAjZYC3ti6eOG2aTKXFyA0P0sf39VI3iz1/lwCjjUCZiH5Z8/FeTm5Dzq5tZ?=
 =?us-ascii?Q?uP4ssC24LundHCx9VTMwvCOHxZSFsICnx9wjuaKvsBLpyzeoUW9VUXH4BOnr?=
 =?us-ascii?Q?h3UCKXhSUmPppo6urGMhYBTbeOUGuJ6mBp/vgoEs0LN8dS9EzqW8pYkIOFt2?=
 =?us-ascii?Q?kRFOuncedWx6EStGSasX3UJv1CQkDbZLhWHg9yjgietfqtufa+2uHWKH2BZQ?=
 =?us-ascii?Q?8Fxa7YY+pwp4lVYNy7hQTM1i72WY//8IHsNQfRp8nY3WjdEoSUBiJFZJfyKw?=
 =?us-ascii?Q?fF5ma96xPmNbiKBxQ+HGfTrIiZHYGbs75XIndYuAUcZotWot2HcDEjv5FPDd?=
 =?us-ascii?Q?BFrPUCEUtvtUXOfZIj1vUjE/FNP/KhRnY8mX0g10x2DGXiA0f7Vk2c+h1R9p?=
 =?us-ascii?Q?dQf0CThruQbsEYUG0ux9H+8p17JtN7oKJ6lENuQFhROIQsA/UXmEYl/cnxTa?=
 =?us-ascii?Q?Y8HOQ8ka+FP2Mo5J4ybRRHaK/NHnI6hcPRLuW102tqcRUKuA6rZWaN5OtZS4?=
 =?us-ascii?Q?zjt5FVZL5qOwjP5wnSTkyc1FQYmrKE4fHud1VDeeI12agIx8obQJojm4tn+O?=
 =?us-ascii?Q?2CTry6MT8OaPwcWSaDRQLXiQ16lRrB7tfFVWgg3vNgG9KMT849dNkmEM5Yfd?=
 =?us-ascii?Q?F4IRMTFpg0UudRSuzswibCQLPgo65bf/Cp54qdl+wKBCa2Tq+Wb/26UCV5D9?=
 =?us-ascii?Q?+RIn00Z0CuMytQIw6IIbwsxuhOWrdO95i6dTb/eSo4nirkBYRp85EB2Irvmy?=
 =?us-ascii?Q?yiykqyFFsm6jyuW9D3QTKaCtaCWND11sVvcpjZmnonXZwuwDtgYBU7qZNCdS?=
 =?us-ascii?Q?CdHFpddtDVh2qW7kQyfQE35abJ4MCHTzIs+fFWsw0oM8hG633hh/M80nbVLv?=
 =?us-ascii?Q?W5X5FZWhA0ako546nUyuLBbdgsw2mdwGBLl3jpN549Q4SdEOY1LfEZVMO+Z6?=
 =?us-ascii?Q?PJWdW1d6rcYXtynz/Spc2MHguixkCQZJZjBSCdSfSg4dgBSHwit0MEwV67IE?=
 =?us-ascii?Q?GnIROk1KqxRTaktblnhxvZehi/Hi2rOiVYldreM71iMP3SIt/YjgnTKXLpB6?=
 =?us-ascii?Q?Ne4/YvU8ETi9hfdQzBukfOm09gaASwCe5t+4sddy957nX5IbD36ZH/QY7p9u?=
 =?us-ascii?Q?ubrjykNdoJcZhqPYEDVhiVTwvnfHboBbHFcG+mOnhUTKAna1ziQ+Wr7vrPiY?=
 =?us-ascii?Q?8eTaX9poBzc6SM0fLCJ7aPTdaaHMJ5dM+j6xQh3DVpDgG8gYdLk8VRvVYl3S?=
 =?us-ascii?Q?BYAMvxEmXosrdYKjpjflfyf/mtCf4GqOwSqOgOaGkM3Fx2icm4qRHuF/Diz6?=
 =?us-ascii?Q?kMu6e3npIDQEJSSY9zLXF3SkVehqbxFJ4UIqIN0PDj15dinHsQJn+BvI1j71?=
 =?us-ascii?Q?dCn06S39vvyuoZ8PBB9fpyVLT6VKmoKIISgeNAUmEb/EdbVfV+P1L6PInhNI?=
 =?us-ascii?Q?KBC0nDbWTKvFqgUkTW+n68jQcizNLbAyZuxkpi2km+hMHWygNpmPpOMibYqb?=
 =?us-ascii?Q?EGC1kH+4vTHrhSVTdDR1bkkDgUi9jkAFmtKJOwND0dE9mz3gtWjA55dhKOhU?=
 =?us-ascii?Q?nk19YUTddEX/t1dEEb4d0Oy+GIk/93PuapwSSvzFZoY0DWgeMhqOzM6rEKuL?=
 =?us-ascii?Q?K7Gss27PLL+nDoBgbzRbYTa3JmKiewnyjTdMqWRVjL73cnYAKrdKAhAhDv+n?=
 =?us-ascii?Q?r+H/mgR6CUYWLSUOe9zMAz4uFI74YNiqi9M/5mScmqkKvEOB?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2083bf78-f875-42a1-4910-08df5585a46b
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:47:38.9549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xTdiX005yL1JFdtMK+m4PQ7TeyzX3M5ghIFPZKaX9EitUgk4ol1QeScg54JucDLu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8417

On Sat, Nov 21, 2026 at 11:46:57AM +0800, Shuai Liu wrote:
> The send queue producer index of a user space QP is stored in the
> queue buffer which is shared with and written by user space. The
> requester reads it without any validation in req_retry() and
> __req_next_wqe() and compares it against its own local index which
> is always masked.
> 
> The requester stops processing WQEs when its local WQE index equals
> the producer index. If user space writes an out of range producer
> index into the queue buffer, that comparison can never become true.
> Once the QP is put into the error state, rxe_requester() then keeps
> flushing WQEs forever: the flush path advances the WQE index with the
> masked queue_next_index() but the producer index stays out of range,
> and each pass calls rxe_qp_error() which reschedules the send task,
> so the loop never converges. The send task holds a reference to the
> QP for as long as this lasts, so ib_destroy_qp() waits for the QP
> reference to drop until it times out after 50 seconds and the
> WARN_ON(!ret) fires in __rxe_cleanup():
> 
>   WARNING: drivers/infiniband/sw/rxe/rxe_pool.c:212 at __rxe_cleanup
>   Call Trace:
>    __rxe_cleanup
>    rxe_destroy_qp
>    ...
>   rxe0: qp#17 rxe_destroy_qp: cleanup failed, err = -110
> 
> Fix this by masking the producer index with q->index_mask when reading
> it in queue_get_producer() for QUEUE_TYPE_FROM_CLIENT. This restores
> what producer_index() did before commit ae6e843fe08d ("RDMA/rxe: Add memory
> barriers to kernel queues") replaced it with queue_get_producer() and
> dropped the mask, and keeps the requester, the completer and the queue
> helpers, which all compare the difference of the two indices modulo
> index_mask, consistent. rxe_qp_init_req() also initializes
> qp->req.wqe_index from this value so it gets validated as well.
> 
> Masking the index in queue_get_producer() instead of checking it at
> the two requester call sites was suggested by the Sashiko AI review of
> v1 of this patch.
> 
> Verified with the syzbot reproducer in QEMU: without this patch every
> destroy_qp hangs for 50 seconds and hits the WARNING above; with this
> patch the reproducer runs cleanly.
> 
> Reported-by: syzbot+fef38133c495aeb48297@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=fef38133c495aeb48297
> Fixes: ae6e843fe08d ("RDMA/rxe: Add memory barriers to kernel queues")
> Signed-off-by: Shuai Liu <847807867@qq.com>
> Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>
> ---
> Changes since v1:
> - Mask the producer index in queue_get_producer() for
>   QUEUE_TYPE_FROM_CLIENT instead of checking it at the two requester
>   call sites, as suggested by the Sashiko AI review of v1. This also
>   covers rxe_qp_init_req(), which initializes qp->req.wqe_index from
>   the same value, and keeps the requester, the completer and the queue
>   helpers consistent with each other.
> - Point Fixes at commit ae6e843fe08d, which dropped the mask that
>   producer_index() had, instead of commit 5bcf5a59c41e.
> - Reword the commit message: the flush loop never converges because
>   the WQE index is advanced with the masked queue_next_index() while
>   the producer index stays out of range; the req_retry() reset detail
>   in the v1 description was inaccurate.
> - Update the subject to describe the actual mechanism.
> 
>  drivers/infiniband/sw/rxe/rxe_queue.h | 1 +
>  1 file changed, 1 insertion(+)

Applied to for-next, thanks

Jason
