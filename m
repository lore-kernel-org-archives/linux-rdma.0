Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939330;
	b=ODsvG1NDTUPUI9tHGLxtWUC85r6lJcN0GF+dMDS9St3VkVtZuuwLObuvBirxt0sFyMtw
	 gYUQDpeZZ0+t/CiHhSgAft547Zaa//uL3MjP6NGFq1NweC5oTuQ8t8igIVLaVJDiJKZcs
	 YNqnkOexL1I4BNCPw1dbna5ax9BP04an2XqsiazQtLTqsUmNHkgqadElAFxgwpSjjgBCK
	 Es6NL9jMD9gWxIRzeqtX/PWot209+mJg+Wdh2/NZLHQ+SuDDjkMwApQabn9R3h1oM1EkN
	 npciF7wwsYRcRpmTCwPgdMETqZ0WNnf2Qtwhn0rBAVzuLjSVEeHCGHuoU2YDl1lLnsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939330;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=ihB9ksSQERzwJ6YbXyfn1mMEIroCRKH5r+LD5FysDcE=;
	b=YGzJfJL6CsOcL69B7BOIUHeF0Fh/VcuU8MCqT3veS8WqNsHv82lvd2rO9KX4iRXm0Qpm
	 tz/X2JKvBytbZ0SrlQeY5ZmRZhKRPbqa5a9/evEuvZQkpsMQpLgbNNfueYivSX3q2J3kn
	 ozPCRJdiDcoVPSAhSua3n8CgMYuykxlx9A7Rn/WQpvBl7ClwaGqIDbrhS+ZXihhwZEsHC
	 Fjum+Dl31K8cNkHtmhtwklRs4sV34Va3QI9yp/LO4pSgj0d56dMFkn9JaJTKxJKNlpnYZ
	 0qGNn/18VA+kBN9pRHF2rmmAdNAhdme/N1b7npNkKoqswN25k49ybg+rgxVmpFTFoMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=jJ9vMMjy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.84
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11020084.outbound.protection.outlook.com [52.101.201.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A95606A31A;
	Thu, 10 Dec 2026 21:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=jJ9vMMjy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MIoRLF5kEfhu89ekpgxcKIv2Vjy8hTKR8VzkaIegwewf6AKruppKJtNuDBgawGelBIvgOwy27UiOBNT3o6VV59vntnryaMwhCB4TVaFXIXoS3wHNSgnQ9fTAIozBWRA2K7eY9JMSrUDEGKWrW1EddfbFScserwFwkkggp22RJbC+NP1qX62m/icwdBOJI11AnpREzmf0nrZhjdRZ2lxfXYvROOBnH7XiDs9/katNYG0ZyCmveXQM7JYEbQmMzjVdvZa73bQymOpP3OObDttm2CzR3bBokquj6unEYBioGSi4HjvDMvtNioSoFKSpoAgoO8Z604msA8x8ZpGhkmSsCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ihB9ksSQERzwJ6YbXyfn1mMEIroCRKH5r+LD5FysDcE=;
 b=rEAIhe0r5KnB1N6cD3iQII/TJ1hjsYbBOwqjth07pnRZvnI5ZL+eA1gM7fO6ArlcjgE8uTzw2Y0hR0G8Ymk66YiR9BXchQfILndWm03qzHPsXSeiaxOYamES6NzwTwRQ4m236Ufy5t699KC92qDn4hdFS8XyS6Xo5NRHsBXLfnGLwrDkjp3+cwzGXELtCg3f4/akmLiQx+O+sI+zihQRhh6QY7qyvRYHQxNwBPdkTrrxpu4Y7h35FHV28x8QjJtZouE1nNEry+IM3s6sNgaKfrSS2YR4c7UpjHISWUs9ZNHPJ9rnHPjzs7yFE1aEaAvtv/ybVMSiFLLiGWXNgMCUww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ihB9ksSQERzwJ6YbXyfn1mMEIroCRKH5r+LD5FysDcE=;
 b=jJ9vMMjyiFSex18hoiixi6FTPXY4HAF5Tasn61AsnjkR80T7wRnoGPpYVjqI8ZZokFT2iOkot3FtZgv1WlmwmeqXlXkkZO4evz4FBHHJ2tWH4tRI+dTVns4+kGDeFOrG4pp3GHTmFY70cl1E8odWtGR6smIelGOwq9kGtvVG5VQ=
Received: from DS4PR21MB5909.namprd21.prod.outlook.com (2603:10b6:8:2ee::12)
 by DS5PPF8B053FC6E.namprd21.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 21:48:47 +0000
Received: from DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad]) by DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad%6]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 21:48:47 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: "Gupta, Nipun" <nipun.gupta@amd.com>, "Agarwal, Nikhil"
	<nikhil.agarwal@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Konstantin Taranov <kotaranov@microsoft.com>, Manish Awasthi
	<mawasthi@linux.microsoft.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] cdx: Provide DMA parameters for CDX devices
