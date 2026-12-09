Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833544;
	b=zNYk+PTng2SCrrWYU9Dx5rOTslmacjK4E8+kSmUxgdSBaaTRgnJcuKcEMiuCZbqh3Se2
	 v2+HjAygHTpZKZrr3niI5HfhMGX1j1ioerkUGxI7vdWDYgpgzMHszQl2da+e3G1cJX4le
	 r/4/XO1TIOjDaTFkBKQ2hz1fXc5BLqQqzvdcsN6CAXtVK3Um73TUXOJehN4HyvH/y6MH0
	 UF3gaWgbCeFvDI+PIBnDt1HNmZQQJF+9klXwCHiuoaaN4Z5S5qcSMQY77g3bdD8s53eLM
	 +/n+z55NaQ3Q+6tcZPuNiX3WE/do5rLlnIPtREOiQRLSSkONUZnYppiBo0S+BSvgAmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833544;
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
	bh=anY6pD81Ny/DXCchD+1LC3wGfpqFgCEFWLhPkQjFyqc=;
	b=ywA0UBW7jrAhmD6sq+KZeU4gs/62wzruowZQ6YoMEpBrArvLU4GhZ2EsRzKZN3d0fnHJ
	 9ImIFQ/LuRom3I9w9jDOVz9sSo8TZanqUPGvTCz0ZgOUhZi/tqKPRaUbjoVb6DYVA5CSP
	 nPe23K9FkahS94ja0b42Ud9ukcGwBAtrajoMmXAbDOObNsnBWKougX2ymhnLDfvUMgk/z
	 zInJtr77Eo9UEllvJ+A6X9R55foYHvpeskeJsNPFWdnGvorPS0J+iRmKbJPCs+ETgMsFb
	 Fq1lSnoq3xX3yVQRYc3kSvOnRQJis0cxr46bUdwIFPjSs0Shf486o125EnTLPXM084A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pBlkZOmq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013050.outbound.protection.outlook.com [40.107.201.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1133B606A32F;
	Wed,  9 Dec 2026 16:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1133B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pBlkZOmq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DoUW28mrjrfUv7Efm1GQ+ge8dTkgV8zwW654xrGTLgrs4l7qad03r1GkEeEydsVVky8boh6TSR7xJnbqV0CIHpVfsAG+ESEHpEomkBeok00KIrOHd2tVj/cl/MOuS/xBYS3Sxh4Nkm2jhJ1oMuL5jRMdyvVTb2Z4CA7kMyFjwcvYdb6Xk+Mb007G7GsvQyC0zNQDspteflS5cRH/lE2DASCbhC/lbCY7iEHzm1uAJsi84hOTBqh+jdp7mXS6G8Veu/41+kwIZ5fqQG00aqeuyQ0VTbkuZj1wyc1AJLhvAAVPUBQBT50bOI+xDTuL9sAdFNkWNkaqU5eXAl+F75miNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=anY6pD81Ny/DXCchD+1LC3wGfpqFgCEFWLhPkQjFyqc=;
 b=hsONu9XwMNu1wUazs4eofsReehe/Ses3NvaIuzqeW+MPrqh2rLOvYS/ZhhJia9Sk/DNIWIRl0BB0Cec5RhrXyQYYIo3NZuQ/ojEh1gmJmukyLX13tmZ+ubM553wlk6Qasr9mJUM2xXyu4x0cOmrz1Z8yHPP++D9I0ZJX/GLhXwxGAW7pEzRKG9j6hkWFrVFsJABJ2m3VFnyFavoh+9QIavdKtlu0D/N3Ecq3FrW7YRCwMHBgL1P7LzuJ+OdTyXEa4ffNFmYKC2YcHsej/mpxnMVpbzS52pZoB0ygXaNwhS6OllEpnhZb87CXz3aDFA4ppZoZv5nXzrQIoRRVkLLHYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=anY6pD81Ny/DXCchD+1LC3wGfpqFgCEFWLhPkQjFyqc=;
 b=pBlkZOmqyNlHbOoi+vRmUgg6ZLqL1DFGTAswDs2o+73ffvluvSwv2rU2YOaoL0R+2A6usEnz6jZpbCfx0rdgx2N+GM6KIaTY8HdYhN8Oxvgkcpuu1a3T1m9vYFTQ1Vj7cBNPuaPpJ/oQDbljOCocyNfL+AfEVD6ejcXDyoXJ1BQ8q1BSEk78eEJVYlONQfZsnm3goBaW+1aWd9dEs6Hva1bm7DZ58+VlFKusHv1OH6L9uxCQsNoLsVHmojgBzeICP4YG+1+tC5/pgm2H6EF8Ir1fyPG7boi21T4383UARgxD8Rl5OtrC3e2AIkq2BKkgkHsGvObTzzDf4Q909UAWww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by DS5PPFB297DAF97.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::65d) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:25:12 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:25:12 +0000
