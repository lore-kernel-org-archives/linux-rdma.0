Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797886074;
	b=lo5V5DmKbJ16YiRlYjcTjjTFsu4MML2cRJpzV1/dqnRBVxYwBsfIYJDJTiwtxPKKpUPh
	 Wkm07VakTMESJiT9MvIOs+gz5edGcG/I0ZPjI5RcwhPpm1Ui2ZtA9a+wPfipf3rOfkPxL
	 iS6tY97yIeFUwrO0jLVUiePYjBlhrGINox/ixILzb+J+koBvvxuSvdItK62qFKRMq/PJe
	 p2xZc+hT+aSb19rHxFtG6XvRMQffKl3y6wZdWc/LSlwYurKohu58KifIiovAWSDG0wp0l
	 JkHNKMtALPAnQSpYS9h241a6z48ULnRO925Q4HHpS2lTx9Fq2yEkYKrYfkrQI6665aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886074;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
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
	bh=ChvG16om50VZW5VajmcG6fxdPpqMNYsgoMycu07EhYQ=;
	b=pUcfH9PL3NLg0M4+N9+8TQf7s7wJYCc7tEVLfiKaBb+dhCwHdzFqFun4ghr7p1q1tWVN
	 gbr0jetdC/S5nlw30sWuU0MEJRpQor31KwOSzOR0rH+JNo5pwxdVxNVR7Eh7iKBCFLbgl
	 96mx+yHG1RmT2DhS+dmeathloareB0yNtLuiWle05tBkPmrPHFhmTHNYnDTuR9HPDyyb2
	 wHqclMVrZpBh6P4GdDTRQo+rpCy1ZMHRJEdl3djOVmV7kg9oDPnLuaIsi1qbXaVN1d7AY
	 rWfV9WLrt2UXVZ7B87Sn0/euxol1aQ9CbiaYPAFdBloBjHU6aVH/V6CmjjVQXGTbYYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=gLnJyO9I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.72
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11023072.outbound.protection.outlook.com [40.93.196.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9168F606A31A;
	Mon, 21 Dec 2026 20:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9168F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=gLnJyO9I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o+z+CbRKDsYLD/sPvjCBMAa5d94oXo7yX0T0OG2RN0j4lG0Y0rMSIwAi0tVqby4mify+8BNqIyTi322ICL93zi044t4VnXYDrWMrA9/B4iWyAmJOcJDyiM0WjvbE2Ovv6rpIDAH25lVKjohKKb9x+aS3zNahbM1FU8Zp7oeOMYWYkPmusaCbOYncbO7Nfb6jEQ9Ihkr49JOosxhwauYjOpOCOwJqLDy0nNAEeKrx8ZcS3CZ52+qy/GpreWlFYygYeNZRYIWbnmdmjB6EDaostQztJ2hmBh3GkHJ7yRXVS/e62pt9mVz/il8aVGMmHVlj53VR8z1dnwtzuIdcyBRQLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ChvG16om50VZW5VajmcG6fxdPpqMNYsgoMycu07EhYQ=;
 b=QIv7GYc1E4VFvDbO3gCZSCndrTQtvoAztfyvCO+pdsDwvrOMBtJBY5DkXIOI7+opjF7dJYrgL40kGxBWw3S8fWUolFGEW9SGpsuNl8/azVnpMMLFgNInp1ta2V0ax4cTDKYzAwg6mojIa2Oggz9NORnUE2g1iWoDGWw4noHS3+FaFtZe3p3QehtluvNbc7ikr1cEAWj/KTlqBPyVVpxHETD8x6dhNopUVaCkmAJSrB1HnR5b9Gpz1FmlcRiWWkwOH8aAGct8sUIS2uTYd/L4l+1ggER62czeHIZytDiURfLV1U7IZ8HtRUehjbX2nqdI8SAzw0iYvaAcjU1ho38Hiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ChvG16om50VZW5VajmcG6fxdPpqMNYsgoMycu07EhYQ=;
 b=gLnJyO9IhVU4Hs6xzPdzlBuReeDRvym367w7FoIPiDF84Jy1OOBJ8OlfgWvW9/qDD2jgt6Lf0mN9pRXS5svPEmgwXqVU/zqw50ooufClXYkqE+UjCz1Gn6ZjGjQZpsLLYj5BEjlH3ytbh38BvYR8J6tW5+OdRBcwy7psK2FgoPg=
Received: from DS4PR21MB6867.namprd21.prod.outlook.com (2603:10b6:8:2e5::19)
 by DS4PR21MB5368.namprd21.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 20:47:49 +0000
Received: from DS4PR21MB6867.namprd21.prod.outlook.com
 ([fe80::ca4d:7155:e45a:3250]) by DS4PR21MB6867.namprd21.prod.outlook.com
 ([fe80::ca4d:7155:e45a:3250%3]) with mapi id 15.21.0779.000; Mon, 21 Dec 2026
 20:47:49 +0000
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
	"kees+treewide@kernel.org" <kees+treewide@kernel.org>,
	"schakrabarti@linux.microsoft.com" <schakrabarti@linux.microsoft.com>,
	"leitao@debian.org" <leitao@debian.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v6] net: mana: Avoid waiting on dead HWC after device
 reset
