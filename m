Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798700626;
	b=GRfoeg1Qpd5zPFHM68Xt9iOEF0gCCVcseIY1NUvz9k9e/mtxTn574VGpJEBDrJYukL1H
	 AlSINikfa6Uhluop5+ozFBhuM/g2lFn8MMRvMBuoNyveDs65MHdY4WOAfhnWnbWDQEDoQ
	 VlN4doorA1Zyzd0BAwhYLVIbx5wAcCHb8g0Dkd5bLxU9jBApCkWxbolOh/LzRlkWCrYfa
	 ix39aG698cvY06F/m4g/G3OBDL1f2SozP1J6Hx4fRbkQ81604GaY7kCt+q4l5jOCGIxXe
	 NIpTexNxqmVLixoBLAnThvUYt8pVWdLMAe8+yH+fMV9RbWUADuCtZboY1NoyxKTQ2Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700626;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=YkKBNXlWgnqgZJ5jIsb5eU+CLjCS7E/ly7cLrcbYF3A=;
	b=YlcXAzTkCc+LrRswey5MqlwdsUF+NFlBnNGz6fctb/VLlyWIySeSrpErRJAZjD+bmwGt
	 Xgk+beHNjN0VWoPRVgtqvCvilG3siUVS164Iwy5zRLl4YhNS+XTOhZE7k3z6feo5ySbNJ
	 dVghVIcjHwjOepxlh9uYYAhz8LcNwdbTHGg+EpjxeW35akJh+2VuF5FZLtFC1tjHu7D8v
	 VputZ1duy1IblF4ro/fqgXq5iO56HUU+1h0iX1EI08MyxFn6th0ilfJyevuCUurlCBW/6
	 1Jdwq70mmbenVeXK9WGDs8wk9g+W8r4rgS2G8CzYBDTfeAyzLmGledt2HlYhzCpGMOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="K405Y/Hr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.38
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012038.outbound.protection.outlook.com [40.107.200.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2445606A684;
	Thu, 31 Dec 2026 07:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2445606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K405Y/Hr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vScNDL6kee0hwCNMB92gOd5sAlLfkRi1vR521z0sONwGxm067qtmxs9KQhh2/o2yDRKCni5B1Z5KDTaco1sSMn6Ptc/XbBdKF5yLeuKyZbEHB14RRQ16ZLehSNYp6yiGcr7JGUA3Aj1pRPwdRA9U0f6Ol+CQeOmyeDPpotIyi1pI8UKeEpEs/9IxCgqXTYaugfILnUkwMJiyxt1JdkBo3b931TUqk9x37KtMPPbM0kR7NemzDDHysat1ar8XEg7nUYrJnhUv3aQosi7AZieOojdbrFWOf61/EYnHmyahLqaJaawyIDp6Jx3/LrmqW407x7LtdpO6dTE9CQeJcAS4bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YkKBNXlWgnqgZJ5jIsb5eU+CLjCS7E/ly7cLrcbYF3A=;
 b=F8vVpw33G9hOaND4h1dhSyz7ohi+gLhswEiQWfaeSHihXnL6B5FiZvbwFevlT3+C3kadY0vHftlPgZGw+8NeuBVAblXJpLhHtAybDtrv35PiKVlz4XVF9sJaN0qt2bj7GLYGozDABWYt/HeGz2pqreQcA6ubC3mU26YJjg42b8b50rZHBghukjKEMfypUBft3Q3xmsmeguvf0Xbb8rl+Nr/nv6L3SxOqlY2y8lwenA/NvpDeYdlb1cQB11K5pIJKIg6gypjefSh9lz4nEJTcYa5bdatrITtg8aQE6amMJFB5s8mnE0S31Ltq/Wz+8wjSIReI2Cc3fQpIdlk17dhuEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YkKBNXlWgnqgZJ5jIsb5eU+CLjCS7E/ly7cLrcbYF3A=;
 b=K405Y/HrIAAEz4nLq0DRMzSbI502Nx0+Dj7/ByJ8qiJQ7Fpr2c+2jq+bj86fwTh6J4NA+f343z4Kv5JpJ6x6NrYHAdWT2wFwDrnU2Jy9L8MLXt8M17FfIgE/1CqKlpG6rmBCC+5/gmBvjkpP4zzET6ssERnuqZ9RBxXu3BhTTd+3qbDTJmNHFKx3BJ1vXY3rPehO8GxTp3HIRuLTdk/9X0qvUWLUoQCYtiGAi9iy0D3RB2n4ba9KUmWdNSt34Bci4gT+0uoFLLYXRls0haAA7dhd5tLZNWwQXOKed0HN2ntfseAe1wwPBAVLct4AuVKih5djcc7lS2WL5CEqPGSOqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 by BL1PR12MB5777.namprd12.prod.outlook.com (2603:10b6:208:390::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 31 Dec
 2026 07:03:42 +0000
Received: from SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c]) by SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c%4]) with mapi id 15.21.0779.010; Thu, 31 Dec 2026
 07:03:42 +0000
