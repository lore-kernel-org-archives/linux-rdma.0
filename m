Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690734;
	b=b9is2Jy/v7eSsPJGSJF8Ucuw1UmYV7NYwkOiADVpzvUN1IpYBtoCuJH0cBsmQKJtQK/L
	 MM2feiGPS7fmxdwBAhEjcVbnz3/cu4s6waA1jc3mFAR5KZm0PzeiOmOaivBZEvUAU7Ahj
	 RgphIFgDn4hauoMwQOLLN+qyyatyOxN/vmKpbQbBniXg+rQG8zwIdvP+ioLUutN6m3zjq
	 kXMDJJAgC3im8MFWPNPzA7PXTr3bU3uv849ObqjdI9m9vffqj+RHDks5TZw3zfB4aaMb7
	 9Z1nD5lweFt7BX7EZ3mJ4ImVKq4PaQuBIW9bnpBCyv34cmMqv78HrliArrQzTaBgWqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690734;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=Ki0c7yw3eJSuE3HyFzJ9vwVVFU/tcwQfjV5oEWYds/s=;
	b=HcAg3vO+yyWN/xft27rdr5SmzOQlU0TkMQUfY4PfyC3IBV2yU1jCClLynuF+nSt5bVAU
	 0tax9WbrcLe9gym4vwVoxzK5bW0JYjraLvcvv5uPZZw9aCQts75rQQmKizKrmyifIC7Op
	 6lEcrQ1LCr45py1eQgkCmfIMK5DFtn/dGTow0/TZRZxl9GfRBWYBgjyLbox5CTHWMeQ2j
	 Z/KJi1V3GOxj4U6u/KpK00GneR/wUtTtwxd9Hk9NMrBktFxQoDKVlEkSwKQcQ4D/UtYM7
	 /Yne8wiRkfII18oz2vRaVUgMWo9by7fLRAfq9UOenAUdzqxC9nTz6BiX8p/X0o+r2Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=VZzGNZAe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.120
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022120.outbound.protection.outlook.com [52.101.43.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A202E606A68C;
	Tue,  8 Dec 2026 00:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A202E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=VZzGNZAe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mhGI7NMhoG4kU5yMujhNvtWWKx8F4h1Hz0cOOpDs/L0psLDYdqlde2SW9lvlGCCLVrMlGyDRuqLshX3gc0G0fpR+wDfUrOL+/sD2Ce9xnIwkbjdpi0YhG9CYUDjau/n0jzi1wQQUbc3yEUqxsHOsFBEX47BfIvGBRyoWxHWIfcVkKHA5BNiVvcY2V6Tkj2w4olJqhrDfs5UH4L2/WW4uxHosbJl2aOQz+j14Iqrm1GzMDcdRi6rWGDNR5+rCScrrrDK1WC8P2zkzgar+41fv21sSHx9kXeFAJ52e/uRMIIl42zPF7bu1q/GUarydzLd0Av3psuQ+XRC2HNcDeAxcDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ki0c7yw3eJSuE3HyFzJ9vwVVFU/tcwQfjV5oEWYds/s=;
 b=vF48DPTRMURaIDX9eO7FVWz77xzDq0vl9e1fKpIWw2UFbeCCENSXOd5hbbvHBfnthCodrA6UQ/KV3w3/fh/2H0V1CpVx2VXPTKBeTz0Zl52xnkMMu0Qz2EJomu+n7vq9I4yUc4nInPsNr8aum5l/dx9bPI3u5XZt1AIBoxB48MU20DaaFRQ9ngmyv0FX3z57DivyJJOSxuTsbHYAAvjOhsyaMOBFywAIZyWZRr+TfDoUDnvJKH0EYhzQ8NpdTwe9tJzvEUYgzPQCV3AOGj4XeZBPjLmRaxHLpQUex/SneXjsDlHgQ4/v7WR+7dXUCYFol90ZE1VjRReIKVuGR+3kZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ki0c7yw3eJSuE3HyFzJ9vwVVFU/tcwQfjV5oEWYds/s=;
 b=VZzGNZAewMVGK0NCUCDQOntJ12u/SwKlFa5SzcrJu0bbhJJdsxRWGg7P0xvjXEUkvreziiUQY6/Vl6saOJr19UVOilYzOREibe2cHLKMpf8fJCKlc31jUsObzra7azT08RskKfznmMzdzbsdjxobQvFVr9Krj/1vLJoFaYMroZE=
Received: from DS4PR21MB5909.namprd21.prod.outlook.com (2603:10b6:8:2ee::12)
 by DS5PPFFB1A7451D.namprd21.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 00:45:30 +0000
Received: from DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad]) by DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad%6]) with mapi id 15.21.0731.000; Tue, 8 Dec 2026
 00:45:30 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: Leon Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
