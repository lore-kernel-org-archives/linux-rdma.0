Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797149767;
	b=LnIoFwPcp4Cnxnuhdag+YChqPkwXJomlJId4sUX4iUW0Ms8/Ek4q7879MdU8Or6D6vo3
	 uie74AiWhF/Zs99ur1RqnUDv0yPuvdxwzD1OWx+ehgEPLluxyFiWUhbysckjQwGrr/y0/
	 UdZMByERoo2uttm9ItusrJhwFjhgfil8LDNXE0hXqVkpsrc8OgLXvfVDgypDMCBrMyoOt
	 X1NoDpNdJPQElvtio69fJOLA2Ji+XaIM7jjh8nfUQd73r2HP85bHAsUapBqcEgeJ9lgvf
	 L2FbDu888KE4xaPTUn0FAud73rEBT/+NsVR8jb4LpqH2UVoji2DUgvnWK88/HS5rDeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149767;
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
	bh=CFefjZdUBLxZsNa7Dc98NXlntEXXvM/xGbVIn3LBheM=;
	b=FdzHQakIQhMKsy7pxGvbAZWym+MgLrvH4fNKuuQbsYQIcIeFpiWFAECTyAEjZpONaWwZ
	 y665BVheGcIGmkhOItXctZpELTNQSpQ8kMG9f/V1MQWsXUSbPPUd4sZS5pflG7PfXzpgY
	 23VAV2zvpqo1PDD99mHOjjsYpAvPLWy7Sx4dE/Flt66lXTyLzg6NILLpgsOHEo2nerSMj
	 kir2mN7z5byOO8cX45jpNQczysSpkbtb5pUY+UBH48yoo93NHmKQ8d8cEAh+6dtDrDfVi
	 KO8euBipHH9bFVzDEd/8m1SbooLY7PPTty8IqoNUepcP0wBtU27KKhmI9NEfp4BryBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JIfmQHhq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013051.outbound.protection.outlook.com [40.93.196.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AFED606A31D;
	Sun, 13 Dec 2026 08:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AFED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JIfmQHhq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tdo6kSoQuRM/IVHuK/1t1lUaiynEZ/jXnAhJsDWOCU/9gTcG9Eikz3geMNptJ2JttA1UH6hfkWnoJwzO1ePfHQatsaCPTd1z6tgFZINwemK8m7+UF8hpthX7ywyMO2JTzsh04spJAIm581aBqKodpHnUYdnM/KSQ1urw/06hCsWz6r+GN471MuKplWesB6NOcgNBrZ4hQ6qdj9CCYULr+C+Z1L+vKjvBDHUiSjTKOirQ8UBOlcDheXZZWYPKX4CIPcKC9EZiqa6ws7eBYkbYMBHp1ZVFXQOJVwq4Xuofza6um/Bg3sKYiFQy6E11oc1peqp0DaI2+5VCx0HuwbXmTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CFefjZdUBLxZsNa7Dc98NXlntEXXvM/xGbVIn3LBheM=;
 b=qS2loNBvY6s7YDoGtii1facVGVjU1wAekH8jIJtBHgyXhKOGmxwlEpEJOveoL4H1iHKl6tIPiiuVZL1vXergEcUeAPXcJDK9KqhncrQTAgHBO7IJijKevFjII33esevHetBTef7SGgX8TA7vkRYd3JBtWECBfnvg6XjWdwtQJapXMD0/TEqEhViPcW/C43+zNfNWJHN3W7nvwqDkH8tgUdHotSHY+3N7LeSZ6W5RGg8bSnY3lzGbDK7Y9Kynmm7P3bYwk7vuoQGVQE2O/bHPYT+drG710+at6v8El4dgG2bjKD+p8AnuRK0Vz1GgneD7isUfgMqweOR+Lamzb4LddQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CFefjZdUBLxZsNa7Dc98NXlntEXXvM/xGbVIn3LBheM=;
 b=JIfmQHhqyyphlQjOXGlhXHYn9EekzcMRn+pckS+1q2owHB/kZZGChdspVc1r4F7+KTwKF4LEe4yHsReOZaogyl4tfnkre4YsBd0R2Q3rjarqAI6fzx0joGab8RP77X2ll6gjhJpO0q41ALTEb3fh0UrINsWGENKHVqQxztp6rnrwqmotv8eAHt8U670mHxTv7fXCR19EjQTOuuA/emNc9d9a8koferyEiQ4R3oFBxYEYtJyIzIG/XckSXVvHjDXtVbBuc2Vq2lGNLYNfgfGkjYtbUFjTETEvTNuQ4Hfcg8Gj31wHCaQ9awaJ/yiAobfk3Tt7FIAm60NMCSkCI4bTHw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 by DM4PR12MB6496.namprd12.prod.outlook.com (2603:10b6:8:bd::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 08:15:57 +0000
Received: from SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c]) by SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c%6]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 08:15:56 +0000
Message-ID: <4f37dc2b-3389-490c-9974-dd9ce1f206b9@nvidia.com>
Date: Sun, 13 Dec 2026 10:15:52 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] net/mlx5e: TC, Fix CT label mapping leak in NIC
 flows
