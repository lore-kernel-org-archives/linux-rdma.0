Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798138356;
	b=TljUhdiAF331wekzzPhRIweuPzUncls22bEo+o2g09rlqQvVd/lYqnWTa8hy5PnZsAwU
	 QHyYg+a2T7FRB5O1sVt/KTbi7WkMv9d/T6v4xUWA+59iTpMGJVroElusRfxiMB5j+kAso
	 ld/5jGeeKfSf4blk4C0nQYVD4EIR0jN98yeHzLu+t4SK90yaLqoEemJpFGalbvXyBgxDT
	 kn50wSAPkbE5y57ydIcVpcGhifSCnoRPYW4cJDsxzNo9HfgiO/BI62TzVZLWufdW2Kq3A
	 1+BsXDolwhS0JPAV3EWa82ab9g9+7QOtRD3wLtlhagUowri35T+JFWU86aJbkd5Zg8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138356;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=wUBV017FX6HZvUr1tQvx+g24RIlqtgAUzPGtbdVxVsU=;
	b=ABrYejEqbkYoTpVApTFWBKkv2+d1Rg8B/yK71Iufw+iYw1er+kRdOXbqnzRQFTTWasdU
	 EHbCtbhzy3L5odu5DdZo4/HaymDcbsegZyBML3WaoxwGv7/KnMfQBK+NigxXBj19xHTYa
	 jOBhd6yFJnAi5fL2hCb1qNvcMyXF10OCcWKMX/nFX09Y1WW2tFdI7hUFv+DqfsOMNYVLZ
	 YgM/MgZVuitfYvW6pvG4q4lC9sFI7fcS9nCNyrVUfamuinsLjUHG6Cd270YtV+4IIVT0D
	 r8fpPErRzbY9JqIV4bZl09W3JW2aKlxtWZ4gLRhmWi1h2lPljTPrhFjLSrR8Y+R967g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fjj5EZ1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.34
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011034.outbound.protection.outlook.com [52.103.32.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3531E606A31A;
	Thu, 24 Dec 2026 18:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3531E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=fjj5EZ1a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rrUXHCKG8WGNk1E/fr765dSWZV23kQNbWA7fliYsC3y6lwLzMV6t4X865ynK/XXbVi5jlrtt21SWgEdrCwS5J+MlXPviPrI9J5i6ReynhkNIMOo7hq98GDEj5LJTTnqcM26IsS/pBzvXYjKSEmdBFizEOzx3s5msNvaTpS8sOYgLZeYSM1zGY7HA51eYEn4CNcsWi+qkPSZYcKtyDsuUkyJLspTnqNb51Igmy4NpecYpmcGzoN/gIqz6bhmnTNnZLYQWEPDCxQWkRMrbp9rnaZ87pG2VmyWi44vUfLLrlPUI4/vcdl843CnZ9v05aon1ACZ8Y5UQK447GHhp137LuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wUBV017FX6HZvUr1tQvx+g24RIlqtgAUzPGtbdVxVsU=;
 b=AXoxyr0/xeTVAXPQrSGOaG7yG/x7TAE4WC0uAeoechalgZvBNJZYwnEk66LWJPzgeI2C7OdZXxoPxTMEJ8174KdfQ2MgEjroKI6vLnErFTxZDpexlcf78rH1ZxMmkPzNN3vxghBKX/n5MebkWJz5uTm/6InUbvtgomsc7K94qOALhKGsiV3JSKpvcSR+EF47itCUn12i6lJDsjC6HPrb7LQ7Hxs02xbB1x0FjKXjl3FSIFYnwk5M5dGjLwJw3RbE6dCxqd6EQ28XHGqKdDhZHy9V3KNR27Adl4NbUmZH1f9YA9GtYYmesLs1PkRN6sJzeSTfPI7aCnTkK9qhIaQuRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wUBV017FX6HZvUr1tQvx+g24RIlqtgAUzPGtbdVxVsU=;
 b=fjj5EZ1awFHzFzqr16+lC9dfJjvpyDkG7k9W2bvj4rVPU/wL5e8XTq5DBSGT7Nfh9TmDL08CthzDBRuA8VOlvDgPmAbiMoXASs2H5dVSJaffWSFiJIkK2B+I1JWAHrJu0tDYvh2Bfz7yuxbU0IDhXD00gGqbORGqhYV57gj7tOLKIHl0/ngxGXFfiP38K9dKuyNNK/ZtXvq7QN7g0v7vhk5JyesbnkLN6DcUDgstxw6XWdf1yK5/qOfqdry5X/1WJDSyTdTidOITGICwXS1gyOzk88ud/vsVxaF1nP+gmdN3oS886q6ePyOGNPU6PKPLd4W9SgZ9EMi33DyZwc4nGQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AS8P194MB2191.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 18:52:33 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 18:52:33 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>
CC: Bernard Metzler <bernard.metzler@linux.dev>, Jason Gunthorpe
	<jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH rdma-next 1/2] RDMA/siw: Advance the ORQ when a READ
 completes in error
