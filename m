Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537996;
	b=pzUoAnGQU8cSgkHo6ZF3CVU08udZ9DK1SnsA8C5j06CA90nzj2gAShAhAEWec6mGWHK+
	 XCxxVlF+MBmNgAoSA+oQS07ZVSJ/u4RjBsTgqxF+2ujMCFvw+NkvlDi5MwAHT2DORsyKi
	 I/OA0vvUaV7LQ1FTMIwzRoUc3vydtfNpvpQ+wKCOwdbD2OpmyBAayc/ElkvirCLqXJj9+
	 H9cyBqh9ZJ1HPUIGxJIH51OdtAUJA6NqLIuLhEDYr7ZgYn9HpOySSi2LnbLw5zdAZpbeO
	 DHgEIPlUIW+bu8QxY3v3O6FunGFW0RXgETG7jH6/3oFMfdhOFFacDDe+7/Fpv5lEHkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537996;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1ZoaoPq0mNkz6w8BENQKJhRNkFJJ6e2U95QvEl/SRJo=;
	b=4IKERmT+g1t0dXryzsSavLTWHU1IMIs+PZ6ixBXazNKpyf3yvf63PIXf9XYQwbZGzOWZ
	 DFUSdBo+zXYn3nNWBQraAWampOxcxf+SDjDHP8B60FnocdcN2ojm3bmPoJOe6ItwBLfEq
	 KkEbGeogoL2ot6yOw9WbL7VFYSZi5JVDxtltds/lzH8cDfKTaYfg11dT6M0E2/OiCRVq3
	 p9GoR6w0USlzybO0NuPFSuzFxEHLdi5zFmzvhdjfNSPT17xoiBqugRetuIzTYmVz93kTL
	 iv2Falmxxzqgh+azqbVJrgNsMzvtMu8z6hvqtub+JZ45L4bZWgUKvLPldOIyu1lp22w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iNbI4Fo5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.66
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012066.outbound.protection.outlook.com [52.101.48.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4A4606A31D;
	Thu, 17 Dec 2026 20:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iNbI4Fo5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zz9l7IqiBP31mtS+4A9auvpGkJ75N4FbSpvMy+a0Ljqwg6Fcvvg9oTYq8fZQ59JhTyikYFJ4S+P1ld42BPtEDF1UU7XkBtS4K7Cl4wNkRZH2weioKFha6oexSTtJuxJE0Ix0SigppG5AmAt7G/P3Cae0GF9Gn+A6qN/SyJO4hhtr2zZp+197QIe7riV3+LNW1iZS591Vc4KqXPyO17WnkDixvvTbGCBFojxFbKyB5tQhb2VHmPhb5KVjZ1/SHD9EKh/Jtimn75kNOcEu+vPlSRLDrq4DZJCRuDESVCME4hoKrc3CRoOqlkLYy1DzpDa2WAxhVzwARII5x7IzyJn0ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1ZoaoPq0mNkz6w8BENQKJhRNkFJJ6e2U95QvEl/SRJo=;
 b=IXPKkBxB/eGYu8f5FCv6e8kD3/CEsf1ovhEY9jDuz0d1OU+flhi8YdjBLs7AwvoEZbhOuAmCi4Hot0wdDjzh3yaNlQV0E+m0RLXiM+AajXTr14ZRBkjLMYkRGPnWpceX2ou1iCzBTTSaGthUpfzRAXLHpp8vK1BA58ErF8gNF3al9PZ08ZTsM4s5T+zoP9WpoR5pPveQ2TMAgJwX5TtuD3p46czryD1Kyn3e38YgsYneC/ri6bR0ew5ZojnHL6FRMrrcfH8DucK4UpOZPJfIRWyagcFjynVzFnEshff+rO9vmMMDtB8QJ7t/ChkpzQpvFTTB8On5/SY1rACCzxpAFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1ZoaoPq0mNkz6w8BENQKJhRNkFJJ6e2U95QvEl/SRJo=;
 b=iNbI4Fo5Tu7JO4dH0uqHoBcgxtzhHb4q7SFJni/f95t+EMksVBZbbBCueYjzGjw14PzScadZdWGeHKUryul9wAYZ6NcVyyfRLf6jJNajiREF3B7MKhXs81UkvK0nMl+4B6mzUI039ViBbCq1UrFZ2eHQKjxtYaq2KpDH3SeNtV6IKKxdqtJRYw+mn2DrpSWOG+H9HNsD4jSZs3aylv7kIZ9kkC6Hebm8OIaSbsZa0dMBZhAngh40yd4MU6YnPkiQZ0daxr1S7t93FLkgN3zE2B3MYtz4Ob8KQIF2LNGhMfdqCEL/UHAp3gAnd3ek/7A3kSYnjKwm/pyUSvya+efj8Q==
Received: from BL4PR12MB9508.namprd12.prod.outlook.com (2603:10b6:208:58e::22)
 by SA0PR12MB7075.namprd12.prod.outlook.com (2603:10b6:806:2d5::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 20:06:27 +0000
Received: from BL4PR12MB9508.namprd12.prod.outlook.com
 ([fe80::fa58:8d00:f69d:cc4f]) by BL4PR12MB9508.namprd12.prod.outlook.com
 ([fe80::fa58:8d00:f69d:cc4f%7]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 20:06:19 +0000
From: Sean Hefty <shefty@nvidia.com>
To: "eric.davis@broadcom.com" <eric.davis@broadcom.com>, Jason Gunthorpe
	<jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
CC: Michael Margolin <mrgolin@amazon.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH rdma-next v4 07/14] RDMA/core: query the semantics a queue
 pair type guarantees
Thread-Topic: [PATCH rdma-next v4 07/14] RDMA/core: query the semantics a
 queue pair type guarantees
Thread-Index: AQHdjleehvqEKGyzc0uxGwBbHX2oBLdho9gA
Date: Thu, 17 Dec 2026 20:06:18 +0000
Message-ID:
 <BL4PR12MB9508E8DECBA49D27B9921740BD5D2@BL4PR12MB9508.namprd12.prod.outlook.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-7-e4e3e9075b44@broadcom.com>
In-Reply-To: <20261217-uet-ib-core-v4-7-e4e3e9075b44@broadcom.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL4PR12MB9508:EE_|SA0PR12MB7075:EE_
x-ms-office365-filtering-correlation-id: fbc4eea3-7f83-47d1-a3f5-08df5c7936cd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|56012099006|11063799006|38070700021|18002099003|22082099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 BlXDX3uqoYx6CWap/iHUAOVqZXQY3OaOLcs4rY356fKGF4imHxVZMPS2jsbl42F0ccU5d6pdBGMiRM0YExlIuiQ0RHCNkV9dX6OC8mRc59YNx2fJPpvfLKrwUEp6J10m96p1ZqREXRBF5TckBWnJOTrxCseKpnEMJ/LJDT/YcQWDQumvCzQgt704f9bo/y3oaRUwfjLWFCCRLrt0vdlpZ5QERKTpEGTte4zw3zJRtvgwTD6xuC8CbfL4wGyMxEJ6EZ5qKGcRu+726M3bIrC+An2RHZR0kY0SHARypihklH9yMhjz9IKBkA4he8Sxz2VxPpJeist48F2iwskSlG07HoWE/oYWG5GNNTromxgF75CjtZ9+/KWf3/vXNblRGvI4GrLAqGVOjaU/4T/n0UtYJmjMqcG+UmzZCcLyL6IUbfb1oTh6FrT/JoVMlOsf8WA6YewdhSeXPGFK3Fw/tzHQlgLz5WrwPG1oOO/869bs07lFWcVKTN0jbDV/dp3rVXzjjBqLJOU6rhRyiG3ROgLyDpdXmu+EZ0ywFRQZzrqODbaZQHqdH/qRu/EtXj/OdPjOXZfC42xSUE6+sadbhipZvR9L4rn1Pl17qq4iYIvc3MDLG9tpQANE8G08I+3o0viNY5T0NtSejgpOZZAF8haQqzeqbMGeD5e4ZivDQ+oA0Y8y4v1yd0gaHwgKAdFOml4nakXYsq2WQbMi9/5PLiB6rzUF7/JIk1x1Q2mzjAdA7/U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9508.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(56012099006)(11063799006)(38070700021)(18002099003)(22082099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RlFWWGFxRnlXSmtvLys0Nkh3L29xelR2elIwUGNpMVhMbWNCNTQ5dGV0dzY1?=
 =?utf-8?B?RGRucldyMVk2VSt4UVN1eUNXeUwyWnZrK1czYk8xZHQ5STI0eWlVcEVJUmVM?=
 =?utf-8?B?WXljNGJ6OE9KaGk0V2F6OE5La0wxdUhmYXFXZzhXRG1Yb2F6WlErN0V5U08x?=
 =?utf-8?B?ME85TllJYnh6ZnkySWVFaldxbXF2QmtzV3kwTEpGQ0VRQzZib2lXKzVSdFFF?=
 =?utf-8?B?cmJGSzFDTklPc2hlelBYUGloYVV0M1dqSElFR0hPdkx2SmQ1d1VqdWJpeUxQ?=
 =?utf-8?B?dmM5ZldtOUdhejM5dVAyL01HbVJYcVBaalJ1OHVXZytFc0FvRFhrRHNWQ2RQ?=
 =?utf-8?B?ekRUYzcvMDRSQnRuTVI3YzlmSDFjeVpMVENNUUhPbDd1NHdYRTJxZkNHN1Zz?=
 =?utf-8?B?K2VpMi83NnlVM2ppeXBnSHI5Q2VtZzhMWURXRDRLclZiMU5Pb1RUek15RFdN?=
 =?utf-8?B?aGxnMjVLa0YvamdoTGdMdXMyV0ZkK0RFNk11OTBYYVBUQ3lpQ0ZqWGxmRTQ1?=
 =?utf-8?B?ZHhHSXNvZy9jRE5KcXFrVXAzOW03ZGZMczA4RnhGV2JmN1VBQTJlOGdGUFhZ?=
 =?utf-8?B?a1A4LzVrNlNkWmZvN2R2b25wcWZPN1JPRWwvdmVkL29zNkVIRVpmV1B5cDdj?=
 =?utf-8?B?cXl6bDBrMzdBNTJya2lHcnNwL1phNnJFQnc4OURjOHJiR1IvUEJHUXJuQmlU?=
 =?utf-8?B?bUR2UGFFRmsrdjFMV2t2ZEEyRkVtU2xLa3hQMHJ0bEdRSlNRNmw3TGFqSVRU?=
 =?utf-8?B?R1FyczZ4dGZ3VFUwamJmNmJCRmNjR09abSt4NWpvZ0hNOXN2T05kRVlEWDNV?=
 =?utf-8?B?ejNBYkpmR3lTZkdIamtvQ01kVE1PRVlwamtleUplNGtFSWNrcG5VOUcvOERz?=
 =?utf-8?B?MEFGMVV4OGFLQmRpeVU2M3NLZGRCQ2F6K2JoSGdabU9uc0RlMmEzSTRQSnpr?=
 =?utf-8?B?YzFzSlBPUVZRN28rODJROGlGQ29LWDc5QUpkQ0duNVoyQ2RrMkdLN2x1OHRD?=
 =?utf-8?B?azE3cVJiVlpzRHllSVFvNGZycGwzT0RxSmFWdVJCNXdPZWxxMnZZWFAyV2xW?=
 =?utf-8?B?VDE3Qzk2dGlnVkdGU3FWUFFmRFo1UWlrZUtwQTdDSVk5ZXFheGNvTFZqS0xq?=
 =?utf-8?B?bW1ERHFrRVVsR1dSbGVrcEFxb2JTNVBnajZTcGk1V3lpQm5UamtncmZ5Q3Z2?=
 =?utf-8?B?aVY5Y3lmeHRtV0JxUGR2U2U5SUJsaUZrS2p3NUhrcVc2dTltZFpPVm1rWC9E?=
 =?utf-8?B?T3VvdUtqOHRzRjBob3ZZVEs0bDJWOEhEaGxSeUNpMWRtcEg5dmZUbnlCVWRs?=
 =?utf-8?B?cTAwdWc0MTNGUGdUdzVTM09RY0hZaFRWVWRXSDc2TW5KUDR3eDRLVnkyeFRp?=
 =?utf-8?B?WnFoalhseGRndzVyb0IwQ1lTOE5GQkhrN3MyZG5vRER3alduOWQ0U2pvNlZl?=
 =?utf-8?B?WTJJM20ycEk4MXpsZHpBcXFIWU9QRVptdEVLK0FFcE9pREcxUnZINTFyVis0?=
 =?utf-8?B?akhOa1hNZnMwdUZyeWNHOXdrS2JBM1hDc2dHU1gxM1NFZldjRW5OUUkyK3RC?=
 =?utf-8?B?cGRrNTQ0dklScC9zSG0wRjFQZ21yUkxPRkU4Q3F3Wk1GYmQ4aVdRY2R4WWpm?=
 =?utf-8?B?NHJKV2I3S1l1RGUwU3NSUHRkcno1a2EwSHpIUnFhOXZwLzh2OGRRYmdqZndZ?=
 =?utf-8?B?aGNma2tPSzYyQVFEYlY4R3dlRXpRZDFpaUw0KytyWmZHVVBxclgwMzdNL2Qw?=
 =?utf-8?B?anNLMkZQMGFoMDdoc3Q1bmk0elVONVFGME96bW5JMDA0WExXbXhHZ0ZlcVR1?=
 =?utf-8?B?ei93aFZCWDNGOFJJYWxrNU5RWnN1MWdsaDV1ZUxjMDFwMFY1RHZQdENqOEg2?=
 =?utf-8?B?MWdJcVZLTDdPOHcvelc1WmRwNXR0RCtMSGEyUEFJK0l1RWtNSTUxNGdaOXIv?=
 =?utf-8?B?STFHQ1E4ckpaSDkvS0lDbGF4MzZJYTVIZ3B2c09zSEVxcCs2Ymx4QUVlb1hp?=
 =?utf-8?B?elBCSk1XRFRxZ2VTSHVHdkVQU0FQNWJrVkoyc0J4b0MvaFFCeG5jRlMwemt0?=
 =?utf-8?B?V3llUkF1Zy9XRjUwaDhxU2dtQTF2R2tObXBNRHNUbWdOa2JtWmJlQ0NpaXd1?=
 =?utf-8?B?MWRtWWMyTVJzNXRJVG83U3hXQkI1OW5oVDVXbzN1Z05ndDJCckdzN3F5aCtr?=
 =?utf-8?B?MVdwckZCNW1RSWhMbVVRaUE3MDczWEZvQ2dGUWc3WDRlaGRqTmJNdTkrQkdB?=
 =?utf-8?B?NDRmR2FiTk4zVU5IVUFmRW1nb1gwRGQwUVdEUlBOMlJhNFhQcmdpQ2FCd0h4?=
 =?utf-8?Q?N2KQ+uiFgLgMOXmUbO?=
Content-Type: text/plain; charset="utf-8"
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
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9508.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbc4eea3-7f83-47d1-a3f5-08df5c7936cd
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 20:06:18.9123
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H3gvw0tKS9QcUahxaYi/+hXdsSy0Dw7qhq+OPHLP5WXJbPmtwgaJsvVMbbUpO7TzUhg1/wCwtH6na91ncfFsTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7075

PiBBbiB1bmNvbm5lY3RlZCB0cmFuc3BvcnQgb3JkZXJzIGZhciBsZXNzIHRoYW4gYSBjb25uZWN0
ZWQgb25lLCBhbmQgaG93DQo+IG11Y2ggdmFyaWVzIGJ5IGRldmljZS4gQWRkIGEgZGV2aWNlIG1l
dGhvZCB0aGF0IHJlcG9ydHMsIGZvciBhIHF1ZXVlIHBhaXINCj4gdHlwZSwgd2hpY2ggb3BlcmF0
aW9ucyBpdCBvcmRlcnMgYWdhaW5zdCB3aGljaCBhbmQgdXAgdG8gd2hhdCBzaXplIHRoZSBkYXRh
DQo+IHN0YXlzIGluIHRoYXQgb3JkZXIsIHdoZXRoZXIgaXRzIGNvbXBsZXRpb25zIGtlZXAgdGhl
IG9yZGVyIG9mIHBvc3RpbmcsIHRoZQ0KPiBsYXJnZXN0IHBhY2tldCBpdCBwdXRzIG9uIHRoZSB3
aXJlLCBob3cgd2lkZSBhbiBpbW1lZGlhdGUgaXQgY2FycmllcywgYW5kDQo+IHdoZXRoZXIgYW4g
UkRNQSB3cml0ZSB3aXRoIGltbWVkaWF0ZSBjYW4gY29uc3VtZSBhIHBvc3RlZCByZWNlaXZlLA0K
PiBjb21wbGV0ZSB3aXRob3V0IG9uZSwgb3IgYm90aC4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IEVy
aWMgRGF2aXMgPGVyaWMuZGF2aXNAYnJvYWRjb20uY29tPg0KPiAtLS0NCg0KPiArLyogT3JkZXJp
bmcgZ3VhcmFudGVlcyBiZXR3ZWVuIG9wZXJhdGlvbnMgb24gb25lIFFQLiAiWCBhZnRlciBZIiBt
ZWFucw0KPiArYW4NCj4gKyAqIFggbWF5IG5vdCBwYXNzIGEgWSBwb3N0ZWQgYmVmb3JlIGl0LiBB
IGJpdCB0aGF0IGlzIGNsZWFyIG1lYW5zIHRoZQ0KPiArcGFpcg0KPiArICogZG9lcyBub3Qgb3Jk
ZXIgdGhhdCBjb21iaW5hdGlvbiwgYW5kIGFuIGFwcGxpY2F0aW9uIHRoYXQgbmVlZHMgaXQNCj4g
K211c3QNCj4gKyAqIHdhaXQgZm9yIHRoZSBlYXJsaWVyIGNvbXBsZXRpb24uDQo+ICsgKi8NCj4g
K2VudW0gaWJfdXZlcmJzX3FwX21zZ19vcmRlciB7DQo+ICsJLyogYXRvbWljIGFmdGVyIGF0b21p
YyAqLw0KPiArCUlCX1VWRVJCU19RUF9PUkRFUl9BVE9NSUNfUkFSCT0gMSA8PCAwLA0KPiArCUlC
X1VWRVJCU19RUF9PUkRFUl9BVE9NSUNfUkFXCT0gMSA8PCAxLA0KPiArCUlCX1VWRVJCU19RUF9P
UkRFUl9BVE9NSUNfV0FSCT0gMSA8PCAyLA0KPiArCUlCX1VWRVJCU19RUF9PUkRFUl9BVE9NSUNf
V0FXCT0gMSA8PCAzLA0KPiArCS8qIHJtYSBhZnRlciBybWEgKi8NCj4gKwlJQl9VVkVSQlNfUVBf
T1JERVJfUkRNQV9SQVIJPSAxIDw8IDQsDQo+ICsJSUJfVVZFUkJTX1FQX09SREVSX1JETUFfUkFX
CT0gMSA8PCA1LA0KPiArCUlCX1VWRVJCU19RUF9PUkRFUl9SRE1BX1dBUgk9IDEgPDwgNiwNCj4g
KwlJQl9VVkVSQlNfUVBfT1JERVJfUkRNQV9XQVcJPSAxIDw8IDcsDQo+ICsJLyogc2VuZCBhZ2Fp
bnN0IHNlbmQsIHJtYSBhbmQgYXRvbWljICovDQo+ICsJSUJfVVZFUkJTX1FQX09SREVSX1JBUwkJ
PSAxIDw8IDgsDQo+ICsJSUJfVVZFUkJTX1FQX09SREVSX1NBUgkJPSAxIDw8IDksDQo+ICsJSUJf
VVZFUkJTX1FQX09SREVSX1NBUwkJPSAxIDw8IDEwLA0KPiArCUlCX1VWRVJCU19RUF9PUkRFUl9T
QVcJCT0gMSA8PCAxMSwNCj4gKwlJQl9VVkVSQlNfUVBfT1JERVJfV0FTCQk9IDEgPDwgMTIsDQo+
ICsJLyogcm1hIG9yIGF0b21pYyBhZ2FpbnN0IHJtYSBvciBhdG9taWMsIGluIGFueSBtaXgsIHNv
IGVhY2ggYWxzbw0KPiArCSAqIGNvdmVycyBpdHMgUkRNQV8gYW5kIEFUT01JQ18gYml0DQo+ICsJ
ICovDQo+ICsJSUJfVVZFUkJTX1FQX09SREVSX1JBUgkJPSAxIDw8IDEzLA0KPiArCUlCX1VWRVJC
U19RUF9PUkRFUl9SQVcJCT0gMSA8PCAxNCwNCj4gKwlJQl9VVkVSQlNfUVBfT1JERVJfV0FSCQk9
IDEgPDwgMTUsDQo+ICsJSUJfVVZFUkJTX1FQX09SREVSX1dBVwkJPSAxIDw8IDE2LA0KPiArCS8q
IGNvbXBsZXRpb25zIHJhdGhlciB0aGFuIHBsYWNlbWVudDogc2VuZCBjb21wbGV0aW9ucyBpbiB0
aGUgb3JkZXINCj4gKwkgKiB0aGUgd29yayByZXF1ZXN0cyB3ZXJlIHBvc3RlZCwgYW5kIHJlY2Vp
dmUgY29tcGxldGlvbnMgaW4gdGhlDQo+ICsJICogb3JkZXIgdGhlIHNlbmRlciBwb3N0ZWQgdGhl
IG1lc3NhZ2VzDQo+ICsJICovDQo+ICsJSUJfVVZFUkJTX1FQX09SREVSX1NRX0NPTVAJPSAxIDw8
IDE3LA0KPiArCUlCX1VWRVJCU19RUF9PUkRFUl9SUV9DT01QCT0gMSA8PCAxOCwNCg0KUmVwb3J0
aW5nIFNRIGFuZCBSUSBjb21wbGV0aW9ucyBpbiB0aGUgc2FtZSBvcmRlciBhcyB0aGV5IHdlcmUg
cG9zdGVkIHNlZW1zIGluY3JlZGlibHkgZGlmZmljdWx0IGZvciBhbiBSVSB0cmFuc3BvcnQuICBU
aGVzZSBiaXRzIHNlZW0gdG8gb25seSBtYWtlIHNlbnNlIGZvciB0aGUgZXhpc3RpbmcgUVAgdHlw
ZXMuICBCdXQgdGhlIGRlZmF1bHQgZm9yIHRob3NlIHR5cGVzIGlzIHRoYXQgY29tcGxldGlvbiBv
cmRlcmluZyByZWZsZWN0cyBwb3N0aW5nIG9yZGVyaW5nLg0KDQpTaG91bGQgdGhpcyBzcGVjaWZp
YyBjaGFuZ2UgYmUgZGVmZXJyZWQgdW50aWwgYW4gZXhpc3RpbmcgZHJpdmVyIGFkb3B0cyB0aGUg
bmV3IGZsb3c/DQoNClNlYW4NCg==
