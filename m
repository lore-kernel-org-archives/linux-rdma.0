Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920882;
	b=w35GUOQEccQuV4QAjAhO9h/OvRSD+QZ5rcitr3mAU2v372U/p1/uxIBisDvrBpL7DuMN
	 irDpoRX9/YahuVjCYhUa2J+mg5hDw9STqBGNcjOSYF7somq79mdrbV4W/ASNXENvHIjTE
	 4tnapnaJOXk89as8sOCsT6g7TpMm7abPD5r2/YOP/LJhCI9QQdNeBt+LioP0ZGG1pGMMf
	 gfeqPPIdWNor1fdgniku3Wm9thE7/SebPN3DJbwNCcgOGOskOEEZ5lcBtRl+/oDkTHVtB
	 +9WsJpJ0c02YHtpJRB9ftuQT41X4QwbRbXVLDUSFZjXPc3AKkR7ghJJjXTlUNFSbkvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920882;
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
	bh=0nWdVvbHjqyT8wsROcc+GnyK89sSSCO4EZSYYh09QRs=;
	b=FzkrVFV8X1MYN3fVmfC5X1OHQGgnOHXFLhfnxc8303VuJAKQ1Vly1DJwosi8z4d33EfN
	 jFjqOp9bbZMrMVJikaCXm1UakRH2pbs0PTTN6CtuuvNuZaPNfOipr2CI4R/U5Vx9C2lkY
	 qjN/QfDo/Pw6/cbyGIFr03fSUYi0Ypti81+1l/SQWFNVwEJ8UGvRfEbv/NDcXXlf92goN
	 Ufxvt8RjUiII/DoxgGJ9fpr9YjKkqpulC/gkaSUJz8IZD5T7hpmVuX+NzjTBfS0mtJAtN
	 WWihxLS79jxl5fL2m3I9Cgb0h/oaohLI0w/sd6IDdg3iQ73Dk55p6jvVy/z4GrmiZZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rn6WYEar;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.34
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013034.outbound.protection.outlook.com [40.93.196.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8E7606A31A;
	Thu, 10 Dec 2026 16:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rn6WYEar
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P071MODVHi1xXxCRJGPeuweeDBYDOVduw6mA7uoezQv0aqZGzZfmbxjCCVbGGxLSomdEt36HVIth57PSlnMWb1YpHtSdIe14XBpJNuuDqyFA4dBSkHO/oolrJTjHuGGcoszJ7tEwmQBuKBSSa+ATXhN6ylRRH9Z5KKsZnRyVlY8i/UJJL28eI+cgRlkzbHp+JJO5ta2wqhRsSbwJu3ebukSXR3oeS++I44PVrqtof/fkqYC2Q9t6cFpx3bEaj2Buxdr6CzduR8I7ragd96TKV5Sf1ts4X4uC9U+Hg1DC0SkJiaIKpHBtTri0N3nuhTMxCowg6Y3smKirlXeMMoa4tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0nWdVvbHjqyT8wsROcc+GnyK89sSSCO4EZSYYh09QRs=;
 b=xzsbOmBDui3ZWsdCeMelV2UdKpO9KfkQzOBfoGL+yZlqbA4SHkNR0xdN1z1/EjwPIKt4urVkW4qWLbMeVBnxhA5K3551rPP817LdxdDxecfV6J/l6RSPB7NruXCe+Q2ldp2wZ7Tk9WsGx8G8v61MqthGt98KSlG3Ym316oiH4mvQ39YpTI0GrpgGccyUfz836pDiw+FeBSS/arlQIrCSdZQ0XUENwzAzIx12ttrGjVg13L9V9faxN+xS2393APornxK324G9mWLIOtql2sGL2kMJb8RQL2EWI8KPi7l0kvWpoPKdyBVVpUVwTheJ+OcqKc91u9/o0Ttf+Q+aiCvXyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0nWdVvbHjqyT8wsROcc+GnyK89sSSCO4EZSYYh09QRs=;
 b=rn6WYEarjhie/s/do//PorL33+18ulanpOqEI7APh/riiOZ/qS2LoGTC5sqBM7MrNOTaEpLsHU2IwVovJUGM16KsjGZ979LZ0BANnvnWiICKPUCw6utdE0Yfj7T7/8+tCWAf0zieuZ/W6W6QH/ZVk9D2oTIWNsnfq4ULmqiWpDe5VrbIUzepq54nVYT1Bx4aQLK0Fk5K29zJk4gvrwxw3zCDrKJzW6PdnfoPeChu89TgdpLSp2THlDJmM2YP1OwOozX4eZ284Spi7Gl6LGsUSeUT1r/aVXsJ664pJYiZRN2jUO/UxOVXPh6hUW8nTUQuh3fuOXjrQWq7YLRci7HwnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by CHBPR12MB252449.namprd12.prod.outlook.com
 (2603:10b6:610:33f::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:41:13 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:41:12 +0000
Message-ID: <dac74101-03f4-4469-a84e-0c2320e624c4@nvidia.com>
Date: Thu, 10 Dec 2026 17:41:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 11/15] net/mlx5e: Receive into XDP-only memory
 providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
 Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, "Mike Marciniszyn (Meta)"
 <mike.marciniszyn@gmail.com>, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-12-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204162723.755897-12-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0405.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cf::11) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|CHBPR12MB252449:EE_
