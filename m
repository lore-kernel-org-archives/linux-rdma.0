Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332134;
	b=4hULMl1ZPbDvk8dbxIQkslGC7G/FLBSx0rONOgUoCrmuefNfxA5EmEdz/iuZUrR1AMJV
	 cOMkWCq1lQxLNRtryle0OZjCrbFG1J1zmgDhVSF950vMG7N82n8CHv3bxGzc31o++r8HI
	 zMwyzsSjOwRQjPjjDlr9cdiO/7j9bS6AOJzll68LJF+i5WoLROVnzJYSI0t0JMT5+xgzu
	 /ZbWqjwQUsGJVlPCqQTdjBZjPXQe2o3pQnAmgozNu9dDj3kRWjnyA7BgfMTGCE9QZXG9Y
	 v/19zIJJTvUZVOO6AL3xjq55+RNeiM3LWuwp+ymxgNto6rxm7eOXn5CzNifIiyAsB5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332134;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CPjOqzTcGZQRwcjuYbkHuSnBEFq/yn3/ydt1nG5RhSc=;
	b=NWP/uLbY0CsEZnZ78Kl1nOlxgGsHqmehMnAlkC9XA3FEDJb/4iN1vfpRM3LCijY3nmz4
	 vHjf5CvWxV6chnHBqfIt36yzZZdLs2N0imPM2Bc+PQYE3lHHQtnLROTGFiXM4g5TOq3+Q
	 Z6ByE940FHTiaWOSjmeITB1ElHWveEK2O7ecTTFuZPGfSnBZl/UEIwqebpRyb89258YnC
	 iYKdVyYRp6mh1jS9UvVCk38tWDm9N2xN2trn+CGKj3Nv7imX4y0G2gKo/Crdu2Pj6doyN
	 GhlT+IbliozQipEF9HS59cyHQTnzHDiL8/9LH0rVHg6HzkNIE7yU0WqGuyP6iqPiQlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IJZbO7rk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.26
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013026.outbound.protection.outlook.com [40.107.201.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A0C606A31D;
	Tue, 15 Dec 2026 10:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IJZbO7rk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u65GnanSL0FNzlIy4iMVGCqaloGqBkMqJ9eQcVJCiUA9IVSdU20EHjYI3g2tfH4+5sG88Xs70hCMRGo7vyeHoy4/eHH6TB/H6UsVdiOu2cl2ecfAMHwnijVz/lGi9s7KHFFCbSO8JBvDy5IEPOl1eHqFIbn0CHLpI40QFhhBcYd5ycPoQsd6Nh+QWVTxqmEgmY1eO8n7vqAk1EWIqhasJqVpW/qdAfYqaj9YVjchb0HLDqRLZb1dGHjAlpmOLuquZTPMri7pJtE1XFr8+1lmakntM+BLXeaacyvyvs33dKFKRlfScbEg8lhAveDt+T4U2YysIeJy2iLBJwHpnOPbgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CPjOqzTcGZQRwcjuYbkHuSnBEFq/yn3/ydt1nG5RhSc=;
 b=ew7ZdX5SWLcC3lifVJU7nPE5AtWdH6E5ro1B/26l9Mce7GW0HNEt13NasbgbbqNCkJ+h7j/e8k/X2mdoRWVvLQoIVt74p3f5xl/j0CYvZzK7Qo4inHV4Q4RUNoF0/ITCUN0/qFo8oTehKsNeN8RGj42JM/HxM4u+bVfwv7q3bFXc0qsYX3GtpnVFsKV52CtPQHAhtLX8wRblG6RmNca+juGUjkGHj7TTv1WtydAmlNe+s7R0BqLFlANo4y2NKvPYJbT5/x2QzyD1yqnwHN66whQzEa+GI30XazOooiRmF537Yc1BayAFbXL0KWDrnVvbJXJKVxL6J8JiFeUw1kLsCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CPjOqzTcGZQRwcjuYbkHuSnBEFq/yn3/ydt1nG5RhSc=;
 b=IJZbO7rkKc/n2E6svu1o5H3Tg0RBza1RLo8C0fzP/d73U3fAL3a71f4c/Rm+eG6YdJoDdO+JjlGVlraWnOgy9LMPb0mTW9CF4F5oGela7nBijcIQqCfiODrTAGzBHj30GcFThzR2xXh5Qogn1EuUR8NKez2lDPF1MI6mDGho2TU4mT6pUv6YFOC9LzKIMK5r7sT/7BYjhRwuRrGdoYUz/jo6c/4EeSLuoGPkjGIcFqsimXUJeSbVEct/jxWcDUWxyr8NsibTgvMMGMhSkTLrk33+OyhLBiFj8GQTPzjd+mqNd2kZTYjZdjp5NG6WhB9m7S5UATnfP10RWXrLSH+jvw==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by DS3PR12MB999240.namprd12.prod.outlook.com
 (2603:10b6:8:38f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:55:27 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 10:55:27 +0000
From: Cosmin Ratiu <cratiu@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
CC: "willemdebruijn.kernel@gmail.com" <willemdebruijn.kernel@gmail.com>,
	"bjorn@kernel.org" <bjorn@kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "daniel.zahka@gmail.com" <daniel.zahka@gmail.com>,
	"davem@davemloft.net" <davem@davemloft.net>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "horms@kernel.org" <horms@kernel.org>, William Tu
	<witu@nvidia.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "willemb@google.com" <willemb@google.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Boris Pismenny <borisp@nvidia.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "leon@kernel.org" <leon@kernel.org>,
	"narcisav.kernel@gmail.com" <narcisav.kernel@gmail.com>, Saeed Mahameed
	<saeedm@nvidia.com>, "shuah@kernel.org" <shuah@kernel.org>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, Mark Bloch
	<mbloch@nvidia.com>, Alex Lazar <alazar@nvidia.com>, Carolina Jubran
	<cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, Petr Machata
	<petrm@nvidia.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "skhan@linuxfoundation.org"
	<skhan@linuxfoundation.org>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"sdf.kernel@gmail.com" <sdf.kernel@gmail.com>, "maciej.fijalkowski@intel.com"
	<maciej.fijalkowski@intel.com>, "sdf@fomichev.me" <sdf@fomichev.me>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>
Subject: Re: [PATCH net-next V6 RESEND 4/7] net/mlx5e: psp: Decapsulate RX PSP
 packets in HW
Thread-Topic: [PATCH net-next V6 RESEND 4/7] net/mlx5e: psp: Decapsulate RX
 PSP packets in HW
Thread-Index: AQHdiODj33+CzZ7JAUyNDRyukJgo3bddEvGAgADg3wA=
Date: Tue, 15 Dec 2026 10:55:27 +0000
Message-ID: <9328f971220fbba4e8b06ae38871d4c350d07c58.camel@nvidia.com>
References: <20261210195717.2766996-5-tariqt@nvidia.com>
	 <179728383304.3136.14225356289982053606@kernel.org>
In-Reply-To: <179728383304.3136.14225356289982053606@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|DS3PR12MB999240:EE_
x-ms-office365-filtering-correlation-id: dea128d5-15df-4f85-e6cd-08df5a99edc9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|5023799004|11063799006|6133799003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|38070700021|18002099003|22082099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261009223027099003|261028144727099003|261102124527099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 PG2Nsvp0d+m6SP2dgpweSGpqv0HaQyBV81Vr+4pB104TbNZuw7cnOW4WhSepeB07HoQ3aml1cV8gYJLl9GtfKw7RraXx79BpfQPQhKHH2uwMGc3ZGRN7MfBJ8pZb6yrZsgAjG7gC6jfA0KvzoPCPl/854skZRRiCabeVs12GZyqzfnS1GlyxNR7ofTgCHkrosrjBa8YDxGb8oF3vlBUUvLGdq7WfRPZ3b+UJhMKrZEXLiW+cF9167cK+LG1LtCFx9QiTJaukeasNttXT4eS+LI9KmPa3KpXkaqKvA6y974CHIsUgzUwGhda5ZqtXNmyw9PQiJw2MtlG3W/mks+iIDqaCQC0SE1XGxwDTvfcbq6rJgPtPBzZTd5Pax/akIUlFot34xuaQsyH3MDTxPu2v2vbwHyoEH67dNLVmSdzEAXxGYqnW3j7E+ch8U0jEfLehQM4HGYXV1YfpC/XWeI1Q40qCk3X9m1rbY41toYUGs8RKxrEX+KBM64Ohz4cYNhVGHq4o1S8VcqFt9szk5bs0H2l+pbg/z2+LXYo6adRzsR7Ig0ymDaogGcSmu7PJqt3vWKZf3JFhtbR4SPHl8wcKRgjr2HeAzGXr5rfQdmvBR1zqxoZZJakFS/3raP5d9nIh4JYSFA+4LpTOfJsuHSPELI5aSHcJzhe3zB5lo7Pouqv4G4HnI88dUKFsdgLJKHnyRdnFiDjlknDe8QEUxujK+BexNaMBk2yfwm6gaK7kpEU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(5023799004)(11063799006)(6133799003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(38070700021)(18002099003)(22082099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261009223027099003)(261028144727099003)(261102124527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dmlsYWxtZjU3MWhrTWJXNmtYMWN5WWZQaUpPaGRHYW4vZmhtaVdJb1J0VG9R?=
 =?utf-8?B?cFZyeHhvck90TmNUZnBGRXhwVC9uLzZzYkh6aTBKc2dLRVdaSGllMGttbmRT?=
 =?utf-8?B?ZzBZdmNiMHh1bm5pWkpINXRhR2lOOTVRNG5aTGwvczFUQWkyY0V5SVhaUUdk?=
 =?utf-8?B?UUNJR1pDWEMvb28ybkFsNGNaUDFaNlBTT1ROUFVVMS9PTnVlSE5MWnFzcHFj?=
 =?utf-8?B?ZjFaZHR2cWtOTnZGb3gwanZqWWUrS0RCa3orcW1LZzExUUYzM0doL0hGbzRk?=
 =?utf-8?B?MmZab1FHTnVmQVl2WkpTb2ROMDhlNTI4NmJhQnllRDZiVVhnbDFYd1pwSUF0?=
 =?utf-8?B?VEFGazFDOVB6dGZsTTh4dVpLS0kvc3FSR3VNeVhyNXVRaCt1YmJua2sxZk9T?=
 =?utf-8?B?TXZuZWJzbzIyWjQxMm9vL0c0ekUraTNxK1htcjFmTWNkbkYycmZ0a3RwSjVy?=
 =?utf-8?B?Y1RKeHBBNEZXKzRFazZ0MXhzczlMcmlQYVl5TllRSEhlM1VLc2V0ZnVzcGxE?=
 =?utf-8?B?VTBScENBQ3Awa0lCWUh6Sk1PRmxZTWRoVmVySjZxWEtDaVkzd01OeWErdUR1?=
 =?utf-8?B?ajlCeVJ2WnFpaEM4U2VUWWZwQVVqMmZkS2pvb0pvUHJ5RWVvNUhVYkw2VHps?=
 =?utf-8?B?YWVNY0s5ZjUxMWZtdlJMT1lMUE1CLzZOS29sL3RhTTNpR2FVZHM1cmlML1lE?=
 =?utf-8?B?dTQzMHpjL3B3ZlR3cHlyZGJOVVR5aHd3a2o1a1pva284MGJVcFVNY0lGNHN6?=
 =?utf-8?B?czJ1cTdzVWc4dWd1K2VUNDd5ZmxLbUJoT1RiVU1TYXFmMW13cmlTdlZKU0RT?=
 =?utf-8?B?QzIvb0pyVkpyKzBaNjdMbkY3MGRBa3FkUDM3eWJnV3RQdDZNZnlKdXhYamlq?=
 =?utf-8?B?SmZwZCtrUXlUSGVBcWxzYnJLenFUaitmNXIrQlZSbVZ3TERNK0Myb242N1ZD?=
 =?utf-8?B?QlkwWkIwdm1JT3FxVUxVUGRHUjBYUG9QZ1lDalcwbk1WSGhKRlBxdHBYY21O?=
 =?utf-8?B?Y1pPem1IcGttNDlVVG1RZEQ0eGxPZFNTS0tFNjhZaGY5cnZnOUk5eXJLQkpl?=
 =?utf-8?B?b3ZMVFFKb2o2eDVlZjlSdGZTKzNXanduVE5QemNpbnR5VzJUV1dDVHFvTG12?=
 =?utf-8?B?bEVlVTRnMG1iYW54TGNlR3c4dnRnMERhVzRxSWVvTVJPQWFUenhYajdQWW1v?=
 =?utf-8?B?R1pIdjdiMEI0dzdEbjJPM2h6R2p3RHNzeTdqSHJvaEtjWTZ0TnRFYzVCcklX?=
 =?utf-8?B?UnVWNGo5YWhlOTJ3L2VibkJpbWFyUWlWSDdxUXVLUHU1TXB6dXBwN2VwUXF5?=
 =?utf-8?B?NU5STlhlTG9FWmd2STZMS21WVnVrM3hVWlV4OEVUeHBVR3NPWGx6WHJaR0Q1?=
 =?utf-8?B?TzU4QmZnVFV3MVdwTlIyRFZ6bC9hMnJydVBvMWtQczFzQytWOXl2SDBjdHVT?=
 =?utf-8?B?dXNVM3NJS3J2bDRqQlJqdGVSejk3cyszSEdiWGtPcmRQMHJQWlltQ0RqbGcz?=
 =?utf-8?B?Qlp1NHVCemZDVlJEOVpHSVFNTUltTlFIWWpuZi9Jdzh0a2svTFE1dFZjNTBS?=
 =?utf-8?B?Z243YUZ4ZEVFMjRoZm8rWnIvSmRjSk9YSE1zdVMrcXVzR2U5REt0M3pQdWlr?=
 =?utf-8?B?WVZFSDUyK2piUkkzbXpEbVZPWW1DRnlqTFh2cEd1TGl3QzJCWFZ0R0I5c09Q?=
 =?utf-8?B?bGU4YlVtQWR1RkxmRFdjRGY2S2hMUFVhYmZ1WUh2dERZSlU2ZGpiSi9wS1BT?=
 =?utf-8?B?TkszNmJIYzJ2RldFV3JvUTllVlpOT0JtLzVRNWZPbXJCWUYxNUp1VVN4ejNQ?=
 =?utf-8?B?NXRKS1FFbUZMT01qa0JmcFcrR3lzZVlaQzI0WDAxdlFCUTVha0xyOUszd0Rj?=
 =?utf-8?B?b1dSK29hYkJYbXl6N1k5SnZPQUxGWFJsTGVseC94YmFqYnhHV3pjTG1lMjRL?=
 =?utf-8?B?dUplUGJyQVJqMm1TQ1NEUkxQM3hPV21OdnFqZXIzQlRGNHpOVnZaNnpCQmNP?=
 =?utf-8?B?UDhDMFBWeWNHNy90MmpEeHA3bTlYa1hHN2sxVWNFcjRhUHpZdlA5TzdGUFVN?=
 =?utf-8?B?S0V6L05odXVPcWYyK1A1K3Z4Z2NzdWdUQnJjNjErRlZtdkF3WEFZU3ovRDFx?=
 =?utf-8?B?WkFVbzNlT1ZTbWpYZlcwZ256R2w1WE9PdFRBNDB3VUdDOWphKzRGN1lMMlMz?=
 =?utf-8?B?VEFMd1lJWnY0QTFpNzRMbURlVjBDVFY5MDNoRlFxZzMwZlpEanByZlFiV0FB?=
 =?utf-8?B?dFQwLzlzQ1lxWEwwNWNGak1yMmY1NFlUeXNmR2N0dENEaDhSRU5hUjluL3d2?=
 =?utf-8?B?NDZ3amhzREtBUmpXREtnZEJQSi93WGE4NWN5a0NVVmVVYkQ1WVpKQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B4C622DE0E2DDC4BA69179408D61F1F4@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS5PPF266051432.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dea128d5-15df-4f85-e6cd-08df5a99edc9
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:55:27.5317
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lTT6CNAyBf8jzWp8gtC9kdn/fGvgRMhDKHBB9TITB3+vigvBAn0uG4IJsd1ApL1IgqRQRsV8ZHDPVFM7cs+qRQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB999240

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDIxOjMwICswMDAwLCBuZXRkZXYtYm90K3Nhc2hpa29Aa2Vy
bmVsLm9yZyB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlr
byBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8gY29uc2lkZXIuDQo+
IA0KPiBDcml0aWNhbDogMCDCtyBIaWdoOiAwIMK3IE1lZGl1bTogMSDCtyBMb3c6IDANCj4gDQo+
IElmIHlvdSBiZWxpZXZlIG5vbmUgb2YgdGhlIGlzc3VlcyBhcmUgbGVnaXRpbWF0ZSwgcGxlYXNl
IHJlcGx5IHRvDQo+IGVhY2gNCj4gaXNzdWUgb2YgTWVkaXVtIHNldmVyaXR5IG9yIGhpZ2hlciBh
bmQgZXhwbGFpbiB3aHkgdGhlIEFJIGlzIHdyb25nLg0KPiBJZiBhbnkgb2YgdGhlbSBhcmUgbGVn
aXRpbWF0ZSBhbmQgeW91IHBsYW4gdG8gcmVzcGluLCBwbGVhc2UgbGV0DQo+IHBhdGNod29yaw0K
PiBrbm93IGJ5IGluY2x1ZGluZyAicHctYm90OiBjciIgYXMgYSBzZXBhcmF0ZSBsaW5lIGF0IHRo
ZSBlbmQgb2YgeW91cg0KPiByZXBseQ0KPiAob25lIHN1Y2ggcmVwbHkgcGVyIHNlcmllcyBpcyBl
bm91Z2gpLg0KPiANCj4gLSBbTWVkaXVtXSBUaGlzIHBhdGNoIG1ha2VzIG1seDVlX2ZpeF9mZWF0
dXJlcygpDQo+IMKgIChkcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5f
bWFpbi5jKSBjbGVhcg0KPiBORVRJRl9GX0xST+KApg0KPiANCj4gLS0NCj4gDQo+IG5ldC9tbHg1
ZTogcHNwOiBEZWNhcHN1bGF0ZSBSWCBQU1AgcGFja2V0cyBpbiBIVw0KPiANCj4gVGhpcyBjb21t
aXQgYWRkcyBhIFBTUCBkZWNhcCBzdGVlcmluZyB0YWJsZSBiZXR3ZWVuIHRoZSBQU1AgY2hlY2sg
YW5kDQo+IHJ4DQo+IHRhYmxlcywgc28gdGhhdCBpbmdyZXNzIFBTUCBwYWNrZXRzIHdpdGhvdXQg
aGVhZGVyIGV4dGVuc2lvbnMgYXJlDQo+IGRlY2Fwc3VsYXRlZCBpbiBIVyBhbmQgY2FuIGJlbmVm
aXQgZnJvbSBIVy1HUk8uIFdoZW4gSFcgZGVjYXAgaXMNCj4gc3VwcG9ydGVkLCBpdCBhbHNvIG1h
a2VzIFBTUCBhbmQgbGVnYWN5IEhXIExSTyBtdXR1YWxseSBleGNsdXNpdmUuDQo+IA0KPiA+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fbWFp
bi5jDQo+ID4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fbWFp
bi5jDQo+ID4gaW5kZXggOGJlODgxMDY1OTU5Ni4uYWMzYzQwMmQ2NDEyYSAxMDA2NDQNCj4gPiAt
LS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fbWFpbi5jDQo+
ID4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9jb3JlL2VuX21haW4u
Yw0KPiA+IEBAIC00NzE4LDYgKzQ3MTgsMTEgQEAgc3RhdGljIG5ldGRldl9mZWF0dXJlc190DQo+
ID4gbWx4NWVfZml4X2ZlYXR1cmVzKHN0cnVjdCBuZXRfZGV2aWNlICpuZXRkZXYsDQo+ID4gwqAJ
CX0NCj4gPiDCoAl9DQo+ID4gwqANCj4gPiArCWlmIChtbHg1ZV9wc3BfcnhfZGVjYXBfaXNfYWN0
aXZlKHByaXYpICYmIChmZWF0dXJlcyAmDQo+ID4gTkVUSUZfRl9MUk8pKSB7DQo+ID4gKwkJbmV0
ZGV2X3dhcm4obmV0ZGV2LCAiTFJPIGlzIGluY29tcGF0aWJsZSB3aXRoDQo+ID4gUFNQXG4iKTsN
Cj4gPiArCQlmZWF0dXJlcyAmPSB+TkVUSUZfRl9MUk87DQo+ID4gKwl9DQo+ID4gKw0KPiANCj4g
W1NldmVyaXR5OiBNZWRpdW1dDQo+IE9uY2UgUFNQIGlzIGRpc2FibGVkLCBkb2VzIGFueXRoaW5n
IHJlLXJ1biBmZWF0dXJlIG5lZ290aWF0aW9uIHNvDQo+IHRoYXQgYQ0KPiBwZW5kaW5nIExSTyBy
ZXF1ZXN0IGdldHMgYXBwbGllZD8NCj4gDQo+IENvbnNpZGVyIHRoaXMgc2VxdWVuY2Ugb24gYSBk
ZXZpY2UgdGhhdCBzdXBwb3J0cyBIVyBkZWNhcDoNCj4gDQo+IDEuIFBTUCBpcyBlbmFibGVkLCBz
byBwcml2LT5wc3AtPmZzLT5kZWNhcC5mdCBpcyBzZXQuDQo+IDIuICJldGh0b29sIC1LIDxkZXY+
IGxybyBvbiIgaXMgcnVuLiBtbHg1ZV9maXhfZmVhdHVyZXMoKSBkcm9wcw0KPiDCoMKgIE5FVElG
X0ZfTFJPIGFuZCBwcmludHMgIkxSTyBpcyBpbmNvbXBhdGlibGUgd2l0aCBQU1AiLiBMUk8gc3Rh
eXMNCj4gc2V0DQo+IMKgwqAgaW4gZGV2LT53YW50ZWRfZmVhdHVyZXMuDQo+IDMuIFBTUCBpcyBk
aXNhYmxlZC4NCj4gDQo+IFRoZSBkaXNhYmxlIHBhdGggaW4NCj4gZHJpdmVycy9uZXQvZXRoZXJu
ZXQvbWVsbGFub3gvbWx4NS9jb3JlL2VuX2FjY2VsL3BzcC5jDQo+IGxvb2tzIGxpa2UgdGhpczoN
Cj4gDQo+IG1seDVlX3BzcF9zZXRfY29uZmlnKCkgew0KPiDCoMKgwqAgLi4uDQo+IAluZXRkZXZf
bG9jayhwcml2LT5uZXRkZXYpOw0KPiAJaWYgKCFwc3BfZW5hYmxlZCAmJiBlbmFibGVfcHNwKQ0K
PiAJCWVyciA9IGFjY2VsX3BzcF9mc19jcmVhdGUocHJpdiwgZXh0YWNrKTsNCj4gCWVsc2UgaWYg
KHBzcF9lbmFibGVkICYmICFlbmFibGVfcHNwKQ0KPiAJCWFjY2VsX3BzcF9mc19kZXN0cm95KHBy
aXYpOw0KPiAJbmV0ZGV2X3VubG9jayhwcml2LT5uZXRkZXYpOw0KPiAJcmV0dXJuIGVycjsNCj4g
fQ0KPiANCj4gYWNjZWxfcHNwX2ZzX2Rlc3Ryb3koKS0+YWNjZWxfcHNwX2ZzX3J4X2Rlc3Ryb3ko
KSBjbGVhcnMgZGVjYXAuZnQsIHNvDQo+IG1seDVlX3BzcF9yeF9kZWNhcF9pc19hY3RpdmUoKSBu
b3cgcmV0dXJucyBmYWxzZS4gSG93ZXZlciwNCj4gbmV0ZGV2X3VwZGF0ZV9mZWF0dXJlcygpIGlz
IG5vdCBjYWxsZWQsIHNvIExSTyBzdGF5cyBvZmYuDQo+IA0KPiBMUk8gb25seSBjb21lcyBiYWNr
IGFmdGVyIHNvbWUgdW5yZWxhdGVkIHJlLWV2YWx1YXRpb24sIHN1Y2ggYXMgYW4NCj4gTVRVLA0K
PiBYRFAsIHBmbGFncyBvciBod3RzdGFtcCBjaGFuZ2UuIFNlbmRpbmcgImxybyBvbiIgYWdhaW4g
ZG9lcyBub3RoaW5nDQo+IGJlY2F1c2Ugd2FudGVkX2ZlYXR1cmVzIGhhcyBub3QgY2hhbmdlZC4g
VGhlIHVzZXIgaGFzIHRvIHR1cm4gTFJPIG9mZg0KPiBhbmQNCj4gdGhlbiBiYWNrIG9uLg0KPiAN
Cj4gVGhlIGV4aXN0aW5nIHByaXYtPnhzay5yZWZjbnQgZXhjbHVzaW9uIGluIG1seDVlX2ZpeF9m
ZWF0dXJlcygpIGhhcw0KPiB0aGUNCj4gc2FtZSBvbmUtd2F5IGJlaGF2aW9yLiBBbHNvLCB0aGUg
UFNQIHNldF9jb25maWcgcGF0aCBzZWVtcyB0byBydW4NCj4gd2l0aG91dA0KPiBydG5sX2xvY2ss
IHdoaWNoIG5ldGRldl91cGRhdGVfZmVhdHVyZXMoKSBuZWVkcy4gU28gdGhlIHJlLWV2YWx1YXRp
b24NCj4gbWF5DQo+IG5lZWQgdG8gaGFwcGVuIHNvbWV3aGVyZSBvdGhlciB0aGFuIG1seDVlX3Bz
cF9zZXRfY29uZmlnKCkuDQo+IA0KPiBDb3VsZCB0aGUgUFNQIGRpc2FibGUgcGF0aCB0cmlnZ2Vy
IGEgZmVhdHVyZSB1cGRhdGUsIG9yIGNvdWxkIHRoZQ0KPiBpbnRlcmFjdGlvbiBiZSBkb2N1bWVu
dGVkIHNvIHRoYXQgdXNlcnMga25vdyB0byB0b2dnbGUgTFJPIGFnYWluPw0KPiANCj4gPiDCoAlp
ZiAoTUxYNUVfR0VUX1BGTEFHKHBhcmFtcywgTUxYNUVfUEZMQUdfUlhfQ1FFX0NPTVBSRVNTKSkN
Cj4gPiB7DQo+ID4gwqAJCWZlYXR1cmVzICY9IH5ORVRJRl9GX1JYSEFTSDsNCj4gPiDCoAkJaWYg
KG5ldGRldi0+ZmVhdHVyZXMgJiBORVRJRl9GX1JYSEFTSCkNCj4gDQo+IFsgLi4uIF0NCj4gDQoN
CkluZGVlZCwgZGlzYWJsaW5nIFBTUCBsZWF2ZXMgTFJPIGluIHdhbnRlZF9mZWF0dXJlcywgYnV0
IGRpc2FibGVkLg0KSSdsbCBkb2N1bWVudCB0aGlzIGJlaGF2aW9yIGJldHRlciwgZW5hYmxpbmcg
aXQgd2hlbiBkaXNhYmxpbmcgUFNQDQpzZWVtcyB0b28gbXVjaCB3b3JrIGZvciBtYW5hZ2luZyB0
aGlzIGludGVyYWN0aW9uIChhIHdxIGl0ZW0gaXMNCnJlcXVpcmVkLCBzbyBjYW5jZWxsaW5nIGl0
IGFzIHdlbGwsIHBsdXMgdGhpbmtpbmcgYWJvdXQgcmFjZXMsIC4uLikNCg0KQ29zbWluLg0K
