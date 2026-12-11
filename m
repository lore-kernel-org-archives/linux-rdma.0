Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796988548;
	b=PjOfANDsAR7JCw0jgq44Hv4inPEVbKlxhmZECTCqSJ4kcv6Lh6QyoS0FIWCKuyvNwhJO
	 wjZW3xFnwZnkECj6UMDxhBKajBuhvHKXkJdE+FW0TBXMDQvF20xhP9/Cknp/NPAEJyGKp
	 nTn+Cp8TqUaeTRigRfXYkLVk9cN6p7hSWMLMbx/PBQkgHzSDAUeY9fqKcLKlBvZFHUnLc
	 JISH2lTsQETaRCr87LHweNX+1JglyR25zret8vBNi490EsgdfyUdb5k0IWnub68FPe5gt
	 lBKTnNnjNbVWwnIfZRxZxnz944AqjybSTe1B2kAilcCGvlL0nkpovGnZVRwv8TkAKzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988548;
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
	bh=XBJuq3FEK+OqQEZ7w8Yey4wl/gEElngFitN0dmDpHxc=;
	b=PZefMp7mO6aIeBo/nsZIox3aqvlvpWNC77JnyutJOJoHAyfFiBHpINePqtlCmxu3Chob
	 Yxo261VKKnbb6R15KBPaUy1KRMJ2COswRKPha9t4fsIJA2yK2nWw99Y3ocDimDhksxVYS
	 k5IBkhVk19qVCjXS/ITQVWV44zhqkXY8wWB40q6hwV7t7V9/NBowstIQR2GAcp60RhWTo
	 pcZbDzWrjbppfXfKQQsXGbl6MwqvU2kMjg6Ef3UgyZzlVMV2EHGSEJ5hKFl1vQeR1tmV8
	 u44g2PwAdRbWolJ2uAQ2hLpsEVmnza3l0NfGX7eTCudVGePHozTFoXjt2HoN5xEjU8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IXefqRle;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.53
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013053.outbound.protection.outlook.com [40.93.201.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41CB606A31A;
	Fri, 11 Dec 2026 11:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IXefqRle
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O6uKM5bdUii7dpD/QQi7ytLn8JqUWdZkYCnBIRYSoutWsX9V8WSnw9/h/rtKCPDagxyWCUS4TmiGD1qQqXQn7CmDWzejEZLvPCzj378tthZyt1QCjgE5bmb/eVvS1iNRqVSX6k2kN5QoBmHF0OM68SFtIOFgJhRc5iTqmh7fd1YMVAMTdvAnrvFC6cUeWS+bBdnn+l9H15srlqgKd1qQ2lQy5smFlxSUdUzUVXq1HaNiYSpEeBJC3xl0GgEHhK6NQYf4h9VEMRNsxeCI4qzL99mVM4vUpOMfGA9lWEGvZM0pBse2wIPhZ27ymxTJNxtAiQe23PBhOj2VICHuuPjCnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XBJuq3FEK+OqQEZ7w8Yey4wl/gEElngFitN0dmDpHxc=;
 b=akial4uQyvnStMIysZ8Yg+QKRinhyDheBp2RryFxvSErQWopu6phRztQP1KVZuELsDzePaZxesF4JglBmkmLvdUrQ16HpKy3qMIM9iHneA/JgiA1x1QoFykWftiwqsKQwTG1xPGD/YvmCiZvc6DVk0IDKHA+2bEeIAwpQ0I8+U4vr9zJ0/TBo4cShXrGU91lqmKQCqm1/k5y9+ur8NSLUHox21kI/0iRFLWmKRRD22CHQZZelyXmM+z2r3RCWD1uTBw7JqJ8Us0Kap5MCm7pkMe/mL/vPnV6S5EaFJ9ni70BPnpYcDOP0OYg+Yz2Tj9GQ/AhtIeUT5vbIwdaiU9Jug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XBJuq3FEK+OqQEZ7w8Yey4wl/gEElngFitN0dmDpHxc=;
 b=IXefqRlehIq7Xi94KPGn+jG40InsKdv56tklm7vmSplOpdmuwfhiOEKJgDW+EtnKNCXqn4Ab2cPT9i6VmKPquaoSn8g6JvdjTdZDPKiJRhgF5QKALjAlDdj+LDPAxaydvSTgqhYa0gr9jNDpOYlAESveyUlUf0CuCSSco3c93CC2U/hXiIE92wvNR3XcoFjKScIeRoOmlopzk7C6zbxRLf2UoiV47R2rwf/pAoHIQ0HVaK2phwXwrxUiQNoXkZN6pjJWdu6kS9TerbrlhF4eeyjwMF45k/WK9p1zTIiTsdAkHd2IcOA3ozbkGLWwDUGvciKIq5DaqtETbSONFmkv5Q==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by LV9PR12MB9830.namprd12.prod.outlook.com
 (2603:10b6:408:2ec::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 11:29:04 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 11:29:04 +0000
From: Cosmin Ratiu <cratiu@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>, "matttbe@kernel.org"
	<matttbe@kernel.org>, "toddfreed@meta.com" <toddfreed@meta.com>
CC: "willemdebruijn.kernel@gmail.com" <willemdebruijn.kernel@gmail.com>,
	"bjorn@kernel.org" <bjorn@kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "daniel.zahka@gmail.com" <daniel.zahka@gmail.com>,
	"davem@davemloft.net" <davem@davemloft.net>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "horms@kernel.org" <horms@kernel.org>, William Tu
	<witu@nvidia.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "willemb@google.com" <willemb@google.com>,
	Dragos Tatulea <dtatulea@nvidia.com>, Boris Pismenny <borisp@nvidia.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "leon@kernel.org" <leon@kernel.org>,
	"narcisav.kernel@gmail.com" <narcisav.kernel@gmail.com>, Saeed Mahameed
	<saeedm@nvidia.com>, "shuah@kernel.org" <shuah@kernel.org>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, Mark Bloch
	<mbloch@nvidia.com>, Alex Lazar <alazar@nvidia.com>, Carolina Jubran
	<cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, Petr Machata
	<petrm@nvidia.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "skhan@linuxfoundation.org"
	<skhan@linuxfoundation.org>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"sdf.kernel@gmail.com" <sdf.kernel@gmail.com>, "maciej.fijalkowski@intel.com"
	<maciej.fijalkowski@intel.com>, "sdf@fomichev.me" <sdf@fomichev.me>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>
Subject: Re: [PATCH net-next V6 RESEND 0/7] net/mlx5e: Add support for HW-GRO
 to PSP
Thread-Topic: [PATCH net-next V6 RESEND 0/7] net/mlx5e: Add support for HW-GRO
 to PSP
Thread-Index: AQHdiODLawG91VyREEugihM7guHtrLdXou6AgAAQ7QA=
Date: Fri, 11 Dec 2026 11:29:03 +0000
Message-ID: <b892f4eabcd1acd35dc293a3128ee4a5b751f6b9.camel@nvidia.com>
References: <20261210195717.2766996-1-tariqt@nvidia.com>
	 <8254bbf3-0a2c-4eae-a47c-9032130ccc72@kernel.org>
In-Reply-To: <8254bbf3-0a2c-4eae-a47c-9032130ccc72@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|LV9PR12MB9830:EE_
x-ms-office365-filtering-correlation-id: e4f709cb-b754-466d-2021-08df5779f5e4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|7416014|22082099003|38070700021|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 wCWFcGvvyGA+235gM9/rnOduQoVG27x4w31KcBSMaiAos838qrw1WZL+otctibYMqbaTfh/wW4iES1apeGSV+iU3CvkpfCosDiFhB3aXU/0awVQuhQ1vCJ5p1hJEiO5lz1a4N5Iku1En9yTL8gDM3crriM8eI9IS3K0eA+7uhSYcbcmKzyfeZbhMT/46zn9QXQ7VdSOrnCCG+LCiyAf4EmwP2O4Ysh/d0J7JNfSecKeZwAG/cTGAdQ13/AHIZWxb6D+uQDjOylJ0+LOodkl7KxDKEcq6L498GSzR4IZxNrCy1Z2jfqgXCu4xO5GhDWUttmoRtE+DKPz87gEukRicjX8NRN6Lkh8hZ6u9JCfSs2+/MDYlENT0s/b9baE7S8QjcnskIBGuOEQIESAeck+qyYQYt3WGFBf6DTx6ZjukcUlKJeFHSpgL9oVQKEGiOVkMRH61LEIl6DpvhHrHqX/OZdSYVC2j/DKJW6rHARb9jggjF0WUKEjpIfWQpL7KK6+bClBpy3XeJeKY2u0HZMKBQpPrU8ilLByng32AZi91//tNmbiAVU1I3uUhG7Hi0jxA419K7NBpd1YOynMelVHd171I2QMTHM8gFt1rfGBoAFRFJX1TwBbi2bLHDyPK2sjTlYJk7aMyxYdhGka+WYhmgCDK5kM9n/eXQ+XonZ/LHL8zG041OIynEz2Y3FmonL2x+hxxCTAhWQ9juTdar1U2YcNtcBBeNJU4xHXpBYMBUY4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(7416014)(22082099003)(38070700021)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UHJpTVpqQS9jSTBaZUt2MGg2Vk96N3VoNnJmWUdXdS84T2Z6MEJYWWkycDRT?=
 =?utf-8?B?aXc3bGpGUjlYbzY1bm5TRGdDRGtiSzEycjgrdlBYUEIrdThTTEo2bEgxdWdn?=
 =?utf-8?B?eTgxeHlwWlJoTjdkdHdobDQ2YVJDYlozQ3c2QmdycWZyM2lEZXVMVlhCdXZB?=
 =?utf-8?B?WkVCb3pEL1Foekkyd2k5Q1pZdmZvVFQydnBjZWJnd2VwSnI0STJPUXVjQWpw?=
 =?utf-8?B?QkF6ZFdFVUszcWhZVXpwMlV4Sk1zazAyeHVrMFNGRHRnTVN4a0hJL3YyM3VO?=
 =?utf-8?B?WnQ5MTBBcnBvdnNpV2tCZmVuanBOLzFmb1RITk15WkFtYVhyNnY2QVdXb2xV?=
 =?utf-8?B?YUpHa0VYMTdScEhFWXdKcDZ4UnFTTnQ0bjVvcWtVR3dMRm4zaG1ucmtnYXYr?=
 =?utf-8?B?eXMyakx5QTV3b0p5MzljYVVVQmt0SGNneEtRd2hMbTBzNWhMVDRIVVQ3eXJV?=
 =?utf-8?B?Z21TMy8yYkRzZE1HekRFNWNCRGZKdy9HaGZJeXlTRlR4YWxQUE15NTQxWlRM?=
 =?utf-8?B?dFducTVUR29yUk8zU2gzNHJUS1U2eHdHaTRaY3hZUXdsOEN4T1R2WThLWW51?=
 =?utf-8?B?a3pVdU5XVjRIQXdpMDRRblFWK0JqS1dacjcrQ01zRkZNVGlUWEhuL0RBT1Z0?=
 =?utf-8?B?YU91L2tOQnVuTjRYSitoOHhGQWFUSGZHSnFZckdtaEY4RXZIUW5mclBGVDRR?=
 =?utf-8?B?eldCazlFeUFKeFVFY2p0eFFXbjkvempNalE4K2hUem9WWmtsR0dvMVFtRjJG?=
 =?utf-8?B?NE5EUHpQbjZ0aG5vVW5yN01TckM0Zm9GYmwyQ2xmdXY0aGplWGFxZ0pFd2RE?=
 =?utf-8?B?dFQ1THV4bXF4dUFXRDFlL2dpNFNORWo5R1RJUGx4T1JrUE1jdGQrV3l0dTY1?=
 =?utf-8?B?eGhSNmQrK2pVSFN5R1o4cWl5WVVQNUJqQUpGYjNvaHZqc3VMcGhnTTNPd1E3?=
 =?utf-8?B?Nk9ZVTJqUlgrVlRPbU4yYzJtczRuMVJzZjhxYjY0V2dNMHRxQWJ4UmRpNEtY?=
 =?utf-8?B?bmhKVi9memZXdVRrQzFWVW9WOHpaMDdsa2FJRTcyVUxTQStyZTRERVQvaTNM?=
 =?utf-8?B?dzdMOUxqOGFkZFNqZ3ZrL2J0VWFqTTRUTEdlWDhVRityVkJSekRUSlk2VWxz?=
 =?utf-8?B?RVZMY2tXR0cxQm12MThlZUtkZVhUTHNic1F2KytjSnJERU9WZFR5NmJYOEF3?=
 =?utf-8?B?emZZL1hsdWlKZS9wVEhIS2RSbW9pcUpIVFlja3hSbHpHNkIxb1BTc2s2dFNY?=
 =?utf-8?B?OXlTaHRNM3BxVnR5WkJsU2ZyWUxJcXp6aFR4ZklGS0xkSXQ2NEdRVTQzK0tZ?=
 =?utf-8?B?a0JmNXFQaW5PWWMxOHdIOE9rRyt5Tm1Fa21SckRVYnNBVGJKNEl0dmMvWFlt?=
 =?utf-8?B?dlhGdnJIampsM3BLdDAvVE9QSGdpMzl5RlQ1cFE5SHRTVzdsa0czd0dwa1dz?=
 =?utf-8?B?V1dYVXVJcWhKWnV2dFZsUXg2eldxaWxBWCtUcHpNd0JEeWNTL1ZNdXR0bmdy?=
 =?utf-8?B?TzVpOTdtSklOejZiQnJNRXY4TVliUUxqWUNhU0hKWmsveVl1Sjg5c1B2U1Bv?=
 =?utf-8?B?TEJGbE1rUjJLY3NDQm8xd0R5aCtUWmYyTEZ4VExPUkhhalZ5d2VCVXM3UmIz?=
 =?utf-8?B?RnlPQ2tCcm1PZ1pjT3VXdVlTSjh4dzBXWm9FeGZiMW15VDRpRFk0b2s1eUVK?=
 =?utf-8?B?T3VyYk45VzVyTFNCZHpEZGVIaVp2Z2VtZm5sb0l4WjBEVlU2TC9oclFzVXNw?=
 =?utf-8?B?eDdoOXBaOFBjcVNyS2YwdGlVQkY4QXRkdDJZUGN4cE9uYmNpM0JXNFU1cXhD?=
 =?utf-8?B?WWpSWkE0eUFEd3BBOFo3bmI3M3pXMURNSittNUd3cHFUaDN5Sk1GMklndVJF?=
 =?utf-8?B?aGhOMWFUWmpCRGxpRFR0cE94aktPc0RYYUpLREtObTMwUG5HMmRoMkR5ZkFJ?=
 =?utf-8?B?TXhOWldpNUZXRHFWeDVCeGJHKzdMajlxakRocVhZQ2w4SVR5N1V1aWJiUG8y?=
 =?utf-8?B?Z0FhOHNodGJUQ3BRbFJBYXFRL1F1R2lLdWdPNTdtbU8zQnNpcmZ0YzBqQXhN?=
 =?utf-8?B?SXFlcjBxd3BUYm1GOXI4WDV1MTd0dW1ZNVZtMGhSU3pHbEIyNmczMmd5ODBQ?=
 =?utf-8?B?UnRnZklPMll2VWNXWXVabytJY2pOVEhpTmh0bHh0UWFyRDhLZlpEK2hjUC9q?=
 =?utf-8?B?LzZ2WkV0WnNQeGMrQzRjRzAyTHV4dU56bVlJYjgyVkdHSmIyQndBMWxsYkZn?=
 =?utf-8?B?MDJXUXVkbkJPU29yN01sY1lCLzNjRU9BMjJ6QzFEdmZTVDI4clYycXRmbDNh?=
 =?utf-8?B?eXFWbytNMk1uN3lUdDNwQWRHeDRJYThsbDRSa2VKYmRmeFpkdDhVdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C17BBD908B8AA34789DA5CFB858D84B3@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e4f709cb-b754-466d-2021-08df5779f5e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 11:29:03.7275
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 09d+i07Mab7F3trOz75k5MAnn8qhZCPHo8D8PF2nIVhbPsaZj6u92veAZSmIaxijxTg1vAg4oUZMNiLQuHYW0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9830

T24gRnJpLCAyMDI2LTEyLTExIGF0IDExOjI4ICswMTAwLCBNYXR0aGlldSBCYWVydHMgd3JvdGU6
DQo+IEhpIFRhcmlxLA0KPiANCj4gT24gMTAvMTIvMjAyNiAyMDo1NywgVGFyaXEgVG91a2FuIHdy
b3RlOg0KPiA+IEluZ3Jlc3MgUFNQIHBhY2tldHMgY2Fubm90IGJlIG1lcmdlZCBieSB0aGUgSFct
R1JPIEhXIHN0YXRlIG1hY2hpbmUNCj4gPiBiZWNhdXNlIHRoZXkgYXJlIG5vdCBkZWNhcHN1bGF0
ZWQgYW5kIHRoZSBjdXJyZW50IEhXLUdSTyBzdGF0ZQ0KPiA+IG1hY2hpbmUNCj4gPiBkb2VzIG5v
dCB1bmRlcnN0YW5kIFBTUC4NCj4gPiANCj4gPiBUaGlzIHNlcmllcyBkZWNhcHN1bGF0ZXMgUFNQ
IHBhY2tldHMgaW4gc3RlZXJpbmcsIHdoaWNoIGFsbG93cyB0aGUNCj4gPiBub3ctZGVjYXBzdWxh
dGVkIFBTUCBwYWNrZXRzICg9PSBUQ1ApIHRvIGdvIHRocm91Z2ggSFctR1JPIGFuZCBiZQ0KPiA+
IGFnZ3JlZ2F0ZWQuIFRoZSBTUEkgYW5kIFBTUCB2ZXJzaW9uIGZyb20gdGhlIFBTUCBoZWFkZXIg
YXJlIGhhbmRlZA0KPiA+IG9mZg0KPiA+IHRvIHRoZSBkcml2ZXIgaW4gdGhlIENRRSBtZXRhZGF0
YSBmaWVsZHMuIFRoZXkgYXJlIHVzZWQgdG8NCj4gPiB0ZXJtaW5hdGUgdGhlDQo+ID4gSFctR1JP
IHNlc3Npb24gb24gbWlzbWF0Y2gsIGFuZCBhcmUgcmVxdWlyZWQgdG8gY29uc3RydWN0IHRoZSBz
a2INCj4gPiBleHRlbnNpb24gd2hpY2ggaXMgdXNlZCBoaWdoZXIgdXAgaW4gdGhlIHN0YWNrLg0K
PiBGWUksIHRoaXMgc2VyaWVzIHNlZW1zIHRvIGhhdmUgY2F1c2VkIGlzc3VlcyB3aXRoIHRoZSBw
c3AucHkNCj4gc2VsZnRlc3RzOg0KPiANCj4gIyAjIEV4Y2VwdGlvbnwgVHJhY2ViYWNrIChtb3N0
IHJlY2VudCBjYWxsIGxhc3QpOg0KPiAjICMgRXhjZXB0aW9ufMKgwqAgRmlsZSAiL3Nydi92bWtz
ZnQvdGVzdGluZy93dC0NCj4gMTcvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMvbmV0L2xpYi9weS9r
c2Z0LnB5IiwgbGluZSA0NDAsIGluIGtzZnRfcnVuDQo+ICMgIyBFeGNlcHRpb258wqDCoMKgwqAg
ZnVuYygqYXJncykNCj4gIyAjIEV4Y2VwdGlvbnzCoMKgwqDCoCB+fn5+Xl5eXl5eXg0KPiAjICMg
RXhjZXB0aW9ufMKgwqAgRmlsZSAiL3Nydi92bWtzZnQvdGVzdGluZy93dC0NCj4gMTcvdG9vbHMv
dGVzdGluZy9zZWxmdGVzdHMvZHJpdmVycy9uZXQvLi9wc3AucHkiLCBsaW5lIDk0NSwgaW4NCj4g
ZGF0YV9zZW5kX2lwdjZfZXh0aGRyDQo+ICMgIyBFeGNlcHRpb258wqDCoMKgwqAgX2luaXRfcHNw
X2RldihjZmcpDQo+ICMgIyBFeGNlcHRpb258wqDCoMKgwqAgXl5eXl5eXl5eXl5eXg0KPiAjICMg
RXhjZXB0aW9ufCBOYW1lRXJyb3I6IG5hbWUgJ19pbml0X3BzcF9kZXYnIGlzIG5vdCBkZWZpbmVk
LiBEaWQNCj4geW91IG1lYW46ICdpbml0X3BzcF9kZXYnPw0KPiAjICMgRXhjZXB0aW9ufCANCj4g
IyBub3Qgb2sgMTEgcHNwLmRhdGFfc2VuZF9pcHY2X2V4dGhkci5kc3RvcHRzDQo+IA0KPiBodHRw
czovL25ldGRldi1jdHJsLmJvdHMubGludXguZGV2L2xvZ3Mvdm1rc2Z0L25ldC1kcnYvcmVzdWx0
cy85NDkxMjkvMi1wc3AtcHkvDQo+IA0KPiBDYW4geW91IGhhdmUgYSBsb29rLCBwbGVhc2U/DQoN
ClRoZXNlIHNlZW0gdG8gY29tZSBmcm9tIHRoZSBuZXcgY29tbWl0cyBmcm9tIFRvZGQ6DQo0ZWFm
ZDJkNzI0MWIgKCJzZWxmdGVzdHM6IGRydi1uZXQ6IHBzcDogdGVzdCBpcHY2IHRjcCBzb2NrZXQg
d2l0aA0KZXh0ZW5zaW9uIGhlYWRlcnMiKQ0KNjNjZjg1YzRhYTBiICgic2VsZnRlc3RzOiBkcnYt
bmV0OiBwc3A6IHRlc3QgdGhhdCBpcHY0IHBzcCBwYWNrZXRzDQphcmVuJ3QgZnJhZ21lbnRlZCIp
DQouLi5mcm9tIHRoaXMgcmVjZW50bHkgYWNjZXB0ZWQgc2VyaWVzOg0KaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvbmV0ZGV2LzE3OTY2ODYyMDc5MS4zMzg1NzYuMTE4OTExNDYwMTM0Mjk5ODgxODUu
Z2l0LXBhdGNod29yay1ub3RpZnlAa2VybmVsLm9yZy8NCg0KV2hpY2ggd2Fzbid0IGluIG91ciBi
YXNlIHdoZW4gdGhpcyBzdWJtaXNzaW9uIHdhcyBwcmVwYXJlZC4NCkkgd2lsbCByZWJhc2UsIGFk
anVzdCBteSBwYXRjaCB3aGljaCBleHRyYWN0cyB0aGF0IGhlbHBlciB0byBhbHNvDQp1cGRhdGUg
dGhlIG5ld2x5IGFkZGVkIHRlc3RzLCBhbmQgdGhlcmUgd2lsbCBiZSBhIFY3Lg0KDQpDb3NtaW4u
DQo=