Thread-Topic: [PATCH rdma-next 1/2] RDMA/siw: Advance the ORQ when a READ
 completes in error
Thread-Index: AQHdk9fvCNSy1Y+JX0KTyAIVYpOO+w==
Date: Thu, 24 Dec 2026 18:52:33 +0000
Message-ID:
 <DU4P194MB29713504FBF417925915BF62A726A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
 <20261224-siw-flush-reads-v1-1-b850c41c4194@jamessawyer.co.uk>
 <sashiko-outbox-287394@kernel.org>
In-Reply-To: <sashiko-outbox-287394@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AS8P194MB2191:EE_
x-ms-publictraffictype: Email
client-request-id: d140959c-01b7-456a-b5f9-a3f8ff856429
request-id: ed40aa23-a12b-43ee-ccd8-08df61ef11ff
x-ms-office365-filtering-correlation-id: ed40aa23-a12b-43ee-ccd8-08df61ef11ff
x-ms-exchange-slblob-mailprops:
 vuaKsetfIZn9IFDOZRHBr3PkJ6iE+FIkSpMh2BIj2JksyO4TNlIM9aNVuRGXBVjxpC24eneYzucLTdV1HN5aB23ebYVQ2u+u8B1HjdQxnqlj56QBR4fGXBSBEBlIfr5FgHZOc++cLjO4uafu+K1YKDT6JM4r243mtKmN0Lhf6pwycx5sEcn+7UbnHmUY+jZ+47f1wzHvq4f0aFu4hv3DLWkLgZLTrDBATOpWkMyDNkZOBrCkI4gRCmw7uKQVeS7TpBpWPR+JUTadrTZQ3fercyp0BOu71eZ+LIM8h1FJXRzCZZi17me5hc6G5zaZ83ORlEr0zUIBLEyvUXvgZLoP9wChzxmTg8zxn+SWSIVloi2YbLzJCBOgPqle3tBNRxdOM2jmS4jFpsecrLq7mtA7I4VjetVPveGUQssOGjPcWyxQ32Mf5albKo3Z1BLQb79SQmZlq7tqjZ5GHAuCO0PRnUZfaDZuxYwgQEOYpRJ6kNj2AR7Nyx33yC3NKTgqn72SAfvMnpVUHDVVg/cWGRronGXRAhXim2epUzdigyH3KnybnBoWeNKvG+UGByARh+iKAR9WpFNajW5v/4W2c3o2oMN6W+ml5Cwiy5BywjgENlExOHSDgJpwv6hMfdK2LMqjwE401jbTv69vxjIr7Fk+HOeeXKpiK+XhNBupxSJCdAfGktarNTZ7IZZ+SADIAAGS5auYhxwxDO5Tmh64EwRgJ9qpjiU+efc/y1TLh4PbABaEqve/lSUWeoJnf2gry2qgRooQ+Y0dcyBcBqQNuyODd+WTekOJTvse+nWFMwxDpqaWLFWeXdFVqQtci5Ktk9+t
