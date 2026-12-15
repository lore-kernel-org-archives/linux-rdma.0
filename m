Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333943;
	b=AfdTVLmZqweMrTGncA9cbYTS/nUA2ItNKCY2SbK/NzN0jOaMbd9zQ+G+qujG45Roal6J
	 cdBUkvWze0E4CFpSWj9+fVy2L1jReaxBgfbxlpYh/i1xkhwGO2+rdcc146MXMGwSrCGIn
	 w2pqWMqJWZbatPQyojtsiouritjUSdCLIapn9lOqsaiBHNUVTfVsF+DrGxCAuqHtCA/WX
	 YGMgczvdZdyMoHnpfrXSf8dJ+BrJDTngdqu0oJx3Fp8osSwdxC0nj4WoP6VloaEBLyM80
	 nsLKieGaQL2VyG/4xVS1+Z25g0I64F442CVTtKf+twd7BSYXsGWkGJafmg8WWyQ84bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333943;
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
	bh=WwbeXXjo57c9m7lNBEGwkPrurvCGw64t6XxZeWKJ29E=;
	b=Cry1VcpI45wz+11UMEpdMIUbLUgagsT7fkMBzSG2KA4S2N0CUsrgH9eEPvpms8njdKlK
	 uYWyQJPyY2Eg6RtwOcQntiBQzcA3ANDryxGxOqOyK/Ux5NWikl+eJsngkl6Kq4JnLMWfE
	 8PO4Pl0fCIs8mJ8zVeQADA198aP7fc+x5UUgL+GS0xz3ALJcG5UmI42RCG2zu+FOHrK3N
	 cUI0ykBSIC/SLcFU/GsQYNqIL/qmD2FJm4zEccUVO3l1rWwZn7xD8KgpnCvJwfviMnE/f
	 6aq9zBTGvdAYrwicKLkIH+nVxlg4FGGZpANqsjJlOktlUqooKNnJ0PhKqjqXNF6XMTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JXUgVo1o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012028.outbound.protection.outlook.com [40.93.195.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E3E606A31D;
	Tue, 15 Dec 2026 11:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JXUgVo1o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KJPQUPazTPIePZFOpIdgioViZIAGZUF7aF1glf1k5aDECHpmjyFM8iQfjqm80wWrQ8R42HvXlly4FAwx2JvLefZNUARPDbH5VA6alWah30V2e2fGBzduPko1luj7sYIoluX3SneiYWdBBFtwX+/q9OS0gf0YZwxkElkg1Ly8U+waSjFg7YdkztSoKOIu+7EHR+K4QHCMLgtPCRe2AdLXAzz7FKk2su3jM5VOrE+ftWTNd/aflIXHPthjh4vOJLC28UQAYHGaIg+m8t/tO8nzeZuCYNnFKOAj64j6NaaRetCXsSGTQHkcPA0dBVsYAxCxHmSPfALoUrWKn2BpQL8I8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WwbeXXjo57c9m7lNBEGwkPrurvCGw64t6XxZeWKJ29E=;
 b=bAeGXRSKFmtA5mTBs47SUW7Sktdpygh9Os0jsrxqZehr1JjA+OPDS+u5M5NbpNoawbBUeOA4CJRKgmDVMMGjD+0xUIQKgf3dT/5+zWrXW9mu7kT/3LF7DwCCrDGg7xZZ45ClUH4nS5k6LjuhStcEYhpAp3g6WnAZJHusANCHc4BjrfqYTZbu9071AiWCO1ob++JW9uL3wlKHSz5SyNjFxkgpNq2+hwFzDsoyLI3Y+HVTLHePJ1oDTP6D2J4Cv3O4YSwR8sLMam7WogDst8gQ7PCqaOPLknI8Lvoq8eKi7X1em3+drm58dz1GxEZoKWkkWiZao3gQxtWFctbTTnXSXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WwbeXXjo57c9m7lNBEGwkPrurvCGw64t6XxZeWKJ29E=;
 b=JXUgVo1oPFXJcVYy+s2lulG/tKQJ+ycEQ88fYk1x/8EXvRsArnCtoZyj3P4vugh8HRRS2ZRnwyLjizYNZLkoHWHgKjUKFMiCNHS10axuqjOsXBVNrDDe+Ci2IqhFVmgoqEKbW+GP5jr+aOSDHt+GLSFr+dCIudWYZyDDFthJsh6mefYoTCJZcAwrEJ6m61k3FLht1FukTun6edwyEvl1g2fpfjR8jXZgsO3ME7Gjg+oPYlMbHnJhIfRwBipKxZvPR4NLngdYwUKqfX5jpd6iCNfC/0PVY6CpbeMQ1ja+a2YQJCFUIuGvregBxq7cceA7Z1McpD71tO+y4rbCP+TVfQ==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by CY5PR12MB6297.namprd12.prod.outlook.com
 (2603:10b6:930:22::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 11:25:38 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 11:25:38 +0000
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
Subject: Re: [PATCH net-next V6 RESEND 6/7] selftests: net: gro: Add PSP
 encapsulation and encryption
Thread-Topic: [PATCH net-next V6 RESEND 6/7] selftests: net: gro: Add PSP
 encapsulation and encryption
Thread-Index: AQHdiODpaMSdviRoYke4bDPgYAdov7ddEvWAgADpSoA=
Date: Tue, 15 Dec 2026 11:25:38 +0000
Message-ID: <08d9996efd186f410697e748187d2ad936c5f337.camel@nvidia.com>
References: <20261210195717.2766996-7-tariqt@nvidia.com>
	 <179728383785.3136.3158749779975792979@kernel.org>
In-Reply-To: <179728383785.3136.3158749779975792979@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|CY5PR12MB6297:EE_
x-ms-office365-filtering-correlation-id: b8f4999f-590e-4463-c2e8-08df5a9e254b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|261021123027099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021135927099003|261021121427099003|261009223027099003|6133799003|56012099006|5023799004|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 5M9zD60snjkq568fTAl80Sm4lMgPXt4MdIV+T9ie1wdwuLNxLfK438Ingw0rYUN9mpP1RbOD17MgAgnATaZueRVeikL44Ajquhbd27S4xISpmV6Yp9zr6h6lD/Qtyvklkgdw67Ts6LoAyr5oyb3ZZwXAdIDbL4FmbvJD9Slkose0+6D13iWdzghZ8GX1C05XkGXJ962agT7i/2s1AcG3nlwN424kkHtEP1GkhAFwZWWA7kdWAO9lxncQmoYNyzhdYFwUEajuXVsuLsiw4u2sJUqmqtRBT269IA0ch0m2AN/pkc771pSx+3OpO4pF+AT+0exuS+7WoHbDmQKkT5ZwEJrHAmllPIMlywOEWpanfrh30UC6sKl3Dj1mFrluVCq2AibA2q5tPEQ0MOIFjpY5hjkFfW8M/uCDrB0r9DYRqCiE1egD4jwC4Bfv75DrULE4EWCIGWs64p6SBoMciOMBimsSJz1x/x/k1HTjLEfFvOgqzLejD0OV9pyL700CxCTterXwLtrUGT2PcY2KNdn7whhD1mC6/Y7Kd4W9kh2dqvZ4uhOHjf49WIar8Vp4Ut3Klk4aDzZhlcnRBZQRXuQhNuvLYaJXOUORZbtgARteabjgKN5iie4oIiXZUwJyyOIpAhELduz6YoNpP6S4PMU1R1hzZ5/77Sc+aLKmnV/5qF4ZA8kcNxEuZBK5DHkpPxGG6BRSvJwVJAQMJmhNvGPHIPecfeP4Ev5g6kD8q6yMiec=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(261021123027099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NUdOL3ZQelRFV1N6WWlOVU1PbmtTZjhBRHcvZHV6OVJ6cmhzYi9HN0hwcFo5?=
 =?utf-8?B?QmZYbVhpVDNlUnVrK1o3MGJrdy8xS25JLy9VOXh1ME1jQmx6NkxuUy8rV2FT?=
 =?utf-8?B?amNDU25CaWFwREZ5Nm9HaVhiS2xybXp3QmN4N3lRalNaa1hlOU8wWStVUXVX?=
 =?utf-8?B?RzRTV1VsZndUTVkyZWNaeldva3pJb2x6enZBMnVvZXNNaUJ1ZmQ5WUxXdHgw?=
 =?utf-8?B?eU5xNy85Mjh3VzErWS9pQjRzeitZOFRzOWRRV1MwWUF6eGRSV0FJQWJOSUpS?=
 =?utf-8?B?eWRNS0UwN3BmeVZPRWxNZFBFclQ4MXc3Witpb1F3ckF1dS9nNkZHR0J4c2I5?=
 =?utf-8?B?MnpKTXFKa3hLbGxrVFI5SURZUlNoZTVoaWU5K1hHR1JIRTd3STF2dFVJL0g1?=
 =?utf-8?B?TUJmdG1jc050YmJDUHhkVzk0S09BeTlXOG9SNkVEQzRTS1FaaWNXbEovRWRv?=
 =?utf-8?B?cHNFZk9jV3pXbVFwUnlRTERIeHJWUGJQZEt6MCtQbmc5WjBLUmRsZHdzSmJK?=
 =?utf-8?B?Nzh3eFl0TXdqRnZ6dm1zVzZJRSs2MmhkZVlXWmxBNXJvRXp3aDBIVWc5T21R?=
 =?utf-8?B?V255SDI0ejNtcjFaT0FEc25Vb2dpMEV1OHN0REc2QUdaRkxNTEc5MTRIVWE3?=
 =?utf-8?B?MkZ0VUV0dUU0Z0N3bTFaMVFrUzZRN3RHQnNnUzcveG1xRVVCRnBLamhvNmkr?=
 =?utf-8?B?YXdERHZjQW9SMFB4dDVnMSt3d1RmRGZWclRCRHNzNnVCZExIbUF5LzNQTms0?=
 =?utf-8?B?SnRCbGJtWWY1U0JQbWFNMDhHVXhXQ0VQbEp0VzErbnNSQ0VlZmdDenNkNW1N?=
 =?utf-8?B?aTdoemE0aHhSVUcvSk5iUDdOMnlmRE1yVVFsaGtjTUVhN1lYY3JLQUdiTXpa?=
 =?utf-8?B?VldYZ003RlYzY0VRdXpPZmdxdkVMNjJoeG5mc0NEK3Y2YmRVeXhGMzRhcVdV?=
 =?utf-8?B?eitrZlF3TnpKN20valpqOFllSTE4R1BZR2pRSU1CZEd3elhnTUY4UkYyTjVi?=
 =?utf-8?B?VThXYkhLc21vd2RwdDBRNzlVM3NVb1BCbmRIR0ltY0Y2ak5KVGxZR3N4Z1dm?=
 =?utf-8?B?V0dpY3hXUHppd1lEVElxYXhWQlpzcmRIUWg1alFMV3dhYkhvbWQvNUJ1aU4v?=
 =?utf-8?B?cVk3QmtXTXJ6R1VldHNFejVweTRIT0dFRkNXb1Z0UUZhTThXL0MzUWUyeVFQ?=
 =?utf-8?B?aWJXUHNEaHprMmE5MVpadUlUdkJtenBDa09EUEZPcnozbGQxdGovSklRZkpP?=
 =?utf-8?B?V0NaZFRHcVZHdjJVNjFxY0pxSW1FV05DVnd6QmhOU3FKRmtxeDJBY2tESStT?=
 =?utf-8?B?MmZ2NnBlS3pwSXRxeEx3TGFVTEdHNGl3MGw5VkdKU016WnpCOFBrYnE5MGxj?=
 =?utf-8?B?ajdRUXZRRG0zL2pKRnpHLzhPUDVjcEEzMmJPSE8zM2hoRFhMN2YyWDV3WkJX?=
 =?utf-8?B?MlJrV2Vibm9ZRzdwSE1sU3hydDNoWTg1R1N5eXd4cW9FRkc2ZlpLVmZ6SlVI?=
 =?utf-8?B?aGJDd09QR0dBUUpYUCtweUN5VnR3RDVFVDhIUUMvSHhNb2srOVRHc0dnUndH?=
 =?utf-8?B?WWNCNm9oaXdBS0dWVnlOZlk2TGhzanFBTEYwOUFnb3V4cVhCTVpYVkV6UU9V?=
 =?utf-8?B?akpUYThlZi9YWkYxYnJoNG8rYWtvWlBPZ1M5Q1h1WGhnZWxlUnNUVEZQK3Ew?=
 =?utf-8?B?ZmJtdllJNEFnQWRZV2FoSmJ2YnRib0dWMWxSNkg3ZDYyM2g1TjBkV0VDUCs2?=
 =?utf-8?B?UURLY1FsMmgyTXJ5WkdmcGFJNGNxU2pxSEcxdmVyZmRGMUFDVTlLN2dKbU81?=
 =?utf-8?B?MnJOaG1KSllEVHZYVXdsV0VjQ1VQVE0zLzJVTE1uNEhma3hNM0pVdlJLODVs?=
 =?utf-8?B?R3ptZHdNL3p3MTJxOUZOMVdqQUtCU0o2eEdLK3J4d1htcW5HREdlZkRBbmtX?=
 =?utf-8?B?V3JoWGxOZjlQOFV3OHptL0lTWUY1d2Fmc2xkZGFoYVYvcDdFTll1bEVOS0NP?=
 =?utf-8?B?Rlk1WStpbnVTNlEranNCZ1FlZExGODMwbnRKemlqaDFJQ2JsbXlMWUVkZkdD?=
 =?utf-8?B?WlVjc2RLMXdJcHVHNlh1eTVEQk12bXBrVWZYdy93S0Q5UlZycU1pRm11azdG?=
 =?utf-8?B?aW53MWI3WU1ISGsxUUM3d2pqMW1seE5yTVQ0aDJFUjBrM1Q3L1BxUmhPOFhN?=
 =?utf-8?B?c0wvK3hGeGlHaGlnQUFjZGswWFpzY2NzTS9yNWZsYkVQU2NxRUFWWVM0YXps?=
 =?utf-8?B?c05TWVdSMklBSFRHY2p5MmhOL2VNZ1QxOXpkRUlibDFETmhKVWpnU0VUTy9q?=
 =?utf-8?B?V21TUm1NS0ZZTmdzaTZNcmRDVFoycGNGejZ4Ym13SkY0VXAzTWJ4Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <899647E62AEEBB4B8D5F67FD58156738@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b8f4999f-590e-4463-c2e8-08df5a9e254b
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 11:25:38.6425
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: E++itR1UQdUqtR2PnHyFtFo3uB8ZrTMxLRfXz1oyIj9dqiaylUReGnhneZ0nXNIyjKh4b+HRdCQ46bQWWjDOYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6297

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDIxOjMwICswMDAwLCBuZXRkZXYtYm90K3Nhc2hpa29Aa2Vy
bmVsLm9yZyB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlr
byBBSSByZXZpZXcgZm91bmQgMiBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8gY29uc2lkZXIuDQo+
IA0KPiBDcml0aWNhbDogMCDCtyBIaWdoOiAwIMK3IE1lZGl1bTogMiDCtyBMb3c6IDANCj4gDQo+
IElmIHlvdSBiZWxpZXZlIG5vbmUgb2YgdGhlIGlzc3VlcyBhcmUgbGVnaXRpbWF0ZSwgcGxlYXNl
IHJlcGx5IHRvDQo+IGVhY2gNCj4gaXNzdWUgb2YgTWVkaXVtIHNldmVyaXR5IG9yIGhpZ2hlciBh
bmQgZXhwbGFpbiB3aHkgdGhlIEFJIGlzIHdyb25nLg0KPiBJZiBhbnkgb2YgdGhlbSBhcmUgbGVn
aXRpbWF0ZSBhbmQgeW91IHBsYW4gdG8gcmVzcGluLCBwbGVhc2UgbGV0DQo+IHBhdGNod29yaw0K
PiBrbm93IGJ5IGluY2x1ZGluZyAicHctYm90OiBjciIgYXMgYSBzZXBhcmF0ZSBsaW5lIGF0IHRo
ZSBlbmQgb2YgeW91cg0KPiByZXBseQ0KPiAob25lIHN1Y2ggcmVwbHkgcGVyIHNlcmllcyBpcyBl
bm91Z2gpLg0KPiANCj4gLSBbTWVkaXVtXSBUaGUgY29tbWl0IG1lc3NhZ2UgKCdldmVyeSBnZW9t
ZXRyeSBhc3NlcnRpb24gaW4gdGhpcyBmaWxlDQo+IMKgIGFwcGxpZXMgdW5jaGFuZ2VkJykgYW5k
IHRoZSBuZXcgcHNwXyogYmxvY2sgaW4gZ3JvLmMncyBoZWFkZXINCj4gY29tbWVudOKApg0KPiAt
IFtNZWRpdW1dIEZvciB0aGUgaXBfY3N1bSBjYXNlLCBwc3BfZW5jYXBzdWxhdGUoKSBwdXRzIGEg
ZGVsaWJlcmF0ZQ0KPiBJUHY0DQo+IMKgIGhlYWRlci1jaGVja3N1bSBlcnJvciBiYWNrIG9uIHRo
ZSBlbmNhcHN1bGF0ZWQgZnJhbWUuDQo+IA0KPiAtLQ0KPiANCj4gc2VsZnRlc3RzOiBuZXQ6IGdy
bzogQWRkIFBTUCBlbmNhcHN1bGF0aW9uIGFuZCBlbmNyeXB0aW9uDQo+IA0KPiBUaGlzIGFkZHMg
YSBQU1AgdHJhbnNwb3J0IG1vZGUgdG8gdGhlIGdybyBzZWxmdGVzdC4gVGhlIHNlbmRlciB3cmFw
cw0KPiBldmVyeQ0KPiBmcmFtZSBpbiBQU1AgYW5kIGVuY3J5cHRzIGl0IGluIHNvZnR3YXJlIHdp
dGggT3BlblNTTCwgYW5kIHRoZQ0KPiByZWNlaXZpbmcNCj4gTklDIGlzIGV4cGVjdGVkIHRvIGRl
Y3J5cHQgYW5kIGRlY2Fwc3VsYXRlIGl0LiBJdCBhbHNvIGFkZHMgdGhlIFBTUC0NCj4gb25seQ0K
PiBjYXNlcyBwc3Bfc3BpX2RpZmYsIHBzcF92ZXJfZGlmZiBhbmQgcHNwX21peGVkLCBhbmQgcmVk
dWNlcyB0aGUgTVNTDQo+IGJ5IHRoZQ0KPiBQU1AgZW5jYXBzdWxhdGlvbiBvdmVyaGVhZC4NCj4g
DQo+ID4gZGlmZiAtLWdpdCBhL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL25ldC9saWIvZ3JvLmMN
Cj4gPiBiL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL25ldC9saWIvZ3JvLmMNCj4gPiBpbmRleCA1
YWFmN2E4OTdiMGJmLi5lYTcyMGQyNzcyYTk4IDEwMDY0NA0KPiA+IC0tLSBhL3Rvb2xzL3Rlc3Rp
bmcvc2VsZnRlc3RzL25ldC9saWIvZ3JvLmMNCj4gPiArKysgYi90b29scy90ZXN0aW5nL3NlbGZ0
ZXN0cy9uZXQvbGliL2dyby5jDQo+ID4gQEAgLTU2LDYgKzU2LDE4IEBADQo+ID4gwqAgKsKgIEJv
cmluZyBjYXNlcyB1c2VkIHRvIHRlc3QgY29hbGVzY2luZyBtYWNoaW5lcnkgaXRzZWxmIGFuZA0K
PiA+IHN0YXRzDQo+ID4gwqAgKsKgIG1vcmUgdGhhbiBwcm90b2NvbCBiZWhhdmlvci4NCj4gPiDC
oCAqDQo+ID4gKyAqIHBzcF8qOg0KPiA+ICsgKsKgIFBTUCB0cmFuc3BvcnQgbW9kZSBlbmNhcCwg
ZW5hYmxlZCB3aXRoIG9uZSBvciBtb3JlIC0tcHNwLWFzc29jDQo+ID4gKyAqwqAgdmVyc2lvbixz
cGksa2V5LiBUaGUgc2VuZGVyIHdyYXBzIGFuZCBlbmNyeXB0cyBldmVyeSBmcmFtZSBpbg0KPiA+
IHNvZnR3YXJlOw0KPiA+ICsgKsKgIHRoZSByZWNlaXZpbmcgTklDIGRlY3J5cHRzIGFuZCBkZWNh
cHN1bGF0ZXMsIHNvIHRoZSByZWNlaXZlcg0KPiA+IHNlZXMgcGxhaW4NCj4gPiArICrCoCBmcmFt
ZXMgYW5kIGFsbCBjYXNlcyBhYm92ZSBhcHBseSB1bmNoYW5nZWQuIEJvdGggc2lkZXMgbXVzdCBi
ZQ0KPiA+IGdpdmVuIHRoZQ0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IElzICJhbGwgY2Fz
ZXMgYWJvdmUgYXBwbHkgdW5jaGFuZ2VkIiBhY2N1cmF0ZT8gVGhlIGNvbW1pdCBtZXNzYWdlDQo+
IG1ha2VzIHRoZQ0KPiBzYW1lIGNsYWltOg0KPiANCj4gwqAgImV2ZXJ5IGdlb21ldHJ5IGFzc2Vy
dGlvbiBpbiB0aGlzIGZpbGUgYXBwbGllcyB1bmNoYW5nZWQuIg0KPiANCj4gVGhlIGxhc3QgcGF0
Y2ggaW4gdGhpcyBzZXJpZXMsICJzZWxmdGVzdHM6IGRydi1uZXQ6IEFkZCBQU1AgSFctR1JPDQo+
IGNvbmZvcm1hbmNlIHRlc3RzIiwgc2F5cyBvdGhlcndpc2UgZm9yIHRoZSBJUHY2IGV4dGVuc2lv
biBoZWFkZXINCj4gY2FzZXM6DQo+IA0KPiDCoCAiVGhlIElQdjYgZXh0ZW5zaW9uIGhlYWRlciBn
cm8gdGVzdHMgYXJlIG5vdCBpbmNsdWRlZCBiZWNhdXNlIGdybw0KPiDCoCBkb2Vzbid0IHN1cHBv
cnQgdGhlbSBpbiBQU1AgbW9kZSINCj4gDQo+IHBzcF9ncm8ucHkgc2tpcHMgaXBfdjZleHRfc2Ft
ZSBhbmQgaXBfdjZleHRfZGlmZiBmb3IgdGhhdCByZWFzb24uDQo+IA0KPiBPbmUgY2F1c2UgYXBw
ZWFycyB0byBiZSBpbiBwc3BfZW5jYXBzdWxhdGUoKS4gV2hlbiBpdCBwaWNrcyB1cCB0aGUNCj4g
cG9ydHMsDQo+IGl0IG9ubHkgc2tpcHMgYSBmcmFnbWVudCBoZWFkZXI6DQo+IA0KPiAJcG9ydF9v
ZmYgPSBsNF9vZmY7DQo+IAlpZiAobmV4dGhkciA9PSBJUFBST1RPX0ZSQUdNRU5UKQ0KPiAJCXBv
cnRfb2ZmICs9IHNpemVvZihzdHJ1Y3QgaXA2X2ZyYWcpOw0KPiANCj4gRm9yIHRoZSBJUFBST1RP
X0RTVE9QVFMgcGFja2V0cyBidWlsdCBieSBzZW5kX2lwdjZfZXh0aGRyKCkgYW5kDQo+IGFkZF9p
cHY2X2V4dGhkcigpLCB0aGUgInBvcnRzIiBhcmUgcmVhZCBmcm9tIHRoZSBEZXN0aW5hdGlvbiBP
cHRpb25zDQo+IGJ5dGVzLiBBcyBhIHJlc3VsdCwgcGFja2V0cyBvZiBvbmUgVENQIGZsb3cgZ2V0
IGRpZmZlcmVudCBvdXRlciBVRFANCj4gc291cmNlDQo+IHBvcnRzOiAweDA2MDAgZm9yIEVYVF9Q
QVlMT0FEXzEsIDB4MTcxMSBmb3IgRVhUX1BBWUxPQURfMiwgYW5kIFNQT1JUDQo+IF4NCj4gRFBP
UlQgZm9yIHRoZSBGSU4uDQo+IA0KPiBtYWluKCkgcmVqZWN0cyB0aGUgb3RoZXIgdW5zdXBwb3J0
ZWQgY29tYmluYXRpb25zOg0KPiANCj4gCWlmIChwc3BfZW5hYmxlZCAmJiAoaXBpcCB8fCBpcDZp
cDYgfHwgcHBwb2UpKQ0KPiAJCWVycm9yKDEsIDAsICItLXBzcC1hc3NvYyBkb2Vzbid0IHN1cHBv
cnQNCj4gaXBpcC9pcDZpcDYvUFBQb0UiKTsNCj4gDQo+IEhvd2V2ZXIsIC0tcHNwLWFzc29jIHRv
Z2V0aGVyIHdpdGggLS10ZXN0IGlwX3Y2ZXh0X3NhbWUgb3INCj4gaXBfdjZleHRfZGlmZiBpcw0K
PiBzdGlsbCBhY2NlcHRlZCwgYW5kIGl0IHJ1bnMgd2l0aCB0aGlzIGJyb2tlbiBlbmNhcHN1bGF0
aW9uIGluc3RlYWQgb2YNCj4gZmFpbGluZyB3aXRoIGFuIGVycm9yLg0KPiANCj4gU2hvdWxkIG1h
aW4oKSBhbHNvIHJlamVjdCB0aG9zZSB0ZXN0cywgYW5kIHNob3VsZCB0aGUgY29tbWVudCBhbmQN
Cj4gY29tbWl0DQo+IG1lc3NhZ2UgYmUgbmFycm93ZWQ/DQo+IA0KPiBUaGVyZSBtYXkgYmUgYSBz
aW1pbGFyIHByb2JsZW0gd2l0aCBpcF9mcmFnNC4gc2VuZF9mcmFnbWVudDQoKSBzZXRzDQo+IE1G
IG9uDQo+IHRoZSBzZWNvbmQgZnJhbWU6DQo+IA0KPiAJaXBoLT5mcmFnX29mZiA9IGh0b25zKDB4
NjAwMCk7IC8vIERGID0gMSwgTUYgPSAxDQo+IA0KPiBwc3BfZW5jYXBzdWxhdGUoKSBvbmx5IHJl
d3JpdGVzIHRvdF9sZW4sIHByb3RvY29sIGFuZCBjaGVjayBpbiB0aGUNCj4gb3V0ZXINCj4gSVB2
NCBoZWFkZXIsIHNvIHRoZSBjbGVhcnRleHQgaGVhZGVyIGtlZXBzIE1GPTEuIFN1cHBvc2UgdGhl
IE5JQw0KPiBwYXJzZXINCj4gZG9lcyBub3QgbWF0Y2ggVURQIGRwb3J0IDEwMDAgb24gYSBmcmFt
ZSBmbGFnZ2VkIGFzIGEgZnJhZ21lbnQuIFRoYXQNCj4gZnJhbWUNCj4gaXMgdGhlbiBuZXZlciBk
ZWNyeXB0ZWQsIGFuZCB0aGUgcmVjZWl2ZXIncyBUQ1Atb25seSBzb2NrZXQgZmlsdGVyDQo+IGRy
b3BzDQo+IGl0LiBjaGVja19yZWN2X3BrdHMoKSB3b3VsZCBzZWUgb25lIGRhdGEgcGFja2V0IGlu
c3RlYWQgb2YgdHdvLg0KPiANCj4gcHNwX2dyby5weSBkb2VzIHJ1biBpcF9mcmFnNC4gU2luY2Ug
dGhlIG91dGNvbWUgZGVwZW5kcyBvbiB0aGUNCj4gaGFyZHdhcmUNCj4gcGFyc2VyLCBpcyB0aGlz
IGtub3duIHRvIHdvcmsgb24gdGhlIHRhcmdldCBOSUNzPw0KDQpGcmFnbWVudGF0aW9uIGFuZCBQ
U1AgZG9uJ3QgbWl4LCBpdCBzZWVtcy4NCkkgd2lsbCBleGNsdWRlIHRoZXNlIHRlc3RzIHRoYXQg
Y2Fubm90IHdvcmsuDQoNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTQyMSw2ICs0NzYsMjI4
IEBAIHN0YXRpYyB2b2lkIGZpbGxfdHJhbnNwb3J0bGF5ZXIodm9pZCAqYnVmLA0KPiA+IGludCBz
ZXFfb2Zmc2V0LCBpbnQgYWNrX29mZnNldCwNCj4gPiDCoAl0Y3BoLT5jaGVjayA9IHRjcF9jaGVj
a3N1bSh0Y3BoLCBwYXlsb2FkX2xlbik7DQo+ID4gwqB9DQo+ID4gwqANCj4gDQo+IFsgLi4uIF0N
Cj4gDQo+ID4gK3N0YXRpYyBjaGFyICpwc3BfZW5jYXBzdWxhdGUoY29uc3QgY2hhciAqcGt0LCBp
bnQgKmxlbnApDQo+ID4gK3sNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gKwlpZiAocHJvdG8gPT0g
UEZfSU5FVCkgew0KPiA+ICsJCXN0cnVjdCBpcGhkciAqaXBoID0gKHN0cnVjdCBpcGhkciAqKShw
c3Bfc2NyYXRjaCArDQo+ID4gRVRIX0hMRU4pOw0KPiA+ICsJCWJvb2wgYmFkX2NzdW0gPSBjaGVj
a3N1bV9mb2xkKGlwaCwgaXBfaGxlbiwgMCkgIT0NCj4gPiAwOw0KPiA+ICsNCj4gPiArCQlpcGgt
PnRvdF9sZW4gPSBodG9ucyhudG9ocyhpcGgtPnRvdF9sZW4pICsNCj4gPiBQU1BfRU5DQVBfTEVO
KTsNCj4gPiArCQlpcGgtPnByb3RvY29sID0gSVBQUk9UT19VRFA7DQo+ID4gKwkJaXBoLT5jaGVj
ayA9IDA7DQo+ID4gKwkJaXBoLT5jaGVjayA9IGNoZWNrc3VtX2ZvbGQoaXBoLCBpcF9obGVuLCAw
KTsNCj4gPiArCQkvKiBSZWFwcGx5IGNzdW0gY29ycnVwdGlvbiBpZiBuZWVkZWQuICovDQo+ID4g
KwkJaWYgKGJhZF9jc3VtKQ0KPiA+ICsJCQlpcGgtPmNoZWNrIF49IDE7DQo+IA0KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0NCj4gV2lsbCB0aGUgY29ycnVwdGVkIGNoZWNrc3VtIHN0aWxsIGJlIHRoZXJl
IGJ5IHRoZSB0aW1lIEdSTyBzZWVzIHRoZQ0KPiBmcmFtZT8NCj4gVGhlIGlwX2NzdW0gY2FzZSBk
ZXBlbmRzIG9uIHNlbmRfY2hhbmdlZF9pcF9jaGVja3N1bSgpIGJyZWFraW5nIHRoZQ0KPiBJUHY0
DQo+IGNoZWNrc3VtIG9mIHRoZSBtaWRkbGUgZnJhbWUsIGFuZCB0aGF0IGNvcnJ1cHRpb24gaXMg
cmVhcHBsaWVkIGhlcmUNCj4gdG8gdGhlDQo+IG91dGVyIGhlYWRlci4NCj4gDQo+IFRoZSByZWNl
aXZlciBvbmx5IHNlZXMgdGhlIGJhZCBjaGVja3N1bSBpZiB0aGUgZGVjYXAgcGF0aCBsZWF2ZXMg
dGhlDQo+IG91dGVyDQo+IGhlYWRlciBjaGVja3N1bSB1bnRvdWNoZWQuIFRoZSBTVyBkZWNhcCBm
YWxsYmFjaywgcHNwX2Rldl9yY3YoKSwNCj4gcmVjb21wdXRlcw0KPiBpdC4gbWx4NWVfcHNwX29m
ZmxvYWRfaGFuZGxlX3J4X3NrYigpIGNhbGxzIGl0IHdoZW4gSFcgZGlkIG5vdCBkZWNhcDoNCj4g
DQo+IG5ldC9wc3AvcHNwX21haW4uYzpwc3BfZGV2X3JjdigpIHsNCj4gwqDCoMKgIC4uLg0KPiAJ
CWlwaC0+cHJvdG9jb2wgPSBwc3BoLT5uZXh0aGRyOw0KPiAJCWlwaC0+dG90X2xlbiA9IGh0b25z
KG50b2hzKGlwaC0+dG90X2xlbikgLSBlbmNhcCk7DQo+IAkJaXBoLT5jaGVjayA9IDA7DQo+IAkJ
aXBoLT5jaGVjayA9IGlwX2Zhc3RfY3N1bSgodTggKilpcGgsIGlwaC0+aWhsKTsNCj4gwqDCoMKg
IC4uLg0KPiB9DQo+IA0KPiBIVyBkZWNhcCBhbHNvIHJld3JpdGVzIHRoZSBvdXRlciBJUHY0IGhl
YWRlci4gTm90aGluZyBzZWVtcyB0bw0KPiBndWFyYW50ZWUNCj4gdGhhdCBhIGRlbGliZXJhdGVs
eSB3cm9uZyBjaGVja3N1bSBpcyBjYXJyaWVkIG92ZXIgcmF0aGVyIHRoYW4NCj4gcmVjb21wdXRl
ZC4NCj4gDQo+IEEgTklDIGNvdWxkIGFsc28gcmVmdXNlIHRvIGRlY3J5cHQgYSBmcmFtZSB3aXRo
IGEgYmFkIEwzIGNoZWNrc3VtLg0KPiBUaGF0DQo+IGZyYW1lIHdvdWxkIHRoZW4gYXJyaXZlIGFz
IFVEUCBhbmQgYmUgZmlsdGVyZWQgb3V0Lg0KPiANCj4gSWYgdGhlIGNoZWNrc3VtIGdldHMgZml4
ZWQgdXAsIGFsbCB0aHJlZSBzZWdtZW50cyBjYW4gY29hbGVzY2UuIFRoZQ0KPiByZWNlaXZlciB0
aGVuIGV4aXRzIHdpdGggRVhJVF9PVkVSX0NPQUxFU0NFLCB3aGljaCBwc3BfZ3JvLnB5IHRyZWF0
cw0KPiBhcyBhDQo+IGhhcmQgZmFpbHVyZS4gSWYgdGhlIGZyYW1lIGlzIG5vdCBkZWNhcHN1bGF0
ZWQsIG9ubHkgdHdvIHBhY2tldHMNCj4gYXJyaXZlLg0KPiANCj4gRWl0aGVyIHdheSwgZG9lc24n
dCB0aGUgdipfaXB2NF9pcF9jc3VtIHJlc3VsdCB1bmRlciBQU1AgZGVwZW5kIG9uDQo+IGhvdyB0
aGUNCj4gZGV2aWNlIGRlY2FwcywgcmF0aGVyIHRoYW4gb24gaG93IEdSTyBoYW5kbGVzIGNoZWNr
c3Vtcz8NCj4gDQpJIHRoaW5rIGlwX2NzdW0gaXMgYSB2YWxpZCB0ZXN0IHRvIGtlZXAuIElmIEhX
IGRlY2Fwc3VsYXRlcyBhbmQgZml4ZXMgYQ0KcHJldmlvdXNseSBiYWQgY2hlY2tzdW0sIHRoYXQn
cyBhIGJ1Zy4NCkknbGwgdXBkYXRlIHRoZSBjb21tZW50IGFuZCB0aGUgY29tbWl0IG1lc3NhZ2Ug
dG8gZXhwbGFpbiBiZXR0ZXIuDQoNCkNvc21pbi4NCg==
