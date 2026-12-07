Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656176;
	b=TxgGu1Ki1EipxGSjXHLHUg8hI56vAN0sVd1snfdsa9eByC+6vcpc9Xtv4bwVXF55C8jq
	 l51dz5MbR4Pjf23nI7i6ln5JW17W1m/D1kmLFmYZok/su+qbx+fsQ1GGjRp5ufMvSQkjY
	 +CSjfSE1jIauAmWDvvKUTNmSzvP0zxoItYYtHdOZ90vPNSJU7XOJGFy74RLKAQMMua+xp
	 mDiTqiEaWpYD8LXveZYpvKCpZ/9A/8ijeDNAUtIHySg9b9SKpjhcKjo6OW8/G/4lafEne
	 nEQOtJlW/VIGSTKYXIF8+02pAZzXQqYEN4+cCKFw23DDX/jDivpcBdonytLdyaD7tOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656176;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=qajBYOhjI+fl83gre9wRkCviXJBXT6/x+ljQZIHBMBc=;
	b=SYA4nvNHRftpn0VUrfgWTDmGpbVUCA+XwoXk99HHj0RaCVxfToZ+zS5rxN3eMDXqgdYo
	 BKrl7Xt2wMjyR8KOyuU6j3wsRxOLxzz1fMa6toGhkIpjv2IUFB3qEsO+cprTqRwa8wUE1
	 Hqslolxdq5DMdT+PGxqiMczLVSLwd40WXk++e8rP/bS9xKjdW49KGdBDUBoraJMiLBmN9
	 7fxpqY2ZsiovBTemMolxm3xCkA53KVHlq6KPg3pjHvzAOwfV5BBhKKuIAIGj/jlMlynqO
	 q9kRoZHIsphkeGJIA0V55ohbST1JUQa/JD0C9y680mmnxMKuEm0w1bGY0812I8MUyhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=LuQWTqXQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
