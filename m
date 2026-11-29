Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.140
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795948911;
	b=5ZYaBzdzH4kuofHWf30m1Noqd65KkCSyM3OWbgbe1emmVz9QS7WCxwkZiAx39+Oge0tx
	 OV4MWJBuqiSO/t5VvRWQhLRH7F8xQNsIFntP5ExJ4OyCIAs5vMLdIMvlY0AlQORyLJGdT
	 jSRPrzixDRybvKrt82weewo63vOUw8Gd2saHoHITkfDK1C+CGK0qSg8/3frT8efm0PaWA
	 S28A0jZGo0CP+Skmww2AJ8EWGgssODN4iycOPkXmDn1aahOhCmVQa0MPzwqvjISHU8Msw
	 1Baxy6vgzkaxhFky5+kkSVgj2InWArbLZ/Ln+qlHignwClcuWqdyK0hc/7hZEizBP4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948911;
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
	bh=dM2yYSINr8hVXj7g13EJ3Kw+26308TSyUKRa0bV6/XM=;
	b=ejuM9/miHLJomzTkGfDEmRhbQePZvESJlUKt/XJG9p5qUoczKmVgRWOgKBZ1K6+A6vcO
	 le4Z0ozHS0Iu4Q/gAEmV2WWR0uVnX9KrUh93OJhgzGAcELsB5MmRVZQaGBRK3nB4US5LZ
	 7H5iIfVIZXUWzwoF5Np8IIRzQSHKqfAOWDJk5O6I0O+z75rBhyPRjR5GO8RHIg2ADWe7b
	 Thlyh029VRD3V1T5uPdAFikR7sTIavd0rrMHzvSPDipkUyOERBhtSMPwmqQTNg7itkBvi
	 N0Cu/Z8IBYShvZRg+KmOmm7Wp/XmQiqEqKV/D/ZuQPSACieQi1cELExrS1Orofsv/Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=dc6QlHNI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.140
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022140.outbound.protection.outlook.com [52.101.126.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929A5606A31C;
	Sun, 29 Nov 2026 10:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 929A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=dc6QlHNI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jxc/IO46zd09xsRK1s/EThFr2jq2nx1/s+LJioUAzxy0Z985zRSQSaRJ0o6QM5nZ1VRtDDS+1JCT3pCNcS/r4vX/4GrfHQZ64bNa/hX0O5APYCDAoekn6nuWeO2t6FQ6Y4G6J2adJrQ6CkCJjSytD0HsPZJgwR4VmrEP4+UunOQIZn3qYYh9kAMRlyJNEm2oVtzpqxkhMvFNaelNvvVpC9WfqSXJd5GjhZpjGmSeRBPAwGVtPTYixWIQe5nFlB0Gmwoz+qxfqgP7irKqlV4eOAtg8bL8xI6wp4XQ+CqUY2zMp4iSKkooJF1LVlrLAnsfkBWeY3nm+yB4VPZ092MnyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=dM2yYSINr8hVXj7g13EJ3Kw+26308TSyUKRa0bV6/XM=;
 b=HISrE3WglJmsYgaXs6q/NkbhZ8DpSMYDKiHgyf7uJlL0GCKt7+l4ThkbFJqnGpp3syzRpzHDlInbQI/hSDViPKv0cddtQ9QUvJyA3VM3zyddZQarpB+OLOtpVMZlWrCNl5c2MiEQA00qO2iJWdJPk1XPRpeICTrChU34pqDWmw8HtAS1lr1alPK44ovvm2iREgjyCMabaYv9GQPdHZTWyi8AB6X5qfQ1ut4AQJFoP1o55Sl2nIv6avwvlBi+dMWH/aKiiVhiY9snqU+vzz+ys2V7jXQvv86e/m+nZfHhoHsrDOOZALNEfiM7At+EDD9s4/uER1TAWWMSfLLS7FM3KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dM2yYSINr8hVXj7g13EJ3Kw+26308TSyUKRa0bV6/XM=;
 b=dc6QlHNI1CVzX1PttS/yusr4V93OF9pf9NVXRxGc9PBkeU4xIfokSpbOgzwjmXnO+lo5s041HXYV5JJ5OTXdzMowg9PAa6p1apU4U+W9UGgeCOov0NbTkm1Fr7ZhWLqr2vZFiy4/05aKNEQqxJVseiETL/bZSpLPhIAoNizsYJc=
Received: from SE3P153MB1848.APCP153.PROD.OUTLOOK.COM (2603:1096:101:340::5)
 by KUXP153MB1681.APCP153.PROD.OUTLOOK.COM with HTTP via P2P; Sun, 29 Nov 2026
 10:41:42 +0000
Received: from SE3P153MB1848.APCP153.PROD.OUTLOOK.COM
 ([fe80::8f4e:575a:4706:a56e]) by SE3P153MB1848.APCP153.PROD.OUTLOOK.COM
 ([fe80::8f4e:575a:4706:a56e%4]) with mapi id 15.21.0709.000; Sun, 29 Nov 2026
 10:41:42 +0000
From: Wei Hu <weh@microsoft.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>,
	"weh@linux.microsoft.com" <weh@linux.microsoft.com>
CC: "longli@kernel.org" <longli@kernel.org>, Konstantin Taranov
	<kotaranov@microsoft.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"davem@davemloft.net" <davem@davemloft.net>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "edumazet@google.com" <edumazet@google.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "jgg@ziepe.ca"
	<jgg@ziepe.ca>, "leon@kernel.org" <leon@kernel.org>, Haiyang Zhang
	<haiyangz@microsoft.com>, "wei.liu@kernel.org" <wei.liu@kernel.org>, Dexuan
 Cui <DECUI@microsoft.com>, "shradhagupta@linux.microsoft.com"
	<shradhagupta@linux.microsoft.com>, "horms@kernel.org" <horms@kernel.org>,
	"ernis@linux.microsoft.com" <ernis@linux.microsoft.com>,
	"stephen@networkplumber.org" <stephen@networkplumber.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"gargaditya@linux.microsoft.com" <gargaditya@linux.microsoft.com>,
	"kees+treewide@kernel.org" <kees+treewide@kernel.org>, "kees@kernel.org"
	<kees@kernel.org>, "mawasthi@linux.microsoft.com"
	<mawasthi@linux.microsoft.com>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"shacharr@microsoft.com" <shacharr@microsoft.com>
Subject: RE: [EXTERNAL] Re: [PATCH net-next v12 4/5] net: mana: support
 concurrent HWC requests
Thread-Topic: [EXTERNAL] Re: [PATCH net-next v12 4/5] net: mana: support
 concurrent HWC requests
Thread-Index: AQHdfCpNFe/R9BAh30K3SxIrQ0ssL7dDtdiAgAEs5nA=
Date: Sun, 29 Nov 2026 10:41:42 +0000
Message-ID:
 <SE3P153MB1848D599C3CD236EEBA52DC3BB4F2@SE3P153MB1848.APCP153.PROD.OUTLOOK.COM>
References: <hwc-v12.91ec3eff9cb647d5bc5cc932b3c6f60c.4@linux.microsoft.com>
 <179588399135.3135.15300357859014042755@kernel.org>
In-Reply-To: <179588399135.3135.15300357859014042755@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=053a4183-e123-4dcf-b72a-95433bbad88f;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-11-29T10:36:47Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: SE3P153MB1848:EE_|KUXP153MB1681:EE_
x-ms-publictraffictype: Email
client-request-id: 35d166ab-31ef-4b41-ba17-ce77f8f2a326
request-id: fd34d378-0437-41f2-7f72-08df4e055b31
x-ms-office365-filtering-correlation-id: fd34d378-0437-41f2-7f72-08df4e055b31
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|366016|376014|7416014|1800799024|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|7053199004|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|38070700021|7146999003;
x-microsoft-antispam-message-info:
 kDap9eGrtNhOB8Xd7fT/9OosV8os3QmJWKmffOkflUXE4auma+2cHDGjyU0PGKZrZk4xBj1VqWbzmQBiwAjoDdEDeiuv4wePEjyKKtuPXqup2RLxXdNyU7cfIkADZfMyqIh7beO5fu2/WLMjgKehUEpmiQMOqHbzzLoNdfLD9sTFXWKBm0EsrND0Rhs0q0x8/irpP/BPpN1Xh/IiFja/2BoeD+6eDSVvqlhk03nKOEz7OXtm/bPhZccc7Cryxfhs/zOZ1ep5P8CFJILcWhDVduF1yvFaHAe/IMuzYMHVfIKXM5gZHMM3rowOaEbhsASOeLK1L+e4edCsJ0QBwIalylFm8QydGHZ9W4ICSEEEJEeEw+NF0oR22TB9AEDnKxTSg4J7/p3dWvtGSEuOYupBiIFy740dhN+15YecFmvpKvYT8HPecc1gbOv45BVY+gMvm/nxXSaMh2MqdMTqgzhvs+4pm7WAp7ZQCjZYvntdOHDKI2nsiECgYLqDMjiJphhC3JOy98n29WES+RdaN6JJd0u1hGPNvAVu9PpN+WJ4hI4gyOqf8zx58ZA+AHAb8UP6pzgYGGk5zotvmGd5QMYJbPgSZYQ3rewKvYYDjFFeVktbsVTiMjkjI5l0mJtKks77Nm9ilamkGWIbmPdd7HgwK2uWsSOVylI82ye05i7gsoe6i0s9G0UR0/dIfKXVFHqjYLT6AyQr5dsAYNauXMtXR69rTgaXMyfDhQDZEP2WV2k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(366016)(376014)(7416014)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(7053199004)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(38070700021)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ngUWHRAPfr0IVU2GvDqQ1Z4v4G5lGWtksPzUr5YQPytwSBKtmz6vaIn5JjH4?=
 =?us-ascii?Q?6ijbiUT7xzgmUMIpY5OeTk6ZoFOKYSUXkxtcPvBygslbk5cL0YJ6sVK2qr+f?=
 =?us-ascii?Q?rgqqK/dh9dxFEHI3zojURC4HRRdiKM9rJDLppt3EU+aVNbe/a54bwPxA6pWK?=
 =?us-ascii?Q?QUzle9j1pf2wE8Qa5aDQnmUiYsP4DXBbzAgTmDwGbI1GFjr7pZkK87Fwvk4T?=
 =?us-ascii?Q?rb3ApEoIaWc8inhrQ8r/L7fxJkwSjIB9EylkodxqwTSkV8KOxGJ+3OZgi9fv?=
 =?us-ascii?Q?mjhsLTdNBbNMY65qUmcewr6cGdwlxTptezUmm+XHy7TidZSwwbo2y4+InL6o?=
 =?us-ascii?Q?0rmNc9hYxbKNbpoD5Ba80J86CkwdPRAZLXWGfh/luaOOuqprjjztDfgxFMop?=
 =?us-ascii?Q?z5aU3/rrrL8fyYJyVKGXQwVTXvJmi1sD0h8bSblVRVGIJyTd0xYIv9sju99d?=
 =?us-ascii?Q?cZARB8T8IPUQ7sVPGkNKsq/r9oFgDBkODU+QS2B0IIGvbb89OdL8zis799SG?=
 =?us-ascii?Q?j/hvsLTMuax0ukyH9zx45gbl7F+SfQaTtgpkXr8G40D9mWA34BGSXa3F2eqM?=
 =?us-ascii?Q?rQk5TfwJlO1zyrgcBfdhoF1u/oVlSZhuYRWeSqz3ZaZ+htVZYGMrutkbaLc7?=
 =?us-ascii?Q?LGBaD0TzpQ92xBzv1Rax1x3JkwQBY2GVN96O2N6So2xHz1BcxGhtvHZFGvoD?=
 =?us-ascii?Q?plIXxnmtG2tI39SAe4eMVodbd8kWZTQHbxJ/h59L9CqbfjEeovHTlWg5aHhK?=
 =?us-ascii?Q?E3pyLItrO9n7Nmn52gYbk+rKZZU5sBAZVhSmDLSPGVzrGUP9ZeOVqK8IIRcu?=
 =?us-ascii?Q?c5AVJOZ7O5cUhUvJyVe5ebesb2dTA8xSzgFG/XkHE2M1qgbjkyIhQWDhK//V?=
 =?us-ascii?Q?s8lvDa2xAW9nKMbBlwF/oWJvimlgmxZF0ww43JckvGVUJtPtjyOenMi4UHW4?=
 =?us-ascii?Q?P/+MEvms2vsYgenBkWLqp/Tih7egTbG600ik4Vr7xJE9Jid4t6DgYrAEDlLU?=
 =?us-ascii?Q?yeQtjJ842y3HVgyVbcuVR/NanPb5QkBsrj82AYlxLIk05aOueg6j9M336KH2?=
 =?us-ascii?Q?fXe4PEhkiWUXN7xJEU9UN0G3gNGNBf7RageLAekrWSv4NK5TlWoIGLSWb3Lr?=
 =?us-ascii?Q?2oKQqwn0BJapa8+L6Ff2X5kCq/OF0rFbh2YomQmuJBc2aDxCGSAMuqlEjqGo?=
 =?us-ascii?Q?7OXyKhuhRnKo+96bk/LabRJxmZ8BPZWmNSnya2jmYVkBA6WVoJsrTPk395JY?=
 =?us-ascii?Q?4k+DWT6711XZkaioOoI65fs6fGYq/nSzpv6nmbwFWTE3phtWQ0RtM4DIfx61?=
 =?us-ascii?Q?LL5COIbxn/b/3csCXNAFK3UinCwpm4AjXYuyOIfm249O8M1ee+fP3d738Vxj?=
 =?us-ascii?Q?eaAJ3DcOQ5ndt9Kjd/6+Otn649t/Srl0B9yLR7RJxBsAU9FcRATvo1CtyYT6?=
 =?us-ascii?Q?OdHziuUSjgIjvG/LVnBt5koMcYWHWQTO8k0lF+wcwmcp0exrzV+DpdK/Sta3?=
 =?us-ascii?Q?G/ogb3VGi5odsBkYC/a82WbTGSSrJrT+ZTS1xyQ2OQds8VXRw3MW5B/FsMOi?=
 =?us-ascii?Q?XRWF+2so+oRGNfqQ4Ia2xGor+FHTEFtM+5u5TDAXLqSj0wvjtmrdc9ypDwQ0?=
 =?us-ascii?Q?vGaBhr4vb/ErVEZkb5QDhVENfEcQ+VBo+EiQ/T+7KH8C3eGF0mQ+T5DaH1uz?=
 =?us-ascii?Q?+b344LvLZVwSwa4C5epFlE8FaUn7H9tyEEB/d8WRUZUtzCw3?=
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
X-MS-Exchange-CrossTenant-AuthSource: SE3P153MB1848.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fd34d378-0437-41f2-7f72-08df4e055b31
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 10:41:42.0890
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: E0oH1Fn2hlWwQEaZq2agkzSCuO81CCpwUSMOH2qGQCRWM84/0HTYnZeSfQXRWmR0pRj/DnDyTuyxnG3c6S3AYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXP153MB1681

On Sat, Nov 28, 2026, netdev-bot+sashiko@kernel.org wrote:
 > Can this throw away a reply the PF has already sent?
=20
 Yes. V12 can overwrite a reply the VF already stored if another request
 times out before the sender runs. I'll fix that in v13 so the sender
 gets the original reply, including any error from the PF.
=20
 > Should mana_hwc_check_deadlines() run before the reply in hand has been
 > accepted?
=20
 Yes. The deadline is the full PF response timeout as seen by the VF.
 If it expires before the VF accepts a posted command's reply, the PF
 guarantees that old client DMA has stopped, even if the PF wrote the
 reply on time and the VF serviced the interrupt late.
=20
 > Can this report a DESTROY_MR, DESTROY_DM or DESTROY_PD as successful
 > when the PF never received it?
=20
 Yes. Once that timeout covers all posts on the channel, zero means
 the teardown helper can finish local cleanup, not that the PF acked
 the destroy. Ordinary requests get -ETIMEDOUT. A failed post or a wait
 for a free slot gives no such guarantee. The HWC buffers still need a
 DESTROY_HWC ack before they can be freed.
=20
 Thanks,
 Wei
=20
 pw-bot: cr
