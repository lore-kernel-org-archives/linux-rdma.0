Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347835;
	b=E5esBWLLHsY2bu6l6lSmT481/6UxOfcVx3cPmQN6CNd2yDrPuqdyX+bnm6yub0whh0Fp
	 Fb96/R78J3KQAdHEDX2oI4JRCZ8LQax1wvv3jlUsOMfFx9m9eWZm/6swmWpvaRsKCmXM+
	 FzhQoXnslvwyB6Gk5lmVthQDKacSaqgXe32Knh489CkDtE34/UHpc4edFTEIIbdaeBdKO
	 kts+n4JD0aphfwAJ18kq7139rjdS9XaI4nFz1JtPEsgivWwPmeMmHNUxNeGnxe4a8+2vW
	 MSJTWhVcPjIZiR+LPGApyH5Qy+3hMVxXnqhKdVcrGhucDx+Lu8YA2YIO9/pwNAEmq6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347835;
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
	bh=nxGgX3kWP3bPnprpDdZefBWPel4McoXk8RKnCgaYdxo=;
	b=zB4VmDt+dY59KVFGIJS+VsHzfK/x6+uM2+NOBHQ6ae63wycpdihW1S2J8+7qaRR7KAdy
	 KlnXRo6+jJfD9s2TX1SZ5cER8vgMiSa7wxWwlMK/L3vwsqt4+Q95J+VbF66AagVqwVom3
	 ic7bl9ihOW1YgmdRKeeuXi+I9oV4/SLXot8ST+fMx6mPQWYnz4o3dilSlco6DeC0Iwfm9
	 82bjmsWk2f89Em4R99eUMpCLdYC7aJA/LD+UuwSyJ95LHQ1Z6ivtHTXpXdruS7Zl4HyVX
	 /1a25DA/gp1uD9Oy/LKTF/2Vnh2QguH5YtDUSNxT5QFYot5l10rTflSJtfyww3n2wQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=pdZxeycC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
Received: from outbound-ip191a.ess.barracuda.com (outbound-ip191a.ess.barracuda.com [209.222.82.58])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31095606A31F;
	Tue, 15 Dec 2026 15:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31095606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=pdZxeycC
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11021122.outbound.protection.outlook.com [40.107.208.122]) by mx-outbound46-44.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Tue, 15 Dec 2026 15:16:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yfNCrO1/wJqyKdb/uyd+R24nmPCANI/1fH9Q8fKWqva+A+x/4W10CNMG13O4mMjXVtswYs/wtx14b5JkqJxJ93dlOy0vlWM8zG5/9903ItrZmdLqa1cYFf3G6nFLeUtKIb2eiMH+jA9/lSLTpGutf3F371pxnPMSBxi9cMvALY+q2v18WE3uil+11tnwBmDxFTPogbvo5eHdTKl3QzX/eyAkhfp40NzBZqu8DTMtvYuShgFHApx8gB+iezKA7zSphMJVpQf8bgRdGPW4r6muJp0pHQWv0lKMk0ZRIZ5JdhwJwVZg0cmBpUChfxJQvy9t6rEDj99bGpydbDXzF/eSLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxGgX3kWP3bPnprpDdZefBWPel4McoXk8RKnCgaYdxo=;
 b=oXyMLEv+y1bYizvWEtUU0IoRM2vtsA25cFwpzSRAMox7u8kdFYOU6Sf31On1rVFyVuc6PcEtN5A8Zg8jbLBMSuJUtyvq2Wit7Ir4vDxZMBhwEKliG61JUaAe/DKgEuy/zxiqcE/J0XDpIbypYTTLA1mSGZsoiUCEqNdSm51nV7JzM3uIDd1VaPjznTW4BRrIN1lZiLx3Ops7zSI4f2NatGmL2S4wHrwxRg6ee+AAr1yppfs+AHZkeYmY2GntGNr6o9Tv/ROAvv+MFFVG0pGP5FrsHw1siVw19cC32jvZ1iFZjyeDU8rXuF5/kZhJadfx7ZgKwoQBxG9pnHfr7it6lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxGgX3kWP3bPnprpDdZefBWPel4McoXk8RKnCgaYdxo=;
 b=pdZxeycCC+9ckJV7lmhbtJaNQ2CQJ3yT+xT6cB9NlXR3xYd28g4BMgk40ip8CDytXnkMVb8hioxI3iOd8KAra4TaFcsPmfWP4+RVydkMwyz01Qq6t04zwlqeFYupPNad61pYDbnDe7ZklFp55YRr23gK0Br/7MU0imjSHyEhapk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by IA0PPFCAE8B30AB.namprd19.prod.outlook.com (2603:10b6:20f:fc04::cce) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 15:16:54 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 15:16:52 +0000
