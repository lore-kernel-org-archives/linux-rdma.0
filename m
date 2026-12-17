Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516957;
	b=lXaop8fZmpGha1DiSu+e8RHtHvcTAmANODHikLR1ecMfk63NEIGqYkmWc9QfoC8xkois
	 Jnq14/3idLyFASRBf2svGi6l4L8GRsSTtkS9m36HNTz00Q+YCk1bC5bq8pxB2b7bedS8Y
	 vPAlhoudWKtke9HrO6D9xh2EKBUwh1S7w3vDKcXaFXGCOZRcA5gsBHm4ErwdJ5CLQ/A94
	 m1XtBbrPh4f4/3cmsRURVymobBfpY0Ty6UMGfM7hgX6tG9nmGys+mb56M6uMBUITPUbYy
	 RR++b0n80hi+JO/eiy7GFlRpoCJwWxJLHyfZGWoe4pyVANdDZXASgTHTkiIKJoaoFFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516957;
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
	bh=hyA0mJIiULHAV/TGhu+Nc59EvNM921pzSwT8gIu0W/0=;
	b=Unk9AnpwM8zdEvMNFSkVnWv8sRSx13EE94lUA6GR21t37pzRwaqluCXqCWhitaJj3ACr
	 DUIH0SCMpsuVoHdrjWevq8oYo6J7KflOLfLvsJUw7J90Qr4t0TbMEZUF/Ml35L9jDsTNU
	 hJuMS/Hxx8QC45yDymDDXj4Ezh41uPv07eqqZCo1osPMXAo2xNIWir2yICbhpkyYfRADH
	 GqwBwSXRyNHg0WqREfHbNYYx+hwf2I5BdAGoiDzSMPD+lz0yY5o2s25KyAB0+MuGPfdbU
	 kxJw+woWHR5bLtbs6lbPCRsDej91QyjwDHUUWMwDyrTwiNFdh3RceNnLI2eCEe7y0Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uzqf3hgr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.27
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013027.outbound.protection.outlook.com [40.93.201.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF621606A336;
	Thu, 17 Dec 2026 14:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF621606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uzqf3hgr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DzwxemqijFL3DJ2cXseRnJG3J7S/BWOg99fFPf8+hv2Q5BIMCeiBRMNmu1bo+Hm0szTW+Sk+6w731tclbp7xwuSKK1P0QH8qsARtQlgsjfj/JoKt2j/DkvMCLQ2bDSpii3KUIrSl0HJL0wemFBa1aUU1wwhms01SKmMviCBvKXHHok05gr3b3KahLMwtar9yOoPQwexFJevRw/iXwqfCZJUs1rUmGQPqO478LhgbbeNaSdhKH50gbr8f+nUMT1Xt0SocLeKKeTDWDGul55t4ETB3/yWL09bA/HVs7lbzNk7AF63wEPpuEot6C7j/dPj708AVximsECTeOeYbHOlLvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hyA0mJIiULHAV/TGhu+Nc59EvNM921pzSwT8gIu0W/0=;
 b=FsBWNPgyNBEJqMfnuFEOLi8inrxPrD0SMOyiSY4hX1tPh6+AUAHsd9RKKNT/LQDSGSPzDeSCIzjUZ6TnGmvIQehmZU6MOoFpfByP7bsaQq4hL7zbiY5G4mJlmJDrpXEptoA49uJDnXbjlhvMsGXeFfBh4zOnHJ4JUXZ+S8MMtUClBIgbYOP+SAho1NGMxImPxCZaok/BJm8uiM5ymkPmVfXLeX3h97xGfsyZ7fEYuscshPQWfcTbij5Y5C05pq+zIZ5AKwAliJ+tIZstfwISoyrW4/ladWU8R5Dwy+VntEJwOPPzlj+2hbjgCpGDOsGUUZ0LOLIv2JSMfmzXLLzqeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hyA0mJIiULHAV/TGhu+Nc59EvNM921pzSwT8gIu0W/0=;
 b=Uzqf3hgrZuTwXAfzwZP7FmoFzOhMQ774kllF4JHx0xEhoz10Rpfg0Raq2Bf8dtKu0tW3dxgBOdFEoCQLK20biA0zNKYOp3FXE/Y4wfaSJOS19+aUdUiq7knDwvY6Idi16EVbZ4Z7AUno/Q1bzktfamOxVbw7QY0oiQjKumSp2JS6Qt/SpQ6J61SqKyuB5zq51ksp/BqAIXWoEdNTeI43XVvWRTeu2Q/MdyaEhlHCcFVmbBjUlnWzVu2+6u5Q2ndo15VHOEhl6Y6EyWJpK6AcLImKDxZS/1bQnr6r63WkUdVu5PQY29OPjGlUDHYmbB1WuNTsRD9/LsWPidpfG9lTXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by SA1PR12MB6823.namprd12.prod.outlook.com
 (2603:10b6:806:25e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 14:15:48 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Thu, 17 Dec 2026
 14:15:48 +0000
Message-ID: <c32cfe75-be81-4af2-95b0-bca8bde71486@nvidia.com>
Date: Thu, 17 Dec 2026 22:15:39 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 0/4] net/mlx5e: TC offload with IPsec packet
 offload in NIC mode
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Cosmin Ratiu <cratiu@nvidia.com>, Boris Pismenny <borisp@nvidia.com>,
 Sabrina Dubroca <sd@queasysnail.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261214195423.1399212-1-acassen@corp.free.fr>
 <2f8b8157-fb99-42fc-b7b0-358ab083008d@nvidia.com>
 <d5bc6a3f-b420-4858-ae7e-3f31c975021b@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <d5bc6a3f-b420-4858-ae7e-3f31c975021b@corp.free.fr>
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|SA1PR12MB6823:EE_
X-MS-Office365-Filtering-Correlation-Id: 60addfd7-b276-4117-d166-08df5c483f64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|4143699003|5023799004|3023799007|22082099003|18002099003|261028144727099003|56012099006|261022105027099003|261021121427099003|261102123227099003|261021135927099003|261022075727099003|261026140227099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	SYuXKydQv2WKiq8ESvDwbF6BG4fTqfMDtiUe+UBHh1utk7+zEH5IvgxGbwXOPAuZXkm2k8jVKwmYC+vrB++paNsJqY3BrPydlrc1g39D0Akt+HjHIjL8S/64Tx2XfYPbZVPgOHqwZO48/WlY2SXklrijEDYYv2JbWAd3h4nm9X7raLUK3IgBguBy2vOLBBCxEkqqRY0c77azaBUAQ0PhC4jbYZarMr8vMYwhQ0xs0iFYGr7mhOLaHJYEscvSirGKfu7mnFO+Xg/J2WYrQhiKgxt7GsbSzguiQ3y4RiV2CfPzeo7qIRewNO3chlUKyrcD/jrPpr1dzMTVanNOb0HLFYSWnF22ObCymbLFGvvAw/E+ar3lxnwpZEEcl8OZbPb8hTfl20Ja9W6siLbi/KFU23oUEFnhBrdJA8hk3VLm5t77eTqR9eC3FcHROO5hx2DigKwnJ3Yl63TNdKo9Jn3HcU9l7Fd4lPOCY5bRwOJw3o/jX3TLvH68JPwoTeJWzfuobwQI4DeiflB+RajHTLy1p748N+VjWTaJEAhXqCgVyX0xPan4lB6pDnXnmbPwC9mYHVAtbP8XGGLwlwuVDIjE53zF2GBnA+zgTpzsOfJejKjWKl3Tws1zvtrbRm57xb/igaG9/b523vzjQ7qSzhA/b8kk/gSYkMa/7cyOB6MUd04s4yZl9R/kU28v/TIdaYyrQSvhqav8pIml0xl1SL3rsOoOXv4kCkOMemH3CUvr0Gc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(5023799004)(3023799007)(22082099003)(18002099003)(261028144727099003)(56012099006)(261022105027099003)(261021121427099003)(261102123227099003)(261021135927099003)(261022075727099003)(261026140227099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c0lHSFhOc242YXNMcEJZSzFBbVd2Yml0ZkxHVkdORTMwREJ1b2Q3cWpqRXJB?=
 =?utf-8?B?Y1BDK3dJcTgrMGtKOFowVHFQTS94K21CMnV4UFJNL1hoK0plVlhyS09TL2tj?=
 =?utf-8?B?U0hXNEJ4TUovK2plcXFuUUpsNGljNHZsaGpXMzd2WXUyQlhMQ1lPV2pCb3Zx?=
 =?utf-8?B?N25hcEp5ZHBQUE1zSVVHdXR0K09tYTYyeDZ3cmtsT1NtVGtpM3RVTW5WTEQx?=
 =?utf-8?B?My9PVXNobDNKeXRRblVKR2hvdUNzQlMwenp5SmQwRTlWRU1kMWY4TEN4NlNr?=
 =?utf-8?B?VEt6UjBPUjVFVWJyeWRaa1dic011UlFYTmFPYVpENlVCQjhhLzRsUDhLSHc2?=
 =?utf-8?B?NVBudU5RMlVuLzJOWVBtZlFCejM2WGFOZE9JdzVpYmlqaURMR1Ayb1NHaXE2?=
 =?utf-8?B?Z05qb0R5QzlNaTNPMDNPQ2lSbWl1S1FUK3Y3QlU4WjBLN296ZUJsQkc3aGpT?=
 =?utf-8?B?bE00RnZYaEdsM2xwZ01QMGhhMUV2b1FFYUkrRFNTdkhGT2wybjRSZ000Znd4?=
 =?utf-8?B?TnNZWU5JWXBpT0FqRnhzdEc5bmsrQVlYTVk0cUhWbU54aTRjSnFSY2JqVWU4?=
 =?utf-8?B?ZkZjR2tuREl4d3ZqRitjdnFTYm1CangvbURjU2YwbFlwUDRrbDB1UE5JdmpP?=
 =?utf-8?B?c01hNWFiakcyV1ZwZ21ZbklUbVR5Y2ZNNEMvYU5xZ0V5WUMwcWhFOHdIQVNF?=
 =?utf-8?B?NkJyUlFYZmtyUVVCWmhkQjRwWUpvZDhOa09XeEVIZDlaVVJSVUdUQnFpSk5z?=
 =?utf-8?B?L2JnQ0dmU1VXTmlTdTdQUnRHaDg5YXZYSForWC82OHVXUDhabWlMRFQ3bWdh?=
 =?utf-8?B?VVBhbHRJbTJGZnBac1lvMlFIZkJneUZmYWYvTStNbGhFK0JqdkgwemNWZ0Vp?=
 =?utf-8?B?eEZVRm5NaGh3bWJXQUpFMUlOYXJmUWw0WkhVWTNueGtlaFo2cy9PNVBRSHJO?=
 =?utf-8?B?VjE5dGhITlZBSm5vdEFUUDEvaHJaeUREL2NNcmhaS1ZFaEtkZXFqTFRVOG41?=
 =?utf-8?B?U1IvTEpmbHZiLzBuQVVlaTh6QTA5dHd1S001dkkweWtIRFROamtXaHNySTRO?=
 =?utf-8?B?VnZhRkJ6bW94d3A4VTE3WGZ2MWFDVzMxZHpidTY2Sk9zVVV2NTdwdTFxNStV?=
 =?utf-8?B?NEw5U29DMDltZklrSS9ZMG9vR1hTT0JicE5WdVM2RmlOZkRmTXZpNFMyVG51?=
 =?utf-8?B?ajQ4MW04bndKR0FPdVVGdmRDWWltUnpsN0tUV25WZm01N2JSY1orclUva2ZZ?=
 =?utf-8?B?MExXcXBQR2V5em91V3FpYzdSejRaZW9oR2p2d0xleFNIQ0c5UFpXNytvT2tz?=
 =?utf-8?B?OWVQMXBBOEhZN2FCZWE4UlA2K0l4NzFwOUEyY04vU0xvZFRDaUIvYWJnN0V2?=
 =?utf-8?B?UXROdzRKbzR5VnVlaTNsaUFTTy9NQXBXNGpkUGRGZFBoWDBjZ0R6M1JzTEhW?=
 =?utf-8?B?Z3Z3VTBja0hsbzRWeG8vRHBTaHNXN3N6eEF6QUx2OUVVYVFFSDYvcUJSSkgy?=
 =?utf-8?B?cHBxMEhaTW85TXdmc1hNN3BLNUQxYzZRVG5GRjdFb1NaMGFCZ2JudEJRak1U?=
 =?utf-8?B?UkZQNXMvRlBtNW5rbXNKRWNKUndXcFpIUWNvRFJkUWVuTDRxamFCK2FLZkpt?=
 =?utf-8?B?NHZRM3o2bVo1aCtYMEY4YjVpQ0w3czRFekxOR0RXdzVRWTBFcXBjZzFaVitl?=
 =?utf-8?B?Mm9takpEekhDZE0zV1owUHhBZGdoZndNenMxUTAwK3RQY3NJYzh5YnRUVVFU?=
 =?utf-8?B?dXl1UzliNVM3SU5pU3VaUkE0MTllbE9PYktjd0pNcWNlcGhmVnZNSjE2dXRx?=
 =?utf-8?B?OVdXM0dlZU1iVkpwMTBNemlsTURUdEY0aU01dS80cVZRcmxoQlYzTExiem1v?=
 =?utf-8?B?YlNDYjl4cnQ5RjByZkhTTmVodU1mbmR1Q01STTRTTTJxQ2pqbGdKVzMwcFAz?=
 =?utf-8?B?RW5BNmxELzdWL3NXRWdodWpZYWR3UnNSRlJFNXY0dlhFMlh3a3pvS21ZR1Vj?=
 =?utf-8?B?Q1NZbUJ1RnBWamsyanFPemtJb0lCTXlwRWtoMTF4azI3YzVPUDhKVWRvVlRn?=
 =?utf-8?B?YnYvQVVoRVdmNi9NU3ZKN0s5dVZIWWNpalh0QlpoTkdGQzZJNzJqYlM4WkF4?=
 =?utf-8?B?ZzRnOFFwNW5LWVk1Ukt3anlkblUwa2ZOVlRpdG55UmhqNmNOM0hNWTFHR3VQ?=
 =?utf-8?B?QXlmYmxENW5CZ3Q2UzcwNlo1akt0ekFUWVRub0NOekg3Qnp4TUtxd2FObTYw?=
 =?utf-8?B?V0w1WVBRLzdMOFpzMUEwTDY2RFpjV0tUK2h0QzZPQytIMUpoN1FKZTZlai9r?=
 =?utf-8?B?RzAxVHFhM1BTUEYzbDFDMk0zeE85UG9CNlJnY2ZWVmphQk1DenBxdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60addfd7-b276-4117-d166-08df5c483f64
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:15:48.3800
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k1HnePn32Afnu6v/1RCVRKzh4ljyoMDZoEmbD7xTrE5v2xPM6Ne5s1sLfpSKGmoYi+22F7wiSXKrOh+JVv10mg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6823



On 12/16/2026 8:09 PM, Alexandre Cassen wrote:
> Hi Jianbo,
> 
> 
> On 12/16/26 04:27, Jianbo Liu wrote:
>> I'm not sure a devlink parameter should decide how packets enter a TC 
>> chain. Setting postdecrypt_chain to 5 effectively adds a jump to
>> chain 5 for decrypted packets, but that jump isn't visible in the TC
>> rules.
>>
>> If we remove skip_sw from your example, the redirect works in hardware,
>> but nothing sends packets to chain 5 if the filter falls back to
>> software. Shouldn't the behavior be the same with and without TC
>> offload?
>>
>> I'm not sure if it's correct, but for NIC mode, could we start with
>> tunnel-mode packet offload and send the inner packet back through
>> ingress chain 0 after decapsulation? That's where TC starts when 
>> software XFRM reinjects the inner packet on the same device.
> 
> your option is best, my only point with this devlink param was to keep 
> current behaviour if not set, but with your proposal nothing changes for 
> a dev that was only filter or only SA...
> 
> will drop the devlink in v2 and adapt to the proper plumbing.
> 
> one point maybe here is that a filter of chain 0 will match packets 
> before and after decryption. is it ok/right to keep the filters with 
> goto, ct, or mark mutually exclusive with this SA in the v2 ? (in NIC 
> RX, TC and IPsec rules writes the same reg_b and flow_tag)
> 
>
I'm fine with keeping those restrictions for now.
But not sure if everyone would be OK with the difference in behavior 
with and without TC offload. For example, consider an ESP tunnel 
carrying TCP traffic and a chain 0 filter that drops ESP packets. With 
IPsec packet offload enabled, the offloaded filter would drop the outer 
ESP packet before decryption. With skip_hw, the same filter would only 
see the inner TCP packet and wouldn't match.

Thanks!
Jianbo
