Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927237;
	b=iUj/oSjaH25JlDi7k7TgrY8i5OrR5PhIgsPPO7iqbcuuwk2SNgS9MumSveu4/Itc9XNs
	 ayUsGRKPgiRRkX5I/PnnQ0eKK7R/NArmFYrUkKhavZvigqSq+HdX17JIGhsg/Uy4M0iWO
	 LISrNbGM58qq0Qq2N4wJRSAFP6vY/NwwFakk3oRoymi2nymjKRSm/EzxTcQuUDyA84+di
	 02E/6Gxj1jyuuseRXRdurNG0l8//JCcY5prQ4DaqHkxechoX23hejq+kWRyusY3auE7Sw
	 eB2sjLywvmMLaLUoUhb0ZsBKlV526vM7d75rx9S6rZHNZXxyKtsA+L0KGT1satZJSEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927237;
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
	bh=cnkoQIk9ZENldWef9mLr9/G6TlWaCO9fCGYKHpdghVA=;
	b=zlVVQmpuWR1pKiHT8rYRjKMFRLXHgUWBgPpasnt7WNoYV6DyIzNfAkgd8ZUIVn9W3NoN
	 R/ilOw+bnBhFnlL4zKBgSDwDobCSziA+ke3GeR/Yxv57ij79vppXmEzPtAz4IEOIOFuAM
	 QjfI/FZ8tlMa8k5cK8EefgalF8/NT5zkNB35RG90b0vJiRlCkuPdqIhS/CR/MA5GQXWLf
	 t/Gp8mBT6NnipVKMzL0NAOqwX9SvLsb3ZOYSRrFfjblyJFB3PdFHU2h+BkGgaYC4ZznmJ
	 Vh7LpmKalerQxVyYL7Z1RxE+MZPGMGJILjkrWHqCGVZ4RO/yN+0YhbOXWVh0s8EUT+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SE86m9fQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012030.outbound.protection.outlook.com [52.101.48.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7098F606A31A;
	Thu, 10 Dec 2026 18:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7098F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SE86m9fQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BiQwILxwYevqC3ef8BiX35jtNW2PWbyE3h1SqtebNXdmxcDaskSRS/KrTWGPeISylBAq+wYTsacR/CrhRHr5yz+8J14RJ3fUv/ApqVRnnnrcYtGPpl0XtJzUlKzSIqELkRu6anbsjk0wNha849r4eAjHG8mwihjHoAabJcJWg8UxrJahFdTKu7+kysO++HTqcTM1qbDA9+lc2Tv9gOY6ylhsBrEIm1SGJGDxgJGomLGK93tIeTDR87yBOxfrE+TJrkwi1ZQ+05PVLHJ+i65kiuGP3dZVPZPxDHDYu+3nCeIIhQk0OvxVGbmkEjTXfhAFZZT35Dxct5MRoXrxEhqaKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cnkoQIk9ZENldWef9mLr9/G6TlWaCO9fCGYKHpdghVA=;
 b=rpfKLhlZvN0gNrieBnbYNB/audQgf/6/UE6WgMcA0ut2rw80ugWwRJaUswuyUEWNF8UMPnOCUzHIRPlgznfmeCLV3upw7VoEc0Zm8VDSgH6elxkUbK00Cd7A1wiYxeq/AHzJM3TL7MhXFSF1Qm//dutRDipWq/q/UMF5op6NXTael0tho9St0G35fCLJ2e2Ubhvj0pX6eMMsjNT0EV0+rIFzVP4fHk2ECqXXF6faap1YSF1CMJvtyVM4QvtUM8WGTKRAmEgWU7Cgj5ICPcSHRkUReIdv5MqXbq9yQpwcOHg1BCTC5mW1SKBpiEKCIYHyUIpGYtIJVqGJirdV3BIleA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cnkoQIk9ZENldWef9mLr9/G6TlWaCO9fCGYKHpdghVA=;
 b=SE86m9fQbQ/j6+8387sjMqWefGHDUtWol2Ekt3Az3eRegZfWmu7l06wg4MbJCI2Yc7Udacpl8a3uPQ2wA2BfrvqYB+CZwL/iuDwzJFn8qHVa7xtgteaBpDxsJjOaB1iXbAXCdOC2nH38VaJnqOAwHpeSFGKnyumvpVQKnUVT4k8WK6dVgW4L2ecb+b4MVZITtjb24VA9sMrLhgQjRlfRmhibmttqSntONyY7WwL3CP1vPaGKOfEq/pcG3jYInPYdcYaym61IQXptV1mDgWNwmuTeVylN/WMDrCT3JuXzge+pcmxosrxBJvd6UnFmb4ZjJz3j9RS5DczU54JxtQZQQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 by CH3PR12MB7572.namprd12.prod.outlook.com (2603:10b6:610:144::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:27:08 +0000
Received: from SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c]) by SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:27:07 +0000
Message-ID: <7faff493-989d-466d-82f3-97ed0bc897dd@nvidia.com>
Date: Thu, 10 Dec 2026 20:27:04 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 3/3] net/mlx5e: TC, refuse a tunnel key wider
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
References: <20261209154644.254476-1-acassen@corp.free.fr>
 <20261209154644.254476-4-acassen@corp.free.fr>
