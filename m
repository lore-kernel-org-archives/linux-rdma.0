Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836812;
	b=z71zfrQatyQ4k7j1acwwlmZJrP+1uMF2NTMLweemFbaQGVxTB1CY2tscHePjnv4xC4v7
	 wAH0n0ig5WGQjhdFwOCprnbjX0WnKbyRymlhdTG++2ZitadpOMP0mUPYXY8Z4Rz2TSNeW
	 Hq4y6GDxGJIt1d3zGMjC+2yepa1yM6cRghD2dmf/Xlyf6rJnEQRYuinOwEF60gGzonmKW
	 gVM0R2q/jrImZ/LzKIud62rrI5pcafDY+GqMHLRZOx1ftEU3SqlZj0k2NpQpU71f7R50W
	 7deSnjHRa8NfKH5NeuXaKcwyCZPMKeaqeuLPXUyz0txMXJGTpeAKmOFy3uLP307HYsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836812;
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
	bh=SjCdbSR9THOiEP766r8nz26DStoUZMU1JT9CFke4oP0=;
	b=3CsLNqQ2w4Wt8ZR2RzScxOJKxxcUIO4AS8lMRdrMCBK9wPN6w06La8HZNLeJHAG2I3H4
	 rEbXDNiO8/tthmo4tHYLra5r8jfdQz1bJqPg0dT0xOgEIrq0wgASBS38Q9DTJmGgmjtkF
	 4h13H8OwkhqxHk+a8lPe1ps5L9w8drYTq95wlJoHk1tTtFZ4WsnxX4w2o2XqPtb2aWjP3
	 +P3jeYmNag1Su382Y5WnLz+mRaBudXq45G7oY/UCweIik5Q+RzuujaazXJbWTAblbsTsR
	 tsYa4Q3+bypYmiQesT8r8imEjQ5fDGQ2WYyWAzWhJ3JC2sc0SkHBV/PaJnGZg4Bhyog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BsYEIUaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.59
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010059.outbound.protection.outlook.com [52.101.85.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABBE606A32F
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 17:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABBE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BsYEIUaC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Aofc7AVniF7ZM6Fq/5oBuqAYVxxH7i/RGiF3SbHYSl7NIpu45pAp9f5osHfEPRStlDgnjD5XpbqABfNE2iZB+yFlY9PUUwj3PaHJ1hAVBeheGlS4oG9x867jfqcA1S3cbfAT4SfvO9NV32GfcDX+uDZlQecZqfNTsxQHB0BbUTpsKkuczNf7d7Mx1q3AM2PvjVi2ry7Ezf09P/BG3e/FQmOFK4f1ZGsa3ELP5g/H73QoZr7biXvLxsBHbe3s+2S4h8EzwHV1lSRKEeUCYJESreu78JGjozbi3dNNncAZEH2tI69VZMokIywVlsFG7cLlYmM9wB6Mn+JGJxUYEx3OoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SjCdbSR9THOiEP766r8nz26DStoUZMU1JT9CFke4oP0=;
 b=x+I1E6JrSagZqE/DgjnGiaH8r1FWkE71KVUiYZlMWDEsK7+WN2Z+4Ka12Ts0T4qC8EPeWUbX1847jUJU3l/N0Mq/6iwJXQXpt1XqTTgYXgbuQ/ok9Rrwc0G9o4Flh1fwl3iOy9CRXaa2Wdu6DW/3s5pFJcIKKh3O3DgxR1RMlQuHf4YOELrB2b7mCOUs7Fjn568NSnN5xqnCUy8RK06lLT+iRlzzT+yMjDEdn+8vM3mEzSiVFI1y7h+EbKEUxuExgN+vksck3TLO0fB0oNr9YkKsvnOo2XuUODXZ6xWFj2H77eQTR3nXoI20lH3vubodaN1bl8FlWi/EkUGlFNbn3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SjCdbSR9THOiEP766r8nz26DStoUZMU1JT9CFke4oP0=;
 b=BsYEIUaCBIRuxm7iUxB11bH/Z8lXsI/lq0foE2WG0n3/2Mo5R/wl16eE3FdpOCoauVjKiONs8AEYx05ew1vyIaUdnyHLtiUGM+YG+vk8LcdUJs82OtekRpY9DxMb/VXmU0oaRRoWLZLp3UXh1rBqwir2KIkiOwVXoe4RmZ70jr3MYmBypSSv6sJ01BJ4vQPLTtyO6qAn+gJAlp/xfmSRPGRDfTsZ9ycaJJuuN0AQdSyYFUImc9WG3d4n612uODdrblhgd2sxy2EgzF9fGHglcvy3I9iZYclQsWHYghzJ7az/s9zJ/tPlYrM4baRkf8uwyNHrTh7J8htRh7K39if83A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7490.namprd12.prod.outlook.com
 (2603:10b6:930:91::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 17:20:09 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:20:09 +0000
Date: Wed, 9 Dec 2026 13:20:08 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Joel Granados <joel.granados@kernel.org>
Cc: Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] net: Const qualify {ucma,iwcm}_ctl_table
Message-ID: <20261209172008.GA1804570@nvidia.com>
References: <20261202-master-v1-1-2b721acc04fc@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-master-v1-1-2b721acc04fc@kernel.org>
X-ClientProxiedBy: YT4PR01CA0334.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10a::16) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7490:EE_
X-MS-Office365-Filtering-Correlation-Id: da7ddafc-dcfd-429d-4ac3-08df5618ad0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|22082099003|18002099003|261009220027099003|10067099003|261021123027099003|56012099006|261021121427099003|261026121527099003|261009221227099003|261102123227099003|261009223327099003|261009221727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	k80yNgVhiViNNQNjkjam9q6zI8y0Ih2C/tWHCJ/90wZ29s2VZdPkcwx8X8cvJIjhi/9yNR0xYeMdqXQVaOPpmGcFZnahIVSUcyU37Ta9KMc/kxGT7QcXa+OgYnQc6lw4mpB6sBZ6rAoMyNZIdG8+XkY+PQlHQcZCdQsLP2ryhKGX7DyrUHG3Z7QCfI13yH25drzfjTTxCAHkY3cW/NlO5a0qxD8ixJHhqW7jnAySKm93q2aJVorq42NSd/FFOiDWs2BKze0q+qMZB4M+4uTn8o2b9Rw2l1831v0E9QASl4K1IQwXFF4bxAuxdExL2jgCNlrG2AwMrIksjcsHYSYpme2ar/PnYxcqEZWs/AMe0DRPiWXBqfV/evGjbLDFNvU2zT7iYkojpdFLZD3W7EPcfljw3GiQRzOQekvY/4rAPY0MSjNOS7CmA08xuvo3TjFyELozrLnWXQCxaPo8hWjCgEhdfw/ZblxRR+DjI7skTDTuD/QaBlFXvNGRlDas+72ruYP7NFe8ekmxSu+N02YlrpBf2cbyMpnqc2gRgNezZKlF3t0VYuSWwCVF2PdFzyjkOli47SUrsGbUY+SHmtRY9+P6vHp/vHtpIwNB1wxY2qSQvUKWaWISU393B6kJuvd8WXniGMY/cjhVdEtNhF5fITfZoXR3qyscgv0/8kUKmTE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(22082099003)(18002099003)(261009220027099003)(10067099003)(261021123027099003)(56012099006)(261021121427099003)(261026121527099003)(261009221227099003)(261102123227099003)(261009223327099003)(261009221727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?l1jUutE5eNpTlfu5dtisGCr7Ja3TxnlUpAbalFgG7sRt02xp3Fq3E8zpfFQ+?=
 =?us-ascii?Q?w5VLXXzMhzJEExG+1a2PYe1KeygTIEsEo79mAsRdQNz92koAPN9ILi0R+nFn?=
 =?us-ascii?Q?0b06gYT30MYOqOxpR6dD+8E+iZ6Ul4juK9mCfpGLOlwsQuWMoMwspEsGGlI6?=
 =?us-ascii?Q?H8F70iwj/XNhvkEHq1moIURlBiXgiVHh0B2pHREOzh7/NLd+9g0Ed2D4LgCC?=
 =?us-ascii?Q?YM/o1w6cc32seWTi1jRzH3idrMRjcxE9JDDn7EMWuUdmT6fWw1lOcQz/E+HY?=
 =?us-ascii?Q?9p6dAtAZoEt6Uzu5bNklndQxu+j4xijhDr2dMIQRwZgeddHrVLVUTbWsj5HX?=
 =?us-ascii?Q?DEjXbrE0tGWIWEKlBQSYvDohSX0t2/2XVu64q1eB/9U9mJirBFZ11hsp0bhN?=
 =?us-ascii?Q?UqtQzaf+AqGFm42ORDbbOwm8eD8BNGOMIntnd9IbyegNps/5jTZMO9agc5UZ?=
 =?us-ascii?Q?DAzsMXeQ1EZrlnlG7ehiH3K0Wj4q7TZq0SFXnxORSfDFUCFMUId+TxJ0ZCMN?=
 =?us-ascii?Q?J5Jt3T5u6hupeIK2Vpm5yvHYxRlreFw/uj3DTDsV/Tham0Aeh3N1wRTZ2ddO?=
 =?us-ascii?Q?9GE+aTkZyPSMg81dsc6v/cPHbTlsRQR7Ub1Dxszm5Kj/04GR8HdLbK9YwrzA?=
 =?us-ascii?Q?M5ncYhh5KTLRdbx5a7fW8A84gQ40t+Qgpx9fD2ICKc5zJy0ma4Y4U5948M65?=
 =?us-ascii?Q?a559fP62BuMB7XdgOnK8Y8oCFwf8QffA4xQtmHgr6ImMxKpCxMjO3AtC4hGO?=
 =?us-ascii?Q?qZmF43dc16oY/H1yUsBtiOtPOsqgxH/2ROawLF4uOTHrHhvMOKaoL3BSzHx1?=
 =?us-ascii?Q?cuMmPYXe2fkcwmEBwpevcdJBLoqmErWMyFC95LvBD2cHoQC5oCWdUsi0wliE?=
 =?us-ascii?Q?Mx4rZ0y0bALDwUiwnMkUxCO7Lzg0z/MVUkyoAxinKQG4FPYhFJTYfCB5DrB2?=
 =?us-ascii?Q?O/GLdABkO82o4G5MlyDn3pPFnnENvSvk9Vb578hYNREsOaOy4cPB+GvpQcNS?=
 =?us-ascii?Q?ZE88J2dfEA7CV3y69uoWPNBjlIzW+e/WZfwI0U/auN98oVM8R7yg4yWyP+Wf?=
 =?us-ascii?Q?u4hMyneNl1uQPfFlQ5R0uatY7NnsYbPXqK/Icm2bwCc+q68yMaG1m2hV+V9F?=
 =?us-ascii?Q?KpKMiUt9r2CuJcrssGFvSukf7N/vLDWdLAeJt18+8kksd1tG6APuYB6r2uDx?=
 =?us-ascii?Q?C/xertNy9ckxqRFjG8wxhl+9+/E8Q+a3PrYriMkON97kyvvfbbHwwsVBRgns?=
 =?us-ascii?Q?RyteL7FL4QR+0OGjOi2ngn4G2idPa4GTczoK2Mj/HvtaVi2aGSTOx99ck199?=
 =?us-ascii?Q?l9MSVSYuqI+ImEEwiE9EwlgG9Hz1EN/X3ITaja26kphZsmQuoHaGbfUj153K?=
 =?us-ascii?Q?3x0A4k5/bnlp8ttNEqNwvSknioSTxDEgBOoAUhUzuPSW7pQWxaRbUJPjihNX?=
 =?us-ascii?Q?O3QXMhNqbqAwQD+EQy4qz02u7BmMVzP75dKgiWMB+jBHKBbxoHIiTfCfdI0U?=
 =?us-ascii?Q?g6U+rtxjENk+lzcd+7HuvaUtmYtx8xm7Sm0AW+WpvzdI4a0x/J2o7ibIdvji?=
 =?us-ascii?Q?o/+qoz7q/VNXnjBLt6pwkDa4SPNL9riUoupkbk0WoFRoMvYZ22l1ctsscF2I?=
 =?us-ascii?Q?t9zHl/3ASd3Jzovw0IEN5Ermmgcs0/zRR4GauLGLukgyKKpnx8SCnrk+asX7?=
 =?us-ascii?Q?32PxVJjKpAzsqM+5QPX5Jf0TwRpppfiGbzCoARbPgGpwdJK0?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da7ddafc-dcfd-429d-4ac3-08df5618ad0e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:20:09.3455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QoDbV2ag14rLc2YU4S8FGnXuX5wqKhtGiJwdUrKclxTc1ptMWi/IEejK+3ICYny+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7490

On Wed, Dec 02, 2026 at 01:39:44PM +0100, Joel Granados wrote:
> Const qualify {ucma,iwcm}_ctl_table arrays. Commit ef6cb145e216 ("net:
> enforce net sysctl registration") allows the ctl_table array to be
> const. This is part of the bigger effort to const qualify the ctl_table
> arrays that started with commit 1751f872cc97f ("treewide: const qualify
> ctl_tables where applicable").
> 
> Const qualifying {ucma,iwcm}_ctl_tables avoids unwanted modification
> of ctl_table entries as everything resides in .rodata.
> 
> Signed-off-by: Joel Granados <joel.granados@kernel.org>
> ---
>  drivers/infiniband/core/iwcm.c | 2 +-
>  drivers/infiniband/core/ucma.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)

Applied, but you got the subject and tag wrong, this is a RDMA patch
not net.

Jason
