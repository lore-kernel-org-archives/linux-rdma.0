Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019046;
	b=SgqCKA98YQHQXdg/NytrnT47AN8ajt30OiFrng9pyayuu2WwPORPsfFcjskUzAPz29yM
	 6QXU9LmGEuqF1TFMNbBHNBZfmNQUTL8U/xZnB2Atdb3VPHuJJF8NYJOYfnHjLjxUwWEXW
	 tjT8rxwkIlrIK2o2tQpIgefL7GLU5ic2aoAcgU/G8acsK+uzFE4K9zr0qjriucjOAWvwH
	 udlWOwUK9BarUtmQCdGm+DI8J76LIlj4GS2f1VKO1XzjCeWnvGBR9t3FdDEIuzC8hKeK9
	 FGe+Sw4MffwzS/VKsy+Le33/LXxfDwThepyUiPp9adiK5f2nbIxLXOewQSXUZZ25s4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:Content-Type:Content-Disposition:In-Reply-To:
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
	bh=nxGgX3kWP3bPnprpDdZefBWPel4McoXk8RKnCgaYdxo=;
	b=cPwNQozC7QukGIKx/S+RBR5pp9YrYU2VfNQMlrw7Va+RKItoOH/MAeXcaBOIAz3fXQ6G
	 ni+kiYanO7NicEsJx7xQUozWglMX6Um6R808QGVUE3idLqDfErdtc6/QmUuoXz7RvW3TT
	 cvoeTJChEskaHlTCECnp25h/5Ww0Dk8/DQ6bKUFbyS9Ln8Xaj/4DwqvzZfYPcoESi3SpU
	 yUQ+hMoa75eJf/jcZCGFpi5Fp4EAmVWnWjkRnRqaBL3o4zyvOGlPIrXCX/7aloVAOnAba
	 jaaNps5yUOGpd0cpnQJvzS3kQBT70UnTtqGVPdmF8Io+qqdUK9QoyESvDEnCM9hQV6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=vWNR9LxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.36
