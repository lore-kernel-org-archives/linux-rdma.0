Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137077;
	b=V3Rxzn/lGicg4Tup7I8ZcNY3MR/FwC09vRrlNfU9iDbo6xFrFVw8W30FKvX0m2ca9+pw
	 C/YQhEg2jQ+XYrl9qZHENNPlvIIEz40mZLHIBNNshEnARPMikC7nEo++l5SrmDHO/BmmS
	 +xrG1QXZEa0k7q7a7Vg6T1n2mfdRWPHCiA0AAUcBrJ3ymbxrDTGmUKqv8ox3DM5WNGzzQ
	 ekpn0PrNfKgq1HGkwUl5zd3AAspqNWNIhpG8C9VO1xfnPtnLoOgaiei0uwTS/jKJrSud4
	 IDHkYz3/eEs2JkiQrh8tSjBeHnCSVcI1hoOgCvRHeouBJOnVB+2kcag6RHTJJWTy+lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137077;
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
	bh=rgGtxETw2J+nW4agAtrhmcaeSaKoxDSTyMkrw4lBhDg=;
	b=giUcIfnq9DV6rJ+od434GmCHnqHJj54FK97yRfoDViXZelGYfKhaeI+C+Sh7j1FhfLL7
	 zlJxeAB/dmMb/rBQof8FmaWCqHWTLqx7c3dv4+4DVip7Q8w+o875ya6OceEZnZa12zdGP
	 RUxptz6rDjBabnbHRQKXQ29+0mi3BIrIgGkRaJmclgNy9MWkG6NJgP50ENNle8HhDmv0C
	 ujfd2yTWtaKxiBPfebQ2guWeU/2uroT8MTzYS/DLXD0oK1RZ47oK09+03Sl5PlFnuhp9o
	 IrKwHy1BYxxWF3HnJNF2U59yqJKHwNzQYLUnLtImt5LVpYqnt0YT/apBcwn5LKOTKkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KS4MBXQE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.51
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013051.outbound.protection.outlook.com [40.93.196.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1B1606A31A;
	Tue,  1 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KS4MBXQE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R4oA9c7hUQkLAhqVr5B0+xNNw9FOkbnvvdHVdlAOB/KgnwrjsFjCx5nKzUqXqPByV3z2agfqtWKcKQ3li1zy6Q2UcZVkWdFCqD6e57YOX3cAzVj+61vgGUCMot7qnfxQEks0nNEHgwJ9tXU3Z/+etF9aN61bLjtq9pf/QGpZYYWw9oUuT9MPcAkLPp80FIx5XAvyTMmSGK9GZMcb0iGb5wXkcIyJ6OFZlhVQyZAr5sO/XPDU19+RD7lgip2AEvJ0tJGsjA5sSJDdWFz8nb04OHu4mNH8EXKP/XeBBdx6k0AnivOGRb7tk7utqqHrRDJYChuiCExEPFrZ1BVzsHFM/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rgGtxETw2J+nW4agAtrhmcaeSaKoxDSTyMkrw4lBhDg=;
 b=rk8oIbyiUQpiES3gZ/F7o3FdlJ/pIWqn1sxtqhYZRPQU7zqFPAv58LYUaOpAtWl8ZeCDflDbR2Xx1pL7kHQNF5Jfn8BSXLcxiBES/OrKl/X1Rx9p4h1Wi8Wp+gCkhcXRzePvhVtvLrGxGFj4/dWTYCmMwNolm/hkphDIKIX7KekG5sUOIzx2hYx54fn6R++sdUz/co5nzbtZhFF5bpzLrF6mPw68FKDnKZqPAz5hbHw9snL7brdqGcfnztCDavss/6P2C1NHbFv6gKw1o5XpxTeGLK95FDHYDahXc3UzCrFAmRkI+nqBUf5hV1zGxUrmYRRatKYwdPLlY+FY6DRFug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rgGtxETw2J+nW4agAtrhmcaeSaKoxDSTyMkrw4lBhDg=;
 b=KS4MBXQEaQubEgcpSauSaXIDPyUKQekPfJ+teByQdPFNClnKndjxMbndzigLrIzFLVAxHvIcbPcODODvL5fu0tEjYZOESJFGnuxpmin+w5bYibr9IWwdbcU/J1o8wSSrDjqQjVPCC1TLrTEqS2q6Xos9dJPY+ZHfl2qqXr+xd/Zj14kZi+rs6NTEmC4Qs0Ygcy3qIstHBssmWKkqS8eecQ1BbaOPi8LkNOfymyh/Ny+l7Pb3q1GEBEwO65fjSBBj5wH1GfHokNvhHscLiso8riPJ3CxuLsIVzcVgqAHdjcm3DlL9caMEN63WFx7n9PDRUhgorgv0pHDEGTY9cqInYQ==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by PH7PR12MB7235.namprd12.prod.outlook.com
 (2603:10b6:510:206::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:57:47 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:57:47 +0000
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
Subject: Re: [PATCH net-next V5 1/7] net/mlx5e: Generalize TC <-> IPsec mutual
 exclusion
Thread-Topic: [PATCH net-next V5 1/7] net/mlx5e: Generalize TC <-> IPsec
 mutual exclusion
Thread-Index: AQHdf/nL6kXx/J9wfkmVzXaFrYZxi7dGhs0AgAHB34A=
Date: Tue, 1 Dec 2026 14:57:47 +0000
Message-ID: <ddf085eabe017852d1aa59128d90876be2ef5204.camel@nvidia.com>
References: <20261129120331.1910180-2-tariqt@nvidia.com>
	 <179604045242.3146.11465224103483791527@kernel.org>
In-Reply-To: <179604045242.3146.11465224103483791527@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|PH7PR12MB7235:EE_
x-ms-office365-filtering-correlation-id: 4f00dbcf-71bc-4ec9-6c0b-08df4fbb7678
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|4143699003|22082099003|18002099003|38070700021|10067099003|56012099006|11063799006|261026140227099003|261026121527099003|261028144727099003|261021135927099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003;
x-microsoft-antispam-message-info:
 hYmlWpiwMdoCJYTIJDRAAM4x++E3gk6VvOEF0J199eEq4lHfZQYZP2D5kaWkaLvOIkL5PoZ/2gkRjuqsSOx3tZ9jRzOSjgeVuPr7ib6M4vR0inBILGAeubXYeEOfov61mCBZNCuRbXSG6AbTKn1nnCOVwb1iHT6TJm0PI+3Sp+4uRWiWfUDJUQP9P4XfbzLTnPgdyjpw9h0qOc4NxsTIqqrEH7xXKEFprtrgl0sM3zDZdrU638QTsgVCcKVtoeJhc87EHyaC/bLMWeylnUED9P0LbWsEG1s1hi+7gPhI0OQjGwVCOhhgoTERXsyc5csjxNotr+qyWW9z0Lj1ybk1YAjA+dHlTYUkR3QjxaItH46J65LvkwdSYB2JyusyxHTAjEjRbKlxKg4CTys4EyIRASNSespHX2OzRfcXmuI5VH4lu8pLTT5zRU1cy0rDTEYQCUi7hN9RdKiwAAdwZKqQwwZlAcdXPfqaEqVXcdoVZLs64PdSPKacevBKWBqCUk2yPLfic/aMKrZLsjF7qnhL77biMQKeyKxFEu7CsAUIZVnPjM8C03CcxZAp9oR4Lk+qFBEZ8tJLvZb+gv4SRfelUJWg/EOg6eRYBnVjgLpvMldLjgMZaXziM4Dgsj2IAhEhjBGYoTGtbWGjkyXXvF02jz1JWI4FT8rhnL4mapr8Bs3biAU+yRXsSod4UNOWJSmqDGbVOsdv4JOnZqve6dWJ/zJs4xKALhcz2vznh4QrMUA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(4143699003)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(11063799006)(261026140227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UnpXZmNtNW5uNjRZMXF2cFhVQVNZbW56MGUxZkVhc0MwbVdvODZpVkZoZzk4?=
 =?utf-8?B?U2NRM0xmKzhnbU5YSjlvNXFKQ2JzR1VhNURpTTRKc1h3NzRoeFAvTjB5cVAz?=
 =?utf-8?B?enZQVThuNFNtVmJ4bXAvTnVJZzhsWURPSzJWL2tQLzJTdFpCZ0RPelBrM0JE?=
 =?utf-8?B?cm5WdWM3UHlxMStxcFNwMlZLYWhLckU1dGhLQUo3amwxUnNXcU84U3FpbWtT?=
 =?utf-8?B?dHBSZWJ6SEJ1Tll5NFBwazVFZkFoelFjTFduQUV5Y2p3aGpEbFV1S2NlUFBY?=
 =?utf-8?B?cGxBWWpTdWdOTmJ2OTQxaW9mS0lQQnVIZ3JJSVJZMytwOFRWT3FYMXQ1bW5O?=
 =?utf-8?B?bUttb1RXbnRxSXo2L09qQ0ppQWlVSEJUQk1yNk5kSkZFQ0lYZGJOcnNaZjNh?=
 =?utf-8?B?allEL0ZrQ3cxYU5pNCtSMElWMWUvbEN1VXpOcmNyUkxjZTRQUXBUaWczZEJi?=
 =?utf-8?B?azBtZ2Y2LzJlV1BkL0dNUC9rWHV2UXl4dzFLY1o1aHdhanFkZGpWdTNrVEJk?=
 =?utf-8?B?ZTdmcmVseCtvSGpPSEhCRktvYm9wM2VjbTNVQ1lEUk9ZUFhjbmhiM3ZpRmtJ?=
 =?utf-8?B?NnVjc2hMWEdjTXc2RGd3YTdHbG5rTjdVd21vbkRza3RmMWFrK2s0dGc3UTJ3?=
 =?utf-8?B?c0Uwck55ajRSUktvaER5eUZIclNYWFdkNHFKWVV2VXpzT2ZPUUgwZSt4WWh1?=
 =?utf-8?B?bjZFRkNmUHNoM1VMOXd0VGFuR0pOS0tESmxSQ0U0K0N0RHNZZlZ1aGZhLzBL?=
 =?utf-8?B?WXNSUHRaaHdjeEw0NTBtS0lVTlBlK2FwNit5YXE2YjZ5aEhWdG45WEVYK2Zv?=
 =?utf-8?B?QjhtOXNOdXhrd0lZZ3Zyd0w5WjJadE5JY0Y0clJYQm9ONmZHbDVWUzBwd0lX?=
 =?utf-8?B?d2ZuVDNGT0dWY0VvSUUrWlR4WHlzVlVhaXVoS2VEeTIxRXNXd2hlbHl1Z0Jr?=
 =?utf-8?B?U0J6c1EyYXduZUNTQkFJbm9tdjREQkh6WU1HRnYxcmorSld4UXVZanZXOHp1?=
 =?utf-8?B?cFpxQXZ0VkdRRVhSWjVrVkp2ZEhlOUd6eUdWcHY1VC9iRXYyWmlSR1JWWldD?=
 =?utf-8?B?cEREMTdCRGwwTUZPZWxSNXdNaTcrY2plNnpkbGs4M0lkK3ZNYTF0STVEa01I?=
 =?utf-8?B?WHEzMm5PeFRxQlVkVnpoMENVemlEU3BaV3RqeFM3dHRNNXNuaGU1ZHpYL2pw?=
 =?utf-8?B?ZGhodHprTTczZXhJc3lmNlNBdi9iSGNsRS9mUzBOaWs4aXA3V1phK3JrSHgw?=
 =?utf-8?B?NjIyUlJlMmR5WTJDQ2gvNEZjZlRRRWFkazZZbytlaFFuWHViTmxIMnFyTU5j?=
 =?utf-8?B?ZTR0SXZHNlpHQlFUSEd3ZVpXR0pYc29vSFllUHNJSUdHaDVON0hvWTBvbkF1?=
 =?utf-8?B?Q2dPdGFYNVlSS3BtM3lEZE45Q1FoQ2lDQnJYNWI0a0pFeGtwbWp6NTJTenRz?=
 =?utf-8?B?ZHgxaXFyTGVtelBUOHRnR3JaWjVMdVZYNlVTZHN2T0RSaVdLNUYwcnFtcDVk?=
 =?utf-8?B?SDRxWk9xWi85Q3VobXd0SVNRbWtiaXpPbUVySHQycWk3T1hGVmRmeFBNWUU1?=
 =?utf-8?B?a0ZhOXExUlFrS2FuTWluRit4TUMxOXBsLzQ0bTFPY0VMempsTUZkeFF2L0NI?=
 =?utf-8?B?dmd5V1hmUXJINTRWVlpZblBiUzdvMnA5MWRKeklYMUpSZFFNMGZFZm9FblFo?=
 =?utf-8?B?WnNiUFdGeGdlMittUVYvU0VrLzg5TFJnMklZYkFsSnBGSU9pQ1NiS3puOUtk?=
 =?utf-8?B?U0g1YVpGbGM0VFdpT3NlUzBFcnNDK3JiMU5SL0FSdi9WeHNoMEc1M25BZnZj?=
 =?utf-8?B?TlY3M0dKcGhvblAyQTZ1aDFqYjlySHlzK2xHTE1IblloTzFzMk9QaW5YUUE3?=
 =?utf-8?B?bHNxSFhvUHA2QnN6UnNiWk5CZmYxSnJwb0VhK2xYbVF0WS82S0ZLZWJQSUNO?=
 =?utf-8?B?V2VlbFB5REdhUWNGSDQ1SHBSdEhTSmVSUGhYYVpsL3RPamx5eTB6OW9qN1lv?=
 =?utf-8?B?TFlJMVZQbXhmdFExQU1aLy9HUzVMUmVra3kySVBWc0pVRS93NDdQM2xTNEl4?=
 =?utf-8?B?K1dENDRUN1NXZC96ZDVKMUs4VG84dk9nOWFaRDJ3QVg1dXo1VHdvTGx3b0hv?=
 =?utf-8?B?RlJwbUNTTFJaS3VWUUxsUXRaK1RYOTA2bU9BSUJSd1dqUmRlM0F3bzhIenZX?=
 =?utf-8?B?TW9GSVlvNTNwcEhqanFuVTlvbko2RXRUVVRJTVdZbWs3cUE3Q2g2N2lnZkFJ?=
 =?utf-8?B?MTAzdTNrRlJaQzlmOWlzM0dsZEpmci8va0NtUkhCL2F2NDNvZ1JkUTV2OThw?=
 =?utf-8?B?ZDNsbmdPRFFhY0hEM2pETksxK2RUaDZYSXVTcnpFR0VEUmNUc0R2dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <81C8D38F967CE44598AC668BAE5D137B@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f00dbcf-71bc-4ec9-6c0b-08df4fbb7678
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 14:57:47.4900
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NeQIcaMMt4OmLbYQwTwTuWKjbEq+jN11Y4cehz6OtNoj6nSIPXlBBrfyFcPs4eUYhkG87D0ffYgf1KhHg8PVkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7235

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
bm91Z2gpLg0KPiANCj4gLSBbTWVkaXVtXSBUaGUgbnVtX2Jsb2NrX2FjY2VsIGNvdW50IGxlYWtz
IG9uIFBNIHN1c3BlbmQvcmVzdW1lIHdoaWxlDQo+IFRDDQo+IMKgIGZsb3dlciBydWxlcyBhcmUg
aW5zdGFsbGVkIG9uIHRoZSBQRiBuZXRkZXYgaW4gTklDIChsZWdhY3kpIG1vZGUuDQo+IA0KPiAt
LQ0KPiANCj4gbmV0L21seDVlOiBHZW5lcmFsaXplIFRDIDwtPiBJUHNlYyBtdXR1YWwgZXhjbHVz
aW9uDQo+IA0KPiBUaGlzIGNvbW1pdCBtb3ZlcyB0aGUgVEMvSVBzZWMgbXV0dWFsIGV4Y2x1c2lv
biBoZWxwZXJzIHRvIGVuX2FjY2VsLmgNCj4gYXMNCj4gbWx4NWVfYWNjZWxfeyx1bn1ibG9ja190
Y19vZmZsb2FkKCkgYW5kIHJlbmFtZXMgbnVtX2Jsb2NrX2lwc2VjIHRvDQo+IG51bV9ibG9ja19h
Y2NlbC4gSXQgYWxzbyBkcm9wcyB0aGUgQ09ORklHX01MWDVfRU5fSVBTRUMgY2hlY2sgZnJvbQ0K
PiBpc190Y19hY2NlbF9jaGVja19uZWVkZWQoKSwgc28gdGhhdCBmb2xsb3ctdXAgcGF0Y2hlcyBj
YW4gdXNlIHRoZQ0KPiBzYW1lIGdhdGUNCj4gZm9yIFBTUCBhbmQgTUFDc2VjLg0KPiANCj4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9jb3JlL2VuX3Rj
LmMNCj4gPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seDUvY29yZS9lbl90Yy5j
DQo+ID4gaW5kZXggNjE1YWYzYWNkYjllYi4uMDNiYWRlODZjMzhjMiAxMDA2NDQNCj4gPiAtLS0g
YS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fdGMuYw0KPiA+ICsr
KyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seDUvY29yZS9lbl90Yy5jDQo+ID4g
QEAgLTQ4MjEsMTQgKzQ4MjEsMTUgQEAgc3RhdGljIGJvb2wNCj4gPiBpc19mbG93X3J1bGVfZHVw
bGljYXRlX2FsbG93ZWQoc3RydWN0IG5ldF9kZXZpY2UgKmRldiwNCj4gDQo+IFsgLi4uIF0NCj4g
DQo+ID4gLXN0YXRpYyBib29sIGlzX3RjX2lwc2VjX29yZGVyX2NoZWNrX25lZWRlZChzdHJ1Y3Qg
bmV0X2RldmljZQ0KPiA+ICpmaWx0ZXIsIHN0cnVjdCBtbHg1ZV9wcml2ICpwcml2KQ0KPiA+ICtz
dGF0aWMgYm9vbCBpc190Y19hY2NlbF9jaGVja19uZWVkZWQoc3RydWN0IG5ldF9kZXZpY2UgKmZp
bHRlciwNCj4gPiArCQkJCcKgwqDCoMKgIHN0cnVjdCBtbHg1ZV9wcml2ICpwcml2KQ0KPiA+IMKg
ew0KPiA+IC0JaWYgKCFJU19FTkFCTEVEKENPTkZJR19NTFg1X0VOX0lQU0VDKSkNCj4gPiAtCQly
ZXR1cm4gZmFsc2U7DQo+ID4gLQ0KPiA+IMKgCWlmIChmaWx0ZXIgIT0gcHJpdi0+bmV0ZGV2KQ0K
PiA+IMKgCQlyZXR1cm4gZmFsc2U7DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gV2l0aG91
dCB0aGUgSVNfRU5BQkxFRChDT05GSUdfTUxYNV9FTl9JUFNFQykgY2hlY2ssIGV2ZXJ5IHN1Y2Nl
c3NmdWwNCj4gbWx4NWVfY29uZmlndXJlX2Zsb3dlcigpIG9uIHRoZSBQRiBuZXRkZXYgbm93IGlu
Y3JlbWVudHMNCj4gbnVtX2Jsb2NrX2FjY2VsIGluDQo+IGV2ZXJ5IGJ1aWxkLiBUaGF0IGNvdW50
IGlzIGJlY29taW5nIHRoZSBnYXRlIGZvciBJUHNlYywgUFNQIGFuZA0KPiBNQUNzZWMuIENhbg0K
PiBpdCBsZWFrIGFjcm9zcyBQTSBzdXNwZW5kL3Jlc3VtZSBpbiBOSUMgKGxlZ2FjeSkgbW9kZT8N
Cj4gDQo+IFRoZSBvbmx5IGRlY3JlbWVudCBpcyBpbiBtbHg1ZV9kZWxldGVfZmxvd2VyKCkuIEl0
IG9ubHkgcnVucyB3aGVuIHRoZQ0KPiBmbG93J3MgY29va2llIGlzIHN0aWxsIGluIHRoZSBkcml2
ZXIncyB0YyBoYXNodGFibGUuDQo+IA0KPiBPbiBzeXN0ZW0gc3VzcGVuZCB0aGUgbmV0ZGV2IHN0
YXlzIHJlZ2lzdGVyZWQsIHNvIHRoZSBUQyBjb3JlIGtlZXBzDQo+IGl0cw0KPiBmaWx0ZXJzLiBU
aGUgZHJpdmVyIHN0aWxsIGZyZWVzIGl0cyBmbG93cywgdGhvdWdoOg0KPiANCj4gbWx4NV9zdXNw
ZW5kKCkNCj4gwqAgbWx4NV91bmxvYWRfb25lKGRldiwgdHJ1ZSkNCj4gwqDCoMKgIG1seDVfZGV0
YWNoX2RldmljZShkZXYsIHRydWUpDQo+IMKgwqDCoMKgwqAgbWx4NWVfc3VzcGVuZCgpDQo+IMKg
wqDCoMKgwqDCoMKgIF9tbHg1ZV9zdXNwZW5kKCkNCj4gwqDCoMKgwqDCoMKgwqDCoMKgIG1seDVl
X2RldGFjaF9uZXRkZXYoKQ0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHByb2ZpbGUtPmNsZWFu
dXBfcngoKSA9PSBtbHg1ZV9jbGVhbnVwX25pY19yeCgpDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgIG1seDVlX3RjX25pY19jbGVhbnVwKCkNCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgIHJoYXNodGFibGVfZnJlZV9hbmRfZGVzdHJveSgmdGMtPmh0LA0KPiBfbWx4NWVfdGNf
ZGVsX2Zsb3csIE5VTEwpOw0KPiANCj4gVGhlIGRlc3Ryb3kgY2FsbGJhY2sgZG9lcyBub3QgZHJv
cCB0aGUgY291bnQ6DQo+IA0KPiBkcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2Nv
cmUvZW5fdGMuYzpfbWx4NWVfdGNfZGVsX2Zsb3coKQ0KPiB7DQo+IAkuLi4NCj4gCW1seDVlX3Rj
X2RlbF9mbG93KHByaXYsIGZsb3cpOw0KPiAJa2ZyZWUoZmxvdyk7DQo+IH0NCj4gDQo+IE9uIHJl
c3VtZSwgbWx4NWVfYXR0YWNoX25ldGRldigpIGNyZWF0ZXMgYSBuZXcsIGVtcHR5IGhhc2h0YWJs
ZS4gV2hlbg0KPiB0aGUNCj4gdXNlciBsYXRlciBkZWxldGVzIHRoZSBmaWx0ZXJzLCBtbHg1ZV9k
ZWxldGVfZmxvd2VyKCkgbWlzc2VzIHRoZQ0KPiBsb29rdXAuDQo+IEl0IHJldHVybnMgYmVmb3Jl
IGl0IHJlYWNoZXMgbWx4NWVfdGNfdW5ibG9ja19hY2NlbF9vZmZsb2FkKCk6DQo+IA0KPiAJZmxv
dyA9IHJoYXNodGFibGVfbG9va3VwKHRjX2h0LCAmZi0+Y29va2llLCB0Y19odF9wYXJhbXMpOw0K
PiAJaWYgKCFmbG93IHx8ICFzYW1lX2Zsb3dfZGlyZWN0aW9uKGZsb3csIGZsYWdzKSkgew0KPiAJ
CWVyciA9IC1FSU5WQUw7DQo+IAkJZ290byBlcnJvdXQ7DQo+IAl9DQo+IA0KPiBvZmZsb2FkX2Js
b2NrIGlzIHNldCB1cCBvbmx5IG9uY2UsIGluIG1seDVfbWRldl9pbml0KCksIGFuZCBpcyBuZXZl
cg0KPiByZXNldC4NCj4gZXN3LT51c2VyX2NvdW50LCBieSBjb250cmFzdCwgaXMgcmVzZXQgb24g
dGhlIGxlZ2FjeSBhbmQgb2ZmbG9hZHMNCj4gaW5pdA0KPiBwYXRocy4gU28gbnVtX2Jsb2NrX2Fj
Y2VsIHdvdWxkIHN0YXkgbm9uLXplcm8gZm9yIHRoZSBsaWZlIG9mIHRoZQ0KPiBtZGV2Lg0KPiAN
Cj4gV291bGRuJ3QgZXZlcnkgbGF0ZXIgbWx4NWVfYWNjZWxfYmxvY2tfdGNfb2ZmbG9hZCgpIGNh
bGwgb24gdGhpcyBtZGV2DQo+IHRoZW4NCj4gcmV0dXJuIC1FQlVTWSB1bnRpbCB0aGUgZHJpdmVy
IGlzIHJlbG9hZGVkPw0KPiANCj4gCWlmIChtZGV2LT5vZmZsb2FkX2Jsb2NrLm51bV9ibG9ja19h
Y2NlbCkNCj4gCQlyZXQgPSAtRUJVU1k7DQo+IA0KPiBUaGUgbGVha2luZyB0ZWFyZG93biBwYXRo
IGRhdGVzIGZyb20gY29tbWl0IGM4ZTM1MGU2MmZjNSwgd2hlcmUgaXQNCj4gb25seQ0KPiBhZmZl
Y3RlZCBJUHNlYyBwYWNrZXQgb2ZmbG9hZCBpbiBDT05GSUdfTUxYNV9FTl9JUFNFQyBidWlsZHMu
IFdpdGgNCj4gdGhpcw0KPiBwYXRjaCBhbmQgdGhlIGZvbGxvdy11cHMsIG9uZSBsZWFrZWQgVEMg
Y291bnQgd291bGQgYmxvY2sgSVBzZWMgU0ENCj4gYW5kDQo+IHBvbGljeSBhZGQsIFBTUCBSWCBl
bmFibGUgYW5kIE1BQ3NlYyBSWCBTQSBhZGQuIFRoYXQgaW5jbHVkZXMgYnVpbGRzDQo+IHdpdGhv
dXQgSVBzZWMuIEF0IHRoZSBlbmQgb2YgdGhlIHNlcmllcywgdGhlIF9tbHg1ZV90Y19kZWxfZmxv
dygpIGFuZA0KPiBtbHg1ZV90Y19uaWNfY2xlYW51cCgpIHBhdGggc3RpbGwgaGFzIG5vIHVuYmxv
Y2suDQo+IA0KPiBUaGUgb3RoZXIgdGVhcmRvd24gcGF0aHMgbG9vayBmaW5lOg0KPiANCj4gLSBI
ZWFsdGggcmVjb3ZlcnksIGZ3IHJlc2V0LCBkZXZsaW5rIHJlbG9hZCBhbmQgZHJpdmVyIHVubG9h
ZCB1c2UNCj4gwqAgc3VzcGVuZD1mYWxzZS4NCj4gLSBfbWx4NWVfcmVtb3ZlKCkgY2FsbHMgdW5y
ZWdpc3Rlcl9uZXRkZXYoKSBiZWZvcmUgX21seDVlX3N1c3BlbmQoKSwNCj4gc28NCj4gwqAgdGhl
IFRDIGNvcmUgZmx1c2hlcyB0aGUgZmlsdGVycyB0aHJvdWdoIG1seDVlX2RlbGV0ZV9mbG93ZXIo
KQ0KPiBmaXJzdC4NCj4gLSBJbiBzd2l0Y2hkZXYgbW9kZSwgbWx4NWVfdnBvcnRfdXBsaW5rX3Jl
cF91bmxvYWQoKSB1bnJlZ2lzdGVycyB0aGUNCj4gwqAgbmV0ZGV2IGJlZm9yZSB0aGUgcHJvZmls
ZSBjaGFuZ2UuDQo+IA0KPiBTbyB0aGlzIGFwcGVhcnMgc3BlY2lmaWMgdG8gUE0gc3VzcGVuZCBp
biBOSUMgbW9kZS4NCj4gDQo+IFNob3VsZCBtbHg1ZV90Y19uaWNfY2xlYW51cCgpIGFsc28gZHJv
cCB0aGUgbnVtX2Jsb2NrX2FjY2VsIGNvdW50IGZvcg0KPiBlYWNoDQo+IGZsb3cgaXQgZnJlZXM/
DQo+IA0KDQpUaGlzIGlzIGEgcHJlZXhpc3RpbmcgYnVnIGludHJvZHVjZWQgYnkgY29tbWl0IGM4
ZTM1MGU2MmZjNQ0KKCJuZXQvbWx4NWU6IE1ha2UgVEMgYW5kIElQc2VjIG9mZmxvYWRzIG11dHVh
bGx5IGV4Y2x1c2l2ZSBvbiBhDQpuZXRkZXYiKS4gSSBoYXZlIGEgZml4IHByZXBhcmVkIGZvciBu
ZXQgZm9yIHRoaXMsIHdpbGwgc3VibWl0IGl0DQpzZXBhcmF0ZWx5IHRvIG5vdCBibG9jayB0aGlz
IHNlcmllcy4NCg0KQ29zbWluLg0KDQo=
