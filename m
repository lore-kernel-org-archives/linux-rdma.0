Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798550200;
	b=jOSoRdwi8pqVYKpxznPRdplq+Kp/vwfI5fCpGC/N7TwJUAtoeqm0WohE205NCjfOchn7
	 SLT+nrWvI3A9QugCtMYCawSyu9erZ//cqWB8o7feGYLO5qzMFvrw6zwChzY2PJNCBgoMq
	 Qv+8jU7TFgsEPZA9wfA0c1OO85lCf07Y4m2fLXzfFx7cy3ZLA183jncLxD5JYCnartSlS
	 7MyaVoTAQzviBdkWo4U3fdIyMCBNYgdCpXWuu6e4EBPtNaSIQHHoWqndrT8uDJo0t8xuK
	 iYBVzWhFPsD+Hagqnyvb7ptx0A3YfYlgdgQgXKsd4tY7b0K6eltE6XIh438wVQlz2VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550200;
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
	bh=nZgpcgFatys0MFaNWTTVn5XGKHcWMGvOv/Wx3h0K7/I=;
	b=gLwpVLyX+X98dQlv6yOJXzTbpEK++9x8Yr5pn10BPvmwobk+DwhUlPalyNWc5FkGF30E
	 ONT38xB078SuT9dgpTVuZh/Bq4OJi5Gk01DIL57/KYlAMxa9vXx4IO7j1d0KZJBSM7M2J
	 7TwZ/egt0RQSOYZ5o0zFgL1vjiOTv1CtslGSeAhW2o9ypR8C3KqqDjV+kb7M2dtOuV98H
	 yHpyx9P7P1maYx5VyfixXMmYU8oGYrY4EIijsOzWq1FLr/IJQhAbbowfaSu3wS/8wKf4S
	 Mc7jFmizR1zNjhkWJwmbf7zq7gvkWdol8nxNK4PLg0aZ+WZbj93AS7CcaD5s71ccazQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="YR4uA+b/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.79
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013079.outbound.protection.outlook.com [52.103.35.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496C3606A31F;
	Tue, 29 Dec 2026 13:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=YR4uA+b/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uSMcFc2mIoA1TFDgl9B4eZ062c7Cptr/9IZpc0rcGPvT33g8ZPHzqncqJXkU+ZsDrlbBgJ5YP9BdT1dJ9DqYtWQ+YKYbx/z3m/mqbWiEuYjDCMDS7PWCHcANEgU04r3MkrAwJi7nOi4rWpgsu6DgZRDoV3G0OalmR8pPih6XW2ZKPMGCfvAKmbyG1UKEQSJrTCVmmsY6dUGq0kVdWbxNf8Mswv5U1DN5fRxW8kr8RWzVNkjprhdtr533fmtkdSBFc0/dw8TROgUbhdVl5xVJMMqSRFyvwMufSvKqIS4DNCd9mNho0Zz/9P9P8lm1JQMzUCH0LBX0fUldpgKB3jS/Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nZgpcgFatys0MFaNWTTVn5XGKHcWMGvOv/Wx3h0K7/I=;
 b=dVjiA0FcZgddgY2gajPUsT3nu0TwRa9/wd9uZrJ2kVJXaEZAXB+xEScgrkjxk7Y4g6XobhJO1FgX5+gCI4rCDwcyYJYlaQ4J1Evf5EK2uH8GCbd+Nayr8Pa710NYNPYABpnjQMy6Tj6pN8xmhY+t41rpKtFE42L+3Rlc2K4zk45Um7Sd4281Non897hGnYrjnAjh134548ElVTxJhJlYM43mO62j3HlTD4lOcP8xaJCw58CnaR9bXYG+gtWJqbINuPEF4oa8DxWbhcJcNVFVceiQ/StsSg9CtXTNs7D3ayBTrRFTVFlkjMO3fXvK9hYXuR35LXcmRsqgW4aAi72Ixw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nZgpcgFatys0MFaNWTTVn5XGKHcWMGvOv/Wx3h0K7/I=;
 b=YR4uA+b/3MFIAAz7nJLoGQuh4nFMiLlIO7vVjUMisqhdZXX+YM3kdGBoqlFzDBz3pGFx1MpFPn0YD/Pmprf40UImUW7K8KVZxYJG90ie7xCKNKV28UNzwdGuY3TjosMir2i0DaE1D6Te8Cf+cJ3PlLqnoNpZQJbSsceiHNzNXjoliIb3X2Gls17+vc7ePFgfE4jBzvz2Iw3hzoxXS/iFfme27abO3ap/CrRRU8Au4SVU0IUsb+7lHrnh0iPW19kfbPJ4HkPwhY3R+yjENiRSrmylBS5HYD8Wm4tHwgoZCN79SR7tPLER8MPpviUCa+Q0tjFmySFo04ZnEY9SmDSDIA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by VI0P194MB2285.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 29 Dec 2026
 13:16:37 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 13:16:37 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Bernard Metzler <bernard.metzler@linux.dev>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Michael
 Bommarito <michael.bommarito@gmail.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH rdma-next v2 0/4] RDMA/siw: complete each READ exactly
 once on error and close