Thread-Topic: [PATCH net v6] net: mana: Avoid waiting on dead HWC after device
 reset
Thread-Index: AQHdkS1zAB42FmNPNE+fV/x+3eARNrdn9c5Q
Date: Mon, 21 Dec 2026 20:47:49 +0000
Message-ID:
 <DS4PR21MB6867E8B260D2B4078D6D42B0CA59A@DS4PR21MB6867.namprd21.prod.outlook.com>
References: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
In-Reply-To: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=4dcc1a73-939d-4baf-9b32-b67c03d053d0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-21T20:44:32Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB6867:EE_|DS4PR21MB5368:EE_
x-ms-publictraffictype: Email
client-request-id: 8a8b3e9c-2d3d-491c-8d85-75f76d9227a3
request-id: 99141661-f667-4f55-ea8c-08df5fa3ad06
x-ms-office365-filtering-correlation-id: 99141661-f667-4f55-ea8c-08df5fa3ad06
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|6133799003|38070700021|22082099003|18002099003|921020|7053199004|7146999003|10067099003|3023799007|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 k3hND0frfe1pN4XFG3H0OlKkUajLHijVrcZXtittD0UMsnHRU+HXuyh9Ld5Oe3w/GY3F5ueEFuheB8RzrA77XJxYXhYMqSJq+/mZGWNWCFyXkXEhrGfJNe9cfuVw8s7nEsDO/un5WAPI2zQg7Dg8HGCC0XQOzHGR7/ZxMm8rpHaVz6kxiO/XhZKsWo2DeKUQ1k9I3+zJYAIxz63bKBS3rtuCglTkFPa3aLgV4/pOtgdYJ/RbgTEjHKgmsX3u9xBVjdRYsQoXjh1Xu1d5mPLvW3nzlrnsaywM6dw+ktt8Hn34rwlYVdzJmUUHmAPXWiKcgSzS8IRPWnZc71jYRm4yZp+21mP+AqY3ZmfmkUq8zNMj4Pd1UGT16qb+Fd+1W6OT5EC/MRNjzRgE/HEjcMNruaE0YFATAzzxoAWJUOLuLOlI2v2cmLLjYlK27nv9eoYtCVtw5VonBYbXCZpoLmjZKWYk4bSK1L/HuDEf07oIn+YXDBvNElCi7r4FtnjBD61wWVMH0LicGlsLZinajUNNpEvUJ1TsREuNTu/7ZqrYv0d2KuEkmgkLWvS5XNvqg8lqvxKTgPPVHm3ZufCgyu4t/BJ+2d41ylK1DStCMyc+zP/msAUEVXTkG2JPy0NWkjIIy+XN0H/5AngHQbTan4znPLbFAWC9CWHBBJ+dSL4WihyDwSPTfQ1LyW/cfO8nrzp/xotKQ9N0SD4CgPS8hs922+fZd+N4zddp32fQJdxIuShRq5+IL7E2tB1CXn9vu061
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(6133799003)(38070700021)(22082099003)(18002099003)(921020)(7053199004)(7146999003)(10067099003)(3023799007)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?6NOcKc+Mgx884FsxLW/fQsYzKngT7OK1NvQaWmxMve40cInaDbU1yxxIx8dW?=
 =?us-ascii?Q?2U14yDsCzrdrvz6Vah8tQqWRyuqOGMN3GaxwPc3PXYSsgYt8uq7/CYNUBZGt?=
 =?us-ascii?Q?uEME9ROVpqN0jFGmUNrJnn1Ng/6rEa4lG/YImBNCQom0jPq11rdDCOIaWWXL?=
 =?us-ascii?Q?YauKLxH12iousPUnl0BjgCf4SGUEttIvfNwhY9r86/8wATyGFPgTydwl9wY8?=
 =?us-ascii?Q?I6+4OM5Nwg107NXQE7KbXhAhzUBhrpiNG8c3TjGInAvwHoe9A09KPsjCog2p?=
 =?us-ascii?Q?20xMNvNcx86DAS/8jvrZgquUCVbMJb2UOtIK1fbOm+u4c2nF/pb7rky4fZeb?=
 =?us-ascii?Q?mfRL77rE9lmlqsXHT5eOKqRG1RXlJw4K1o7nmwhub/yxzjaCKGU4gqdwphv4?=
 =?us-ascii?Q?ljDzVDmgLCcueFqUHInZCk5/ULaKbY1sLXczBb0wRmL4SZb+t3PqZQ39v5v5?=
 =?us-ascii?Q?z+GGuBMWnPuHew3p1fRTQDDNMSJFBIArZkOOWtwvY3GIr19f0lvzeVskEl69?=
 =?us-ascii?Q?GRUbgX5Szc+FBilyRj+9WKWLsGEOZdPjqx7WjMigRPuEX7zaPJtiFg8s1IzU?=
 =?us-ascii?Q?ieoMuhL3z+rgMhjb65OaXl69US7iVp58cKrxivbqi2ViJAlld6J8uooh1kcY?=
 =?us-ascii?Q?0xWNjaHTwXWXJt0qmYqt0rLdv4cVL9+Xcfi8El+q7r4ATTU8zY6YsrTvcHHu?=
 =?us-ascii?Q?F0sRIaMvmk5Y6988iTzNQsaBuRw5r/2oU/iL2Y0QG+NnvGugv9doz9IHYcj2?=
 =?us-ascii?Q?8fWV3M2swxQK5WedAxLfVDZmL3bsdSiwH9/9PVGWquIsFRmMiDsC7ciFTBI4?=
 =?us-ascii?Q?lt3xFUfNlQcw/smg1I7SVb+Gvlh59b4PyFavnpSluVdAQJWUyjD2hdLlL+A9?=
 =?us-ascii?Q?P0ofU8fmvumI+IqkOU9qnslmU6hbKYzc+iHwOCkExwIBLcLbr5tFOhmG0BTu?=
 =?us-ascii?Q?4tltzyHevwTzoEGYHCE6ihDHHlIo2Y2G80AwRZVaMv5AVOrEgi4MKAUDlgDL?=
 =?us-ascii?Q?BrNGnBeNshGsUnAnvmL269EgTYD4ztqswb/agM0QyxigExGFq8pxfcfbmLvq?=
 =?us-ascii?Q?QeV4HGAQv96/3fRISpHkpdE/owY2PGy8OSoWT0fKoX3saAj1csmnff66K+Tb?=
 =?us-ascii?Q?lFVPzU+EYir3f4m0HSwl5t75JEuEXbMBoO+hzcPpN/FROxalvv2aqiBsp28a?=
 =?us-ascii?Q?AqXn51ANipWAZzcUrsf3+rJbsAxVhkmvpPRtww56GjeK1feJQcB+anvYzO0d?=
 =?us-ascii?Q?whxYsgAKjKSOc0sRsgu1WOUquyW/Efk26TOZ/ipU+E/B0GjrtodHzbgWImq5?=
 =?us-ascii?Q?RLEcG8nVHwXF+Rqqf0GKssdYNsvR/u44XU7xPGlAjZzdojUzoPIUUIgofEyw?=
 =?us-ascii?Q?fmzOifvU+Bg1gLkTOgSJXePZ/3GrKUBPOxicXryo/CNmKtp8fTCtx5IKQxcf?=
 =?us-ascii?Q?7lRIHUmbXTnfQWPhz3+snuk4nhAZH0c17W4ttEZ7ZCyFZsjlFq2Mmh8SYUXp?=
 =?us-ascii?Q?0a0x34DtMCvUBEiNNRBOWVW6lHzmUWz75rTwsxtyUrXcdx3Lr+UTzF3NnL+R?=
 =?us-ascii?Q?WAeod+o0qY3Q5IkEXqs0a6dH227AKJ+I9Q+YaDuH/yDIGijgBiu6A4SqqiQC?=
 =?us-ascii?Q?qhCQPyq+p6nnRdtErQcSDa+ObqF7jPjYF4LgGWmWM6E9bf7a3kaWpYxazrb+?=
 =?us-ascii?Q?vH8yoZ0E1wI6wAEiUVsWM2mRr0u5E5JQvumP0OsJoK+jPgSDfVkgjIotribA?=
 =?us-ascii?Q?x4znFpQyvw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 99141661-f667-4f55-ea8c-08df5fa3ad06
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 20:47:49.7093
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BNSg0VgQ3j6MvM7WPROdccv1Gk2qZJ3t/77ww8JpDdYHK+p7ujxtxFG1qacOB3bDil5GhIHArh3uBYrqbvr3sA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR21MB5368



