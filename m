Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375772;
	b=EFl87mlQCdSpqaMqfZLa/cwLJV9YnOa45G9cX7/WASnFcegxTd7FSRziijPSALdKFr2r
	 RxCWnVYDNNtcOVoBUcTHcLNDsENl+bPUAVvcp32YybwEBcu3E78JObM1VQuKMWp7ehopZ
	 JETl/3jhRR14hK29QtEuuslWN32rRNBwkyB+T5G5WB7RAaY6kbp/hBbMTTP9hOLbOY+wW
	 dcwdZwxjpvw5uBQSg6M7nC/A3AqE2IOIlqLF6dpA3HaZBYicPxxKsLtj+IW0USw3NRqaC
	 jPRAYj1tX1qc6kfi8Tvr362aBoZlnQW/lFwCUgesXXTn8b56esnXKeQZAf0RxR+scKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375772;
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
	bh=Wps2uu0yZ47cgpzIxyqiCYQDDYqyXQpwmLHii7Jdku4=;
	b=ls3BAcE7FJgBLnADoFYqNRrUkgrDyJYctzkToxVtP9SOhFHxvWOsCKowq0qqeQnDgFdC
	 MD6nBqjvmwjp3mUZJwl6F1TPL28wVWUrfUUHgm1Tbd+SwMaeq/JlZRZOR+LSgEmJRaq47
	 npZeqTWsfKwZZ27kpms0tWEU7fiEkOxHVb8jWtT0yA46Rpmdqt2MQa8Ice4hHcFkSVUn8
	 HjyYbisamisq2sFHQJgH+qYrHQdcr+px8m+93YtNsgjZaODIHA9TbvyACr6iSkqTEkMD3
	 CYHDWqVtAX5nhNldW6qqtafRXWgVFuZKVvgKnKEpIjXzZlmtep88GvVc99ctJivN1Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4yYpGM2k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.23
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013023.outbound.protection.outlook.com [40.93.201.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA431606A322
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 09:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA431606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4yYpGM2k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VrEvNy92oEg3xnH259JO+MUI1jD5SRSN8XGI337wdbYj++Lvk/n2K+ztXLZa6ky0CGJJBwwUNVmu7gAz/AmciKOm/36205mYkTuxS5yODjR9L16nB23kveb7yYRsim/AL/Atbib6J0jBWOGQmlPwO7GVTH4JcusZiLclzM4SKM0+gkqKageTAn+xe66ryj3Oow9ToG5WKqRA6Y+OHoamg+cQ8XbwzL33JommPj1bO7bGJC+nz9DmzGwKYXNu+tbnHCCTeqgi73uCAbVEeByymPyHig6bZF2rCT+JgIq53hUMOFbLHFgnYicqKyIzZH7PZto/syOf1Y3Jk7wsoFZyLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wps2uu0yZ47cgpzIxyqiCYQDDYqyXQpwmLHii7Jdku4=;
 b=BKnmJ2QOSZojKQ8A6XRflMSDD4w7ye5h6E+c9lrmC8Y0e6ERPB51+dBwb8aO9b6Kfc5gO/Vbv9Z6e9+8jVHJQ02DAFWza1r5+UU9FFtPI1JMyizy46mv0gbrrwNBPdAKNzLjJr7d16/pdHrQKb36W4uSjHujZFhwS6mh0aNgGvDMhL4OiL5xPwiSrP5ZXu1KXhpptHi9qwk9rAvuG8LY6mp0bhuyfwKtI2/hGWtEVhswIDAbfl4OkoqEs5N+S9esSPxUdmGqrJkOGOJ9Qu+1xgIgJvdxELudYOQo9ejaCFucWZiw8x2IWxxaVv/vVH+mN/PHuJHAP/yn3czgW/22ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wps2uu0yZ47cgpzIxyqiCYQDDYqyXQpwmLHii7Jdku4=;
 b=4yYpGM2kQLeThmh+Ccy5fq+9WHoiMlR/mot4RyOImzjE3TnuYEV7OCOY7WfNsXpzzhM448l1LpUlc/e1lB0HLLOgX/J0rwAJoEU+dz4Eg4AmJ7Bi2EBB1Gquwpf7yZa7m4XdXkc/w0x1UE+sT6qqqZUlXbSCRmTjL3DZWyiA3zY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB999102.namprd12.prod.outlook.com (2603:10b6:8:2fc::9)
 by SA1PR12MB999083.namprd12.prod.outlook.com (2603:10b6:806:49e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:16:10 +0000
Received: from DS4PR12MB999102.namprd12.prod.outlook.com
 ([fe80::dd7a:c52c:c74c:2a25]) by DS4PR12MB999102.namprd12.prod.outlook.com
 ([fe80::dd7a:c52c:c74c:2a25%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:16:09 +0000
Message-ID: <6a31d7e7-4f26-46b0-8b5d-473a70c6fafd@amd.com>
Date: Fri, 4 Dec 2026 14:46:03 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [for-next v4 3/4] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Content-Language: en-US
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
References: <20261203110805.2577721-1-abhijit.gangurde@amd.com>
 <20261203110805.2577721-4-abhijit.gangurde@amd.com>
 <sashiko-outbox-247671@kernel.org>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <sashiko-outbox-247671@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0050.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::14) To DS4PR12MB999102.namprd12.prod.outlook.com
 (2603:10b6:8:2fc::9)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB999102:EE_|SA1PR12MB999083:EE_
X-MS-Office365-Filtering-Correlation-Id: c5e58b73-517b-4e2c-6e8b-08df51e73bfb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|261102130727099003|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021135927099003|261009220027099003|261009221227099003|261009223327099003|261009223027099003|261009221727099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	MTg6cPJ4I9E99hhEmwffbpmbQS0dOz00+FPiO9nY7l2HfE/EunRpWCNBP4qrZaQexikm8MaogUAKjnaDNpAr4vnluHdjgZt4Wq1c4/DC8h+05neKEbHLFroY/HLgGNnmdjw4J5IVqDhmNey8QKcazjoq5gzHuWl+qRayvlru4YERsyUMcM5mShgswucWW979PC0MR9/KDtT3ENEl6Hem8PF9mSFcWE5xWMHPIT8/EqXgOYfjbUq67yEfWBirg7hlxK3334qA9xShchF+6Uk4QI9S84/trdOnCtd+8QkhHSYMZPDVb9FjoA9ui8kKhHVp1/Wrq5oMkHDEtcHc16C6nmqsQnmN/euAlDwIcLOFaf9lFTYus7Y5SVZ6AaRsXf1WDNrStVLHgvvDcfpEBwdmuad5/amMQ8RH6T4skpuJOCDa1yqwGUr3ph7otApmr/5s7nqAdA2EQTF9uwegW0MCnoDgrvksDtiSgRqZqETu3rIMJ4b4V7P4vbNMPb4UW1J6LedqFSAkHZ/pBmuQp4GQOX/UQael+vMbd/hoo4YwzS/nJ668yY5grhueD6v8ZY2167YZkGm6dJyKOabYWrBB+yI38UI5lrjb9OZT5VrLRSp2odBDnsU7wukSk6ayhrYsb0vc8+jWuu9aJwQtf5JnyRi3vCwgmXbGBq+tqL+r0H8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB999102.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(261102130727099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021135927099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009223027099003)(261009221727099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1M4MGxqeHkwaHdoWFdmeXdvcTdPWlUwSXlnMGs0RytTWGk4MTN0ZnF4U3NV?=
 =?utf-8?B?UUpVOG5iTWNWaFJIOWtGTVhFS1JjODJiSUpZSmFISFJhMUo4cm5vOFFCdEF4?=
 =?utf-8?B?amRvd3FmYVEreFhuYUd3Mll2ZnltYWJIUDRIajc4VmFTeHVrWEVYUThXZG15?=
 =?utf-8?B?WjFqWjdQZ3JnTE9vS0tDcHA1eGcydWI1eTVxQ0NyRXQ2aDlBZ0dOTU9TYTNu?=
 =?utf-8?B?V0VBTXlPVGhFbCsxVzc3Y29Xd0hoVUxPeStBbk4zRW9LNG5hRE1tcDJOQ1V2?=
 =?utf-8?B?VXhwWUwvY3EvT082elpWVlVzbXBQSlpyV2ZaME5lbWUwcGNEamRSYVcwSVUz?=
 =?utf-8?B?cncxVkdVakJ6SThtRFFFazNQcUR0QlRoYXpwT1RBUm45SmRFMjlzZ0VjV2lO?=
 =?utf-8?B?c1VQTWlUN0JOZy9JNHhYbVVNTmJSN3pOVWkvaWxVVXN0V2J1RmF3dUY4RVRB?=
 =?utf-8?B?NGgvWHdXbG5JYVFVb1JyRzRRWEdKRjRqLytPQ1hiQnNwdnRxOVpRcUdSUTBE?=
 =?utf-8?B?d20xSHdYUUxjS1IvSkk5ckZpWDRKenpSRkxDZ3o4SkttREcvUGgvY2NqLzBM?=
 =?utf-8?B?cEZXaUU1dldMd2todGw4ZzA2bWhZcmVpZDZBVjBtUzBtRXVlblN5YjEyajRl?=
 =?utf-8?B?UVVickh4TVRXN2c2a2I2RlR5WnhEZ1Y0eEZBU1ltckZpUlpoeVNVQUpVa2pW?=
 =?utf-8?B?TGVVUStGSmw3cE9rQ1pXZHZ2bEJhZ1dOOThCbHlwVkVDZjNXVDl1UlVrNVl0?=
 =?utf-8?B?dk9Ubzd0UDgyZiszdDkyNXBwZWNYVDRQMzNsMGxlOUMydlZQbHhKUTc0NzJv?=
 =?utf-8?B?WVRCTkRCQW5EUkh0UkY5d2Z2ZkNoZm5oeFdKemhZK0lwNFpLdjVkNXhLMzM2?=
 =?utf-8?B?cTdFM3hRZS9TSWFNNHZILzRYV2xzZXV2QWlTaEJXdmJvampQeFJDZ3NIam1u?=
 =?utf-8?B?cVVDODZKWEFNU0l2Ung4ZzFSYWs1WGNic0JFcmxUYzJTNDIrY2t5RVpIeTJ3?=
 =?utf-8?B?UVAwR0pLRjg5dXY0TkhMYlVSZ2k2ek1aSndhQUxmaXZZL1lkT0FhMTd1VVVB?=
 =?utf-8?B?aWdiVUhvaFZQemp5U2JDbnZFVFpaeVRQSjVMN1JsVUdJcHY5TUxuS2pOdWw1?=
 =?utf-8?B?WFpxRDFQdTFIdTRyY2dTY0Zka0g1cSt1THhrSEVZM25kQkpyVWM5UGtsb3p5?=
 =?utf-8?B?NEhlRDJmdGE5WmFvRDNBN2dod0dTbnl0MXhkcEFtRm42M2QwNjdoUHQ4dzIv?=
 =?utf-8?B?RXQ5T2tYNW5vU1BNdHYxWEVYV1R1TjM3M2ZndjdHRkUrby8vUStPSnRxZmNQ?=
 =?utf-8?B?Y1FPTHBoSFo5Y2N1NjdUNDVaakxVN1JnTUo2RThzSWZHWVpmbzY1ZnlhOGhr?=
 =?utf-8?B?Qk9OTFhLd09uemc4dVgvSmxiUHRhbmRISU9ydUUzOEQ1bW1PVE9wdnE3UFQ4?=
 =?utf-8?B?L1VYNUdpenZYZnNXc2duL1FyUjdKKzI3b0pKWHl2M29GaVdrelcvYVlTWEJW?=
 =?utf-8?B?M1lmb0EzYXlXWEpXUEhsQWtDK01Nc0NPRURYQlVibDFCY2tRU21lK2x4eDdP?=
 =?utf-8?B?K1Q5V0pCTnhSUndDSXlYa25CUFJNSlBxNytJQ1VjTDJadWkvTWhwc3JsNnhB?=
 =?utf-8?B?WkUwYS9rR2I2c05GNjE5Tmh6LzUyVUdzcnV5aWY2dFFrVWY3NHhmVUwwQmtn?=
 =?utf-8?B?QkdndzZ5ZzlOMGFTUzBDbWZQNHI1cFdhNWdEenZBU1dSOG0rY2x2TGpja052?=
 =?utf-8?B?Rk45bTZ2YjVPTlBLWjl4eVRjNFdMNVFCVkJRSnl6QXZSK3l5aVVRTm9ZYnV6?=
 =?utf-8?B?NzB2TlowM3FWU1hqV3ptSEJCa2hFTHoyRFlNWjVxZjBxRlltenNsOW9ueW42?=
 =?utf-8?B?dFF6ZVJjdG0xcUdQOEVGTFpZNkJ1UjhoM2swNlFUZXJkNFRTRlBMVzJ3Q2k0?=
 =?utf-8?B?VGp1VzRubDFaOG9qcDBTbFFPb1N5ZUhUNzlnQ1pDNmZUd1NObWRYL0V1amJw?=
 =?utf-8?B?TitSbEtFKy9oYjV5a0RyU0loVFd4MzJmV3VLbWUwUHJ5RUovem0zYWgyQm9Y?=
 =?utf-8?B?QVJYSlFYQTI2YjFWVUNtRFZOVlpMZXdEWS9ha1MyY1lkSHYwNUZ0MVhsZUto?=
 =?utf-8?B?R3JGczJiSkRkR2VLNk1TK0VBVmkxSzhvdzJXQVRIdGFIT0tUcXdYVCtqYXor?=
 =?utf-8?B?VGVZVnVNVGxGRVdJZzNoTUFwcjBwY01PVGZhNTFXbHMrMGpkaWZIK0FxY0ZB?=
 =?utf-8?B?UStpMnZEd0NYYmNQMG95ekppSVg4MkQzaGVya0V0M0VlRGxMeEVjNDRCMDVw?=
 =?utf-8?B?VW8rZmpPZUtzdUIrYTdUVWloWjNScUdUYmhheW5kMzFsdDJOTUtTZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5e58b73-517b-4e2c-6e8b-08df51e73bfb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB999102.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:16:09.8693
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O6KvS413RmyaHJNQH5vaz4H/YoDN1osJDTjNT0LF0VXdDXrF8R5c5Cp+OAJpmR9Dy9fyR3O2/Az/2Md71ECnxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB999083


On 12/3/26 17:01, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] RDMA/ionic: missing dma-buf SG alignment check in
>    ionic_cq_get_user_umem()
> - [Low] RDMA/ionic: unimplemented UAPI comp_mask bits added in
>    ionic-abi.h
> - [Low] RDMA/ionic: ionic_alloc_ucontext() sets CQ/QP umem flag before
>    QP support
> - [Low] RDMA/ionic: add unused, undocumented UAPI comp_mask flags in
>    ionic-abi.h
> --
>
> commit e6e85a53b2db04807e567070469fd5988b9bfc26
> Author: Abhijit Gangurde <abhijit.gangurde@amd.com>
>
> RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes
>
> This commit allows userspace to pass per-UDMA CQ ring buffers as ioctl umem
> attributes via ib_umem_get_attr() and advertises support with
> IONIC_CTX_CMASK_CQ_QP_BUF_UMEM in the ucontext response.
>
>> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
>> index 3abb8c01daf6b..c3a47aa108e44 100644
>> --- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
>> +++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
>> @@ -76,23 +76,42 @@ static void ionic_put_cqid(struct ionic_ibdev *dev, u32 cqid)
> [ ... ]
>
>> -	umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
>> -					req_cq->size, IB_ACCESS_LOCAL_WRITE);
>> +	umem = ib_umem_get_attr(&dev->ibdev, attrs,
>> +				ionic_cq_buf_attrs[udma_idx], req_cq->size,
>> +				IB_ACCESS_LOCAL_WRITE);
>>   	if (IS_ERR(umem))
>>   		return PTR_ERR(umem);
>>   
>> -	/* The ring is given to the device as whole pages */
>> -	if (ib_umem_offset(umem)) {
>> +	if (!umem) {
>> +		umem = ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL,
>> +						req_cq->addr, req_cq->size,
>> +						IB_ACCESS_LOCAL_WRITE);
>> +		if (IS_ERR(umem))
>> +			return PTR_ERR(umem);
>> +	}
>> +
>> +	/* The device is given whole pages, and only those of the ring */
>> +	if (umem->length != req_cq->size || ib_umem_offset(umem)) {
>>   		ib_umem_release(umem);
>>   		return -EINVAL;
>>   	}
> [Severity: High]
> Does this validate scatterlist DMA alignment and contiguity for dma-buf CQ
> rings?
>
> ib_umem_get_attr() can return a dma-buf umem, where ib_umem_offset() only
> checks the logical byte offset in the dma-buf rather than the scatterlist
> DMA addresses or interior segment boundaries.  When a dma-buf exporter
> produces scatterlist entries not aligned to host PAGE_SIZE (for example,
> 4KB-aligned GPU VRAM on a 16KB or 64KB PAGE_SIZE host),
> ionic_create_cq_common() passes cq->umem straight to
> ionic_pgtbl_init(..., PAGE_SIZE).
>
> In ionic_pgtbl_umem(), rdma_umem_for_each_dma_block() masks unaligned DMA
> addresses down to PAGE_SIZE and collapses discontinuous sub-PAGE_SIZE
> segments into one entry, causing the NIC to DMA-write CQEs outside the
> exported dma-buf.  Validating the umem with ib_umem_find_best_pgsz(), as
> ionic_reg_user_mr_dmabuf() does, would reject unaligned or discontinuous
> scatterlists.

Possible. Will address with ib_umem_find_best_pgsz(umem, PAGE_SIZE, 0) 
for CQ, SQ and RQ and rejects it with -EINVAL.

>
> [ ... ]
>
>> @@ -448,7 +468,8 @@ int ionic_alloc_ucontext(struct ib_ucontext *ibctx, struct ib_udata *udata)
>>   	resp.udma_count = dev->lif_cfg.udma_count;
>>   	resp.expdb_mask = dev->lif_cfg.expdb_mask;
>>   	resp.rcq_sign_bit = dev->lif_cfg.rcq_sign_bit;
>> -	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS;
>> +	resp.comp_mask |= IONIC_CTX_CMASK_IONIC_FLAGS |
>> +			  IONIC_CTX_CMASK_CQ_QP_BUF_UMEM;
>>   
>>   	if (dev->lif_cfg.sq_expdb)
>>   		resp.expdb_qtypes |= IONIC_EXPDB_SQ;
> [Severity: Low]
> Should IONIC_CTX_CMASK_CQ_QP_BUF_UMEM wait until QP ring umem attributes
> are handled?
>
> At this commit, UVERBS_METHOD_QP_CREATE in the RDMA core already accepts
> optional UVERBS_ATTR_CREATE_QP_SQ_BUF_UMEM and
> UVERBS_ATTR_CREATE_QP_RQ_BUF_UMEM attributes, so a userspace provider that
> trusts IONIC_CTX_CMASK_CQ_QP_BUF_UMEM will reach ionic_create_qp().  Since
> ionic_get_user_q_umem() still ignores those attributes and pins q->addr via
> ib_umem_get_va(), QP creation fails with -EFAULT when q->addr is zero.
>
> QP SQ and RQ umem attribute handling is added in the following patch,
> commit "RDMA/ionic: Accept QP SQ and RQ rings as ioctl umem attributes", so
> deferring this flag to that commit would keep the series bisectable.
Agreed. Will move the capability bit to the QP patch so each commit is 
consistent.
>
> [ ... ]
>
>> diff --git a/include/uapi/rdma/ionic-abi.h b/include/uapi/rdma/ionic-abi.h
>> index ac48fcd19a4f7..f499f083059c6 100644
>> --- a/include/uapi/rdma/ionic-abi.h
>> +++ b/include/uapi/rdma/ionic-abi.h
>> @@ -24,6 +24,9 @@
>>   
>>   enum ionic_ctx_resp_comp_mask {
>>   	IONIC_CTX_CMASK_IONIC_FLAGS = 1 << 0,
>> +	IONIC_CTX_CMASK_UDP_SPORT = 1 << 1,
>> +	IONIC_CTX_CMASK_CQ_NOTIFY_IOCTL = 1 << 2,
>> +	IONIC_CTX_CMASK_CQ_QP_BUF_UMEM = 1 << 3,
>>   };
>>   
>>   struct ionic_ctx_req {
> [Severity: Low]
> Are IONIC_CTX_CMASK_UDP_SPORT and IONIC_CTX_CMASK_CQ_NOTIFY_IOCTL meant to
> be added here?
>
> Neither flag is set or referenced anywhere in drivers/infiniband/hw/ionic/
> through the end of the series, and the commit message does not mention
> them.  Since UAPI enum names become permanent ABI once merged,
> unimplemented enumerators should be omitted; if bits 1 and 2 must remain
> skipped for userspace ABI compatibility, noting that in the commit message
> without exposing unimplemented names would avoid dead UAPI symbols.

Will drop the names, leave the bits reserved and note it in the commit 
message.

Abhijit