x-microsoft-antispam:
 BCL:0;ARA:14566002|16041099003|31061999003|25010399006|19110799012|38102599003|8062599012|2604032031799003|4140399003|8060799015|22091999003|25031999004|55001999006|24121999003|24021099003|37011999003|15080799012|261223233016899003|1602099012|40105399003|53005399003|4302099013|102099032|3412199025|440099028|10035399007;
x-microsoft-antispam-message-info:
 =?utf-8?B?RUFLMUJlcTBJUVMvaUt1dUFVQVl2NnpPbmxoYjdnT3Z2RnRlUktpbmNVTmg1?=
 =?utf-8?B?U01BWEJxWUxXSzVFWUM3TTdlQWQ4VHVhcGMwSWRHZXZyQ1BMb3NHYzJyQmpH?=
 =?utf-8?B?SUdEVG8vMjROYmVvNFJkaS9xNFBIeXhvUjhZOGM5bWxBcFk1bHgyeWU4VlRT?=
 =?utf-8?B?SVFpQy8vZU4ybzRiTjVDQkNVNlFhdVBJcnZqb2ovcUFjVmtXc0k4dVRwblNB?=
 =?utf-8?B?TFN1eUh2bDlqK3NidUh0VFZDNEtxM1ZFUk9nRmtzcjY4dnFoRjVWWlVORzc1?=
 =?utf-8?B?QUVldU9KOGJFdjR0MDk0MWJRQnZ4Zy9oMFNZc1hpYWNad05yREc0enRyazQ2?=
 =?utf-8?B?dEo0N1QyU0VMUkdzUzJBL1NtN2ZWd3hqblgyVmlzdjd5Q05TZ0dVb3RBMk11?=
 =?utf-8?B?bVFtcnpmcGh0MDJmQ1BhNjdJeUtwZFZ3Z1QwSTRRemVyT0p1S3RaMlBMMUZ6?=
 =?utf-8?B?b0lHcmhuODk0OG9RUHVlTGR5a2RWMndIeDlIQytJakhsY1lRUmpNWHZLYWlw?=
 =?utf-8?B?b3hDTEJaTTFRbldqdDVESW5kWDFQOWc0UGphUUQyeExNUWltMm9DZWtoRFBo?=
 =?utf-8?B?clgzSm1DVFpHSXUwNks4MGVhdEF4YTIyV2NtYjhTMVJJSTBZMWd2bGxJWjZD?=
 =?utf-8?B?SnV1RmdkM3I5L1ZiazlHOWlWUWtENnhFSktHNERkL1pWbVdldWk2MlhESHFv?=
 =?utf-8?B?Q0IyUWlkUkJ6TTlRWGRiNHhZK2FoMVhIbjArRTZTbzAyeUJzd3oyeWwyakZm?=
 =?utf-8?B?ZXhEOHVCWWRiNUw5bHNCT3Fvb003Ukw3VWV5UHlIN2VLcWF4WlQ0TUd2N1JH?=
 =?utf-8?B?amxEVmpndGxXNE1kVTljQ2Q1bmJ4ZFhVRnVwaS9rNGI1Q3Y0bU9kSkRvQ2RV?=
 =?utf-8?B?SXRUTGNpOXQ0WU1oZFUvT3hjK28yL0xZRWg2MnpZRVZOQldCM1JPcUNUYm5N?=
 =?utf-8?B?MklPeFNPUktiQjBjVHJVaHdZM3JxTDh1dXdOZVRPMkUvZFZmdUY3eWw0Ujc1?=
 =?utf-8?B?TUdVZTdxWUNUeGtIWDYxTmlKS1Y0Tk5RcXN1bm1TNk1Pc1pnRllBZUdqcnkr?=
 =?utf-8?B?c1pDeE83L3dDNC9yQndrOW95UVVueVM2ZjczUDFWU1lqZUxtZlRiS0NITHkx?=
 =?utf-8?B?Z2JzVWhJWFU1Q0ZvQWhGRzVOQlYvR0JjR1RsTnRoRVdCRDVkSTF1dmZSWGhJ?=
 =?utf-8?B?blBRRGtwRUZVRUF2Tjk1Q2IxTURTemF5V1BlQkl3TGNsaUl5Y01aanprS09q?=
 =?utf-8?B?VDR2bE1nTFZ6VFVIVTlQazgwNG1kMWRLUG00NlNsV2VyaVk5WTdLNU9SQkFp?=
 =?utf-8?B?TDBXSE8zTEVOMy9CcnVET1NycVJ2RFNzeDhIN0xtZy84RlErbDNwdzRESlRV?=
 =?utf-8?B?WjNoYy8zQTl5S3JmYzJSbXhxOHR4NnF6aXhrR1JDeFlqVEhXd1MrSk1CUGpl?=
 =?utf-8?B?cVRudHR0UHdIOVdzaVJtNno0SG4xSDNQVzdmRmRDY0o1enFuelhrN2YxdUFi?=
 =?utf-8?B?VGszMEtYaDlYV0hzZ1ZMbUZWUUg0WFQ0UzR2bVRBQ2dORXU3QTZ4cmlzUjdP?=
 =?utf-8?B?SVhnc2hHOEpWTnZaZ3l6SlNJWW82OGVQdGU5dzB0di9kOUdFdXRqM0o0WEZM?=
 =?utf-8?B?Z3RFbVkzS2kzMXdjeTZBNXRNWEd0N05YS2FzT3Y3OWFzNkdFRUUrd2M0cW9F?=
 =?utf-8?Q?5ij8ndW/RhouOxpYYILn?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NFVjT254SnNGdGpmRkNuL1ZZaVdHVmkrWm80WG1LUWczdHBjTnhtcDBlWnlG?=
 =?utf-8?B?Y05JQWd4MXVOdUJzQW9ONWdQTjY3dlcyM3ZiSHJteXVueUE3dnhQM3ByZVBB?=
 =?utf-8?B?OWNWb2c0ekhYM3FLVUwzSnNvZCtPMHpjR1hvRVNiQlFuRnZXajBQVnYwZzZ2?=
 =?utf-8?B?VTlNSjBudG1sNlM0eTN5SU9BL2pQOFM4WkVXcEhyMlJNTlJLUW1wbklwS0Ey?=
 =?utf-8?B?OXhGc2ZQZDJmREtRZ3F5NERrYmJRWlIyMm1jMkFaVlBvKzNiYzdyL1JKb0dX?=
 =?utf-8?B?Rzc2bCszdFg0bzBaOEtseHhVVUltVDVZSmFTRUkrclhBMFNQTmZsSjNIUVRB?=
 =?utf-8?B?L045aWZrOHZJNUhKaU92YkQveHZFTnZ1VEJCSnBCb3F6NU50QnAvQzZiNFpn?=
 =?utf-8?B?SmlFaHY0VkQxNmlHeThNM1Fnb1lNNUg2OXRiaU4vamNXVXlFYWhKYmxWai9J?=
 =?utf-8?B?eEZsSlB4OCs2Qys3YUpBU3d5alBsQUNnaVlpV3pZdUJpLzBsRVpROEs3YmFT?=
 =?utf-8?B?N3FJM0VnckpXUHBBVGhMRE5QNFptaEtoSTVpN1JHWW5XeVA4M2tBWk5kTHE0?=
 =?utf-8?B?QjNxUXVHK0J1MlgwSm81dko2ZDN2ZDJ0RlVCd2g4WFNWSDgwMENEaFNPYXNr?=
 =?utf-8?B?bmg5QUEybTN0MStWSGZzemVSMTQ3Mm5yZnFHa29FOVNmMnhTT3ZVWThPTU4y?=
 =?utf-8?B?RGFxRVRrRXZ2Wk1ZSkM3dFNEM0JzQlNXVEdIM0NkZWUvdWFCQTNLTmxvR1M0?=
 =?utf-8?B?QlBLMmtDdGRjVWxrUjdGMFlwZnF4RE9iVXA0bnhIVzcrNTBuRWFjdFRBeTNW?=
 =?utf-8?B?ZHpmUlNwTHJ1WTEzM0VkTFF0T1REdWV5a3NyL2tiazh5V3ZHbi9oaWU5enNI?=
 =?utf-8?B?dWpDQjZnMEVJaEY3cmRPb0JJdmVFV1h2MGMwK2xRV1dGbkYyMnhXRVJCZHRz?=
 =?utf-8?B?OU45OWJXbzFiWlkxMHFocXFBVjVsUmZ0TTBEaTNpM2wvMGlnbG92WnNybzF0?=
 =?utf-8?B?ZFVwK0FGTjFEYVhUelptZFBtTWd1ckxLMGY2WGJtSmtxNWkrc29lWFAwS1dR?=
 =?utf-8?B?bDdZa0JSYjVocjdqUHRZYVEyd0F5YTBBTmRsb21CdVlKVk1ralNHOGx2Zmtu?=
 =?utf-8?B?WVdSM092aFkvTFY1NnVEVFc3clBhU2Y2blhUdWJzbWIrM0x0MnlLZmJXUXFk?=
 =?utf-8?B?anQrTE4vd043VDRuT0FsQlk1blJWcUtnQnp5RFNpZ21tRG1WM010VWxoZjAz?=
 =?utf-8?B?SHFqaEV2dlVadWo2c3kwWU80YUQvZHVlSzhyNWZZWk03ZzBaby9LK1NiTFAz?=
 =?utf-8?B?NTZUR1QvbjZkWVgvUWoySUdSSDdybVJ2SkwwdFgwTVJUTWo3dmdoUlFqVWwv?=
 =?utf-8?B?Rnhvc3gwSTVWSWdYam8vU1FiMVRraWkzMVgxMGdhMS9wSlNqQ0RITkJGUmFp?=
 =?utf-8?B?UlM3Z0lXSnhtdEd0R3ptMFNiSmpsUHJVNXhZYUZyV1kyd1F6aUpwODFLaG1Y?=
 =?utf-8?B?dlFLUytTcEloUjVzTklCbHQxNTU1RS9WbXd1U09ySzR2aGhWOTNMQTB3cnVL?=
 =?utf-8?B?OXd0bFlKVmM5a0dYR21hVTNvSVNiSXFDSU5ub1lFaGJBaER5ZlRtS1pPTVE3?=
 =?utf-8?B?Y0tJOXZpcG1DMmg3eEQ5Umc1NWx5cEpqaTdZT2p3eDRHT0hTLy9oTUZGT0xk?=
 =?utf-8?B?VU13SDNwcWliVWhPdmYwQkVWTmExYzVYRXV6ekJONy9uUnQ4K1A0YmxURW9Z?=
 =?utf-8?B?SFAyaDVsanhSMmFpNjJzSk9YOUxqeXZ5eEc3QVlORWR5aEsxc2hBZUgxcDZL?=
 =?utf-8?B?ZXh6RjNCa3RUNWRsSnk3bFNyS0Z3YTZSUGg4b2UyaEVKZExLdG82bXlkUWlv?=
 =?utf-8?Q?pqGwzsJYn65Yp?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2DC67952DDA5F44B96D9C4B23235CA0F@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ed40aa23-a12b-43ee-ccd8-08df61ef11ff
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 18:52:33.6437
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P194MB2191

