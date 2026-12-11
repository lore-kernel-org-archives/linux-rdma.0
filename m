Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019093;
	b=rO2dO8TlBQOecqTUWWpRo5P2RkuQhnnl9NqfzHoDUp6y90yoom9vU1ISjH4mzo1CgEA6
	 Ug0ZBepOljM4y39fRn/7BBvIC5q/Fc/Ggd6dZ8CfyO6qjVyp+ikyYoXlZ0EcvczKXQdZ5
	 doHRiOErbCuVQAqvLTEn08sXZgu5mzxjXF8ckzTX9D154eI4/t79g6WEvGJNUe56YwLdZ
	 uN4y8WUwMH5I0QGDRhKU7JNcZn9bKhEFufyQ2i+z8NIU0IaF8ovo8pQVXMl6rWpYC64im
	 n3xfoTmatErmvt9e5OjI9vcyzaBegv1Hye+PIFaFO/3ZnYrh+J9606E3aW7G2NkzwPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019093;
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
	bh=h5i8nGAnfdec1+Kz3OFqSloPvsfY0atjnuTiNz5dH2Q=;
	b=mB9/Ryg+sqxp0AyGpQ5G1qjR1HOGPrICdY8lbLydFIlijQrAB8pnD2IWRXnnl/EJdPVC
	 5cqFvJ3ZdGNAyFxjIP6LLycPDR7G016Za3vMEK81Rp2XmCvVB03mpi+zMYC1TH1W8SHSe
	 LSRr2rJ9ydN/Ymwl6qwFD5W/LVJCbhunwPNTlRRlPkPvLhqY8Ree6clPiOW7n7FFU7ZuK
	 mkeOvZFkYRt6w+Vhj4dCp+1LJzAIzjQYjck9scBcbE/X/ISKatgC3ZC4KjxcM+3Duqp+h
	 mbFsNnCMgeBoU3CSUrPmSbA3QrLbQ3nHVCQIxJEr9N7KBqRHDBrggNRQKqIVvHr5zcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=dNwbUWIW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.36
