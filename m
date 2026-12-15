Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347925;
	b=jLnanL1BgFRPd7yExZghpM2tiYT0NHTlweXdsG+/e7whAms3NP7hn4+GODF3qJ5KZjqR
	 h9/FF17nEjLAQGJTGYfiXsvnStH8zQF0D+icFy5NRIQgDfWd3nO0tQ/s51NKV3MMEqmWE
	 M69IC6/lv9h3WZjchZywY/kNKPpMYKEzO3KmC4wQAWjDvL6UQ/tGjoCIl2AP82svs6JkQ
	 JY+yS1nJFduZ11fO34tA9PxMgw0W3iw3Jk1JXNjFM0kPSQauvOZNyqcncz9P/qz/ZeqYC
	 pBvUN5c6Wt1Y153u1wMADJ9DohoLqPxWdG1THkvyEf67aWgvJnRmIRI68EHTJ8BNtZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347925;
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
	bh=h5i8nGAnfdec1+Kz3OFqSloPvsfY0atjnuTiNz5dH2Q=;
	b=SKwwmfk2dhhrrAYpNGA/5cfkIEI3bD2fr2xBvDDIWgAgw9i1PqCTJMdxQNd4Wt18G6/z
	 FDLx/mAiGwoU739QVTxZcori9MoODodJf9RdM7RN2MXRnWJ83cswTR7ne2RYjgf/usovJ
	 pIGYqnxxJ79XXg1ms1ZLoyVH2Sax9jamYyItH9t6Uoi3dIJsYE7uzl9lwW4p439WVVJsl
	 du0qaSPyGk8nkwPN+mTme4CQMbNJPgsJWxjTZ3vvNLyrgsgrbERu5Fmk4bdO17UI1q9Rs
	 c35XSAtVgA7FCaqvv69kDkho7loQF8WZbMMumgueo/iL0K7bxU2b1JOo3JjoXHYiepA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=fRNL4UwR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.124
