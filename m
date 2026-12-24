Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098698;
	b=JnJPx7Um+4chjjBdwmiKWmvxnVNCOX7vo+Do7IQh3st6b4nszIHzycav8La8zJQ6S6Zq
	 qdRcP7rJViWVfqUT/LOQpG3qCTWpKDMPmVw04LXYtHVI7qo1Y7lSIuYNQcc9dtkax51AI
	 YXnrIcUcK7Xvww2AnhmgpESPlJ7dpScAcCUZVnd3BykJ8Kn8xJvMtwB9mdTNpNQIijHni
	 Jn6sPkqUXxw61DwTv/Kfkm140NLDu/zKdsskp5fMzvP6vrPW37AoJQctAcQL72a9Cph9s
	 J1MREW53LGFUQTeIkxD5FsB17VSiTFXvzJlq2AhXZ97p3OncSWGFjNcAtmv5gWnFklQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098698;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-Mentions:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:msip_labels:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=ViIV9dFAsCQtNNAXLC6wVJ4T+28z8ojssyJJc/UHsi4=;
	b=biFNZpTqhzXjZ0Y/azip+ZpLhUazonMnD/KC921QrrPByU3Hh0fB92enN5XGgBLIbpTL
	 zSj4/lmM5pb78aNUXSPo+bzbxPW4alOMKzIWZs1mw1ueat+YwVXFKkt6eXatC5BKpgA75
	 Het6CgCFeeQo1DcV+G6ubeHGrjWmrEzk6inyrmJ7k/ToOJJ7R/PqZRihrn7x2iRX0Fapv
	 30dp8j2qufg96RsBPxRiRNjMpeNoQ0x5f8CmHwDWou8MjLXNeTwJaleZjpnotcwBpvBm8
	 JpyKdb38Chj6sazYr2BPFtIyHpjitED5oDAWtzNwoqOGXHqD34dhNhFeGWiMPPWoISw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=fKcSA7p+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.86
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020086.outbound.protection.outlook.com [52.101.201.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5C8606A31A;
	Thu, 24 Dec 2026 07:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=fKcSA7p+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KZhPIxV5eAIDxROicvGGFBNxvJgXZ0yuGhje9sdb5girwDO0/SgGF2qTsfJ7zLENsrNKDWGnDXXisTVchUBXvrNUKBW8Dy8+NQGbVnVQpqnI1MhtAR1slibWycXZ6qbWd+ZvjohZV/nsMc6cdlTBU1dznosQESswleel7zSZaPhjJnQxjd+Rsgw1+1eWAQJxUok967Yybx01rm8A+UP3eRtLzyoOWiumrnlVrXat+zbgSZy44C7yc7K1ijhxFoid4F0OSdZ6qqgXIgJknYhTp9d6zHBfguINZPwredaFvip43FNadbjQ5lftXcJ26chS3t3HhjuxexKrdRgGNuYZ7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ViIV9dFAsCQtNNAXLC6wVJ4T+28z8ojssyJJc/UHsi4=;
 b=DywSsmpuO2CYJC0TS+TdRy4IQhwcqS7pfCdIAyYtPgWkLApgoCp8CiKBurS4/78Sqebp6+TGKM+7IW5Z8PHvBfyJ0Gsm1QKe1NKpt4I05yb1TB3+T2qCn9QU1Ng94il+0RUQGt4/bf7NAcobaWsTXUHGtE4fp3m25RjwvQl0O0Z1CRwjOg3LumfBnlhBMAePiCGD7nMrdn3a5yDHpIBt8Vel+P61U51F0MczSArNM4Y3luXU0oXbvuZe+pe1yCdCPS9ZxOlk++WTj6blw819e14VqRMD+SPR4xjB1e/NfLY0v6za2qlygfNaYtgoLmQEXS2G63kAXK9TxNv3cKO+xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ViIV9dFAsCQtNNAXLC6wVJ4T+28z8ojssyJJc/UHsi4=;
 b=fKcSA7p+5NGFjIKjY+qYVpPowofRx/PRyDpBJBEtKzSnJNbTzCXLQq1s7zth6m4MQgHRb9r+XtrJLvNHpue+L36JxnCxuU0uBCl2Htnjf97nNRcYk6rcmIT9AEo5LWAVjaYeadVdJgY4MCBXeOmyi6CKcixzcQaBNM4D+bcdbP4=
Received: from PH0PR21MB5918.namprd21.prod.outlook.com (2603:10b6:510:379::5)
 by PH0PR21MB6471.namprd21.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 07:51:33 +0000
Received: from PH0PR21MB5918.namprd21.prod.outlook.com
 ([fe80::45cd:b37e:410b:7f9f]) by PH0PR21MB5918.namprd21.prod.outlook.com
 ([fe80::45cd:b37e:410b:7f9f%3]) with mapi id 15.21.0779.000; Thu, 24 Dec 2026
 07:51:33 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: "Gupta, Nipun" <nipun.gupta@amd.com>, "Agarwal, Nikhil"
	<nikhil.agarwal@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Konstantin Taranov <kotaranov@microsoft.com>, Manish Awasthi
	<mawasthi@linux.microsoft.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] cdx: Provide DMA parameters for CDX devices
