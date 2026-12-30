Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798653394;
	b=NG368HvcnJJ0VcqbPPhPB/RAkUTdTe253GizG3HHz8K8NeWbO7e9ZkJM5OUxCp1FveVd
	 Cf33CoXAxuJ+0XgNbvgIrjlcBH+Af2UjpIYV+t9+nv8DyciVdDH4sK3Z6Nd7q5uExu4Y1
	 qdBFZ16VNCenHczqa/CdXxTUs35bjpmeyYODGPzA6n4ZN6Af3JsueI9R7DofF44L82G0K
	 wJYLIZUCq6gTGoumcZ4WNDMYNjR66PH/iEtursZb4YuOFqL2rZ3zS93T+r99/FiPjWsNy
	 X8W03WCHg74eIvNNpE78cEIrFyh9kmx4MAHLIOmZ28lMzXAz9Hj++PC09XhKQE+wVeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653394;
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
	bh=2I+qGZmOUXyU4hrsU2zgEzj+3dJhAl9K0/K4oSS4a0Y=;
	b=GAJ+msDe++KwBt5gq666NjbLlE6JdgFqlnvdJH4q9ZKGgFG47psJMAcXIj5u1PM/vrvr
	 q7wL10JcOL/jBzNH1KpnGDcH+nZgJUaDi06kC9kbsAvO/dIvnXKKKJco7hzJ1taWKOHiw
	 NgZQzF/HsiEHSKzXRGx0Lh9zIXtxckNsVM/NvVfRmvJQoZuNgMzP39WkpXG+RbfOLP0E0
	 z0vnZhl6KcDHxcQUmem8gN7NiKHBG9EPqx9Y6mfb485KajSlCEGf60qDmqupZDeR37BJe
	 oSuJ3foNvAsmLv32PWiSf04DY+51QLspUg0XBDWheYZaVR5+6/QWGrufMrXKSOx9Xeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YP34+Nsl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.49
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010049.outbound.protection.outlook.com [52.101.201.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF70606A31F;
	Wed, 30 Dec 2026 17:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YP34+Nsl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V++WwkOvPxrylWqwLU8eko0FNznsjnxYvAsTSE5QjMyDXNQnOO8t5jzkGUQhr0BvPtlA38yNKTarY9t5lNXlSh9XLvqV5f3jCqKPW5JilLgy5eheAdayV5lT6N4fSXzCa1Nn2FHwe0D8i0mFAxkj3BJKqtWPHbly74BrjODGrDrauOQKpTKVjSxOxQmkObKD+Dy9IWsjBbLQ2PnvXIqKKh0CBjz5Z7Colm3Dw9WC1CgxnzRN9QSoTSz8/fxg8sDKpjyPT9lnEXAEg9VkYPHGb+5TcfImsTUOwT04Gpe3KiOFDG/abtBqIa0NaTgkzk6PMyrrQ98w603eCsVcoshNpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2I+qGZmOUXyU4hrsU2zgEzj+3dJhAl9K0/K4oSS4a0Y=;
 b=BCJvHFky10MBus5iA23ex9yTigmL++5SpUzz3tMNbFE6cAyGqs4yd3ZRAnL8uD8TsnrIJu1+aXU77ea17cZRHlJGY84MCdOifiODhwnDSEOOLUJJQjFoI/Cg0zmptgOMMR4Ri0uHxOwGyWNMhiZBzJdrGkcT2KTz7p5Tcb+8JnsbOfDrifJ8xlvJUQJ78hwX4NgFrO1v90sV/VrKarLHUQLaHd9hIgV+vN1rV39vl+V0vKr9NVXSB4v1P6wyMsOFZ/VhtwE5I/UKg8Dj2OWF35UN9PcOjCYtzWs9U1stU6QtKqowu86Cvl3rWvqYpheJXUCAIudbXhThLUAXdq2cRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2I+qGZmOUXyU4hrsU2zgEzj+3dJhAl9K0/K4oSS4a0Y=;
 b=YP34+Nsle4SQF5eHiPP3Nj7Ug/fnCOGLIiDzFEeErn3I+xAkjUdTVCg2G+E/9U4+3NapfyTnYbNovyv7Fsw8ZV7hGzBZcx/WAC4CW3EeTtVGGVgHbq2d+AQxtyvNOFdxGRGluYBJBrsW7m4m/X1aY3SayEscEFnQZHF96sJMilMB7curD7SXqxmS51IjTv0LANlvLz00iLxLYR2WOO4k5T7hGOppo/0w5NRmq3fCgufjFtrTSeFVSoDJW6CH589oFnGm8VMaQdR7lKtelddoBhOmaucNJUId0Bf372YiOnGs/xoHLKNvZRm1pV2EdyhmEciL9M0TYSwGmiSz0rjl1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by CH2PR12MB4165.namprd12.prod.outlook.com
 (2603:10b6:610:a4::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 17:56:24 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 17:56:21 +0000
Message-ID: <4332bb72-3cab-4bd5-a283-2f21b4985c27@nvidia.com>
Date: Wed, 30 Dec 2026 19:56:15 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
To: Jakub Kicinski <kuba@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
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
 <20261226150808.3597bbc8@kernel.org>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261226150808.3597bbc8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::15) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|CH2PR12MB4165:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f55baf3-add6-475e-16bf-08df669e3690
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	0VJowIbfmTB5+CAeQcxgtJaqHUU6SFB1Meau7HXeL6KYbirVZ89h/nUA/ARi1N1T7JP1gD9WrMPvGDrcF0rfGUnoDWW0S504AeVWwabixzIbCgeCEb8/Xvu65fOEzeEzTjOR2ds9sVg64zozxQqJW3OhcbI9oyhBdWHT89kN87iShjsQH2MJP2w3/OAaHWDSrZPJMoXezrI7d7QCUXVfTj2Rhrp3dnkNs1mEyOmBjNmSEW3NA89vA2K3vcXFPdMxGRH0f9pY502b/wuibk8DzESRYcbL4s0TtGNd0HO3ynYHfA4+ZTIPMKgfaeDBqoiZCoXWb5FWBPs+j8oWB7esULiLsm8xx9PAoRbHR/GuFrbeFz2DRkk6bOgwQmiylXi2wfFoDm/qIVeTeWWW7O78W01rHKD4rBsSO3vQmh4uXeTyInFP8kloFWlN3Qo3D6Zou44fY3rxsBs64EeygMAid1Y4nWVp3+oKQpydmjTtlzd0RlWQXdOkfSE1XSm6UeP5VSbvc31u0FLel/Ac8o5WqhKx4t8I3bnSoCrOZLoJON72NB3mb4OodBVSuh1D8PAqRE7Z1jeb8lzLt6I0WAXlIYNUR+qHgID3qlEdgSwZw1kiZ9uE7MoHfwwV23KG16sUQ82AKeA9dipuhFk2Ikv/pLsrBrV4IYi/MReZo79+pcE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y1BROEJCNW02MUIvMXRhc0RmMm9yaXFtWjRGZzkrWkNHNUVsM3JEVmUreXFP?=
 =?utf-8?B?dnNrUnF2cXBOMlR4c0cwdUFhSk4zMmZtUlBOL211M1N3MnhIdng1cHhNbXVY?=
 =?utf-8?B?anNnYm5ZQm5FS2w2dHM1b1pxZjkwTHlIMHpSNHlmY3N2VnoxcU5RQWErVE82?=
 =?utf-8?B?ZXMxWUx2STdadEgwMXVuTFVyYUxtM0lZLzhSK29kbHJMK2lDaExaQWtGZ1cr?=
 =?utf-8?B?NUVSRTdiV0NvbGpxeVd2YjNRcjV1UFpaTG9mOHFOR0ZUYjFzTWIvd3ptempq?=
 =?utf-8?B?Umt5NU1WcVJkZ3h5VXV1T2J4eXY2ZEttVUUrOXp0ZEFwZnRydkVaYzJoVWdu?=
 =?utf-8?B?ei9UVHFhOFVKNzN5RmhGR2hnaGZyVEZmNXRPNEx0Y0Q2d2J4NkVzWW5iZzZu?=
 =?utf-8?B?TjJiK1N5YmZHVkNJMDM3WUlmYllocnlZU0orVy9ETHpSQzA1b0t4c2YyTmtJ?=
 =?utf-8?B?dVl4SW5XR3ZQZWs3MHdaaWw3QmlNVWI3dVhISXZvbmJWUmovNDN2RCtETGdp?=
 =?utf-8?B?dHRta012OXh0dWlkSjFJckJETEtHUVhUWFRYa1B1NjZ6SW1qUFJTaWxNaVJN?=
 =?utf-8?B?WnMzQmpWYjd5WmN2MThPWlZnMzAvZ2RIUnlxZFNDM0NXUXFqK0Fza2tIRlp3?=
 =?utf-8?B?dElpQjRVQ3NVNkZ4Nzc4Tmo0TndlUGhYRmloV2QyZUVTc09waVZ2cThmTEtp?=
 =?utf-8?B?cnZOZmF2Rk9tVWJaQVJoNWtMTC9KQS9FNmlOU1ZTekFrV1FUbDU4MzlkOG1m?=
 =?utf-8?B?T2p5NEYrZG9aMU0wajZMQVFFWHk3dkFITGd2VFhSamN2OXY2NGEyZlJCYm1O?=
 =?utf-8?B?eE5MclJ0SjRXYnhyOEt5OWdyRzdDUldlakFMYXNrQ0tRbHFPdXFRTVhTbVg3?=
 =?utf-8?B?Z3U2b3BrMmhjVjhQdWlYZm5RR2p0RXUwditqTTVkeHRDcURhSFVlUjhtUmtZ?=
 =?utf-8?B?SjY4L28yZC8rZ2NSZzJ0VnFmN0ZUMk9CZGVDN3dkSGUxWUZldzgyVEs3ZEYx?=
 =?utf-8?B?UWF1bkdxTW53TjNad1J0Vm1SdmdIU2xQUnBpY1lOcTEwT3duNGh2MkF0WDJL?=
 =?utf-8?B?c081bUppd1B1ZHgvUXROQmVtRGZ3VUphbUdTU2N3KzBpUlZLM0hvU2pEdmJN?=
 =?utf-8?B?cFZYWkI5TWc1SDA4dGlCWktRbkNTbWlzSDJNT05QcmUrRFF1RW0wSlJaNzBM?=
 =?utf-8?B?Y3N3M2lud1RORU1XTCswYmdDTEw4Ymw0TDdzRXVqSTg1VlJwalBSMUxZeGhk?=
 =?utf-8?B?dk1KNWFTNmRvVU5DVGZucGRNL2xzdUJsRlAvMlN2Tk9uZWUrdU8zK3RiR29C?=
 =?utf-8?B?QkQxL28rV2VpL29HTTJFQzkyMGdWSHoyUXhNdG95bDg0TUNGemdjSzZlRVB5?=
 =?utf-8?B?OSsydm51cDdpa3VjUXVyNlhjOFB4TzhTM1R2UWFURnRObU5hUVhRam9pZkw4?=
 =?utf-8?B?VmhPc0xkNFRsL0ZiTS9tSmtVKzJTQXBZeXdQMmFqWWRkdjBHQ0o2YzV4YXMx?=
 =?utf-8?B?c3ZqN3hrVVlERi8rc3lQZ2ltTEJmRlhXc0ZmTXB6dDJac3NmQXgxVVRBV01X?=
 =?utf-8?B?eG11Y0xLUnI0cEJkVFk5bUZCbnhOcVpMU1NTbXBUV3QzMDE1ZXVGLzdoS3pk?=
 =?utf-8?B?a1R1TkowbjlOaGtzY09pa0RyTjlMNllYOEFiZGZKN3dtV0xzOTJTdi9rNmxa?=
 =?utf-8?B?b3B4STh6WGRqcU9TUlRiS3FIcGp3Z0dWdktDRDVRU25EWGRrUjJSNC8vTjFj?=
 =?utf-8?B?NlQrSUMvTVBETStMaW5wUWJkOFliT2VaZ3dGMTN6K1dTSjl6dzJJVmZJblBu?=
 =?utf-8?B?TTNWNTNNeFF5bjdKZGoyWi8xZzdjMmVRTzZFQW5NbEVWN3JNWmhiTzdzY1o5?=
 =?utf-8?B?ditDU05SNXFydmZ6OUpxNS9VYjBTMEZYb0JVOTlxSlMzRzMxVG5FSHoyZVRx?=
 =?utf-8?B?SDNWbGxDRVN4dzltbEJMcUxCbllpV1RZT3lYU1RmQkgyOGNqSEdMRWZ0Q1lv?=
 =?utf-8?B?QUdabWc3U3BXT0xqbEFOdUhIT2N2dEdhYWZwYWNYRkEzRmpPcmkyMzA3Yy9a?=
 =?utf-8?B?K1B5cmFFT2IwOXdjcXlJVEVuVXc5Ukw2TThubW1vWDMvdCtud25rY1VTb3lY?=
 =?utf-8?B?TURMOE80clpNM0pNNDRzWFZpR285Q1E2QnlFOWlHQkRndi95bmxmcnRWdFlJ?=
 =?utf-8?B?VTRtV2l6bTdDYktvTjd2RkVmTWNNZGVmeE8rL1IzYytFWWVjOGZoTEhrUits?=
 =?utf-8?B?dzRVTWpOTy9wMjdaRHVmdkxaZUdBVU55TncrbDVidzBKMVQ4TEgzeG94bndB?=
 =?utf-8?B?SzUvTjJBeG1NdHVIMzRsNElxSE4wcWU3c0dHZlYzKzMyMGRhTkhRZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f55baf3-add6-475e-16bf-08df669e3690
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 17:56:21.8393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aYjH6t48eGVswfmN2+AUCOB2b+ss3WdAXrW+B2dU8r/lPPLwx/wqreLSML/Lb6GFQdHIZg6bw6jOePI2XHPVDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4165



On 27/12/2026 1:08, Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 08:09:34 +0200 Tariq Toukan wrote:

[..]

 > This fix looks highly unusual, could you spare a paragraph and explain
 > what the internal/device requirements are? I'm guessing the device
 > requires us to use the channel on which the packets are flowing?

Not exactly. The driver decides where the flow goes. Each offloaded
connection has its own TIR, which holds the TLS state, and a 5-tuple
steering rule that sends the flow to this TIR. The TIR is built on the
direct RQT of the queue that the socket last received on, so the flow
stays on its queue. The WQEs that program and resync the TLS state are
posted on the async ICOSQ of that channel, and their completions are
handled in the NAPI that receives the flow.

The device does not require a specific channel. The driver stores the
queue index once, when the offload is added, and this index is what
goes stale. I will add this to the commit message.

 > This should be moot after a restart?

If the channels are re-created and the queue is still there, yes: its
direct RQT is pointed to the new RQ, and the TIR and the rule are kept.
If the queue was removed, today its direct RQT stays on the drop RQ,
and the resync paths index priv->channels.c[] beyond the array. A
socket also keeps reporting the removed queue until its next packet,
which is how the reported crash happens.

 > Are you also blocking RSS indir table changes?

No, and they need no handling. The rule of an offloaded connection is
matched before the RSS TIRs, so the indirection table does not apply
to its flow.

 > Other than that sashiko's last comment seems legit.

Agreed. The hook runs after priv->channels was replaced, and the resync
paths do not use the checked lookup that the patch adds for
mlx5e_ktls_add_rx().

For v2 I am investigating the direction that Gang proposed.
