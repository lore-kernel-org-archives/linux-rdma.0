Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965972;
	b=E6FbzsTSt2GkgvXeQfEyQR0lC/VQ2n3fxG3jV9qTlZ0gPNEr2ct3a/1fmFCWhqbeDICp
	 Vki+Xwt/ZyPZDf18BCx1L+l0XXX5+ISU0eO9gt2SY/sjLN6uCdiMFFTh/AxFlm8LTxjUT
	 3Drp0XThnfhrwDhl4yqThXL85nox8SlcmPKsYhqRjaL/xbSNWIak/OUJcwU4NI29qkRa3
	 dXxqasams93BsfsVDj8VSx8pjL7+rPQy72hHolx4K2oROVT+/2QBzVgyXzCPPiHAAoj7D
	 0y23rJc7RNWKQKVEAm3wkgzQ2dNwoW7nRWkqJVD6GQHRog7Q0w2OROffkG/abgQAkkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965972;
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
	bh=VSDVNNa0Ow9eu12eaFQBisGXCHWaMMz6IHbiLsNKDyY=;
	b=Lcgaxyy5iFDCSYwlCVamtNE54ml2X7Pq5Ba+aPwJkcSagKiXRihfgkyKp6KzJfzcSMsA
	 8IHSsM+2RAF/g2xNSWztaIFA2kPb6cexluTrOJaSvUSyGozMgg/MUf3vy5ZwOoPq9fCZe
	 NNBAHyv+NC0TxyTZA8jRdoeBac6yCb9VKbPa/LfnN1I6++avvyrav1cZgETDWUkftbH6v
	 Jq/FhnTwIXQwTcWG3cAt/C4qZi38bmvFtr5R2suAH1I3YYTPr+ZbyS+jX7b1pWOKa9oKa
	 Hado++s65YLniqOwCc7m73BZW9VwRAmTgWaTmBWcPBeRMSiDC0hMK4Bk5d/JqIIfZcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=eeD03Rw9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.128
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11023128.outbound.protection.outlook.com [40.93.196.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B59606A31A;
	Fri, 11 Dec 2026 05:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=eeD03Rw9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gX6B1ErzL5aQKjBX2gWl2R6n1xYYI40gtne5VL0RYwwgYBjyQrgwS8r6XehEVhJjlHVhwdXczoZJhqTNYG+sCXeNVIP8gwr02dg4kLK7FJ+JoNUX5Q4vtfjJS0Kd53IzkavPOVKapqQLQlOSNc78O9lY0SAqDFGp+CTJKQbaj5oONrUMI5sNKyEcQl+S/1cK/c4aRILdIdMqP3Sr2Mcmaiyc4gnxaQEZ9VnsM6fZvyxApGBq3h2WvmuvH21qO2IHp4XWp0MajCCagpeHgYWJCxhXlpD5k8hOJQtghHDU07Qdvz3jFcbit2niVySFE8afxgQ/nNkQcjPRLMnnC7F7Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VSDVNNa0Ow9eu12eaFQBisGXCHWaMMz6IHbiLsNKDyY=;
 b=ocL4oeJkCYUawkIEnEtiIWxtOPZIHeTOC8NeWrtLey3CKPapV0xzY7jj/oBLIzRiRltMpQa37wOrHnlxITFaeeIEX2FODzmoF8dGj6pnZ1Cg4S1fK/lIxdVuX7ij8kJKdFlqWOpiKnTvHsEckqvLF7SJrgmn3u/GWZO/quyr/Z/cmMvakH04KjUMO+Unw/mJlbhIQ2mAhx03QvPIEoar8bvalEXWBOPnpD35Ul19xmx99SeZ6P+/EEVZ+KSRtiGDD4EtWoUBUnsPs/Nf3r8c6CBhcbI0+URx865O9GBR40Bhe8SpDap7fCA2jxUenO3PeMFX+DD0W3fiBh1Jln4/TQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VSDVNNa0Ow9eu12eaFQBisGXCHWaMMz6IHbiLsNKDyY=;
 b=eeD03Rw9/8PjgoTBdgpYbvhDwJxg+DWJs8GuLJNmEYte3tO8izVpMRbHrKwZocyY4EofgHvA17nBspQKjZUoiNoAHukmlAUYeIAyxvSHXpU6pB3bbBK3KHoESkRaeaMvPbnA4AiAtgdVzPzfSmcByF6Hur7hbp2VFrzs9ALI3KM=
Received: from DS4PR21MB5909.namprd21.prod.outlook.com (2603:10b6:8:2ee::12)
 by DS3PR21MB5708.namprd21.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 05:12:47 +0000
Received: from DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad]) by DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 05:12:47 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: Leon Romanovsky <leon@kernel.org>, Konstantin Taranov
	<kotaranov@microsoft.com>, Wei Hu <weh@microsoft.com>, Snehal Sanghvi
	<snsanghvi@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Dexuan Cui
	<DECUI@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Manish Awasthi
	<mawasthi@linux.microsoft.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH rdma-next v4] RDMA/mana_ib: Enable RDMA devices on the CDX
 bus
