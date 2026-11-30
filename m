Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046989;
	b=dumczbNP18RKm4IICRETCWq8INfKGAIA3xn/YT0ao2HMLbsXJ2d53gZwFenVpU/Ybvlp
	 dfG3Q029oQnY8ZIfBrgY4shawf4apL2SZeaWxzRIJyRSivd7zf0tUeUj9lWvCrHlq09U8
	 Astmbu7LENpw05l76+mowbv449TDICZ4XzZjtN8rvIK9OarTkmivEPS5l85B9qIe+UzHw
	 Zoqns5+yhQyXJHW+AC/9UE1agueumiJeQSFgWRqpNWGJkQ+HyNRXz2OMjQ/7mS+4AwRSD
	 9zbHYusfNI3URQmQw0xneozu1GbxlpeK0XAbT/YDof9LLukSTgRy+b4yjv07LccrSvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046989;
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
	bh=FlqBv0eaUaH/GQyJUYAe0WT+mqnU1oLVzadoTX6g624=;
	b=TwignNCBLib/LOEFIrIn8YkLed8ifYS0q9EGAYG25JBzOiObb+uSzrxvp3VT9MrnZDxN
	 L7OqYJYURpYAgi5xelNBRBdKvNP+pubYpaWXvNVnO8aLuvZYGA0iy5FfcyD9IQgBjPx/q
	 zxPcoSvSD8DzVrl0V68r0R4h8aMVLzWxyOWeyMAZAAHw5b+k4demQzZrt2h2Oo/BT1dyP
	 qr4QryKOZUhTFf99kv5bjHc11Ai0KDxPpS6PJnzTMlWUyhshikN67B3swgZkdJnNc3jTd
	 lKdN/YcJdUgXgmN7rcqO3JPQTHkIbQB1X3jOZ6YcrSadVTvk16JkUYZ2ohlqwTAKxfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Npxf7Igw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.21
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011021.outbound.protection.outlook.com [52.101.62.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8754E606A68A;
	Mon, 30 Nov 2026 13:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8754E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Npxf7Igw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=grx5Qo5RfpFSP1Bu8tN+RBmKHW7CEUVOfAeqUUTG9m1Ps0VxPnfYXKsohrv9mTwTBDhtxKQJaLGUKz4YQ0NGbzatWTtRQa5qHRWBCdCE6GOZLKr61DNzfFZefz61Y/rPVYbOftLy8D5ifvam0+/TZ9zethrM2gX68kYS3YKVA66crbLVdoNrsAkTlPjDMhPci0yB8jI+qI4AnDggI/5IpRJfiaEN88nA0e/85GNJ4VbmoMKOg+XfgOaYz5/MrCCucM1s41sPXxjedLRDE0ofK0ApKgRvCY5fO32k0OSph/ayG8ch+pyVMRE0vBtFFNdWZevKMK0H1uSWeXa2/ItAJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FlqBv0eaUaH/GQyJUYAe0WT+mqnU1oLVzadoTX6g624=;
 b=kEwwdU9eECgqX4tpI+ZbEDChgpTHL+CbwhcDn0bdiEnvWs9/rww8EeVsLRqe4rtQMQlhngZlqnF4/69klY5JMGowKCM56ifE94g2XP0e13Tv1+xsaSpRn8Qe02818aDnVXwE1/+DFZfNrN/8d/Na+ZYDqOYVWkikzM6vg5/oPiS2sdaALwa9/fE3E1eXt00d3yEEmJxyjrKTxBHC6p6X4jgdJopRBi19/e3a10le7usBv1AwSXh6XRklfw8YGvSmF6+q1+upMp9ZXQdrRKV6tNTI52HXTW6FDqiQGY6uvXLtQIBRHKbpYagxlydD5ig/nN0KYmIwiKqeGNU3gOL4EQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FlqBv0eaUaH/GQyJUYAe0WT+mqnU1oLVzadoTX6g624=;
 b=Npxf7IgwXfQgK+kfY2pu2bJWiyLPsu+OXekqZ7fc8XLugDdeSvJgQCsWfbbIIty43HpI5rCwe0kWNMNLm9l6Tkh98Nqzg8+xbbt2aBJd7cqxHbyNxz+2gp9Fp6//UJo1n4wQSxiRdtK86oRKLuL8RvruTswr7UssKxA7rd2CULAsyU9ypRsnZU36+GuPTXDXUnI3OobSI7XB3TtHJy++L0K5dUDNGrDF0b7iuka1W/J6oA8byTYBccKvHq2MTlmngk3jrtm3XVuZ2bcogOHcyQ3Uf1VOHNLxjx1K6vrCBNwrBE+Zll59PtvfhemTsAw/uB11nSXJgX/+G/NgsMu4Ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by DS2PR12MB9687.namprd12.prod.outlook.com
 (2603:10b6:8:27b::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:55:42 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:55:42 +0000
Message-ID: <e70f147f-d9b0-46b2-8104-2c1f7ceb782d@nvidia.com>
Date: Mon, 30 Nov 2026 21:55:30 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 10/11] net/mlx5e: TC, match the tunnel key
 without a tunnel device
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Michael Chan <michael.chan@broadcom.com>,
 Pavan Chebbi <pavan.chebbi@broadcom.com>,
 Potnuri Bharat Teja <bharat@chelsio.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oss-drivers@corigine.com
References: <20261122213200.3207385-1-acassen@corp.free.fr>
 <20261122213200.3207385-11-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261122213200.3207385-11-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0019.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::13) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|DS2PR12MB9687:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d9076f0-995f-4cd6-7ecf-08df4ee99fab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|5023799004|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	tIaFT/nXMT+Mp86aA2fOOKqe8vNBuo6Gid+BFVtI6fSRBUhvcSKG5pKa44yPz3uPJvvU3Q5g9GUSuhwSqlv812Uz5nACSHAK0KIXm3S899XkdDvJiXZhYvNTUCGnQlzvBWsMiZ5O0tU+k84h5XHaFTgvTAz/BtYXJoixgaWvCfXp0zV4+UdGcPAa1URzQFT5bDuJmeSQgR1UZrmxveycRa+ifBdPXQFCiB/o6yT3jjOnLWBMtFZ+aPoiw2axPKCDvsaIe357MqL3VVNsRA6nf4aR10RsE6SMWpsRbwF+F7HzO3TuZ3tr1iWc/OovcIspfMWjbN3giYg8npTKhm73Lwr8IBQ7y/nR3MQmGT7d2+M6wgK1xsRhlmO82Y5fKhobpQr0+CqIVD6HhTFmp5IViQ+GJiXoirWgurehHzeTNlkZBcLKgdpB797IEu7q24SJ9PfWxH6p3YA/yAQV8VLy9oQu8g3o1X5hwjG1xKVxAp/E1dVLUVXnYs9FfQOX4FHJEmxJ6txgj7LH1N6rp31uG453audEuV66lO/g1XLbw8oC6NMuq6peAVjfJ21dlI4VUxYafRFH/gX7gtCpQqMIedbPAhjE0ukrvLqA44JNX/SvWCY9fGiSKvDT+W/ynHCj82/PVqRoFOWeSJCx1E8VRzc/nQsqH2vcDzMNXhGprM6OP9r231SeFz8jR4V/j4hwotY9PadMvjbSG6KwKvkDowlLLYmac9XY99qeUqPJPp3lmsKKlYYARdXEJXxeRZb6
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(5023799004)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L1RTS2JiSGo2d29TOUJQQW11dGtSWmNNNEtLUU1LVDY5RjJGckpPc3plUUdO?=
 =?utf-8?B?M2xSVDNuMmxCbm0rOGdkVVl4eVhycnVZVFhGcXNzQm81b2tsWmltR3QrNS95?=
 =?utf-8?B?bVJSVTExalViUWZGcGdMdUdQOTl5dldGY1gvbHp2RTc5RTBJNkhaQnBQd0xV?=
 =?utf-8?B?ZUtHUGZGT3pvVnptdkhQQkVNMzBkMmZsbmloWm9hNWNxdFFkb1p0N3orNU1x?=
 =?utf-8?B?dC9FMGh3SG9hWkZ3VFhYZVNCR3c2N0xJZkxCaFlUV0JpZzlrS3N3RkZWamlM?=
 =?utf-8?B?bzdhSTRCWUZLbUpTV0pOSm40ZTJUWlptMEl6dkU5RzcyL2F3bCtoSlE5OVkr?=
 =?utf-8?B?SkV1eDZDakJUeEU0N3NQc3FNSHlia05LaE5BZkMwRmVURUdGbEVVNjdVbVNP?=
 =?utf-8?B?K0JZc3FEeXFpeTJJZUZBdlFoa1lKVWQ4V2I4eTMvOEFia1pXdTMwM1h1VUVw?=
 =?utf-8?B?SFZWSXI4eGMzRkQ0OWxwSVd0MDRZRWp1L01SS2xYQUpTNDdkVG1LeDZKMFVk?=
 =?utf-8?B?SWx6UmZZOU9mY20zQVNONXB3VmtITWlUNTNudWR1SGh1WFpwTjRHdGF2N1FS?=
 =?utf-8?B?WUxGRU43SkIrczJoVk01V1R5SVBMOFJOaitUdjdzRXpJZ3JXRW1JalByTFAx?=
 =?utf-8?B?UGFPVHNDK3hxTHhwVHgrY3pxN29nOVhEVFJCa0Y2bUdESmdTUkRId1p1S0Qx?=
 =?utf-8?B?b0d4T0F6a0FrK0hUQ0dUai9mWGxHaUVpeFJGVEljVGplaSs5QTRDZjNST09v?=
 =?utf-8?B?MDF4K0VYVWhILzV1MURkUVVYQ1Ivc1hrL3dXYkFWU2p4ZzJEUWViVkdIaXdR?=
 =?utf-8?B?bkFXc3l0SGJhdnlPK2cvWFNtUFNRaE4rRFJkR2o4TzNHYUNxU3JuZmlUcGNX?=
 =?utf-8?B?dkFVbUFmSDNjRkRKaGc3TjhzTGlLR281YWZxZE45Q2NwR1Fmd0FLY1F5UXFU?=
 =?utf-8?B?VjlKVjlqMGNIeWtnNE5jNlBic2Y0aFA3TnMwditLanhDTWJqS0pwK2JTSmZx?=
 =?utf-8?B?TEpaVy9YL2xOeUFxdVlGQU83T0RiZmRvNVQ0dFZLUERMWHJ5UndYL2UxRlEy?=
 =?utf-8?B?MEJra1pIRXFDU1hrNDRuUk9kVXFpbXFxVVRkL2I0bnBBRW5RS2RPMzd6THQ2?=
 =?utf-8?B?U2poRmpELzMzT1FNMitBTWNnQytxdTRpdGc3ZTZqcGJTaTVzeXROL25JdGVk?=
 =?utf-8?B?b0s5TXhybmxXOEhJUHhlakVua2NraFNXOEhXTkRXZHZYNzQ0Y1g1ZVVQWGJV?=
 =?utf-8?B?eHRZbUxJNFJQc0FYVDk5Ukp6SXdkeU1rRmx6SXhQNW40dy9FN21KdDI3N1pa?=
 =?utf-8?B?Q3JCODBkOFZTRXh6aVRUSGlUR0NqSmxZdTNmMzZwaERFS0lRdmFFNkpGMy8y?=
 =?utf-8?B?ajNwYkVBbDFMSWVsWDJSeXZvcFhvNS9xTHZWNk9SUnljS1dZaWZSaFNKZitq?=
 =?utf-8?B?L1NXd0gwdzcvbm95ZnZydWE5REowMFZjN0F0Q1RRZHpzNEV5VEg4WFgyckJw?=
 =?utf-8?B?cnFnNE05aWpFN3BaalJXQVlsTTlidlgwQVc0U3I1Tll1Q0ZtZlo2SU05UnBK?=
 =?utf-8?B?T2llN3Bta2NEMENRK29VZFR0eGVFdXFpNTZMTWVmenFSQlAxRlZDQTNJd3B4?=
 =?utf-8?B?RmU1WGhRbVN2QXI5eXdPeEM3akRyU1lmTXZxN0lURXR4cUg3WWRuZUZNdGJx?=
 =?utf-8?B?SVpTUjl3RW9QYjhBSXV5Zzg4dWY1Q2RjU1o0OGdEK3NhelJKdVhJM1RHQzFS?=
 =?utf-8?B?ZWp1U3M0V0k5dkxFYm1YR0pYMyt5dlQxUFdVWFBrVm9PMDg3K3FvV05DQlpK?=
 =?utf-8?B?VEVkbVlJSGc0d1lVbGE3dlR6QStEUDQvaG9yQ3BXN2lhekY3TnNWMHNkaGEy?=
 =?utf-8?B?OXFZU0ptNlIyVCt1YVhWZXJndTBvS0hVSC8rMHRUQmpEZHBPQXJ4aGozYmMw?=
 =?utf-8?B?MzlDZnFyVWZNVUJMbkdDMlMyMVdjWVNWTktuQlR2aytVNkoydEFSRzlBaDJv?=
 =?utf-8?B?czVuMGRkSkk5VVJud2RlOTBTT0dMbnBHeFBlNXVyVFdGNFBLQlY5ajZ1aTR1?=
 =?utf-8?B?clM4WWIydk9QMWhPTjlqYUFJL1pJUHQ3STkyL2dYWWZydm0yMnNZaXN1ZFhS?=
 =?utf-8?B?ODJIRHJGK1NVRHdpR1ExZzA5bEVLVUVZdDlGencveXliUVJnV1h0V01ldUt4?=
 =?utf-8?B?SzJJVi80QW1zWVdHQXAvZ3dpQXJZNUFVa25ua3FvTDdaTWI4Qmh5MTNyWUZN?=
 =?utf-8?B?QjhMcmdoMEdxNGcwSFRHZ090UXQ5UVhMcVNPVFNzamZseGI0ZURKWjlubkZW?=
 =?utf-8?B?dmUwNmFtcXpiTXMyaHBTL3VmSnNpNWJSRFB3a01hV1FjNkdTUVh4dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d9076f0-995f-4cd6-7ecf-08df4ee99fab
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:55:42.5229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7jnJ6GjEfmAPMWE7oXJcKgpAlbvGxV/uSGGVMaWWDW8ZaBdjE+cm7Ca+WzlEWRdc0AsY98UH1P8sQsUxXAwnHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9687



