Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279680;
	b=SgNlWUQGICQthOzuCRw/nRA2qpqxNhDnUlsdLzVK09sHrXRb5XIejUC1XqiTC24ou8W/
	 E1ODWJAHytpU7j+0l/SF0ROw9nqQ/ZpYCArDgC093t7Qw3JBQ1qkUpW63HITX6b8DPRzv
	 3UtvJDevrOEHMbnLf20Z10vFizdsDBvxKJAcDhPIP0zIQpMsrbXl7rQwy0sj5hVudhboY
	 DlKpj9xBphz7DysB9Hzck/pgI0mP4kcJEZq3QPBqETEtNd84ND8d8ArwEDeMx8b8eODl3
	 SQCygyvzSfPf5sF0IXFy0HZlAW9V0PXIfZ+x6OKmXqQ/WFoQIj/cTeBl2lWs6NeAtPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279680;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 drawingcanvaselements:x-ms-traffictypediagnostic:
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
	bh=sdGEtSl3GRGnItqlhRNjc326v3757ReVBhAC8Pi5NTE=;
	b=B2pTNhZYKSuQWD4U41dflala3cCSp4WiuJn1J31s3wb+M8r7MED4S/yJEccHvpEDk+4x
	 Y6x6jqtbRuGTyVJk3E5NBAYxo4pUD1wTJf5Wl7Dq+LXdojYgefn8WYGpPDpovT3YXR1wa
	 +lFtw9lkIDlUZlZoV6Cm0ue18WPW/vj7YAi5xriQnXLtRc79dW9VhfNFpl3DCEQncJGtQ
	 zbIX6t9sAX01P4cFHLPZypBCSiJLB8ZRUSa+J1Irpp/bI2ao3gd5wScLlamSK6JwLLFcD
	 W2yqJHzIY/t15bAmRf1VCQ5H+2arn7gXFFX0ZKQ/LmAGu5fnuXeVbjxo9ltLCgKhUhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=DqaK0l10;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.120
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020120.outbound.protection.outlook.com [52.101.46.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706DA606A322;
	Thu,  3 Dec 2026 06:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=DqaK0l10
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vH8JCv57eZMB4X1bFalLGQCAEptIN8EfBUrUVh934g82qArst2T/3UvJVu5AErq3ubzBi+WHYkAWt9IXQq7UIOwtVigITlL0qILB+MVzJetgV1AA5QwDsDvYQgZFb7+rEPXf0owmeJ2wQfBbSBxJx9r2G45oqqV9j1gF3Km+wEgQ5qnyIFDrfMbGZAFQwIDuKJWX8jAlTQkAmJYE/0Vi/YSa3wAr+teU7bsBXLeJRexqwKYFmt6q6tJOjt5Eqnv1dNR1d2Kk7XYfFgZJ5zq19imx/XPi7cE/ahh4gm+9KHjtLfzLNIzYSkK4L+A479wmTH1YpeWP6PzqBIyfxam8Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sdGEtSl3GRGnItqlhRNjc326v3757ReVBhAC8Pi5NTE=;
 b=bVglFFVkxpb2o9eId0/C5i1/fvPTOEm6tEuwYHe49nJu4up1UL6SCyYg7upGaZ9oF+QYuXA1DOUiAC5c7qquxWtcvdivGm2Q0MPEpzzbReMSACCRtilKdfJf56NQBK4POt0Q1PImfT5BDM2/fGtTaL/1qeRLNDbpFX1lt8W4yOlG4wFljRF8X8ItO5in1Tu6snHeY02/Ouoj5tkKGYPW1KzCySenAm2amQmS261bPTLga/rVC3O4RW9eLoNvJMnZdElB/kdXnj9ZwY5qdPIJ5uANQDCl5gGVj1EiM2CH3XzqFlxbBqbvusHp34x5qtp0XjK6pVzyRPHM2NJuJKAJdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sdGEtSl3GRGnItqlhRNjc326v3757ReVBhAC8Pi5NTE=;
 b=DqaK0l102TP3YFj5IaSRYYZSbxEmpKkmor+DxwnRkh2+VEifuQajtxY3DhYxOUtGV3L8t3vM/z2/Dkx4OHrIZUUlVn8o6gLxkIpJeGBdMNzyJd807cocgnpy+Z+AhDp0jQNkGQYgAW4BEleiEjb/8tRdkxn4bxN/95jNxB7phys=
Received: from PH0PR21MB5918.namprd21.prod.outlook.com (2603:10b6:510:379::5)
 by PH0PR21MB6804.namprd21.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 06:34:38 +0000
Received: from PH0PR21MB5918.namprd21.prod.outlook.com
 ([fe80::45cd:b37e:410b:7f9f]) by PH0PR21MB5918.namprd21.prod.outlook.com
 ([fe80::45cd:b37e:410b:7f9f%4]) with mapi id 15.21.0709.004; Thu, 3 Dec 2026
 06:34:37 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: Konstantin Taranov <kotaranov@microsoft.com>, Snehal Sanghvi
	<snsanghvi@microsoft.com>, "longli@microsoft.com" <longli@microsoft.com>,
	"jgg@ziepe.ca" <jgg@ziepe.ca>, "leon@kernel.org" <leon@kernel.org>
CC: "linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH rdma-next v3] RDMA/mana_ib: Enable RDMA devices on the CDX bus
Thread-Topic: [PATCH rdma-next v3] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Thread-Index: Ad2C7mjzKmGZ5efdS1+/7/mNpEECcw==
Date: Thu, 3 Dec 2026 06:34:37 +0000
Message-ID:
 <PH0PR21MB5918CB654FDD560F4CDD96EFBE4B2@PH0PR21MB5918.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=a76a1672-ca8c-4556-b8eb-8512cf33164d;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-03T06:20:36Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
drawingcanvaselements: []
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: PH0PR21MB5918:EE_|PH0PR21MB6804:EE_
x-ms-publictraffictype: Email
client-request-id: a5d645b4-d9a1-4415-9477-06b412cce141
request-id: cacc143d-a275-430c-d90f-08df510780d9
x-ms-office365-filtering-correlation-id: cacc143d-a275-430c-d90f-08df510780d9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|38070700021|10067099003|56012099006|261021123027099003|261022105027099003|261009223027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|7146999003|18002099003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info:
 xSnmZQc8lojUYdjmlPgNOgSzTHj9441tL3760kbVpSTznTGWeMpuGwsJGDnA46iHJvWzEuqN35vXQS2SUWejPg4wUOLu2KahAumkL9PsmhUnlA6gPz8Ppvgp3SJ5MOvsveMg6TIAlBMfbfgrTwUGCfC/0Jcp7NXPc7aJbX2cAaeKaFgqqAShbl8aUssGfOydJwBsUrIKkV5Mmhk0anR23irX1U0IFdDZhbcRCDusJ8BP33xG2mo9c3WljtXSadTeqmwu4IDj0Ytq9Y2DqOrf0eDZHDnnO+rS6qkQzrbU/wfMTqMyKO3fNT8L0qzi1163qpL3zxuit/MT7ZCjlwXJG4wMJUdl8kqatvYiaeJvWHfU2EIamVgpbaApm8ph0NygQfA0vFk7ORpQonWtAAh7YW+UB2UD/osMGXHpibyi2Hx4/VpE0HQhMcWFFuBX5g4ypUwSallPLfGl/Qa9IwiIC3nsBgnkjebmdhp+vSihlcYqutomcniErg43UBmWHOb3OGYolkYlFPPDfCEVrVekJVtZoMP7FFP7DhS9UVl6xF5cMGrPCc+A03tBmHs08zX93IvhNxVIk04hR3RDT7KmnTmw19FgUcBXB6tLLvoS/VCX+1fhzHfNRa1bWNbaS5p1ILMM1RkZlu/Fg0KFQdRbZzQvQGvjf3vW2bKFq2KS0sgGvBA02JouPKzUOiOeX8/O6I2/O2QDy1ysYcR9n7LBkx0lbB3CZ40duhLXRcQ/wDA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(38070700021)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261009223027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(7146999003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?SPc22RWSEw46+rX7dIAmqvTGqx6/IJNZlNxLAecujfgJxN5/5qKPSZTgw0?=
 =?iso-8859-1?Q?AMEu/IaVwONRm1xr0Sq9wb4qpOZtaeVpzbpdS7fnHAnKFFj0sAxwU+F98E?=
 =?iso-8859-1?Q?cGxDPWYFyrXbT8ioG8PP2UPizEfNqR/RHl4c6uQwxWMqevQF51Y7O7FByx?=
 =?iso-8859-1?Q?uRPF2x94d429C5xqhLKKm3eC+uYQQYfLsj2zVnQsx/3sKkEYTuq+G2+VLi?=
 =?iso-8859-1?Q?QgV7kpVYeMfBJY4Rr5CGcUb+Ml2vS3nC8W58b/OSVM8GsJU4dYUG9+RqWW?=
 =?iso-8859-1?Q?fn4Wz3aAXrJ53U6/HnY9dhbajRMbSspXtBVG5oKMtU6E5CGxoVpuKjr3ta?=
 =?iso-8859-1?Q?99JfAqVi15XwJb9ThZ0ngsxDrCij8nlpqahjhDbrUx3zk9lamn7h0doSoJ?=
 =?iso-8859-1?Q?09wwkk+sWL6c028lkraEqCnp5enxuZfbEwm36qVFAthRxu7NbMsry5BmWQ?=
 =?iso-8859-1?Q?NqB4AlBDLjh7vZYptRF75/i5UykfFNyE0h5moxaIb24lVfeT1AHlIejEae?=
 =?iso-8859-1?Q?WGQChVNmmF3IeEYIfkuNaVWwPqQRXZfYWg4gneumJUqJIuL3ZSBXXHissz?=
 =?iso-8859-1?Q?SiNQGbWO8KCt0slkQcMkwo0gavIzZcycatlUDZTN56xXeTenQ+iujTQjXY?=
 =?iso-8859-1?Q?jsplB/8zThdXUcGbaSQkPalaai5SdOOPIQDbHgGNeVj/rwWcWKCISGzeta?=
 =?iso-8859-1?Q?ebMom83mJ8NL7cRAd1XY4XLrA/7AgMD8Zca7d2PX2WYiNJo3wUoZ7ogQN5?=
 =?iso-8859-1?Q?2vcrAOtg7l0+4zE494Bs707/GOw6lkgqbXzE7igF3Qr5o/5fSI4BrN7kRY?=
 =?iso-8859-1?Q?w8Iux7FRaCuarcV5NOJyzOEunukwcpnwvS+mdAs71nAAmGaR5cNrmW70/1?=
 =?iso-8859-1?Q?/eoLy4Z6vY9apXRbTrqEaSDk4w9yW5KnRyWtz6mke6JBHEufGJs81mKo3x?=
 =?iso-8859-1?Q?UgM25mYRBBT/X+BUFcpjeZa+jCCiZzSrCPziZJPRBf9QcnOmqOeGReQIKh?=
 =?iso-8859-1?Q?kJOeUuNTtYsCwDE8cBw/T66ffDlR4ESchCFAHTclIhqu2Vb93/mK/Ckype?=
 =?iso-8859-1?Q?w9jp+33L0nv0XisK7wjinxIaTOv0vfVyvtbfOzq6hWDpgnOYqzbQ+jaL95?=
 =?iso-8859-1?Q?IoaPFtX1DFp9SnXu9LjmgIhxufZc76lCbg1zIBpUYYHycpG5VS0W15p9Q2?=
 =?iso-8859-1?Q?LsfzVH0bKS4SG86CiFWo/OdFPgnzbE/TjsgdZ2HF+TRECLBGjuev4bo7eJ?=
 =?iso-8859-1?Q?FsjRSiSiq5PQxvzOtdDD8i6wdmPvRUVAxLbIv9D7uLYwlqCTOAr7zZGdN2?=
 =?iso-8859-1?Q?hW3Ykcc6uYOo0St43B7Q0rQvTNjXheZOGDuf9WMEVaEiiExKqwVIqusQ5b?=
 =?iso-8859-1?Q?0/lbaEg+biI/NxpemouNvktJW2FbJhtFpE36vgcrq8O3nR+LhkuuHT73Zn?=
 =?iso-8859-1?Q?2aTIQp0Oo6TDyp7v9HvV0IPlauF0IBUup5lwHbxk6qBtpm+rw+QVyV0aRG?=
 =?iso-8859-1?Q?DDIg/lVI7ITsdR0rmhCFX8uVpI5eZPGsohR9UVvZqQy6MMfbJcHsCDfBEk?=
 =?iso-8859-1?Q?ES4gmm5QhL8vJ/Jr+hbpXvcvq6FojAtnofBlT7ox1VX7gqVokgT/EFfcqL?=
 =?iso-8859-1?Q?WDlkI7UuEjl/l5yHWyF69ojgRXj6WgtqzxdWPFTNGHtFj1bfES8jRCqg0o?=
 =?iso-8859-1?Q?A77Q9u68XjWw1jWjnecltVwjUu+dcq+/LvEt6iBSQnwlBxLIAQjrOQpGaF?=
 =?iso-8859-1?Q?dFfQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cacc143d-a275-430c-d90f-08df510780d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:34:37.6594
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FMmztX7hp+GV7VA1MNXA658O4M0Cg2RzywwC6xAkGuO2sF8RUsZjroidIBRUydvY0oISwFrLqkaXHQ0F0d/miA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR21MB6804

Enable MANA RDMA on CDX by depending on the shared GDMA core and matching=
=0A=
the CDX auxiliary devices.=0A=
=0A=
On arm64, ioremap() maps the CDX doorbell pages in BAR0 as Device-nGnRE,=0A=
but pgprot_writecombine() maps them as Normal-NC in userspace. Using=0A=
pgprot_device() to match the kernel mapping fixes the observed CDX=0A=
lockup. PCI write-combining is unchanged.=0A=
=0A=
mana_ib_query_device() reads the vendor ID through to_pci_dev(), but the=0A=
GDMA device on CDX is not a pci_dev. Both MANA transport ID tables match=0A=
only Microsoft's vendor ID (0x1414). Report PCI_VENDOR_ID_MICROSOFT=0A=
directly so userspace gets the same ID on either bus without a PCI cast.=0A=
=0A=
Allocate missing DMA parameters before GDMA setup using managed memory.=0A=
Register a cleanup action to clear the device pointer before the memory=0A=
is freed. Set the 32-bit DMA mask and segment limits in CDX probe before=0A=
GDMA sets up interrupts or queues. These are device-wide constraints,=0A=
not properties of the HWC IRQs.=0A=
=0A=
Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>=0A=
Co-developed-by: Konstantin Taranov <kotaranov@microsoft.com>=0A=
Signed-off-by: Konstantin Taranov <kotaranov@microsoft.com>=0A=
---=0A=
Changes in v3:=0A=
- Explain the CDX doorbell memory type and the source of the RDMA vendor ID=
.=0A=
- Leave the Kconfig help text unchanged.=0A=
- Move CDX DMA mask and segment setup from HWC IRQ setup to probe.=0A=
=0A=
Changes in v2:=0A=
- Allocate missing CDX DMA parameters before GDMA setup.=0A=
=0A=
 drivers/infiniband/hw/mana/Kconfig            |  2 +-=0A=
 drivers/infiniband/hw/mana/device.c           |  2 +=0A=
 drivers/infiniband/hw/mana/main.c             |  9 ++-=0A=
 .../net/ethernet/microsoft/mana/gdma_cdx.c    | 70 ++++++++++++-------=0A=
 4 files changed, 54 insertions(+), 29 deletions(-)=0A=
=0A=
diff --git a/drivers/infiniband/hw/mana/Kconfig b/drivers/infiniband/hw/man=
a/Kconfig=0A=
index 546640657bac..51f920e7a0f9 100644=0A=
--- a/drivers/infiniband/hw/mana/Kconfig=0A=
+++ b/drivers/infiniband/hw/mana/Kconfig=0A=
@@ -1,7 +1,7 @@=0A=
 # SPDX-License-Identifier: GPL-2.0-only=0A=
 config MANA_INFINIBAND=0A=
 	tristate "Microsoft Azure Network Adapter support"=0A=
-	depends on NETDEVICES && ETHERNET && PCI && MICROSOFT_MANA=0A=
+	depends on NETDEVICES && ETHERNET && MICROSOFT_GDMA_CORE=0A=
 	help=0A=
 	  This driver provides low-level RDMA support for Microsoft Azure=0A=
 	  Network Adapter (MANA). MANA supports RDMA features that can be used=0A=
diff --git a/drivers/infiniband/hw/mana/device.c b/drivers/infiniband/hw/ma=
na/device.c=0A=
index 62c7803ca6c6..33e47490755f 100644=0A=
--- a/drivers/infiniband/hw/mana/device.c=0A=
+++ b/drivers/infiniband/hw/mana/device.c=0A=
@@ -257,6 +257,8 @@ static void mana_ib_remove(struct auxiliary_device *ade=
v)=0A=
 static const struct auxiliary_device_id mana_id_table[] =3D {=0A=
 	{ .name =3D "mana.rdma", },=0A=
 	{ .name =3D "mana.eth", },=0A=
+	{ .name =3D "mana_cdx.rdma", },=0A=
+	{ .name =3D "mana_cdx.eth", },=0A=
 	{},=0A=
 };=0A=
 =0A=
diff --git a/drivers/infiniband/hw/mana/main.c b/drivers/infiniband/hw/mana=
/main.c=0A=
index 858bbc325eb2..afb8fa002f73 100644=0A=
--- a/drivers/infiniband/hw/mana/main.c=0A=
+++ b/drivers/infiniband/hw/mana/main.c=0A=
@@ -572,7 +572,11 @@ int mana_ib_mmap(struct ib_ucontext *ibcontext, struct=
 vm_area_struct *vma)=0A=
 	pfn =3D (gc->phys_db_page_base +=0A=
 	       gc->db_page_size * mana_ucontext->doorbell) >>=0A=
 	      PAGE_SHIFT;=0A=
-	prot =3D pgprot_writecombine(vma->vm_page_prot);=0A=
+	/* Match the Device attributes used by the CDX transport. */=0A=
+	if (dev_is_pci(gc->dev))=0A=
+		prot =3D pgprot_writecombine(vma->vm_page_prot);=0A=
+	else=0A=
+		prot =3D pgprot_device(vma->vm_page_prot);=0A=
 =0A=
 	ret =3D rdma_user_mmap_io(ibcontext, vma, pfn, PAGE_SIZE, prot,=0A=
 				NULL);=0A=
@@ -623,14 +627,13 @@ int mana_ib_query_device(struct ib_device *ibdev, str=
uct ib_device_attr *props,=0A=
 			 struct ib_udata *uhw)=0A=
 {=0A=
 	struct mana_ib_dev *dev =3D container_of(ibdev, struct mana_ib_dev, ib_de=
v);=0A=
-	struct pci_dev *pdev =3D to_pci_dev(mdev_to_gc(dev)->dev);=0A=
 	int err;=0A=
 =0A=
 	err =3D ib_no_udata_io(uhw);=0A=
 	if (err)=0A=
 		return err;=0A=
 =0A=
-	props->vendor_id =3D pdev->vendor;=0A=
+	props->vendor_id =3D PCI_VENDOR_ID_MICROSOFT;=0A=
 	props->vendor_part_id =3D dev->gdma_dev->dev_id.type;=0A=
 	props->max_mr_size =3D MANA_IB_MAX_MR_SIZE;=0A=
 	props->page_size_cap =3D dev->adapter_caps.page_size_cap;=0A=
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c b/drivers/net/e=
thernet/microsoft/mana/gdma_cdx.c=0A=
index 0d01e3d2f0d9..836dd29ee4e9 100644=0A=
--- a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c=0A=
+++ b/drivers/net/ethernet/microsoft/mana/gdma_cdx.c=0A=
@@ -3,6 +3,7 @@=0A=
 #include <linux/module.h>=0A=
 #include <linux/bitmap.h>=0A=
 #include <linux/cdx/cdx_bus.h>=0A=
+#include <linux/device.h>=0A=
 #include <linux/msi.h>=0A=
 #include <linux/xarray.h>=0A=
 =0A=
@@ -42,31 +43,6 @@ static int mana_cdx_setup_hwc_irqs(struct gdma_context *=
gc)=0A=
 		return -ENOSPC;=0A=
 	}=0A=
 =0A=
-	/* Constrain the device to 32-bit DMA addresses, for both the MSI=0A=
-	 * doorbells and the data path buffers, and never widen it afterwards.=0A=
-	 *=0A=
-	 * The MSI doorbell address has to land within the low 4GB. The data=0A=
-	 * path carries a second constraint: the device does not perform=0A=
-	 * writes to the final page of the 48-bit IOVA window, and=0A=
-	 * iommu_dma_alloc_iova() allocates downwards from the top of that=0A=
-	 * window, so the first queue created lands on the unusable page and=0A=
-	 * its event queue stalls permanently. PCI devices are shielded from=0A=
-	 * this by the low-4GB first attempt in iommu_dma_alloc_iova(), but=0A=
-	 * that attempt is gated on dev_is_pci() and CDX devices do not=0A=
-	 * qualify.=0A=
-	 */=0A=
-	err =3D dma_set_mask_and_coherent(gc->dev, DMA_BIT_MASK(32));=0A=
-	if (err) {=0A=
-		dev_err(&cdx_dev->dev, "Failed to set 32-bit DMA mask\n");=0A=
-		return err;=0A=
-	}=0A=
-=0A=
-	/* The PCI path also calls dma_set_max_seg_size(), but that is=0A=
-	 * deliberately omitted here: the CDX core does not attach a=0A=
-	 * dma_parms to the device, so the helper would only WARN, and MANA=0A=
-	 * never builds scatter-gather lists, so the limit is never read.=0A=
-	 */=0A=
-=0A=
 	err =3D cdx_enable_msi(cdx_dev);=0A=
 	if (err) {=0A=
 		dev_err(&cdx_dev->dev, "Failed to enable MSI\n");=0A=
@@ -196,6 +172,13 @@ static const struct gdma_bus_ops mana_cdx_bus_ops =3D =
{=0A=
 	.dev_reset		=3D mana_cdx_dev_reset,=0A=
 };=0A=
 =0A=
+static void mana_cdx_clear_dma_parms(void *data)=0A=
+{=0A=
+	struct device *dev =3D data;=0A=
+=0A=
+	dev->dma_parms =3D NULL;=0A=
+}=0A=
+=0A=
 static int mana_cdx_gd_probe(struct cdx_device *cdx_dev)=0A=
 {=0A=
 	struct gdma_context *gc;=0A=
@@ -241,6 +224,43 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_de=
v)=0A=
 	gc->bar0_va =3D bar0_va;=0A=
 	gc->dev =3D &cdx_dev->dev;=0A=
 	gc->bus_ops =3D &mana_cdx_bus_ops;=0A=
+	if (!gc->dev->dma_parms) {=0A=
+		gc->dev->dma_parms =3D devm_kzalloc(gc->dev,=0A=
+						  sizeof(*gc->dev->dma_parms),=0A=
+						  GFP_KERNEL);=0A=
+		if (!gc->dev->dma_parms) {=0A=
+			err =3D -ENOMEM;=0A=
+			goto unmap_bar;=0A=
+		}=0A=
+=0A=
+		/* Clear the pointer before devres frees the allocation. */=0A=
+		err =3D devm_add_action_or_reset(gc->dev, mana_cdx_clear_dma_parms,=0A=
+					       gc->dev);=0A=
+		if (err)=0A=
+			goto unmap_bar;=0A=
+	}=0A=
+=0A=
+	/* Constrain the device to 32-bit DMA addresses, for both the MSI=0A=
+	 * doorbells and the data path buffers, and never widen it afterwards.=0A=
+	 *=0A=
+	 * The MSI doorbell address has to land within the low 4GB. The data=0A=
+	 * path carries a second constraint: the device does not perform=0A=
+	 * writes to the final page of the 48-bit IOVA window, and=0A=
+	 * iommu_dma_alloc_iova() allocates downwards from the top of that=0A=
+	 * window, so the first queue created lands on the unusable page and=0A=
+	 * its event queue stalls permanently. PCI devices are shielded from=0A=
+	 * this by the low-4GB first attempt in iommu_dma_alloc_iova(), but=0A=
+	 * that attempt is gated on dev_is_pci() and CDX devices do not=0A=
+	 * qualify.=0A=
+	 */=0A=
+	err =3D dma_set_mask_and_coherent(gc->dev, DMA_BIT_MASK(32));=0A=
+	if (err) {=0A=
+		dev_err(gc->dev, "Failed to set 32-bit DMA mask\n");=0A=
+		goto unmap_bar;=0A=
+	}=0A=
+=0A=
+	dma_set_max_seg_size(gc->dev, UINT_MAX);=0A=
+	dma_set_seg_boundary(gc->dev, DMA_BIT_MASK(32));=0A=
 =0A=
 	/* gc->is_pf is intentionally left clear: this device uses the VF=0A=
 	 * register layout, and the vPort and MAC filter registration that=0A=
=0A=