> -----Original Message-----
> From: Sahil Chandna <sahilchandna@linux.microsoft.com>
> Sent: Monday, December 21, 2026 4:26 AM
> To: Haiyang Zhang <haiyangz@microsoft.com>; wei.liu@kernel.org; Dexuan Cu=
i
> <DECUI@microsoft.com>; andrew+netdev@lunn.ch; davem@davemloft.net;
> edumazet@kernel.org; kuba@kernel.org; pabeni@redhat.com; Konstantin
> Taranov <kotaranov@microsoft.com>; horms@kernel.org;
> ernis@linux.microsoft.com; gargaditya@linux.microsoft.com;
> mawasthi@linux.microsoft.com; kees+treewide@kernel.org;
> schakrabarti@linux.microsoft.com; leitao@debian.org; linux-
> hyperv@vger.kernel.org; netdev@vger.kernel.org; linux-
> kernel@vger.kernel.org; linux-rdma@vger.kernel.org
> Cc: stable@vger.kernel.org
> Subject: [PATCH net v6] net: mana: Avoid waiting on dead HWC after device
> reset
>=20
> After device reset is issued due to TX drain timeout in
> mana_dealloc_queues(), hardware channel (HWC) state is non-functional.
> However, the driver continues to issue HWC commands
> (mana_disable_vport_rx,
> mana_fence_rqs, mana_destroy_wq_obj) which will each wait for a
> completion that never arrives.
>=20
> The first such command (MANA_CONFIG_VPORT_RX) blocks for the full
> hwc_timeout (60s as set by the firmware on the tested system), after
> which the timeout is reduced to 1 ms for subsequent commands. This
> causes the calling thread to hold the RTNL lock for over 180 seconds
> (120s TX drain + 60s HWC timeout), triggering hung task warnings and
> blocking all other networking operations on the system.
>=20
> Fix this by:
> 1. Replacing the sleep-based TX drain with CQ polling. Disable NAPI on
>    every TX queue, then poll all the TX CQs on each pass until no sends
>    are outstanding, the HWC is dead, or 5 seconds have passed. The
>    sleep between passes starts at 1 ms and doubles up to 300 ms, so a
>    healthy device drains within a few milliseconds while a stuck one is
>    still checked every 300 ms. All the queues share the one 5 second
>    timeout, so the wait does not grow with the number of queues.
>    Reset the device only if sends are still outstanding after that,
>    then free the uncompleted SKBs. The device is reset at most once per
>    call, and not at all if an earlier reset already marked the HWC
>    dead. The 5 seconds is not based on a hardware limit: in testing
>    under load, the outstanding completions had all arrived within about
>    100 ms.
> 2. Setting the hwc_dead flag after a successful device reset. If the
>    reset fails, it is handled same as before this patch. The device
>    may not have been reset and may still access memory, so teardown
>    commands are still posted. In that case RTNL can still be held for
>    the full hwc_timeout: pcie_flr() can wait in pci_dev_wait() before
>    it fails, the first teardown command (MANA_CONFIG_VPORT_RX) waits
>    the full hwc_timeout before mana_hwc_send_request() lowers it to
>    1 ms, and mana_fence_rqs() sleeps 100 ms per RX queue on error.
> 3. Checking the hwc_dead flag in mana_hwc_send_request() before taking
>    an HWC message slot and again before posting the WQE, and returning
>    -ETIMEDOUT immediately without submitting commands to hardware that
>    cannot respond. A request that was already posted, or that passed
>    these checks just before hwc_dead was set (for example from the
>    gf_stats worker or mana_ib, which do not hold RTNL), still waits for
>    its own timeout, as before this patch.
> 4. Skipping mana_fence_rqs() and the SHM channel teardown handshake
>    once hwc_dead is set.
>=20
> Fixes: a7dfeda6fdec ("net: mana: Fix MANA VF unload when hardware is
> unresponsive")
> Cc: stable@vger.kernel.org
> Co-developed-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
> Signed-off-by: Dipayaan Roy <dipayanroy@linux.microsoft.com>
> Signed-off-by: Sahil Chandna <sahilchandna@linux.microsoft.com>
> ---

Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>

