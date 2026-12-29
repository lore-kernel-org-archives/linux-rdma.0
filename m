Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798531614;
	b=JqG4GLIUk/W7EeWWe2J0PP9MQhb4E/HsUzx/yrnv66AxCjWJPbunkH8pTmBCHFdKIWDE
	 etBUxx17Yj3wwSY1wB/wc5D0f4rXYRGmHN948M/HnicA9uYoG0N9KJlVIkV7BBmw43+N1
	 YuLeLP4B8OIMzyxHRLN4mbcg+WwW0zUQ+PLl3mjWf/GRASsA5ogvmygIU0Ror8HpL44s+
	 GlN9dSFNpbz4BM+AAVH11NywOXTluZTTjzouvd7NS/4tQ/sYO523X4kYmJN6Ql6jAU0m2
	 YDiHMFqCekgHRukOdyVrnU3S1/Xs34TdMU2oKJASYWZOFR74bYv7A6VNWB50psknTjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531614;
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
	bh=NpyvfqSbP3lyOcVwj0F2AlWJleMU73pEyBBAy+ez574=;
	b=1Qd4Z0z1F005IHsl7yf1uDndvwRHBanxic8LTecqBe/2lUy+A+UlQ+MS6zSM0xZtampC
	 /+eEK8O2+/bJhTGQgGTceN8emkIDzQDXV7SBYMmJnGIwRCXBtkJbfIY/WgT6+KTBXNufz
	 UR/VII/mUT5HVAMx9j3Z6HQpnKqYP3EZMlJ3UmuaZQCHguU223qAd1221Hv26oXMPtgFT
	 7V6Jwrj4Lv5B7yFsSqBX03g9C58ZjnhCbkCOqtBJzoeo0PKNjwC5sncEH/Fz+leu3bHGa
	 On4gv/14uVYC4EMdpdeghbQxpXfhRDm2+Yeh2XzIadzBhFHPWBuaOoA487Mwfopjrdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=twWBt+tc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.27
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9E4606A31F;
	Tue, 29 Dec 2026 08:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=twWBt+tc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w8iKIKHran81n/edinGdWTEcVhM91BLYCfTypiFq7mWf2tkASQ+lwSCg5nRI5Ntd8knjTXZ7hQPv6xVKChcyuQHXiAZFF0W3DfFa2GKpKJW6+63RIXjQ5xtYQFmQC7xccgSVAH0ZYqC3n9n72FAB2XjW6HPGy29JU48rBujbsV5QfB+RvV8spHslYOTRro2JotiPp6REleuE5QPS8yxj/es1oON5WHc2gatYuijWzcacqYqDRSQE1UQmEpH1zAdc8T+nW8mxaZ27leeddaF9KAH+3tLESQCu44/tEAvbZn+TwUsUrfF1HsO6j5VDHhA4oyiucA345YW6akJpAet9lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NpyvfqSbP3lyOcVwj0F2AlWJleMU73pEyBBAy+ez574=;
 b=BqK2DKoi8QN5V538k2Jw6LEQI6ZjWjtomMtLW6Q9yKaiord6wxbgCi0SYVjpoTD0ykyFDnlhT4Duc6yfLiwcJAOQ3j9v5KJ92d4IBIsuwxeIxN9f3NDQQ0AOWfPdGVxkGgoKw7TDV/0sY0zjfZElPQaSs+QIXeRbei+kpxhzAXE/p9rBSa0slTQAa4S3jaP9ybETbEVfVjubbfsq2iWLkhPalUOm+sR07n2WN6aCVKkH3ULgI5z+kLwuyOgTbdtNWAIbvoo0xecqwtOKp+cTjN5voUMdNcoSFtiMorgTdMxA56R0yR7T17e/bqIlBXEk+oEJV+dLTZdhHvkZM7tQTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NpyvfqSbP3lyOcVwj0F2AlWJleMU73pEyBBAy+ez574=;
 b=twWBt+tcnuauoUnhd9ziJt/NSELTcImkTlTomUV3h43hxjE3j2qvhfI/ZZlEhw4GgW5ycw1Pq39ToSi5PYbl+H6T8q5NZm0uMaYvy2+6uuCD4uOnS3HNNHs4MTtuPPT/9B7Lh0ZN6cqhgKJJOOh/i1QmSLjG/zj43RKL2bKWyDdqQERTf/pjrbSuZrFkQLSk7R2627fpZmzNZlmumiR6CeF6MGtXroXgC8NCOT89Y5YRY8Cfv+qsg2v+azBjqof3UITPKG72i9FkykctP7OZ+7DhZ9qJmD5d2EZclzhXtqFoSus+dBdPr+AUB3JKMeEtcZGJlRhy0w8oeUAVzLfdLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by BL1PR12MB5852.namprd12.prod.outlook.com
 (2603:10b6:208:397::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 08:06:50 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 08:06:49 +0000
Message-ID: <150cadbf-a9c4-4639-9a67-6dd62c6cc87e@nvidia.com>
Date: Tue, 29 Dec 2026 16:06:40 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 2/2] net/mlx5e: IPsec, fix oops on xmit with the SA
 of another device
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Boris Pismenny <borisp@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, Jarod Wilson <jarod@redhat.com>,
 Jay Vosburgh <jv@jvosburgh.net>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261228143421.2496980-1-acassen@corp.free.fr>
 <20261228143421.2496980-3-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261228143421.2496980-3-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0034.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::19) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|BL1PR12MB5852:EE_
