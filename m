Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844239;
	b=hhFy5AUCFXEDn9ejs5swPUtWiMlxvTdtnmXytyKYckFsV2IKqb1bw0FTsfbQIZbdkBqs
	 spa/4tP1TdGjbDwNRgPTF+YGZ1VQS2OzGKRgQp1hMTJVGpE/Acq5ShXNZF27To5iCa+Sd
	 uc2stF5A+bcnBysxC6ujykRx96DYYkH+jMGDAFnYa4imOGOb893WCsVaHzqISwh1E7Xk0
	 fP3b0vO6EXAy4MctzETfbRKZaExT/YGOIUYvunVydLvFQevFKX+Ns4+wEb/ph+kBFXxuT
	 j00FXdn/YvmJsgcI9FQ3B+h30HeHjlcjn6/2zq1hRhyrD09Fr+PX7+w6A4njt7KiaJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844239;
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
	bh=G2wr0MMEyjrbo4RwaKBvtFOfEJ8SsGcICrBsOB3ltEA=;
	b=HAKTb3yzKtR3AU30ZnyBpSvWYG/MqVqBVrHl5/agt+wkkUeN/gXNaES5d6L2p1T4e2aD
	 z2DYPidmFz9nJDp4FyhyoVinofnnneNMwR4BbmoP8X4Cf2ZAcafhyt9ePErdz8Dpwc0f9
	 hbWdtbnMTDraMSauEnZxZPnHc9NUy/8FyvhfmdTLMx1XxwbAP5I0F1xk1EdDwF+/3JICA
	 Nf2iZVqOCuSx2r+Hz9aYsbRk8GlGibY9iotmrhkJVQQvRdRn9UsfazDQJJqC4DoBwc+TS
	 4CcrD/YEanM3neG+cH2iN5O+TqYoJ5F0vmiBVkNascwvtu4sXQYPGwCdzeqpJHrYAOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="diBixp8/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.16
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011016.outbound.protection.outlook.com [40.107.208.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720FE606A31A;
	Wed,  9 Dec 2026 19:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=diBixp8/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=otLSvsaMRTjhD2vXsrPeiwtKkf7OW6cdiIoYu9lsAmnMi70qz6VxRs8Z4kBY86raqFQ6Zx/5a5oJq5skKODIV3DIZL1P09/RshKNrSq/uXM69P1OMmXTJF681Ry2XKUj1R8rTUIlObNLEgu9GOQDImTsxKMGNNXU6eWNZVHOi+3Q1rdGfhNyTWXv/RhFbyPBuEUH7U/3i+Gkn03Fi8HZCmr/zHfd8NDWLwF9+wWQ8GSGQaDMZfIwnwj2ue98v0NTU8uupPzbzTsBlWaamhd0Q1C97LbBoCs28GZYMmgeZ0Pc7YYWNaLGxyOkYlGkzQ7TrVakGIEcGPT3wZXsLHxOPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G2wr0MMEyjrbo4RwaKBvtFOfEJ8SsGcICrBsOB3ltEA=;
 b=RU7iMyNTUL4fYpdNPr5NuUAc1sHzJJdGFgMbgua1duZLvSDg2enJ1HRen0yhVZ5TiYDhoH3ggXegbgd2lmHSEQsaZSpPizafvEXi2luXOoRgfKG9JV0JBpTAN702d/P2mhEmQw3tlowgF9GS1ZHk/Fooe5rvwOuy80YGKY38Hqn72aDsnyGzDD+C9/nRk8CtB/UIAANIn3sjVbGs0qrWzlUU2TAuGgwL5CwJeV0wzQZ4k9CgIjXq1+uumWk8bqBJTS9Eb+jdLotAcw/tvG1YmKnDUUmfCZ0O6V4Mxn4L4VvbcAHo3nlSfcuUx0jHZOy5xLQX1UAiGrngEUzI/8mN/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G2wr0MMEyjrbo4RwaKBvtFOfEJ8SsGcICrBsOB3ltEA=;
 b=diBixp8/xoRu7YQ5nZW1GeVXpebR9jbYbgClSK0uV8KHFkx/lkNJAuvCsc2COMDLHdijeVn+7IPCWRF0whwfd9yofzWJKwsmlx7sd90iUYTaG5JZG+bpHCy2akJRjJuYK52WQb2nUW/fag6u3Bs9y5/x/i37WblIeTbWIkxTKdaaU1ztceFFqJF4//XSvZqY9IsfzkHccfOO0/oB7szjso6yhidRgjQj53urJyvNzF8VmgaZs4AWC3l1Tsa5WDJnY6D1ZhKRI4mP47bXpaQzN7CsB7Igl/lu0PLmWtd4CInzVKxKgCOIM0qnuX2cUZsKn+CbDdvRsfiqeqMYsYbQ2g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7122.namprd12.prod.outlook.com
 (2603:10b6:930:61::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:23:55 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 19:23:55 +0000
Date: Wed, 9 Dec 2026 15:23:54 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Leon Romanovsky <leon@kernel.org>, Shay Drory <shayd@nvidia.com>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+9a9d0804227064a915d3@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] RDMA/cma: Cancel the route query before dropping
 handler_mutex on removal
Message-ID: <20261209192354.GA1873309@nvidia.com>
References: <20261206131441.1767711-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206131441.1767711-1-zhangjiayi1014@gmail.com>
X-ClientProxiedBy: YT4PR01CA0432.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10b::27) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7122:EE_
X-MS-Office365-Filtering-Correlation-Id: f8ea2e9a-a956-49c1-acec-08df5629f763
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|261009221227099003|56012099006|10067099003|261026121527099003|261021123027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	c2Ks1X8GoACsja29GzlXnC9AB5Ud+F0x9fpHvICcu/g9l4/B34tbFbRg0fglXUMOmVKdhSqSJSBNszzCTdRgYX0piLOw+zXSSW0/C6iO6fQ8dd3MA1XnpvwaMjnMAkUB9jA6sHO9cFtY+SUX7zePPQsT/hWrMySIrE5djGrubI/Qh7YgA/VSDUyy65m7JevFdijfUzgMO5DOfmT1T5tNOcMDnCzmMOwGBu3kbvDlIJPZQVjb6Mj1LAhv0a/0mkvtVdTI26K4phTPVPK26PkiXI7oqNXUOUSTYMddGCsM2FMsubwLC2rwuabVvbsgmLRugbNbYtc4LN7WriZFCOdnWVvnoyu4hXI8DzgFt5VEckXXpHzxJHmwNJ6ceypM4HlRcX5WgV/98tQxH1RbvI69w/7D4jtIsim+Kq9SXbzAd6e+Wqcn7I4RmklzCw7m+TA2x0eAJfC9xGIWJgucp2swZIpHz2A+7bi+yLu9KSNd5i6Yz0Yw5UT0yTFTILmC2YkeZiPEn3rVNku2aFhQqMaAr4VqZZOx/zTSOCtTqUrnU2T/Y6cKwiMWN7KTuQDLYWfUrTURoCQoXvcWd+DMATZFnDRFQFStR5o+swR1tUABsbO42mQwc/V/sj0MSwioZ0+J8vI/49kv2ZcFNOnF6HcUACCuDPHwGsmYBilJur06Bkk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261009221227099003)(56012099006)(10067099003)(261026121527099003)(261021123027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6HHmEBK+CkjuyC6reUjsIXvBWArd5fud3hfzQIF24RcW868btzKWLvq98mc3?=
 =?us-ascii?Q?Uqw1yTf1wJy4lskFCEiWq6PU2r9WyuQCHtkLRvWz/JYL8RN/3Mb5dPReam+B?=
 =?us-ascii?Q?sHCKupvZaZdZprI8PKLC2eZLcmDjZmhe8HYstANzngyJpdNdVX0n9Vr6ye6x?=
 =?us-ascii?Q?dLT+FbYijAzxFJZuG48v7ZCwhyw0/9vVfj3ZVkVk1E48SDn14xla+3mAhV1M?=
 =?us-ascii?Q?2o6JTDiXVhO2GPkXqbKffu9JGUgpobOFj2ZPNXoC/qiMTvSmnYhdEoVhciLK?=
 =?us-ascii?Q?zulop8NANnRYC2NitR1wNuDJt/JlHpuMNZs2Ke8K0WegeMMEhKkeeXOXZqH6?=
 =?us-ascii?Q?nbMeeWfpByTGkViqFBt2BKyROxk/7TBJ/oT5Dg+UyTOsbyVY528UtAYfJFcP?=
 =?us-ascii?Q?VZqTwvTdEPUbqkEg75Be2/ska8UFS/y618rdH+B2oN89zMmzp34vdTaPhHWl?=
 =?us-ascii?Q?cHn0uCSW5noJ73AbpdHB+Q3zym6//NrbsYVPd5wP9Uucph9yvU2p24qdVd+E?=
 =?us-ascii?Q?YnvvlkGpwkq8t0LnIJQ2r1he2lBXKLFlbFO3ScP66nRDHDHOGFeWL2WWY5q9?=
 =?us-ascii?Q?yOk7urKA3W3N6hYwXj+6SKUzBO7tzgpeMsOp9IV5SGETZS8QYw9/fluubbWK?=
 =?us-ascii?Q?xQGfGeMiXXYJvGEV/+iNuQkpIU8mIMXIcGZBoslvaIOTf/cKm59n/kjxbd/I?=
 =?us-ascii?Q?9jZhz70FCP9URF9G7GnMZaa2tbltP0Kh7RzGPaxv1t+JClACkb4e0phLXY2U?=
 =?us-ascii?Q?WkTj86MgMyGjvSQ+mrsLXIcS1nyL+Ed/8i7eNL8ytNdcetu5N1WccidpzPEr?=
 =?us-ascii?Q?qSvnQFEuhD5nmFysSSSMyv6U6iwNulCj2eg7UKiRnXcK7ZbuPHXwRs06nkYT?=
 =?us-ascii?Q?CarY7Y7rrELeoa00tj03RMgi+WB5F9JLn1B15qn69FFCtU69KXG1QDn+2sXp?=
 =?us-ascii?Q?L/ZzeftvcUq0uXnq9lNepDOoWTzjo8UgNLWzQkT2IqOIRar426U3/VrJFL13?=
 =?us-ascii?Q?nw6xaK+i1z3xGythxFlUmm2osoalYw0IPjRu6aHq7mpDenk4ur2byB27Uwmm?=
 =?us-ascii?Q?d38eJC0r3U+4/AxIo3QU2eC2kccsbPAumSM4+P3vb7jnYEzYFkBAykaVweY7?=
 =?us-ascii?Q?PC/xlgH9DLj141JdCdn62HTBRiAz5XFCk6/NDMDPZfREdqCMwzg9KrAjLyy4?=
 =?us-ascii?Q?7TxDkw0ityEdlmSzNZ5jwXk1gGagxV+udiNZLkVD/2BtaPntCGd9JMhOLKaw?=
 =?us-ascii?Q?va7uUB4CEq3eHgdcy9zYT0zy4NYArkW7P30leu8+xhT9pHPVMJT8AnpcY7UK?=
 =?us-ascii?Q?eLdb0db8Z+ScnbhNRJzJbcwqso71UY8KmS9bhIfKUv0oeTccoa4xxkYbSzkE?=
 =?us-ascii?Q?XM/pULOr5OeUyReP7lsh4wwYorqbYBH0IaOTNcgNg84Fo26wnMa+2lh8/3Np?=
 =?us-ascii?Q?82pxdRZ63fHFmkSA3b+ch6gW0pPl9Eqf9QCs2Dyd0AVqtqCtWo31DwSCuBPZ?=
 =?us-ascii?Q?M5WgGb82vXMJ60ONx2m/ZF3f7vLI8h+T93m1HAiGyICjUXsrEOSLQ8gO8jvt?=
 =?us-ascii?Q?zSUgiX5Ba+z9j1CszJvh393RaNDuvxBXgAdZoY22K/s4K03CCs9PUy4C+Lrf?=
 =?us-ascii?Q?omu82kHz9E+i2wrYmWZ0tdkIOKh43MbHW/QTe/sVTQ/dz2VEswbfeDPLns5l?=
 =?us-ascii?Q?wY70vlYPvXCyRq9OYYh9/1m1KoA4nQC8oKBVwboCwk0TRuZ6?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8ea2e9a-a956-49c1-acec-08df5629f763
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:23:55.5470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ol7hbg8Gg19gKrIKk/3M17UokqRK39mx8K8pbIZ+KqTEoCU+0gefrEBr/N5rUl6Z
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7122

On Sun, Dec 06, 2026 at 01:14:41PM +0000, Jiayi Zhang wrote:
> When an RDMA device is removed, cma_send_device_removal_put() moves the
> ID to RDMA_CM_DEVICE_REMOVAL, delivers the event to the ULP, drops
> handler_mutex and then calls cma_cancel_operation() with the previous
> state.
> 
> The ULP may destroy the ID as soon as handler_mutex is dropped; ucma
> does this from its close_work. destroy_id_handler_unlock() sees
> RDMA_CM_DEVICE_REMOVAL, leaves the cancel to the removal thread, and
> _destroy_id() calls cma_release_dev(), which sets id_priv->id.device to
> NULL. The reference held by the removal thread keeps id_priv alive, but
> if the previous state was RDMA_CM_ROUTE_QUERY, cma_cancel_route() then
> reads the cleared device:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000798-0x000000000000079f]
>   RIP: 0010:rdma_cap_ib_sa include/rdma/ib_verbs.h:3563 [inline]
>   RIP: 0010:cma_cancel_route drivers/infiniband/core/cma.c:1924 [inline]
>   RIP: 0010:cma_cancel_operation drivers/infiniband/core/cma.c:1979 [inline]
>   RIP: 0010:cma_send_device_removal_put drivers/infiniband/core/cma.c:5356 [inline]
>   RIP: 0010:cma_process_remove+0x6ae/0xc50 drivers/infiniband/core/cma.c:5372
>   Call Trace:
>    cma_remove_one+0x18a/0x340 drivers/infiniband/core/cma.c:5479
>    ...
>    nldev_dellink+0x3a4/0x440 drivers/infiniband/core/nldev.c:1906

