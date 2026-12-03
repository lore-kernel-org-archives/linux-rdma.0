Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279497;
	b=AxLYaamcOmLX3LSisGeelO7TDwwHth/djV/oLXAge/nST7UwvVBibwH9i7Iuszk7JtsC
	 sWXIM79hNnxqKaCt37XZ6nwkFHIeEQHgDLDqWPiXlu9XshivuLn3E2P4M6SW7FGYgfmNv
	 hEtQBpVTwpCTlfdm09SVOwD9yAC0ubvX5VnbQI1HLXIzcuw+rPm1my3dDykl9xHUhCIOR
	 Jo9c5jCRJWEhlPV4ybZJxxpWC+SI/Wx86mQj54zv3LOaP7K0QfSPhzEEVdxZkzZLUiM4x
	 hnNHv4VvriicHBdg5r7wbwrpCBD9VqGl/a5LigZ9y+F9eMJB55yUU/vBufPGfEP1Lzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279497;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:drawingcanvaselements:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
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
	bh=ShZTzPxPM8T0hA92aGcM/qksrh+bpeNHV8wdJJb7u3g=;
	b=caRaxgsXJjkDXrbzXRQXEnjkPiIIerP9QCTpRgQsxcXxwHPOWVw5Fx7d7OE0mWI6nsnO
	 +PCP/oHfxMJZwcD3r/PnCGBpC8qC7sPup8UExusRLkDsqi7HTQC/a8WhYCs82slc3kqhr
	 WqsxPb7VVKqt2JEOa57VRDYZ419Gm1XNvxGOg9wdkq7xiobms7lcLR5pHz8YZF3cZ03Yl
	 LD0CJYgV91AI3U11B6cTSFBUxYOCRPB7HcslcUoh0biBCbuiMcRL0cut/FDXAH88BRznv
	 LnAFJoJ5W1jOiGKPJn/icBhm8BW6+efADqwKspgap2CMv0f0mpxBiWWTZ8wDD3aeULw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=V+luDlxb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.104
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11022104.outbound.protection.outlook.com [52.101.48.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8E4606A322;
	Thu,  3 Dec 2026 06:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=V+luDlxb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BVheTxz72TY1vmSNYE53qM8FH2ta6VfM+8NFumbfPCL2ZL/cJ9sp19WHcLG4gm/t7H6jfnZRSxBrvnBHoz3QjH4V3e1ocCXjmtkTxVkrF+ORZLeUezLHqa+WkDk5gQOfVixLYUfLF9727nXfQJtB404RmlQ1axbutW44iwD6lWLyfGAAoXCRT0xFRjBgLybQAfVxwLs2/fb2+X1nsYJR51dRl08goGivz/HKZkASkL+5kN+V7MxyntaAaAKzLKfQy/7L/EjXKRwY6HC8TofzXVpWo1jhnb/f+1W5hZBX+WsRLCii+BwgZfur5Sx7PeHM4jVlFu/UY77qostrXgOxCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ShZTzPxPM8T0hA92aGcM/qksrh+bpeNHV8wdJJb7u3g=;
 b=SuK6D1o/zDEpp5/yC6Z2LOGGqKsXmcB0XD/txPdOSaa0ulB5y3YTpTgT2smdHCcMrzHMEan4J7laGvvH7sFwdt4N/9wPY3qeOfd1c3L5rwQ3PToSqdRtQzH1F91SKd3yvkRye9xnRLdcl8/0FmQ4B17wFzGD51JLnueqSymwvaVXrBE7gFJsdG97Gd7lAfIzJIsNJHwFsYu9FFQqhLryWdq5aXAO4BZtkliAzN5AFLEMMTSTQAk7Xz1gyVZzY5VI40EOTrqPXCYctLW2xEBCjPguOBtuzpB4GwmMs88QY0u/OQ136DIjB9NUhUTaqWqMjwuvOg7ActE9Hzv/L2wKxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ShZTzPxPM8T0hA92aGcM/qksrh+bpeNHV8wdJJb7u3g=;
 b=V+luDlxb36HWJFQFhkrYrMAmBbgW01RbBXWnxatspyMY3fZ2HmDwrY0BhR2z8bkGJ7RTS9Iky3eJi6kYSGebMKsx6mjPl2/fgQ5TrYB+042gDiLYJXaUXdmr9NhikcdH7ds/B7jFmtA3S/Wh8XOk0oxV58ezTgMjiDIsVzkqDIA=
Received: from PH0PR21MB5918.namprd21.prod.outlook.com (2603:10b6:510:379::5)
 by PH0PR21MB6445.namprd21.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 06:31:34 +0000
Received: from PH0PR21MB5918.namprd21.prod.outlook.com
 ([fe80::45cd:b37e:410b:7f9f]) by PH0PR21MB5918.namprd21.prod.outlook.com
 ([fe80::45cd:b37e:410b:7f9f%4]) with mapi id 15.21.0709.004; Thu, 3 Dec 2026
 06:31:34 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: Leon Romanovsky <leon@kernel.org>
CC: Konstantin Taranov <kotaranov@linux.microsoft.com>, Konstantin Taranov
	<kotaranov@microsoft.com>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
	"longli@microsoft.com" <longli@microsoft.com>, Snehal Sanghvi
	<snsanghvi@microsoft.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH rdma-next v2] RDMA/mana_ib: Enable RDMA devices on the CDX
 bus
