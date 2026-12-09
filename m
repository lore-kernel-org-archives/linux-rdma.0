Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842198;
	b=q/Ls0HFKsyjjBxkcw3kxO+d4S7PSU3rLrFLAHG9I+LN+Cqa1gso1Pm/VjJfHnPPLNin4
	 GziUjvlZk16mP4pR5d1YlgcQuZUI4T4EE09aK88WfjXjxbB59SmgOVWyGvNPnzeTnCCBZ
	 yVQsn0rTJOMO8CzUOJONUG3YuUAENdW95KjWOsKXFolXko25e9QLmnc0LSsGrlNWO1+hs
	 ulP/OM+QvjHtfxhsm0lih6gvbavRWPmvBKfHGk0SnBSVCxYTf2qZ1U7CbFaWq8t+cyWRz
	 sNsbS37ezRErPSNTqeMvgms5VFZlLdnFqMF+SMBP+rmCJziBpXCT2ZJpZi39BjBdaaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842198;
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
	bh=Cm0NtOoFsG7WPlzkTO0SnyyiDIUnWzyI9ppWd4Yk/Z8=;
	b=4iFz9f85xKKQuuzB1XwPi9yV/I7+CD97P+Oroz4MLQnRIRx0XVduSPtLgvQiBNljnQac
	 Vi3m52o6qdibkixTeVCvs3TP1oUxHPX42qNyPYEwN2S2Q1KtHYIlH3tUQ4+HCUZ0lTp0n
	 HgvMptaGHwGc6nsP7F2/pNURJpbAPm3KzfLhXiaEmBPyE33HH3kNhHM20ByM+XsbA23/j
	 kb84CO/8ThwF0cPOYU2g2ICOGMVu5JA3UkfMpMYgjRG61QcCNIBKQH1XQGuOWUDDautHE
	 jUf0GfYWg54I7twX1u73eo63FzKNCpehs1U4iFclToENmGnhR6imROszmIBYZHBmCrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZeZfsoUw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.36
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011036.outbound.protection.outlook.com [52.101.52.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA79D606A31A;
	Wed,  9 Dec 2026 18:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA79D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZeZfsoUw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qwinMm46pW+iFZ3KjCmmkJeXg0TOwLhLynB+2ox07Zzz/juRrY1r6aTBj+TKD1LoYEz6TVGclrQgD+GzD3OuYgxc9VXIXtQjIgRtD4oKj+2R4eVFVHKBH0A3nnaUxgGL01eAzqzkGyBNvNfyWBaOuaki90Sq8gSXjpPfqQMi7wLzdG3sN80qKkZdFNW9o0mlkUqG8mcwFtQ0N1il2bkiwpkIougnfS+BeTvXHpHlW0ruwKFFjjwSUgpVHWkGjDN+yH6fJ1flX6DTzVh9EfejfhmPwPVxuzlzCWX7vtVogYOqyVrYQ+ayOZNPF8xf+IZASLzfBX4Dxwp+pIaC4KqICg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cm0NtOoFsG7WPlzkTO0SnyyiDIUnWzyI9ppWd4Yk/Z8=;
 b=aCUbaMiWOUpgFjXdDksI2N/75KWunfmpzhlJOc3cSQTLhw1aFawrg5/74bpV1sNENAQCYVGb9WnF3gOdilBZ9fS72NzUorXf9jkhLyPNFX+HztOZytj+Te4XZAh3i275O48APyIbXuXhDpagV6iINre9hGiHVsZhK3YDw5oFi2KWnPbpqbJRNm8kyA49BunhQ8RIqI8IjobdgUREGWOjKwugcoAeYxdGO76d181SxK0l4Z6Dm3b9KQbA2j7Xy37sjYEcVN7fzDYNIcq2C+9GjDYididxczZnW1NXjtnA1GjL+zspDsC61rLXVPxLvfPMt3eYELrK/CzIsFpX9kypPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cm0NtOoFsG7WPlzkTO0SnyyiDIUnWzyI9ppWd4Yk/Z8=;
 b=ZeZfsoUwIXexoAbUtSu8Ec0E7zsywYSM5QtVZ9rShoBf7WPSkY+exq3M6yLGr+939FUBnOsfnd0jTOtTKIYg1rzNnbfZ4Vn/LolL7DjEwa7HHCBJuPrcsk9yefjnKONeDlc2ryH0fNqOC/CMHMR6eQZpKiT9nCQKWPvDZn/aClXvZmnpdHpbRjcFei+DpejnWvNG3aP5pASk41KocOaz8+kG151umn/HzpVxTJyMbu5FqEe9To9tjXkQuh54dDQNXvTVQmtuYr/WWh9Me6Pm5hOznKaI2boK+gp1OkhMf4TIkEadfp6QnAifmWqws0DkYGhjVi7AiggA2Z/86QFpcw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by PH3PPF0DA98EFAA.namprd12.prod.outlook.com
 (2603:10b6:518:3::204) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 18:49:55 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:49:55 +0000
Message-ID: <a52750be-923c-469b-b4b5-8d66039406ee@nvidia.com>
Date: Wed, 9 Dec 2026 20:49:49 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx4_core: Fix potential special QP allocation
 leak on setup failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, eranbe@mellanox.com,
 saeedm@mellanox.com, talal@mellanox.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204130524.2418940-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261204130524.2418940-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::14) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|PH3PPF0DA98EFAA:EE_
