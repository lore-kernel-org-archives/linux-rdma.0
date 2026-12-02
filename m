Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796212015;
	b=TyteDwY1SoBwEmIuPasV4cal1M4WAqmBuLlsE1Vgh8Irjbm2yaK4o6eCCXwxSh/G7fXI
	 8eLpBAhTIs9S3olRo6VU8Gjk9av7f4H9DObsgvL2PJboT2/P6TwmTbMlFAGeTM8QYJ0xR
	 kf2Bf2xiU5505yS6+aX6WmYY/GnJ7rm3ZbBxkxWIRxvKpjMIx0o/xocv49k340fzbR4Us
	 /LxKgj/TQE33iUc7z+zmZLb0y0OOKHIK7S7moLmyxmCRs+dAggWwesl2MjGZBRKHH4i4R
	 QM8vB8MpGYzCK4juz7RaUYuB/1S8TPkMgkMNPZYgqra0H2Q9xl2Y163YolIQ4vWwjOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212015;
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
	bh=o/yX+Et9MAVUpUiBnEC9IuWdSGY+0CpiFmXyTUr+AWM=;
	b=Qpa9eIdiceGbgcfRekSbHYacShaM81LxnleKp6Xq0q/U46pUsfsAS4Gg1/oxRjfgxy9n
	 e14QZzvbN8YQYggU2/7U4+0Lsih9NHeGnf2aobTttE1RcB5hylrPU48qyn84JS3UWCXh9
	 oEWdM/DSc9ZuuGch30KQBSal/lhVFrlRp9xa6tAhN8cyIVsGO7XY63HuAR6QfmAiPK/iC
	 9CiHf4jDIC9LQ9zKpbGs3t7aDCIicavnD9EdSlfB3OGXiBG7MGcG5Qk+6y3+HGdamzYCs
	 hSmQ+OH1xH7ahhs3TYRVtQzmkgEP4REwBMKACGDGmUeiSjcUqQbmq69t1t6Vxck489A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yTlEKw0v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012013.outbound.protection.outlook.com [40.93.195.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33A7606A31A;
	Wed,  2 Dec 2026 11:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yTlEKw0v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rVwYECp7mkulFqyY3ca32JfoaO/Vpktaa9e0l5NHrIQ4mAeF2gt0AqHYKiliQ9d42yYwqKi2496gcaNwSJR6OwFQ+haVIjJdtLybP7LHJcdDyOQFPqC+Z6/ESJmKOhJYMxLCHgzebXIOZg8Mbp2+/R4lJy2pJoUloEauopmDK/2HvSiZjTElezBrug9s72gixudCA5neYhTLQveSLrKryr6VYxj0wq0sieFUJ3aQPUw/wLYibn0LL0EjgH+ZJfti+jRPGh9jpBhJ77skIycO1kqYw0TW5affRj7OkV0o125KOREfyvP9sSO4vrQZSISYCHZD08UK6gci9Em0vD/cgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o/yX+Et9MAVUpUiBnEC9IuWdSGY+0CpiFmXyTUr+AWM=;
 b=x0J4NBkr9IRKDqVO3PE5P/JZbc9iZeCj5KYHjTXKu5lrRTvrUG2b2D9W7xIObKCg/2F6OZcHSQDHN4sw0+BKMJSZpgWiroBG+tdPvnT4kZ3JUWe/hv4WptOiLWfFZUHSYRmeihIuervITwkwZsPSFxKmK7C6fyI4vjemeoAb9YXJBS3fVykaGQnztmIVjZzXHSzSaExRH/0ATnB8K+MyiHaRin20Pa7WEgR4U9kqGJJ4oshx0e9styouKZQSC3cx2HHDnmNW5gmfqsSMJ/2XaU35URNP/CI8J9dANMKx2oHHtk2YRCXkNPHPXuAUr2FdHb7FKQPRvklRJdxNX3yUnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o/yX+Et9MAVUpUiBnEC9IuWdSGY+0CpiFmXyTUr+AWM=;
 b=yTlEKw0vYljw+2PVQOlK95OFvd4sFgXS+JNgQ0n3hO5Jlx4wd4cEqXy0aOUCGvDKo3tL8mTKxH3NqW0Py5dxd3fu+tSL8HWCZ6D6sv9PetepdRvafnQtpPV90j5LewD9NnXg8HVDu2w7TtOf8NXjA2uZdlH0u/H7S6+hpQ6ETds=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB999102.namprd12.prod.outlook.com (2603:10b6:8:2fc::9)
 by SJ1PR12MB6315.namprd12.prod.outlook.com (2603:10b6:a03:456::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:46:51 +0000
Received: from DS4PR12MB999102.namprd12.prod.outlook.com
 ([fe80::dd7a:c52c:c74c:2a25]) by DS4PR12MB999102.namprd12.prod.outlook.com
 ([fe80::dd7a:c52c:c74c:2a25%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:46:51 +0000
Message-ID: <5d53b01e-077f-18fc-53c5-739836cfdb36@amd.com>
Date: Wed, 2 Dec 2026 17:16:43 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [for-next v3 2/3] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Content-Language: en-US
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: leon@kernel.org, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127040832.16908-1-abhijit.gangurde@amd.com>
 <20261127040832.16908-3-abhijit.gangurde@amd.com>
 <20261201193618.GA351887@ziepe.ca>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <20261201193618.GA351887@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0226.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b4::11) To DS4PR12MB999102.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB999102:EE_|SJ1PR12MB6315:EE_
X-MS-Office365-Filtering-Correlation-Id: b147d277-2bf5-4b51-7c0c-08df5069f444
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	GXXQId0H2dY0xw8C3CFR24rtnt4zSOYE2f25C4cqlJZsq1kxKoWl1AsCzAoIBAf5JUvzSiw8Zp0+XUGnuYCcRp8ylNFCIxOtlmS7YCHR4tLInJIR6a82xqwbp5U8A6oRfb1ccgR9rngBADAZyKeWIfIAxtRVj5RJSEqrHpnxAdgP3XhDIrV/AXRTlb8nukT1HmY1A4m6lLIFk+SOUe3BFF3tOWmRNXowzms1YxZ5hLpoHUSiM0BRqg+yrvSDg0+flHPS3WOEIzH740O0M//DpWlO45UcK6JVmNtzSUVEqVZtOFd7LD9IwugsCBHkCxrgWTJ0V5d378D81Y0jvaiRupYFHTZUJVqCca0xnKcmAbmqJtO3U/Agf5etGn2s/652gYaqJ6bKSABxg/Ev7X7htkjX+tWd5vOCo/iaAX9vRD2qqimDHTqgIHQoSBZjRSOuE4dx0xsP+DMN4zp5NBA5WNtMK1XffSSo5n4O+8w5+Fv+gAa9yzBI0IfBLeFx07dLaD3zU9qJxQ6JQfXtGlBMBGYplbBFymqNrOjrEtPJgJ1YbV6KCXvs4ZF+xxiRCKp3yqWYTyV03WU6SCYalJZds7n2A+IXW9J/ki+JGwI53Gpwz+3uGFGfyC5kTK0by9REpWSkqISp/BQnfyV/niqIq2ao5nHl2IaxjDoS7L7ncUM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB999102.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RkovWW8wV0tnV1B6Q1ZIQWswRmJHYmNzOXFZME5jRjBQalJIQ05ySDJtODlT?=
 =?utf-8?B?SmhIQkgxdEJDS1l2QXRLRTdldktjU3hnTVJENkcvWWU4V25jbHNjTG1FVElU?=
 =?utf-8?B?WkN6UEFGMWV0U1krSThkZU5wRUxKODA1YTFWNk1aMDBMUUZhWVRLMmJxK3hQ?=
 =?utf-8?B?WTdiQklLMUo1ODBBL2FnYjhDM3RWdjVPOEFoZGZpVXhuVTNrRGY2V0lBdW93?=
 =?utf-8?B?OGYrMno4MFJTaWlmelJ6TzRGSE8wT1VrSVNTWVNTSlJkRFhtUHc1bGdKWXZJ?=
 =?utf-8?B?Sy9oTHpXd2FjVkgrNko0enBCS0UyOXEyQXQ5cTFla1NjQmhMUUpYdUwwMHY1?=
 =?utf-8?B?bStEcEtvVHQ4T3gxQWhOK1gzc041dFg1S2hTR2hENk52SnVMdTNhNklKWHV2?=
 =?utf-8?B?bXFhVGtUM1hFazM0bTd2bjJwanhKYVVxU1BIVFA1UENtdllEY3V1RWdpTGsz?=
 =?utf-8?B?T2NFdUMxa3crR0hrdWdlTnQ3ZU9DRFdHRm5CUG1nL1VETk1jSHFOcWd0VGxH?=
 =?utf-8?B?OGw4Q213TDY5d2hFMGtmRUlrclJHOU9IRkpHbFV3N0RjRDhoSCtCL2o4NVlN?=
 =?utf-8?B?TzFITE4yWjBOTFRpQlZWblZackd3aE00YzNDYzVnaTgzWmY2dm8xY25XdWNl?=
 =?utf-8?B?eGZQKzdqL2xhVVV2azFkZlpkbVJOTjcwWW5PazlUcUZIV3gvL2hxa2R1QmlZ?=
 =?utf-8?B?V0p0RjVhNzZuZlVYOTNYU1Y2dU5vY3BmbXJiaVA0Y2pCZXltNVBnRUc4OEdy?=
 =?utf-8?B?M3U1SE1LQVpQNFFEY2NEakUvU3E2MG55TTBCYTI3SkxNVXRHNzdvTWxnejhD?=
 =?utf-8?B?NFh5UHBwUXU2alRmc0huOWxYdko0WDBRVEJPSmhZZXJac3dMamtBNlNpazQ5?=
 =?utf-8?B?S1ZmeFpicENobnRYelRSL2lIQlRDckJKZkNFWHJ2blRLT3pIb2FsK2R2Y3J1?=
 =?utf-8?B?a21Uenl2RldxNGZ2ZUd0c3loemRkTGNBVjhiU0FHUENXbElzUk02cTdtZWpE?=
 =?utf-8?B?cUk2Vk5KZXBwRUNCcmZ4V1pXNERJREZnVS9qcUJHNXRpYmErZE01Tk05MzIr?=
 =?utf-8?B?Skh6TVJZNjJJYVVWUllvQm8zcm5kQzhRUzAxTkl2R3Qwd1ZNS3hnN1IxM0Jx?=
 =?utf-8?B?OWk5T2p2dWp2OFFpc210d3k3dTdQKzNnMWxTeHcySjIvZWRaa0Jlc3F2MFc3?=
 =?utf-8?B?Q3pkbTJERHRpRTRIdXJZOVVwaS9iLzB5Q0dqY3R4dGFPZnA3WXg1aUYrRE5M?=
 =?utf-8?B?ZlJFT003dUpFd1Nyd0VFN1diZ3ZtL2x4S2FQdUpjRytwVWVieG4xU1o0aFBD?=
 =?utf-8?B?aEdGeDNSNG1LUWxzQ2xtRjY2ei9WejI4ZGxrcGNidWd3Y1NCOXdtcm1hb3p0?=
 =?utf-8?B?NC8wMEpUdEcyMVBKaVhCNnpqQXpUVW9xSVh2cWMwZm9DT2dQVEFjSzdOR1VH?=
 =?utf-8?B?b05Hc1RRTEZEcEZEQlBNMEY1WTVVY3A1Zk9HRTlyaGxXNlFkZzBLRFd3MVBU?=
 =?utf-8?B?NmhaeCtnenhpYytCbWhqb3oveGJTbTZkV1l0aE1GdHI0bjVveUZ5RnhSQml4?=
 =?utf-8?B?aXZBUFBhMTFtclpIZEt6Tk8zNlVsV1d4ZUNhc3p1ZWZ5UjJwVkFUZVFBbGho?=
 =?utf-8?B?bnlTNVkyT3VvNDBSZFAzV2RrcDd2a25jdDkrSDhpQTZMOUJNWXZ0aDUvSEZS?=
 =?utf-8?B?UC9HSll1b2tyaTFGdmY3dWVGMkdYRlJ0ZjRPYithREI1VGxPZXBFb3p2NHoy?=
 =?utf-8?B?L2NGTnVEN09DcVgwTnpjaUVGNzR4YzFUbnB2VmE0VDE2QUpkT1dwRE4xZ2xW?=
 =?utf-8?B?eWJta01wZTZYUFFMSk9WYlZDRGZCcG5OenpUY01ESk4vVlovQWhRaHRQUzBz?=
 =?utf-8?B?dllwOFRSUjZzcmUzaE5iT1ZGRkwrZ0c0KzZyRkxCK3gvV0dHS2ZUamg4Z3dt?=
 =?utf-8?B?WlVSR1J2Z29pR1lFcVAvN0RTa1l3eEZlOEU3VXR6bjZEd2ZoZTBUVUtaRnp2?=
 =?utf-8?B?QnlOV0VXSnVsaE1wNWZLdGFyR0NpWkx6dWhRL0ViSlVRa3pmcDU2YS9PSy9B?=
 =?utf-8?B?SVNwR2dNOThVci9lWUxBM2UzdmhUelo2QXNNSS82bVJJMWhZY1hyQVN1L1Rl?=
 =?utf-8?B?T3pKbktVNnk5UUEwbUF5TWhONkZtUlBsd1pZNkdDRnJKdDZqRWFwT2tQV1B0?=
 =?utf-8?B?L3JNNUtJZHN2TVNaWkRBbm1iWEZlOUlUWkxhMXdnSmhmb1pzbm41cmdVVUxw?=
 =?utf-8?B?VHdJV1QyQW8xemg0RGlsYmNWd3hKb3U3STM4VVk4Y2FXd21KQ2ZtQTRpdzRw?=
 =?utf-8?B?amdLZU9RUkZsWnJkUDltRXRjUHVDSXp6bFhKUnhqSUthTWZNUVhQZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b147d277-2bf5-4b51-7c0c-08df5069f444
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB999102.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:46:51.2984
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gca19QiH8VZPeqVbFfOkN0q0TrD9i9KX71KZ6Hh6cntHLVZAnUVA5YDDqOALQYKUcXiKGT5HeRQpx9fSiYwuSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6315


On 12/2/26 01:06, Jason Gunthorpe wrote:
> On Fri, Nov 27, 2026 at 09:38:31AM +0530, Abhijit Gangurde wrote:
>> +static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
>> +				  const struct ionic_qdesc *req_cq,
>> +				  const struct uverbs_attr_bundle *attrs,
>> +				  int udma_idx)
>> +{
>> +	struct ib_umem_dmabuf *umem_dmabuf;
>> +	struct ib_uverbs_buffer_desc desc;
>> +	struct ib_umem *umem;
>> +	u16 attr_id;
>> +	int rc;
>> +
>> +	if (udma_idx < 0 || udma_idx >= ARRAY_SIZE(ionic_cq_buf_attrs))
>> +		return -EINVAL;
>> +
>> +	attr_id = ionic_cq_buf_attrs[udma_idx];
>> +	if (attrs && uverbs_attr_is_valid(attrs, attr_id)) {
>> +		rc = uverbs_get_buffer_desc(attrs, attr_id, &desc);
>> +		if (rc)
>> +			return rc;
>> +
>> +		if (desc.length < req_cq->size)
>> +			return -EINVAL;
>> +
>> +		if (desc.type == IB_UVERBS_BUFFER_TYPE_DMABUF) {
> No other driver is touching this IB_UVERBS_BUFFER_TYPE_DMABUF and yet
> they support DMABUF, why is this touching internal info?
>
> It was supposed to be generic, you get a desc and then you map
> it. Driver doesn't care what is in the desc.
>
> Jason
>
Thanks Jason, agreed. I was cross-checking the desc against the request 
address.  I'll rework it.

Abhijit