Thread-Topic: [PATCH] cdx: Provide DMA parameters for CDX devices
Thread-Index: AQHdiO408wNt066cBkCUWkLqPjWwHQ==
Date: Thu, 10 Dec 2026 21:48:46 +0000
Message-ID:
 <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB5909:EE_|DS5PPF8B053FC6E:EE_
x-ms-publictraffictype: Email
client-request-id: f1f79a1c-8231-482f-8d07-b5d3eb8dd2ed
request-id: b0d399e1-d27c-4eba-83ca-08df57075e66
x-ms-office365-filtering-correlation-id: b0d399e1-d27c-4eba-83ca-08df57075e66
x-ld-processed: 72f988bf-86f1-41af-91ab-2d7cd011db47,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|3023799007|261009223027099003|38070700021|18002099003|7146999003|56012099006|10067099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info:
 NMxJXDvekMiTSLYpQTPlaOmA52nMcDC9IYV0Lh3QhDZvHDchI95/rFdRtvQew/NYUf52LsDwnZmOkt9HsyR71X0NlddXrW5tJNv7dW7ZdrGZmvEXsk3vJDzq9myOiOYD6tGc/dh6Xjg4Lt+Wff/aZyVvq6cSx/2c2mGZYx9RR9CBEvIqPXvavPXYgSEwyrzjJR1JMXNtfmbB3hJmAomnrEanfw6k2BQWkM9Hb+jwu+9kOBgPmnb4ZShW63Ruy2Z4lH5rlAOMM6yO7+FVz3jPvrh0e5ON/TSPU7ElqpZc81bY8AmMKX8mUbbzQOj0qbV6oMlOXRNpZyDDFrN0NUSv3hScpk01FPIUUxz34FYDwxzS5DWzWqILLW37r3VhPDCPPI43e+7DdJq7xQYcV4tN+bXPwxhLUZuo6MGiJfUU1oKDtuqKniIc3+RTe4EwCZ1BHTQQsJmh7ARbRTjY/6AlmkXlkAitm4vNBOU7rcdKsSqr0gm2m+7kvDvstlvALnvFJeyh8zR2RaRBaQbYB/mWbdVOX38+09AHuIQV3Gc7P3guxhLvQAQ73I6hTap8NnkuYC5ASX3kEBNR9Jl7zu7R2M+cpc/e8RBWDnOl7GEzE3a8PmwYyQ30METZoEEQsYOIT6mj9GnHWsYHdSLkxsQQ9xIO1US7iW9HhItfCl7v31G3RuC3OjhcW7hmp1mcOLt6dQJzy3/PahXaV8iwf0RCeJbGRa3Enl8qS1aXyF3ld5s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(3023799007)(261009223027099003)(38070700021)(18002099003)(7146999003)(56012099006)(10067099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?EXf0pr3iE8J4Mq+0JcGTVmv6zIcTJ16azyh3L1Qq+xNOnJv4vFLDega9Qvxx?=
 =?us-ascii?Q?3RYgRgxf/pFG9owmD22Pf03itvdv9+9025JGXLae2gRcf0uestZRrN7DtrvK?=
 =?us-ascii?Q?u6ZPl6d01BkQN9LbuqcpNUE4cDsKWRudbUJPgwHkjI0AZ8g/rv/xe/0NpCLh?=
 =?us-ascii?Q?WdN+DZYtUfHGhoeB4VolViY+MlDuDgaEhHivBRlH3ZbSrmDOTXipCVCUI5Pz?=
 =?us-ascii?Q?YuxqPh9r2YXYXpv8ko5n11j2oe6ibioUomTc4j/+Lry7yUcXiHUikxteQ/uU?=
 =?us-ascii?Q?8ARt6xK7dyf+IySoh6x1cKTcFXlZVlZYNaZCwC32nDXBVNHWoHAnoD2red3W?=
 =?us-ascii?Q?hd0AHAB5NX2I14BNnGHMmXv2qzUA5idClpG6GyGYYw1AMB3yK63dMvR531pk?=
 =?us-ascii?Q?P7NIhqKf7Q9T8l/l3SdLekP7SNEzVrwLfShu4VW80ISlzHMBs7YXPC19HWH+?=
 =?us-ascii?Q?sXZ1wrv6y7pPawk0TIT/X4DiFDkTDqb6TL8EJndsL7nTgTvp2C+6lHbwrzip?=
 =?us-ascii?Q?dHNPioSmD9WoHGHuvwaIYbBrO7KZnpEd9z736n5QapbZRsy7dtLotEsWDNiN?=
 =?us-ascii?Q?hI1YJ4HVdvQzWkQGIKb7p3GZn++KBJcOpMeslXJAbXtbOSSSzCg34q4XDeqs?=
 =?us-ascii?Q?sudQ1901/Cc3IBCCdz8dhNFihEaEAe43EaxxslSuEy4HYux4wMkIkr67EcC9?=
 =?us-ascii?Q?0o3myIuNcbQIGhbw1dpDIWHbDtjMbvgBQLDwUlkDCMmr54fwsrvPQ5/+1x4m?=
 =?us-ascii?Q?31V80JghKM9800lzn5RE1LvDWIHOpYbGkWKyv4wSRjYLSi7CImAYCQPW3DLM?=
 =?us-ascii?Q?Ks+dPttGCTSrQG4ThsaGk2HCNYpKH1fltgyD7AIH+MDfBUmSVWeEiM6gjAII?=
 =?us-ascii?Q?O0iOX3G5kNAXfiNhZrJd1oXhdU03E9LYZ/CY5EKvLUGAhJgK/Md6OMJTaFWl?=
 =?us-ascii?Q?i6VweAfxj60scXN8QPrGuzu6t/lEEzEhpAw/w7iZ7HzQ94QXQyjgp9DFS+b0?=
 =?us-ascii?Q?+3lZxaKRrJcr5VVmLR98F3dsQG8yGCeKtllc/Bd+9ns/Zw3w/Dt9XjxtQqkn?=
 =?us-ascii?Q?OQql7TPmTKkKw+cATofduAjsMaR/VVezVHenSYr1znLdtQV23mNZoj/9zzVh?=
 =?us-ascii?Q?Ab/pPTVVoxlnU0g0VaiHELDjVmtuXELv5fcIZP6ULVRS0viPBlBHCiIXmcfK?=
 =?us-ascii?Q?HN9JM7HehDQJPtK2aKrxzx8nMhjmLUgC9gGodFCN/Bb8DohbxA+PrHUunH/x?=
 =?us-ascii?Q?dhqfFjPWmBaRuzmnUKiAEJ0lVz2piSJMm3YJfa7HvqGplkCVRYzhaebXMfML?=
 =?us-ascii?Q?3XvtbJtd0SDi1Lc2OirdDorsmWcvZezyuqpE6PypHDJmPMr+4FBwWaluZa2k?=
 =?us-ascii?Q?5BpSa86br6Gs12wNYaHfdW9BRTEOoEH68NJG1a7owO/kldwaTE0o3SNkeGfW?=
 =?us-ascii?Q?MjfCisd74R54YM57tyS7rIuT+IT5RfmT6YUq8Nl4glKdrdHn5s25Q3MIq1a3?=
 =?us-ascii?Q?k9p0mdnZzQOdS3Tw85aE5mcROKcdN/OBtTKYBGruij9GP0VaoJIg1tgTnkOT?=
 =?us-ascii?Q?ZcIOqrs9Sv3/dbHS8wePooNcQYtrG/BDuWK+ZsFI/q1cO3JXG0uoVxEUwi+E?=
 =?us-ascii?Q?pYU0oDYtwaQB014H9Fe3vlqYLgx3S94Il9GQU068H9Ac+RBcotEAmdxb9KaY?=
 =?us-ascii?Q?7q/Dcw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b0d399e1-d27c-4eba-83ca-08df57075e66
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 21:48:46.9834
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dDlvYeVy6JiPjgVFbDo49MBcCPiO99ICXrl139/jGMeZZkVxn3lOg8V4quB6aKWHxrwwMv3SXb6vM+45AqaHGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF8B053FC6E

cdx_device_add() leaves dev->dma_parms unset. This prevents CDX
drivers from setting DMA segment limits and causes ib_register_device()
to warn when a CDX endpoint is passed as the DMA device.

Embed the DMA parameters in struct cdx_device and initialize the
pointer before device_add(). This lets the MANA CDX driver set the
maximum segment size used for RDMA memory registration.

Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>
---
 drivers/cdx/cdx.c           | 1 +
 include/linux/cdx/cdx_bus.h | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/cdx/cdx.c b/drivers/cdx/cdx.c
index a118a89a7779..7e36fcd3fcfd 100644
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
diff --git a/include/linux/cdx/cdx_bus.h b/include/linux/cdx/cdx_bus.h
index 715b026ad95b..2b28a9e5a982 100644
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
