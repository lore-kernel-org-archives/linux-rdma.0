Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498856;
	b=oyCsYydaZgHDPoJYmPcBoioC16fDYy3YidyvktJ6dBwWGGMHcb+MHPoNrE6xS/hU+iGE
	 XnPXgUQhG8DSnp/2JFfJDiEBERvdkBPXNDiXBWbv0SXhV+1orAjCS2uqdoZ43WVyW4IIk
	 sUDqyWfpfDhmibAxZGOUytqUExcy6uX6tqb6ki8QUruN6/KnZfMX5Jb32PiMExx87VX9Z
	 yDcDkaUpdGGjc2ZgyEjexMGfafOefNaalOOai3HhDj+tZ587m0VpJrDDQfimQ7NaGzW/1
	 TqISlW8snT1Q+heFOSzBeemoz8kg2StU0Kieehn3i/Kc7dA2GxvJXfXhKuzT8MoVZRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498856;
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
	bh=qFdr4ntg2O4Ex5N3rP+16LZP1vwm4iPDWhi+i00t+Gk=;
	b=B1pNFblYXtsZzDgeoUaGlnfnZV8q8rP5Nk6NdgkSlJAnQaEUdt4N65KIy39KCHHrFWXH
	 BtTKoit4ZwFcAw79/drpGJl3F++iY/eO3c/AFbsfwuE+7fA71JltZuPYBaTAo3L6S0c1F
	 JmugC9hlyzrcLA/wh3OSkBZVUmRBVLfxASuE/IVxTiMXhgRSMDRE9qSZdxUddScdTB+Qn
	 R53C1/TuEPw/X4tu+6j6a0lP0Z7VH2g2gI8sX1gwwe4krzlY1F24k1sWGR4GXMGxYR5DT
	 KMYjSZaCAn93Xhceotew3ZrSPYsZEamvavc7REtH1WdTGy7KzlrlRjKRHRDpIxE9Dbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KCcD7XSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.26
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012026.outbound.protection.outlook.com [40.107.209.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165A7606A329;
	Thu, 17 Dec 2026 09:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165A7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KCcD7XSf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vAF8cH8ZqeTYxvJBP0ZY2/rP2fFcKV85tEpYWyH3suNjqiALUMz1+nVfIV/vdJXn2eodv4k/bhQb4zZGr29W9zMo7m4LoqQOI1huB+SjiDhFEtRVbW32e9m6mU37khalACUaol7XPQD113F78TzSaHZjSMtM+VkmkZgQpFV+zd6IJSTRbK+AxeB2juGP6WJiqO7gdCFGt/uRiFQijCBJgGyJRwJNvOnujwRjK3hval8EPYk8pKn3H0OK5gUdnU3edglc6qDh/ASh6WApbivPtUAx+wkj4D00obf3VD6W073ZfyR6g8ZrzcKNTR7iOzw2us852oyPeVeQQEVAmrb/Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qFdr4ntg2O4Ex5N3rP+16LZP1vwm4iPDWhi+i00t+Gk=;
 b=mbles6zxS1hZlHgZtMLNFkiiL+o/Xtq0WCulpSnHfO3px/4C/Ui0Rs3n511sJXtuICQFrxy9yRgTQUcExKRw1wm7bzqFlrVprLRr3C8WE3Z9x27XRsQ4l+Mjubskc5FL5nGvP8Cnp4zpq9/CLS3VFLftyn67HXUxuE9TDUFO2hoBPwPpdIBWJdcM5LYHBPHvSR9xOxEppaLRqfLVCHprnO87QZxF46mIuYOeqK3sjDIwIfrBepPJ1jE7RjDRdUUVkmrVUhXdQZxk1lFf6cHpCYEBreT/4+9PQLfE4P57agfWmg6MVMLYyO7nk7DEQqetWB7VZoFh/EV/rwaGeRHPRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qFdr4ntg2O4Ex5N3rP+16LZP1vwm4iPDWhi+i00t+Gk=;
 b=KCcD7XSfZc173i59PVISuk75iM4Yt2iGk0lfrOnvLunmW3xM6Xn3erj79B3FoastKgOhloPKR7L5XOHIxW7tYQ9EJBjlIiFbow3hbHIgN36SSLup9Z2sJ2fJNTobvdpgC+xhiobanPP5kUpPgGOP/8Hg0LWik2g3GFq7UdwvWtJIYayajXguQ39fSDJxVMH8VbCUN9EFXvYZJmFeubjq4YEGDsGA75RPvqU+EqiGn2PfzLVZ8Bo9g6ywSXEKv319MI4ezciAyWOAFXUQZ14yDIgd8NWPpyQzUSk+1yO85XfG751Gbd0ZcfvGL5gLHhA7mhVdGk+dnZ0bZFJkeSmw2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB999287.namprd12.prod.outlook.com (2603:10b6:8:424::5)
 by PH7PR12MB6739.namprd12.prod.outlook.com (2603:10b6:510:1aa::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 09:14:10 +0000
Received: from DS0PR12MB999287.namprd12.prod.outlook.com
 ([fe80::cc87:e071:ef47:66cc]) by DS0PR12MB999287.namprd12.prod.outlook.com
 ([fe80::cc87:e071:ef47:66cc%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:14:10 +0000
Message-ID: <8d8d7c9e-2d30-48c4-8564-68217b88e42a@nvidia.com>
Date: Thu, 17 Dec 2026 11:14:03 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 3/4] net/mlx5: Export mlx5_fc_local_get()
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com
References: <20261215084011.817099-4-tariqt@nvidia.com>
 <179746442399.3147.8367646879511625676@kernel.org>
Content-Language: en-US
From: Akiva Goldberger <agoldberger@nvidia.com>
In-Reply-To: <179746442399.3147.8367646879511625676@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::10) To DS0PR12MB999287.namprd12.prod.outlook.com
 (2603:10b6:8:424::5)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB999287:EE_|PH7PR12MB6739:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e617962-4b13-45af-989a-08df5c1e1c42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|18002099003|22082099003|261102130727099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|11063799006|56012099006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	HfpwE3GQ2fZRnFf7dKMz8anERXKxMC/qN26v5UCvfuWeVn1jZEuXoMpxTr2Ux35QC0m5ZnZ/EnEwUvdz31E4If7Rnga6xBMjlh/+fXThQ6IyUt/HfSpis6Y1Ni9d0PFvn435h7lnJ2O3Y6o4BMX+FDG6H8D5/1gXuvKfImqcmowQt0mp0f75t/39TIKAGUPwvBpUEyl1EvxgPyqculdPVWa4NHw0Fdcq3pqMF39irxEwYfIXWouMXImHuthwQ5aY2sKmQBUMohKLVYJO9uqGtU4JkRjM4dE2K//KYH4jN1oQLgC5DSURplS/NTOcsk2edGXZzekb9oJ3qDIqB4BZC0d8F3aHiUDQY4PI/ZldcZE9zZoXLUoZCtjWw+AnCbLc6NaWYLTkI+k70eu3jsLeudVrtUKCOTknaSWA2fgeGIspwAd6xt5jPGoTBmDFU8Zin5IaiEckO90s1yrJVwTTPqfALsE/LqDGB68SF3xrKdiv5lHCUhr9Gz3iN1dPTFBtJJznmZcb7jBn0HyG4ZRDfhNMbhvd8hyo1neCzYWXRkeYePJQy0Q31zBnzJCeIKPmMQ+MaES33uNfyGrPGaxP7ezySWjEZTBIgXhnxEQdD65hl7uheiKURfI/cZETJXOCKxAqhw6e/+7pU6ieUKvdgBFwk16Jyd/3exao8hB0ysA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB999287.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(18002099003)(22082099003)(261102130727099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bjh1K3p2R1RjVWkwWUhRQjB6dmdPbmRSLzIzaC9wVTkraHFWcVlOWnU0ZFJl?=
 =?utf-8?B?a1lWaGNhdWpNZHE4SDRoZmJqdERSWnlkRWpNVmVjTnhQSjM2RUdkMXRyaDRL?=
 =?utf-8?B?WTg5T1RLTDEzVityMkFCL3BWRUdwMEV5MFVtajl4T3Z3cFFVSFQ3ZW5iRXJi?=
 =?utf-8?B?NjVrZ1RQUlEzYmowTDNyR0I5S1JvUVVqMWZ6akVPeENMcVhiYnkydm5nUjUy?=
 =?utf-8?B?MjcxMDE2SkJSVk02N25Sb0ZXY3FoOVhVcUV6VG9Zb1RBRE05WXRtYVNQU1dz?=
 =?utf-8?B?MjU5NHNETVhwQWJLVC9KQTBhSDVSZFJ6TmtqVElOWnpCMGI0RCtMUllybkRT?=
 =?utf-8?B?NzFlMmt2bUFlRTh2UG84ak5ncGJTNzBYTEdEb3ROd2dDZzRvVmtGemg1Wmcr?=
 =?utf-8?B?VVY0Q0pyYnhENWtpRlBkM2Z2ZHRlQVQ5c3A5am1ET09wYk1wL1gxay9zUEZ3?=
 =?utf-8?B?TWpzYjFsemI2RGZkWFN1eUwwRG1vZ2ZET01yaXlobExDRmhad2tlNTBraCtC?=
 =?utf-8?B?OUthQ2xjWjNiRERQQTh3RXZtUFFoM25ZUE9ieVprVk8zTEhacGk2WW5qT0Zs?=
 =?utf-8?B?T3FPZlk0dHVUVEtiaEhEY2l4TUhETEdGUjlEem8vL0tMbStMdU1mV2ptTGFM?=
 =?utf-8?B?bks5YmlmdW93NkswMHRMM1pxM2N5VStncHJxR1hSeUtRTms4WnMwQzB0YTZP?=
 =?utf-8?B?cGJmdmVsOTlRNUlhODZiUm1kVG1BeGpteDk1UDVPM2xkcDlMSTA5bTNTUERK?=
 =?utf-8?B?eHN0KzNuTGpZb2o5ZHJ3MXhBQThoaFFlaVdIR0VaU25WZTNaQm1FOGtFbm9x?=
 =?utf-8?B?Z3N1dmJLZkg0dmFsMXE0ZGtvajdFV0FCd1ViTjNLaFZQRVpUVGlWMEYyeDFG?=
 =?utf-8?B?QSt2WlJHaXdpaXZKN2psSzBZekk5Z1dqdWVKTmJqcG1tZU55M2diejdjMWt2?=
 =?utf-8?B?OHFIdTB4cjZXQWhjdldmc0QwT3EwVkQrekdOSnE0SHRHU1VSMVhPelkxRGNy?=
 =?utf-8?B?eFhybWQrRG5oVGtzUlNpaktNTE05cUpsWUFNNlkwdFQ3VnFhMkRva0kxZGFZ?=
 =?utf-8?B?eWVjYTJSWmhTeFdRK24yaFN1elZjaUNjTmxUd3FRL2ppNXpZQmVEOUhJQ0dU?=
 =?utf-8?B?U2YzcEp6aCtPSWFqcWplTStqTUZSVHpwTllnbDg4aFJNWS9GcVNCYjFkS0pu?=
 =?utf-8?B?dGdvL0VJZEdodWN2RTZLU0lDbVJ5Y1prUVFIdEIrQ0g2Qm9tTUU0THhBY3NB?=
 =?utf-8?B?Uy9SMUtTSC9CeTVQRUs5aEg2K1lMSks5K1d1aFpNb1BNeFdUd21TTFN4TGdM?=
 =?utf-8?B?TjdBSTRmcVExdHNhK3RqQ2tHd2JXTTB5SFJjT3ZEN0xBVXlNa05lTWRZdE5y?=
 =?utf-8?B?ZnBoQUpUVEh2WU9SbnUrdzM4UDJ4QkdwK0RNT2wvQnV3TVdMamYwM25hWjBt?=
 =?utf-8?B?Mk05OXJLeFFmbUNlT1hjV0hvcXRlb2pwVENGaDhLTnNTWG14SkpDazNCUkV3?=
 =?utf-8?B?WklySE5MMmp1bkw4MXBWSEt1SDNsK1M2Y0hYZklWeERWVG1iREt2OTIwMHFD?=
 =?utf-8?B?Nm1DWFhNZU9RaXpKWmI0ZHdkNGJpZzlNYzdFbWhNYno5eWx6OEd6dlltWGt6?=
 =?utf-8?B?eDJja3hiRU1ZL0lML0Z5d3BUcG1Na1B1ajVEaWY4aGhFZ21UUFVzME82Smdh?=
 =?utf-8?B?TGhMdGFoYkZmM0tJZHBBUEw4TUc2MG5PSmViSndRVU1OOXBIc2tpK0V1NGpV?=
 =?utf-8?B?ZVZwU1VQeXpjWnk1T25mNUZkWHRtcVY0WU03WElqSENISmpuZC9WM0xKL0g1?=
 =?utf-8?B?NllXQkFTMmdReHAyNzJMQ1NYcVJETVUzUlkyQ1FiRHZudVlaYmFzUGE3OWh3?=
 =?utf-8?B?elBMRXFudmE4WkdZbFBjR2R5bmtmY01tQzFWNHhYbnJodlhQZW9ST3hpZWNs?=
 =?utf-8?B?YUt2THlnY3Q3M0p3VUNRUmg3dWs5ZkduNlFyRldNM1g3Zk1xblQ4T1JKam42?=
 =?utf-8?B?KzZjQVVaMzhFWWxldjR6dFNYbnM4VWtvbGNHc1ltcjFaNFV1QkoyL20xcUlx?=
 =?utf-8?B?bHNiRkFqTTNrNnlHTXc2RGV0K0J4RlBBSDZSanpyeDVUeUFxK0I5NGFUaWRW?=
 =?utf-8?B?Sms3MGl0a2diY2h3SHdtV2FKK2w4R0NVSkdmQnhLMkU0ZU9ab0V1d3kvOWJI?=
 =?utf-8?B?cjFpKzVaeDVyVit5K1N3ZWlzUjB1TTJTUHJLcmFVandOQ282dzVCWGh2d1lG?=
 =?utf-8?B?WjRCY2xIR1F0SnBCTjUxQ0h6ZFpqUTIvZEF0WldQcVhSamw3SmMwQURBdkNR?=
 =?utf-8?B?UmJqbmRTUU5pcDBiQ1RMRlRrMEMyVXdRS2czS3hHa1c4UG9EZFRGZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e617962-4b13-45af-989a-08df5c1e1c42
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB999287.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:14:10.5702
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IitYv+KYLAM6x/yHYMjRjzU4CL49AYz6orSZD631w8vJkDQvHokidleA1mqlPxtRhgkEe2XaLpK0/PX7PwrWfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6739

On 17/12/2026 1:40, netdev-bot+sashiko@kernel.org wrote:
> External email: Use caution opening links or attachments
> 
> 
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The commit message describes a double-free that cannot happen at
>    this commit, and the new export has no modular user anywhere in the…
> 
> --
> 
> net/mlx5: Export mlx5_fc_local_get()
> 
> This patch exports mlx5_fc_local_get() from mlx5_core. According to the
> commit message, an SD DEVX CREATE_FLOW error path needs it to give the
> slave rule its own counter reference before that rule is deleted.
> 
>> net/mlx5: Export mlx5_fc_local_get()
>>
>> With SD, the DEVX CREATE_FLOW handler of a slave PF creates two rules:
>> one on the slave that attaches to the counter, and one on the master
>> that forwards to the slave. If the master rule fails, deleting the
>> slave rule also frees the counter, and the handler then frees it again.
> 
> [Severity: Low]
> Is this description accurate for the current tree? It uses the present
> tense, but neither this commit nor the end of the series contains an SD
> slave/master two-rule handler.
> 
> UVERBS_HANDLER(MLX5_IB_METHOD_CREATE_FLOW) in drivers/infiniband/hw/mlx5/fs.c
> creates one counter and adds one rule:
> 
>      counter = mlx5_fc_local_create(counter_id, offset, fc_bulk_size);
> 
> On failure it frees the counter exactly once:
> 
> destroy_counter:
>          if (counter)
>                  mlx5_fc_local_destroy(counter);
>          return ret;
> 
> So the double-free described above can't happen here. The file has no
> master, slave or SD logic.
> 
> Could the commit message say that this prepares for a later mlx5_ib change,
> for example "A following mlx5_ib patch will need this ..."? As written, it
> reads as though a live double-free exists and this export fixes it.
> 

This is a prep series. A future caller in mlx5_ib will use this to avoid 
a double free in a teardown path as noted in the cover letter.

>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c b/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
>> index fdbdcadef63ba..7e62fa83f3bb3 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
>> @@ -605,6 +605,7 @@ void mlx5_fc_local_get(struct mlx5_fc *counter)
>>
>>        refcount_inc(&counter->fc_local_refcount);
>>   }
>> +EXPORT_SYMBOL(mlx5_fc_local_get);
> 
> [Severity: Low]
> Is there a user of this export outside mlx5_core? At the end of the series,
> the only caller of mlx5_fc_local_get() is still inside mlx5_core:
> 
> drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws_pools.c:
>          mlx5_fc_local_get(counter);
> 
> That leaves an exported symbol with no in-tree modular user. Would it make
> sense to send this export together with the mlx5_ib patch that needs it?

This is a prep series. Hence no in-tree caller yet.

> 
>>
>>   void mlx5_fc_local_put(struct mlx5_fc *counter)
>>   {
> 
> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215084011.817099-1-tariqt%40nvidia.com