Message-ID: <e0b32e16-a920-45e7-a866-5e78b6ac29c2@nvidia.com>
Date: Thu, 31 Dec 2026 09:03:37 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net/mlx5: Skip released devcom components during
 lookup
To: Jaeyeong Lee <lee@jaeyeong.cc>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shay Drori <shayd@nvidia.com>
References: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
 <26587e06-8baf-462c-bc52-a254e284b249@nvidia.com>
 <20261231.mlx5-devcom-v2.01739fd7af332e7f@jaeyeong.cc>
Content-Language: en-US
From: Mark Bloch <mbloch@nvidia.com>
In-Reply-To: <20261231.mlx5-devcom-v2.01739fd7af332e7f@jaeyeong.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0028.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::10) To SA0PR12MB4367.namprd12.prod.outlook.com
 (2603:10b6:806:94::13)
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
X-MS-TrafficTypeDiagnostic: SA0PR12MB4367:EE_|BL1PR12MB5777:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c953094-41e8-4848-d88f-08df670c341a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|261223233116899003|376014|11063799006|4143699003|56012099006|3023799007|22082099003|18002099003|261021123027099003|261026121527099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	d9epbqXo71iXX+4tVTLLk1YoQZd0V9bAo6lupncUr/TqBq2NSsDD3QkJ7tdTe87uEqvoHpmRK8tNcYjkgMnNAZOEWQt9HxVo0hxDOAPM2DPqxPrfgc4T/s6Pn8aMafI5Z0CZQwcrR/G97QJi/Q4k5As/NQvkCyn4cXXjayD9/cwWFM4WhC61Dkp8vdaNkJ6hiZgTxRkPbf/vfz8W/lODwj8gHvdOLOfYVbs9fmevKkHSo+/AtUFA6PG08rRYlcRUPR5XViO0ukfrcz5TcclTc91jmTF+c0sLVxSgv8Fc5Q5mUWufLtwgaLHHihZE8INAb9wyFnlABKJqVWFgKw7qz7iqv23vX8qaUKPo/9uPXJVwjcPLLYhXZ2qZgu42xjHXj5BtwWi375CXDGYJDE6zFGTwqQWlvj8ZRvLkao+L2V0wVzOJGzBgiP+uDGGRL3ACDRNO45w24wGOp3OmeRW1sMzpaBogi3HAMLw6I/ZVfF98tTFts7/jd3D5WNHFWQV2Q/bzxhnQolWriw8Q87b8vjV+UIbdYfSt4szVowv+l9kbujVvsy/py4vmcEsAz/grt2L/YfKD4iX/WFPYLQWXP8xp7XN/rCPXOacmquGCe/u8AhZMJNEW+3HRY//erOT4b0MaFWqldjgeYn3gebNu5QrCzBIpU9tu2kV8KTetuQQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR12MB4367.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(261223233116899003)(376014)(11063799006)(4143699003)(56012099006)(3023799007)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z2ZHdUFOQjJrT09iWE1VWXFVUEZRbkduNEUzcUFFYzA0YnFBL0NQcDNySEd6?=
 =?utf-8?B?OWZVQWhLelBMaGQrN3dmeDNqZnBnN1dCTzZuT2xLUCtSMkVkNDB3ei9DMWh0?=
 =?utf-8?B?b3BpWXNtbWM0SG1XMkJIQm9lQ3BaZW42YWpGVWJLdWMwanR4NHdubUVZeTZx?=
 =?utf-8?B?YlFHOFZMNVAvZ3ByUkU3ZS9keGJmZHdqTVR5bHpOOVdvU3N3SzloejhhSkNi?=
 =?utf-8?B?ays4cHBiTXNCZE5BdEViYmNWVmhLQzBaWCt2YS96ZGpkcEtydkFKSW03K1NM?=
 =?utf-8?B?YkxWbDc3bHc4ZnFSNTk1Z3J2WUJOL2FhTnZzdlFnT3RZRUZNcnFReXBlczJN?=
 =?utf-8?B?WU1EeE0vVlg3Yk1reUlJOHpVSmxBUlJqSE94Y2x0MTkrM0tLV2pjQmtQeUo4?=
 =?utf-8?B?SDE2V0liRmtOd2doeElaUnowV1NPOXYzUE0ySGZVS2F4QUR2M25oME1LMWNX?=
 =?utf-8?B?K2tCVk80NlZkaG8wNzhDTm9zenFCVitrd3NFeHB2d2dpZTJrNnhBVThYYjBL?=
 =?utf-8?B?akNWcDhBeXR4KzJXem84anc5UUl2cE1BL1hieDlQRjgxRHFPMnZrYzFHb0o5?=
 =?utf-8?B?UmdhdTdQZ2VzakZjc2VmZzhvMHY1a0lnMmpCWWhaY1haWjZ3VVZ3Vkw5VmJI?=
 =?utf-8?B?eXpqYnBwRERKVU1ON0ZydCs3d0lUTGhyS3RpblZTTWpWeU0xUDdsR05GWFQ0?=
 =?utf-8?B?dVhBZS9EQjZKUk1qcm9rVXBiQ0V4QXJUYzE2TktwazU1NDFHSERDM3Z0TTh4?=
 =?utf-8?B?VG9ZdFFJSCsybXVDbU5kQWZzQXhQUHZMcWxYNEUxSUhFQjR4c2FickkvRElk?=
 =?utf-8?B?bEZGZDU5RURFTnoyeWRqakt0cmx4MGVHbGUrSm9KVnVGNmhvNlVTM2JkUmVG?=
 =?utf-8?B?TnZEOFNob3lpOHJPQ3R2VFB4OU5ZbG4wc1dja3J6bS96a0RQcWJaQk5IeVUy?=
 =?utf-8?B?VU54My80Rlp1a3J2T2E1cldnRGJIK1JsN0hkYk1icTlWMHFGZHNUVkpGVkRE?=
 =?utf-8?B?Yk5NeTc3M09GeTB3Snl4YW1UZUhqWmZER1ZZNVZGT2ZrUE0xbXRHV2pXVWF2?=
 =?utf-8?B?YlptSVMwNlRvZXBtOStFTnJjemMrSkhUM3lnc3NSbFQyNnREZHBIRXdDZS9Q?=
 =?utf-8?B?YWlOd1FwYmJIRUF6eE4wVU5tMVdCL1JqZzFwcXJUZktUenBUdWlDWGVPYktZ?=
 =?utf-8?B?Z2VNb0xVRmN4bWlYZ1Z3OWJZSXkvTnFGOUdEUXFaTGRRS3daNUhWZU82ekJD?=
 =?utf-8?B?NGl0ZU0wVDg1a1dVdEQ5Q1NBbTdPZXoybjJHeURpWWthVWlXankvWVg2TS91?=
 =?utf-8?B?VHBxUkw4Uys5bXVjSWpvcG1PSUVsRzNoNHJ1K2JvUkRKcVEyK1oxRzhSbXkv?=
 =?utf-8?B?akNBejBRWTFmbnZLREdONmQ1d0c1RkNTbmJEbVdLa2k1MXZ6VUw2RXQ1eWpQ?=
 =?utf-8?B?cDNIUFJuV09VMExseFY1MFQ1T09FelVBK0EvVWlqTU9qZHJRV2pyZlJaUVF0?=
 =?utf-8?B?aHBtVS93L0NWZTJnZldDMXhsVFZzbWs1bG02TG4wTEsra3lOVWpMdUNQS0Q5?=
 =?utf-8?B?NUQ2V0hjZHBMVUUrNm1ZT2RYUXRiNnlUTUduU2hNUlI0azMxSG9DalFqZ29L?=
 =?utf-8?B?VVlCSHJKY1JkU0JqVXNDVTcwVVYyOVBNRUR4L2p0Z3ZpYTRZbDBYSnpBaFdO?=
 =?utf-8?B?NlV5RG85SStXVUJXakhpMW9QK2dVZkxrdVVaVGwyT3VxVFVwTmVIL2Jya2xR?=
 =?utf-8?B?N2NuL3B1WUtlVXZmK01DUUgra2wyMk1JQzIza04xOFVSN1BIWEM3T1cvWXpL?=
 =?utf-8?B?SEJiTGY5clVZRjB2bXhEcUxqNWNsZW9XSzF5VFNya25jSjFjdHo5eExSTmFT?=
 =?utf-8?B?THpscTZzaDQ2Q01LYnUwai9XZUhaM3Q4K3dOMkEvMkxOcHhaNXk0STVYTHdv?=
 =?utf-8?B?VlNvS1pDdVlIWFhhZ1Rma0lKNWVSMDM2YWxTYXc4R1BGZ0t6MnZVb2cvNkhF?=
 =?utf-8?B?RDdJUFpqRTd2NWhBR0lNQytPVHZpOVVqYlhkSjk3Nmt0NWliTU9pV1NUUHha?=
 =?utf-8?B?bHRrbXFNcUxTeTVlaHhWSlAvbVNLM29hTCswZFZqemN1eGZRWm9BaGE1V3Fm?=
 =?utf-8?B?T3FHTzR6WWR6TXRkbE9scm5xVDdBVXZ2Rm04TGN6bzJNakZEOStRaVRvNFk0?=
 =?utf-8?B?N1J6V0dkd2grV0ZIenkrQWRPdDArYnBHMDF2UTVySFhGV2RvOTJ5OEpIS2Fk?=
 =?utf-8?B?enJmRTRIdXB2VzNtWURhV2cwN2Nsb3BoOHRJUWU3UmJJWnlPV21lV09qWE5s?=
 =?utf-8?B?THBmOTJ2VWJzNzVOYnVlMmdkWmEwMzJSZnVBYWRuL2EyRk9JV1FsQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c953094-41e8-4848-d88f-08df670c341a
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB4367.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:03:42.4598
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PWTbEONzhto4zIRV+XoSeLmBalK82FlMLLOPvCpjSKT/0i+HaeKScvcagrtdyAglMdtdG4F/yOdwfgDpl4Yo6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5777



