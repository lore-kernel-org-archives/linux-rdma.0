Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965993;
	b=PqdEHwsvVCDpiT4Rrc6U7MqULKOERHswoTiJ3V4/VGwFoh6FvciT4On74OXZU7DdYlXX
	 4NFkDRLHAQbr8G0aZQUa7NpeUhhZAa+4M5wBfmts9WhfVQwbMqHEzZZUx0ceOOtSpQSRv
	 afaQWRvJ2BRboNC0FHgzGvVV4TOBMK+RyF9Ba+n4Eb30NAbnmal3fn0VmU7Jsgh9ranFK
	 XJ/csPObsOxCVr1YnkxTgnE0c7aDU5+HWSFZtBPTVwJjllpnEu2GoVqogtKzc9krGzpnm
	 PcEWNPUfqz+er+SusuvTCWOSs2slFR4hs3FUxHXj/1bFDJ0pGQJgNWNvzo0DZkA+ziw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965993;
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
	bh=NaMzrbmo6bDlEm8NgWS3L5g6rbbU4+K5LqwsHNTzdcA=;
	b=1mnlShnkf3CI9A6zLmjEhtJtcRfi0FoJSCZIbAW/Zqk3WWza8y1xb02a73b2i/FH/xq4
	 PzXBEkoUn4nBFCzJWHYKRmSCyC3IncEOMZr7fergNw/DEP3paMjTw4YHjX9KqxOe+8ZM8
	 kJjKInjeGPfIPW1uO+xLMS1h4tbgexYF+rJ1sZfdKSq3xEJ29XvcUuq0/LCLylIN7nPBv
	 4TS4tOL1UtC1PK3JaJHxnc2uXAegNmF53jjFlWqHLT82j8s9j3/DQu1Dipgi2ZKtCRT97
	 9M+RV9m7MlDHwTxBaiWIGnKXLlozD7YnDTA+pVcr3xoKFGMaRecaP55cr8n9CzpLb7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XuwJ7JCu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.122
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020122.outbound.protection.outlook.com [52.101.46.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BA1606A31A;
	Fri, 11 Dec 2026 05:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=XuwJ7JCu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dqSIJ9Gnc1p4G7ayh9mNtSBJVyx80evuiXV37bNa9hsNpSm+KblCfuxpCZSBupmShSa+a8Ab6u7kUhEaK6s5o6Rhid+gpTMWgIPN3SPfRVeIAASxgBwUdMKOmAL24uG8SjTIYBzuO0kFq1ZNMrMnnUMwWg0fNbUeEGlAe/8WmTRGydJ7PzvFydhRo6B/mmxsqlksGoxfuctN4I19inQACq39yZPIrD6y8WvcNHmIHhVvdhaFukNLVGWkbgBtptCHtT7G87UI32oLHYQaTvAfOds44WgrdgW42fU13C7/1Iau+DZkTqzts6PjEVeM4C4zY/XOgDrwXehJ8k3e4gPrqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NaMzrbmo6bDlEm8NgWS3L5g6rbbU4+K5LqwsHNTzdcA=;
 b=Tkq9w3oSTe+hupFh2f9dUOKFVo5uAskbTQddMKah2/rrYQZnxsOe8KQf0mGZ94sN4P1ht3APGEb8By0iFPNuv9XlShJY18g3oR42yfWtv0NdDkwEUXIsgGjspWyNbBQ8UA7JCyNP+Yv+7+PJDMGEJSmsdP8AHFiLAHIbHATb/SH5/jecWysCxtjMeIQfoLAjFDBRXygKH1IKc2Zude0rylOwdld+tmEK8Nj0OhbzQAAIXSiyep3EdTS0ueZc0AUm27deHzy+8bGRJVukLKzU2t01hXEzjvlAJcAVT2a5s/oyzkcc1RDSaZvER7SP2oKUWu0nJg1C+bJ8hihdkPJiWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NaMzrbmo6bDlEm8NgWS3L5g6rbbU4+K5LqwsHNTzdcA=;
 b=XuwJ7JCu8nJQA9Lf7EdyYgQ8TGkc/RrPGkhBsWAhdtY7ySSDD+RYqVXrG+Awsv+G01wq+FIaNDMaL22ngOBZz8+jStPpGJC0JAzRD0T02cu3Wa4OcyPAY1/cg2aQt53BZHoYXefipNNTfhphXYOZsIIAkNukw8+TwBmNb0f7YJo=
Received: from DS4PR21MB5909.namprd21.prod.outlook.com (2603:10b6:8:2ee::12)
 by DS4PR21MB6503.namprd21.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 05:13:10 +0000
Received: from DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad]) by DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 05:13:10 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: Leon Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
CC: Konstantin Taranov <kotaranov@microsoft.com>, Wei Hu <weh@microsoft.com>,
	Snehal Sanghvi <snsanghvi@microsoft.com>, Haiyang Zhang
	<haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
	<DECUI@microsoft.com>, Manish Awasthi <mawasthi@linux.microsoft.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH rdma-next v5] RDMA/mana_ib: Enable RDMA devices on the CDX bus
