Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796287123;
	b=4PbHD2tuX+pg+B5/fKYVk3nkzXLRuZKImujXa2B6oEe5of1QfIrSNWqnjNthj5QXVC6E
	 PUX2EbTldyKfvgU/PwXZWyfud5ZWliNVNcIMAWAKcVuUQw/rS3HXZEjTsY/bBpK28uRgj
	 p4HGRNrjGcbdUSI+IFAI3MrRA5uScwtuimI/o4EApWiAAd6jvRr8/xlloIANtnKIpcPvM
	 IZMslmzA1W1ROdfqwgyNjmB2VNep6hbKPkwHLIwTdhMMGM9unCvs8LQxHsMG5wNCKKaQu
	 8TwqnkIAWvrTAgC7ryoIxbnOdKLB/bJMaUOLbUHx5sFFVrttmtmRpQPu3NKuoITWQRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287123;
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
	bh=J39zsp/TZremBr930v1fhG1eZnIcCt2lLurdszNGZmQ=;
	b=in75aN5kX4pgvwHnwXMTQgLDHuI7jDw14ymN5Eg+G0/KkkCOQ1/187/b2fKObdo4wB8j
	 WlZRO1aPPYVZhKVQcUt+1sVzKqmTkEHV9tiGBIBJhV9eJis2SeM4fdCu4eyrcQuJfgAxi
	 KyQC1gsOAShEnrbtyf5v5N5g6NwMUvKk7DSEG+JQFyFi4n4AMtJUHPmoGa1WLl5wKsA+M
	 a4IZQtZuDoh7G9VEV8OU6Qmm90CLfHi0NmiRIOrC5cFelnM6dA+vhBWVIA/FsIqaxM+cj
	 pDxaUU/c6gFNTVvyAOdcapvZ/W4/txYpLYJCb9XVCMqKwC9GWdnupfpr39JbxpGEsnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=UIBt4Ifr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.102
