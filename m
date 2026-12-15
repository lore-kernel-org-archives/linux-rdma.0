Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347812;
	b=csUF5iKyoiP/O9Vzj9VNvjzgDroOwVutN7NPxb87kwDVGSV6WlexEUkZtZJ5GoQ+qUCe
	 SM+PxlUe3jyNXvXX3mdOyjOPeW81HT3E7iyY1lM2cbT3mo+n15AuZmKSwXlGM48Z7v9GS
	 +NYVCPNLpxmZ0fjd8/vnW72uzhvaUX+8IM+RqK5TYb/AFh7n3+shHKreQ8x9j2b5yo8fh
	 bBxhNjXeMrrMp5Yebz8NqCRabSVrkqw9GdgM0ObY9Atxwedvu96/0WwT3h84XAwrTTzrT
	 43yCc8/z+TrG990l/gLlCg2U1i+Iir8R0Vt3tyBn7REFvqiXLFfV2bmhrA5AbRCeIHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:Content-Type:Content-Disposition:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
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
	bh=3vMo+AnXUeNixfK1n8gNcBVJ9m+8qAgTxDzciG7L/+U=;
	b=a8RxBUbvT3DIsh0keZ//ZpiAEtvRo3K9aSUCHqnWDz1T0BEPpFiRgyxq4vklSD8VFRoL
	 HiOKmKnS/ykRx+SqtgdD6tnkXypd1oDJBzAy9PvlKxPMf4GkX6jVLqwWObRE02J+MNwi4
	 TQ/AjPiweq8GrCBkpqScGLfPNMt8wTMGm5VDwJMafcJrh3w87ZipIkOXqcB+WRYlnoFD8
	 Ed/GCq7gjJgaKus166hAWiU6fxymHVs+dRAzCnw06qdxN+WFDuxPKxFmcKAtM3UNUhcPF
	 pVjCgwL8eYeLBUpZH1pdZcmfefV8BmzEDzIh6awdZoZay6X1QAOjTJtANZkR+iUBdug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=FpBZ+iGW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
Received: from outbound-ip191a.ess.barracuda.com (outbound-ip191a.ess.barracuda.com [209.222.82.58])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7207B606A31D;
	Tue, 15 Dec 2026 15:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7207B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=FpBZ+iGW
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021111.outbound.protection.outlook.com [52.101.52.111]) by mx-outbound41-70.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Tue, 15 Dec 2026 15:16:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ehYSHUHKmtxLirbRebUOq3tEwMnn4Ex1jRCwmVEFicP5POgUlUaVdcew9t9sQmAi9HhevzFEu9QYCLdVKYWHqYWWu4WYapOuPF3ynGqH8vBcfgC5iIL9qQLbUKBK3HntHKJmpu+FZQx/pp8NwAatojSNEUQSUEbxnB4QnTjXEJHPAqcrXqg+s4+I4NZKiys6eIPXx/JBa98DK+Pd5XvtjJ8sgY5Yn6+VtWBgW7c2fYMHrU8AjKVB5PO+0nUpifJzcVFFzo6cjr12Ck6NarzBvkPbfMF9Cnihkk/CdiBPRlpx4HEaNIOZ00v1Pk/QmOiBAvmFvVSuSfO7oAmATk7Dnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3vMo+AnXUeNixfK1n8gNcBVJ9m+8qAgTxDzciG7L/+U=;
 b=N2tBbNteORaXQmASm4LtFHeyB2q+N3qLrjo/7RkDQbCKQDVt9UgN9L0EcULqXTMF0+QHzUcakgzsQaigDelRASJcAF7vrFfwzvfcf7iI8zK3YofJLsNt7gHSgt+3lDlhUtMfsk75XRNP4ZfM/vG+lA13x+ZLJcGk7Nr2ejCluhXrPLUxFf4s/lgsVZpigAjaTlWP7R6vptc+wuOb7asc3w3tnQH5YBhdLW2h+3bwyulBv0LYuX5eKn50TS3zgBn7+ibprDtREE013Ohy1kij5maul3ekMmlMF/b+Tj1+2Xo2dWzebbVOX0sBWckQDKvSbbUpvKNIBwCHheoKBKxT6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3vMo+AnXUeNixfK1n8gNcBVJ9m+8qAgTxDzciG7L/+U=;
 b=FpBZ+iGWk+X/wrB5pKZBjcKB2nWbyXRI50iOzd0bQSStjlXhWpADNkUeExjJjMVmlxvaVeXXI42sWUkSJyfZ6TeQZTB2HBwdHmJvTEVZcJ96L3T5N4VSoGwdsRXlZhXn2Z70FNDKvDkvH2Ds7ogdJ15ziNArSHwSChMQI82Ui+8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by IA0PPFCAE8B30AB.namprd19.prod.outlook.com (2603:10b6:20f:fc04::cce) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 15:16:20 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 15:16:19 +0000
