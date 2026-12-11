Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001828;
	b=RRzA0adab37C/KzxUIpjjJ8MnmuhTY9G6VOK+91JfK11h72ANUEPOiOil8Z+Dj2zEC3F
	 Ns6gcp/BpG20xZP2RWYbjzA4vBRPmXW6hbrL0MsTWs9H8ESAs0E+9HjB5Z3P9VoVxP6DF
	 a7N9N2eyM9rStPxRwRS2HF2lj8CBPAehd/LpGNyWmon3tF86Heh5EsSuRRNjoczuAP6DK
	 iJCO8R26m7ysQ5gmfPW668VzkQJuoT162CzXTjj4Gj+C4DEYtys696WR7vgncyhYawHt8
	 UGgTF4ikXcdRsG7at/FxXxZF+VeNwB84VuWWWZa8AGXUORhF55BX/oO03r7CyxudgkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001828;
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
	bh=gTzPaPqgzWqNDqrL9PVxRJO7JNMWJVGhvKdc42g53nE=;
	b=kOYMWXU7+Vl1HEGEij86g6lMcZ9bN3jnQu1TwS/qKRD2XXxNE7nKMMCvcQ1SxVC5Foo8
	 /kgnC8u4w2+XedGzEHg4ea79ASjtThaKsD+fNFOkD1g5z7yMnNo0EZE/97SG8w8OG/wbx
	 dznu7Xl08WWjsl8eEuzztPa3px75qCqi0b+yqaddubrt40Hxb7G2bcAT13zsKLUKKNYOS
	 RPMVLVd4ym3ToynCvnZ1MoPlEP3vUvTH5cZ7UvwTZqrp5MD5f8ZUoodH9YlkOGH6FkWKd
	 h4IRPosv8EhVcP3oT+WrtWBAcR7QB2Ezi74gbrAGmOFpSackJW5SQxnUbGvCA1vib5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ebBcvfxW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.14
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013014.outbound.protection.outlook.com [40.107.201.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39BB606A31A;
	Fri, 11 Dec 2026 15:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A39BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ebBcvfxW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CfUeXA3w2nUrGRi+engr+/yolIUnPkjlp4iqGv0GbWzEeDKcaW7k4SgdYE5DhODlyVPywdx+HmTv88KjRsWhhdzmJwszlVVkaNscJjkO/737HaPKtaw+EZf1LPJeroyYZ/0aYoqEjTvQ5kmHiV/U1elO31K9ZjOUl7JBmgFUVrxZPDiL7j2rjUhqcyKQHGXCL7Tom+aItIb5WBgA0CIpsClfaYI9bn7l4PfEbbuOelaFhW2tpIJXmT9FSNWRs6BhCilcRcjRmXRJVwlhpWfrvCpjYXA0qarx2lxnpQGUHBQErQxNRFNVPVeAufLE9sP/EqB415lIfeIZBeIpBLjcvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gTzPaPqgzWqNDqrL9PVxRJO7JNMWJVGhvKdc42g53nE=;
 b=XHP21leF8iWUYACy7luur2eaN3mNrAjytv1oYLcEGQRWLr5hxOeScYjPCTSmWRCkhrRZp9W81pv3BkuaYrPyZ6VcqiTsxbVQzUCJECqQTJsbwdFJFv9/LXFFfBHI/nti8bRes07033NX+TUqMTXZXCSH6v737SJ9RMmNxnIsbUyS34ZMZf2sLqb4Sppy/nYNgC4+wQA2Ww1MnocUWUbute2DrB7lT00RafyOjwLtBjFlig8q787VNWmeMJQpF4s751okmMqR+8fmHAXDV3PRGURjOAyaAnauMw0CgCci/DftkgR+5fklyoHUUnneuJaeFTCv6ACEEir2jjsOaastkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gTzPaPqgzWqNDqrL9PVxRJO7JNMWJVGhvKdc42g53nE=;
 b=ebBcvfxW4yo/bcq5twcNBA2gtLGNq6kJCeygzPTSiAcw/81tN2D7RLQUALRma2mWbzRBRbkxX8HXZRlDEdTjs5OwXrcR4+kwXVvPdV3hy6JxjmXnH1b3PupKBqPv4fLdpo9HrFAuqc8Ub/FqwG9zVFDLHeXnwC8vDh/mlxm/ai7lyrKRkBRrLuwFedy2mQ1iUNPVY0Eszb1NE5jLPUD3LvfPlhhJl7FELJQ8FNz5z6036oB0zl4vuBW/La8Ors27Bv8+gdY3wJe/6VUKzVUNx6ZSyEmMpgZrsG/Z8KnyNcwcwD6iPAW7YxXndqp36WXwLQ8vuRwvJ03R0qc2nJZ2ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:10:22 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 15:10:21 +0000
Message-ID: <f2b3bdd7-471d-4d86-97e3-35dd49d2e57c@nvidia.com>
Date: Fri, 11 Dec 2026 16:10:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 2/2] net/mlx5e: RX, Count frags freed by XDP on every
 path for legacy RQ
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, linux-rdma@vger.kernel.org
References: <20261210192746.3190572-1-bjorn@kernel.org>
 <20261210192746.3190572-3-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261210192746.3190572-3-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0212.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::11) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|CHAPR12MB999224:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e856f82-5296-409f-17aa-08df5798e030
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|5023799004|4143699003|11063799006|18002099003|22082099003|921020|261022105027099003|261102123227099003|260925021911599003|56012099006|260925022911599003|260925021311599003|261026121527099003|10067099003|261028144727099003|261021135927099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	n/gPIUZkrXYua41OzftwwTPACswGCtixfnOtU7SQrd54HuvMebTsK+CBgDfJ8/JyCINi7vF4ztHzRktwVUIJMj8Y7npoGnidHxO0/+8QOY1P1HTGSw/7AvGMkvBAA7l6a+YjSOmG+JvAHSfVFoyltOmQkl1Qo7/2lr/x6dn++R66w0Tgijz4neW8/HQzug9BRoMxkjOaEynLUv1tJaTC370IWF8EXqS2da5XYkfw/Rd+EC8lviQjK4HEeKSP+c8/GmxSuWFht3TESWQ5Dmx1j9PaPujl3nzvfve/JO6njOLCLngspZ1siHVK930SXzoYLui3IREuTruvhQlN/rSEBxWrV18BsS30m6AbHaFBQLu7Dgm8CmSAmiBmj6pmhwQg5vkReuF1kUVELLZ6KJY7OWKZHfgIME033mKjayjEnf/lOH1lxkEVTsQjJ+Ev1pi1MHt1ORO3NMjx3EbKRzmH+zpmXFVRxJbecizJoD/ZG8Ouu11ATY0kN/6DsvAEyfabnljdWNS/L0we8+5/y3Cp+VLmQyVyc54wgSjr7wo9/ErAosgXR4RxvhAAhe6+7QV2dajGt5RRIZy5mfsgjevYnku4Q9qlI7lMgJuscRlBfh2cZszo+Jr/0w0TsExBFdHbFY9xqfMPB6YEJTmHHW9T9aIggZW4d2PEA2yYM3jeAvNnW0sDoPLhiz9upqJH/1sgoxY6NtIqL/cfVWSts2nXUw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(5023799004)(4143699003)(11063799006)(18002099003)(22082099003)(921020)(261022105027099003)(261102123227099003)(260925021911599003)(56012099006)(260925022911599003)(260925021311599003)(261026121527099003)(10067099003)(261028144727099003)(261021135927099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NzN2QXhrZW1ydmVpM0JibjVtKzEzUVhHVC9WeHI4UHF1aUwzaEhMMDJlSjZR?=
 =?utf-8?B?TlRqTnhjLzU2V2hXem00QWZrMjdBektxVUp5SzJHUWF5Q01BQUtvSGlxU2hw?=
 =?utf-8?B?NVlYUlJqTFJHMTJwb1A0K0J1TEZmVjQxWWhON21oOGtxRVZQRCtnQjBiUlUw?=
 =?utf-8?B?eUlOUy9vVEhzaGVwNU9YNFJpdXEzUlpGVkZvL2Y3OWd3VkFiejgzbHRJa3VY?=
 =?utf-8?B?cGVFOFExVkRlQUZoekJxU1IzbFlpWUdWNjh3ZkgzK283YXlKd1p5L2JwaUt1?=
 =?utf-8?B?b2ZZMkRnQ2VxNUxWUXpydnkvR0NBMWxTSlpLN1JjTWFISVBLRGNVVFFFcWNI?=
 =?utf-8?B?MHQ5cWJLVG4xWnJIWmdRMDFPbGYwUXFyOGJoR3FMcENEQXhicDN3ZG1MVStL?=
 =?utf-8?B?Z1UvZ0JaLzdkUmlzS0krVUE2ZW9UUEk5ZU96Z2VKcDFmcnRIckR3OWwrWnhv?=
 =?utf-8?B?ZExITlRKZ1pCYnpTNmFsd3NhbFpsRFVkVHN0NkRla3Y0bVpPMDFYRy9JbURF?=
 =?utf-8?B?T3IxdnBFT0lCQjRXalFZdFJqdmdLOWJOU3hGM2RwdkFWOEVNYkpnR1hMZit3?=
 =?utf-8?B?WXh3d0dJNjIwdzRFRkJyUXMxSVgzaURXVFFYN1o4ZU5aZWN6dHZJRGFaOUtP?=
 =?utf-8?B?UUFsRW9mSFA0VEFCZEJCQUwzTDVDbG0wcDl4akUwT3BXQzN6NjBSK09tQ2Z0?=
 =?utf-8?B?TG1xRGlVaDA3OEdSRHRXaS9vYXAyT3RKMkhIN0hkVEZYZldzSW12TmZTYVRE?=
 =?utf-8?B?bkROaU9tM1B4UDFBbVJVbWFjQWVGQWhOa2tnVXYyMjM0dmE2OHMyR0xtUzVw?=
 =?utf-8?B?SVJrU045NkVxcjQrOWpXL0NCTWdldDRxa3NJTEw5d1FXVy9FR3RQckFRZTM1?=
 =?utf-8?B?N3EvVCtmM0VOOHlwN3lISlBLakNxUnpXK2tsTnlLZ1RkNWxBYkNLSy81UGtR?=
 =?utf-8?B?MGVCOTAzdUxPeGRkYk5nOWJqOTFYNk9WeWpnQThKUjhRTk5GN3d0UDZyMTBt?=
 =?utf-8?B?Rno2WVUrU01QSmowMzRta0x5dlBBZzV0Q3dkcU5UYVRhSXA1dloyREVZazU1?=
 =?utf-8?B?S2ZaSG9hV0Y1Rmk2MnZSNXZwa1JzK1ZBZ29QNjFWSHFJWUlYeHl1Z0ZIVTZn?=
 =?utf-8?B?UjMyZmZMdVVyMkRoRDc3TXVMMUJZb0FmU09la3N4OUVlY2syNC9zeTFzdldC?=
 =?utf-8?B?b2pFU2dxTHdYU05aZnhiNGxUTUN5R2JrVDc2U1laRFpyQjhBb25jTGFMQ3Zr?=
 =?utf-8?B?b0lWKzdUaGVBc0E3ZE04Kyt0VUpjVEprZFZ0WThZWGZUYlVNb1NpNFIxS3Q3?=
 =?utf-8?B?dmlUUEQ1Z2R2cHY1YWI0U1hDeEdZL1ZrMWg2c3d2ZDlGTEM1WmZ0eTJSVjNK?=
 =?utf-8?B?R2pqTjBScTlabmRibm5ycFRNNnE1SnpFSjZkVGQySkZKMHFFRysrQUlvNCsy?=
 =?utf-8?B?SjJxYy9RQXhxN0xLR2pmSjdSMFdaR3gyVXdEbjF5blRZU1hZYmpBdlBYbzVi?=
 =?utf-8?B?S2NNcjRFVEh3WFBSQlFPOVJNbHFaR3FFSE5hbW56eTE0NFAvbnU4T0xKb2hr?=
 =?utf-8?B?dy9OTkc1anByYTRkdmxZK0lkdmV4Vy9ZbEV3cVFQMGkyaHhXcjNiT3B5ekVl?=
 =?utf-8?B?TVFBc2xkaEQ3Z2hsQVhWdFlDZThTcURVMTgwcjNHLytyWjVxOHZkbTFMcHpB?=
 =?utf-8?B?TVAyU241cmtBODA5VjlybURMOWJTWUE0U0kwWllsRkgxNW5vNjlYb2NzSVpF?=
 =?utf-8?B?MC83Y29PRjRETHgzbVJzYjhCR1lnQlBWYUlVYWpWcTVhZXpEL0REMzkwQUNV?=
 =?utf-8?B?bGlPWnVvYUNmSG4ySWRYUVNwTDdTTFZUYi9WMzEydHdtQms2a2dsOVhtZHVu?=
 =?utf-8?B?ZWw0T2liTkx4Q09hYTJxZnFFdXFHVUhlanNPcDR3WFpsRXFqaUhDQ25hejhx?=
 =?utf-8?B?c2ovMTQzcHJZSjlZd3M5enFWQTM3aGtabytzQUNGUHR1YVBJdDk4WWRyVk55?=
 =?utf-8?B?MlFlc0pwd3FkMHpPSXpybk1HbjE3bzhLekticmxZWHR2eG5OOVlPNi9QbUcx?=
 =?utf-8?B?RTB6V3crZXRyZXNqNHplOE42ZjhaM2Evbm9SdS92bFFHejhHWm5rcEVKM1dh?=
 =?utf-8?B?V05wcUxoKzI0bDlQWG0wSjhGczZiaHBKMnFPZnBjRXBqZ1lJWGZqVGpabDc3?=
 =?utf-8?B?TmFBSy9SMDlHWWlxWmpwSThwWEpmOU5aZmR3YlRoUkt1UUNkNng0VHA3ODNn?=
 =?utf-8?B?VjRsdkhMR2Z4UTF3T2l6Z0R6eVFsRUdtamhXcGY3QzVsTmxMc2QzbFpLNTlY?=
 =?utf-8?B?Um41OXNWZnF6ajBScmJQTXdhTGd6NWNoY2NkSzlsMUxkUmlBMmJBUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e856f82-5296-409f-17aa-08df5798e030
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:10:21.8661
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QKJXWU2/xqvfJ2v2Gj6bPF+zznYaZOfIk0FOW8FduAt8S/7Bo6VWFu6Bx4qG37EFzkhiCXhCQWrOniQuYnBZUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR12MB999224

On 10.12.26 20:27, Björn Töpel wrote:
> An XDP program frees frags of a multi-buffer packet with
> bpf_xdp_adjust_tail() or bpf_xdp_pull_data(), and each freed frag puts
> one reference of its page. The legacy RQ counts the frags of a packet
> only when XDP transmits, redirects or passes it with frags left, and
> drains the rest of each page's bias when it refills the WQE. If the
> program then drops the packet, if its transmit or redirect fails, or
> if it cuts the packet to its first buffer and passes it, the refill
> drains one reference too many. page_pool_unref_netmem() warns in NAPI
> for each such packet, and the page leaks.
> 
> Count every frag of such a packet, and when the packet goes nowhere,
> put the frags it still holds, as XDP_TX would. Do the same when
> building its skb fails. Drops that free no frag stay as they are.
> 
> Found by an AI code review agent, in its review of another series. On
> ConnectX-7 with the striding RQ off and MTU 5000, a program that cut
> 4500-byte packets to 64 bytes and passed them warned in the RX refill,
> and 29 warnings on the serial console stalled RCU into a panic. With
> this patch, cutting or pulling and then passing or dropping gave no
> warning, also at 5000 packets/s, and plain XDP_PASS, XDP_DROP and
> XDP_TX work as before.
> 
> Fixes: 6f5742846053 ("net/mlx5e: RX, Enable skb page recycling through the page_pool")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---

Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks,
Dragos