On 31/12/2026 7:38, Jaeyeong Lee wrote:
> A devcom component can reach a zero reference count before its release
> callback takes comp_list_lock and removes it from the global list.
> Registration can find that component in the meantime and increment its
> zero reference count. The release callback can subsequently free an
> object that the new registration is using.
> 
> Use kref_get_unless_zero() in devcom_component_get() and skip components
> whose reference count has already reached zero. Lookup holds
> comp_list_lock, so the release callback cannot remove or free a
> component while its reference count is being checked. Registration can
> reuse another live match or allocate a new component if none exists.
> 
> This issue was found with static analysis.
> 
> Compile-tested devcom.o on x86_64 with Clang 22. Not tested on real
> hardware.
> 
> Fixes: 88d162b47981 ("net/mlx5: Devcom, Infrastructure changes")
> Suggested-by: Shay Drori <shayd@nvidia.com>
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>

For future submissions, please send each revision as a separate
thread.

See Documentation/process/maintainer-netdev.rst, under
"Resending after review".

  The new version of patches should be posted as a separate thread,
  not as a reply to the previous posting.

As the code looks okay,
Reviewed-by: Mark Bloch <mbloch@nvidia.com>

Mark

> ---
> LLM assistance was used for the patch and commit message.
> 
> Changes in v2:
> - Use kref_get_unless_zero() during lookup, as suggested by Shay Drori.
> - Keep the existing kref_put() sites and release callback unchanged.
> - Rebase onto net (32e1a480465c).
> 
>  drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> index aed9e2a74..e4df44d6b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> @@ -224,7 +224,8 @@ devcom_component_get(struct mlx5_devcom_dev *devc,
>  	devcom_for_each_component(comp) {
>  		if (devcom_component_equal(comp, id, attr)) {
>  			if (handler == comp->handler) {
> -				kref_get(&comp->ref);
> +				if (!kref_get_unless_zero(&comp->ref))
> +					continue;
>  				return comp;
>  			}
>  
> 
> base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
> 

