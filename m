Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690737;
	b=fivSrboqA83OlVpdMG2hySgAyM31vcfPCa1aATmcGtyzrE/fLrCamPhMr5O7eGmwEr4x
	 njdtlpCO2IhlXMQ6rrBP9fuIgvPrmek/cw9t2xMf0WLQIR10hRyhxekGdgbq8R+wStxLJ
	 muZdzmx/XJpSdbHsG3eqEcdsPEshP/bH6x99WZshGFkH8VapttkImrf6xQe31sOZkIsOA
	 Gv3GiFlvupZI2isjC5j5ApgvmOGhL6JuqXKyGS+kSRPOTy976Aj3q/dWv71SgcijD1SY1
	 9KaV2S0qv0gd9fUiZT/eOWO1PkCFP6MImJGKbzM6Vj8y/s2re/lJ7OMe092XJteUQrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690737;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=OduSCOwmw0CpyZPdr8XzGH2FVfJITtWXGURu+4P0wUo=;
	b=5N2f5n9avvyCEhhA+55CL3i1qUWEs/ZjlctZurUC1sY6jnG66iIpNgUj7oJ15qmS4KXe
	 K6YAoRjZ16ZuUMvjKzBkbELluWsN0oDTIkIgQ7CxVVHxCP1I1QIxGb+JOS0FLAqnkn/2O
	 5fgs8ltF9SbZdTQEAmM+1RYXQscYFlGoiY4JtcmiZG0lpA7c+9P+goP/ldFvkMKTVee2E
	 N9keDEbVfh6RvIzz3uRNhEeKvVALFLpEp2Wtur71OMaw4ThFVlk+6C8ACwZ3B9PgvnGcH
	 3NS+dpfQvGM1kci1tXrChJJf163TJaIZrq+yOj90FQYHBFMzKv0IvrNteZL2vogiMcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=ArNmzwjW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.114
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021114.outbound.protection.outlook.com [40.93.194.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FC9606A69F;
	Tue,  8 Dec 2026 00:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FC9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=ArNmzwjW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ko9M1iepQgr1UeX864DH3zxCGIJpoWR1zK1405c8ggdAnjHND5e1TZGDyCC9YRugj3kOcSxrhOLoo+j+qYCgEol6+JcaW32LUFQUe7uUvV8SpO0Fb7z8ZxVW1CDSSlT8zikyEgMrm7GMnh0QkjDYXJfsGWAxCM6VNygLX1SBIOflrWJhi18nFWlu0Cp3v9zojrSDK+iQ1L95RsCaOwtPZ6r74L1/9MD2shEPwt42+2l1nMYOlrYmQMT3ajKyeTwGLUtRJXi9wNe2joFNAEI0drylmLXEdW1qvaYQsl6VuDMb8Zw4fM9R6LIAWCHiC5yGWrURIyR/1WmuZDdCtEqtsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OduSCOwmw0CpyZPdr8XzGH2FVfJITtWXGURu+4P0wUo=;
 b=A0UNx6Y7JWpo1rxONdP4P+fsab17LNjwOkOvY/rGPJAYjFop86EfC/jEVim7TXw/8oMrWbY+7ZMEZLsydOqaCz6IhWUb9ETZFI1AQoF9e+wd+i+yLQWkBSsHvzfcGnkAIjWiJLV8sBG6so5QQeP2AWp1bgD1hWx62m0tHUOSveEt7+bEIx0clr2guaVBF/S6XejBJ2q5vva94lGyDEnHLBBWSOcWdzb1MUtRwZPPQeAC5DiuD3woWbdcN4on4omFOOdHQyTs62u+skMBOLcB6OLap8po5mN9FDumVm+msp/wrPCcDNSmCv7K0rqvuJ7j5YVHe7tWJchVefrKqRxJ1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OduSCOwmw0CpyZPdr8XzGH2FVfJITtWXGURu+4P0wUo=;
 b=ArNmzwjWvn++y01x1SGcwWowme5OhnOB3ZKFUGtwvjFJCoMMeNrV29qC0u5DnmVfnuKDistRj3YRPU713mA5zDL67H1wGCi3KtbAvqHpkxuzVdCVViruz1rQW3xaSZ59p1QDIysrOoyHPsu8X43XLfbst+TcC1I/eWcML5S7DRc=
Received: from DS4PR21MB5909.namprd21.prod.outlook.com (2603:10b6:8:2ee::12)
 by DS7PR21MB3343.namprd21.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 00:45:33 +0000
Received: from DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad]) by DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad%6]) with mapi id 15.21.0731.000; Tue, 8 Dec 2026
 00:45:33 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: Leon Romanovsky <leon@kernel.org>
