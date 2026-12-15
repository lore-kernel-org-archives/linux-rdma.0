Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327754;
	b=s6mvJrHhDh1R8OnNY6XWPdbNPzxn2AbbqIoOnMYzxllsZch+oqRY3LjZo7C/Hv75Kb3E
	 8vThQkW0ccAaluMOBqVgt9DkLKdT5nAf64vWC0YFtyZ4P2HwISoYx2Iulmxb8zs2GNvJA
	 PRBSqVWdIJOsu6SQ1RRmM7lm7obKddhILBEAUGAYICkri80GMA11pCemcqRaVaZ+MMU7U
	 34G2tNEulx2wNWH30yYckPnaiQCKfLO1YZu/b6O6Fn+Gh58uLsov2NTMKXFiIq4qSLMto
	 0okJV4zmg4Pz2/9BjfOZcZ0RPB3gdzglEOLUllKWkeyfZr8QuyS/yWkwqQ+jbPdjXfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327754;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=H4T6VY4opdnKNII5WNkuB9Nkx0GtrT3IVV2xFVwA40Y=;
	b=C2NzU/H+GDsO4+9AkKTGmlczkoJxyq51pdJPqLrrMGQv3p9aHSnfgiSv5U2R5e4+52Fw
	 KroYfKX9bH2TAy97bknJmz2LMd9tOuwzUfr2EgnImXLMTF2hLAhTKDhx4api6fAnzW/Ns
	 DmNSxW4lcTSwmypIsrF/tlbA90S8L6tgMxzkhO3XtkO2tpR7Mhb+istoyyiCKpVWFv2As
	 QJFtwzosMC7X42512ElWHeDDE3vMtVtwhXCDiWQWE7ItQRRLXWiuX0uosE0cYKlgQm/ur
	 YtNNwRjoT+84kLlcrhNjT4vsnAC1Gp3C1JCy3gOmCxAWNZ6DTdHuASWUv6jiTdLFZYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p+usQ3NS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.37
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012037.outbound.protection.outlook.com [40.107.209.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC83606A31D;
	Tue, 15 Dec 2026 09:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p+usQ3NS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V/xU1P9XVreHfaif/JyZgCoVhpMhWJjqyklLGAm8hhuIncMQKfXV5MJwyZPUpO7kHyPIXVYPUCNGlYwAXr//uFhEvHpo/4IMNbz1Vq9T5tpzrhWDbQEOaI2Zxj0Hu4RhwOxhlAGrclcnHYVNv516WNyRVSJXSVaTvJgGpigR4D/IphSer29A2fDaADgCT75Twnw1ka6MNi+TwWmp0oNitN9+QTO3ARDCJ+xx9vFslZxed7kTuaghhM36JApgLft0nTLkD2CI244iuhO+Yc+jbStFTep8Bky4NyOCD1Myb4Ox1ptLZerw2XeutAE1MOOeSdDVs06MGtn6ES7LH4lsBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H4T6VY4opdnKNII5WNkuB9Nkx0GtrT3IVV2xFVwA40Y=;
 b=RMe7odnQvOBCWdi7+cOsVA3R2EnXdhXTS2vUOLe74JDIdlC/aMdPblVXGowblJtTX4/RY3DL48AZYUGL8okQX7cJ+IVduJJBlhf0b6vgcEa3M4uX0RTnWHF6lAjaqe3O8nO2Cm+JzpmaK4p0GuQJ6KIZBWLioX+CRio37YGjoaz2jPJQ/awPMghUjH09efSdgXf4X70HW1qMbB/83Rgf7eEHuA82wZ4AEWg/n6IjN2WJ3ZDjiu9pb19HtoP4fs6u2PXCXa3AtqDJe6jqoV099wN+NgDKPu/SkzKrN6aiZ8UjnDPf3hb1448c8a3jTezrOberb4OcF4Dfkh3WVmqX7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H4T6VY4opdnKNII5WNkuB9Nkx0GtrT3IVV2xFVwA40Y=;
 b=p+usQ3NSGMucr/xWEd5iQlR0u8JsXedpEQquxRKRlBWtB9JpId9mFMLIFHvIcsXWKD5sRBx6RzGKkXQdxOi3PqVuv8C1QzEq1jRt2qLJKw722bQpMn4+iGKhzqmrCvl8HJT/spIjccHmzY8WP2OjBsBB2hLupgou0C7wddxKQWYn3gAB/j11DicSzD+pWIxSwk8cuXWXE4QLwRIzhaq1dPGW6Hd2/dKNFn0jQANumP+vbuP6u08w2P7YpN8h/AZTFXoA7E1ty1NjzShcfhitL1s/iziOJ6p1h206wYWkoN9Z9N190J8id/KU/UKiV2Y3A6DapLaDv/bWr247j6ez6A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by SJ0PR12MB8140.namprd12.prod.outlook.com
 (2603:10b6:a03:4e3::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Tue, 15 Dec
 2026 09:42:30 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 09:42:29 +0000
Message-ID: <acf06ddd-254b-4623-8030-5f278b0bad98@nvidia.com>
Date: Tue, 15 Dec 2026 17:42:19 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v5 5/6] net/mlx5e: TC, match the GTP-U TEID in
 NIC flows
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261214180145.1290933-1-acassen@corp.free.fr>
 <20261214180145.1290933-6-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261214180145.1290933-6-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI1PR02CA0009.apcprd02.prod.outlook.com
 (2603:1096:4:1f7::10) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|SJ0PR12MB8140:EE_
X-MS-Office365-Filtering-Correlation-Id: 81dd8c4b-79b4-4264-5d86-08df5a8fbc3a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|3023799007|22082099003|18002099003|261021121427099003|261102123227099003|261021135927099003|261026121527099003|261009223027099003|10067099003|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	+Y6NSY1QFfAMsNggjqQC5S5wFiiToe79gfpyprp2FGaAz5RH1oyloh4hyRssdhjiOwDRtTgZwISt+HCT7nmKo7HA1jkxUE5TyVEwC/aR4fr2VqaPmTDBuyCnCfq3sEhSXzZAbX8Sfyu3cB+AhSqxMKTdbpk5TP8yk0hffPrxwH8wDPa0D7oSahYd9PJztQlnkzytNtTkwNc+z8VQrw0fmrN9Q8lBKhb8JE2sutIArJXIXF0hBk2iMJVUdEACu/PKRUOYaLUwv70SfzpTMpRQPK9iZuWTyMJVV/dkIbB4epNzR5yR+0tfxP62CcjtOzZ1cmvxZvRAKEh3XXkixhuFJiQxxfbF5bFRdSMteFTYxnzTpBP0ouYkB6IxR8Rw1on9lju9CUVtqH2InOmvaOuHZ98EIj3BGp8peYFXjuo4puMxc8KEIs1/0MqMdKrUVDvCoIuk/LUmxJgsp0ObDI6n2X3WLZv5+n81jnvb0Vi7IcQkB5epUanWXUtV+WDMTeYLaKyeKvugE7E6kgGxPxHkTt1MjbJUnkFjCWIGRitDuo2K7lp4tgCMCRDwk1hBVrVT2uZugWKmM4pXT89NxWCPMQ4LYI8cbB7JpITi1n7jlXTGotJc/fiFMIdki/qqcv0yTvVUJImYyHQsHJZbOfG/e1u/IEjWI2HDCbfKDU3Utbp0gT50H1U8yvgJbP+3mNTJzSTHrWK+0fwL1H9pCRSQQvehro2PP6ipQ6PrsWFV6JteCqmx+KICRXHkLgoF0Lpk
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261021135927099003)(261026121527099003)(261009223027099003)(10067099003)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MzVFNWczRE5hcWczZ3B2eGk0TEZHTllxaHpNTytpdUxGeXdsRVNvR2tjUDJl?=
 =?utf-8?B?cmFjZTB3MVhVVWZpU2JQSkFaWEhFcWNQbEhRdWtSaklEMlJpVVdnNjlDZFJD?=
 =?utf-8?B?WmtXZCt4cHQwTjhGdWVQeXczU2NIdjFLdVVPV1RycWxpR1hpdGxhY1JJL1dz?=
 =?utf-8?B?eW41Q0U3VEx1VUI5QWdzVExMTGkrTTNtT1lBK2ZVRVV2QW84MlliNVhUbEVt?=
 =?utf-8?B?ZTU0bWVuUHBIenQyYVM3MVp1TVRYc1dhZWMyTlZMb3dvK2Y1ZzVkLzFRakwr?=
 =?utf-8?B?Ym9aQklHcW1DS0VsYjlhUjIwa3JyVDJYOG8yUm5QVTNTSERaWDVwQVdJZlEx?=
 =?utf-8?B?LzM0SW5JYjJWY3B4Zkp5THNUTDdGVlBsS1BtbGN4SzhFcUM2R29FaVFSWFE5?=
 =?utf-8?B?MGlUL2RnTXU5bTRHaFFMbzJoUVQ4UWR2bktiNGF4eWRCNy9zd3Z5YUZqUU1w?=
 =?utf-8?B?c3YwSVNnN3NTZ2Q3cGY4c2ROMFBpZ1JsYXYwa3o4eUgrZTJMWFBSRXB6QkUv?=
 =?utf-8?B?ZnNtWXVSVEZxVDJwZmJFczhNaHc4emsxU3A1cDVWSkdYaXpVM1R1RWNIUGgy?=
 =?utf-8?B?azRSOUhBSWl2ZUF4dy80dUNiRnVabWxPY0lHZDR2OE1PZFFzMXVkUjhJV2Zj?=
 =?utf-8?B?MkVDQjJlM3pReEdWazJxNGtyazdkMlBOS0pSOFJKVmUybHZMV0M0UDk3TzZp?=
 =?utf-8?B?M3lSNHg2RjdRcFY1Zk5ISzd3TDltWDhJZjJzSjg3SHp3SytlRk0rREl3cUhZ?=
 =?utf-8?B?QXAwWHlIN2x5Z1paNFpEMUdYNGZnelJxUTN0dlhLN3NRZXBjbkM0SlZKZTlk?=
 =?utf-8?B?RStTNWltQWNraFBnWWpLWldsbmRhOHNWcEs1ZzR0Y3ROcGFpNmRrSU1CVmpt?=
 =?utf-8?B?S2hZQ1llVGxyS0xyS0JvNExRR2JvUS9ZWEkvOThYdnNlYUxyZHZGa2RxMjcv?=
 =?utf-8?B?aHlPekg0WlI5MDJCR2Jmcy9YL0FUK2plMXpLRjA3dmhab0thQWtxblh2YXdj?=
 =?utf-8?B?UDMzTDdwRVg0ajhPOU9wOEtxV09VRWNiRnE4NDc2emZSUTFlU1RKcVNjOG9F?=
 =?utf-8?B?SE9YQ3Q3dGM4KzNhZmt1V1VTdzU4YnlONkl1ZkRJNkhlL05NNEpvdlF5SW84?=
 =?utf-8?B?MGQrTElabFU4ODZia2NlYnRkTWhxVUdKVjVrS3BBTDk5eU8rc2llVlg5cm1w?=
 =?utf-8?B?SjJONTlyT2lObHRZVzRMUmRMVElwMVNXOFNRTksvdWlwZFFBcE9WbWFuYkNC?=
 =?utf-8?B?K1RQOWVVMVR1YXJGRUxpOVhWc2lPSUU4WEN5U2VXaVNhRnJOUm5zclRoTklX?=
 =?utf-8?B?VTR5c0IxYlMzckI3cmdoT05Yc1VqbE9PeGpsYlBrVVc5N1lINkJoUm5FaWEx?=
 =?utf-8?B?Q0JmLzZLTjRKTWRRcWpMR3RxQlV3c3llbW00eWpiRVBPTDlMWGtCL3hidS9j?=
 =?utf-8?B?T1VBMDVLdXBNOHR4ZnFlOFozd3VhdmdzNk42OThDbURhdU00bk1EMjRMam9t?=
 =?utf-8?B?YWVGYVRJZk5SQlhDUUpPc0NYRjFSa2V6L09KSm5sVCtVYnYwVGdHcHB5VUwr?=
 =?utf-8?B?dE9EVmN3bGs1Zk56b2ZLWnlHRERvVjhhODdCUG0yUUdKN1FyaUwwYzhUOTN6?=
 =?utf-8?B?NURLY2ErTFdSeUErVHA1UkZRRUM5cGVSeTN4WjNzV0NWbDgzMzRoQnNTK0FO?=
 =?utf-8?B?SUVvVldObitNR054ZWJNdXZVajZCa3E4RjdVdDJWU09QYUxwcjhma2h0V3RH?=
 =?utf-8?B?UmRoK1FQMjdweG90Sm5pVEgzdFUxK21qUVlxMU8xUWRnRzdCN1VTaXN5UXZv?=
 =?utf-8?B?bzdHdFhoVEplRmNCdzdLSTVqQWtZWHp3aUNib1ZLa3NBNzFTWUtmUDRmVWln?=
 =?utf-8?B?Z2llS3FyUmlJUXZVV1JSUTJjblhDaHBNU1dkdzBjWFJXbzlueWs2UXJ2Q3R0?=
 =?utf-8?B?NWUvdHdwTnpPd1dQdjVOVW5jNy9kNkNpRnNQaGVaWUhXaEd6dVlyR044dXlO?=
 =?utf-8?B?NTdYZUZ1Y2ZpWUxaMmd6amxlcHVoenlFS0g3QnZGcmQ0R2JOdjBBTWZBV2dU?=
 =?utf-8?B?eDJzM2NSUFhUTGVmWXFpeThvWjkvUVJ4SlFvN1RPY2hybk5Oa0p6MEZVR0I4?=
 =?utf-8?B?aURRbXJDTnpTR1Fpd1F4ZVd2TUtOUkdIaUlqS2JibTNrTVJ1aEt5cS9OWTR5?=
 =?utf-8?B?dFVHOUc0ckR2NzhjYnp4Umk4cFhJMElwbTgzNHM0ZThkRlZqbllnU0psRFZa?=
 =?utf-8?B?R1k2NjJUVmJJcFlmNWZJVnRMTHRHRjVJZEpIaUZLYS9wYTlaVFBwdFUwaE9R?=
 =?utf-8?B?amhjREswV1NmSWZubVptV2UzOU1zOU50cjZaS21udFJzU0ZzSkdrQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81dd8c4b-79b4-4264-5d86-08df5a8fbc3a
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:42:29.8158
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U4xTYfng4MXlCoMt6gRfj29A/A8nHB9V4ygRpBwoI5nbFm8sWuQcFDHvjK/NsvZD4uLAWxOUtw8a+Vhx5frfzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8140



