Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797191696;
	b=1XcnI7NQQtuogB65wot1ngFeVjLKsEbqLkEl3my52lBsRDDCj8eg0Y6cNpUL3aWDjHz/
	 EeTHlQzWmSIvUlgiulJxdH2I0kGQG0K/DT0ca+MjtiZ+4YCKPdFNils9prPi2VD2fk3bx
	 p29LQdzroB+2C8RJ17Hk7qNrXHfMP5EKKVfv7W5QXscoy3oXQlw1a5FQ9tYGHkYx6M8KW
	 ocy7w4qks9AFTcfoa2Jw1HAPZ8yCE7VFiI/jf3trIr+VMTbRdjPoHiwsM7xATcRYGs2DH
	 UlwWJWPGhyFnAoZF6dyYmVbT71B5utpxyQnot9aLBUG4WUyKPPtH8zC8ABi7u6bbBMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191696;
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
	bh=vAGMQ91cSSN0JkmoIV7LiAbNKePdWSR0o7XAQjsJiH8=;
	b=0DK2RbAefK2khOo4XPrIUryNrYSGWGiQusu0ukiSPs8jc5afotFbNK4kr3jisa0Nsdrr
	 BQejUG9cuEPaPIS4FDWtCZO0lhoBOg4SacDQK86PRcL88ksPjWLYVLMYMzi4/smG0BIl7
	 ZT8Vfn0ZjFyXc38rPCgYTSPERAcYw0gwcN7Ev9oGLxp/Lnb8tRIxLDscmiwb0FfA3cXkX
	 jDP3+JadLOBQ0JxSn2GbnihnxrLXOwmOjmzstey2MF8nf1oPfROhNevPRPq/MW0cBpRh9
	 T/4ZLc5q2YQbp3T8JeOBwZBEXv75gYVZSn8rHGY5b4o8a4RYtsR2Mu1m7F3OEn/319w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cTXrbP4L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.9
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010009.outbound.protection.outlook.com [52.101.56.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A72606A31D;
	Sun, 13 Dec 2026 19:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cTXrbP4L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bPfUkYdZPap+4O7jPI+CXkYnTiWVpLWr3z67/dqdOp5pvHPleFOJDzCzBOSccbG3OBytLAMLLIZHPDdDlaBCmulRhTxiNdBwa+bNlL35qjdIq79g5TpI4FOvGtybjeU2RgzaHCERFLStd2oxNlw/XIARe9biAYs/Yt4KRqZGC17M/eYFpfE9YctXWNeIWLL8C+d8kF+GuH8BQ6TZkEAhDFjTnWYgczXT8qa9TPmyis8mPDOtmlIGSovMPHkr0byHoSyvaLetPFf1DVqMyCdJ/JRcJTfngwxHRZ+pXgV3gBUFyTh81fSN9V9j87/NdqzE11eYdJPbFsyU7ituUkaFkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vAGMQ91cSSN0JkmoIV7LiAbNKePdWSR0o7XAQjsJiH8=;
 b=llmaDLGIjU/qulwlylGORhfzoYaIEE4Xxwsx9KE5kGW537ZAhmQJwxH4/jsO0kNJJ5+yOrAP5aBeu1fapx01t6CZHL76bLw7vyj5sefL/dyKYD3pK2oCj2oFqMv7UGlrSu1oyrt7d/wxOlPyS33kH/1VVwtTx92q6V1xnjbY6syiZy/t8msud9jiytoXYha/c6dixwxuw13Upfis/MZAn0jgDAF3HnkPwcLRykW9Vo0zKprKMEoKGUCminQVTLpdt1J+0oYxO0SwHr1GiDs8Jh4/nmHFy0SZq9LKx3fVC/fs9H+smVSZdBZsvwYC2p9Gn/w9ywPiAOGrFAVKtnVMbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vAGMQ91cSSN0JkmoIV7LiAbNKePdWSR0o7XAQjsJiH8=;
 b=cTXrbP4L4AlskgywviLgD2re1IuC7CqCsoO1KfMJgNa8zDu6rRWE6rHgx7x2WMYvcDITuhjWh7ZCnTajIcJhyvCy6ZNjBacRxLeVtNieaRXnSmXomVPWqRYRSVA3t/U4XGMyVmFNIHeUjk95jx6c+UBEiAh8to1C7IH2fAnBvwpqQzArGCRKfELzr2XDBsfYJ5lb1KRYMp5x80j3XuwfB0gO8EUjAG2O5mHT8R4VZWDm+pjP0M9jjhbsURFL3GJkKZK5zwPLm2nqzZw95WwoAjf5jMCAL29o/6Qr3DHbZfGgfr8Vd3M1FFGIkqB3CnwP/OjKJoyKCNsPi1CQ3R9PEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 by SJ0PR12MB7065.namprd12.prod.outlook.com (2603:10b6:a03:4ae::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 19:54:51 +0000
Received: from SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c]) by SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c%6]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 19:54:50 +0000
Message-ID: <b1c80dac-5d20-414c-9a7a-7cec9d7cd4c5@nvidia.com>
Date: Sun, 13 Dec 2026 21:54:47 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 3/3] net/mlx5e: TC, refuse a tunnel key wider
 than the VNI
