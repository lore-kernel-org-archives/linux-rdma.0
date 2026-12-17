Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481212;
	b=NU/5Za96DqzFFYA+d3LvzbDml8NKaYGCHWeK9Bu2nmL887D2oFE19gbCaTlgpbwYXJNi
	 yVjdb544XroL1bFUFsNkxj30I3d80qk5st9Gg8wF4ikG+OmkAzosw1BnCGZusRinGy+YP
	 TF/gQLfL1hBtiQtomcQy/cvtDYXT/9CmTpyxin9LxLwM0AMib6My4DDcKgNv0gYWBVnoH
	 RJPqX8qm7mgRMgcsJOd2g9i9Mg9scREi7S4Z8Owf9rFD5FVIQZb9KM2ximtFo12HcF0v1
	 yslOCkSBAJ5ncPAbzjB7Ca/pqkIdPfCBkTe7yjDeLXsp6EL3gYs/lgZvbb7OU/D2BqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481212;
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
	bh=Jq1AHXJBDpj4FfCy28QjOhFgIs25bip4qJR1DRH1lpY=;
	b=3dv8EZWd0ZX6PF2+adHbl633bVtZxuwOxsZmYGGwqts0izhhwubA2fOP8+4qxw0bHJgw
	 C0yusJQbM6rqPYm3DZ8YoX18+xL7MWyiPsL2tF0pwPJsp3m6I2YxDyfLlJymOjvhs9zMh
	 BENH2iG5TCyrhBdVBT9P2/LONbDMGtUPlqgrfShgKonUQFdAPdpjwGbozz1QWCx6e+U+2
	 bHjGUZ5z4QWQrtNqrhVOKgnsNS0IVnXjhJgLnu/iXuHEdcAFxxx6x+335azwNir1gBveM
	 LwBX27iuM1Tl18W3ZX0cGq7zR4Pn0P9mj4R7t1oVmv7YTpFYoB1Nd53XwgC6m0lKQ5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rJ6LAKUe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.3
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012003.outbound.protection.outlook.com [52.101.53.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FDE606A31D;
	Thu, 17 Dec 2026 04:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rJ6LAKUe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AJT7TjUvOVbB00h9PjWYsx2ZXHWSy5Genv2NEJwTMmQryzXGbpTlb1VCiBLhzSvqJTfx+LxK3KRDue+gLd8esY3tUUGfjuusT1boCWpYsshgwG2Ai7j3DqjfeSnRGpw2C3zzdVFlbLzyc5Gx8QbThpEgtfaxuTek0Rq2qSoO5bZrTsnNYG3sqbbJ5b+4MHsVzqDhNXb+DmKrd7ehWbvkVWfvMo1IfePwK8lWceaqoGNe46vgXO/3Z24bMr5MkzIQviG32cOydpfIYnyE0rAfrpodDTIclHIVdXFk3LNof7uBvfPutWoOJxk/t7Sjh9S70P9YwAAszrlHx2xo5TBZMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jq1AHXJBDpj4FfCy28QjOhFgIs25bip4qJR1DRH1lpY=;
 b=mk6R3Tu7dN/R4s4UcVHZLGXVASF03AIwZ/NwEETqa/9ycqLR/zlEYmDQM2g6AVqOg2XsTpur7hOcQ8swnAzOdV7cHIW4hjrAdJQKB1kEOKjeHkKPlPI11+o0C8016pTHwqC0cUX5J2ga0VEEPhFCMUswZIprMUIQoo+B/49wsbzrCkYixpqjsZQPtjffYoIdUEJARsZ/EMeHMRz4WuhCFtyCCalie+7AMo+KcEZJxVGyosvSfxveIpRJzXApG8ok28RiUgb+KFt94oSUStLsObPTd/o5vdQI+JidWg/urX7GONzWOUOFMw8CDHsDfLX+C3v6E09YToVc+5Zrsui0XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jq1AHXJBDpj4FfCy28QjOhFgIs25bip4qJR1DRH1lpY=;
 b=rJ6LAKUekBJvBLz5VXOOrHVCqFq5aTAyKciGqOmiq9ml36UyB21J4QTWJghHbVg3YKml3LGDGeY10C2GcHJ6gECnbPBtdxSGknhKkx5U2YU/JtN+9jOL+YuokD03ck4GvzlKLH6INyPv+uBDiZS4/eRyd6nuGgWAO7W7q+1vYWQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS2PR12MB285917.namprd12.prod.outlook.com (2603:10b6:8:401::20)
 by SN7PR12MB8433.namprd12.prod.outlook.com (2603:10b6:806:2e5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 04:20:08 +0000
Received: from DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9]) by DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 04:20:07 +0000
Message-ID: <5ec28079-5cb4-01b3-4b40-f5752f075660@amd.com>
Date: Thu, 17 Dec 2026 09:49:59 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [for-next v6 4/5] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Content-Language: en-US
To: Leon Romanovsky <leon@kernel.org>
Cc: jgg@ziepe.ca, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 Jiri Pirko <jiri@nvidia.com>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
 <20261211092234.1169845-5-abhijit.gangurde@amd.com>
 <20261216105330.GI32164@unreal>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <20261216105330.GI32164@unreal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0100.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d1::8) To DS2PR12MB285917.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS2PR12MB285917:EE_|SN7PR12MB8433:EE_