T24gVGh1LCAyNCBEZWMgMjAyNiAxMzo1MDowMiArMDAwMCwgc2FzaGlrby1ib3RAa2VybmVsLm9y
ZyB3cm90ZToNCj4gQ2FuIHRoaXMgdW5jb25kaXRpb25hbCBxcC0+b3JxX2dldCsrIGFkdmFuY2Ug
cXAtPm9ycV9nZXQgcGFzdCBxcC0+b3JxX3B1dA0KPiB3aGVuIHNpd19yZG1hcF9jb21wbGV0ZSgp
IGlzIHJlYWNoZWQgZm9yIGFuIHVucmVsYXRlZCBXUUU/DQoNClllcywgaWYgdGhpcyBzZXJpZXMg
aXMgYXBwbGllZCBhbG9uZS4gVGhlIGNvdmVyIGxldHRlciBzYXlzIHRoZSB0d28gc2l3DQpzZXJp
ZXMgYXJlIGluZGVwZW5kZW50LiBUaGF0IGlzIHdyb25nOiB0aGlzIG9uZSBuZWVkcyAiUkRNQS9z
aXc6IGRvIG5vdA0KY29tcGxldGUgYSBSRUFEIHR3aWNlIGFmdGVyIGEgcmVqZWN0ZWQgaGVhZGVy
IiBbMV0gZmlyc3QuIFBhdGNoIDEgdGhlcmUNCnRha2VzIHRoZSBvcGNvZGUgZnJvbSBzcngtPnJk
bWFwX29wLCBzbyBhbiBpbnRlcnJ1cHRlZCBTRU5EIG5vIGxvbmdlcg0KcmVhY2hlcyB0aGUgUkVB
RCBlcnJvciBwYXRoLg0KDQpJIHRlc3RlZCB5b3VyIHNlcXVlbmNlIGFnYWluc3QgbnZtZXQtcmRt
YSBvbiBtYWlubGluZSA4MmIyYTJlZWJjOiB0d28NCnVuZmluaXNoZWQgU0VORCBzZWdtZW50cywg
dGhlbiBhIGhlYWRlciB3aXRoIGEgYmFkIEREUCB2ZXJzaW9uIGFuZCB0aGUNClJFQURfUkVTUCBv
cGNvZGUuIFdpdGggdHdvIFJFQURzIHBlbmRpbmcsIGNvbm5lY3Rpb25zIHRoYXQgbGVmdCBhIHN0
dWNrDQpyZWxlYXNlIHdvcmtlcjoNCg0KICB1bnBhdGNoZWQgICAgICAgICAxMCBvZiAxMA0KICB0
aGlzIHNlcmllcyBvbmx5ICAxMCBvZiAxMA0KICBib3RoIHNlcmllcyAgICAgICAgMCBvZiAxMA0K
DQpXaXRoIHRoaXMgc2VyaWVzIG9ubHkgYW5kIHRoZSBTRU5EIG9wY29kZSBpbiB0aGUgYmFkIGhl
YWRlciBpdCBpcyAwIG9mIDEwLg0KDQpXaXRoIGFuIGVtcHR5IE9SUSBhbmQgdGhpcyBzZXJpZXMg
b25seSwgb3JxX2dldCBkb2VzIGVuZCB1cCBvbmUgYWhlYWQgb2YNCm9ycV9wdXQuIE5vIFJFQUQg
d2FzIGxvc3QgaW4gMTAgY29ubmVjdGlvbnMsIGV2ZW4gd2l0aCB0aGUgY2xvc2UgZGVsYXllZCBi
eQ0KNTAgbXMuIEkgdGhpbmsgdGhhdCBpcyBiZWNhdXNlIG52bWV0LXJkbWEgcXVldWVzIGEgUkVH
X01SIGJlZm9yZSBlYWNoIFJFQUQNCm9uIGlXQVJQLCBhbmQgd2l0aCB0eF9zdXNwZW5kIHNldCB0
aGUgUkVBRCBiZWhpbmQgaXQgbmV2ZXIgcmVhY2hlcyB0aGUgT1JRLg0KDQpJIHdpbGwgc2VuZCB2
MiBhcyBvbmUgc2VyaWVzLCB3aXRoIHRoZSBwYXRjaGVzIGZyb20gWzFdIGZpcnN0Lg0KDQpbMV0g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTIyNC1zaXctcmVqZWN0LWhkci12MS0wLTk4
ZGY1OGJkYTZhZkBqYW1lc3Nhd3llci5jby51aw0KDQpUaGUgdGVzdHMgYW5kIHRoaXMgbWFpbCB3
ZXJlIHByZXBhcmVkIHdpdGggQUkgYXNzaXN0YW5jZSAoQ2xhdWRlKS4NCg0KSmFtZXMNCg==