Okay, but it seems like a simpler fix to me is just this:

 static void cma_cancel_route(struct rdma_id_private *id_priv)
 {
-       if (rdma_cap_ib_sa(id_priv->id.device, id_priv->id.port_num)) {
-               if (id_priv->query)
-                       ib_sa_cancel_query(id_priv->query_id, id_priv->query);
-       }
+       if (id_priv->query)
+               ib_sa_cancel_query(id_priv->query_id, id_priv->query);
 }

Then we don't touch the device during canceling and we don't have to
worry about extending the handler_mutex over other things.

If query is set it is already known there was an sa, the extra check
was pointless, and apparently crashy.

Can you try it like that, is it OK?

> The other case of cma_cancel_operation(), RDMA_CM_LISTEN, only acts on
> a wildcard listener. A user listener on the device's list has a
> specific address, and the wildcard per-device listeners on that list
> return non-zero from cma_listen_handler() for the removal event, so
> they are destroyed above and never get here. Calling
> rdma_addr_cancel() directly therefore does not change the behaviour
> for that state.

I also don't like this, this reasoning is too deep. If we do want to
cancel early then the cancel_operation should be still called, with an
inverted guard:

	if (state != RDMA_CM_ROUTE_QUERY)
	      cma_cancel_operation(id_priv, state);

Jason