X-MS-Office365-Filtering-Correlation-Id: 58fbc1e4-766e-4c68-6e12-08df5bf50809
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|18002099003|22082099003|261028144727099003|56012099006|261022105027099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261021135927099003|261026121527099003|261026140227099003|4143699003|11063799006|5023799004|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	de7zsd5z6aLebAxh52ZaKFmixR1f26pJ0W9v/ypiS8JJXiKMnphSEzSFh5kkQbEXvarQQN1hRMS3JcxqqpPPUmtvEAIC/d+2+h5Zb/Yo9LmnRCXrC12qtrTorMEU4VrZFrjlYzzUpHqwJN7F7vxgk0ivsRuYoflQDeABYtFIDHJFFQB5GsAxt3gkLr+ZcFdPnOaz6QVocYvwqi20LCU/ob3lESP8J9uuhLIQ5g0WVX85pHhJDs0PMCvwn7oGv8SZYq2/06SlB4e7y9t9npkpsVhaNch6/RQG2bwRGj/nWkt2o81rul6yVYIqauGji2Hhrx/QrPAXvlV8HMT7RLgUJRtpnn3fIy3DXiOW7p5ysQf+iJnDAW/FNZHsnCnsgueYBQV5CErDMJ210/9R8z18eSP3cIOZn0Zp6gq8SAkg/eQ69seiqBAhiPbequVUjKmnF5FS2lm6kPEPcD8hmlqFLD+hD6EqpmfUUqaDa/Y5O5kYFFaBNyn1xtAo05dgrqaaoJmxLxZ/gciiBTBVmr/4gINlITlozV0niR0khO+MlrWzU5uLXUjEpo0vwkAUhodOhGYSFu+798zJpPhdEapz2KHvid6qWXNBvvWp9ZWI5cZXLS/LIou7CDhNhQsdbCGud4uzBW4Mf/Dh3JMuW/2WPV/9p9jrF/A8jEJRK59zCNM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR12MB285917.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(261028144727099003)(56012099006)(261022105027099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261021135927099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(5023799004)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UzNpQVBoVVJFdEZKczA1bno2UEYySHJ4bjY1aWZwdEdZMXBSWUc5d1U1anNt?=
 =?utf-8?B?cHhjZ3lVT3JzcDdlbDdFeGpHVWRSRkJJeGdRWGlPYXVZUllZUUhQME1TUm05?=
 =?utf-8?B?Nms0WU41ZkdrOVZNUEpQaFZUTVo4aVc5VGl0T2V4cStIeFhLTUxkL1UwN0xL?=
 =?utf-8?B?dU1qTS9IRzJYSW1OWTlNRkdiWEJEQ2w5eE5SNllDdjg2L0ZjWllQMXdZRDNv?=
 =?utf-8?B?SGdZN1B6R1ErcUdpemMzWVVUSjJJZll1b210cStESDV1NHduSXhvdWZXcGxQ?=
 =?utf-8?B?QStlOHl5WE9PVGJwSURBWk4vNlJrUVBCa2NTZllHbTVUUTUrOUFpL3ZKbjNU?=
 =?utf-8?B?UG5qdWxuVGZ4bk9CWVZFS1UzQVBJcm5SVHlHVE1oci9HaFVtVUx3ZlN2cUdG?=
 =?utf-8?B?d1hPblBSRndzMWM4MldXVWl5NFhwSkU3TDN3b0xBMis5RVR0d0dwTi9ISzJQ?=
 =?utf-8?B?WE14dnRxL29KTVI3cFNmelV6UFhmUmJBNFpReVZpSjVTQlRpM01SOTZsZ2tn?=
 =?utf-8?B?MTl0SDdPcDJueGRhSmVjUGxESmlOYVEzd2NmVEZnZkYxWkVydFJ4VkorYjBq?=
 =?utf-8?B?K2lNZmtTN0labDRtdkxuSU5IWEp1akxyZEtxbXE5eU1NZ0xvOUFQZDRQd1FH?=
 =?utf-8?B?U1NvTlNkQmJoZEZVUFFXbzRVU3ZvekJudmh0bEttUVFOOFljU0gydm1jcEM5?=
 =?utf-8?B?T2dEOExrZ01QTmlxZy9WU3hqTEw0RXp0RUZIajlnakpiNWxiMUdkNjhzVkdP?=
 =?utf-8?B?dFh1enpuOHlvbkRMSmJldEQ2TSthUFlaTEJGL0VnQTliUkhIZXdydHU4aHpn?=
 =?utf-8?B?cE1seEMxRFJFZktVMFRmaDU2RGEvb2hFRHNtRTkwenlQaDRGZUlOMUIwN1Jw?=
 =?utf-8?B?UzhITnhrVVhhLzZPbEdLT0VlbW0xVUptdFdHQkxQamtWeHFPNUd4Skhuc2Jh?=
 =?utf-8?B?SzF5dTF1OVExQlRYcDdqM0k3WEpRa0YvbzN1c2NvRURVWU9BQUdrNVVtNksr?=
 =?utf-8?B?UWVvWkxHSjRxTmdBQ29PS3NLSVorZktmQ0RyNXd2VWl3YTB6azZLczhSS2E2?=
 =?utf-8?B?dE56U3lpN1BmMFNTTWVUM3NhbHBsV3ZEdDJ2bTUralliSEplemNYOFN0K2Zn?=
 =?utf-8?B?ait5U3REclhyL3Z5NzVucVpOTmFsV1phaWlLZWd4UlFUd1dGWmhHc2t3Q3Y5?=
 =?utf-8?B?Z25uMFpxTEVPMzhEMFFXSHluQkRaL3AyMi9DNER0MmxtczVlMUZnV2p3elFH?=
 =?utf-8?B?MjB5MktNM05GbG5jOGRBWmtaQlFyOVc5N3FiK3VrVlliMzQwNWV5aE9FK1d1?=
 =?utf-8?B?VlBBbkNyZjhBaTRwazB2TitaRTMzaVhBYmVhbEFiSWM4RWszVEtUMzM0clgy?=
 =?utf-8?B?bldrUUxhV3o1RHJaVHk0QU5oMTd1MUxQTUl5dFlsKy9neHNzOWFtV05QbVo4?=
 =?utf-8?B?RE1hL0pUbGM3cHlKbHhWUjRjNDVFMjc5c2s1TVhQQ0RTU2FobnhxWTJZWkxj?=
 =?utf-8?B?a1RUYWRpWWpvS08xRTB0RStWd0NBVkdrVnhNa011QTNQaDJTRjlRZ09FeVhW?=
 =?utf-8?B?WEhGZzY3U28rV0pBQVdDS0hyS3lsRkdnNGNMeUNNQ3ErREJ1MjlGOEZWdmJ0?=
 =?utf-8?B?clYvNitwQkJYRll1dVI5UHZEeldtY014aHhIUHpnWHVVK3VJRFhjTmNGalFI?=
 =?utf-8?B?a0IrVnk2RlZIdEVxZ2Q5dXhmVndqK2o2WGJ4MkdzZnVnQVFTZGZGUmxiaW1j?=
 =?utf-8?B?OEEwZHpiL1k3Z0Fza0tUaGxRcldwbHhmbW92Skw4eXB3clFmdjlObXVYamMr?=
 =?utf-8?B?V2NIeUZybEJLRWpvdHBPSDZDbW9tTmlOdEJLRkhOZExsVWV6V1lKb2JZRVY0?=
 =?utf-8?B?dEFYUGZxay9TYzU2enB1STVFL3RCYXRxN3FVc0ZsRXI3TXhnSU9RV1Rvdmxk?=
 =?utf-8?B?RkpuZmtvVndMMEx5VVFudlZoYXk4c0l0aEZ2VlRnam04My9BbTFzUjRYT0pu?=
 =?utf-8?B?MGJ4Ty9KRXc0Q1h0U1JKZTVXZlpsQmtZYW9zeTRublQ5aVZyWUNINmNFWFJZ?=
 =?utf-8?B?cmVYeFMwc3RvYUhsUEo5aGlQZGFscGxVbTF1NWZCSWxNY3p5RjB3RW5UeGcy?=
 =?utf-8?B?QnBjNlJkc3ExS0JaYkZRQWJEUDlmeWVyb1diM3pmYlgzNDk5eGt3NFBXa2RS?=
 =?utf-8?B?cXRlK1N0ajR2K3BkUlFGcUNSTnFUMFVSU05RRVRuMk9VOVRxanhQSW9uRTFH?=
 =?utf-8?B?QXd1WFFiQkc3SUE0ckNXcHFZTTlVTER3QmdYa2RFWk8xVllPRGlNZDhhQjgw?=
 =?utf-8?B?WGg2TnRoZVBoTmZ3MSt5MkNiNEhTWW9mMEl3SVpqZ0Yzc1U3dnl2Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58fbc1e4-766e-4c68-6e12-08df5bf50809
X-MS-Exchange-CrossTenant-AuthSource: DS2PR12MB285917.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:20:07.6251
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9kuwaO3Y+Dbau8MI6b4io4z8vxd5q6NLNHYRD9QlEGND2Vh9BjCN2cpevp+UwORFp41QCbTFtgNCmFG+21K9PQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8433


On 12/16/26 16:23, Leon Romanovsky wrote:
> On Fri, Dec 11, 2026 at 02:52:33PM +0530, Abhijit Gangurde wrote:
>> Userspace can now pass each enabled CQ ring to create_cq as a
>> struct ib_uverbs_buffer_desc in a per-UDMA driver attribute, instead
>> of only as a raw address in ionic_cq_req.
>>
>> Register two optional UVERBS_ATTR_UMEM attributes,
>> IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0 and _1, on UVERBS_METHOD_CQ_CREATE
>> through ibdev->driver_def. Support is advertised to userspace in the
>> next patch, once the QP rings are handled as well.
>>
>> For each UDMA index in udma_mask, ionic_cq_get_user_umem() pins the
>> ring with ib_umem_get_attr() on the attribute for that index. The core
>> resolves the descriptor, so the ring can be a virtual address or a
>> dma-buf and the driver does not look inside it. req_cq->addr is not
>> used when the attribute is present. Without the attribute the ring is
>> pinned from req_cq->addr with DMA_FROM_DEVICE, as before.
>>
>> A ring passed in the attribute must be exactly req_cq->size bytes, so
>> the page table given to the device covers the ring and nothing else.
>> Any other length is rejected with -EINVAL.
>>
>> The ring page size is still chosen by ib_umem_find_best_pgoff() when
>> the page table is built, so a dma-buf whose DMA segments are not page
>> aligned is rejected with -EINVAL.
>>
>> A ring passed as a virtual address descriptor is mapped
>> DMA_BIDIRECTIONAL, because ib_umem_get_attr() derives the direction
>> from the access flags. The core CQ helpers that map DMA_FROM_DEVICE
>> only take UVERBS_ATTR_CREATE_CQ_BUF_UMEM, not a driver attribute.
>>
>> An attribute for a UDMA index that is not in udma_mask is rejected
>> with -EINVAL. The kernel admin CQ path passes no attribute bundle and
>> is unchanged.
>>
>> ionic_cq_req and ionic_cq_resp are not changed, so older providers
>> continue to use the write command path.
>>
>> Reviewed-by: Jiri Pirko <jiri@nvidia.com>
>> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
>> ---
>>   MAINTAINERS                                   |  1 +
>>   drivers/infiniband/hw/ionic/ionic_admin.c     |  2 +-
>>   .../infiniband/hw/ionic/ionic_controlpath.c   | 57 ++++++++++++++++---
>>   drivers/infiniband/hw/ionic/ionic_ibdev.c     | 17 ++++++
>>   drivers/infiniband/hw/ionic/ionic_ibdev.h     |  2 +
>>   include/uapi/rdma/ionic_user_ioctl_cmds.h     | 15 +++++
>>   6 files changed, 85 insertions(+), 9 deletions(-)
>>   create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h
> <...>
>
>> -	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
>> -					req_cq->size, IB_ACCESS_LOCAL_WRITE);
>> +	umem = ib_umem_get_attr(&dev->ibdev, attrs,
>> +				ionic_cq_buf_attrs[udma_idx], req_cq->size,
>> +				IB_ACCESS_LOCAL_WRITE);
>>   	if (IS_ERR(umem))
>>   		return PTR_ERR(umem);
>>   
>> +	if (!umem) {
>> +		umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
>> +						req_cq->addr, req_cq->size,
>> +						IB_ACCESS_LOCAL_WRITE);
> I see that you are passing slightly different parameters, and this, together
> with the IS_ERR(), !umem dance, looks strange. Since
> ib_umem_get_cq_buf_or_va() calls ib_umem_get_attr() internally, it would be
> better to reorganize your data structures and control flow so that you only
> need to call ib_umem_get_cq_buf_or_va().
>
> Thanks

ib_umem_get_cq_buf_or_va() is tied to UVERBS_ATTR_CREATE_CQ_BUF_UMEM, 
which is a single buffer. An ionic CQ can have two rings, each with its 
own driver attribute, so I can't pass attrs to it. The second call is 
only there to keep DMA_FROM_DEVICE on the legacy VA path.

Would a core helper taking an attr id with DMA_FROM_DEVICE be 
acceptable? Otherwise I can use ib_umem_get_attr_or_va() and accept 
DMA_BIDIRECTIONAL for CQ rings.

Thanks,
Abhijit