On 11/23/2026 5:31 AM, Alexandre Cassen wrote:
> RSS can't spread GTP-U traffic between a few endpoints. The outer headers
> barely vary and the TEID is not hashed. A masked tunnel key partitions
> this traffic into RX queues. Other tunnels spread better under RSS. The
> same match still gives a block of tenants its own queue.
> 
> Without a tunnel device nothing decapsulates. enc_key_id reads the tunnel
> header on the wire like cxgb4 and hns3 do on a physical port. The plain

enc_key_id is the key of a decapsulated tunnel, and patch 9 enforces
that in mlx5. Here it becomes a field on the wire that software can't
match. I'd like to see the dedicated key you offered in the cover
letter, but could you please get suggestions from the TC maintainers?

> ip_proto and dst_port keys select the match register and its capability:
> 
>    GRE     ip_proto 0x2f   misc.gre_key     ft_field_support
>    VXLAN   dst_port 4789   misc.vxlan_vni   ft_field_support
>    GENEVE  dst_port 6081   misc.geneve_vni  flex parser and
>                                             ft_field_support
>    GTP-U   dst_port 2152   misc3.gtpu_teid  flex parser
> 
> These keys stay in the match. Without them a rule on a masked TEID of zero
> also catches all other IPv4 traffic on ConnectX-7. The port must be exact
> to name a tunnel. Only the default VXLAN port qualifies. The hardware can
> stop parsing any other while the rule stays. A keyless GRE packet reads as
> key zero like in software.
> 
> The parse_tunnel ops can't serve these flows. The VXLAN and GENEVE ones
> check eswitch capabilities. The GRE one only matches gretap frames. A new
> op keeps each register in the file of its tunnel.
> 
> This covers NIC and eswitch flows. The other tunnel keys stay refused
> without a tunnel device. On a VF representor the eswitch only reads the
> headers the VF inlines, which can stop before the tunnel header. Refuse
> the rule there unless the min inline mode is none.

