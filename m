Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024340;
	b=3+SbaRDgYqURqlTwMX8naWNrNV7EN2aj9lFY3lXlIhaiCUgOvSKsl0+Vs0ezAXWrmbnW
	 LZYPIdfprpgVcK2AnAbdASPPOsHqlBEL/v/Mtoqc1qAudjbGcrpeNh4Kb+pTv0KN0THgB
	 JZtfZFKsqq59oYHsYQ3bgQ4dUx4p2kvvdodFzoiByY0kvwgJaQ9Ob/6MFoMDwNNjVL4Uh
	 SUnSggGR0ycVL/UNnQ59j/UgjeqjUsimkKMVQZWKiY6UqkzmHXpgonjhyV9eyGo5cY56i
	 4qgy+t0njW++4kRcmSHKYLkpS6dQ5OS3deEYV/IL35t6ZHcEMls4czl//0EkvGwTBVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024340;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=OB74tT8nt4VKPz4FpPlgLWB6WfdNlZzIw5+nfxR7IRU=;
	b=eKpmxeSab/4cKm26qAwOzq8FBuLQQbRWF4u8RaiL9+m2t0crliYJEmvuirsiWoVlfehA
	 ltMhopvY0BrSKZcDygrkymazqr1ImnENG6SwSZbl2JBnch7AKtrKAvZpJ+LcIUl1dwj39
	 OD2QQrinPoGyGNjRnW5wcFcf/eFL9JqcltfKqPQihCYCB6MYMvROOHn+0Q7udXblazR6D
	 1kXEE/N3MRM+/+zjE0SxLIVkD0PHjhtJlzCVRccaWZ2nll+9BM4D4oXNhS/Lln9vXTzi2
	 /ByY92/l6yNxcrcfGcbheU6zlC23E4kDM57NwAWh5NkMfs2XbDhE19aI//az9mqcLfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=gyDb5Jyg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.81
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11020081.outbound.protection.outlook.com [52.101.85.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A71F606A31A;
	Fri, 11 Dec 2026 21:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A71F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=gyDb5Jyg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GmCkXot/rOmJXfL5IrbkhAJQY9we3mJHs81or7XXaVgaeJClzTGMww9kI3BBuN15/JferKh2JfV/oMMIf4Ing7E0+A67aYMDye9gM3uq+Dtpbz0O8MSaAwNDbQm0GvuEAkSaQTWh6b/qw3/zgHswDoex0pI8VDI6Nhh8fwdsr8wJzemhn637z9xO9v+3UuCgJNLfpmrofDn0OC37O7Pwd1/SQpGhAKSsJGLfdrI7QD+Medf127+zZhgQFgcWtdQZTquJXOz68IfD+VEz9c3pVTbWx52gqMqKCdiBMuHDYK5DzlDEWcVlQjKW076rL8QaCt9UaHtoqHCQQ8FxZpVAFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OB74tT8nt4VKPz4FpPlgLWB6WfdNlZzIw5+nfxR7IRU=;
 b=QYjWrOukNl0Q8WO1nGm0D+qGMOFUQYn9dOpLRxHVA+FOqRE57PAW3c3zV7wPr1RZtUv1PSHj51Osg51fAssqLmx4DiNlZqxXt+XLgBDpkZBvh0MOIKRIa6rq3uWu3jjX+HL5mSY5Y0cbvimVFIQvxn4/APfBcw0eh7KPudlkbke5HlCdx/vZ4ptyAOyR7jkrpkm1U4nl4JZQT0dCsXjSq3ZbHND1s2zd74Mu457/OlRuW4Wcf+1OM8BKX7sZFJFIn2GYObDXh+9Li2+e/bhkZIQA8FajYmbRuoNNmJmJdAzUViTf+ZDLEkNbOacNVf9e//jiyuOwVCP5vYC2me7fqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OB74tT8nt4VKPz4FpPlgLWB6WfdNlZzIw5+nfxR7IRU=;
 b=gyDb5JyglgSpe2j77M4+NTngoine5p5lXtFKCT2L2B2MJ2fTracMX6e5KDIv5g46J2983p14WeSMkyduYGbZjj6aXz9YfHcaD4gwjsD9N91F7Tf5uoRCB/DBT8spCxkXa+lydKs50Ugrn0KeLNN8Cg18/Dn5g9U6SyzTm5ooFpo=
Received: from DS4PR21MB6867.namprd21.prod.outlook.com (2603:10b6:8:2e5::19)
 by DS4PR21MB5464.namprd21.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 21:25:36 +0000
Received: from DS4PR21MB6867.namprd21.prod.outlook.com
 ([fe80::ca4d:7155:e45a:3250]) by DS4PR21MB6867.namprd21.prod.outlook.com
 ([fe80::ca4d:7155:e45a:3250%6]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 21:25:36 +0000
From: Haiyang Zhang <haiyangz@microsoft.com>
To: Sahil Chandna <sahilchandna@linux.microsoft.com>, "wei.liu@kernel.org"
	<wei.liu@kernel.org>, Dexuan Cui <DECUI@microsoft.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	Konstantin Taranov <kotaranov@microsoft.com>, "horms@kernel.org"
	<horms@kernel.org>, "ernis@linux.microsoft.com" <ernis@linux.microsoft.com>,
	"gargaditya@linux.microsoft.com" <gargaditya@linux.microsoft.com>,
	"mawasthi@linux.microsoft.com" <mawasthi@linux.microsoft.com>,
	"leitao@debian.org" <leitao@debian.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>
Subject: RE: [PATCH net-next v3] net: mana: Add CQE polling as first level TX
 timeout recovery
Thread-Topic: [PATCH net-next v3] net: mana: Add CQE polling as first level TX
 timeout recovery
Thread-Index: AQHdh6yNy76jDXRWtk6bW4b2i8GVm7dYXLcg
Date: Fri, 11 Dec 2026 21:25:36 +0000
Message-ID:
 <DS4PR21MB686704B689DCC066F0CABE36CA532@DS4PR21MB6867.namprd21.prod.outlook.com>
References: <20261209071129.681698-1-sahilchandna@linux.microsoft.com>
In-Reply-To: <20261209071129.681698-1-sahilchandna@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=5258cf76-64d6-4e5c-a62f-ff0860655179;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-11T21:24:40Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB6867:EE_|DS4PR21MB5464:EE_
x-ms-publictraffictype: Email
client-request-id: b1d6fe5b-7376-4f8a-84fe-d00bcb65f85a
request-id: 92d268c9-1bc4-4861-fd9d-08df57cd4bea
x-ms-office365-filtering-correlation-id: 92d268c9-1bc4-4861-fd9d-08df57cd4bea
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|56012099006|6133799003|921020|18002099003|7053199004|22082099003|261021121427099003|10067099003|7146999003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info:
 6AZI9WwYbGhgw2O9KpjjqgV6EC7+5i4u1ztjn4U9lZlkne0vrOp8Za9t/2CMaIvaufpllEKjN8iu+7Exo85ReHG1TBBTDIRTVUMk01sfedKx2cd87q9lrP7M5YB+uQGmGV2QmXHhLUozKz1xXmBUybVJUnxffbjfK938JY99gWBJWTtxUyP9/6x9NJcrGhWBSvU0dfCZ3Q5R0EbXmfznjX+TD9BZqz8wGmJvrxSqi4NywoU7UHKxWBAogoFzMgyb35OC4RnysZDeNEu8vYAWBMXxaVse4GCo8axYkaN4Ru24i3Jj4eRIvNsR3cgEYOREJxodYXOJ3mQzKeoXc3MIZ2EJ4E+dR6ABTowsVLVMIXpcXMSf+tYlUILuFmRiXsEK23eAxHGuoh937N8McNtNpPNO/8tOrJxD/BOzH12o4q9ATnw23Yzef/V2xo3Iv9Xy5zhBcUPQJRV54ui+pdYzyzIGzce+DnAEgwQIKPjmVmDIzk4AWIplCtpic4vabLD6YGkJDc6FKTHF5A3yWxwmSBg7XscncVjUuEISq1FtlMfCH5HzFr1+qj3N5A8ArSf5t35mrGETW9H1ikj4LBfqahuTXEokq48DEECnFR9FpUjsro4TypqiK38gxKpcLLLk1/Lllo/IxykVkOd8basJqCJ/4QFIiDbwdDbLRsmjyuEwhVm40oUEGVyY9GZK0l36HS3Q6/eHKADkLp7X2EYybH0bONUMvwimDOlUVUUJ74v9LYquGkepr6D70zF43YHg
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(6133799003)(921020)(18002099003)(7053199004)(22082099003)(261021121427099003)(10067099003)(7146999003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?htYBnv6bOMZrjUGmA6PFMbZdEf3fwvnG2BxnCtB61ZZTvohM6ekphvwfmHWG?=
 =?us-ascii?Q?7dbfLWMR2PpG+eeyeyzPirZNRV1QDBKFibBisz5uVpgUB0DTfw3mswpakf+j?=
 =?us-ascii?Q?VBk6We+JR0kcpdgPRcplQQwL5EDz1OuiKUhB71pMk8Fw9A/8DF7EYNgGBjiB?=
 =?us-ascii?Q?CYgPODVuq3v3ihonYjf7BdLeErqLRTIgioNuQ8jKJyUoYqeOSKtBhlly9nvb?=
 =?us-ascii?Q?mZSvxzpfQgh6XPHozNmrErhdUbz/Hd1L3w4Si9+D4HgKq1yyUeeYsRv+bfw9?=
 =?us-ascii?Q?tPFQ9j7d+234KEXiKDvm2Oiw31vb2b5ZvbLK8uNaIXiA2lnk6yJ6z+Ebusy6?=
 =?us-ascii?Q?3vyziDvtqFs81yuwakwbMClLTg4PnEyNhIsCpTCeOkLA2Nw3xgRZjCLH7l14?=
 =?us-ascii?Q?fBisnjGUY5xCAHkigYYw87ej4aguGNg8C59kB4BC/x3runsQ51wx6+aItDJD?=
 =?us-ascii?Q?ku7aX7QsxgGcwRa9NpSJF9j7doWTngkeYzUFzh7sA2ixxo0sNbqEbhEhptQC?=
 =?us-ascii?Q?yRRriYMajlO2CO5GuNW3o+hFk4q+m1HTiX1IcmwoVBibdHY0AK5S8qmTJOxV?=
 =?us-ascii?Q?Tv7r0OIb28N0HLj1snojRPo4gRG1bbY9spDADpw1/e3Dnb6+roRQ+RtW3fmS?=
 =?us-ascii?Q?8POr1EL1B44ZTJWSzOpR5JRUML9rMiMSL51gSrle5xHbof9/mBdBupuFmd3/?=
 =?us-ascii?Q?L/LdrAznzPZpCa/6kGq/Hc0qcQdmsySn0oK4yQxtJbGHjtvCLYdePtMpIvZ3?=
 =?us-ascii?Q?C9pCc5eRbxXAk4aTA4TaTEdYdMlpknAsoU0NISLDAtQOYwlrketHF7f2TzSh?=
 =?us-ascii?Q?cS0dpPA9swrpfuVsdyOlt5gddDnvazX73I2QLFtT8jR+DlDmHoexIvXblZu3?=
 =?us-ascii?Q?UvbVor1rcraXv2KSojLPMrplRekuNSVtuDSjqdFd5U78/E1YuHIhAUiKQrrv?=
 =?us-ascii?Q?wC0f98aaz54OxtMOJT25TFyfxyffb4nNk0M6fhjqlugcmwQdMuVJbINxqC5e?=
 =?us-ascii?Q?4jmHHc741xRxHnoX79f6HriEw7zMaP88hXhuv1lnpA71M81ijgSEnwhY4fsd?=
 =?us-ascii?Q?4um8BnH36KC/2/gPRY5z2Z2SH2U2Epg0GTF7qpj9vri7sBBrLk+kIrYXd8za?=
 =?us-ascii?Q?L8uovf2bTdOT7uFaXb7PrR2vR0XQVB0kjOUTgUFbIsMHax0MIDGvZ7E8ZPAn?=
 =?us-ascii?Q?vjd2gXMpTQlik2lCu2gWnIIvOGJWtfkHjNCoAudeFLA3gsD4OYZDSfJqkuh1?=
 =?us-ascii?Q?3pUfb+kUw9M5jdi5/+12uZg6GE7P/Y001WkwH6qSfnT1eJiNCAFc6DXonXJ8?=
 =?us-ascii?Q?hJaoBqLPw/v2HbdKepgBIE559DHMBYozQyRPtsgfg5WV0ABo1E68ehFleSJq?=
 =?us-ascii?Q?g7PuvBlzMWOhhCvRnZbWvJkW2nEz6PfqMMgTwQmHhRTS0CxoUhUUTxVULoNz?=
 =?us-ascii?Q?/wigxdXgc51TdN2aD7QkvqEVdkVF/YxSKk22lDEssSU2tO7FHJYFPRLksDua?=
 =?us-ascii?Q?7RlWFhpM4g5V5MUl1WrW+p7byjypoqviRlphjnfb1L9MpCI8OXwRpYqXWwC9?=
 =?us-ascii?Q?HEr/lqC3aLZLcwy9cdTWmf/cFdzL3wRDZWsLKjYR5RW97y8h/hP0lpY8csKu?=
 =?us-ascii?Q?oDZ7VWI711IqyvF1u/p6d8Ga5I2KU4LJiz2rVSoTiNEB0k+S0Bx8xcZ38ySi?=
 =?us-ascii?Q?QujL3lFgRAyxWdy1ceQorbSgaXbHvP1N7bBnHJmkHnhgJ7FQ4uwgGhg9aKUj?=
 =?us-ascii?Q?eETJS1M2Gg=3D=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: DS4PR21MB6867.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92d268c9-1bc4-4861-fd9d-08df57cd4bea
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 21:25:36.3142
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: arS0kJ1eea6EFFZS/ynrOU+57aZFErAOWPnlSihFy1KkT6YrFcVUoIF8COMrAtuqlsS9CaJYB/JKvMi6OwdPzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR21MB5464



> -----Original Message-----
> From: Sahil Chandna <sahilchandna@linux.microsoft.com>
> Sent: Wednesday, December 9, 2026 2:11 AM
> To: Haiyang Zhang <haiyangz@microsoft.com>; wei.liu@kernel.org; Dexuan
> Cui <DECUI@microsoft.com>; andrew+netdev@lunn.ch; davem@davemloft.net;
> edumazet@kernel.org; kuba@kernel.org; pabeni@redhat.com; Konstantin
> Taranov <kotaranov@microsoft.com>; horms@kernel.org;
> ernis@linux.microsoft.com; gargaditya@linux.microsoft.com;
> mawasthi@linux.microsoft.com; leitao@debian.org; linux-
> hyperv@vger.kernel.org; netdev@vger.kernel.org; linux-
> kernel@vger.kernel.org; linux-rdma@vger.kernel.org
> Subject: [PATCH net-next v3] net: mana: Add CQE polling as first level TX
> timeout recovery
>=20
> The current mana_tx_timeout() handler unconditionally schedules a full
> port queue reset (detach/attach) whenever the TX watchdog fires. This is
> unnecessary for transient stall scenarios which can occur when the TX
> completions are already in the TX CQ and only the notification for that
> CQ did not reach the driver, for example because the CQ was not
> re-armed.
>=20
> Implement a graduated recovery approach: on a queue's first TX timeout
> (or when its previous timeout was more than 2 * watchdog_timeo ago, 30
> seconds for MANA), schedule NAPI on the stalled queue's TX CQ. This
> triggers mana_poll_tx_cq() through the normal NAPI path, processing any
> pending completions and recovering the queue without a queue reset.
> However, the polling drains TX CQ once but does not recover lost MSI-X
> on parent EQ.
>=20
> If any subsequent TX timeout fires on the queue within 2 * watchdog_timeo
> of the previous one, or in case multiple queues are stalled, or without
> any
> new TX CQ interrupt since the last timeout, escalate to existing port-
> level
> detach/attach reset, as the CQE poll did not recover the queue.
>=20
> Add a tx_timeout_cqe_poll ethtool counter for the number of CQ polls.
>=20
> Co-developed-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
> Signed-off-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
> Signed-off-by: Sahil Chandna <sahilchandna@linux.microsoft.com>

Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>