To: Wanhui Fu <fuwh1120@163.com>, saeedm@nvidia.com, tariqt@nvidia.com,
 leon@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261213054248.926697-1-fuwh1120@163.com>
Content-Language: en-US
From: Mark Bloch <mbloch@nvidia.com>
In-Reply-To: <20261213054248.926697-1-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0017.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::7)
 To SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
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
X-MS-TrafficTypeDiagnostic: SA0PR12MB4367:EE_|DM4PR12MB6496:EE_
X-MS-Office365-Filtering-Correlation-Id: 75f9d5de-b91d-4a30-981f-08df58f15030
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261021135927099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	AQL9z7ICcAWbrRg+up9KRi1Hm8LOOJB6Ugz0KwcuLoUxkd5f0nTRRV8F+35Z99brLq8IfNIRcx96Mx13EAuCcyiq2D5yZG4fnpZaY5oKnOd/QrgaBSqvLmuf/YfZHejHqjLDVUTEnTl4Bt0iniPVHEb7EeHspdHckfXadBfKU7KYfgS+l/i6VXV90xZBE655H/rUfb5VBNRTcqwkgcrdzQvrnpelWQAUGYTkniCOKd8Mm8FSOXJDxFdSI7m+x8e0pz/Vn3toDgemVjn3B15dNK6TflBf5lH/fVY7ySjmo48yheyFr2HgC39w7kR6Bs41g8RLZSQojwo9kQDFj0w6dsNKzfsln0ZgkQSfs1krU3tMq9LOCyhc6WtCXPfYk+upCvO08I5YdhB88HKkTAZsVSDKjn2UGucS4Os5UGIWemwuyrcMoktAAP43hbZEuzDIRKFU0SW1eNJnZLV71YWT8yUuNCrfUzV1nj4fGVDWQFxb0OSqxz4q9zwY/IO04SqkHCG4GAKI9KBIRAQl0u7FjG81DkqeOqPiETTgD7/KKeXU+b2vl4WYAMknItmCFIFTbJKpD11+eE3IzAf0mzZWcPR2leX9xtEXaMPKexKN67bS6QmoMa0scfI8HLzuD0fP/0ZJ9UMt/e/eViYgv0wRLpVEKUQix1b16kG/jmdcxm4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR12MB4367.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021135927099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YkNuVFBIUllIcUlIQ2NmM0VCL2lBYXpaOHpOUGpLS2tYY211TWVXNTFaVjNs?=
 =?utf-8?B?QUR5eGJkeWxTWlp1VDhwUEh2dCt1Nko0WDhVbWxBV081MU1vT2hRNnhvZ1p5?=
 =?utf-8?B?SkFyTEgyNVUrdVVvSVNab3RrNElPR1NmT1dwTmU5aTNMYks4ZE54SjhNd0hQ?=
 =?utf-8?B?QjY3RWdaenY5N1JnTXBoQm1VMFMyR3hCK1d5SEVsL29POG03cGdRTG80aWhk?=
 =?utf-8?B?Zk0wOE13OG53TEZlTDltQVhpN3cya29ITElJZlo0RzltOVA4bGtuTEhTSW52?=
 =?utf-8?B?ajd6cHVRMkhTUi92REEwbk1qclZQSUU2bEdoNEU3Q0QvRG53NitXcUYwTmF5?=
 =?utf-8?B?eWc4NlMzVmNHcUpYSTZaTk9pT3l6bSsvTnkwSjJ3cDhKakdqRjdWV3NHN3NQ?=
 =?utf-8?B?MWU0b2FHUFdpOStyQVhhUVNrT1IrNDNJa1R6SjVMU0MxTkUrV256NHZpSUlC?=
 =?utf-8?B?cGVZTnhIeUg2VHBNaG9MblFzTVF3Y3JIUFh6bTg3TkhLeVdsY2hXSTQxNGlk?=
 =?utf-8?B?VGd3ZkJKekk1cWNOMXVCdUNQc0ZnVXk4S0Rnc0J4NjJsc1J6MEZQRG1iR3dO?=
 =?utf-8?B?VnBrNlJsQXBycjJvNjVKL3ZTZmJKK3N4MDdwZWt3Wk5Cb3JIejNQVWpEMVhp?=
 =?utf-8?B?a0tOYkd0Um4xcTJPdXBMMjkraENNMGljbUFhYnZZbWZOc293c2g1b0hCM1p1?=
 =?utf-8?B?ZTBYV3BNSWR0VGxhNTl2TUR3YkZUSlVUU1dMSlRoVmVWWGZRNERCdkk5OTcv?=
 =?utf-8?B?VWYxUkMvSUY4c3A3N0VuRWUrK2hTcjZtclF0TFN3Rzc2cE9sM2ExK052aXVO?=
 =?utf-8?B?bUxla1p2R05IOTRiNW9NLzZ0aFBEZXpCQldIZElRY3lMVVBvV0djOUtjT0N2?=
 =?utf-8?B?OGRxTGdubC9ETkFNQjJXQkVDYWdIb3l6YWpxcmU1NEt5WDJ2ekpWN1BNWFd2?=
 =?utf-8?B?bkJDYlVMOTZNMklyTFowWE5xNXNNZzRvdGVmK2FtZnQ4ZzE2TGNHemZBRERz?=
 =?utf-8?B?QmhCRUVkNnkxNHJyWWxWS25OSkRxbGxMUlVDQmNMSmJGWldpODFGTUVkUnhs?=
 =?utf-8?B?MUhJUE4wQi83OFlDM2dRdzNOVXMyTGZoNnBORWdBUllkK21qc0s5Mk80bmxG?=
 =?utf-8?B?cVRSSkIvNDFXb2xwbmxLWGhuS2tvemNMZ0RWV0ZyeFFUaW90b2ZyMGFGSHBm?=
 =?utf-8?B?M3NTMzBUTkx1c05Xb2RqeC95azI2VWRXQTRiWTBXeVpheXhXWFc5WDFjQzQr?=
 =?utf-8?B?WkhwN3VRUVlLK1d1WnFBOXFCaFIvbEJMY0oxWHdhdHN6dk9yc2xQS2hnbm83?=
 =?utf-8?B?Z1pPQ2RTUCs2OU5OS1NwZjZjRFRBeHFuYzI0Nmg1R0pQN2J3STd2UTFNRnpx?=
 =?utf-8?B?UThSdk5EUDZSR2pnS2w3bktGOU9taUNtbWlCUkVhVndETmRPbmsyTzY2YkpM?=
 =?utf-8?B?bWJxZkk5akl3TTYraUI5cU5nTkNiMjBBc052TTZyMG9GMGZpa3FGVi9sdCtl?=
 =?utf-8?B?VENqVURQVVliTE5vbGlLOHFDeUYwUFZ3akxZMXhVVDAyQUw4cmlFYUNOQm4z?=
 =?utf-8?B?dVpFZUxXUWtNZE8xTDZCOVAvWFRpTjNwdzBENDE3VHZYZXY4QmJmZHpQdkhX?=
 =?utf-8?B?UnN2djI2dnJNbzlaK1AzWm4xWVBNZ3hQU2Q1Qk12NHVLcXRnZVY5M05idTFm?=
 =?utf-8?B?bXN4Y1BMSUgxd3FvSmNPak5rb2lvY200T0VUcVdFdzZiVGljT3lncmpncFFM?=
 =?utf-8?B?U1lzMENDT0xLTDFYTE9DZFZZOXZPWmZnY1h0V3BWUERiK0ErK0dCakY2Q01L?=
 =?utf-8?B?bFZRYzdKYnBOaGc5bEJRVDFYZjRjcm81WlpSSVFqRCt4WmVmUHo2N0t5a1oz?=
 =?utf-8?B?L1Jhc2FWOGNMSVNqdTRDTVIrbnhyZDR5dWJlMVY5ekVTZ0Z2TlVmK1BHNUkz?=
 =?utf-8?B?UkRlRzRaTDJjS2pWWWZYUGpyaDc3QjBMSFlDbmdBcElpemp0MTFUZE44ZW0w?=
 =?utf-8?B?bGVBRHRleE9ITGNsaHpvL0NzRGRWSXZFcVBwU0NwS2JRVS9Cc1MyYlkwSlFI?=
 =?utf-8?B?ZVRQbzBVUjQrQUs3M1J6aE9IeUhSSjVJSUpiVFpKMGNUYkNQdlpVVkpvTnJL?=
 =?utf-8?B?ZnZwb3NKYllvV1hYTWVpbG5ObWFVdGg5SVBCcmpBcVltbVBxQ3FlbUF3TWtj?=
 =?utf-8?B?WVY3OCt3R1I1QTBwWHJOSFEvZjg5OWpkeTdsSStMc1RITzlCR0dLZ2x3T0Rp?=
 =?utf-8?B?bTNGVTJIVmZjaXR3VC9Hd3ovSmFsWXE4VmV0UHQ1REVxK0xJNnVad2FMbHZz?=
 =?utf-8?B?RWlhOUdXSVd5N3o5WXdYV1MzK2oyS3ZKMVV0MEJOT3VTOTN6eVFjZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75f9d5de-b91d-4a30-981f-08df58f15030
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB4367.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 08:15:56.6575
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TnKRxMTxVRGoS2NO8dWxB+FjuJhAxKnMOT30sSpl7dnVWxbeYot6NTa6vvXffjEZHpazmQ9Ibc3sq8vUCqWGFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6496



