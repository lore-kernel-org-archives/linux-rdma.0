Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295622;
	b=I5FaeC1Ooc/h4WN52KlZncQ5Ix4X8nqS21dkUOnUNkpTSsS1mmm6rG+2j7ZAJW9FiEQN
	 zPgZDRqZ3uSErz9s2qukvyMh9tb0rsXxNHGCfIu3KYz8O8tslVFLvR6a9BI8He73AknGk
	 odPExR90UqscN/XYAEB8uuVa4KMtKAtW/RihKEZQmGdZIOel/tFy3JSHkRdVMznQbJapG
	 yEGiuuj7uVUaIizZZ3p0+79BfOQAaSeOcvYb1xvS50IAGvh6vp12fd+oFrOdGL+dShAGd
	 7yEQ8hB6IeMaoo13Lzvb8k/fcIPvZ28Y5GGiuFV5C4VzJ4/CxUJOUjszWXZ4StFyA6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295622;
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
	bh=RE1MpM6gIunc8A9mYBrtRO/T8yAgtzuLaLQsAR+KnyM=;
	b=Ur1COe2UPtkJHg5jmzeomyPsmPnDm12abMQjMhqfYWtqaUc+SJ28Z7er/Evurw113bCM
	 boOAs6GIsKKR2EVGMi+zpUFls27qaJsMZCT2QcZ9lgkVutkYQfFLRZk+KuHl/crruu34G
	 LXX0u0+J+CrYpPlAR28cfGar80+kjp1rscmnEyRZD0tknc8RhfbtXHeY30Wxai3W76ukC
	 LNQgfxUxAq/pgWcEdjs0ND1+VltkhxiF/41q5WBZi3hwQC2PwtYlXK+GA580vNyPwtFws
	 rm8WcKOmopimCNq0HaAt2X3t8os8ysZCu3uHRL41M3JHreEnv3MqrDBm/tnD8aFoksQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LzmWiMb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.71
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011071.outbound.protection.outlook.com [52.101.52.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D527E606A333;
	Thu,  3 Dec 2026 11:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D527E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LzmWiMb+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BSgilX1e2/iG/cjZ9vtk4taN+mxt2jtbaLgvbtQpl6B9XvFF3Qr6mwYe8+bOXOul9KNfWGoP0h0EA19dtWiQVquskDIC+NqU8amngJQGCYIWEC4DyurpeYno59lnmIOV/zij87vXrlGLSZs37B1sEVlDH6Td2eifaiGHet2Dc0cW/pdojony7de8JO+wga1CFgodX78UWa2DExHBMKOOCDLB2Xeou9UUL/euWFsIAqiz7Y0zWQbxTfjS8vW7ZVXfw+gZW5bC689iPdTV6Aps5gRIrE2yDgWITv6zPqeA/WNK3gsgD38RBGn90H1RBk8Lobx5s/KX8LDE2lQxxDwYZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RE1MpM6gIunc8A9mYBrtRO/T8yAgtzuLaLQsAR+KnyM=;
 b=EG584+QNoWHCW33IGd9/XBcpja1T4efcexNL1j8rWR6Z2w7t/mzMzfxo7uAG5TwhQZonYd6VIactJs7anheB0cLf63Sc9CHZkKGEuXCQXJaNiCKXnQErkez7GnlZk82w1qbjfwl+NFzuFn6Bj+EzTQM3DSs+LtEDbDN9KomDUzA8avbQ3dM2B4IWKExooxMfB3luZ+q9pGeOeFJJ+F6Vxesf06sojSgWDkASyABLmpBP1ZzW5ZawtJSa1a+bsEGqodm+ba2VqGKSxUW8wdF4R0/9YOOMqkW8Vuign6EcqJsirgaMfFWwGlo4id2G7fpaA6ktyuZi7tVFjP3j8y7iiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RE1MpM6gIunc8A9mYBrtRO/T8yAgtzuLaLQsAR+KnyM=;
 b=LzmWiMb+QAwzpow4vNUu3DmAG/qu69W4X+7i5WOMFVhFkNV0r+eAah77xKXxXx2ggLhXraeor4rtvAtlbHUY846ku27o8h4AEsotSYrRJUffzYA4pSDjszQDFXnrbfTcTZJQBDTJv3pZrsr6LBbC7Zz6A5csjD+babMU1a5/9Nk9vwrXzUGunbB7HQMfEZNPl3GKlwnc8dPFFtWlNv/IL+qOfmTwWSIgH/JErvYejSwTggInk5HjS3khUMhK2yOterdz7ttazZKjtMv3W3plAbQSj3BS0y65bKssBYDpeSJOoFSXksgP9sktCWXJXy5DG4wwyoeBVdLeihiNIjGGvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by LV8PR12MB9714.namprd12.prod.outlook.com
 (2603:10b6:408:2a0::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 11:00:18 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 11:00:18 +0000
Message-ID: <21cbd341-c84b-450a-84f8-52d5e7052a7e@nvidia.com>
Date: Thu, 3 Dec 2026 12:00:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: guard child PKEY channel stats lookup in
 rx path
To: Etienne AUJAMES <eaujames@ddn.com>
Cc: Tariq Toukan <tariqt@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 Feng Liu <feliu@nvidia.com>, "David S. Miller" <davem@davemloft.net>,
 COURRIER Guillaume <guillaume.courrier@cea.fr>
References: <awcn1-LpcFgzRKgq@eaujamesFR0130>
 <20261126144122.3886594-1-dtatulea@nvidia.com>
 <awljlARPJweYKIZb@eaujamesFR0130>
 <5e95879a-0b9f-41b9-be6d-c91a1c5c0666@nvidia.com>
 <awnovA2_GjB8ETZR@eaujamesFR0130>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <awnovA2_GjB8ETZR@eaujamesFR0130>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0264.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::18) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|LV8PR12MB9714:EE_
X-MS-Office365-Filtering-Correlation-Id: b43e4600-9802-4fe8-0c1a-08df512c9e08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Kq3sBl2KFshOuuTVIQgNjptQSDR+ckbTBs+FT7EvNxAecFbU+cnjjKaImdVLwP2TGxNaJY5ocsLlC+9DW/A4AMmgKkY8dhjQk9cyzHYBKIQ8Z72Z5HKC0d51025/0VdbbC2+jN35/NMpQVvtDc9yoCOEAx4Ej+GFOxyxljF4mzsOii7mMuUiP971Op+TF/VTohtaQltZWSt7G1UyoGGIgA0YT50e32ECrvaaOBx8CBhxHal8uMxKhUMDx8LKNf05NFijpj6SX55lF2UME9fbuHhILoFn6jVEs2TMdcesu2YkN9Tv9YKfKPNeCQIrGApXl14r2MTaC/DBU/UmQ5o2/+pMkN7PPcqoRO54F0mKwl1+NESEpaGzijCsBEWXXfFJa3PULA4wx9msl4fIKbwjkFtkF0gJs3WCx7kkyThq84RDIWfY5Fyg67GhMGtYrr/8YhuX7rAS7EeQI2Fa/RYCj4DkiJZ2fBzjRwzkRsxIvFJPSsGKI+wMo1xFY403EuNCN6xLzqewybtIaCNQSV5wtBv8MzbhnRUstNe5MNScKC4eDuSNHiprAC0RbpB5YIlb9brwG+M8WCSEPV6Co/+FkSgh6+frjUOLLTaWbDfKBXq8HmF0XAXMqX4z97wp2C/ImfJ0Gc/iS3ABgz96ms8ct9p7jRKgvdCrWn668Xo754E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TmEzbXNaOTJQYTVEZ1hhaVY5SWVNeS9QUWRXOGhOU2FjWXdNTVNNbk5Cd1ZI?=
 =?utf-8?B?eGhvY0RVUkY1UXBpZjJvbjkyby9zVVhodWRYSnVHQ2p0aFBvbUtqbVBFZytQ?=
 =?utf-8?B?aExxUGJKQjJnVjB6aFBXb3hkLzV3b1VFaGxYQnJyTHcxZUhuRkI5TWtIeVF5?=
 =?utf-8?B?YVJpTVZJVTBPRHExbnc0UHRNa0lCKzliV214Wi9ndXYzb2JRelBoM3VWQ2tG?=
 =?utf-8?B?ekhtUEZMUUZ3VEZiWHZLZitKV2pFd09KdFVRalFDUGVuOEJodHpYWVkxR05K?=
 =?utf-8?B?MmNGb2Fub0FqL3hURG5vdWloV2k2NlpnUHl4M3ZSZDYxMjR5K1NDc0pjU2Vs?=
 =?utf-8?B?VmNkT25yangxUFJwdnl2VUxrd21FbEM3MC90NElOVTAxU0hiNlBPQmlXaGsw?=
 =?utf-8?B?TGY4UlRISTA4bXA2b3B2eHdhSUJGN3VPRnYrc05PVk5pd1NsZHV3cWIxY1ha?=
 =?utf-8?B?SFU1TXVSWVhvbGhJY2lrYjk5OHd0c1J6a2JTYWZSRnlEdTRuZzI0MEtrT1V0?=
 =?utf-8?B?TjVnU0UvYXVFVVRMMDNOdHJaNHZ5MWV6SDRLalgxUWIwV295UHdpcjVPUERQ?=
 =?utf-8?B?aTdQMm93dU5hV2xTNHA4ZGtiZXJHWGpFOGV2VFNVQk91R0hheHp1NGlSNTd4?=
 =?utf-8?B?UjM4eTdTTzcxMVNVQ2xEbGRzc0FiUHFtS1hLbTNqakoxbVgzVFBMK1FyV3Np?=
 =?utf-8?B?aDlCUk1vb2FmYjlwVzNUNVBObjlSTVBEK0lBb2pCRFIvUUVzc1JnMHJVRStl?=
 =?utf-8?B?YWl1eUlwUXdRYkxVYVFYWnlST0ZDd2ZXWUhkVlhzd0V6Z1h0WHZCYmg0dUxU?=
 =?utf-8?B?YXN1RDhpZGlBd0VUUWFqdENlTzhRaVFaT0FhUXhIdXN6UTdldmRwVTRHcldL?=
 =?utf-8?B?QXpvSzQzSWlWVGMyYVp0czE2TTJjbmRETDlad1J1cCtIYmlwVWFhTGpIVmxo?=
 =?utf-8?B?MmNXb1ZKcFo5c1VJOU9yeFhrVDRhaUc2SkpWOXpHQXhlVlA3SkdoR2wvd2xh?=
 =?utf-8?B?RHQydVRBcGQyY0oxSlM2SUxNWENXU2Vrbks2em9JUzNTcytMUGpyRmRpV1FM?=
 =?utf-8?B?WW8yVEdSZEVvKzNnTE8zYlQ3d0luWDYvLzNIbTRQZ05xTVUxMG1xUkV1RVRZ?=
 =?utf-8?B?S09SdE1UR091RnF5RUlpTTE3SGVwMmFwT1A2RWsvSFNSRzA2WmFnV2xrVnBP?=
 =?utf-8?B?RG5zak1IUENlV2p6UmNDOUliUlBWTkZjeWV6YUZITXh6NWQ2TStWWmdQRE91?=
 =?utf-8?B?M0ZQdWVSMXZSTHM2MUhvVG56NmRxUVUxWlhxaHNGVERMTHl4eUpTbjRSWmg3?=
 =?utf-8?B?UXFwVGtDZUlTdEg0WWp3RDNGOFJUT3FiREIwLzd0WkQ0ZGR0bTZ1djAyUWxJ?=
 =?utf-8?B?YUMzSEZYalllQjVRZDVGN2hiZEZyTDdsdzBrQ1Z2SjJZREVKYllSU1NONzRX?=
 =?utf-8?B?cTNVdTY2dEpQNjIzb0s2M3FXajV6TmFiWE5HSUhGWXkyaGhBQ3hRTXgrQzFm?=
 =?utf-8?B?ZnVKclBsWXB5WjhBcktraU1vL2hPQUJ4WlhZdjgzcTRuNkUwbWFsQmg3OFJ5?=
 =?utf-8?B?eEVZSjlyUlQxWVFiL1dJQkt2K3FBRkRHKzluSktQamF0UDh3Umg5Q0kzYTlS?=
 =?utf-8?B?SWk2b1hSd08rcXpRNlg1d2llR3ZzQWc5eW5MZ241clc1K1pBZkpEWkdKTTZN?=
 =?utf-8?B?eFUya0ZZbXhNUFN4TWRsbnVsRVdUVFkxejNmYkRuQ3owMzdjUm5JZm5aem44?=
 =?utf-8?B?SEM4V2QvQnhpd2xRSEpDN2dJUUZOb3JzeFdNbCtDa2xIS3lYcGhMR216NktG?=
 =?utf-8?B?UVVFUzM2QURMVEh4VWRXa2k0UHlsUGhyZlErSEpKZklNeTFvRlV5NHJ3SHRw?=
 =?utf-8?B?S1JlL0ZMa1RXRDZjQVc0enVOS041S0RBblhkT3VUelEvRkZQTzlibFdoWGdJ?=
 =?utf-8?B?cjNTcGRBeFNOSDMyeDJscktGZzBCOFdPZ2RlU3k2SjhkQ3hieDdRT2pMZFhp?=
 =?utf-8?B?eGJOQlF5RGd2ZnFZR2VLMjhqVGw5a0xuNmlTQ1hPY0IwVnkxNzA0aW9VUUZO?=
 =?utf-8?B?YWpBN3JJWXFmUFhwc2E1M1NOK0g4Um5xSWxsQ1lNTTJEU0Jaa093ZWZlZFVv?=
 =?utf-8?B?dkN6c09uV1BrdVh5Y1ZYY2hhdmFlVUE5RFhvV0ZvUXVUR0o5R1IwZGZDVTRk?=
 =?utf-8?B?YSs1R1F3WTk0WEtwVmt1TVBsVmRDY0tpcGN6V0hBaTcwWHd6cERZNTdMV3cw?=
 =?utf-8?B?SERjekNBRmFFRFFnOTZiZ2g1UWRBdmdlWlZwdUcrWUN0Tzhnbjh3VWpoa3E5?=
 =?utf-8?B?VDZ2YXFkYjhyYVlTdTd5WVppaHViNWs4Yk1EOXhtdUJ5aHhkdXBmQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b43e4600-9802-4fe8-0c1a-08df512c9e08
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:00:18.3710
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GiXTz9v4VH1+izVW9eLh70RH/fxSdcp2XTCqsfhyWmMJsymfOw2TU2AvbWYteEcSkPPzNpLErly6xlOR7uSWIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9714

Hi,

I only realize that I missed your reply when you sent the v2.

On 27.11.26 21:31, Etienne AUJAMES wrote:
> On 27/11/26, Dragos Tatulea wrote:
>> On 27.11.26 12:03, Etienne AUJAMES wrote:
>>> Can you confirm that the parent channel count cannot be resized while
>>> a sub-interface is present (whether UP or DOWN)?"
>>>
>> True. I had forgotten about this change. However, it is still possible to have
>> a parent created with > 128 channels and the pkeys created afterwards. And then
>> you can run into the issue again...
> 
> I am not sure to understand.
> Are you referring to the following commit?
> 
> commit dbc94a0fb81771a38733c0e8f2ea8c4fa6934dc1
> Author: Dragos Tatulea <dtatulea@nvidia.com>
> Date:   Thu Dec 8 09:52:54 2022 +0200
> 
>     IB/IPoIB: Fix queue count inconsistency for PKEY child interfaces
> 
>     There are 2 ways to create IPoIB PKEY child interfaces:
>     1) Writing a PKEY to /sys/class/net/<ib parent interface>/create_child.
>     2) Using netlink with iproute.
> ...
>     This change adds the get_num_tx/rx_queues() ops which allows for
>     interfaces with multiple queues to be created over netlink. This
>     constant only represents the max number of tx and rx queues on that
>     net device.
> 
> +static unsigned int ipoib_get_max_num_queues(void)
> +{
> +       return min_t(unsigned int, num_possible_cpus(), 128);
> +}
> +
> 
> A child interface created via netlink (ip link add link ... type ipoib)
> ends up with min(num_possible_cpus(), 128) RX/TX queues. The parent
> may therefore have more allocated channels than the child, which would
> trigger the same crash in the receive path.
> 
> Is there another scenario you had in mind?
> 
This is the scenario.

