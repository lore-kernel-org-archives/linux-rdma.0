Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347882;
	b=HCRKiPYPjhT+8iZLnQZPB9Xy9oQOPuVsURoovtBsP+dw3KBvn5VW/VriCxv71RXH41d/
	 0upyreX9dr3X7i0tEzCf+nnMEaLNmwUiEVJtcGW7xc8GtUkEdR8Iq+mktYj8JsgflLevV
	 uixZMMG3ybGoZFcm7BV5z2Vl8PY2DhsY+uheT5b5OWHSAynJ2MJ08lTwokEFzu7bcSktu
	 hlTbLtTvihWX9tqDdnkfDkBZUh2pcl/DMC17qvIH/PLyeWIruHABnVmrikg83njAeMG7t
	 XAN0odjEgH0bnB47hiLecKk4SHr8A9ZpZh+Kcei/jgv8ou5IhPLDoa9XH6QiBGE6eSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347882;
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
	bh=Bcv4JqAGOPG9WVih16z7SwM8D6Hn6LYUHLvisJnoaew=;
	b=Uh2pb20F7g1S5pam0rsSQVnLkVUQnGs9xtRCykmgp5oIT9V1pOgXJ0ncDb+Mo1m8z0HR
	 kSjJrKOSkNHuY4MZ426+2Hwd+TVbkEnhBsCmrLl2AG61fDXltmMhQwckHy9HcaFuuIq24
	 NkaR9ED/vJvpMmcPFtp+oG23hkroFbn5PNmBN7Oev+uo4sn7dUlH3kNa0Y4PxgkjM/Xja
	 ucp7jjr9ILudZTOLvrwE4aB3Cy5lqFDef2Mcd4WiIXsJqNsBr8ep6OuwRZRdB2Z2EDVrG
	 nMw4i6o+s9W75jBWX3VEc71RWdRh+yV0HzugGdrdyb4aAdNrQNaNHXtpOrNMD1/IcIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=0fXpMLnr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.124