Received: from outbound-ip168a.ess.barracuda.com (outbound-ip168a.ess.barracuda.com [209.222.82.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD05606A31A;
	Fri, 11 Dec 2026 19:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=dNwbUWIW
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020128.outbound.protection.outlook.com [52.101.56.128]) by mx-outbound44-182.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Fri, 11 Dec 2026 19:57:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mphx7D26n9eXEz1A26ji8TsQCjbRntuy55D4PDe3zFyjXwuJ5XwkhYkwNWuAd7sos+NpNRb350h5ex7cV7uMp3C8O5VemJAEIXESai3/fRJgSBpx1erdkw7y/+TWGPP0YsDY1BumWlm50MtJyDrVm7OGE4BnmZ2EX/weBHNp8DlAckCRPl0ZyubsLrQ+wJkb9a1E2Mauzx6oxw6fxtdUGolkmTEiTtukZgVO8hlXUFU46fvEQWPgFMf1o1Z6/kimgkhUaMXybfREGYm9P7uUuGvUtPNjyO50RtOGdhyizN7FRoBl9IjoAQ0/jZOyb7a4sYH7bD7fJmBcdBe2+o6HXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h5i8nGAnfdec1+Kz3OFqSloPvsfY0atjnuTiNz5dH2Q=;
 b=C56E45V02bindKmZe9gwP5SZKL3rarBfqXaDHdeNtt4t1pKmwO65Pi00IxIXadJoHvur+Wpo0w52qqLvUK9jBVesRAI+nSY7SRbkimXN4oGmDRxM/VbQnmUVMm0KEmUe8Qdh99kml7r5XrrTK6hiuQ0Tol+WhJRpVlmzSUQsMcXwdrx32TE26YpUEeGEkwkFHwK3oXBfXjEm29Itb0ZxKRA/ZRBP9EfCHl4+FLMna2So/lumna5mCDIl5MsTwd7WPMDYAmcw0GHLKs7Fq9PVDIgB/dlQBaBrlkTVXdfsmKCyAZG9lU5sLIGrSS0laGx5Nm0oPqtZr67kUeyGLff7uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h5i8nGAnfdec1+Kz3OFqSloPvsfY0atjnuTiNz5dH2Q=;
 b=dNwbUWIWNsWCUEXNGFAeSH161hejx034DJiJEOtuom8riqsR3OIv2xNEoXT51uLYIthLNMnLp+yDguLzcdMJK0QgUS4TxHMSudP3Yn1ccI5+1a2s1iXCRM19pcnrfnAlOPYAEZWc6jpiCzrUViJ68Fr6L7mVkWqDw2L9y/QzGjU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by BLAPR19MB4433.namprd19.prod.outlook.com (2603:10b6:208:29f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 19:57:56 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:57:56 +0000
Date: Fri, 11 Dec 2026 20:57:50 +0100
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
Subject: [PATCH net 3/3] net/mlx5e: IPoIB, open PKEY child with max_nch
 channels
Message-ID: <axxVvryAk76mIQCo@eaujamesFR0130>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: PR3P191CA0041.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:102:55::16) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: dfddc4bb-ed93-45db-b838-08df57c10c76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|10070799003|366016|19092799006|376014|23010399003|18002099003|10067099003|261026140227099003|261022105027099003|56012099006|261021121427099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZcgtRUHKhwNqJGlrHJfswrJ2I+elB1ftbk0wiH/AQs/tfzRzjTZ2IQYb1yvX367PjfZaPZr9FyqruB8kEFHhmrehRtwnO/SIzen38WNEJOUQfxhxYz9J0WJO0tlgskAy4+jxz8tefnIP14yEbvjmprOxvqOuGuHZVhQnbjAYC54VQ1eyXDIzAzXwr97MDSXmuuCrQse6cGeD2MzzgZje4j+5/Y4tb1DRY8X9z7Fw4RxcgyULHBhSlf/PbrgmT08kIyrxRIH2t+N/lRmLuoksUe9bqhE5kyF3WBYx/prWw0aDYQimZ1Sn9y8XK8aXLLl13EOPv1TpgbW5YoprG6o1e4FeTKGgGl1Y/osm54Mb6zjOFrg62Q+AhaHKPCC4sJV0tUYj/JoNENh37kwaddbWo3GcRBp7jeOkaVVx7XIG8r7hhl6DHqyUw9lE2i758sGjxWUYUeViGfnBgCp6Tq6wB2UiV341NpAJz8cw89EMes/zGi7l6g6l894Wr+kNqVE/FUC+bGPm7eaMiTHxUwrSQMbM6y5G9eAy8qJNoQSaeLf7lPMziwGHmNPvvGflZFY0prN/ouN6Rs0Jfg/tMURu4FcrMjOvpdkcezR271jEJknrGi+8xvBFOMUwsL1Xm6SSyRxpndgZTSmOvXqpPE7dw5SW3/n0isuJM+m2TlTCtsE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(10070799003)(366016)(19092799006)(376014)(23010399003)(18002099003)(10067099003)(261026140227099003)(261022105027099003)(56012099006)(261021121427099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CXZTsZ1rjb2TFemFmtDyRQ+gnJx+74iK1X47RFYqHVJzym5QFa2VPBbcXmSi?=
 =?us-ascii?Q?I3FGtBxlzWXh6HL73XIOXsS5NETAjLKnagvLEkyQIio5KVdBtRG+6wtzr8Jr?=
 =?us-ascii?Q?eWQc7HRCyFzelXi8qZdztfd8ecO4rEywVg5jZgjLGfxiO4S57k6y6RUvJUNH?=
 =?us-ascii?Q?8hJgWQVuaApslyPnhbrY36bx74MxEx/uwbrXdCI8m/TFrfgo5q6UzENaErwi?=
 =?us-ascii?Q?6uOcJqWHZtcWioOsX+ZBHQIX4+QYGEvEnQ9VwnzJoxPouFYvuisj0AzXeUrR?=
 =?us-ascii?Q?/cldOUBRk/kbsKJbCXkca9Wyz45j+NieaX8SvzDbdpP7205Js3G9T+fhvbkA?=
 =?us-ascii?Q?WbDRPS1j2ly6cwKfYFCz/BC8EqTNRryOJKZRcXtkbZyafwKzVGy/vgPqbu3Q?=
 =?us-ascii?Q?Z2KzWyGhskhxblIGUhCmQl+jnyQIl0vgXc9+cX9Ll5nu/J5cImnSWRlGiIaT?=
 =?us-ascii?Q?lFh4OHDBQpFvY+EkT0tZf+zDzNXspj1aqxEa8N/60oxCHUPn4uaFQ+AnY46X?=
 =?us-ascii?Q?rOc2G5z+LmsuX2DxNx/hD2RQhKu1aQ+Y6Vh9s8NhAA7ACVPK8LP63rq/OFWh?=
 =?us-ascii?Q?01/QvP0QgEkOY+y7W6wlh4HnIDOd+ZYEkz5CqYLhIbVi3HeDs1tCbo0Sj3uz?=
 =?us-ascii?Q?Gj8Vbua4N0OsciL3FjaT77F6O77gV7TGVj8HLctj5dz14f/+DYkUvI4dp/xE?=
 =?us-ascii?Q?93x7cjBqPZSRy/FYSv9zS+8hgHL/SJLkVhpT19aG/4JUYKrzYUXVa+FBPNeD?=
 =?us-ascii?Q?5ElAIyyie+dlTs8woA+yvjpz4AQn3tHxoKyQ6wWe4tDYeSEvvZgpaIv6sLQs?=
 =?us-ascii?Q?tIRX9CDACO4QkVKiq11WCZwoWfUPDMrHJgo7NqB2F0vzmKeTSHBdJRcCJ65G?=
 =?us-ascii?Q?PLMKolnWR7C182SDwKF9IbNH2nZVBwBCsbB/iPkEiLw5hZV0d+kUYlbPLo0D?=
 =?us-ascii?Q?qo1IucTy4E0XHDpOGmum5Exxirr/3Hxb+XqVhTcWZjVFgwBEJ8J/F5JbIaNb?=
 =?us-ascii?Q?T4mPHK1iVwnpTzHlMY+AzARjSSBCCi1GxJte4baIU8AlBLAiAaYAgYgs9qsM?=
 =?us-ascii?Q?wmEJNA9S3ptT0kFonuTCSKT3nOekiPlpBVLz57I9DmbJeIcWMwZ0rurJQEUg?=
 =?us-ascii?Q?ZCGF8i8Y+8l8wNDWaMr74f/sFVqFzf47/Q8RNar0LQIHB0FzVrnT6cIjbV2K?=
 =?us-ascii?Q?U/i9LDBlZc0mo823hjFQ8gU9VoinIbwvzybjgRchgx7nz0EEJPZZvM1FCyI2?=
 =?us-ascii?Q?7Ts3KvnbpEeXFHycPEOEAN2tU2B0NgLhrFx8YC+ovtaTljyusnAtooo7ipDj?=
 =?us-ascii?Q?ww+OH+Zekrip79LqPTe5ZcJrVGk4814EQ/NqQn7EK1KG24oe766QKHXcRvsC?=
 =?us-ascii?Q?UsT2cs4bVC6nmouiRnpItw30MWTg0oJdPWnuYp9wjBiWnteW7HCgf/pgTz7/?=
 =?us-ascii?Q?et8t5CazIziaKMykyGJoXD3zywoYN9+jjPWdtTGBzE9WDtzxRCutqVhePoiz?=
 =?us-ascii?Q?ufgSceckZzMMYNZ4S/7vOpe9VltPmtUQk5z0RzGUXqzTGaVmk9xe3jVtb8kG?=
 =?us-ascii?Q?n/5ijM7FjE8XkUfOzJZ/llwTQ9PzscILABMps6BNMUJ8nlCfoW0Y6qeL7Umv?=
 =?us-ascii?Q?VEyq8oih0QGiruzila34RvSRd4BCSrc/7dLCuvCU7zak2f5wmqBy7Fnl+za5?=
 =?us-ascii?Q?nNaZ6KmFiPK0AaAqz6h9x24+DuImGvtUU3Cjf0TLo0RNf9YDxqY0O+PqQha7?=
 =?us-ascii?Q?KfhYzppkQaZzjHZ8IOTqiFKejSi6k/bvErAI3XlIEv6AYcwOfTdc?=
X-Exchange-RoutingPolicyChecked:
	LxFwbGJbqHybHTrEIyWoPNgHWcK+9J+fquCpzRP8flylcdkmo+fMGXdvUpGe6k1GtpSknBUox3iiri520R4rL1yHb9rWrNpje/2mN5BAiZwxYO8HV9C72g4e0RoUTrbV/1JWassHrE7M//kTtpTox7tBHRzzW6QE5Dikvh/C/gZmN6lHLekyXBjw8ngvQQVVJUBU2i9SnKna5psFcI1nGzeg2O+Tlo4pn1RghqqZRmULFZ+EpCA4lwvpxtKRCSYEt+almNRHdoMw1QXJXR4nwGgejQD5Umm0/UD02Q1N9ohfSe5NdXhG4eSxQC0Jrvneg7+2GDorOjOZGMT1JdZbjA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	xFglUzcwYkj5qjzHLlLG3Fgv8EGnRdpSZIh70nc1flBsCPgN6ZcGimvCaqLOTsGXoy5jB3KLtQvBtvxoRyS7Sq29xoQ5xszO99mxprzfGQs5mhJ3zdl18Z5SLbofdLZKsOgZrbBWKtBW7hudNSzmfSM4H5XTiy41qFB6j5Oust1sLhdZ5qdnW/zy2nSKjK19fJMDvKiK1f1kr2m3wQ0ekeGKkzeXSYNqHcDSEYcbue2niTGuL/r9Cw5QhqkVF1sHq0fkom9H9CKnT+2n9bHjnjAwZJboAbmYFG449ClHxY/dRseHFD68Fq/Z4sd94JlizR8KGvUgk+FRdcvm+KxMOAnFm/bXJ1WW3IcxR8pX/+KdJbEjVFFaqB270WnJITq4hYJRXGHq8G5XW4ZFx6awCXwjrGRGkkeTifibCPVNyId1BY9C/LGpr07eD2ZiQxsT8f/a+Pe6x67guU1+yW7lY8RJovy/l3Vd1WeEs8naYl9FRfun6MegFeu+VYS85InzlCJfdqMljW2RU7wE83g3U5ZMJVb0UzuJl6mVuPunw/PeVntq7A0nu1XIe+rFUOG2uj3NbEPZPBWoXpKk5wP3jX0IzNkntsQEJSeZwvu7ll0j/z++BM/nvLpOfsUOzkbn0zIJmCwJpJSQxgmlI32wEw==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dfddc4bb-ed93-45db-b838-08df57c10c76
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:57:56.1333
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Zoa2eglypbbWQEPifIYlJw3AdSB5SRWLHp2lrxuhXcVPYjSnxEWkxla3eb2H7xSoDoFxb148s53Vx5EXuj3KQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR19MB4433
X-BESS-ID: 1797019078-111446-8366-10468-1
X-BESS-VER: 2019.1_20261208.2051
X-BESS-Apparent-Source-IP: 52.101.56.128
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVoZmJqZAVgZQ0NAwMdU4ycLcxM
	zEMsnYOC3ZyCAt0dLEwiDNMCUxzcRSqTYWAJ8ilElBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278226 [from 
	cloudscan10-207.us-east-2a.ess.aws.cudaops.com]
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

