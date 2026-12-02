Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796243355;
	b=O2+NpJNGbNPXwNEURb5FGf4B4auO2Qr2nYpfN092894tOqxu8Y81mdd3t9V/kdixuCHQ
	 LPVV0sSAfvU1ECsQsGyazwLL2stq/IFTalu8BrBg61gnBW9fEraLPQ/y3hBxm3OvTTSok
	 FOCD5w+cpsUcnNL708L4/h7GeD2JG07E3AkrKFONozbCRVgM1tROW5TIAn5+HNNFJWgKT
	 lAciNXRy+wyR/wtHdDATNU1Eai2GiOXcaCsYkUVJi7PCmYtWZ2/778MqZtF7XKv+ms/k+
	 7xS9pIlpAIlYSJNIhFJT9czR0lweS5W6DtxjrIJCVICRb5Sa0Arn5DMPDzMUfvPz/Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243355;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=A4MS9jRaIfxxHljpX1AulT2UPwy6/j7Q2ERFvuQDpp8=;
	b=5sysEvWlFesk36TX8+c4G7NK3g1PasdVb0rFoM1r4/1kQK+RbS6O7NHH4E+PSIRxgIN/
	 iqyb6eaxr/LkcctHdRpReLVKGpalYDTyUiHaYc20y8c8JPsD86K3madAMThvX6QAnyTn3
	 Q3Kc5ADSFNc6mRQSPWY72YmepL+Dr/woQczqXwIR035SJqnBmnw2nJf3tVh7SKJ8unFQm
	 ehVoMbUfqvdLZV3BedhBJO1mchOADlAth0QMR/m4Fefs+1vNI5jPhyYZ9tuVX/iMeS/ax
	 Kt7Nor4cDdEZmvqa47hgnCK+oYVJaegavU3uUaZf5fFdt66HTW6RosKIj3/p+HNB9Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="BEBn7Q/x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74175606A322;
	Wed,  2 Dec 2026 20:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74175606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BEBn7Q/x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796243354; x=1827779354;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=A4MS9jRaIfxxHljpX1AulT2UPwy6/j7Q2ERFvuQDpp8=;
  b=BEBn7Q/xfe1I5yoVEMaWQrzI2zd1NJ+bvCPnrLJynAFtt6dkXgKXYN/o
   VtupwMoGiCHQwCKRyctWZ3bZEh/okI/03mQGBnTKtqyFFsJzTELNKtZiF
   kxq4TwGztyZIk7/50mxVjOtay8yZdJW/GeJJz5kPhaJz8rdbxJ3JIcOBf
   WnrtvjdxSIgO3PxNpsVWRrGtnVPkFewMwFsBdxfZ+gRhT3lc4JlZQoaYb
   JOiXZWfLAYP9DmtpVVDeoa+bPG9GJSZdENYzF/UHufw7xVFA5Ywux9bjL
   qOH2ujDaUdNvseE+NbgdXlPPlUQRn74NntCE4rsbaQfaHeXC33TBJUtfc
   A==;
