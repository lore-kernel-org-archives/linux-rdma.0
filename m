Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655536;
	b=QYgZA+fK4gA/zSz8iGukV5iZB/Ot0c0GcDNKTrhZOLbbLX2YmPpHV3Fa4UyQEiSNPXpb
	 l9YxjaxNVR4tE1VS8z7fGVPkBE78O41A26eoTZdTEjIOPdDgTiaR14uV/+p8+/RzCXd5o
	 Q/waKwyrvMLrQ+4VqE7vWikutLPCphdl1+MIdFR/ZJp4Vf0+zw2IjyUlCVX93vqS7B4cn
	 FMxkY2IfQJa+xrctaFnWcKDDYb7TBmBIAZ6ydvANoWT4ekzI/ZFj5wmjwQwVB3gIKQKKD
	 epxhxfJTAOEc8/hl2HMsEQVr/gdDIOgVtIcm6QqONOOp9PY2j/nsu0eDxt39HkAvNgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655536;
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
	bh=T+Iv0V9wF9471giH3yi4zGUOVSKoiEIOX6E41gJN9z0=;
	b=5D25qNYTiaZlptd6ZlbnDVIxJl976w+33am81td5HZV5eiyvAXHXyEYHbi2+VX1SvkcK
	 c2YrNDX4BeJUDLr8rtrk+o8AXwhHQ9ahVS8kspXVFV36pX8NZE2o1sxBQ70Q2FbF7AGL8
	 Q0r3rIebPhIqAJAFESEvIyzXZ2dplB6wC+gNV1NM5vPN/D/1LQCmNHyXwVQZIgFMzB1t7
	 drph6Ana8tLltMnaubXXKGlazru1828luewqKKBdIcbZlT6VBJZ78zbCp2fSpYzUGsJ6B
	 3ruFjHu/eI9PCPG85qldXjzoy4KE11Sjw8Q0jQE1KmTye4GgHcgqkX3OMlNq6kRWGnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rCvx9GtK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.69
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011069.outbound.protection.outlook.com [52.101.52.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EBA606A680;
	Mon,  7 Dec 2026 14:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EBA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rCvx9GtK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P+g/7AFUwYyQ0iFe+a+3SsgTB4dM3kHkOd0cssNUAabN27okPQ/rHEZK8wodsPYxtENDz/zk4xNn2H5dMB6S/XPm+K4XI0Bibdv7Jrg35Az5mvaaGcQAQObQg19xzv7K+hAbRww4UfndgXsB6zhOleHakPfD9ODJeUPTf67Jva1MS8QesGCz8QowmSDDjZf4+JSfnK3YZpPwWhI5+D2+QYVf3MJ4myyHB8lrW6LAsMoaWkpH1aYXiviMJCTLoYVByOKNUARFKPUtcvxTQsl/+kZmbkw0WiEYqgCcIVdV6nJONRbIDm8dHcee7+PhlX4dEgL22MmDTJ0miGzvdvZJGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T+Iv0V9wF9471giH3yi4zGUOVSKoiEIOX6E41gJN9z0=;
 b=CpbInmUQwddujBtdO/Fu5nXQ2l6Tbwzcmgx5c+8YGfvvTTO6cGLkOgKB55oH18KO+P+lY95PzeoAbEcscMmG+lc1HWlM4yVQINaQWMPJ96bpTTBsxXatCw2YdFLHNDMkyNrfiTKxu5nhmWomEgXndTwfgj636D1RdAz32VyaWY09z1bn02IH29yVkfeH6dINDuCuXYu1RSqnY5pMFassaQqQN0/o8Q3TYqBg7vo4XFNAnsAwZ+rCCamyhscZj/bsqXPZESwo0wyVk2M8EZ23dhJAalSi3kLuZdRC9HH0SqzEjEM35pmFg8ghGSVRryHa4sQnHQagoG6DX3Tfl8CljQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T+Iv0V9wF9471giH3yi4zGUOVSKoiEIOX6E41gJN9z0=;
 b=rCvx9GtK1VLe4FjCdHGqkysPh9J/EpaLdNjlWb9QMUyHwwy2PAXwCOOc0Y+r+CmRUPcY5Y7LlaAVxzIQAmnYP5Y2OFYGLD7ervKa6cIS1HPJGFp+2dppcmdUjCK8axnuF9iDQHtJ3D1nLvGfirsz502ScmYMl5MYYvoISQRFL86LVaO4nVsBkr40O0OaJKcuddnFk4v+6KjQ4F27SQ5Jqj9nSE9y2KlQ/Y8DlLE4NPdye9duZtmY1SdC3wJRCLmZ1jPnqlscrPDbDcqtotjBVtKYHiw6mTZm63oqlMsc4gf5hfJWLPl4Ijpu6LNP1qgN9akmuJbwzToKVPci4YidoQ==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by DM4PR12MB8473.namprd12.prod.outlook.com
 (2603:10b6:8:183::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:58:44 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 14:58:44 +0000
From: Cosmin Ratiu <cratiu@nvidia.com>
To: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "acassen@corp.free.fr" <acassen@corp.free.fr>, Tariq
 Toukan <tariqt@nvidia.com>, "davem@davemloft.net" <davem@davemloft.net>,
	"sd@queasysnail.net" <sd@queasysnail.net>, "willemb@google.com"
	<willemb@google.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>
CC: "parri.andrea@gmail.com" <parri.andrea@gmail.com>, "doruk@0sec.ai"
	<doruk@0sec.ai>, Boris Pismenny <borisp@nvidia.com>, "daniel.zahka@gmail.com"
	<daniel.zahka@gmail.com>, Jianbo Liu <jianbol@nvidia.com>,
	"davem@davem-thinkpadp1gen8.ibmlond.csb"
	<davem@davem-thinkpadp1gen8.ibmlond.csb>, "ralf@mandelbit.com"
	<ralf@mandelbit.com>, "leon@kernel.org" <leon@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"joasantonio108@gmail.com" <joasantonio108@gmail.com>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>, Dragos Tatulea
	<dtatulea@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>,
	"lcy8047@gmail.com" <lcy8047@gmail.com>, Mark Bloch <mbloch@nvidia.com>,
	"horms@kernel.org" <horms@kernel.org>, Saeed Mahameed <saeedm@nvidia.com>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>, Gal Pressman
	<gal@nvidia.com>, Patrisious Haddad <phaddad@nvidia.com>
Subject: Re: [PATCH net-next V5 1/7] net/mlx5e: Generalize TC <-> IPsec mutual
 exclusion
Thread-Topic: [PATCH net-next V5 1/7] net/mlx5e: Generalize TC <-> IPsec
 mutual exclusion
Thread-Index: AQHdf/nL6kXx/J9wfkmVzXaFrYZxi7dPI/eAgAKS+wA=
Date: Mon, 7 Dec 2026 14:58:44 +0000
Message-ID: <64935ec449f56b584c3c0a968b13fd019291b51c.camel@nvidia.com>
References: <20261129120331.1910180-1-tariqt@nvidia.com>
	 <20261129120331.1910180-2-tariqt@nvidia.com>
	 <fa2825eb-5e1e-4028-8a2d-8e877449d4d4@corp.free.fr>
In-Reply-To: <fa2825eb-5e1e-4028-8a2d-8e877449d4d4@corp.free.fr>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|DM4PR12MB8473:EE_
x-ms-office365-filtering-correlation-id: aa352c2a-6325-4cca-332c-08df54729708
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|921020|38070700021|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|11063799006|4143699003|3023799007|41080700001;
x-microsoft-antispam-message-info:
 x3b7/Kmdrc+bkQBKoleFPQ/JHv3FvnLNcxPCgV49bii0EzpN7MN9mEkul6f3cssI4mfqYRd4D+4+TcYihxDlFREsTOB+1d5UEr//c4DtZPkwjG+gJQRSZ4RGTKBOw44sk6raoZo6A4cgbAFl+BBa38unJR5bhb+puyZkPAKgNtQ68JeDM58lNVfYjAflbCv3oOP+yDiFWa337NT2kGiEsaSiQUPMdKjo+sgf0kNxKqudLxEXBNlHUr198CW7HR0ll74spZkBPqa0BVKlavfuBcDY237N/VwH0x7CXgrlVxRWkDzeRFe3mdAK1UBMdE/14WqPViYx9OAXCBz2JCH+5n+T3Ad12BGYqbAPRMHK9bYWQZzD0r3Nqe2YyV4CwyBcoVumA/YSVXAEfF+Ij+LdTy7SPYWAag/IofO8VDeT8ZU39YtmIw7Bp+GFmSrgBHY26pr7RcjiNkW8XH8sKO0dU/xKd0KFOffQ5EYrXMQlhiaq2ZHgfz/tR2Gtox21xO/PFdBTSPi0RPJNDDAaZlSIzkAOgB9bN5uyeiQRhi+27KdaJYcK4Lcvfog04BVp5WRa5Gg2S5guzJIFpvcu1PUamS+RzND5GrY0wd3PZMSmVu0DvNpsCHGMjT/zMMWRehL1IUTPW9iPw+qWOwvsEv24QP3oxf7MZx0ZBNLJjPQ3CgjPk+AF8YATk4lg9qa51gB61GAAZ7+1mHWT269xE/73PPnX/JOzpwL5lBZZa0jtDsgRPZmxXqdv6ijx9xkIWHh8mmBP+g0mCjgeCc6Br4T3hg==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(921020)(38070700021)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(11063799006)(4143699003)(3023799007)(41080700001);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YzAycEpYTzZGb3U0bG9vQk1rMjZtbG5yL01nQWxXVjhpU0puZnFURWlnb2Zl?=
 =?utf-8?B?V3Mwb0VlbzlwYzlDNUZZeTFxd21DbUlVM2hSWEU2SCtMa2Z0VUwra0xDMzJF?=
 =?utf-8?B?Q1JVV1gwNWNwOXhvRVF2V01lc0drb1lPcWk0WXVZQUhtL0RLWEFlbU9YcmlQ?=
 =?utf-8?B?T3d3dm1tMEJ2dlQ3SGVBYXpkYXBRTEFWTHRpYnlyUVRiTlRuTTcwYytxZ2lh?=
 =?utf-8?B?Yi9ISDRYTHV6MlNzY0ppRWNzaytTNDlKMVVwWE9QLzNoWGQxYzFVUlZ1NWRi?=
 =?utf-8?B?c0FQMmc4akkzYzFzMzNOSHBtNDBvS05vMTFkWmZrdmR2R2ErM3BTVjFsYkJC?=
 =?utf-8?B?K2YzdENPa3Z0NHlCbTNSYXM2RGxVdVdwdU52b2J6THRXZmVEU2NudWxoTkM4?=
 =?utf-8?B?ZjNYQjI0Q2xPSGNpRTFkU3BOUlhVM3NHUGh4V20yNUxTUlBKWGthWUphK2pn?=
 =?utf-8?B?elJkRW9LdDVYay9SUTJ5czB1YjU1TENoL0hBRUwwMVpxWE9ENm15NlRqUllN?=
 =?utf-8?B?S0JyMW1TNGxNUUN5MmZESkxqNnRqWENSaTRpamtwcVNKWGFocmRzZWpOMXVW?=
 =?utf-8?B?RzlRNDlTN2lKTUdnakZnNjM5d3lNdHJjQkxHZ3NPd2lOTFhsRWhLbktXWnRZ?=
 =?utf-8?B?dE9lUzhvMXJYY0x0Sms2R1dtWTN4Y0wrUmQzc1hVZ2J2V3JLZlJ1RXV3MjNC?=
 =?utf-8?B?R0htRm4wRFBFZTZqQUk2N1g4alF5NTh1ZHlPVmRDWnZzWHk3eWJMNmVmMVd6?=
 =?utf-8?B?N2JScU9wUDduMEJaN3h1UU9hcGVHMTF2d2kzMGpTMVdqRWkwMzFSbUpjNkpt?=
 =?utf-8?B?Y3hsQTgzOE5wSVFOUjBNY20wazBDSHllbllqT2YrQnpEQWpGNTkrcmxPeS81?=
 =?utf-8?B?VHpUUzZuZFRhZDFyNzZTTnVPQnBYWVd0cmtEVTFnZFpObEJnSWVUU3JZc3hV?=
 =?utf-8?B?WE9ucGhXeGNBbGgvbUhweXZ6YS9qdUVmT0FiTStpZmhqTGFMUVV5dTk1bm9j?=
 =?utf-8?B?VVMvQWdZTlo1aS9Ddk9PZGY0elJaQWZwMldTb21EZVFRSW9sOG1NVEZJaUk0?=
 =?utf-8?B?U3hpWkNKNnBYYk5oK0NhZmIySFM4aVpka1d3QkNvZEF4aXIwTXZiRkJDT0VK?=
 =?utf-8?B?ZmJCOGFKanRyMkt3ZXk0Wnp1ZHl3MHJRVFBaL2VaSHlJdDVwQ29SOG45amI0?=
 =?utf-8?B?WGRhL3EwTU84ZVliVlQ1U1d5bGN2dk1jTmpHZENDdjR6RnNjM0ZTcjRnM0tE?=
 =?utf-8?B?ckkvanpZWXY3SW1kY0IxQU9iZFkrVEhvQTcyMloxYzM0b3NQNVlJY2VQQmw0?=
 =?utf-8?B?b0pYR3FYd3FvZEpzMU9wS2t3REhVTUdML1FneEtvcGpiRFlZTkZqN1MrZzVL?=
 =?utf-8?B?Zmt6YUJQSy9yemR1T0RVQ2FJanJQOGxPeFNYSjY1Rlk3clV1aHhaem5tU1Q1?=
 =?utf-8?B?dVcyU1ZML0o5akcyYm15TWhFa3g3QUY0SXNZcmF6d2doK2pjMEZ6QmM0QjZO?=
 =?utf-8?B?cVNvc0dPaE9scmk0KzQwempTdDIxNzlQc1plSXlVNmJTZFRBNkowZWdVYVpz?=
 =?utf-8?B?Z0FnQ0lucStLY0ZBdjVKR0xQMk9lcGxVZVprcFk4YTRtaHhIS1pkalZvVHRN?=
 =?utf-8?B?OXdoZStVRkJRbmNEQVNYb2FEMWVTYkViOHZZaEY4VzVVM3hMY1NuS0JQdnpK?=
 =?utf-8?B?SStOVXRtT1dKdDBMNVdpOU1pS1lJRTlLQm9JNTBDUUxGUkNMUzFmV29YK0JB?=
 =?utf-8?B?T2R2ZGNTWHNMRUc4dlZ6NXhHdnJKTVh2RWU4WTk0RnpJMkFKQXRiQUtqYitw?=
 =?utf-8?B?Rkp3L3JSNGg3NlIyMGRSbjNLSTVaYU10QUREQjNrL1kxNjhEaGE3N05lOTE1?=
 =?utf-8?B?MHU0RVBSZzNsd1V0ZytGU2c0eXIwemNPbDJ0d3NCS0VsR0l1WHFmZVNhdndm?=
 =?utf-8?B?Wlo2THlDV3l5Y3VUbVQ1SVVuM0FjZ3A4MTUvMDBxSVREa0hHbmx1TWsrTGt2?=
 =?utf-8?B?MnlzbktsV1I1aWNkR2JrSVNIUWNGc3FqOEZ4c1k3VzZLd3BEVnZwU3pUY2sw?=
 =?utf-8?B?RXJLZ3diZzdUQmZSSkFqSXBzL0RqZ2lybzV5TE5QQjZrNVZocDhVU3dpUzRQ?=
 =?utf-8?B?V0tyMW1zcW5NWE5FcTF4NlBOWUN6Q3FFZlFGcDI0RERVOGxZekc5Ri96dWV3?=
 =?utf-8?B?bGF5dkJBYnRXL2gxKytIay9tTDVOVTB3YXZIYWxRT2p4bURKMnViNlo0dk5Y?=
 =?utf-8?B?aU9uT3ZzcjhOQ0NsWnhJYmd1dFViVGRTVVRnZGhGMTlIQ09XV2Zud1JweFo3?=
 =?utf-8?B?WlhDeU1yN2hZeTRNQXJ3YnFVSTJjcXA5RkNHdG1RazNJYjdLSzlIdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <87AD2EDDD8C9574FA7B66A75BD7C732A@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: aa352c2a-6325-4cca-332c-08df54729708
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 14:58:44.6146
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 19jScbXEA2HIQOCziqjLTTlwZmvRvdJ8K5Hazs3Rk1ZkRW6PqpXQLbHEwilVqCWt9lXAWqTipT+y+29bWRrwwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8473

T24gU3VuLCAyMDI2LTEyLTA2IGF0IDAwOjQwICswMTAwLCBBbGV4YW5kcmUgQ2Fzc2VuIHdyb3Rl
Og0KPiANCj4gDQo+IE9uIDExLzI5LzI2IDEzOjAzLCBUYXJpcSBUb3VrYW4gd3JvdGU6DQo+ID4g
VGhpcyBtZWFucyB0aGF0IFRDIG9mZmxvYWQgd2lsbCBub3QgYmUgYWJsZSB0byBjb2V4aXN0IHdp
dGggYW55IG9mDQo+ID4gdGhlIGN1cnJlbnRseSBpbXBsZW1lbnRlZCBhY2NlbCBwcm90b2NvbHMg
KElQc2VjLCBNQUNzZWMsIFBTUCkuDQo+IA0KPiBUaGlzIGV4Y2x1c2lvbiBraWxscyBvZmZsb2Fk
ZWQgZmxvd2VyIG9uIGEgZGV2aWNlIHdpdGggSVBzZWMgcGFja2V0IA0KPiBvZmZsb2FkLiBJdCBm
b3JjZXMgYW4gSVBzZWNHVyB0byBmb3J3YXJkIGV2ZXJ5IGRlY3J5cHRlZCBwYWNrZXQgb24NCj4g
dGhlIA0KPiBDUFUgd2hpbGUgdGhlIEhXIGNhbiBkbyB0aGUgam9iLiAoaXQga2lsbHMgdGhlIHVz
ZS1jYXNlIG9mIElQc2VjR1cNCj4gd2l0aCANCj4gZnVsbCBIVyBkYXRhLXBhdGgpLg0KDQpUaGUg
SVBzZWM8LT5UQyBleGNsdXNpb24gZXhpc3RlZCBzaW5jZSBjb21taXQgYzhlMzUwZTYyZmM1ICgi
bmV0L21seDVlOg0KTWFrZSBUQyBhbmQgSVBzZWMgb2ZmbG9hZHMgbXV0dWFsbHkgZXhjbHVzaXZl
IG9uIGEgbmV0ZGV2IikgaW4gSnVseQ0KMjAyMy4gVGhlIHJlYXNvbiBnaXZlbiB0aGVyZSB3YXMg
ZGlmZmVyZW50IG9yZGVyaW5nIG9mIG9mZmxvYWRzIGluIE5JQw0KUlggbW9kZSwgYnV0IHRoZSBy
ZXN0cmljdGlvbiB3YXMgaW1wbGVtZW50ZWQgZm9yIGJvdGggc3dpdGNoZGV2IGFuZA0KbGVnYWN5
IG1vZGVzLg0KDQpUaGlzIHBhdGNoIGV4dGVuZHMgdGhhdCBtZWNoYW5pc20gdG8gYWxzbyBjb3Zl
ciBJUHNlYyBjcnlwdG8gb2ZmbG9hZA0KYW5kIFBTUCAoYm90aCBpbiBsZWdhY3kgbW9kZSksIGZv
ciBkaWZmZXJlbnQgcmVhc29uczogYWNjZWwgcHJvdG9jb2xzDQooSVBzZWMvUFNQL01BQ3NlYykg
d2lsbCBub3cgdXNlIGZsb3dfdGFnIHRvIGNhcnJ5IHRoZSBvZmZsb2FkIG1hcmtlcg0Kd2hpY2gg
Y29uZmxpY3RzIHdpdGggdGhlIFRDIG9mZmxvYWQncyB1c2FnZSBvZiBmbG93X3RhZyB0byBjYXJy
eSB0aGUgVEMNCm1hcmssIGV2ZW4gd2hlbiAwLiBVbmZvcnR1bmF0ZWx5IHRoZXJlJ3Mgbm8gcGFy
dGlhbCB3cml0ZSB0byBmbG93X3RhZywNCm9ubHkgYSBmdWxsIHdyaXRlLCBzbyBsYXN0IHN0ZWVy
aW5nIHJ1bGUgd2hpY2ggc2V0cyBpdCB3aW5zLiBGb3IgdGhhdA0KcmVhc29uLCBUQyBhbmQgYWNj
ZWwgcHJvdG9jb2xzIGNhbm5vdCBjb2V4aXN0IGluIHRoZSBOSUNfUlggZG9tYWluLg0KDQpCdXQg
aWYgeW91IGxvb2sgY2xvc2VseSwgaW4gc3dpdGNoZGV2IG1vZGUsIHRoZSBmbG93X3RhZyBpc24n
dCBzZXQgYnkNCklQc2VjICh0aGVyZSdzIGEgcnggIT0gaXBzZWMtPnJ4X2VzdyBpbiBwYXRjaCA2
IG9mIHRoaXMgc2VyaWVzKSwNCnRoZXJlJ3Mgbm8gUFNQIG5vciBNQUNzZWMgaW4gc3dpdGNoZGV2
IG1vZGUsIHNvIHRoZSBvcmlnaW5hbA0KcmVzdHJpY3Rpb24gY291bGQgYmUgcmVsYXhlZCB0byBh
bGxvdyBJUHNlYyBhbmQgVEMgdG8gY29leGlzdCBpbiB0aGUNCkZEQiBkb21haW4uDQoNCkJ1dCB0
aGF0IGlzIGEgc2VwYXJhdGUgY2hhbmdlLiBZb3UgYXJlIHdlbGNvbWUgdG8gc3VibWl0IHRob3Nl
IHBhdGNoZXMNCmlmIHlvdSB3YW50LCBJIGNhbiBoZWxwIHJldmlld2luZyB0aGVtLiBCdXQgcGxl
YXNlIGRvbid0IG1ha2UgcnVsZQ0KYmVoYXZpb3IgY29uZGl0aW9uYWwgZnJvbSBza2lwX3N3IC0g
dHJlYXQgdGhhdCBhcyBhbiBvcHRpbWl6YXRpb24sIG5vdA0KYXMgYSBjb25kaXRpb24gZm9yIGNo
YW5naW5nIGJlaGF2aW9yLg0KDQpDb3NtaW4uDQoNCj4gQ291bGQgYSBza2lwX3N3IEZEQiBydWxl
IG9uIHRoZSB1cGxpbmsgcmVwcmVzZW50b3IgYmUgYWNjZXB0ZWQgbmV4dA0KPiB0byANCj4gcGFj
a2V0IG9mZmxvYWQgU0EgPw0KPiANCj4gKDEpIFRoZSBvcmRlciBtYXRjaGVzIHNvZnR3YXJlLiBU
aGUgRkRCIHJ1bnMgSVBzZWMgUlggYmVmb3JlIFRDLiBXaXRoDQo+IHBhY2tldCBvZmZsb2FkIGEg
c29mdHdhcmUgZmlsdGVyIG9uIHRoZSB1cGxpbmsgcmVwcmVzZW50b3IgYWxzbyBzZWUNCj4gdGhl
IA0KPiBkZWNyeXB0ZWQgcGFja2V0Lg0KPiANCj4gKDIpIHNraXBfc3cgaW5zdGFsbHMgdGhlIHJ1
bGUgaW4gaGFyZHdhcmUgb25seSAoZXhwbGljaXQgc2V0dGluZykNCj4gDQo+ICgzKSBWRiByZXBy
ZXNlbnRvciBhbmQgdHVubmVsIGRldmljZSBydWxlcyBhcmUgYWxyZWFkeSBhY2NlcHRlZCBpbg0K
PiB0aGF0IA0KPiBGREIgb25jZSB0aGUgU0EgYXJlIGluc3RhbGxlZC4NCj4gDQo+IEkgY2FuIHNl
bmQgcGF0Y2hlcyBydW5uaW5nIGhlcmUgZm9yIGl0Lg0KPiANCj4gLS0gQWxleGFuZHJlDQoNCg==