Message-ID: <709aed45-9040-465c-9626-e3522038a385@nvidia.com>
Date: Wed, 9 Dec 2026 17:25:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 12/15] net/mlx5e: Release XDP-only pages
 earlier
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
 <20261204162723.755897-13-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204162723.755897-13-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0444.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::6) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|DS5PPFB297DAF97:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b0f01b0-3889-43b0-8416-08df5610fff5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|4143699003|5023799004|56012099006|18002099003|22082099003|921020|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	JG389hYvvyaarYrQJONjOB/m7dbrsspn7ST24U+1dX3LLTPJ+txpiWz893grgnOUfNesXn+GzEaOKqlYQepZXOozUauQ+cYE0zA+1QUzhclhXVVIVOS+2najP71G4SpjffcO+yaKuWck8Ho19V6+fa4W5ICk5TWzQOn1wXf0QT5X6cgvqy+MSZ9JKPdNaliTOQMLV0pDLmprjjln2qfV0myIHevOMmWP84Ud94p9TAG7vK2PNAS0lxDyybCHHk8gVnpFjQT/TrDvVXoJQxjQVWNGxK5kla3KD+3P27xAdq+LTfe+9vktr38ENTTHQC4mke8MAM4yEsOavTUQVXdMOkp4YIuMHbuaMdfYdc7IGAQuU33UBAjV51DifaFulizCp/4RVgXMcvopOCaRFpx8vpndjUQxPLa6R+3rmntTSWFT1mVNhy7gei/16FIY8C9cleyseMAN4qJ9tbgjdq57Ze856B+sWYMfdKSzh8PEZ9K2BFs0qIsblOVZMqAjAQdwqth/5tzbCkO16CFOwzwR+rwYMmNfPnoNg6pbHbBsoVORc+sL977uFg0oVWI5FnSU5NDXO2gtkoRa8/sWRapTIaTyyyYHImJ4GNDgPzBHdcIzgfo2izWddYpVQXQbetEfquysCxD39+gwe+0sWkabVr+JlWaO5gcHXatRENwwLyXGLnvCLAY1uh4q/oZ4Hyq4yq+JThV1kdrPGYhP1sdCcQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(5023799004)(56012099006)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T002N0hFMkl2SVZuZElORXViUUNtcHlTSjFmSTA1TlBoamZvNnJIRk53VVpD?=
 =?utf-8?B?TXlEbmF5NWFaazE5VlNBbjNpcmxqVXRoT2hQeVIzUXFqRVNpRjMwSFIrbTVk?=
 =?utf-8?B?UmV5bWROV2I1d2QvbmtVaHE5NlZORXRkc2FpL2N5aGxLRUNRN1orM296QW5U?=
 =?utf-8?B?YVJjYmFoL0dYM1JzcXArTDBDcHZPQTRRMWJVcmlsMTRqZTJleExPVHRGMW5p?=
 =?utf-8?B?K3Y2bCtiMkFpQTZlc25WNGU5MUhwdGdCMmpaVWkva1Zyd0tHOXIrbzlqY3RP?=
 =?utf-8?B?UVNiM0JpNndwd2owYS8rNkNZZERiT2drc1YyU29aWEtoZ2t0a0I3c1FUYXVj?=
 =?utf-8?B?RXN5eWViUlprMDlBeHduWE1XSzdYZWFyOEpRN1VjdzRiaFpjZXJZUHkyVVQ4?=
 =?utf-8?B?bVVUelFlRVo0RFNnc0hmRThtY0JyMHQ3ZFRPc1NwWWM0WllPYnVYcnU4cXhH?=
 =?utf-8?B?bnlXd0hLSUVjZnZHcmhhMXNqU3BrTlhVb0NRK1lCdi9PRlM1Y002enVxNVFq?=
 =?utf-8?B?L2Jqd01OaFVDSmlBT090aXVSZSs3NWIvZEhhUGZoT0ZLaHFGakRDMGZobUt4?=
 =?utf-8?B?dE9neityL1JhWmlwcnZTNy9BRG5mbUdjQmY5a0NhSkg4cHFMcmo1dVZLdFdS?=
 =?utf-8?B?VGJDWGZmYmNhaGFwanVXc2F2OUJhb1ZDMU5LK2d3V1RrU3RNQ3NESXpNNWJQ?=
 =?utf-8?B?RDB4d1FXdk1LMjMzbU1FUGxjcVg3VUg2b1BrRC9TUTd0ZFpaT1JhdFNwa2Fl?=
 =?utf-8?B?YWhFQ1dnVTdMdG0yRkl5UGh2MDhac1d6SXAwSnNoa3lqQ2x0cG01WXFnS0pB?=
 =?utf-8?B?czBPUWthcnhOZ0RxWmY3UnRvelRaTVU0S2xpZEFCTENyZGFFWDZhY01lNmVu?=
 =?utf-8?B?UXNibXhjNGgrbEp3alFYbVRDWGRzbkRsRjRja3Q5VkZJUDBCR0Q4aWlzU1Z3?=
 =?utf-8?B?R0pGZkx4alhwYnhYSUtSRStScno5YjBQenVMRFlON1hnK2UyYnFNNUVvamhI?=
 =?utf-8?B?RFREU3lVRk1sdEVPcTdJOFBteVVQOFlpWFJFK0Yxc3Y2cEd5RHhxZW8wdVZy?=
 =?utf-8?B?dzJLQjFFWnFLZnE1MnU2NjhDOUlzdmdBYS9jdVRGcnF4OGpLdUJoTjNwbFFm?=
 =?utf-8?B?Rzl3TXVJWmdHOHJYeXYvTEwvRlJFT3BJUFd0bmU1V3N6Y2VFbXNvVGV2a1Fh?=
 =?utf-8?B?U2RkbFhqdURPaFVlVnZxUXhPa2pLY1FmME9pZ0RHK3dlcWFlWkluNXdRQUVp?=
 =?utf-8?B?L3MrTmtuOExudUZBdkJnZ0Jmdm5tcmNOU2Y2ZTlFOXdxTUZOVWhwYTR1eFpB?=
 =?utf-8?B?TWNiaGU0TkJEZHRIUjRURXpIclhuN3R6ak9wTzhxSlBsbUM2M1dCbGdESkM2?=
 =?utf-8?B?eXRibnFicVVwRVdaUlZDQjAxTG1uSWpQZDBLNHF4ckNuNDk5TnhLUlZXeFpB?=
 =?utf-8?B?aVA2ZW1VZG5xUTZxM0x4eUVVbWtCd29SUTc1U0RlWnQzWWlQdU1xYWZGVnZO?=
 =?utf-8?B?b0FMTDJlL2dpbEYyNGFhdEw1clNCSTBCRWVSSklPMjdpWGtwMWI5NzVBUFBV?=
 =?utf-8?B?ZEdJd3RFNE5aeVpEUHpNVERlK2xnbGMzMXBJazBFaHRDcUdsZGYwTnp1TGtE?=
 =?utf-8?B?dW5JdEQzWHlOV0tFZlBJRUZFamFwNnBCQ2lEVkMrZE9ScHRUajY4OUh5NHNR?=
 =?utf-8?B?QnZRTk9xN01VU0FwdGtzcGdjTVFRczFkME1aNG1UaHQ3dEZQMGNTSSt4NUk2?=
 =?utf-8?B?ZnZWeElsZFB4ckhEeVRRd0NoMjJ3UlZpa0FWb2ZaN1hpOGhtK3FrRGs0YzhI?=
 =?utf-8?B?Q0JJWGtVWGZFcFVkNlZxSWxBTUVuc21lMGFvN3JCM3FUTHk1cWk1bEFRSVJN?=
 =?utf-8?B?dVluZk5Va01DRWwybTJqRUN0UjhlUUVQRmFEZXJqNEc2Kzl4Wm50WWR5YUF3?=
 =?utf-8?B?dG1zdXNPNUtuSlFlaVpQSFpHUC81YllyYTlLUUxxdGpRUTdNQkV1WWtVK1gx?=
 =?utf-8?B?bnVrNjJ0YmZQQ2tJQTlJZDYyaDBJUjVoTnAyVndmSkZZV1YwOHNjYmY0VnRy?=
 =?utf-8?B?Q3BmSEtCZmRtTnZaenRJRlhqNkJhZVlNMTU0WE5ZS2NLL1BLeTBhQTVZYkZq?=
 =?utf-8?B?YkpLYlNKeWpQOEJFMVc3R3lhUHhXS2hFQ1VLb3RvZmhqc2dTbGNoYWd2NGxN?=
 =?utf-8?B?Y1hUNTI5MVFIOGszTzlmZjNjVHFTWFRtRHpQdTBsUG9CdkJTWGRRaGJsQ25r?=
 =?utf-8?B?U3hKSm5JTVc4SzNqbUc1M2IrUVFjNURMRmhWdk1FMEZNQ3BJdkQvSldhV24x?=
 =?utf-8?B?NjVjN0hubi9yK3B5K0l6VGhhazgvaVRhR0JDRVFMbUJMZWNaUWxxQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b0f01b0-3889-43b0-8416-08df5610fff5
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:25:12.5987
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vva9Uv2+PDQduXdnPeR8YKh+9UDA4ycBQ++g7HywhkyQKgc263rG7DK+hbA0/3o3at9lgTYa8EfY8G1+tmCRGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFB297DAF97

