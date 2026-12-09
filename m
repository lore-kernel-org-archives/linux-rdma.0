Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836613;
	b=Z9YAe2rpPiJ2X1neOefyMU17Xhu97vqafjCXSxO1nlCDhw9cBqoH80cvEJS8cX2xn/oH
	 YlN70bjCRQZCqCvab9EUH0PhWc0zHyarVKaUlDLQUozFIxxtDw1tgNGrCpxS2khiJr/15
	 9yTFRg9kveGCsYgWthf/WeY8/gvu+AyJLV8EoOTtyCDxLet8AVM0kGEgb3N5ryDYulxxJ
	 BqfbMfQwTal3wDsee2ElUBXIpzKsXqsfqX6WpNr1pZIJjttmkiBFNqb2O598w9jPUK+Al
	 4YHYO/010Sn2BJuhs0u57uQtXOHQDNh3VP8Tas8JTs7MO8CYx3lsMvJ14xu9VDNFt/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836613;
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
	bh=0YQ6j7LA+UhB1njBklyBMxibF3pa8qzPQRFYJFaYGm4=;
	b=xzMVIIoPt5SOCHiZaZGFnwkQ+lMganI84Sq9nk7vW0mUDdhynH+fkzOulHcbgm3Ftsqz
	 1M4LbO/jAztxtbE8LMBN3y7h5qqttFYcBSJdRZNnsWmj5f/zEu1XROFAmp52BF7vl7IBc
	 2gKJkpIqQLSJuw4kfltsTmzMgXxRKSSCvuX+mR4WJSZvEkx8+h41ATwehKhrOkQRsfeTj
	 0SZMfIsD8NrSJm8ufMT7388UiW1FwaYpTp9bJjQfKMCmH4fDRvN+SzzIsCAaIZdSIsqFA
	 8f4HnFrVHBBGb3Ysghqjp07H+F/xqLICxNjzVJBAkPqSSo2FAYB9xVVxuYS9t7Br4wQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XBmXvMEX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.51
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010051.outbound.protection.outlook.com [52.101.61.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A83606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 17:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XBmXvMEX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QvJqX9ltKoCBVn+/m4nZFq6e+e7DOqWMd7UsL4UdxSnBrl6pr9XuxidF+4b4jwCJofVSTnu+F8V7ZtAfE41AWSTeLHjmSQLbqEPBrDHQqYzkOeP9Wp4uLgO0Rj2m5yFag/LCSGKPFJNkMj0q48GeRWl9zMdAyDVRWflWneZmKieZZaj40lEpnezxct3w1ZThMu6T8wq/xXjfTvBz6vvNegwqVs8orBmTY0rYmO/5W/OIl66C7OgEDxGZBpkJC7jc+1GjWM1K+rAYWHL6FUFhtyywHN7bv3bK8FHTvzyUa28mP6ekgIAkKs7jSS+SaCUKnAlJVEFuXlNkPdPwKBQVuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0YQ6j7LA+UhB1njBklyBMxibF3pa8qzPQRFYJFaYGm4=;
 b=QYitceuhbcqibuGFjGCiyKYw6nX+tkI8u2NK4qc3twsDaOuDxrNVi4LRPFVQKHRIYIiX9tUPoQgK2goQ8Og1tP+pLpYuem49GSqqi2YlehTk9cTpYaKnH7F0nROGIxHVBM27Tgtlq5qb1pTrcSQ9DQhHftHsFPA/zs+d3KUsJCiwowzkgKMMbfC5AJvmJbbbnyR3D7rV3TgZABuPWGGRU2ZdbNkHIlL69kyrmasZp0/wrgG3TZ7ApMOMdNlg6Bv4RPtxDCrv9wT0HpeXGvCQo3gOWribTzfBA9enwN4PIy/lAhfrr5m0vQySny2UCsw4qmBZle8TgPgDp1bZcQghfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0YQ6j7LA+UhB1njBklyBMxibF3pa8qzPQRFYJFaYGm4=;
 b=XBmXvMEX9gZDvTguAM6L+Gvuunfkfkot59jtZ1icvO/4SM/f9lxqO3KCOwTrXX9TSyGxJEYmDPsda47GXZT1cXyXDH9QS+TSt24VY7jKa/n9a+fw/YK/kM6nl/n5titmVBXYOJ+mi3OFe9ldDaAxRqNQRrPGRQz+2wo+jN1ciDaBqaip95xa2mlIbetI4rv8/lSkf4b6Zd4qdZwxZn26WDRb2oH9qHAs3/77YzNqiJjquM452Ei8nidP/R68rrnJn/cDWmgPfByd+mpcFfnuT3ljaqsSlj1pDDhX4Qk6TxEu/TxOan4osm4qhGtfmKLQZeklsETLrJioWaqr92f5wA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SN7PR12MB8818.namprd12.prod.outlook.com
 (2603:10b6:806:34b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 17:16:49 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:16:49 +0000
Date: Wed, 9 Dec 2026 13:16:48 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>, Leon Romanovsky <leon@kernel.org>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/rxe: Fix lost send task wakeup when throttling on
 in-flight skbs
Message-ID: <20261209171648.GB1798502@nvidia.com>
References: <20261208053802.1580462-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208053802.1580462-1-zhangjiayi1014@gmail.com>
X-ClientProxiedBy: YT4PR01CA0382.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::19) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SN7PR12MB8818:EE_
X-MS-Office365-Filtering-Correlation-Id: d286dd74-ee8e-4673-82c0-08df561835e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|22082099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|10067099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	TSR+BgJ2DYkvyluy6e6BpbCFstBi3qjhojWU03ETdU6Zy+WisLJZGAf371zp4RdebCmBzK9wSvkHTBr5hb+XSf3wk23ILmTHfdOkaiu/k2/ticLWPc/d4jzrpHEIJgtTBJbu8kaPDNK2XuAX5UEZ623hfav0MjdjDq1J8WVbB6RnDbHO3c4mBy0IGb6S7pz+sqPWJqdTfbvC9qwLUlFPAMSDPT87O/QWBknhzRcjW+WTHRDdlwMdN21Y1liEvNMCmk143wJRIFEJzlnFysvLHpJgcMtU/qnQ8X+Hq4sirL0OefrV4fpUhXhvLcZIBImSiTD6Am2An957Xf2HZD0x/sTkDLjz2c+bGz74LKdHk1tpBaBNekYc5YOK+DR1n0R/CgQFgowQEO5yPyG5y4NPGgtv0tYPLhFRKWFRzgCvSwpwj60wBs4GjXUiCWsz4+yIxqZJh1YjGM8KhQWPQJAYsWTx3bbEH8P2I2lDwygyrEIy+TJT8uiGv2J4YXeu8FtiqVjtMRwATPBGlzT03cxx9ACtvQJG5GFtKzfbL9xGzqIpEPUjHVqMldbwwza6aclna4XIbL/kF0o59qtH4w36ep8SCuC1+QgE5lxWNGMY5IwqJqp6NimCJrzDxdDXbyyb1/YnypAsdqrW2SgAvjh1ZAB8vbgoNUHNpcxBJxVw5mA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hl+XTfCHR+qmqqeCSvFyur+qyGBU9aWMic/80xfgrXqcqd2+jrgX7+3Sf4NO?=
 =?us-ascii?Q?sWbyfik8D5XoO2DYkHmiMEheOtlxpX7F5LF/Qv320bhuXdvzumPX3ReBMbBC?=
 =?us-ascii?Q?aI0pnxoKIiiOSHt3fokoU5/tfUb0AH85yqD5TGzq9DYR0SglYpPXXahgunKK?=
 =?us-ascii?Q?WkwIv6HPUL51wpKBstFPhXWtt0o7ZFgZqQ87BJlynbTArdv/Xv9/A/ch/2qn?=
 =?us-ascii?Q?Mu6/G5T73ZdrrgFRk6JOLMxYz4B1G6ZJv9d/L9ICFEWTiB1zhYNwA57bp/Ig?=
 =?us-ascii?Q?Tizr+ZvYWxLyrPcInmCFuVGqnlZ+pUWu+OKUbYwu2iNI6c3uVQNuQS7ThF/Y?=
 =?us-ascii?Q?1uoUjlD1CcnrX1tMRHuFa5f3ijTbCHG4JFDqlHzHNA+wWcmhkLfFsuui7cuW?=
 =?us-ascii?Q?0ACp111CvQGnuw6OUDHJaInPOjCYl6QJipQ1TxIEnyZ5QD376eZ4D2peWZk2?=
 =?us-ascii?Q?xplu3PG2kCMcy2BiwOBDmCyaxYDCMm83ipHp70DQO7JunKYKOSRfqg880zUB?=
 =?us-ascii?Q?zbLojf8MVef8QpAgGQ++RleoCxH+6EItluqCnPJObc7CLYVOwlGaWhGZ8nS3?=
 =?us-ascii?Q?W1expBnLUZQIx/USdr1YbWveINY/z9HhQi9XFSeLSRBf4nPsd/5iGcg5A1iH?=
 =?us-ascii?Q?S1Fvv1Knetyrxt93oCEympbYbH4fj8KIR/TCk+bh9XkLEk2QhbKx+gZszuqp?=
 =?us-ascii?Q?Q7hB6ihHyF4aZ5zPJoEiUnGfQRPaR+ee6Lcj1+pFYeFNuRpxenQajjU24REO?=
 =?us-ascii?Q?hka7KCIENxQc5sXfpJ8H2IFeDfnQLDX/ZJcPEmBLLD7uP7oent9XpIygMALb?=
 =?us-ascii?Q?IIOJY4tKBFR/5Sv3VLcIAOmqvwO09DsLh+0/yQ/uDjnm6uHv/zu0p2v+q07e?=
 =?us-ascii?Q?HD6ACC6Jalt44diQifSJR+VqwnHa9xp4k8TULgZtpVsSnYhbzNpLjmOyMSua?=
 =?us-ascii?Q?xFI7k7QmAV0lDUy/uTk0LRgRsB0V36OXMoxS3WUk9NQWhKgsRmHbB6uWLKOP?=
 =?us-ascii?Q?pXzpScLlRZBHfG93nT4iYo0sDOoWhAd6L83SbaUtwzEyeQrCYlizQY+oDpy2?=
 =?us-ascii?Q?NatlKLJVimoB79Kv586yNKZUCqolcXRld08gXNNBYBizS65yjTnXxVGm2fUC?=
 =?us-ascii?Q?QWKsNi56BbjCIP+IQ1Vcjt6w2eJ+H3EaiVcbQKDqvMsNYmhxU/TIrf4RfnDm?=
 =?us-ascii?Q?qpnR0v+E18ab/lCVvTp97PUVTMfGIJLWgXoLalgb7Ba6+ykozARpapBU8M5O?=
 =?us-ascii?Q?I4cLHEYlFBnSYh8hdOX/Mv9QrD6kWZ1uldw4Iu5v118FlocfdM8MIMUwLcXj?=
 =?us-ascii?Q?4GvpXkneKekXxZM1Q3pSoPaJnQQs1cf+8cjsdE2CYNllr/V0z/osu78j695a?=
 =?us-ascii?Q?h71bhqxrUd7Mog137GnLnJwfVCgtSnTlz6ptvAHpTtVmmbuZWP2iwQHWTbH6?=
 =?us-ascii?Q?hW3J8nkWs2fdMjoIa9aVzzA1DfL+D4/8FpFXQ1lA89V6cA2tLmrGUXbP3RsJ?=
 =?us-ascii?Q?CQnF/SY2DhTeRemt5cXycTlfgcJDj0MnKyei5FBfezYJeSUjt7yC701NeUwz?=
 =?us-ascii?Q?CswnliVDlQGKFS5wRX5zyjiqbj2OAQVIJAI5KkBX8e+5Q3MZu2sREwl0l/Rg?=
 =?us-ascii?Q?PcsBI+uPMDOyevOqzBzXI7u3Rr9KxjVvUpKhyKfWuYEO8WLzs83AMs0z1zYS?=
 =?us-ascii?Q?AegwqvGOdet9gUYmcksvg8x7IIbLZGKxR1cB7+uZuTQA+zIP?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d286dd74-ee8e-4673-82c0-08df561835e3
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:16:49.4768
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WF2du7lh1UQMqZleTzuG+q84JyH1RLF0tnMUnhgDNcB9Yrq7IOirG2GTxwq94yUf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8818

On Tue, Dec 08, 2026 at 05:38:01AM +0000, Jiayi Zhang wrote:
> When more than RXE_INFLIGHT_SKBS_PER_QP_HIGH skbs of a QP are in flight,
> rxe_requester() sets qp->need_req_skb and stops. rxe_skb_tx_dtor()
> schedules the send task again once the count drops below
> RXE_INFLIGHT_SKBS_PER_QP_LOW, but only if it sees need_req_skb set.
> 
> The requester reads skb_out before it sets the flag. If every in-flight
> skb is freed between the two, each destructor sees need_req_skb == 0
> and does not schedule the send task. The requester then sets the flag
> and stops, and no skb is left whose destructor could wake it:
> 
>   rxe_requester()                  rxe_skb_tx_dtor(), for each skb
>   atomic_read(&qp->skb_out) == 65
>                                    atomic_dec_return(&qp->skb_out)
>                                    need_req_skb == 0: no wakeup
>   qp->need_req_skb = 1
>   goto exit

These complicated dances with atomic should not be in drivers, we
shouldn't be hand rolling locking. Please try to clean them up
somehow.

Applied to for-next

Thanks,
Jason
