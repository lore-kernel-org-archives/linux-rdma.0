Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795895264;
	b=c0Ebb5n83ywRQ4elBewLkBIdfkzRD0sVidj8HOwf8yMHIwcdAcLuSX/UzFO846+KcYgz
	 /Ea1G54tcNetsdR/33nFbdrhaY7pE7y6hwlBS9bVlyV1oLq8Gh/2yAcoT3perVYtvKbXR
	 KBp01y5ebULWCrJxFvMnyx9kaNIZs503En4FNwHd5hO48/KC9X0lIrAVd//uHIefku8G+
	 GknqI1XfHNSuU+h9VjaadK+NTrvz9xuJqYn7HmZ5u/LF9JU4eHGbf/9WT8tPC2BqCgY7e
	 5DkBvdK3L/OStQFfoWzE22940LmYhKqLB+/QAw8okXF8b+zWXD0RjCmTlcV/DiTqSLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795895264;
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
	bh=h17erE1NlYUVyjw43bVkP/xzds6A0rvUe3RqMRwfUWY=;
	b=NKcFwkTVFvhhZYWaNt+4I4z5+0aTGfACZYERgm8GXh73DDqVeTHJNezkt7hNU75/Ln6U
	 Gbb25qd1CsFcjcVQmH+Yl62dRQg/IPoNqEU3w6HCLOHLudwzGq0He2l9aBDC7+mdEyWSE
	 4WtZhN7iG/wWLfxUU8yHO2k6LWtjin/0ne/h7bvKKwEAIUgnHiL//ePC3tfyv9bTaekb1
	 NvkxIm+2HAdDaT2+eqGx+j2QosqSze7iQNVV0Yd7FSnoeBESplelu8Uck9C+vqTOCbpt1
	 K+gc+yG73bA5mqc1xJg7nozFvvSOicCoSusY8EPqddlc8TP+pwtb6iADpBMTVZUM1QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nMndaBAB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.24
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011024.outbound.protection.outlook.com [52.101.62.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D2A606A31C;
	Sat, 28 Nov 2026 19:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D2A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nMndaBAB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GsklkQyRV+m41povyqVgfzzzkaQdntXD73zboSCSSbyavaSZpK4/iWKFnIdIhxjQJMzt90QzQjEsMfR7rm1MKTYTEsDkX8wJ10tx1aUG2wpzTFm6KEZAZbKtzx0AbauzeXydNDphdYNLb3pDep8eSzgbMkiLRcBQ8/vJGPiGMGgBZ/YEeWcy97F++u0ae6kI1KqXSbNlnUvjTrvSPQWJJWFxoZb8hP0MNFCUvXYvIiK+XWBxSxExNGsNfs93NfmZJvXFFoGInRMycPROPMeYVrXFb9k3KfuevPd8Rs6WgFDs3t+aq2HGOQANQgjRakyWj2gGTm6Jr7h9nJuP1EWoiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h17erE1NlYUVyjw43bVkP/xzds6A0rvUe3RqMRwfUWY=;
 b=wMP7GTb0DGGGOhBByDqFKDBpBQsHvWobF7BPFbNY/ZyS6czdp68Y7eqlnk0L6heNYt9NnoUPEn0WeTQ5mk/ee9cjZZ85/BmTSsb6ygbFA8orPrQXNcopMGHveRZPRNVoPYUdxfMp/AiH1N6vlH86ChTbCI53FVPmwN9V1CTREpcFG9iy8xNXdL836beRhFf23T6yqOkNJ3HKLGeJnmTscFYc/7i+7wDxAMhY5RmGqf4Jo8DU6VJxvaIUVHAFQu71ILjiqwNMIitf8aqFtdL7IjFOQeCSQUFFLXOKkB/vedDWzxIS0Fko1SLueyMdOwDRWA8k+J1V4blvQPcw4zvPgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h17erE1NlYUVyjw43bVkP/xzds6A0rvUe3RqMRwfUWY=;
 b=nMndaBABg+6KO5km/tbnZTUJkHz6H74gBnJvUupwv442bMzQ4Gs3veWNC8Ur7FPpjALytlz6GTR559jcV1olXCXRmyOD0nVN5OGNSKiJfJvhNt58Rpw4bUtkggUQfZtLlyRP3k/JOFExqAwgb4NKTm7PjZxJ3W5O94sfI0h7rc+4qVFk/3eoHdBiL8LNa3mgIjOz/nHC8+kEvJvOLNsj3o3eiwr8qf8kxwnVkvLIkob8MBs3soKC51HESadN5DiO41sB8idQCP4jDeOt0vvCpGTXGxNShWXk6th62qIauDJM1oj0gWfvJj9AxAwxUM/InfwWq7ljIuf3ITRRb9ZAfw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5873.namprd12.prod.outlook.com (2603:10b6:208:395::20)
 by LV2PR12MB5773.namprd12.prod.outlook.com (2603:10b6:408:17b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sat, 28 Nov
 2026 19:47:29 +0000
Received: from BL1PR12MB5873.namprd12.prod.outlook.com
 ([fe80::e8aa:dc7d:992f:93df]) by BL1PR12MB5873.namprd12.prod.outlook.com
 ([fe80::e8aa:dc7d:992f:93df%4]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 19:47:29 +0000
Message-ID: <3f6fd2a9-e343-45e9-9311-d9c1f8a81c0a@nvidia.com>
Date: Sat, 28 Nov 2026 21:47:22 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5: HWS, fix action STE double free on rule
 update
To: netdev-bot+sashiko@kernel.org, acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, moshe@nvidia.com,
 vdogaru@nvidia.com, netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261123221310.4045513-1-acassen@corp.free.fr>
 <179556046979.3135.2314506196260150359@kernel.org>
Content-Language: en-US
From: Yevgeny Kliteynik <kliteyn@nvidia.com>
In-Reply-To: <179556046979.3135.2314506196260150359@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::16) To BL1PR12MB5873.namprd12.prod.outlook.com
 (2603:10b6:208:395::20)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5873:EE_|LV2PR12MB5773:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b5b9c54-a0a2-48ad-79d8-08df4d886f33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261022113327099003|261022075727099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|22082099003|18002099003|11063799006|4143699003|261009223027099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	pIxUGUJIhU5hQgY1ofuYa+vGw3k24LiYMDTk65g+fH5h1HlY1aZ01iGKZiZ/WVjseL5ZRat9Zqcf/IPsRrY7k8TxrdE9CjSSUiqAICUf1vB3lkrNht8G9MSZ04Du+ge57n09IsbpGo92D8QaXZMQPo0ArpCMtjf+ZXDgapUMrNtAqR8WoBX9hKlioXlP7Yu0HaR/Zrn6CuWi6WVMJpHE7vndlbOYfqskeqcpiphiPIPztSAGk7c9aBVKSaefBF6cP4gGZQW6eKpzOJ37aWn5gCBSj6ykq28XMLQEzw8EqFKXYkUafYlBe2f3L+/Wt31O2A5D0eYhdYur5W4Zc84NN4r1RsB6ztXHjntOeSTg93+ac0NL2cNvr/SY3hOXg0U0JvtEspBqPSRqQhmHnU8D6rMMLiAL0LyVmr110TQrk68khnYnTyw6h5mHvJN0w16I7pO+OdhOXcYY0fkyAqw3RfSZNJ0/4c2y0p7jXM46ETCWxVUyZbts9QHOtY2VAvd8GQQJtgD3+vp3wwbuv3JYGc7pniixDOaYBeSldAcAmJjaTyB6Csw55rXCXG2z+/QmFMF8WE5Qp/0FpuHFCWOP0AaeFP7Ic5IX5yvCx0+Vmuqu/hiLbdFA4hXWBCGuq57nJUInEOumwbewZVz7WPqLpH9xQE/71LC5beDaxbxRIIKYND1Qpw+qQU/bxto5AjDf+BQ/uN6IGl4bzQQqRO1+ug==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261022113327099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(4143699003)(261009223027099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MHpGbzNUNnMwM0wrTmZDR1I2ei9haU5vcGtFdGIvU1g4WnlrcEtXVlAyMG1J?=
 =?utf-8?B?SWRuNmtlaFNCQjRhZkxhSXFzbm1CTDdKM29UQ3FGV3RhZlFuUGJ3TDA4ZUt4?=
 =?utf-8?B?YTVwb0dRUDFKTUYrWHl6Z2w3bllQaWpkL1JVVk9hNm8xejFjWTF2eVZxcUZV?=
 =?utf-8?B?bGs4SnJUMUM3Y3k4NU9uWlU1b2g4YkpsVDdIQ29UQTZlQ0JWRWJTYmJ4UUIr?=
 =?utf-8?B?a1VSakx0VHlrQjRzNE84V3pxVkpGNWxqWjVzcC8xKzBmTkRIMUNKUU5CVlZO?=
 =?utf-8?B?WE5aaWJkcmswWnVHaDJjZSt3cThMUDNzTTk2ZnhnSzJHdUpDcHB3VDVkaEFL?=
 =?utf-8?B?M1JiTTI4ZTllTnZ0NUI2eFl0N05QWjI4QWJWL2hjQlhxbHlaVjV2cDBDZGJh?=
 =?utf-8?B?b29OMkNneVhPYWZYSjFSVld3WmVveEkza2RNOUhlTy9FQUF2V0s2K25wZWlY?=
 =?utf-8?B?OGtaOVowcnF6VDJnUnVjdkFSSnBzY2FOWjBCWkVna3hYVjczRTRXekMzRTA5?=
 =?utf-8?B?R1Zxd3BKVTg5a2FVN2tRWllOZHFuUDkvZS9hdEo4dXUrdmJnRUowZXFueHh6?=
 =?utf-8?B?eWo0ZDNQN2NMdG93MW5zR2tYSXlCLzN1LzNBc0hYSDljWVlSM3BsTnNxdVEv?=
 =?utf-8?B?ZFphaDdFYlRublQ5V2hYeUkwV3NqLzBrcVhlZVRhQytDOHI5cHh6YUNIMTZl?=
 =?utf-8?B?RVVwaGs2Q2diMWRIR213RnNhY2xFQk5nU0orTExQWDBqNlVOK3NJQ1RDSmVD?=
 =?utf-8?B?ZWMxenE5cEVYM3FReWJpNEgzYURFTlNQYVE1ckRORnBEcEpsMWh4eDc0M0FP?=
 =?utf-8?B?VXdIRnNPYTlqUTlmV3YvNHBIWEd0Y3YyVjl0a1pYQTBjN3k1dVRIL0tTUFcx?=
 =?utf-8?B?alpTWDA3aE9FWlFUejZ4Tk1YYTc0aytTSlhKSFBJSDBiNFFJOEFibjVVZGJm?=
 =?utf-8?B?VG5PMmpyUGF3Z3lHK2pHVU1idDVON05IV09qM2VpdkZOcFRXdmNvbkVSWlVY?=
 =?utf-8?B?R3pvMW1VZFphVm56NVpWd2JkbGNYQWRiMDJoL1hsNHEwQTdsR3ptMFk1cXJm?=
 =?utf-8?B?Y2MxN1dMSmZ6YU9WWEtPZlNNbEdacXV2TkZYTktQUjBSZk5LOVBRMy9vOTZI?=
 =?utf-8?B?TTVDTXd1WmE5ekVBWUJjYzFnYitSYWJZck9TZ3Bab3VuQWFGeElqN1ViN09C?=
 =?utf-8?B?M1ZEV2pUOG1YZ0FaTDVBYnBWNjRRcW40RTB1TktNUlBvbzh5Wk0yejZ4VjI4?=
 =?utf-8?B?Wkoya0g1UUFuZ0Jsb2pYdjBjaG9LU1hnQURxQkV2dUMrMWVjM2JSNTFJc0xx?=
 =?utf-8?B?NjdLbVM4SFJNVlJFcDZ0YXJuWXdMSldaK3J4eVFGVmxrcGUrZjRtam9LUUov?=
 =?utf-8?B?bFdqbHRyTEhQZnBEWVpnM2RQK1Z3TjZVOWtCKy9EZ09lNWdNKzc2WS83cElh?=
 =?utf-8?B?Nk9qWGRLTys4ZGlVUUZMekxDVWwzRDFFM2l2VFpZMWFrVFhRaHcxZUZqaTB6?=
 =?utf-8?B?b2RDY3hHdnhFUGQxZkNOeXZYU05oMHJ6K3NIQVBxU1pqb3pRT3N3OUxWQlBh?=
 =?utf-8?B?Snk4TVFFMEVneDNaOWtCQ09IYnM3NVNHUFhUbzJFSmpEME5iNVJ6UHNXUVBs?=
 =?utf-8?B?UjBSYzRQTzhieXdabEYvTEF6RjVaenAvWTdSSG94NXpGWG1rTWtKdzUvc0ZT?=
 =?utf-8?B?bHdOS0FmNktsRms1eGVoWlhwamlINEFDTWxGNlVUeGdjNVFEcytNQlVyT0Vk?=
 =?utf-8?B?cEVCL1J4bEVEQ3JCS1N0aFNhbWNMajVvR2pPTkFSVHNMUzJDL3cyMklvSjEx?=
 =?utf-8?B?RzRVVVdURUUydWxsUWJ3Zmc0MlVUNUVLbkNqUGJicDBSNTZWcFBLekMxbVQ2?=
 =?utf-8?B?L1hHWU1TMTJqckE1ME5oWDRobjhYWUZiZlZxNEVjRlg0UWhwNlNyeWZmbVpa?=
 =?utf-8?B?aldEbjBjZERoOW5zNWVsWGNXUjFHSnoxeVdqOFloY004UWs4Ykg1cXErREps?=
 =?utf-8?B?ekpPRkt5aE1Lb3ZneGU2bW15UHpqVnMvYXR4SVhNQjNJT05PUy9JUTdubUJC?=
 =?utf-8?B?aTY1UktubXc0SG5aMkxaTnlPWVVtdUtpN2dqYmR2bUZYWFZDL0xMLzdRaklU?=
 =?utf-8?B?bTZUaWpUaWJjcGRQSmcvNVFxdmw1Y2VUaDlpMmtVOFU2eENpMHF3NzA0ZTZt?=
 =?utf-8?B?Q251RTJoK09VNDcvNEpkalQrVWRnYVU2Smd1TXRFbmJyQ3lJbHpoa1NqUFpx?=
 =?utf-8?B?RHB6aVpBK3h4ZnJXbmJldmswMGJTNWN6RmthMERpOWQrUkUwOUlFaEtlVWJO?=
 =?utf-8?B?bGJhZmpKSXBsNDFlZzdqRjh4cTl4NDEybFgzWjAzK3RUNVJ2VUlmUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b5b9c54-a0a2-48ad-79d8-08df4d886f33
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 19:47:28.9349
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rHPSJontfkQisx/hIvV28YH1s7FnQcKDz0WONDV3VzP+Y/YJZwOG6MwiwZJB0RRtIPkV4nTm0rkNfGy0fvfEag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5773

On 25-Nov-26 00:47, netdev-bot+sashiko@kernel.org wrote:
...
> 
> [Severity: High]
> 
> The subject says this fixes the action STE double free on rule update.
> Can the old_action_ste slot still be freed twice, though?
...
> Would clearing action_ste->action_tbl inside
> mlx5hws_rule_free_action_ste() after the free make every free site safe
> to repeat? Combined with this change, that would cover this path as
> well as the one fixed here.

This is a real issue, but it is a separate one. It exists since
3fc44ca44d7c, and this patch neither causes it nor makes it worse.
It can only be hit after the send queue got an error completion,
which puts the queue in error state permanently.
I will fix it in a separate patch. Both fixes are needed, and they
don't depend on each other.

> [Severity: Medium]
> 
> Does this hunk now leak the old chunk when an update to actions with no
> action STEs partially fails?
> 
...
> Would either of these avoid the leak?
> 
>    - free old_action_ste in the DELETED completion and in the
>      skip_delete branch
>    - restore action_ste from old_action_ste on partial failure

The leak is real, but it is limited to an update that fails
partially: an FDB rule in both RX and TX RTCs, where the STE write
fails in one RTC and succeeds in the other. It is also the same leak
that already exists when the new actions do need action STEs: in that
case too, old_action_ste is the only reference to the old chunk, and
the rule deletion frees only action_ste. This patch makes both cases
behave the same way.

Freeing old_action_ste on rule deletion is not safe in this case.
Restoring action_ste from old_action_ste is not right either.
Proper handling of partially failed updates is a separate change,
not something for this fix.

My Reviewed-by on this patch stands.

