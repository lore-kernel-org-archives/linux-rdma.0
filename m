Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325705;
	b=pobgmkjyqteA1OI5eqCwesQHRcBH5xz24emASmh2RBZod3MxeWvhxe6vcosJlA4BSePt
	 budvWchzafqNK+/eOTeNPkDgQDXlqdEHS21js0Fel5w0EtznrT5gfVD1kxvfcW4D7fx5A
	 4yHtJp4ZLrsHvlz5F7v9obH9XdYhBVeLCwXRAiDI1SzaZRjztyqA57IJG7HaO+2yqkHQO
	 m7Ktw1erZn6HG+ZpKkq41lvtyw7tdWtAAOphIA/7iG4SNe6MHT/rPOu3h3t+U2shz91Q9
	 eo20PMF2w/L5oRRYr1Hg/Fp6ZDm0go3M8JaxP4Z9j3PCMqhZr4OsTShSuxIuO/eg1fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325705;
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
	bh=br+72a/Yep1zK5MsjNBSoDblprJEJYPTW1KWv481q0E=;
	b=QRxrXCNlCFfOv8hiuLI4Uzyy7dAB1pp6NBx8vzgzWoQ7QahTMhvGcmjuu3vni7tdJ9Uu
	 /Seq6fwuyswUgT4GaeQIqVBFdoXwjVLg0UNFYga0mBYQl1Bng20CqnAoMlyf2J1KCAAYZ
	 ELZfblKbpOqDDWjgSWWagb4UDeuKUwQC5Ytkfv3B6wpO0Ix1xREOLq6/j2MeQCA50H2l7
	 wrswHvMrmBuR7OG+nt5+Ox5z3bZMfil8Ct6J25gOBFD0xYPJY/Syi3ViaGk6xgMIAzb7K
	 BDWjgZwTSArrP/lY2yFiWDeY9G4wucbCDG+f0TcCuuB2x9npnwpoxcAaeT5L5xwqV7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YiDlYv4J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.51
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012051.outbound.protection.outlook.com [52.101.53.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CEC606A31D;
	Tue, 15 Dec 2026 09:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93CEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YiDlYv4J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lCZ4qVDSX3cLXeaygLKF/Ynqwl2vc5dbkmtTTnU4Sr+fKoWRVF3cguYovvMOluMi/DpGxawqQD5xX2hNaEZ0+4xNhhWmdh5SIxuESp8YAO7I8sqQg3/XGZFGLQnaK45j896WUrs1hpLKeUcWh8VzvWZmtia2pEjlfHbNHh7CD6R60OHlGsUYWO3bU3seaYo2xr3ZojD5PAUeElp8uddF1e6CqVn7+aCScKej1gLAes4sHXxwF9UlSrSMpMoWkSSVr1fwFvojXOD/r0sDlHZnyLtCslHxWX3OMXiSoRhdRv3MsLdf/FoBDnx0DpcrbaJEwVV/C0zR+AlxO0rUoh89Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=br+72a/Yep1zK5MsjNBSoDblprJEJYPTW1KWv481q0E=;
 b=E4EAst96Wt5zT2po5CAQIBU6/rYrb03dumWbakk5WIsHPzYz6+HdGXVJZ41x1mdWhlr7+JAZj9qOiGadGu63CL21cp/R1Fx8tYQltJ1odTgKY8BtgQFDA7ZLEh3uXwszFiBHPs9LQfIj3ryIp/Vn6/xb1fW4B04YAAGQOflpUgtDcCXIe0UX0Laan29cW0sTLW8GROq+SnK9rbFpVeSETckm6dWmPaC0LVSaIqrsEq5VsnBSfwzpTZelhwxXEvi11n7OfuZrfWBQjdgpOsHlchwv7XI0y4c7Uu4TlNYcq4YfFY4t9t79CsPSnXT9MduTloK8qGFu5SWdks+0nZekrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=br+72a/Yep1zK5MsjNBSoDblprJEJYPTW1KWv481q0E=;
 b=YiDlYv4JoZ21GZVKqRn9HDOXsnUel+Cuykf+x6LLXy1Z/L7UzC0cgEG+I/FO3ySNhEjj5AqRIJiD4/qJK0Tsicugt0HGoTtEkSc9iCf++C6gZ3Yqt3MgoOW38BWX+8TG31Eoi1PMPHvsaGh0gcEFfLnAsZsfexSsRWdd//vFFcEd0DcGj1ePmzzhZDONhK5pXrx/Pj5VZtqDCKpU/OevhbQZTLPdkhDF+LKYFpfHWFgwWmi1JWbg1fA3xd3Jw3tLUEH5RlDVDqHC8dlBz79A7vBHdEJZeg0/Cw0uD7XdhDb6P2AH23Uoe4Rhi99sAz5kzLz/J4XMnqT/3MOJSb8Z5Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by IA1PR12MB8335.namprd12.prod.outlook.com
 (2603:10b6:208:3fa::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 09:08:16 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 09:08:16 +0000
Message-ID: <e7cbf3cc-96a3-482b-950c-37bfca70e724@nvidia.com>
Date: Tue, 15 Dec 2026 11:08:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/2] net/mlx5e: Count frags freed by XDP on every path
To: Paolo Abeni <pabeni@redhat.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Dragos Tatulea <dtatulea@nvidia.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, linux-rdma@vger.kernel.org
References: <20261210192746.3190572-1-bjorn@kernel.org>
 <e23e0354-2297-4cee-958d-cbdf751c05a1@redhat.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <e23e0354-2297-4cee-958d-cbdf751c05a1@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0020.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::9)
 To IA4PR12MB932075.namprd12.prod.outlook.com (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|IA1PR12MB8335:EE_
X-MS-Office365-Filtering-Correlation-Id: b2db1b55-db96-4dad-f772-08df5a8af49e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|261021135927099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|921020|18002099003|22082099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RTjaJIF0Qvi29iMClq+EVe3bprxc7J91zIUN23ODhAf/VlSDGVI6e42lQLIYVW9RLanFGk0IkCv3Suia0QgBnAV9wcchx8vCi0t2JpWrwHiKKss7d/HMnFQnJOyBnrQgrSMCFjaSMVTFaeIeiKdA4wkg2hC6yfZlLZEV1VGXY8acm15oCgYBXue2okI8TXvBnsA880f8HeewfvC2cNZaRF0uMuwCXOsvEQGsIirD4F/uCCQEd8XiK9NrDthqWF0JQ8z8AiZddXcg3JA/7ZWUKMqncjcSQ9zyjmigkrr0hnDQUKmTi+icAIkirE7SUTL6iD9lqDZ3eRitScyLD7AljWVeAb+Y87/7bs2BbyNn/qMvWJIPulNxnO6nsKOxbbzXqifxFSbHKzVqfL5/XEgeHOLNLPck9mjT1+lYq7odUeSVCYl38xdsUxMHj2PiOx4Lny4nThx6YnTwK3w5HiwtrDuNPC0w4LdexzR9kAyPXBBeQzJKXIHRsLraTPTULlz43FtoToCtckaUcRmNFdXMHzEKLm3sljyoZ1LClSAXb14q2yko8qqmoLVgKRFTV6FRx8SbZrXq9OvfYpPqkMq4n5wzppLS1uEAO+TP3/yLxp0C0AsEM8CByI26wQGWsX/wEo+0i5hojE2txXGEfzCjmgQdHpqv1KYegd7hUHQRS4/ldMa771J1jol/LlwseWFCAb3YSIn57ODfxuyHuE51Og==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261021135927099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(921020)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R3YyNDVwSlMwUkJ2MnloMWloTDBqTG82cHdUb2xGY0Q5SU4vdWRCNUUzejFS?=
 =?utf-8?B?Q2NrV1QzVnFwZ1NlR1dEVWZmNGtVWUhLU0ZXbWNYVHVTTGtyaTN1S0JtRFd6?=
 =?utf-8?B?YnlVUFg0MnRDc1FyRVFQSFVQZkRacXh4ekJFNzdNczBTM3RUeWJxcU12bjFO?=
 =?utf-8?B?QlhwbC9WRFoyVEs1N2FDdnIzaGpJTkh4anVnVFZUYlhCMGxOZk0yVXl6S21N?=
 =?utf-8?B?emhPTjJmZzVJam56QmhsYlVxd2ZRd0VlNWpFc1VGKzdoUWVKdm1USTM1RmZu?=
 =?utf-8?B?SWo5VlV5cnNCV05SbHFZQTh2cjFpN0N6L09qdnQrR3ZVVXVYM1NvQkZEbU5Q?=
 =?utf-8?B?RDA3Y2NXSDU5eEVwVjNxQmx0TFFRcFVBNVkzVjR5N1pGMDQ5enFBVjZYUzRO?=
 =?utf-8?B?OWQzdXBNTWxsOC9MOGQwT1Q0anRTbEU0dGZMbW9xbGQ2M1RIUXN1RCtkTGRi?=
 =?utf-8?B?RXlDTUpUR2lzOU8xU3lqM3JacXpPMm9LVnVxaStQYkZodUxaYS9kRUVNS2JR?=
 =?utf-8?B?WXFZU1I0VllIOG12T0pWTHZ6YmZVK2FqejhpOW5rSC9lNXlVem5JZEUwWnI1?=
 =?utf-8?B?WWJSZ2VIMnErTWpnU0RWdmFLRmR3WTFmdGZHNHpUcHI3cVFNRE1QSDgvaTlt?=
 =?utf-8?B?Y3dscDhBeG5XUXIzZFp2d0hWNmVTRlFOV3pXVE9kZE5PTlAzYnlpVFFhU2JB?=
 =?utf-8?B?UHJkUmZGeUtka2FmaVNEVlVkNG9VTEJEVlBxNWt1TDBVbUJHNlBFckUzUk42?=
 =?utf-8?B?UEVRWElEaWJjR1RVbXgvMC9TbVVJRmF1TG9heWlHWHJVZVhEM0xISDhCeS81?=
 =?utf-8?B?UFgyVi9xQmJRY2VudGRhVnptMnJpNUUvRHFDa0JnM0pTUXpvaGthNUNsMFR2?=
 =?utf-8?B?ZUdvMnJWSFBRTFZ6T2ZTR3hOcUtXa0Ftek9NZHYwS2xKTnI4aFo1eVA4L3RO?=
 =?utf-8?B?VjlZU3QvdW5rbnhJTmRhQ1A2YllWN0ZuNFRZclN5ZGdQWCs2Uk1BeUFHK3Fq?=
 =?utf-8?B?TThHWnN4TEE5K0tuaW1OL2l6cVhvdmVvNXBjRzNGczJHWjV1YUFwaUZVd0Y2?=
 =?utf-8?B?VmlqcUZsVnJYUWxCM3hEODJTZGh0VnExS3ZNTTNOcURGY0VLMW1TRkxkTnVI?=
 =?utf-8?B?U2ZrdWh1VmNOc3VOSFNnMnk3QnBPbnVMNlNsSFo0SFRKQldhRmFYOElveU95?=
 =?utf-8?B?V3lTc2t0SkswWmgzWThwUlNObTJ0Y09BOXVzY0YxM1BNdElNR1RWc0xwd0JH?=
 =?utf-8?B?dUxYbWowc1VvSllmU2h5a0RzTHFYQ0kyYk54YldoVzBSZEQ4WmZuNnhJbERz?=
 =?utf-8?B?ZnA2eW52VHRkSldOR21YSDZJVS8zcG55TzR5NEs0RTVFNFR4ejIzcVNqTlpB?=
 =?utf-8?B?SW8xT0dYOFRudDd0QUp3YldBR1dCQ3pIdk5nOVNNb1ZmR3VOYWUraHpGNkcr?=
 =?utf-8?B?QTVGYWxNRnpSenkxc1BMTGd1SE92TUJndVJQS3hUUE1Pd2ZvLzhCc2FsMVN3?=
 =?utf-8?B?RFBTaFlkQmJYRExzVjV5eVEzeVVoQVp3cVd5ODJpb2grMnZOT2xBcHBwdy9J?=
 =?utf-8?B?VUh2bjFZb2RZekFWd0NJTkduRVh3azlvUTU2NDFhZk1WSWFDckFvdytNYU5C?=
 =?utf-8?B?TjVFa01UVStUM0J5OTJGRk1rRFZkckcyVHJDZWtiUjF3ZEh0Z2Y2b0xncFI2?=
 =?utf-8?B?R3NOV3ZoVVpYOTdlbWw4ZzdhUHd5eW9mcGtRWExiTDB1Qk5wZXhqcTNSUnZD?=
 =?utf-8?B?ZEd2RHJMNGNBSHpUaXducndoWGJzcWxUTlJ3bVFRZGhSVW41VFgxajZiQVov?=
 =?utf-8?B?aitlOUg2RUsxdjV2YjI4ZytlZnZrOFhQaTBhbU5oNE9SdGNIMkdpeWRDQ1lx?=
 =?utf-8?B?bDRxWUNmODlHYytvWUx5VzlrMjhKRDZQMG5lR1Q5ajZsZVhUK3R3TXQzeVlw?=
 =?utf-8?B?MjRXSzc2Rld5Q05IUGVCcVhQenQvU2ZtUzB0Qk1xRW9NazZpd3BUOEltVGNV?=
 =?utf-8?B?K1dHenBob3NQOUdCcEQzU3BGblRnWlVmZFBJbGxuMURNT3g4UlVrL2Z1d2lM?=
 =?utf-8?B?TnVjZnBpbVJ3Ni95ZXhZR2cyTVBOZk8vRUR2MXc2Z1RlT3ZZZUhmdmR2REtB?=
 =?utf-8?B?M200eHBod1J5S0FpamxKN0RHWnBKZmc3KzZhbHRjN0RYem04QlcrRTJJVWJW?=
 =?utf-8?B?UG40RmRXY2E1SEtoTm1mMGNtTjhXL0M5aTkrWG1rNnVRSG1oalY1TWtmN0Fp?=
 =?utf-8?B?bUVqMVdrRFlJNWRvcS9oWGh4NDhwK283S0YwbmVoQmhMeHJwaUdjNWhCZzMv?=
 =?utf-8?B?Y3hkeUt2SUNxZmJFTVhrWjBPMUtwR2JaT1ZoTlYrbm1odTBMak1TZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2db1b55-db96-4dad-f772-08df5a8af49e
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:08:16.6648
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bhCzuJAEaacR4k/d6lWfqzh7H20n8PZb2kNXbIxeKPBzS9EEtbOqkTGmrZaryFhZ0E8vHiiocaWado8nlC1xyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8335



On 15/12/2026 10:53, Paolo Abeni wrote:
> On 12/10/26 20:27, Björn Töpel wrote:
>> An XDP program that frees frags of a multi-buffer packet, with
>> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and then drops the
>> packet or passes it without frags, makes mlx5 drain one page reference
>> too many. This is a sibling of the bug that Dragos fixed for transmit,
>> redirect and pass with frags left, in
>>
>>    commit db25c42c2e1f ("net/mlx5e: RX, Fix XDP multi-buf frag 
>> counting for striding RQ")
>>    commit a6413e6f6c9d ("net/mlx5e: RX, Fix XDP multi-buf frag 
>> counting for legacy RQ")
>>
>> Patch 1 fixes the remaining cases for the striding RQ, patch 2 for the
>> legacy RQ.
>>
>> On the legacy RQ the warning comes from NAPI, once per packet. On a
>> host with a serial console, a burst of them stalled RCU into a panic.
>>
>> Both were reproduced and tested on ConnectX-7, at MTU 5000, with a
>> program per case, on both RQ types.
> Since both patches here address issues present since day 1, are entirely
> sashiko driven, do not look critical, we are very late in the cycle, I'll
> move this one to net-next.
> 
> /P

Sure np.

For the series:
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