Thread-Topic: [PATCH] cdx: Provide DMA parameters for CDX devices
Thread-Index: AQHdiO408wNt066cBkCUWkLqPjWwHbdr5HKA
Date: Thu, 24 Dec 2026 07:51:33 +0000
Message-ID:
 <PH0PR21MB59182C254E2AB7DECC5CABAEBE26A@PH0PR21MB5918.namprd21.prod.outlook.com>
References:
 <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
In-Reply-To:
 <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: nipun.gupta@amd.com,nikhil.agarwal@amd.com
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=d7c64f6d-50e7-4580-927e-0c0443ff2396;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-24T07:48:24Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: PH0PR21MB5918:EE_|PH0PR21MB6471:EE_
x-ms-publictraffictype: Email
client-request-id: a4691990-b111-4742-a324-7419adb22d92
request-id: 458d47be-ef93-44da-3236-08df6192bacb
x-ms-office365-filtering-correlation-id: 458d47be-ef93-44da-3236-08df6192bacb
x-ld-processed: 72f988bf-86f1-41af-91ab-2d7cd011db47,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|366016|376014|23010399003|11063799006|56012099006|3023799007|38070700021|22082099003|18002099003|261021121427099003|261102123227099003|261009223027099003|10067099003|7146999003;
x-microsoft-antispam-message-info:
 EVq3OSbBslqnHEGeQ3EeYfI4JhS6A/FACC71EHi4YCiXIvnaC6dJaz8iFgxwgrsvnz7k4OpRlweZS0RHOwrsb0xG1hbCWweUrhb3/nl8/nHU2DbCXYvhhUc/w/+gaTMW5zZvJZlsriMR+/RVog87SIqVbVNW0VJX2BE9zi7t2ye2YkW506hq575qH4XuC8h/HtQAvZ08jukYPJsv6Abl05fHn70BqnStgXEjGKWEs5bq5s/A+hugzMvyEkyiL2md4mGM2830bHwHkGMfz2JmxtIFGRpMvm49wRE1GubnnVaGNAA4qVh+LTtvS3m5EmvhoFbe8e9psUcf47xSVSyxWV23eyKRmXKhKPbYgUKDMdtD6nYQP7uYsMAIQNltcjXXpGLi/MO+Q4Dba/LnLDDkfDchKDQMZVeDfPdIBLRmLH02HYuAR1be440BnUzXRKt7Dyd9M9m/PoZx8B6HbNrq7cIZ6IovzgE8EUz6e2nY4FNvzhuP2mWt0YKD7FhEY+VwgscyDkLfiwknLNawUkAd96l8li699JieEVRQ2ESBp+o8ZzOkG3qDGwpRYuZeZCwRqSed3xhiWuNDYLWYMn88gvugBUE+jbPQX7UnkxRXG7hFocT+cjWkIH4dlDwcXu0du5uSH2Q2J/WCC60JrxC5G6H+46ixF5XZzQBWKMMtoqo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(366016)(376014)(23010399003)(11063799006)(56012099006)(3023799007)(38070700021)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?GO4vUPH8PlgM1uqzM2ut2eszuDglFGPsWGaCt4zzoUsMSPZ24rIbhwge6LXC?=
 =?us-ascii?Q?LZGKizCdL51iQoUNHGPsNWj/Jng6R8pBnVAxgwQdy2S1jouJe28AFEBUNNF0?=
 =?us-ascii?Q?Lq8dC8Be77fYsDLqsura+cDxziy7K5ZZKUFSB7SELXoh2MEWspo/VtQC7XmK?=
 =?us-ascii?Q?2L/aL4m2jnOoM6t8yePJo9+pF2G7nGtrV22itMqWflYG8qyzMzzp4h8oUHTt?=
 =?us-ascii?Q?53oWIzGJQtv2KE7UKyJt0Ks67/YGJR5yLsNFr36Lvnqn4FMIUbcTx7FKN5HS?=
 =?us-ascii?Q?qXjx+7yQVzk/en3ZEGIgjy1e0bKGXIAR64hMsJo0e4mdthwbcYetXeIf9d1h?=
 =?us-ascii?Q?bCwZ/pRTstzgvDO/S//R8XSLHhMGCf71UChdIzNeg6qE0o43awVgRJD/3x+i?=
 =?us-ascii?Q?kFCflzT+Wm85IP5Z0Vmkos5nm/98UF9KxNyssArf29w71Vn56UcsnJmDcYRf?=
 =?us-ascii?Q?k7f4ThZt0IGFJBbQrttGGMrUUBKddNJ2+OnkcBYVetIPwC2Vd959XE+1qTe7?=
 =?us-ascii?Q?54Lq73YaV2Po6bdr54MJxKgsqHyg8BCM/Eo3DU0uiqNWCpHSyDx8dnaf6a5w?=
 =?us-ascii?Q?oa+5dyvO0h2iNxhjgo5fqM4msVNUnGBWN22YvMFZzA0MrJluc/x/GqX4lmUE?=
 =?us-ascii?Q?4BlPsP/NSCO3e0QWhYWQzwYjNsfGP6Ik5tLEeMo+DY/OSe78IzblMl/kXVZs?=
 =?us-ascii?Q?oc5ZHRtaQWemYcm3i+iKbMgfFC79/24u1eFhu4q7SFuyOfYHd3Zb4CFsOhzo?=
 =?us-ascii?Q?ZMko3hkWKQcrU91wQrf+xkEmUZRynBM2GnpaoV+1Im7051ULJ+nftvYzWx37?=
 =?us-ascii?Q?rmjGU9w43qh/S/5rZbWeXWLBQG1lE0ygvEUaJL7NX0+wsJj+vKZcG32g1tMN?=
 =?us-ascii?Q?ZprM6xcgh93ZNtSpvOiNF30erIBSGrMnGj8/8Oa/lcGoFJRBXkJ9dO3OwK80?=
 =?us-ascii?Q?SOzL3/H1UcxzusO/aOzz0z0Cv1niPyUk//vHai+BYazfkqO8IPyqHXHhV4wI?=
 =?us-ascii?Q?0Q+0HFkx4FiqmyaYiaz61Lb36JOe0XCYem58Yxv5EHqoNlm1j4hgXCCPC0a4?=
 =?us-ascii?Q?LI43G71DsbgjdgTG/t+ysOd10L0OEbE0BIOpsrCyosyiXmbjgvn71O07Ym+P?=
 =?us-ascii?Q?2dZc6f2f3h7LdfRB9bNkBOig1PzslxYlZbMCzWuD8k9YqcwpT9A20jNqXFYE?=
 =?us-ascii?Q?lX1NQfWaTEflILU++8vMcbQ6oUsn9pDSeFSDYeidCZFZl2fK1iQvwazoHEbr?=
 =?us-ascii?Q?Q6/VnfD7o+X/4zaBbq9x+X19aBFdaV+ZZP+5W8DGyESUvnt4Z0NE8PBkKNd0?=
 =?us-ascii?Q?nk11DpnuqdxXvKdDSvyoXJFPV80RX3ucdhK8z/4I9OyskRfHPs3emGsQOtJU?=
 =?us-ascii?Q?pSO7fv71nm2gZha+gqdRThpEmq2tXr9IIP0g+teqQavsfmuyFItHp6EUoElq?=
 =?us-ascii?Q?XLFgTn9N0rQNoVdcAomiGIRKCS1IYcMTBVKMwbP2W1ZCk+zM0YRErfaF7A3o?=
 =?us-ascii?Q?lC0BKGJq0pgT98b3hJBOUzD/H4m9Jcm5AZdMGAgBHBSChRgnHeml1Tb7huuO?=
 =?us-ascii?Q?nQr2hQsrTfmh9aAHuIyXCrQ2IcX6vrZmkUrB8xMFSaS+1Oy6kVmQCxvQlQVk?=
 =?us-ascii?Q?PcGsmbcchWQ/fftTm52Ch/XbNgkF7llL+w7e32njLVKHegJ3jOWgK/8lmPQr?=
 =?us-ascii?Q?iH7AIQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: PH0PR21MB5918.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 458d47be-ef93-44da-3236-08df6192bacb
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:51:33.6064
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: E7AEleIOj4Bq4qkhohYtu8vnhFie5qftWhOk0Jt7k3atDaGiFoaGqLOaN7jp9T6ckl3sOgpSxTaq8fQIuES1Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR21MB6471

