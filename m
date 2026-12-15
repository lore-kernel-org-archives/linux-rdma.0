Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331314;
	b=FP026dBKV0djm5QIrg0y1Cn5g/sW2QEgI37vaciJInEo6aEyrWYLLbmFnqWBUo6cmToD
	 sR0OfkEWteQXzSz2dKfRMn6dpKeqpJ5t5z/F+KTx4g2HIzqmaskuHExq6xbyZFFw/8/fp
	 qQmpc7RBAVtC9cNs/60tGxTtZyctJmuhCiwaKQgAXKLNxGiOvIn8KiQ82dF6HH8FVooxE
	 3yMeiUhiUANnan0fR9H0hPR5JmebZOcaOBG1oaZmequ7vfdQjUrHUv8eO1JVT+BkdzyeV
	 txW/YVxe87a2OEE0HSR0oXLJoRxxomKL2ZTq4Od8i7syeuzrKJiI8q381BYLYaUO9hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331314;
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
	bh=cuP0gz63ZFI+b7MoES23MLs1iJ9UB4lyItJllGB3cZo=;
	b=J7QkMFZPtqQMk9Z8fRynSTCR1A+dk2HprDMTOI8NF/YGf/aL+khA4BH7jMXFgi5o9DBT
	 SbBTU1D/6LljzD0U/m3iUWVc+R2j+qKS7Df5xroxduobpafMa7ZsETzGY6MhbSUIAvggs
	 Nows3iUXfehnLoOlaKijPRiQTUy+ZCLgpGTrPigEKWegIkB00AQSMCDaOLxPOf3yn8DhT
	 bgPSJH+xdyGDhikIC3RFycSgSmPVVnqCzPPGOkxIqEFJIoPeOhqbhe8DENqkoqYtxhaJA
	 5caxNu4Oic+JmHF4/QK6on4Ay1/q50tc69GtlCNv+eQeRjnh7hnPeHRMleLZj9Ev9sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="s/n+sk4W";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.19
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013019.outbound.protection.outlook.com [40.93.196.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF8F606A31D;
	Tue, 15 Dec 2026 10:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s/n+sk4W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xm7lRtptvHwlRkWP7fTy2jprFy+gfye7xHSJtPPK95duHccq4oorNoAX+707sso8uulhTskIuAgFrxM0DBp+abEok0SnFVt25rSMjgwt/TWvd/P1+ZNHtXui4jV5pTyzW2gWDriQdzwUQ+5DFlp9gXy4ZsBhTgna69EXOJmpbAss9rvVrs27vB+ifnmHjxrWF2k4AsX0fWMq2rdzdtloX9bzPUoA9oKe6E3sy3xru4adiiy+KU3oeiJk16QAqNE+/pgI0063oBkm8tRkTKfK9ng2UMUvTw3/7AKwjoJM7IHEiJePeVqkLXh13GY1h37RXg1wxnf59LIXWCW1zUyFOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cuP0gz63ZFI+b7MoES23MLs1iJ9UB4lyItJllGB3cZo=;
 b=a95i3DWWAklS2RZBcQPPouRnRE/m5JJ/8pTmLxzmfXsXJyncbiiDlWF5bsp4CDgPF3ZKN/dj8k1eBbzKKBLmX9/h4RPxsIYdC672TOQjkhzdNZItGh0Y70k/u48UW7cBIYLZ7oZ1r7uMc9WIk1RIpkD8EXbWfhLaiOsnY23UpQ/TMEsDy6g58UAWs/dTHss7TuTJQGDdp/lIIsrilIDx97t6CgMNchUC1AW88AmsJbsoT+ZltpJhQAUlbCNHlulj3Li+7f6BEIkCABTVvqCBi3x3PJ9w4GQAx2JB6VJfWcBihCuc3SNnBurSrpGHyms3O6BvmWVeUCYI5QFfg3JKSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cuP0gz63ZFI+b7MoES23MLs1iJ9UB4lyItJllGB3cZo=;
 b=s/n+sk4WeBuB+VjmQuzWoytsoTR2wiFp/5hAjxBbkmiS55J7DGLeobGt5gIrEdTlmKsHqPSZ0tWjNkc56n5vJ3rq5xSukZqS7hCmztSlA7RwP0rd07ozqATCzxygx+ehx924ZOJRwWikxBYiH39tXfxX/nGTNQSIFWBiDW6KRuo1pH6A7gNQcZrTC/SlX420gtncUwV/SkjpIDMwmtG+N2mKgyzEBDolMgc9yJKnj+c4BfbfTfMucXo8XUQaXuOSwFpx/oOIQwXFa962aCznYoaqspsT60MdUFQGYYxsbBwQYcLzbna3pwYpVIw7pWgk4TEhsFrTLwLyM6kQPKWO5Q==
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::648) by DM6PR12MB4075.namprd12.prod.outlook.com
 (2603:10b6:5:21d::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 10:41:48 +0000
Received: from DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57]) by DS5PPF266051432.namprd12.prod.outlook.com
 ([fe80::5515:4955:eee1:6c57%8]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 10:41:47 +0000
From: Cosmin Ratiu <cratiu@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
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
Subject: Re: [PATCH net-next V6 RESEND 3/7] net/mlx5e: SHAMPO: Flush session
 on PSP mismatch
Thread-Topic: [PATCH net-next V6 RESEND 3/7] net/mlx5e: SHAMPO: Flush session
 on PSP mismatch
Thread-Index: AQHdiODbOq8zz754DEunD0h9VYFKbrddEu0AgADdEgA=
Date: Tue, 15 Dec 2026 10:41:47 +0000
Message-ID: <38f8c39675e3d46a861f9ac1a18f2095068a618e.camel@nvidia.com>
References: <20261210195717.2766996-4-tariqt@nvidia.com>
	 <179728383064.3136.4703103439390622466@kernel.org>
In-Reply-To: <179728383064.3136.4703103439390622466@kernel.org>
Reply-To: Cosmin Ratiu <cratiu@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS5PPF266051432:EE_|DM6PR12MB4075:EE_
x-ms-office365-filtering-correlation-id: 189c8a3b-55c2-4c2a-fdfc-08df5a980506
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|5023799004|4143699003|3023799007|261009223027099003|38070700021|22082099003|18002099003|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 0ajBfM28Bmj3ZSs28p3T/q5W7UwTQYcg9a9VwPEx0jFgepmhZoyIr7JfBGs/a4N9JjR/dX8pV55TawOw0o0EvmAzmeXilBBRq909dhAqNt2iM4m7K6ag1HLwZEFPOiV0mUyUiRk4LkiNsngpIp/rga6kAkJ9XJ55JBt3OJXY0cpumEFYJZyZPh4x1HNhjDxJYhlZyndxlUlVFUN0gxvnG2GOzgbD5ocSFfdDicJKT4b8j1lxE02cWVEj1Jkf1KDskFaARd2LVEeDYsaVlghOE/kuBmRq45bBTFk/bgH59EHXe4TECB1vj0ps2y3kYJTBp5WT+cf07hLgDcNN/mVIhvXAfFGSipmChkTvF5r9Xu8PrbjTlZw2Zk8Y2EfbG9K1wfe/7tsZfgcvikJ/nBYJ8/QKIvSkkzTIRdTzFK4LqykX4SpZ90ccK0EkyN2bugit6ogXgFYr95H0RyVDZ4OdrjlPFjJmCEe6Sx1I3uSKJCdoLR4C4D1ZfC0tgyPf8peim6mts7FAYuiF5rB8MGSXFVpJ3DmLC/rpQtmRrAGVH+2nCS6qOtTMKHzaQVtFj2g5KDPWa9OktMBIW7pM0j2vi556ZPhuJR4M5OgIMPFYPPJC74qT0E2ozBcFd1FkD+9lB5QKAVot/0/ufAMTFnYS33CqAwaSIeTyfxFzGn3v1mioXyn2xpH19U4hG8B0Iv79v4YVjybSsuAg5PkxuwJV2cx8SAlBF1CuZsFf6Oebfyg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PPF266051432.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007)(261009223027099003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NnBXeFZaRnBXSUh2VkZkVHRTSWc2UzVmb0o0dnl3VzZaOS9NVDR1UjVjdHVr?=
 =?utf-8?B?c0RrQTRkNUtHbHRFUkoxazZkWnkxb1JZcGVScjhVVXZrUnY5bXg1eFZ1QXhL?=
 =?utf-8?B?YTVCeXVqeVZ3M3UzK0drQ3dGUEpjSVhuVTRTbEFGVXFZcjN1bTJlZVpjQi9o?=
 =?utf-8?B?QllNbVpMZFd3MzZaTzBSM0JyYTMxNmRDTDBYcmd1REc0NjROa3RCd2JSdk05?=
 =?utf-8?B?SWhucTFSSks2ZE0yUEJVeStDQVowOUVIWlJ0bHE2RnI0RHN4Z21BODJITklS?=
 =?utf-8?B?bGdiNVIrdllhNVRpOWZBY3ppRC9kT2xhMHNYMCtvS3lsdzVpTTM5S2lpU1BL?=
 =?utf-8?B?dDNwbllEanp3ZVIzUWhLSFFRZ3ZQNUhBcW05QmxFbHdqd2NtRHN5c2NZQk1x?=
 =?utf-8?B?VzdrQ1Jzdi9ZQ0ZNVkxMWUQ2R2xPbG1vTXRWcWNFSDlIdDBpcHJtV3RMYXkv?=
 =?utf-8?B?WSsxU3NNejg3RnNzL2l6a0p1QlN2YTU2MlFkRjF6UW04dGJXK2gyK0lQaHFN?=
 =?utf-8?B?Z1c1c3A2eHRRK1hhUENEZzhFVSt1RkFFMzVFTlJIUHRJVGJxbU0xNzFmcTBG?=
 =?utf-8?B?aVZJdzhkYmQyUG9aZ05EeGg3SW8wRjFNQy9ZeUx4bXBXZ1VGbm0yRFFtK1Nt?=
 =?utf-8?B?ajVCRm93dWZCS2NpZkdkdCtFN3hlTFZYZjk0SVU4d21iQ1FEU09hQnZzd052?=
 =?utf-8?B?dkxHRmZFMDYvYUcrU0RWdnZlWXBYMFBHZEZwOWc0bDhybHR2VVRRanFlUnRI?=
 =?utf-8?B?Sm1uMjRMZjZQTWNlTTZjR01nTk5ReG15RUVUUTlQRStERWViWmRIK1l3cnE1?=
 =?utf-8?B?dGZyMVhJckhja1Z3blBkY3U1bm1ITU9IY3k2d216S1FBZW0zcW9YeVBNY2tt?=
 =?utf-8?B?aGUrY25iWEZRWDFJK1BSNytaRzVPMFhicXhGYnlxSXZLQ1Q5MENLbTU1M3BZ?=
 =?utf-8?B?ZXZiT1VaeWszSTFveUJLQ0YxaEkySnRxc3lPUVg1NVZibTg1disvSVNWSWFE?=
 =?utf-8?B?T1BUaE1ZUXhheStKWHAvN1U2S2lsNXJaRDZCaUVBOTV2cjBIam9rUVVrWTVv?=
 =?utf-8?B?cEV2SmlUNHZVUkhidG5VYlhoZVhWNVdKdUo1OGxxMmpQTHR0b3hTL3dyd0FQ?=
 =?utf-8?B?SkpKbG56bCtXUzFMWGEzaUROY0xQeE1Lc1BLZ0xINVM1bXRERWVYbU1TNFA5?=
 =?utf-8?B?aklxV3FHa2dUc0l3T0VIaTE5WVZwNkRXbHdtS2M4QkZXZ2UxSHZ0eXMyTmdT?=
 =?utf-8?B?ZUNZUktDeTZQTllQQUtPTFFFVTBkbVBRQ2Rpd0x1VjlmcThYSFdoWHBHWGpv?=
 =?utf-8?B?SmZJSnRVbzFDM3ZkRks3anhYQ1hIWWMzWW1RUHBqanBCZVdKczZnVElpREpS?=
 =?utf-8?B?KzF0c2FabHhTb1JDOS9DM2FLMHZiZDJCUjF0T1dlWEtlejlHSFBQUTdFYXhK?=
 =?utf-8?B?OUxuYXQ4aGVQOWdyMGdrUVJwWEhITTZVQnF0SWFMaWJhOEpRVEZVbmgxQzBj?=
 =?utf-8?B?VFRhZWE1U04zTUg5Wm9nRmN1N0ZvNjk3SkEzNklwaERTN3Avb2I2NlNMTXhH?=
 =?utf-8?B?UTBqTDlmZ2pOSWt3L3AyNE1pQWkzVFVTMWhpbXl6YUNteDhUVkhVVjBreUNX?=
 =?utf-8?B?T1VSdjJlTmlCMzdhcVFTdEJzYVVOQTFha2dsc3RmazlJMS8rZjF6MWNEUjRF?=
 =?utf-8?B?OGxveEpLTEYwNU1hNHIxTU5yTEhxK29MU2JiQnJSdWE5OHRIcWx0clFZVHlU?=
 =?utf-8?B?czVKRUlmWmpnVkE2bTlYY2lmSXRHRmhDdG5idW4rVyt4TzB4ckxjL3JUckQw?=
 =?utf-8?B?UTJyTk43aW4zQUxjQjlDOGFpUFAwMVZTUENCSVlzeE0vZVJHZ0VtUks5OWdn?=
 =?utf-8?B?a1ZOZ1F6MEZZTWFKYys5S1kzMW4xSkxYWk0xVzAvemxrT2duQ0dGYUxJUndD?=
 =?utf-8?B?RjY2d2l2eHJhMzZqMEViUFZ5VmlqUmhRa01Ob0J4MmJXWkFCR2NrZUFsQ1hH?=
 =?utf-8?B?aHlRQjhsZ3RWK1pZS0tEM0gramhHdUlldkkvdUgzRkVUN0lOdG9nRkZaODZZ?=
 =?utf-8?B?WWFqa3c4SEhLS3ZxaVpQTmpWSEpxTkZJSmRkbUNxdEhSUmhIaHlZYlcySHND?=
 =?utf-8?B?MGhrZzlNUWxCcVlhbUFaQVhjR2JyOFl3aTdDY2owdy9BVC9PdTJMeFFJaWR3?=
 =?utf-8?B?dCtzWWFFUkN5czVjT0hjSURjSXFFaFBOa2R6RWh6ZXBCVExOM1UzeUljSlhs?=
 =?utf-8?B?WU5mcFBsRURMWk12Wi9ucGx3TlNtM3AzNVJyYjNNRElkd3hVQWZFcXN2a1Vt?=
 =?utf-8?B?OW9LUUh3SytPMVdvQ29oZDBnQ21CTS96NFVGcG83WFMyL1Y4a0NCUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <818028B6CF3C2F4FA82B9A65A6220D35@namprd12.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 189c8a3b-55c2-4c2a-fdfc-08df5a980506
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:41:47.5331
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X45CEFUJdMPNCBI/SU5nNVfl/z2EIRjYyX2sd+llAcuEI4HotE2NqToJpixWCPGJCRGpoBd6SHtNzQG/5vmNLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4075

T24gTW9uLCAyMDI2LTEyLTE0IGF0IDIxOjMwICswMDAwLCBuZXRkZXYtYm90K3Nhc2hpa29Aa2Vy
bmVsLm9yZyB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlr
byBBSSByZXZpZXcgZm91bmQgbW9yZSBzZXZlcmUNCj4gaXNzdWUocykgaW4gb3RoZXIgcGF0Y2hl
cyBvZiB0aGlzIHNlcmllcy4gVGhpcyBtYWlsIGlzIG9ubHkgYW4gRllJLA0KPiBpbiBjYXNlDQo+
IHlvdSB3YW50IHRvIGFkZHJlc3MgdGhlIG5pdCBwaWNrcyBiZWxvdyB3aGVuIHlvdSByZXNwaW4u
DQo+IA0KPiBMb3cgcHJpb3JpdHkgLyBuaXQgcGlja3MgZm9yIHlvdXIgY29uc2lkZXJhdGlvbjoN
Cj4gDQo+IC0gW0xvd10gQ29uY2VybjogdGhlIGNvbW1pdCBtZXNzYWdlIGZyYW1lcyB0aGUgcGF0
Y2ggYXMgYWRkaW5nIGZsdXNoDQo+IMKgIGNvbmRpdGlvbnMgKCJGbHVzaCBTSEFNUE8gc2Vzc2lv
biBvbiBQU1Agc3RhdHVzIGNoYW5nZSAuLi4gb3Igb27igKYNCj4gDQo+IC0tDQo+IA0KPiBuZXQv
bWx4NWU6IFNIQU1QTzogRmx1c2ggc2Vzc2lvbiBvbiBQU1AgbWlzbWF0Y2gNCj4gDQo+IFRoaXMg
Y29tbWl0IGZsdXNoZXMgdGhlIGN1cnJlbnQgU0hBTVBPIEhXLUdSTyBzZXNzaW9uIHdoZW4gYSBw
YWNrZXQncw0KPiBQU1Agc3RhdHVzIGNoYW5nZXMsIG9yIHdoZW4gaXRzIFNQSSBvciB2ZXJzaW9u
IGRpZmZlcnMgZnJvbSB0aGUNCj4gc2Vzc2lvbidzLiBQU1AgcGFja2V0cyB0aGF0IEhXIGRpZCBu
b3QgZGVjYXBzdWxhdGUgYXJlIG5vdyBmbGFnZ2VkIGJ5DQo+IG1seDVlX2FjY2VsX3NoYW1wb19t
dXN0X2ZsdXNoKCkuIG1seDVlX2hhbmRsZV9yeF9jcWVfbXB3cnFfc2hhbXBvKCkNCj4gdGhlbiBm
bHVzaGVzIHRoZW0gaW5zdGVhZCBvZiBtZXJnaW5nIHRoZW0uDQo+IA0KPiA+IGRpZmYgLS1naXQN
Cj4gPiBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seDUvY29yZS9lbl9hY2NlbC9w
c3Bfcnh0eC5oDQo+ID4gYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUv
ZW5fYWNjZWwvcHNwX3J4dHguaA0KPiA+IGluZGV4IGM5NzRjZDczNjQ0ZjMuLmY4ZDRiNWVkOWQz
N2MgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9j
b3JlL2VuX2FjY2VsL3BzcF9yeHR4LmgNCj4gPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9t
ZWxsYW5veC9tbHg1L2NvcmUvZW5fYWNjZWwvcHNwX3J4dHguaA0KPiA+IEBAIC0xMDYsOCArMTA2
LDE5IEBAIHN0YXRpYyBpbmxpbmUgX19iZTMyIG1seDVlX3BzcF9nZXRfc3BpKHN0cnVjdA0KPiA+
IG1seDVfY3FlNjQgKmNxZSkNCj4gPiDCoHN0YXRpYyBpbmxpbmUgYm9vbA0KPiA+IMKgbWx4NWVf
cHNwX3NoYW1wb19jYW5fbWVyZ2Uoc3RydWN0IHNrX2J1ZmYgKnNrYiwgc3RydWN0IG1seDVfY3Fl
NjQNCj4gPiAqY3FlKQ0KPiA+IMKgew0KPiA+IC0JLyogUFNQIHBhY2tldHMgY2Fubm90IGJlIG1l
cmdlZC4gKi8NCj4gPiAtCXJldHVybiAhc2tiX2V4dF9leGlzdChza2IsIFNLQl9FWFRfUFNQKSAm
Jg0KPiA+ICFtbHg1ZV9wc3BfaXNfcnhfZmxvdyhjcWUpOw0KPiA+ICsJc3RydWN0IHBzcF9za2Jf
ZXh0ICpwc2UgPSBza2JfZXh0X2ZpbmQoc2tiLCBTS0JfRVhUX1BTUCk7DQo+ID4gKwlib29sIGlz
X3BzcCA9IG1seDVlX3BzcF9pc19yeF9mbG93KGNxZSk7DQo+ID4gKw0KPiA+ICsJaWYgKGxpa2Vs
eSghaXNfcHNwICYmICFwc2UpKQ0KPiA+ICsJCXJldHVybiB0cnVlOw0KPiA+ICsNCj4gPiArCS8q
IE5vIG1hdGNoIG9uIFBTUCBzdGF0dXMgY2hhbmdlIChubyBjcnlwdG8gLT4gY3J5cHRvIG9yDQo+
ID4gdmljZS12ZXJzYSkuICovDQo+ID4gKwlpZiAodW5saWtlbHkoaXNfcHNwICE9ICEhcHNlKSkN
Cj4gPiArCQlyZXR1cm4gZmFsc2U7DQo+ID4gKw0KPiA+ICsJLyogTm8gbWF0Y2ggb24gc2VjdXJp
dHkgcGFyYW1ldGVycyBjaGFuZ2UuICovDQo+ID4gKwlyZXR1cm4gcHNlLT5zcGkgPT0gbWx4NWVf
cHNwX2dldF9zcGkoY3FlKSAmJg0KPiA+ICsJCXBzZS0+dmVyc2lvbiA9PSBtbHg1ZV9wc3BfZ2V0
X3ZlcnNpb24oY3FlKTsNCj4gPiDCoH0NCj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBUaGlzIGlz
bid0IGEgYnVnLCBidXQgY291bGQgdGhlIGNvbW1pdCBtZXNzYWdlIHNheSBtb3JlIGRpcmVjdGx5
IHRoYXQNCj4gbWx4NWVfcHNwX3NoYW1wb19jYW5fbWVyZ2UoKSBubyBsb25nZXIgZm9sbG93cyB0
aGUgIlBTUCBwYWNrZXRzDQo+IGNhbm5vdA0KPiBiZSBtZXJnZWQiIHJ1bGU/DQo+IA0KPiBXaXRo
IHRoaXMgaHVuaywgdHdvIFBTUCBDUUVzIHdpdGggdGhlIHNhbWUgU1BJIGFuZCB2ZXJzaW9uIGNh
biBtZXJnZS4NCj4gVGhlIGNvbW1pdCBtZXNzYWdlIGRlc2NyaWJlcyB0aGUgY2hhbmdlIGxpa2Ug
dGhpczoNCj4gDQo+IMKgIEZsdXNoIFNIQU1QTyBzZXNzaW9uIG9uIFBTUCBzdGF0dXMgY2hhbmdl
IChubyBQU1AgLT4gUFNQIG9yIHZpY2UtDQo+IHZlcnNhKQ0KPiDCoCBvciBvbiBTUEkvdmVyc2lv
biBtaXNtYXRjaC4NCj4gDQo+IFRoYXQgcmVhZHMgbW9zdGx5IGFzIGFkZGluZyBmbHVzaCBjb25k
aXRpb25zLiBUaGUgZmFjdCB0aGF0IFBTUA0KPiBwYWNrZXRzDQo+IGNhbiBub3cgYmUgYWdncmVn
YXRlZCBvbmx5IGNvbWVzIHRocm91Z2ggaW5kaXJlY3RseSwgaW4gInNlc3Npb25zDQo+IG11c3QN
Cj4gYmUgdGVybWluYXRlZCB3aGVuIHNlY3VyaXR5IHBhcmFtZXRlcnMgY2hhbmdlIi4NCj4gDQo+
IEFzIGZhciBhcyBJIGNhbiB0ZWxsLCBub3RoaW5nIGNoYW5nZXMgYXQgcnVudGltZSB3aXRoIHRo
aXMgY29tbWl0Lg0KPiBwc3AuYyBvbmx5IHByb2dyYW1zIE1MWDVFX0FDQ0VMX0ZMT1dfVEFHX1BS
T1RPX1BTUCwgc28NCj4gbWx4NWVfcHNwX2lzX2RlY2FwKCkgaXMgbmV2ZXIgdHJ1ZS4gVGhhdCBt
ZWFucw0KPiBtbHg1ZV9hY2NlbF9zaGFtcG9fbXVzdF9mbHVzaCgpIHJldHVybnMgdHJ1ZSBmb3Ig
ZXZlcnkgUFNQIENRRS4NCg0KSW5kZWVkLCB0aGlzIGNvbW1pdCBwcmVwYXJlcyBTSEFNUE8gZm9y
IGhhbmRsaW5nIGRlY2Fwc3VsYXRlZCBwYWNrZXRzLA0Kd2hpY2ggY29tZSBpbiB0aGUgbGF0dGVy
IHBhdGNoIGluIHRoZSBzZXJpZXMuDQpXaWxsIHJld29yZCBpbiBWNy4NCg0KPiANCj4gPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NS9jb3JlL2VuX3J4LmMN
Cj4gPiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seDUvY29yZS9lbl9yeC5jDQo+
ID4gaW5kZXggNjM2MmE0ZTM1MjIzMi4uYjM1MTIxY2NjODJhMSAxMDA2NDQNCj4gPiAtLS0gYS9k
cml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg1L2NvcmUvZW5fcnguYw0KPiA+ICsrKyBi
L2RyaXZlcnMvbmV0L2V0aGVybmV0L21lbGxhbm94L21seDUvY29yZS9lbl9yeC5jDQo+ID4gQEAg
LTIyNjMsNyArMjI2Myw4IEBAIHN0YXRpYyB2b2lkDQo+ID4gbWx4NWVfaGFuZGxlX3J4X2NxZV9t
cHdycV9zaGFtcG8oc3RydWN0IG1seDVlX3JxICpycSwgc3RydWN0DQo+ID4gbWx4NV9jcQ0KPiA+
IMKgDQo+ID4gwqAJZGF0YV9vZmZzZXQgPSB3cWVfb2Zmc2V0ICYgKHBhZ2Vfc2l6ZSAtIDEpOw0K
PiA+IMKgCXBhZ2VfaWR4ID0gd3FlX29mZnNldCA+PiBycS0+bXB3cWUucGFnZV9zaGlmdDsNCj4g
PiAtCWlmICh1bmxpa2VseShjcWVfYmNudCA8PSBFVEhfWkxFTiArIDIgKiBWTEFOX0hMRU4pKSB7
DQo+ID4gKwlpZiAodW5saWtlbHkoY3FlX2JjbnQgPD0gRVRIX1pMRU4gKyAyICogVkxBTl9ITEVO
IHx8DQo+ID4gKwkJwqDCoMKgwqAgbWx4NWVfYWNjZWxfc2hhbXBvX211c3RfZmx1c2goY3FlKSkp
IHsNCj4gPiDCoAkJbWF0Y2ggPSBmYWxzZTsNCj4gPiDCoAkJZmx1c2ggPSB0cnVlOw0KPiA+IMKg
CX0NCj4gDQo+IEhlcmUgbWF0Y2ggaXMgc2V0IHRvIGZhbHNlLCBzbyB0aGUgbWF0Y2ggY2hlY2sg
aXMgc2hvcnQtY2lyY3VpdGVkIGFuZA0KPiBtbHg1ZV9hY2NlbF9zaGFtcG9fY2FuX21lcmdlKCkg
aXMgbmV2ZXIgY2FsbGVkIGZvciBQU1AgcGFja2V0czoNCj4gDQo+IAlpZiAoKnNrYiAmJg0KPiAJ
wqDCoMKgICEobWF0Y2ggJiYNCj4gCcKgwqDCoMKgwqAgbWx4NWVfaHdfZ3JvX3NrYl9oYXNfZW5v
dWdoX3NwYWNlKCpza2IsIGRhdGFfYmNudCwNCj4gcGFnZV9zaXplKSAmJg0KPiAJwqDCoMKgwqDC
oCBtbHg1ZV9hY2NlbF9zaGFtcG9fY2FuX21lcmdlKCpza2IsIGNxZSkpKSB7DQo+IA0KPiBQU1Ag
bWVyZ2luZyBvbmx5IHNlZW1zIHRvIHN0YXJ0IHdpdGggdGhlIGxhdGVyIHBhdGNoICJuZXQvbWx4
NWU6IHBzcDoNCj4gRGVjYXBzdWxhdGUgUlggUFNQIHBhY2tldHMgaW4gSFciLg0KPiANCj4gQSBz
bWFsbGVyIHdvcmRpbmcgcG9pbnQgaXMgInRoZXkgZmx1c2ggdGhlIGN1cnJlbnQgc2Vzc2lvbiBh
bmQgZG9uJ3QNCj4gb3BlbiBhIG5ldyBvbmUiLiBJbiBwcmFjdGljZSwgdGhlIHBhY2tldCBpcyBz
dGlsbCBwbGFjZWQgaW4NCj4gcnEtPmh3X2dyb19kYXRhLT5za2IsIGFuZCBpdCBpcyBmbHVzaGVk
IGF0IHRoZSBlbmQgb2YgdGhlIHNhbWUNCj4gbWx4NWVfaGFuZGxlX3J4X2NxZV9tcHdycV9zaGFt
cG8oKSBjYWxsOg0KPiANCj4gCWlmIChmbHVzaCAmJiBycS0+aHdfZ3JvX2RhdGEtPnNrYikNCj4g
CQltbHg1ZV9zaGFtcG9fZmx1c2hfc2tiKHJxLCBjcWUsIG1hdGNoKTsNCj4gDQo+IFNvIG5vIGxh
dGVyIENRRSBjYW4gam9pbiBpdCwgYW5kIHRoZSBzdGF0ZW1lbnQgaG9sZHMgaW4gZWZmZWN0LiBX
b3VsZA0KPiBpdCBoZWxwIHRvIG1ha2UgYm90aCBvZiB0aGVzZSBwb2ludHMgZXhwbGljaXQgaW4g
dGhlIGNvbW1pdCBtZXNzYWdlPw0KPiANCg0KV2lsbCBkby4NCg0KQ29zbWluLg0K