On 04.12.26 17:27, Björn Töpel wrote:
> Before this patch, a striding RQ released pages only when reposting
> their WQE, so a provider page returned its chunk late, on an extra
> empty descriptor. The chunks come back without this patch; it only
> saves that descriptor.
> 
> On the linear path, release a provider page once XDP took the buffer
> in its last stride, and let the WQE skip it, also at close. The chunk
> then comes back on the packet's descriptor, as the socket drops its
> references last. The device writes nothing to a page after its last
> stride, so this cannot race with DMA.
> 
> Also skip the head and xdp_frame prefetches of XDP-only pages. Only
> the program reads them, and after the early release each packet lands
> in an untouched page, where a prefetch may cost a page walk.
> 
The prefetch optimization seems to belong in patch 13.

> On ConnectX-7, one core, 66-byte frames offered at 61 Mpps, a program
> that parses headers and an application that reads the payload, this
> and the batched reference drops took a 4 KiB-chunk queue from
> 12.40-12.66 to 15.65-15.92 Mpps.
> 
Could you measure the benefit of each please?

> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
> 
> Notes (v2changes):
>     Changes in v2:
>     - New in v2, from "eth: mlx5e: Let go of XDP-only pages after their
>       last stride" and "eth: mlx5e: Skip head prefetches for XDP-only
>       buffers" of the v1 full series. A striding RQ let go of a page only
>       when it reposted its WQE, so its chunk came back on an extra empty
>       descriptor, and the head prefetch of a page that the CPU had not
>       touched cost a page walk. The message has the numbers.
> 
>  .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 23 +++++++++++++++++--
>  1 file changed, 21 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> index 43a382fcd3ad..a93eefa581c0 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
> @@ -2107,6 +2107,7 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
>  	void *va, *data;
>  	dma_addr_t addr;
>  	u32 frag_size;
> +	bool xdp_only;
>  
>  	/* Check packet size. Note LRO doesn't use linear SKB */
>  	if (unlikely(cqe_bcnt > rq->hw_mtu)) {
> @@ -2121,18 +2122,36 @@ mlx5e_skb_from_cqe_mpwrq_linear(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
>  	addr = page_pool_get_dma_addr_netmem(frag_page->netmem);
>  	dma_sync_single_range_for_cpu(rq->pdev, addr, head_offset,
>  				      frag_size, rq->buff.map_dir);
> -	net_prefetch(data);
> +	/* The kernel reads an XDP-only head only if the program does, and a
> +	 * prefetch may cost a page walk
> +	 */
> +	xdp_only = netmem_is_net_iov(frag_page->netmem);
> +	if (!xdp_only)
> +		net_prefetch(data);
>  
The xdp_only seems to indicate that it is a generic XDP optimization,
when it is actually for XSK. In plain XDP it is quite useful to prefetch
the header for processing (except for plain XDP_DROP, which I consider
the exception).

Also note this upcoming change:
https://lore.kernel.org/all/20261104195241.1883539-1-antonio@mandelbit.com/

>  	prog = rcu_dereference(rq->xdp_prog);
>  	if (prog) {
>  		struct mlx5e_xdp_buff *mxbuf = &rq->mxbuf;
>  
> -		net_prefetchw(va); /* xdp_frame data area */
> +		if (!xdp_only)
> +			net_prefetchw(va); /* xdp_frame data area */
>  		mlx5e_fill_mxbuf(rq, cqe, va, rx_headroom, rq->buff.frame0_sz,
>  				 cqe_bcnt, mxbuf);
>  		if (mlx5e_xdp_handle(rq, prog, mxbuf)) {
>  			if (__test_and_clear_bit(MLX5E_RQ_FLAG_XDP_XMIT, rq->flags))
>  				frag_page->frags++;
> +			/* The device is done with a provider page after its
> +			 * last stride. Letting go of it now, before the socket
> +			 * drops its references, gives the chunk back on the
> +			 * packet's descriptor rather than an empty one.
> +			 */
> +			if (xdp_only &&
I think this could apply also without xdp_only.

> +			    head_offset + BIT(rq->mpwqe.log_stride_sz) >=
> +			    BIT(rq->mpwqe.page_shift)) {
> +				mlx5e_page_release_fragmented(rq->page_pool,
> +							      frag_page);
> +				__set_bit(page_idx, wi->skip_release_bitmap);
> +			}
>  			return NULL; /* page/packet was consumed by XDP */
>  		}
>  

Thanks,
Dragos