Received: from outbound-ip191b.ess.barracuda.com (outbound-ip191b.ess.barracuda.com [209.222.82.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85DE60A5BCB;
	Tue, 15 Dec 2026 15:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85DE60A5BCB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=fRNL4UwR
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11022138.outbound.protection.outlook.com [40.107.209.138]) by mx-outbound18-80.us-east-2b.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Tue, 15 Dec 2026 15:18:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WMwfux4wtpqBG0SJSPT03zTO6TVnBkJznBda0ApgUjKoOFdu+qnz9S+5c5KiUCX2yyS09lX6qIKBKuXPW1xE3qf4tXTEu7oxScwVLWP0VxisCS2sNvakDEdUGC89mcP4BbSROZ3cQsfkbkePQeDAzRF2v1C9NDXmA8aq+lCgLaEAvbAYNsWgnNtPn0J0Enc3vnj8j9aq/jc14SJ0NOsEx2PcIJ4i7B2JQBRD3WYfDmsm08PCYbEIdEbyFMx3sx9kM4V3DlZiEhRW31qhBPMzGkOW4WpnB1Q80rYkPNE8QLOXd4WWHkK+sgwzvhZm/eypFFvY0Qg7NFUG2q95/XTsXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h5i8nGAnfdec1+Kz3OFqSloPvsfY0atjnuTiNz5dH2Q=;
 b=s6D/3c8OsCVIV3UDA/HM1Y9A3VEp/2WUHv1qVmcpBif9QnI68mbEtC0ySi79jOm8ZgC50dmqnc06wW1kiguULGlsg8ikptHfgubTklSKuic4gcz3lqVXpmwe8ZIrGscvyHP7yQHA3Bh35YybvyhfVNllZ/6HnWXagnptbOdNz1nap8ruPOX7P6JjrGUb9OfuPv2ypJo9yaznlOXsdTfxm1cLs4ONUZGFHptuqOFJO0ftWqK5DqCQQdKCaEGZU3Ap26TV1GK7tkBrOBR9erx87TnRplaRrpWjKWrw7Geelr4eMYfg+DTjsWhnbxZXX+Bvh7WS5SxOCoMcKBLjH6IfOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h5i8nGAnfdec1+Kz3OFqSloPvsfY0atjnuTiNz5dH2Q=;
 b=fRNL4UwRRBzh2t6wOodGCI7iIZkIsGO1l5RWh7ZbShdQ3n5EFAjtdA7P5OiDxAxCMktrPWN8zp8z4j4mHpmEdeNfVoMrb/SV8nV4sME2RWTF2Ggk7/sTmckBXsogcBjlEgsM1tWLt+p7eLEDyapComfq89buw0PsmhU3oTsgveo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by DS4PPFCCDA0318E.namprd19.prod.outlook.com (2603:10b6:f:fc00::a53) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 15 Dec
 2026 15:18:08 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 15:18:08 +0000
Date: Tue, 15 Dec 2026 16:18:02 +0100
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
Subject: [PATCH net RESEND 3/3] net/mlx5e: IPoIB, open PKEY child with
 max_nch channels
Message-ID: <45d661ce65c1e303b805668fbf2afe55a4b867c9.1797345886.git.eaujames@ddn.com>
References: <cover.1797345886.git.eaujames@ddn.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797345886.git.eaujames@ddn.com>
X-ClientProxiedBy: PR3P191CA0055.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:102:55::30) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR19MB5570:EE_|DS4PPFCCDA0318E:EE_
X-MS-Office365-Filtering-Correlation-Id: 89644ad8-5e47-4ce4-1879-08df5abe9fd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|10070799003|1800799024|7416014|19092799006|22082099003|261026140227099003|10067099003|56012099006|261028144727099003|261102123227099003|18002099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	IJf4Bz+q7kJg2rictMt8NBw+W+SIj+OL4vhyRhu1SpPAjgBqtDsepTOkU70v8TDNX0+LbfuXMOQYl4J5xPWHuzHn4oJDgOfAm4r2xXugSCHXf13iMFa892wYmL+TrCjJO36sICKq2iFga3w2r9JswgDsWWpRqOzasW+qKevm6HESuuBGqzpR7jtcS8uybyDIJls8skfNgZA64gWZqvP5PK+19VMW5n1Lr0Ov7vkF1yp7jSHOaA4ISjz77YTNPliTJ1IailOZZWS/hpIJHEH/mkBEk2av7Fu6QueAPEN57KgZyk73RVKMA46WDMhuCGWdn58DWEbMjTdILY9CG6A64oBIymZBxT1dYJVhMyxvagnHRc8SRa7dtJClOsMRD+/ZFMTQGAznqv5pBzbsqnVpLWEp37ob5+6lgkeGBq6cFcGnbWlm6z1c6MwhkhCcwc5kldqWFlCQ1xXgfMjbSHE2lqKZMIBNE52DVKiw8Ea1zR9YZUSqrN4FM2Agu4pyNcenoxTMPqxmUCBSf7UJck0FklS0XIwo8/gXlXFGjeP5PXzs87HxXBhLy4tCVn/7IW0wyOPEAoQEMsODhaaIlc2mTwd5+2vyRS+IhLeIFwp1VYOEaRWw+zDAAVgNyIgyOVl7UDJMHJww06NEHAf9RT5Wn2E7dHvDJF8c5ltOQtR1iGk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(10070799003)(1800799024)(7416014)(19092799006)(22082099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(18002099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Z2194gBMABxWYV3YZ1yoZDvpOGRHq2xSFg/oh8OJOEQ2r8Sg5p7PIYtcMFiE?=
 =?us-ascii?Q?izpG+LOya2RP2SEbrq083063dAPq1dxhWv/ipDJTH4e30kHFNXZCE8c85Uxe?=
 =?us-ascii?Q?MeqT++JNbFhnn6vKzC2W7KjbhntGVq0C25z6GspQbbrhX2tCT/aQwRhAEfvX?=
 =?us-ascii?Q?G5kvuvSgrg0VcbRWNtP5xoBWjfrm1yQoj6qJYll7Bn6pKcMoIFeh5RjvZbUM?=
 =?us-ascii?Q?4jwkdBoAvfkpngQI/tIserokdj9GKwSr+S1ow3NZsVcv09k+XntWhdNCKaAh?=
 =?us-ascii?Q?UY2oagy86fxtrDqxTw73z/D4+KL7fRWH7iBr5Dbyj8B4wMUsVL5OjkzvWY1T?=
 =?us-ascii?Q?hgznbrRuENdF9SpizeziYsoNYedvU4JcUk+tGmAcn0H6R2EDuIolavB49pop?=
 =?us-ascii?Q?t9kj86x+9sH7ReMVlHIFRWuhxGy+pYfD/cXoQYfypYgI30e7hqLaiRy3BuzW?=
 =?us-ascii?Q?Zw8WcavLyqO73dfX+7EnNl+UM/9FvKIDfrmIQe3vOBqe755zM5zJIcqXlaAV?=
 =?us-ascii?Q?ml8nLdKjbIq2XZ7UsqaUi8GtuKUDHIviQci7RlW65sLTCbOG+7lZSf7fs7Zj?=
 =?us-ascii?Q?nfCUOR7lWtryS/VM0EW4jxj273fxbJAJskO6A2X0Bw4n3zbDsmRQnjaSyNoU?=
 =?us-ascii?Q?8KbirGlF79EB4qbLO74a+F0wW2eLp9fqTXbAEDalnGpyc6MUhTmvhmxDSZia?=
 =?us-ascii?Q?DuOD8NETQRzbjBrd8XiMSaYJ3wUojwpyt+mS64hvWKCZb7zaoefC6xe9cEZB?=
 =?us-ascii?Q?xVKDZe1CyTTsZrWpp51gSpnerQFU04pZVCVQvd8C7EWEF5mF5vOM+bwvKRT7?=
 =?us-ascii?Q?egjd5F4Qu1vbFZ+1cFd3lKULhic2LmoFAxSe3WIGrFX9sultgdaBJREhUYqT?=
 =?us-ascii?Q?Alw6UolAxtt2WbmteCsMMMppEV9CUI6Niw1epMFxsgbm7FTr4PaNhR2jWdvT?=
 =?us-ascii?Q?IVbSFXWlB3HdsIRG+TEEIiR7JkggCDNuloHja/c5UODm/Xasung3lRWp7/Ho?=
 =?us-ascii?Q?Fx0j6kNlqMbCLGOp+3mw8u6cQXyVrbNBiGKB90jb5cKjUi2IODwmj144VWFe?=
 =?us-ascii?Q?xH3gJkTK1FWemSLWBOWbmjkFsG4ro++KZGgSdlBGwPicE0v6Vbg0iXd+GEZt?=
 =?us-ascii?Q?leNbCkZaDZ00BvE8Q9n3bnQidY7W7HbjnEptGQPF/Wkt+OoqX1OBu9cRWhxk?=
 =?us-ascii?Q?ChaP6Hpm814+Jikw8WghZjwE90cx3Z1RoNTc9KmcCkj/tBMXL7n7jOQZVmS7?=
 =?us-ascii?Q?axMMfByd0peNjvgSmbtnWyFwW65RfTQ18APuhbTZO5jSOPNuQ0kNClnUFQgZ?=
 =?us-ascii?Q?qd6+O5sjDYztW1ndh59CU7p82uPWIsw1QqLZZhlW20er2jYpEINsnsOwmYN3?=
 =?us-ascii?Q?T30pTJ1WxRPa1FrjYj+R/bM2945/GJA5EuAnGT3X7QpgPB/6YIZ/AMnifrw/?=
 =?us-ascii?Q?jH5rEzhg0mw1JoWcwgc8mN6BR+4niJGYOsbGkN3JWuHms0O7OMWF6CHU3LYT?=
 =?us-ascii?Q?U9MmC+xu2OFeiyOw54QHVBMjpHGessTd3423yXquou4iRx50+vhxZXAktWCR?=
 =?us-ascii?Q?koXZft+Yy8j6qmtU35gnPI/tlpzc3i9D2UGPQNqP45cR02mGzaLT3CxyyGNw?=
 =?us-ascii?Q?xF/I2u8Lrsfw0eZJy8CxmQhc84k0GHD8515rwk1sB0Tg5GiioChRUdX61j2Z?=
 =?us-ascii?Q?hE+3FaBPVbSSRc3CnJdxNPzLW3CfwI0ryvKasqssGMwe6ny8JMdi+hbl3Fll?=
 =?us-ascii?Q?GrL+iWzI5W96XAVsboJzIjAH4yRnMA+QNLIQ0qQjTN9n9Rotmexs6t1vW2UI?=
X-MS-Exchange-AntiSpam-MessageData-1: pN6d/RPQWSVkAQ==
X-Exchange-RoutingPolicyChecked:
	pRxPWPNHtujFH6TqeeEE5QaDG99AVLZGNG4mhbOYqH2ML18KLCUgVFs/agNi21K2KpxpB3QAyTdflTpmD3s7Y77LTqB+Vk7oyAume6Cy8SwlT1mtZcdzZnejVMe1q71s3dRPK4sp/d+Y1JG+Kyzc3OMa+/TRe/URP5piDATLVcw69JznHxZhJ9MZ4RqtpE1J8SqYKAtZgylGNGCSDT3ZXF4gGfXwVv5/DqZtUM7xtVVuJ/9Cu48y0OEQHvHDYLSUbj6zi7ktusJxh1fN45XOCbj3XoD70+rctq0EhT+djUbyquZvukQUKxhR/fmPKPfujxIiP5ibq3ew4af/SZvw1Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ZP0X05QIxc24+67yqRBYBNDRSeQVfiQQZtxjLsnz7ZHquOj6Vmd/2lOkgACF3PAk4GqJfUr2U/W6aH8mdlyLszYvixen+ro6+a7ZXRkc8kLjB8YbPMfhO/9dAWzQ06btoEwAAVf3TwJkUlw0CrJPcou0PDH4NUHbuV68uYrnKTn3GspNE84HEU6x9RoRq8SBHV4W1hefGpzEJlRUCBf3k/vAp2kyBeGGb43uLqWEaJMAJtP40ZsRZWuk+v5jyVvKEjkvQuLHLTnX2Ih9CgbL89wAydko+DqUbqG+GbtJ+Qn/mG7YxyRwcQuYc6BAe0TzUmZsYaR5PyNXM+CDJ7EBBkKclsxyeYMtMg8bLUUp3fwXXPWLC/MAz95CdOnjX5XkrqMpHMvBLpeFbqG7rzEzhkOgMEdzt+moezSb6I8AzDJN7tY8ai8A1nquI7lyZfs0LA8xj6iwzhDtmM3aZa9ahk2V9f7+mC0bXt3mxPFR3yefVxGsYy3T4QEgMoeARiJYuh9rtQnH8DlRuBxk/aBFYhs3gt2QuWdOuTlnaYIwvP3PuMgjZ6Xi6rwKjZDKs6S9O0H63obHmIFCyBQTS3zpY8BTs9ZbCB8EOT+WnHZBkfqg5XqSgRcOno1O93L/Qmcs+bmHsp1ls1fDUyuRmF+L5A==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89644ad8-5e47-4ce4-1879-08df5abe9fd1
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:18:08.3820
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UmZoeS/fa6FcuAuxK+p63T3wS0vJ8TTi11LeKxgtRMhzMajGLkYGIUz66rLvaQJlHS9ogsvWRIYU3iAXGaxM8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFCCDA0318E
X-BESS-ID: 1797347902-104688-9233-1931-1
X-BESS-VER: 2019.1_20261210.1710
X-BESS-Apparent-Source-IP: 40.107.209.138
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVoZmJqZAVgZQ0NAwMdU4ycLcxM
	zEMsnYOC3ZyCAt0dLEwiDNMCUxzcRSqTYWAJ8ilElBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278316 [from 
	cloudscan17-87.us-east-2b.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

mlx5i_complete_rx_cqe() indexes the child's channel_stats[] with the
parent's rq->ix, so a child needs at least as many channels as the
parent can use. mlx5i_pkey_dev_init() rejects a child whose
real_num_rx_queues is below the parent's.

A child opens min(MLX5E_MAX_NUM_CHANNELS / 2, max_nch) channels, while
the parent can be raised with ethtool -L up to max_nch. This differs
only on hosts with more than 128 CPUs and enough PF MSI-X vectors for
max_nch to exceed 128: a child created afterwards has fewer channels
than the parent and is rejected.

Open the child with max_nch channels so it covers any parent rq->ix.

This has not been reproduced: on ConnectX-6, the PF_NUM_PF_MSIX firmware
setting defaults to 63 and cannot be set above 127, which keeps max_nch
below 128.

Fixes: b5e23931c45a ("net/mlx5e: IPoIB, Fix child PKEY interface stats on rx path")
Signed-off-by: Etienne AUJAMES <eaujames@ddn.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
index f0a0ef732e9c..3adf66c3d337 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
@@ -307,6 +307,9 @@ static int mlx5i_pkey_init(struct mlx5_core_dev *mdev,
 	/* Use dummy rqs */
 	priv->channels.params.log_rq_mtu_frames = MLX5E_PARAMS_MINIMUM_LOG_RQ_SIZE;
 
+	/* make sure: child num_channels >= parent num_channels */
+	priv->channels.params.num_channels = priv->max_nch;
+
 	return 0;
 }
 
-- 
2.56.1

