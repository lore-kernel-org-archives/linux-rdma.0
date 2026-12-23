Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798009305;
	b=2n76RqVhMei4ygM4Io0uipoz/lJOSqkFfG3MSKKq4tgX4cDiwV1rA1ViPYSf0ZHfeOYu
	 qD67To44qHrOXynn2356scxeIaBecMdZ0QTGgyaxN9DNLHIpRDmMBQATLutQyCs/w5qC9
	 dWB2ZYqVeaTr8BTZQrk55TjSfb8Gw/CK/X1RP7Dy5Dn2CKCvIRlQ4OcXuN9rDAJpy1JqB
	 WeS0V9wRUsw1Y9bTYKee6/OHZmpnszyZ9AWbSrnq7dGqMGoF3Ly6G8A4K1eVNSwBKnlid
	 lv7zd9AU7DIuTXdLrvq9LyRhGXN6HyPQ72YpJIhNsLisZX0ss0gkt9BXtjdbLPcE94w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009305;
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
	bh=YNCze5+3kqp0fvKU5kYNAaejZEKNmWro04gS4Q4AqPo=;
	b=neMl9cgJkrWxybwTGwKDR5dnlbH5naf5ZOwPo8Nza3OoZtKjvwKlYyiORqSGYr2BpvZx
	 60ZQXYc/7dGaQMV6r7W5QVgH+9DFouhV3Y7Lj9nTlkFD4Ca3YAcRUy9R5CEbkFDCNhxtY
	 slkDIu5ut63vnhWpYa786Lzy9V5/S7ok4pBK+Z+90RiNe+VXIrAZ9t1UtX7gE+5GFNHGy
	 POWw98NspTAnuFSuaSYcEQcjsWhKLqeKbMINrSR0L25hS5BjF7ApIOvH0cvy7LlwC6YJJ
	 MTwTf3Pfq0ZBAWd2QFlspUaEeBzl4kzpxafj8TVbZcNO+TaC20r9US76ZzagbvJ7lhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ScATa40n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AE5606A339
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 07:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21AE5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ScATa40n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YaaeeTQg6eAQSeAGG7QehxlVhNbfVerRcnZN1X/GdNf11q4lXMPz1j13teY89h7jaoXfHRbSnNJvW4yJCR6KcMj39D4qsFPxVA/Cu70TWlBCuPruaOieUBLV4ZpzpEYNbPi4VB346dAKqhGzTE5SxVAthIqmKGUFpgxXo2vnaYZTz8sxiqPw8UC1InBeE+DA47riQ+fmRCgZddjUYK5LXVC/c5bSiy/O1tzTtWYOBDe1yJ6OAUYsI6K86h6uQDiIODrmt7bpy2jtiUdOPDDgOzTbBVo/wHxwidZTGwS5cItD4n01fhtaeX2DttpaXExvmdCdSFrysiNNO82sbfChkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YNCze5+3kqp0fvKU5kYNAaejZEKNmWro04gS4Q4AqPo=;
 b=T/drrE6PqpqZL34/0QznKX9OBHKS2h8gP/XixHu2cwWNPfhvIfqQzr4FMzHdwfmgeJEluQWlSIQLL7RdZcY8bJ1FPicVj3QDX/B8wpH0a3cuFu8I5zn9ZOg2PwRzQfz5s162+fiU+fcjxsLnZKNqLLsFTIctu0iur/OIiREpQC/me0fg99I3XXWIqZRGn71enP9Cf6LdUb+W4NFlMxJm+EAh9Gza5oy+BgN4Di4swKfLxenqU+iqzphMxtQBgrO/wN7jfk3IBrQaj3tNQ1XXMVyeRV2e3xqvNCNJTAHtA4txskO4eP0Je4BsaS/DnyJeo2hJkFiU4Rp9CbfK7nIMTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YNCze5+3kqp0fvKU5kYNAaejZEKNmWro04gS4Q4AqPo=;
 b=ScATa40nurxGcHzZirwKv3uitIozoQZPkruWWCe7OiGARgd+FGydu9hBskqrifMegX12P4MebqQLvwJcdPHB/b+aXv457yG6B6Tli4t630Zzjr84kpUYXxLPULuPmMyOKScbjC3arM9TQJFqLdLrJgazQQL39EBmar3w6WsPdOC3sOG1XpRrPUYbS71F/Axm3PoN290b8qoxwsLqV3YcrqAOrq1NWDPI5Ok8iOehd5NVwPcx+q7LXPtZv3TSiN/DaCxDOVevdxP3/gpP6jFiczhAqMOmy6MIDjtbG7drlaucXWEzJqjpRYChBk7lB29QT69DfgJHuTsm1I+/AKdjXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by PH7PR12MB8779.namprd12.prod.outlook.com
 (2603:10b6:510:26b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 07:01:40 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:01:40 +0000
Message-ID: <18deba3b-4e74-42fa-975b-d2ff814d8063@nvidia.com>
Date: Wed, 23 Dec 2026 15:01:34 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: TC, Fix sample restore modify_hdr sharing
 across flows
To: sashiko-reviews@lists.linux.dev, Ziyang Yang <1762197443@qq.com>
Cc: linux-rdma@vger.kernel.org
References: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
 <sashiko-outbox-281889@kernel.org>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <sashiko-outbox-281889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI1PR02CA0020.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::9) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|PH7PR12MB8779:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b05ee3a-e808-42c8-630d-08df60c29837
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	aS1s3xPx/2mqJI6gLwQHbirn8Fn7Ku6ZI/vm9ZDsusSbju+MsqLlUNHt2LPDWTmz0hmy4JJZzU93hv61u3NlO/eBKpGpdPcsI0yKkDCRgcscRPQC+OfAfNqREfxVnlCG1j5N6d84lvWLCM6YCi3qdgezptP3+bBi0zq8bYRQGN9MH+AzWTqtFzdQxMtozHi8trYcX5Em97fCzv4rA50ceVhuMS/bGSDYLDsRyRf1rSnsAtOqQMwF6aa+EeRetKthqr1Ng7VGoXcmXn/ZdK9Rl05vtr+oB/jnXhTslZghjUYU4riFyekQ4kTTc2KA9bV+dA1TorFHkoPB3kNAAGWN6xyGgh/1rImZ1F5cTwdtWhNdFnjcWlb5zkMR9N5wgX5DM7K6Kc7Mj70+8bJ38zfx5+2pkiywRTBZBKDGCF7yUAubOQiDFAjKIqLohGxP9TmFOuugpTTGVb9WQgpDL1mReLk9609W/9YmR0wfbCqEa2dzz9ONW8AgJhQ23iVIwqzE7ekBEEk/SdChwS3rgeFhWcpqYzXCaBbFqg6VzLp64uiFJ9H7tNfTBr9V57+NiQFb+QeZWm+3tFoAuqEv+EEZ7znMnudIx1StKG1hNiYi57zHjLQLHxd6kLmRsW5ssjDeR1A/DpgsTgz8B88+frAlu1OY3JlqAeLw6GPD9U4mL8Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eHg3R05nZ2ZlOEpORWM5U1J2VjBXbkxjQ0YrTVZNSGFvRXdHMDBQNStZb0M5?=
 =?utf-8?B?RlI2a1FMeEhsNGg2ejRleC9oR0l5Y0Vrc0UydHJMZWNjSi9VZlJCY1lLZzBV?=
 =?utf-8?B?eVBGQVAzdGtGQUhaeUF1dTNoWGx3OXFLYWx1dWNORnhPWXBlWm1ic201U2w4?=
 =?utf-8?B?RUI3dmtETkxXMVlYd2dYS0RHVGVLS252NUd3SjlQQXhPd25WbmJIN3k1RTlm?=
 =?utf-8?B?YWVTR3hmVHUzcVRTMVVXYUx2bEV5QThhYkpWNGtyNm1VRlgvYVpYNW1mQjB6?=
 =?utf-8?B?d29VbHRPbmR5b05XSU5XSm9VNHFMQnM2eEp2Tjl6bjE3S0tEZXArS1VPOWx5?=
 =?utf-8?B?OFFCQkRKdFcwZTVZaUp2UjBGMkRkampUWjJ1NE5uVHJ1Y243RXVnTE0zUFo5?=
 =?utf-8?B?emNISzN1RVJxMjh6eFk2MHRFa0pzTGl5ZVNnSW01QmZ2QVRoemhyS2xOMHlm?=
 =?utf-8?B?clZWaVdkQTFoQ3QxWlZDMVVXbjBpdVdzTTVjbmx3REZ2UEVrRWRQaHora0ZI?=
 =?utf-8?B?WHVDWXdxZVZBbHFvOUIzeTFJY0crTG5mNytsZU1Rb0lHcVB2bTIrMkl6YThz?=
 =?utf-8?B?eTBuZEVvTW5CTFFUVjRMK0hpZkVwcjNwQ29jcE5TakNNN3dMc29Bbm9GZjJ5?=
 =?utf-8?B?TWpRL0dyeldJZDlldHdZOUhzWjhBL0tzcVFPbE9MWU8wQmlFMWhtRmIrbFlH?=
 =?utf-8?B?cld0WXR1YjhXTWR2U0RRRUNYYzdrMmVOWm53RnZaaHNWS0MxejRub3hJa3kv?=
 =?utf-8?B?ZjhMQ1ZJa3N3VW43VmszcGdWRWJSTDZKTGVoMjZ2V0pJT05kejJ1dWpDQ1U2?=
 =?utf-8?B?b21QS3ZHNDc0K2lOQzdBejlQcnpINnBYamEySlhvamF6a2YvSS9qU3FaTWVU?=
 =?utf-8?B?cXpxTzRIUVFPNUcxZnZyQnF6NHRha1VweWFmU0Jiak8zd2pOME1EOTQxSDRX?=
 =?utf-8?B?dmUrUFlkQjVOZnIzZlFSNVBDTkprdDkzSTk5dW5BOGthQVI2Ny9lNWpBZ2ZI?=
 =?utf-8?B?Y3ZyN05MZlpQTmYzRlBIL2pxRXB2K2lKUHpLN3l1U3RGSlA3ODJjMEZRS3Zp?=
 =?utf-8?B?QmdDZFNYbU9lNWJnSVMrNzB0b25OUG14YVpma2g2akY0VEVYY1NRQ2VrTlRF?=
 =?utf-8?B?b0JBeGtnUzhBZnZVU2pEditQaU9NSlkvUGQweW45UFI1MmowY0lsZGFtb2hH?=
 =?utf-8?B?djBhbzE0amZYblNNNnJUUGhySzdkb0I2OFhHRXg4bTYvT0VxMkpJTkhyV2Qv?=
 =?utf-8?B?NWo1bUxSRWY3Nm5Ra3JQQnp3OURzMEZ6Rm92SG1mMldnY2Nhc1lRS1NhMGNx?=
 =?utf-8?B?RFoyekRVa0xFKzNDVlcrdzFYc0RqY1F5bTVyWXFmUmpkRDVTdVg1UmRqWjYz?=
 =?utf-8?B?UEFvdmRhTzNRYVhQRnNpRk5JbjVTa2NNS3FuQU41d3ZxRUN0a25oamRXL2dU?=
 =?utf-8?B?NU1MeFhmaCtER3F1eEp3NCszVWFRbkxoWnZmSDIxUEpMam5RZFJTWDRIU3BY?=
 =?utf-8?B?eVAvWWhHL0p2cTlzb0FsaUNjaTVidGxoT2pKSFR2S2VUODh4Wm9VUk1NV3JI?=
 =?utf-8?B?RG1WVlZQN0VaeXMyT0NnTzdKcE83WlNyVUZ4SzNDNTRxNVdadzBLd2dPU1pi?=
 =?utf-8?B?NkhlTm4wK1FSWWptUklUTTZjVzZ4UVRVNDlWeW0zMnRBR2duUUUxTnk3QTBZ?=
 =?utf-8?B?RlFlUWthV095S05vcVZWcGg1dFU0dGVVWnRBdmNVL3FkbTZzUEVKMnZhWWx0?=
 =?utf-8?B?cFlwOC9JRDlBcHRGcldXS1dvUEp1eFhlakVlM1VaWCs5a2JLUGljMm9wQWZs?=
 =?utf-8?B?VGw3VUhyWHFvSkRVWWx3WnZzbnRGSjllcFhsUlphT0VKWDMvYmlLbTU2aVVP?=
 =?utf-8?B?QzJvZmJPQUJWTkI0ZkVEN01jRFNKU21Xamc2Q2tBV3dtQjlLOUtvVVpRYklN?=
 =?utf-8?B?ODNPc3VyNkJCRGFyY3BIUk8wNlNPVnhHR3kyOTdwSThaR24xN3g3a3J1ZDJw?=
 =?utf-8?B?NWFpcVhGdzB3TDd5WEZhNlJ2QVlwQ3VvK24vdDVZUHY0RGtGdmN4dDVEMXVz?=
 =?utf-8?B?SCtVMFZHRGY3QkJVSUFPeU1mWURNenVXQW1Ob29wb3Jad1ZHeGpIWHN0NDNX?=
 =?utf-8?B?ZndQRDVSU1FHcWpJclM0cUFQQ3dZY2NmNkJVKy9ENWdidXlSUkl3S2Z1NVFi?=
 =?utf-8?B?RnFmNWZWUmFPT21RdElGczA0Q1c4R2VYQUxJdkkxOXR1WXMwbk00cG9WNTJI?=
 =?utf-8?B?cDBRUGN2RXFkTmlRQytZc01DRXBvbUxGendYcWZNOVpvcDgwZUcxZzgvZ0hY?=
 =?utf-8?B?RzVMbmFMcnRJeG9CS3lTL2xpczdZY094NFBPRWRyNjhmOCt2dU9PQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b05ee3a-e808-42c8-630d-08df60c29837
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:01:40.4433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pzXhrMy50kWtFX1K9PCRsFTz1QiVYKjPJcLwdyXn7Ba3eha5aPAdfR9RFeVRuddK6d5z2gjCFjK13Atbnyf/nQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8779