CC: Konstantin Taranov <kotaranov@microsoft.com>, Wei Hu <weh@microsoft.com>,
	Long Li <longli@microsoft.com>, Snehal Sanghvi <snsanghvi@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>, Dexuan Cui <DECUI@microsoft.com>, Wei
 Liu <wei.liu@kernel.org>, Manish Awasthi <mawasthi@linux.microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH rdma-next v4] RDMA/mana_ib: Enable RDMA devices on the CDX bus
Thread-Topic: [PATCH rdma-next v4] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Thread-Index: AQHdhqkGPglHZQ+5OkmyZv7VHOhVQg==
Date: Tue, 8 Dec 2026 00:45:30 +0000
Message-ID:
 <DS4PR21MB5909177EA9D30209A0043DA3BE562@DS4PR21MB5909.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB5909:EE_|DS5PPFFB1A7451D:EE_
x-ms-publictraffictype: Email
client-request-id: 924b1446-6d82-4c9d-9d09-c98db5d76705
request-id: c56d1123-1fbf-4312-c44c-08df54c48f36
x-ms-office365-filtering-correlation-id: c56d1123-1fbf-4312-c44c-08df54c48f36
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|11063799006|6133799003|261009223027099003|3023799007|38070700021|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|7146999003;
x-microsoft-antispam-message-info:
 R1xRuteEjgIVTLjCewNDo0vYZ7Bvj1I7h1N+9c08q6etvGofF0MsDIN77M6OFQkORXE6BXKImufKu0pSeCHthQZsLcxNqrg260w/Ob18O0nb7ZZISqHgPWEtuvkBKhn1HAQRxZewe/3R4Nd1EeFbsQPd+oT/cuaISoLEKbO0qRG88aCzw9THic1OcBomLAJSXw5TRI674HazsCdUnz9+TiTxgA6z2m0zwlSja6+wDpIvCNyD9zp9053IAnPv6BvIpFnBTOX6oZbjC501WO1BW5Rhvml/MQ1eyLPD8ipHpbJofNLn4kcPlBokLeoPsgw+SYagtnbjDM1R1Rnz58OqFGGWegX54Em4k/ucMwClfT+kxWFs//qkpkeRbtONXXW3ALKVkFFnZouoUyLszebDb8jhxAdgX7Ao+lEMVuGr3xuiEGJ6u5F6EqMY08OCcKg/DFQPXOZfQPwZ11C3YzCnFHlLqnEMb992POc8voQ67TAtvFziNK/+TBgyS/S2+pUMCBJjNB06iuNoQ8sgD455GtptefqytGOV8fIEBQf5NCCNfFY+qzpkAKPc7V86YmRB44qQVM49NPMrii8897oxjbTAvvWa10Cs+i9X/3RlKtQhRGN/v4ZeJQWdr8O0vJbDT26earmyI4rnuFQ+YhuwO2tG+Vz90/YNsnxdFv8dF1s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(6133799003)(261009223027099003)(3023799007)(38070700021)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?UE4a36clFgYuna9fjDcXbN77Aif/D775iLK5VTTw+LYWkLCB3DNlxQFgK3S7?=
 =?us-ascii?Q?4k+DL6Mu82WrTYFpuT6Dxb2MBwGmA4K+nlmkT3HvLGdN0Sx/U2868aObfurF?=
 =?us-ascii?Q?sJcfs78aMtFt3xTwDrws6LEmAjEt1ANmsSyoMrUONJY+A1CNf3iMg5Xvgfnd?=
 =?us-ascii?Q?by0cMem8HobMbQUAXnah0Jqs40MXg9Xs9P8my2wEQLwJGL/T6IV0/TGcB2e+?=
 =?us-ascii?Q?ZMA8UmqNaHR2X47QAwMk5LsCIpFvrAWt3a4b+H1SdJxlN8Hig0ciD2m67Ydb?=
 =?us-ascii?Q?8h8/NefQmENuhSrJka+9Q19G8q0AGCjRnwo+qQlE0g4mfNY2VTfv1YdkqFJl?=
 =?us-ascii?Q?jhqVo1jcY4g8aeVSq53hfUIqP+QT73bwxgywX67i489yD5TXVX+2y1cd33n/?=
 =?us-ascii?Q?3unVdtJ+HeiL/jknfcrg+gB27z6jfCpTkpUHnDTEgN1idPLrCpgs/SqvKXLP?=
 =?us-ascii?Q?ui9aRLyDfyh/tpUNtXAqy90n0kX92MUQCDHKKWe9c49AB4TQQlJVFwXY/4lQ?=
 =?us-ascii?Q?aIumkKUsm7muvyCPxTSQMbHWd09c2dXz6HCUVe/nzv57jc3ofL/D97A56+U5?=
 =?us-ascii?Q?i3wTGEjtn1z46L/M+hzNxHqyVIg21Ju7/Kp1X+auVZJgguujd5l7Nlq8hPB7?=
 =?us-ascii?Q?QcXf718oKZgETGJl9YiAPWmH9V+CJIsojnhXpQyIQmwFYxPXveTccojziRWd?=
 =?us-ascii?Q?Q7iue5S0WPrTiz2RTCLAmQ/zbAo2tGYHAchl76Ke2p/1yWe5xWpnRkhHTKm4?=
 =?us-ascii?Q?+VhEMQp0UulyMBghNGaLuOQEJzYeq/vzlGOipIDSogIPyvsMz8QR4KjealJ7?=
 =?us-ascii?Q?qvHw8x8hEYBtfOkv7TJA/1V50iZjfR4z9FnsjYRjT7n7Og8UkIgCqsPaO1IX?=
 =?us-ascii?Q?18y/kEv27K1GTyLSQTVcnupzKTR2SAULG3pXtDwD3EfnxCNpVWDEQP1GGkfT?=
 =?us-ascii?Q?5UP8lyeYPWxcNQUrQEiVxqhe0LdbA90C9L3IAQcusj0duNUrzhy/5VrvI/ID?=
 =?us-ascii?Q?S1iV7cW2Y9Lmo+2IHvq/yJZL9xU4eQvIEsv8HOKSgC0yGBjZYv4O8AQvDWci?=
 =?us-ascii?Q?Dqm8ZkQQf7bo4Ra0n3GojOCjZKdrbw2iQrgwFSWDuAwfER/VZaMENf3VftKc?=
 =?us-ascii?Q?10PKKNh+Cvb2iQi/YuaeaWUJb8Vi41rzVd4cWNMeYj6pwmDgvwDZ7F3yEV3J?=
 =?us-ascii?Q?wXM22lqHbCExEOx/LOa2AT+GtMmg/XSqzYKYaNWklbe+7LuBs3T+m8SRnxGl?=
 =?us-ascii?Q?0/5e2eGIKLP1QcjgP+7DHAuvcDJHJUVVjhrsuElY1t/LGOA8hC0qK/DnwAp6?=
 =?us-ascii?Q?ILLrQUqDTa4bQfs0um3murwXIFTdZhTtoMKMRouZ7ShucsHggWDg1skcY4Dg?=
 =?us-ascii?Q?Q9vdgFvzM8jjdlxOhhlpmaUDo3+vv4WD0OOIfMuhi6nGmms0ALTgf52QoEPp?=
 =?us-ascii?Q?1YBKQRfHNCtzip7ytGOdLP/HeugovCM1qq0YPNF85xCl41SCT5xWsMJE9pB1?=
 =?us-ascii?Q?qblQk1uMzb1h8ZSXDFUovAv/2x3HK4xE534v3YUy+pFjGUaN5z/iJvWotjzI?=
 =?us-ascii?Q?u8RLkW2DomZDnhy+eQmH30qqtoWWSncOB8GWVmH2JhwxfP5pNBSuHfMk9ATk?=
 =?us-ascii?Q?F+FofWk17+84tgAHmOBMtSpIEaqAXrjarH5+4nZjuB3v0KtOqzn3265NrO1u?=
 =?us-ascii?Q?+dsP4Q=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c56d1123-1fbf-4312-c44c-08df54c48f36
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 00:45:30.2399
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2zm66wKJ5ZhMxiTvlDNwKRlWVoEKQZwMRfJrdXVfCmOxxuXhcg9r1cuxu6mM4T8kvvgP4CiPMP/EMDStFe0+uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFFB1A7451D