Thread-Topic: [PATCH rdma-next v5] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Thread-Index: AQHdiDnkPX/CX5zG90+CPNqWf7FgAA==
Date: Fri, 11 Dec 2026 05:13:09 +0000
Message-ID:
 <DS4PR21MB5909E155F5458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB5909:EE_|DS4PR21MB6503:EE_
x-ms-publictraffictype: Email
client-request-id: dd8c4615-ca17-458c-ac6d-54e46e9db5d7
request-id: 7d146f25-0bc0-4295-40f5-08df574572c5
x-ms-office365-filtering-correlation-id: 7d146f25-0bc0-4295-40f5-08df574572c5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|38070700021|11063799006|6133799003|18002099003|3023799007|261022105027099003|10067099003|7146999003|56012099006|261026121527099003|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261009223027099003|261026140227099003;
x-microsoft-antispam-message-info:
 yyHX0bLR8uIcOE5MyOFDqKtpT+hM9YglSpT8Am5265rJqtV8OAejZcV38xdB+j+Aqx1DWebXIiVwCFoCLB9zDukiss/qDb0K5lImhtbiY0TIO+QEkDmJsfzZ5Rx0mkRIfkyUmI9Q8ufJBj1dxccGaBdZCR43UjYGRDK2eqt44t0wh46uljf6OBOyjQgasuA9tyTRRgwZHHgKZgdnvNrfXC/86ol8hlSyX0+LH+Rp/1855tUYgeV5YPtso3ZODJ573i9NCtG3//o4+BqdrmwAgeOf6G6c5eBhuWAAt8DvCxa5/mCSLNYAoy3j4qNL10PrwVIxRtJI4MHME1xMFgOvZV/wvIqjBg4Lem473vGFwp10OeJzdCyTgGdL71c+84f0fgCLWZqGTBWdl2dxKbn1Q++t+EIqwUGLLKcTLpxNSD/u3Y/Z/W26SAzmK8gxenisLIO9kdXNPZi+hseH1XEqSqLDbWWCEUeIRc0nvwV1S63GApPTrUPmmVRVtTTE0SBwZB11WnhhKRSxCGKWMeA9Yww1oGs9MUPqqh/gqyoZvbPJgWgUSVFVOTXM2cDzX3kDAhn14lljnKZLL5/IolMLcsyLKoWXq2z4IQNlCF7Ks/rscpweCJg8m/IOYaiB647yiujtVRMiBrr2BmvhbCz60Sz61YzYgsXyE84mGIwNVYo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(38070700021)(11063799006)(6133799003)(18002099003)(3023799007)(261022105027099003)(10067099003)(7146999003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?DYjHhKb+JvP3C9T9D0BqOW16a87rowhDxAOhep+AVB+Kg2DgAxXc0IVugNyV?=
 =?us-ascii?Q?ErUTC3uX1lRrKX4lf/Zv61eeAbIYEvc6UEipVXJMKdwJunPGpQxkVikLcA3E?=
 =?us-ascii?Q?lt8etu8jLARS2QYbMvTTjkZ28IdFMYijyQqtB4hZyEOJQPFrEkGbuL40Meas?=
 =?us-ascii?Q?t0j5Dtn8hFKrBtlSHJ7KM3Kce4dnksjgkzcoc514X0qfHd00OaLRrCCfVS8K?=
 =?us-ascii?Q?M8+mR2OKbErd2hPMq0eyL4KtnXejo7nDAqKTDIV6TtLIG7F7l2hw2UWNfLQA?=
 =?us-ascii?Q?5voXnAXEfBOj6zcTBw8u0PnNoQuxcapxTrzWGw27GuImBNvTWX+gc8Myp4jK?=
 =?us-ascii?Q?3O8hs4Ub6Ltg155AXSaBbdSaoKaPXTAZZdfiTX6re3hTGsHKlL4lcXf5YDyG?=
 =?us-ascii?Q?ABQ2zZoSJLeMm5sSi9tMt7e2uClmUGayoPpG8xcEesHgKZdt9Zg0/shHmTBD?=
 =?us-ascii?Q?TBAj0qnmEUzB1NjVRGXb3vTQoeiTqYRAwf3pjDcc1vuGona2KYL3KRT7pbpP?=
 =?us-ascii?Q?hUbB+fz73+63nGsl138+9ESlyMf283Pry3QlMlYk1vFIT+yo91yVwxae6VcD?=
 =?us-ascii?Q?8K1wCDd8D+mFN3Qu314Y69i1UCIhPyq6K96T0KNyf8ecO5QKfREEDjYA1RIk?=
 =?us-ascii?Q?TNdaAHuIGg6/f17zKB3cg/paqzisNv3piN02IKX94hwl4u6WwAlPKUgdYOtD?=
 =?us-ascii?Q?fCmEtz9rUD+ZerNlEQFXmm7ofO/0DNEKsp1TfQ7IQOBXtXhoMoHdFPt0CB/f?=
 =?us-ascii?Q?TV+5pS/9mMgS07W6yiNJoyDpBDaGbFgsUlRvlv40nVAWK/Q22axRu61el1Mq?=
 =?us-ascii?Q?bHDyd/KGORDpvdfEQCU2wcWGRO6ooOt/Nv5RRlKn27hL7BzELWNZRkZS5eeA?=
 =?us-ascii?Q?+Abd5i+9ftykoJN1orR9KmA4hRYoSEZ2FJQQF/o8SBpcvBgdf1pCod/7CD2V?=
 =?us-ascii?Q?QK849KYoy0x4fCa2ovg6kjSh3oGbrWby7Uj2G4Qb+EhMC4jaJKiE3WU3ytzK?=
 =?us-ascii?Q?OuoR5aM208uoRgkFB8fUSYRuuIoM/OzGiE4AUYVOX6qYV8v0GNY5vbJvO9oy?=
 =?us-ascii?Q?xEuZtHzl6yup8rCBNUhBS/w/tEhy+1sAwvxigk7Dgu2zMDaUHgwIl3ZiMHfO?=
 =?us-ascii?Q?7dt0XXUlEKQiakemQxeQ/RjLf3wwATktPjOlio08VjhatMjAKZ/wruO/uRe0?=
 =?us-ascii?Q?/SuhGP6FpvqIj/GkJTbZk7NNBUy3v/WHLIFCq84DzRlFEEnTYqfxOAKtipjS?=
 =?us-ascii?Q?+wbhJ07CDdWrp0mGcSpoShyAkQQW6SaTRUVnud9fmCYiuNyTwksCSCZsr+7F?=
 =?us-ascii?Q?4pk6q5B9UaFMkIfUkJWKu+cck5wihuTnk5MoBVtu2IIQ2Lq0f/pJnfGAatU7?=
 =?us-ascii?Q?x+YCFyqxJZaf+eQ4PaV6DcRgiaZiLgD7i+KDdBAFRLuUiVud1XV+oug3C00g?=
 =?us-ascii?Q?/E4QQMEE0if09p1pgrV8/MmpeRNSR1d73cW1e3ExkWCEO2dRr6kWeuyn0utK?=
 =?us-ascii?Q?WMllzo+m0kJ/NP+y8s4PwdafAl3AnXEx9DfEaVJkFL2W9iKByV5HwZHCYIUh?=
 =?us-ascii?Q?8xRE2Pmy5wddQdCWM+270B9lPAH86mnmSlYWJxPoqpHH2JSp7lVQf0AvPXlu?=
 =?us-ascii?Q?tMs6J785pehERUkVL00YQAfsRATUZyjpOxalUlVH+gbpfZpZhnWQc0YVbYW1?=
 =?us-ascii?Q?d3v02Q=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d146f25-0bc0-4295-40f5-08df574572c5
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 05:13:09.9092
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h5Np21tPwt6S9Zqofop+YbSbez7V9SJOhZr6dU5uQpNQQ6CaLZLwCyC7BeyDmz2j75KEF2StImbO2djuHoTHdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR21MB6503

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