What is the use case for the eswitch flows? The series is about RX
queue steering, and skbedit queue_mapping is only offloaded in NIC
flows. In switchdev mode the rule from the cover letter is refused on
the uplink too. The min inline check is build tested only. I would keep
this patch to NIC flows and add the eswitch part later, with a user and
a test on a device that needs inlining.

> 
> Refuse a VXLAN or GENEVE mask that leaves no VNI bit. Such a mask can
> enable the misc parameters with empty criteria. Firmware refuses this in
> a NIC flow group and tc only sees EINVAL. A rule without enc_key_id
> matches the same traffic.
> 
> Software only has tunnel metadata after decapsulation. Refuse the offload
> without skip_sw to keep both datapaths from diverging. Such a rule stays in
> software. There a physical port reads key zero. Refuse a decap action too.
> In software it only releases metadata and such a flow has none.
> 
>    tc filter add dev <dev> ingress protocol ip flower skip_sw \
>        ip_proto udp dst_port 2152 enc_key_id <teid>/<mask>    \
>        action skbedit queue_mapping <q> skip_sw
> 
>    tc filter add dev <dev> ingress protocol ip flower skip_sw \
>        ip_proto 0x2f enc_key_id <key>/<mask>                  \
>        action skbedit queue_mapping <q> skip_sw
> 
> Tested on ConnectX-7 with firmware 28.48.1000 on NIC flows. Also tested on
> the uplink and VF representors in dmfs, smfs and hmfs. This includes
> redirect to a VF. GTP-U needs flex parser profile 3 and GENEVE profile 0.
> GRE and VXLAN work on both. ConnectX-7 needs no inlining. The min inline
> check is therefore build tested only.