Enable MANA RDMA on CDX by depending on the shared GDMA core and matching
the CDX auxiliary devices.

On arm64, ioremap() maps the CDX doorbell pages in BAR0 as Device-nGnRE,
but pgprot_writecombine() maps them as Normal-NC in userspace. Using
pgprot_device() to match the kernel mapping fixes the observed CDX
lockup. PCI write-combining is unchanged.

mana_ib_query_device() reads the vendor ID through to_pci_dev(), but the
GDMA device on CDX is not a pci_dev. Both MANA transport ID tables match
only Microsoft's vendor ID (0x1414). Report PCI_VENDOR_ID_MICROSOFT
directly so userspace gets the same ID on either bus without a PCI cast.

The CDX bus does not attach DMA parameters to its devices, so
ib_register_device() warns and user memory registration falls back to
64 KiB DMA segments. Allocate DMA parameters when the driver binds and
free them on unbind, and set the 32-bit DMA mask and segment limits in
probe, before GDMA sets up interrupts or queues.

Co-developed-by: Konstantin Taranov <kotaranov@microsoft.com>
Signed-off-by: Konstantin Taranov <kotaranov@microsoft.com>
Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>
---
Changes in v4:
- Allocate the DMA parameters with kzalloc on every bind and free them
  on unbind, instead of using devm and clearing the pointer.