Hi @Nipun, @Nikhil,

Could you please review this patch

MANA RDMA support on CDX is depending on it: https://lore.kernel.org/r/DS4P=
R21MB5909E155F5458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com

Thanks,
Zhiyue

-----Original Message-----
From: Zhiyue Qiu=20
Sent: Thursday, December 10, 2026 1:49 PM
To: Gupta, Nipun <nipun.gupta@amd.com>; Agarwal, Nikhil <nikhil.agarwal@amd=
.com>; Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konstantin Taranov <kotaranov@microsoft.com>; Manish Awasthi <mawasthi@=
linux.microsoft.com>; linux-rdma@vger.kernel.org; linux-kernel@vger.kernel.=
org
Subject: [PATCH] cdx: Provide DMA parameters for CDX devices

cdx_device_add() leaves dev->dma_parms unset. This prevents CDX drivers fro=
m setting DMA segment limits and causes ib_register_device() to warn when a=
 CDX endpoint is passed as the DMA device.

Embed the DMA parameters in struct cdx_device and initialize the pointer be=
fore device_add(). This lets the MANA CDX driver set the maximum segment si=
ze used for RDMA memory registration.

Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>
---
 drivers/cdx/cdx.c           | 1 +
 include/linux/cdx/cdx_bus.h | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/cdx/cdx.c b/drivers/cdx/cdx.c index a118a89a7779..7e36=
