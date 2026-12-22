Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908390;
	b=SmIXeAebYf7GnFMXj+NwEKuu8JHCQ6O/wK2ME7fvJRM/R9UgKQDQ+77qfeJn4Voj/Fqz
	 eMVVND3JfWf/SOqGDyH0bBXKtnnu7oEOwTV2JS/aFuww3fXDy604yki2XS+dRDgti2qpt
	 aSr2qUJVoH8PS95XE7HyBvciY91NQ/z57LfjTQ8aFqSDeT2grAG9rzrN3cSjU9ZTjwKZJ
	 qilKx+OGpVwTFqD2o9GLBh+5xII3z+fNIIpfI4jM6G351sSwQ8Zzytqa3GmRk2PblFeJK
	 ZrnsT7gib2Mawmztfdz+K3QwcsuuBL6XrJkbfdakQbsmD3icZcx7jB3wSlYRX4L9ctg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908390;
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
	bh=SEFcFLjrCRYdebRM4kiZl799jvhqilE/8MxpbrpKEHw=;
	b=rLwzb20x9GzudH5/1FBSRWc0YL8PdfkmbIX1I8YsUQhmMmi52VhjgSMwp+pr05+Bqj1R
	 xTS90gMyjwKXKKXzml+cSImG3T6nrQlFwAUJPpcJz7y0YWVnjkJZdTslhZ+ee47tG9xy2
	 hRlVzgbFk1rZ/PGJRAqggp31NV1ZEyblFXUqfw8iRmeUPUZuBhsKC8ClRFeusZ2eFMF5i
	 7CEUkvVJsBCrDjDz6ZvZ+DFS9E/3QwEIOIhitDrFyFWBJh41XP/k8X/Hyjs1/AiaUI0Eh
	 KnGm/ADAoBYpnkwQ5PHqDatk7WMBQiFt/FjVSn5qLFPoO5QasphiS3pHKjSFro4SZyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FxjKXLBO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.43
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012043.outbound.protection.outlook.com [40.93.195.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2324C606A334;
	Tue, 22 Dec 2026 02:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2324C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FxjKXLBO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NFRcUoWpsU+xe5fgpfJnvEhZr98SFqmWraT6ihibe99wQsG4lrt0TueSD+Pv3m0/5kTMkk99ep5Tv/qcySmACMl8+qhhjp0t047nhOqoc9Uqu/7Kwh66bU1C0UmY/e3sd0Q44oBcPBPR0h0Leen5h2drE+qPzrC8uQG1iFUJN/00yUYr6cjIjnIJR0eQTD+41RHZ6SoDbzQlg7cfoHA+8GhxG33T3nHkeQ+rKm3ywYihSmkjdPNMAwGM+iiGLBU8OrUOd2o3Us3iVUOr6poBpHBVd+lgW9smaVYA0NNaVr45zl1PdFG+mhMizboAf+67+TYMgOrEi9s+TFvwftL+Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SEFcFLjrCRYdebRM4kiZl799jvhqilE/8MxpbrpKEHw=;
 b=BVwNojvGLt/VjM0YPFh/I3Jgc7TFqcFdPypEcuIuu0DN/RUXpyj01CRmsEgaln54/i6t25izrTAxPvlAqpHs3XQ3URJtqP1Hd04zzP2gJNrMOaPEc8qc/+8IodnMYLqsLZ6GkNcXJ+WObHDqQgyvxryR4+QQ/mgpwa29qCoA8kCRya7/Z5PgISToVzAdpoHM1I2/qiOJzdnx4eZ8KoLPSDUDr+aktf6twrMHesmRMGedCKaW5sC4Jh4NON1cXby6zAmGSrtKHySpJRqqOkkJ2ak7GrCdQ+HDsU9sges73CiKJSkQDI7pJHuXGpoLuQF+ToJPtG+Ho5IyMmv8A6KbsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SEFcFLjrCRYdebRM4kiZl799jvhqilE/8MxpbrpKEHw=;
 b=FxjKXLBO/2034vyzQBB4ZAZyWdal5sqKTKumRd8l6n4whMPgXylOiVNvrXYGibncGrRQn3mDentss217QHAEkZ0/RrLCTNJ9nDT9+aheAPfugUVRHdBsMNU7MPjE94BAgf7Hm6nw/rG7HYjKwlmff0kLfjbLstvqaptIoKEk0freVh4lODttUcFBOXH23kDtR3qzIe4B0R74EOiK+++r4K5WfDS9PGM8K1x+x/22wR3U4iL6mEg/EsxOqzP5MGEGThTg/NTLYob0IOyl/d/kd4jC9XdV8aUWat5ogALqbpytkDxFEZ0yBJaxVO6JeE53v4R7DcPYsj6ezu00Uq2PSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by LV9PR12MB9829.namprd12.prod.outlook.com
 (2603:10b6:408:2eb::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 02:59:47 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:59:47 +0000
Message-ID: <4d7090af-9836-4be9-be61-5255fca3b9c5@nvidia.com>
Date: Tue, 22 Dec 2026 10:59:39 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
To: netdev-bot+sashiko@kernel.org, acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, borisp@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261217212006.1833772-1-acassen@corp.free.fr>
 <179785565209.3147.12363105294561058376@kernel.org>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <179785565209.3147.12363105294561058376@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI6PR03CA0014.apcprd03.prod.outlook.com
 (2603:1096:4:285::12) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|LV9PR12MB9829:EE_
X-MS-Office365-Filtering-Correlation-Id: f1be1807-9b6b-4842-522f-08df5fd7a31a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261021135927099003|261102123227099003|261026121527099003|261026140227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info:
	dt/O5kJx0401QHb3EvlUdDWCDQ8FWxAgcEIpRVNnPMGy3Mrez1OzT3iR6yz+T3RogvlYmy+SNOJrc9yifx3pEDKiyFufTIjeztqZcvK3DaWDdUZy9wLIbBIAd0DGMSPXIPUo9bqw7h2e3LdXmcoJU86D4KH/kha+BGaWf/uzg9zSyfg/4NLsfbDAXezY5u1E0sU61iYMrWJ8CUvPqegTLZZftWWlm/w32qPZC9hzcqj91MNoa7w2uM5nHG4iWDqswwUndRUvDJRQBwnoPHngAljLy36gClcoRcurtzXo3KTlnbWPQvrZv7Glkr5YyJp8ZczfOa1p3I/91O9RszCSnjJ4z7BPV357FtwiCTmMCHkHCzhQ8ocu+PTf3aA7QVHC3N9VV4GmYtUZp5oJx8IcsLUrMbSJCXZkwGfN9du6JELc6tCIkCML/mOdB+YxYcU9JsahG1Myu9++SHoNCGVybM4sJK9o2BR6yV6XCslf1NlrAVtzNhnOYBEriXaw7HwZU4d3+0zocWmapBQBFSEWj6uIktZvcUHMhfMUdnMG26VA8Ky0SUXCxaKRpS2TeOUbm/WgT9TWuneapHQDBwX+pWysiez7MRytZzAWbt9rwV3ZLD9SmEC19le3rZDjZ84xFLBSZJhO7zBsw328DTtAny1CIgFD9WQLtGrF6X5w7bYnNbThC87aoP6PxUWGxAC47oDd57yAq7jdGSFX1uzonBz1UjpV6XbmXuXvMn421Uw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261021135927099003)(261102123227099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MC9lYSt6c1MrOEo1NnJ4SFF2Rk14NHdRbDFLaEltKzIrWW53QkxNVTAwTCtP?=
 =?utf-8?B?RUJYYkJqb3NEQ21rUlpSQlF1K09MWXBSR1VQeUxOaCtod0laTHp3VGNaRE5O?=
 =?utf-8?B?MzE1ai8wVUoxZkh0dFpVS1FiZUZPRlVqYzVaLyszYmJVdTEvcDZMSmN6b3M0?=
 =?utf-8?B?Sm1yNGhqVTZCRFhIWmVqUXlvYVNNbVAzKytFTURXOUFjSXR0VTl2VkZoMTZT?=
 =?utf-8?B?VXFBajJQN2t3bnRTaDNNQTRmQytXN3VzaWlveXF3VGdPa0RGL1FORFRkcnlD?=
 =?utf-8?B?RjZudWNnK1J6aTFyamlWbUE0TzJLdFFPYXhKaEVTK1VoQmVDWnMvN093VktE?=
 =?utf-8?B?S1FYUGplNUNKQlcrT1RXSUczT0FyQVBzOHVoVHpCdE1ma01Bb2Y4bEZVbi9N?=
 =?utf-8?B?bE1pbFJZeXY3eXZ5TmxkUVVGclFpeVBjakptYzFjWmVMRWNEdGJ5TnZQeFVL?=
 =?utf-8?B?dDRlU0RCTGRBVUFrcWRSclA4WVRqMW14U1Y5dVpGNGk0N3JKbEZCSkI3a3Rx?=
 =?utf-8?B?SjR0Q1dYV1BEbzBYZjhMMjdkTnBzUkhwZlB5a0tEWTZNUW5ST0p2TTZDOGRi?=
 =?utf-8?B?cnM4bTlrMElrQm9KdHpGdk1ta1Y4c0ZlVHFLaEpRREJURE9rVWhXUGwrWjlr?=
 =?utf-8?B?UlI1T2YwTU9uVmF3UTBnUkJRK3YwSy81eHlodFdOTXNxSkp6WDk2TkdzZ2Q0?=
 =?utf-8?B?TzZWU0VxYmNXK0lmR0ViU2MrSk01RWloc2szdzFReUcvMFAzVUFwa3VsZU9U?=
 =?utf-8?B?eElkSVYvOUFNSG9VcVJDZXV1dGQrYng2K3M1TEdBL1ZmSmk1QXg1VG03OFZX?=
 =?utf-8?B?c0VEUGdBUlFnUUwrVE5DMDd6Wi9meHJxaFk4NVJqbG5oY25SV01TeGJWUGVP?=
 =?utf-8?B?SUZPMlprdVlLNGVPODM3bFhQVFg5YmdHWTNodmNiR0NJSmlLYUIzOGdmdXc4?=
 =?utf-8?B?NlhVK2JUcUhTN1l6MlNZeUlBT2Y0VkltRUZzQk42V3dJcDlJZ1pIOEJXODA1?=
 =?utf-8?B?Smdwc05lQzdrWWJvUURHYU9XN2ZkOWU0YVlBanQzZ0hON2NCT2lwQkVNaXF2?=
 =?utf-8?B?QURkL1RtTWtWSGs3OFF1L0twMit0VGNvdjdTMWpDeVVaVE0rSEViaGEwUmIw?=
 =?utf-8?B?OGY0bDNWOFQ3bG9RZ0FBMllCWUR3VXYwTUlsS1dzYnBwc2NhZTNSQVJMV1JL?=
 =?utf-8?B?VnI2UklIb3F5Q0UwblZEcHRFOEdQeGZ0cG1OTGxOY0duMmw1QSswVTA2WnBQ?=
 =?utf-8?B?S25ZbWwwRXc4TTh0UWZLbU9hQnRkTVI3c24yMnoydGJBdTdjZFhWRkRpTGlN?=
 =?utf-8?B?bm4zczRvZG5CZDA5bjNqeSs4MDU1bUZ0ZVZ5NjFHdWg3VjRtMlh2dEszeVRn?=
 =?utf-8?B?MDFwY3RadmFmKy91c2k3UFh1dDRBSFV0cnZlRm9yYjJ4cUFzeVcza2xodkZV?=
 =?utf-8?B?bWlMbUFMYitoeXdxTmxQTzZNRXhhRzFWYUJrSVo2cW91RlRaVk5NUkkrTjM5?=
 =?utf-8?B?S2g2SmxXclFqeit5bm1UMlpIRlF5QXRlOGlMWFcxbWFoT2NMQkdTT25xOURj?=
 =?utf-8?B?MlpQaG13dk8vQ1JZem5TRFUzc1M5bGNUNlNMYmJEVlB4K0paS0JJb1cyVmVI?=
 =?utf-8?B?SGQva015MGVuL3VQejlFa2h2UWU4eGd6aTlkYmlVZXB2VkNMVndsbHVOM2pZ?=
 =?utf-8?B?Tzg4dXFUM2ZxcTl5K1BpQ2tZUWFleWRZMVorV2ovQ1NmZGhVNlg0MVBJZjAr?=
 =?utf-8?B?UEJObjdXRWwrL09IZmwycEVBc1VNdXhUNk9nNkxyR3BmM1dmenJ6YTY3ZEF1?=
 =?utf-8?B?bjc1ektReENaa1FYcmc5UjhqcjdROTFFZTE4ZXUzV3A0VTJWR1RrZytWVWs4?=
 =?utf-8?B?clFmR1BpUGdrV1dlWHpaL1JLdjRxdHlhWWs4aHFGbm0xTHo0NHVxMVAwV1Ro?=
 =?utf-8?B?ZGJqUjhJQmQ4OVU1dXpPc2ZFakI4Njd2K3d2dHJZQ0txdzZTYmRpYU5scUN6?=
 =?utf-8?B?b2FNUGlHZ0VRVlRzSXBrdFozSkdXYnBNR1VzdGdyVitCUnc0bjRkbG9HQ3Jk?=
 =?utf-8?B?TDNqcHhvTFFrZmhTUnBYbHJOZGZJZzZ2WVdGeFYwMkVVWnUyUlRvVFEzV3lL?=
 =?utf-8?B?UXlCaU1pZGRWU1plaFd2aFdVWUM1UnRFR2gwRFRmWWJ1aS9aK1E5Q1ZONHNL?=
 =?utf-8?B?ejlmeXM3N3UxMkJ5R2FhTGpwRE4wZlVrTUx0Q2orczZDOUFCYll6Uk15L21n?=
 =?utf-8?B?OW9Nc0NzTmc4L0ovUXVxRmlBWDdqaW1reU4za05EMHk5NlFqemRRdFltK0tt?=
 =?utf-8?B?cE9KZG1aWTZocHVycHcvQ1lzWjhrNDViL3RFbmphMm9DMDRXYUdOZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1be1807-9b6b-4842-522f-08df5fd7a31a
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 02:59:46.9898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nnj4OlnQmSg21W+HFWn7pwOHVlqmXeV5hAxg80SpWqLH5198TOgtnG1GKRegaX7mxgR6dyg4W9PYQydP4KUlLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9829



On 12/21/2026 8:20 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete: the same TC mirred redirect mechanism can
>    still make mlx5e_ipsec_handle_tx_skb() call through a bogus sa_entry…
> - [Medium] This is a regression in a narrow, race-dependent case: a TX
>    crypto-offload packet can now leave the NIC unencrypted.
> 
> --
> 
> net/mlx5e: IPsec, fix NULL deref on xmit of a decrypted packet
> 
> This patch adds mlx5e_ipsec_skb_is_offload(). The helper treats an skb as
> a TX crypto offload request only when its xfrm_offload has XFRM_XMIT set.
> mlx5e_accel_tx_begin() and mlx5e_accel_tx_eseg() now use it, so a
> decrypted packet that TC redirects with its RX SA secpath is sent without
> IPsec offload, instead of calling a NULL set_iv_op.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
>> index 554c225f73767..9a439515271c4 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
>> @@ -133,7 +133,8 @@ static inline bool mlx5e_accel_tx_begin(struct net_device *dev,
>>  #endif
>>  
>>  #ifdef CONFIG_MLX5_EN_IPSEC
>> -	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) && xfrm_offload(skb)) {
>> +	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) &&
>> +	    mlx5e_ipsec_skb_is_offload(skb)) {
>>  		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, skb, &state->ipsec)))
>>  			return false;
>>  	}
>> @@ -182,7 +183,7 @@ static inline void mlx5e_accel_tx_eseg(struct mlx5e_priv *priv,
>>  #endif
>>  
>>  #ifdef CONFIG_MLX5_EN_IPSEC
>> -	if (xfrm_offload(skb))
>> +	if (mlx5e_ipsec_skb_is_offload(skb))
>>  		mlx5e_ipsec_tx_build_eseg(priv, skb, eseg);
>>  #endif
> 
> [Severity: Medium]
> Can a TX crypto offload packet now leave the NIC unencrypted if it
> reaches mlx5e_xmit() without XFRM_XMIT set?
> 
> Only esp_xmit() and esp6_xmit() set XFRM_XMIT, and they are called from
> validate_xmit_xfrm(). That function returns early, before the call, when
> the per-CPU xfrm_backlog is not empty:
> 
> net/xfrm/xfrm_device.c:validate_xmit_xfrm() {
>      ...
> 	err = !skb_queue_empty(&sd->xfrm_backlog);
> 	local_irq_restore(flags);
> 
> 	if (err) {
> 		*again = true;
> 		return skb;
> 	}
>      ...
> }
> 
> The qdisc paths requeue when again is set. The noqueue branch of
> __dev_queue_xmit() only checks the returned pointer:
> 
> net/core/dev.c:__dev_queue_xmit() {
>      ...
> 		skb = validate_xmit_skb(skb, dev, &again);
> 		if (IS_ERR_OR_NULL(skb)) {
>      ...
> }
> 
> It then passes the skb to dev_hard_start_xmit()->mlx5e_xmit(). By then
> esp4_gso_encap() has added the ESP header, but set_iv_op never wrote the
> IV. The payload is still plaintext because the hardware was supposed to
> encrypt it.
> 
> Before this patch, mlx5 still treated this skb as a crypto request, so
> the NIC encrypted it. mlx5e_ipsec_remove_trailer() could still mangle
> non-GSO packets.
> 
> With this patch, mlx5e_ipsec_handle_tx_skb() and
> mlx5e_ipsec_tx_build_eseg() are both skipped. MLX5_ETH_WQE_FT_META_IPSEC
> is never set. Wouldn't the ESP-framed packet then go out with a plaintext
> payload and stale headroom bytes in the IV field?
> 
> The noqueue path ignoring again is older core code. The XFRM_XMIT-only
> check is what changes the result from an encrypted, possibly corrupted
> packet to a cleartext one.
> 
> Triggering this needs CAP_NET_ADMIN to set a root noqueue qdisc on an
> mlx5 netdev that has a crypto offload TX SA. The xfrm_backlog on the same
> CPU must also be non-empty, for example after xfrm_dev_resume() has
> queued a skb because the TX queue was stopped.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
>> index 45b0d19e735cb..12059e9140921 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h
>> @@ -82,6 +82,14 @@ static inline bool mlx5e_ipsec_eseg_meta(struct mlx5_wqe_eth_seg *eseg)
>>  	return eseg->flow_table_metadata & cpu_to_be32(MLX5_ETH_WQE_FT_META_IPSEC);
>>  }
>>  
>> +/* An IPsec decrypted packet can reach xmit with the secpath of its RX SA */
>> +static inline bool mlx5e_ipsec_skb_is_offload(struct sk_buff *skb)
>> +{
>> +	struct xfrm_offload *xo = xfrm_offload(skb);
>> +
>> +	return xo && (xo->flags & XFRM_XMIT);
>> +}
> 
> [Severity: High]
> Does XFRM_XMIT by itself show that the SA is an mlx5 TX SA owned by this
> netdev?
> 
> The commit message says:
> 
>    xfrm sets XFRM_XMIT on each packet that the device must encrypt.
> 
> However, esp_xmit()/esp6_xmit() set XFRM_XMIT only once, on the first
> device where validate_xmit_xfrm() runs. On every later device,
> validate_xmit_xfrm() returns early:
> 
> net/xfrm/xfrm_device.c:validate_xmit_xfrm() {
>      ...
> 	if (!xo || (xo->flags & XFRM_XMIT))
> 		return skb;
>      ...
> }
> 
> With bonding IPsec offload, xso.dev is the bond, xso.real_dev is the
> slave, and the slave driver fills offload_handle. Here is one possible
> sequence:
> 
> bond (noqueue) validate_xmit_xfrm()
>    esp_xmit()                 <- x->xso.dev == bond, sets XFRM_XMIT
> bond_dev_queue_xmit()
>    dev_queue_xmit(slave)
>      slave tc egress: mirred egress redirect dev <mlx5 port>
>        dev_queue_xmit(mlx5)
>          validate_xmit_xfrm()   <- returns early, XFRM_XMIT is set
>          mlx5e_xmit()
>            mlx5e_accel_tx_begin()
>              mlx5e_ipsec_skb_is_offload()   <- true
>              mlx5e_ipsec_handle_tx_skb()
> 
> mlx5e_ipsec_feature_check() and mlx5e_ipsec_handle_tx_skb() only check
> sp->len, x and that offload_handle is non-zero. Then
> mlx5e_ipsec_handle_tx_skb() does:
> 
> 	sa_entry = (struct mlx5e_ipsec_sa_entry *)x->xso.offload_handle;
> 	sa_entry->set_iv_op(skb, x, xo);
> 
> For a netdevsim, ixgbe or nfp slave, offload_handle is a small integer
> index, not a pointer. Examples are sa_idx | NSIM_IPSEC_VALID in
> nsim_ipsec_add_sa(), sa_idx + IXGBE_IPSEC_BASE_TX_INDEX in ixgbe, and
> saidx + 1 in nfp.
> 
> Can this lead to a wild indirect call in softirq context? That is the
> same kind of crash this patch is meant to fix.
> 
> If the slave is a different mlx5 function, the call succeeds, but the
> eseg is built with the other device's ipsec_obj_id.
> 
> This uses the same CAP_NET_ADMIN tc mirred redirect mechanism as the
> reproducer in the commit message.
> 
> Should the new check also require a TX SA owned by this netdev? For
> example: x->xso.dir == XFRM_DEV_OFFLOAD_OUT and
> (x->xso.dev == netdev || x->xso.real_dev == netdev).
> 

Hi Alexandre,

I missed these cases in my review. Both concerns raised by Sashiko look 
valid to me.

Please drop my Reviewed-by for now. I'll review v2 again.

Thanks,
Jianbo