Received: from outbound-ip191a.ess.barracuda.com (outbound-ip191a.ess.barracuda.com [209.222.82.58])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E792E606A6A8;
	Mon,  7 Dec 2026 15:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E792E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=LuQWTqXQ
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022131.outbound.protection.outlook.com [52.101.43.131]) by mx-outbound-ea9-161.us-east-2a.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Mon, 07 Dec 2026 15:09:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QwLQd16E2/G+UnC2iN3jqvxI3Y/k6elYk2taO1/n0iia0PECvosnJtuxm4x9MFafRZO3aK7Ygv1mjHVFK+t0i0WCf6aMjdAbPOAWPP+ubm2nG3CtyW+ZibUHoJ90iTEYChYmHaYwoJFTroLn+XvvN48wwcS+77hyJOfU+r1cb8yPwAJzYU2wB0E4TKq8oaOIV/br+PwbyucPLpjyDMqJHkojg97ujwte6nnqzZ+6uSsMrwbW0X7IemHYvUC4zfU5cvVQp+LG7g0SW74+aQHJYTx89Et7zyn6+eVLvJDB9ZZddeO+EJEP2sDwLDCt60LGOPvWa8r48oe3o6qLkNjL7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qajBYOhjI+fl83gre9wRkCviXJBXT6/x+ljQZIHBMBc=;
 b=mLEtxZbm+ikvEInQZj0Lpggo39IjF1JJyGqWhMqNYqqP34HR1m/xIxSwd7RU70RG78qLu0ZLe6+6UAvNhcNm9nFYIie3w6BB1HuEBQBuFi4ORXOGVlnxjjUW8vvLcdEegFLkkPwXfNs2C/jP2YmLjpUp9o2PZinTFjR/TdWrwnB8loqltYLiveubaetWQxvW+bEOt1ZrknAVvl2kkvpaoyT4MMn2aNHBG5Ww/vtrqYEhZQ/as0tCAH1Z31dCOlZUtRneblCntF1OUN2+oWqF8BTzyeK0C81Y6mMjvPOp+1v0ggYk4iqmiUIBYJ9YP5dXpm2ve9aq6l456pikOChmOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qajBYOhjI+fl83gre9wRkCviXJBXT6/x+ljQZIHBMBc=;
 b=LuQWTqXQTVQ+OWbpbO2ePD5Y/QKmgeOHr7PKYccEH6mbilX5RfnD1qmDTWMJitT3J9k0VMSucsKN8Sikx4N9G/undeffnmNDelVY/P6VMiugC1Njb/Q4+6eA48O9kDpvAdnDLvabeA2y8xbQtJLGShVqMiqPHp7NiJMWwf4rGpw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by PH5PR19MB997198.namprd19.prod.outlook.com (2603:10b6:510:34d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:08:59 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:08:59 +0000
Date: Mon, 7 Dec 2026 16:08:44 +0100
From: Etienne AUJAMES <eaujames@ddn.com>
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: Tariq Toukan <tariqt@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
	Feng Liu <feliu@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	COURRIER Guillaume <guillaume.courrier@cea.fr>,
	Jean-Francois LASSIGNARDIE <jean-francois.lassignardie@bull.com>
Subject: Re: [PATCH] net/mlx5e: preallocate child PKEY channel_stats at init
Message-ID: <axbL_EEqmyLF4swO@eaujamesFR0130>
References: <axEqaGn--mwLclsc@eaujamesFR0130>
 <8a4034fb-64f1-4693-b73f-c3c0eb1331db@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a4034fb-64f1-4693-b73f-c3c0eb1331db@nvidia.com>
X-ClientProxiedBy: PAZP264CA0208.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:237::21) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR19MB5570:EE_|PH5PR19MB997198:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d88c7e1-9d6f-4b5b-c0a0-08df54740514
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|10070799003|366016|23010399003|7416014|1800799024|376014|11063799006|4143699003|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	Jogqeo3jFqoNhPisYyrf9CNrhrVC4moQSDQE4tNgsPdr5wHl+rx2CgHaFqm8LNXrSkwZDUhp4OX2OkKPpizsMAoC6vusGmVOp0Tgh42z6RjRH+yx1ITKi/o1A6AHIcarOlBwD0nJGTi5X3/AdEWztyFuvBvy33R66h2TFmFydMeq4aB0MzE0IsD1iAv0TXofbqnKFX19Y77Q40cOn27ZFW2dYpGGcme041QYOfoYtf3LJ4gPbrbgNsOr2GRf//2sfEINTA988pPChm46Rhd7IYJtOMZhnXxAZL+ETHSFkT8Q8FMn2yrFP5XnkF+l4EzyBAkFNg6jmq9ee5rd9W8c/OSduSirW0C5rGHWl9+U1/mdxT29JYaMErp1BYbQxRi/fFWvSNZHA4mJuhCzGCUae9TwwwSkRG6AvV8yyAhuUoYb0nadPnboDNigjmFwnSJs6wdfYF1IWQ5C6Xy+1HD+jM6Tru+i1ZnXQW1N96j4EeRaaagTON8k7ZNSx3xo6nu2Rw3xJSiJ59+ol/QRy+8fDRimIZEj5yk36NpZY4Y9cDx60v3nFrh8lU3njStlmveUZbgrCey7lgX0Q7lpak2Ng9ZxrNZKYly0J2fC9+YdgNkxgQZIae32AxXeiuBm+8ODM5x/yent1pykyJDd7LxrGihuUHN2ntNWgnf4D5b0NUc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(10070799003)(366016)(23010399003)(7416014)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?u2NUMLrYtciKnm0IOuwFU4JTNIctDJHgam3KLDp+I17zUjxA9IUNAzDfjcWP?=
 =?us-ascii?Q?PB9X7iTBP6tTFzqdJ4xjN57BKbMVf/5NaRamyeSYGvYRL6Z6mSGAN2PUoP8y?=
 =?us-ascii?Q?EenDlLIzV1WtfKWAYx0aE/yycGie2brEgtM7CN9V8YVNFPmyiahyyV2mB1kV?=
 =?us-ascii?Q?T4gcSHhTtLuij3Wi6BApM8fsH3J67KP2z+MHs876g6Xiqy6Wb93wYXPzwffs?=
 =?us-ascii?Q?Fq+nM1W9s4gUOa/X3dhvKmbWyVJoUka0c9GMuxUTy/Feltat0clOv6k1YwTl?=
 =?us-ascii?Q?zp9sKhuHiaewnPuNfgBQYXBeMNMtu0hcfc+goBQ0WD/ZotjBw/YKlAbm9bhB?=
 =?us-ascii?Q?LEuU9S1WdkGEFMd4hbxS5Q49sbQipcjF7YT4Z3Ot4Yox0ptDf9xL5GT7ta20?=
 =?us-ascii?Q?wTHDcyMiTDqpNBtcpDx1ag+Mn8wQ0AKi8j+VvdLvSnNs2r6ldFe2enTExoSH?=
 =?us-ascii?Q?Xh+9eKHoTsXWuE4bk7AtrS3olwl7ekc/csuUDC5p7ahyu7vLuNiI2kLsTIzQ?=
 =?us-ascii?Q?xpijLO1eI0pPTbrCdirny0GKswoz8gsaOtwDpmrSqjAobXEfzTZkJAa+rSEk?=
 =?us-ascii?Q?LHmh341uHNJchVRNhq1LUSMWnML+0Jtjk8e3DHHDeZjBvHgrkj8ZCgo4Rp+X?=
 =?us-ascii?Q?izPWx3pUOd8hL+tlcCmo/kNaAxkhRvkvZiCXNMMYQPyBAqm4+Z/AbVvSSh28?=
 =?us-ascii?Q?LH+6AOyPh3dmM+hmcyQWH65UQUNrI7ikfy4fFslufJRcaJYZYJkS6dTF7ieE?=
 =?us-ascii?Q?ymq4OisyPIhqCC5T4Ma7o5Y5IFRXE9+KgnoB9bS6UkkdqWsDI49zbV28AljD?=
 =?us-ascii?Q?sT//VyHAEeCnh07p4qEG1TcpVJ+z98VVfg2wJE35nn0rf8lQfV+ll1a3Hsj6?=
 =?us-ascii?Q?8i2hSz5JfRlev+HizkawpMiRUM98WK/zWLXEjt81NJcFgIYXD3n6Rj1IhWH8?=
 =?us-ascii?Q?kzsdWiGVeDXKkO9ogtvL217xo25L7gJDqX5WtNYwQCLJCm0FNpzS9TAbwW2M?=
 =?us-ascii?Q?3rYAfKyZgkMsCCtlIUeHrKEAcko8WlJgjegNG7GfCxR8U1IMCV3U1+MU50SR?=
 =?us-ascii?Q?21m7732mqgNVz13LZ00ClZhS58/ai6n9Qw7gLCB4pCdnyzO+mjKz+GeRVmix?=
 =?us-ascii?Q?MzQ3iTum5gyn038UCX6bfT2HI2witA6wDscXB0jm9niTviV9H+ulA1+hSlS6?=
 =?us-ascii?Q?jO2ryVlGB+rbb+m3BrJEPIo6QOKaRXvgwfH51Icr7bQS6Zy1lwVNzAdR5XNg?=
 =?us-ascii?Q?AG7mzw5CUOgt14K0xXLB78yQc+H3vxHptTcPC7Bj/KgYBTLG5hzE3oTLjfTc?=
 =?us-ascii?Q?kxfO8PAa5i5pOc7vtYeXU2rteLUtXRFClGOwTInHmjv1ZG2w3LOmnfVaDN7L?=
 =?us-ascii?Q?E2ppfpzDWSue/W+0ZsSynn4UVnllfQ7eaS1zrK5U/L3SzGKWF5pMvnWmW/ax?=
 =?us-ascii?Q?RUl52n+LpX1uC/e/yJ185QNfPnNiAJEB0rVs3j6ZvEKEilXHAis8YUc4hab1?=
 =?us-ascii?Q?rFKLxqcXcEI9whpQeMCONKVkys47Xu8dCH/gHxchbZRxc340/VE0jSqos8SA?=
 =?us-ascii?Q?QuhPQpDnohSyj+huaNIg6OFKKsiMEGRZ/R+BVjCy7NjRGcT9vaW6RNSh2Ckr?=
 =?us-ascii?Q?5BdQvREkWH3amfg3z41+XwvTdVarDMR93wWGvB49X1hs1qBsDEvW576nKPPE?=
 =?us-ascii?Q?5ncv4rznBfCmf4cH+I2sZx3U8Aa8b6P/Ev4OL2GHYgdWRgMdcZulRRH+7Dem?=
 =?us-ascii?Q?UfrfLluEpTcWzJ/7cRa/QXjHQD9NZiuk5aCsZrvlEtrU4RPlx17gBciHoBtZ?=