On 12/15/2026 2:01 AM, Alexandre Cassen wrote:
> With skbedit queue_mapping, one flower rule on the GTP-U TEID steers a
> block of sessions to an RX queue:
> 
>    tc filter add dev <dev> ingress protocol ip flower skip_sw \
>        ip_proto udp dst_port 2152 gtpu_teid <teid>/<mask> \
>        action skbedit queue_mapping <q> skip_sw
> 
> Program the key in the GTP-U TEID field of the misc parameters 3. The
> flex parser reads it. The ip_proto and dst_port keys that flower requires
> stay in the match. Without them a rule on a masked TEID of zero also
> catches all other IPv4 traffic on ConnectX-7. Unlike software, the card
> does not check the GTP version. Only version 1 uses port 2152.

With skip_hw, the v2 packet from patch 4 doesn't match the "gtpu_teid 
256/0xf00 action drop" rule. Since it has 300 at the TEID offset, 
wouldn't the offloaded rule drop it?

With flex parser profile 3, does the device also advertise 
MLX5_FLEX_PARSER_GTPU_DW_0_ENABLED? If so, can we match the version
bits in gtpu_dw_0 along with gtpu_teid?

Thanks!
Jianbo

> 
> Only NIC flows take the key. They are the ones offloading queue_mapping.
> Eswitch flows can follow with a user.
> 
> Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
> flex parser profile 3.
> 
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 23 +++++++++++++++++++
>   1 file changed, 23 insertions(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 336b3c8bbb5b..12a7847c6d0f 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -2736,6 +2736,7 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_ETH_ADDRS) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_VLAN) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_CVLAN) |
> +	      BIT_ULL(FLOW_DISSECTOR_KEY_GTPU) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV4_ADDRS) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV6_ADDRS) |
>   	      BIT_ULL(FLOW_DISSECTOR_KEY_PORTS) |
> @@ -3142,6 +3143,28 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>   			spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
>   		}
>   	}
> +	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_GTPU)) {
> +		struct flow_match_gtpu match;
> +
> +		if (mlx5e_is_eswitch_flow(flow)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Matching on GTP-U TEID is only supported in NIC flows");
> +			return -EOPNOTSUPP;
> +		}
> +		if (!(MLX5_CAP_GEN(priv->mdev, flex_parser_protocols) &
> +		      MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
> +			NL_SET_ERR_MSG_MOD(extack,
> +					   "Matching on GTP-U TEID is not supported");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		flow_rule_match_gtpu(rule, &match);
> +		MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_teid,
> +			 be32_to_cpu(match.mask->teid));
> +		MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_teid,
> +			 be32_to_cpu(match.key->teid));
> +		spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_3;
> +	}
>   	/* Currently supported only for MPLS over UDP */
>   	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_MPLS) &&
>   	    !netif_is_bareudp(filter_dev)) {