- Rebase onto the current rdma-next for-next branch.
- Link to v3: https://lore.kernel.org/r/PH0PR21MB5918CB654FDD560F4CDD96EFBE=
4B2@PH0PR21MB5918.namprd21.prod.outlook.com

Changes in v3:
- Explain the CDX doorbell memory type and the source of the RDMA vendor ID=
.
- Leave the Kconfig help text unchanged.
- Move CDX DMA mask and segment setup from HWC IRQ setup to probe.
- Link to v2: https://lore.kernel.org/r/20261117182043.149267-1-kotaranov@l=
inux.microsoft.com

Changes in v2:
- Allocate missing CDX DMA parameters before GDMA setup.
- Link to v1: https://lore.kernel.org/r/20261103115032.736554-1-kotaranov@l=
inux.microsoft.com

 drivers/infiniband/hw/mana/Kconfig            |  2 +-
 drivers/infiniband/hw/mana/device.c           |  2 +
 drivers/infiniband/hw/mana/main.c             |  9 ++-
 .../net/ethernet/microsoft/mana/gdma_cdx.c    | 58 ++++++++++---------
 4 files changed, 41 insertions(+), 30 deletions(-)

diff --git a/drivers/infiniband/hw/mana/Kconfig b/drivers/infiniband/hw/man=
a/Kconfig
index 546640657bac..51f920e7a0f9 100644
--- a/drivers/infiniband/hw/mana/Kconfig
+++ b/drivers/infiniband/hw/mana/Kconfig
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 config MANA_INFINIBAND
 	tristate "Microsoft Azure Network Adapter support"