X-MS-Exchange-AntiSpam-MessageData-1: zEBgY7QvCrsUGg==
X-Exchange-RoutingPolicyChecked:
	hrWwhg91OQaUwAQHhBc2KKCkRDCy80uSUzOocppE0LhDYpQqZ6+8rZjw/41gKSokZ6MuiiY8Wkp5QVZ7EISx3mykyVcascS4tVDn17zaE72UJSB5FWMI48pxeZRkNxh8QpsnxxRaAxwdtAB5hfDdp+fgI//9wLLVMAM8QBL+SEx+iLDRcCWYFHcXuiqFQeXAHAD9K+SznYj6qlA8Vij+BZY/aZgjrdzr9AVGM2cKA1ZcmVFYfpgK/pJmWHrhohqjIPKUJmZev1WDxCR2hlTHicg3UPfFnFjcHdQZqFu4vTnfEgtNw6u4/UaDxts5dU0zoZO2+IEnMLAfTESin8H6nQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ptP8OOgwX/6UpAr9DlmECFO8PX78GufNE+KaiqeJQmbQzbzz6L8oI++6Kazss8F6c/3EWyIywGj9u+tilVjbc+vTNk+0imix9A9DaZ2w3BgT03zWk1GpF2x0uUHzu83GoG/YvV/iJcLSxxj/KMPIc4hjRKFWVSpLniZF6FVYCiAdHfK7JPXg6iN/uVDUBSvWKZjzy52PDfbEmYRyUc4U1dMLaa/Noj5wym+zYTcFRfYLwMlGg9jxXGQDxHI+FSXpMQjz2LHuID4b0DDUM5DSXyIRbhdU4Ljx1YxULHQSa1bP0N/71IaChyW4KqYf29K3Gp53KHpMY2uNd8AzYtXyaVzVvjlcxBlUjIRO+biWLk9ceZRMd3c9LtpB9ezg55oeUvBtauCWSJNqWr5/DGP3KTNglF/p4XWoPJoIB2MN9B+yfVU3OyNQjRHsgzHYb+1eEoFvw1YNRON4CjL7Y91YVmS4vLDRm7Iu8FhJ0sO8l5K3YG6tEkAkRuOiBnB/jglTiueyUx2+k2/I9tI+0OYW29Pr2tTv6+dqIqATolPEwfLXgXqrPun0KSTeTpR567x0UVMZmqB2CjajWoj6GE0EdkYY9KVQ9vsOJ6MYdlD9iOTEYP/ItgESJ7s2OwyCbqP8i5hjlmc6WQ9x/kVmsHvj/A==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d88c7e1-9d6f-4b5b-c0a0-08df54740514
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:08:59.2027
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kQZrtcLVTBzF43QP4oRnuLIH9DMvN2yqQZZzNaGTZGPVMXT08DFjBQ4Nrt3A8krx25aPAbHPXJJAUXwkxM9LXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH5PR19MB997198
X-BESS-ID: 1796656141-102465-10415-12595-1
X-BESS-VER: 2019.3_20261130.1700
X-BESS-Apparent-Source-IP: 52.101.43.131
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKViamRgZAVgZQ0MLAJNHIPNHMwN
	TA3MIixSDVxDw1xSgtMc3U1CLJIs1MqTYWADs21DlBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278125 [from 
	cloudscan22-39.us-east-2b.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

Thanks for your reply.

On 03/12/26, Dragos Tatulea wrote:
> This is the type of code that I was trying to avoid. Can you explain why
> my suggestion doesn't work:
> 
> >>> b) The thing with the resizing of the parent channels. Can be fixed
> >>> by allocating the max number of channels for the pkey netdev. AFAIU,
> >>> `priv->channels.params.num_channels = priv->max_nch` in
> >>> mlx5i_pkey_init() should do the trick.

