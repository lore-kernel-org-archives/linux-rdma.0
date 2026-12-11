Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988977;
	b=dlxGSaqsRuHyWHXMXLrrRE9YVpPkeE4CEMuBMav/76LxuSSustbECVzlmCEMosIaiyj1
	 SgId82qocIp5B6KgdJ/dzAcX+Qlh0Cj7nX9uvXb9Wri56iz/XztpN+osBFayIvH+tNQ63
	 rf6JafUo1JtGd1i1EoN091/ZZ8twdSCAp4Yj0+U+ujhVpDCjn7ertwG0aThYVKYq3mMLb
	 pC2qv31LK+IshldCBwBeBLzre8SvutVemlZC6a4uonm+ESrHjimrhtC3xFEG3kj0fVc/T
	 hxB0amJtOghqqh5yseAk4yVHjFk4vgLL7KOkfBDb2BMgZfBUg46eIFulV+5Cl4bcHfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988977;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=xyewBfA+7dWnqgHfe5ngIb2KNgzOARzScvMxD6RLdP0=;
	b=azjyvmdt+vpsJ8QHsWGmuSsUasvsXTg/owTjKqD9NBt6F3/vgarG6RSE30XL2mJ9esCS
	 f+JuKkDuXyqAF1XYMuU8v0TjaJtr2/VHFJ2nPsaHxW/EVxfS+MhUTCBycJ5XFVEM8c3Ao
	 fv7eXkmOolCEW6rgW9lxAp8cbLHKF5mjeXMZ+92001XVJXAaX1b6a4imLI1F/l/VlUE2a
	 ZGgpOJZ2XUQool/qd9/krSGHLzbNTm5lgd1yaDU+ByQEHqA9J0AdBsPQR5FAsh/XF24ir
	 i3wTkfcQoPrK1p05ZVCY4L88VIoYbpk/rXoOoc6pwSnJpX0UfatBQXnOecQqhT50yRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="SSyLM/QX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012060.outbound.protection.outlook.com [40.107.209.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ED8606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 11:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23ED8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SSyLM/QX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tk4NVHxfFSP6x72SNTYaSPXHcAHdxT/tw2xSLsEylqafIl6vLSusYfN7e2iNvt1mSGPRft8BMdVQe931jhW3avYqG2svCEYpTzKPX2zFkNv2Qp+SKiq+SMF4YF4wF4tKgURvocrovW9LqegicbLNZSKkeOpkCj+ViZOxYYzjR7yXXWTsJ2XBGlj1R5fYgKrUsE4JgjkN179I4HEJ3nuJQ7eDA7GRhELKd4TfOkIU2Yc6pV4lvWC1/YBfVpaRUAy37t3qiYJIUSPvVInu9dB3f7gUy0+RU5WG3l90PWWZZQsw5fTtV4+7UZBSGVz9n8rb/B5OXI7Hej8HpGn1O75DZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xyewBfA+7dWnqgHfe5ngIb2KNgzOARzScvMxD6RLdP0=;
 b=hFW2H+9Joh3ywdzyAEk2cuhzfDyvAxP+u3SBsWPKbnnt5NZGTq3wmtqKauaTphxFhDmv8yvxTKEX3TRaDEi/ncvrIapDM5odSddTFLQ4RJWcz0S0mFT0u4yhWNfe8FdZE/y7ua+4hxL4Dh9qLZbE4mJIJ2PAd1gDJWT4IUrCsEUo2zvdFGzEGNXCY9ut+YKGT6J3qgbzocfoMyRhp8i5OhiFBej20gDiQeIhmJmG/SchUFmsDcLU1kCjQgVKba8rDsWrZtMWqO4Nu02vrSdLFOEzTNwDrVJQ/StuBI5UQ4DYm5bhfAwjKkOfhpApdv29YXr4l6DHK8GciO2/51iL4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xyewBfA+7dWnqgHfe5ngIb2KNgzOARzScvMxD6RLdP0=;
 b=SSyLM/QXajrVwnBTDFkaoDzkdo7phFxrQO+Kjo9N/k0t9vhPJW/tgP++i2sObqJEtwjh7nWq1SdjOhYDTm2BcayVSoaYPKs6xf6ydqw8epqEW84CK7EVt4eoEVSdW+wFYpeoX2id63MCMY4PgClXw1YQGg+r4l9rtEZdCfpB0DQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS2PR12MB285917.namprd12.prod.outlook.com (2603:10b6:8:401::20)
 by MN6PR12MB8472.namprd12.prod.outlook.com (2603:10b6:208:46c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 11:36:14 +0000
Received: from DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9]) by DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 11:36:14 +0000
Message-ID: <1d5ad51a-5d8a-9f0e-1347-ca8958293825@amd.com>
Date: Fri, 11 Dec 2026 17:06:07 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [for-next v6 2/5] RDMA/ionic: Use ib_umem_find_best_pgoff() for
 user ring page tables
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
 <20261211092234.1169845-3-abhijit.gangurde@amd.com>
 <sashiko-outbox-263083@kernel.org>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <sashiko-outbox-263083@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0188.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::8) To DS2PR12MB285917.namprd12.prod.outlook.com
 (2603:10b6:8:401::20)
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
X-MS-TrafficTypeDiagnostic: DS2PR12MB285917:EE_|MN6PR12MB8472:EE_
X-MS-Office365-Filtering-Correlation-Id: a10dbab4-4dd7-4251-79fc-08df577af662
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261022105027099003|261028144727099003|10067099003|261009223027099003|261022075727099003|261102123227099003|261021121427099003|261021135927099003|261026140227099003|4143699003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	u/9A9wdmL0k6LIiiASK4AjuFjvPMgdkGGYeQpD8KKhNRD8hUmhwwTMlJNT9Q4ZDLjiSvImsTGQrpyqEUExrZ7z2k4Z0bq4DDUwku+TB0J3H7Zerg1aSuIp7U3dHgvT0NEo84hBY/YUgFv/nGNvRo57UqcUau22UIqsXGKaFWuRvG8t6i2TAZ9BhScN5mL/jVskELks2iMLT4QBuW3lX39whcrP/tbNdhmZSITQmCiNTwwPCD54KeqMuQQ4N1qjLvVGS7WdFwN+0h3jgICYz5HNnqH+2viqAS1/BcxtyJ19MvpKpIlgzc3EKo2FyEZ519cZYTtvy1YqjX+miJngWgzkQg/g2nQ1Cy5UapcZNkNdAhymu1cdAoP++o3R36cRGVV383SxfuknVwGyzMUg3p+Egd1AYwcs9uK13/0RBoRcW4LCG0ruIcVC5hPn41vLnHvCqIkzzz0oMOezmEo/BlBBdDlx0FwL7eUyHd4iTpw65vbHim6J2zFikzv6/DCH0Pq0OSyyMidboAMQSK+2aZ/aGUz2YD+y7LofIxxHR9TOxb0AdjHycJTBMsHXk0GMAdLI26qf584QzxnGvSDp4gBz4ZpdRI7SozaXGuurJRjm6tNJQt8rT+azR047w9m9NsZ3HZv6MkcjgHHWEtsDJgk1SNvpZIxhJQqWzXXYKP3pE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR12MB285917.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(10067099003)(261009223027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261026140227099003)(4143699003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1o2RVZTTkllT092Sm02OUtxeXlWSFY4VUtpR09IbGdLbU9uK0hZVEVPM1dD?=
 =?utf-8?B?MVNVNjNmMG9mM3NuZklWNlRKeWUxalFRTTNQVnJRQ2lMazgyQmJsL050Umth?=
 =?utf-8?B?bDh5VVhBcEpwYUZIM0Q3OTZlREpIcU1NbTF5R0x5N0JPSm1McG0wcGROTEsx?=
 =?utf-8?B?bDByZFVOd1VuNlF4L3l6amZIOVJFUld0NllzeGNWUUFWVE1LTHpOWHlPVnB1?=
 =?utf-8?B?Q0twYmYzWjlqaDJkYTh2Y0NLbldvY1p2WjY1NXpaV2FkQ2lmT1ZObGc4R0lL?=
 =?utf-8?B?Z29sNTI1MzkvRGhTV2J2OTA5dUtTSnZ2SjdFWkE0NDZRcXJYR1ZyWGlSMUhq?=
 =?utf-8?B?NmdBaTI4SFBwSS9aU0t0d0xxZ3d1Tm5URWVsNUpsVlB0S1k3S09YdWlRMnVm?=
 =?utf-8?B?V1BZL3RQV0JrMnhJOUtXcnA4eXkrK3FqMjFGTDVoM3gvSzk3Qkt0VC9nK2Rw?=
 =?utf-8?B?TEk5NS81VjFCR2hSb0hXaGE0VUhiRjUwTHBKQm4ya1NrdFduSTVQMHpWbGpt?=
 =?utf-8?B?M0ZGbjNXbXJSUUVpTHBsT1RKRFBPOVJjWE1PLzEyRmNlU2wzMlo5R25ITWJD?=
 =?utf-8?B?YjNJUDJuaVJqcmZZWll2SGRmWktwSVBhSmNUYm5GTDZoWGtjbkk3bHViMW9a?=
 =?utf-8?B?djZpakNVNTRNOUgxd25HMnZtc05BcDI3ZGJHRGxIeTVMTWcveVJuUUcyUEpH?=
 =?utf-8?B?bSt0MThOMzFjbzBYd3EzSitqTWZldWp3TVRNTHlnUVJZS0lWRmhpaUxjS04y?=
 =?utf-8?B?TDl4MDErRXZFc1E2a0lwanZYUDdxK0YrRk1iMXRHcTBMUlFnNlBVblBQc3lN?=
 =?utf-8?B?TjBNMUc4OEI0YVNnYzdxb0Eyd1BrTm5VNkpvRzFsQmdzaG54RHhpSVVsRGhS?=
 =?utf-8?B?NDVubG1nbS8wd09vb2gvbUc2WDhuaUNta1NTRmJmbUNBUFRZVVdSMm5pZlpC?=
 =?utf-8?B?d2J5cjhhTEkwd2QzN0dpYVhleWROemNib0NlNzFlaGdyd2pvRGR5c0lTZlZ3?=
 =?utf-8?B?cFFFYVU3UHhwN2NHTVBuTDVZdlFDdEw2QWRORFJCWFZFOUljUlc0NDd0NUJl?=
 =?utf-8?B?MndNWWtJaXJrc1VESmNDZGNEVXI5eW9YNmRsZnBFSGE4c3VxbHF5TjIxN1lS?=
 =?utf-8?B?N1BkNitTQzhmWXp1ZEVUVHVCT0ZZc0NPK3YxTW9wcVd1Sk4xV3ViM3FSWUZG?=
 =?utf-8?B?SFBaUGcvV2ZnY0FSZlZKakJZTGNqY1BLZ0d1b0llalFkemNtbWx1aDNPdG5D?=
 =?utf-8?B?MnQzMUUzRkJYWTVQbFZlSmttZXhJbjBNK3Vmd2wzbUU5UCt2cGY3SDFUUXBq?=
 =?utf-8?B?SHhEUEJLNWtGSldUZDlpQ3RSSzNmVWNmMzUwemQyV2Q5VlR3bTlwczNJTVRa?=
 =?utf-8?B?dUJ0cnE1R3dOVUgxLzJmQ2JOeWR5TTN1cTg1VWJxQUluRTBqZjVjcVBpVWI2?=
 =?utf-8?B?NXpyTktPTXRIYXNRTEJ6NDNzaHZIdmUvck5kNGNWZm1sNmFhYzBhcTd0dkdM?=
 =?utf-8?B?Mm10bXJ4Y0pPMW1PUFoyc1dxWDFqZnFIUjhLTFZJSksyc0xoVlh2RHNCZmow?=
 =?utf-8?B?TDNWRTZneVAvR0pDRDFKY3lpSnRXaHB4ZENadGttbWRpNjBONU1QdXNWOVhu?=
 =?utf-8?B?c3gxTjZlVVdNbGxtMTZ4ZWJaMy94WFpCZVd3cnRpdTkrTVNIR1pPNEFEVG0z?=
 =?utf-8?B?QkhRMjlOZ1BNNVFBSTFVRGNNSzdjMFovaWRKQ24zS2llZ3dvTCszNzdXbVlY?=
 =?utf-8?B?eHZ1b1h1OW1nWGMzcGtLS1NXSmNqYkpXOXpQUzRKSnhtMFhOSy8wWmt2VVR2?=
 =?utf-8?B?aG9oMTVkcnZibEJWWGhTbXlYQjJrbWJ1U1Fndjh5VnNnUmNZRWE5MktNaktK?=
 =?utf-8?B?bDl4K1NqcWpFZ2VWaWpkTWZzYUdINm43L2Mvelp4OHZWaDZWOXBVbzloS2NT?=
 =?utf-8?B?RGIvR2VMait3VFFQWnI5aVBuNjFOTGFRVXk5UUZFOUowbFFZVllsQmUrUlhU?=
 =?utf-8?B?Y1Y3aUhNUldYMXNtTWlsbmc4MjFCbE1qcXZxbm1WS0k2aWpUNjM1bVI2cUJ3?=
 =?utf-8?B?SkpTU0VZd280S2FqcmNGSm40ZHhHdzFxQ2xUNkxyWkpmVEhGaWpFT1dlaHFJ?=
 =?utf-8?B?ZG1UL3FCbnZwYTV6QVZzdlgwc2NEamJiR1BiWUF2WG05SC83Q3VaNDdJSUZr?=
 =?utf-8?B?MmFGNFZ0citkYU13L2hCZVEzcGQ4eCs4SlVzUnFOUEw4eHN1cnJ1VUxkVVhZ?=
 =?utf-8?B?eTJOczAzTjhiUGdsNi9NNHRSckZrbGloekU4VmhsUlQ2Y2RLS2VXYUJYazhE?=
 =?utf-8?B?Ni9FYkxrZklYSUd3bFF3TFJYWXZ3VnVFWHowdk90d1F3cTJxaGVUUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a10dbab4-4dd7-4251-79fc-08df577af662
X-MS-Exchange-CrossTenant-AuthSource: DS2PR12MB285917.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:36:14.4454
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M3q9g5mgxwOOTczdnQ6DDE/fsIqYZzdu/KlcTyuiBWFTm7wNWIAFRAkbeIFOQp6gKpI49KlFPrqNeSQr6Q35Hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8472


On 12/11/26 15:54, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] RDMA/ionic: mm->pinned_vm leak on failed unaligned ring
>    creation
> --
>
> commit 40f49814e0d492791210486497091931f1fb7156
> Author: Abhijit Gangurde <abhijit.gangurde@amd.com>
>
> RDMA/ionic: Use ib_umem_find_best_pgoff() for user ring page tables
>
> This commit removes the page-alignment check from ionic_validate_qdesc()
> and introduces ionic_pgtbl_init_ring() to validate user ring alignment
> and build the page table via ib_umem_find_best_pgoff().
>
>> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
>> index f1d88f52c6d56..fd4af41a1d0cc 100644
>> --- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
>> +++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
>> @@ -20,9 +20,6 @@ static int ionic_validate_qdesc(struct ionic_qdesc *q)
>>   	    !q->depth_log2 || !q->stride_log2)
>>   		return -EINVAL;
>>   
>> -	if (q->addr & (PAGE_SIZE - 1))
>> -		return -EINVAL;
>> -
>>   	/* Keep the shift counts below within the width of their types */
>>   	if (q->depth_log2 > order_base_2(IONIC_MAX_DEPTH))
>>   		return -EINVAL;
> [ ... ]
>
>> @@ -80,6 +77,25 @@ static void ionic_put_cqid(struct ionic_ibdev *dev, u32 cqid)
>>   	ionic_resid_put(&dev->inuse_cqid, bitid);
>>   }
>>   
>> +/*
>> + * The device takes a user ring as a list of pages, with no offset into the
>> + * first page, so the ring has to start on a page boundary.
>> + */
>> +static int ionic_pgtbl_init_ring(struct ionic_ibdev *dev,
>> +				 struct ionic_tbl_buf *buf,
>> +				 struct ib_umem *umem, dma_addr_t dma)
>> +{
>> +	unsigned long pg_sz = PAGE_SIZE;
>> +
>> +	if (umem) {
>> +		pg_sz = ib_umem_find_best_pgoff(umem, PAGE_SIZE, 0);
>> +		if (!pg_sz)
>> +			return -EINVAL;
>> +	}
>> +
>> +	return ionic_pgtbl_init(dev, buf, umem, dma, 1, pg_sz);
>> +}
> [Severity: High]
> Can this leak mm->pinned_vm when userspace passes an unaligned ring
> address?
>
> With the check removed from ionic_validate_qdesc(), an unaligned ring
> (for example, offset 0x800 with size PAGE_SIZE) is now pinned by
> __ib_umem_get_va(), which sets umem->iova to the unaligned address and
> charges 2 pages to mm->pinned_vm via ib_umem_num_pages(umem).
>
> ionic_pgtbl_init_ring() then calls ib_umem_find_best_pgoff() ->
> ib_umem_find_best_pgsz(umem, PAGE_SIZE, 0), which overwrites umem->iova
> to 0 before returning 0.  On error, ib_umem_release() uncharges
> ib_umem_num_pages(umem), which reads umem->iova and subtracts 1 page.
>
> Repeated rejected ring creations permanently leak 1 page of pinned_vm
> per call until the process hits RLIMIT_MEMLOCK and later allocations
> fail with -ENOMEM.
>

Right, but this is not specific to ionic. ib_umem_find_best_pgsz() 
overwrites umem->iova, and ib_umem_release() derives the pinned_vm count 
from it. Other drivers that request a zero offset and release the umem 
on failure have the same pattern. I will send a separate fix for the 
umem core.

Abhijit