Received: from outbound-ip168b.ess.barracuda.com (outbound-ip168b.ess.barracuda.com [209.222.82.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B852606A322;
	Thu,  3 Dec 2026 08:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B852606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=UIBt4Ifr
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11021079.outbound.protection.outlook.com [52.101.57.79]) by mx-outbound40-251.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Thu, 03 Dec 2026 08:38:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YR6BCVkp/BXMbWbSjlLiXIb4r9X8auXzKYtHjDXEwQi417VV13APBmh0hcbBvz/5XGCmi7ACoNRVEBUhbBySZv/LS9h3aVjrkFrveZG5IHz55ZXvE2YFf+ntjwdlFJDka9UWq81Itf3RsmerL+bh/usqmOD1zqPxxMSefpv0lfc8mfiw52aLc2z2I9kcLBBduRjE92CTXTg5NboRKo33h+FctCbMvGi+yBlqcuGBS1vAR36Eu0UnN4iqglxTq3XiO07XLMe7IAjnmoCuPrUnssDqwvxcaKzWgWr36eFKSgXK/yWRfEL7pXQOhKzvkmuoYv6sFNgPszYnUHr/3nwKKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J39zsp/TZremBr930v1fhG1eZnIcCt2lLurdszNGZmQ=;
 b=TNJ3MuUkUiId8ejgyO2tEzwYQmCMSPy3RRPHsvzRUVYntpokfcle0ZIegP0lK3FcrpPdU2tMoNC7GQeQFRbBIRYikJYuhLr/8SsTMnQcfzEZH4Ck/szyd6G8Jt0v5j3ERPVo1uPNNqivQ1H2EY1NGefTlB+0Ql/HaMiXww4Dpjdb0y89/fFItPa7zSHngD84Pp9oN9rtHt2L4SAAOzY46/63A5AWaDePfaWT12e4Ps5C2Hzgv9VXzxePblD731Aap0BOj7bcGad+TOOqt2v+yI8J0esU/5fk8StJtOhtKeSF4NDBXKhHf5EpNxapHaZxdJg3Ycb76VdITN3UDDL7LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J39zsp/TZremBr930v1fhG1eZnIcCt2lLurdszNGZmQ=;
 b=UIBt4IfrzVQyCC3X5vPp3QDMLUpbRhX2qSk8PHbz6zjMYHbpTi/k/pHfxpBISMOLtgV3GNqutY6lcxzrSvTsTVmYJ+iunftFBwdSvhIq9il02tektamcn51pcn1S/oinDunET8Tu3FFTWtr2YxcyrEEWiB8t8Fth4/mIIO7cf+0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by SN7PR19MB4767.namprd19.prod.outlook.com (2603:10b6:806:10c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:38:12 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 08:38:11 +0000
Date: Thu, 3 Dec 2026 09:38:00 +0100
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
Subject: [PATCH] net/mlx5e: preallocate child PKEY channel_stats at init
Message-ID: <axEqaGn--mwLclsc@eaujamesFR0130>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awcn1-LpcFgzRKgq@eaujamesFR0130>
X-ClientProxiedBy: PAYP264CA0004.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:11e::9) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR19MB5570:EE_|SN7PR19MB4767:EE_
X-MS-Office365-Filtering-Correlation-Id: 499e259a-9738-4e41-79ab-08df5118c3cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|7416014|10070799003|23010399003|366016|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925021911599003|260925021311599003|261022105027099003|10067099003|56012099006|260925022911599003|261028144727099003|261026121527099003|261021135927099003|261026140227099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	KSjuunNep1135NnRcgc7Q74EvWFS4i541EfdLi5JnlaFV0ZSH7CRyITkH0UJGanyD0RoeUrRRoh6WJMj8qtFCzZBCXo0yRmeUIdBHlUe33+W/iasL6XS+R6p6xftdzOimx4N5h8y6j2ur/oRW9tG0psbJs8QQeHqyOX+RcrqJec73YR4X9GL4j6SI2PYkPTquYnWF2XctdAWgh9XkmojfAXJRTrrMk68lH6pWz1+xnUw7NvSknpHqCYaLAAPPKe4JhczqZg2avnb5uoYXDdq9zOJ5wvr0rVc6dyOVYphOkOo5h3BCDCT+KFL2IMBkQDHeklaTRZegaecsine35ropbfaUd5l2exOPODQYiKua0YSE/IbgIBqQjlIk/qojbcwzcdbYwxLHh8cilXMbccdy1ycfvOINbr4rT8daFTC9hgLD8NvSR4R49aVqjFB6T4z8er5A60uVSLRXI5s9bsSimij08JOB05jci6EZc8leIIxtmcmF9TqjfW2F0aZdRAOBT9KImsIINv5vSuvW3hHq2ytRhOiiVSRjjRyLvSefqb7co/O5D2CI2/cm52c8GbmY05/XY9BICdWV//EIrFuu3YV6p1NKMPf/inF/oVjIFuCyYBaWOqJ/6zafx2IWYcl+rYQTwHb2eKJF8yjSq69MfwiAiixzMDP3OiBCVEUvKM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(7416014)(10070799003)(23010399003)(366016)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(261022105027099003)(10067099003)(56012099006)(260925022911599003)(261028144727099003)(261026121527099003)(261021135927099003)(261026140227099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BWtBeMCYpyFSlc69ueHm/XcDH6qjcN/ZTo5DRstr/mp/4Iok8Af2DW8pbg/W?=
 =?us-ascii?Q?GuUGwK08gf3GQwmjDjmsPceAA9mz7prc8NlwOCIRnGrIWHjRlh+M6T3u0TAW?=
 =?us-ascii?Q?snRJo3Wt8YQziD5TmoWM9Kys3sQ4rNlw+3yGJ9G3aAoj3DfWjSh4xrPCLrEd?=
 =?us-ascii?Q?KA/pjr5/IjOVrwfunQWuFRVL6LgHQ/NpurxmIPv0TOgQZCyT+7EgKpSeb6Hm?=
 =?us-ascii?Q?NowXFGaxOebuij/VeheAf8VUmVnqHRJx2QLbjYnEvlW6ukrSD+sda3yiQNPT?=
 =?us-ascii?Q?EoMczY1/iVDgtTd/qDD5n3QYTqHUQT04u4+Jn6xnGkjCLWK6iko5FTA+5LEX?=
 =?us-ascii?Q?ithbce4UUxHfeLiX/ZpbqKi5rJvjB1l9GQt1brT3sndrNgDDZKRV5orzuTtk?=
 =?us-ascii?Q?2V846szB6PwGyjyrkBS1RnxViJIjmeFYmeINvemiFDDSW6ozaJkMcIxtEbNu?=
 =?us-ascii?Q?Fr+P95XMgEeviTI53onnnkJ3MIK62YnjAoR54GnN5MUtd9fOKuQjirZWxUSo?=
 =?us-ascii?Q?I/V5XfxOOEPYru1XS/JigoPBXrSyWJPaKgcNfjD+DScmGfWzG496awmJJD/R?=
 =?us-ascii?Q?xTbd97djwH97TfssnSdfmZJ/bdxmKl9nYrj3NgLjT0RF1e+71jcuJm721ZlP?=
 =?us-ascii?Q?LSHwpfPsPZ3PjT6meLnfnCUJXelJecbmKjTyzRrhDhaG+AeF55/zjMARZLoA?=
 =?us-ascii?Q?VzYInfM9ph14Bq+UVV/MSBOrO9KSJCJf8egFKnL2IgXumWkWHnugoJTm7lnK?=
 =?us-ascii?Q?NfMOY+IMxaUnUL6XbTuLLTZtoOFZb7f8+1KHEdzkBLaj8DTBtsitLiAaJau8?=
 =?us-ascii?Q?eApN2Y1tyZm89lIeW0Ixsiyc5Pb2Ugpq0hMK86LBHp4eMmgKNS3V9Zq1PmRX?=
 =?us-ascii?Q?Dy5sRHNUU5nb270vLcg9yjhrJvimupoun6HCVM3t3qAqbkqGDg/adwLlUjf2?=
 =?us-ascii?Q?5VeyI4VUJJfIG2vrB2stQuhgKmy9WGXpb9Aak8Ym5ef0KqdkrfhDlbHdSlFt?=
 =?us-ascii?Q?KRLphjVmCSJxBrJSD5ocCTtT48g6PSRBWWWEhvnBTBVZtywEvtoAiKxzp6Fg?=
 =?us-ascii?Q?tUTQZWF5aPsie+WFZabJKM1fHOpv0C0ZZTW+uKwvyiVgKZcMLGgStZDUW3XW?=
 =?us-ascii?Q?OyeHIzvN+ACRVzbXb93YJHV9u5tcm5KhMjv35gleKoM3t0BxOlO74fm1wAeq?=
 =?us-ascii?Q?Otr4QWfPdMzctWLnKoJyEiqtajwfXTOLUqmeK3uANfiiCdjJDNGIyBlMn4uV?=
 =?us-ascii?Q?N8gkBUUz2oW721v/YybGHVq4MY/zyM2knKx9hhkgVKaYf5G+i68N8XTE6St8?=
 =?us-ascii?Q?9zl84xYOZ1I6p7mJET0snc7H/t1TOYizqaYMe3OrMy7r5StCS7/Nq26PaatO?=
 =?us-ascii?Q?PRDNxHcsYt1n4qHQID7izPkwrYSs7DfT2JxLBP0i+c17c3MFOdqn4vmFvaE1?=
 =?us-ascii?Q?frUoAhldswnIA7+CTRupetPK3ixpc36rgcLoZEMC/Zt6zmDXPZNd0nRxYSQz?=
 =?us-ascii?Q?auumBz0rZnTLPRIXIZdHSyvaNZSfceJuUy59nH2pgL78QJzKsDSkmj3nqitp?=
 =?us-ascii?Q?U5hr8qDyC0Zt95MMSJ9ATVVdNu/nFwknCTTjNcTlqOr3KzeQa3GNbntICjCs?=
 =?us-ascii?Q?qZLniFsQe750z6eoWSJei8qiAc6ogiU7W6mPUkvkkM4TtjhjcNwgJZwvwQtR?=
 =?us-ascii?Q?IKxwK3IEciVe1mU650kXY9YdmHTTN64RtRGWeC274MfqNVEBKzwEQ25oa7YT?=
 =?us-ascii?Q?KHumZ/SzbDKGeYw0z+1XFFLrSe6TpwIzSjPsqh5ZanIZj5qA9ILYvASqCu+a?=
X-MS-Exchange-AntiSpam-MessageData-1: r2xPtKJo0/q/rw==
X-Exchange-RoutingPolicyChecked:
	f2Gz+l69iacuYfTxvV6yiUuAErFLhvS4u85SOcCHcwEUUoB9Sv3NTRWHylBcJBFpyQUaM2Ul6mpV1QP7mLD4NZ4GVdpBu182VJl74UoUMJBix8yXabeu2CzM9wqP+3TOWFQoWD5R3rlKL1sWBFqnw18nUvjTGvFdzg5HydQbzNfmYr3J6FyUtJV32TPRlee6AuJtN2vnWwTozwD90McLbrjDeIDxcPTvssIFPh6nJQGc3KfVPLievslyB8rcTx3x8VPvG2P7VJaO61klrXF3ogQaWFo/5c+ESMVHx5cckTmijLm5ylSB2SKFLZZoZ+ba4BFHIbdOSAfP/Uq9BpuDGg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	NwBWTiFHrBnuHpTb8DA4uUBwWbMrx+0WnPMAzDXOr6a4Xy4jQTbHjHtqWoX3Yz2ncUO1EcJSQE5i+BvkNqZQFoU7g2ItmDipN1rTeTsu5lsg6uqODTyN1Q2iTWzCL0wCS6C80SPT/Gmh6uKIj8Vve1MwmI19uwRMpz2wXPdvkxXSoCkzvSERUTbIi3/xpaTSnMgGmGJCTel2iMvthL0sYnV9KPao8V0ZkPRpVU3wgZkzyoIlJyyu2+dYkfLawd8Nlq+AiZWcb7GazFSeqzbZbYGVYjGXDOxLv/3JyBLdA+XflnHPfMWAnz//X66oUcs5ZhP9POcpiUFZY+BK1b90N9cpkj6/Dv4zz9otuDsCTtCYj5Ol+zDkwrmvDxbveDw23BWLIbYDmxBnLzuxH0sDuBUdqbju6tbqZV9W8S3Y4LY2x0JinCGiYCw0RQmS/THDSs7nKCUwZGy5tnGEcRNh8yp8J03CMSdb/GQoOIkfKd4lGH9JIT64E5TJw5BEVA8sdWtW/qCOC6uDcB6tNu1rQm7wXaYGMq5q0Ph8y+Egauhq8Qb7zJ3FgLlyEPcnM5e/HNLcfGD9EvL98pVN95tBtf2u+93hpoPbKvN11oGH0SO+UunpOPq8Tk6s7UeOzR40j6we/+LudTeRDGKB9JDl5A==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 499e259a-9738-4e41-79ab-08df5118c3cd
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:38:11.7516
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wsv3rZtvklu+o8nQn/KlqLlOALrhn6v8S3X1F80qQwoNaogmwAOJvvTkskIUZpu/XrtEv4gTKa+JvW+LwcW8tA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR19MB4767
X-BESS-ID: 1796287093-110491-7613-3478-1
X-BESS-VER: 2019.1_20261130.1702
X-BESS-Apparent-Source-IP: 52.101.57.79
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVqYWxgZAVgZQ0NDAMDU12cgsNc
	nC2NgiOdHc1DzN0MjYNMUg0TjJKNlCqTYWADm2wDxBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278022 [from 
	cloudscan21-238.us-east-2b.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

mlx5i_complete_rx_cqe() uses the parent's rq->ix to index the child PKEY
priv's channel_stats[]. The child's entries are allocated lazily in
mlx5e_open_channels(), called from mlx5i_pkey_open(). Once the QPN is
attached by mlx5_fs_add_rx_underlay_qpn(), the parent's NAPI can receive
packets for the child before its channel_stats entries exist, and
dereferences a NULL pointer.

This issue has been hit in production with a MOFED 24.10:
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

Preallocate the child's channel_stats for the parent's channel count in
mlx5i_pkey_dev_init(), before the QPN is added to the hash table. The
parent's channel count cannot change while it has sub-interfaces
(806a8df7126a), so this covers every rq->ix the parent can use.

Also reject a child whose max_nch, the size of channel_stats[], is lower
than the parent's channel count (params.num_channels). This replaces the
num_rx_queues check: max_nch is never larger than num_rx_queues, and it
also catches a max_nch reduced below the parent's channel count by
mlx5e_calc_max_nch().

Fixes: b5e23931c45a ("net/mlx5e: IPoIB, Fix child PKEY interface stats on rx path")
Signed-off-by: Etienne AUJAMES <eaujames@ddn.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en.h  |  1 +
 .../net/ethernet/mellanox/mlx5/core/en_main.c | 29 +++++++++++++++++++
 .../mellanox/mlx5/core/ipoib/ipoib_vlan.c     | 17 ++++++++---
 3 files changed, 43 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en.h b/drivers/net/ethernet/mellanox/mlx5/core/en.h
index a3945195f454..069ade83dd48 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en.h
@@ -1131,6 +1131,7 @@ void mlx5e_trigger_napi_icosq(struct mlx5e_channel *c);
 void mlx5e_trigger_napi_async_icosq(struct mlx5e_channel *c);
 void mlx5e_trigger_napi_sched(struct napi_struct *napi);
 
+int mlx5e_channel_stats_prealloc(struct mlx5e_priv *priv, int nch);
 int mlx5e_open_channels(struct mlx5e_priv *priv,
 			struct mlx5e_channels *chs);
 void mlx5e_close_channels(struct mlx5e_channels *chs);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 227695dfa51d..9493964047e0 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -2780,6 +2780,35 @@ static int mlx5e_channel_stats_alloc(struct mlx5e_priv *priv, int ix, int cpu)
 	return 0;
 }
 
+/* Used by a child interface to prealloc channel_stats and prevent a race
+ * between the interface startup and the receive path
+ * (mlx5i_handle_rx_cqe()/mlx5i_pkey_open()).
+ */
+int mlx5e_channel_stats_prealloc(struct mlx5e_priv *priv, int nch)
+{
+	struct mlx5_core_dev *mdev;
+	int vec_ix;
+	int cpu;
+	int err;
+	int ch;
+
+	if (WARN_ON_ONCE(nch > priv->max_nch))
+		return -EINVAL;
+
+	/* On error, channel_stats will be freed by mlx5i_cleanup() */
+	for (ch = 0; ch < nch; ch++) {
+		mdev = mlx5_sd_ch_ix_get_dev(priv->mdev, ch);
+		vec_ix = mlx5_sd_ch_ix_get_vec_ix(mdev, ch);
+		cpu = mlx5_comp_vector_get_cpu(mdev, vec_ix);
+
+		err = mlx5e_channel_stats_alloc(priv, ch, cpu);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 void mlx5e_trigger_napi_icosq(struct mlx5e_channel *c)
 {
 	struct mlx5e_icosq *sq = &c->icosq;
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
index 5edc39247525..577981ae5ecf 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
@@ -161,7 +161,9 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
 {
 	struct mlx5e_priv *priv = mlx5i_epriv(dev);
 	struct mlx5i_priv *ipriv, *parent_ipriv;
+	struct mlx5e_priv *parent_priv;
 	struct net_device *parent_dev;
+	int nch, err;
 
 	ipriv = priv->ppriv;
 
@@ -172,15 +174,22 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
 		return -EINVAL;
 	}
 
-	if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
+	parent_priv = mlx5i_epriv(parent_dev);
+	nch = parent_priv->channels.params.num_channels;
+	if (priv->max_nch < nch) {
 		mlx5_core_warn(priv->mdev,
-			       "failed to create child device with rx queues [%d] less than parent's [%d]\n",
-			       dev->num_rx_queues,
-			       parent_dev->real_num_rx_queues);
+			       "failed to create child device with max channel count [%d] less than parent's [%d]\n",
+			       priv->max_nch, nch);
 		mlx5i_parent_put(dev);
 		return -EINVAL;
 	}
 
+	err = mlx5e_channel_stats_prealloc(priv, nch);
+	if (err) {
+		mlx5i_parent_put(dev);
+		return err;
+	}
+
 	/* Get QPN to netdevice hash table from parent */
 	parent_ipriv = netdev_priv(parent_dev);
 	ipriv->qpn_htbl = parent_ipriv->qpn_htbl;
-- 
2.56.1