Setting `priv->channels.params.num_channels = priv->max_nch` in
mlx5i_pkey_init() is not sufficient: the issue is that the child's
max_nch itself can be lower than the parent's num_channels.

The child's max_nch is computed by mlx5e_calc_max_nch() in
mlx5e_priv_init(), and channel_stats[] is allocated with max_nch
entries. mlx5e_calc_max_nch() is bounded by the child's num_rx_queues
and num_tx_queues, which come from netlink: either the user's
IFLA_NUM_{TX,RX}_QUEUES, or the ipoib default from
ipoib_get_max_num_queues(), min(num_possible_cpus(), 128) for both.

So the child's max_nch can end up below the parent's num_channels, and
the parent's rq->ix can then index past the end of the child's
channel_stats[].

That is why I replaced the num_rx_queues check in mlx5i_pkey_dev_init()
with a stricter one:

-       if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
+       parent_priv = mlx5i_epriv(parent_dev);
+       nch = parent_priv->channels.params.num_channels;
+       if (priv->max_nch < nch) {

The parent's num_channels cannot change after mlx5i_parent_get():
mlx5i_set_channels() refuses while num_sub_interfaces > 0, and both run
under rtnl. So this check covers all cases. However, as the sashiko
review pointed out, the read should be done under the parent's
state_lock, to serialize it with mlx5i_set_coalesce(), which runs
without rtnl and can rewrite the whole params struct.

To avoid rejecting such a child, it could inherit the parent's queue
counts at allocation time. The queue counts are set by
rtnl_create_link()/alloc_netdev_mqs(), but they can be overridden with
an rtnl_link_ops::alloc callback. I experimented with something like
this:

+static struct net_device *ipoib_alloc_child(struct nlattr *tb[],
+                                           const char *ifname,
+                                           unsigned char name_assign_type,
+                                           unsigned int num_tx_queues,
+                                           unsigned int num_rx_queues)
+{
+       struct net *net = current->nsproxy->net_ns;
+       struct net *link_net = NULL;
+       struct net_device *pdev;
+
+       if (!tb[IFLA_LINK])
+               goto alloc;
+
+       if (!tb[IFLA_LINK_NETNSID]) {
+               link_net = net;
+       } else if (!tb[IFLA_NET_NS_PID] && !tb[IFLA_NET_NS_FD] &&
+                  !tb[IFLA_TARGET_NETNSID]) {
+               /* The target netns is the socket's one */
+               link_net = get_net_ns_by_id(net,
+                                           nla_get_s32(tb[IFLA_LINK_NETNSID]));
+       }
+
+       if (link_net) {
+               rcu_read_lock();
+               pdev = dev_get_by_index_rcu(link_net,
+                                           nla_get_u32(tb[IFLA_LINK]));
+               if (pdev && pdev->type == ARPHRD_INFINIBAND) {
+                       num_tx_queues = max(num_tx_queues,
+                                           pdev->real_num_tx_queues);
+                       num_rx_queues = max(num_rx_queues,
+                                           pdev->real_num_rx_queues);
+               }
+               rcu_read_unlock();
+
[...]

However, ->alloc() does not get the netlink socket, so this looks up the
parent in the current task's netns rather than the socket's, which does
not cover every case.

Regarding point b), your fix would handle different num_channels set
on the child and the parent, which is not covered by the current
patch. I agree with that: the child should inherit the parent's
num_channels, in mlx5i_pkey_dev_init() where the parent is known.

> a) Packets shouldn't be steered to the parent RQ before the pkey netdev
> channel stats are allocated. Fix by moving the flow steering setup
> (mlx5_fs_add_rx_underlay_qpn()) after the channel open in
> mlx5i_pkey_open().

I was not sure about hardware dependencies of this reordering (the order
has not changed since af98cebcb3e6), so I preferred preallocation, as
before fa691d0c9c08. I will test your idea.

Did I miss something? Do you see a better way to handle this?

Thanks,

Etienne
