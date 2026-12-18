Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600977;
	b=FanWTbejEwHzBSIf5hLt2FJ9o6NdZOTA0fVtn1BLwfrWlLcsXOQEyYv+8/yvfr4T8jBb
	 Shw2YcL0miyfzItBBnRc445FpojkpIBvKiElDfvpNsNwrlPNTyqN8gMlJ7jj26jCp+JKu
	 P3DORx5KBLofgWjPHBH1+rmZ3AiqELdF+G3M+Ois/eM6mP01+4sZSmOrv02gO2ECi5dZv
	 DBzNvsWeKLkuT8Ue20lBts8W3+PFqCPatrzMT3KAMBwHoD1s06aIQ5b5EoDdt/Y7NWm8I
	 5yNweNlLLrkTqbvOc5GyCmyKfCFBeNrhZL1NmJ4Qt9foUH+a14nk9uo6LdljG4DYOfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600977;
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
	bh=nxEZBiu/riOBSIBUA1hfoVNP78XyS/shjtLYBIg2RxI=;
	b=U6f1A/ppJlMB3XnVDoxh9QbIybgpjzx4y/w9EH2VFlKEpodwhdIgCEUMkcQJ0DpJXUc6
	 jvvHdE0In6vRX8mu29Q+P2obF8tgsHGWyGsCmdybJAx5HsZiD3G6pMuNrl1ZtsMUwdFxC
	 fsiE4b7/glVTeeqYHhvrKQvDHoC7Vq/Va83FmTxYAEvrd6ol7aPNsItixZg6M8NAHLJGl
	 ITXVNIkuiQ+M5rsxqnSOabirZwVEoSDec4dDIvz6fEkq/Id5z/PC0d17UNkLlDt2+jeal
	 nRRC5oSjL+L2biJwEYaDuW0pwhJHYIisagcv+1OH2IBhn1demxsviOhtTW1Psr3nxqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=asZioyRw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.32
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010032.outbound.protection.outlook.com [52.101.61.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1569606A32D;
	Fri, 18 Dec 2026 13:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1569606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=asZioyRw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mvsSfDQbdDlJKcSyJm8on+mvWodtyamYSnQ8giSTBj9CpCZ+Pmny02e2u6OnUA3eYjma13w0I25GddEcKFit6HrghLy8zsiCEqYjFv82vvvHf/7UvLG8qXV/ANbPiD6czn5ARIgUVdu6dAjGe3SPcVDon12pZDH2gy141vuTSVNy2vftC1qoBL/UQ4oVbBCQQ1daafTH0g03vFrTM5TqOWPA0cRN5JyLvgEwLhlz5NnAvdSBQ10OXy53ZucxeNn/hwL3cdNA2piU1gsffvOOR266kmj+qJKc1mXBfztcrcRy7ghmFtGh8tDyL7JXRtifwYGEGb287kpagUu/87KLjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxEZBiu/riOBSIBUA1hfoVNP78XyS/shjtLYBIg2RxI=;
 b=Oi3b+EijZ3U46bfzkeu68quVcZooNK2E6IGAdO1ZM3zsRlytBs98EOh16jckOyIA/sWviACseO96XhMCv8ZkR7MqESKjKQ+Q8NE9BdXjZQ55izF0GSp5os/OhgKH02/EtSML82P7+dyRMWuOy7LL0zbvhhxlHMDugrXsMK5zudqcT9viTQz7qHRnSfkvQhVscwnYPBfRGBrmoBypv3KTHl/eQYLct+ATjbEL6ILWw9kKi8aKricu17z4ZcvgyMa24Vio5unaASUCwE3Z/SQ+llM8PFJOvyOSTfblDIBvsVIHdt0F+mzyufdiphHNVMQ8jaA/JVQ9GScXBz0iVnfX+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxEZBiu/riOBSIBUA1hfoVNP78XyS/shjtLYBIg2RxI=;
 b=asZioyRwv5YOqdod7oTHlBvZwHqHeIR25grVIruX+Jz7RuaAgbTz4jY+EBjzGR+AGn3nR5BRSiFjTc9ZeM/pJU1t8cbI6IcD26FchmkwbWrfmmPIdd4HCopMHsz1nlSKd5wlSVw8nRP2lAGCe6aMaCE6lTokn9Fwss46E1rjZDOJm0T8rVWj5jPzi/5GCzvSBbGutWop2YNwGHLpVPiOAcRVGMMpojROHzBN8Y9BPBoHYY1KzApb3FLCgLPAn03kmAwFIThI2+oAbvMi4+o86Igc+gJ69e9xyJ+pHaSIOeESCLv3/B3pdQMAMY4OxxvMiVS8KiHZfyERYlOgQsa+cw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by CH9PR12MB721654.namprd12.prod.outlook.com
 (2603:10b6:610:339::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 13:36:12 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 13:36:12 +0000
Message-ID: <d3e12dd4-6a6c-4e07-b818-73a8ef949f17@nvidia.com>
Date: Fri, 18 Dec 2026 21:36:00 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 6/7] net/mlx5e: TC, match the GTP-U TEID in
 NIC flows
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261217100953.1155893-1-acassen@corp.free.fr>
 <20261217100953.1155893-7-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261217100953.1155893-7-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR06CA0001.apcprd06.prod.outlook.com
 (2603:1096:4:186::21) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|CH9PR12MB721654:EE_
X-MS-Office365-Filtering-Correlation-Id: ac6a3123-1eb0-46b1-ec73-08df5d0be180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|4143699003|56012099006|3023799007|22082099003|18002099003|261102123227099003|261021121427099003|261021135927099003|261009223027099003|10067099003|41080700001|15866825006;
X-Microsoft-Antispam-Message-Info:
	4dBlMJc8WPPP2o6Fe5gb4dRSwzuy7olB45fncdJt/0EMyO0avldxI2d4s3Ss0f7E4qX11Yr8gqbVa8/y6XxviCZsvH3o9ShZpgikamWUR4JE03ecd9nuKF7uW08YIWJnXTcc1G3qPuJwGTQDzf9d5elf7G0pG9RFt7YyzS6xWlHzlP4N1r8eb2BFzuhIUYTE1bKSWcbBUnBlyYIABDTFxitg8/+folsTSOgfeCtH2B2gCRURXo4L3cd4/d5C9kw/MStaq5Mdi1OguiWUfqehMiT/oIxwa0e8BX3M36jkZKnf/3XWROYGZsArDy3wQZQDUv4FZZU85SJK4KY53Tl/Ey5IJlGtaaXYtuFCN0+xiCaR2w2g/KrkVGZI8iBbUs82l2R4Hrj57wR/y0hjy4cKO6wyBbCXpNgR6tbu2DOMojF5yF3dUHD8WIiRt07r3ZNI3jEUASJo9/xnPUwRJQrWQuDqbhh5yRrS2Cur/HT038XDxaFrBnTZIW3PPzIk0EmBW7wm2/vQR3BiievoQjBpoj6gWUu+7LPF2rJaw12IqPqrbSRCDaCPh+9Gr0fZyNeQOcTjskL4ud0moAZrZCuhIcdXrfovVW/0Cn5azKZtAnMxOp3hk7T9/dQ+ItWmqK2HQpDQ5OCJRSySwk7zsjnwb8gnnV3zG39MDx8Oqv6ECTXb3TMNQJi6c2zIdM6tVhA/bVZb4qwhYbruUdt8VKmcDLtfGBNbANS2jRAvcHwCbvztXe1eG9PvSEkfHnSsR8cP
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(56012099006)(3023799007)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261021135927099003)(261009223027099003)(10067099003)(41080700001)(15866825006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RWZzcjdBTFpjQXovWkpISys4OE9VR0hxM3ZzZFpNdHloMjc4S0MxUmVlYWR6?=
 =?utf-8?B?ZWE5VWFNdVgydmZqVzdrODhwQnpCZWNVY1lmNWQzSnd2Z3hBSjlKcFIyR2FJ?=
 =?utf-8?B?OGhOaklkYUp4T0loK0NEUnBzZGlwaTc1YkNFR3NpMFlzbHhWaWtjbCtaT3lP?=
 =?utf-8?B?NkpiQmcrMVBzcUYrb3o1OHJ5S0hwbWx1T09hOWFPVjlxd2pBOWpWeU5qSHVQ?=
 =?utf-8?B?ZEx4TVg2dFlLcnIyZytGeEN1WUo1Vy9sNkJ5bjM5V0FiM1JOeVFnSFhLNWlV?=
 =?utf-8?B?SS9WRzVOVWtWcXNPb0pqQy9rNzdYWlU3SFpMdk9PL0ZZMDFJOTdxbHg3Yk1r?=
 =?utf-8?B?WStDc1dZYWRZZWVNM1VHdWc2TXVRSlltdjE2aGl0dGJKY1VRNExHQkVjQml5?=
 =?utf-8?B?NkVHdHRFY1FJRVJFbHR2WFU0Skp1OGs2NWhNalpGVXNkWmwxc2JIOWZYZEh6?=
 =?utf-8?B?U2VjUkowMURUU1dXRStpcUM2VkUxSG9BYndGZjhvUDVXNTNPZ3g0QmxqR0Q3?=
 =?utf-8?B?dE1BRml2R2pkZFdCMTZBbDVzakxHczFLVklCUmx1WmVLZ2dxVTBJL0JyNFNh?=
 =?utf-8?B?VVJKQWN2cWNMQUwyMDhTQWxUVmkrc0VPbjIySjliQmFFRS8xQVFyOHN0azI1?=
 =?utf-8?B?cHplMlFlRTJ5T0hZcFhxc2RHSWxPM05HSFRadVFwUkFtS0dreGNxZ0xleFMw?=
 =?utf-8?B?aGpQbDlyQWZVdUY2UHhmSWFQNG8rV0dHVVZKNWk0aGZVT2pBNCt2VERqTjM1?=
 =?utf-8?B?SUpXZk5BeGQ3Nkc4SjEwUCt1a2pONnhRd2pmTkRvQzJGK0NWeVNyYmlpdSt4?=
 =?utf-8?B?L0NGNHhUamswSk05UGdaMG1VMUtoNjRFTGxrbGhsZmNobjNxVEtRc0JmU3NR?=
 =?utf-8?B?ejBZN3FoMUhadUFNTFhsUWZiNjRWNXM2Q0xzMlMvTitNeWZzSm52dENUZk9u?=
 =?utf-8?B?a0x1YlA5bmphejRvUGpKZ1hUQitKcXVKdklmak5ZSzkwWW13bmlZdm1SWisy?=
 =?utf-8?B?dWxzOWMzc3U3YSs2U3A3UEVZeU0ydktDaWJhdEtYUWRwcFBYZGp3OEo1MnBz?=
 =?utf-8?B?SkNDVjNSalc1eXp2RWloYU5WNXREcHJuZ21YK2ROMGRSU0YwL1lSZGpudms3?=
 =?utf-8?B?RkJ5MnJySGVONytRRmJZWVlob0tKRE9reVA2ZHJkaFJwSDRsd1h3VGVlQkg4?=
 =?utf-8?B?M0FFeW5lSEhGRTBwY3VXQStVem9NNVBpZUR5QnVXa2ovTEVPZ2hmNWdOekJn?=
 =?utf-8?B?ZzRrWC92azZUa1BqOUlPZXBaL3laSS82ZTVuVEFSbFVHUHg0YjJOQktOWkVX?=
 =?utf-8?B?M2NoczYxRGgxd2FZT1pWcjVJdERoaEp1Z091a3NmZzM2ZTUyQTBOc3QyS0h6?=
 =?utf-8?B?VTFheVBFRDB3VVRVTVl0eFljTFQ4RDhSa1MrZ1dJMDFlaXRJektrQ29Pemt1?=
 =?utf-8?B?TkZIQ1VPSUx3RjhPRXdTaCtTbi9DYm1iQ0R1THJaOEJmaStvWDQzT1ZkOTJk?=
 =?utf-8?B?bGR3WmFHSTliNGMzSXkzR01qOW1iZERzTUlBelFpalBzSFJHeFZoUUw5ZDZr?=
 =?utf-8?B?aHFJUTBDMlZqYk1yYnh4ODhHaSs3bjBzdW1idFBGZGFJK2d0M1RZNnlHcUZ2?=
 =?utf-8?B?RHRwTXVlZDhabnRLN1J3QVJLbUtmalM5WG5zbkN2dU9SVUVTRlBKOUZuT3dP?=
 =?utf-8?B?bjlrd3pxOTRYTmppclRsb1Q5WlZ2WWlFRVVnaGdFRTQ2UFdONmo3MSt6QTdo?=
 =?utf-8?B?QkFFZ2VNOXhJZmtPdURVNDdZbDAyWHlJOXJZdm5jeDV0R0ZkZnFOOUJTaFNz?=
 =?utf-8?B?WTZBZnArek9Zeks1Yk9QZUxjZG9HRWRiS1ErMGdKYlF2Z2ZERm1IUnFKZmQr?=
 =?utf-8?B?aGlWeGNySDVjUWNhc0FRQWtWNkRIRDJRcm1YbXVkRTc5SDNZOHRDeTFlejZG?=
 =?utf-8?B?MldURTRmeGRPdkNITVdLZktPK2Y5MGtHN1lMdEZ3OUlPUnhHSktPckpxK2k0?=
 =?utf-8?B?aHFicHFLN1VuWDhiTWx0azB0SlpoMHFxLytJWVo3SWlYeDAyVlF3T1M4OEwy?=
 =?utf-8?B?L2VBQ2EvZEtyUlhoWTQ4SC9VaXh1NGphR3dmNTBOcHNDUDI3czBWS24vWWZk?=
 =?utf-8?B?azlKQUVzR3EwQnNIT1BXcG9ScFBUTGlHTll0OVJMRVFSMmhrODNrcTdtTG80?=
 =?utf-8?B?QU44SkE3Z1c4SzBzTHQxaFg5bGFwK2Jna3pSdjR6cWFLTVJzQXhOQW1lcVNt?=
 =?utf-8?B?WisrSHpjUWp1WDVvbnY5WVI3MnhqbG9XaE1XY29seDNxSlViandLTHJSZWhO?=
 =?utf-8?B?Qlh3VXhSTVVSekNjRURaczJ2Rzl1RzNyQ0JnVVpTTlQvMk4wRnlGZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac6a3123-1eb0-46b1-ec73-08df5d0be180
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:36:12.0423
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +rsys/bsUtJwur/Araf5IMMVs+TTfAEHyfNoK4zIM8y+ir/ptE6KIVK40g2MaWuSJOmP2UcGzz9p7bC17nEChg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB721654



On 12/17/2026 6:09 PM, Alexandre Cassen wrote:
> With skbedit queue_mapping, one flower rule on the GTP-U TEID steers a
> block of sessions to an RX queue:
> 
>    tc filter add dev <dev> ingress protocol ip flower skip_sw \
>        ip_proto udp dst_port 2152 gtpu_teid <teid>/<mask> \
>        action skbedit queue_mapping <q> skip_sw
> 
> Program the TEID and the GTP version in the GTP-U fields of the misc
> parameters 3. The flex parser reads them.
> 
> Only NIC flows take the key. They are the ones offloading queue_mapping.
> Eswitch flows can follow with a user.
> 
> Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
> flex parser profile 3.
> 
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 33 +++++++++++++++++++
>   1 file changed, 33 insertions(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index a9b0cbf3458f..c22309626ff9 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -40,6 +40,7 @@
>   #include <linux/rhashtable.h>
>   #include <linux/refcount.h>
>   #include <linux/completion.h>
> +#include <linux/bitfield.h>
>   #include <net/arp.h>
>   #include <net/bareudp.h>
>   #include <net/bonding.h>
> @@ -75,6 +76,8 @@
>   
>   #define MLX5E_TC_TABLE_NUM_GROUPS 4
>   #define MLX5E_TC_TABLE_MAX_GROUP_SIZE BIT(18)
> +/* The version leads the first word of the GTP-U header */
> +#define MLX5E_GTPU_DW_0_VERSION GENMASK(31, 29)
>   
>   struct mlx5e_tc_table {
>   	/* Protects the dynamic assignment of the t parameter
> @@ -2744,6 +2747,7 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_ETH_ADDRS) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_VLAN) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_CVLAN) |
> +	      BIT_ULL(FLOW_DISSECTOR_KEY_GTPU) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV4_ADDRS) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV6_ADDRS) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_PORTS) |
> @@ -3148,6 +3152,35 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>   			spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
>   		}
>   	}
> +	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_GTPU)) {
> +		u32 parsers = MLX5_CAP_GEN(priv->mdev, flex_parser_protocols);
> +		struct flow_match_gtpu match;
> +
> +		if (mlx5e_is_eswitch_flow(flow)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Matching on GTP-U TEID is only supported in NIC flows");
> +			return -EOPNOTSUPP;
> +		}
> +		if (!(parsers & MLX5_FLEX_PARSER_GTPU_DW_0_ENABLED) ||
> +		    !(parsers & MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Matching on GTP-U TEID is not supported");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		flow_rule_match_gtpu(rule, &match);
> +		MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_dw_0,
> +			 FIELD_PREP(MLX5E_GTPU_DW_0_VERSION,
> +				    match.mask->version));
> +		MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_dw_0,
> +			 FIELD_PREP(MLX5E_GTPU_DW_0_VERSION,
> +				    match.key->version));
> +		MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_teid,
> +			 be32_to_cpu(match.mask->teid));
> +		MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_teid,
> +			 be32_to_cpu(match.key->teid));
> +		spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
> +	}
>   	/* Currently supported only for MPLS over UDP */
>   	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_MPLS) &&
>   	    !netif_is_bareudp(filter_dev)) {

Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
