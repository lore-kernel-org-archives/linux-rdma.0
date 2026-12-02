Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796173363;
	b=wgE1K44buQ7UBaj2ADUbELZb3BAGhDgs1Lb1/bY8it/+U7Bun5rw23cyrKyCb60CoY48
	 68PLdRyKAaQHvCjmzM+xwPgA7okVMTmPnvbLIdmLh9mYrOnIZpSoKiwzMXX53yCwxrPZe
	 1GN8Ma7XdGh1ZLm1Dj1WCzveZq3C0SJlNDjpvLh3j411a8wA+MscXluaDoyucxMCaO7QF
	 QTCqRGkfgyONluRVZzCrKf5kinKgOjpen5C/is700o5ndrUhE0nJmQ+fq9leRkz8yjKE+
	 lFDvnrvhRI3bjN9HZRrb9CfBiaFkhyIFzxAiHOPQNQfQZkbL2kTGm1jVjDBJ5IekfiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173363;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=xAVSGCP1T6vEOWcHKWT78n2gDOFGnZaki8k5Vd4U8iM=;
	b=yOWUMEuvGE/MzJH6r2re2ciDB2D52Q4bMRvP3STc/zrCgiRxjsL16AJGPBYjTODP6lA5
	 o6nPehu2vPUm5fmNFWzHcsxk/a5QvtcdSDnm1QiOaDOjcviJsfS3bHpcEK6mWAcWsIde0
	 7/RTZgOH2/L5ei5HhSCYYrnQ7XppuGroHVaLeunvlsHnu8+xOAn1z/xeOXYPPVM2nWgCY
	 Fgfpxxw7zdRKWbrrnnUx5U24fnDTk+AnZiXuABv/uk1X+e8rgP42Fe9j25FxY/EUJSwwG
	 IZtmqdR5dZFHAh7gdFNeh6qr7RrInsgp54fYIhlhZpoG7OH+ZZFMv375oYcslCDWWUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5UNpUhdX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.12
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012012.outbound.protection.outlook.com [40.93.195.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCC5606A31A;
	Wed,  2 Dec 2026 01:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DCC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5UNpUhdX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l9p0v22mH4ngPE6+23d3PEATt7oJITkTiiCOjiZ7tuITG4DX6cdvJ6AQEpvbH7tr9G80+CsbmxY8sxpzMG7Vz+TJpoSk2CsooIcHa8BUK2tVWQNzJ/hXw+02oaMthXspufvNX0+tIceHh8ulC/gHkqPWZyU6KDQ0fkAG1VOxx3MOKSBzUoXWCF/Mu0M72coQGx9zuKhi9Zg0A/7FboSfDO+PJzYyrVcbUUc3Zf46ReZkdVwD3d9HdTyRhC3ejj3TlXrsu79w12xd5cua+1nR7uuorxRLFAI84EN25CXEmZtJYfOc3ZTbN3OHXgVKm1FRx6yzbvxzOgP+My/I76Kwpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xAVSGCP1T6vEOWcHKWT78n2gDOFGnZaki8k5Vd4U8iM=;
 b=TutOxtV2O1fLCfcU6pNtsd/yXh2W3Y04Le6Y9Wf5qMt25EBarthF2UHEvxrvhNMhvxGII9clthv1I3uji1adu1fV2eSElmFZznskaBgDP4vNtcPKU2n+g0DrzkJYgBI/x8KJ1708SOXw7fKH8MI6KlO6y0O8jJ7WcQ5Yq/jKc9LanQW4qS4Z6tObJoZa7mIKaNai7sUEuQeAWRBU9By+MB1zGuEx/Hb5F42lFKiLauEnOPqJ2Ly0K7Ve0bi9MNM6/cyTFZCkKoXgIFu5/T8LHlkaEUjFW68/6kZbhqTSxiH+QT0Fq3FXk9vTg62BVh7nlZ+Ph1FyKKX5MnOi8kjxjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xAVSGCP1T6vEOWcHKWT78n2gDOFGnZaki8k5Vd4U8iM=;
 b=5UNpUhdXqGun5i5Vi+P8GLH9AuvkOWqtU0OmwTX9KJiuMksz6gDNHNF92TI67qK1mQfP7NKHvdrrNC/RWSSfJNIZ9rF4ShL7NJQWxO1/drNqmK/jtx0BQbvisk+hn2HWTxNnSCOOfDb89XpqqNTJKqD+exAIWRKg83nr8D6+FkQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN2PR12MB3485.namprd12.prod.outlook.com (2603:10b6:208:c9::22)
 by IA0PPF95ABFC125.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bdb) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Wed, 2 Dec 2026
 01:02:40 +0000
