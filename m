Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671469;
	b=qqutswDjgVeCP9dtfJVG6+qxo2CvI82yij19FUNN590xxWT0piTHV1x4QfaRmRAffmac
	 YhSChS9ZqejUNncrelEp0G0mPZV6js3AyNR8EF9nwxsJAxHPCy+4KiTeGNsvswXC8Ai8j
	 uFTIDY6hUsfSzfuOtz4Av69w6x3yhFNqwTLYMfTmaRq+fwFc7dgQgVstBVMO6qkBB0hvx
	 SqkIf/i6zfmn7b8Pjo/qNBFkytz//6r2LFSte7jUVBN3Cnfv+Geqz91ydmR07/88qqLT7
	 k/p/ywzbJl9o9+Gy5jNCe9dYOs6w4ABrNuPUn1oEt9LPPZJGS/jkavqETWWTdjYXPdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671469;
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
	bh=Ejd6NOhrOlwbl5sr5chTwubpAQWLCla+l9Fc691qJy4=;
	b=r8QiA0T317AXtpXfyjs7M7w6emunr5k8q/bvjAdU6/Rsz4XtN+hshr7R7CRGJWJjSyRC
	 iOxfu4SUhNniG4FEeqHH84uq6NWt6YJtZD3fBEKuduz+wgtwzZjePDMPGWT3Zf4B8SGPH
	 H3/+/pqyXn4yb56DkU9m5/c/VTy1PGdkeDHG+t6X42hE6cPyexobFga08hinTGEzpjzHf
	 4DyLfq1QTlhpAmq9FTL/aVx/IhEQ07OS0J+7tLxtKPisG7UtjJUCtzlwr7cPPNfjJGDJ6
	 EKglAfQh6Q8WJ9T8Ws7F0xiz2cEXlp+gzK+KwTr1nCcV90P59cwVbXxvYaqzolsIo2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=D81CEf0v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.131
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022131.outbound.protection.outlook.com [40.93.195.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0BE606A31D;
	Mon,  7 Dec 2026 19:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=D81CEf0v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c1T53iivpeCOEE6ISSCB6e806Jvb8jV5NctASk5rRa4nixlj99IcdM4Nt66KCVKBYj7ERf3WNi+M8wbg3EcjVfwDOMJEEMQHpPiRnGfinO0yFcrSOpYx3COeYyskBqm5Mo96R1DAVEEklEZWnB88hhfj/eP0KFw+4xeSxinatSqCfHqS3FCjCgsRLV3zOiRV7ng+epanKBMSKgngqFTq8dbHCLoJy+fgplX7adJ8FE3pLDAxo/XBPW3k1S2ltdnw35yljgH8MR8pEmy+4Of2yDdUTm7BoQ7K2U3svUSXnXYL77yw7y7NtFnda3KTVI+c1xSkOGoAiDm/FYNkSU+XCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ejd6NOhrOlwbl5sr5chTwubpAQWLCla+l9Fc691qJy4=;
 b=TIVwRhnukIt4ba2pSWgo4K7KY2GfUuXJ7q7LOzvroKY62tDyeB5+ieUXUcsyqEUbdAjX0NfORF9z8KN/L6Vx2/awEkrzTFKp4oT5VDcl/Xx6qf0Mg+XaVt86xx41zNhDuNPw/KeCaC3HQAwKPztyyLlM+g5rgi1IegbLx1Dz+0d9dX+74DTs4u3k6cF9Pd1Ex+e7+O75K2YOzTJG0FieL1w2iJI5ps1pX7/1XA36N7FxOhhNpnxyn8yUW8qGb7uG+Vs7jpHj6Ayg0h7T9Yhb20Pkz3JpHtcSW/EDgyPg/qDg51ns6kZqdzBMYabzBEy4d7llxLPHhM0ZMIKCYLHMmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ejd6NOhrOlwbl5sr5chTwubpAQWLCla+l9Fc691qJy4=;
 b=D81CEf0vRodEFrwtddcVL2aHhF+ruVJQ4ONimujgVe3+/FJ4sMD6tjAhu0pAdz189Gtf3Sc3e2zEcy+7iD4XYN8zgxqTMZb6zWh6BZDoEl5YGzNJz8K4JTb4Al5IlcmFzk7j5gCOUy1L5HOXfe/9XIWzTstFeXHYpViyDwn451c=
Received: from DS4PR21MB6867.namprd21.prod.outlook.com (2603:10b6:8:2e5::19)
 by DS4PR21MB5539.namprd21.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 19:24:24 +0000
Received: from DS4PR21MB6867.namprd21.prod.outlook.com
 ([fe80::ca4d:7155:e45a:3250]) by DS4PR21MB6867.namprd21.prod.outlook.com
 ([fe80::ca4d:7155:e45a:3250%6]) with mapi id 15.21.0731.000; Mon, 7 Dec 2026
 19:24:24 +0000
From: Haiyang Zhang <haiyangz@microsoft.com>
To: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: Wei Liu <wei.liu@kernel.org>, Dexuan Cui <DECUI@microsoft.com>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Wei Hu <weh@microsoft.com>, Konstantin Taranov
	<kotaranov@microsoft.com>, Willem de Bruijn <willemb@google.com>, Simon
 Horman <horms@kernel.org>, "linux-hyperv@vger.kernel.org"
	<linux-hyperv@vger.kernel.org>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>
Subject: RE: [PATCH net-next] net: mana: add UDP segmentation offload support
Thread-Topic: [PATCH net-next] net: mana: add UDP segmentation offload support
Thread-Index: AQHdgSCi6hZNPT+lAUCAvIeU5nqpM7dR/nfg
Date: Mon, 7 Dec 2026 19:24:24 +0000
Message-ID:
 <DS4PR21MB686706E76532F5C98C733F40CA572@DS4PR21MB6867.namprd21.prod.outlook.com>
References: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
In-Reply-To: <20261130231409.2567518-1-hamzamahfooz@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=c2fb8327-3f31-4f51-8571-349a51bd75c2;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-07T19:22:55Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB6867:EE_|DS4PR21MB5539:EE_
x-ms-publictraffictype: Email
client-request-id: 698128ae-f249-4fbe-943f-e31b6192b077
request-id: 19c41072-1901-4961-59c7-08df5497b3fd
x-ms-office365-filtering-correlation-id: 19c41072-1901-4961-59c7-08df5497b3fd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|7053199004|38070700021|10067099003|7146999003|56012099006|261022075727099003|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|18002099003|22082099003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 ufUPK85qSVS/2RXy4lUlxU6tHAfT3+q963Nc/6olSX0KThx3UvVdOiuUR6QnTEeAduo5leVPhEN6roo01s6sOM+7phtNV1XOxsItiu3d4PtG1mLp4qbF4dlw7OMzl0zqfpqAyJXqhcKxIsw2rXFQ3GN10VVKlUgMlQMRPBVlrjmSnLSyGZRCgWNskJFa2mban4x2mWgavj4AvBM2RrFk4ITms6ttpt1n5zK7EPpgwwzG0Ov5KVHl4zat/7QDjocqUYWm0FRJqUpi2s6c3KrSZBfj1cKQed/s4bLh9XLhWwrMwrQFzKSysPHEoCXSkMz5kbu/iWsBoV8TOSWAUwOhESAXIyDNxt7FifddxrZY5EUE+5ld8u/BXeuplLMH/TjIFs/ZR1NDrFw9ztzAy09F1t+piKOu1sseXyS+5GdsUrJ4J2hYhUmuC0isZmUToMf51swyaEnNK5NSUmYSD9iDx1L36MVYGhqCM2iqkA3X6tyREoGapliZlvOjZHxuiw5xKe/aBE8nPxYCZrzYoAI45umjZ6JCyscjufE6Ud1O1ehDd2as4ip9KQqEhbwzruo8o9TsqXnNiErY2GQBkDggstTm8BD8NHpvSG+d8NWhnAlBJKuzmE+uuvlTG43Id6bBKsfJ+nupL70r7b3HO0tQTCmb/I1EPGj45/xWvvmFO77pwAAchewd6hWtS97zpqoc+RRMjBBVTKI5L0dIjPo6nyiakqWeWfj9YQmubzL8h04=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(7053199004)(38070700021)(10067099003)(7146999003)(56012099006)(261022075727099003)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?oQDPY/0XKzyhRT7A0fKLKpB04Qb9ZgHppLMuR3W96/1JqI1I5RKNbvKVtOxi?=
 =?us-ascii?Q?pK1VvzgJDSghdlypJ4c3JSJRMmQoZPijihS6Pi+UxAiRXg/ZDMg7eI5VsnS2?=
 =?us-ascii?Q?BjgMfS1q5Nyg5M0TBPvd4VaYQaiobcgmQhV2MsJNXqt5q1gwYTwroBVhsx3Y?=
 =?us-ascii?Q?J6O1s9bWX4D4MgBD/Y3DOzqstArq0jXLlcHSSa5IjX8ikB6ACJMd1XbPvo+/?=
 =?us-ascii?Q?WRqnApSoaKHZPBNPL+1iNbeOMGb50CppKMHzo4x84pobq0PkPmwfouOQcL4e?=
 =?us-ascii?Q?4RMcRIgBex1AGNdfFAkIjb7Tm1ROO0DIJ3w8eKsJIbIWF/AmKFzVbyaVk4kk?=
 =?us-ascii?Q?HhS1r87ax3/0H4epZP20cC+MXzXYJPIvx+3RsqzZLNbyi8Rxjlntawc5CCy+?=
 =?us-ascii?Q?iiut48xqyE2ubaZbP4B3/7c17LV8G1ih/Fp++29JlubcsnGNMYxy6duR3M2d?=
 =?us-ascii?Q?CkGh5jUbEhDp5xl2l6MCI0Apej5yrMJblgHfmf51hO7C0MT2TP361T97InF9?=
 =?us-ascii?Q?5STMolOEpPnMq98yjhkkNwPpM2kOEwC9lgnKUFe8iISlBX/XkF1e8In8hwfk?=
 =?us-ascii?Q?igqGLMIo7zs7/J8Rtso9MinaHf1KB1hU/nQ11XABYE04wGkiKzU8M3IJ7E5M?=
 =?us-ascii?Q?I0oYsU6Mb96XZCVhE5+Q+lXECrX+tOdPPjvry6rijzEspfEjrm1sucY/nmOe?=
 =?us-ascii?Q?ESPXi5layd8ipn9xKTbTamIwkBCOILFKDpKJHk7XcQJLcPVuQKFmoKDAH3hL?=
 =?us-ascii?Q?A05/QywJM+0xaEfubYyUxVHLJN7IUyMqiv7Ifg5jNQTfArue7BjiZxgpEl88?=
 =?us-ascii?Q?AGC9de7TfdvXtJKnP5sC6t3b+dPYY1engnIohorHrqFY2rudsSu66D7JFsay?=
 =?us-ascii?Q?cFlmAoYfeFNHuBrI1zfQslRlRTUBZbWEIXd+WjGMVXmmXnzHXSy5Mv8e3npp?=
 =?us-ascii?Q?hYXL5QUwaGQLlqihMygoNb7oKsLqc+WYP/zlDsoVWT4194lipxFS58dMfF2q?=
 =?us-ascii?Q?+kZAyaIsRoThtywP0Lh9iZ+FCpW5KwAZJm6GOiiFBezeRE+uUU7QZH/AXJ7I?=
 =?us-ascii?Q?XOiiF+yh5Le3RJOgDggcs3kA8b2neiJ55wEev0mmT8KuR4S1jxdques7uZ7W?=
 =?us-ascii?Q?r2VYLiSg1iBdJb1FP6XVdg6hKQGou8fq6z5HUDP4Iyvk5FvD54biGixK0Du7?=
 =?us-ascii?Q?TtEcmRz6mgdRHxVxd931hR6VDkWAsGkVg7IA+kjTJSbYwvesJPIZK+eLfjcE?=
 =?us-ascii?Q?KA7b0bj3avf7XRFNas2/CZxh3NQi6o5Id1iVcxtdhFMMlQtnmECIH+ErIdO9?=
 =?us-ascii?Q?fPbuWQ/c4abjQWF9z+19yU9+ZugodCtC06wp+q7s1VwD9bYyt2jL/XaqI+fU?=
 =?us-ascii?Q?NJyIqDaYlzaZIo/0M6MHsNODajkdNk7S8aSyvWeaQ2v60x2eiB3DXe3NwPbI?=
 =?us-ascii?Q?lyY70KMswGNgEsWdbabbdwC+9lcIw4jljWWvjPTdCW99brRYeaN/ZZojVHn8?=
 =?us-ascii?Q?EUnP9MwXWnvB68tLjfYiolztju22nhTUi1VyiS6QqVQz19vGjJ+bZ4uJ23y5?=
 =?us-ascii?Q?3ASlCiFfsYrViC6tvaLq1PyjRelqy0LLS9oQuhe7Be4yg4Ogz79b3egRfEPI?=
 =?us-ascii?Q?c1T5IjuNWvY9cTgFh0x9fRS6koWUUQmASuqP8mImDYEvrGPMG/j7+3PeiGs+?=
 =?us-ascii?Q?szqjDB6HvnpOojnsJGmCzSCULLgeNIGhNjmmhq4Im71CR8ZCy5e0OFEbuRrt?=
 =?us-ascii?Q?Ir0R0NqzNg=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 19c41072-1901-4961-59c7-08df5497b3fd
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 19:24:24.5926
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dc0Ltd0FPTDlurzcVEhfsBMFP35Q7M7/SjWhXMKnprklnZR4IDJgMI+0eFYWb/+si3HTqiZfBPrwgq5tkWxh+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR21MB5539



> -----Original Message-----
> From: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
> Sent: Monday, November 30, 2026 6:14 PM
> To: netdev@vger.kernel.org
> Cc: Haiyang Zhang <haiyangz@microsoft.com>; Wei Liu <wei.liu@kernel.org>;
> Dexuan Cui <DECUI@microsoft.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>=
;
> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>; Wei Hu
> <weh@microsoft.com>; Konstantin Taranov <kotaranov@microsoft.com>; Willem
> de Bruijn <willemb@google.com>; Simon Horman <horms@kernel.org>; linux-
> hyperv@vger.kernel.org; linux-rdma@vger.kernel.org; Hamza Mahfooz
> <hamzamahfooz@linux.microsoft.com>
> Subject: [PATCH net-next] net: mana: add UDP segmentation offload support
>=20
> The hardware segments both TCP and UDP. In LSO mode it takes the L4
> protocol from the parsed header, rewrites the IP total/payload length,
> the IPv4 ID and the UDP length of each segment, and computes the L4
> checksum from scratch. However, it reports a non-fatal error if neither
> the TCP nor the UDP checksum offload bit is set in the TX OOB.
>=20
> Advertise NETIF_F_GSO_UDP_L4 and, for SKB_GSO_UDP_L4 skbs, set
> comp_udp_csum instead of comp_tcp_csum and seed the UDP checksum
> rather than the TCP one. Everything else, including the header size
> calculation in mana_get_gso_hs(), is shared with TSO.
>=20
> Advertise this change to the PF with the new driver capability flag
> GDMA_DRV_CAP_FLAG_1_UDP_SEGMENTATION_OFFLOAD.
>=20
> Tested between two Azure Standard_E372is_v7 VMs on different hosts,
> where the MANA device is the VM's only network interface. The changes
> below are relative to the same kernel with tx-udp-segmentation turned
> off.
>=20
> udpgso_bench_tx, one sender pinned to a CPU, 61600 byte sends split
> into 1400 byte segments, median of three 10 second runs:
>=20
>                  throughput  CPU per byte
>   IPv4                +307%          -84%
>   IPv6                +348%          -84%
>   IPv4 zerocopy       +498%          -80%
>   IPv6 zerocopy       +190%          -79%
>=20
> CPU is the user plus system time of the sending process. With USO a
> single sender is no longer CPU bound. Its throughput varied widely,
> both within and between runs, but its CPU time per byte did not.
>=20
> With 8 IPv4 senders, each on its own core, the total throughput went
> up by 432% while the senders' CPU usage went down by 51%. With the
> default 212992 byte send buffer, a socket can only have about three
> such sends in flight, so the rate also depends on TX completion
> latency. With net.core.wmem_default raised to 4 MiB, 8, 16 and 32
> senders all came close to the VMs' network limit, with 604% to 656%
> more throughput than software GSO.
>=20
> Uploads with msquic's secnetperf (which uses UDP_SEGMENT):
>=20
>                  throughput  CPU per byte
>   1 connection         +39%          -48%
>   8 connections       +104%          -56%
>=20
> IPv6 results were similar. Sending without GSO is unaffected.
>=20
> NOTE: netvsc does not advertise NETIF_F_GSO_UDP_L4. On VMs with
> accelerated networking, where traffic goes through the netvsc device
> and is then passed to the VF, UDP GSO packets are therefore still
> segmented in software until netvsc supports USO as well. Where the
> MANA device is the VM's network interface, as in the tests above,
> this patch is enough.
>=20
> Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>

Looks good, thanks.

Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>


