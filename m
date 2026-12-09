Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838267;
	b=xzuRvdQ4M08gINITFRm4uGRzjEZMaw1thT3lGeKdUDRKNg1W37Q5pTTLTNOU4OudfUS4
	 u55HFjGo9vwH3wrXc3KN1IA9nSxDSEZvLphxxdm1GVOzxcc2PhDmFk9wkcl+o7Xy5nWW9
	 ksYsx0tttLV9Zo2WTWTeBYPmvUwcjw1Lu86aFnNqCXtBjWKwj2oOI3OOM2brmv9pu5b7V
	 vVQhXfREiKPYIYNU9BdQsXIrpOZk3Nddm24V+wTaTTF6W7dQ7HsHC7o711TEBm1ilOsjh
	 NLE5ZguyM1druWRTX+LsM8Wur4q4tKFeW3C0jnBn1QJQoUbtap2Io9Hxvd4VqlzfYhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838267;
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
	bh=mxe1PkqcQhlYYkLyZ3YeAa0kEoduUYuiJVEF7SEeuW4=;
	b=H0Junh8MENQ05P35GMQZoCdxtKSwDgOqzTyqoHnEfsJXrNjgb2FEKdQyRmAfG/dD1Llc
	 LStl9AocVO/s27JrN9AukbmgyI9AYMHV3knRxIzuhF3h1Rdw9/gUWnP9NnS2iGE9mJXal
	 vUPhYKBGPBQJvNxBZEhP4s5Mg8DKfBgHln1Z5YSAynzlVp+fLnba9a/csJl4aix+cJ0Sf
	 Lkf87GKgWGdglKkQ1GNxVe4XRHB4R3IKq6y1RQ3lT9VyylEZtxytMFtOGfL0Ntx8uVpgr
	 akSbbDCmvSXm2HZvr+af7BZDXpsCNxBuBdxorJSpcxDJVAs1w+CP4PMmX9CRcJQe03w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tGGJa5MB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013066.outbound.protection.outlook.com [40.107.201.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4750A606A31D;
	Wed,  9 Dec 2026 17:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4750A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tGGJa5MB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KKxu8hldQC4bwLqQ72WaOIdc4mm578bPQPgeyyJ522wVGkzOO+ytXFZr4/3/KhwNPiUJqgGlYGjcei7AlDOzfyxqLYe9zAXDHVlQuLvH4rL/ZjeJI+FnGip1BtlQ1aSA3PdzwXLhr5Ow12fSsmm0QnLewhLf0jpeF0k/REkAItznfQclvsLpjdPKQoL8IxzFpF7LYfdAf2DiTKCyEyDkGBj5NLR9tAPlBydL+Dsk6YFFwJzDqTl/X52sAVrgEVx45fgRLDW80CNDT0PfXsvdWGgcfEPhPL0Cw8euoXMROSA2xWSdwqfTLcdR4nt+MU4YARejqhipbYMlSEkZLGgfQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mxe1PkqcQhlYYkLyZ3YeAa0kEoduUYuiJVEF7SEeuW4=;
 b=zF+jM5VTOeix8exSKVEnI8k5huTKG8SQ8UYAL09RGPNMlImLBFm6IhTi9hW+UzZ4sjYOQR86umLYrpToKhsuo4E1yCAnOd/TCg2bkYPQLpl1euyzX5+Iuq5WyYRNvpyx20sJX4tL0AjuCi/F5ob1wydN0enSb2UixX0x0eWoxIFo8beE6cXvzoeJT0FuuBD0tn8Vvr1SomRrHfBeSUbmAROcVYLoZh46Dx4V6H6ObKfY3B6CMVRPPbWGGkIkrPkId+GdcaEXHM3FSXcu7VhgG+VniMJcfjKNrJcgVynGrpbk2b9dh/h4REPNrRz++31WXMaLrp2RzemeFYlKPrv2Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mxe1PkqcQhlYYkLyZ3YeAa0kEoduUYuiJVEF7SEeuW4=;
 b=tGGJa5MBbiFN3TET4OkxS4jFC9sytHB0kL/ZPteSRkwqQSvrAF2u2pNY+CRltTqPbqIyXKxKIt3aVLkr7aaGxeSLgc4i7ETgR85pvXJEU1mW7KvAOkGRE7IKPKhR9NYiO7oQGZhcCMrcPnLWxv+6gBlsv33xc87tTISeoVErjjwM5sv2OL63CgvWVg0H1FIwJxcpvqGJnAb5nZ/2ZgYMQ81qYfcnIHasceQH6jwg4jhfwsnY89coeuFlBrtuunM4Q/jNITi6o/B9mzHIikiQHzKjbc40hWvlC0LWkm+fqvdbD4vvGzbliW1Kk0FIJbiLtFRTbiqBwC1QCkTxZgTfew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS0PR12MB8218.namprd12.prod.outlook.com
 (2603:10b6:8:f2::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:44:21 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:44:19 +0000
Date: Wed, 9 Dec 2026 13:44:18 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Lee Jones <lee@kernel.org>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 01/10] RDMA/bnxt_re: Validate SGE count in
 bnxt_re_post_srq_recv()
Message-ID: <20261209174418.GA1817689@nvidia.com>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-2-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207115153.2995616-2-lee@kernel.org>
X-ClientProxiedBy: YT4PR01CA0446.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::7) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS0PR12MB8218:EE_
X-MS-Office365-Filtering-Correlation-Id: d51411a5-8230-4c3c-8696-08df561c0d7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|261028144727099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261022105027099003|10067099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	1rweAichAKwMpgoT8jAalVMpLAhPBQ0LS76phC9gtRH1pKbZTjIvwhpe34Rk4m0EYFHqcxZuotHth+k03SR9JpyxSlU49tB2hNNbgKG7/YvF5FMfhyzbOXxAPyXB6F+vkBbLE8uJk17azVVJ39wkiemdgqBvP8NY0n+keJvbiDGk5EPghFIB3k38MHFeOjoR8hqBhw+Hjl8bR5BG+QwR9kuuzRMFcSy9gu4gD1hmCDqh8d7Xtc/vcfjkqNw9+pNdS2fWYvDt5XzClnCWh3cJFlEGOj9tyMJD18ev0jQymhltbWj3lFyqD9Sl2LzO05zrK/eHGLKmOzWzg+5du13HUOiss/biJb4QCUGuvZaPA63bx+2o846f4AqCX/4y76hr+jPGRNmLkdxDCTjk/oPfbyjZuQM2z1QSPTXpOpXVmyFoacFBUObjb/jdmc10Egk8s2d+bSusve2K8Q0XHyLRTp/e/muzmw4p9WYsL5aX+58cTBtPiWdmF3PJdzICsT/26vNinhLu2ti03sUYcCv5DNJznauGGD3uh/owQ0NVEuo7h8Z2xz6eM4nRmowjhnu5Ne22wKmC0P2X4jgSUdjreu6xH+Nd21GIMyxMzZnTrYLiIhibMNwqlF45rPHAKoLXZykgYih4qVuOmibYI7JXI/CAE3dSIYNNnwnEYqj8oJw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(261028144727099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BtVmaM+TePKhmIeqErtbOKelg5LowgjNxnoU9Pw0IBSpxD/8gLmPJL7YDIi9?=
 =?us-ascii?Q?3+TDZHuB9QAdMFPyhTZeggfnDTzNtr+llGrTANn4LjZ3BiLafjU01awPtBf4?=
 =?us-ascii?Q?BqeFkqlIvdPnmil6Vs1hIgdWFTycqAFdtXL1cBK8lKqezWk3BTW8zeu/cY1W?=
 =?us-ascii?Q?c9Qj/y2yClk3Unm8L5Az4UzT4ceflM+S16kkNYwfFpgrtu6ixpqVD4TCmfED?=
 =?us-ascii?Q?qQoQ6ZSIKm/Du+PxueBH9GiQG9rV38W1m2OAOcyVxmIVDYzwdmurHClyDFkG?=
 =?us-ascii?Q?NB0AWHHEX52sxSZLVfiNcwlzi7DzfDtxhhgTJkdcu/P+d3WDiDhCB1QTCXeY?=
 =?us-ascii?Q?meXuji7tEyzIpL8+oTe9t3uxSbuy2QpaP2pdIeu33gQgpcFiOXz4Au3Pjyk/?=
 =?us-ascii?Q?idlNiMDwsz0h2wWlCT7M1bedivxM9MW5iqtaDV7F6xJip/xi89QTbFKs8OQG?=
 =?us-ascii?Q?0xuc7z3c88EZp0TMoyX5hL1/XM/8u7maQSZ8zapUPah15d9VXQGQhxRqjSXn?=
 =?us-ascii?Q?3DK8UgtpQyH7iPlRX+BFX1Y3AAFUu69/zdBjh/9MwJOjn9/FIB5Qrt1J4Rr2?=
 =?us-ascii?Q?DpBmPKWYgDKtXv47vLQBsI4mDgrqNJbgN8SFFpR2cWkCDDUXAKFCNC/6jNzq?=
 =?us-ascii?Q?EjAI+HPoXYnwJgVVlbZU9kx2iea4fau2FX2EqZ6Gq4NrY5HRECaN3EbwFw2q?=
 =?us-ascii?Q?61S9BMUm7Duk0u0TU+SFoL1YK2arTjaHX6/JOCL4sdu2Ba5hVjn7qAqun2aG?=
 =?us-ascii?Q?02UskxFjxv7zty5fk9HPohLc4Z6i41I1gtkgVG45ZvHwp2rkk/vnMcVhekZZ?=
 =?us-ascii?Q?zrvlbewXz/mWW7ppP0C26wRyU0LcMgnyD47pe7U+cT76KfUFoWjVGCL0oifU?=
 =?us-ascii?Q?ugcOa+kvWp5XADt6ZJxPNi3gali8D5s88uGiyzsuhWlhY6D2/QQ4LKv4iqAd?=
 =?us-ascii?Q?+Mji1Q2FSsKbVeG8I0j8fr0BJ1F9l+VnpA41OMHzFQyGc+/WwRYA73BKXRaN?=
 =?us-ascii?Q?7bf50ot3CVd4s3TEYyZPz6MnihHXHw5u8d6ZIiytICyo0vAhgzzTuL7ukfC5?=
 =?us-ascii?Q?DnztOF7jVkqEZqqmw/0d/s00DbXvq1bO9yopM+BSe3G5ba3jw3kMKR6YXPPj?=
 =?us-ascii?Q?Wz4lqGaCGECD1SHuazU5R+td9QALMO/mMC+IhFYarMiVGmqU11R7DGpYPkFB?=
 =?us-ascii?Q?VZDtBfoOsbDikW8u/exi6aObHu8tRoQZFr+YFFZF4qCJ91lBuJ6vxJAasIUu?=
 =?us-ascii?Q?6EdY28e56AVuuZNqTEBFkmj3gWcq6LDGgcUH/0UcLOd0fYUlnml5HSPMSNYa?=
 =?us-ascii?Q?E+d75RAILf+AKJH+ZtfwsBxIwGa8K7wci1jNfK/VRkYzxzQCaAdSIES5AKr3?=
 =?us-ascii?Q?H970ZYQFVBaWwM+k6bbCfSwGiXHpUzYYQt2/ni7FdiIgML6AdO8QJZpsBW6v?=
 =?us-ascii?Q?75+VLIdguS63DKPWEhnzG049egosCmAt73mVzxmS5sS7S2DXtkBbkDzLahA0?=
 =?us-ascii?Q?ST5u9HaMVPs+CT/iA3djmRhvTVtjN5uZFjzHwDzwgVqeozckUqJUwTU6H51M?=
 =?us-ascii?Q?EirZB2sDSAS9Yy6vaVl2Lq57FUOowDmZau7So/FgqLVm28k/sxU/93a+sp1g?=
 =?us-ascii?Q?ZsjztI17LeKsbQIP/QX4GlGZM+gIM98mEhGkaCjIF1dnCWq6rIp+oU2xg6vQ?=
 =?us-ascii?Q?COO78Nl/D2y6mZ8xjxVrgSOHG2F5PshTTK5+Rpq5B2K4YAfL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d51411a5-8230-4c3c-8696-08df561c0d7f
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:44:19.6993
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GZYp6ARTanqScgoOuTHE4ajDni0NgKGq9t71ibdiptJXo2e2RfU2G77nufRFaXWo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8218

On Mon, Dec 07, 2026 at 11:50:59AM +0000, Lee Jones wrote:
> bnxt_re_post_srq_recv() copies wr->num_sge entries into the fixed-size
> stack array wqe.sg_list without validating wr->num_sge against
> srq->qplib_srq.max_sge.  Posting an SRQ receive work request with more
> SGEs than supported overflows the kernel stack.
> 
> Reject negative or oversized wr->num_sge values with -EINVAL and set
> *bad_wr before calling bnxt_re_build_sgl(), matching bnxt_re_post_recv().
> 
> Fixes: 37cb11acf1f7 ("RDMA/bnxt_re: Add SRQ support for Broadcom adapters")
> Closes: https://sashiko.dev/#/bug/linux-226287cf-d29a-408d-acc1-de866781e4c7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/infiniband/hw/bnxt_re/ib_verbs.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> index 92d8995b5895..2237d6d37280 100644
> --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> @@ -2394,6 +2394,13 @@ int bnxt_re_post_srq_recv(struct ib_srq *ib_srq, const struct ib_recv_wr *wr,
>  		/* Transcribe each ib_recv_wr to qplib_swqe */
>  		wqe.flags = 0;
>  		wqe.num_sge = wr->num_sge;
> +		if (wr->num_sge < 0 || wr->num_sge > srq->qplib_srq.max_sge) {
> +			ibdev_err(&srq->rdev->ibdev,
> +				  "Limit exceeded for SRQ Receive SGEs");

This is an in-kernel API we don't validate in kernel users are using
it correctly on a fast path like this. If we did mis-using a kapi
should be flagged with a WARN_ON assertion to cover the function call
invarient.

If there is a real issue here it is outside this function...

Jason