X-MS-Office365-Filtering-Correlation-Id: cb06f2cb-53ec-4355-a884-08df562536f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261021121427099003|56012099006|261026121527099003|10067099003|261022105027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	243DTFp901WZxtJMc/xJIM7x+Tv6R4rhXZGCIsC57kqAD8rPbdibhvdxELfs5xcFI5Y2VeSxTacaIYN4n0cCQ581GWRVDZemKob48CLSZjk3Z3Lwvn0/sCNgJMSST82K3UkI+Q0t/CnTM/I7+xK+60j6Mwnw1uP654EPuQonWIGLBjQTjrkK0ArB8OdT1thcSIsqROLOmfmOuuF5iu/nzWGRXiqg+fepVdT0QVx15j6D5i0EQjSvrSeVzlsUsOg0KLSq4YX6jTxMepiZZ8WySAdHNhyoRQbOetWSe+L4FOk5YhufzTt9fKHZ7J+Pr0rVmylxWtEeC/js5b06C3dPbor4OgKLnxw1K9wYfy6Hi1euoeojeCl+k3pfcga8L3NclTR69X7/akgpAT0YXslWq1CBwc/dPinfvYI70zuO+AMBpxcYl1S6In2bB+c9jIOR9jgcSoUIEeo2n6ZqQIyGA5UXUkysC2zK2xKh63pKm0sOq6fYsubz6TsaF8n8QRstFvQVSuZQPUmUPtjOlkGbYij19XK/xpkerlYZsr3ZRmAideAnfEMWDfUPh2OJkjR58ZTa7/ddTgooO3s9HgdDyLXLx+yy/0iJ6lzRLA4OVNSBwX94dvnS6fJmNTOC20qTkSkt9JOl7D3jd6cyuwdWqtXVSIQb/5TrH+q8/ngbAJc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(56012099006)(261026121527099003)(10067099003)(261022105027099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TWhzSkRoa0R3cHNjaWtVamc5eWNhbGZkcUZDUU1qajkxMlJsN0N1czRoN3ll?=
 =?utf-8?B?cGFlY29tODd0MzFVZUQwcmJ4VkJEeUVCMlpvT0REMExYZi9nK3dtS2tGeFBl?=
 =?utf-8?B?bHNQQjZKd2tBT0pISFZjWjgrQ2dFQjEzWk5qUXNOZ0Z4UURnWnN0ZGh3b0ox?=
 =?utf-8?B?MnhlaUdodkdLMkQzc1YxOTR4djh3K3AxK2thWUkwM2FlbjhsVGw5ay9WMDZC?=
 =?utf-8?B?SytPaEhKVnhpaE1HWkRqQkhvSHcrN1UzZ3VnZEFpTWFlNkNtSGx0L1hzNWdY?=
 =?utf-8?B?bUd0NzNIM08rbC9Oam42bi9zMndQM3d0cGJReWJzQUZjTVU1RHpWS212VDh0?=
 =?utf-8?B?M3VBSk9EcXRRQ1diTjJoNTZYbGtGc0xrWWZCOVpaeTl3VVFYR2FEZ0h0UTZz?=
 =?utf-8?B?cGU4dSt6U3hEb2hPcGxnMFduNVFxZHhWQVFZbGN5YlkwQ0lIdm95QktwRWxj?=
 =?utf-8?B?TnpUQVdVRzNJMGJxcVU4bFE4Y1BZY0NNZWNXdDZxdk1QZ0pVaE9UTTJjcW4z?=
 =?utf-8?B?NHpodndYZ3NQS1RDdWJmYXJEa2dVRWk1eGNDaXBJdlRRWDd0cFN5WDVQZlky?=
 =?utf-8?B?cG9rK3RqVncyZmwzYlBhcmJtRHZYbVJDNUJieEpTb1J5Z20zMjZ3V1N0SFpa?=
 =?utf-8?B?Z1hiellJZ0FnQk1SemJjRGJxSXhORGNkY1J0d3Y2YlhNUEtNRkR4ZkJrampm?=
 =?utf-8?B?ang5S3BoSnpQdzg3SmpvK3pieXFMNlJjdll3WjZRNUNYbjdTaExoZWNzR3pa?=
 =?utf-8?B?cVpxMzdMM1JVcmpCS3dmT2tKcm5LL24velBOcWpXc2tJOXphQWU3Y0xwS0Qw?=
 =?utf-8?B?NmhHVmtYSnVXSDlFd1Y5djFOQmN5NzJPdThWbnhpS0M0WFg2R3JyYTY2Qndv?=
 =?utf-8?B?NnRKd3FaN2paMHA5cTl3WFpKOWNwb1VPbnZzTnNOWTJsRFNOZzRrOGhIOFNn?=
 =?utf-8?B?OTVUbXBXSTU3WnlhWmNIOVRJdXo5MVJSV2JoTmh4QTFkMWN3eVl3Ym5NQ1BT?=
 =?utf-8?B?YzY0K3RRdU9TQi9GckRQQjA2SGFnWlhnOUpxOTMweWtLR3NValJYM0FXTDlW?=
 =?utf-8?B?b0kzeHhlL2hqVVlqeEV3UG1uWGlYYldoMEdURmduRWROUnJ0MThjUlhyT09z?=
 =?utf-8?B?RnRCUEZSS20zNFJqeFB4cFAxSGRMSGVEcUFteGlGVEQ5ay96VjJUbTJxOS8z?=
 =?utf-8?B?TFhiZnExNlVwckVVSmpNREVnaUR3Rm5rWUx3QnBpbC9oR0FoTVZ5b3VYNkJo?=
 =?utf-8?B?em5iNWs0eEtuckxydDFsQlpUVEkyM29uUDBVRWlvZWlQWUlXTjNTa0U4WGZE?=
 =?utf-8?B?U0w0NXpXSTNIV1BPWTByOHFidWtCL2UvMEx3Y2NkSEs2YW1KYm9BeXRZa1Zt?=
 =?utf-8?B?azZhTUJQKzZKaU9jR3BaWktKeU5IVXBVQnRQcXlIUE5VaVhrclRhbVdnWUph?=
 =?utf-8?B?ZlNZT2R4Rk9GVjlRaXpISUYvd2kzWThBT0QvS1lKWkUvZ05iZEw3WHo5Ty92?=
 =?utf-8?B?bEtkdll1UWRQL0ZMSkMweDREelFpd1dkL2g3QS9yakt2MGluYUU0dWU3V2xa?=
 =?utf-8?B?NzlnazhCNC85Q29FdVBCWVV2VTNpeE5DdUZDb1Q0OGIxMDE3QnI3allxdXN5?=
 =?utf-8?B?TUE2RkQ2bXJlQWVSaTZRUm9QMXJ0eis3RHRIMHd6OS83Kzg2bHA3SlhxU1RV?=
 =?utf-8?B?MXRKbTZZNnVuNU12ay9SL3ltOFdhWllwWENEWVBqa2xrZ0F1eEhYd2x4Um1N?=
 =?utf-8?B?SVdKbWN4MGdlcWNuaHgyRTdaNFBNMW8vdWF1emZwVm8rK05EeXcwWUs5K25P?=
 =?utf-8?B?RmNDcld1YnhqcnBqL3FHMUVpYjRDZ01pcDhCdVNJV2VBYlZJWDEvSmlCNTBx?=
 =?utf-8?B?K09kbVAxRnNpdnh2dkl1elBYbXRLaXRSN0lSNDhTS3dNd3JoTUkraldEYW5I?=
 =?utf-8?B?SEY2QldNOXFIR0dpNnlYM0tpekYxeXh5SlVKRlN5b1lsbTJkVkV6UkxWc3hK?=
 =?utf-8?B?cG5HUGlGTVljdkhhdEpYaUtTeHVGUnBIdmhVNVJwREZTamx2YlZ4K2RHQ1Zl?=
 =?utf-8?B?MVo1YlVWcmY4NXl5TitTU1VkUEk2b0hZcHUxU010REZUcVFzR2FRMVY5dllC?=
 =?utf-8?B?cVA2N2FPcllXYzZCcVNzajVMaGE5NDM2SW43K0V0NlllbEJESHBaQjVTblhD?=
 =?utf-8?B?bUp3TkdueWFHTkJtUHZYVzdDWUg5dzdyMnlaNXRnNlU4aGVlaDJPaGxtS056?=
 =?utf-8?B?VWhpT0Z1T002WlNHMGtzbmNpYVdFQU1LM3BPakh5aXB4QlRYWkdLZTBHMm5Y?=
 =?utf-8?B?ODJJWmlEYThFOXJmOThLYUZUdUY5Wm9oNi9zNHdsRHJxT1dOb1VoUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb06f2cb-53ec-4355-a884-08df562536f5
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:49:54.7561
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 36FnRTz2gQJxgXW7Ry8NIBgDesuMXBBV69CojPoL+VmfEsp+5Q37yBn1Q8nEPBlxqWMW1jRBJKjY5JZNExmpDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF0DA98EFAA



On 04/12/2026 15:05, Guangshuo Li wrote:
> Multi-function masters also allocate the special QP capability array.
> If later setup fails, the load error path only frees it for slaves.
> 
> Release the array for either role, as the normal unload path does.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: c73c8b1e47ca ("net/mlx4_core: Dynamically allocate structs at mlx4_slave_cap")
The code change is right.

The Fixes tag is not the right one, though. c73c8b1e47ca only moved
the existing kfree() calls into mlx4_slave_destroy_special_qp_cap(),
the slave-only condition was there before it. The PF allocation was
added without a free on the load error path by:

Fixes: 47605df95398 ("mlx4: Modify proxy/tunnel QP mechanism so that 
guests do no calculations")

b38f2879b7d2 ("mlx4_core: Fix memory leaks in SR-IOV error paths")
then added the free on this path, but for slaves only.

Please fix the tag in v2.
Also, this fits better in net-next.

With that:

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>

pw-bot: cr