Received: from MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9]) by MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9%7]) with mapi id 15.21.0639.012; Wed, 2 Dec 2026
 01:02:40 +0000
Message-ID: <e6d1b698-2f9f-4fc6-b796-0754a22900ac@amd.com>
Date: Tue, 1 Dec 2026 17:02:36 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 3/3] ionic: add devlink param for command
 timeout
From: "Rao, Nikhil" <nikhirao@amd.com>
To: netdev-bot+sashiko@kernel.org
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 abhijit.gangurde@amd.com, allen.hubbe@amd.com, jgg@ziepe.ca,
 leon@kernel.org, jiri@resnulli.us, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, eric.joyner@amd.com, ArunKumar.Prakash@amd.com,
 nikhil.rao@amd.com
References: <20261119-b4-ionic-cmd-timeout-v3-3-2cdb8fca15fd@amd.com>
 <179539559673.3135.12079878343644861835@kernel.org>
 <1120d8eb-023d-4fa1-823e-0f8d05b4d869@amd.com>
Content-Language: en-US
In-Reply-To: <1120d8eb-023d-4fa1-823e-0f8d05b4d869@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::13) To MN2PR12MB3485.namprd12.prod.outlook.com
 (2603:10b6:208:c9::22)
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
X-MS-TrafficTypeDiagnostic: MN2PR12MB3485:EE_|IA0PPF95ABFC125:EE_
X-MS-Office365-Filtering-Correlation-Id: e148099f-3be9-4d6c-ac8c-08df500ff65e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|261009223027099003|11063799006|261026121527099003|261022075727099003|261102123227099003|10067099003|4143699003|261021121427099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	WCwgIzlUThSD0CrrWr9mf2EVRj6vd99gKN4yCKGCGLMmUUQSFa1MrLS9jCr78BELWQCplOr4KIjC6nDnavFozVvS15d2nlbQ/1dGk919NWyz9+Vp9jzmxWtBCUWpqueMApt5qX/X3a10CJFV1xOYCjrNsHh2GenfgfSiK0HfL0bCjK8WuTLjHR4M72LQEzc78jfBMzmbASwGghgSiTDdaS4WlF2M+FdoJY6WRFziGl4Sjy8vO4nUCx4Ubihl2s64KdKx5mQdj6z8jfJLw8vnm1nXPnHsPy+xqJTWnFvQsJIztVqDxZ73D45U3l7FeNwzTf3EBIJOLsidDvNVmYQyt2qdaVoDTCTYdH5LSVwnMsGCrUy2/fvk2678oE1Q8YtkQnWBbQWyEhIGk6nTvRu4KUpOraN+kK+KF22FRSeaEHI7Q2zPU5CynQfog9kyioklJQtpsBviE/o6Xfl0iEZUZzAxBO++L2tH+M5q4dBKrqepF7Hf4479FjnvfCe4zfykkiI6JF+MCnDaGOlA2TrqNHfr7Lwnk2iwsf/idT4P4o/rPR78Jia5Z5LXPq/rt1TnJROpIPA8QXBurkFep/VnHs3ZtM2fIYAS7vLd95PMIOXpebyBPQMozNOjRW5iNYhn
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR12MB3485.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(261009223027099003)(11063799006)(261026121527099003)(261022075727099003)(261102123227099003)(10067099003)(4143699003)(261021121427099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M2xYK3NyMEhPNnMzWlpjMGN6aHhvMnhaUTFNbEY5Zmhqa1UwcldVK2RxSkpH?=
 =?utf-8?B?anBSS0RWU1kyeVB2STNzNlFDcWh2OXdnbG52eFRIZmwvK2xnQ1kwUTU0RDJR?=
 =?utf-8?B?eS9wREtWaDRhT0tEcDFMMDZWWGhiK2hyd3Ewa2lIbHIybEVLTDFjTzNOR0hl?=
 =?utf-8?B?bXBVMUErWG43RUJaZHNuZlRvakxBdGFFUmZRQmV5TlNMRU1YUEVqdUlpd3NZ?=
 =?utf-8?B?YUp6NlRDS1JjMlYrN2VSaHJSZWVnSm1kZjRydFptN2hYME0vd0xOYVk3dEht?=
 =?utf-8?B?Q1hQbHRKWmluRGQ2dW8wb1VEc1FiRUEvcGIvc04xMjZEZmtERHdxc3Z2aVdD?=
 =?utf-8?B?UGFFaXpJYzJEVzNJV042TEtxWlFCaHpSdDdJb3hRb3ZlQXA0TkxaL3h2eUZj?=
 =?utf-8?B?VlpkSGVveEgybUUyTUhONnM5ZEo3S2ZRQ0k4dFFlTnN1M05RcExDdEVlb0Ew?=
 =?utf-8?B?VFk4WmpadGlRMnA5dHdha0JZOU5QVVhrZHlvZGJoenhucTNDT0xLMTBmazRa?=
 =?utf-8?B?ajZ4SStLaG93QXNoZ20zQXhhYVNVRCtXQndtOTlrN2xOSS9lZXRTbG81NURo?=
 =?utf-8?B?emEzc21QUnZMVFlkTU44MkRnaWo3RDE0MFZNYmczU3BYSHlIWnFpbmV2Q3VO?=
 =?utf-8?B?NnhuN2NvMmlaNmMzdUFkTmZXV0lpMitDRThZSktGVjhSTTY0NkVBbExjZ0hp?=
 =?utf-8?B?RXpMSzhEZmpjM0Z4NXVTR2hrRUcwd1ZIekpiYmdHT0taZXBPRGl4RGVUNXl0?=
 =?utf-8?B?eEV6WURLMGthU0lWS3dQN3lvZzVyMFovMVI5TkNaTVE5ZlBuMWFxSStEMTQ0?=
 =?utf-8?B?ZkRLd0ZTL1N1SDdyZ3Q3OTN5WEZKczI0QkVkT3FsNml2S0R5QjRzM2hEV0hp?=
 =?utf-8?B?dXgwcVFiODVmTFg5T3FkUW53aFIvYWEzSk8wWkN5ckZ0dU5BU2lTcEVKQml6?=
 =?utf-8?B?alE0cE5EK1MzcGR4Ly83aUt4VkFxeTBtK1dYaFJJMXJLQUc2aUFvWTBqQ1FM?=
 =?utf-8?B?Y2tHN1dlRVlFNTczU21weFlRcnZxRkpxT1N3L1VycHBZNlEzUUtNMTFZdXVv?=
 =?utf-8?B?ZGVCNUxRVTJFdWFvbGlaK3hnTFNkYkxUQk9raDg2Z21hVmtaN1NiRW81dEdi?=
 =?utf-8?B?dGpCTndJN2g1TGlPWXFRUTFWTW82VWNudjRHSmFXQ29zeTM1UXBNbE5XZVIv?=
 =?utf-8?B?bHY0bVMyNnBPZ2FUWE5DSmJlT05OdTl2ZElMSWVMV09ENWs3TDJQMUtkWkRD?=
 =?utf-8?B?bXNJR09BN2FzdDNoWjVESlJNZkYzZDUyYjUwVjdTRk11TXdIL3JFOU15dWN6?=
 =?utf-8?B?Z0dNaHJHRVc4bFRPYkxhUDhGV2RRVVNlUThETWwvTjJ2NStES2ljc2RneVI4?=
 =?utf-8?B?QUo1QWZlR2p4UWh2ck5TNTU1QjFYK2tka08vWlgrSFhZc0ZDT0wyVTdleVA4?=
 =?utf-8?B?RXpabzd5Qi9XcFlibm1vUzRad1pnc0ZHekpGdVhPbkcyTmVXYUlTTThaK2RL?=
 =?utf-8?B?TEpqMXBjR3NLSG1UUW56RnBuK1M4L0wzVFlkZ0RUWUdhMjY4clk1Zkc5VURZ?=
 =?utf-8?B?alNJTXRkZUhzNG5VM1VoemthTHpVbVZOU0xMOENmUVhscWtlK1l3eS90YUdz?=
 =?utf-8?B?dGJ0dTlQUm84Qmk0UlBvU1lEN0RDMWw4ei93amNLMWRUcUxsUktSTVZmZDAy?=
 =?utf-8?B?U3FOZGpQZW9kUk1vanRTbFRuV05TY0crR2xFd20waVQzN2Z3THFxbFA0Z0ta?=
 =?utf-8?B?a05tMUZhWjBGbGFQODRYYUdsaWlsVzhnSm5YeXcybGVncjRoMWlqKy9EK3JQ?=
 =?utf-8?B?bTJLN0tPWldKOGFvcXB5NSt3SjY2ZHVOQm1YV0doVU5pU21XUU9tdGdmK1Zt?=
 =?utf-8?B?MnY2VWZPU1NmOVBNSUVrOUJobDVXQWxzM0IvOWRHUXJzYm9wK3RmeW93VHZU?=
 =?utf-8?B?Rm9sRk93ekE1Mk1kTWtibFpkL3FNYzdpNTlaUkxpWnpVSjBKeDhodUVFQXho?=
 =?utf-8?B?TmJHQTQvcVVJRkJBdWNhMlRtMG8vRU9zVEJCMEhNb29oYnFpWUd0NmxuL090?=
 =?utf-8?B?VUpwVllvVHd6YnVKSEtHdDh0L05HWld3QXNoOWlUZ0c1UFk2bFdBYy9hUk92?=
 =?utf-8?B?dDBXTVlFQjdjdEZZcVUzTDVYOThRWklGSGo4MXpENnliUHZaZ3lWNUx4RVpu?=
 =?utf-8?B?bVhuZjJSTHdubENqME4xaGdwbEMyem4weFBQbGNSOUhsbEFTU0VGWk1oZU5h?=
 =?utf-8?B?eXhoMzM1NTRGa2FsTHhCT2xnTzFZVGVFVnBxZTh6dmlraXpVWG85MWp5cUlu?=
 =?utf-8?B?cFJqcTA2MERHeElaejdCcko3Q0RqWm56TkpaVlZ5M0Z0UGJxTHYxdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e148099f-3be9-4d6c-ac8c-08df500ff65e
X-MS-Exchange-CrossTenant-AuthSource: MN2PR12MB3485.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:02:40.0245
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 02QQVwN4IrIJJJ4X3hbPwX83XGOjXlKNuENlrn7zveJXQZDDaP0s4U6iGtzheEioHKkLh3iORj5vcFuXjfLL8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF95ABFC125



On 11/23/2026 3:14 PM, Rao, Nikhil wrote:
[...]
>> Could a reset during that msleep() cause a NULL+offset MMIO write, or an
>> access to unmapped I/O memory?
>>
>> The missing serialisation between reset teardown and dev_cmd users
>> predates this patch.
> Yes, this predates the patch and affects every dev_cmd user.
> It will be fixed separately for net.

Fix posted - 
https://lore.kernel.org/netdev/20261202-b4-pr60-v1-1-b1f6706e065b@amd.com/