CC: Konstantin Taranov <kotaranov@microsoft.com>, Snehal Sanghvi
	<snsanghvi@microsoft.com>, "longli@microsoft.com" <longli@microsoft.com>,
	"jgg@ziepe.ca" <jgg@ziepe.ca>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH rdma-next v3] RDMA/mana_ib: Enable RDMA devices on the CDX
 bus
Thread-Topic: [PATCH rdma-next v3] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Thread-Index: AQHdhq1uKjWefO+vtEelV1B3+PXVNQ==
Date: Tue, 8 Dec 2026 00:45:33 +0000
Message-ID:
 <DS4PR21MB5909C96F2C2F635923FD5CC5BE562@DS4PR21MB5909.namprd21.prod.outlook.com>
References:
 <PH0PR21MB5918CB654FDD560F4CDD96EFBE4B2@PH0PR21MB5918.namprd21.prod.outlook.com>
 <20261203194323.GY31440@unreal>
In-Reply-To: <20261203194323.GY31440@unreal>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB5909:EE_|DS7PR21MB3343:EE_
x-ms-publictraffictype: Email
client-request-id: 99a76913-9781-46b3-8234-afdd1d9b0dfd
request-id: a431b08b-8a8f-4806-69ea-08df54c490e0
x-ms-office365-filtering-correlation-id: a431b08b-8a8f-4806-69ea-08df54c490e0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|38070700021|261028144727099003|7146999003|56012099006|261009223027099003|10067099003|261022105027099003|261026140227099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 NJ7sH+o2otjJGyeN6EeeD3X6Ert/QBNcRPetKtbIdMHwfJnzcYbbcMdBXazbxoEkf0hoa3xO5NI0y+eBJCe+c8iErp3mt1MfdUFOZZ4JdXPrdX482JqUCgj8vdCTrPKvfX+ywyqQKm6s31ETniGOZAV4jVj5GkRZpuAkSYg2extNySPoe7FWDAM7CGMnQDmKH5oL0h3UnnPbUawvaKpit5wD8UhGZ/m9kLebeOwjiAKaRNfUqjEFqETvJtzOhA3lFG2z4OxMdGSSJ/BDlZpjnJgU73M+WBa0CqGyNZTHicthxzPSnhNcDFOx8vKy1vAv+SP50kssxOxYdvo17ZvwqzX/HPo5vJkvrtFwNHfUU8mih3ExxFi1MYhKpoZTTYxKbvk6kOwyZpmmC3wAuRaz3AM7V1n/CeHZpvJd9Egzg+7X4jUm9bJu7BEcHJrjBnqo2B3995aeegN2EJ82tjM16SaeocCGtMDhckQToiI1ILGUjRU5dpv2jXzhflRoKn/phkoLmm0MikvbBxmyBNpyK5ZwXff/nluh24DDzPz47rvyz7H6aSwMLpN2J0zwKgNUE51xwwasieDh9Oj7g1zkj8fvcNsa21s5eBAH6RsEVKIfpohpPhHzWFdFtG7BSEz3VI4EZ/2lDJNdV3xHWB8eN87QU1dpmDkcKgT2mWD+Ctb+iuMUduhDcoC4tWQ+iTodVm12S3T6B7cvR6cPFon4UbEPBCbhSeprb2u5jDW0/xc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(38070700021)(261028144727099003)(7146999003)(56012099006)(261009223027099003)(10067099003)(261022105027099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?IexUlIfjbb2dtrqqskTM68KwfUu2rfBHZpHdT0no+6EMnBY5esEi+gre/LwK?=
 =?us-ascii?Q?trvGo9WNjdE/h2goCu6YP4k+70dKEDH1jiLGoTSCeSzLyCVz6x38HLrF3kEx?=
 =?us-ascii?Q?9Oavy1SNXhlfYtQMy9tzHErR3Fm98l62APVbveyHaoDA0CKjjFhYK3XYyjKK?=
 =?us-ascii?Q?0JJP6nseKPbgDAAZKQjur7jEGoah6GAEFmnTA6CbA2kDItt+iMOt4T7QSiOq?=
 =?us-ascii?Q?tFKJsCVeD4Bb5VFM4QrA92MTb6qifAXXk8ApW+fFsywlTd0KM3lU1fqnDNON?=
 =?us-ascii?Q?2dPpywnNsxuzW8BUm5CLF1DIQExaAZeeNMBZOOmTW24297/8bMCg749xbP0V?=
 =?us-ascii?Q?/bGohSiZdIzSnH9eDAnInbf2jfYfLYKaROU3TMuS4KvvdDMWjyo1Rxg2nkmK?=
 =?us-ascii?Q?0eBP0sk9yeqgcwgpvfoGlcwxr14Z55zyhR4CTAmAipc1n6SH2J4J6b1crKjd?=
 =?us-ascii?Q?K6lH5ChA4R0fBGO2Exp1yJXmvfhEKlhwad72LuM3RU1HeoV2fk3WUdi3vvFF?=
 =?us-ascii?Q?13iAHOcXMSXg5CBNcI+hFA0gS1vPm5BNgq1UyyBbbdDKJoH6+jFbFcAOr8Dm?=
 =?us-ascii?Q?x/GaJy/tecxrb+z9eaDvza1qoimtJXIjEBFvcCwekHcKXF+gEKJ3DoV4iS2s?=
 =?us-ascii?Q?7uz5l7ZTww8EPSybNETDcA89O7cluHLgJOyUpLs0phTK7xQyFL1btqcG0Gji?=
 =?us-ascii?Q?dD3PCTj/bXqIULkEjf9IFA1Qb5hefYd8JTq6h6N73JNErZaogYg0g/ao1jgt?=
 =?us-ascii?Q?TDyxT4YhpO3axkKyiLSMsZhkN7njB6a9oLp5lTI8CHiUUV7VrRmtCZu+qCLY?=
 =?us-ascii?Q?QrSL0HxS9oiluLppGV39QcDu4/LUthjInqnDNtXoEsubijom4FoNCUimu6ZW?=
 =?us-ascii?Q?tOv3xm075uk/sqvbwRKZBvaEIlM7RoGfoppqLpK3QRNrCb1LDGo9RbmwDcN3?=
 =?us-ascii?Q?rYupH4nMmJJvoYBLhT8Mmusb8l4h4o3FwQA4JzbYY/G4THjKOMF49t/FLcei?=
 =?us-ascii?Q?ugdz4muwA9yM9kPGYGtmXkdqJlDVJQqlz6ort7ITJEUowyY9yK4uMd/ZDGPq?=
 =?us-ascii?Q?CatRjfsAUgTuncPC1FYVxk3x9kP74Guhj05ZgN83yphlVOVZyBWKcmoBwS3N?=
 =?us-ascii?Q?M9IqZXHhF3D8oMHckccRE4WqFtao+MT5q43abLRheUaNP0NcufjsQv/9eCUm?=
 =?us-ascii?Q?oUKjbC88c9Y4L6gApdzc4UtrH0pf1/WM6HUTBWtLwLbUc636C46zWdy+Eprt?=
 =?us-ascii?Q?GBEMtxlkUqE3wC2hWO+9l9dKBlkpXLwDn4KRlj0qpkExYRzT4l2REeQKnKbU?=
 =?us-ascii?Q?vU67Vc1QPGnuUzESptOJ+bpLIqyXcaLmTFon7GWPJK2KA1ECY/+RIvKgzy9b?=
 =?us-ascii?Q?p/sAewbn38u/VqT/dcvkX3ftxSV7/2UScxKwLNRHZWHAMNPZG4TE4QGB5KOE?=
 =?us-ascii?Q?OmzWx5khGwbYEFfaqT0vM9oE6ela6QaNhZ1COLKKQPlJ/Fu2kTMM1N5kCO/R?=
 =?us-ascii?Q?N+0743U4lSWwjnTrJIyG+nqiqLnbCddYTBqDdg1vh8it9dTUG+n0qlJJb24y?=
 =?us-ascii?Q?KWitBH+l3MCOgqFyAEuQdP95j4ERpAz2lJH5jf6Omo4732CgMsX0NxGBmeKA?=
 =?us-ascii?Q?S1K1fTNp5tb22MeNfGHBC3oj03a9yGvdE+HzbIvX0hMn608+jBxh58C2Tnla?=
 =?us-ascii?Q?vWm+Kw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR21MB5909.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a431b08b-8a8f-4806-69ea-08df54c490e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 00:45:33.0578
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: trPxfOoUUT0FdNw9/cY9bSqZ0wa29siovWR3Xkf7tTnnzVM0uHMiQtOCt73TtpP0OXEP+KcJ+iXcN3/27SY9Fw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR21MB3343

On Thu, Dec 03, 2026 at 09:43:23PM +0200, Leon Romanovsky wrote:
> On Thu, Dec 03, 2026 at 06:34:37AM +0000, Zhiyue Qiu wrote:

<...>

> > +static void mana_cdx_clear_dma_parms(void *data)
> > +{
> > +	struct device *dev =3D data;
> > +
> > +	dev->dma_parms =3D NULL;
>
> Like I said, this is not needed.

Thanks for the explanation.=20
I removed the cleanup, and the next revision (v4) overwrites dev->dma_parms=
 on every bind.

> > +	if (!gc->dev->dma_parms) {
> > +		gc->dev->dma_parms =3D devm_kzalloc(gc->dev,
> > +						  sizeof(*gc->dev->dma_parms),
> > +						  GFP_KERNEL);
>
> I generally avoid devm_* interfaces when the allocation and cleanup paths=
 are explicit.

I have replaced devm_* with explicit kzalloc and kfree.

Thanks for the review,
Zhiyue
