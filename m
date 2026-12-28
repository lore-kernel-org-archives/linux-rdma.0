Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798427475;
	b=k0xaILT6Diqh3QmBZdG3bfY4q5SQngkCPQ3hgXoeDTL7Ka/Z5sa08Zl0DHUYjAZO2sr9
	 G0584sO4Zd1WCA1rZi33bI5QUrTn0QPRrumOThQTcOHWTyTlICaIf0o2gXkhaCP1MY7+4
	 LWmqVJG0QZPqHzcUAosy/aGWH8hjDNBncKQUUQs3XErFe7aDyG7Q/Ii7kF5QBcDgWq7Lh
	 ZIG7HKOslrDdfj/slV4DzPSg58p495m3Tfv8DF1r/R/9AlI0CCLxrAVcQrcnNb103T9rj
	 g2kPruBwyPuFJn8OMtF5PO6wEHOEB+USwCsssw4bbSbc/7LRzCOBiArLcqgqZsLDmHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427475;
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
	bh=/5PpGfOWM1H61ncIGLAq5Mp9ZLeSWHW8s9J4Y9paA1g=;
	b=gmmvt+JpuipZ+dbe4LVbENPURXa+WwPWJvHy891vX/xbx+s31GXIGQ02/Hlh9ktVAUgn
	 W9Gn7qCjDnrNWVtxvK1Km38U/znpfpLX/6uC4bWJyDDa9wwk4NRKdmpZYd4qRtKOnREK1
	 69STy1RZv2i96OhtIwih1wfVVH2sk0NlR8e3l/mGZEJL3v4o2RKQB9DIpm+H0HkE62JGt
	 YJB/SyJ+D0+qMqkxWpSoZUYYD7R5NgpDs4/GRhBEEZ1OiKRE2akPwA5qMGBhMCZhRRnYQ
	 YETO8K5cc7R5CGondTJNOruwB5JJOEXWJamu23UWTD05+cOowXpwcs6Cf/QEZiayZyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PbsEJ5In;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.38
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013038.outbound.protection.outlook.com [40.93.196.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BFC606A31F;
	Mon, 28 Dec 2026 03:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PbsEJ5In
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTi45eoqtq0ABX2bHPgEU/OICuWsv/zQLe5N1ZNnpHrFvIiH366Hl6T3BQSl3TGzwQy1R3RUQKh5No76a+zLZuvCK56WWuj4TWSAON1TF89npcsMcxfvdOvF9MYnIgAJRmIo5EIAMKH3wezTv9UfSb2TrB50LosCIphGROykAK5IyGJ9wAu7zSxD2Y8JpUw4JYWLuXWwe8I/XBoVex6+9rSqxlI+CJASZoRmZ2rlu9uVub3SlsAvCcSl9Zyr3Mf7HU2M3kFfLMbpbGY7VCuhP9AtJMUuIR+TTghUlcSHsDthcIQaEcxa18UMOklKCws6H6vFRwvXLafK9uGEkCxtow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/5PpGfOWM1H61ncIGLAq5Mp9ZLeSWHW8s9J4Y9paA1g=;
 b=ydaBNvmfX/rs41XYUdD+tZjH6HOo4HDdmInnGPFtz/S237Cawzp0EuY86MUVCCzNB2HXMC0XkZGYtE2y2uQ5dfKpF+GNVqSKtZBppIjJJrcP3TRInoA2PW8+4VG0VNs7VfxqMhJhTlrb3dhLwPi1Bck9p4OqUlpZ3TkF08Iv4dKwj9TZEWqQSuvzLtEkzgmut68tcvx0JLRU/7yThxWMeTL2LDQNVBabeqMwd2tk5l+9zDnO/seckKi4lMNTHR06v6Ss/hVh0ibOwVR75wP3033mjud6PXsMmq/3aKmwbTAmRGgmiiejgiudKQhCrfGWxHJQsYhVkgmPcMTxvEOJ1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/5PpGfOWM1H61ncIGLAq5Mp9ZLeSWHW8s9J4Y9paA1g=;
 b=PbsEJ5InpLMb/e9zbDtmfnJOEgfGftQjVaTL5D8b+tQ5K4eyhM7p2mcriNcO0vwc3JspHRMvSB1lEhZZmiGvxSpAWZapoie9Ui6khPfrUAFQMkfySmBMEWEpG/Aa1pxtyEsu3Elx6kl96a/17wEcemWV6kX63Mg1BOowRGw4Nm2AWzrvQ8BANaC6qw/fPv0Ml7tPkc3cyNa4w8feLsztARXxPY+Rji8zqzZwOLsPsnT5ndjZe/R7szLFTaZP4UzjC07q+ZoHa8FcuWrD9yCsXA/Khqj9Ro8AAF/1U1rs9+GtHuqclh5lx+er3+feon527hkaw4hZzaaaE35iAzohwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by SJ2PR12MB9138.namprd12.prod.outlook.com
 (2603:10b6:a03:565::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 03:11:11 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:11:11 +0000
Message-ID: <0e74a9cc-a563-4492-b97e-504a256adf65@nvidia.com>
Date: Mon, 28 Dec 2026 11:11:02 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: Bound GENEVE TLV option length to stack
 buffer size
To: Ziheng Wei <zihengw03@163.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227095320.1925769-1-zihengw03@163.com>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261227095320.1925769-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI3PR02CA0009.apcprd02.prod.outlook.com
 (2603:1096:4:295::14) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|SJ2PR12MB9138:EE_
X-MS-Office365-Filtering-Correlation-Id: 90fec150-bc3c-457f-1b94-08df64903975
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|261223233116899003|22082099003|18002099003|921020|10067099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261022115727099003|261028144727099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	GlKWH7erv1ozUjH+4wkhgVrY6Lq2dbAAA1ydFDfzC6E8MXnFfpFzRiScCAsJlvz6/QJ6UfT3U0HvIGD0Fdv1KmaxpOGbj4hy87dBTztORI+HNhqeX3NMOrIi13O1BjBaWmpHaiS55sXJ7YvB46VfnylAqEVq297mocIr0gpcsUAT692ogJX6/pR8ha4A99WxHPFlZkKc0EoJeT9/DCCIYGku4jWuhR4l4TkfLMbW9Pgm3mSP1xRtPfRk8ENg7/3Pccz/yUZyCnOVOJUVeaXYp8WqflnKcyrPq+bX/ZSYv0AZjffvtnG+A7t2HG+pIC7DHKKTjafBqrdzijWOuS/rji6zW/9HzVZsmnEltaVlbNF4w0bdQ+CpYJZx4WlrJfghxqtNAY6qE+mZxrFeBypwnguyfVkX2IhiAXBg6zxSa12oqBaHf6JmG3skCjXAUIrArHDJLyCCRC7aCZUMDWRhwAcVts7PZa95DG4axyh0p53lTsru1CPx7d9BacL30SgsGPb/WGXLfz0V7k2MPbNvkz+QYHn7gcoEYfNbZHSX8zWMduAd6zcdvAri90h38QNDnwAYPp3nAcGbtbNlhqmjNGGK++vu41fbZ0ggfwKgFVLQbv0D/tTIVaF/ezrWENiZh2osg8M2ySV3iaviI3g9wI4EB5cDQ9y7yFotEpmRAMzSgqsPVzqgKZgRW5vPTbWoCVgn/I2X5BqSFLVVICR5xw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261022115727099003)(261028144727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WnZacExUM3BFdjN3VWs3TXd1RnFEQzBmWG51eERXZWRxSng1NUoydnVmMGZp?=
 =?utf-8?B?QzB6S2xpUmFCV0c5OGZTOXpNWVFPbDNOQlgxSXAxU3FTcGhDeXdqL0FFeUVE?=
 =?utf-8?B?S1doeFdoVStKRG1PNU1JVk1NWUJwd2xUQnZRaEQ0c21FTnZWVlNOakk5UlZl?=
 =?utf-8?B?QVlCVTIxck1NblR4bUFNWWhTL0EwWFBadUJ0SjFxdjZsRGpNTW96cFFRdVZ3?=
 =?utf-8?B?RWFCdjFpSWlJalBkcGo4eFZweGx1OWFrTXBRaVpPdVBlYWVyMGdPVFpiYmtr?=
 =?utf-8?B?Mm5Mb014WElDdXk1bFNWOTRhN3FiK3pXZnNOaDRBYlN1TlZjQnpJSFJiaHZG?=
 =?utf-8?B?UUFEUzZRUXRDRFF3YWNqYmg2azFsYjhDQWtpSW1pNmRHa25qMU5EakVjamxq?=
 =?utf-8?B?RDl6K0pYSXNxUmNIb2RubHBwbThUOW1na1ZqZjdDd3hmbWtGVnhJUzZRdldT?=
 =?utf-8?B?R0ZoMzg2THJ1YU1oOVJWSUZjNVJvSXRzd3JzMENTcU8zWnNqNkNXYnFGa0t2?=
 =?utf-8?B?aWVab0tIV1JUemhPTEQ0anV0WWI1aDVoeVZpUWdrVEJaMk5jOUNhL2FQdXln?=
 =?utf-8?B?V0MyaGVYbWwySnU3NWRIai9oRFlOaVZQaVVzblBpU0JDdGE5RWJJb3BjOVBi?=
 =?utf-8?B?TTVqam8xTmpxQWFvcEdQUjBpM2JucUhXZGhuRTdDQ3NiUDhmK2tseGpOeURo?=
 =?utf-8?B?Q0x0YVV5eFlxMWNzRzRMMmhGcGNaOG80b0d6R1NiZWtmZnZFZWZpUUJ6dFlq?=
 =?utf-8?B?YlBuWDNVNVV1SVBnUFpHUkF3SVkwMkNldlZBVWNsMkxaNU5rUHBwNmswb0U4?=
 =?utf-8?B?dU5GbXQ1YWhTWG8ra0Ixb0xqN0Q2b0N2WHdnZDc3TTV0YWRsRTNmYTJadnU4?=
 =?utf-8?B?aFY1WmFEM1hsQ1Z1MVcyZ0trTTJ1TU01R0RMRUxlYjdVaUpQNlFYUmNpYlYx?=
 =?utf-8?B?dE04WGpKUWN0eTJBSU9wMnpYWlZvVWlraTcyc2JOODdHdnNHVElLTW9YQTlu?=
 =?utf-8?B?Q3dRam8va1BsRXpzdDBZN29mUk9heEhVb1RDWEYzWXd4VGkxeGd2cjV3YW9I?=
 =?utf-8?B?Z1NpdVN3N0U0OHI4b0lFV3BybDB4VGdOWGd4RDZmWEJuazZMYzFPNWROQTJV?=
 =?utf-8?B?Y3NwZi83RFV3endYTCt0c3FsdW9YU1h0OEp0NnUzMTU0d2pCbklrRE92ME5L?=
 =?utf-8?B?d3MrT29XTjM3VkpCUEF2V2U5UE1NN0pLc055T2h2am91TEJBa3BDV1NTRytM?=
 =?utf-8?B?QmxJWlZyZzFqaXZiRjltd29EaEliaUx1VkV0ZVNaZFlJYk9qRWlTMFVlclpv?=
 =?utf-8?B?SFRRNkxuR2U5Mi81R3NxK1dIdkUxK2taaUtGeXV0QVlBSGgrR0w1Z1N2T1B3?=
 =?utf-8?B?ckJwRHRMNDFCaXJwR3hDMG1KZmRmY0k5b3E5Tk1ncTl5ZmpRTnpIdkpzeWZa?=
 =?utf-8?B?U1NpYkw0MTc0YzdJLyt4a202WTlHaVNoZjFyTEQrODJyV0FWaFVyQ21EK3hC?=
 =?utf-8?B?dTdNTjNnYy9DYWs5aXlwNWw0bmhPZFppd0xVNjJWNDRldmNSb0JrYTNFL2dP?=
 =?utf-8?B?cWFVTjNFYkR2T1JHcURWR3FtUkttWmNaNmlWNFBvZU5nSnZpQ2VadlNqbnRV?=
 =?utf-8?B?RUR5L0R3QlJ1SGVZTlZQc1h5RnJMSUEwYTRsVnpxTnE2RVVwTHNINHJ1SzF5?=
 =?utf-8?B?VVNJcU1wM2tiZ2w2UUZXZmlZWldiQVJmTnVlT1lyUjduSTVmMVAxNGtqWC9l?=
 =?utf-8?B?UlZYOHdBQmF5U2xHOFdyUENCeFh4T3NzN0VvdXNyeFJPZmVRNk1SVyt2RGc3?=
 =?utf-8?B?clFzOXlJb2lkSXo3Um56VS82UnZha3JLU2o0Q3NWV050aXk4eWdqdW5pTVZp?=
 =?utf-8?B?cmh2bk9PSmhkbkdVTVdGYTFhWndMTmFrUFRIanpnZGZEaXRyNEJHbnpHMytk?=
 =?utf-8?B?ZU15anF6RlJ3ZjE1R0FNa1Vqd0xpcHEyS2Zab3EyaytyZHlWM2J0bnpvWWU3?=
 =?utf-8?B?MVUzc0p5RTRBbkk1SEZuSFFRRjhaQXBMSHVWZzY5aFpBdWcwb1VPVEVsL3lR?=
 =?utf-8?B?T21vbGhrWjVWTFo1dXpPZlRsQ2NtLzdxSUQ2SkFVNjYxQ1NPUlNnQ2RKTjRB?=
 =?utf-8?B?RTlsTzdsWDhkVjVHakl4QWp3YzJYOHNDWmdxWUkrN09PeTJXcFo3NDRSQStO?=
 =?utf-8?B?TFl0eWNYNnUwK2hwYVJjUWxmRUp2OW1RSVNRQ3dBUGU1Y1RXTFBmQXIzbW5Q?=
 =?utf-8?B?Z2NEVjEvOEVjTnRuaFk4bVVxMExtaFRxejhEMDZYOGdGb3ZnTWh5WDQwbkVZ?=
 =?utf-8?B?dlIzREJwcnU2Yjc3RHE3RjNGZ2dsMXBYSDNQVENJZUE0OXdIblJ5UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90fec150-bc3c-457f-1b94-08df64903975
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 03:11:11.2818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0ikR/ahXJkPXlVlrxLhQvYzLf5xc/GcVl/Fq4txmGVjl2H76C1VLsR9WXX26zguCvj+ztnScCQPB5m6mdEfJbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9138



On 12/27/2026 5:53 PM, Ziheng Wei wrote:
> In mlx5e_tc_tun_parse_geneve_options(), opt_data_key and opt_data_mask
> are 4-byte __be32 stack variables. The function only checks
> option_key->length against max_tlv_option_data_len (a 5-bit firmware
> capability allowing up to 31 dwords, or 124 bytes) and does not check
> option_mask->length at all.
> 
> When firmware advertises max_geneve_tlv_option_data_len > 1, a tc

To reach memcpy() in mlx5e_tc_tun_parse_geneve_options(), 
enc_opts.mask->data must be non-zero (otherwise the function returns 
early at the option_mask check), which requires geneve_tlv_option_0_data 
to be set.

As far as I know, ft_field_support.geneve_tlv_option_0_data and 
max_geneve_tlv_option_data_len > 1 are mutually exclusive in firmware. 
Are you aware of any device that supports both?

> flower offload rule with a multi-dword GENEVE option key or mask
> causes the memcpy() calls into opt_data_key and opt_data_mask to
> overflow those 4-byte stack buffers, corrupting the kernel stack.
> 
> Reject options whose key or mask data length exceeds
> sizeof(opt_data_key) or sizeof(opt_data_mask) before creating the TLV
> option object.
> 
> Found by LLM-assisted static analysis.
> Tested in QEMU with KASAN by invoking
> mlx5e_tc_tun_parse_geneve_options() directly; not tested on real
> hardware.
> 
> Fixes: 9272e3df3023 ("net/mlx5e: Geneve, Add support for encap/decap flows offload")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>   drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> index 102403ba87c0..e798b478ba8b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> @@ -241,7 +241,9 @@ static int mlx5e_tc_tun_parse_geneve_options(struct mlx5e_priv *priv,
>   	    !memchr_inv(option_mask->opt_data, 0, option_mask->length * 4))
>   		return 0;
>   
> -	if (option_key->length > max_tlv_option_data_len) {
> +	if (option_key->length > max_tlv_option_data_len ||
> +	    option_key->length * 4 > sizeof(opt_data_key) ||
> +	    option_mask->length * 4 > sizeof(opt_data_mask)) {
>   		NL_SET_ERR_MSG_MOD(extack,
>   				   "Matching on GENEVE options: unsupported option len");
>   		netdev_warn(priv->netdev,

