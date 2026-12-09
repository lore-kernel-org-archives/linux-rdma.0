Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838945;
	b=0fmLzQj8GmtCxLd3gBFqcrhI+UIPvWQD1I/jCuEOPbtrNdwQXLic62dwjFfWaWR8+cFL
	 xFvzMZOZpuaBUbMvhQievQILOvg7mblE+diz99n/mhMsvaR7zctu3gfFVcjj0IOfRcA4L
	 vMEFYMqRuPVob0mbezZF9OfWeHgI2mvn2hl9pAofjEMYYT2fsFfxDP7psq8iXCRbOvjcG
	 gdGIOcKmYTPkDtTdUdRdPQmi7NHLEmKJVN9Z2RdhGA96bYi7y7+NYp5bRIyTN038zgAYr
	 6nRxl1ZTCLOfWT8zpM+LwCBSMKf54YiZZ1UbSvISRpRl5ttIebhgom3i2PeufYDz59g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838945;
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
	bh=t6KDOpNWZsVCrJB5nAej5C2NpYeBFxoBBjDJ8Edmc4Q=;
	b=PQCnn5YTNPE/Jh/Lp9L7JvJg5mAWOaxEovm0R2XQt4eLEoJH56YLIn0wYOQ90SGKPTAk
	 e7bpKPEs7yeVcEYXZRfOKsMpTkALGt4BDWjyFFZuEE3XawbMR544GDdMc6CF5IGLeQSVx
	 YcDc9sf1BEbABLgrUNfJUYvU8h6MvGtYWXDY7p8ansSFiJ89OlUlLoZa3f/2DBkWVJUjM
	 5rnwkHWRyOdA5niEJJOmkZYPJv+kOoYVgpX5lrf05Mtk7+LBwDj0HN241cr23N1lupxNk
	 IrSxv3O3gBMcyABTUZPrlnMpg9QNxifCupBM5X2jAF6ehQ1mC/tKLXVFvhFK8qBz+xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AeQZPoEj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.53
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010053.outbound.protection.outlook.com [52.101.56.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AC3606A31A;
	Wed,  9 Dec 2026 17:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AeQZPoEj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OFoj74IoIBOwfWX2F87LK06fMCZS87pdijhXi1oI+lSHOdpyJuAhwkNR/fZy6enhBcBH3w9d1KdNfWCM1f8LWaItfpid81suHn8ErsUxxRbHn+hT2J8qQsXMQLztO53i55MYfSej+LG71YgOrQ0mzOpyDKbnUPfvZGWdtBd9z8p8qKH1fQkBSmkGLvKgFfhP6ch04QGkZXK4qSoQl2DgJkWNC54qdPlRnn1rCstHG2jf1NcX0FYzaVmHheHQhJp7tYnoIqBu6kLLOcH+jVneGc7yiDiZEI7L85AU3mIdlNgw9WlHmgyHccTPDHjT4rLV57GpgOftW6M3BUMp3hSOxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t6KDOpNWZsVCrJB5nAej5C2NpYeBFxoBBjDJ8Edmc4Q=;
 b=Q+3hBPKO1NMhdPs2XmWr8eHvEiiiF2CB23zoEYuvweU3sALIAjR5kLHHAflsJfM1v5tOMvJUBaJwHqAGsUUayvwZvSvgRguFozg2+n7NBnoGXEMeya0SCk96fr/QnoHoyd7/IG+SXv3Yj2x70hgIvA6yIhf4fv4XTBJWQjz/cUSoykeNUMQXIZ6tjvuUha4U2aK5AKkgdLSp6L9uYZdU/bgiBcqw6rWausd2aPNDQnBltm+8rruYYs3Jv4wBrMx/Xw4+eXTeVTo5t24HVx4wiFpP/wMUXaUg0tF4Zpp4tuUKX/YtjGi6FLa0xkoxFMnBCp6p6LZBcsMHTewQ61IpGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t6KDOpNWZsVCrJB5nAej5C2NpYeBFxoBBjDJ8Edmc4Q=;
 b=AeQZPoEjjoniBy7IADMWH2v/9elggQoHWgN7JoAxgsc725H9CkP21kHxoW4lRRvo70NBbYEUodGHTUwqampmax7yN4GHtMAwArU0GSs+1IUD1Qmmh+Yl47gSDwOjz42Egh3hrNBFdI/vuz2+AJSHddJJSegmLFZHLqACgfYn1+FnYypy+ByxadHh+G1+8G+clQ7wMn7lCzA7n6mFBXCAb/W6M3cG6xabV5FZgTexRY5ysYc3UcRmyaY390DuYrmBfIYehMpFHY+t0BX7/e6/4tf7AmWr0ZS3iWnKqZgi1JaRmRQ8Xj97A7ProzBdt7zjoJUeZzdHbRmni51EcoUNmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CH3PR12MB8484.namprd12.prod.outlook.com
 (2603:10b6:610:158::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:55:21 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:55:18 +0000
Date: Wed, 9 Dec 2026 13:55:17 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Lee Jones <lee@kernel.org>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Eddie Wai <eddie.wai@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Chandramohan Akula <chandramohan.akula@broadcom.com>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 02/10] RDMA/bnxt_re: Clear en_info->rdev on
 bnxt_re_dev_init() failure
Message-ID: <20261209175517.GB1817689@nvidia.com>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-3-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207115153.2995616-3-lee@kernel.org>
X-ClientProxiedBy: YT4PR01CA0502.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10c::11) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CH3PR12MB8484:EE_
X-MS-Office365-Filtering-Correlation-Id: d2b35c3a-0364-48e7-67dd-08df561d95f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WP0H19UJpCY84Ro3+GksKG++GzM9UAOuxkO/PqzrkXuVENpSbSlGA4iakf032DwjXtDFIQ4uJcExoBp9lG1CwwGPRqAd+85DPaHWX4xPT+pZoakm1mDUlko3dCNlpmTTUiY6BvwUtuKeDXv85PUbLzQkPkl7GTRPBibdoqt/dfSRKeL3G+II6GUsOEgWtGuM7BvzwGN9J6CUXTeM/slQLbSvDqUfPMeQWoGnU29O4R2zmwcWlcQJRrH1d5ngzgTWAl8C4E5Jl8BdjOe9NdRmfTjjWQAczzPRWa/Kl38gtEQLuo8WUnXCk+trzHIz0FuqhO4DCss7Q8yUI9OaScm5SwQDSVpMutQmrcCiHIZfPiHvaGJSizoe8jWQ09UFEFKAAK7tf5ZupONquKdkGFwWLYa3MhlHqOeWcoPROa4Zl6w8JC3W0jM7bxIXdnPM1rV4yVHEp+y1Lah9D37NOy/JJ1xl1zyXvH9YMKorAp1DMI6fe3l8fOCJ72v6LLiglj5qNzr+XF1q2cRInAfnGIgeGmudrHVxC4InI9uMsI+pQrhYwom6s+PDz7e/+kOuY/MC/0E46JYvLGj/O4eQoQhOp7O++kFQedrl3zF3y93+bHZOBQJVNci6dkqHnMYBUJ/FFukheTiOTP/wnZwGXkxQ60W3n+hQG0hR9S4WawgBC4k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nrYUHHMhLWtoBQenEE97YCuahuErR+2Y0rXXU2GyWYOhExdBIO/xtha31YK/?=
 =?us-ascii?Q?8Pr0uSg9JxTkV/ZT4e8wwmrUqhWfoJQnbvS/MY+0aB60jdWBvz5/Grn9z/5K?=
 =?us-ascii?Q?stDp4IYNAM4IVihlAsUykCVK6WnMKy0zsRzY5iofIrcU/Q6ytb94x2JKKjGZ?=
 =?us-ascii?Q?Sb+yqLGtUoPaWqArvCcMtTEXAVcXNFqUDNyiptFzYIK1UDT2IDes412ejFnG?=
 =?us-ascii?Q?WI8CLDGDeyvOS/Vrp+nArTy493USHb9grbWOpy0eKI89H9R3EcnfJTnYX/PO?=
 =?us-ascii?Q?3QPKYelTK0lP20ThG1VmjjsFjRzf5nYPeUHAYwIFN5QB4pd95p7gBFyedBkt?=
 =?us-ascii?Q?FDu1o1C6pyzO5SACS8At3KMWt60fvmWjLp4PcbyPcLzcxxtepG1kMNd9xDuC?=
 =?us-ascii?Q?G7O/Mu+12Vow6L/rqI9CT/VWFCvXzadWVewdcCqryNsn66VvCbYaSRR4sMZw?=
 =?us-ascii?Q?Cz5+Ytv4mSIhAVh/XIJpm6bCtbF4rdoRvSuCSE62N8gcoDkJOgATEJutPJ0M?=
 =?us-ascii?Q?3WAqjZFaQYLWqU+Q9X9YdV1FU1IQzBzktC7P1eH0+/bXgWEbEX1nKAiupXso?=
 =?us-ascii?Q?T+RRbJ6Xq52UyOnBFWwq+1I0jSA/L9l3A4JfZJ7tdySvi/S0Zg11w1F/iAHk?=
 =?us-ascii?Q?pGqDLcex/ugCC225qpNPM0nNWlfIO/KYqhk0Wutnm1P+PemihhDu6RafMWls?=
 =?us-ascii?Q?B7Od5iRNbG38R3OJuHg2+IMZNjVdHZXqDVVU4CDblbIZuuhadRWT/6IQHuh9?=
 =?us-ascii?Q?oJLjiwzbIUxvuZENqzqO/iGEOofes8/nY0qMh+AnooJF/+lBqzrvMtGhZtpd?=
 =?us-ascii?Q?nsgKjK/3MhHWMX2zw/bSdE+m2Rj2ug28x03YWKXyshYLUbXuvZINjAtlKKCx?=
 =?us-ascii?Q?yVgYnCL5wooQp0Y2z9+F/jn0ZzrLltfbfGjmesx+JbazXpMMz9XgJ9n+k8+N?=
 =?us-ascii?Q?ZknRUksDa9yrPvTCvIUGVqrBoODF1owjA8hW1a8tkD5JLg+DMihPt141xpyg?=
 =?us-ascii?Q?kUjRyRP5Pjvz2AEYnqMSPl0uNt9lVImpPdpxAvkvGAcyVFnSksWsSj2fWNa0?=
 =?us-ascii?Q?ahl3ngAd5Hz+PiSkTulf7VryM4a7rY80oAlgTGQzQOgr+Ai5VI82NCsX6wCQ?=
 =?us-ascii?Q?hz0XFnZEJ5FiSqyfUqhcq9ttNP9MJU1QUvG1piox6VHb7ohjofc2JgjAtigL?=
 =?us-ascii?Q?dZ4TGTAkPZ09BsJ/g3pTqhJEaOTB3I67gj2y4x42QhHbcWxUz9Kd8C1lF1sm?=
 =?us-ascii?Q?h2DtlAgn3VcfD9OoZjUX58SBzRsSQxJk2FjRrWlY5+KX/HD7au0nocmAmYF8?=
 =?us-ascii?Q?saCFVpWu/hhT36EymIHu570PL8nnXfXQ3sHZGiKqICxS6dWc0jAhQAW6Q3qG?=
 =?us-ascii?Q?160kIMlJFwr081bYFDyHfB7OmovOwaDCNQ0J95gt5FKyiPLpvkrBYsvr6Rve?=
 =?us-ascii?Q?JHAxw1KPDVXTOWSHxt/243Ng4aqeHTf3+gu7BULW+jjBuThKwCtjdMYsVrc7?=
 =?us-ascii?Q?yuOYkYz2MSqVNoGC3JS21HyhSi017lIzfuS+7vbxnco2bCNnLZ1vVwYS7U+F?=
 =?us-ascii?Q?U2gm8EacxB61C7y55ycDrlFkuJMjrrw/XFMQ6El7B1RvdWAFN0fjKk0Rus8v?=
 =?us-ascii?Q?19XIXkZcUVNqynNUciVcVwMMJ2ol7R5t7B6RWKzobfUkgoiB8zChnmIjCVLg?=
 =?us-ascii?Q?czRGKdr/OQYUC0AW4BvcqhjB88pOYp7GjSpggfm89Y3GXqfU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2b35c3a-0364-48e7-67dd-08df561d95f0
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:55:18.0500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OJvyJPIk55XmO2bPDY7gtKFfqWR4hp90pqt1p8D5iPZdY2fFU7qmOSbXa601dele
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8484