-	depends on NETDEVICES && ETHERNET && PCI && MICROSOFT_MANA
+	depends on NETDEVICES && ETHERNET && MICROSOFT_GDMA_CORE
 	help
 	  This driver provides low-level RDMA support for Microsoft Azure
 	  Network Adapter (MANA). MANA supports RDMA features that can be used
diff --git a/drivers/infiniband/hw/mana/device.c b/drivers/infiniband/hw/ma=
na/device.c
index cdaada7f6e8a..02ef219339bc 100644
--- a/drivers/infiniband/hw/mana/device.c
+++ b/drivers/infiniband/hw/mana/device.c
@@ -259,6 +259,8 @@ static void mana_ib_remove(struct auxiliary_device *ade=
v)
 static const struct auxiliary_device_id mana_id_table[] =3D {
 	{ .name =3D "mana.rdma", },
 	{ .name =3D "mana.eth", },
+	{ .name =3D "mana_cdx.rdma", },
+	{ .name =3D "mana_cdx.eth", },
 	{},
 };
=20
diff --git a/drivers/infiniband/hw/mana/main.c b/drivers/infiniband/hw/mana=
/main.c
index 75403e6bdfcb..faa5341a116a 100644
--- a/drivers/infiniband/hw/mana/main.c
+++ b/drivers/infiniband/hw/mana/main.c
@@ -574,7 +574,11 @@ int mana_ib_mmap(struct ib_ucontext *ibcontext, struct=
 vm_area_struct *vma)
 	pfn =3D (gc->phys_db_page_base +
 	       gc->db_page_size * mana_ucontext->doorbell) >>
 	      PAGE_SHIFT;
-	prot =3D pgprot_writecombine(vma->vm_page_prot);
+	/* Match the Device attributes used by the CDX transport. */
+	if (dev_is_pci(gc->dev))
+		prot =3D pgprot_writecombine(vma->vm_page_prot);
+	else
+		prot =3D pgprot_device(vma->vm_page_prot);
=20
 	ret =3D rdma_user_mmap_io(ibcontext, vma, pfn, PAGE_SIZE, prot,
 				NULL);
@@ -625,14 +629,13 @@ int mana_ib_query_device(struct ib_device *ibdev, str=
uct ib_device_attr *props,
 			 struct ib_udata *uhw)
 {
 	struct mana_ib_dev *dev =3D container_of(ibdev, struct mana_ib_dev, ib_de=
v);
-	struct pci_dev *pdev =3D to_pci_dev(mdev_to_gc(dev)->dev);
 	int err;
=20
 	err =3D ib_no_udata_io(uhw);
 	if (err)
 		return err;
=20
-	props->vendor_id =3D pdev->vendor;
+	props->vendor_id =3D PCI_VENDOR_ID_MICROSOFT;
 	props->vendor_part_id =3D dev->gdma_dev->dev_id.type;
 	props->max_mr_size =3D MANA_IB_MAX_MR_SIZE;
 	props->page_size_cap =3D dev->adapter_caps.page_size_cap;
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c b/drivers/net/e=
thernet/microsoft/mana/gdma_cdx.c
index 0d01e3d2f0d9..5dba7a32e58f 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
@@ -42,31 +42,6 @@ static int mana_cdx_setup_hwc_irqs(struct gdma_context *=
gc)
 		return -ENOSPC;
 	}