X-MS-Office365-Filtering-Correlation-Id: e82f8852-ac9f-4d72-a4a7-08df56dc66b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|22082099003|18002099003|921020|261022105027099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|261102123227099003|261102130727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	MfV3eDyD+Wzm9ABkJiiAiXG67N8NHVMMvYj/N81LzZp6rhLt6bawmrddKByuB2SGoqM4s4+xaMvWtCkeDmPdG5h0G5aMeGxQWo1GiOaD60Eri120p1X+SiX5WsVIHyZfcj/siVXfTzM+xdPAakLQW0Gy2O945sJi3QjlD89PO5Y0ZzgRAtWoFEsCJ16CuQgsQ8n7hGCDnzl7skhv/n8RGS1YTXTeh/HnSlCVm1KBKhdyggVuhFlkrJafg6NMPqiLzs1g3vyxh9ryfSyeZGotC3wV4BGtTFarYH9zzPQ2LFUU+3vKPpQbQy+VO5z9QtMANwrg+7hB6ZV2ls+TlKhSd+0jO7RWBd9ZmOWekXHT9ICJRflFkcRLD7v0S7WFeNFUtodFWg3ZD3N5q0vWloPdHJ8mxVCJBlOQATZZmDH6jUFl/HLNjoMfYWSZbdLBzha+Httm0AOTB63RibKp7Pm3Pf7VcCvbheJ1lFJO1xetQlA98/V5PGd+4HmBvMB0pJxPW+HUDClwim8cbY6w/2h4cmLhK0lhr3pzLy7KjsMWm+R1sQ5xBUyUgtBc4tB5rPQTJ25g2iVWyO8LWpb36PR9iKP9T57ukGdNFUCwJsvqmUfC7Q2l/AhhsUaQD02Qp2+yN0LdAK+5yXTfgfQrX6WKvYKYc+2Avijm5R6O5qBZY/F9XIK0nqyc0Py0T5upYg4rKdaVJoRoEX/sMQB34aDmpA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(921020)(261022105027099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(261102123227099003)(261102130727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?KzdmRkFJQXJIbFpVU3p4bkl4WnBRdWMyTnhiOW1TV09vU2wxOXplcnNNOC94?=
 =?utf-8?B?c0IralczNkpVd1F0N0x2TGRCeWQ4eU1Ia3NMYVB0eWhZZ2cyWnNPYk9sNVhN?=
 =?utf-8?B?c0ZvcDF2YzR3Yzg2OTJjbXF3NkNaaUZ4KzZhcnhmQVN3eUpoZUNqdTZXejMv?=
 =?utf-8?B?L2dqcUNKa1NQWkxJU3ZtWldUMTAwSktGdGt5c2RUQS9HVHdYYXorLzh3Ui8y?=
 =?utf-8?B?QjFpRVFqTm9hb29zZWpTSXFIQi8yRFd2azJTeS9CanREMjNjZ1FJVGhwNjF5?=
 =?utf-8?B?Y2ZlQ0VRMFlBUHFkSWlVaXRFRzNkd2d0a1RRbmk0dDB3SSsrTG9ad3p0T3I5?=
 =?utf-8?B?aGxIaDZINk9GUDZoUTllN1J6NU1kMnp5bEFrdUR3NmFia2tONXhEVFRVSUZu?=
 =?utf-8?B?WUhvR2Z0R0lVUTBHeWh6OGxTT0gwazFzTDdlT0JXUW1HMzBub1MyZ1A5QlJk?=
 =?utf-8?B?akZvZjNVVkRTcFNsWVIzakdkbEJjaitFK25iRUQ5d2tlak1sSTJPOTNqNC9i?=
 =?utf-8?B?ZFJ6YW1ZLzFoYmI2U1crYjUrK3JnbHpCcEZxdTNJelRYSk5DWWlPdjBZUDIz?=
 =?utf-8?B?bTdFVmNqNkZHaW1lcDN6WU80VFZ6dWpjYlRLZVVsQTIydWF3Mm9EUnJtc0Vu?=
 =?utf-8?B?RzREMW5HRHg2S0pzWk1EVU9FYTlqTVJLNHJnNVl1R29aaDdXeS9NeDBqdUJj?=
 =?utf-8?B?MEJIc1oxbnhJQytjRjFGTzRmOG9Ob2xIV0tjdSt2SVpPRm1vdnpITEdYZ2Ix?=
 =?utf-8?B?UEdGMHJ5VkNIZTNKM2Nqem14MlZlNS9oNzV2T2lDb2hMTUdHTWRucEo4alhp?=
 =?utf-8?B?aXk1eERSME00TUt6Y2xveWZDRWZxbDQ4RERvYWNISUZBdzNjd0syWUlUNVJJ?=
 =?utf-8?B?UGxuZnBubnpqOUlHOEVXc3QrR2RsSEQxbUN6cjgwdVFBR0pqbjJqMDNPeGdU?=
 =?utf-8?B?RExuRVpFMjh5WkhmR1lLUGhsK1FWbEtJL2tKak04VlZTVFcvWHM2R2FRbGpD?=
 =?utf-8?B?Um9VMHlzSFRIM3ljbTJyeGZ6VFVuZ2M0eFFORE9TR04ycUtVZzJRaUZPb0NV?=
 =?utf-8?B?ZGxpbTZITDVnQWNhdXZuL3hCNGU4QjJSOEkzU2RYc0lXM3duSmQyd1VRZWZj?=
 =?utf-8?B?enFpb1lnb3ZxRGVudFNBSzN6UmUwNCtFRE1aUjExUjAzampCYzBNek5JMytm?=
 =?utf-8?B?bVlIdzl6VkVEeTVzTzh4V1Y2b0d3VldEdUNyU3V3dmZOcjJOTDB4RVJzbURW?=
 =?utf-8?B?K0NTc3h5VzU1VkFaZWxtN0VkYmJNd0FtcmllY1hyektlWmtzdFpBNk5LZ1FH?=
 =?utf-8?B?QnVlQ0ZHeDhFOE9ibzU3SnAycmhnaityQ1RkWUVUS3NaTUlPZmJiU3hUS2FU?=
 =?utf-8?B?MmluSWJwdWFLeDY2TFMwbTQ5Y3VWazJEY3lEbTBkeGd6UUw5ZmNmMmZhdDhy?=
 =?utf-8?B?WUZkblpWTktNeTRXa0FTbCtDWnVBanhRdEhLYWc4WTNNU0I2REdFbTZWQVBo?=
 =?utf-8?B?clpTTnpGUkgwaWtWa20xM1BIcXl4MlVqMDRTMkF4RkNmQ0h6cm83eHpweFZ0?=
 =?utf-8?B?OTZaVjFEK1lDVkVzZjVEMVpZMnNEWFlneHlYTjZDOTF0ejkzNWY1SkticGdU?=
 =?utf-8?B?Q3RLL1BOSHM2dUphTTZDbjB2K29LWlhlQmZ6WG9CRVFpazdSazVjY0V6Vnlj?=
 =?utf-8?B?b25yZmtVV2NWQkw2eEpWQ2FlbzA4dUFXb2dsRFdkaXhub3lTWWRTZzdIS2Vq?=
 =?utf-8?B?SEkyZGZrT1NRR3lZUEQ3eGdIUXZDM2laQ0ZINjg4OHJMci9zd0JRRGJqdWlq?=
 =?utf-8?B?bmZBVk9jZXdZdy95M2l2ZlgxWlVwc05NUFZxWnV3amNZWDN1a0NxN3hxcWJY?=
 =?utf-8?B?NWhxQy9SMjdwZkxFUXRQemU4bGF5dVdoN1pJR05VNGlzQmRDNjg1R0h1bDFl?=
 =?utf-8?B?NGhJZDdyM01GQXJtZk8vODhiOHJqT1VRU3UwdkR1d0RhN3ZyNEJwK242Umlt?=
 =?utf-8?B?bVJyUTVrMnhEdldDUXdCanBIbEo0VmpSaDdlY2g4U1BXNUNKTEl6dHZlRzZL?=
 =?utf-8?B?ZjN4U0VJVkRsNEEwZkozSEVVazRBbzkzYWE1ejVCaVdiUllobzBLa2tTNW5l?=
 =?utf-8?B?VnVHclRieWZvODE4VEYwRzVuL1hNaEtDU3JnVHZzTmEwSWluaXlTWmJzWnhp?=
 =?utf-8?B?T2pNWG42OHQraEw4amVmV240Z2ZaZHlKQkJGVnNHNXNLVFdkUkdSMkwwRnJV?=
 =?utf-8?B?NURqTGxkSEZFdUlpK1QrWmRjOHdQeVNVemlKaXk4eUNQZEw3am9VR01GQ2tZ?=
 =?utf-8?B?ZENKQU5JSDdqeDRkUzBTWGFHREFtVFpJS0s4ZGtDRkJOeVQ4ZDV0dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e82f8852-ac9f-4d72-a4a7-08df56dc66b6
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:41:12.8239
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZsGUfcHduosZmSx0Bts1gZJO+iVWTK7xOvbcme00ltp1zVm8UWE9gBynTxdoQ7tofzyLsf4MfAoHmJTe4OtWKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB252449

On 04.12.26 17:27, Björn Töpel wrote:
> mlx5 still refuses queue restarts with an XDP program, and its page
> pools take no provider next to XDP.
> 
> Let striding RQs with a program take XDP-only providers, and accept
> queue restarts with one, as other providers refuse XDP. Binds on the
> cyclic RQ fail, as it would spin on a short FILL ring.
> 
> While a queue has such a provider, refuse with -EBUSY:
> - a switch to the cyclic RQ;
> - PTP RX, TX port timestamps and HTB offload, as queue restarts clone
>   no channel under them, so unbind would fail and binds fail with
>   -EOPNOTSUPP;
> - growing the RQs of a device that is down, which would fail the next
>   open.
> 
> A devlink eswitch mode change bypasses these checks, leaving the queue
> on system pages that the socket drops.
> 
> At MTU 1500, the linear RQ puts one packet per 4 KiB chunk. The
> nonlinear RQ puts every byte in fragments, so its head reaches the
> socket only with metadata. A bind or unbind pauses all channels
> briefly.
> 
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
> 
> Notes (v2changes):
>     Changes in v2:
>     - Move the skip of the wait for posted WQEs to patch 10, and use the
>       net/mlx5e prefix.
>     - Let only striding RQs take XDP-only providers. The cyclic RQ posts
>       whole bulks only, and would spin on a short FILL ring (Sashiko).
>     - Refuse a switch from the striding RQ to the cyclic one, PTP RX, TX
>       port timestamps and HTB offload while a queue has such a provider,
>       and growing the RQs while the device is down (Sashiko).
>     - The message covers the nonlinear RQ and its empty heads (Sashiko),
>       and says what users see.
> 
>  .../net/ethernet/mellanox/mlx5/core/en_main.c | 62 ++++++++++++++++++-
>  .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 10 +--
>  2 files changed, 64 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index a76ba297c9a9..74a2ae37a587 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -1012,6 +1012,13 @@ static int mlx5e_alloc_rq(struct mlx5e_params *params,
>  
>  		pp_params.order     = pool_order;
>  		pp_params.flags     = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV;
> +		/* Trap and PTP RQs use queue 0 too, without a program. A
> +		 * cyclic RQ posts whole bulks only, and would spin in NAPI
> +		 * on a short FILL ring.
> +		 */
> +		if (params->xdp_prog &&
> +		    rq->wq_type == MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ)
> +			pp_params.flags |= PP_FLAG_ALLOW_XDP_ONLY_NETMEM;
>  		pp_params.pool_size = pool_size;
>  		pp_params.nid       = node;
>  		pp_params.dev       = rq->pdev;
> @@ -3609,6 +3616,46 @@ int mlx5e_safe_switch_params(struct mlx5e_priv *priv,
>  	bool old_first;
>  	int err;
>  
> +	/* An XDP-only memory provider takes a striding RQ, and the socket
> +	 * that installed it would lose its queue without a word, also when
> +	 * the device opens later
> +	 */
> +	if (priv->channels.params.rq_wq_type ==
> +	    MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ &&
> +	    params->rq_wq_type != MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ &&
> +	    mlx5e_has_xdp_only_mp(priv, priv->netdev->real_num_rx_queues)) {
> +		netdev_warn(priv->netdev,
> +			    "Cannot leave the striding RQ while a queue has an XDP-only memory provider\n");
> +		return -EBUSY;
> +	}
> +
This belongs in set_pflag_rx_striding_rq(). It will also be simpler
there.

> +	/* mlx5e_queue_mem_alloc() clones no channel while PTP is on, so the
> +	 * provider of any queue could not go: its unbind restarts the queue
> +	 */
> +	if (((params->ptp_rx && !priv->channels.params.ptp_rx) ||
> +	     (MLX5E_GET_PFLAG(params, MLX5E_PFLAG_TX_PORT_TS) &&
> +	      !MLX5E_GET_PFLAG(&priv->channels.params,
> +			       MLX5E_PFLAG_TX_PORT_TS))) &&
> +	    mlx5e_has_xdp_only_mp(priv, priv->netdev->real_num_rx_queues)) {
> +		netdev_warn(priv->netdev,
> +			    "Cannot turn on PTP while a queue has an XDP-only memory provider\n");
> +		return -EBUSY;
> +	}
> +
Do check in callers. Note that turning CQE compression on can also turn
on ptp_rx.


> +	/* Closed channels open no RQ that would let the provider check a
> +	 * larger page pool, so the device would fail to open later
> +	 */
> +	if (!test_bit(MLX5E_STATE_OPENED, &priv->state) &&
> +	    params->rq_wq_type == MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ &&
> +	    mlx5e_mpwqe_get_log_rq_size(priv->mdev, params, NULL) >
> +	    mlx5e_mpwqe_get_log_rq_size(priv->mdev, &priv->channels.params,
> +					NULL) &&
> +	    mlx5e_has_xdp_only_mp(priv, priv->netdev->real_num_rx_queues)) {
> +		netdev_warn(priv->netdev,
> +			    "Cannot grow the RQs while the device is down and a queue has an XDP-only memory provider\n");
> +		return -EBUSY;
> +	}
> +
I'd just block ringparam changes mlx5e_ethtool_set_ringparam(). Could it
even be pushed to core?

>  	reset &= test_bit(MLX5E_STATE_OPENED, &priv->state);
>  	if (!reset)
>  		return mlx5e_switch_priv_params(priv, params, preactivate, context);
> @@ -4166,11 +4213,21 @@ static int mlx5e_setup_tc(struct net_device *dev, enum tc_setup_type type,
>  		err = mlx5e_setup_tc_mqprio(priv, type_data);
>  		mutex_unlock(&priv->state_lock);
>  		return err;
> -	case TC_SETUP_QDISC_HTB:
> +	case TC_SETUP_QDISC_HTB: {
> +		struct tc_htb_qopt_offload *htb_qopt = type_data;
> +
> +		/* As for PTP, see mlx5e_safe_switch_params() */
> +		if (htb_qopt->command == TC_HTB_CREATE &&
> +		    mlx5e_has_xdp_only_mp(priv, dev->real_num_rx_queues)) {
> +			NL_SET_ERR_MSG_MOD(htb_qopt->extack,
> +					   "Cannot offload HTB while a queue has an XDP-only memory provider");
> +			return -EBUSY;
> +		}
Should be in mlx5e_htb_setup_tc() in the case TC_HTB_CREATE. This way it
is also locked properly.

It would also be nice to have the `if (mlx5e_has_xdp_only_mp())
netdev_warn/NL_SET_ERR` wrapped in a function.

My LLM suggests to use dev_get_min_mp_channel_count() (not yet exported)
instead of mlx5e_has_xdp_only_mp() because this applies to all queues
with memory providers.

>  		mutex_lock(&priv->state_lock);
>  		err = mlx5e_htb_setup_tc(priv, type_data);
>  		mutex_unlock(&priv->state_lock);
>  		return err;
> +	}
>  	default:
>  		return -EOPNOTSUPP;
>  	}

Thanks,
Dragos
