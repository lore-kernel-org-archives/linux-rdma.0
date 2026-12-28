Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798490034;
	b=Safq+ZGjFcw15QQFBvpi7aJelSzUuLOWg8Z5bwm49X80qD0YKgKAI5Fy30GMrTsycgW4
	 lMBeLwRHoTusXZm4SUIjprkuAdoP6EtlqxS8/9qgvRUbPuKsyyB2cWQyAdM+SQqCyxdA/
	 +fZI9a83Y8gLHEyxyQxmX50g8d2yO8Wzy101rv5Kei/77bfQl4SuwVANtuIrGvDmvCtqy
	 oldUzolDjHRPPowzzPaKRfCP8fIXsSi2T2Q7Ybe0E6Dm6xJszXmTXj2BNf3xXykPVYPcw
	 yFv4WJMIA8N4ztFbSjr/W5ppozIuIBWIhbO4YEhHTLPcPhZjEQ8Ao8yZULR5pWvDkoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490034;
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
	bh=L4C40fUdvd+JUK7F3UHvDPmwrre/bvTCTD0AYUhFi6o=;
	b=rc6RNYD3s2V07eyjDQDRJFQC9F0wHV0BEnbaZoqngGdSlz8ycHgUwnZKGMoSk8W8XEpZ
	 AE6VNV42vTxGewlDDHRT7lNQXdmr1Mxk9jv891KyFcWZxoViJRgTwff6SREOwTZ+sqf9f
	 VwwAD7GZqT0dY/v+t6Xf9xMHFSYjcJOYaSEC05l4nJscB705NZXrF1bqUUigxakBSRfwC
	 lU06DOFZl03rVH50AY37B1j+YV06R/ucnuDWP+FKZkr18i7W8nyB6Z4l11SZKHnm2joRq
	 Eepfkl7h+0/E4h/QvVsvmbUueZo3DOcajnpSmVUJdulZQrQOLbbVCiIr5fX/a+uqxgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RIh7TwfI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.62
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010062.outbound.protection.outlook.com [40.93.198.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25732606A31F;
	Mon, 28 Dec 2026 20:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25732606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RIh7TwfI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=owbu52G1VOCrU2E955tBmKQRh9N9PzxwZzab80+GutuCWbWCaidQnWG2gXoNcYTUpb8lKSop0k8PZXeohwIIGGbkVRuPWlE1LwQUXTNkjQjwR4gIDZh+p1IrtNjXWcur/0LYjf8j1TJ4jiYWGTKlRBzkVJYvEkJNy7aFjJ00J/gidFk6GUvpIUR4r+ANdyAI0d+9Q0u2fcSihye23GxTvT8fVZjYh9ljV7oASVVOc1JY4TCoFEHzS6k1WQ14HVFwPTg1bDexk/p0nZWkcr67IdweVwgTtxIjEU7y3ClGACLwvxI3cz2Se4LqG5/eQvVFdpqc1FIidOW+bPHf6zq+hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L4C40fUdvd+JUK7F3UHvDPmwrre/bvTCTD0AYUhFi6o=;
 b=sp6mFXgdaZsIKkeYK3OLtj5ntmdwouK7x38RcD6hHFgP+JJeKHnzWk91AX5rmqM3Dfh6C9Ap/Nw958ZW69m+B/hL3C5M+SLFm2HQnYb95+e/i3hHmtuYFgdr6EXuXjOdt5sW2t1jQ0a/A4AcAS1f0r7JoZrqOJ3TeigknqXMZiBFtz9gwDQIVFicv8Ryov7yqjFPWnJxEiWLVxVPUr7/Ahd8p4yML8Mr5uPuFcUDB8dWKTTWpmSfVA6HFkWGv0wlM8RxozwW6XBgrifh29CP7xBq0yO6S0OUU4zaAkBHUiKEvA1AlBbxxs8gZUV6o2MAqbyW7Qttye697uPQ30duOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L4C40fUdvd+JUK7F3UHvDPmwrre/bvTCTD0AYUhFi6o=;
 b=RIh7TwfIVvvvmmo7+jCYqc2DhBdZsy/5MGmzc2tfbqKRtr9Pu2e3GXe+POt/azpFfAAPcXHy+WoPJL74C1D50gdjVSt0+dgxbScbeX5ScT95flDfsqhYKu2GxGQjnZ4Wu5Dd6mMSTmGPhit2g5TzlAN533wuvO6wylcWQWTjqymiP9epVETZwYJPW9/LO1mGd8I96oM2PcdA4wUR7dnOh+sK8wz+QiFjWjESWBSoaVSpch9HGNTeVgqBUlZCuCywwBpOIoYnmB8gIBn22SyzngoeiCc7kBLDiBWEl2VuR/Qhz1fwaVz+W8xUdCA4Ay/dymK1p39ebmR0e05bnn7udg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MN2PR12MB4272.namprd12.prod.outlook.com
 (2603:10b6:208:1de::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 20:33:51 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 20:33:51 +0000
Date: Mon, 28 Dec 2026 16:33:50 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Lee Jones <lee@kernel.org>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Eddie Wai <eddie.wai@broadcom.com>,
	Kashyap Desai <kashyap.desai@broadcom.com>,
	Chandramohan Akula <chandramohan.akula@broadcom.com>,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/10] RDMA/bnxt_re: Clear en_info->rdev on
 bnxt_re_dev_init() failure
Message-ID: <20261228203350.GE407842@nvidia.com>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-3-lee@kernel.org>
 <20261209175517.GB1817689@nvidia.com>
 <1796910395.2.rdma-draft-02@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1796910395.2.rdma-draft-02@kernel.org>
X-ClientProxiedBy: YT4PR01CA0234.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::6) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MN2PR12MB4272:EE_
X-MS-Office365-Filtering-Correlation-Id: da8926fc-b30b-4d4c-30f0-08df6521e205
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|4143699003|56012099006|5023799004|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ep9c/WPmfqhNakCn+2H7m4gh1n9womJFHO8wilb4ZGjVGlqUrKwZqKKnHLp00guGx80Wk8pM7EXA9aknhRA+TM53rVDDJirmmU5QUrqzMsuroNM1AEuGtl/mToGHGMAmBqJ60x6me1Dk6hce87mIEKRvM316dL+nr0TX0e7em9E5xhzzkKcIYn3Nx5Yo7t2eD+KlHZoqtgBxI2gA3jVapbCw/ohEqCq1Qp0pqYxbcTZI222YXwwiPi6TwWj2RJQ36L9DCU/gjH9qOur39Vi5mfeCHHK04LThAwwE+R3I4soCa0eIA4GegUnAM0zPlMFJTSdxzYG/xyCM8QABa4JQbRDDv3ds10YXWBp8H6epQSpyu3rmc6SkSE5CSAjCKyg8AvFl3NvI0U7oglXBsD57gsVISkG9burMr0AEKHDxCPKDnXmtZeb+65eBt8CeRM2pzYmHKHwwiU7tiwyP1X4lv5JNdNXJCSdf2QUjOPN3e8M4ds8y/TnxrIXPfpk1r7OmM+OMHYU6uqsjzfz1+xzGWP3uUBitSwHEJjXt6QmBE3DvG5BNhy5n0oPOnklYyUteLf5R/BDHaMbZil+pfak1O2UR5JjsfmDO5VMt8PLRO45dh0ygAm1vZYLYim6I68eU8AORZ7R5kyY3fADAF6BUY/79fIu9+Pne7MZoSvKxcY4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LmST0pAMs7FEJTYm/o8utfAAwn1yFrpnFDX8KSV/M2W4NCUgy/TL7Iys+95U?=
 =?us-ascii?Q?7m97AM+g02PNYqJtMxrBZF4Xrkp0XV6JeLp7dbohqntZwI3+6ltYhsTjQwAR?=
 =?us-ascii?Q?Y3ziPhSQqZXBzsAi+jWjwKDBCDyuSkIfxvTqOt77cvFCzgux9/Hb8yD8S5am?=
 =?us-ascii?Q?wrkHIyn1CfP4cMnmxBXx7uf4O4Ag11Gs8bSOSBNsaHtgqfO0OyClpeP3q7uX?=
 =?us-ascii?Q?5Tyq4o54PalzjptRHMikVWceNuQezyRYp76Mjw5gqifsQW+6G9mF2Pv/8MCU?=
 =?us-ascii?Q?c+HB2DeU26grO+ZIenSeVx9bNkI54MI9I3iHPtlgt0Y1RMwhhLRWssSFADKy?=
 =?us-ascii?Q?qBNgA38REb/eIugBr5ogjCh6JZH3AyGyJpo4HU0iS7cidP14vApE3HVrlAm6?=
 =?us-ascii?Q?N6Cmdaqu3nmzF1Utg8xrdsF8mspL/T9avnA3Q95YFe4sehRexdoGgkRsFrSU?=
 =?us-ascii?Q?S01NGkiiBWxaEidVgAtdpZJ8URL7fovNchQ2jkrxZ0a5lQmlN2k5NnuOB38k?=
 =?us-ascii?Q?FADrUi/moJxHceqBE1fzErMSiHs9VIO0D/6zAwTU81APP1ocSQYrEnZ+pCh8?=
 =?us-ascii?Q?W5bJueJjXJUR619BgT1P57SoCikIHU6DK6aMwE82TumPw0NiXxxenWqKxiDu?=
 =?us-ascii?Q?t2AqQ43xO69Cb3rEE3RBLNrn9thDRA/GKOAXQmNW/EhLWXSWcOxm1PXlsoak?=
 =?us-ascii?Q?d11gYk2BVvMY+MvkKtOz9Z0/kRNOGG4Fnp5mHzhiYuAAz3B0dJP0+JnKH+Xt?=
 =?us-ascii?Q?mjjFWpo9vRBM50TNAllSvqZpYhnbf4Pwlmz9ln+unIX7g2ZPIbcZwUEEH5OE?=
 =?us-ascii?Q?+n0TOFbHXLvj4fyptXOQMQzSgxnNDO7L63zqMLEsTM9n9MJBPc4kEZxQmJOM?=
 =?us-ascii?Q?9Fg6NeSyHX0q6AJwiidv9BZ6l4HyaVMKQACSf9z2kJJENf3apH4JhlDNgg6t?=
 =?us-ascii?Q?u4q9SXa5dwIKX/eOlBupRIQFgY6ZQ81qs/fQRaWBskdLdk4HaYavihTkU/Ve?=
 =?us-ascii?Q?86wPtM5h6H5y0zPeg9ZbINt/NxYbeESdALWjCPsTWK2gQWMjafAcnR+5/SlP?=
 =?us-ascii?Q?xJIVUJaR3J4c/h5cJeHquSwzJMBvDVA2pXHcaNZzvp7axS1tFy7Mx05ZahdV?=
 =?us-ascii?Q?+NaDEI0uc8p8GSkZ0u8dK7sfMVAOZIGWl9RFttauZtH9lLuWmCVbvW/DVU94?=
 =?us-ascii?Q?oabD/DnXDlN4Zu9zbYppI3otXDqt/eKgdoW9JGN1x6VNchu14qKpE5p6AcmI?=
 =?us-ascii?Q?IhVXgJm9p3AasmXtEx3PgAopMqP/gr8uhNBKpPOlcHqQ7E2Fh7999YLtHxMD?=
 =?us-ascii?Q?4ki2bFgqlinRqSlSku4F/syrmc5HaEviVsc930KWhorRIT/ErML71cqLkivs?=
 =?us-ascii?Q?BB7SDrhxhQpPhCk73xJ7TPHh8iy5Hw8yGdz4EmSwW3DoKruHQD3i7u4JJdhZ?=
 =?us-ascii?Q?CJ1XuxgCdnN9f46yZ4EGwMAthmlEYoPgNh+iqCcNR3YftOZGaJtkexAZCKkY?=
 =?us-ascii?Q?syEPfQ6XHhRjDiRP0qpyUNm+HS24yj8UXXE/JCjjSI2kMPjK6dJGdAV6zsnr?=
 =?us-ascii?Q?a3bsnl+vBYoGRDFZpMx8nypoAbTNbhyoduVSjXMefIn4UZ+Id+nXNljcqaIp?=
 =?us-ascii?Q?Y2X0+QiR26eNyOYofaL5WSHRCEoKjcxLnEaN+Y8Lz4ki9rnvbN2RmB7qbOKR?=
 =?us-ascii?Q?mwzbPO9f2B9+Aao/1FGdCrMyePLl9Sg3RJwe++vccnxe26CC?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da8926fc-b30b-4d4c-30f0-08df6521e205
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 20:33:51.1265
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OCr3fnplCRQiRFKCZ5kS81L/x8065e+B45ZyByE9wXeuPsbiKn+UkoPJNHnGScnU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4272