Received: from outbound-ip191b.ess.barracuda.com (outbound-ip191b.ess.barracuda.com [209.222.82.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B15606A32C;
	Tue, 15 Dec 2026 15:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B15606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=0fXpMLnr
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020085.outbound.protection.outlook.com [52.101.201.85]) by mx-outbound18-80.us-east-2b.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Tue, 15 Dec 2026 15:17:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fhxDJh+WOZYDjMDG0GfwEdD01WfR+P/DduiDQJIOA6R5lV7BN3+Gm0ALLqQAqKAnJ6SqQKlqZaaoaSUjtuDOqNr/EXxTciYJDZvITezhuUi735WGYUpCe7zvqLtRTn12dLmncsSTTOBRvuW50o0eJB1s0S0iR5Mg2A1okGH8s5eirt1xsGjwVebqf8I3ChskSNPfkaxdgBq4QaQMXdTUtF6NGP8JrEQriNQu/xGDEiRxDT44sUH0auvxjSY7Ca5SZqIK6pjPA/Nld/utrMC95eGpqoy7Ij2X5UICH0A15hemvaCCxsBJXaYuMGLOCXDO/ABofeoSZfTa+MExijh1yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bcv4JqAGOPG9WVih16z7SwM8D6Hn6LYUHLvisJnoaew=;
 b=m0eP/39X32KG55S1Q6Os8C5qk1n3bwaPKQ8Msk5NJoknxf2TyHEeWCct+Ye/2wMn2sFnLFkDGbGr0jrei/DpxGjVfawF0aIcp7pljif7f5pq/AL1Ajs3tqY3wIHTPOCBtNSt3muh80pyhTWiUKyM512UwIEKWHqDazpAnZMP29tNNzfGEqOKLZ+0pb7e/pjdnd5twHSY+kh34BaY9mT4br7Il8DgKHGUOz3IDg8nHWIU9OkiACQK3DdlyqtygjxjEOsVvS2N3DnNrJynAKcgiW3NFnKqqROA4Rlmosz0ErlMbVK9nuSoGQ2NVZK8oFKjw6aWT+MIzqIVwC6fhcCDaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bcv4JqAGOPG9WVih16z7SwM8D6Hn6LYUHLvisJnoaew=;
 b=0fXpMLnrz8exDlE5g4mqd2CMh1dEsNZUkSYZRQPxPLfxC4SVbZxZWukkfQOgWMm0C16etBq9stjcFhKyj0NovVftSVDVabc++g6kkrLiDJVFZR977U9LCa4eIbtZGZB/hruU5R9S8wilwVlXAdP3egyPhJn5+ZpQQNe3dKzeYco=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by IA0PPFCAE8B30AB.namprd19.prod.outlook.com (2603:10b6:20f:fc04::cce) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 15:17:25 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 15:17:25 +0000
Date: Tue, 15 Dec 2026 16:17:18 +0100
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
Subject: [PATCH net RESEND 2/3] net/mlx5e: IPoIB, compare real rx queues when
 creating a PKEY child
Message-ID: <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
References: <cover.1797345886.git.eaujames@ddn.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797345886.git.eaujames@ddn.com>
X-ClientProxiedBy: PR1P264CA0177.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:344::7) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3643c1bf-0388-4f9f-0ead-08df5abe85e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	+1UdGGZSOLYOBgmA0Q4EV8UYU5bzpVKA+wceipLuXZXEynlTVKP3+/PuPpfWh7i7l6QAeUqWMWSOIuOhRSFFCggNs+Ohhy1WKEPKIdkkC0ftICOWxiiuGLu5WlpuU+TBQhM5wy3SkAFOXnAK6xj8WDjjnjgp7sUTeo2cCsfUKhFVkqDSyhUkI9ieAJHhGYx7Hunxa3FPB/lA40krPND2Q7J685668yPq2iugTWcHL656DPs15KLbwfOYH4ZIcvZN488ckVKGC9Bbp552ZkoUvobHXog8ybc9PdAK145rRvc83knxVqibDM5TzzuWZFWWx0z2l3GFYj3L7iNTj8G6xdfybpSDNZeuUxIZVK1iBUtBDZMcZyCYO0Gy3egMvZnvK5uzm45JihjHG4ir35jUO1nhtjdkJefUWdiID89MVTNBCHx44l/5NVTBbe8atU6kT+WawIzwEVOS84tw2XBDwYVsIYF3KNF4DSGThN7mpvlmMEmGMaCILDy+KX8OBYjrgq1dnBN+d7KDNi8Y3/JfxsLK4qy3DofBjgdb/GXEl204DlnEZrK8rl5YJtzF2MiAL1w05Y/H8nv1EAEyK/6rB3pvsUVUJY7n1QVlNXcItOsdFGZZ5bhaC0ce6s3D6HBJ9QEU0uHfj0n7AQhsKma0T0uwV+cUIopSQYCdJgzXTQc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cELciBnBKUK55FPFFY5dyb4ueP6u/9ew2uk8GA6LFfmZW7xgd4KGpNX44Wmd?=
 =?us-ascii?Q?ljhepqxqrW3uUTvVLuxdxt/qnka3ta3bGl+l0SqaRuqcYcnvsJw1qqmve/5I?=
 =?us-ascii?Q?NTv/Jm4/aFZTYOaa/i3NSTV17wNQi+enb7yGmn+9pDw0pkuEixkbeUT8DfSw?=
 =?us-ascii?Q?mGzaHKIQIZARCQ8IUclkgRUkvcPeD87eOFpddSA0rJCf7JF4naKoVqGriGmE?=
 =?us-ascii?Q?j1swzJUZLgqcgJAR++piYufi42l5ZejH9fODfMctIz2PzUfIjNgS+qR8B/cz?=
 =?us-ascii?Q?8Yv7gF9pB1bJp2bUiNFJocCrNvLFIvkUCnnI35NRharTzWZ3phRORKIb0OXK?=
 =?us-ascii?Q?Z/egs6fr8KJwq8IXFSYw6MSetp53OMXzBnI2dHTV6VhMZwWfly/hzD6BT26V?=
 =?us-ascii?Q?wGXxKMZSzmErgSJDkYvFiNcfsixFtqiaU1TEOwGKKHjpzDq1JCpy1ewhZNu1?=
 =?us-ascii?Q?f/KIUXIuk23ojxBMeyqV+ln20Zs/c9w5RJkfZ1NDV5KGrfsWoKAFNjzCHEcG?=
 =?us-ascii?Q?4qYrNE12M8ztc+eE5hWNR48qOrun5Z5g5Zxx3ycYTAJskbOlyfOP7eCsEXni?=
 =?us-ascii?Q?2fPdmto7ZD/4yi1ypq3vOzEnBKv1Pqa4HquQzq4ShtEGGfMOUse0DSfgz67q?=
 =?us-ascii?Q?+zBexNjWfDuylgzr5AzjaDGRhlauXgMQ0hIZgfTVUUlko5nIYrxy13SbJtO2?=
 =?us-ascii?Q?CPSeHAlmg74Cq4TlcwbLTOkBK6F5WJA2ACYBXwaFV646qXrHqazJP0PLUnr+?=
 =?us-ascii?Q?soLr1GfCEG4hzi+J8OryUcsx54nHQdG3BSp8+FFi0u9/mIJZuNDXqTPq65VQ?=
 =?us-ascii?Q?q2YNK5R6aFR0Bzb4LvZhjWMscU/jowTpXDURlIHZUi6mJb5a2aEqyt5iVtY7?=
 =?us-ascii?Q?m6guWGOQLqWo2p1U19r/f95fNYsNhGPZXyiaKr4oDPy0G/KjHCJdQxF5imeq?=
 =?us-ascii?Q?9xHyBFS4xJr1i/yCnn65AInDFD8MOwyHTEcAuO8mZieM+kZKdsL9BTihtwf2?=
 =?us-ascii?Q?xvRYi64ReUfWS5gh9R/mM745NKdCnH6rTL6o67Dy7XM6o8sx7cSEJ0Bi2w9h?=
 =?us-ascii?Q?wBbQ7vL6QCOECyYWm+c9dKoz38vDplkpjAG8EE/MfhWTxkgy4meshGT5xGLt?=
 =?us-ascii?Q?/bQh6GRxuuVeI9/1NiytjyDYHYTOL/ODO7xn1EaArIFb4GI4vSAxO9CkH09k?=
 =?us-ascii?Q?sBmWLHKrwsPRu5B0nIcTZaIOYupgOiUDDV4RfyPQsjElRGn9nqZV0Iafc71Q?=
 =?us-ascii?Q?BVWvbH3+79Qr45D/EyqtHeFQU/rrIe7r8rNPT98Lo9vJzn8Cjh1HwqagRKzy?=
 =?us-ascii?Q?BdUxACGiOPbgBOGLiyma5dwWpV4c9T0ex0hijTZ94UShzbI7xVeND3OKVTnS?=
 =?us-ascii?Q?9eg79ETKJ9h6qPHTMTVeQVwdykbSQrOe+ZLigFigNK4XxY5ftsKNC9MUoVcl?=
 =?us-ascii?Q?wESF0z3lmTLze9EQkvmCoSsw+2INGfzhfOS7Aez19SS10pleInqeKjioXgMe?=
 =?us-ascii?Q?hCpMTLLK8hCZYiLnwV+fHIK+3dEdqMXJtUAaa8OrN7iYPclVTVK9dWooM9nV?=
 =?us-ascii?Q?PjULQUP/CWuxLM30bQr2ESJ+1QXH1PN73cpMhBmUMOCxC23OkBEAEfDwPpO+?=
 =?us-ascii?Q?Wvt9o9QR/TLvv+rB3NKcbv2jrXaJqGkeoZb6QvuzLOt8NH0HDw1xfrf2SHXC?=
 =?us-ascii?Q?Le4G8vdfUhNARjiosEwrGski95oJ92sOKU26jOrMUeaxndVa4Gxy5q/pNgeb?=
 =?us-ascii?Q?rnL42SRMEce+iOyIXxzDgsBUp0wwe5j0bHFvYR/Ocj+xBRsB3GwPNhVip9Df?=
