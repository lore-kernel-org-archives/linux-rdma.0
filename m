Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331998;
	b=p25iy32xZFrohcV2FVPXvCKZFfhtbvy0Gsi0J200hizalBQyVrGvrUGUMYMNDYKg0Wu3
	 1OHZUOYVudbm4VNBxtNWwb+flkjhbyPlryZ5kYkLZXCLzCfpJ5u88Eftq83NtZrZRA6wK
	 E9/z4vXrR4MZgZQisnIol/MZsPPOJMcWlfyOFGSmISEowCDJl3fNTcGo79WMv62X5U42V
	 FBG/hT6NoDtHxFWFlbKX9qhrG8aSbpBSGWseYDFq8CX7vBa9S9NBfNSqQ9J/Uu7RvlIFg
	 f6vPqEG2uBPEH8nox8wHRDCXu/d2dhhwsc26MS2bNrkClfbs7lVt5xWaIieyilAy5VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331998;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=omkYuZJAy1O6KJz0z8hGaHNWgISKtKy410lD3zHbvyk=;
	b=IplRZpmf7YbNv13Ey6oqTUMZT4nGAqEm2vew+SzVtMuFoFuIZw8U0UurWqwu/YyoH258
	 izn61GgajEgFKawljhdNxoTUTb2794CKu2zb6rq5u88UyC0AAATjjXTBWYCrsJ8vL28J8
	 6OA90hOKTZqPzIYbqusoxBO8AXL+iS6QsPX8UdmcIJ8J2KGWRzKOYO17/w/F0Gmq6hZOV
	 Eop/xOv8EdPltY5cAyg841QI4i8Tnq1d5BRVyaZQZWCHJS0d3RS7Notaa6B4tyvrsPnU/
	 3yZvQM5HnZIIPN6sLIjeBy9PWjD/5E7YNPcccAfN+xS+UEAB/m5HjuCinxLcY70SQsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="KH/n7hYZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.10
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013010.outbound.protection.outlook.com [52.103.33.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29786606A322;
	Thu,  3 Dec 2026 21:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29786606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KH/n7hYZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oOhHmXizN+r76S8Q0IAtjXSIRsXs+BlW/rJQcAC3lrkee7Md1vw/4y2ICrqWsL7xFvJJkA3S1DrF5KnFCKdjgscWOrdIJUYpeRnDrTTLdlvbVduk4I+P09QtS7jEgKAA0C5Xf7SedO5MkCAuEwDLAE7uadG6wF1m3zk2+vEgc1hydhwp6UAQQj3QL2OgzqCZYYRnCsJWqGcaJg411jZbJSij4GALwuq2QG4C6Chlr/jA3Cr+r5RK1uoOxyAXwgVAmfm61HJmOf0Yy6lTiDt7jQpwnfBrDKRlDrVUk7PqSf66IrhmCGe/EqCAACoE4VjeIPq2v5hbdasAghBt3u+Yyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=omkYuZJAy1O6KJz0z8hGaHNWgISKtKy410lD3zHbvyk=;
 b=U916Gx2JuX7X7PXaNrGDYX4A7FFA4EZ5tiRoKkrrEIJJyQPc9R18Soz67BSrxOfJJa6AHiMzFKb04JaW8aVAhApzroL62L1+oYfR3DrNjSvrvXhLVVPrlI1VIG1LOsztx9dQAT2vn6YDY1U56KEHwYfwPYofXJWH3Uu3AXvj1AmAckl11zaQUlrvUVKkJUIEuYpPI2hUx3S8F+1eaDHnbds8Jd5P49rtr7J9E9Rj1rhWc5RAWZD7XsRG6L7BbKDJRa2HHErlGRUtKD4mQIUXMqDxbVz/OfRbIrdUAFlhVgtgDVys3VS1OpTeuxlJ8ph1+HesnkalrJ8X9hzVXiZ1UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=omkYuZJAy1O6KJz0z8hGaHNWgISKtKy410lD3zHbvyk=;
 b=KH/n7hYZKYucapbJlaMpxrlMnHZU/QJtCw6Y9BiuXs2ZUII0Nu3bnwXbjOZ3hF0d75aQNCqF1icmZOWUFyY8an1sYnNpdkFz4O1lAlyYsFa6IpXmQWCUT85l+fVjiuZ2QWBx2NeAqvzMDl8HiRW3W14Wx3kHKJh1SXKhQw9x5Sbv7Af7q0PibXRhxtDJIySJztRSft6/sLIwMEax2eFTkkPnmkwZXHiDuhUq68RHTtx2CsBUEc+v8nFzzlzLj5yC6u0Seh3zw+xXBaGP1ASvHF4CjhNhQxCAXKcRovnwTwdO226rmxrngbt78AD5SNm/PNxqXFgjiFLQZoiJ9suFpA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI0P194MB2373.EURP194.PROD.OUTLOOK.COM (2603:10a6:800:252::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 21:06:35 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 21:06:34 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Ren Wei <enjou1224z@gmail.com>, "bronzed_45_vested@icloud.com"
	<bronzed_45_vested@icloud.com>
CC: "achender@kernel.org" <achender@kernel.org>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"horms@kernel.org" <horms@kernel.org>, "andy.grover@oracle.com"
	<andy.grover@oracle.com>, "yuantan098@gmail.com" <yuantan098@gmail.com>,
	"yifanwucs@gmail.com" <yifanwucs@gmail.com>, "tomapufckgml@gmail.com"
	<tomapufckgml@gmail.com>, "zcliangcn@gmail.com" <zcliangcn@gmail.com>,
	"dstsmallbird@foxmail.com" <dstsmallbird@foxmail.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"rds-devel@oss.oracle.com" <rds-devel@oss.oracle.com>
Subject: Re: [PATCH net 1/1] net: rds: reject oversized TCP receive messages
Thread-Topic: [PATCH net 1/1] net: rds: reject oversized TCP receive messages
Thread-Index: AQHdg2otZqkuemTp1kSYXWLR4gcokw==
Date: Thu, 3 Dec 2026 21:06:34 +0000
Message-ID: <179633199350.40642.10222115167718464409@jamessawyer.co.uk>
References:
 <c83365078ea649d7ab2d9c198a445469bffb2550.1782850818.git.bronzed_45_vested@icloud.com>
In-Reply-To:
 <c83365078ea649d7ab2d9c198a445469bffb2550.1782850818.git.bronzed_45_vested@icloud.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI0P194MB2373:EE_
x-ms-office365-filtering-correlation-id: 22ba91a1-9533-4c87-65da-08df51815036
x-ms-exchange-slblob-mailprops:
 WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vROffk1ML+te8CiYAeLJCQS/gf/Gdf1G8iz6p4y6nkv6H2OhkIXtkGBI6fKvECx3Th181BO+2DT150fPra47s4/twseaef4L0kzvL3G13zTAQKSm11904yStbCFl0ZzJiTmEBjesCXBGl7xSo5e06ojqY0j7Qs0DqJBVilLRff6wUZc+LAoXSG8dBzuTw//383yGw4lEhiwlHGjR4vThUtDefJx07H93ILjiJq5fQlNcUDs0bLfi5WPKkf/dNyfwQKhDe4lWchKsjPgRlGBIvpvZiG4NCuOQeXXJbKt2FUX+qmUzBLw6dub0hCtL1M9f/1JZc0+yKP+vmaqqi2OFHqt93NWUULLDzNh6zwZVMf7IX1H4fz4cC8YKdNtE+7ec5xdEzwUvt3joKc4Hrc4vqIffLp+8ezOUl15fmiMz0ifmdKQeO7q60vygIvzIc/N5sXEq4tJU9/N4hbIWz9Vhc6IsEF+/zLz1kLjEeU2Ue7DgPamyP094jJW+MB7ZmCRcet9c724scxCk8dSi8YPYB6E+1i2pRk0VOlwCslWJzK4W48hUr31cU6qgnGiJFnb83dgoCTdRKHpx2K6oczVkXtNhyJFN6UVen8xioYxKl+BkccSYoTLdAR1voiHYlmlKrBHzpsevbfT7P6S0krdPqSLUeB66k1bmskwkuMJkSJNIQfgkFFJaOkOOSbumR2O0pTiM4PtARYCGpd6WBbnsDOr7/1wuutBtsU+9pxplyUYo0=
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|25010399006|39105399006|55001999006|24021099003|31061999003|8060799015|38102599003|22121099003|8062599012|19110799012|24121999003|37011999003|25031999004|15080799012|22091999003|40105399003|41105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?OVV1VDRPVEVtWVpacUhDcjVEWm5nYi8yK3B3VnZ1aGFzR0YwQ1NHVElEMExi?=
 =?utf-8?B?cjBsMVcxeVNxOHUzTGQ1aklONjZPVWc1SjgzQjZOd2x4YTc3a0NyS0ZwM1lC?=
 =?utf-8?B?eUxGRWd0RFltcThVNktxMG16RFFDeEVPSVdScTUzZ25Cc3MvTmJ1bkxzSVlZ?=
 =?utf-8?B?Mk5wTDl0Z0E3c0psRkFwcjVJUjNhaVRvOUxJc2l4TDRKMkF2SWY0YVF2YnZx?=
 =?utf-8?B?SmtzQk1yejZKK3FGNys2UzJkc2hmNjRoczBoajVjTXNGMmV6WDZQd0Vob1BO?=
 =?utf-8?B?a3loVEEzejQ5ZVAwVFIvVEM2ZWpXK0toUE9uS04ySE9iNkd1czFkOE9VSFBv?=
 =?utf-8?B?Z0ZWSFB6SXJldysza2VNcVZoVGVjRktyaU5QTDJjT2JncjZjczM4bnhDUXB0?=
 =?utf-8?B?YkNrc0RzVGovaENVZUhRKzMvLzdtbkhaUm9NUENmOE5xTkZzQVZydU14aG5k?=
 =?utf-8?B?T2FtVE1sdXZtSEZjcVZKQVdGdWZHTm9TMjFUZHY2VGpOeFVDOWlNVC90QVNz?=
 =?utf-8?B?Nk4vSHRnbFlObWFIL25aMHBkc01obUxMM1RkU24ycW42VytUWENENnQwV3Rr?=
 =?utf-8?B?RTgvaHd2WUNsNUJxMTlKZUVabzZyV1gxWmw0L2xtcURjRmFXOWM1d3dEYlFI?=
 =?utf-8?B?eXl1RExDek1SRnJEZkpvR1FGZE5QYWsrNHlCbDFOMW1FM09NRmlFQndrQkwz?=
 =?utf-8?B?cTUxdHpWREVVZ241ZWQxck1iZEkzS3NGZHRYMmxrZEZnbFVkMG8wVTdaekVr?=
 =?utf-8?B?Z1lId0hpSXZXSnlhYW1tLzlnYTRZbVdtanhqR0hFZjZyM3Jpem0yNUs1blc5?=
 =?utf-8?B?S0FmQU1GcFBDWmwzT3NCZy9wa0U1M2xWdnF0YUFVZG1NVFZ5VERMQmtDVGFG?=
 =?utf-8?B?SGVxTUs1cnNMM2pGaXR5cjFNb05OWXBKTThXTEZUeTFzVDAxUGpZUjh0MTY5?=
 =?utf-8?B?RFArelRubU9ibk1GVE50VjcvZ3hUZmcvUnAwNVRDUEEzay8vaThDN1NXVHZI?=
 =?utf-8?B?a1Vud2EwNGR1eDJ6ajV1Tll3Vko4WWpMVWtjc2lvVXllOHovOEVOUWdrbDgx?=
 =?utf-8?B?MkhXaHdLWGtmZ2VMRS8rRXE5OFRHT3A2MkprVVVaMFJ3NHEyTmRFVmV4R0or?=
 =?utf-8?B?QWFSTkhRQllMZEJmVGFPZ2VGZGIwTUlKWjJaMUcwNStEdmhFdjU3OGxzSmQ4?=
 =?utf-8?B?RnhjcG9EZitxaVJkejVObks1WVZIT2VMWW9rQjJoWkNWdHpjc2RETnZQUmo5?=
 =?utf-8?B?QjlBd21pcTZWM2RZV0c2dFEwWnRuait4TUFUdDNiTVlJZzZpTUY3SjhNc1Zk?=
 =?utf-8?B?K1VuMlV2eXJWNGhOMWZraE8xT3VwYm0yMytEUk9nUi80NTAxTVIrU0h6Q0ZC?=
 =?utf-8?B?MjcyMWZjOE80Tm1YaHZYaVE5RE0yUk5JNkFhcGl1ZlRtVHpjb0UrNGlNM3ZR?=
 =?utf-8?B?NTJnL29aNURZVStPdEJBRWNYTFBIc1Z6N1FvdCt2R005bnVQVTBPMTNsUWJn?=
 =?utf-8?B?UzNTL0wxeGlvbGhBVHlIMmRCblE3cWk4clFZUVVkWkpQY1N4cjdWZmVXNGlK?=
 =?utf-8?Q?ItYmz+DJAzS9eOIpTYFxHw0mn4vuFpZwLCc2CeG2TLVISj?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WWlxTkJ4VEVPc3NzT0VxRnpBWHpSaG04dEhjckhOMjNRZk5uaTZITVk3L0ZV?=
 =?utf-8?B?QlZGUnBEOHU3Z2ZMaEFRUUxyMlNaM01lMGRYbE14cjFZUlRXMUQ0WnZ6T3Vr?=
 =?utf-8?B?bFFmekxBQzdCQ0hKUXJiNDZPb3NYU1hoMWw3MEhqMExsQ2dYUUxPUnNjM0M2?=
 =?utf-8?B?SnlLeVVZeTNMM3BoSURLeGd4WnlqZGNJTnZDdkVaVG82Y1VMZzZlM0d2emtt?=
 =?utf-8?B?Qm5ON2FQTTEzbHRoa1BjWFF0a2xuNzNGRG1NV2xkQWx0d3VXNkR2bkgxdUdH?=
 =?utf-8?B?QnVwWnZqeHRQcWM1R3dqb24vaFBKQzBvb2N0L2l5NTVNbmsvWFpXWWl1c3g4?=
 =?utf-8?B?Wng1MTU0aTRDRytEUXJkemJoL1Aydm1BQW5JSmJmdk54dStWYWwxSXVTanJY?=
 =?utf-8?B?M3dIU05uMmx2ZldReXBXU3hLaTBsbkR6TkoxcURYdDg5OU8xVGYwY2JSalN2?=
 =?utf-8?B?L0ZOaDdHT2xGdHMrNm4zdWxpU0hmM1lSdFVTZnhoSFV2RllEb1ZGTnFGME1t?=
 =?utf-8?B?YnBubnZjdmJKYWpVTDFpd1ZlQkJzUGJvb01VTDVsa0paeGliTTVVcGwyQ3Vx?=
 =?utf-8?B?L01MN3ZWRTJodHltQ2VjdDBGMXF3elk1MEhYMXFkQml3QlR6bnRpb3BMVm85?=
 =?utf-8?B?VWZHeGhzRFlkUURMWXQrblRNbDZ0V0pRcVhERTZyemh4emxOeG92c09LSnU1?=
 =?utf-8?B?OEN3U2gzdEVhYm44dE84L1N2aFJKdFlabmJHOTM3MCtuQ1hjM2VtMkorU3kz?=
 =?utf-8?B?ZDlSOHNlcFEycTVVUEFVSGxjenNlVVA4YWVDOTFqZmQxcUZkZGlXUnZsK0FJ?=
 =?utf-8?B?TWUrQjd4UzBHa1VnSzVkSHFHVkF5Z2hJUE40UkxWWU1TMi9id3R5OTQ3YjI0?=
 =?utf-8?B?QXdBLy9FZ3J3RGFFc3o2WEV2T2tLdDUxM2hXWUJKbnZUenBGRXhFSGRUMitD?=
 =?utf-8?B?dnRzL01hVlVmcjFQZFF1VGNUN3VvdFRkUklvWXRSbVQyb0RicTRqU0lDUXlz?=
 =?utf-8?B?dFJta0hQeG9XbGtYM3Y0bk9tQXRGK0taY3Q1QTk3b1BxaXFPbGVnendMdnoz?=
 =?utf-8?B?M0FWOFZOQWFDa1A0VStTTU5INS8wcnlOaXg2WXk2cWt5UFJWVDVZVXEwMFRU?=
 =?utf-8?B?N3U2N212WGltSDF5eWVRWDMwb1pBUnBlanpGTnZ1M2x1TzNNUkp3TEhweU5C?=
 =?utf-8?B?MVVhcXhacnpONXRaSy96UzJPcFF3VGt2b2RCcFVJdWQ3dGdQS3pHbjlsQzMv?=
 =?utf-8?B?bWhwNlZ0ZmpjYW1HdXBwY1JNbU1CTUJxM21hYUt3RlBtYzN4VnkrcTN6cUk5?=
 =?utf-8?B?b0hIb0IrRForR1ZreTl2ZVJjcnp1Q1lSY3NvczRYUnRkQVRZUzdsMXhzS1VL?=
 =?utf-8?B?Q0hlMVJPbjFVeGVtZzhodWFQVE5Pc2xHMnowVGM1R3NZODdHb2RDNG5QakRn?=
 =?utf-8?B?UXhxUDdMeVBVZDhRaUh2UUt0YlB4SGFXV1phWW5yUklBU2F6MFBJMFY1NmRY?=
 =?utf-8?B?YW1xcVBOSFdVQmUrODExNW54bFpnZjdXcEdhNk1NVmc5U2NjaWJTZDN1ZVVI?=
 =?utf-8?B?L1pSR0ZkeDlVaTFVb0RIc0cwV1FjQ2tEZFMrejIzWWtUMnd3MWl3UVpyWmxw?=
 =?utf-8?B?aVNkT25LN1dva1BlRUU4S3Mxb2tuakcvR3JYQ1FZdnR6WjdFVGUxVytHZnhN?=
 =?utf-8?B?Q3MwaVBEZUErUTdkdWk4WEFNRjZ3RWhxWGZtcnVMK2RQOUZHYnVtZTRib1dm?=
 =?utf-8?B?b1QwT1A1UDhzSlUzMi9vbnRNRG90MGdmVEpMQWorNnJqOTZ2UFB5eS9FRVFa?=
 =?utf-8?B?MCs2SlRxVko4OEVSaGlQbk9rTjlPdW5xNWcxTzMzL2pSZXJobnBnS2ZEVHUx?=
 =?utf-8?Q?a2v1x8URs49TQ?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E15A158066684C478ED030B8F886BA71@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 22ba91a1-9533-4c87-65da-08df51815036
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:06:34.8114
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P194MB2373

SGksDQoNClRoaXMgZG9lc24ndCBzZWVtIHRvIGhhdmUgbW92ZWQgc2luY2UgdGhlIGtlcm5lbCB0
ZXN0IHJvYm90J3MNCiJfX3Jkc19jb25uX3BhdGhfZXJyb3IgdW5kZWZpbmVkIiByZXBvcnQgKHJk
c19jb25uX3BhdGhfZXJyb3IoKSBpcyBub3QNCmV4cG9ydGVkIHRvIHJkc190Y3ApLiBJIHJlYWNo
ZWQgdGhlIHNhbWUgZml4IGluZGVwZW5kZW50bHksIHdpdGgNCm1lYXN1cmVtZW50cyB0aGF0IG1h
eSBoZWxwIGl0IGxhbmQ6DQoNCi0gc3RvY2sgNy4wOiA2My43IE1CIG9mIGhfbGVuID0gMHhGRkZG
RkZGRiB0cmFmZmljIGluIDY0LWJ5dGUgd3JpdGVzIHBpbnMNCiAgYWJvdXQgMS42IEdCLCB0aGVu
ICJLZXJuZWwgcGFuaWMgLSBub3Qgc3luY2luZzogU3lzdGVtIGlzIGRlYWRsb2NrZWQgb24NCiAg
bWVtb3J5IjsNCi0gdGhlIHJlc2V0IG9mIHRfdGluYyBpbiB5b3VyIHZlcnNpb24gaXMgbmVjZXNz
YXJ5LiBBIHZhcmlhbnQgdGhhdCBvbmx5DQogIHJldHVybmVkIC1FTVNHU0laRSBkZWxpdmVyZWQg
YSAwLWJ5dGUgbWVzc2FnZSB3aXRoIGhfbGVuIDB4RkZGRkZGRkYgdG8gYQ0KICBib3VuZCBzb2Nr
ZXQgb24gdGhlIG5leHQgYnl0ZSAocmVjdm1zZyhNU0dfVFJVTkMpIHJldHVybnMgLTEpLCBiZWNh
dXNlDQogIF9fdGNwX3JlYWRfc29jaygpIGlnbm9yZXMgZGVzYy0+ZXJyb3I7DQotIHJkc19jb25u
X3BhdGhfZHJvcChjcCwgZmFsc2UpIGJ1aWxkcywgaXMgYWxyZWFkeSB1c2VkIGZyb20gc29mdGly
cSBieQ0KICB0aGUgc3RhdGUtY2hhbmdlIGNhbGxiYWNrLCBhbmQgd2l0aCB0aGUgc2FtZSByZXNl
dCwgZGVzYy0+Y291bnQgPSAwIGFuZA0KICBsZWZ0ID0gMCwgMTIgR0Igb2YgdGhlIGF0dGFjayBz
dHJlYW0gbGVmdCBtZW1vcnkgZmxhdC4gV2l0aG91dA0KICBkZXNjLT5jb3VudCA9IDAsIGl0IHJl
LXBhcnNlZCB0aGUgcGF5bG9hZCBhcyBoZWFkZXJzICg1LjRNIHJlamVjdHMgaW4gMy42IHMpLg0K
DQpXaWxsIHlvdSBzZW5kIGEgdjIgd2l0aCByZHNfY29ubl9wYXRoX2Ryb3AoKT8gSWYgbm90LCBJ
IGNhbiBwb3N0IG9uZSB0aGF0DQpjcmVkaXRzIHlvdS4NCg0KRGlzY2xvc3VyZTogdGhpcyB3YXMg
Zm91bmQgYW5kIHRlc3RlZCB3aXRoIGFuIEFJIGFzc2lzdGFudCAoQ2xhdWRlKSwNCmZvbGxvd2lu
ZyBEb2N1bWVudGF0aW9uL3Byb2Nlc3MvY29kaW5nLWFzc2lzdGFudHMucnN0LiBUaGUgdGVzdCBo
YXJuZXNzZXMNCmFuZCBtZWFzdXJlbWVudHMgYXJlIGZyb20gcnVucyBvbiBteSBvd24gbGFiIG1h
Y2hpbmVzLCB3aGljaCBJIGNoZWNrZWQuDQoNCkphbWVzIFNhd3llcg0K