X-MS-Office365-Filtering-Correlation-Id: 203eb730-fd02-4a88-7bbd-08df6582b0ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|23010399003|261223233116899003|1800799024|376014|4143699003|56012099006|11063799006|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|18002099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	EpPx9qhzZ8NrH9v3gMHHPSg4WYjPCVbuBIDeZrnpeTjBYzn+XQM9g0ZSsrbnwQECZhqtsRdLUfBhDGmGEKd4gXfNFBi96LMm7FG0VxbbpR3Ju68ZP2G2cq/1yu/IJrTUaeX3q8QDar4AK69yxK6LUZubXVxh2cXItu1fnZoo1d8fV0YZMPxfP6P+x1poVQca/av9NtnJYdWEaHFADgReXl1nDJFz+bj4btVguvI9799pPPs0irVuDzqPZKRHUOQM3B2zBIzMGy1n83E7275tIHi2IMNZ340nGkf4Nv8zmVa9UTXcbCXppgAWogV7eyBmnCyaXuF0fW0jjT+x9uOxjuf+TakUB1L8FfinO/ftlvrM/0j6iunNnigaCf0igjuTojNugnpDib91QMEFg3Zn6Fty+RuL7plG7eYyAe3HmM/4Hp1nkWJrhm5sJ90ehXBrAcX1YNsmUOhjvAmvMVdRA1ShMKwsBZZu79oHDDvPf+J4JMpCTEgmEWAwl3iK42l5YZKJ5kZ8WPx1Kc8CnJM7Va8HsY3tOgmK0HTZdyRJEyGhGFRx1mZnE6SUx2q+FK4IqJKO5EdxeS2gNvUow5u6VRSni865VnPw0lFVxzNenwZoCPrnKKDBYC1DebIjaE8W7hsnzxlIXxbwCvI4HwASwUSo7hE326OVF56gEcfmpcYAnCxUgClvTMXeUGFmwd6O3aAhJfCan/NN6YhemJCmEihIXDG/jGpfdNTv9iOTBsI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(261223233116899003)(1800799024)(376014)(4143699003)(56012099006)(11063799006)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(18002099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bDVYUFFaLzNWaWRCTDgzeFUySWkyTVFnQWdXYzlBRFhSSk1TbVlrdVRCOVg5?=
 =?utf-8?B?UUdSbzRXY2RBZ1U1cDRnY3NaYXRBbHFSeWJQK3NDaVh4R1lET0ZacGNFcXlz?=
 =?utf-8?B?SzJ6dDQvWFFhMHlrWFNJd2dFMjBWTk83OEtPRG15ZFhnVXFKU2pmb2NsK1NO?=
 =?utf-8?B?UGNCbWgxallBWGxINDZVanZJaXkwemZMVnd4Uk14YkhpU1dWZUg0b1hpWXRP?=
 =?utf-8?B?MnN1VDZBd0h2L2F2TGIwL2lFV0VrZjRJK3dDVW5aNk41b2IvLzBHUTdWK3BW?=
 =?utf-8?B?dFNrbFZkemN1Nk9KL1ZtVW01SjJzUytpU3gyWVBpZGRyd3Yrb1k4Qnc3a3RX?=
 =?utf-8?B?bm9CY1dYMDlHaDdEMU1SQU5qOG5LR1JrOWJTV0h1aVp0WGZ0dzFMekxWZXVK?=
 =?utf-8?B?SjE3dnVPSnNrMEtWUEd0VFk5bTRWWkNwVkhlTjlHS2pVMzlYVzlnc2toMmZ3?=
 =?utf-8?B?ZFRWYko0aE9wUDA5UzVrQ2RDemFwZXNLRVNWZ1hRd0djbTJpekYxQmM0aVVy?=
 =?utf-8?B?Tlh5UnpPa1BiZjQ1Qi9hbmthUDhCVjNIZThJcVBRS05CM0lxbkR1L2Y2cG51?=
 =?utf-8?B?RDUrcUpnNSs3b3hTdEZidmVZRmpaUkx4WFdvTW1VcENWTnJ6N2o5UndsTWVv?=
 =?utf-8?B?clYrN0xLbndIR25DWU5GQlVwa2Y1dWlIaVdzaVdoVldXV0pQa21VZ3NybTJs?=
 =?utf-8?B?M0ttelIzSEJFcnovbk5kUDRidDRmekNJMEtHUGdEV1YzVzJIaThFc2xyb1gx?=
 =?utf-8?B?bGJrQVdMa0h5VENNM0J2WTB2KzBtcEI2NzdwOGxrVWJPU2hSV082S0xhNUdp?=
 =?utf-8?B?TzJPNmdMV2NpQjlMY3pacS9lUkhUNm8ybXJOaDQ5UmVmMTM5azVMN1ROOWkv?=
 =?utf-8?B?T1NBcGd4OFRITk4xUU1HT25McDhvYStiWTU0Vm9PYmpqME1VbURTQUVjbFh3?=
 =?utf-8?B?NUsyRWdNMjNJR1J1SDNzdlhxK1pEd2R2TlBDeXp1U29iNThRL2NSRk1mSm9F?=
 =?utf-8?B?TE5Cc3lxNU1WcmR5Yk9mTkpreUd3bUJ2Ti8yZ0RFRFE1MVRjWS9QZmpqOXd0?=
 =?utf-8?B?ZGYxcXJaNXNQYkUrckFCS3FRclF1WUdOR2RiUWxTdWFTdWo1cTIrRXg2TjJY?=
 =?utf-8?B?QldHOE1TSHNMYkIxUC9mcndKcHc5SXhYeGlBQ25NN0ZNdytsL2grUjFXbkdP?=
 =?utf-8?B?bEgvKy9ZNlFBcXlGSEVXYklralNjNDRVNHFkMnVkOVp0bm5kdkkrUXE4RVZz?=
 =?utf-8?B?UkxMbmdpS1Y0b1ArVk9jNTdSMXZPK1RXU2ttd0N2YjBnVmtTTnAvMTRkRElt?=
 =?utf-8?B?UHZjeWVDQTJvOWloQy9jTHBhdkJhNmZ2RXpoaU1UZUxSblNiQThybVhubTY1?=
 =?utf-8?B?dWh4UWRrTU1TODhRWGkxU3ozSTVDbWxjSE1la00vOU5UV2x2WUgvbXVDY1d1?=
 =?utf-8?B?eVd2NTJTbUJSSXc1RHE5czluUFhGSHRsTVQ2YUl1V3JTT3AwUS9VK25LK0lx?=
 =?utf-8?B?UTFIMG5uUzNSOWVrMDVGZHRHR0FNaGQxazB3QTFMZm02bzg5VDJnVkJGRWQ2?=
 =?utf-8?B?MTlMMnhYd2NCcFBSMG5MYjlJSDlGZFU2R3Z2aklZTG1WSmxrbjB4VlZJTnpJ?=
 =?utf-8?B?YitLVlhHQmQxQnBVVFVmZDJoSFd4cmd1Q0luaWRCaEhjVlJvVTNCNWZsck1u?=
 =?utf-8?B?anJwZm1OVUpkanpxNmR0cnF0WGFHN1EzaEcyTlNINVpnRFlFUERiQVVHRjkr?=
 =?utf-8?B?UHRCTExLQlM2alA5aU5Hc09EL2pSU0o4YUFOZTJFM1FaMkxObnliZjVVbW1E?=
 =?utf-8?B?SGFJQmptTW5Kb3R6SjJweXFBYjd2cndmTndkUGUwTm1UUGZxZVBteTJkV2Uy?=
 =?utf-8?B?bUlkUFBvY0xxWjY0a3c1RmtZb0ovSnk1MHlvbEJGZ1c2R1dobTVGVzFzZXFs?=
 =?utf-8?B?Nmt0THg2d0dzam5oR2lMWVRkdDdsNmtVR3hSZW8rOUh1KzNwc3NvemlERzlw?=
 =?utf-8?B?Q2tOZ1pvVU9lT1IxT01XS3FUdnJJODA3SnovL0Z5VHBCbDhzQXlRNXNTbzQv?=
 =?utf-8?B?N0xRcEVlYjdEc3R0VnNiRFFhWU5LRmhlREJlZnNzbDBaZWdXYys0ZHltcFpm?=
 =?utf-8?B?dnB5ZFYzRmZkQnRIcGVhN29uVjdLVC94cjIrZmw2akhRRDRtWFVpcDNXWUNO?=
 =?utf-8?B?QVQwTUlrRHRsWkZldjdXM3lzNzQrVDFqREx1Q2UwblpwZkdkU0JxMTJEa2hY?=
 =?utf-8?B?UHVML0UyQmVpMi9MZFNOcDU1SlM3bWZJNjg2a0IyT25RamY0WEU1WnFhcHdE?=
 =?utf-8?B?bjl5RS9wRjFmYTRHOTVrOVVBQWJ6MlhJR2g3aDNDU3BIRmphOW5Ddz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 203eb730-fd02-4a88-7bbd-08df6582b0ac
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 08:06:49.5132
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tpzqauXmK9LxKs2MEDmTXmLDEx95W10FGoggYLNtByryqMqTPRuyo7hwF881KuWv7ONw6wsukJFSsh+KeMcBCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5852



On 12/28/2026 10:34 PM, Alexandre Cassen wrote:
> TX data-path casts the handle of the SA in the secpath to an mlx5
> SA entry and calls its set_iv_op. xfrm sets XFRM_XMIT on a packet at
> the bonding device of an offloaded SA. validate_xmit_xfrm() returns a
> packet with this flag as it is, on any device. A TC egress filter of
> the active slave can then redirect the packet to an mlx5 netdev.
> A bonding failover also frees the mlx5 SA entry while the old slave
> can still have packets of this SA in its queue.
> 
> For a TX crypto offload SA, set_iv_op only depends on the ESN flag.
> Test this flag on TX and remove set_iv_op. The device has no SA for
> the redirected packet and sends it without encryption (focus here is
> to fix the oops, the drop is proposed in validate_xmit_xfrm() [2]).

I think we should get the XFRM fix in first. Otherwise, applying
or backporting this patch alone could turn the oops into a silent
plaintext leak.

But with the proposed XFRM fix, do we still need this patch?

Thanks!
Jianbo
