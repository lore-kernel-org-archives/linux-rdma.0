Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332460;
	b=ALidiQrO1HOdtP9HSif1mZRpppoBJTX8U1u6DdwONrqKgAALGZA5+0Mcoy6fKT++dNWq
	 vjvPqn8LgrT2Xsq5aDGuSeAFhCEKv+PT8N8Q1Bfsxd4i2iqIeV/qQ8JhD/MeDCLOQ4jaA
	 9xDP5xehIe8QPbqTsb3MOvEHrSFYm8JR0dVcX7H922Tk97PHXJhEY1Du9WuhN++bhE3Ee
	 Hdu+XrF8WSwHuuEW4wFJp7pIoKRLBBrFaCzORZ0HmGFuDF6LJIVlaAvwKL4mT6tIkzCYn
	 e6XOkuUTCGyhkVhmLEwgfSu6ZEo2rDIzijLupEfkOILDhN7odD1x0qOBcDDRbjc+gbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332460;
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
	bh=Dnl859+gQ/Zv1WU4hYJWvTbLl+MC4adCC1x1xdYrgq8=;
	b=h9IIiPjqnzjX3m0V7NGO9CuLnSObGwWtY0rixhOEw5Ca0u3UXJbPbbnsq800LfJMoQ3Y
	 EcR7otgwHQr6fDoWmqapU/u4IWeX8W2EYMyZgPUq8OEDvX0DBlAONb8YBiqB4AraGylNH
	 uGnQ/l6JNfEX4Iaa80aXV8+28SSpmwPsDjLisO5JtieuEPNbxB9G4WqZrE1Epn7NCeEQW
	 VEeGtKs6fSVt9iZM3WM685pROwCTqOBZkw8lK1DUgmhWAySlZPam93sKyYnbQRqFmqb4N
	 f2vL4NL90gCyXF7WIYbqZr2om8EVjfSr9hUDT4vGzI2LQwe6GISVwS1wxM96ae22saQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gB9jaFjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.40
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013040.outbound.protection.outlook.com [40.107.201.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5882E606A31D;
	Tue, 15 Dec 2026 11:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5882E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gB9jaFjD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lPOV9+bq4EeOzcujE337JoAPDA9uMCMBnXVR6UOQnbjdED4az7NNR+M7JDGR18YIogMDAzDh2uDN0h4D0m3mAIwfIK6Ihfsu8p5IC0NNxo5sz9BL9xGh4JuMR5HE9Q7BTildFJPtuB66eqHM+CA6ytVFou7Ckr4utxdOGOnMCMnfJwOzEYRTP4y9KaJ0gCfXw02YwvyZvKxzlAWbntlu9CoxcjXFnVBD+jcdMKzoYKUdzdgIRJuye42UFPrJ58U/76hnlYw1pWHTNnrbbUpBQIS+Nolb7SXpN/t88Y5xJIMtYPegMMJGsCHwZo93MmQyvE5HYSKfhjNiBBt01VmEWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dnl859+gQ/Zv1WU4hYJWvTbLl+MC4adCC1x1xdYrgq8=;
 b=BDByRanX5pKW/jy+oaju6wF3FCzgieDHxRrijYwmpMvweR7KlkKyZaTrm5lokFCCgPHeaplj+McZ8nKziNKqGYaSzrhM40E1eqQNnFfU2tomOGFTg2OWobRMSX2PlEm5/rLS8ch3kvYW8euKEFfH+Eg1eTCTIBA5AAL3kAbMsN1dg0qoE3m8RTDOF+ry4xA1FUYRJJcoe9p0cfvas2kqkjL5p1qTq35E0lrGMveUHgvkxnn2MmHP7AmdBiUFds/srLh2cE78J3OIxlCFW63dPZrmg3IWcir/PQXftkLRi9260PqCeNH6fuBzVhrRjwqNsDsOEfrlYYfVeRtOIhRvSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dnl859+gQ/Zv1WU4hYJWvTbLl+MC4adCC1x1xdYrgq8=;
 b=gB9jaFjD2ImXmjdYOxTJ1aPRCQsXalKW8Rhswmj8hBoiAAaEBF1gp6B4brcI7jk+68i5HEBZR71wu2EFC7ySyjQDwEm4H6x0j/cJPNaF5rauAG4/kUKBQhmG09fAO3BmTtne2oliyUoySJieu4JSX0GKMPscuy8krNBPb7YobSRi1qO2HeaP6z7sWTEXAdm/Dmy2JilzF3dLQkLcS744ZkF5e6LFTUgSIqG2DAYkXziLBw0uCIZ/T3+H0NOuWte3ZQj+EhY8ZKxejNNVHS45faDOLnPAau/sbfV481rQYCTjgtq3jfbqHnTQOYKAwhfIkopKvQFhn22NG/wm6kdjDw==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by DS3PR12MB999240.namprd12.prod.outlook.com
 (2603:10b6:8:38f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 11:00:53 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 11:00:53 +0000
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
Subject: Re: [PATCH net-next V6 RESEND 5/7] selftests: drv-net: psp: Extract
 shared helpers into psp_lib.py
Thread-Topic: [PATCH net-next V6 RESEND 5/7] selftests: drv-net: psp: Extract
 shared helpers into psp_lib.py
Thread-Index: AQHdiODhyFufkqpTR0S/4oVrcfVvk7ddEvOAgADiYgA=
Date: Tue, 15 Dec 2026 11:00:52 +0000
Message-ID: <23e8deeb4114fb22dd6bc8c17cee48e3a54f33d9.camel@nvidia.com>
References: <20261210195717.2766996-6-tariqt@nvidia.com>
	 <179728383546.3136.16186191530134102411@kernel.org>
In-Reply-To: <179728383546.3136.16186191530134102411@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|DS3PR12MB999240:EE_
x-ms-office365-filtering-correlation-id: 5c35fae3-c037-49e6-361a-08df5a9aafc3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|6133799003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|38070700021|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 jhk1zcSj3oqjmrX357kxnxQCYOyNN6E1uIbGT//R8ByslJcooVZP4Us9LC4JWaKbXDl228o+cInT2BwHXba9yo0ArEaanUXevGSFKTo4ynIlzAOba8LnUkxafFz912H2Z8eQdyr3NMl1yyUXj4XXjHFLs7J/4SJHK1STRciTnT4CF7TDpkSrvfBZmI+NEsDlGCNw4Huoq5OnNjP4r1HOiw7CWW3z4CQ6kU8ONWrzFWqgl51DP9wzuQwIxaA+XqTBBQ6XAjsezWjkTQX0XHNidF1Pk51RVwJerJu2Q5E55sXHxOnmUjUqHuWR4yBZSaCSpjTCr5fp+KNoxHPZbNwdDZv9mKiBt1GsrBRgAk/gCDw+pi1gDoBn3C6m3gQml1DBQdhXVbmCAbPdLvZDXpANbwU7MdH5nALe0etNq4pQYpNLjjEpit3mTekcGEqyLqYRzfol1Nv3wsKDA+qaAqdqg1aod9bIJWKKKEG24d3vKNpASu3h28mn6CxuNqDjJG5CQziKlzkgY+beQA+qUGYRdUEj2Ha9z4vASat4QK3FttKelMEalKJOUEWyGvI4W5Kq9nquh7XalgzEMABIehbTaPAaailBtNh8pJUqVVB4uUB9jWUlqT3a2w8hc1lkj1y9ahOrJLB9n1PciFlkFjb+F8PzR5ZhpZ++7wVHRty8I/UmZfwA9P0z3LBgAUvOFR7XvUMhT4x2bfKd4hbwzkbi/w==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(6133799003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(38070700021)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UFNnbnMrM1haREJoWkE0Vmd1clJhZDZGR25QNnByRU85Rk5iMS81OFQ0cVcz?=
 =?utf-8?B?S3ljRC81OUg5TjZvZG9mM0pQRFBQMjYwejFJaGc4ODNYY3R1NTRUZGNsMWxJ?=
 =?utf-8?B?L0E4Q256VzRBd3NxWlVKT3NqclFFckxQbllZcHFTSkR6T3BBRHIwQ3RhQ2xN?=
 =?utf-8?B?MTAzKzBwRWYzWm1xZXpubGx6R21md0xnWlVKWWZnQ2ZZcDBkVjV1dElxenZQ?=
 =?utf-8?B?dkc1ZDlJa3RRYVJ2Q3c3bTY1WE9aQzdRL3hCVFBreW50RHVDOXpJci8waHlp?=
 =?utf-8?B?N2Q2RVB6SUc0VU1CSkwxSWJ0ZkVLbkdTZHp0bHRiZkVEd3F2MWFLbUdNS1gz?=
 =?utf-8?B?UHNMa21tQUdMbUlrS2FHQW1yS2tkWTV1VkMvcDJkaVRSNmx5K21HZVJhSGE2?=
 =?utf-8?B?MkNvZXNHWlZrby9vdlh6SmZ5UUhJZ01JL280V2NuOTIyZWh5d1JtL0NXYVMr?=
 =?utf-8?B?ZE9IaFhoUDZXT2Z0YUVMNlFVLzN4NERycGdtU05RcFppU1I0QTNrMnBRWFBB?=
 =?utf-8?B?TmE0dGpmalN6WGpBbU1Id1FSYmRuRFZkSC9sYjJWNlp2NmJHZ01oTmQ3RThi?=
 =?utf-8?B?UUFvbE9tZldqMXExN1o0Si9jS2taNUxPU0YxYmRpdzdEVkt4dzlXSEVXbjN6?=
 =?utf-8?B?bDJPR1hNVmlkNnZpc2pWYWRwMkdrVnRHSjQ3WjZJeTRwdDBTOU1GQkhoeFhG?=
 =?utf-8?B?em5WblRBM2tTWGgxekVYTHhBblJwOFRIRG8xU2o5SFZrM2dRMGdRRmdsRndL?=
 =?utf-8?B?MGgrUGgwNXdEVU9NekZpWEVoK3FCdldFc2NYWFNjZ1ZteUpVRi9YVVFOZjJF?=
 =?utf-8?B?Z0NyOWhEYnNaRzNqN00zY2lCa0IwMUhMQkswVXJxNG8xeVE5dVVVay83eHRh?=
 =?utf-8?B?MCs4eEpSb1NacS9sS3g5SzRXWUFXbGdVSXFVcE8xZFhHSVE2K0E2V0Rna3di?=
 =?utf-8?B?RWM1UGtZaExwY3VLdjl2eUxtUmNEUmViTmhPbjYzRVRVL1hnWmswcTdpMkN3?=
 =?utf-8?B?UVMzclVnNDZvRUt0N29tUWxjMWNEOGtIOG1vcWF5SStWdURTOXBXVTRSbVVP?=
 =?utf-8?B?Z1lXQkhsSFhZTjMrMnVyc3ZrNDl4TkZrOHZQYjJ2OVkvTElJQ004cm5tYXIz?=
 =?utf-8?B?Z05xQmZtZGdneTk1eFZZcTRYOTRqNVJ4WWZNT3BnSmJRTUxLQ1ZlNklPYnRO?=
 =?utf-8?B?WHEvRGgxMmVRRG83MElSNzF0MUR0RjJGZlk1NTZIbUdyYUc2R0w3T2ZOanpF?=
 =?utf-8?B?Q3l6QlJzUnZGN21aWTJoV2tHKzJZVCtqeHE0ajFOa25LQWVraVZMVjIzUzNN?=
 =?utf-8?B?YnJCNEluelZ3WEY2aDNzdEFIckxoSTlDdHlSSy9yMU5WWFNjeHNHb08xMnpS?=
 =?utf-8?B?OTNCZ3hSQlNVTW5EYU15RmljaURlMk04MEM5YkU0Wi9JMzRjd3l4RmljZ1hT?=
 =?utf-8?B?TVk3czMzTURibWlVaXh3VEpHcUVmTTNZUHFIVkdrSEdZQm04VmtyYlVVcStS?=
 =?utf-8?B?akRqbC9wb002MnNNMVh5aEd0LzRjY2I5eTVULy9DWFN6ajNvWVFiWTRRQUho?=
 =?utf-8?B?ak5zUFdBOGQvWnpBUFV5MmdxdjNtVXN6STBGZW50OFVYL1U1TlJBaHY2bG9U?=
 =?utf-8?B?eUlhOVlmbkRnM2xWWlZURmdDQ1ZLUW01WndJcTg2b2RRWE9SV2ZaYmVPeG42?=
 =?utf-8?B?MGJBVFlkWVFoVzRUK1B0SFpiaUtzbWxrenFobGpOK1NOb0xsaGZyc3F1VVBJ?=
 =?utf-8?B?c2YxZ1ZSN0FVYnFQUkhhUEh2ZGtKS0NFc1RqVnJIcDY1V1Z2cFdodC9qaW5z?=
 =?utf-8?B?VnJnUlBrSUY0eXZwVXp6YTN2OVI0dzFDamlJcU81UmREYzlSQmlyUVloSFYr?=
 =?utf-8?B?Q29xdDR5TlBHK2pIbk5OMHVJWUh0WjdWTXZYT0RyNU1acUNZcmxjZStwV0kx?=
 =?utf-8?B?SG9VSzAzeXQzWjgyQ2c0QVRzb1RyYzBGcDlTTitURGlwZmxXSHJ5c21pODNp?=
 =?utf-8?B?VlZDTFpxaUJYOVpMdDBRMjNCWFMvV3dWbXRpdlNjU3FuTGhJc2NXLzdZMkxu?=
 =?utf-8?B?QW9lNElFUll6ekNsVm0vSG9GYjZOQjdhVElCZmlYaEZwSytaL2xDTlBlZXBV?=
 =?utf-8?B?ZlVVRXh2aFFnNmpxUjRXdlA2UDVwZ1ZJSFlsUm15TWk4aUU3MjNXZzEzVXg0?=
 =?utf-8?B?WGpTL2pjVExtd3RReUx1WFkrdlBzdkh3enI1TGdmazliNndrdFdraDVzMk9D?=
 =?utf-8?B?dFBOSjFmU2FXc0ZleHczd0krN2E1UXAvVURlemVtdlJTS2ZCRzNaakFFOWZy?=
 =?utf-8?B?d2VBN3Y3VnppSzJHcG1xQ2d1eUJONXpFRUVZUEhOSm5MODN1QlhUdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EB7A455C44757C4D9E35DD2C56C1FE9B@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c35fae3-c037-49e6-361a-08df5a9aafc3
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:00:53.0109
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VFHVmuuPXJReI3TW33XyYWVvo0yQRW2lnsKxl77D0uPl3D4E7vS311usmIX5pfJA+CMg+SfUIGrRJfUEuiA98w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB999240

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDIxOjMwICswMDAwLCBuZXRkZXYtYm90K3Nhc2hpa29Aa2Vy
bmVsLm9yZyB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlr
byBBSSByZXZpZXcgZm91bmQgbW9yZSBzZXZlcmUNCj4gaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hl
cyBvZiB0aGlzIHNlcmllcy4gVGhpcyBtYWlsIGlzIG9ubHkgYW4gRllJLA0KPiBpbiBjYXNlDQo+
IHlvdSB3YW50IHRvIGFkZHJlc3MgdGhlIG5pdCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4u
DQo+IA0KPiBMb3cgcHJpb3JpdHkgLyBuaXQgcGlja3MgZm9yIHlvdXIgY29uc2lkZXJhdGlvbjoN
Cj4gDQo+IC0gW0xvd10gVGhlIGNvbW1pdCBtZXNzYWdlIHNheXMgIk5vIGZ1bmN0aW9uYWwgY2hh
bmdlIGZvciBwc3AucHkiLA0KPiBidXQNCj4gwqAgdHdvIHRlc3RzIGluIHBzcC5weSBub3cgYmVo
YXZlIGRpZmZlcmVudGx5Lg0KPiAtIFtMb3ddIEluIHBzcC5weSwgdGhlICcjIFRlc3QgY2FzZSBi
b2lsZXIgcGxhdGUnIHNlY3Rpb24gaGVhZGVyDQo+IChsaW5lcw0KPiDCoCAxODQtMTg2KSBpcyBu
b3cgZW1wdHkuDQo+IA0KPiAtLQ0KPiANCj4gc2VsZnRlc3RzOiBkcnYtbmV0OiBwc3A6IEV4dHJh
Y3Qgc2hhcmVkIGhlbHBlcnMgaW50byBwc3BfbGliLnB5DQo+IA0KPiBUaGlzIGNvbW1pdCBtb3Zl
cyBpbml0X3BzcF9kZXYoKSwgbWFrZV9sb19jb25uKCkgYW5kIHRoZSBQU1AgdmVyc2lvbg0KPiBj
aGVjayBvdXQgb2YgcHNwLnB5IGFuZCBpbnRvIGEgbmV3IHNoYXJlZCBwc3BfbGliLnB5LCBhbmQg
YWRkcyB0aGF0DQo+IGZpbGUNCj4gdG8gVEVTVF9GSUxFUy4gVGhlIG9sZCBfcmVxdWlyZV92ZXJz
aW9uKCkgYW5kIHRoZSBpbmxpbmUgdmVyc2lvbg0KPiBwcm9iZSBpbg0KPiBfZXN0YWJsaXNoX3Bz
cF9jb25uKCkgYXJlIG1lcmdlZCBpbnRvIGEgc2luZ2xlIHJlcXVpcmVfdmVyc2lvbigpDQo+IGhl
bHBlci4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2RyaXZl
cnMvbmV0L3BzcC5weQ0KPiA+IGIvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvZHJpdmVycy9uZXQv
cHNwLnB5DQo+ID4gaW5kZXggNjc1NzdmNzIyYjNiOC4uZGZiNGUxZGMzMjMzZCAxMDA3NTUNCj4g
PiAtLS0gYS90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9kcml2ZXJzL25ldC9wc3AucHkNCj4gPiAr
KysgYi90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9kcml2ZXJzL25ldC9wc3AucHkNCj4gDQo+IFsg
Li4uIF0NCj4gDQo+ID4gQEAgLTIwMywzNCArMTg1LDEzIEBAIGRlZiBfZ2V0X3N0YXQoY2ZnLCBr
ZXkpOg0KPiA+IMKgIyBUZXN0IGNhc2UgYm9pbGVyIHBsYXRlDQo+ID4gwqAjDQo+ID4gwqANCj4g
PiAtZGVmIF9pbml0X3BzcF9kZXYoY2ZnLCB1c2VfcHNwX2lmaW5kZXg9RmFsc2UpOg0KPiA+IC3C
oMKgwqAgaWYgbm90IGhhc2F0dHIoY2ZnLCAncHNwX2Rldl9pZCcpOg0KPiANCj4gWyAuLi4gXQ0K
PiANCj4gPiAtwqDCoMKgwqDCoMKgwqAgZGVmZXIoY2ZnLnBzcG5sLmRldl9zZXQsIHsnaWQnOiBj
ZmcucHNwX2Rldl9pZCwNCj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICdwc3AtdmVyc2lvbnMtZW5hJzogZW5hIH0p
DQo+ID4gLQ0KPiA+IMKgIw0KPiA+IMKgIyBUZXN0IGNhc2VzDQo+ID4gwqAjDQo+IA0KPiBbU2V2
ZXJpdHk6IExvd10NCj4gVGhpcyBpc24ndCBhIGJ1ZywgYnV0IF9pbml0X3BzcF9kZXYoKSBoYXMg
bW92ZWQgdG8gcHNwX2xpYi5weSwgc28gdGhlDQo+ICJUZXN0IGNhc2UgYm9pbGVyIHBsYXRlIiBz
ZWN0aW9uIGhlYWRlciBpcyBub3cgZW1wdHkuIEl0IGlzIGZvbGxvd2VkDQo+IGRpcmVjdGx5IGJ5
IHRoZSAiVGVzdCBjYXNlcyIgaGVhZGVyLg0KPiANCj4gU2hvdWxkIHRoaXMgaGVhZGVyIGJlIHJl
bW92ZWQsIG9yIGNoYW5nZWQgdG8gcG9pbnQgYXQgcHNwX2xpYi5weT8gSXQNCj4gaXMNCj4gc3Rp
bGwgdGhlcmUgYXQgdGhlIGVuZCBvZiB0aGUgc2VyaWVzLg0KDQpXaWxsIHJlbW92ZS4NCg0KPiAN
Cj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAtNjM1LDggKzU4Niw4IEBAIGRlZiByZWtleV90eF9pbmNv
bXBsZXRlKGNmZyk6DQo+ID4gwqANCj4gPiDCoGRlZiByZWtleV9yeF92ZXJzaW9uX21pc21hdGNo
KGNmZyk6DQo+ID4gwqDCoMKgwqAgIiIiVGVzdCByZWplY3RpbmcgYW4gUnggcmVrZXkgd2hvc2Ug
dmVyc2lvbiBkb2VzIG5vdCBtYXRjaA0KPiA+IHNvY2tldCBzdGF0ZSIiIg0KPiA+IC3CoMKgwqAg
X2luaXRfcHNwX2RldihjZmcpDQo+ID4gLcKgwqDCoCBfcmVxdWlyZV92ZXJzaW9uKGNmZywgMSkN
Cj4gPiArwqDCoMKgIGluaXRfcHNwX2RldihjZmcpDQo+ID4gK8KgwqDCoCByZXF1aXJlX3ZlcnNp
b24oY2ZnLCAxKQ0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IFRoZSBjb21taXQgbWVzc2FnZSBz
YXlzOg0KPiANCj4gwqDCoMKgIE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGZvciBwc3AucHkuDQo+IA0K
PiBEb2VzIHRoYXQgaG9sZCBmb3IgcmVrZXlfcnhfdmVyc2lvbl9taXNtYXRjaCgpIGFuZA0KPiBy
ZWtleV90eF92ZXJzaW9uX21pc21hdGNoKCk/DQo+IA0KPiBUaGUgb2xkIF9yZXF1aXJlX3ZlcnNp
b24oKSBvbmx5IGNoZWNrZWQgdGhlIGNhcGFiaWxpdHkgbGlzdDoNCj4gDQo+IMKgwqDCoCBuYW1l
ID0gY2ZnLnBzcG5sLmNvbnN0c1sidmVyc2lvbiJdLmVudHJpZXNfYnlfdmFsW3ZlcnNpb25dLm5h
bWUNCj4gwqDCoMKgIGlmIG5hbWUgbm90IGluIGNmZy5wc3BfaW5mb1sncHNwLXZlcnNpb25zLWNh
cCddOg0KPiDCoMKgwqDCoMKgwqDCoCByYWlzZSBLc2Z0U2tpcEV4KCJQU1AgdmVyc2lvbiBub3Qg
c3VwcG9ydGVkIiwgbmFtZSkNCj4gDQo+IFRoZSByeF9hc3NvYyBwcm9iZSB3YXMgb25seSBpbiBf
ZXN0YWJsaXNoX3BzcF9jb25uKCkuIFRoZSBuZXcNCj4gcmVxdWlyZV92ZXJzaW9uKCkgaW4gcHNw
X2xpYi5weSBhbHdheXMgcnVucyB0aGF0IHByb2JlIGJlZm9yZSBpdA0KPiBza2lwczoNCj4gDQo+
IMKgwqDCoCB3aXRoIHNvY2tldC5zb2NrZXQoc29ja2V0LkFGX0lORVQ2LCBzb2NrZXQuU09DS19T
VFJFQU0pIGFzIHM6DQo+IMKgwqDCoMKgwqDCoMKgIHdpdGgga3NmdF9yYWlzZXMoTmxFcnJvcikg
YXMgY206DQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY2ZnLnBzcG5sLnJ4X2Fzc29jKHsidmVy
c2lvbiI6IHZlcnNpb24sDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJkZXYtaWQiOiBjZmcucHNwX2Rldl9pZCwNCj4gwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgInNvY2stZmQiOiBzLmZpbGVubygpfSkNCj4gwqDCoMKgwqDCoMKgwqAga3NmdF9lcShjbS5l
eGNlcHRpb24ubmxfbXNnLmVycm9yLCAtZXJybm8uRU9QTk9UU1VQUCkNCj4gwqDCoMKgIHJhaXNl
IEtzZnRTa2lwRXgoIlBTUCB2ZXJzaW9uIG5vdCBzdXBwb3J0ZWQiLCBuYW1lKQ0KPiANCj4gT24g
YSBkZXZpY2Ugd2l0aG91dCBQU1AgdjEsIGJvdGggcmVrZXkgdmVyc2lvbiBtaXNtYXRjaCB0ZXN0
cyBub3cNCj4gc2VuZA0KPiBhbiBleHRyYSByeF9hc3NvYyByZXF1ZXN0IGFuZCBydW4gYW4gZXh0
cmEga3NmdF9lcSgpIGJlZm9yZSB0aGV5DQo+IHNraXAuDQo+IElmIHRoYXQgcmVxdWVzdCBldmVy
IHJldHVybmVkIGEgZGlmZmVyZW50IGVycm5vLCBvciBzdWNjZWVkZWQsIHRoZXNlDQo+IHRlc3Rz
IHdvdWxkIHJlcG9ydCBhIGZhaWx1cmUgaW5zdGVhZCBvZiBhIHNraXAuDQo+IA0KPiBXaXRoIHRo
ZSBjdXJyZW50IGtlcm5lbCwgcHNwX25sX3J4X2Fzc29jX2RvaXQoKSByZXR1cm5zIC1FT1BOT1RT
VVBQDQo+IGluDQo+IHRoaXMgY2FzZSwgc28gdGhlIHRlc3RzIHN0aWxsIHNraXAuDQo+IA0KPiBU
aGVyZSBpcyBhbHNvIGEgc21hbGxlciBkaWZmZXJlbmNlLiByZXF1aXJlX3ZlcnNpb24oY2ZnLCAw
KSBuZXZlcg0KPiBza2lwcywNCj4gYnV0IHRoZSBvbGQgX3JlcXVpcmVfdmVyc2lvbihjZmcsIDAp
IGNvdWxkLiBObyBjYWxsZXIgcGFzc2VkIDAgdG8gdGhlDQo+IG9sZCBoZWxwZXIsIHNvIHRoaXMg
aGFzIG5vIGVmZmVjdC4NCj4gDQo+IFRoZSBleHRyYSBjb3ZlcmFnZSBtYXkgd2VsbCBiZSBpbnRl
bmRlZCwgYW5kIHRoaXMgaXMgdW5jaGFuZ2VkIGF0IHRoZQ0KPiBlbmQgb2YgdGhlIHNlcmllcy4g
Q291bGQgdGhlIGNvbW1pdCBtZXNzYWdlIG1lbnRpb24gaXQgaW5zdGVhZCBvZg0KPiBzYXlpbmcN
Cj4gdGhlcmUgaXMgbm8gZnVuY3Rpb25hbCBjaGFuZ2U/DQoNCldpbGwgcmVwaHJhc2UuDQoNCj4g
DQo+IFsgLi4uIF0NCj4gDQoNCg==