X-MS-Exchange-AntiSpam-MessageData-1: Q2HV0GoQ2trGgw==
X-Exchange-RoutingPolicyChecked:
	I44jE0jkMnbnferWS+G8EMqt0MIXpsFf6UUwNeTUyf8Z36b8uaR72ADYWnds/eB7BNI3VbH6oRw1M8jZbXGXlLn/4/EEKTr8yoJSCwIM3XPRH3IqS0uRHf+L7eHWcxX5modDWkXw9tehYqgN5qW1khVAUODJOjN0mLY+lyT7+NyYyfiT5oc496WKZqtXcBHkdvRyT76jPQVrIbRz3nyQrR9j3AUb9JHxL4u5TI0UhIl+4iEEpUJWdU9tDMLT7y9RZfgejkQCgaKBLAVW/r8ZflIDVyw8lQqeSqXMiQgS80Ed1vDXE9EunLnoIEwKTzOTGOtIBAxjGUqB5onQw4cpBQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vJbDVLK7zu6jMAawbL5uUJ+Poy9XzslcdiJPSs805l9J6zXE27jzEmTYcWzIOaNSgSYLQG9ijkXmdfrP9Sp/5KMF5oiR64jO+gLrG/qMlRrA/XGQ9+ICdlcOH+hFUtq0s9C01XFc2nJHqUeb7NeIRd/zfKgDCdTUgBXC+KXfVs3B4UxIg1uBwJ+QPLwXfs1X8gaacjmt1QkPRc/CC2TUg7qhw0oHzpHkh1FY1zx+KTrm+wRNTzFNK6OEAZW5RF5CSR8K6P3mUM8mur1zucFS90av9i2aIjxg3zwH9c6E5rTYsoC96Tsws6q3VClD6kZYDtYWiXpFjK+A7hcEIwni33NadAgGi1O1QBn9EtkdeUxVoN5c1Z+N4jPVdp6rrn+XI9CwYQT+zUTpPDLLKrDJ0y54uJ28xrFxE9UM39x3nVLpj7m0arPKvVsSJUk/7x7wk8YsTZJZZAVWkXk/S1H8dkIntl3TRwh4U+bKfWZQszoVGoG9dgnZBAXUXeUXIekQyUr3Tvy93pKJdOQqAgcDBafJIH4tdZI31on9lPOdXPXpIAvCWHKIEylzOrK50IqorATB0i2gPbcctWn/RqngW8UiQ8MQGhf8wu56vEhrQ4bnLdO5K+1ul4BwX+pKLufDAqy99E18+Secajictef41w==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3643c1bf-0388-4f9f-0ead-08df5abe85e2
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:17:24.9023
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OuQgnF/8o6nwYTdZf7hvj8IzcmJECVeNAHcjOAufqgeAvt5yV0Zfga/GormLPZ3yV1nPinqzB3Ab0vuG1Rf60Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFCAE8B30AB
X-BESS-ID: 1797347853-104688-9258-1910-1
X-BESS-VER: 2019.1_20261210.1710
X-BESS-Apparent-Source-IP: 52.101.201.85
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVoYWlmZAVgZQ0MLQzNDM1NTMyM
	LIODUxycLUwNDMyDDRMDnFxMQ01ShVqTYWABuAIWRBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278316 [from 
	cloudscan15-250.us-east-2a.ess.aws.cudaops.com]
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