On 12/21/2026 11:42 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net/mlx5e: unconditional per-flow modify_hdr alloc regresses
>    sample scaling
> --
> 
> commit 0ec4a9136e9171f189d386af9ace9185114d49bb
> Author: Ziyang Yang <1762197443@qq.com>
> 
> net/mlx5e: TC, Fix sample restore modify_hdr sharing across flows
> 
> This commit moves the sample modify_hdr from the shared mlx5e_sample_restore
> object to the per-flow mlx5e_sample_flow struct, allocating and freeing a
> modify_hdr on each offloaded sampled flow while keeping the restore rule
> shared per obj_id.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
>> index 93c62d3f3e5bd..b6d186d561219 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
> 
> [ ... ]
> 
>> @@ -532,12 +519,22 @@ mlx5e_tc_sample_offload(struct mlx5e_tc_psample *tc_psample,
>>  
>>  	/* Create sample restore context. */
>>  	mod_acts = &attr->parse_attr->mod_hdr_acts;
>> -	sample_flow->restore = sample_restore_get(tc_psample, obj_id, mod_acts);
>> +	sample_flow->restore = sample_restore_get(tc_psample, obj_id);
>>  	if (IS_ERR(sample_flow->restore)) {
>>  		err = PTR_ERR(sample_flow->restore);
>>  		goto err_sample_restore;
>>  	}
>>  
>> +	/* The modify header contains per-flow data (e.g. FTEID_TO_REG post
>> +	 * action id and actions applied before the sample action), so it must
>> +	 * not be shared between flows that reuse the same restore obj_id.
>> +	 */
>> +	sample_flow->modify_hdr = sample_modify_hdr_get(esw->dev, obj_id, mod_acts);
>> +	if (IS_ERR(sample_flow->modify_hdr)) {
>> +		err = PTR_ERR(sample_flow->modify_hdr);
>> +		goto err_sample_modify_hdr;
>> +	}
> 
> [Severity: Medium]
> Does unconditionally allocating a per-flow modify_hdr here regress scaling
> for sampled flows that have no per-flow rewrite or post-action entries?
> 

I agree with this. Allocating a separate modify header for each flow, 
even when the actions are identical, could unnecessarily consume 
hardware resources and limit the number of sampled flows that can be 
offloaded.

> When sample is the final action or runs on the non-multi-table path,
> mod_acts is empty and the modify header only sets the shared restore
> obj_id.

However, on the non-multi-table path, we don't split the actions at
sample, so mod_acts can also contain pedit actions after sample.

For example, if a flow matches on a destination MAC and rewrites it
after sample, this patch can apply the rewrite in the pre-rule,
causing the packet to miss the post-rule, which still matches on the
original MAC.

Have you reproduced the issue and verified the fix on hardware?

> 
> Calling sample_modify_hdr_get() and mlx5_modify_header_dealloc() for
> every flow replaces one shared context per obj_id with a per-flow
> hardware or firmware modify-header allocation, increasing offload latency
> and risking pool exhaustion at large scale.
> 
> Could flows without unique per-flow actions keep sharing a modify_hdr on
> mlx5e_sample_restore or via mlx5e_mod_hdr_attach(), following the pattern
> in mlx5_tc_ct_entry_create_mod_hdr()?
> 

Please also provide the information requested by the netdev bot, and 
include all recipients reported by scripts/get_maintainer.pl (netdev 
maintainers and mlx5 reviewers).

Thanks!
Jianbo