On Thu, Dec 17, 2026 at 11:41:52AM +0000, Lee Jones wrote:
> On Wed, 09 Dec 2026, Jason Gunthorpe wrote:
> 
> > If you keep following this you'll see:
> >
> > 	rc = bnxt_re_add_device(adev, BNXT_RE_COMPLETE_INIT);
> > 	if (rc)
> > 		kfree(en_info);
> >
> > And zeroing memory before freeing it is not something we do in the
> > kernel. If something is touching en_info->rdev after en_info is freed,
> > the issue is not the rdev pointer not being NULL.
> 
> Fair enough on the probe() path.
> 
> Also agree that the commit log was too vague.
> 
> What I should have pointed at is the other caller, bnxt_re_resume():
> 
> 	bnxt_re_add_device(adev, BNXT_RE_POST_RECOVERY_INIT);
> 	rdev = en_info->rdev;
> 	ibdev_info(&rdev->ibdev, "Device resume completed");
> 
> There en_info stays alive and the return value isn't checked at all, so
> if bnxt_re_dev_init() fails during recovery resume, en_info->rdev is
> left dangling and immediately dereferenced on the next line (and again
> on remove/shutdown).
> 
> Obviously just clearing en_info->rdev without also checking the return
> value in bnxt_re_resume() would only turn that UAF into a NULL deref, so
> v1 was incomplete either way.  Again, I'd be happy to send a proper v2
> covering both if you think it's worth fixing.

Yeah, IDK what this is doing, with resume, it seemed weird and sketchy
to me.. Not sure adding NULL is the complete fix or not. Broadcom folks?

Jason
