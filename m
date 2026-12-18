Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797577296;
	b=DgD9O1n591PBlcsaeq/pvY0+TAMSgBPE21ln9+oua36JTi+0CAlSHqXFUzJTDppqcipl
	 LGYUH9ckUyCM4YbpgdmF6qkgmsCEHvdu7TmoMlaIRPKn1lMu0CfivC30ZIbagweeC7K+M
	 LrXoyxYxmwMWrnyjhF7QGQ+JxuFn8yRLb4UNkvL9QnqjFk16Orjn9CXTAgTn5RAWeFqt3
	 YVZwtx/OB0zt0WQUxb4uaJPdVAD5G86B7Yb/GxSkx4aK5I5JqwybHkITqvmB+r6v1uvlK
	 cPYRn70kIEE1LLmSf/ENyGYLf2zycidIBWkBIQERdpUwbJ7Q/JfLWI44yfhrbyr+hdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577296;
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
	bh=Lr0KTjSsrR401R7boFUSscYhDMyEO1HPpEg5BZzNERo=;
	b=W2uoZzwPpx2RLGfsOTLcOwDuY/8K24BQs4o2/u9UeNztHyqjb9W0XpiROY/GCzy99BR+
	 UwDbfHMuGjPUTFK0O/gjbT37SgiWNT+SDVP4larTdNs7MP3DtlC1aor0H8v/3MK5ZSHtH
	 eO2iyILioWD90Ogefbx4sD7TdH2AuI2UxswuoLWOazbLs86/QXl9IdvgjWUSELYBuz0pz
	 72uKPLUxHVnSejH31AAW/N7M3spmlLGW97IGHmtT6F8CCAI5PTZnex5RcX1P3IM/by56v
	 XWuk6RSErrb1dytlVvxI36OopPaxyUe3vweji/Ju052Ymit1E6Tma9wY3RebYo+NbPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VtoAe9zt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.20
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012020.outbound.protection.outlook.com [40.107.209.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28619606A32D;
	Fri, 18 Dec 2026 07:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28619606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VtoAe9zt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KM16H5QRkpv2Qawq+RmD5nZcN9XYq89GWsVPJwouWdc6236xTTl0Pk1FCZv7sTF5Hn0quAhAvLLEeF+RdctxxEnqT8SyM/l+9KX75GPP0NJ2BNpuXQRdNQQFQ+vHEJTps3gQ40TwvvAtG4hgBykBv+gNhvoqGS84X5Fz3AyXgf3+VBujvBm2hSbmuXtoctEjjKGbSZ7sQESil9gYGH8LoKBoiLW6g6oSaBIFLz9RiljgVzQNW4NBqyFYjIvJP1FMFTjZZzDLeTsHNuzPnwubGcYLHSDu7dKfA0vXWMwORZDUlmUzrCorhE+B7chLhyiFVqpNmr+/1ElF3x+Zotiwnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lr0KTjSsrR401R7boFUSscYhDMyEO1HPpEg5BZzNERo=;
 b=qLyxwaDzJ67u4TyrVn1JdRF0WHbzhXbYFJUANuLpmtlG5EV9cXLnjmEDlHFr2yE6+jrVUNV0uxdvK6RCbcFRswKUO0uZbx4jWqbz/8MYhELhHlSBHOd/g72DMIiIyNPnl8thpwDMIs1Hg/HMrNoG8n3B40gDbosZbGYeypammpI9RX9gFlD6XlvxiXKqi4Q5U8jg7VviNOkI4cbm4sxVMv49jEsxpEX+5CgQ3DU1czoYfsy0Q11RMkVhg3CNMPQis5v0ZEv1MKzYwIJjmdBoFz5WJwx6jCk0OSaY4omEu7IRTvFnJBvLRKInoK0/BFNVymPvze17j7jJX4zFy6Mf0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lr0KTjSsrR401R7boFUSscYhDMyEO1HPpEg5BZzNERo=;
 b=VtoAe9zt+tI6PESOAXEnx15GBkRMsOiNBAfN5wo7j+WbZfhzjfrw+uur014h2ZTgqHAGJyqCd+uVhbue+sXinfDG2oBEiuG98XMj3S0WP7fNVyg78wcpRgIiAYKgQI0dJV7qOsk7csDpaSRhxOeE62gpM2NuI1N0mmYkX3KfUtlWXBq+jSMObBlV8be4zUsL/XpjGK4efYYMYEOAuexzBBFc71VQ+bWv9ftjPLcN/EN3sUmcPx0u8ZqV9gY94hVwnTdGWbN3Dqe3CwhE/RoWM1x0A9AVHZgPGJVdVR8QwHcdDf8tpisjYvqO9C4UIdWDxS8ebBjra6KlfXzkf43Udw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by LY0PR12MB016253.namprd12.prod.outlook.com
 (2603:10b6:404:222::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 07:01:33 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 07:01:32 +0000
Message-ID: <141e1692-080a-4ce7-819c-7900ecfa0da7@nvidia.com>
Date: Fri, 18 Dec 2026 15:01:25 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Boris Pismenny <borisp@nvidia.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261217212006.1833772-1-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261217212006.1833772-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0047.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::16) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|LY0PR12MB016253:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d4f51ba-dffb-4e27-1a14-08df5cd4bf61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|7416014|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261021135927099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|56012099006|11063799006|3023799007|41080700001|15866825006;
X-Microsoft-Antispam-Message-Info:
	2VL1VMd9IrmEgZTdqVImdT8TSEdVlJ75h4wBctHJsAGoAQCSN9t3a/Q8PGW/w2FxqJk0743j5GbzSMClCmhIOc3D3J5uQ2Tbvris92PL4t3jKlUcO5o1hIowue/dLlM1bt26ZGPrhrpzlRVeubWq3loz67hr8gm3xsZncXr7kBmKpzbm4Gr9nhSxoF4drhdghDudZuB8WAFIJCwWIqFRa4fMkMGcDmR2dQZjVOjpaw5WTW2pyPz8eKmfJBWMF139peBcFKu9XpujXQLubTJ8BtetrN/IVK+o8mHQicaxL5d66KSWYcCEcN+JaOkQpdA7q55/9rBARYi+A/GitHif4X+G5Ig+MMgkdH0/3QYR/9YV+ud4120e87keoH933BAC48RWEfTk/DCjFVe7wv/SrCWfinVf7oe2zdF/X7xBCzOyhcOccKOP13yGKiJaHsqL/l/Hiclky4tMvlPfZOrEFc0CBMrmCbcDLsx5rHLGFGy1ttsD1XGeTSXbUbCacdj9ykhwVi2QuV6BUEAVG9zUu1OFtCEO4wakQtZFFrWjBBICUa7+6BORk4865rz+pEz8pAK1Vc775mfUodbpuYEg4P4I3INMU37I9iaS8b/1IGz1IEQcYweHljRbl5jT3IaYMB456xcf4g4hvvCu0TfmH6CkNkbNmURdUY0Pm+RsMPjgCVe83BaBcMWS3SRbQl5KQKBuF7SQo8X9e2eHxapZ9CDoq7WqK3maix7/tSmizK7zFQeJ/Gfmstg6zPkFK7PQ
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(7416014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(56012099006)(11063799006)(3023799007)(41080700001)(15866825006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bFh6ZndpbEZmZzJYWU4wOTNtK2lWcjJ5MkpzM0Z6VDJmRVh5eHZLK3NzaTl5?=
 =?utf-8?B?MnZsRUZrUW1HVnhyUzJWcDZCWGVpQVQ2NVF2TGltaU8reUNyVGw3NlQrUzNp?=
 =?utf-8?B?MktxQTF6VWxLVVRJaGhYaWRHTVp6VXZqK251TkhmRDdsZHdoc0xkVzQ2UFBN?=
 =?utf-8?B?cXZLQ21VaDM1NU45V25VZyt4SEYxdTJIeEE2Ry9lRndraWtjMmdUNThNYVBG?=
 =?utf-8?B?dDZ5c0U2YXFwdllBbStPVWZ6WnhId1VhdGxpWWZycmRHKzBzODBaYWE1WnNo?=
 =?utf-8?B?bE51VUN4V1pQNUNoaGV3WDhQc0JueGhtSHZOSE0yODM2R1hqNjdDSzRtekVF?=
 =?utf-8?B?UzQ3WU9GVEpSQU5kbWZZMmZHdzd0QnEzWjVnLzRwSy9CU0pnU1JDZW9uK3kz?=
 =?utf-8?B?VmNjcVdNQWxlbzg1WjZMTEVPZVNDWTMzSy9GL3h4c1JHVlpicWJ1VS93Wk1s?=
 =?utf-8?B?V0dyVUdsMGN1TWpQQkk2UGQ5QjdrcmNRSFRpbXBhdDhCWXJjUE8zNHlZOXlr?=
 =?utf-8?B?U3hBNGRCSzZOWDNIN2xyR0xzaTZ4amoweVoybVBEa1ZLaHlSKzVYUDIydk90?=
 =?utf-8?B?SFpJSUlZMXpVMEV1UWJPelI4a0dTSEx4ekhpMHZVOTFVL2dNMFlTZnJJR2Ix?=
 =?utf-8?B?OVFWcnRuT0NDSHNRb1ZpWXVrV0JlYUZaR1RpY0FtNUQ3VzZ5Q3JHRjRNZU5L?=
 =?utf-8?B?SWhoY0NHdllWZDVrSEZSQUc3dnNwcHdGRllhNWJRUnJDN0toMk90dkdibXl4?=
 =?utf-8?B?Qmtuamxtcy9IT3ZybFBoQ01EVUptSmJYM3RWRjJEZkNMSFV5WnVOT0Q2QjNh?=
 =?utf-8?B?RGI1ZzJBSVI3azZlSGV0SXBhMVhOVFhGMC9SSXFhT2Z0bjlhYlJUNlZTM0No?=
 =?utf-8?B?S1paRnZxb1JOSFFERy8yZ1VVUjQ2Q1FrZCt4Uk1mVVFtc2I3cEtkSXg4Z2Vw?=
 =?utf-8?B?VGRIcXJUam1NanYyM3VoRUNzVTUwVmQ4YzZuOVRuaDg2Y1hTUUlxbjBVRUFi?=
 =?utf-8?B?cW0raDNsSHFaQUlYRWM4UXNWcTR4aVJETTlST3B4cHQ0NmhOSjg4cVRIT3JW?=
 =?utf-8?B?bmJDRFl6aGl2ejBVNUIvcUtlUGU5K3lpUkZZU3NhL3BSTXZFUGJ1OEV3L1JF?=
 =?utf-8?B?Y3hPNy92TkRaYzRZQUVBeFlha0JycHhBa011V0lKUUlrTzVHWndBWllmWk9v?=
 =?utf-8?B?QkJVcE5ibndIR2gvQTZUKzdiTTFQbEo0MitSeElobElLT3V2bnh6TU5PcCti?=
 =?utf-8?B?aUpsaXRjTGUzVnhJTVU5amxybnFIcHNpcjVPUndBNXloUXFnRm4wN1BOL242?=
 =?utf-8?B?eVRNZUE1VjlCNWNtWmhtRTJ1K3JTS1p3TzJyQVoyNWFZVlNMc1FPWElkSkxC?=
 =?utf-8?B?blZLR2NPUDJPK1gwejVLTFljdzdSODc1L0VvYkNHeVNCY2FSczBYL0MweVZP?=
 =?utf-8?B?c2Z6bm9qTTFpcXQ3M3ZvRi9nOHlxUUNOQkpGSlRrbDFqeFR4WGZxdENQVEhK?=
 =?utf-8?B?blRPQkovS3JOTVBXR21VVVNoYlU1cE1iU05TK0tYa2gyNkY4T2NHVzlBdlZp?=
 =?utf-8?B?WlRkK0pSdU9KdUNhSk41SUFocXF2OUozcW1TeVc2YWwzdktsLzJNTU95cHRI?=
 =?utf-8?B?ZllhWjZBeW1LbXhuQXhMWTBsVThXbEpKRGRUa1lmaHUvRU9BZ1U5b3hzOGlp?=
 =?utf-8?B?b01UOFN5aGVUOG9CdnN6L21FZXBZSHUyOTdzM0dRUlFpREs4ZUdISi9PdzVP?=
 =?utf-8?B?WHQvMHFSSnhxVFJhQ1lzOEt3VmlBTHFySFFBUlpTUXREQmJMNkNHRExTMWN4?=
 =?utf-8?B?Q29PeUJWS0NmMmFnTkN1NEFYYXJjUXNsSmdiTGMzS2gzSzVqSngwK3ZrWE1r?=
 =?utf-8?B?MFBCVzF6WFMySmVMaTdzc2NPQ21hdkZ3bnFlM2V3Y2ovc1RFQkVIRG9YVVBR?=
 =?utf-8?B?QVcvcFN5LzJuQW1QZDhuMlpnMFFVV1pKWDM3ZmNoN0l1WmpIMUZ2Y1dEay9p?=
 =?utf-8?B?MTJIenp0WUhwTlQ3MGh0ZVJrbXp1djFVK0ZVN3dkbXo2RE9iSDZRNUFoTmF4?=
 =?utf-8?B?c1ZINUJKOERuNTdhT0lKRVcyK042dEtsLzczZXQ5NTdITU1PZE9zS0NzZU5z?=
 =?utf-8?B?M2RkUGxJcHFZNll2K25xMWErektkc1Q3OTFqMXpSUlUzOU0yWi83Y1liL1Bk?=
 =?utf-8?B?SkhINkVhUHM2MUxCNjkzQlJubDhpeGVHUk5YeEtNdXhMTXlGQmJ2ckJLamxz?=
 =?utf-8?B?dDE2VUNyZnFlc3BicHhndWVGenBIRUN5WkxWbzFUZ2xJWFVkVjI1Q0tJRkE2?=
 =?utf-8?B?RndNams4dGNsclZKc2RoS042WkZyT0orKzc0QzR5K1M4a1U4TEU0Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d4f51ba-dffb-4e27-1a14-08df5cd4bf61
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:01:32.7048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7eyekvCM38Q5t4b3EGlOZa0TXD4x+v/0GdIl2YHDLTBW43pqs6/xdfFE/iueYF8L6prRBxJOhzyHM0WDjKvcNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB016253



On 12/18/2026 5:20 AM, Alexandre Cassen wrote:
> found while running non-regression tests for TC offload with IPsec
> packet offload. A TC ingress filter that redirects an IPsec decrypted
> packet in software passes it to xmit with the secpath of its RX SA.
> The TX data-path takes any secpath for a crypto offload request. It
> calls sa_entry->set_iv_op, which only a TX crypto offload SA has.
> 
> xfrm sets XFRM_XMIT on each packet that the device must encrypt. Handle
> only these packets as crypto offload on TX. The driver then sends the
> redirected packet without IPsec offload.
> 
> Reproduce with a 2 nodes setup:
> [node1]
>    ip xfrm state add src 192.0.2.2 dst 192.0.2.1 proto esp spi 0x1002 \
>        reqid 2 mode tunnel aead 'rfc4106(gcm(aes))' \
>        0x000102030405060708090a0b0c0d0e0f10111213 128 \
>        offload packet dev p0 dir in
>    ip xfrm policy add src 203.0.113.0/24 dst 198.51.100.0/24 dir in \
>        tmpl src 192.0.2.2 dst 192.0.2.1 proto esp reqid 2 mode tunnel \
>        offload packet dev p0
>    tc qdisc add dev p0 ingress
>    tc filter add dev p0 ingress protocol ip flower skip_hw \
>        dst_ip 198.51.100.50 action mirred egress redirect dev p1
> 
> [node2]
>    ip xfrm state add src 192.0.2.2 dst 192.0.2.1 proto esp spi 0x1002 \
>        reqid 2 mode tunnel aead 'rfc4106(gcm(aes))' \
>        0x000102030405060708090a0b0c0d0e0f10111213 128
>    ip xfrm policy add src 203.0.113.0/24 dst 198.51.100.0/24 dir out \
>        tmpl src 192.0.2.2 dst 192.0.2.1 proto esp reqid 2 mode tunnel
>    ping -c1 -I 203.0.113.1 198.51.100.50
> 
> On node1, following kernel panic is observed (same result with crypto
> offload with GRO off):
>    BUG: kernel NULL pointer dereference, address: 0000000000000000
>    #PF: supervisor instruction fetch in kernel mode
>    #PF: error_code(0x0010) - not-present page
>    PGD 0
>    Oops: Oops: 0010 [#1] SMP
>    CPU: 9 UID: 0 PID: 0 Comm: swapper/9 Tainted: G        W           7.4.0-rc6+ #1 PREEMPT(full)
>    Tainted: [W]=WARN
>    Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
>    RIP: 0010:0x0
>    Code: Unable to access opcode bytes at 0xffffffffffffffd6.
>    RSP: 0018:ff50426100348460 EFLAGS: 00010206
>    RAX: ff3950b6c9aacc00 RBX: ff3950b6c28c1300 RCX: 00000000ffff74c0
>    RDX: ff3950b71522a038 RSI: ff3950b6c7b8a300 RDI: ff3950b6c28c1300
>    RBP: ff504261003484b0 R08: ff3950b71449d04e R09: 0000000000000010
>    R10: 0000000000000000 R11: ff3950b6c53e7e28 R12: ff3950b6c7b8a300
>    R13: ff50426100348500 R14: ff3950b71522a038 R15: ff3950b6e7288000
>    FS:  0000000000000000(0000) GS:ff3950be618a4000(0000) knlGS:0000000000000000
>    CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
>    CR2: ffffffffffffffd6 CR3: 00000002e723b005 CR4: 0000000000771ef0
>    PKRU: 55555554
>    Call Trace:
>     <IRQ>
>     mlx5e_ipsec_handle_tx_skb+0xe9/0x2e0 [mlx5_core]
>     mlx5e_xmit+0x6d0/0xd80 [mlx5_core]
>     ? mlx5e_tx_skb_update_ts_flags+0x2b/0x60 [mlx5_core]
>     ? validate_xmit_skb+0x284/0x680
>     ? netdev_pick_tx+0x101/0x2e0
>     dev_hard_start_xmit+0x5e/0x1c0
>     sch_direct_xmit+0x157/0x400
>     __dev_queue_xmit+0xf7f/0x1100
>     ? fl_mask_lookup+0x8b/0x1d0
>     ? fib_table_lookup+0x283/0x720
>     dev_queue_xmit+0xb/0x10
>     tcf_dev_queue_xmit+0xd/0x20
>     tcf_mirred_to_dev+0x29b/0x540
>     tcf_mirred_act+0x150/0x740
>     ? __xfrm4_dst_lookup+0x73/0xb0
>     tcf_action_exec+0x7f/0x160
>     fl_classify+0x1e8/0x1f0
>     ? rcu_do_enqueue+0xbe/0x760
>     ? kfree_skbmem+0x69/0x80
>     ? kmem_cache_free+0x2fe/0x3a0
>     ? skb_free_head+0x4d/0x80
>     ? kfree_skbmem+0x69/0x80
>     ? sk_skb_reason_drop+0x59/0x130
>     ? xfrm_output+0x537/0x5a0
>     ? nf_hook_slow+0x40/0xe0
>     ? xfrm4_output+0x52/0x110
>     ? xfrm4_rcv_encap_finish+0x44/0x70
>     tcf_classify+0x161/0x440
>     tc_run+0x95/0xf0
> 
> Fixes: cb01008390bb ("net/mlx5: IPSec, Add support for ESN")
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
>   .../net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h   | 5 +++--
>   .../net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h | 8 ++++++++
>   2 files changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> index 554c225f7376..9a439515271c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> @@ -133,7 +133,8 @@ static inline bool mlx5e_accel_tx_begin(struct net_device *dev,
>   #endif
>   
>   #ifdef CONFIG_MLX5_EN_IPSEC
> -	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) && xfrm_offload(skb)) {
> +	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) &&
> +	    mlx5e_ipsec_skb_is_offload(skb)) {
>   		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, skb, &state->ipsec)))
>   			return false;
>   	}
> @@ -182,7 +183,7 @@ static inline void mlx5e_accel_tx_eseg(struct mlx5e_priv *priv,
>   #endif
>   
>   #ifdef CONFIG_MLX5_EN_IPSEC
> -	if (xfrm_offload(skb))
> +	if (mlx5e_ipsec_skb_is_offload(skb))
>   		mlx5e_ipsec_tx_build_eseg(priv, skb, eseg);
>   #endif
>   
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> index 45b0d19e735c..12059e914092 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
> @@ -82,6 +82,14 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_wqe_eth_seg *eseg)
>   	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
>   }
>   
> +/* An IPsec decrypted packet can reach xmit with the secpath of its RX SA */
> +static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
> +{
> +	struct xfrm_offload *xo = xfrm_offload(skb);
> +
> +	return xo && (xo->flags & XFRM_XMIT);
> +}
> +
>   void mlx5e_ipsec_tx_build_eseg(struct mlx5e_priv *priv, struct sk_buff *skb,
>   			       struct mlx5_wqe_eth_seg *eseg);
>   

The fix looks good to me. I also tested both offload modes on 
ConnectX-7, and TC redirect works as expected.

If you want to respin the patch, please mention that with crypto offload 
and GRO disabled, the filter needs to match the outer ESP packet

Reviewed-by: Jianbo Liu <jianbol@nvidia.com>

Thanks,
Jianbo