Received: from outbound-ip168a.ess.barracuda.com (outbound-ip168a.ess.barracuda.com [209.222.82.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A894D606A31A;
	Fri, 11 Dec 2026 19:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A894D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=vWNR9LxJ
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020102.outbound.protection.outlook.com [52.101.56.102]) by mx-outbound43-96.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Fri, 11 Dec 2026 19:56:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H9tiuEDSgwOwu0uQFErMXoSiPd1awkGlmELL0SrUFFUg/jHL7UKN8KnITB/DURqXBXU2Pd+4q5fcjFXeUqYJtUDk6YZEuaOOCqZuNKsaSJJ0SlHxj9lyMfeXoFDJx7ymwXf2FNEmrp2jjkxwS8lyfyh6TUqXHHeQQSDLfPtmGhigON+cy0Q0iu66Vxd37/HfB4C+Zms8CEln7W51cgU57huMJ4Q9y3JlTs4vzrtL2Wq9W7sk2gDuqCm9jLdIiadc/SH3zVaukLiaQ5y7yRfQttuKqINBHxNU3t0/MaVMb2a+1ykWqUqIemQ74exxlbhBvBxxyDUzHNzLicdih5Ap2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxGgX3kWP3bPnprpDdZefBWPel4McoXk8RKnCgaYdxo=;
 b=H05LDV7Gd96ZpwzLZ/lrzydRKKiqvR1/Wr1AKSPnIE4xvOBI5ap+DHRwzpMsgJU2ZYjDuMR04Q90D/svC1V7Q6YoeieYfD+sSKPLBTjHqIKns2rvZ/ub0ffro1waM0/X1v2FCJa3gOdZjk6ZaYynrYeun2Qqs/cWh0WwgkKljwyq+hLtXq1eqdsQ6RRH+acA8ca9ubrTZm1jjeY8eUa28wfhGRe8G+LDFIjn6oPwX7xaM0gcvASi2Pwftua+FIB6+J8wNVwLcp7XIWsMBGNOM6NvwnGWmlQFGJZh3It5DGwy5a4UDfcNs7RcxNDq/6Fgds0Qin6wFvR7Zec1CqejvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxGgX3kWP3bPnprpDdZefBWPel4McoXk8RKnCgaYdxo=;
 b=vWNR9LxJRLpSVyUeClsYR7LHd9Bzx1RAxe9H0bvz8Jk2A0I9NxYW+7Dqice4A0i5Ea/LnmztzSTyM9uy2mq68KVPluJbft+SlS4NARCUb/lVYVgHiqcxWQi1kfwYgfZCSZ1d0hhfhgEj0+D+1Ry5L59VSGUZRS90QuUhB0HxQV8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by BLAPR19MB4433.namprd19.prod.outlook.com (2603:10b6:208:29f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 19:56:56 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:56:56 +0000
Date: Fri, 11 Dec 2026 20:56:49 +0100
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
Subject: [PATCH net 1/3] net/mlx5e: IPoIB, add the PKEY child underlay QPN
 rule after opening channels
Message-ID: <axxVgU1P0CoosPAr@eaujamesFR0130>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awcn1-LpcFgzRKgq@eaujamesFR0130>
X-ClientProxiedBy: PA7P264CA0093.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:348::13) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 66e1c890-8eb4-4376-fee2-08df57c0e866
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|10070799003|366016|19092799006|376014|23010399003|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|56012099006|261021121427099003|261028144727099003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	WtMwt4nbLdxOfRU28h6OwQMuVCeWyiDPrU0+1XtxWcgmyd2AVZfsC7bFASntRez5XU9aND3lmGPeH91ZM1687K9hL+47YBrLhwT0tfeicYJ8Wsoh1C6RRp/Tvz6EqswQ9AnMdoSTyi8B596aspkuxP7gukPCrTueS2P27+fTP0s8h2mly2GeGCYQRkrx5KzP9OiePDvInJSsMA4RxBJciO3rplAHRkdQgliZTA5YmumPLcARd22N6LV+uueyMbUuj0rrjANYu0i1bNwVJZI0TNNJEq7wNZn6red0Ahwfw+jNn25X5CpZQoLt6yYawbZjy/j1nYLyFwEMHQ78eZMblKSwm6giyhoxxjCPZdTyXPT3BHxRdyu03bU4JydPV4I56hAr2gXehdnWRkEvsxcSk0NGLW2hh7oXBInu8qpG5uRFIkxS/Jwc2qNy9XEOQ2DswfRUiqk5j1sFhMC7LR+SrsMezdNnWCs8iJvdm/20UoV5z/YebseJhN7HDNWKPBClnrz4NpDDmq2nLBL4zsjv71CykHaNmnDkJhZWLjXyqbtGWjpUM0SIpE/P/zoeA8mimj+utMD67B6pk07GdPImMFx41iYX1wwTJsN+5oNpYoQPfa/pr+gf2KdGU3oyFL+Uh3UXb4LSKT61kbmqCMUZr1mKb647J7i3b+rc5jmXU3s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(10070799003)(366016)(19092799006)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(56012099006)(261021121427099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?heQYkBu4rNdLsP64n+j2VMmorQpaCEiw9XrBiZrJpGhBDuWmtyBS2eDiTBXK?=
 =?us-ascii?Q?QFWuK7ppCVCSnOIy+0nbcF71vxaPirX3RF4yschDRfrNvz2glDyFFB9rBBxa?=
 =?us-ascii?Q?VrR6TrNlzHorH6Y2hcw0PUSPp/LqvulJwbtDW1O0Bl8MOsWv4d+JWLyT7/GV?=
 =?us-ascii?Q?7xumRe7h1v/VPGIiw5jLM9Tr/DLq0sW6TqCIwLFj8rMEIgUOauHU5+B1XOsw?=
 =?us-ascii?Q?hqRxSh9UOHLEEOdoFzCcHbFAIhZmb07TwqEb/RfVHANSz4RAo1dvGJ/X9+Ao?=
 =?us-ascii?Q?NmNS3CM/gSuiPvBlETy1DOtlhI94KGpMpCut9T3IMskS9FcBL1UZv4a+kQ4Q?=
 =?us-ascii?Q?I4NDyDcjlhIe4zBOraoBNj/kNIvewrgS3adG47jymUIDtwgGYU8srxbGbsUE?=
 =?us-ascii?Q?unilbtub9PQrL1AyExL+IokLLTebo1R0ATnUUahQIQVrc0+Ijv3Izmbdaq23?=
 =?us-ascii?Q?iO0Bdpcc/XYUfQFaIOzOgvmscvctIMyEPfCoLDD8GwjZvOgONNe81us9Fq/y?=
 =?us-ascii?Q?FhAcg+BxpjLfc8OABt4nM29gk/IJWQOdry7MLmAEFy2hXRPciO5eePvR1nZ2?=
 =?us-ascii?Q?AwKhA2nyk7uRUkN5QORnI1jnr4hvbRgGDRh6ReqU/lemztFn5lcZilPcJdko?=
 =?us-ascii?Q?qeZeQyVFFI8YX6PBOTfCaYA+6WHu0V9rg9r9MlgrKBedEhMHvO7vCEBXjpa6?=
 =?us-ascii?Q?dDYCB/mHMJZ04esxuIIsvYDxWga+mJDKqxj+54z3Z8iLr+yO7fkHkdym27lL?=
 =?us-ascii?Q?3hQVvukpBaJLOHLLKeHOalQxX4TTHUbJmVDQWWaN2v4ah/QxX1+8Sb/3g48R?=
 =?us-ascii?Q?3pVIBliUQEV3nNFduoQsO9fzTrtz/FX75Ldoc3VwEdHWw2Ah1/TNjY/lGYgv?=
 =?us-ascii?Q?KzxBbDl/mSoCIemElRXCsx+URPoygjthdzyMjWLoWd+4kw6Ls5XnPLrP6d7q?=
 =?us-ascii?Q?glpNEs3RKeFJXNPbqk4DQ2fFIZV6G8HoFlsTNaiTOFau8HITozcZ81Ihq6N1?=
 =?us-ascii?Q?GYq130BP0mEO4wYRiRuW87nkN4AjkMvb3EzGKWNTz65KnQ6msIzXz8xRKa7v?=
 =?us-ascii?Q?ElvpLPADq/BEIe91jcgyCeUyFN5Pvz4BmcJs/TBqoBEnwLMbv55V52KaEmOm?=
 =?us-ascii?Q?d/a/zeppU1CfFC3l5AYB1B8MPibV4ozvMC7oN58RPfy6b4WUIIokA+Vs1Etj?=
 =?us-ascii?Q?wgJdx28/nche0ovrwMaPV79p6xGMpU4iLCjyKfRfu/LQ9NIZjK6bxorzwMj+?=
 =?us-ascii?Q?EIpSdWmnFOYMn6sN8EwkST9AEKqpZ1dU0FMHMyyugtdwCOXKL0D30DAVNgmL?=
 =?us-ascii?Q?XdX3jZXiZUe490wJ6X8G4o2bWt/9JBLQlocj49Ba1u+lEyl3P7iI0XcmB3FR?=
 =?us-ascii?Q?1Ms1LV/oveALDVNK/ClxjlQVdWj8gVX0iKFU0GnAt+COq6GLj8Z7iRZ/KMc8?=
 =?us-ascii?Q?OqDNutQML0AcXJqXA6VvNnSqAciOEKQtffNC8DKS04KXFo8gOYXp2YBp/2zr?=
 =?us-ascii?Q?3X/Wu3twpOH8C7GT8MtEplmKINbaFOLbjYx80ELohYuJQRtWLCQHP6ivRP6b?=
 =?us-ascii?Q?fPeQYYV65UWW/0gWz4bbzbldsKEpByXuF1UI/8P7VtyLqCznuEzE6Jh6Cnl+?=
 =?us-ascii?Q?28chi9bQiyvog83Uc5roHN93msiGYtyLVwZLUhluQXkvnby7pCavC4nuQuEo?=
 =?us-ascii?Q?rqS2YN5vDeFx0IDXD+FMk6NbRxxuNjOHEI87tF4tywUzOIWzLfpTDuzQ5Fm+?=
 =?us-ascii?Q?jIeZgfmnmOdVaPY9NFaeQirRSAV9kWemRcp8erliXGdsjQA8GizGmrxVesvW?=
X-MS-Exchange-AntiSpam-MessageData-1: GSl+WGrsgWvNWA==
X-Exchange-RoutingPolicyChecked:
	a+h+WzwQh9nCCR9xxTLYkIdiPmz+aK9aSP+dd34lFJpqdAfKkM1xEDxJlCEpvzDuJg6W6F4o6LvJHovn3p5J1acICIlUbpItn2tn/rGpC9uY4KhBcwf34oCDOMxF5ZxbH8NUM/MgwOGX87vk0Qq0MOU3F6y/kr20tEvM8jMex54Nc26/5OWkXxEjT+y2aBoIJbvh1kyy3nvvnctUcCMWIsb7U7lX3BaygLU0hKOr7D8C0sXooRIBUaKBE3596+EZOKrS6AORHqc+p801Hd1BevCTYJnnKiTj15wHs4aNTl/k0wF01nHIvHbQUV799NRleuErYwLGg1A9qKbuvLrbjA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	rYPq3XL6kUnciCDtOR5/xnpFDdNIjhhGufpirqOXHabLQlFgF5kkrDFxGQ4yAsT8+zHjmxpAb4wl0LNvcJuqOMZvKcYHoyNDw6IxJKrXbhPiCQX9kCnG/nGg6X5m9+m2bNrpi2frPF37EpDwwtmjRiXpqthcwh85NALSfBPQD6CfHAl7mKTG1KJqrM9K7k3TN6D/Qhuyme+9YoZ4tpNAB14tWggTykq4PRV9jDptTBN+cJjxR2PvVXmAFM7uMdrwR85jMYx7ongkMm4i6ERxd2WUEwQ1SsXNAn47VC6JciT3bySq4f5oJf+smTVQ4ADdjbc1Kq/RYmfzXJTx0cmJMUTGzDcFPWA3gieSQYqhxngBxa7lm9TWwfo5fVOVwLmC9GuG6nGLt2Nd9nv25OYXmZ17yiKE7nOxxhu3z94mOnsvUyN54vJiWZIBjI6q63Ntxr1xSJmRkxwmpTGnEjMLLIAVkQ9hTNAmehLsP7PArehsezbS2StYgMz8h/YSbXulUKuvnlcV6FpM7w5/HvuFMuLbA17WAD1sEV+8nkuc8PKKgZVINDhm0+m3Z+IosJlRbFDJAtIQD9KU9/FXuWR+6oRA9294VjS44XcJmLrKLSJdg5xGngjcMxRP9BhoIUrUSf7iQWNN7dRqJ5l1s53+QQ==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66e1c890-8eb4-4376-fee2-08df57c0e866
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:56:55.8139
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fikPPT6MJ9NfbZTDkEESUcDQfIBjqDVcSAszjHliNfBADlhceiaEk3hzYRCR8bWxowm+TwKxKYni8nuf3xTMCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR19MB4433
X-BESS-ID: 1797019018-111104-4572-7798-1
X-BESS-VER: 2019.1_20261208.2051
X-BESS-Apparent-Source-IP: 52.101.56.102
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVsYGBoZAVgZQ0MzI1MwyzSg11S
	gp2STJ0MjUwDgp1dww1cTAxCDVwsBIqTYWAFPVC3xBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278226 [from 
	cloudscan19-130.us-east-2b.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

mlx5i_complete_rx_cqe() indexes the child PKEY priv's channel_stats[]
with the parent's rq->ix. Those entries are allocated lazily by
mlx5e_open_channels(), called from mlx5i_pkey_open(). But the underlay
QPN steering rule was added before that, so the parent's NAPI could
receive packets for the child while its channel_stats[] were still NULL
and crash.

Seen in production with MOFED 24.10:

 PID: 0  CPU: 42   COMMAND: "swapper/42"
  #7 page_fault+30
     [exception RIP: mlx5i_handle_rx_cqe+308]
  #8 mlx5e_poll_rx_cq+154  [mlx5_core]
  #9 mlx5e_napi_poll+240  [mlx5_core]
 ...

 PID: 4970 CPU: 49   COMMAND: "ip"
  #4 cmd_exec+2460  [mlx5_core]
  #8 mlx5_core_modify_cq_moderation+107  [mlx5_core]
  #9 mlx5e_open_cq+249  [mlx5_core]
 #10 mlx5e_open_channels+1437  [mlx5_core]
 #11 mlx5i_pkey_open+157  [mlx5_core]
 #12 ipoib_ib_dev_open+102  [ib_ipoib]
 ...

Add the rule only once the channels are open and activated, and unwind
it accordingly on error.

Fixes: b5e23931c45a ("net/mlx5e: IPoIB, Fix child PKEY interface stats on rx path")
Signed-off-by: Etienne AUJAMES <eaujames@ddn.com>
---
 .../mellanox/mlx5/core/ipoib/ipoib_vlan.c     | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
index 5edc39247525..4a7ec23292cb 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
@@ -211,16 +211,10 @@ static int mlx5i_pkey_open(struct net_device *netdev)
 		goto err_release_lock;
 	}
 
-	err = mlx5_fs_add_rx_underlay_qpn(mdev, ipriv->qpn);
-	if (err) {
-		mlx5_core_warn(mdev, "attach child underlay qp to ft failed, %d\n", err);
-		goto err_unint_underlay_qp;
-	}
-
 	err = mlx5i_create_tis(mdev, ipriv->qpn, &ipriv->tisn);
 	if (err) {
 		mlx5_core_warn(mdev, "create child tis failed, %d\n", err);
-		goto err_remove_rx_uderlay_qp;
+		goto err_unint_underlay_qp;
 	}
 
 	err = mlx5e_open_channels(epriv, &epriv->channels);
@@ -228,20 +222,28 @@ static int mlx5i_pkey_open(struct net_device *netdev)
 		mlx5_core_warn(mdev, "opening child channels failed, %d\n", err);
 		goto err_clear_state_opened_flag;
 	}
+
 	err = epriv->profile->update_rx(epriv);
 	if (err)
 		goto err_close_channels;
+
 	mlx5e_activate_priv_channels(epriv);
+	err = mlx5_fs_add_rx_underlay_qpn(mdev, ipriv->qpn);
+	if (err) {
+		mlx5_core_warn(mdev, "attach child underlay qp to ft failed, %d\n", err);
+		goto err_deactivate_priv_channels;
+	}
+
 	mutex_unlock(&epriv->state_lock);
 
 	return 0;
 
+err_deactivate_priv_channels:
+	mlx5e_deactivate_priv_channels(epriv);
 err_close_channels:
 	mlx5e_close_channels(&epriv->channels);
 err_clear_state_opened_flag:
 	mlx5e_destroy_tis(mdev, ipriv->tisn);
-err_remove_rx_uderlay_qp:
-	mlx5_fs_remove_rx_underlay_qpn(mdev, ipriv->qpn);
 err_unint_underlay_qp:
 	mlx5i_uninit_underlay_qp(epriv);
 err_release_lock:
-- 
2.56.1