Date: Tue, 15 Dec 2026 16:16:46 +0100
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
Subject: [PATCH net RESEND 1/3] net/mlx5e: IPoIB, add the PKEY child underlay
 QPN rule after opening channels
Message-ID: <f3a3464b2e553629f08d7497aa18b114c9ff9a7e.1797345886.git.eaujames@ddn.com>
References: <cover.1797345886.git.eaujames@ddn.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797345886.git.eaujames@ddn.com>
X-ClientProxiedBy: LO4P123CA0443.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::16) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f748a098-eb72-4b59-2896-08df5abe72e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	ZMXuFkSRGWP15ZqbiMZqJRSub8MNUL3qzL87+gIztqpz5ywKMZ6CHI/dFMGiYUQnXGuLhPkRbDej91lY5uwb2M6YGSBAwYXkOmzAV+3ejarUYMrT4pdCXKVpWDOXviyEA1iWOupI+YKax7ujC867/tjnFQa2B/eYI5j6YVnb0Hg/tUGEU69/p4YgX2RHWi57S3MBdleQHNvpV2cO38mREA8iC9xtD9P0Ci3iFUF4ERcSEtVoI1O73qgRz0v+bRItStSatpX6d4LzG3PiyN6cZfoDCfNHX+5OCwRzvrSBQN9BIhswqa5hmwFqWvzMKU+2gjpSRlF/nNMTl2P2ioN3cAx55QNdWBeMThKLBwfAoUt6zv1nmN4z6XaRg/YT67iMjf/9F/dit6G4M0rDBcn3gJLJAiAlsBxiS1gssYTh3A7NDlDQIcY3JiCAHaL/iUK1m1++5+nQ1dV13K19Mq/IkD6UjDjaUt38efDxCNZT06zIc+JAtoKvsyfC9V4pw2xj0qz7C+hwkRJgEf8FulWjknreDORgwehn6lNN4/KVtBI6iCaToohO3gpTS4ZC77qpaYhy8amjvE1iBEJjGwM4xNaUCDcvWMhU/Q3rYFy0nxxnwTsyUJ1ne3/jWncQEKEicauyiyY7z/1JVSMI301bGM17ep7zP5gTU9D4IjBD9ZI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fb1yx+hfqpK+WcnzHtU1CGhxblmBUMiPS0qjS1uA6Ndzbpj941Rqgm7K0riU?=
 =?us-ascii?Q?sbyXk1brSulSJOPY0GiNPycJbHApyHKrn2m34PJTgjx3vTeixMB1KOude+HI?=
 =?us-ascii?Q?KvFKeHaqdrzwvRZGAbeCK7hHXheZhQuxT2JRdvIrlgisRV1KkiIjgau/cY4i?=
 =?us-ascii?Q?kmvKObksGTBdjBfFGMGZE2MhGtTaBFt5VJZ9fifbmlaZMgLccWj39P8jPTGC?=
 =?us-ascii?Q?x2xWMSUQcpMCV0ThbRUvH4UAKraFQyOtFR/pUlFvd6Y0CB4IxTk2jRioHIdV?=
 =?us-ascii?Q?ZQ6Ph1dFNkzHj6E3HwrEYU6TB2rHofGqX/YwfWKnc0YTWqqqjp95go2RkYYD?=
 =?us-ascii?Q?UQprgB+v3wMmXCstDuh/Ei6Felk+P/8/pJFSKeugLNubQlG/Od8cJVUdoVvo?=
 =?us-ascii?Q?QApDtbYRzKu7wgTP/h/PbUF6hvfmG1JKjSIJowSkZX+uzVl59dK0FIUcyUs0?=
 =?us-ascii?Q?MS/ircwuP55wH7UcpUWymmx1E9Z4lEocvo0KgCduklVAB7uqUgVb3OchMR0+?=
 =?us-ascii?Q?X7wQCPIOqb3RIlRK4Xpfozrq6quyQarYY5aBFTtnMJm8eEeXPLBswkFeTtfA?=
 =?us-ascii?Q?PJwKZwAMNgbcXf0RgDMcX45GoE65eKyzrJQlwnLmavj1xEsSUTXCYUBedSug?=
 =?us-ascii?Q?cPlx/M5FNOLcjLeE6oGVV4FpdVjY7TFcUiEJ+lSoNNT0FVUvUairK7L1liF3?=
 =?us-ascii?Q?vUtlNKb8OcE5iMJDun8a8bAYpsd+7358T/rzFVXzf9mS00VFwbtTaVMGbbKl?=
 =?us-ascii?Q?vxlL9c2caBAH6Yi0+b0nLbYD+sdopqG48Imq2QzDtc7KHD8q967IX4B/3rht?=
 =?us-ascii?Q?miWQs9+H9cadPDYevARdCvmloQTqI1zxZr6TRqqCQCOdtD/RvVxmCz91phD3?=
 =?us-ascii?Q?2gDd55aWl+fbiLN7u/gJRqO0o8FuwYlYVeg7pVoW6QtZxLZ5Ztcgp6g5kn1g?=
 =?us-ascii?Q?8WBkfPRzyORjw19YHddS4M3LL+cDdW3gvILenJffBr4cs+cDEBRnKY+RwIcs?=
 =?us-ascii?Q?eMvZxjALFxSP5XGPluOnzsvxlZRk8/ge+LFZGUgb0GbHh0J9vnMxs+Fxk422?=
 =?us-ascii?Q?HTOW9OC7zKVu2JAGViiyfpnH4iPZ/2WQj5LR327ZcXK4AbQilwmTVyikq/pI?=
 =?us-ascii?Q?Dh5z3ZoeGGybnnrkahyIh3/lQRcoGqXZhBk8Mz+g6QrkwktuGh9QiAZZUm1E?=
 =?us-ascii?Q?VZ33uTxLBB81+UBaGeWq3WvVQvLbzHc6OW9uczlD4qoqX7PBK24qN8R0T7mR?=
 =?us-ascii?Q?sauTkAlXyfqKRVqpG3psGB9K69GS0T0qZvtks8FM+uW41WQvTmXvLXJWW0Qe?=
 =?us-ascii?Q?IvRvyZG7sjq7NZ5Y6Atnq63HoHH2KyQla+f1c/2hf3NcEVzdldKj7zYHrLbE?=
 =?us-ascii?Q?4rDBX9AeOmMNVu3xyADigf6+/z41i/wYapk7pe5a66yu+c1bax+xKiQAcpqR?=
 =?us-ascii?Q?rZ1jJlY7lSwUR3Qveed4Kxh+/t0DmAnNfdJ/6aFV4xwqkoTwJj00oDfYel/T?=
 =?us-ascii?Q?JkxRW7FDQmBc3sidl4M2e2m0ZIhfKKT8WC0OrIAknLIZpQIF6JfoByTxSTaf?=
 =?us-ascii?Q?9HAHOJ98U1lczxHOrKwbh65VE5xUyUOi91NmWeI2PLVY84TqajaQ/uj7Klvh?=
 =?us-ascii?Q?6Hm237Z7OLOLnE8xYmrbY+zrL4KEt4pLpirrQjXea4mcuuCUeZ0Hn++EfCyY?=
 =?us-ascii?Q?5C7woaVgGWbhBappHA+vnAoWSLxe7lUAApYUZZNwMTxSwNLf8o64NputMfUI?=
 =?us-ascii?Q?5Yu5nIA5mbuMftkYvbeid8b2Zj3Circii1NhQ/+h1/R5PegpZU/gJ5BmLkjx?=