=20
-	/* Constrain the device to 32-bit DMA addresses, for both the MSI
-	 * doorbells and the data path buffers, and never widen it afterwards.
-	 *
-	 * The MSI doorbell address has to land within the low 4GB. The data
-	 * path carries a second constraint: the device does not perform
-	 * writes to the final page of the 48-bit IOVA window, and
-	 * iommu_dma_alloc_iova() allocates downwards from the top of that
-	 * window, so the first queue created lands on the unusable page and
-	 * its event queue stalls permanently. PCI devices are shielded from
-	 * this by the low-4GB first attempt in iommu_dma_alloc_iova(), but
-	 * that attempt is gated on dev_is_pci() and CDX devices do not
-	 * qualify.
-	 */
-	err =3D dma_set_mask_and_coherent(gc->dev, DMA_BIT_MASK(32));
-	if (err) {
-		dev_err(&cdx_dev->dev, "Failed to set 32-bit DMA mask\n");
-		return err;
-	}
-
-	/* The PCI path also calls dma_set_max_seg_size(), but that is
-	 * deliberately omitted here: the CDX core does not attach a
-	 * dma_parms to the device, so the helper would only WARN, and MANA
-	 * never builds scatter-gather lists, so the limit is never read.
-	 */
-
 	err =3D cdx_enable_msi(cdx_dev);
 	if (err) {
 		dev_err(&cdx_dev->dev, "Failed to enable MSI\n");
@@ -241,6 +216,34 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_de=
v)
 	gc->bar0_va =3D bar0_va;
 	gc->dev =3D &cdx_dev->dev;
 	gc->bus_ops =3D &mana_cdx_bus_ops;
+	/* The CDX bus does not provide DMA parameters */
+	gc->dev->dma_parms =3D kzalloc_obj(*gc->dev->dma_parms);
+	if (!gc->dev->dma_parms) {
+		err =3D -ENOMEM;
+		goto unmap_bar;
+	}
+
+	/* Constrain the device to 32-bit DMA addresses, for both the MSI
+	 * doorbells and the data path buffers, and never widen it afterwards.
+	 *
+	 * The MSI doorbell address has to land within the low 4GB. The data
+	 * path carries a second constraint: the device does not perform
+	 * writes to the final page of the 48-bit IOVA window, and
+	 * iommu_dma_alloc_iova() allocates downwards from the top of that
+	 * window, so the first queue created lands on the unusable page and
+	 * its event queue stalls permanently. PCI devices are shielded from
+	 * this by the low-4GB first attempt in iommu_dma_alloc_iova(), but
+	 * that attempt is gated on dev_is_pci() and CDX devices do not
+	 * qualify.
+	 */
+	err =3D dma_set_mask_and_coherent(gc->dev, DMA_BIT_MASK(32));
+	if (err) {
+		dev_err(gc->dev, "Failed to set 32-bit DMA mask\n");
+		goto free_dma_parms;
+	}
+
+	dma_set_max_seg_size(gc->dev, UINT_MAX);
+	dma_set_seg_boundary(gc->dev, DMA_BIT_MASK(32));
=20
 	/* gc->is_pf is intentionally left clear: this device uses the VF
 	 * register layout, and the vPort and MAC filter registration that
@@ -249,7 +252,7 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_dev=
)
=20
 	err =3D mana_gd_setup(gc);
 	if (err)
-		goto unmap_bar;
+		goto free_dma_parms;
=20
 	err =3D mana_probe(&gc->mana, false);
 	if (err)
@@ -275,6 +278,8 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_dev=
)
 	mana_remove(&gc->mana, false);
 cleanup_gd:
 	mana_gd_cleanup(gc);
+free_dma_parms:
+	kfree(gc->dev->dma_parms);
 unmap_bar:
 	iounmap(bar0_va);
 free_gc:
@@ -295,6 +300,7 @@ static int mana_cdx_gd_remove(struct cdx_device *cdx_de=
v)
 	mana_gd_cleanup(gc);
 	cdx_clear_master(cdx_dev);
=20
+	kfree(gc->dev->dma_parms);
 	iounmap(gc->bar0_va);
=20
 	dev_set_drvdata(&cdx_dev->dev, NULL);

base-commit: 6e7e8305f4d2abbb7e6207d1590645c0b0d915f4