fcd3fcfd 100644
--- a/drivers/cdx/cdx.c
+++ b/drivers/cdx/cdx.c
@@ -790,6 +790,7 @@ int cdx_device_add(struct cdx_dev_params *dev_params)
 	cdx_dev->dev.parent =3D dev_params->parent;
 	cdx_dev->dev.bus =3D &cdx_bus_type;
 	cdx_dev->dev.dma_mask =3D &cdx_dev->dma_mask;
+	cdx_dev->dev.dma_parms =3D &cdx_dev->dma_parms;
 	cdx_dev->dev.release =3D cdx_device_release;
 	cdx_dev->msi_write_pending =3D false;
 	mutex_init(&cdx_dev->irqchip_lock);
diff --git a/include/linux/cdx/cdx_bus.h b/include/linux/cdx/cdx_bus.h inde=
x 715b026ad95b..2b28a9e5a982 100644
--- a/include/linux/cdx/cdx_bus.h
+++ b/include/linux/cdx/cdx_bus.h
@@ -131,6 +131,7 @@ struct cdx_controller {
  * @debugfs_dir: debugfs directory for this device
  * @res_count: number of valid MMIO regions
  * @dma_mask: Default DMA mask
+ * @dma_parms: DMA parameters, such as the maximum segment size
  * @flags: CDX device flags
  * @req_id: Requestor ID associated with CDX device
  * @is_bus: Is this bus device
@@ -156,6 +157,7 @@ struct cdx_device {
 	struct dentry *debugfs_dir;
 	u8 res_count;
 	u64 dma_mask;
+	struct device_dma_parameters dma_parms;
 	u16 flags;
 	u32 req_id;
 	bool is_bus;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
