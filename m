Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.89
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107879;
	b=lV8CcwftEX9fbYfmSlKA2uaS9etO8TwtVzwXiuB4j+YvbOpwBxx3l6EF0hJ1BXzWUuxF
	 r9fQ663q6tMdlRHG4+kvIaU8AJvdFcBYw39xpQhAZAEISQ+FDuig41eKP+U4q63cOrw/W
	 NKrDqecn7rwfKbFhP/0GfgSo/ZGzJ0WxmpRS/qdMiJ5h7KI+tegxA3n34OhzIRmBw8T99
	 kaaIVZv96LlR6aqgKsxlVtdLxY5RGxJRwMv+GtnPpazEOvdPr1Dr+5rkmHNK6X1/ZOswa
	 4jpdx2Io0LeBno/k8Dr1Ke3WIdo6Zf9FkQuYBosjmMGHdFDG/PIof16W8Xr9UUOqiDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107879;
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
	bh=VP56lQyR5u7Yodna8VlOUkHTNtGe+37DPXA+eWBbcNs=;
	b=xZogOsPEICIWzsp5huSF6gCwyErKRCjcS6ebnHyj4Kbv+q/l9FfwBvoq4NtstHFRcWKe
	 PX2/XBrQXsM55BzuYXd2w0evyAeggPMlNaOU8HKX7SQKsn2jJWTy4x6MEG9/NTBEETVj0
	 1wMFCEtAQTfTm2TecLVgE2K1gUoH7nm9uUs2szDs0H6ZrFb0m+Wq7K01jCXU0FbCXG6Hs
	 bxq+tB+oOhI86gjS25UZ8JkAjSANkS3+G9s1RQ80Iqu6leB0jhHh4RJVD5yllpIYou7Wo
	 /nnPodChQaAzdinzGVkOJem2fkpy289FG/VxxrwOy+yGweS7Gj8pGIUDuFh4dNf2VoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=OQmzbVOg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.89
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023089.outbound.protection.outlook.com [40.107.44.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF240606A68F;
	Tue,  1 Dec 2026 06:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF240606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=OQmzbVOg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ieMcS2oEdsmfzCScic4kuR5AJSWcHzgzokfGFYSVh+z7TWhwDBG7LEaVrPgl3U1o/UdPb0sCZXoEjNvjZjYn9JWmjzEK9FcYy4vvU+YUoOEuiIrEiW9AA/QpxfPo9J8fWQO3RqghGhod+GLa0flAz6WKjk40q5FfDf6Csx+ooCEzcFzfGAj3RCY+rqwk93tqbQVAKLjh4+rwwXnURzcoLnP2iJV8FNtF+ekauKVG3JJWbHzfPwa08ak7o9CYVAmiZcXezmd2YjOkQ12PcqemBd9gqZnPvbp11CxRXgEacUiCga3852YFqH46MSRdGenpCfl80UizPVRxby0o4DsC+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=VP56lQyR5u7Yodna8VlOUkHTNtGe+37DPXA+eWBbcNs=;
 b=rrLDsKG1xUHzEG+/cLV3eZv7PHDPvNxUqCXvHbkl8adrXHorAE4c7nvJM4Q+rBTiW9cj7xaK08G4JD8UokvgaxK8hJAzqszL3YvxvxN7A6qukNRyVho56oaHvRDsdu+QjeulvI9pn1lYh7p+IJUkOdv3xvxvvhbyX7gOJoFJ7FgXBbNey/OLdvqj+zM8251DM6UtFVpLkLyMbzJBjbB65uKch8lc7rpgvkaHxkWRiAOsrUyVEeNc4vLkwaReLXxjyFFvihjncaxgqjPRasOaGQQTP01Jpy6uurVY5j5R/+REN8sEC52YZTa/EvXvEyTBBUK9VQ47h6bQ9wGxLbdAgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VP56lQyR5u7Yodna8VlOUkHTNtGe+37DPXA+eWBbcNs=;
 b=OQmzbVOgL9mDCVJn0pr5PPZ8vPUcL1tQufxy3a8MmlA5hjYwENZY3zLvDe8EM964TCRXF3GlnxoCtf1EADpQpXscecynpzoe0SM77w2LaYI/PMWtbVAqi2cmVYgA6MHMHfuRw0BCHjRYGoBeM2JirUa28WkXp8aOGznaey/wSOc=
Received: from SE3P153MB1848.APCP153.PROD.OUTLOOK.COM (2603:1096:101:340::5)
 by SI3P153MB2006.APCP153.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 1 Dec 2026
 06:51:14 +0000
Received: from SE3P153MB1848.APCP153.PROD.OUTLOOK.COM
 ([fe80::8f4e:575a:4706:a56e]) by SE3P153MB1848.APCP153.PROD.OUTLOOK.COM
 ([fe80::8f4e:575a:4706:a56e%4]) with mapi id 15.21.0709.002; Tue, 1 Dec 2026
 06:51:13 +0000
From: Wei Hu <weh@microsoft.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>, Wei Hu
	<weh@linux.microsoft.com>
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
	<mawasthi@linux.microsoft.com>, "edumazet@kernel.org" <edumazet@kernel.org>
Subject: RE: [EXTERNAL] Re: [PATCH net-next v13 0/5] net: mana: concurrent HWC
 requests
Thread-Topic: [EXTERNAL] Re: [PATCH net-next v13 0/5] net: mana: concurrent
 HWC requests
Thread-Index: AQHdgUkMI4sBUmalHEGOorL9YQBVd7dHkLWAgAAtFbA=
Date: Tue, 1 Dec 2026 06:51:13 +0000
Message-ID:
 <SE3P153MB184885B4DAF9112D4D84FB1BBB4D2@SE3P153MB1848.APCP153.PROD.OUTLOOK.COM>
References: <hwc-v13.ab4ca86c3bf24a51ad8a84cc8a0220d1.0@linux.microsoft.com>
 <179609811780.3305.13441355847769906346@kernel.org>
In-Reply-To: <179609811780.3305.13441355847769906346@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=d7109d01-c8e9-4ad2-9777-afefffd088df;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-01T06:49:58Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: SE3P153MB1848:EE_|SI3P153MB2006:EE_
x-ms-publictraffictype: Email
client-request-id: 832abc88-6612-451f-9247-2f71917ece9d
request-id: e4a30972-249d-40ef-8f4a-08df4f777da3
x-ms-office365-filtering-correlation-id: e4a30972-249d-40ef-8f4a-08df4f777da3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|42112799006|7053199004|38070700021|56012099006|261026121527099003|10067099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003|7146999003;
x-microsoft-antispam-message-info:
 AgEUt7pQ/PKHks+Yz+wAq0j+0yJqN2fquiNr6r1MNLpHU5670XOQceDp8xlVSxXxsi/B7tpDt3AM0/d6ZGjPvJ4NqGMMp7/0BCWIzPrbOlKu22OTs8NM/lhdKaACYRlrqn9jgmxpjOgfsKP+DIIxEOUdnazUhHN/0jrKnhb3KPR9WbpRnJ7vkF4Je3vg54LFer0LhwY6c57udCihkBCICBIxzx8VXkdu8K0AArXZmmJxADize68SwBC614L6T8tbfmCyl2SoQ4WVJiRyCdaffIi+qDCLvNbqTfGYVUBBBarbJioC9fF+XGC54pdvyfw1Fq3StGNSLP2H/58fVKW/a++E2c+g1McGhvGyBu5B8r7tTH55lqLYmPDJcSo+lp/Bk/jhbKPfLOhoQV2TBfobYI3isUi65KzM1oLBgbkSCSi33X+FYSvJCYRA/3qYAJDvmtQuteIjXbMs6nvi0vjfc9GU4XdLmyJ2Ch47EUbJyZ2879IfYpMvxSI+i/LRdRt88DVIBbT/s6N8LxpkCCuMPWJWhaUkRrNU3CIQSR1OO3TNu5DORUqFaxEN2u0z3fJPAAc3MUfdFXmdVGOJPyD7xO/0yKuN/SKMFMPAcis+9dlTWVdTuS5euufnFKI8H1QsUkIpXy83v9kswUEEh8Pkt3X/9Ubdxo0rC7LkVpoS1MWSG4FTv7n+uqPeIQCUKghEMaFT2aLDrfLlEyEDkHQ5a0YZqMwilrOZEsAsRXqcBUA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(42112799006)(7053199004)(38070700021)(56012099006)(261026121527099003)(10067099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SVFBV3JBZ2R0YjNFZm50M0JWUHdnMkJMWUQvQXRESDJEcW9vNWhnZ2xYOXJu?=
 =?utf-8?B?S3oycFlKNGI2bldJcWdudHJESTVlcGhzaSs0MyszT2ZqcjBIUDkwdWkwK0Ir?=
 =?utf-8?B?d09qY1RkUTNraGdjY0hMVU54aG1MV1lGem9lek52OEFNMTk1aXc3bEcxa2xH?=
 =?utf-8?B?TUxYSXlvc3NvVjl1eE1WYXZFVklqcWptL3J0SnFMcm8yRFZlUjZRVGtIWDVZ?=
 =?utf-8?B?WVFQOEVBbVcvVnVHUUdhbERkeFp1MWt4NnRKeklYZ0xuVnZaNlVzT3JvRVk2?=
 =?utf-8?B?TWVJdnMyMVNpdFhwbUo3emhkK2x2MVVXcEhsSmh0a1BIR0ZOZnRCeVJucUhk?=
 =?utf-8?B?MXdpWndzZWlEVEMzVUlodjZOS3FQN3ZrQmFhWFNZaTFXdktscXo2SlVvWHFr?=
 =?utf-8?B?OUsxcDNyV2NEaGFZcnVITkVGcENsV1RlVDFNY0tFcnkybjMrWmpWY3VSMnYv?=
 =?utf-8?B?bUFZVUFOV2xRT05Id0w5QVA0cE5lbFEwSlVSdkFxdWt1S0ppcDFNbUwvREgx?=
 =?utf-8?B?Y3FQMFJNUEhST291bUFrU3hSMVF2M3RiMWZZNVNZeGNxbmFNYWlIVG1hYjZK?=
 =?utf-8?B?ODdNRDlSb0RXb3BoU2hHQTFMamtTMmgxQmthVGFBWGNwcmFyMDJoUzFNb21y?=
 =?utf-8?B?aE9JQUdON0NxYlQxQXZVSHorRWVzMVpPOUUzOTJWWWwyVDJ1VHNHOUo5YnVE?=
 =?utf-8?B?OGtDVUFqeVpoOW00VGdsbGVqa3ZMSE53SWlOcDVVbUdpcGJhUndTYWlWcjJV?=
 =?utf-8?B?WWdkZkcvbGhMRENpWmplYUpUbENiaW5IKytaS2xkbWplNjNSMUNaQ1N4b0JH?=
 =?utf-8?B?ZmIwOVBlVnMxZlRoNGRwMmJPQ2oyUWJhL2ducHhoN01kTXNjV1piZm9xNHBi?=
 =?utf-8?B?T1lSMTY0Vm5XbVVKR0dqQURDRitxTm05aVBRSjY2OWxVbHRZcTZoKzZSdXo1?=
 =?utf-8?B?ZU9FVmVnYlFXUEcrT3pSZDJ3TGl2MHQrQlRqcVFzWHN2NVVsVHFacXJKY253?=
 =?utf-8?B?ZEN6RWtWMW1MaGxwanhYQ2R6bkZESVJMUVRkN3YyY25zUUdsdVBzbXM5Yy9h?=
 =?utf-8?B?ZGdlRmFTYkN5aGFQSDZEOVZzcEx1N25wWjlIREo2bDRzK3h2UU5ZanUyZjVp?=
 =?utf-8?B?NGVPaTNPVG00SS9FdWdCdG0zd0NBMks2eFJGMDJoc0planBiQ3hSbDBIN3By?=
 =?utf-8?B?NFNVUFN2NCs5NW1BdnVZWTZNaGM4Q2ZzaEJxbytDclgwa0JFVWZuODl4T01U?=
 =?utf-8?B?RG5Ua0xMcmt6bXdZZDI0NnNyQkNWZHpmVkhCRENPTjBjVjFrajNzbFlSMkln?=
 =?utf-8?B?UTVBVU9YNjFlbkdCSW51Q2hRekwreXBWUEQ2N2VWcHJSWGZvL09aV1d5Rk91?=
 =?utf-8?B?YnJoK1RPQVZ3UHJ5U2dtcTg3SVh0eUhQM3ZEMHZzSXgyNFZnamt3TGxmMUla?=
 =?utf-8?B?MFBnVGJFUS9zUk93RUNnb2k2ZE5aUmc3TzRBS3F4S09qRG9RQUtaSHhiQnlL?=
 =?utf-8?B?NEZMSnNCQVdENktNSW51MzhaZFByRGJacys2WHBLQ0p0bTJWeFRPUEdtYUxa?=
 =?utf-8?B?dnRHR3FjUlUzaTlQRW9aYkhJU3RGQ24zaWRjS1lRVHBsMXMwNEdCUEI3QzRK?=
 =?utf-8?B?Z0NQNTIvcHZOVnBWR3BoMkF6R1JPbEVKSmQyQjlCQXJ4Y2cxYmNRWDFzV1pt?=
 =?utf-8?B?S0tTQXFzZ2Y4OUpnY1drV3d0dituby9SWk9PVmhVY2UrUUhLY1NTeHZ6aTlJ?=
 =?utf-8?B?YnNlRmJ1YU9GK1V0U0VWbUp4ZFhVTzRLTTdzYzhuMFFjN0NxYjdXRTJ6NDhv?=
 =?utf-8?B?Nmh1cnV2eG1HYndvL3M2Y3g2VzRvRVJibEFIbjh1bDZBSEFscDRJUkV0RWFU?=
 =?utf-8?B?M1IySkdmN09OM2pMeGtCN2VPUU1XQmZ2RkFlaU1LM3FaUTJMSW9pb1JteGFr?=
 =?utf-8?B?ODFQcGllbkR2eWpPcEhuRjZsTjN5dW5EOUY3cU93TWk4OVJvNnV1QTBRejhJ?=
 =?utf-8?B?Yjl6Um9JSk1WcU5UN2gwUTROL091RWpXOWIwL2tZMFJ5dGhqVkN6enF6aHcw?=
 =?utf-8?B?N293eWtsNCtBaWJBbEwwWFpJQ3B6VFBrRktxdGttSnRLSHl6MDY5Mi9hTVZ4?=
 =?utf-8?B?WG5wbnpVUE9PMEorKzBFazdsOE05UGpURk5qdDlyb2dMMVFtUFJKSUpEV1Vh?=
 =?utf-8?B?bUhQdjZFN3pZMjVJUEJTNyt3S0kvcnJOU0ZhM3NTcW9XNWZQZktIWHErVS9S?=
 =?utf-8?B?Wi9tSjdhM05sMUs1UTlVUXpyUURMOW9BSTZXKzlrY2JwYmxKQnRXcVh0M1pD?=
 =?utf-8?Q?ZWWdVAdna6gBV6sd1u?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SE3P153MB1848.APCP153.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: e4a30972-249d-40ef-8f4a-08df4f777da3
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 06:51:13.7194
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X4QUlnZs2/VBFFuIr5P03AePkOaFvg0unfqwXkHfv5aOs/nppKJzFkYDKGEvpApvV/dBhlT+zDi3hZIDz6jeBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI3P153MB2006

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBuZXRkZXYtYm90K3NpbmZvQGtl
cm5lbC5vcmcgPG5ldGRldi1ib3Qrc2luZm9Aa2VybmVsLm9yZz4NCj4gU2VudDogVHVlc2RheSwg
RGVjZW1iZXIgMSwgMjAyNiAxMjowOSBQTQ0KPiBUbzogV2VpIEh1IDx3ZWhAbGludXgubWljcm9z
b2Z0LmNvbT4NCj4gSGkhDQo+IA0KPiBUaGlzIGlzIGFuIGF1dG9tYXRlZCBtZXNzYWdlLiBUaGlz
IHNlcmllcyBsb29rcyBsaWtlIGEgZml4LCBidXQgaXRzIGNvbW1pdA0KPiBtZXNzYWdlcyBzZWVt
IHRvIGJlIG1pc3Npbmcgc29tZSBpbmZvcm1hdGlvbjoNCj4gDQo+ICAtIEhvdyB0aGUgaXNzdWUg
d2FzIGRpc2NvdmVyZWQsIGUuZy4gaGl0IGluIHByb2R1Y3Rpb24sIGhpdCBkdXJpbmcNCj4gICAg
ZGV2ZWxvcG1lbnQsIHN5emJvdCByZXBvcnQsIG1hbnVhbCBjb2RlIGluc3BlY3Rpb24sIExMTSBv
ciBzdGF0aWMNCj4gICAgYW5hbHlzaXMgdG9vbCBzY2FuLg0KPiANCj4gIC0gV2hldGhlciB0aGUg
aXNzdWUgd2FzIGFjdHVhbGx5IHRyaWdnZXJlZCwgb3IgaXMgb25seSB0aGVvcmV0aWNhbA0KPiAg
ICAoZS5nLiBmb3VuZCBieSBMTE0gYW5kIG5vdCBwcm92ZW4gYXQgcnVudGltZSkuIElmIGl0IHdh
cyB0cmlnZ2VyZWQNCj4gICAgcGxlYXNlIGluY2x1ZGUgdGhlIHN5bXB0b21zLCBsaWtlIHRoZSBz
dGFjayB0cmFjZSBvciBrZXJuZWwgbWVzc2FnZXMuDQo+IA0KPiAgLSBXaGF0IGhhcmR3YXJlIHRo
ZSBjaGFuZ2Ugd2FzIHRlc3RlZCBvbi4gRm9yIGRyaXZlciBmaXhlcyBwbGVhc2UNCj4gICAgbWVu
dGlvbiB0aGUgZGV2aWNlIChhbmQgaWYgcmVsZXZhbnQgZmlybXdhcmUgdmVyc2lvbikgdXNlZCBm
b3INCj4gICAgdGVzdGluZywgb3Igc2F5IHRoYXQgdGhlIGNoYW5nZSB3YXMgbm90IHRlc3RlZCBv
biByZWFsIGhhcmR3YXJlLg0KPiANCldlIGZvdW5kIHRoZSB1bmNoZWNrZWQgSFdDIGRvb3JiZWxs
IHBhZ2UgaW4gcGF0Y2ggMSBkdXJpbmcgQUktYXNzaXN0ZWQNCiBjb2RlIHJldmlldywgbm90IGZy
b20gYSBwcm9kdWN0aW9uIGZhaWx1cmUuIEluIGEgdXNlcnNwYWNlIHRlc3QsIHRoZQ0KIGRyaXZl
ciByZWplY3RlZCBhbiBpbnZhbGlkIHBhZ2Ugd2l0aCAtRVBST1RPIGJlZm9yZSB3cml0aW5nIHRv
IE1NSU8uDQogV2UgZGlkIG5vdCByZXByb2R1Y2UgYW4gb3V0LW9mLXJhbmdlIHdyaXRlIG9uIGhh
cmR3YXJlIGFuZCBoYXZlIG5vDQoga2VybmVsIHRyYWNlIG9mIG9uZS4NCiANCiBUaGUgcmVzdCBv
ZiB0aGUgc2VyaWVzIGVuYWJsZXMgY29uY3VycmVudCByZXF1ZXN0cy4gUmV2aWV3IGFsc28gdHVy
bmVkDQogdXAgdGVhcmRvd24gYW5kIGxhdGUtcmVwbHkgcmFjZXMuIFdlIHRlc3RlZCB0aG9zZSB3
aXRoIGEgbW9kZWxlZCBQRjoNCiBmb3IgZXhhbXBsZSwgd2hlbiB0aGUgUEYgZGlkIG5vdCBhY2tu
b3dsZWRnZSB0ZWFyZG93biwgdGhlIGZhaWxlZA0KIHByb2JlIHJldGFpbmVkIHRoZSBxdWV1ZSBt
ZW1vcnkgYW5kIGRpZCBub3Qgc2NoZWR1bGUgaXRzIG93biByZXNjYW4uDQogDQogV2UgYnVpbHQg
dGhlIHBvc3RlZCBzZXJpZXMgd2l0aCBHQ0MgYW5kIENsYW5nIGFuZCByYW4gdXNlcnNwYWNlIGZh
dWx0DQogdGVzdHMuIFdlIGRpZCBub3QgdGVzdCB0aGF0IGV4YWN0IHJldmlzaW9uIG9uIHJlYWwg
aGFyZHdhcmUuIEEgc2VwYXJhdGUNCiBpbnN0cnVtZW50ZWQgdjEzIGNhbmRpZGF0ZSByYW4gb24g
YSBNaWNyb3NvZnQgQXp1cmUgTmV0d29yayBBZGFwdGVyDQogKE1BTkEpIFZGIGFuZCByZWFjaGVk
IGZvdXIgb3V0c3RhbmRpbmcgSFdDIHJlcXVlc3RzLiBUaG9zZSBydW5zIHRlc3RlZA0KIGNvbmN1
cnJlbmN5LCBub3QgdGhlIGludmFsaWQgZG9vcmJlbGwgb3IgdGVhcmRvd24gZmFpbHVyZXMuDQog
DQogVGhhbmtzLA0KIFdlaQ0K
