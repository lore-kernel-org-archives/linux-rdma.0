Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030095;
	b=K5FxtUhwyRVVfNbjdf5uROC2Yv9cELb8wlrs5Cm4odivITLSxet8Lo3TSbSwq6OagEfc
	 WC32Zto5PGuoCFLt4xDm3uVAl9tq1G5KhMIhRr1widg3Lkdu+fYYZXV/a3JFF5GnitNmG
	 oQajqfF5cWi1fQ0/syAxiCOzIxuBpFRIHTeGv3FtnqewNJNemY0ZKSt/UHdkmUF2IzxJJ
	 pjO3vKm5hwBWm7c6fSZYNwE/ydN1kV3q63+hm4uUXlEUYadT/mYktv+kOrg5OJihQl0pH
	 R9uWIOemN7oSfOVsKzbREm4uLsKM6abdvBEAfFHyr1H2nwmf3XCGpy+3GIZQ4NqDU7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030095;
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
	bh=k7+zKXgYaCSyOZNorGyYpYRpkBsxGUEd9E6SzgJ7aac=;
	b=mDR7Ikx5LZ+rBykH2+OBTfp9g2ipJZRZucL18hdzYNqPcI0vvKuuZmaZKXy3UMpb5xaS
	 p4WiVQiZdUgzeHOI5w/PWvtNIvgBqdVM66B/YuekwrzL/t1GgHXxch9yUPUvd1yxReLbW
	 XoptBZK5PfqK97GhJHEVss+npbL4okuEToM09oJpZBQaBA7zIKTjmdsN9q6rH9iVTCpE7
	 0ViLoVhNo0+MHkQyxwdRI9XKU5W+TQR+12EJcrVdRJY65YqvgCXGZTWZZUWvy9j9h3avQ
	 RDxC6grHvLs3dlWH3bXJYKOUCoidSf3vW8/Lf25cU7FfZhe6ePeDsHfPvKz53M8l8CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FK53RrEQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.66
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012066.outbound.protection.outlook.com [52.101.53.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E2D606A31C;
	Mon, 30 Nov 2026 09:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E2D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FK53RrEQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SOtE80SL7LS2nvwGIqm7b/sWT8aU1Q4Ag5E2q7WkC/EZc2agtCEVpxBvpqMqBYXVkVp7rh6gVq0Nm0nFyqOxxGEPl3jpMwhPCTE4Hz4sPk1XMVf1lT5zxCmioz1vwVJcUYdO3xA0dBQeSTr1PzulMQLEYRUyPJ9zUiSGyJWEqeJSs1Dtx4m7pnb8mqSPi6+GUzAL486u+GFTAqDKtp9ids242esKGF7pV9sCOHDTQZqUIC2192a/wbdqYg4TtJAc2AN91G8D6OuJp5xVxkF2CeF0uWxCRL689vrDMez3aENJJ8tCyEyOGHQfZdNm3ZHNqV4mkNwjJSfGySVuTzUvrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k7+zKXgYaCSyOZNorGyYpYRpkBsxGUEd9E6SzgJ7aac=;
 b=eoXKDYmSNAc8g4e0CrXscbrqhY7pdVu9zjEI8YAZjXm6aKTx1RRoYjt4nZmA7wQ3Jmzc2KnuuwHQqcTzvkVqITi2xW4SWkNZoTvMdHnpjTf6bmPgwdlraxp5+skbph2v2FnN04ZqPQl5x6bm70MCVJU8WonD1nkoTKkRxMHiTVXw9BvPEuI1JVUINn86V7VZP/rRASeKEVuDO78Rr14OO7Fal0dts5VvJjJiePzaZLRG7jbPTRWLZ5RuNlNjWqccZtbN/+wIAwJStIUv8GnxFt6grs0b1kWXdnsg9iOphZ+2lupF9uJOCOujVE4iK4Qrl+iTfbkpEz7VWUBqakFHOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k7+zKXgYaCSyOZNorGyYpYRpkBsxGUEd9E6SzgJ7aac=;
 b=FK53RrEQgzCYY1lTR5Cy5WIPv9gFeOy/PJFxesb0ubzl02CymGcK+r6rBPObKmijYbjRt4F3lgj9u36zorsmTBXBIRVDXk/Aw/a/j0MYlePR8Pu48/OjDPy2XSaIR6VbxblsnysObkBAZPOiCKusp7E4PF+X+8oTvttFrKhvwyxk8BAJD5gcST9nA6EKVRnyz5+N5ILjdqGE5EMR7oBf00jahhgZEG0M2NYm/UOR2bnMNSl4kcaNch4yFYj/a9686UG0hR1A7kVrac6BVuaQzP9ApTZ3Iuv55z7pOmMU4wa2L8Kv1RLFzuO/0VUXan6BQ8yUOIdV4ZtfEJix6qdc8g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by SA0PR12MB7002.namprd12.prod.outlook.com
 (2603:10b6:806:2c0::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:14:48 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:14:48 +0000
Message-ID: <f104b1d4-16b1-442f-87cd-140a895eb2a4@nvidia.com>
Date: Mon, 30 Nov 2026 11:14:43 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V2 0/5] net/mlx5: LAG over VFs/SFs (virtual LAG)
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>
Cc: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Moshe Shemesh <moshe@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>
References: <20261120075959.2533702-1-tariqt@nvidia.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261120075959.2533702-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|SA0PR12MB7002:EE_
X-MS-Office365-Filtering-Correlation-Id: 60b07fec-336b-4fc7-9a00-08df4ec261a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|6133799003|22082099003|18002099003|11063799006|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Re6btZcy3QqX6KLcz5lrUUD77on9c1bNzTupkpBqvZNqbjwWPpenAY6gzuSAMATJBXuclPR+1g0kPiI3xLSKT8v0/V2sln9rbcWKlOafCj6M7EoWjOg9abVJ96+U7RUiiZjkTmunOBFjGWSZLW3XR8nqQTMZmXMEmFAbA+dvzE/DAx07WyCDe4bQ9wKYRZWiFSFX1M7eaWRdRSnqyW0EyR31H+EUvdXQWMLGLDiLpHH41qzI1rEjR0cOJvAEyBQbVxPU67JJlXEHhPSFOhJ7SF2vtTVpvWHQ62WhBZQWGHy5YBKHrvrTcKMGQ/zhBox2n/0ewb7ysy4hV1s+M/Mhg1nyV0HiWaftJpxzb0VibXJNlt+Fs5xW/HXXxB7D0GOaZAOwymiLiuCe9a/YbNI79VHjDJ5HPSgTTXjC7+dXi8jo2qYbV+QKuotbqy1vbtdULUuIbcfSE5sQR2PJ3WRno1TaRgDOKgmGITSCVLmgzo/PaijP+oqw/zyW2tu31NPRO6EZshfQU3qbSAPH84jEX1mFWbeTR8bkcqTGvJ/1vXuPjxxMrEGTupTQwIZWLneA+kUfAfNAJKPKb6RdLrsQwJQmWwe5V2mQfoeE7EOCl+nT6IaM6hxH8MdvVENoXv2P6hqkiG/jueTfUMy9Ny7L2qbyWUvf2iZs0ts1TSH5sEY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(6133799003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UTZScEMrYnh0RjZEbm0vVXUyTjZIQWIwTVZpZGtleWN5by9NblpRb1o0d212?=
 =?utf-8?B?Y3JTRWd1YURYUXdlbkordGlHVWlWZjlDRExOQWx2ZC9lMlI4c0N5c1dpekF6?=
 =?utf-8?B?YjhkUXNqR1BYcXV1NG56SU0zN3pnZnk2cVBVdXE1NWhEQ3RBbXpxOXF1N1JC?=
 =?utf-8?B?RVN2ZzdOeEZXTVBCRDVFL1dVc2E0VWMwdEs4M0lJVmtieDVLOEZzQ05oRXZt?=
 =?utf-8?B?akhNV2U3TERmbGF6WDV6TGxjM0RlTkNDUEo1TkJPeTNYbFpGamZsUmhUVVAy?=
 =?utf-8?B?YTNlR0VRTWZuY25naUpmdmVoNmNEZTQ1S2RuTkw3YkJabEt4c3lIZU9jN0sr?=
 =?utf-8?B?YXhkeGJ1dE96M0xpWW9Eb2svaGNhemNFV1c0ZkJJUVo2cFRjbnUzSHpzZzVo?=
 =?utf-8?B?ZnVqek1IbEFRQ0dYTXR6VHEwT1BDWUFua1JNbzZldjR6UFlpVnZPTTd6N1Rw?=
 =?utf-8?B?R3p0QzcvUDhXM1M2TU45NXlIREJqb0wwYm02dU9malAxemVDSkpqOW1LSUts?=
 =?utf-8?B?b1dTYnVKTWt3cGJqcWJDcU5aeld2M0RLQjI0OU96UVJtdzVNakV3dGRUM0FY?=
 =?utf-8?B?WE1hQWJiY09LV0NYTG96VUh0eExublorbHZPRDdWSEMvUTNiUE5zaHY2TGtw?=
 =?utf-8?B?YWJrNW1xemdITThhOW9NSWpac2dSc3EyZnN4Vm12RkoyYmhRYjhOZ24xbWpt?=
 =?utf-8?B?K29JMzVRRzNXYkd4NXpIRTQwSmJRQkM3SWlwUHhxV3lkNEg1Q2RpdWJ1Vmk4?=
 =?utf-8?B?dzczWHBValE0NmRjL3EwOUJtSHNwcHh4bmRxSDljN0UxeWhPUWIva2hYNUE5?=
 =?utf-8?B?R1BiZVFQV1NIUS9HMkZmaWY3S2NLTDUwdlJGUThQZmMrUUhseGtuUEhHV2Ir?=
 =?utf-8?B?bmZIaDV5VG0yYXBwV1Bvc2ZPUFZRSERIemp0dzNsLzRsRWt0OE81RjBZOUMw?=
 =?utf-8?B?YWk2VDFyVHBrMTB0ZjlYWVdrWU1nZjEya0xWNW5hcWErN0hEKzJ3emMxUUpn?=
 =?utf-8?B?WkhFaHJwcEM0Z2laak5aam8wTHZCS2NQZE5TK3I5UjVZTk1RWENpYkx2ZzBN?=
 =?utf-8?B?S1pnNy9hazRVOUxYWXJlMHYvbWxMRTZ0VkJjeENyOEgyTnN2d3VRd1dUTFhm?=
 =?utf-8?B?SmRTOW9iYTNEaFMxNU4vTDM2dTNCeTVWRE1LS2xkT0N2SGtWaGx1TXJ3dG50?=
 =?utf-8?B?OHlSekZsS211N25aSnhqbTlPbHlaeit0dmlKV2UzeldQM1ptZEpDZFZkbm5Z?=
 =?utf-8?B?WEwyTnZJSDlCMHlyVXNTREx6Uit4NGlHZXBoTjh3R1dNMzFhck44NDc1Z09K?=
 =?utf-8?B?bnVxZW5iOWN1MzM3akE2Q2V3V2I3cnRYOU5pbWdYRUNTcDM3RmlTNEk1UVBr?=
 =?utf-8?B?RWw5Zlo5SndjdHlraGZxdkRmRkZnT1Z6K3lweWo0MDhaQzk3THpWVHRnS3p1?=
 =?utf-8?B?TEJCWmdBZG5mQ2NwUGhkNlBoMUl3d1c3RFZoa3N6NEVWa2xWNXV0anZreklQ?=
 =?utf-8?B?eUZEdEVVbThuV1Q1ZWVkYTBoMWlDOFFxeWFmZm5JUmc0TnVvUTJxWWFNVm05?=
 =?utf-8?B?T2dZbTNUcDRaTnYrdHltZGRhLytDNytxVExJc2xHbUgzaVpGSGhoYTV3RlEw?=
 =?utf-8?B?VTRNcG9Sc2VLMGdhNG1XMGIvUUkzQ1J5YkhuR3NRN3lKdUYwelcvbC9FY2ox?=
 =?utf-8?B?Ymt1WEFxQ0lhYSt6TC9ONGZXTGxMeVFMVEtXaWZ5eHhXbzVmckQrTzR3empE?=
 =?utf-8?B?UHptYUpRL0N4bWx3Nmk3ZlZ4THRaak1ZaWJuSjRKRWFqNkxJeWR5Q3JLeFZI?=
 =?utf-8?B?b2hLb3AyemgrNXJZMW1pZERlYjlQV0ZmWmk2dlBCb3dLamlLOFNSK1R5NWhX?=
 =?utf-8?B?OFV1S3ZTWTU0SC9yR29lTHg0OU1HNnZZOS9NQnpKTkVLcVFybjJvQm1kVnJi?=
 =?utf-8?B?bHEwQ1ZKaHUvRURXWE9YNmZYaENYdS83M1hYSUdWZGc4bFp6L3FxcFFQUkcy?=
 =?utf-8?B?K2tOTHBBRlRGS3dxZmV4Tm5lblhXd1FubjJ5dzE2VThkSTdnNHIwbm1EeVRt?=
 =?utf-8?B?Slg0a3pKWGVhOXNsTFYzR3RZSEF3cGJXcGxjdDR4aU9peDdPQ1lEQ2V0U3dW?=
 =?utf-8?B?MGUyczJEdHdYZ0hFalgxUDVjZXF1N2VrdC9OeHFLYlZOM2dVUnUwV00wTm41?=
 =?utf-8?B?amJRM1NJRExhd1NONjY4M3NKWTZ4TUFVZDNSbGhqdWtkOWdSMks4MlF0S2w0?=
 =?utf-8?B?d1ZHOUdzYWVDQkhVZk5aZHBwandOTERjS3VpQzNibXExZWJjRUJSelg0dnBD?=
 =?utf-8?B?cndna25RbXpIamhjQ3JmemYvQ3FpR2MyYXc4V2U5dEZLSW9sVWFwZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60b07fec-336b-4fc7-9a00-08df4ec261a9
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:14:47.9990
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /uV/wu+V7H3ZLs6AFtFFbBMYHRnAGdjK8W7oJUgf+1F5W9+oP6lIPT9biCfBjRh+wkS1RUmKABa+AWXRgHVowA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7002



On 20/11/2026 9:59, Tariq Toukan wrote:
> This is V2 of the top patches submitted previously here [1].
> 

Hi,

This mlx5 series (and a few others...) are still marked New and wasn't 
reviewed for 10 days. It also doesn't appear in Suie anymore.

Please let me know if anything needs to be done from our side.

Thanks!

> This series by Shay enables a LAG over functions that do not represent a
> physical port - a "virtual LAG" (virt LAG) of VFs or SFs acting as
> nested e-switch managers. New FW lets a VF/SF front the physical uplinks
> through a multi-uplink e-switch; such a function reports num_lag_ports <
> 2 and drives port selection via the e-switch (port_select_eswitch)
> rather than the HW port-selection flow table. A virt LAG is therefore a
> software-managed, shared-FDB MPESW LAG: the driver builds the LAG demux
> and vport-LAG in software.
> 
> It depends on [2] which prepared the LAG core.
> 
> The patches fall into two parts.
> 
> E-switch and representors (patches 1, 2, 3, 4)
>    - A dedicated match-metadata allocator for nested VF/SF e-switches, so
>      VFs/SFs sharing an FDB get unique source-port metadata.
>    - Match the master egress bounce rule by vport metadata.
>    - Drop the master egress rule while a software vport LAG is installed:
>      the SW emulation is a rule in the slave's egress ACL and cannot act
>      on a packet the master egress rule redirects after the FDB. Restore
>      it when the vport LAG is removed.
>    - Register a VF/SF e-switch-manager self-port with a switch-id so it
>      groups with the representors it manages.
> 
> Virtual LAG enablement (patch 5)
>    - Enable LAG over functions that do not represent a physical port -
>      the gate that admits a virt LAG.
> 
> Regards,
> Tariq
> 
> [1] https://lore.kernel.org/all/20261103171009.563034-1-tariqt@nvidia.com/
> [2] https://lore.kernel.org/all/20261116103010.1129666-1-tariqt@nvidia.com/
> 
