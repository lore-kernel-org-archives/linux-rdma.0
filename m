Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138439;
	b=lHSEOXrGZHkPrddfd+UlPjnNy0yaOjYqxXapFE/bd8Aylv4ZF0+Yr8jfG2aLPRq1WU9v
	 GAn5PHpLDoIal8g6mQToSYOI3IV1dHrlwyOXplDN5xhzCecpUu+LixQyAjeHYAwSHXUTB
	 4AJIT+jr+BhowJhbR0RQICf1jSW8pmD4jWTQHbMrgP1RaddZr4qD9Fht/bMyqN1vnYydc
	 zxG4sy1tDIbcylSQFZHsqExJDTpukEYcjRqSZ06k767MnfseEsaILB4A2BPCgPF3Oo5oH
	 n6wzgZogx5HcqBcCvwAnhelVWv6xSWWtBuG6XcvqPvJ1sY8uFIJt9nsb0nzK22j8ZrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138439;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=X0dCIjwnqwhYGRO+d9kz3Cw5x1oQHEOp/C4yS2/AL8c=;
	b=j2lUEvwDQaRurclG5J5x9oUpQEYhq7vo0QCvjWR+ZlaHVQ7gqF0Fo2RjdZ+qO+pzFQ+e
	 NifJ2V9fYczEHAWnyNU0zp2DgEn/97NSkNZeuaDsP1ymNe5GsltctH+i4ZW/J0cieVVNH
	 FgIaB4lcccSZzbasMDMwjlpkKF+7NWp9kLgm+W3QgdOdSg5WSeXr9STJ7F6h7N7k7GmK8
	 gKML3eJFl9jZL4mhkZH/MoCDkp4+Nw0AJBmeUoatr4ebAw2+wbuDnCTyUHVp1V+5JaWfv
	 1wzzZbIIyRCDb7IgIGFprMclR6tZP1j5XvwBfdAW1P2RNdSRhzf2w6VN5NPEVRx/p+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lYbjQa0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.1
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010001.outbound.protection.outlook.com [52.101.201.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D73B606A31A;
	Tue,  1 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D73B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lYbjQa0H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cGek5rz1WMOOd5XKqfteWydAvfncg5lUouL4Yjd+AoNHl0BCOurGzGcyo8rEEztDeHjo/+0o0aZiaWPQRB8S4bRIB2LvuRxv12UlbcG8J0aYZ+ssf1MnWLYVjaofqRZu4hRX7VaXfZxqvesntyIcS9BHYBD5cdXdHWnp4wqdOJqLrrNIgKc805KZwHjeE38M1r49i+ZZul/wP6Y4by/34zy7rCgrh+825HFP5rBSMd2mPxMBtgTUzZxNVGNZmoLVrbR+P1S2EWSDDhmByvykwUDEUdeSAiCeP+LJNWIkNVoB7CkeO4/o1GT+e37G/ZA2o7KvekgngoYP25baswU/zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X0dCIjwnqwhYGRO+d9kz3Cw5x1oQHEOp/C4yS2/AL8c=;
 b=kpRx+vWtu2ha/Yv9BpJcAHmmRWNdW+caqchNtXJfjhQT/Ymw216h8jBOHBdtzhJYpwAhu2/qUCV0BMec9SnNSCe4LjHxmU2VwLZA5LiV7cZig8haYLMbKR9bfJ8jbIZKA7pqdKxgyFLV3Lqg9Xh9GCLzmvrT9um8Q4EA805vnT85Ut4BJFq8R9BTtWVt/erP2mqKe+JlH8tOm7qGsMXhzIQiT3WHbCbZU07HnZcyfu0Aa0QHjHvhJEOsbRMtwaVKhOkBkAI21cnO8TaCs89Dk+QnJQh1OOdjfZYFZWdvWC/UwR0mSqW999o6Knus9DgAQDdSCWIKNbNZuWKnuTgWnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X0dCIjwnqwhYGRO+d9kz3Cw5x1oQHEOp/C4yS2/AL8c=;
 b=lYbjQa0HcVBLvKlSPRp0osGDcW9+z4GT2H+zbta/BAM6KCQjVIqpLUrurBwi03bJf5gxsL/1BidI6hBaqYpX36/tORJdgcqfIXHNSsCc608ff+jcUagbZwrH2U/luSytugkjCZQUU+amtxoc6N2mOwmdo2hSITJ+h0jLEMsTkHcTlihIJ2mn8UFNrxyEJt8c1xotq0Xj8uFePwBY+uJrMihhXkKH9F1cvXVig+6TRZfGzr6MAtvf2oOxn2FA963TNpz0krOm5gEh/VsoG7oHL+wQIf+a+tGcKgJuv0oxEYrsC1NcOCF0KnEpS3c7ijrU5Y1sL2euKQ/cXu5yNVpxKA==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by BL1PR12MB5899.namprd12.prod.outlook.com
 (2603:10b6:208:397::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:20:27 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:20:27 +0000
From: Cosmin Ratiu <cratiu@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
CC: "parri.andrea@gmail.com" <parri.andrea@gmail.com>, "doruk@0sec.ai"
	<doruk@0sec.ai>, Boris Pismenny <borisp@nvidia.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "daniel.zahka@gmail.com" <daniel.zahka@gmail.com>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"davem@davem-thinkpadp1gen8.ibmlond.csb"
	<davem@davem-thinkpadp1gen8.ibmlond.csb>, "sd@queasysnail.net"
	<sd@queasysnail.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "willemb@google.com"
	<willemb@google.com>, "joasantonio108@gmail.com" <joasantonio108@gmail.com>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>, Jianbo Liu
	<jianbol@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>, Dragos Tatulea
	<dtatulea@nvidia.com>, "lcy8047@gmail.com" <lcy8047@gmail.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "leon@kernel.org" <leon@kernel.org>,
	"ralf@mandelbit.com" <ralf@mandelbit.com>, Mark Bloch <mbloch@nvidia.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>, Gal Pressman
	<gal@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, "horms@kernel.org"
	<horms@kernel.org>, Patrisious Haddad <phaddad@nvidia.com>
Subject: Re: [PATCH net-next V5 5/7] net/mlx5e: psp: Move RX marker from
 ft_metadata to flow_tag
Thread-Topic: [PATCH net-next V5 5/7] net/mlx5e: psp: Move RX marker from
 ft_metadata to flow_tag
Thread-Index: AQHdf/na2zmdmUSHLUOKjVt54Mfx1rdGhtOAgAHIKwA=
Date: Tue, 1 Dec 2026 15:20:27 +0000
Message-ID: <65df1d245bdd9c58013032de351ababf9671b6b8.camel@nvidia.com>
References: <20261129120331.1910180-6-tariqt@nvidia.com>
	 <179604045701.3146.674579475787317900@kernel.org>
In-Reply-To: <179604045701.3146.674579475787317900@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|BL1PR12MB5899:EE_
x-ms-office365-filtering-correlation-id: d85c67e9-77dc-4d55-cc66-08df4fbea117
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 SoAi6p1xqRcVITdf7Y5IMYHaqqfl7awLq/g2GYT6CkuCJ8BPsDSiJTXtUZZ8Z50CsH87QbcctVD5GQoxLBXo+ca+yGcvJLGngDN/vga+N/r4dAaboqlhdAEF9tUEUPN2zLkU7YEj6yPIYa7WPFxKkWnwbvxY/JLlf2zXJWT7IPWvOE4kFruEOAjYWoIeAQvNZ4r3ZxJfUzvKLPwAyNq8dsF6uAx/NVkZlzojWVED0sFy83jSZWQFI5wUPvxyYCXQC95M6M5WlQoA0PyC3kED65MElRZGgYv1paTWtC9vgHalyksng5O+qOBe5qwPW5Bj8yGoEdX2nGtE9cVqCH9YPfgm8InY1ifpOFAYDxqXGmrCQ2xuY7IPwxRzgcTsU/FW+5P5FrVqO/fazykmWAX94c/DP0vnz/zWAD48OGbZoLSLi346aVcdw1ZGcHixfGUijTpK1IiQetfApqpyWTA5/1UYjMvzR7HClCwmX3m2T4XYYc44P3kAISwgJbZd2df4WdzZwwGgPlPv0m5v/lBqrkHZfmlnVhzfp+SBJKI5T6a812iHOlzJqt5E13MHsXl1vo+c/KMQBZrCEerekPHrj6r974pa1dZfM67jmXH0kElqzI/F/lMJ3ijiBPQI3qbplbRat6jJfQ5kM/KsoGxp5vj9ynmBQwOsfpw9AubO96qaNWRQ3S0scJWfc0j7M92daq9kDfeHwp1AxaUrz2G0YFHhn3Xnd9xCj2yba2nAXHU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S1AxZW45dTRiTnl0eHZ4bFZ3b3REV2FYSHpGMSt1QXJWK0tteklVekJvTlNy?=
 =?utf-8?B?OE5VM0FBVllKNkZnYzcrQzlTSERrSVU4VlZDdG01d0d5QmJBUVJ1dllkSlBo?=
 =?utf-8?B?WUR2NFlQRU8rMDdFOHhWbjB0a3h5N0JGc3djR0NKaC9yMGVscWRpUWQ4dWx4?=
 =?utf-8?B?aWs5bG42enpCMU4xbC9EaG4zQW92MlQxd3NqSVlIWXpyeXpXc09iQjFCSWo2?=
 =?utf-8?B?UHZOUDlIbWpXbnZDdDRmZUlxNE5zSVM3NDF5OGowcFJRRU94TStPVnR5Umh0?=
 =?utf-8?B?SEJoK1JGRUVoMVB1TThaNjB5cklqckxwSDRLVFNEaDUzNTU2SHZPV3FYbVdF?=
 =?utf-8?B?MmJBYzRYZERlRVc2S2QzQjRiYktxenRmU0hsUllpaDVjcS9kcStDbHEvblN1?=
 =?utf-8?B?VVlKcWsvQjloTGR2OHYzVVlFd3J0QmgzU3grSTdwS0lIcE0xTTc2SlFBSEhh?=
 =?utf-8?B?TFRONVNicUplL3JFRjErdW1PRjBjL3I2bWpZdEVkcUpUd3kwaXU0cnRJaGV4?=
 =?utf-8?B?UkwyRVdKYzlUcXM0Q0RuUGxBbUs5bDR2dHdXQjBCYUd0U1hwZkhsTkxJRUZQ?=
 =?utf-8?B?OWVVMVhyeTM3SldST1VHaVU4enp6Nisvd2Z3RlE4dndIanV5T1dNNkd0Vmdx?=
 =?utf-8?B?bkprcWpRVzN3Sm0xV2h2NXF5ZHk5Y09Vb2V2ZDFXUmd4K1pDTlF3M0c5bmU3?=
 =?utf-8?B?bDhJTUVvUHNGNWZSUGJCdnQ1S3FMOFdteDI0dnh4Y2VmZjlsNlNLSHhhdFdD?=
 =?utf-8?B?L1RoV21rUW1DbFA5eW95bWNmTkdsUVZteldZQkZEWCtyUXVmY3JmYmVCMldx?=
 =?utf-8?B?UmgzMzNJcU9PMnlMN2kzUTM0c3VZQy9lWFY4RTdvMlFZOVdwdm1qRVE3ZzN0?=
 =?utf-8?B?Y3k2NE1WclFnR3ZJK2RRQ1pYSGpIUnFzMWpDbEhHd1VKdXpaWGs2aG5RSFg3?=
 =?utf-8?B?K0orSU15S3lEcGR4MzNNYTcvZjcxamtKYVE2SWVqeWNvYythSUZxbHFwL292?=
 =?utf-8?B?c1BCL2UyR0V2Mk9NcldMZnFGeFl1WVpORjB5V3J3WWhWeEg4dUhVUnhlanEv?=
 =?utf-8?B?VDdwNi84ZXZKSkRzNkZieGFHUXc2WFFoZitEcFF1YjJMby8vZ2RpZWxwK0VQ?=
 =?utf-8?B?UHFRWThnNEZlQ0RPZ2VjeXhLdzltK2N6aEdnYlBiODZWalErME5UNktxa3FH?=
 =?utf-8?B?S0VCRXEweU43dlNmdXEwc2tOZGZINEF2dkhYajJYYnVGOVRHdURqWWg2OVNC?=
 =?utf-8?B?aGFFS1hqcm9BLzgwcDUwMUJISzR0MmZ1L1E2cjU3Y3AxRVI1VmwySUFmY1E4?=
 =?utf-8?B?OXhJRjg1T01KSTl1V2VXSzBIQU5xdkVlVGJPRXB6bmFHT0xvaWM4dG0wWllE?=
 =?utf-8?B?VDFadzgxTkxnUVRlYXlWVCtEdVF2N1pUSzU3aUVMVVc1ZWVwL0ZEUG9zOGxK?=
 =?utf-8?B?cHdyUHFzd0pjOXA1Wm9DVlZoUDFWVHlSbU4vK2FSdEhuQkFuN2J6ampQcnk4?=
 =?utf-8?B?SS9JZXFaS1ArR2pXUGhVT3ZmeFVyeVdpdktoZW85T1ZXeFpwV1VoeGo2QzJ6?=
 =?utf-8?B?OHZFNWtoU3BaZFFOVVRpVTdoYzFBem5Jc1VvaTVqNGRNWjNhajlrd2d1MUhz?=
 =?utf-8?B?eDhzWlV2RmFoTEZvZjNrSzRMaEJvazNFdExnUDFxSUpSZXd6OUpBZDR4WW5r?=
 =?utf-8?B?YkV1S3dvTXVuc3RTdjdUMGVWSlBhSlNIdFJvQ0YwN0gzSmJpV0hRbVBObXVz?=
 =?utf-8?B?Qy9nUTExUUJkemRhT3ZleHFWNEE1Z1YyMVcrWmlpREIyMy9HUzl6aHFkak5z?=
 =?utf-8?B?YlRMS3pxTkdCSis3YzQrczZPWTZqbThpU001QnlvdStVczFhY3dIL3Q5QkVq?=
 =?utf-8?B?eUNiWHp2TjhlWjNDbTg1a05zMUpkemMvYi8yQ09TNWZYWnFUbThnVWtkUkYx?=
 =?utf-8?B?MjY1cEZtaitNV0dxd2Z6T1FwRXpuM2l0V3FreU9mL2xibVhUQnd4c1hMNm50?=
 =?utf-8?B?cWcxRGZLQlJDYk1ZTXFXTnhkSXFFNnhmV0hjdy9LWTNZZEhGN1VTMk5QMWFX?=
 =?utf-8?B?MS9WajE3STExUE5ybXJhVzZPMzJjVEkxdUF0alhNVTBWM1ArcFRyR0FYQVd1?=
 =?utf-8?B?b3Era0F0ZzlLeS9zM0pONHRsend6UnlnbnhlNU1BV3djdFhEem83amI2UXFs?=
 =?utf-8?B?cDJEcHFJRXErakVweVVuNGhWMnVLS1RXdk81U2N4d09pNkhrZldnT053WXZk?=
 =?utf-8?B?UG5zNTFGeHlRSDJVNjEvamkrSk14aG8yZWVwNjlVRitRU2ZRbVhkRkRzV3h3?=
 =?utf-8?B?aHBJU2d3L3d2Q0VUaUdPazNQckVHakltU2pQTnRXOXZBam1oQTZvQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <758A24FE54999D4395070C23D31768F8@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS5PPF266051432.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d85c67e9-77dc-4d55-cc66-08df4fbea117
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:20:27.4790
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 83pxkxEZL5475QziT0XJZq/xeTmPAg4iiRPrjR/aTlQMtKm4EzNxaR23FMP21IYqCnRnZo/lD8p+V0qEw82yJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5899

T24gTW9uLCAyMDI2LTExLTMwIGF0IDEyOjA3ICswMDAwLCBuZXRkZXYtYm90K3Nhc2hpa29Aa2Vy
bmVsLm9yZyB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlr
byBBSSByZXZpZXcgZm91bmQgbW9yZSBzZXZlcmUNCj4gaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hl
cyBvZiB0aGlzIHNlcmllcy4gVGhpcyBtYWlsIGlzIG9ubHkgYW4gRllJLA0KPiBpbiBjYXNlDQo+
IHlvdSB3YW50IHRvIGFkZHJlc3MgdGhlIG5pdCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4u
DQo+IA0KPiBMb3cgcHJpb3JpdHkgLyBuaXQgcGlja3MgZm9yIHlvdXIgY29uc2lkZXJhdGlvbjoN
Cj4gDQo+IC0gW0xvd10gVGhlIGxheW91dCBjb21tZW50IGluIHRoZSBuZXcNCj4gwqAgZHJpdmVy
cy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9jb3JlL2VuX2FjY2VsL2Zsb3dfdGFnLmggc3Bs
aXRzDQo+IHRoZeKApg0KPiANCj4gLS0NCj4gDQo+IG5ldC9tbHg1ZTogcHNwOiBNb3ZlIFJYIG1h
cmtlciBmcm9tIGZ0X21ldGFkYXRhIHRvIGZsb3dfdGFnDQo+IA0KPiBUaGlzIHBhdGNoIG1vdmVz
IHRoZSBQU1AgUlggbWFya2VyIG91dCBvZiBmdF9tZXRhZGF0YSwgd2hlcmUgYQ0KPiBtb2RpZnlf
aGRyDQo+IGFjdGlvbiB3cm90ZSBpdCwgYW5kIGludG8gdGhlIGZsb3dfdGFnIHNldCBpbiB0aGUg
Zmxvd19jb250ZXh0IG9mIHRoZQ0KPiBQU1ANCj4gZGVjcnlwdCBydWxlLiBJdCBhZGRzIGEgbmV3
IGVuX2FjY2VsL2Zsb3dfdGFnLmggaGVhZGVyIHRoYXQgZGVmaW5lcyBhDQo+IHNoYXJlZCBhY2Nl
bCBmbG93X3RhZyBiaXQgbGF5b3V0IGFuZCBoZWxwZXJzLiBtbHg1ZV9wc3BfaXNfcnhfZmxvdygp
DQo+IG5vdw0KPiByZWFkcyB0aGUgcHJvdG9jb2wgSUQgZnJvbSB0aGUgQ1FFIGZsb3dfdGFnLg0K
PiANCj4gPiBkaWZmIC0tZ2l0DQo+ID4gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9t
bHg1L2NvcmUvZW5fYWNjZWwvZmxvd190YWcuaA0KPiA+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQv
bWVsbGFub3gvbWx4NS9jb3JlL2VuX2FjY2VsL2Zsb3dfdGFnLmgNCj4gPiBuZXcgZmlsZSBtb2Rl
IDEwMDY0NA0KPiA+IGluZGV4IDAwMDAwMDAwMDAwMDAuLmI2ZmNkNGI2MzAzMTENCj4gPiAtLS0g
L2Rldi9udWxsDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9j
b3JlL2VuX2FjY2VsL2Zsb3dfdGFnLmgNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gKy8qIFVuaWZp
ZWQgYWNjZWwgZmxvd190YWcgbGF5b3V0IGluIENRRSBzb3BfZHJvcF9xcG4gWzIzOjBdOg0KPiA+
ICsgKg0KPiA+ICsgKsKgwqAgWzIzOjIxXSA9IHByb3RvY29sIElEICgzIGJpdHMpOg0KPiA+ICsg
KsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIDAgPSBub25lIChkZWZhdWx0KQ0KPiA+ICsgKsKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIDMgPSBQU1AgKEhXIGRlY3J5cHRlZCwgUFNQIGhlYWRl
ciBwcmVzZW50KQ0KPiA+ICsgKsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIDEsMiw0LTcgPSBy
ZXNlcnZlZA0KPiA+ICsgKsKgwqAgWzIwOjE2XSA9IHJlc2VydmVkDQo+ID4gKyAqwqDCoCBbMTU6
MF3CoCA9IHVzZWQgYnkgb3RoZXIgc3Vic3lzdGVtcyAoZS5nLiBUQykuDQo+ID4gKyAqLw0KPiAN
Cj4gW1NldmVyaXR5OiBMb3ddDQo+IFRoaXMgaXNuJ3QgYSBidWcsIGJ1dCBjb3VsZCB0aGlzIGNv
bW1lbnQgYmUgcmVhZCBhcyBzYXlpbmcgdGhlIGFjY2VsDQo+IHByb3RvY29sIElEIGFuZCBhIFRD
IG1hcmsgY2FuIGJlIGNhcnJpZWQgdG9nZXRoZXIgaW4gb25lIHBhY2tldCdzDQo+IGZsb3dfdGFn
Pw0KPiANCj4gQXMgZmFyIGFzIEkgY2FuIHRlbGwsIHRoZXJlIGlzIG9ubHkgb25lIGZsb3dfdGFn
IHBlciBwYWNrZXQuIEVhY2ggRlRFDQo+IHNldHMNCj4gdGhlIHdob2xlIHZhbHVlLCBhbmQgdGhl
IGxhc3QgcnVsZSB0aGF0IHNldHMgaXQgb3ZlcndyaXRlcyB0aGUNCj4gZWFybGllcg0KPiBvbmUu
IFRoZSAibmV0L21seDVlOiBHZW5lcmFsaXplIFRDIDwtPiBJUHNlYyBtdXR1YWwgZXhjbHVzaW9u
IiBwYXRjaA0KPiBpbg0KPiB0aGlzIHNlcmllcyBzYXlzIHRoZSBzYW1lIHRoaW5nLg0KPiANCj4g
VGhlIFBTUCBkZWNyeXB0IHJ1bGUgaW4gYWNjZWxfcHNwX2ZzX3J4X2RlY3J5cHRfZnRfY3JlYXRl
KCkgd3JpdGVzDQo+IHRoZQ0KPiBmdWxsIHRhZywgc28gYml0cyBbMTU6MF0gYXJlIHplcm86DQo+
IA0KPiDCoMKgwqAgc3BlYy0+Zmxvd19jb250ZXh0LmZsYWdzID0gRkxPV19DT05URVhUX0hBU19U
QUc7DQo+IMKgwqDCoCBzcGVjLT5mbG93X2NvbnRleHQuZmxvd190YWcgPQ0KPiDCoMKgwqDCoMKg
wqDCoCBGSUVMRF9QUkVQKE1MWDVFX0FDQ0VMX0ZMT1dfVEFHX1BST1RPX01BU0ssDQo+IMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBNTFg1RV9BQ0NFTF9GTE9XX1RBR19QUk9U
T19QU1ApOw0KPiANCj4gbWx4NWVfYWRkX29mZmxvYWRlZF9uaWNfcnVsZSgpIGluIGVuX3RjLmMg
YWxzbyBhbHdheXMgd3JpdGVzIHRoZQ0KPiB3aG9sZQ0KPiB0YWc6DQo+IA0KPiDCoMKgwqAgZmxv
d19jb250ZXh0LT5mbGFncyB8PSBGTE9XX0NPTlRFWFRfSEFTX1RBRzsNCj4gwqDCoMKgIGZsb3df
Y29udGV4dC0+Zmxvd190YWcgPSBuaWNfYXR0ci0+Zmxvd190YWc7DQo+IA0KPiBCb3RoIG1seDVl
X3BzcF9pc19yeF9mbG93KCkgYW5kIG1seDVlX2J1aWxkX3J4X3NrYigpIHJlYWQgdGhpcyBzYW1l
DQo+IGZpZWxkOg0KPiANCj4gwqDCoMKgIHNrYi0+bWFyayA9IGJlMzJfdG9fY3B1KGNxZS0+c29w
X2Ryb3BfcXBuKSAmDQo+IE1MWDVFX1RDX0ZMT1dfSURfTUFTSzsNCj4gDQo+IFRvZGF5IHRoaXMg
d29ya3Mgb25seSBiZWNhdXNlIFRDIG9mZmxvYWQgYW5kIGFjY2VsIFJYIG9mZmxvYWQgYXJlDQo+
IG11dHVhbGx5DQo+IGV4Y2x1c2l2ZS4gVGhhdCBjb21lcyBmcm9tIHRoZSBlYXJsaWVyIHBhdGNo
ZXMgaW4gdGhlIHNlcmllcywgc3VjaCBhcw0KPiAibmV0L21seDVlOiBwc3A6IEJsb2NrIFRDIG9m
ZmxvYWQgd2hlbiBQU1AgaXMgZW5hYmxlZCIuIFRoaXMgaGVhZGVyDQo+IGRvZXMNCj4gbm90IG1l
bnRpb24gdGhhdC4NCj4gDQo+IFRoZSBzYW1lIGNvbW1lbnQgc3RheXMgYXQgdGhlIGVuZCBvZiB0
aGUgc2VyaWVzLCB3aGljaCBvbmx5IGFkZHMNCj4gSVBzZWM9MQ0KPiBhbmQgTUFDc2VjPTIuDQo+
IA0KPiBXb3VsZCBpdCBoZWxwIHRvIHNheSBpbiB0aGlzIGNvbW1lbnQgdGhhdCBlYWNoIHBhY2tl
dCdzIGZsb3dfdGFnIGhhcw0KPiBvbmUNCj4gZWZmZWN0aXZlIHdyaXRlcj8gSXQgY291bGQgYWxz
byBzYXkgdGhhdCB0aGUgWzE1OjBdIHNwbGl0IG9ubHkga2VlcHMNCj4gdGhlDQo+IFRDIGFuZCBh
Y2NlbCB2YWx1ZSByYW5nZXMgZnJvbSBvdmVybGFwcGluZywgYW5kIHRoYXQgVEMgb2ZmbG9hZCBh
bmQNCj4gYWNjZWwNCj4gUlggb2ZmbG9hZCBhcmUgbXV0dWFsbHkgZXhjbHVzaXZlLg0KPiANCj4g
PiArI2RlZmluZSBNTFg1RV9BQ0NFTF9GTE9XX1RBR19NQVNLCQlHRU5NQVNLKDIzLCAwKQ0KPiA+
ICsjZGVmaW5lDQo+ID4gTUxYNUVfQUNDRUxfRkxPV19UQUdfUFJPVE9fTUFTSwkJR0VOTUFTSygy
MywgMjEpDQo+IA0KPiBbIC4uLiBdDQo+IA0KDQpUaGUgcmFuZ2VzIGFyZSBpbnRlbnRpb25hbGx5
IGV4Y2x1c2l2ZSBzbyB0aGF0IGluIHRoZSBmdXR1cmUsIHdoZW4NCnBlcmhhcHMgaXQgd2lsbCBi
ZSBwb3NzaWJsZSB0byB3cml0ZSBvbmx5IHNvbWUgYml0cyBvZiB0aGUgZmxvd190YWcsDQp0aGUg
cmVzdHJpY3Rpb24gYmV0d2VlbiBUQyBhbmQgYWNjZWwgcHJvdG9jb2xzIG1pZ2h0IGJlIGxpZnRl
ZCB3aXRob3V0DQpoYXZpbmcgdG8gcmV3cml0ZSBhbGwgb2YgdGhlc2UgbWFya2Vycy4NCg0KSSBn
dWVzcyBhIGNvbW1lbnQgYWxvbmcgdGhlc2UgbGluZXMgY291bGQgYmUgYWRkZWQsIGJ1dCB1bmxl
c3MgdGhlcmUNCmFyZSBvdGhlciBzdWdnZXN0aW9ucyB0byB0aGUgc2VyaWVzIEknZCBwcmVmZXIg
dG8gYXZvaWQgYW5vdGhlcg0Kc3VibWlzc2lvbiBqdXN0IGZvciB0aGlzIGV4dHJhIGNvbW1lbnQu
DQoNCkNvc21pbi4NCg==