On 13/12/2026 7:42, Wanhui Fu wrote:
> mlx5_tc_ct_match_add() takes a reference to the label mapping if the
> masked CT label is nonzero. mlx5e_tc_del_nic_flow() does not drop this
> reference when the flow is deleted or when flow setup fails.
> 
> Call mlx5_tc_ct_match_del() in mlx5e_tc_del_nic_flow() as done in
> mlx5e_tc_del_fdb_flow().
> 
> Found it by a self-developed static analysis tool and compile-test passed.
> 
> Fixes: aedd133d17bc ("net/mlx5e: Support CT offload for tc nic flows")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 142cccba907e..4056d8b73272 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1456,6 +1456,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
>  		mlx5e_hairpin_flow_del(priv, flow);
>  
>  	free_flow_post_acts(flow);
> +	mlx5_tc_ct_match_del(get_ct_priv(priv), &attr->ct_attr);

mlx5 supports flower in NIC mode, where a user can configure TC rules
on NIC RX. On a change from legacy to switchdev the driver deletes
those rules when it cleans up the NIC profile.

At that point the eswitch mode is already switchdev, so
get_ct_priv(priv) returns the uplink's ct_priv, which is not set up
yet. The reference is not released and still leaks.

This should probably be:
mlx5_tc_ct_match_del(tc->ct, &attr->ct_attr);

>  	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);

The same lookup looks worse on this line. On a
change to switchdev get_ct_priv() returns NULL here, and
for a NIC flow with a ct action mlx5_tc_ct_delete_flow() then takes
priv->control_lock on a NULL ct_priv.

Using tc->ct here as well would cover it. Should be a separate patch
if you don't mind fixing this as well.

Mark

>  
>  	mlx5e_tc_free_parse_attr(attr);