> The following guard should prevent most crash cases:
> 31c70bfe58 ("net/mlx5e: IPoIB, Block PKEY interfaces with less rx queues than parent")
> 
> @@ -168,6 +168,15 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
>                 return -EINVAL;
>         }
> 
> +       if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
> +               mlx5_core_warn(priv->mdev,
> +                              "failed to create child device with rx queues [%d] less than parent's [%d]\n",
> +
> 
Not completely: you can still create a child with num_rx_queues > 128
but the channel stats array will still be sized based on the 128 max.

> While digging I found a related problem in mlx5e_calc_max_nch(), which
> sizes priv->channel_stats[] (max_nch) for the child:
> 
>         /* netdev rx queues */
>         max_nch = min_t(unsigned int, max_nch, netdev->num_rx_queues);
> 
>         /* netdev tx queues */
>         tmp = netdev->num_tx_queues;
>         if (mlx5_qos_is_supported(mdev))
>                 tmp -= mlx5e_qos_max_leaf_nodes(mdev);
>         if (MLX5_CAP_GEN(mdev, ts_cqe_to_dest_cqn))
>                 tmp -= profile->max_tc;
>         tmp = tmp / profile->max_tc;
>         max_nch = min_t(unsigned int, max_nch, tmp);
> 
> 1/ It subtracts the QoS and PTP TX queues based only on the HW
>    capabilities, not on the profile. Commit 1958c2bddfa2 ("net/mlx5e: Add
>    profile indications for PTP and QOS HTB features") made the txq
>    allocation depend on profile->features, but did not update
>    mlx5e_calc_max_nch(). The IPoIB profiles have no .features, so they
>    never get these queues.
> 
Interesting point for refactoring. But note that IPoIB + QoS / PTP TX is
not a valid combination of features.

> 2/ I am not entiery sure but I think 'tmp' (unsigned int) can underflow
>    for the netlink allocation path (if the firmwares return true for
>    mlx5_qos_is_supported() and for MLX5_CAP_GEN(mdev, ts_cqe_to_dest_cqn).
> 
It could. But max_nch will be used instead. So it doesn't seem to be a
problem to me.

Thanks,
Dragos

