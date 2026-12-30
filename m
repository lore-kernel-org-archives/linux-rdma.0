Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798653613;
	b=tKQpYzY2ya5BdFMitVUjamEcfeq0WsqR5UzrF/hPGcUsMhjjU/eMR7HRPFd1/sgOy3mG
	 kd/BnK33WBb3ZwUQPd6MDA1rngGCqSpWGvxVA9dpwB2XiQPfY3tf3+8xXb2Wth6HCiFd7
	 h35rJ9nu6Zwqn1c8zKXqLfDYuL2y2mVvBSnV/lZxxKw4w7C59bIUb4EuRTylhXQ3phsIz
	 lVVXbNIRPlGqg1/SenXfjfawWS6uCXfOXzozCfUw1Z16/0IHnjZWbAePVsDuvjDDjaUuW
	 BRh9cR3aYWgbNH3t8tzakNLrzIiOOVH+nGr09K6BZyUZIq8Fgo949G0/QH/SJtcqDWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653613;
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
	bh=UBYgCeAOUyrbJq6hSDMO58Y9RNtCb3NtJxNjavupM9E=;
	b=kmiIAukSqYMNF6+h7sdfY3fCCTJlf8s0b3BX7dSpm2h4+jc81wHKtJWEIR7HwYZ48fDH
	 6WBgMzARdRlGdRMB7yGWJ3KkYs2ZVeUfP6SjmgIt0ImsyRhc6Nwq+pLSujxXsl3SHjh55
	 7B50ZH7rUgjmw9p0NkUPb2hvtUQxj7JygZSH0i8cKN8gOSLRuLA1a6EVxFbl1sXFNZr0D
	 GgE9b6jiskFQ58GYfjpIbYs65bkiw+PH8+Cj2pTeGhKRn20oFB6uH+JCqfCO5ivpPLmqU
	 DK6IV5NVKnVwobsw0LGr4gVpBSpHca8Y7FbssaOQ9aN+/3NbIfPivrNUYaxzy60M+oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uslwPQE3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.19
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010019.outbound.protection.outlook.com [52.101.85.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B667C606A683;
	Wed, 30 Dec 2026 18:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B667C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uslwPQE3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fTDbd0t3g8anu9YZXnilgT3AzWlfcVKxqEqAxgBW9ASbniFn6RceSHJdjdGHZD+jGrCN5dZcF/gmLT49Q77IyvxThZrtQd5z73s1vKs3zfXg/oJbap8dUlFhMeDfydC2PEvfKJA1NhNDVlPbZbG9sQYzlIsu5N5D/qkedV1LyuvPtRp9pAuBj5jmoZN9uO1d4HIiPRQxzYQEgMHJVrIbyKN7vKjtmb9JHk+vqoS68KFh8A0LX0eokMJaxtu2QFnT0SJsbJJA0UaTyEqnLwCAk6hIPnlDq076OKkL+qBm6WGo8ZVKRutjGsUqk0L2P4yzZ1Dp02oEi85Tc1fjGuUTmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UBYgCeAOUyrbJq6hSDMO58Y9RNtCb3NtJxNjavupM9E=;
 b=KVpIfr6P2pGQXZl2DSlDAFWbooAPzmPCo055xbcVQ7PPl65VGFYBG0KKJffqV7cYF6FB34xsgpX0j5LLlXf7H4jBQ5IKZLzUedq/QJTW0i/cUxeEFiZrrpqdfB7YyShAjgzJznTpfVasy4pVy8ZrfFcV+WEjUq95cW09h+p8cb7CIpYxuOXA9iP/ZTp1wIVXVMVP99S9lsBNr34itePs2RpchzBUlAeGlpx6+Dt9+vxYoOIs1FgjSoOs4u3Ef05VPF8cUu+ZE4KZ8ERL/i6kxkqknLE4/bRXDasy2BDho5Xc8ohud2h3gG17WyaWnS4mOzuN3ZYMqmTwOYj+rWYAxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UBYgCeAOUyrbJq6hSDMO58Y9RNtCb3NtJxNjavupM9E=;
 b=uslwPQE3clJdKqJe7UyzPqbzSnBDba69GBcX1W/Nf8j1AizULEF1OYERBqPNAzvW4v8EQoDit6JZ2ylmd/krYp5YwmnNFbd7YQBxdl1+to79iSleXwfXyBc7AUBWiIt5zbhegxCFiFWbwkvdUgfw0fNvszAvrDc4LLRpF+St5YQ4p9z6usweyne1Qzhaa/imItMurVHfq7mgd7Oayx8RCIaY99mgu6/HNUH063cqVgPXE8XH6yLTKcp4JAdwaXmC8dI8p521aXlJips969/PlBmF+SW1RdUtWtejUIsuGAnbhV55dhHKMjLT1ptXb/y2xKZovhN1xBx/j7b31qlEQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by IA1PR12MB8221.namprd12.prod.outlook.com
 (2603:10b6:208:3f0::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 18:00:06 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 18:00:05 +0000
Message-ID: <9f7deda5-d509-450b-8ebe-64b9b4475545@nvidia.com>
Date: Wed, 30 Dec 2026 20:00:00 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
To: Gang Yan <gang.yan@linux.dev>, Jakub Kicinski <kuba@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 netdev@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>,
 Boris Pismenny <borisp@nvidia.com>, bpf@vger.kernel.org,
 Daniel Borkmann <daniel@iogearbox.net>, Dragos Tatulea
 <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Leon Romanovsky
 <leon@kernel.org>, linux-rdma@vger.kernel.org, Mark Bloch
 <mbloch@nvidia.com>, Nils Juenemann <nils.juenemann@gmail.com>,
 Nimrod Oren <noren@nvidia.com>, Saeed Mahameed <saeedm@mellanox.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Stanislav Fomichev <sdf@fomichev.me>,
 Tariq Toukan <tariqt@mellanox.com>, William Tu <witu@nvidia.com>
References: <20261218060934.2262413-1-tariqt@nvidia.com>
 <20261226150808.3597bbc8@kernel.org> <20261230032430.GA50203@yangang-pc>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261230032430.GA50203@yangang-pc>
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|IA1PR12MB8221:EE_
X-MS-Office365-Filtering-Correlation-Id: 4af7804a-c825-4f05-69cd-08df669ebc17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|366016|7416014|1800799024|5023799004|4143699003|11063799006|56012099006|18002099003|22082099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jDsp7In36bxnwZeJrByyjFvKoWB/eLipJzNHvJk1I4TLec/wK/d68aW7vS5Gi0PiS8QB5vDtd3k1/M78muLU2Lzqr+iF3vo/Ue39PYXFE4s4a/6oz1+kYkOoGHivVgd92R/2uZB0b5q+xjcYUQc2NMSjjaqsQ2usIJQt82nrVpfRtUvPshPj1yDZO+cUq0Gp2GrT5KfJSUwGmOGrGvpYwhH+AZBq0Ve2xSy3qMduTx5fGeCn0Vf1p06ZShz/n1bjbY+lGaC3OT35URv+chiJ1Nn82TvjRKbnk1hmtaIhKP/tB2kq2eF07AZObSNHbHVLishbo+nRhPvNsupwRXu31LLDMmUdSyQSPn6r6ptDBUsn9kyefxYY41XmznF+/R+nrCjnkh5zQFm4KaCShUs2k0wnAeqzf2PUCjgFCgP1mv+UJtQHYPCBJ5+6+oJ7j+UpVgiTwDxk6lO6CA6B+JbgwXLxTVvbSQmWW/FkB/zJEkV5yz3wc2cOlXV9TUls4Q9nQHRlhJhfcHmpNVYBuRgrSxvt++bOLQyYNgJkKF7XbcUVxzv7oEoPL0p1p0Eu9+7Ikp54fqQMws38N8S7fS1L60uG72JL+YsBsGQXp9PYofp7Kgij0vfuQpUGm+zAl1eYx4xekqqR+CyBGe5UhrY+zMRfqd6/85Q6OHrRUvEIoYM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(7416014)(1800799024)(5023799004)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NkwxR0ZJbHpwRDdseGdkVjMrQ05IZFlOd3JBckVyVmF0UlRzZTJkOUYyeWZw?=
 =?utf-8?B?dDVGSkMzZDhVdFJLZVhuOHhwN3M0eXh5OGlaZlQ0WGthVEJlN3RxcFRGUmND?=
 =?utf-8?B?dGdCQXh4ZUlTZmFsVXo2ZUJwRWtHWXhMZnppVTYrNTBaMWRkY1VDVlJ6YWdZ?=
 =?utf-8?B?UEJkZzdid2xPRjBVS2R6V0I2L3p3cnNPUCtYT0dnT0YxSit3YU1KRytONHhS?=
 =?utf-8?B?Y0ZiUGE5N2Z5UGJURVpNMTkyNUhIVEFVUHBwSzlKaHJ2TDNzN1Z0Syt0Zngz?=
 =?utf-8?B?Y1lvdldpcytLOEdKZ2tQeGxwSEdkcUhRb013cWZWRzJFVm16THY1TmZGbGF2?=
 =?utf-8?B?My9ZMUZUeXYyaTRxZjQwU2YrNVR0aXhyZCt6aklUZmJ2NWM0ckIwSjh3dU1y?=
 =?utf-8?B?Sjl1a21ocXZ4K0RhM0RwYWxYMXNJOTcyYmFPVE5sVEs3cGwwdEsxOFZEdnA0?=
 =?utf-8?B?K1J4K2R2ZnZoR29QbWsvNWVQbHdRRnJMamVlYkc2MVdKb3ByU2N2THpPSHhX?=
 =?utf-8?B?eVdPU0JaUTMrR0xHN2pCTXE2YmxTQUZQQTFDUm84MGwwa09iMXc0a3BmSWZz?=
 =?utf-8?B?c3g0d0pXaVpIM3hEemNteUEzaW9oTXRjYjBxd0FqbVVRQTEyWDlDcDg5d0Ri?=
 =?utf-8?B?Y2kzSWZqN3pkdU1LczJFcjAvdVFwVFFINFpYUXJhS3lLZmtBYVZtOHRGbGhD?=
 =?utf-8?B?N3U5d2tVTCsvUS8ybW1QTVJZRDJzekQ1bjAzSjRteWVWUSsvdCtjMzUyOE5E?=
 =?utf-8?B?Z1ZXenp5S2MwMjFFQWpnbExjVVJGczhJeGVpYVd4MmFFcGpRWm93RDBPWGNT?=
 =?utf-8?B?VmFQUWwyeFlPd1I2LzJ1Z2lacTdhdG9PWEw3cmVLZnl6WktPWjE5UklhbmRL?=
 =?utf-8?B?V2VTZm1sTlAraC9QUjYrQk5qeXVHaDdFQm9CRUprK3E4RXBpN2UyLzdkNWpa?=
 =?utf-8?B?a3dJSERrRlliRDBJclUyR2JLc05xYk96OUxYaHEwbnZhNjFKNm1BUlhTSUIv?=
 =?utf-8?B?VkFQVFJVM2xkTm9teFkrbFI4cm5pZ1hJblFtMnpocE1yRnBtTHB0NXBkRS9U?=
 =?utf-8?B?Z1UyRHFpeEYxUU12NmVnQ1VZb3F0RFNPY0dlOUJubGRDdEZPM1Y1eHRTYzRK?=
 =?utf-8?B?SFkxNmJWOXNnbGJaNWEva2FCK3N4aFcwUnhUS2xPcEVNWWpnSVZjMFo4SVBX?=
 =?utf-8?B?cWJCQmFzRDFOSmJIMDMwRkFrVjBMNW1vOGdXbDdJcGNxUk1xOGdFZWxOci9j?=
 =?utf-8?B?RUw5WWxkaW10NU5xZTk4YkJQTmlTK3FCNVpxYjRlVUYxRWNSNzZwSVZrTVRY?=
 =?utf-8?B?akpFU3pQcDk5NFQxRzlRMTZPWnZ5S1RoNHluUkZHbzR4QUNCQzJYNVZsQjdE?=
 =?utf-8?B?TzhKNWM4SXhMRkdmWG5leG4yM253SmZ5TllFVWJrSHVBWlVkc1MxbU5hbjhq?=
 =?utf-8?B?ZjNXRU1NTUxRYW5uTkFKTlJPOGpNcENteVB4OXhtTk56STNGN1QxQnVmZlFm?=
 =?utf-8?B?bEh4T0ROREhIWWgyTlZSZ0ZwK1VmVWN6VWVzZkpqZWRRZ2ZydnB2UUppNjVP?=
 =?utf-8?B?Ukc0aHNOWUJVTGNxaGlyVWh5WjhLNlpobFRtUjJFT3JtYmdWc0RaU0d5czFO?=
 =?utf-8?B?U2F3dWFkZ3pKRVJnZUxZTTVqMVh6d0E4NzJicExHMG14NWtOeEFUZ2gzMDc5?=
 =?utf-8?B?WGN2c1A0MnBrMUpRUEVPQ1hoVS9jQk5DSzBhQ1NSekttaVZUWVBpa0xxaW9p?=
 =?utf-8?B?R3pBZ2xnWnhLSm1IQ01QbHVpOWxoVGMvcXVrUUd2dzZ3bDZOSVFjM2g0bXZC?=
 =?utf-8?B?TDlHeStKUWNMcDI0UHd2TzVpVGxpOGZpcDdGK1VsZVJkUFZOZEZNa281TGpw?=
 =?utf-8?B?QWFSQmZBWjhWVmFkdTM5WTB2ZWxobGZqNXhYNTQ1UTJLazc5Rks3R0ViUHQy?=
 =?utf-8?B?NXYveW1hakZPQVJubmxtNGdUbklSVUpqb0tQOVluU1dyMk5kajBwbWpRK0o2?=
 =?utf-8?B?MGp6SjFKSGpVRW16TlZ6UG5aZ0VBQllEbEI1VDByQjdtYlJUUTVNSFRUc0tr?=
 =?utf-8?B?S3FpN2kvTTg4TlBVaWcwU0pxL2djeEY3M3dDc1drcmY5L2ZkSkd0NVIzRnJw?=
 =?utf-8?B?dHU1dHpRNy90bml5TVFYVVBNZWpGUkhCcURMQTNtR0xJVUlrTHBPb1JiOGNw?=
 =?utf-8?B?ekxKRHpZOXEwMWZ1cUpFdTh6MndQRzJaMDBwVEU4MFdvWVkxVTg1MGhZRzJK?=
 =?utf-8?B?SyttQ2VGU3ZabTVTaFFTTlE3cXZObVhNTEZJOUMvQ0JZMGE0R0dvbVU0eU1H?=
 =?utf-8?B?S3VwdlRlcFkwNjRzWEtHYWFKUDU2UlBnY0wyakVKVUw2N3l5NzROdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4af7804a-c825-4f05-69cd-08df669ebc17
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 18:00:05.7158
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fNIcAwxjXx4G2wr1m56RmfW9w/VLHr3tSQ1/amK7HODsFw9E/1GO6n1uF/Qpx5XN+tDLTU9fvOtVefojQbzu5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8221

Hi Gang,

Thanks for the data point and for the patches.

 > The stream never recovers.

Right, and my commit message misses this effect. The TIR of the
context stays on the direct RQT of its queue, and after the reduction
nothing moves that RQT off the drop RQ.

 > The device does not need the channel the packets happen to arrive on.

Correct. The binding to a queue is the driver's: the TIR of the
context is built on the direct RQT of that queue, and its params and
resync WQEs go through the async ICOSQ of the same channel. RSS is
not involved, so the indirection table needs no blocking.

 > +	return priv->channels.c[priv_rx->rxq % priv->channels.num];

channels.num is zero while the channels are closed, see
mlx5e_close_channels_post_sync(), and the resync paths can run then.
The lookup is also still not synchronized with a channels switch, and
mlx5e_ktls_add_rx() folds against params.num_channels but then
indexes priv->channels.c[] directly. I would keep the lookup of my
patch (under RCU, with the MLX5E_STATE_CHANNELS_ACTIVE check) and
fold inside it.

 > +	unsigned int rq_ix = ix % mlx5e_channels_get_num(chs);

mlx5e_rx_res_xsk_update() redirects only the RQT of ix. The RQTs
folded into ix stay on the regular RQ, which
mlx5e_xsk_enable_locked() then deactivates and flushes, so a folded
stream stalls again. They need the same redirect.

 > Does this direction looks more acceptable?

Yes, I prefer it to refusing the change. It also removes the re-check
in the preactivate hook, the one Sashiko's last comment is about.

I am doing further investigation and testing, and will post V2.

Thanks,
Tariq
