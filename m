Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145299;
	b=TwEXfp1DmgPzTYNXIQKWUxpoaYSZDrzFHfwJLqEQP9SQRvVIFIzD/PuKkzf6cwZjiEWS
	 cgk876e38qFQHptjFFKvPSQypYgu2REV2aDACt/A4s+E2xeTNc2/bLTlNbVdGzslh1b70
	 1fj8FoyBoI/wbJUWMg5PMHQUqgrgqIkAYb8/fPTCp3fURuIj653AaMklVDFgtwi3TNpuU
	 DAG57yt+GbOFYKag6J2iur9a+EmPteS1lfT5XHXhBOeVO93KXfDVva1YR6G+mXx4awHHP
	 cHNw0cRXHj4fW+ax+m/sVGNy+OqRUH4frUvDfPehLp6+oVxklHeD4W/3g/51mkC2GBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145299;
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
	bh=ypBpUg0a423Vx33vH0WbSWSIQU9RiX6yq2roDgrH5Ug=;
	b=2KUpDUtQQI8ZU4Qu1KUVMnaHI2pQb9VCUA1L0XzmqudW036GfFha0bIWVrG2/iwhdj7o
	 7NfdQG9H6p5KOaTeeRXG2e4Lm0RDHUh6muQq1cAv4C85X7y8+qJK17QWi5zV7dIiDUvY8
	 zwujpmJSjuMoJr4xAACQIMKA0jxyIMciUg2+sYFITGFBfSrzKQPm4IWqkrBNuPtsaKXh0
	 DNfLs9g3Xw9xkKAnkVdqAVmS+mx1oXkS/6JofTbsGqaSnndiRuYfwtAlniqG3zc/d4S+K
	 ku/MKjZNu14L6GhD3XBB0ZhPhsLxPJqIcaD7qfksAJUjcYJMC43sC0FODLPp6J9xC2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Wsx93Gef;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.3
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010003.outbound.protection.outlook.com [40.93.198.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8171606A31A;
	Tue,  1 Dec 2026 17:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8171606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Wsx93Gef
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OuFNvmLMu5cEHlPJGzT9o2RTX5Q5TXI5KyU/ZKcwIUvwRKcJBkjk+++NtYxX0yG705KH3XV+hgL/+ZUwQQiB66F0QcY2gMCPRdb4Khmg4rbsEyBntw09jDD+0WuTME7LAOdMLmkwtEP84RqJwPWVnzWYY4jJDCysF9dKvrZOcjasDRdjbn8Ek7DvLZS+379eIPCuZ0RLJikWyUi1FYt9Ql8LeHvIS0BP4XPPzyEaU20wdr6aVNAa58y0gvfbFjXDJCMmodVn5d1asFP2fes3F7K/luuVNSRngKFxnozc68qxMlCxQKARXo0PioVGdQT8CdrxuONPXcOBTxSionYQlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ypBpUg0a423Vx33vH0WbSWSIQU9RiX6yq2roDgrH5Ug=;
 b=k+RakHXr+U5QjJ8acG3HuxGrn9fssj5B4tZ2ODReRbHZNa/Bn3GhQLtWf1j54QMYHX5nNPVAAvHeY7edF3j2sN5m9o+A9due1y+E967043AcUm6NeUpXuDcjoXaWX3Bpq3+yyDgshJIW5OD65PLWCK4QSJ81oOHeOZzR/kazale1kOUL1BAJ6xg3walRR+vbJIqKH3Pcuka7AzEkW8Ph3b1m1xdnSkqFfFbB92D8WZ4yc/4b1iaciupFxL4ZBwOvqyLqoAIfZrrMbBUdsrgYouBuZbhcQVjWr3zJcpBT0GUjyJ2oAkfuTTKFCPzosg2OYon+wMFuS+c7KCwO5mfGCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ypBpUg0a423Vx33vH0WbSWSIQU9RiX6yq2roDgrH5Ug=;
 b=Wsx93GefjSrA33wV4jPMMw0Yzb9koUQHlQrZvYE4SWTqSvz4caUjBW73H5gjTGA7HEuJ9xf9zdui6S8t8IIG75GCj4CcHNpmW6qTMAVsgSbAMnojIiqRuX3MsWfGJGpv9hIEIWeGiCENGYWkI/GcCcGQ+R+iFuspXQ1wPHi/lBLzdbvSYJHvnIlT4A04yIK6zCFl7GridgdgSTJeyDameAXbfEh+nf7m8zPagzXu88uej2S5zoWKK7fLce8jWKgu1q9t6f3l+0Xd+XHa9r53m3QoQDK8HMNwxwQO6NU14OvcxHeJzKVh1SAAkSa7XnHnPPZnS5tjFx6bJomCJoonvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by DS0PR12MB8767.namprd12.prod.outlook.com
 (2603:10b6:8:14f::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:14:53 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:14:53 +0000
Message-ID: <740d9273-5005-4562-9a84-7d56aeac7fe9@nvidia.com>
Date: Tue, 1 Dec 2026 19:14:28 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net/mlx5e: Wait for flow setup outside
 encap_tbl_lock
To: Ziyu Zhang <ziyuzhang201@gmail.com>, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, roid@nvidia.com,
 baijiaju1990@gmail.com
References: <20261130140215.66953-1-ziyuzhang201@gmail.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261130140215.66953-1-ziyuzhang201@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|DS0PR12MB8767:EE_
X-MS-Office365-Filtering-Correlation-Id: ef24435d-36b3-4969-d560-08df4fce93ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|10067099003|56012099006|261026140227099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	I8i3TW0nT8N/2qm1g8NjxzbBU2wVaW6ViQ5hmQYhTCOQp3Tb+dCf/j2NpznovedbgJ2Yc/MB/TrWfA5N/DRicgytf9uQ9VzKVXc18cgj/pnC+Zf/lumet9Co7Vfbh76rId39SJtpUTM/HMayvFCIw3qLSANiP0JDQLb8ZI4ag170WV68XRuWduvZQPeVqkv8UY7kofR3jjuUajSBv5r45HDsp5vMtLfu+QisFku578aJRW6ciORQY64xKGmuMMcoSU806ZRwybfObiwECvhLnZxsu5D17VLzCSfnh3wbWqHBBpQv0/bgHdNU/S+JnOjqBFy89ATFryVy3Ho5rT3sLbQFZt/jB9fRn9qMWs8sRMEZJD/NxF93VgJX/VlC9xWAbrjZc9vvWluK0J7g4ZBLz4m4XPtQXgREkhWpjrJp05p2pU9GCogwyGYFq1cqTHVxfG+TRCsFtXBe7zqmiqWDaDjHgHpwC+Wq84cx3chrQDD5pHI5mYuUpDWsaCA95q9h/si49UHgLDfsXfa72YFQxW/BONZZrTXVj3XngbGYhXEqmvLOo/u3SVN77YcRv9LxWC0cHpI558lzYS2ULKFl3gGPuDLaXJQnWMZ3ALALVJYk5I5sIF2JZ2xq1an7EbFIxSq6WGZXZ8IMuwD9czZuSirHwSG7R5DXgxoet58/leg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UC96VWErKzlaeGRNeEVETW5nTEpSOFpJOW9xUWYzTU5oV0FpK1FpOHpWdXpr?=
 =?utf-8?B?K1pWcUJtNzdyTWNPbGVub0kwUDIzRjlYb0dZWDFoNTFHbjNBNXUwNjRFWmlz?=
 =?utf-8?B?akRmNGN6MHMwRjVyTGY3NjlVVFBzTDNhT3V1NHN6UGlVRmNxcDBHbktkVldq?=
 =?utf-8?B?VS91Qk5hRFZLYlNFcHd1Z2Z3TFkzcmNxTW1sMnhhUVFIMDF6UnAyME1GNzkr?=
 =?utf-8?B?eGF0cG9XWWN1RDl4L3dvdXdKRy9yNFBlWlZaMzFmV0pPbkl0TnNwSks0TGNw?=
 =?utf-8?B?S2VBSEREY01oWnZaZUIzNDVSMEFrSGh0ZTFabTFVNGlSYit4b3huUUIxSjdJ?=
 =?utf-8?B?akw1cDMzbFk2VG9CN1I5dDRCZUROTU9sS3lyMTMyM0tseW1sa0hUVXVqZU5u?=
 =?utf-8?B?aUhEakpBRDc4SFcwKzBuWjliYngya1RKaitqRUE1RFNQZGY1WmhzbVA0R2lP?=
 =?utf-8?B?L3lBblNhZVJIbE53Ykt5aVJydzFWZHlzYllZSkoxejA0TWJnQXdPMVJsSlQx?=
 =?utf-8?B?RTBPVmtaMUNmaTJnaW9RaEQzUnllTUh3VldWazU5YlhrNFZGaE4rb1BVa0lY?=
 =?utf-8?B?cFArTHNlQ3ZIdm03L092NGFOdm9wZVExSjRIeFAxZkxablZrYk8zc1RMaXp4?=
 =?utf-8?B?S2lhZncyaDkzRC81WGZQSnhHM3BybVlPN2JwOUZmM2xtT2VVdHJFRDdTdC9q?=
 =?utf-8?B?WXViL1RtSVAvQyt2aEVNcDRCRXJHZ3F2OE00a2F3d2ZjRHdhdnVWUjVFYUUv?=
 =?utf-8?B?dzlvUXZHSVBOREFVb0lFMXJ4bXU2bWJ4Vlo5MEw3WU1ib2hYU0RiTE44VER4?=
 =?utf-8?B?TC9selUwdzZrZ3ZCZ01ZZ3FGeWZIaGpnMWE5QXZLZ2xZd3FLU3NYVy9WTmxQ?=
 =?utf-8?B?N3VibzNVQWJndUo2cDI0ZE83a0FPV0pUallPOWJvVDh6MFhieUZEVm9SYi9s?=
 =?utf-8?B?d1FrZzNEYjN1cWZ6ZGFoRVYxNi94aHVCa3h3T1BVODhrelZ0NHQySHNubUQr?=
 =?utf-8?B?djl5eGxVdDFRTWpHZzlMNVJMempTYlR0YmFYT2RNQzdaS0tUMkgxMzVvT29h?=
 =?utf-8?B?elExSnloZXFkNWM3RHoyUDVMM2tnWUkzcGhpbTlramdLVmVvRzkwYUVpVWtH?=
 =?utf-8?B?Q2NKUVBCeTVqZzQ4RWhuZnFVdzdLMDIxdUdvZEtqdjlZZ2JabUhKZGkwai9M?=
 =?utf-8?B?VTNHaDZ4V0JXQjIrbXFKajlxVVdQUFYrR3ZMTTZJcmhJOHFscTQrWU14OHBZ?=
 =?utf-8?B?ZGJlbFg2NDB2dEpsUm1ZVGsxV1hoRmhOay81WnhQb1ZyNXV4T2RHUUROL3h4?=
 =?utf-8?B?SDExWFRhNGNLN21yUkw2SUNtTmxOYmJhaHA5KzNJT2psTjdSWnJyZTkrQXpI?=
 =?utf-8?B?THlMRk1FdmxsYUluY0tRZjN6bllpNGlYczh6cW9yWjNVUTg5VWEwRGREVzAy?=
 =?utf-8?B?RStWa2p0Q1l6YmNHMXdIbkZwY1lWbXRaYzVMQVNwOEh2RktSeVlzVllrbUFY?=
 =?utf-8?B?OU5QNlByRWhvQk9xc1kvTGNCT0EybHc2Q1BwWEtPd01hMkZIbE05L0tXNjFS?=
 =?utf-8?B?bU45VTcyd096SnNUWlpSQnRFWVVodXBMbTAydDZzNEVXNUtXMlVRTmdza0pi?=
 =?utf-8?B?NTNwalR5TTMranNpR0h3N3VTWlR0dUM2TEdFUnA2MnJZVCtOTXZ1TTEzN2xP?=
 =?utf-8?B?SkRURWxGanlsTlNVbnJyc0xZRmMwSXlqemZrWkpyblhkZlpzekl6WmM2WC9P?=
 =?utf-8?B?WnNrTjZ5ZW02Z0Exc1M1R2p5QVpKYTNTSXJBN3Jzek92QWljSUkxRmVGUGIw?=
 =?utf-8?B?SEZrcmZRNUM3Z1pmK1JLVFpDazFQZkMzSy90enpaZnp5UTYzUGhadFhRT0Nu?=
 =?utf-8?B?UCtIdjNlT1pZY2FndmdNMjhtR1lkemc3SVlJbVl5ejhTd3lhb1dwTmZKT0Q3?=
 =?utf-8?B?Vkk5RDFHQTYrUHdYYzVRaXVORGd4VXUvd1BaOTJMV0VVVkVoRlZOZHpJNjIz?=
 =?utf-8?B?S3Z3VVZRaTl5STVhWk1HbVJGOEpRVUcvZVlhdTB6MUVYNWdtbE95aUdNVGlv?=
 =?utf-8?B?cWdGbG1yMk12NVRPZ1pHRThGTlBkNGtYOFFVRVVOb2RnZFJzQ3Zra0twV215?=
 =?utf-8?B?MCtEM0RGUy9keURwTU16RGxCNUdLQXdNblJEenUyWGZiVURlUFpDY1g2SFpi?=
 =?utf-8?B?RjZBYkxTOXlzbjV3QWpucFBIVTgrcUFoUXRpdWt3M1RVMC9QbWNSQXp0dGJH?=
 =?utf-8?B?VHEyRlNnYmFOK01veVhqdjFXcVR0T28zZnB2TkdEWlYwYXE3OGFlTDB6dldl?=
 =?utf-8?B?alI1OFBHUjZNY0NXQWh0aW5FZW5oa2JSVjdPUUZSNHVxd3hTNlhjUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef24435d-36b3-4969-d560-08df4fce93ac
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:14:52.9940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qb7Gz52xG5Yea27IzCAY2A0tClxvcO5tZHr20hc1/9Ix/DYWNvbgaxxyrdz9zbqVS2J5oX0jzU/A57kCoKEXkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8767



On 30/11/2026 16:02, Ziyu Zhang wrote:
> A post action can attach an FDB flow to an encap entry before flow
> setup finishes. A neighbour or FIB update can then take encap_tbl_lock
> and wait for init_done. For a TUN_RX flow the add path still needs the
> same mutex in mlx5e_attach_decap_route(), so even a successful add can
> block indefinitely. Parse error cleanup also needs the mutex to detach
> the flow.
> 
> Wait on the eswitch until all flows attached to the affected entry or
> route are ready. Drop encap_tbl_lock while sleeping and rescan the lists
> under the mutex before applying the update. A waiter holds no reference
> to a partially initialized flow. Failed adds can therefore tear it down
> and wake the waiter after detach. Successful adds publish their state
> before waking waiters, as do flows retained for multipath retry.
> 
> Process the encap entry even if no flow reference could be taken. A new
> flow can reuse that entry before the deleting flow detaches, so the FIB
> event must invalidate or rebuild its cached header.

unrelated change?

>Remove post-action
> rules, including an extra split rule, before signalling del_hw_done so
> the update can release the reformat object safely.
> 

unrelated change?

> This possible bug was found by our experimental static analysis tool,
> which analyzes lock usage and completion-based synchronization to detect
> potential deadlock patterns.
> 
> Fixes: 8300f225268b ("net/mlx5e: Create new flow attr for multi table actions")
> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
> ---
> Changes in v3:
> - Drop encap_tbl_lock while waiting for flow setup in both the neighbour
>    and FIB update paths. Rescan after wakeup so failed adds can detach.
> - Update the encap entry even with an empty flow list and retire
>    post-action rules before signalling del_hw_done.
> 
> v2: https://lore.kernel.org/r/20261126084216.26436-1-ziyuzhang201@gmail.com
> 
>   .../ethernet/mellanox/mlx5/core/en/rep/tc.c   |  3 ++
>   .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |  2 +-
>   .../mellanox/mlx5/core/en/tc_tun_encap.c      | 43 +++++++++++++++++--
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 27 ++++++++++--
>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
>   .../net/ethernet/mellanox/mlx5/core/eswitch.c |  1 +
>   .../net/ethernet/mellanox/mlx5/core/eswitch.h |  1 +
>   7 files changed, 70 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> index e1ebc9b2d061..1522458213bf 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
> @@ -103,6 +103,9 @@ void mlx5e_rep_update_flows(struct mlx5e_priv *priv,
>   	if (encap_connected == neigh_connected && ether_addr_equal(e->h_dest, ha))
>   		goto unlock;
>   
> +	wait_event_cmd(esw->offloads.encap_flow_wait, mlx5e_encap_flows_ready(e),
> +		       mutex_unlock(&esw->offloads.encap_tbl_lock),
> +		       mutex_lock(&esw->offloads.encap_tbl_lock));

How do you bound this wait?

Today the update keeps encap_tbl_lock while it waits, so no new flow
can attach, and it only waits for the flows that are already in setup.

Thanks,
Tariq
