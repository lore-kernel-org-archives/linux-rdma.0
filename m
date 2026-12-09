Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843199;
	b=J7Yaf0xIaOX1dYLMi407dDW1+lBKKQTfqnosn9467seEoMaIc4AbZDgQIMuUHF+wA3zN
	 tG3l8ivjDpIDDeR2X42IWGeDJTmXYZ/wZftE5ICDElsrU9fx4Kh9ef0CaceWOap9lzdlh
	 r0m+ATB+yEzmkszH/0Cc9PN4JV7gFZwZAmQ75muQJr9OsLtz7NhoZPR2IudBGXWL2qPsm
	 3eaSyzn1bpWA3fUc6Hl/XyxVffwIg6LPYJKuysxlO55Q+nYSEqokGQksD8QCJSTQLyEIO
	 ldbUR73UJO5UZ7eJ/rv4zIrM5mTDRKe9SI1M4lBIt/khaG3slsm/VWWioF4Z85VR5dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843199;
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
	bh=aGS81fudqWc4qgROq7VZVKaWrdL2boVBkLd+bAgma+Y=;
	b=lBqccd3uj5cxjcfVxzxl9/yMwqgXOzzlS1GCQomjgzuOdj7dlH7S4/jSdSgZroXxxMpt
	 n2MhtxbooNJL/wCYzOnKLTwvLSLL4AP0FOtyukVkOKuCAdBnp4xb5C6SHfcK15ceZ/z0q
	 D5EBhiPFaCN20n0VmIfuMxAPh+bC90N0+BV+UEdaUx8UPqGtjAekpmZTQuEPdyrSU6dWZ
	 kMj/coaFulWcOJpZ0LhhBH87xeiyLa/TFV91VNkaqlScpIJ9F4/26+zFjHpsjssMRLCoM
	 /EgKJjFJ2+uiYVUwQiDrpZBSoof3vrwbkAWBoKLVVqROsP3Rg7PG90HdKBlRgDT0pYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sGVnbO5L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.40
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010040.outbound.protection.outlook.com [52.101.85.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E260D606A335;
	Wed,  9 Dec 2026 19:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E260D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sGVnbO5L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mM50iqEWR9Ynll1imRG7YM0aiIMd6hcK3RLZgfzFhsChsCGYGw9HG3fHfJQWtuj17Rk/iBfWhdYfQLzDwqc/HN2mvLTN/OExR4fR4PhdojvVrcnfKOtiE6F09NU2yKjYaID4ZlToMKPgelikKaNXQohsagQ3mc8ecJ2XpfFigpkH35b6w/oRRH4dxKfDeyl3/8AOMSMM8KRjKMlMrixUT2L8BBS1h/zfbGInYffMCwAtD4++YdRVmaeQbcET7/V4FiVnGUvL264BkiV9eD7XAWwS1iQkrVQbKiqUV515qWELbmP2LZCfmfMW2S/zIJGwxsKqKLoieNr09x46OKc1fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aGS81fudqWc4qgROq7VZVKaWrdL2boVBkLd+bAgma+Y=;
 b=gCl3a3BNKft0JZZrq/DvdgUyJBwNsZ7ZWwVsUsv/ptGH/p3xfdLZPHJIvWjXqGDja4im6XCyrQARAqKEWG0TqAdHuRWUAlPRdvzc5Ye4QOXe9lstVaVUSYZvitdNzV0dM3lIhlxTcgNFe+88lN3Z1NbFqfLHShvx4RrfFj/HyYIMP2wBMvKr/Jbo7mu/kNMTTxyuq/mEakeWGU+Axa/iBAPABhDp2U7Q6FmVLuJIVbNbjsCGDMSZ4qzsBzP5aH+GuBZ0X4yKtxfS3BwE89K4APk0z2UmC6iaO4EUbdcNSw1ok0Yxya+dVxsafW6osJr7q899nETRpRnBxc3x7NkbCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aGS81fudqWc4qgROq7VZVKaWrdL2boVBkLd+bAgma+Y=;
 b=sGVnbO5L7gaYnWa9iENe8ShhYxNEx/3ym8GdUgLc4bT7a2bUMxvX205cm8Z2N7XSN2Eopq72AIWQwwRUr1bNBDSvU4RrQ0O+ERLvEOm2tJmwwt1smO5+MKmqjTCrM6wFpJMeQ+d7lUbLcAPuT1pUXtzeWMn06wUU872NNrwMAduBniWtAlWBxA/uj6YQwtzV4SMx5DEQ9eycrtZCaC8dwctcdxVVCNljFtLibSXQ5FeooNA71/aZJNiqME5ATLdEf5I2UT1NBEwXmhWuK2B0DtIYWlTIXps/KSa5mcOiEhqstWZ+UO1kpwAD+lUag05GhCTjtf42G/jLmMIrbFlTTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by BN7PPFB3F5C406F.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6e0) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Wed, 9 Dec 2026
 19:06:34 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 19:06:34 +0000
