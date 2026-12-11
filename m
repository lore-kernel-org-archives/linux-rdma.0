Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993067;
	b=kSQ3pHlcND2NjVFys9dFe8QF/mEVSPPM8wRiD958dysXPUzIC+BlWyOSwAWYSwMdJrHe
	 XJyputzW/Sym07zKgkjQLzJcmiBH6nwjmAZvFD6kQLmZwRxDiD+onxc3falf2xqVj82UF
	 nA4XVHCKB1hVFKvClJau2gK6JR/M+sIyH5DGoDwSn+RXShrUSMls4CyUMTELJD+ReInNT
	 SNg2bo3q6ky0xVSA0YHMSHxg68fUk0VGsVbchE4cdhC68RvPqJI0p5NTzPofxdKzlz5FP
	 GvpzqyHcuYWJCRl/a1sEd1TRCBAxqwKEOc4nBE6nGW+wkDcnYwabBnVyLlUOlDPt3gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993067;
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
	bh=Z6QLofu1481GwMP+8iSar8vK3+vIvIwZlfnkSw8brho=;
	b=fsCi0VBvQrt1nWJyNXqAQaIBzq27Y2l6fTGckILzYElg1bMi7JA52nmZ7fitsEdJVT1h
	 7NGTflQsY5/lU/SDzqeV2TtbN5lLVjYp2oHD2IW3D1Qc8rfY4I9EG8Qd3N1lOB1fcJtMD
	 MN08GfIybjtiQZ6WVJONbZTxi9tiLyvkyh3JYSDjTjyteuJ6hbG+4lV+iBZ4Cyut4INmD
	 WxOfzwi5UiNJO+hFtl2pD1GXKafPWAQJkvTK47D8HTlVnTeGmljfZNmOlKseFTPWg+uKs
	 RdndlWdutXDR4sVVh5cWZYfJ3nZmJ7VRjrmGDUtipC70kcJYs4IV1XcimpT9HSDpsyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L+81l6NI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.53
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012053.outbound.protection.outlook.com [40.107.209.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0244606A32E;
	Fri, 11 Dec 2026 12:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0244606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L+81l6NI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s2R/NslGIbQI/0bAJw2R+N8urk4VYwk/eweEBvxD5bLep72H7dFy15hDqzwequv+HbTVzSv19lRF7rPJqcS2CkkUMYa5ld3fF6R2Zaqg3g/IkN8yFLu14amDV5y3UecxVnmKXBxNP1qgpI+3ck/K7y6sszg/adnY4IRrsUL1W49p8VBJMrJu6kq3ef0SYqbnGXI4esh1nJCqb0KlXWwkRRAEf8Xp7k3XH4G8XJ8cN/8253l3LQcCOLQrKZl9c8wgLaBvxRESE0D+1sWuV7pm4AcF4u/lqAyvfiE86VlwbeGEwalC446EUKeOaTHXl2LR+l4kZYXHP/qkD+0/aB6Vzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z6QLofu1481GwMP+8iSar8vK3+vIvIwZlfnkSw8brho=;
 b=w4/UiSYTcWZY9xD7KpSmA48pRlFNgB2lRBh+o6qCBq+EFqY8gIdLQXhwwg55+oy1fzNzWHqoxs4pTQVWsbn4rqOnLFB+riEddKOU1MOfhJP707gkKTfzkug0rwYQ8/SfWBKuri7aYtnnxWE8sqiKpkP2sqt5QKFUPC/EFKDL3f5qOt4aMQLhRtiyT54/lBg5ayHqriKnOJHj3BrJZDQWdmqOuCwYhR7/J+gRSVrMUNikDApXHA17r3MVI8s6o+NOKSiECjlMQRqNQ+DlGRsOtH5ChuOCoykrSvWyO/7/v0qZjB3lNZJiPGrLG8Z+Wmi99S976trMZv543hq5DgwjXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z6QLofu1481GwMP+8iSar8vK3+vIvIwZlfnkSw8brho=;
 b=L+81l6NIscsLleHyzPzWCfbfB5lA8Pz9R4Q/R5UU7QHS2vRL53hbVb/9ciKx1HhcXhLJCjlXVQeD61wJqDQjmhttPZiPWbFNL+IN/pyXjUJFkpPKTcc7djIGUL7qxrj3w1i22dJn677hRbEqWFN993/f0SEBc1gJxkarawBtS0m8lcz8nPoxBqvVpGz8YfYlT1yCpVWV1RyI5SYg8fLYtf3key7bHa/Z1fFTQkyU3pkQgrZLTVliBAo3CRgFr4wXX1ppGIEotLB8Pq1HBNpAGVXP8MvhawY1DRPAc26tzGhkpqMjnLP257cDyVkFKCc9iMgweS/fOtvwmbSen+cOtA==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by SA3PR12MB7951.namprd12.prod.outlook.com
 (2603:10b6:806:318::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:44:21 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 12:44:21 +0000
From: Cosmin Ratiu <cratiu@nvidia.com>
To: "dimitri.daskalakis1@gmail.com" <dimitri.daskalakis1@gmail.com>,
	"davem@davemloft.net" <davem@davemloft.net>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "hawk@kernel.org"
	<hawk@kernel.org>, "leon@kernel.org" <leon@kernel.org>,
	"john.fastabend@gmail.com" <john.fastabend@gmail.com>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"ast@kernel.org" <ast@kernel.org>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, Dragos Tatulea <dtatulea@nvidia.com>, Carolina
 Jubran <cjubran@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
	"daniel@iogearbox.net" <daniel@iogearbox.net>, "sdf@fomichev.me"
	<sdf@fomichev.me>, Saeed Mahameed <saeedm@nvidia.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, Tariq Toukan
	<tariqt@nvidia.com>, "kuba@kernel.org" <kuba@kernel.org>
Subject: Re: [PATCH net] net/mlx5e: Hold netdev instance lock for XDP features
 on profile change
Thread-Topic: [PATCH net] net/mlx5e: Hold netdev instance lock for XDP
 features on profile change
Thread-Index: AQHdiOoUgSU3vd89T0O1o5wcUQjz47dXyNMA
Date: Fri, 11 Dec 2026 12:44:21 +0000
Message-ID: <d6fc26c9afca8d4d7d0dc97a3c2775ba063a47e8.camel@nvidia.com>
References: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261210210429.3191091-1-dimitri.daskalakis1@gmail.com>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|SA3PR12MB7951:EE_
x-ms-office365-filtering-correlation-id: decc165f-6d7d-4106-c809-08df57847ac5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|6133799003|261021123027099003|261021135927099003|261021121427099003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261026121527099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 Gki4TCaV1i1oMvpH+vFUEuEXuUfikK5AMiqVefM5d8Gv7DJZvdc4wZDpbuYUglgLN3EeEmqItWUhIBq+SYcDAMcg5cfqMkxD6bgYAxOVT3fvkUUOlQXcaD3lpRjJgizRuBvgqYhhlZ21RyCRfixP6udkc+WKcLgvrpUqy0lSPRBdh3SOCfkDWmkWAZ3ZrZru/6MKpFj6Y+63QhBJ7bLxXITnHsqqIFPhkPwbXdRwkEx3op+AYLI215DY7zsHkxcZLxtjDEvY2cPKaQOMDEo7VJeXLXU6XFEK8gzvkAzTgDu1HgPeQe/jS0aZZomq781CFYPxYdSNcghBgTsqhh5XFpqKDBDYWgtc+SEMViHZLrHANvj85DU9NWETI9/VhJr5t+Eec4Lj6tHTaG1K4DsrnTALIzXg/Jbg11qtnPlNjhRdi9ftSc1XlrslWSHD1UBvLn4mGWg7oNISK+I+71gM5zjtzW12db2N/tScKNcWRfVP0j2FOc+Vcr30LGPY/s4PRRACLZpkOUU1OR5elNAoKlCgK5BxmwSezB1npPaJ6EP2WyKpk1ANE+PijNF7cIPZjkH5Gq3iIMOewJ0cLtWVi+TfAWK28sXBNm2E90kNBtumVENRv/JvlVBaPbuqly876feKnrExFvNahFiOV8OMWzdko0QQS1/scTxCOiNbNdXGla+907sTXq/czMNtwnOoMzusli6xvzD/pzKVfnueFXh241nxoQlor45jwr0FB/k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(6133799003)(261021123027099003)(261021135927099003)(261021121427099003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aW9pUVFGcUJEcnZvWWhxbE9iaWVYdGV4ajZEdmFJemc5czVLZFllQnBZRUVM?=
 =?utf-8?B?Q2xMMmEva1RNT1ZxdjlWSkYwS1VqTmdRVk0wTDFDdXBzbGU2bThaeDlQOEoy?=
 =?utf-8?B?ODVHUExjb1FDQmIvRVd3blJWSFE5WFBRM0lpWUtVNHdkRmh5NmxVNGREbUUy?=
 =?utf-8?B?RVd0QU9lUG91Y1NqMG5kNXFPMzZTUmxBZVF5L1VISXVRYkovZkxNdlpKa3E4?=
 =?utf-8?B?bkFrMXJRcUM5aG9vM1lWZXJqSkcwdjlBWU5MRTFSOTI5UU5DYkpJMTlIeUh4?=
 =?utf-8?B?RG5qUUw2WkVJSjIySmZMZGJ2WWhZNE9wNURjOC9vU2s3SE5yVk1hck0vTW5Y?=
 =?utf-8?B?cXN5anprbEJhRllrbUVVamlsL1VWaW15OGErT3A2NzFCbHZGZnhlbnBFU2gv?=
 =?utf-8?B?Y05IRW4yODk4UWZvSkR5UHR0NFJISUhPMmthWWZwcS9SMi9VcndUWEpwV1hP?=
 =?utf-8?B?WkJuQ01wa3NwcVJTWGZNcTVmbS96UTRWRGNDd1lhSTlIY0ZKUlBoR1BYQjA3?=
 =?utf-8?B?d0xmYXFoNlJjUFpuempadUVyZ25SdE5Lb0twTjBNZSttYnNlcFJHZjdWZk9H?=
 =?utf-8?B?M0ZDbXl6SjB3ZHlIOWg5dCtRVU1pNGg4blBjMDQ1RzVWVCtQVnJIQUpyUjly?=
 =?utf-8?B?UFJuREFxa25ZTVVETW1ZdG9SV0F4QkxVOFJwWTViSS9oZWNYbUUvTklWWCtk?=
 =?utf-8?B?czhGRVZRencxRzhTdnZOV2d2elIxOEpHWUxoYlpnbmo4a1Z2TXNzN2ZtWmxv?=
 =?utf-8?B?ZkRqMFdwaUw4WmNtK1l4OHc5S01KQWpJVUNPYTRueGlHRlJUY3c5SDArQ1Nv?=
 =?utf-8?B?VzBTaTFsUXVta01YdE96aGo4VUk2aDRuK3I1MXptZ2NFRUZzbnliT1B3VS9w?=
 =?utf-8?B?TjJ4YW41OUhKWG5ETllnZVVLVEl6bStkak9FN2lmN1dmbHFaMktBb2tzQjJq?=
 =?utf-8?B?MWRxVk9Fd2ZWVENPSlczREZZcFlWNXdHeW1SZHowZUZHRjZOclNDRVZ6Wmt6?=
 =?utf-8?B?OElpTVBRNEo2QjIyREh4NElubEZOYU54SkRTdmh3QU8wV3ZxOGpMMHdhYXNG?=
 =?utf-8?B?V1ZuQnNUSFhBQzJDeHJTa2RKR3NoQzE3MTBYNnNHTFFVV2ZSQVJHMWtzK3Ro?=
 =?utf-8?B?aEg1dnVvT1hIRFhaSnhpS3htWHBYVEdubE90c3NJZTB2RWJsbzdDNUViSzlV?=
 =?utf-8?B?ZFE5djZPV01pSHpWekdpQzdtcndXWEE5eXBma1V1NllZVlU1dXRORWwvTmc3?=
 =?utf-8?B?TlhQUVZ4Wnc0cUVCbCtTKytKQmoxU0VlY1FSQldJZVUrSDhNV2xrUW1RZExr?=
 =?utf-8?B?NTBBbVdYWmw1eUI3NTJ3a2Z2T1Nlb0J3SDBMd0hHNW56OG9rWFc0TGVOdmJw?=
 =?utf-8?B?eUtYY20rc1JDZnlnYWF1SG1sUjdIUTNjOERTYTF0STd6NE9jTUo3YUQ2S085?=
 =?utf-8?B?OVMwbllWMlQzcDlzMmliS2w2K29FTnpjZnhHcW9oOEJtVW1HRlNMZjE4WnFX?=
 =?utf-8?B?Z1VwSHMyT3ZBTVhncm9ycTdUaXFsMHFXSU5nRnM4SmVNME9GQ0RtZXQ0VFFD?=
 =?utf-8?B?RGpid1AyWk91a0g0QTFEajF5cHJMcU1YSWViczEyQ2hnTzZjRzE2MUJPOVEr?=
 =?utf-8?B?MHNqQk9VakkzbEpUN0NCMVJlenVaOXlEcXhqN3FqSkVFSWh3RnNtZm9nbVpv?=
 =?utf-8?B?S0JiR0VYT3U4MFloNzJ6SWpIdE5VV3cySWNXaTFJSm0rcUtMWWVxcG5iUklk?=
 =?utf-8?B?cDZwc28vbTRYZWlMM2R5Uy9BeWczK3U0ZUJZZ1R4U21mNDN6M1IwWjI5Y1pU?=
 =?utf-8?B?aGllY20yUm1XcHBWM3RHUjVOR2dVQ3V3WnI1YzVvSjBBZ1lmT3RlZ01VUTNG?=
 =?utf-8?B?Tng1K0xBRkYzenhiSmFFUWJsaFZYTXlFa3RSQmdFRGpjSDAvL3A5M3V5dGlB?=
 =?utf-8?B?MVJreWMvaTRTN0VLTEc3eWxCdjlyUGwyQlhUNldVdUlFRVpTZ1hyZmpBQmlB?=
 =?utf-8?B?ODU4aWwrZVh5S3RDazdnS0k3eXdMVzdQUnQxTWtyclprd0tsYVBNQU9vUTls?=
 =?utf-8?B?cTdKeHhVU0Nva2JSaW9mRWt0YnFQLzZ2Sjdlb1lJaWxLYnR1ZmsrV2EwTkRN?=
 =?utf-8?B?REw2eFRyeDVQZG01NnhBVFhYZWdGU0dYRjlhTWtBUmJHVFNRdjNzWXFMVFJn?=
 =?utf-8?B?SW1QY0JWSlB5RXdJZUcrR2wxZWNUUTVZeG9SdmQ5YUVRNitDMGdIMk9jcndK?=
 =?utf-8?B?Ti81WEIzTUhvakpldEc3MTlZaEwxOVEwTG1BdElmdGhpeFRZdHY2c2VXclhF?=
 =?utf-8?B?c3dSRFVQNG1CVVdZS3VWYnN5OWxQTFBUYmk5UUplSmViVFdTcXZQdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C4D96C74B564F64ABA150C4E62808BAF@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: decc165f-6d7d-4106-c809-08df57847ac5
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 12:44:21.6457
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Nv7J8yRL0iY+a1NoWdmSvCa28XISeEcddfWwQ7qYO19obPx4KrwX/0VtRJQCzR+8BtevL40aAa4PBdD0FKxyUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7951

T24gVGh1LCAyMDI2LTEyLTEwIGF0IDEzOjA0IC0wODAwLCBEaW1pdHJpIERhc2thbGFraXMgd3Jv
dGU6DQo+IEZyb206IERpbWl0cmkgRGFza2FsYWtpcyA8ZGFza2FsZEBtZXRhLmNvbT4NCj4gDQo+
IFN3aXRjaGluZyB0aGUgZXN3aXRjaCBiZXR3ZWVuIGxlZ2FjeSBhbmQgc3dpdGNoZGV2IHJlLWlu
aXRzIHRoZQ0KPiByZWdpc3RlcmVkIHVwbGluayBuZXRkZXYsIGFuZCBtbHg1ZV9uaWNfaW5pdCgp
IGFuZA0KPiBtbHg1ZV9idWlsZF9yZXBfcGFyYW1zKCkgdXBkYXRlIGl0cyBYRFAgZmVhdHVyZXMg
aG9sZGluZyBvbmx5IFJUTkwuDQo+IHhkcF9zZXRfZmVhdHVyZXNfZmxhZ19sb2NrZWQoKSByZXF1
aXJlcyB0aGUgaW5zdGFuY2UgbG9jaywgc28gbG9ja2RlcA0KPiB3YXJucyB3aGVuZXZlciB0aGUg
ZmVhdHVyZXMgY2hhbmdlIGFjcm9zcyB0aGUgc3dpdGNoLg0KPiANCj4gVGFrZSB0aGUgaW5zdGFu
Y2UgbG9jayBpbnNpZGUgUlROTCwgYXMgbWx4NWVfYXR0YWNoX25ldGRldigpIGRvZXMNCj4gcmln
aHQNCj4gYWZ0ZXIgcHJvZmlsZSBpbml0Lg0KPiANCj4gVGhpcyB3YXMgdmVyaWZpZWQgb24gYSBo
b3N0IHdpdGggYSBDb25uZWN0WC03IGFuZCBsb2NrZGVwIGVuYWJsZWQuDQo+IFdpdGggYW4gWERQ
IHByb2dyYW0gYXR0YWNoZWQsIGxlZ2FjeSAtPiBzd2l0Y2hkZXYgLT4gbGVnYWN5Og0KPiDCoCBi
ZWZvcmU6IFdBUk5JTkc6IC4vaW5jbHVkZS9uZXQvbmV0ZGV2X2xvY2suaDoxNyBhdA0KPiB4ZHBf
c2V0X2ZlYXR1cmVzX2ZsYWdfbG9ja2VkKzB4NjUvMHg3MA0KPiDCoCBhZnRlcjrCoCBubyB3YXJu
aW5ncw0KPiANCj4gRml4ZXM6IDhmN2IwMDMwN2JmMSAoIm5ldC9tbHg1ZTogQ29udmVydCBtbHg1
IG5ldGRldnMgdG8gaW5zdGFuY2UNCj4gbG9ja2luZyIpDQo+IFNpZ25lZC1vZmYtYnk6IERpbWl0
cmkgRGFza2FsYWtpcyA8ZGFza2FsZEBtZXRhLmNvbT4NCj4gLS0tDQo+IMKgZHJpdmVycy9uZXQv
ZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9jb3JlL2VuX21haW4uYyB8IDEzICsrKysrKysrKy0tLS0N
Cj4gwqBkcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fcmVwLmPCoCB8
IDEzICsrKysrKysrKy0tLS0NCj4gwqAyIGZpbGVzIGNoYW5nZWQsIDE4IGluc2VydGlvbnMoKyks
IDggZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQv
bWVsbGFub3gvbWx4NS9jb3JlL2VuX21haW4uYw0KPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L21l
bGxhbm94L21seDUvY29yZS9lbl9tYWluLmMNCj4gaW5kZXggMjI3Njk1ZGZhNTFkLi4zMGYxZWFi
YTA2YTEgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seDUv
Y29yZS9lbl9tYWluLmMNCj4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4
NS9jb3JlL2VuX21haW4uYw0KPiBAQCAtNjA0Nyw3ICs2MDQ3LDcgQEAgdm9pZCBtbHg1ZV9kZXN0
cm95X3FfY291bnRlcnMoc3RydWN0IG1seDVlX3ByaXYNCj4gKnByaXYpDQo+IMKgc3RhdGljIGlu
dCBtbHg1ZV9uaWNfaW5pdChzdHJ1Y3QgbWx4NV9jb3JlX2RldiAqbWRldiwNCj4gwqAJCQnCoCBz
dHJ1Y3QgbmV0X2RldmljZSAqbmV0ZGV2KQ0KPiDCoHsNCj4gLQljb25zdCBib29sIHRha2VfcnRu
bCA9IG5ldGRldi0+cmVnX3N0YXRlID09DQo+IE5FVFJFR19SRUdJU1RFUkVEOw0KPiArCWNvbnN0
IGJvb2wgbmVlZF9sb2NrID0gbmV0ZGV2LT5yZWdfc3RhdGUgPT0NCj4gTkVUUkVHX1JFR0lTVEVS
RUQ7DQo+IMKgCXN0cnVjdCBtbHg1ZV9wcml2ICpwcml2ID0gbmV0ZGV2X3ByaXYobmV0ZGV2KTsN
Cj4gwqAJc3RydWN0IG1seDVlX2Zsb3dfc3RlZXJpbmcgKmZzOw0KPiDCoAlpbnQgZXJyOw0KPiBA
QCAtNjA4MCwxNiArNjA4MCwyMSBAQCBzdGF0aWMgaW50IG1seDVlX25pY19pbml0KHN0cnVjdA0K
PiBtbHg1X2NvcmVfZGV2ICptZGV2LA0KPiDCoAltbHg1ZV9oZWFsdGhfY3JlYXRlX3JlcG9ydGVy
cyhwcml2KTsNCj4gwqANCj4gwqAJLyogSWYgbmV0ZGV2IGlzIGFscmVhZHkgcmVnaXN0ZXJlZCAo
ZS5nLiBtb3ZlIGZyb20gdXBsaW5rIHRvDQo+IG5pYyBwcm9maWxlKSwNCj4gLQkgKiBSVE5MIGxv
Y2sgbXVzdCBiZSBoZWxkIGJlZm9yZSB0cmlnZ2VyaW5nIG5ldGRldg0KPiBub3RpZmllcnMuDQo+
ICsJICogUlROTCBhbmQgdGhlIG5ldGRldiBpbnN0YW5jZSBsb2NrIG11c3QgYmUgaGVsZCBiZWZv
cmUNCj4gdHJpZ2dlcmluZw0KPiArCSAqIG5ldGRldiBub3RpZmllcnMuDQo+IMKgCSAqLw0KPiAt
CWlmICh0YWtlX3J0bmwpDQo+ICsJaWYgKG5lZWRfbG9jaykgew0KPiDCoAkJcnRubF9sb2NrKCk7
DQo+ICsJCW5ldGRldl9sb2NrKG5ldGRldik7DQo+ICsJfQ0KPiDCoA0KPiDCoAkvKiB1cGRhdGUg
WERQIHN1cHBvcnRlZCBmZWF0dXJlcyAqLw0KPiDCoAltbHg1ZV9zZXRfeGRwX2ZlYXR1cmUocHJp
dik7DQo+IMKgDQo+IC0JaWYgKHRha2VfcnRubCkNCj4gKwlpZiAobmVlZF9sb2NrKSB7DQo+ICsJ
CW5ldGRldl91bmxvY2sobmV0ZGV2KTsNCj4gwqAJCXJ0bmxfdW5sb2NrKCk7DQo+ICsJfQ0KPiDC
oA0KPiDCoAlyZXR1cm4gMDsNCj4gwqB9DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhl
cm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fcmVwLmMNCj4gYi9kcml2ZXJzL25ldC9ldGhlcm5l
dC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fcmVwLmMNCj4gaW5kZXggY2E1ZGE0ODYyNmY2Li5hN2M1
Njc4ZmQ3MGQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21s
eDUvY29yZS9lbl9yZXAuYw0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9t
bHg1L2NvcmUvZW5fcmVwLmMNCj4gQEAgLTg0Nyw3ICs4NDcsNyBAQCBzdGF0aWMgaW50IG1seDVl
X3JlcF9tYXhfbmNoX2xpbWl0KHN0cnVjdA0KPiBtbHg1X2NvcmVfZGV2ICptZGV2KQ0KPiDCoA0K
PiDCoHN0YXRpYyB2b2lkIG1seDVlX2J1aWxkX3JlcF9wYXJhbXMoc3RydWN0IG5ldF9kZXZpY2Ug
Km5ldGRldikNCj4gwqB7DQo+IC0JY29uc3QgYm9vbCB0YWtlX3J0bmwgPSBuZXRkZXYtPnJlZ19z
dGF0ZSA9PQ0KPiBORVRSRUdfUkVHSVNURVJFRDsNCj4gKwljb25zdCBib29sIG5lZWRfbG9jayA9
IG5ldGRldi0+cmVnX3N0YXRlID09DQo+IE5FVFJFR19SRUdJU1RFUkVEOw0KPiDCoAlzdHJ1Y3Qg
bWx4NWVfcHJpdiAqcHJpdiA9IG5ldGRldl9wcml2KG5ldGRldik7DQo+IMKgCXN0cnVjdCBtbHg1
ZV9yZXBfcHJpdiAqcnByaXYgPSBwcml2LT5wcHJpdjsNCj4gwqAJc3RydWN0IG1seDVfZXN3aXRj
aF9yZXAgKnJlcCA9IHJwcml2LT5yZXA7DQo+IEBAIC04NzIsMTQgKzg3MiwxOSBAQCBzdGF0aWMg
dm9pZCBtbHg1ZV9idWlsZF9yZXBfcGFyYW1zKHN0cnVjdA0KPiBuZXRfZGV2aWNlICpuZXRkZXYp
DQo+IMKgCQlwYXJhbXMtPmxvZ19ycV9tdHVfZnJhbWVzID0NCj4gTUxYNUVfUkVQX1BBUkFNU19E
RUZfTE9HX1JRX1NJWkU7DQo+IMKgDQo+IMKgCS8qIElmIG5ldGRldiBpcyBhbHJlYWR5IHJlZ2lz
dGVyZWQgKGUuZy4gbW92ZSBmcm9tIG5pYw0KPiBwcm9maWxlIHRvIHVwbGluaywNCj4gLQkgKiBS
VE5MIGxvY2sgbXVzdCBiZSBoZWxkIGJlZm9yZSB0cmlnZ2VyaW5nIG5ldGRldg0KPiBub3RpZmll
cnMuDQo+ICsJICogUlROTCBhbmQgdGhlIG5ldGRldiBpbnN0YW5jZSBsb2NrIG11c3QgYmUgaGVs
ZCBiZWZvcmUNCj4gdHJpZ2dlcmluZw0KPiArCSAqIG5ldGRldiBub3RpZmllcnMuDQo+IMKgCSAq
Lw0KPiAtCWlmICh0YWtlX3J0bmwpDQo+ICsJaWYgKG5lZWRfbG9jaykgew0KPiDCoAkJcnRubF9s
b2NrKCk7DQo+ICsJCW5ldGRldl9sb2NrKG5ldGRldik7DQo+ICsJfQ0KPiDCoAkvKiB1cGRhdGUg
WERQIHN1cHBvcnRlZCBmZWF0dXJlcyAqLw0KPiDCoAltbHg1ZV9zZXRfeGRwX2ZlYXR1cmUocHJp
dik7DQo+IC0JaWYgKHRha2VfcnRubCkNCj4gKwlpZiAobmVlZF9sb2NrKSB7DQo+ICsJCW5ldGRl
dl91bmxvY2sobmV0ZGV2KTsNCj4gwqAJCXJ0bmxfdW5sb2NrKCk7DQo+ICsJfQ0KPiDCoA0KPiDC
oAkvKiBDUSBtb2RlcmF0aW9uIHBhcmFtcyAqLw0KPiDCoAlwYXJhbXMtPnJ4X2RpbV9lbmFibGVk
ID0gTUxYNV9DQVBfR0VOKG1kZXYsIGNxX21vZGVyYXRpb24pOw0KDQpMb29rcyBjb3JyZWN0LCB0
aGFua3MgZm9yIHRoZSBmaXghDQoNClJldmlld2VkLWJ5OiBDb3NtaW4gUmF0aXUgPGNyYXRpdUBu
dmlkaWEuY29tPg0K