X-MS-Exchange-AntiSpam-MessageData-1: V/tix1xNiRAbCg==
X-Exchange-RoutingPolicyChecked:
	cDMDBqM4OFW6ubtlcKpK6r3I16Y8jHpjI/Cvw97DhFh0WHSjQsInfNsRIyQQqCF/1Eu0qAZK81+8+T5Kw1iqocpnSHWuvMIdElywUErWJd4MtYBOnQmQubIWOZeQgT6u36dDLDEivtEVXk4ZXB8wJ1MwbpSNCTDOihnc+3RtlyVDKWKJonUfdCcBo19WPLvy090+2acH3w5PRNr2np/xUV80rao4aX9xVf6op3Rs6d6y+ZUEpsp+Zv2412/Wf9tGNKRimxvwqfWBoEI/oU0r/9bm2eOnKDlEzVCSoQx2sPs3Vb3q0Q7Fq2PNqlW8g2pwsVqjdYmS4Tel6VKbox04hQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mxjMlKEAAt7ebuR/ygB6SKA7OE0v09/meXBfdSDysLPopF7NW7dhPfUGhISaemYEKbBL91wOPe4ID7yaht8NlGEtx7q/Zx8BBeEGoEOQtLsfyKxL94cjcJu6gHOYUMkQ2LzpoSVeQTjeZfBVxIGAcsWYuKhvgqqVu4lwFTy6AXrvV4WF0rg5CdMiaRQ7WVLtrA+YuMa6HelOJjdQWO7tfjtiDuC/UziiZ/f0shE36K6ku1PvBZ58bHnJDz1BGxIIPDpxRc01M5buCedrwB7rPBt3Bi5DwhkawwV9asWEpGhg/QcTUdlGWQO9pdqMQ3wYVZNslXsVnhjBBA6o285O9kqFB4y4bcExVex9laIBS4/1nuazLV5QgQFm9+MtTdiX7Y6UXWz7VS+YKoMSHiaSMAd7tOQ83f8qp6f/q/XIx2I4FKytDdR3rb6D0JaC1A9QnwqXLNWeKhVhgY0e0iqbUbYvGFYs7SgsQjG82IP+IAyWVertMBtRgDtPcGWNeqITcMxLTL+vhmWTjcwopc4RU3szKuc/uvrKECSDSfctt+TW/oU8EsbnWwiBKPS/jptFUfFxri5frUILgzTRXYlfNdGRLAEmwup6VgSYGVxXLmfEA1ncDaNPvSj1dHnen+ZGz2MdHWz9xTYBIuJWMGSKSw==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f748a098-eb72-4b59-2896-08df5abe72e0
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:16:52.8642
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DpP2DlsIeGtfA39jz3XTFb245hYXn7IIFnN/tF77d4RXCYimqg8g6GoxN5Oqp3cXVlhlK1LeuhirFSpwIRgLIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPFCAE8B30AB
X-BESS-ID: 1797347817-111820-11414-11566-1
X-BESS-VER: 2019.1_20261210.1710
X-BESS-Apparent-Source-IP: 40.107.208.122
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVsYGBoZAVgZQ0MzI1MwyzSg11S
	gp2STJ0MjUwDgp1dww1cTAxCDVwsBIqTYWAFPVC3xBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278316 [from 
	cloudscan22-227.us-east-2b.ess.aws.cudaops.com]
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

