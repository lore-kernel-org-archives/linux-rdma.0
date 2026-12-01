Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144033;
	b=zGfFJDgFC2yBP2LwuElkSJ2RjVtEj/Qeyui9z1qt6acGUFS7nAIasXxmFxhBXBKOs1zu
	 NNMGApieDR5J1C9LYr6Xa7A6mEwx/rlx1jqxAKPI4B2YAYCt6jWpegIH14zk67gG4KUzr
	 WXPmd8iYAIeWAvhAykOCCu8P/DThy3+27jxfOHU7ZEHFyWdouWpDH4532Ip7LksZOTKnb
	 oF7Cstf2UzIMMvxOQPLYem3jXBQ2qtmBE2rZ5JpG+gw8LjIhZTgOhbPLunZ9UannmiPMq
	 m+n9jeSL2Ifd/mLc9RIwDdvTmr1PT3tE8vZ9qaJF8Tkeo3+cUk3PEX0FLm2Ol++g8ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144033;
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
	bh=cFaf1T6pAyoFPUvrg+8mBgwdwb5YDea/1px0G+VyJQ8=;
	b=mJHNJ310yWSr8ttudiDdFG9SxJoTEyb18Zds7yIvtO9/9wP6uKD+wFa78Bl1ZWKNMCPL
	 itbo8A9nA+9xIYqRJ7Ei6f7AZhkfvdD0Soyw79o3/B6dTRR0ey1VwM7rNY+Y+DgNkk7IJ
	 GE4J8fIe/2/4goRr3PoBzTqCgqnXiOQWKIURndg/uQ2mvr0JusfChLRw8Zg3AJoai3RGn
	 oXJ6U/KdjZBz10yAzV+j/rn+SiZadk6YtNrjNa5E2yRYwBD6NVqs3a17qVCdu30yM77vC
	 mW0JEc7Rf/4DXEPhEh5ywZScdfqj4QkOum5XWTgqhBj6a5AaVsewMLuEjZ1u9EnFx8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cGzy9RHH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012024.outbound.protection.outlook.com [40.93.195.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D29606A31A;
	Tue,  1 Dec 2026 16:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cGzy9RHH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NKZsIUMEUi/cxad4yKAJHgL1BBuCwaf6kir5UnWq07jN9gwqHbkIAm1DclXUQdOOFEYFil+L7pyfJ/Q8iohV4CZwe7iHzJGcq28FvEOfmLFuW1gGfK+uLn3WAuqEf88hXBNssqfJ1KwMICXUHmO8us51llX5dSF9VOnGKYHCGZ2TB7Lcx6aLbuK00hn60dm49By0l1DNqfavgPa0Rr2lmPc7zUaSwaUmyDmXJ5DWbNl353pz6RUmYIBtm01/rJhb/VO/3JI+SIoCnhIldA2e+zTW2vW4dYaKRVZb1avm3DfnblA1O6qMt+pwkG/U3SX5UG7+cAJ88FPBQtVJm/evLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cFaf1T6pAyoFPUvrg+8mBgwdwb5YDea/1px0G+VyJQ8=;
 b=yFSDq1uPoWvsczfTL6Ujj+xBteGqzWICF+erlc1qewDE7krn5jWGxQpKWgQzBzq7T0A9EmBCl3iu9+Kux17Z0W8wmvqUGraw5U1wvkwyFU/J5B1bRw0tM1MVtOLtri1lrAtAtZpPfGwVGSITGMWPUiP8EstjZ1nB8wr+aE0X4zRTa8BfHV4/z2WiL7qE/V9JyFl1CVZxLoLMLfj9RXjsJi7nJ3hz5Mnc5tTCYbgXZeNjo+kzUqcEWzS1AS0PO+XfMizHbaBqITrvn8E8jOLsAsL74QeFDWva3cMMqAHp2lbzmeMIA2WmHp9QqbtVFSQA4kDOgF/EMpTtH0gDAmFKag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cFaf1T6pAyoFPUvrg+8mBgwdwb5YDea/1px0G+VyJQ8=;
 b=cGzy9RHHzZG4LYoaMGby0MGpam3f4feYSFIXpjQRncOpGYRlD7SxAjPNCMG+lZNGO1kc8Tu66uujoHmoHCl/sWOl8GYaLM+0e7tMYnOYVxtpBMtXvqLvwrNlEVBkqSHcO/H6pz29uXoOHNk0bIFZXWGVl6Zv8eaIxQOkTIulDKJPb6iLpbMPbHnP6YwIXUOHk7wQUMUIO/0wKUr8zv1/j32/UgLlbfUAICl6LB0jtneineLMyN+USmrld19p8Gm2vGWfEsgFFyTSReOPNCOmhk6lc6sgor6G5sFfu9eKjry5OHakS6Xygy/1ZyfJy8TNEMhv7+kX7o6AzvSn/7pGlQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by IA0PR12MB8256.namprd12.prod.outlook.com
 (2603:10b6:208:407::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:53:46 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:53:46 +0000
Message-ID: <25f3b411-b917-497e-b283-f9f7ce4912cb@nvidia.com>
Date: Tue, 1 Dec 2026 18:53:38 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net/mlx5e: Report a down device as -ENETDOWN to
 queue restarts
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, Dragos Tatulea
 <dtatulea@nvidia.com>, Mina Almasry <almasrymina@google.com>,
 linux-rdma@vger.kernel.org
References: <20261201155304.1437280-1-bjorn@kernel.org>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261201155304.1437280-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|IA0PR12MB8256:EE_
X-MS-Office365-Filtering-Correlation-Id: 75124cbe-8142-48fa-fefb-08df4fcbaa0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|921020|5023799004|11063799006|56012099006|10067099003|261009223027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	Q47jyKbetEw9Od0a0TCBmeUgHyLAluovlCRfi5PkpoUW5jrcCPmPO+I/XDWQIutC+EtIjWBQWzhZ+PpvBju5heUjZz4NuXlIYop0Uv0hlj5nia6TkgKd/+Ok6wMpBrpvYiE0R+bOnYN5gh41cDY4QM8lITB2PGZEwbhov3M9hpnrsQu1mAgHoTXm1aka+bIm6SfucqnSx8RAEerGbLSpAt6Y5V17tc+UhszNJ6mBFAv0LHb90BQlV6jxQVvIDnjbpxKBrzQhPq+KAR32NQtWwFRAXZE47Nt5FPJQ+yF4LwKUOHWHEf6ItqokjynW7H4a4t2kmhELcfIHBTn7mXPuLp8lZ5E+3V7zKw73PYIfSHxmR/axVi5qk69JRMIXB0fTqh8Q6CSRGmDv90TPRF+36U0E7eegcgk8ZRO9OTUE/Cc+7r69uneR1SdHfr1a0JxF4TdSfKXFW0698tTJBRki3TxnDjCTtPjcCWW4hbd0L/+gSIfvjUrGzagLTdBZ/tC8r8yXfG/Hmnx2k66pqo0A7dZEWpq4vgHQHEyNdIpQ3Q8k5bqUX5/vZWEq9xThrHuDLqfCoz12TR5e54nHc2TIfkIrUYqZDPEvfh33/P0fNSYroWNCM/2W6RdwXKtyf1kEr8zJG71uyekBzvM3wE5m6hhvHzDvUu28rGwP76/h1ITdNPCQI2Zo8sr4WkZJWZt+Ys8fkK8FGQzwi8WYxgmW4g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(921020)(5023799004)(11063799006)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NldZS256UWhkV3dmZEplRzVUa0o4dC95QlJ1SjExS2JWSDIvUHpKQ2lKQVh5?=
 =?utf-8?B?RSt1VmtZVVV5bFlCQ0lGRCtVRWVpY3N3VlhCUFR1QVNWRDd4YVNlVk81bDZu?=
 =?utf-8?B?V3pmeDdlWDZCZ1pJYmhtYnRuK0tFL2pWL004S2FPeE0wUjgzT04wNVdScklM?=
 =?utf-8?B?NjArR0xCT3g5dzJLSWRVN3Bqa0hKeDlBNmhtVUxXdExtL0hYQ1BWN0drSDNW?=
 =?utf-8?B?eWF6STRrbEFESCsxcnNiQXRyNHgvSWRuZ1FxWW5jNjN1YnR5ZUVxTVM1OHYv?=
 =?utf-8?B?UkZLY2hUVHR2clJBRHNZQTdNQk1HYmcxTGU0K1dRUGRkdTd4U1FSVVdNWnk3?=
 =?utf-8?B?QjM1ckE2OTZqTUZ4Zm1RbCtMSzhlNmo4dDJ4R1R3Nm9YWXJ1ZUdsaUMwMm92?=
 =?utf-8?B?UnZOVndodGNuREVZa3RTRTNaY2VCOXJ5QlFUdlJ6dmR5cjM0b05pdXQrQzV4?=
 =?utf-8?B?SXFZcEFkQ2N0SitUNVVOSjJDbUdhN2hOYUxuUTFTcW9MYXIvb2lOa1loa2cy?=
 =?utf-8?B?VkNuQjc3cHBTMk9DQU0xdnlNZFI1TWI5ZXQzZUxwRUdJOHZnVmRid0txOE9Q?=
 =?utf-8?B?WWFvSlJILys0ZVY4Z0FydTRVQ3JDRVhkQktueFcxRnN5Tk9OUE1WaXhyd3N1?=
 =?utf-8?B?TVNWQWtTaDN0dVpnVkRwY3p5R1dDU01RUzNuVit1aXhLdFlqZ0VkUUJRSkZ6?=
 =?utf-8?B?d1NDSFhNVEtwMXRIbmZCTXZiUjZRNVpsSmN4cWdqRXhOUFBQQ3RiZVYrREg1?=
 =?utf-8?B?eGQxYUVYUkl5Y2QxS1V5bkY4TGVpK3hGUUZoRDh5QlFYVWkySHVJeHhnTnBq?=
 =?utf-8?B?clhkUVlqbGZiN1Q3eWFaay9IOWIwOGU1TjlnMmVrTGVUYTlCdU04U094aGlv?=
 =?utf-8?B?bU5PWVZDLzVkOXR3blNBSnN4WVpTbldFNGRGbG9MMDU5bjUrMkVzZXdXK3RK?=
 =?utf-8?B?RGZCVmlkY1VoM3JTZVRiamx4b01aSkJLMHJxRTN6Q2ZLOEc3Y29WUzZLT0sx?=
 =?utf-8?B?ZEI1aU1nZytnaEQySEVEVXpaMHJBZ2dkRmE0Q3F1NWdiSDNLSXJEbSswdGJn?=
 =?utf-8?B?QUlYeDZWcGtRUWF5VCt0em43b3NiSWZvOW9TQjBKNGczNzVlUDUrMG00S1U0?=
 =?utf-8?B?TGpGQ3dqQ09HcUtRSWdWeThwcWgwc0ZheFlPWXgrV2VhWC9nbFVoYkxrUGxp?=
 =?utf-8?B?TngvNVVneW1MN1d2RGkrZWdSTnByMUFxYnU0Ri91TmFudi9JUjB4dTYvbXgy?=
 =?utf-8?B?MU52REV5QUpVbUtlTURhMjRVcVkxYTlmM2duVFova3VkV3hEYy9TQXRZSnpP?=
 =?utf-8?B?ZjY2VitTSjlZZGVFZmZsaFp6TjRwM0lseHc1dGdXVmlvZVJUMjRueGV4cnVU?=
 =?utf-8?B?TFNZeFNjalFDNmZWZEk1UmdHUE4wK1RhaStNWC9EQlBnbklYR0ptMDlmVU1R?=
 =?utf-8?B?a3VLdStEUGtnRDBWRk4xN01lVlh2REdwQWkrdGxObDBQbllwVXJpLzE1N3oz?=
 =?utf-8?B?U2xGRVRKeEdVVGI5SmJobXZyODdjTW1KeXh5Ym55cDB6WWRQVFdzMEU3Q0x6?=
 =?utf-8?B?aWs2cGczZjd5RE9SOTlGMXBEdGMycjBUNUt6ZVM1L3lubk1BR1htNktNZnNh?=
 =?utf-8?B?c2F3aVEybG9qUXQ1aGFOSzF4aVBreEZQM2pCVnB5eGRpZmlrTHA4WmxQUFlZ?=
 =?utf-8?B?OE10Q09Wb2JrT3pYSHVraE12cTlKTWZwOTFxRnFncHZTRjdRMDY5L01DUzNU?=
 =?utf-8?B?SlY3ejV3RzdBdDQ1T1FWYkQ0d2k0RXRNZXFvNFk1RExBYmU2Qm1JYTEzblJZ?=
 =?utf-8?B?QW9weC9YVnFoVC9pRVh1WjkwZDM5d3NjOENUQ292TXdoVXRsYXRDZUZscFVH?=
 =?utf-8?B?NjROcW9ZNDZnTUdhM3hMSU5XTVZncVpQZlk3T1BpWXlUKy9uNHBLQ1JpL0Nj?=
 =?utf-8?B?UmZsMGJ5QjV4bVd3K2NGdUcrSkNjWEcvUExWVEpjUi9IWWpnVE1FTVFBS056?=
 =?utf-8?B?WlNLVDhQQ1hBV2UzZ1E5SVdHM1h2VGJnYjNqY3VHWkF3UURnRVMzUW94ZDB3?=
 =?utf-8?B?TU1sejJHa1htUDdteXcxMW5sNEZKbFF2aHRRSFRneFczeVNoRDMxYndmWTgw?=
 =?utf-8?B?OWlhV1RyTlpqRkdQQnBJY29nQ0ZvYVZiWDZ2OXNpeXB0RDhOVVV0NlRvOUxy?=
 =?utf-8?B?OWhHNmliMWhvcWFFbG9jeG41d2w2WHdPajBVak04bHhaczZDUGhTVUQ0SzRU?=
 =?utf-8?B?WWdUNDhuYlhCV2tqeFdqclQ1OG5YTnhZa0tyYW83TXFDdmhKNnhjLzNSMDQ1?=
 =?utf-8?B?Z3RRa1NIeXp6bFk5RmhTRERham4vOW5ac2lBQmN2U2dhOXJZMm9MUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75124cbe-8142-48fa-fefb-08df4fcbaa0a
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:53:46.1564
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 91hGxYyETw4a2ZLbfzSKCyOiC7rJck6bZgqrvTaNHLqtNNIa71CJ4dVQP0F9z0Sm2LomrqAJAfYfW0MicZyV2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8256



On 01/12/2026 17:53, Björn Töpel wrote:
> Unbinding a memory provider from a queue of an mlx5 device that is
> down triggers the WARN_ON() in __netif_mp_close_rxq(). The core asks
> the driver for queue memory before it checks netif_running(), and
> takes only -ENETDOWN as nothing to restart, see commit 34f71de3f548
> ("net: avoid false positive warnings in __net_mp_close_rxq()").
> mlx5e_queue_mem_alloc() refuses a device that is not open with
> -ENODEV:
> 
>    WARNING: net/core/netdev_rx_queue.c:303 at __netif_mp_close_rxq+0x18f/0x1b0
>    Call Trace:
>     net_devmem_unbind_dmabuf+0x150/0x260
>     netdev_nl_sock_priv_destroy+0x11d/0x160
>     genl_release+0x107/0x130
>     netlink_release+0x8a6/0x13f0
>     sock_close+0x9c/0x1d0
> 
> io_uring zcrx unbind takes the same path.
> 
> Return -ENETDOWN for a device that is not open. The core has already
> cleared the provider of the queue when it asks, and the device opens
> without it, so nothing else changes.
> 
> Found by code review while adding a memory provider to mlx5.
> Reproduced on a ConnectX-7 (firmware 28.48.1000): bind a devmem dmabuf
> to a queue with ncdevmem, take the link down, then kill ncdevmem. With
> this patch the same steps are silent, and the device comes back up
> and receives.
> 
> Fixes: b2588ea40ec9 ("net/mlx5e: Implement queue mgmt ops and single channel swap")
> Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
> Changes in v2:
> - Drop the comment above the check (Dragos)
> - Collect Reviewed-by from Dragos
> 
> v1: https://lore.kernel.org/netdev/20261201113925.1245805-1-bjorn@kernel.org/
> 
>   drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 227695dfa51d..1f5703605e62 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -5736,7 +5736,7 @@ static int mlx5e_queue_mem_alloc(struct net_device *dev,
>   
>   	mutex_lock(&priv->state_lock);
>   	if (!test_bit(MLX5E_STATE_OPENED, &priv->state)) {
> -		err = -ENODEV;
> +		err = -ENETDOWN;
>   		goto unlock;
>   	}
>   
> 
> base-commit: e2fb9368a41662bc54624f9be87ea8989b109306

Thanks for the fix.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
