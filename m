Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795969478;
	b=svoNYUtqOodVBpAVOB1rJKU+7baNuujk5PRZbsWhQYLi3T74GxOvcy83JbMmgeDGAi3i
	 bwlu+ns7PXkbgSdMK4qu9pzdGXYTjDxTj/+xJ0br+8oZkhCdzkV8081QlOEeK1WveofeK
	 UBQqVd82eZ+oRCxZCVchsqu8dOAyvXJAzj1GGq82d7E8ry6VqYkOiIiSAy+GQhKW5pvQ/
	 gTeifqrkNGnAsrpQ6HVlo7jZMHOQ46U73BUXmhkVSekQi5VYb2KAUBa9qS45yXgPvroNz
	 P0Qwi8cbogj4eFJxxOLnQDLudg1UvnODvxdraXX3BO7mWItMMurCUsAA/NiKB8b6Ndg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969478;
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
	bh=xQW64yE4VkO2FchQ3qK3dKMr9rGBEZvRrd8nQ6SkpHw=;
	b=TJoF4NctxGw1p+YXCMEuHHnu7Oy8ZFnQ5FudMRHe+m+UP50O/yNf+WiO2cYlSfzkIb+e
	 I7ENOXjrVTSG99fkYygSf3F2+kZmGw+jL+El0MlomwYmB2tRQbmGS0FffrAYs/2WBI06V
	 gs5vE4xnU1HyY+hLnaOa9J6dq2DZALx6+LSZXndzRLoc3DJyo2iuPA4ldA4TdiW4VTI8O
	 pYBM1ckjR3bA4O5N5L40ViJK4yBiEF0e/D8A5dOCS1/ZQZGYFJWN1ndujJaTMVk/3Dsw1
	 IZjLuajEwhI48o8bH7MTsL+wq2JHhn3/A+5vudCwt6mWumWt406ajLnKbIArBeKzT2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="TC/cBuaY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.58
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013058.outbound.protection.outlook.com [40.93.196.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D9A606A31C
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 16:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D9A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TC/cBuaY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i/YFz5/XnXo3Lyhjk0FHJfrhrFsI/hYkRLDt3ZH/kCMK+l4tDldbtPs/Tfd7Y64etNQv6jmLkyvj0IZfh9Jw+Y2sVTk73kGHn2W+c2JkfHPCmK1DBH55yyA/modlmjOZGBxto07FkPML4sNFxzIwxpoU4v9qeAH5dOtuuYomijuthe19uPu2soRi3FgB6PpR+wv4m4hKX6X3fuSKY3G31EdzPE3KqJ0LO+55Rks2TeqBI58HzgXcRuWBoD2d5ZrBisB4UbjocsSbfRZ3vLobmw7/VkLmmU79C1JSi4Is9j5vmdlH76JEykdmvJyUYHnUEaYdLzLXWXygtxzY4skazw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xQW64yE4VkO2FchQ3qK3dKMr9rGBEZvRrd8nQ6SkpHw=;
 b=BFxzRH9GFdxyIUvUpR6veS2CB/ALkNoQ0v/3RrXEDratQbAAvmGboREozkiaki+5lw2TO5JfNmJWZ6CEFlhRpCOboDXaO+Unh63G979xQnXb+TX88VeQFsPiJv1wUjHLTQVvEIJdiM9hRcoHV0+3BcyKCPuWKGieiUgYp5JWGSsHrURViJmNJVb9b8f3C200KUMd2PrijTlmGFDRO+96yGPAlL0MCdig1qLKJwNvEjy/gaZgnLwShNb0PMc2O2preu/kncQOkUFQg5KFksfKjjVmbB+jW3SCw26OHa836wFS9YsMabIR7NolioiueSZkcUx30JqEjnq2QM9sl+yzUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xQW64yE4VkO2FchQ3qK3dKMr9rGBEZvRrd8nQ6SkpHw=;
 b=TC/cBuaYPDQM66uAMhKxbGBuvnm5jPKeLzC8/sEjY7lTryZK4DsPjsGcNdDbxOx7KLe2qWoDjUrd2DnJLapx3RnkPjCNS48+LrSuozmsIyTmpsXtbJcCO6GW7/4PIInWeHeMogcw9vWlvS+OT5Hn1lIOIyD1CxSrv9qzleL1x0u4cCvpXTTHXf0WBW/Vf93F6admuTuu+/BQ2UWK8P5M73R9fMSqr3xsKnYkz4Jj3t1NecoHseW9L2/7nxAMoU5uSU2eyOFzscNBAg05BbI61j7grANFn25zuI7Jdw/0EfvGBAPrE2u+l5aWWB0BwTjfDzznqzjbF5l08f8GLB9hzg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL3PR12MB6473.namprd12.prod.outlook.com (2603:10b6:208:3b9::16)
 by DS0PR12MB8414.namprd12.prod.outlook.com (2603:10b6:8:fb::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 16:24:34 +0000
Received: from BL3PR12MB6473.namprd12.prod.outlook.com
 ([fe80::778:72e1:e792:df81]) by BL3PR12MB6473.namprd12.prod.outlook.com
 ([fe80::778:72e1:e792:df81%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:24:34 +0000
Message-ID: <bd632d18-41ca-4dd4-8694-e31e91df53fb@nvidia.com>
Date: Sun, 29 Nov 2026 18:24:30 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-next v2 3/3] RDMA/mlx5: Try pinned revocable dmabuf
 import by default
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, dri-devel@lists.freedesktop.org,
 media-ci@linuxtv.org
References: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
 <20261129-mlx5-pinned-revocable-dmabuf-v2-3-830a412a3369@nvidia.com>
 <sashiko-outbox-239770@kernel.org>
Content-Language: en-US
From: Edward Srouji <edwards@nvidia.com>
In-Reply-To: <sashiko-outbox-239770@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To BL3PR12MB6473.namprd12.prod.outlook.com
 (2603:10b6:208:3b9::16)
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
X-MS-TrafficTypeDiagnostic: BL3PR12MB6473:EE_|DS0PR12MB8414:EE_
X-MS-Office365-Filtering-Correlation-Id: c11ddc59-9e6c-4398-dec9-08df4e3540f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|6133799003|56012099006|10067099003|261102130727099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	fmTVbzsqXPKOj6bSdFkN8p4+SkzW6Be5k2gruPA1SyVeeh9olgWkRY7JHmmmPqFxHT/x+8zc5eexXqkhkHw/plTo2PyVx89ndxsCfZfSpM96qYKQchy9D0Br70tgmXXJQq4le3xD6qBFixlSfv9D2COicTNPealqYu2BE4aXinEUX0KSgfN16oYC521am9WULFqMkXt1BRGD4y5t//OZ2KMv9Q3D8BnJHLhtW6tqDnchrisi3WiMrMTkp1NAp6QXl36584vwBODHaBl3dpzRAbprrAAJDMuw2JToZvOahhYJlaA1l6mMjr8aJ5jhvJiQcNJ/4O9TBAVR8A+vvQipYGd366YRZyMpNGzlo9I81U23bBFv4AdXP59ZmFA7VeM0uWs30aQXZE899yPVqqaWGDN8bVxSqrNn2WNU2EBLSU079+48rqd850Y2iXF34h6Nis5+ojNM1823JC8T2yqsPF1xMtkfs6GFviOUOyjZfy/e8AkDowsbChmvRYGDYTi8mrXsu0tVRD0UDkehelaD5xhIR1+GOBQI8dhz/ni4oYQ0/CzAuwGD3qV3Ns6rxTbLYjxNNwToAeNa7rgzx+v6QhI1+AWBtNyfijhhvJZ4dUpJ+nksMC7DKKvNyBPJlkra//qjkZ+N1TI05Rk1Dj7uZ8TlYOP1x2vJzegRM2YUJrg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL3PR12MB6473.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(6133799003)(56012099006)(10067099003)(261102130727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b3FNWno0NnEyWEpna3JyWXNBY3FrSVdkZmJsRG40MCtrbmh6TGxCQVErQXli?=
 =?utf-8?B?TFhYOG9IUWtlNzdCaHh2Qkt6d3ljbGFYM2ZsdE1Ka2cveXFPekNHY0l4M1V5?=
 =?utf-8?B?ajg3K0daVHl3UGtwNlhzdFNGdG5WNGw3V3RiOG5ucEJEeHM1YlpaY2Jpbm51?=
 =?utf-8?B?Wk1Ra3FhbnlxVHRsSkRjUFEyaVBJeHNKQ1hxN0ZxaWNzamIxdHVpb1VGSFN6?=
 =?utf-8?B?WCtTM1NHeHhvTTN2T2FFNE0vbWNseGlvU1RtMDRyV2JqTFdDQU5oMnpHYlFW?=
 =?utf-8?B?dE5oVUpnUjN1aVQ2QkM4SXd2ME16cWRoUTlUQnZKc0xJcy9HcHlqdVBWVG9C?=
 =?utf-8?B?MCsvTHM4azBURzZjWkpUb216N25tRnpQOHlwbVRwcU9QRGw2ZVJ3N2h3K0hn?=
 =?utf-8?B?M3N0VkhZTXU2K2dKRDl4TnZjSlRwSDNKUTFxYWR0VndRZFN4TVFzYklOaXIv?=
 =?utf-8?B?MUJndG9jWUcxc2l3cktRY2ZmTzJUZnhsN1JmamNDMzZiWUxNV1d1Y3VKM2lB?=
 =?utf-8?B?dlFSZURqdDRRci9QWlY5S20yMU5WNVhwWVVQZmFuQmVzRHlJcmVLWEc0bWhG?=
 =?utf-8?B?UGhDM2FPUUI1SHdzRXo0WUxvRkVXdGF1RUlHM0lWdGhuNi81bmpzaEJpbG1K?=
 =?utf-8?B?Wk04OHI0QXprUnBRN01aWnlZYWtYZGNmeUxmT0tDMFVrRUFQVHRiTVphTDVz?=
 =?utf-8?B?Sm0rVXhUT3dXOCsxejIxM2duREFtcFFXK0RTRjYvemZZVVFubHF4TEpWR0Zn?=
 =?utf-8?B?RzZjVFNDNGRVbXk5VTZtM1hoay9lYWVhVlN6M3d5Zyt4WXA3SnhHNHhXWXNQ?=
 =?utf-8?B?ZDVBTVJVU2RLRTM1c0hmR0VqOVFFa3dBbUo1Y0Q0TFBNekpScHhSYXVxNjN5?=
 =?utf-8?B?ZW9RQUJHSng4V3BlVmtsRlNGRWowZTZXOCtuQTZOYThOc0gwSU9IbnNxZlcx?=
 =?utf-8?B?RWREVnBLRVF0cnNiWnVJVUJ4OU1LM05yUWhwZHRZa29IRE1nRnRtcklnZ1Zr?=
 =?utf-8?B?elZtN0UreXhKYnFPbVFyUkZ0SE1LREpqV0pKd0ViWVhUOEJUWWpoWnVQT3JG?=
 =?utf-8?B?VTgrQy9mYkJnbU1vNzhuUnhXQ09NZVNnY01SZWJCdUFpRFBZb3NRNWlObm0z?=
 =?utf-8?B?L01jK090UURzWEQ4Z0hXSWIxUDhaUmVjaHhwMWRpNDc5S3VMWjdiUmxYOFZK?=
 =?utf-8?B?dHZYS2ZIZG82YWJIZHRCczhqeGhEQUkrc2RSYnJIVTZwSkRTdHlJejczbHNu?=
 =?utf-8?B?eEJRMlprdGZZSzQzOXkxRkpidk00MktKUDVCZXkyZkszb0pVQTllRnkxZW9X?=
 =?utf-8?B?SSsrYlZBWXJBdzBVeFc3bkk0bzRIdmhHbDBDWFNaanhDc1pJZXdoVGJsN2Rq?=
 =?utf-8?B?NzNJRHVzb2swN1lzclpGODFEYXVYWmU1anlFMmtBdEFUNFNVWUdXNlBmRUgy?=
 =?utf-8?B?RXA4RVJ4cHZ0K3M5bDNRT0NvdVJDTEhmSnlPMTVha2xiU3ZkcENBYVA0UmZQ?=
 =?utf-8?B?ZEYrbnVIZDg1Q1hXQ3FTNzlnSWlVMW5maCtVZ2MybU52VXBTb1QyR0JJN0Q2?=
 =?utf-8?B?RHI2YnEzd1ZnS1lBVjVTeW11OVBBVWFFb3F3YlB0SC9tS1p6Uy8xSnJLTy9Y?=
 =?utf-8?B?UXIzbnVCWE1EYjJpZi9IeTRSOG5XcFl2M0hxMzVwdzliQU1qWU1PZmhMWVZv?=
 =?utf-8?B?QUwreFhRc0xwbUd2SFpRRWVmQ1c1bTlNMjlmL25iNDV1Uk0wTDVBWXYveTlx?=
 =?utf-8?B?NkFRS2RYMWhJKzlDRzNJV3JPRlJnVldHSXJSbnUwN3Fuc0srVm5pMm81elNk?=
 =?utf-8?B?aW1nTktsamtwRHF5T09SRDNSRDRUTG9UOGkzUXVUVDBUbGQ2Y01MTytvdEhy?=
 =?utf-8?B?OS9ucTFsZTltcDVvWTRhRmE3TkVkc01rQzF0TUhZN2FMQjU4Ty9Ha3RqNFg0?=
 =?utf-8?B?R0ZDdkdmV01NcUpaeEVoZmZ1Zkl6NDU3SHp6ZTVXM3FCN2RhU2ZMQ0lmTkh6?=
 =?utf-8?B?Z3JFZ1BqVW50OGR4bE9kMzdpQUxrWHBRV3JjSnNpM3h3TTJRT3FLWlN0R1lG?=
 =?utf-8?B?MlkwUlVNd3dPbHQ5cW94OUtRc3RvYkQvK05nRkhuZStDYnN4ejJkNnRxbnJJ?=
 =?utf-8?B?Sk5PeUZ1ZEpEQTFXVmNKbGxqcUxodXh4TUZGVDIzNmQzUWN0Z3YxN3V0RUNm?=
 =?utf-8?B?Vit4VitrbjkyN0ZMVmdsc0VWL3lyMVBNU0lqMENnMEo0RmE5R3VKUW12WWhC?=
 =?utf-8?B?bVptYnBmM3VNcFVWRnJpVThqekgrZW8xKzdpL0J4a1orS0pyVEY2WXZHMS9E?=
 =?utf-8?B?QVR2UnJ6QmdFSFEyaHZ4LzBEaFFPcFI5YStmVkFQY1VKZU5UTExTdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c11ddc59-9e6c-4398-dec9-08df4e3540f0
X-MS-Exchange-CrossTenant-AuthSource: BL3PR12MB6473.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 16:24:34.1117
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fow+tjx0c33t6LS+PzXMvnZDLfIQXbmm7nihdxJ7JP2SbUqrXlqpsvizHCzucEu5lqwmFWuBD3ScWQZDtNeKEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8414



On 11/29/2026 5:45 PM, sashiko-bot@kernel.org wrote:
> External email: Use caution opening links or attachments
> 
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] RDMA/mlx5: user-triggerable WARN_ON(!page_size) in
>    alloc_cacheable_mr()
> --
> 
> commit 3a4c35010e9f8b10e62196ece5aade6e6065212c
> Author: Yishai Hadas <yishaih@nvidia.com>
> 
> RDMA/mlx5: Try pinned revocable dmabuf import by default
> 
> This commit attempts a pinned, revocable dma-buf attachment by default
> when registering a dma-buf MR so that the mkey can be sized exactly,
> falling back to a movable ODP import only when the exporter does not
> grant it.
> 
>> diff --git a/drivers/infiniband/hw/mlx5/mr.c b/drivers/infiniband/hw/mlx5/mr.c
>> index 3c59cfbbbd19f..0ba82356963dd 100644
>> --- a/drivers/infiniband/hw/mlx5/mr.c
>> +++ b/drivers/infiniband/hw/mlx5/mr.c
>> @@ -443,7 +443,7 @@ static struct mlx5_ib_mr *alloc_cacheable_mr(struct ib_pd *pd,
>>        struct mlx5_ib_mr *mr;
>>        unsigned long page_size;
>>
>> -     if (umem->is_dmabuf)
>> +     if (umem->is_dmabuf && !to_ib_umem_dmabuf(umem)->pinned)
>>                page_size = mlx5_umem_dmabuf_default_pgsz(umem, iova);
>>        else
>>                page_size = mlx5_umem_mkc_find_best_pgsz(pd_to_mdev(pd), umem,
> 
> [Severity: Medium]
> Can userspace trigger WARN_ON(!page_size) right below this when
> registering a pinned dma-buf MR?
> 
> Previously all dma-buf MRs took the mlx5_umem_dmabuf_default_pgsz()
> branch here and checked mlx5_umem_dmabuf_find_best_pgsz() later in
> mlx5_ib_dmabuf_mr_update_pas(), which returns -EINVAL without a warning
> when page_size is 0.  Now pinned dma-buf MRs call
> mlx5_umem_mkc_find_best_pgsz() -> ib_umem_find_best_pgsz() in
> alloc_cacheable_mr().  Because UVERBS_METHOD_REG_DMABUF_MR only checks
> that offset and iova share the same sub-page alignment, a user-supplied
> iova where iova + umem->length - 1 overflows u64 causes
> ib_umem_find_best_pgsz() to return 0 and hit WARN_ON(!page_size).
> 

Already addressed in v1: 
https://lore.kernel.org/linux-rdma/sashiko-outbox-238738@kernel.org/T/#mf3002ed7cdefdc2b7f21dd9511debb84ff6bc0e7

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com?part=3