One more question. Why not let the sender choose the UDP source port 
from a hash of the TEID? Then RSS can spread the tunnels without the 
changes in this series.

> 
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
>   .../net/ethernet/mellanox/mlx5/core/Makefile  |  3 +-
>   .../ethernet/mellanox/mlx5/core/en/tc_tun.c   | 97 +++++++++++++++++++
>   .../ethernet/mellanox/mlx5/core/en/tc_tun.h   | 11 +++
>   .../mellanox/mlx5/core/en/tc_tun_geneve.c     | 38 ++++++++
>   .../mellanox/mlx5/core/en/tc_tun_gre.c        | 31 ++++++
>   .../mellanox/mlx5/core/en/tc_tun_gtp.c        | 36 +++++++
>   .../mellanox/mlx5/core/en/tc_tun_vxlan.c      | 37 +++++++
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   |  9 +-
>   8 files changed, 258 insertions(+), 4 deletions(-)
>   create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gtp.c
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/Makefile b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> index f8d1696ab5eb..5d42c681dc7b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> @@ -46,7 +46,8 @@ mlx5_core-$(CONFIG_MLX5_CLS_ACT)     += en_tc.o en/rep/tc.o en/rep/neigh.o \
>   					lib/fs_chains.o en/tc_tun.o \
>   					esw/indir_table.o en/tc_tun_encap.o \
>   					en/tc_tun_vxlan.o en/tc_tun_gre.o en/tc_tun_geneve.o \
> -					en/tc_tun_mplsoudp.o diag/en_tc_tracepoint.o \
> +					en/tc_tun_mplsoudp.o en/tc_tun_gtp.o \
> +					diag/en_tc_tracepoint.o \
>   					en/tc/post_act.o en/tc/int_port.o en/tc/meter.o \
>   					en/tc/post_meter.o en/tc/act_stats.o
>   
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.c
> index de74dbfe7b20..1e15456305cf 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.c
> @@ -7,6 +7,7 @@
>   #include <net/gre.h>
>   #include <net/geneve.h>
>   #include <net/bareudp.h>
> +#include <net/gtp.h>
>   #include "en/tc_tun.h"
>   #include "en/tc_priv.h"
>   #include "en_tc.h"
> @@ -996,3 +997,99 @@ int mlx5e_tc_tun_parse_udp_ports(struct mlx5e_priv *priv,
>   
>   	return 0;
>   }
> +
> +/* Without a tunnel device the outer headers name the tunnel */
> +static struct mlx5e_tc_tunnel *
> +mlx5e_tc_tun_outer_lookup(struct flow_rule *rule)
> +{
> +	struct flow_match_basic basic;
> +	struct flow_match_ports ports;
> +
> +	if (!flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_BASIC))
> +		return NULL;
> +
> +	flow_rule_match_basic(rule, &basic);
> +	if (basic.key->ip_proto == IPPROTO_GRE)
> +		return &gre_tunnel;
> +
> +	if (basic.key->ip_proto != IPPROTO_UDP ||
> +	    !flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_PORTS))
> +		return NULL;
> +
> +	flow_rule_match_ports(rule, &ports);
> +	/* Only an exact port names a tunnel */
> +	if (ports.mask->dst != htons(U16_MAX))
> +		return NULL;
> +
> +	switch (ntohs(ports.key->dst)) {
> +	case GTP1U_PORT:
> +		return &gtp_tunnel;
> +	case IANA_VXLAN_UDP_PORT:
> +		return &vxlan_tunnel;
> +	case GENEVE_UDP_PORT:
> +		return &geneve_tunnel;
> +	default:
> +		return NULL;
> +	}
> +}
> +
> +static bool
> +mlx5e_tc_tun_has_decap(struct flow_rule *rule)
> +{
> +	const struct flow_action_entry *act;
> +	int i;
> +
> +	flow_action_for_each(i, act, &rule->action) {
> +		if (act->id == FLOW_ACTION_TUNNEL_DECAP)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/* Without a tunnel device only the hardware can read the tunnel key */
> +int
> +mlx5e_tc_tun_parse_outer_key(struct mlx5e_priv *priv,
> +			     struct mlx5_flow_spec *spec,
> +			     struct flow_cls_offload *f,
> +			     enum fs_flow_table_type fs_type)
> +{
> +	struct flow_rule *rule = flow_cls_offload_flow_rule(f);
> +	struct mlx5_eswitch *esw = priv->mdev->priv.eswitch;
> +	struct netlink_ext_ack *extack = f->common.extack;
> +	struct flow_match_enc_keyid enc_keyid;
> +	struct mlx5e_tc_tunnel *tunnel;
> +
> +	if (!f->common.skip_sw) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "enc_key_id without a tunnel device requires skip_sw");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (mlx5e_tc_tun_has_decap(rule)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "enc_key_id without a tunnel device cannot decap");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	/* The eswitch only reads the headers a VF inlines */
> +	if (fs_type == FS_FT_FDB && !mlx5e_is_uplink_rep(priv) &&
> +	    esw->offloads.inline_mode != MLX5_INLINE_MODE_NONE) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Flow is not offloaded due to min inline setting");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	tunnel = mlx5e_tc_tun_outer_lookup(rule);
> +	if (!tunnel) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "enc_key_id needs ip_proto 0x2f or the exact dst_port of a supported tunnel");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	flow_rule_match_enc_keyid(rule, &enc_keyid);
> +	return tunnel->parse_outer_key(priv, spec, extack,
> +				       be32_to_cpu(enc_keyid.key->keyid),
> +				       be32_to_cpu(enc_keyid.mask->keyid),
> +				       fs_type);
> +}
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h
> index d7c778bbb2ef..8eccaecb70b2 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun.h
> @@ -52,6 +52,11 @@ struct mlx5e_tc_tunnel {
>   			    struct flow_cls_offload *f,
>   			    void *headers_c,
>   			    void *headers_v);
> +	int (*parse_outer_key)(struct mlx5e_priv *priv,
> +			       struct mlx5_flow_spec *spec,
> +			       struct netlink_ext_ack *extack,
> +			       u32 key, u32 mask,
> +			       enum fs_flow_table_type fs_type);
>   	bool (*encap_info_equal)(struct mlx5e_encap_key *a,
>   				 struct mlx5e_encap_key *b);
>   	int (*get_remote_ifindex)(struct net_device *mirred_dev);
> @@ -61,6 +66,7 @@ extern struct mlx5e_tc_tunnel vxlan_tunnel;
>   extern struct mlx5e_tc_tunnel geneve_tunnel;
>   extern struct mlx5e_tc_tunnel gre_tunnel;
>   extern struct mlx5e_tc_tunnel mplsoudp_tunnel;
> +extern struct mlx5e_tc_tunnel gtp_tunnel;
>   
>   struct mlx5e_tc_tunnel *mlx5e_get_tc_tun(struct net_device *tunnel_dev);
>   
> @@ -115,6 +121,11 @@ int mlx5e_tc_tun_parse_udp_ports(struct mlx5e_priv *priv,
>   				 void *headers_c,
>   				 void *headers_v);
>   
> +int mlx5e_tc_tun_parse_outer_key(struct mlx5e_priv *priv,
> +				 struct mlx5_flow_spec *spec,
> +				 struct flow_cls_offload *f,
> +				 enum fs_flow_table_type fs_type);
> +
>   bool mlx5e_tc_tun_encap_info_equal_generic(struct mlx5e_encap_key *a,
>   					   struct mlx5e_encap_key *b);
>   
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> index ee04fcdca6ff..cc8c9d167d4a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_geneve.c
> @@ -4,6 +4,7 @@
>   #include <net/geneve.h>
>   #include "lib/geneve.h"
>   #include "en/tc_tun.h"
> +#include "fs_core.h"
>   
>   #define MLX5E_GENEVE_VER 0
>   
> @@ -350,6 +351,42 @@ static bool mlx5e_tc_tun_encap_info_equal_geneve(struct mlx5e_encap_key *a,
>   						     IP_TUNNEL_GENEVE_OPT_BIT);
>   }
>   
> +static int
> +mlx5e_tc_tun_parse_outer_key_geneve(struct mlx5e_priv *priv,
> +				    struct mlx5_flow_spec *spec,
> +				    struct netlink_ext_ack *extack,
> +				    u32 key, u32 mask,
> +				    enum fs_flow_table_type fs_type)
> +{
> +	void *misc_c, *misc_v;
> +
> +	if (key >= MLX5E_TC_TUN_N_VNI || !(mask & (MLX5E_TC_TUN_N_VNI - 1))) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Tunnel key does not fit the 24 bit VNI");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (!mlx5e_tc_tun_can_offload_geneve(priv) ||
> +	    !MLX5_CAP_FLOWTABLE_TYPE(priv->mdev,
> +				     ft_field_support.outer_geneve_vni,
> +				     fs_type)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Matching on GENEVE VNI is not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	misc_c = MLX5_ADDR_OF(fte_match_param, spec->match_criteria,
> +			      misc_parameters);
> +	misc_v = MLX5_ADDR_OF(fte_match_param, spec->match_value,
> +			      misc_parameters);
> +
> +	MLX5_SET(fte_match_set_misc, misc_c, geneve_vni, mask);
> +	MLX5_SET(fte_match_set_misc, misc_v, geneve_vni, key);
> +	spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS;
> +
> +	return 0;
> +}
> +
>   struct mlx5e_tc_tunnel geneve_tunnel = {
>   	.tunnel_type          = MLX5E_TC_TUNNEL_TYPE_GENEVE,
>   	.match_level          = MLX5_MATCH_L4,
> @@ -359,5 +396,6 @@ struct mlx5e_tc_tunnel geneve_tunnel = {
>   	.generate_ip_tun_hdr  = mlx5e_gen_ip_tunnel_header_geneve,
>   	.parse_udp_ports      = mlx5e_tc_tun_parse_udp_ports_geneve,
>   	.parse_tunnel         = mlx5e_tc_tun_parse_geneve,
> +	.parse_outer_key      = mlx5e_tc_tun_parse_outer_key_geneve,
>   	.encap_info_equal     = mlx5e_tc_tun_encap_info_equal_geneve,
>   };
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gre.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gre.c
> index 579eda89fc76..1a3d329408f4 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gre.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gre.c
> @@ -3,6 +3,7 @@
>   
>   #include <net/gre.h>
>   #include "en/tc_tun.h"
> +#include "fs_core.h"
>   
>   static bool mlx5e_tc_tun_can_offload_gretap(struct mlx5e_priv *priv)
>   {
> @@ -89,6 +90,35 @@ static int mlx5e_tc_tun_parse_gretap(struct mlx5e_priv *priv,
>   	return 0;
>   }
>   
> +static int
> +mlx5e_tc_tun_parse_outer_key_gre(struct mlx5e_priv *priv,
> +				 struct mlx5_flow_spec *spec,
> +				 struct netlink_ext_ack *extack,
> +				 u32 key, u32 mask,
> +				 enum fs_flow_table_type fs_type)
> +{
> +	void *misc_c, *misc_v;
> +
> +	if (!MLX5_CAP_FLOWTABLE_TYPE(priv->mdev,
> +				     ft_field_support.outer_gre_key,
> +				     fs_type)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Matching on GRE key is not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	misc_c = MLX5_ADDR_OF(fte_match_param, spec->match_criteria,
> +			      misc_parameters);
> +	misc_v = MLX5_ADDR_OF(fte_match_param, spec->match_value,
> +			      misc_parameters);
> +
> +	MLX5_SET(fte_match_set_misc, misc_c, gre_key.key, mask);
> +	MLX5_SET(fte_match_set_misc, misc_v, gre_key.key, key);
> +	spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS;
> +
> +	return 0;
> +}
> +
>   struct mlx5e_tc_tunnel gre_tunnel = {
>   	.tunnel_type          = MLX5E_TC_TUNNEL_TYPE_GRETAP,
>   	.match_level          = MLX5_MATCH_L3,
> @@ -98,5 +128,6 @@ struct mlx5e_tc_tunnel gre_tunnel = {
>   	.generate_ip_tun_hdr  = mlx5e_gen_ip_tunnel_header_gretap,
>   	.parse_udp_ports      = NULL,
>   	.parse_tunnel         = mlx5e_tc_tun_parse_gretap,
> +	.parse_outer_key      = mlx5e_tc_tun_parse_outer_key_gre,
>   	.encap_info_equal     = mlx5e_tc_tun_encap_info_equal_generic,
>   };
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gtp.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gtp.c
> new file mode 100644
> index 000000000000..19c9bc1a30f5
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_gtp.c
> @@ -0,0 +1,36 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +
> +#include "en/tc_tun.h"
> +
> +static int
> +mlx5e_tc_tun_parse_outer_key_gtp(struct mlx5e_priv *priv,
> +				 struct mlx5_flow_spec *spec,
> +				 struct netlink_ext_ack *extack,
> +				 u32 key, u32 mask,
> +				 enum fs_flow_table_type fs_type)
> +{
> +	void *misc3_c, *misc3_v;
> +
> +	if (!(MLX5_CAP_GEN(priv->mdev, flex_parser_protocols) &
> +	      MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Matching on GTP-U TEID is not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	misc3_c = MLX5_ADDR_OF(fte_match_param, spec->match_criteria,
> +			       misc_parameters_3);
> +	misc3_v = MLX5_ADDR_OF(fte_match_param, spec->match_value,
> +			       misc_parameters_3);
> +
> +	MLX5_SET(fte_match_set_misc3, misc3_c, gtpu_teid, mask);
> +	MLX5_SET(fte_match_set_misc3, misc3_v, gtpu_teid, key);
> +	spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
> +
> +	return 0;
> +}
> +
> +/* The driver offloads no GTP device so this only matches on the wire */
> +struct mlx5e_tc_tunnel gtp_tunnel = {
> +	.parse_outer_key = mlx5e_tc_tun_parse_outer_key_gtp,
> +};
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> index 33911e72d20d..a2685ef5a35b 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_vxlan.c
> @@ -5,6 +5,7 @@
>   #include <net/vxlan.h>
>   #include "lib/vxlan.h"
>   #include "en/tc_tun.h"
> +#include "fs_core.h"
>   
>   static bool mlx5e_tc_tun_can_offload_vxlan(struct mlx5e_priv *priv)
>   {
> @@ -261,6 +262,41 @@ static int mlx5e_tc_tun_get_remote_ifindex(struct net_device *mirred_dev)
>   	return ifindex;
>   }
>   
> +static int
> +mlx5e_tc_tun_parse_outer_key_vxlan(struct mlx5e_priv *priv,
> +				   struct mlx5_flow_spec *spec,
> +				   struct netlink_ext_ack *extack,
> +				   u32 key, u32 mask,
> +				   enum fs_flow_table_type fs_type)
> +{
> +	void *misc_c, *misc_v;
> +
> +	if (key >= MLX5E_TC_TUN_N_VNI || !(mask & (MLX5E_TC_TUN_N_VNI - 1))) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Tunnel key does not fit the 24 bit VNI");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (!MLX5_CAP_FLOWTABLE_TYPE(priv->mdev,
> +				     ft_field_support.outer_vxlan_vni,
> +				     fs_type)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Matching on VXLAN VNI is not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	misc_c = MLX5_ADDR_OF(fte_match_param, spec->match_criteria,
> +			      misc_parameters);
> +	misc_v = MLX5_ADDR_OF(fte_match_param, spec->match_value,
> +			      misc_parameters);
> +
> +	MLX5_SET(fte_match_set_misc, misc_c, vxlan_vni, mask);
> +	MLX5_SET(fte_match_set_misc, misc_v, vxlan_vni, key);
> +	spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS;
> +
> +	return 0;
> +}
> +
>   struct mlx5e_tc_tunnel vxlan_tunnel = {
>   	.tunnel_type          = MLX5E_TC_TUNNEL_TYPE_VXLAN,
>   	.match_level          = MLX5_MATCH_L4,
> @@ -270,6 +306,7 @@ struct mlx5e_tc_tunnel vxlan_tunnel = {
>   	.generate_ip_tun_hdr  = mlx5e_gen_ip_tunnel_header_vxlan,
>   	.parse_udp_ports      = mlx5e_tc_tun_parse_udp_ports_vxlan,
>   	.parse_tunnel         = mlx5e_tc_tun_parse_vxlan,
> +	.parse_outer_key      = mlx5e_tc_tun_parse_outer_key_vxlan,
>   	.encap_info_equal     = mlx5e_tc_tun_encap_info_equal_vxlan,
>   	.get_remote_ifindex   = mlx5e_tc_tun_get_remote_ifindex,
>   };
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index eab4d5417ce2..4b2794009a97 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -2787,16 +2787,19 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>   		if (err)
>   			return err;
>   	} else if (dissector->used_keys &
> -		   (BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) |
> -		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) |
> +		   (BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) |
>   		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) |
>   		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS) |
>   		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) |
>   		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) |
>   		    BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS))) {
>   		NL_SET_ERR_MSG_MOD(extack,
> -				   "Tunnel keys are only supported on tunnel devices");
> +				   "Tunnel keys other than enc_key_id require a tunnel device");
>   		return -EOPNOTSUPP;
> +	} else if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_ENC_KEYID)) {
> +		err = mlx5e_tc_tun_parse_outer_key(priv, spec, f, fs_type);
> +		if (err)
> +			return err;
>   	}
>   
>   	err = mlx5e_flower_parse_meta(filter_dev, f);