Thread-Topic: [PATCH rdma-next v4] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Thread-Index: AQHdiS5DbNUzzuzLB06Fo0PbH1MSuw==
Date: Fri, 11 Dec 2026 05:12:47 +0000
Message-ID:
 <DS4PR21MB59098E66B36C31CFEECAE04DBE532@DS4PR21MB5909.namprd21.prod.outlook.com>
References:
 <DS4PR21MB5909177EA9D30209A0043DA3BE562@DS4PR21MB5909.namprd21.prod.outlook.com>
 <20261209184403.GA1849812@nvidia.com>
In-Reply-To: <20261209184403.GA1849812@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB5909:EE_|DS3PR21MB5708:EE_
x-ms-publictraffictype: Email
client-request-id: 3099e550-505c-4f7d-ae58-0f6e690ad017
request-id: b481b219-57f6-4240-028a-08df5745658c
x-ms-office365-filtering-correlation-id: b481b219-57f6-4240-028a-08df5745658c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|3023799007|38070700021|22082099003|18002099003|56012099006|261026121527099003|261021121427099003|10067099003|261102123227099003|7146999003;
x-microsoft-antispam-message-info:
 cgKQWzLKFqkhtn5geTAGs0U9aJ+f46cLoIAO5wrV9YYq3xxYEkXuSqatCUl+YnHcfbG7w6i5pEqa9YUg7/9AwO5bLhPiTZ3yMZf2g0CxkThEDYIXiNh0z1VE3lGND9wRa+SZN/bUXH8EgStgN5M7bFgFd7DdYyasaUC2Bws1sTcvVeYufGYbFmQmCL9iT7dg32wWoehO2noMzj4gBV4jP5uGjCVPjMMyFeCjxNjCGfedTsz1+EEjuqyBkIwf4SQd8+cAxsEsSgx3MefcnkChPKyMYmwNNAnZTpBtfrXVTXnVlsOyVUMUR8I6gJmygfGVSQE2Yz4bjf9tdbmZDjClCajvv2luySRk+NdnMfCxca/bj2h8zdEEDeAlZsB0I+vu9k//YshoSfkSjy0r+TV+2b9wUaCc+BarwCV60kqdX7iHjdIAY6WKCMAITDSiLKsmEkdgipP5dxuiS+vk2Z3sTNQ3vrxmGY4fgWM4RDXV7OhynsN8vQI/gdX6iP8fZ7ifvxDcx9qIkuQuRi001sb9B0Oj2YoLCUwYI9oAwj08XW7nM9bMJYGnx+P+RxiFyK6qUxDv3dIiCCBr/3wX8BiezjVdu+EHaRWiM6jenH/9MfG5YdE2FgqxDtFT0hLS38ZiTNou1CWTQweFJgAe6k39YPBtYAo6OMHX3DvafocGcVo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021121427099003)(10067099003)(261102123227099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?4Ywbrnvg9j1AtiTbmkfLzRa4BwW6j/+PaxpISicOgNPX/kONjhmMsqnhrJqK?=
 =?us-ascii?Q?4OMhHz+/1a0RY4gU8Oj2qsI9gKzwXPIdNjUuBDx/X7NcN2ZQsc7COwU7fOIv?=
 =?us-ascii?Q?EsSj8CbkaQCw5qpgu11hbzieMWxShL+iDNoqaGGl9DvN/c6tUXIWBYHb099j?=
 =?us-ascii?Q?l5BUyWkWGmBN9OQKuk+OwylynP4m6YxsuPiBS6zNuaX962UqZQJc3P3W37l4?=
 =?us-ascii?Q?dWYM5stixSJwIM1ruxp5EXMf+Nz37Bqt4mHaexYOl8kK4oyjKQYsERIz/NZi?=
 =?us-ascii?Q?uGlaZQT0dJ+0UePYp36YpN6xhIph4HeeHKDPOfY5hqa/3OVmQvqwbgNbiTZE?=
 =?us-ascii?Q?W9+h9y+qAG4c7TJ27zDUWun3VUfZXQVlu7S4qUqRdIk5b6Fmzspae7ujS/4F?=
 =?us-ascii?Q?hgebiR6wmr4cI5jsRk20dx7CQq/m1fGj5ZJV7/LW6enKBuPP7qw5tRNtPuNu?=
 =?us-ascii?Q?QWDSD6Waaq/n/6K7xg3RjLQsAsO+LJXYssTg8/wRFaSgz4SdABB+X6ojI3DW?=
 =?us-ascii?Q?10y3tkPFq2vAk9i2W2PrW+CePNy+0yiKyRCYOR3zHeY/9DY8B9D5BlnvlgbF?=
 =?us-ascii?Q?n4Qcove3GOi3yOcBRpc2GbJsaXK+dIFeaaaDrFZ9A7N2rxdoT2wi4S+YNoRu?=
 =?us-ascii?Q?kJB5FPmZ3yvuM4eLtFUWXPwQrE7NxTmuVxfq6+pKkVSp5NagEy7bWMdXBZoL?=
 =?us-ascii?Q?HCJy7AW7Uz2RrlkNgs07hkJscYjHCICzorpDb3ipMhAzmSKabQeCbmkd5PFC?=
 =?us-ascii?Q?ZftIE74C4ZO05M0K8/DhihK0/8BSk4S8clbybe97crXVYX4osKZsoc5+bs97?=
 =?us-ascii?Q?yhFR5weKqEC1SrNoC9Ki9SROcNK05dE0PTDRFsNsTuKDmNX++r1+0yzL8kZC?=
 =?us-ascii?Q?boyNco8HRW0MqSh87b6ydcJNxtw2T33l00HQSXhGu7y/FOkPD8HdGmdyBqGy?=
 =?us-ascii?Q?ZpT2qj9nsjRL1Dm7oWSvakfp/t2HAdtFXHv1DygqqOgwQyPH/yvwhRVBpoTd?=
 =?us-ascii?Q?nmU0/EiMxTVPKkF5hg3gy94GfAe+6xCZztfRmxUGtMIjafVnwNo42/dxlO1i?=
 =?us-ascii?Q?Ed/j9JFszQKPnSUiZcQYWAyySGaNvz7cUraJIMEdHBgyPMXGHdLhd/458qnJ?=
 =?us-ascii?Q?8RvKapqlTGSW3b4tuMnRyxW0yCFImH91SXLC07r1RbqTA/jZ6hDUcdPt+Kyv?=
 =?us-ascii?Q?67/7e7BQWXu7LegB/QYE2FkXyOXJzKMgq/JQ7xS0CIeyd+2Palu0mDnE2DK2?=
 =?us-ascii?Q?jN4mLqFxVg7krzXNLGM8hYC7HW2pb/KwJ+AdOy8riPClEUH4zLBv/HCyD5Pk?=
 =?us-ascii?Q?zLiBSK/RhVpCMY1GCY1NLrvHgaNyQcUaRD7S0Yn+WKW2aWHWO+PSneYVtJGE?=
 =?us-ascii?Q?6sDq2J8GTi1ihtHM6LuflgmVFn8ZHPdNBpN9E3PCWw4qkBpq69lacBGo4s0y?=
 =?us-ascii?Q?3RoRpWuFvUxtPDYZfaaXyeMxrrEveOgjUTLniDGGQc4e4QEf036sotr+RmSH?=
 =?us-ascii?Q?EgR3z6pjGlQd6mOHbJbrTUdVkPwskLwh0M8K4sYs8BuE92xyV9MDQjCyV7Uu?=
 =?us-ascii?Q?Zn7BJ+rRC000eoftHownPIWgFRdcsa8nIDL0myR7HlXcV1NH6k9vtFPLvQRB?=
 =?us-ascii?Q?BB3ylDIJbipdz5F11J49T31nIlpAkpkgAAD+xkXriQhs8dAwAOyURLuQI7gk?=
 =?us-ascii?Q?htG8aQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b481b219-57f6-4240-028a-08df5745658c
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 05:12:47.7578
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pJMdszIvki1u4MJI/eLsLdwXkQD/Kn+WCQudOAcK5YKtY6KUPNeepdw1G+qZiPChr1LVmKjbtIWgS5P2MgjfDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR21MB5708

On Wed, Dec 09, 2026 at 02:44:03PM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 12:45:30AM +0000, Zhiyue Qiu wrote:
> > @@ -241,6 +216,34 @@ static int mana_cdx_gd_probe(struct cdx_device *cd=
x_dev)
> >  	gc->bar0_va =3D bar0_va;
> >  	gc->dev =3D &cdx_dev->dev;
> >  	gc->bus_ops =3D &mana_cdx_bus_ops;
> > +	/* The CDX bus does not provide DMA parameters */
> > +	gc->dev->dma_parms =3D kzalloc_obj(*gc->dev->dma_parms);
> > +	if (!gc->dev->dma_parms) {
>
> This does not seem right, if you are going to have your own bus then
> it should work properly not require drivers to populate this?

I sent a patch so that the CDX bus provides dma_parms for its
devices, as PCI and platform devices do:
https://lore.kernel.org/r/DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5=
909.namprd21.prod.outlook.com

I'll send v5, which drops the allocation from the driver and depends on
that patch.

Thanks,
Zhiyue