X-CSE-ConnectionGUID: CCMxd4bvQcOxi8wLfb0ZPQ==
X-CSE-MsgGUID: T/8vVCz2QKy7eEd6KX+wmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5094143"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5094143"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:29:14 -0800
X-CSE-ConnectionGUID: 5n+hrNT9S76LWFm0oQBEpQ==
X-CSE-MsgGUID: WWc+HCDqR/+w/WdmjF6tGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13411014"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 12:29:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:29:13 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 12:29:13 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.35) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 12:29:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BqNBhWHer1zwNjvPQQTNId9JpTrt23jVSUBtSPs7EQQCCzYIcu94RraTKTSP5wchNc25fAYrBgHxwcgzYO2aqsLUKcwyyl6O8/kvsj6EIWpDZ4qqeI3gD9REyLnXbNSoqdFHy7Gdcn+HyAjargTKJ3HzFv3rfZB71ieAX8m+xlMy7+zoYrq49ZpK0MCmn0bUUgitoxn4aW1Unmss5CkUnyC3CjLH5xzDeSmN3vBJ7MrT+UH7Cm80UDenppLjCkIuGox6s9ObvF1hE7eneWAwveyc6pAUAa4QpT42Atm4BJhU4l1fG/8VNArVKYCYeHP6Y3CQ9yxd97doY85krcZ/ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A4MS9jRaIfxxHljpX1AulT2UPwy6/j7Q2ERFvuQDpp8=;
 b=rLdLZ69vyHgqbTDUxUbRBtjgwxCWT/KKdIbFw1DWMAEhFUpFXebVmvBKJKfpezSfMxRWvHKa4u8ONnnw5KMq7gtZKDjhBr4sB8Cv1YWDo6UWGU9qPf/iQuQK0KEGg3nLgGrV8adKg2nFKC7+Bw07VyMKHv+9fG1MaIpNFedCoobA/Y00B8U9507Y9rk95y0SQn5/K0cHoPDFp8U0dTtRtZcMbsgxPK+AAX7pMDofiQiSqxHfHveoYB4j7n1HonTuIOsroiT/ILzVMb4PIzoDFc04bT5QyYotfyGVa430GICbNN7CR0w7ZxE2DTtsAYUN9JsjYLiemNkdtmKmKRUBdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by IA4PR11MB8963.namprd11.prod.outlook.com (2603:10b6:208:55c::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 20:29:07 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:29:07 +0000
From: "Keller, Jacob E" <jacob.e.keller@intel.com>
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>
CC: Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Moshe Shemesh <moshe@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>, Uri Dar <udar@nvidia.com>
Subject: RE: [PATCH net] net/mlx5: Serialize command interface flush
Thread-Topic: [PATCH net] net/mlx5: Serialize command interface flush
Thread-Index: AQHdgpbMMZLLo5X4R0+zjsoK2XqWzbdKMk6w
Date: Wed, 2 Dec 2026 20:29:07 +0000
Message-ID: <SJ2PR11MB84517185B2B1794FB444C7C2D64C2@SJ2PR11MB8451.namprd11.prod.outlook.com>
References: <20261202194338.3593396-1-tariqt@nvidia.com>
In-Reply-To: <20261202194338.3593396-1-tariqt@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8451:EE_|IA4PR11MB8963:EE_
x-ms-office365-filtering-correlation-id: e6a31579-7177-426c-f0fd-08df50b2ea1e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261022113327099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261009223027099003|11063799006|6133799003;
x-microsoft-antispam-message-info: nCZl0G9z2hv76lzv9A9hndxyhdJvowKrGiveX8I783/fLnHw07Ql+7z3HXC7cZJcfDwa1EwPGDWJ0Slv2BMeJcN1r0dlDAVkoBYWPXEWpbwi7Ig6RT5tVig1MOfcXGvd8Uv+ow1flDG7neC5ROKSwAWSFmLhNUaQqvf4Vl6nHiFY+iRB/lOKrojZ/nE866DevF7DBPxSQ8oKwZwh+isiOAhkfzzqU+znw8U9Z7WShAjVISeKkMckDOqaztO16Bskt4yN+mxoqHKolFASIfr9oExrrW845X8YWr0U2+KAg6DoI27/5aUiTvOmLYupBldpYFEl3maM4kG9GdULDRm5j4jzRQhFv/64T/svAMqoLs9oq4bKK9il84xHb+s6K5CBj2q9kNI4GuaN0v0c9dF+SK88ihCbR3g09ZO3kjGjbOOqdAUtjoRBsUqaePtwsXiCffgSMzV7b7goxJCjHdohzu9kBhoqLFeAh9hMH1PBD9S5zScopilOGgegcLgHJSJrmFcBhfoYF6IzcoPd1hnsvc5UEc+z7Wsn+TYB/MKDAm/EGKrwzOBEKlxuT7okOz/yVdVAVZsiFhT9uikqPoMgvLehhV3jyESdkHzKj5NeYJD1B84EndFzp5Zo+iqumPcu1pjVedZb7MaA1L1J7rDoKeS0rtRAZbTZEd17/QGyT/HhAxY7OD7Z4RKYxYvrClzqOewHXJqbsaOwE4J/M68qyuMif/kpGXWd2a/IdDLwvtI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261022113327099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?lY9rB0o8Ki07TCn/JASjBkr/IhaucUAkNE3tcAj0SJUI8PLPPAhHMMKj0N3Y?=
 =?us-ascii?Q?gk8DT4HzN8er0yaRfZ8J0Bpr8sLE6pqgI6XxVXiNbBBGbnsZ/h2hb19IoiY7?=
 =?us-ascii?Q?dsTGh3wCAujJpHICChcm0zN8pXSk9ebiH2kyF8GDnoBXY1iKqW3P+aMUMgKR?=
 =?us-ascii?Q?ehMwgy4ctajuEksECAqqy5yPn+rfc4fHxgpCI48cu+Xk4/bzqhCg8yw7xmUh?=
 =?us-ascii?Q?2UjYLRly6bBYA9IDX4UeUbHs5ZkSU6p6NqV083AOCILZpADbqUrqYnQ1O+w+?=
 =?us-ascii?Q?mlivkYr6Pb2cnrTHu/fJK5BKm1++XUSK9HiKuYkxe4AeMZt2ESwPqNSUOzwe?=
 =?us-ascii?Q?El+lV/esJCjfX2/+iRGe28+RiD9OJlvq7sVf2EBflue7cTBin5m0/KBEcXXI?=
 =?us-ascii?Q?6mXJrdlR07fC7iyMAMwrUUZi3h3RWRjuWebA8EpUAvhLnirCzIaKTT6c8KY7?=
 =?us-ascii?Q?UxmOhN5jztb4YPASHyxWXNrzfxVP+5OdPa9otREecLf0YoIw+mNu5eS1V6aw?=
 =?us-ascii?Q?YNHoO5Dhj829GnyOvTxHpsNAIF7nAHtD2VGTUsXZjo0dxw4BhbzsBp18qIk7?=
 =?us-ascii?Q?OE762nDLUyu9mkLKC1zECKDJPjsn0Y4XRJr8u0nLYBci6B7dFyvcVjQZOMwo?=
 =?us-ascii?Q?mgoxPg/zRRM70UPAEsZ7P3N3wgFHc4U8wYFhwcRhy9VnCAE4TJ1Bf4Qm47dm?=
 =?us-ascii?Q?ggTPCHMQHrqXomfc6uEVW5x31P47oa9RjDni/8H5jhQ7AUD7OqQp4AMCIzYP?=
 =?us-ascii?Q?vdlcojZzNT/KwEZzr5BDKtcksxa/SZLg/h1Xp3AMeR9BAjaQF2zYYfdNmvi/?=
 =?us-ascii?Q?i+eIvqta1QmZMPY3Z3CFJFH6o2shN2lmAxs+h5+HyYkdQaMvuZO4CHxY9/FT?=
 =?us-ascii?Q?GJpEt2Be5fj3RDahadaw4MVeoeWXRO3UH+ZBY22VX6B+pcr1WNTXi0bl/AmO?=
 =?us-ascii?Q?0UtKiQmMtUS+F588VmDEAWNwb+S2uuRGmsaMcb3Y1sEI7rQgAuWW+dFaux1Q?=
 =?us-ascii?Q?PEFsIVWkhiW0CjytV1OFF51vfcm/NMhXdczj2oYQpcMJkWhO4NkY3RxMxpCy?=
 =?us-ascii?Q?BZOwawJN3WzpmcWHliiWEciWUB0iOxnJA81LDw8edHsnV1OTz0OgObswhHHx?=
 =?us-ascii?Q?my7IDqugoHnqnbNUhm2TmHnGuACb/v4iPhefWFQITX1EisTnJEWTatspZYeg?=
 =?us-ascii?Q?VSjgqlKX6bJiUyvUFOEF2ZcVTfOLfELoCbvwN2JrSUKNo8s7YPihCkkb5kRK?=
 =?us-ascii?Q?n6To9/JcSVFbvm8yLycPzpQhNKQKadUkYALvHN/JlbhQYNwbDw09IkoJoTV3?=
 =?us-ascii?Q?S38Cc/tkkYhAosqfrB5ojLOEkbpH+3Qkh9nnWwxYPRmubSB/cH+XXl9/TyWY?=
 =?us-ascii?Q?SFby6iotnaSmTPrd4wKqXZUfDL5UayHMc3Uxi/ZGkx2Ti+rXIBYyooPszcW4?=
 =?us-ascii?Q?MIwh/VTAlHG0XBvgZzl+YydX//hZN+oGlIXhVJy7INvVq7Ti4fSRdzy/oCAP?=
 =?us-ascii?Q?Owi23WBzZRQlJ6x7jQssUBPTs6Zty9QBtpl3ByYLwGIAUBoJdXLqTX05F7Sx?=
 =?us-ascii?Q?T6ZWhc7COiAIZDfep4yYgYo5eEuizYdSdeMSVh4RjdlmwiNaQvC/KwMnxpLy?=
 =?us-ascii?Q?spDwOpgz5CXpcWkhK59Mq+J2dnVspIRe7RnLfZDos2ZhtdHeEarCk6oE+mX9?=
 =?us-ascii?Q?UacY9A8oC3Z7jNAwSOQLnXFUX37/Km3845mtQdyaEkEXw2v0i5K8h+xmF8VH?=
 =?us-ascii?Q?Hykz4IfDKg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: Kgq6zIhrM2eAB5cpGE9Fj1X4BxT7aLqxn2ZKZafuZQ80BVyRBzPBKWMf6rEfsEwZ3J490FlyAJZH+ps/8/xhdKOP75mHPoKi+ekUF2cVGzmMwH4V62NQgdz0zCP93GeichqlJMlEWsT0kZAjMBoSCQDHVV4TOYJ6gYIpUduGDtDKtZK4RfzqHSf6v7S3et69EeUI7jhrbwBtZKejyE5ylL3kNKiORLSe5pP1YcrTlnuhjNCYGZldXwDJGjK49Fuw0Zy0B6k5PHBB9Zo5ZEwY/bI3+cNuqrqIXNxht36Ibes1vx5QEhFLIGV5Okj61lX9KlROsbkJo0O7M7J4DQGaSg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e6a31579-7177-426c-f0fd-08df50b2ea1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 20:29:07.1761
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cw+/REJMnO3MGiDvC7qHk+g5DpjNNaLtYegHe6Psc0jdDG2CjCU/yFc34NqeA41Ish/7V17zwVsVxeNMIrONUkktk83dPlFUzWG0psij6Hk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB8963
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Tariq Toukan <tariqt@nvidia.com>
> Sent: Wednesday, December 2, 2026 11:44 AM
> To: Andrew Lunn <andrew+netdev@lunn.ch>; David S. Miller
> <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>; Jakub
> Kicinski <kuba@kernel.org>; netdev@vger.kernel.org; Paolo Abeni
> <pabeni@redhat.com>; Willem de Bruijn <willemb@google.com>
> Cc: Gal Pressman <gal@nvidia.com>; Leon Romanovsky <leon@kernel.org>;
> linux-rdma@vger.kernel.org; Mark Bloch <mbloch@nvidia.com>; Moshe
> Shemesh <moshe@nvidia.com>; Saeed Mahameed <saeedm@nvidia.com>;
> Shay Drory <shayd@nvidia.com>; Tariq Toukan <tariqt@nvidia.com>; Uri Dar
> <udar@nvidia.com>
> Subject: [PATCH net] net/mlx5: Serialize command interface flush
>=20
> From: Uri Dar <udar@nvidia.com>
>=20
> mlx5_cmd_flush() takes the command semaphore permits one at a time and
> holds them until it has all of them. Two flushes running at the same
> time can split the permits between them, and then both spin forever.
>=20
> This can happen as the fatal health work calls enter_error_state()
> without intf_state_mutex, for example while the PCI error handler
> enters error state.
>=20
> Serialize mlx5_cmd_flush() with a mutex. A second flush now waits for
> the first one, then finds all permits free and returns at once.
>=20
> Fixes: 51d138c2610a ("net/mlx5: Fix health error state handling")
> Signed-off-by: Uri Dar <udar@nvidia.com>
> Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> ---

Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>

>  drivers/net/ethernet/mellanox/mlx5/core/cmd.c | 5 +++++
>  include/linux/mlx5/driver.h                   | 4 ++++
>  2 files changed, 9 insertions(+)
>=20
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> index 84583dc5eb1c..4874c81b642a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/cmd.c
> @@ -1876,6 +1876,7 @@ void mlx5_cmd_flush(struct mlx5_core_dev *dev)
>  	struct mlx5_cmd *cmd =3D &dev->cmd;
>  	int i;
>=20
> +	mutex_lock(&cmd->flush_lock);
>  	for (i =3D 0; i < cmd->vars.max_reg_cmds; i++) {
>  		while (down_trylock(&cmd->vars.sem)) {
>  			mlx5_cmd_trigger_completions(dev);
> @@ -1892,6 +1893,7 @@ void mlx5_cmd_flush(struct mlx5_core_dev *dev)
>  	up(&cmd->vars.pages_sem);
>  	for (i =3D 0; i < cmd->vars.max_reg_cmds; i++)
>  		up(&cmd->vars.sem);
> +	mutex_unlock(&cmd->flush_lock);
>  }
>=20
>  static struct mlx5_cmd_msg *alloc_msg(struct mlx5_core_dev *dev, int
> in_size,
> @@ -2438,11 +2440,13 @@ int mlx5_cmd_init(struct mlx5_core_dev *dev)
>=20
>  	spin_lock_init(&cmd->alloc_lock);
>  	spin_lock_init(&cmd->token_lock);
> +	mutex_init(&cmd->flush_lock);
>=20
>  	set_wqname(dev);
>  	cmd->wq =3D create_singlethread_workqueue(cmd->wq_name);
>  	if (!cmd->wq) {
>  		mlx5_core_err(dev, "failed to create command
> workqueue\n");
> +		mutex_destroy(&cmd->flush_lock);
>  		return -ENOMEM;
>  	}
>=20
> @@ -2457,6 +2461,7 @@ void mlx5_cmd_cleanup(struct mlx5_core_dev
> *dev)
>=20
>  	mlx5_cmdif_debugfs_cleanup(dev);
>  	destroy_workqueue(cmd->wq);
> +	mutex_destroy(&cmd->flush_lock);
>  }
>=20
>  int mlx5_cmd_enable(struct mlx5_core_dev *dev)
> diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
> index 84e9f6bdb7c1..e336187c1091 100644
> --- a/include/linux/mlx5/driver.h
> +++ b/include/linux/mlx5/driver.h
> @@ -325,6 +325,10 @@ struct mlx5_cmd {
>  	 */
>  	spinlock_t	token_lock;
>  	u8		token;
> +
> +	/* serialize command interface flush
> +	 */
> +	struct mutex	flush_lock;
>  	char		wq_name[MLX5_CMD_WQ_MAX_NAME];
>  	struct workqueue_struct *wq;
>  	int	mode;
> --
> 2.44.0
>=20

