Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137554;
	b=v1G9WoJaTwRLKhAUz+vxTdodl5y02wW2GPSNJ2sK6hITPogSeghrV5Mo7ILt477UtOIR
	 Mir+KMVy4q3KtPizjyQDy+5WvDnwO28tcrcchkFfKxs6mH9FdNhTG8tKFqI/yHkhv0ReQ
	 GBMNub7jLL7+Qw2KZnkzKV6SOeu/l7e8Z2B7TKAmHBjHG/FYF1ebqQ25VrsEpjjWt2qEO
	 +ANrJQ0NEtkGLOn0M362otbG3KqaQeeLL46jH8EM0raCN6VA0q/NulslRm9+g40bIUTkB
	 CmUUD89pn8f+XdNpbBQ3PmLvcNlTXunl6reaT91BWimiUpKv5WRg5g7CoMCrFCHz06Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137554;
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
	bh=RZrJDwhOACvL4fYmvzEzHwrOFg2qqWKENMur5p/Hg6c=;
	b=Ja4HIZcN3G7NQ4UnrPYW8DO2N+2kYC0TBiF8OpjHpnVnYqfagLMecwnlkK6c/VEBAoQZ
	 EqWhiH6TS+YpXkEFCP8oXpcGJhl5KbvS6j6RaJrO0GjxrkLT3lf5dK8tLj7Ja1WRU4K0f
	 nQOdfx1s10Bdn3GgU2t7gbR7wARLRATLkRvVCBjl0Oy4D0PK404tTf7rBSycpPPOJPf8Z
	 vTk1l9pBZvwCWA1n+lSJcBjy6DvqjuGDmHbw2Izvc5OovywtjCjGxXq2aKMKuI/HPhhKf
	 mig0RRRIMvM+oF+mHT9tKB5KCrlRW9h+IGmjjOckmgOdtNDZE8Ecnpfm+qF9FURSFHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b16MNXqT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.34
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010034.outbound.protection.outlook.com [52.101.85.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45BE606A31A;
	Tue,  1 Dec 2026 15:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B45BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=b16MNXqT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iOHH1weGzRC0TS75qOgL4gfWGnw90+jgZJkX9Hs7znE5QqKI3k5jxRrYyAVpTw+3HRl6dzzebliHqv1fhdr6ZhCZEFw06IzkC8eEpeBhVVvJKPlITZNHZpfz/OPhksDtjaG9mpVoGM3kkRoJfd2oLpHYaONpAwPzm2omKtPFyCcCil9NT9B539b/wGZ1RPx9HSb0qVESYTtegKnniSRrdBTrKA/zKwuyetiUJT84vlFKfB8nbkgBpjkaNAu4bZPOFWLe3GE2p13T1N13Xussbhyx2ow5/7Fecr4ECltKme3RJA/SZ41WY00/mX3qS4cDpTrmsS52nFzcdIU7wRTewQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RZrJDwhOACvL4fYmvzEzHwrOFg2qqWKENMur5p/Hg6c=;
 b=mcJHqU85eQXT80l967e1JAw+mGm/x/mq2lL2X+tC+lu68MWWSF7fpKIwNLp/SeHx7VDpXBuKKajPP2ZbS71DBvW9rn+Vi5p1TUM7EIzsWDkyTHTtfcMrYohigEzU+iP2DNQGWDI5HRY4vnSyTtqvShoylCGvVrKVVO4DmtsgIYJINW0SenPlqsP0dKX8OziMFlpWGneaqA/3vt0CxF+iEdPhVtIGXYvNzDL8IXEb3upx9pFGzM81UeIiFDU1y5LgdTeqFTKDBZ/8+PtOClZS06dMvj7gJs1QupT72gwfvgS+E+AFVrD/hGSefO9iHLDuDoEZwVwLi+JJL1E13CWE9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RZrJDwhOACvL4fYmvzEzHwrOFg2qqWKENMur5p/Hg6c=;
 b=b16MNXqTqQdz8fFcBei5CMhZYGRZxFP31fIYQmbpD8mIoWUJr2gg9/jzqqzWouwMBvs0WIUngAH6YPWw9Br7eQYgySW6X0vqQyW9ZHN2STs8U0cpo4TKGHArCKcEFLVkVKha6QgwtoGz8OWJwMy7d2wzBVhiSwMcZstxX3rehSVQltgieM+xCOfEIMfZgPR25pyC3UqP7VZp2642VZ9Ezn82zTfnFo0conQZr0Mtw2+6bTH32pIbFJIxavVD6N0OyHTaXLDP9P5tf1t6i9cD50fClJrNTF1xdi1Z+Tf8E5C2pt1+rAyIZkzN9LKq4EHHSBThGd3u5pbBUCVqcCJNxA==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by PH7PR12MB6809.namprd12.prod.outlook.com
 (2603:10b6:510:1af::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 15:05:45 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:05:45 +0000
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
Subject: Re: [PATCH net-next V5 4/7] net/mlx5e: macsec: Block TC offload when
 MACsec is enabled
Thread-Topic: [PATCH net-next V5 4/7] net/mlx5e: macsec: Block TC offload when
 MACsec is enabled
Thread-Index: AQHdf/nXAPPVjjo3X0W4diI7X86g0rdGhtAAgAHEFoA=
Date: Tue, 1 Dec 2026 15:05:45 +0000
Message-ID: <d317b9161243e477eb4d3393577ba795d2c76312.camel@nvidia.com>
References: <20261129120331.1910180-5-tariqt@nvidia.com>
	 <179604045496.3146.10459707437454849888@kernel.org>
In-Reply-To: <179604045496.3146.10459707437454849888@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|PH7PR12MB6809:EE_
x-ms-office365-filtering-correlation-id: 2ac0716d-f776-434e-d9e7-08df4fbc9372
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|11063799006|5023799004|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021135927099003|261022075727099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 +sihz71PrJEifB8XNKbP9h30/410ssQAAzwahr/V1y/tZJKZ184SmSH+BzNIFAJUYBA5RXzwBKx3W6Jh1nvcKLJGBedp91IFcNT49a4E8Y1QpojCKIgmP3DhwSBXidL0sQEdXtLbdohUJtYPH5ElLYuP+YNyWdkxjZ+vW1qvg9lcJE5Oe6j7vgRMo7Wlx0fosOkRrqad/V8/OvORv5BAW7SllL+fc4OFKAYEAA9j/lz5qtqR1S0RkbgXAdMDPPAInEriVw6Xd3RTqtjurex2tsVd8hyZTfPA1dSx7YW9HoqFIUJWu7iMcbD+OjY5aIzqcDc/+slLVvFMe/tyAIJTSgL5V7C/HA56BQAOXIdUvsaelPMjkeamevCJjr41iEKguW6FM0BV3+KNzyHzjZmhWFChlR9Rt06q/Qbh0aJXqNQyMoyePTCRFtOcqHaRnwYuuJ84dLn6jPF95n6mp8++uYHaP6HFzvmxmUqKUFVL29a1URe3QCkgxtYkVc0L2fEQM4Tpg4/pxQ4LNPNmZQ66XcBcXMIneac3qvhSy9EM17RUCstI+zDbdVraxbrGokkXtYOGL3nNn8/PftbrAuNsAMnQadTkE5RXPecsQ9n9h+T4KDmKZzAeubDsmalCemVWN/3YVU2B8XG0II89b3IvphNe51PasuKgJNdWbjp6hhHaG0TxJZXLXscKJgnUglspQdfLIMSbVz44tI0hAzxkAH/qRiyjxnPC7VTI5Wev/YM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021135927099003)(261022075727099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QXVNNFdSVXJybTkrNHp1Wkk3U2tTMjVGbnpBb2tWNWhPbWlrbk1VV1BkdVVY?=
 =?utf-8?B?U2haQ1pKVE5adnlGV0ZxSVVmNFJ3dTB5RTJ0ZXVQZ1Uyam5uVkdOWWJ6Tmpt?=
 =?utf-8?B?blQ3MEpEeU5XaktXV1ZhbFNFRWlLUjhiazdIV1h1QWJHYVdVMHlrNXFHVkJF?=
 =?utf-8?B?bTAzMUx5QUJtdnpJNDZOWm44MGQ0Z2NZb01xb3BYYWU1dTZtZFIvdUNUM2V2?=
 =?utf-8?B?YmZBNVpZZFpTUVh5cjZ6cUJMd1BrVlJ4N0VrcWk5cUV4S3A4MXZGYnlSbXIr?=
 =?utf-8?B?VlBkZ1NTNW5NMEJjUndQd2pJMWpFdzJreFlTZ2tqNnJtNEdORTlEYVBzNEgx?=
 =?utf-8?B?RlIydmR6c2NtY2RMVFVReFpWT2F3eDEyQ0RqTXRtdWN3RitFOWRDVFRtVzR1?=
 =?utf-8?B?UXN2WVUzRVVQcFh1TU1BQVZMODNBMTB2QUNRRnVHT2QzczZwK0FoNnNCbC9V?=
 =?utf-8?B?cEFNQlFCZnZSS2szNkhXR1RKK1hIMXZLQ0RjRXphZGQ1TlErOHQycTZyYTdH?=
 =?utf-8?B?b1VQMm9Cc09ENXdteGJiYWNRdHpmaDBZWHRGT0U0OVNsL2N2cUg2TnYwUmxo?=
 =?utf-8?B?bEFaTTR2TmUzbUdPeHFqZ2d2a0dxYk8zRi8xeUl4STVMOC9BNDR4c2VvVFJa?=
 =?utf-8?B?N0NCSzNCQWg0YTRDdzhVcXhzTGVqWlJVUFpzVXBhbTZJNG5DWFovNnhOc3Bo?=
 =?utf-8?B?TGJnenZvejU2M2FUV3VkR0RFWTJjQjA2QVFMeFFvMDRidWQyajhIR0c4VGRJ?=
 =?utf-8?B?eDhIampVa1BzZ0VkQUhlWC85alhZeG9XZEdSVGxTQTJjK2dYOGdKSDBudFRO?=
 =?utf-8?B?bUc5czg3MndEQWFCeVBtODNaU0E5b0tURTducWVDYUpONk1OcGQrZ05DL09i?=
 =?utf-8?B?blphbUtKZTdISUJGb3VHeDh3NitSK1VtVE5zL3RRaElGcTlDU3lvVzJFcWk1?=
 =?utf-8?B?RWJyRUt0bnE2MSt0aGhrZTlBNXgwNE81ZThnV25BK1hJbkl6Ti85N3RkRnNt?=
 =?utf-8?B?MzcwL0YyYThHMWZ2M1JycGE4ZElVekk4YXFMNzI5WFY1em5ZZmo5NS9xUTA1?=
 =?utf-8?B?LzlHMVFYZlB3ZUhUK09kZVNLMW13cFNoWEV4eUlLbGZyNTh6RWNlZkM3SWNs?=
 =?utf-8?B?WHEwVTRoL3laT1VxUjA2dVF0UTdzR0NGUCtWMDloeG9URTRJYmZZSmtNMFNm?=
 =?utf-8?B?bmNkZnR3d0FIZW1MWFAxRi81WlI1YkhSOVRqMDVwSVJXT3NXRlc3NlFBWDhv?=
 =?utf-8?B?ZVJ0REw1SUtRR0JDaEFhTnNXZUxONit6ZDNzc1hQbkZyS2g5bzJYNnlPU1M1?=
 =?utf-8?B?eDBnNmVQbFE3UStjL05PRUs1Tm9jMFkxN3NDNDZTZ09lL0VTZVJadUpkLzZV?=
 =?utf-8?B?OWdlWmR5MTRkay9ybEdIQlp5bGZyZzNUN0NJb3p3RGpGU2JLeXRLa2w5dHVn?=
 =?utf-8?B?MVdyanhrQmVSZ0FvbFcraE1FR1FralRFTjN1Z0tLOXFXcnF2Y3NrSVI4Y2c5?=
 =?utf-8?B?dVo4U3ZJa1MxNDVNN1NjYWg4SHZZeWE2bVBUTmU0YjlKSzdrcFBMOUVYMlNM?=
 =?utf-8?B?dHYzeWFzV0hZTUhvZVBtTUowbnZhV202aU1xeTVFTk5HWk5QeGFqZVE4QndO?=
 =?utf-8?B?Q2dLcmNWR1Yzd05UNGtWeFptdGcwL3hhMFVZckVYdnFXZGhUNk9mVVNBTVZS?=
 =?utf-8?B?Y3FicUFuengzRk1BS3BwVERsMHRQUERoTFpnaC9NQ2RPdG1YRUdaeHQ0VllX?=
 =?utf-8?B?SjB5V3VtSGxySzV1SHREeGxnaUtDMnkrVmZQTFJwWjY0cmJmMkUwb0M5cnps?=
 =?utf-8?B?WE9mWmRzakRkd3hlbUx6WjBFT0gveUJXVi9xbWRqYlZVRzBvVXdWRUFZWHNu?=
 =?utf-8?B?OFFSSW1RVnJKejhiRmlPSUZ4NGpMajE5TXNpVHZ0MElZU2xMSVZSZTI3dkxh?=
 =?utf-8?B?U0JNcVZPcWlWMDZmUENrTnEyc0gvUUI2OGROUTlJMlI4OGh5cERYaURGMnJQ?=
 =?utf-8?B?d1pTSy9RNUlZTE1rUzUxWXRsVnVBUGltR2xyeGV2WHpwQmNXejlLNEFiejNu?=
 =?utf-8?B?VDU1djNLNGJEd0tBcUZYaWhZWVZ4UkRNT1FGbkpCNDNlbTIzaWFvVVlDUE92?=
 =?utf-8?B?bVpnRVllLy9xYmxVOS9OYjR5Uk5kM3VCWHF5aFVtN2ZlSXdaYWhYWjBrTVd4?=
 =?utf-8?B?ZU5wWHpQVzhOZW9wdEY3UEpaZVJkQmYrNmxybzZ0Z0F5R0JPZXhpZTZzL2RJ?=
 =?utf-8?B?NzA5QTF0V2Y5ZFZMK3Q2SXEyVkdvbWFZMS9xMDNpS05CRERaRFo1NzdoY0FK?=
 =?utf-8?B?WEU3L1VVN3U2SVlSU0RhRHNJb3pqbXkyU3htZE0xZk9rQWhqbGxLZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <209FD8910C17D04D96D971F77D64A606@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ac0716d-f776-434e-d9e7-08df4fbc9372
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:05:45.6030
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EStjlanS1AefFLXirauyPkGgM2UbtyMm08eRra2b0Hxd/3mNekJ0RsyQLr3K0FiK99cijnG9F2l1gz9cY5Tkdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6809

T24gTW9uLCAyMDI2LTExLTMwIGF0IDEyOjA3ICswMDAwLCBuZXRkZXYtYm90K3Nhc2hpa29Aa2Vy
bmVsLm9yZyB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlr
byBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8gY29uc2lkZXIuDQo+
IA0KPiBDcml0aWNhbDogMCDCtyBIaWdoOiAwIMK3IE1lZGl1bTogMSDCtyBMb3c6IDANCj4gDQo+
IElmIHlvdSBiZWxpZXZlIG5vbmUgb2YgdGhlIGlzc3VlcyBhcmUgbGVnaXRpbWF0ZSwgcGxlYXNl
IHJlcGx5IHRvDQo+IGVhY2gNCj4gaXNzdWUgb2YgTWVkaXVtIHNldmVyaXR5IG9yIGhpZ2hlciBh
bmQgZXhwbGFpbiB3aHkgdGhlIEFJIGlzIHdyb25nLg0KPiBJZiBhbnkgb2YgdGhlbSBhcmUgbGVn
aXRpbWF0ZSBhbmQgeW91IHBsYW4gdG8gcmVzcGluLCBwbGVhc2UgbGV0DQo+IHBhdGNod29yaw0K
PiBrbm93IGJ5IGluY2x1ZGluZyAicHctYm90OiBjciIgYXMgYSBzZXBhcmF0ZSBsaW5lIGF0IHRo
ZSBlbmQgb2YgeW91cg0KPiByZXBseQ0KPiAob25lIHN1Y2ggcmVwbHkgcGVyIHNlcmllcyBpcyBl
bm91Z2gpLg0KPiANCj4gLSBbTWVkaXVtXSBUaGlzIHBhdGNoIG1ha2VzIGV2ZXJ5IGluc3RhbGxl
ZCBNQUNzZWMgUlggZGVjcnlwdCBydWxlDQo+IHRha2UgYQ0KPiDCoCBkZXZpY2Utd2lkZSBUQyBi
bG9jay4NCj4gDQo+IC0tDQo+IA0KPiBuZXQvbWx4NWU6IG1hY3NlYzogQmxvY2sgVEMgb2ZmbG9h
ZCB3aGVuIE1BQ3NlYyBpcyBlbmFibGVkDQo+IA0KPiBUaGlzIHBhdGNoIG1ha2VzIGVhY2ggaW5z
dGFsbGVkIE1BQ3NlYyBSWCBkZWNyeXB0IHJ1bGUgaG9sZCBhIGRldmljZS0NCj4gd2lkZQ0KPiBU
QyBvZmZsb2FkIGJsb2NrLiBUaGUgYmxvY2sgaXMgdGFrZW4gaW4gbWx4NWVfbWFjc2VjX2luaXRf
c2FfZnMoKSBhbmQNCj4gcmVsZWFzZWQgaW4gbWx4NWVfbWFjc2VjX2NsZWFudXBfc2FfZnMoKS4N
Cj4gbWFjc2VjX3VwZF9zZWN5X2h3X2FkZHJlc3MoKQ0KPiBhbHNvIGtlZXBzIFRDIGJsb2NrZWQg
d2hpbGUgaXQgcmVidWlsZHMgdGhlIFJYIHJ1bGVzLg0KPiANCj4gPiBkaWZmIC0tZ2l0DQo+ID4g
YS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fYWNjZWwvbWFjc2Vj
LmMNCj4gPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seDUvY29yZS9lbl9hY2Nl
bC9tYWNzZWMuYw0KPiA+IGluZGV4IDEzODk2ZTljMWQzMzEuLjE0NmYxMDM2ZGJhNDIgMTAwNjQ0
DQo+ID4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9jb3JlL2VuX2Fj
Y2VsL21hY3NlYy5jDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4
NS9jb3JlL2VuX2FjY2VsL21hY3NlYy5jDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC0zMjUs
NiArMzI2LDggQEAgc3RhdGljIHZvaWQgbWx4NWVfbWFjc2VjX2NsZWFudXBfc2FfZnMoc3RydWN0
DQo+ID4gbWx4NWVfbWFjc2VjICptYWNzZWMsDQo+ID4gwqAJbWx4NV9tYWNzZWNfZnNfZGVsX3J1
bGUobWFjc2VjLT5tZGV2LT5tYWNzZWNfZnMsIHNhLQ0KPiA+ID5tYWNzZWNfcnVsZSwgYWN0aW9u
LCBuZXRkZXYsDQo+ID4gwqAJCQkJZnNfaWQpOw0KPiA+IMKgCXNhLT5tYWNzZWNfcnVsZSA9IE5V
TEw7DQo+ID4gKwlpZiAoIWlzX3R4KQ0KPiA+ICsJCW1seDVlX2FjY2VsX3VuYmxvY2tfdGNfb2Zm
bG9hZChtYWNzZWMtPm1kZXYpOw0KPiA+IMKgfQ0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAt
MzU0LDEzICszNTgsMjYgQEAgc3RhdGljIGludCBtbHg1ZV9tYWNzZWNfaW5pdF9zYV9mcyhzdHJ1
Y3QNCj4gPiBtYWNzZWNfY29udGV4dCAqY3R4LA0KPiA+IMKgCXJ1bGVfYXR0cnMuYWN0aW9uID0g
KGlzX3R4KSA/DQo+ID4gTUxYNV9BQ0NFTF9NQUNTRUNfQUNUSU9OX0VOQ1JZUFQgOg0KPiA+IMKg
CQkJCcKgwqDCoMKgwqANCj4gPiBNTFg1X0FDQ0VMX01BQ1NFQ19BQ1RJT05fREVDUllQVDsNCj4g
PiDCoA0KPiA+ICsJaWYgKCFpc190eCkgew0KPiA+ICsJCWVyciA9IG1seDVlX2FjY2VsX2Jsb2Nr
X3RjX29mZmxvYWQocHJpdi0+bWRldik7DQo+ID4gKwkJaWYgKGVycikNCj4gPiArCQkJcmV0dXJu
IGVycjsNCj4gPiArCX0NCj4gPiArDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gQ2FuIG1k
ZXYtPm9mZmxvYWRfYmxvY2subnVtX2Jsb2NrX3RjIGxlYWsgaGVyZSB3aGVuIHRoZSBOSUMgcHJv
ZmlsZQ0KPiBpcw0KPiB0b3JuIGRvd24gd2hpbGUgUlggU0FzIGFyZSBzdGlsbCBpbnN0YWxsZWQ/
DQo+IA0KPiBUaGUgb25seSBwbGFjZSB0aGlzIGJsb2NrIGlzIHJlbGVhc2VkIGlzDQo+IG1seDVl
X21hY3NlY19jbGVhbnVwX3NhX2ZzKCkuDQo+IFdoZW4gdGhlIGVzd2l0Y2ggbW92ZXMgZnJvbSBs
ZWdhY3kgdG8gc3dpdGNoZGV2LCB0aGUgcGF0aCBpczoNCj4gDQo+IG1seDVlX3Zwb3J0X3VwbGlu
a19yZXBfbG9hZCgpDQo+IMKgIG1seDVlX25ldGRldl9jaGFuZ2VfcHJvZmlsZSgpDQo+IMKgwqDC
oCBwcml2LT5wcm9maWxlLT5jbGVhbnVwKHByaXYpID09IG1seDVlX25pY19jbGVhbnVwKCkNCj4g
wqDCoMKgwqDCoCBtbHg1ZV9tYWNzZWNfY2xlYW51cCgpDQo+IA0KPiBtbHg1ZV9tYWNzZWNfY2xl
YW51cCgpIHRlYXJzIGV2ZXJ5dGhpbmcgZG93biB3aXRob3V0IHdhbGtpbmcgdGhlIFJYDQo+IFNB
czoNCj4gDQo+IAltbHg1X25vdGlmaWVyX3VucmVnaXN0ZXIobWRldiwgJm1hY3NlYy0+bmIpOw0K
PiAJbWx4NV9tYWNzZWNfZnNfY2xlYW51cChtZGV2LT5tYWNzZWNfZnMpOw0KPiAJZGVzdHJveV93
b3JrcXVldWUobWFjc2VjLT53cSk7DQo+IAltbHg1ZV9tYWNzZWNfYXNvX2NsZWFudXAoJm1hY3Nl
Yy0+YXNvLCBtZGV2KTsNCj4gCW11dGV4X2Rlc3Ryb3koJm1hY3NlYy0+bG9jayk7DQo+IAlrZnJl
ZShtYWNzZWMpOw0KPiANCj4gVGhlIG5ldGRldiBzdGF5cyByZWdpc3RlcmVkIGR1cmluZyBhIHBy
b2ZpbGUgY2hhbmdlLiBUaGUgTUFDc2VjIGNvcmUNCj4gKG1hY3NlY19ub3RpZnkoKSBpbiBkcml2
ZXJzL25ldC9tYWNzZWMuYykgb25seSBkZWxldGVzIHNlY3lzIG9uDQo+IE5FVERFVl9VTlJFR0lT
VEVSLCBzbyBtZG9fZGVsX3NlY3kgaXMgbmV2ZXIgY2FsbGVkIGVpdGhlci4NCj4gDQo+IFVubGlr
ZSBJUHNlYywgTUFDc2VjIGRvZXMgbm90IGNhbGwgbWx4NV9lc3dpdGNoX2Jsb2NrX21vZGUoKSwg
c28NCj4gbm90aGluZw0KPiBwcmV2ZW50cyB0aGlzIG1vZGUgY2hhbmdlLg0KPiANCj4gQWZ0ZXIg
dGhlIHN3aXRjaCwgbnVtX2Jsb2NrX3RjIHN0YXlzIGFib3ZlIHplcm8gaW4gc3RydWN0DQo+IG1s
eDVfY29yZV9kZXYuDQo+IEl0IGlzIG9ubHkgaW5pdGlhbGl6ZWQgYXQgbWRldiBpbml0IGFuZCBp
cyBuZXZlciByZXNldC4gVGhlIHVwbGluaw0KPiByZXByZXNlbnRvciByZXVzZXMgdGhlIHNhbWUg
bmV0ZGV2LCBhbmQgaXNfdGNfYWNjZWxfY2hlY2tfbmVlZGVkKCkNCj4gcmV0dXJucyB0cnVlIGZv
ciBpdC4gRXZlcnkgbWx4NWVfY29uZmlndXJlX2Zsb3dlcigpIG9uIHRoZSB1cGxpbmsNCj4gd291
bGQNCj4gdGhlbiBmYWlsIGluIG1seDVlX3RjX2Jsb2NrX2FjY2VsX29mZmxvYWQoKToNCj4gDQo+
IAlpZiAobWRldi0+b2ZmbG9hZF9ibG9jay5udW1fYmxvY2tfdGMpDQo+IAkJcmV0ID0gLUVCVVNZ
Ow0KPiANCj4gR29pbmcgYmFjayB0byBsZWdhY3kgbW9kZSBkb2Vzbid0IHNlZW0gdG8gcmVjb3Zl
ciBlaXRoZXIuDQo+IG1seDVlX21hY3NlY19pbml0KCkgYWxsb2NhdGVzIGEgZnJlc2gsIGVtcHR5
IGNvbnRleHQsIHNvIGEgbGF0ZXINCj4gbWRvX2RlbF9zZWN5IGNhbid0IGZpbmQgdGhlIGRldmlj
ZSBhbmQgbmV2ZXIgdW5ibG9ja3MuIFRDIG9mZmxvYWQgb24NCj4gdGhlDQo+IHVwbGluay9OSUMg
bmV0ZGV2IHdvdWxkIHN0YXkgZGlzYWJsZWQgdW50aWwgdGhlIG1seDVfY29yZV9kZXYgaXMNCj4g
cmUtcHJvYmVkLg0KPiANCj4gRHJvcHBpbmcgU0EgcnVsZXMgZHVyaW5nIHByb2ZpbGUgdGVhcmRv
d24gaXMgYW4gb2xkZXIgcHJvYmxlbS4gVGhlDQo+IHBlcnNpc3RlbnQgZGV2aWNlLWxldmVsIFRD
IGJsb2NrIGlzIHdoYXQgdHVybnMgaXQgaW50byBhIGxhc3RpbmcgVEMNCj4gb2ZmbG9hZCBvdXRh
Z2UuIExhdGVyIHBhdGNoZXMgaW4gdGhlIHNlcmllcyBkb24ndCBzZWVtIHRvIHRvdWNoDQo+IG1s
eDVlX21hY3NlY19jbGVhbnVwKCkgb3IgdGhlIHByb2ZpbGUtY2hhbmdlIHBhdGguDQo+IA0KPiBT
aG91bGQgbWx4NWVfbWFjc2VjX2NsZWFudXAoKSByZWxlYXNlIHRoZSBUQyBibG9ja3MgaGVsZCBi
eSBpbnN0YWxsZWQNCj4gUlgNCj4gcnVsZXM/IEFsdGVybmF0aXZlbHksIHNob3VsZCBNQUNzZWMg
Ulggb2ZmbG9hZCBibG9jayB0aGUgZXN3aXRjaCBtb2RlDQo+IGNoYW5nZT8NCj4gDQoNClRoaXMg
aXMgcHJlZXhpc3RpbmcsIGFuZCB0aGF0J3Mgbm90IHRoZSBvbmx5IHNjZW5hcmlvIHRoaXMgY2Fu
IGJlDQp0cmlnZ2VyZWQgaW4uIG1seDVlX2RldGFjaF9uZXRkZXYoKSBhbHNvIGludm9rZXMgbWx4
NWVfbWFjc2VjX2NsZWFudXAoKQ0Kd2hpY2ggZG9lc24ndCBmdWxseSByZWxlYXNlIHRoZSBSWCBy
ZXNvdXJjZXMuDQpJIGhhdmUgYSBzZXJpZXMgb2YgbWFjc2VjIHBhdGNoZXMgdG8gYWRkcmVzcyB0
aGlzIChhbmQgc2V2ZXJhbCBvdGhlcg0KbWx4NSBtYWNzZWMgaXNzdWVzKSwgd2Ugd2lsbCBzZW5k
IHRoaXMgdG8gdGhlIE1MIHdoZW4gZmluYWxpemVkLg0KDQpDb3NtaW4uDQo+IA0K