To: Alexandre Cassen <acassen@corp.free.fr>,
 Potnuri Bharat Teja <bharat@chelsio.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, oss-drivers@corigine.com
References: <20261211072315.1733689-1-acassen@corp.free.fr>
 <20261211072315.1733689-4-acassen@corp.free.fr>
Content-Language: en-US
From: Mark Bloch <mbloch@nvidia.com>
In-Reply-To: <20261211072315.1733689-4-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::13) To SA0PR12MB4367.namprd12.prod.outlook.com
 (2603:10b6:806:94::13)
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
X-MS-TrafficTypeDiagnostic: SA0PR12MB4367:EE_|SJ0PR12MB7065:EE_
X-MS-Office365-Filtering-Correlation-Id: c58f0fda-d797-4d25-a6d7-08df5952f280
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|56012099006|18002099003|22082099003|6133799003|10067099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	rJfG7Kgp9ONbnPkyw7WlWWx1IFdn7VM+lpSbqSrX7e5Cjmmny8Ex7emkip3I4J5UZWe/Di28wneJ6dImJRgRSbZzEKBA4Tj6PaNTSk12C1BscbyQY2UVdweHv5IdU+/Ya0hm2+Xvnq015bKNWWS++lS7COp3sTHGh3oaBWtdu2u4dHTpqaCUSVpaaMOHlFw1lDrVJDbi0bPP0BAFqsMHThuDhdsFoEsiTjiIhTiRJcVYyuCFZacMQjRCuvKToQP73lmvpsjymKG5xYrsfewiBxPpXVQoJd4R1+BaNKimyXe52WL4t+QE05mfFawr0nGrgXRc3kpOKICE1K51/LAMdnn934FPTV9+nGH7bMSU90OcwFmcZD0dtMBTaO0DG7dutLTTmeCbbrQ1rRMclixI5Jn/yzwnS2q6ZnRRaRmsBX2ThhYUnQ3nipLek6zDmJdoAS0Vzpn42OLHZI1FQ5LqfD4ya7/SrkMwkjAqFg19Qx6f47G8GkUGsZ1+TNV7sbTIXEUOz/RP0zA1JF5nK6Jwwuv2mxJTvtyM2c7qowg4jn1z0FUtdHXsP9tButUW8RXxb+dM9vzwjm5mnk9ozq9pXlYEJI28JCmk5ouohyMQg2fWxMG2yHSQKvquqbjEKZ/ruwxKb4uE6Xhf2ql2Crpdbo0mCMffH24CvLQ2OuhnPbmmILwctBOLzoBIQvJTL5mcmNY/kDvfPl2/n6z0GRml1dLLEGIXPWdGX8jtSpIvf5Fc+bLrIQl3EMSFIqhJ9AR5
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR12MB4367.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(56012099006)(18002099003)(22082099003)(6133799003)(10067099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S29BYzZ1RUtIUTdLU0xkYlBMUnMyZE5ZVkNNY3A1U2Vaek1rVEx3V3JuWVVn?=
 =?utf-8?B?a2FFQURnYjA2MXhuQnppUTQ2M0w2Q3lYWnM2OTBkZHEvcFAyT0lyZkxWZVhu?=
 =?utf-8?B?SGdNTHZ6di9haVVZRElvRzZnaTlEdmV1RERXS0VqZ0JFRWdERWJ0S1pKVHV1?=
 =?utf-8?B?dkdoVDJ4U2VyUlV4R2Z3Sm1aNWozR0VSVVVLMGFFR2VXVnp2Wkt6THBtRmNC?=
 =?utf-8?B?M2dPanA3RElaem9tanBTOWZTc2ttR1YzL05UbnR3bGZ0Q1RqRnF1blAyY0Ra?=
 =?utf-8?B?WmRPN3NBdGJtUGdiRC91MUpYMENyaWZuWis5OFNCUlIrMGZKQUEzdjFxaHFI?=
 =?utf-8?B?eWFqLzBYS1lmc1pNNThLL0Y3djVGOHRVTnFpRDgzdzJRQjhNVlE4eEtiSWpQ?=
 =?utf-8?B?NGhUZFZIeHFLa2tRT2ZsaG1iR3FmRzhlRFBlWUw1cnNYek9Xa3RuQnVyOTJx?=
 =?utf-8?B?aGpIZDdhbTdRU0IvMkxhUGVsOTVlUGkvMmxYUFdBN3RmQ3RNQXVuSE4xV1p3?=
 =?utf-8?B?TGdvazhROHJteG8xWVJKa2t2VG9MUGVNRk5meXJ5K0hsb2I2Tk9UT1cvT1NP?=
 =?utf-8?B?OWJ2NWRpeGwvZTJ4Q2JWRGNXQUFUdE90alczOUhyc0pUczJGQm44Uyt6Tnp5?=
 =?utf-8?B?aDJLZGhVbUs0ZDAxVFhraWsxR1BuN21XVG5DVWJaOW14NDlGQ0xCZE0yOXBi?=
 =?utf-8?B?VEQzN3JOc2N4dGxNcFRjSXROd1FpVFkzcUdzQUtKTlVtM1lSMklrU0RDeXN4?=
 =?utf-8?B?UG9QYWE1WjlkdkZrU3ROVHRWN2NrY1YyNFRYcmtjak81QlJSeWJSOXNiWjlz?=
 =?utf-8?B?TU5IOFBUcUoyZmlrU296b2MrUVM5OHdwQWdsMVNIS3Y1NVVnTEtOQ0ZhYUxQ?=
 =?utf-8?B?UXdTbjkzSlVQSzAvcGk0Yk9yc3pBYUY2dWpwODJsZDJ6QUNQNFRPNjdJajUx?=
 =?utf-8?B?Q3JtdU1Hakd5N3gxbldmVVFSOWgyM0grUFBVWnNTd3dDT2k3SWNoWkFrOTZ2?=
 =?utf-8?B?N1dVQitwaCtuOEp2WlZpL3Zmd0tneXdQWVdKTUwvVVJVQ1R5RlIzeUNKd1Br?=
 =?utf-8?B?Y3lrd1grdFNveU9UTDNaKy9DVmdmT2FEOVNWT1BJMlNDVURNbVFCTVZpb2JR?=
 =?utf-8?B?L1dMVHl4SCswMFhtVjY2RU4wdFA1RjNrRVEwVElwZUFEdThvVk9CZDJQQTRm?=
 =?utf-8?B?cWlZWWdVcGVLL0NobTFPNWUyMGgwbldvZHdaVzVEbnJ1ODg3enozWnJFMjhy?=
 =?utf-8?B?WE1WSGxRSG1xZ1B2bHV3SGN5WS9SRTlwS2RZcldnV0JhUjdwZGNWY3QzVXJ2?=
 =?utf-8?B?SGZBcENIeklycVJWN1ZhcEJEcHBKRkU4MXVZZ1ZQOEJHUEFkMFZEK1EwZGN6?=
 =?utf-8?B?YW96TzZiZlFONUVUTmo5SWhMOFhLRTI1NzZMeCs5aW9uMTNCYTNUY1Y4RGVI?=
 =?utf-8?B?akdaQVZxN1g3Y0RPSHhBOXAzNTdNL1hmTjNTZ2F0Q21hbXlhTU9lb1YyaHlN?=
 =?utf-8?B?aW4vOWlUWFo5Q1lIMnJZUlIzVzRHRmF0N2lyOVNNM2Z1UjJEVjhNTTFyenVR?=
 =?utf-8?B?Ny9oQkI0Q1dKNm5qdHBocGRxSG5YVVF1YjhEbWxkR01KZVA5MXZVQnF3cEhw?=
 =?utf-8?B?aHA0UXdhMzV1NnBIclVlcDB1M0xuV3hBbUp1UGF6aHozRU1nemRKQ01VeDQy?=
 =?utf-8?B?VkgyQUFzMjlrSHJDMCtyNFlTY0RGSy96SWtXbE0ya2lrek9mSkZsTzFYMlBC?=
 =?utf-8?B?MUREb1AyTVVpZzdHZ2oyQ2lFT3ZBdWJTei9VendrN3JxRG5LUGV1N3ZYc0VU?=
 =?utf-8?B?S29ZaVMxbXlqVXhwVHdXZG5OSlM3MzdjMFlyUGtYN1EzcnpRUXhBNVNKMHlS?=
 =?utf-8?B?OThYS05ZdVBVVmZnK0ZKbmN1Ky84cDVTSUR5cURpTmpCbHhSaDJmazVyNVgz?=
 =?utf-8?B?OWpwWmxKb1VHdFE2NThWYlNyRUNxZGxGUGxIYkZFRnFLQW5DR0YvSFozTmRQ?=
 =?utf-8?B?cldyYlNjT3FwRzNvamVOVG5hUjVTb3FBMTI5ZkhCU2Y3aURLVmN5eWRPd3Vq?=
 =?utf-8?B?S1krekpuZmNzRTlYN1BvWElwZ3IwSWpmS1I3OG84SjE0RVc3cisvcU5XUUov?=
 =?utf-8?B?cStkbDJ6M2NHc3RBVFY2RVFncU1LQ1VGWXdOOFh6WVNxTEZJRlVnOFhpQnI0?=
 =?utf-8?B?UGpwbjUzUzRIdTRHekpQSXdLM0l4cm5pa29ZT204V0JhQUg0Qnp6YnVJY3l1?=
 =?utf-8?B?bXR4YTdNbFBiVElzWWoybyt5RGpwbzFUdlZoUlNoeloreGpLWG1FenczMlFt?=
 =?utf-8?B?b3pJUjQ4azI3QzhIak9YODlpY24zTUFJckcxeFR0TmZqbjRQRm81QT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c58f0fda-d797-4d25-a6d7-08df5952f280
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB4367.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 19:54:50.1899
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GQCiWBLktVDhkPuGLSKbghFpSwh2A+Ot9JTO6WY+Jtj5jQFcPnzcL8FTSeQFBOEoU8ytNFg7FAcro5IPepA5dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7065



On 11/12/2026 9:23, Alexandre Cassen wrote:
> VXLAN and GENEVE flows truncate the key and the mask of enc_key_id to a 24
> bit VNI. A key above bit 23 selects the wrong VNI. Refuse a key that no
> VNI can match. GRE keeps its 32 bit key.
> 
> Found by an AI code review agent while auditing the users of enc_key_id.
> Confirmed by code inspection. The wrong match was not triggered. Tested
> on ConnectX-7 with firmware 28.48.1000 in switchdev mode on VXLAN, GENEVE
> and gretap devices.
> 
> Fixes: bbd00f7e2349 ("net/mlx5e: Add TC tunnel release action for SRIOV offloads")
> Fixes: 9272e3df3023 ("net/mlx5e: Geneve, Add support for encap/decap flows offload")
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>

Thank you,

Reviewed-by: Mark Bloch <mbloch@nvidia.com>

Mark

> ---
>  .../net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c   | 9 +++++++++
>  .../net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c    | 8 ++++++++
>  2 files changed, 17 insertions(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> index bf969212cc77..102403ba87c0 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> @@ -2,6 +2,7 @@
>  /* Copyright (c) 2018 Mellanox Technologies. */
>  
>  #include <net/geneve.h>
> +#include <net/vxlan.h>
>  #include "lib/geneve.h"
>  #include "en/tc_tun.h"
>  
> @@ -141,6 +142,14 @@ static int mlx5e_tc_tun_parse_geneve_vni(struct mlx5e_priv *priv,
>  	if (!enc_keyid.mask->keyid)
>  		return 0;
>  
> +	if (be32_to_cpu(enc_keyid.key->keyid) >= VXLAN_N_VID) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Tunnel key does not fit the 24 bit VNI");
> +		netdev_warn(priv->netdev,
> +			    "Tunnel key does not fit the 24 bit VNI\n");
> +		return -EOPNOTSUPP;
> +	}
> +
>  	if (!MLX5_CAP_ESW_FLOWTABLE_FDB(priv->mdev, ft_field_support.outer_geneve_vni)) {
>  		NL_SET_ERR_MSG_MOD(extack, "Matching on GENEVE VNI is not supported");
>  		netdev_warn(priv->netdev, "Matching on GENEVE VNI is not supported\n");
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> index 467fbe43b89e..1f812e8be6cd 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> @@ -173,6 +173,14 @@ static int mlx5e_tc_tun_parse_vxlan(struct mlx5e_priv *priv,
>  	if (!enc_keyid.mask->keyid)
>  		return 0;
>  
> +	if (be32_to_cpu(enc_keyid.key->keyid) >= VXLAN_N_VID) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Tunnel key does not fit the 24 bit VNI");
> +		netdev_warn(priv->netdev,
> +			    "Tunnel key does not fit the 24 bit VNI\n");
> +		return -EOPNOTSUPP;
> +	}
> +
>  	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_ENC_OPTS)) {
>  		int err;
>  