Content-Language: en-US
From: Mark Bloch <mbloch@nvidia.com>
In-Reply-To: <20261209154644.254476-4-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To SA0PR12MB4367.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA0PR12MB4367:EE_|CH3PR12MB7572:EE_
X-MS-Office365-Filtering-Correlation-Id: ea4447ea-00b5-4728-6354-08df56eb3234
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|22082099003|10067099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|4143699003|11063799006|5023799004|6133799003|41080700001|15866825006;
X-Microsoft-Antispam-Message-Info:
	KV31iOS2f1QFJov9V2QTuDxopEHKN/wiswNFqBjTdGTojUWK9xDlgsQdVB1KLV+vSv69sCNVobzvkHh+//BwbICbz9KCsnNFAp0Y/Jf6S6rzD/eoasPHn1gkRlTrJpSRIjyvZu2219qydMwYoSqJ3Ixcmr0nWAeK3JIrPR/vlcmGeO+Whe3M0j4Mw0ZT520C08iFnqUMdXz9+8PucBAazpRJaZJIK6DoR0awfSm2IbrCvIwSJePWIMo54fQzINuy+S3y75EznTlGXaqA4pCstXe+9ulgHatyU5JBkHSXp+rRAQ/wXuH+9pXKJrm1g7TWPu1bChfOniZhaBRNqxIFJjzhqsTGZfvk8s9m1Gru2lXKrV5BQxq8XB9zbFiZNh0yRjoIzJMFrNbKunCzEtim8q069kSRkXVoU+U97kuk3mLDfvaS23D8KfVoS8r37eT3LGO0TbZ7Npf14x8Y5boJdpm5AkpZM4L09OWRs8oe6/S3icyV6ehZJ4lgJ2YWENoApRRcvWF74HfQHra8zJr5+gMFn76EUsOEczWQysnujRHrexrqkarGtPih31sYnnHEJWmUwANN5WRqlKm4Ixp5twZbgEfWGekF5IQjDG2OP4ySENx185KvxKvkUJO/zhkih+rO+2WPnWYG1cGY+eMrxVhFd3fl2myD0gJwdWaUIwe3JoSApew5dinIrkp4O/A+nEwuoKYPs7Cqys4hk6wpwwiPIY574wNJCFwiX4fLgJe5j9O2t8XKC33x7be6/jHf
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR12MB4367.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(22082099003)(10067099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006)(5023799004)(6133799003)(41080700001)(15866825006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WEkyVjZuN3lOOWxxcUEzODdlSklCUk5DdzJRRDNGcTNSWDV1WmI2T2tJMkNJ?=
 =?utf-8?B?enBEenFoUmxKSG9VUW4rYnBGb25SeDJSd2JQbnduVWVPVEd4QTNYSnZrcVhq?=
 =?utf-8?B?dGVSTm4xeUhQdS9PUzNQYnFOVURMNnZLWmVCYTJxRm1VS3V0eXhKTFF2ZU9Q?=
 =?utf-8?B?QUpZRnlBNnlsell4T0NhaFpRTnkyZkFkZmYrYlNWMTVpRm4zSDBJU1Z4R09D?=
 =?utf-8?B?Z0Npd04zOWRiMmxnd0kzNTAxd2tQazhJWjdEMXd3b05ua1dKQXh2WWF6aUIx?=
 =?utf-8?B?QzcwUHpWQjE5ZUI4aDJXVjVKSDF1cnhwaUhmbWVRdEpjM29KaUdGOUxHTnRu?=
 =?utf-8?B?ZG1EV2hZWFViWXY4N1hZcEFDR0tYVmtCcWkvQTgzYmZCWGxTTGwzZ0tjRGNn?=
 =?utf-8?B?OWIwdXFoUGxZYzVDaDlHeXY0SWc2eG5sOUdENkJLaGdGU3NLLy9zTzFaeFV5?=
 =?utf-8?B?SG95ZHBlcEI0cE96Vkxtemk2dmxVSW50TzRDcTgySzM5YWIzNWUyaFliVzRU?=
 =?utf-8?B?bVVNODljVzJDVENPTUI1Y2U3endPY2RCZzQ5RElnUUUwcy9Db3h2MHpMU0FR?=
 =?utf-8?B?WE9URENyY2JmbG9XcTVpM1NmdG5hcHZnTHVLSC8xaFpVVzdoNnp2aFkyMmhW?=
 =?utf-8?B?S2d0UWVnTERTeUQ5VVdEVHg5blMxcDNqZ0pnZ2VLSTdCeDFaRzU3QVJxblZu?=
 =?utf-8?B?TUpHSEtKc2VYNE1LSlZwUm11ZWVaeVdoUk9tWjJpd1NWLzlUang2UVJnRlRI?=
 =?utf-8?B?cHdIMTdQd3NRVGR2MVB4WkhTM3crT3ovY2FmQTFHRWgxZ3pldUJVOFp3MzBI?=
 =?utf-8?B?NUJOV2o2d1BXZjNwL2Z1cXBaQXdKSVZ6YzVzK2pCRGozSjZJVzhBNUh5SVVt?=
 =?utf-8?B?eHkvbWtkTGdxZ1R0Yk5oL09yaktHdHlxVUcyU2dBYzlhMXVrSS9YT2pHMGgz?=
 =?utf-8?B?bFlvMWx3eDgyVGlRZkFIREI2Qjhnekp4Tklsd2F3K1NRQmoyYzdvTWlsNUhC?=
 =?utf-8?B?eFpPV00zRW1aUHM3Zlo3c0NWajVLS2poRFRlOW80UHN6azRXcCtLWU9DcHJ5?=
 =?utf-8?B?aVFVK1BvR2J6aFZkSXFrTzZUV3Z3TjJSZVZyWjdQUTZ5Y0s3YnVHcllmNkFK?=
 =?utf-8?B?aFhBT3hQTGZ4RmtBZlB4c1VtcUR0T1c5a0dYL04yRVZuUkVHazBuU1Rnb1R5?=
 =?utf-8?B?bDRDTC8zbFhoQUtBeHc5SnVEWWRDOFc2c3A3MFRXYmNrSHlJcXJhd3V3THR1?=
 =?utf-8?B?Q1FDUUJoVkJOMVgxWTBGcHV0QzJvMTNTa1BhSDJndml5ZzJVWUNCMDd3Sk93?=
 =?utf-8?B?RExuRWdDTHVjVFR3ck9BYm1yVFBuclEzSjVFQUNjWXM4RlpYTlBOL0h2aXpj?=
 =?utf-8?B?VmhlcXpneDVINjhWaWczeEJxV0RIR3diV1pZZHJHTGxaWkg5UGpRSFpOWUdI?=
 =?utf-8?B?b3AvOWZUZEt6ZHdsczF0WTdPWTVKazVqbzIyOUZHaW5WdHZDaFBNaEd3NGN1?=
 =?utf-8?B?b0hQUDJuVk03YmNEcGVmT0FQc3MyUkt2aTJ2WmRyWWN3SFN4d0Vrak9iYUNq?=
 =?utf-8?B?bkxPaDBWaVdlTy9leE40MlNIRnRnRytQTWxRN3F5Z1B2dGFqeUV6bzlMMDVn?=
 =?utf-8?B?dHoxV0l1Ym5iQ0taVS84enRFVUkvMHNqWWs5N1F4a0ZnV3NVbDRnVlF2OTds?=
 =?utf-8?B?bGthT2FnSzQ1bXByUHNKa3I2K2R5OXBUalplZUhpT3QxL05EZHdUUlFxWG9y?=
 =?utf-8?B?UVQwV3NmNzFBZU8vaEMyK2p3YkM4MUg1empRRXhSMktaaVJKbkFIUXEwMXE3?=
 =?utf-8?B?SllCRHpWMkVTZ3FlcitjYWxHU2F2N0lvT2NlYTk3WExMYzBjMGxMeHNZWGZ1?=
 =?utf-8?B?MVVoVjFpZEFhdDdUcDIreG0yM0NvSEsvcDRxUFIyMzF5ZDliN2ZUMzVON0J6?=
 =?utf-8?B?am9WMEhKdkxBbVZTZytRYlE2eHlpMkZQdk5JdHRISitWaUswQUFvUmI2a2p6?=
 =?utf-8?B?TWxTL0l3b1ZaZ2o0bWQxMkIxcDc4VGZIMVgvSXlWT2Vxb3JPdkMxSzVvcXJ0?=
 =?utf-8?B?ZWRUU1RPL0RQVDk2bEtGTnpoSGVEQlFRM1ZWcy9Fd1J3OEIwaE5FWXRVUkY1?=
 =?utf-8?B?aXBNKzhwWWtLYWJCanF5eFRMRzFmTGxrdkNha0xXc2lOVVd5TzFvbzRDQStu?=
 =?utf-8?B?ODh0a3F5WlZFT1l3cDN3M2s2d0ZBRHAvMUpSYWhWQnIrQ0E2MFU2MWZVRW0v?=
 =?utf-8?B?c1lvUHZhdGYvTHgra1NDU09Kc2FDZGJHZTVDODBUbWdMbHppMlNROHBIc3cr?=
 =?utf-8?B?V2Z6a25kclpzNmdKeWVEbkJ6WmtYWkxFSkxPNGFvZUdQNHlER1NCQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea4447ea-00b5-4728-6354-08df56eb3234
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB4367.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:27:07.1154
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hyPHOrEFEee+sdorQfQqQFTepkj+R9mYYQKQxHlz+YLnTr4ea2tNsC/dLyVrzVVJF7wZczLaz4Yi/GntO4sCEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7572



On 09/12/2026 17:46, Alexandre Cassen wrote:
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
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h       | 3 +++
>  .../net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c    | 8 ++++++++
>  drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c | 8 ++++++++
>  3 files changed, 19 insertions(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h
> index 6873c1201803..d7c778bbb2ef 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h
> @@ -13,6 +13,9 @@
>  
>  #ifdef CONFIG_MLX5_ESWITCH
>  
> +/* VXLAN and GENEVE match registers hold a 24 bit VNI */
Should be "match fields" ?

> +#define MLX5E_TC_TUN_N_VNI BIT(24)

Is there a reason why VXLAN_N_VID isn't? used

Mark

> +
>  enum {
>  	MLX5E_TC_TUNNEL_TYPE_UNKNOWN,
>  	MLX5E_TC_TUNNEL_TYPE_VXLAN,
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> index bf969212cc77..ee04fcdca6ff 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> @@ -141,6 +141,14 @@ static int mlx5e_tc_tun_parse_geneve_vni(struct mlx5e_priv *priv,
>  	if (!enc_keyid.mask->keyid)
>  		return 0;
>  
> +	if (be32_to_cpu(enc_keyid.key->keyid) >= MLX5E_TC_TUN_N_VNI) {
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
> index 467fbe43b89e..33911e72d20d 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> @@ -173,6 +173,14 @@ static int mlx5e_tc_tun_parse_vxlan(struct mlx5e_priv *priv,
>  	if (!enc_keyid.mask->keyid)
>  		return 0;
>  
> +	if (be32_to_cpu(enc_keyid.key->keyid) >= MLX5E_TC_TUN_N_VNI) {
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