On Mon, Dec 07, 2026 at 11:51:00AM +0000, Lee Jones wrote:
> bnxt_re_add_device() stores rdev in en_info->rdev before calling
> bnxt_re_dev_init().  If bnxt_re_dev_init() fails, the error path jumps
> straight to ib_dealloc_device(), leaving a dangling rdev pointer in
> en_info->rdev that can be dereferenced by notifier or removal callbacks.

You have to do better than that.

The bnxt_re_async_notifier() case pointed to by sashiko is not
possible because that is haled by the bnxt_unregister_dev() which is
called.

> Clear en_info->rdev via bnxt_re_update_en_info_rdev(NULL, en_info, adev)
> when bnxt_re_dev_init() fails.
> 
> Fixes: dee3da3422d5 ("RDMA/bnxt_re: Change aux driver data to en_info to hold more information")
> Closes: https://sashiko.dev/#/bug/linux-2289991a-d0c0-404b-b4c9-bfe1004313ad
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/infiniband/hw/bnxt_re/main.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

I will drop the stable and apply this anyhow, just because it doesn't
seem like a great idea to leak the 
 
> diff --git a/drivers/infiniband/hw/bnxt_re/main.c b/drivers/infiniband/hw/bnxt_re/main.c
> index fa0e1323a326..d4d6cc597a5b 100644
> --- a/drivers/infiniband/hw/bnxt_re/main.c
> +++ b/drivers/infiniband/hw/bnxt_re/main.c
> @@ -2450,7 +2450,7 @@ static int bnxt_re_add_device(struct auxiliary_device *adev, u8 op_type)
>  
>  	rc = bnxt_re_dev_init(rdev, op_type);
>  	if (rc)
> -		goto re_dev_dealloc;
> +		goto re_dev_clear;
>  
>  	rc = bnxt_re_ib_init(rdev);
>  	if (rc) {
> @@ -2466,6 +2466,9 @@ static int bnxt_re_add_device(struct auxiliary_device *adev, u8 op_type)
>  re_dev_uninit:
>  	bnxt_re_update_en_info_rdev(NULL, en_info, adev);
>  	bnxt_re_dev_uninit(rdev, BNXT_RE_COMPLETE_REMOVE);
> +	goto re_dev_dealloc;
> +re_dev_clear:
> +	bnxt_re_update_en_info_rdev(NULL, en_info, adev);
>  re_dev_dealloc:
>  	ib_dealloc_device(&rdev->ibdev);
>  exit:

If you keep following this you'll see:

	rc = bnxt_re_add_device(adev, BNXT_RE_COMPLETE_INIT);
	if (rc)
		kfree(en_info);

And zeroing memory before freeing it is not something we do in the
kernel. If something is touching en_info->rdev after en_info is freed,
the issue is not the rdev pointer not being NULL.

Jason
