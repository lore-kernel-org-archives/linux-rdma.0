Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019065;
	b=2j3hzzlHl3Ez/se2EsbgbxIuAGQTZi+OQ3vL8EHD95+VONrqxCivGGPzeMd9volgC9FL
	 Z+8jckHvuvZWxJ/I8v17+k+2gC+XkpecgvbUjdapdcxGKnBzVi3GP6yqm9crNWBlc2UE+
	 8FsA50QVYFqoY4OBPGUgrMY//1BnpfpLxxmbJwNlkG+IQms/iY99ciwL5S8Zl9CWhwpyC
	 7fM6qgdg3jBzJT47F5dlSh+DcTEeNbcHa5A8jBtniHRqjlIH4bxhJJnzXtRYg75eOD2jy
	 XwMp4ODYKbV3xr8tls4nMvFCdxgJ/xDqTObpwbWFdmOK4hL1Zf+CpVxAn0509K9s3Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:Content-Type:Content-Disposition:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BESS-ID:
	 X-BESS-VER:X-BESS-Apparent-Source-IP:X-BESS-Parts:
	 X-BESS-Outbound-Spam-Score:X-BESS-Outbound-Spam-Report:
	 X-BESS-Outbound-Spam-Status:X-BESS-BRTS-Status;
	bh=Bcv4JqAGOPG9WVih16z7SwM8D6Hn6LYUHLvisJnoaew=;
	b=t9KnvN0nmFHGgp20xykaENihE5Xw9dsOdbjTAPW3CqQFhWJpNiV9iaP1gRQQ0jmoG/8a
	 WVfu11MAlq/Kuz+m6v3GiKpYiHocOaAd5csqVLaYtbxDDaQfSJq67TMV7x5jyLGUdiNIa
	 19gAPV9iGKNENZ27kdnOymj/u+kkziRmt0DkhIDfrKgmJvGMAvg/eZnFzu2s26kZM0PLv
	 7OVH7AoFqfN0XPh4N/UespM9iTT7A+s67wJAPu2UTaV/zsKrgVcGXYtr+8KoyllEjcNPe
	 7JHzvK3HHS1Jb1edWN72MrVrd+XzUAzx8eLeweY7It16LwbBBWeC39hUo6kyHWiElMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=BDwyXWYO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.36