Thread-Topic: [PATCH rdma-next v2 0/4] RDMA/siw: complete each READ exactly
 once on error and close
Thread-Index: AQHdl5bViy8Ml5pmGU2724Ou+qW4wQ==
Date: Tue, 29 Dec 2026 13:16:37 +0000
Message-ID:
 <DU4P194MB297116ED89D62CE501D0015BA721A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
 <d8c012e3-07a3-4d23-8564-d1bb95341dc3@linux.dev>
In-Reply-To: <d8c012e3-07a3-4d23-8564-d1bb95341dc3@linux.dev>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|VI0P194MB2285:EE_
x-ms-publictraffictype: Email
client-request-id: 3bc6b440-f106-433f-b4f8-f301d2437222
request-id: 9b9d69bf-6883-4b67-57f2-08df65adf7f0
x-ms-office365-filtering-correlation-id: 9b9d69bf-6883-4b67-57f2-08df65adf7f0
x-ms-exchange-slblob-mailprops:
 ScCmN3RHayHq8QFbWW6Ra03gxaeZK6u4jRP7W23psUe86dcCZDTNdT4pFxMyF+L5dE9QkFbZpNWHBOxWHcN+43nRoqtiVEXMkx5HCGRrN31PKSntgIZI4eMsUF9KTz3hLcK4XWHjsYKYpLohiTmN8lMKyyhKkM6wOBSpaFLeMAoxyYHbyDj0BgEThM7Zutkpol9WJtjaJDsaxTO2BaogoPvMJ/UUseTpFoRu+haylFsGKjsY544+SIY6zypZMTLjF9NgEtrcdkkus6jKFO+Cnyw++XQ9O+0JrcpCWaaHp4VjtRuJSNZ5yVZ9Zs+ayCdQbMbA5x4djd6s+2hhg8ngLf69HB6QmVyjjFOQi/YfXS8m8Jb6U58JcOZjDmM9K64nB+ysnIZQ7hYsPlU6dGLpfvmW0wQVzxTy+133jWFcGp1Z0NYhCW2Qa219PFPCjAa3Opli3pSdSnUUtHA9yS7G1rwi9PYj01FJM5fR/sLS4rVE9wahmZOo2dcLtFUXn7C8jKhCpUAEeA39OoaPuT+UT54YrTfLmMWkVBUsw7NF5AHALjdD4sud38W6Pw7ndwDWqimgwMz5ei6RLfffb0jHz4XAEZvALlTxtwutRgpxJCe2h+CR1skj3Odr1emcLiNCSGuRFDNoS9/9ecl8DZWYcHMakjeH4Vw20QFcl0oQ1Xak9JiXsiS/UAZT6YRfV72RLR5wjwaV19j9yf+ix9C6q5xFZ/Z8PSuKaS6SLfANxJQ=
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|37011999003|55001999006|22091999003|24121999003|15080799012|24021099003|31061999003|4140399003|25010399006|8060799015|19110799012|8062599012|38102599003|51005399006|261223233016899003|40105399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?WHJ2NHVzN0VrZ2F3NmRvemNlcmp4OUxvek8zSGg1S1VLeW5ZbjUxSjNkNDBT?=
 =?utf-8?B?K1BuV0NmeEhpcWNYbzM2ZURsK2dGOEhWQitIaE9FVjBydDlTQUlJSERkNTVD?=
 =?utf-8?B?NXA2VnhGekNsNytzd3BGb3pCYUdid2lGSTVTRjdlSE9pd3haNExOTDZTZXAy?=
 =?utf-8?B?ZXpORlpRZHFtUFZwQmFHN2toRXpDSG1USHMxQ3hNU0dhN0psSW10SFY3QjVP?=
 =?utf-8?B?eHhRYXVJS2VWY0VZSUQvRis2RThxZVlsYkZWR1lPM0ZBbTZHRld5MUoyRGQ1?=
 =?utf-8?B?VjVNNWtwaDBiNjZHMXltS09pcTN6VXdTdldJSzl2bkh1dHZvYXhkb3JZbU0w?=
 =?utf-8?B?d2h0cEU3UjhRdzRrNy9sdFV4ZWh4V21URU1xSVMzMzhIMnIyKzJuK3VkS2FQ?=
 =?utf-8?B?dlc5MFBkNzBZc0drcFdTN2pFOGV3anB5SWxmbFJiMlpaSE9xcTM4aE9KVXBr?=
 =?utf-8?B?bzIxUmVya3RiLzVWZ0V2Qis2djJydnNrc0g1b3IwUTRGQVg2MC8rTFNUSWtU?=
 =?utf-8?B?Zis2QkxXbnpVL0xNa095YUxsYmRCR2NlZUplU25FMUw3aDZ5UTBCSjJNckQv?=
 =?utf-8?B?ejNreHZYVlVuT2hyck43NmVSZlFJK0ZNWUUrb3hiblgzWHRpVWlVeE5CazRp?=
 =?utf-8?B?dmJuc3BYY1Y0TE9XZG53VzdDZHlSb0JJUDYya1VsU3BmUTFZZUdrVFhoZlAy?=
 =?utf-8?B?dVFmVGdBdC83SFpaOEtha3ZxM3EzZW1jTEdKeEJ2RWxCbWlMTVBqL0xIczM4?=
 =?utf-8?B?dWZiejFXUm1TN1lyaVhENVVxVUcxQVgyTFFBVis4cmdueUczZjc1Z2tIcFQ5?=
 =?utf-8?B?OTduWkZVY0tjdEk2RnMwUGdkZmtPQzM3MUdPVE44L09lYmx4SVE2aDZwaTJi?=
 =?utf-8?B?ei9sZVpOWGtpdW1PdndobnJyaEY2aE9GTXBIZzE3em5MNXh4bnQ5cDJqWC9O?=
 =?utf-8?B?cDFPOVlhbmhvbUhTbEFjaGZySzdONlcxODRKc05hVktRZzZ2MTh1VUlPVS9r?=
 =?utf-8?B?Y29YaVFFUXlYSFp0QjliK3RVa2pmWnZzUC9sbkRtSEtPc1JhbWFpZG13K1Bv?=
 =?utf-8?B?RjlsbG9BRjlDUHdJVWw1M2tHUUlsNXdTbHZDYlgzRE16cGdJY1V4eWUzK3FY?=
 =?utf-8?B?TTBIZVJWSUNaN1QwbW5tQlZPUGRsZGh1NFNiVVdYelZXeHJCbVFzRmV1WFpM?=
 =?utf-8?B?YU80Wlg4TDFEY0hOVzgrcVkxMyt6NUxXZlI0b3FWcnpFOFlVS01ja3dXbHU3?=
 =?utf-8?B?ZTh2eTV2THg1Vk5yT0ROQWFZSmprWGtBak5Ra0ttZnJwYXJhb0F0MlJ4d0FT?=
 =?utf-8?B?UkowWUdVWVBsL0VJV0JyV1pIdkNrV1hkbkFNUlZ5aVhrQkZ3MGFwdXB3UUNF?=
 =?utf-8?B?Tko0VFZnV2N5blIxeVFEenhOMHpneXpaS053QlNnTEQ5MVQrcldQWHlKNFVj?=
 =?utf-8?B?U0FiSGduV2MwTkNuQnFZa1FqUHZHdTJORm01OFVSZ2Vzc3k0VkZSdUxISy9Q?=
 =?utf-8?Q?JxAmJXtkAo/DY0cWUdKdD19zh0z?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TGR1VnZ0ZlJ4bUIvZ2hKRHVxRjdHSGZydVgxQzJOUHU2dTNhZ0VLSzVxaXA5?=
 =?utf-8?B?NHUybS9YNWp5MzlqUzJiNW56NXlDK3k2NUFKUmFUMHA5WmtEalhYMzdlZXdF?=
 =?utf-8?B?RjZnbEQ3RGxCOWZENEFXUWZvcVFWbTVCY2JBZzFNUEJFY2pndXExUUg2VG9D?=
 =?utf-8?B?TTJxWkxiSUcxdzVUZTJBSUtxSXQ0ZjJVZkJ0RjczRkNON3FGcnljWnkvTXVO?=
 =?utf-8?B?MDlmVU80d0JJVjFHQkU0aTdkMUN2SzBGd2ZnS1dScXk5aG9Xd1VTd1ZZb0tP?=
 =?utf-8?B?ODZsREhra291Q2hhVUtMbi9GSVhEL3dwUXM1TE9uK2lBWm1GQk5HT2EyM3Ry?=
 =?utf-8?B?eFNJNkgyb3Nub1FzTFBBaWZIWU1YcVFJK3NDSnI2N0hvK1l0bTVVUFMyZmxL?=
 =?utf-8?B?NnZSaExGaDRDTEFQTTNuNXlZWXc0cDF5aU85bi90Nm1tVzVldnJvRmNYbnVy?=
 =?utf-8?B?dTRKZFpBeXR4dnc2cmJzbmN0STNHU1lJeWp2dW9vaTdqemZQQTdNSGFpZXcw?=
 =?utf-8?B?SGpnNWhQamN5amlhU2FwSEZrRGR2b0FERlNtbTdadkdiNk9YVUR0QVMwbkNG?=
 =?utf-8?B?M0cxVzhkT043UVN6ZTFTdkZQeWkvdnFHWkI0QXRBVnd4VEhBekhvWEhQVFNT?=
 =?utf-8?B?c3RMYUp5YTFJblVPNVpPVXBmMm5ReXIzNEEwZkE5ZDV3bktOWlJjQUpkNFVx?=
 =?utf-8?B?RFJRVWFiMkxvRytoNVVQajhxRHNjcFdnUTMvS1pKQi9OMFQxaHJ0cFRzSTky?=
 =?utf-8?B?d1RqUisycEloZlIrY0UyYUxtazA4UVZ2S0xZSXRiTjRyTjFkMXZmTWRNUnlM?=
 =?utf-8?B?UjRTR2NwMncwRC84MktOY2ZWT2VRN0s1VTR4dnp6b2pjczdCQkNPRVB3eGtL?=
 =?utf-8?B?YUVKREZjanlEVGVCeG9pRVV3YU1BMldFd3M4T081R3JHSkE3SCthL1hMVmdR?=
 =?utf-8?B?UGJvNUFJYjZtdjhZT2pyNHVYZ1Y4T29OT3FLQTNITmFLQm9JYWtzbngrZnVY?=
 =?utf-8?B?YThDZkZGcFBjRFFNZUZvSjRuZTRVeDFsVDBFVmtIcGVFVnUzMnA1bCtzbm45?=
 =?utf-8?B?QlJldy9pY2tBRllUbSt3VTFvc05tRDA1Z3lzZVVrV0RyNXV4ZmJBdmszY21r?=
 =?utf-8?B?cUM0NDM2TEc4RlFia2c0TGxSTlhBN2tWdXlKYkJvUTZjelg2cUhNa0JITEZt?=
 =?utf-8?B?emhVSFNSUUZESXhFcGcvbEdSME5LbUI2T1dIMkJqK1JiSmZFVkdJOFpyZitt?=
 =?utf-8?B?VDdqeURxVlpZeG9RS2RlS3phRzRrY1JoQ1Mzd3g0NG1jb2Y5eEtRRGpQbXB3?=
 =?utf-8?B?MlR6bEl0WkxrM3F0a0FIY3NzZ2ExY3dTb1F0aUNIRkRsb3pVZGlDTTlvUzla?=
 =?utf-8?B?Vk5sNEpMSUc3U2VUMk5CQ0Zad2t4UUw5NTNmamhZQktla0VkYWdMSDhuOHdW?=
 =?utf-8?B?NkUwekx0emZMK2pObDlVcCtvUzRhbUcrajA1OVBVYW93MXRrWnZ2OTd6cWl0?=
 =?utf-8?B?R21ZRHc2Z0xERG8weThhZWpWamU0RWxoTUQrRU9GUWRTNUx2TDcxTDZWRDFO?=
 =?utf-8?B?V29HMXEvdzE0SkdrUVBJajB6bEZwaklRNjR3VWNuNnl3ZHU0TWRyZ1BscDcz?=
 =?utf-8?B?NWQvRFB3cHlQcmtab2FLL2VvT01OOHp2SzNRWXVwQlJpcmdVMFFFUGltVGxT?=
 =?utf-8?B?V1hTbXVvMU1RaGF0K3plbmdUK3ludnR4M3h6QWNaOFI4TzZWWVZieElNT1pT?=
 =?utf-8?B?UmtjNkxvRndzNEpETk5zWkx5Q21OQ3QyQ3NRL0VuVmhJemdITFhCSmN3T0Qy?=
 =?utf-8?B?RWVmbWtsNlFnU3JqRGRLYzFPdHEvV0NGbjNMRXNadXVCS2lnYUhYUlZzT3g4?=
 =?utf-8?Q?NcwuPqDbjkEd9?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <861A68A7ABD0DD449628C3DF5375D692@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b9d69bf-6883-4b67-57f2-08df65adf7f0
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:16:37.2866
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P194MB2285