Date: Tue, 15 Dec 2026 16:16:13 +0100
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
Subject: [PATCH net RESEND 0/3] net/mlx5e: IPoIB, fix PKEY child
 channel_stats handling on rx
Message-ID: <cover.1797345886.git.eaujames@ddn.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: PR3P250CA0006.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:102:57::11) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR19MB5570:EE_|IA0PPFCAE8B30AB:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c2d6be5-9e1f-4474-57b6-08df5abe5f26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|19092799006|18002099003|10067099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	9BHyyMg/Q8xDX4IlL8/xj3crH2ZKSZoROCI0D1M5bHubuODJ+Htuv69Rac2kIupLlJDe/sQ4Wxvsi8A5KlzDApjAmvHBUF87KPZlsR2EM+Tbgz1Yj2ICeyg2eH/YTFgkLWVhDSlmbLLAyGSXU7PeYAReHk3KbF09a5pH9jJGRddWZzXbre3L31XmgEZumg6jgpZIRwRjdanGg4RGY4e7sypB61vsv4Vy8aempNxr8nyIFC7flTNfgworznbc6JZMpjreBOaHTwP5+6pzVMStWNzzcqEYepcH6lEAe3yQS/Quk7nTTJ9TlS775ThvrVf3oqQjflf1dnCZWq5Fq8kms8Hcdq5NAYAGL92Q1IUW4I4SdbM4v2ag5t3FLr+DrnpQa9NaDM/E9l4oObEw97Z1cbC6YZ8kEm1TyNSHCvpcJY0V3iBEatSS3LwioWn4dwXlmEoBboqk6OCbE54nYfTJQ+4r2wKoCHSTSp4oZsCwhqDjfpavebctVdeQjA1+y8+tuyIeogZXe8m7X6u83wkaAJv0shRdZc5R/VNwOUSeTjAtoNiRohYL0jj69PHknylgcfA+r7Y4b5oy5Rhr8i+xvdCAIHLY3rwDA19NibxLeYj3kx6UnV/TO9KSXhvycj+4qXgCpCTthGK1OekIFWVXWT5YSp3enTa9XJ66keAR79c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(19092799006)(18002099003)(10067099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xcNSxrx/XfdM5nZJ4Hs7DLoaNZEcT6n5y4Stqw0jzqqHQMjwErD0eGKcNs7v?=
 =?us-ascii?Q?wb0PE4Td35o60vhiet6rPzrp59OIKfMLWch2jdvJa+JrEowlfGZ2az4QAXQl?=
 =?us-ascii?Q?jfvJxFkjwy5SSpYz/9XrCaQGwEnyG1e66Vmkc1FVjAx6qCMoxie1jlbsgkwI?=
 =?us-ascii?Q?yxsL1nbH/MbKCPyNURMeS+raAR/raTEjMxynSd0W2arC8BhCBS98L09AI93g?=
 =?us-ascii?Q?GZFg8RkUODILRjd4frY5gU7s5ZgxCC3g7Mefe05VlW/1dnXI/X/EbuH+SdpX?=
 =?us-ascii?Q?I7UgH/EQRcGxfWS2aqFEP60JbUAPS578YkmljFyv2auATRlC/iuU3x8b/MUZ?=
 =?us-ascii?Q?B9VuASPYr6UwIPBvZWWTwIFeK2iQk7ZoOJ3jMDKEUZLJq3Z6SVUx7jSZL7bc?=
 =?us-ascii?Q?35CcGNIIAZ0mO4eKtCrjaIEWY8iO0uAu6OK6sd1XZ7ZQSy+ltRPtUyJ06PE/?=
 =?us-ascii?Q?zbIU9YbvVQyMEqbjjsweZ37elJJuEYc/4gfx0wj6wfSsAk4kjL8QnhXXahyH?=
 =?us-ascii?Q?FWj82ctUoVrh9xRkYVwg2+DbHjUDGJBdO1TadkCQxC8g/fERtSSd8uuVIUNc?=
 =?us-ascii?Q?P0uMD2g/DMdrhbcbgtlc/ZaufgcZ3Kyp5r1QtqHGSszTUF22cMSF3p4Qgd2P?=
 =?us-ascii?Q?Dwclg4KQIA+529ZrIJ39dDEZpZms2myA6O98Qc+NtkMMFNhyQwiCnjtut6vK?=
 =?us-ascii?Q?jo1XDJw+Ci9sAbkSTPfhXcRbHtuu/WOKYu8raDpu0oyeiG2sjUie216FPiHO?=
 =?us-ascii?Q?Zo/LVIIdG+CuJh1qs0hiDJQEN0QITQCtT6JMtGmXBhjaUZSTuer/QCVb5qTx?=
 =?us-ascii?Q?ghD98HEiP0EYxC4KD6f0erbpb3EvCcrm56vfJXdjmXqa9JTtGXvKVmDWBeIb?=
 =?us-ascii?Q?rZhWIAIeyT60vVPZO7AjGbFp9oqJs0xexhKHypFr8cgTXHbp1Wuc4/IaUYmN?=
 =?us-ascii?Q?tm9LcRoreeJrI09zw8qkqHkATfb7uKOpEIK2V940PMzv+3H+lcILQnFgsntd?=
 =?us-ascii?Q?u007MdEsobccYo+g2yO2/hrt/Q169IqR2fl+O6Hue3VWVuWfkCuMPGkOOJPm?=
 =?us-ascii?Q?4QO+Ctcgzu8rW9sbAxK+CXa8y18HBOu1UhjtEg8+wY4mhcaoLjYwN4bnMZKK?=
 =?us-ascii?Q?NPUKgcDTku60pSL/7F89A7qnupiYVrU3P6YevU/Pxx32qhWSl+/Tu3s6DGV6?=
 =?us-ascii?Q?Ci7tGvBaDZxRftqY2dth9T58hUhAZdtd3TCDw2xY3yb266YyS+bZULPh1uuI?=
 =?us-ascii?Q?I0SZQDBinFwdVghtJXFUEyP9fxMcNPyA9sjICeEP2G/AML3ZNknRBtLzYC8g?=
 =?us-ascii?Q?4rGXQJwFJZpehXlGNywDKVKcWSn3Z82JFh8BUisMzcCDPA7fqXW2E4DKoPj5?=
 =?us-ascii?Q?z0jSPk1MvkS/bFDqjJmscpWACgA1ANOXvsRtibE2N0Vbb0PoU2QRC2jeAbYT?=
 =?us-ascii?Q?f/cF6EIk9BM/zh218dm8R9YsXnpeLY5uH3LR/rdobL0KxSFZWTv8Y/TW89dX?=
 =?us-ascii?Q?hRcQE9RqpLUd6nnTLZTTiAziYm2Nw/cYhk4D2qRFIx3GXVe/tR93KQ3ZoDKW?=
 =?us-ascii?Q?To3cYLUU3ouK4mHlYvrAW/pCdgJA1iNsUkkllDXhIIV4mex6yXDsF1+NU/ZI?=
 =?us-ascii?Q?moypvO8QdqshM9o+lyRhO3UKGSSSQc35MiCO/k8gPzsmJncsrRxycKwmX2rr?=
 =?us-ascii?Q?8LCPz3jIzhsjVwOjL1Trd8EqMbtNIbGb/0YgutdxFDyDVQ5sGiX/PHhUeCBw?=
 =?us-ascii?Q?vwZnfJcDrfcugQ06sHeJTNpwWSDwUau8Uz28bisCIjsPcipgZiw9qmt5Qdq+?=
X-MS-Exchange-AntiSpam-MessageData-1: l661XLYcOkXSNQ==
X-Exchange-RoutingPolicyChecked:
	KgxXmfb6V9Xf0etpZRF1DZ8msZWoMOrIiQTvUGxJA74f6IxAhGpPmvGCsoKx+xS3GJTKmRShKIq+eLqt5H22hSFnb9GJ4oOseq0OphlkusQT5PwLHXktQ8vO3AOzb601QbfcXvhq5vK14apURL9Acwgnt+zA33Pnflw7F5dOhs3UWZnBvMisJlQRJoltDWguuMzjlM9Pf4ghwapSrNgqBuv6fqFvcM5Pm0ijZNWwLQE4z1VTHLlhCq7eSD6omQBBATNxzet3gVrtr64oRsa2noHyDqiPriWeNCyN1RVRkx8cr79PIQEsnR8irAfJYD0KZOls2LBFb14Bk/4+mU83ew==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	KkzBOLXLTCSf9JrCZpdUdiBoZZksLVucGmGAPd9FJfzUMOjPt4OrU94jWuENjQO7KHI/fSB6kpbCM8al3rGP+I8IKwCSVCN3H6qkZ3gVl4MsttLS6zoXb3DzYTayTP/7MVFLga4WzHu+/uEac+Eo+L86tStmgRMGtgc7Z4OXLqUVmVRyPVVCjziv6wjk1NFtb5P8R+5qaS6tg5clQPZo8260cVng04r+oStGpMo9Ebyh4XO82560wImC7G0qBDD95263nP50vhFX2SLM7ggRcPoXUGX7FuokyY26/RKlFh1pPLDXjjyXIkgOnGBED+Dt/P8dYsNSvJ2uwc97yXZDtsS7CfCHOAwcEI0X+0y7y3S4ucXojOuoD6BiPRxzbl8n4oB3ZcX2/4d6+HeQVk4TM75dUwB3eFMpMJHL3TeWI0rvA7AoG8hvQC2ntRKeQFtvsGvUQgbPxLBydgfXALtl7qQUfYtZshcljobYUBgMZ8oYrZj60DofIwcG1orlHlZwWq7KDLbcEmYMFzO5bafIe/yaZrOb4ezMg+uYUuBgXpGpeAVpQ5Xyf4LqL1H7MA+J6Ljgechxcxzx3PAsiCywK/shrHQt8n8jW5M6SOjA8A52ivvPufUGh8FkWo2vZRkzhnHhC+ndPFWPuV9NMzTr+g==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c2d6be5-9e1f-4474-57b6-08df5abe5f26
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:16:19.8137
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q7EW88fwhhZpOSTHxHAiWwuXZaDNl4laY6MleSCu3/GCp4HlIMU/AApArnwMWyDGcQU8ooEmz8kWaoLfalnorg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFCAE8B30AB
X-BESS-ID: 1797347782-110566-4186-5666-1
X-BESS-VER: 2019.1_20261210.1710
X-BESS-Apparent-Source-IP: 52.101.52.111
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVkYmBqZAVgZQMNnSIinV3NQ82T
	TR0DDJwMIy0cTSPC0p1SwtzSQlydJMqTYWADyvBIFBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278316 [from 
	cloudscan17-196.us-east-2b.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

A PKEY child receives on the parent's channels. mlx5i_complete_rx_cqe()
accounts child packets in the child's channel_stats[], indexed by the
parent's rq->ix. Those entries are allocated by mlx5e_open_channels(), but
mlx5i_pkey_open() adds the underlay QPN steering rule before calling it, so
the parent's NAPI can hit a NULL channel_stats[] on the child.

Hit in production with MOFED 24.10:

 crash> bt -s
 PID: 0  CPU: 42   COMMAND: "swapper/42"
 ...
  #7 page_fault+30
     [exception RIP: mlx5i_handle_rx_cqe+308]
  #8 mlx5e_poll_rx_cq+154  [mlx5_core]
  #9 mlx5e_napi_poll+240  [mlx5_core]
 #10 __napi_poll+45
 #11 net_rx_action+594
 #12 __softirqentry_text_start+220
 #13 irq_exit_rcu+198
 #14 irq_exit+10
 #15 do_IRQ+127

 crash> bt -s 4970
 PID: 4970 CPU: 49   COMMAND: "ip"
 ...
  #3 wait_for_completion_timeout+141
  #4 cmd_exec+2460  [mlx5_core]
  #5 mlx5_cmd_do+30  [mlx5_core]
  #6 mlx5_cmd_exec+23  [mlx5_core]
  #7 mlx5_core_modify_cq+99  [mlx5_core]
  #8 mlx5_core_modify_cq_moderation+107  [mlx5_core]
  #9 mlx5e_open_cq+249  [mlx5_core]
 #10 mlx5e_open_channels+1437  [mlx5_core]
 #11 mlx5i_pkey_open+157  [mlx5_core]
 #12 ipoib_ib_dev_open+102  [ib_ipoib]
 #13 ipoib_open+61  [ib_ipoib]
 #14 __dev_open+209
 #15 __dev_change_flags+437
 #16 dev_change_flags+33
 #17 do_setlink+2008
 #18 __rtnl_newlink+1285
 #19 rtnl_newlink+67
 #20 rtnetlink_rcv_msg+693
 #21 netlink_rcv_skb+84
 #22 netlink_unicast+410
 #23 netlink_sendmsg+516

Patch 1 adds the child underlay QPN rule only once the channels are
open and activated.

Patches 2 and 3 fix two related overflows of the child's channel_stats[]
found while auditing this path:

- Patch 2: the child/parent rx queue check used num_rx_queues instead of
  real_num_rx_queues, so a child opening fewer channels could pass it.
- Patch 3: the child opened min(MLX5E_MAX_NUM_CHANNELS / 2, max_nch)
  channels, fewer than a parent raised with ethtool -L on hosts with more
  than 128 CPUs. Not reproduced: on ConnectX-6, PF_NUM_PF_MSIX defaults to
  63 and cannot exceed 127.

Etienne AUJAMES (3):
  net/mlx5e: IPoIB, add the PKEY child underlay QPN rule after opening
    channels
  net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child
  net/mlx5e: IPoIB, open PKEY child with max_nch channels

 .../mellanox/mlx5/core/ipoib/ipoib_vlan.c     | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

-- 
2.56.1