Thread-Topic: [PATCH rdma-next v2] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Thread-Index: AQHdgutXHDWDyInADEuNPlyY5M0ijA==
Date: Thu, 3 Dec 2026 06:31:33 +0000
Message-ID:
 <PH0PR21MB5918F6C9227A2E6AB0A98833BE4B2@PH0PR21MB5918.namprd21.prod.outlook.com>
References: <20261117182043.149267-1-kotaranov@linux.microsoft.com>
 <20261122121623.GC14811@unreal>
In-Reply-To: <20261122121623.GC14811@unreal>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=True;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-03T06:03:23.681Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=General;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;
drawingcanvaselements: []
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: PH0PR21MB5918:EE_|PH0PR21MB6445:EE_
x-ms-publictraffictype: Email
client-request-id: 31210a25-7c84-4d9f-a9a3-7950e13275a4
request-id: 73d0aa91-0f49-428a-3ec1-08df5107134f
x-ms-office365-filtering-correlation-id: 73d0aa91-0f49-428a-3ec1-08df5107134f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261026140227099003|261028144727099003|261022113327099003|261026121527099003|261022105027099003|261022075727099003|7146999003|38070700021;
x-microsoft-antispam-message-info:
 eZuT7IMH2SiuyFNGEsb+KkN61mkZNAX7TNCrsWagDpjvU38FRkT8+oSiDoXB2xz8zd490e+sPXDteK6PcQZFjpJjGoSwCFXkf3U9gTUH1Zr2G5umC3E1tFcleQjNdS5Lxgk/H34YpEU2At6c4GacOtA5cdv58wO1jbCUs3y82GUPpbhx2LZL8CWMIcpnvYhQr0VzXxV0GjGE7Ljhz0hjg8T2CMJaN4izQyQSPppNxmMfT/ZTkrkirIEYcNRm3yN6p/8MLLL573GYzSsXUCUGAbSx7Bus3diDU8reIJmUv8lhPVjAWzuPq6NZq1q3iGdZOnhU0lqPuFwCRf2Scz74AeEDvQ/Z1UKBAqNMB/XRMBzmBeZ/ukjEHtIKlvBfEiCh19KE+SChP/RJ+PDd8rOEFA89PsF7fmkCn6YAsSXp6QWljqCqCnq3ZSitrnuxElo7zhLXiQbf7mMWSa4YofFnBJII+a5iPYGHzcEI/llC+zH5O1st7ZTPv4SSLmvhM3M4zIn9HEoIGofLdZhuBNuZDzjTg6OnWXQMK/kX2aRkdCnGjAp5k+SzfwAgILZutAb1c6jtxFVu7lBdUEqdcfUO1U+Od67gIJQpcBq0S4WcWHpEebGXQYIf3GFBMnzR7Kj8BlXUd9AtwPHlckC9AhN2hyw5uFe4+PFlit2LHJIKDJ2oqOH0lOxhx9B+623NA4MbZMK3afasd6IIQAsEojdZ8MGv56jRvYL/TYGrAG7wtjE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261022113327099003)(261026121527099003)(261022105027099003)(261022075727099003)(7146999003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4mfxdvzTpFzWYITXGDuVchCsynHg+ajlqk6sNdZuYfglWGWDhrOwzaOIm1?=
 =?iso-8859-1?Q?gzfc3+QxCNg+HvLVHy/Y4tnPMMgmXdDwq97hLWNyRudxQGtZd6jSzGzB4Y?=
 =?iso-8859-1?Q?jXLTn1jk+kKs7ifmDSXXQeB0tTEVMtT2vEVBgalwVh3FXm0BA8NRO5f9GU?=
 =?iso-8859-1?Q?ELMCE3E56yr+RlPvq8o6VG9TFk3m4xo/YQJFF9hAylRtv2pwZ6msZVPWfE?=
 =?iso-8859-1?Q?VugJK3N/WgCGCW0Qw125hBqOwBiPJtjtwz0cqhL2KwJA1IUCTmLeLpXkA8?=
 =?iso-8859-1?Q?KqyKrTm4Z9rFfzj6TGDEWG5m4y6I6GDo+TlDXKLfwsa1fhNikdLr2bMoXk?=
 =?iso-8859-1?Q?020UddyIee3HkE2nmYwv9Hwxj3j6fd5hfgD8BtTY3ej2lIizXJ1JVV8wWQ?=
 =?iso-8859-1?Q?hDem0NtkRqjQGQ00stCZr/GgivNvrcldkxJtL9BNWFHigRtFAgQeddhoBu?=
 =?iso-8859-1?Q?lQ6KSgWH8ZxzJgMiQyPEDuf7vcnRHIbT/y0ocN13Wk0JpXDTAyPKoC180/?=
 =?iso-8859-1?Q?Khcg0ONBVUjoOCkyE33F1c+TWjlWs0F/ZDN/iNb/I0yKO8k89kQQ340ZGb?=
 =?iso-8859-1?Q?CRiyP3H2WHjomctxhntdZs20RpACfaEDND+p2ywBTF0K8dGS0COduWDQdq?=
 =?iso-8859-1?Q?KK2qtS/OE6QWI8T4fhzqTBV0MF7btEv/xID5SobTZYVfmo7tKDi50DTUbW?=
 =?iso-8859-1?Q?lMSzsLwoRbCd7elPWk45y4XSuSO6eHJBvk6nvstuyCFbqb+terYpjJd9jP?=
 =?iso-8859-1?Q?7KaY+94RpNvBhidZg+oajLTkJFX7k77ui1zmaR7+Z+uqzdh+AxWqUT9fi8?=
 =?iso-8859-1?Q?ncCSajSX3J4jTJJ9QXkszE2ELssSGlAP2qir04RhyLejIfQ3bAdoWG3Off?=
 =?iso-8859-1?Q?46Oo5Ew15olBlGpM0Yb4xfc5mFyeCL0n95Ga5DJuYrWXpxBU2M7xV/BtX6?=
 =?iso-8859-1?Q?h+U8JUR0Xo2XCjl7b/IHfgHQN6oVcnRlDbs4Dv1aiusTTCrQDPQ7YUXQDy?=
 =?iso-8859-1?Q?2X6/ssqvul0A21JBVi/OkxF8YsG53W4PyzGy9VQ8CljRqkVkEaI7AQJTR3?=
 =?iso-8859-1?Q?00o/WedLEGpXxfoZ/umKe7xzG189p+EZfyw24tNdUPIzxHRlsrKCefdEQw?=
 =?iso-8859-1?Q?7wkTl8aAr7H5kbIxvx6TNF+XdjiENv1DPIMDfsVdA2+WAUHzxgesroZf12?=
 =?iso-8859-1?Q?TD1+DjoW62uVf28y9j8FrLQqBky9aGYzMx9FUh820J4+lTHYajyYidPDvQ?=
 =?iso-8859-1?Q?feqJjOFPd/wuiORCxMz2f04A7FUxyC3U8TEw/wHKJBRDqNaZ8UcHFqWiMn?=
 =?iso-8859-1?Q?b63De4kHByLnScAJ89xML9j6Vdr8WCYrpsc3kgWj/iF3RDCXzBYFsn6g0L?=
 =?iso-8859-1?Q?XAiFvrGdBq5f6kFHQ/ZQ6Y+XLJ1I4v/lhd9OYhByzFi1atbebQ9RfNadsF?=
 =?iso-8859-1?Q?lHtFVKyKCTH2YnHKcYn22AfMTKZjCsb65Kn5b5XGZhFYxPoYAd5qYrUtlg?=
 =?iso-8859-1?Q?dRm9iCTIrx2sf1566Q+7SCU9x1cAo0ToiMkAmAn3zuFKWyJk0kWEnxv3ZA?=
 =?iso-8859-1?Q?XByHOIIUPBBopTPI115la9I2m/8dwPhK3NHy6XCAiNBA60uDQBFeGHhOuR?=
 =?iso-8859-1?Q?y0ePe1uj4tFX9ZN1HpSUB+lIrdeaYHAdVCxYQgRgMaW77woXLWb91R/iue?=
 =?iso-8859-1?Q?9TVBpgv4Bkq6HQRwPLA6DvBGm1Ijo7mPaeFYLR9X0EgiJI2mKtJkSyr0CY?=
 =?iso-8859-1?Q?qT0A=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-MS-Exchange-CrossTenant-AuthSource: PH0PR21MB5918.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73d0aa91-0f49-428a-3ec1-08df5107134f
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:31:33.9538
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0Du+gv9/c7WqgqyM8MRhiJMzArUYylp+PCto2uZtcofYPr9gzKqbkigDlBiVKx+5CyRBZwyfm5saLEbnlzTwSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR21MB6445

Hi Leon,=0A=
=0A=
> The commit message merely lists the code changes in the patch. It should=
=0A=
> explain why you are using pgprot_device() and why you report Microsoft=0A=
> vendor ID directly.=0A=
=0A=
Thanks for pointing this out. The revised commit message now says:=0A=
=0A=
    On arm64, ioremap() maps the CDX doorbell pages in BAR0 as Device-nGnRE=
,=0A=
    but pgprot_writecombine() maps them as Normal-NC in userspace. Using=0A=
    pgprot_device() to match the kernel mapping fixes the observed CDX=0A=
    lockup. PCI write-combining is unchanged.=0A=
=0A=
    mana_ib_query_device() reads the vendor ID through to_pci_dev(), but th=
e=0A=
    GDMA device on CDX is not a pci_dev. Both MANA transport ID tables matc=
h=0A=
    only Microsoft's vendor ID (0x1414). Report PCI_VENDOR_ID_MICROSOFT=0A=
    directly so userspace gets the same ID on either bus without a PCI cast=
.=0A=
=0A=
> Instead, you rewrote the entire text. The original text was not limited t=
o=0A=
> PCI, so all of the changes above are unnecessary.=0A=
=0A=
I have updated the comment=0A=
=0A=
> PCI code declares almost same code in probe function and not in=0A=
> mana_XXX_setup_hwc_irqs().=0A=
=0A=
Moving the dma_param setup code to probe function=0A=
=0A=
> Will you reuse dev after the device has been released?=0A=
>=0A=
> Why do you need devm_XXX interfaces if device can't be accessed after it=
=0A=
> is released?=0A=
=0A=
The same CDX device can remain registered across driver unbind and=0A=
rebind, so we clear dev->dma_parms on unbind to avoid leaving a stale=0A=
pointer.=0A=
=0A=
Thanks=0A=