SGkgQmVybmFyZCwNCg0KT24gMjcuMTIuMjAyNiAxODo1NSwgQmVybmFyZCBNZXR6bGVyIHdyb3Rl
Og0KPiBwbGVhc2UgZ2l2ZSBtZSBhIGZldyBkYXlzIG9mZi4NCg0KT2YgY291cnNlLCB0aGVyZSBp
cyBubyBydXNoLiBFbmpveSB0aGUgYnJlYWsuDQoNCj4gQW5kLCBJJ3ZlIGxlYXJudCBmcm9tIHJl
dmlld2luZyBwcmV2aW91cyBBSS1kcml2ZW4gcGF0Y2hlcw0KPiB0aGF0IGl0J3MgZGVmaW5pdGVs
eSB3b3J0aCB0YWtpbmcgYSBjbG9zZXIgbG9vayBiZWZvcmUNCj4gYWNjZXB0aW5nIHRoZW0uDQoN
CkFncmVlZC4gSWYgaXQgaGVscHMgdGhlIHJldmlldywgSSBjYW4gc2VuZCB5b3UgdGhlIHJlcHJv
ZHVjZXIgYW5kIHRoZQ0KdGVzdCBsb2dzIHByaXZhdGVseSB3aGVuIHlvdSBhcmUgYmFjay4NCg0K
QW4gQUkgYXNzaXN0YW50IChDbGF1ZGUpIGhlbHBlZCB3aXRoIHRoaXMgbWFpbC4NCg0KVGhhbmtz
LA0KSmFtZXMNCg==