Date: Wed, 9 Dec 2026 15:06:33 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org, Leon Romanovsky <leon@kernel.org>,
	linux-kernel@vger.kernel.org,
	syzbot+6699995b421c8ec7d2fe@syzkaller.appspotmail.com
Subject: Re: [PATCH rdma-next v2] RDMA/cma: handle a concurrent device
 removal in rdma_resolve_addr()
Message-ID: <20261209190633.GA1869222@nvidia.com>
References: <20261209080848.3230692-1-mjambigi@linux.ibm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209080848.3230692-1-mjambigi@linux.ibm.com>
X-ClientProxiedBy: YT4PR01CA0039.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fe::28) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|BN7PPFB3F5C406F:EE_
X-MS-Office365-Filtering-Correlation-Id: a2611621-e3d1-4cad-0070-08df56278aba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|11063799006|261028144727099003|261102123227099003|10067099003|261009221227099003|56012099006|261026140227099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	MILp545CWaXYxqndyIxzs21CHt4nU6KsY1Bk1RsZM1uVnIvlMeDsUCVU134x+iK6biwWB5wD5T2FQ3BsDltTXBUrN5Tz47OKpfsv9aPVx4A67TZfsoFXEFoXmTv56v90vRidN4LdtOG0Ueh+fL9WYD8Off0UUf1iF+2XGOZCoayrghqIFoJ8U32ysvl0Yr9mRo/FXcnkGJLmoHGiwSvJIl2EqtfJzIB/7PMGI5ip6PVdRF2Z9j3iMmog1c5rVxgaKegc34bVzH9jPWSDkbVQEEZio+VYVXaACEQRh64Lah4TddPcVT6gujJB6RTNbRcDdg6pTGF0GHHVIxPEFqDSso/10betXDoT1v6Q5FEus1boP8QMbES28Z9yzQpS46B6+nC/2gBA2y8SP4ipl8gplEgpaKXvahKWzdpQPqW8YmtvLmLNPOoUKCuKari7JU0J6iJPyslsS5rrNGMjNjrVfh6oC+H7e3vsphhgEIjzER5NfVEO+2hCA5rQ2GR1HM/vSylb0OPHYyWe6A6WtrpJ6sdDKJIT/NpaZyF+uWr0cDC7uvhkZRx1GJCEJGQWT+alPu/3MtZCV4myIaQE91AIr8uK4Hmz6gjXw9W4DUIO7zPMfATp64gUK0TfzvVW3+AlELD2peOtxgU5DJ/3TL6tcJ0X4Ekkw2c1TMmz2+FUPa4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(11063799006)(261028144727099003)(261102123227099003)(10067099003)(261009221227099003)(56012099006)(261026140227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rxLuEovEZ30U2ePsK1i+OkDXK0nVQelvRKoSNp2Kz8DVr57EzXp/KiJpe4vZ?=
 =?us-ascii?Q?zhwoGYrzJyyLdprXcFFTe/rcUVJvVGvx8P+uN13j4xNI5LF/TlcSWPX1dNG7?=
 =?us-ascii?Q?qAoPjVlHFPuAO+cXthxydHsHtuwBwN08cxibB7mWbbZjD84vKltVpAStVi6A?=
 =?us-ascii?Q?FUUM6WkjxyW8gSayLt8iytiK5haERb3hJv1nk5ffsVf+DDnHBHE0SVlNQl3X?=
 =?us-ascii?Q?9MmXg6hvlwycqZFShCnyBzIB1EYshfoou11awfi8PUCUAli0k54Q8VasB7OE?=
 =?us-ascii?Q?xnAaEn046YerNALi6w2Lb68ssdbf52CrZ/ISF7iX7njrt5RyEGWDBpLOgswx?=
 =?us-ascii?Q?+7rPO6gnhujA645DHD3QvL1WlqHP8984aTkf5YCMsh1vSKlnROmcEt0svDSr?=
 =?us-ascii?Q?wVEjQqXCqcw2ksDqA/OLkFYMejtMLvf9m/z/fnlpCJK4P/W3OP8ok4yuYJtR?=
 =?us-ascii?Q?vo5PrWduMLJdOU3gLop5D1udb+MuxEV66x4WU7FBxSMgYZYML0N4Wpsm85Ti?=
 =?us-ascii?Q?jq9ZQoP1BPVi09HBKvpPv7BrQq/tXPfXooFG9OIa6iMVpLQSBxfjmRyJpTxu?=
 =?us-ascii?Q?7MpAmSQ8MhOBUf8r2SijAg1SG0u72d9z617/YTkl2M5Vl6PUQm/OrMZYaJFW?=
 =?us-ascii?Q?5ZKB4ckWgbJGNWKNZ6t22evl7bsTLC7HXMNmY+JA+FFCU2tmV/R/PxySPuAx?=
 =?us-ascii?Q?kOtbQAOuXVa6wxhfcNWwiinPbqWKqmja/QRmGOxpEA70Aozxrn2IqITYHTGp?=
 =?us-ascii?Q?1lpApD/VnEnlEYZ0FfIGV0DlNkLD8Uj6oiWKLNyV2Vga24iEAh7SjhKOS0NQ?=
 =?us-ascii?Q?UC+Xdtlyn5b1TYw+Br6/GujK1aqeQTZISahjog/oZoghaAc7jGVq7j01VO3K?=
 =?us-ascii?Q?HArTNCbHAxY6DLkRfdM4gV0kGMd0oTNpM8L0oJoq7ty7eBl3EsCdIIrPHqzd?=
 =?us-ascii?Q?/vS0k49HGNWAnUt85PYzSIgOs6lUniNDeBNeZJ1r3jslH69pwEQ4Dr9EuzBN?=
 =?us-ascii?Q?hUHmpGcZy3Y2bsmTH5UcnTSgL2yzzaU2SBYtbuf4cbxK9KS14WFjYMfMxDKu?=
 =?us-ascii?Q?xO1Q4r8u5UlW1PjlkBmUd+1ocIqJ5LQ8mAG90WsMh/eMtI4+sswtL+NuPCJf?=
 =?us-ascii?Q?h9V6LAgr6eA1sK6dI4N03fDvX0qFc//kFC9NeYAH2GbbprIouPQ7dimJq35D?=
 =?us-ascii?Q?O2MVCuxW86a9DmngjKDbKKtWksUV4QwKYX2TZDj1iVHzMHw76IdVjoIPNCWF?=
 =?us-ascii?Q?iVYzK+RaOEyUWtcW8witIxkzuarY0qp188FIqgU90OlO4kOsjaJvr4H5E7KO?=
 =?us-ascii?Q?mv5idl8gjLMEfOV77LV9smsKkeZ8R6M7Bq90hdurDyAPY7GPIr6p9vcQNiBj?=
 =?us-ascii?Q?Djweo5LilwWUaZef2AciK98MN4Wr7nx+s75ThO/qKPpg7rqUVT+V9Im4J2ga?=
 =?us-ascii?Q?lJ/3uU+ftuF56QZ3gYZND8xXqvC45vwguwC5RHjdURKthMuSTTC+76PtR4/F?=
 =?us-ascii?Q?LE2XcXbP7I1dY8nKLFWwz8RqbwFgqkHiFJ/Q0oxsn0BewKE73mYGsXbc6ccm?=
 =?us-ascii?Q?6yhsyhWgp0ZgCdhZMMnPDogpaopo+hcmq7DaPdvTkGjj4QOlztWRh892Q6Lp?=
 =?us-ascii?Q?ZnIzKHPtFcHqvwBo1ucir90jnFY+DLDMD9nTAewmoFoKpGhzLGbHe5lZI15H?=
 =?us-ascii?Q?83jLUtjGABD3m/eihgMX0lhJLiP49SfrdlwIWbuirEmfhUFz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2611621-e3d1-4cad-0070-08df56278aba
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:06:34.2145
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WjXbf8CsMrKms15xHZ4XK3NJnTQSBf2kakePLiXWEOXkJL9Fw099SPQ8Z0RBrfkc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFB3F5C406F

On Wed, Dec 09, 2026 at 09:08:48AM +0100, Mahanta Jambigi wrote:
> resolve_prepare_src() calls cma_bind_addr(), which attaches the ID to
> the device's id_list when a non-wildcard source address is given. A
> concurrent device removal can move the state from RDMA_CM_ADDR_BOUND to
> RDMA_CM_DEVICE_REMOVAL before the second cma_comp_exch() runs, so the
> WARN_ON() fires and rdma_resolve_addr() returns -EINVAL.
> 
> The removal path sets RDMA_CM_DEVICE_REMOVAL before it delivers
> RDMA_CM_EVENT_DEVICE_REMOVAL, and cma_cancel_operation() is a no-op for
> the captured ADDR_BOUND state. Recognize the removal and return -ENODEV
> without warning. Keep the warning, now once, for any other state. A
> concurrent destroy is not handled: it means the ID is being freed and
> the ULP has raced rdma_destroy_id() against the call.
> 
> The warning fires in rdma_resolve_addr() through
> rds_ib_conn_path_connect() when RDS resolves an address while the device
> is removed; the stack below is from the syzbot report (sample crash
> 36aad21d50d1):

Well, that doesn't seem right.

A ULP sitting on top of a kernel IB device is not allowed to continue
operating the kernel IB device after it has been told to unplug
itself. There are various ordering things that should ensure RDS is
told to unplug before CM is.

That you get a WARN_ON for doing this wrong thing seems entirely
correct, no?

Do you have a justification why RDS should be doing this?

>     resolve_prepare_src [drivers/infiniband/core/cma.c:4120] [inline]
>     rdma_resolve_addr+0x3f1/0x20e0 [drivers/infiniband/core/cma.c:4146]
>     rds_ib_conn_path_connect+0x415/0x5d0 [net/rds/ib_cm.c:1044]
>     rds_connect_worker+0x1b4/0x2d0 [net/rds/threads.c:176]
>     process_one_work+0xac7/0x1b10 [kernel/workqueue.c:3495]
>     worker_thread+0x5ef/0xe50 [kernel/workqueue.c:3659]

It looks like it is missing some work cleanup in its ULP removal
callback, no?

Jason