Received: from outbound-ip168a.ess.barracuda.com (outbound-ip168a.ess.barracuda.com [209.222.82.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F531606A334;
	Fri, 11 Dec 2026 19:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F531606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=BDwyXWYO
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020102.outbound.protection.outlook.com [52.101.56.102]) by mx-outbound43-96.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Fri, 11 Dec 2026 19:57:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H2dd8BLBH9h0CCVr83Vzi9Mi/Cps6I6A+hQKO/h0Z6pv97VDafMfGn5GKuw3n80RD/dVFMS52Qme9xaP2KRmDR/yTT8nFd/fn0oGVqmKJQRAmonh1FV43dAdYKYelOZagzqlof5oim58zAKME5yQdF8t4XtHF4w1w7HKxXHggfKuB8H7PhYjoenruDl1oIyAYGTFfYFvjkY8B6ez+bpjnUn4WRj5DsWVo4ffM+pvwGRyjGItjQRbiAXMlXJs0wqWj+f6mxHJmvcQ3jWDN9zDaYUUt3QQSFNyHwS6HWDSgMYLyRPub79S2VPyW0QOS9OaCx0rAlTa0nWa5kX/r1aLRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bcv4JqAGOPG9WVih16z7SwM8D6Hn6LYUHLvisJnoaew=;
 b=JKoHAWT85jKIInU+y60I2Jye2PtHqwoStFzQPNKkHy05THcRt4luG/p7qS1CeR4eElQO/moAGK9gu+d/B4KAVjmzkfJ6jPQhQtliYEiG0NRVgIS4WNKAWX815xFXECBOH8i/E72t4cH7QnP0p8Re1s9oyS+B0f6QubIb4wHPDSAd/X5sjQ+EmSLEo2jvqxoIbYosGawFkN7NwNUc5Pw3W12jhEIEbWocaNMBs7X+3R/gwrSVihAfArCFkC7mYWdNwA/cuBwvtMBcDbyh+ZbuEAGrpanI973hPbmM/W4LT2EUovEJ9G9D04LYC9ksMnWOLLsJfkYkee/KUjhqV9DUSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bcv4JqAGOPG9WVih16z7SwM8D6Hn6LYUHLvisJnoaew=;
 b=BDwyXWYOBkUe0WT8KoN3SEBnwLWgTqnBVAN8h1vC3YkA2La9Cdd7/f5NytWuxEyUVsopCF652czi6bK8sXnAoHTT6OIo8YF4x//fyucSRLEqd3pnb59ty3OzxEs5vBKka6d43PwZ3ZU9LqgXYaXg33OJKJvUVn0k5I8y/wyITXY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by BLAPR19MB4433.namprd19.prod.outlook.com (2603:10b6:208:29f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 19:57:23 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:57:23 +0000
Date: Fri, 11 Dec 2026 20:57:17 +0100
From: Etienne AUJAMES <eaujames@ddn.com>
To: Tariq Toukan <tariqt@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
	Feng Liu <feliu@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	COURRIER Guillaume <guillaume.courrier@cea.fr>,
	Jean-Francois LASSIGNARDIE <jean-francois.lassignardie@bull.com>
Subject: [PATCH net 2/3] net/mlx5e: IPoIB, compare real rx queues when
 creating a PKEY child
Message-ID: <axxVnUiJeYwnUB6T@eaujamesFR0130>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: PA7P264CA0100.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:348::18) To SA1PR19MB5570.namprd19.prod.outlook.com
 (2603:10b6:806:236::11)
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
X-MS-TrafficTypeDiagnostic: SA1PR19MB5570:EE_|BLAPR19MB4433:EE_
X-MS-Office365-Filtering-Correlation-Id: ae462233-2a35-46d0-1590-08df57c0f8f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|10070799003|366016|19092799006|376014|23010399003|18002099003|10067099003|261026140227099003|261022105027099003|56012099006|261021121427099003|261028144727099003|261102123227099003|261021123027099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	6uv99+dJTRh/FUrhDDWGbP6wqW15yiV1op3LZXbzCSCFkOwbNRKeDSm4Zi7FJiu2eayHJqOsPkg1jxaTA+KGhH6+5XSvNS8MsQMA9NDQD9r9VXAoz9UpEkZgG3R3Ey0bgOvAz+oc/Q8FHZn9Wsmnt/7ZgFU+hDg3aZGuoqfeAcuTohWUZalMbRNUvvM4pTfbJEXuioQ19b51EDxw0ifjLUhyNzWTxEjY/U0RzLWG+h2jZYgCaOQxqzUkQjcJhzG1yRJcjMvkvZ0xZIGtJhWI0idoOQBN2X+DcotHaHeK5S7pFNgJfvnhaO7oWpgSRb89aM+dXYb7Yueff3ujltOVnJpfJMqMRW6FWaiGQ1Y7teDryGg5hUcQ57lwR00SpQTBs5qZePtnBm0jclL0rnoQYrSvas6ZVTYqjDKvHjDVhzoKPzbcJL2xsKVS6qo1d6ayzM/UaRMidHhJxVAesx8keqsd1ixh9kfpKw7DsERqpsZVFkVxoOQrN637gA2b4jI0Wz4wjydRebQ9ChS2Jrn72BgKNIJi45WcX/LmygCMAbY927W4hXTBFIdE+MVc4XsQYBRXTiH76f4prR9/oOB2kmIa4ryXuvuu9RqggBpHb+XYSxwrEAJKFJgFGd9LR3JqOjWopLkfJjMDYvuzVUpnXE9dKoP4tJNaNYG+OUf25eg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(10070799003)(366016)(19092799006)(376014)(23010399003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(56012099006)(261021121427099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DNrKemsAH85J9R+xNH2OMIvhPOBBd2JvoX8aL+ThhHKJfZwWnpNrdY41tK2c?=
 =?us-ascii?Q?+9/BsPSnEgcuufBQjJ2L3W1UvjUKwy71MfSnjbuubn816RTIbv150hWrWgCl?=
 =?us-ascii?Q?WUoYqDjkoJq5H9SiN4I7P9Sz6nHKC3uJ33T7LZfkXfqj0jEdArhKoJIaQnhP?=
 =?us-ascii?Q?czm/u9CpVaSlIS0f8zTtP5rEc7j6WBbqPRu6VC9eUu88M9erO1CpMLqy0mHC?=
 =?us-ascii?Q?RA6nOgaQEPndyeh/s0JrOaCpLD3xxK6BH8Z7qy6IXO9T7zsFv1f50mN4Gdrd?=
 =?us-ascii?Q?qpOkaBgh4h0zTNSWq+p7F6g4fLswCRpmrc+rePTCSsRRUbs3Z09u8Nd17QWA?=
 =?us-ascii?Q?mE6OCc576qYJGTa3RrTVeA0B853ybCfn1gJuqF2wfIiFMcRCgO897Vol68jp?=
 =?us-ascii?Q?f21zYDapBTetuhNjf+dmjMcbVtQ6DUFM2yo5mB2t1iSBSeMaV5Md9LWUi+q/?=
 =?us-ascii?Q?eP3j8uZtoyVJzYIrxXExOK5yt8TrH3IVQP/7VKzPD8rkEkijVe39jB23ZzJc?=
 =?us-ascii?Q?XDwejbGukabHna+ykTEeAN0gmWXwhlc5yzmB9FNh2B5r4YQ4/YrLS3zVgxwu?=
 =?us-ascii?Q?AoprqMGY70c/6LGbJRzQbUdByqTvTNYMRqIKQs3QTJ48T9wmdE0Z4kv3CW9S?=
 =?us-ascii?Q?Zolx8CS6ptNaAjg3FCgEIWYT39BYI/nCsJObkV15xwEYowlLwgo80VFF8ncF?=
 =?us-ascii?Q?ZZ3MWZthmK0894UusVyfxWgbQr/i2Fq2wt/27OJpdoQD0oAkQtv4jw1uY8eP?=
 =?us-ascii?Q?lNDLEC+irc6lrZUn+XWdwL1wXLMRtmUtzlhtxz+Mrcz8YtmVYzKss6uGU6Ad?=
 =?us-ascii?Q?2Rhij7DdjEeZcR6MqU0fiIkqEnJPsoA7XFqEQTmrHzvc53hjHmdwMgY0AkQV?=
 =?us-ascii?Q?C2Ylv4v+9Asm4REn3x4fA2SCxJqd2PlwMKtpi7lfNSS4GVpVs96LLZAHA5ER?=
 =?us-ascii?Q?qavIT/a5cUhLo5LWKXuTgOyRb/wdZaHZMtAAkgqGBSwz3L2Sef5WMFK37GNQ?=
 =?us-ascii?Q?OINk2uhjnpxI2nyBsGWul2h/1XV8sUdG6zpREa6kdg+/MRm/lWhTeojaGNsK?=
 =?us-ascii?Q?KBj3rQuPgaD6CE5/qFOP/wc+h8Pa4k/jKw5mwXLGDLFxFxW/RJivAAKKYH4p?=
 =?us-ascii?Q?rcG2j8vrYHzHDSZ8QzwL/ZP1TTi23olkwRB89R+sN4d0XqGDHKaN9AHJFk14?=
 =?us-ascii?Q?yX9csdmnEwOdE/MP99PZcPYASnIZ1zTq75LKf7U4B2/HT0szO4hRHf5mUZUT?=
 =?us-ascii?Q?SNAGxh44Oviq/FTVT0c+f4eJZMXnfD7bwOh0iegp8P9XEdSqpHHCm6A8Mtcv?=
 =?us-ascii?Q?9//sfhjtHGHwmI69HSYw+OtWb1o9Lqgw7oR3jVNZL6NlUBMnpxAJDp0OZJoB?=
 =?us-ascii?Q?XXx4bIwlbgdMx/GWk84dB6pmBIIevs1AV/9vhltND2ccJ1PvkwTZqZ6v1mUT?=
 =?us-ascii?Q?WUFa8yY/pTeqZe1rhS76YA2qbVRpL1TgURsXX60qXjnmSzxo/N7RDzJhOaBB?=
 =?us-ascii?Q?rLCjK3GA7ixlvxcmTyQiI5NEPOQkhcX27Z7R4R4WvAKgyX5y42R1otPKjU/g?=
 =?us-ascii?Q?TDvraF45IeCsuEihCwPrrCTu19TYBMQyOJCjvc48k6x6KAOqUPEzfmFtCblx?=
 =?us-ascii?Q?wLC1xQ701+RzD/DgiiWRMIMNmUeOzDgfrzblEteueNCMB1qZi3ylhTx35yLF?=
 =?us-ascii?Q?a8kEwXRGN466vSmaG4ZeNuRq+cgbDh0uFQWUMcRcinaMcJ5+Bz80e3zIH1gl?=
 =?us-ascii?Q?wdI29ZUaHG1TO+uUiF12HaHiWVZRGE4+7zBg7H/LF1eQzpn3ZhEw?=
X-Exchange-RoutingPolicyChecked:
	K4YZOuYUtGzfKBY3WMeyB9eQT1Uz2N90taTCk3H4rCZkTikImgy915qudQauo3lvUq5/Vzj0MgaMGlUZ9loqOGu4JYjXsVGiMYU5rR2I6l4O7KvFX3g11b4brMZQy+JNIVkTLeKLCllxQg1KezNO859BJpdv0KoOJD/i6ZFRVL15jjhHV4n5PuAXMrkGopnMbZyd4tOs4mhWQkV5csOBfpQi04EdUFvxEhFWIYwPBr1VFY1CRqTOwNDI2knicDxJ5ix7gMEWAXtk0+rsKENSWoU4r6fWvToHnE9kEt3AV6LixaXmN0svCVERsj1mu+kC2PJiG94tl0r8mrYONaSWtA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	P2FmThrK0nFuD3odlxVLEy8hdOITzM9LRbfQ2CRTNx22r32oX+abv37B4lFBAqAeWngSB/Rtia5XW6E0AGAKm9jcaza8m79P9ERHUGOZ89wykeK9SBs+ERoJbtA6TqTM96fDMP/ne/djozR1/VbWVfDtQwjIr67Zrwt2D82J70a3GfIrlapd/crckfekgXQhH/ssofWj1uC3fCrB6u/FC8KDB/9GNuwBpSujlVu3t5PQw6AchNn7W5SEKSUN97tdMuvQTkKriCmCGT1He0+wIYFhlr8iz8WomltGyQhi7G0e4XjKx6v/itIvdxCj+ZRNNpg76ER+0BXeqtLQ0F9v9eHguPoKprpMevn1qXf2sm4YkJTtON0MLz/ymNOBXWMhV18s9PwgSxefyh8aGfD3VTQKr1ry87ZqcshxJovmF2PtygD7o3dvF8Ja/dIDOYLejDeqr8NSXB1QlKK14DMLUV+vAjsvGqsHwQyaquWcYIuGWq5J4AHjX6Y32L4RXVLguJEN3H/Vs0iatExVCVynuOzhlBSNgLrBmc6F4nocBng7jldxmaOZoUOVkBMIm2+QI+67zitjt4SarmC9fXg/OyMzt3IKfid0oFBs70f6V3j4GusZLz1/QWVjwDmStXVWN0OFxZX9bRlu2lH2IWJiVA==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae462233-2a35-46d0-1590-08df57c0f8f5
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:57:23.3469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YU6v49GIod4MugYcPeg3Rj75uYAntRLcv/SKT1nqoy2iiKIba5LDSzcKgL/FzorSc6gvNq39mAo7zN8LedrufA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR19MB4433
X-BESS-ID: 1797019018-111104-4572-7798-2
X-BESS-VER: 2019.1_20261208.2051
X-BESS-Apparent-Source-IP: 52.101.56.102
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVoYWlmZAVgZQ0MLQzNDM1NTMyM
	LIODUxycLUwNDMyDDRMDnFxMQ01ShVqTYWABuAIWRBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278226 [from 
	cloudscan22-168.us-east-2b.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

A PKEY child receives on the parent's channels: its packets arrive on
the parent's RQs, and mlx5i_complete_rx_cqe() accounts them in the child's
channel_stats[rq->ix], where rq->ix is the parent's channel index. The
child must therefore have at least as many channels as the parent has
rx queues.

mlx5i_pkey_dev_init() checks this against the child's num_rx_queues,
which is only the number of queues allocated for the netdev. The
channels the child opens are capped by max_nch, and mlx5e_calc_max_nch()
also bounds max_nch by the TX queue count, so the child can open fewer
channels than num_rx_queues. The check then passes, and the parent's
rq->ix overflows the child's channel_stats[].

By ndo_init time mlx5e_attach_netdev() has set real_num_rx_queues from
params.num_channels. Compare that instead.

Fixes: 31c70bfe58ef ("net/mlx5e: IPoIB, Block PKEY interfaces with less rx queues than parent")
Signed-off-by: Etienne AUJAMES <eaujames@ddn.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
index 4a7ec23292cb..f0a0ef732e9c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
@@ -172,10 +172,10 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
 		return -EINVAL;
 	}
 
-	if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
+	if (dev->real_num_rx_queues < parent_dev->real_num_rx_queues) {
 		mlx5_core_warn(priv->mdev,
 			       "failed to create child device with rx queues [%d] less than parent's [%d]\n",
-			       dev->num_rx_queues,
+			       dev->real_num_rx_queues,
 			       parent_dev->real_num_rx_queues);
 		mlx5i_parent_put(dev);
 		return -EINVAL;
-- 
2.56.1