Set the 32-bit DMA mask and the DMA segment limits in CDX probe, as the
PCI driver does, instead of in HWC IRQ setup. With DMA parameters now
provided by the CDX core, this also keeps user memory registration from
falling back to 64 KiB DMA segments.

Co-developed-by: Konstantin Taranov <kotaranov@microsoft.com>
Signed-off-by: Konstantin Taranov <kotaranov@microsoft.com>
Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>
---
This depends on "cdx: Provide DMA parameters for CDX devices":
https://lore.kernel.org/r/DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5=
909.namprd21.prod.outlook.com
Without it, dma_set_max_seg_size() and dma_set_seg_boundary() WARN on
CDX devices.

Changes in v5:
- Drop the DMA parameter allocation from the driver; the CDX core now
  provides them (Jason).
- Rebase onto the current rdma-next for-next branch.
- Link to v4: https://lore.kernel.org/r/DS4PR21MB5909177EA9D30209A0043DA3BE=
562@DS4PR21MB5909.namprd21.prod.outlook.com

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
 drivers/infiniband/hw/mana/main.c             |  9 ++--
 .../net/ethernet/microsoft/mana/gdma_cdx.c    | 47 +++++++++----------
 4 files changed, 31 insertions(+), 29 deletions(-)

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
index 0d01e3d2f0d9..73fe97d06b7b 100644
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
@@ -242,6 +217,28 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_de=
v)
 	gc->dev =3D &cdx_dev->dev;
 	gc->bus_ops =3D &mana_cdx_bus_ops;
=20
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
+		goto unmap_bar;
+	}
+
+	dma_set_max_seg_size(gc->dev, UINT_MAX);
+	dma_set_seg_boundary(gc->dev, DMA_BIT_MASK(32));
+
 	/* gc->is_pf is intentionally left clear: this device uses the VF
 	 * register layout, and the vPort and MAC filter registration that
 	 * is_pf selects is not required on this bus.

base-commit: 2813277c2da4f8fd3d25520aa4d6191512b21f72
