Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145803;
	b=O0a+mWrg8I8dxvOPkAwFA+O1+c7nYw4kVI80K+sFKYFVN7GWYxP7Itxbg37qy0dZecYE
	 ejNAmeYH96Aw7YCRyw2qmCIzEcir86ZEe7h4Wy/jG3DXc9afRLyE3uJQMLADVayNI+WyX
	 6tD0EP/Rp+WYAu+yrdfebVPl7MXgAiZSgEir1EOe2H1LhI3oN2SNUv4/5WeGByHYeaBU+
	 TkPwCz0FvLjaHf2UGEX14VRecny9C9DV7jBYdqQyu8wUP4cgI38E3L90qyUppB4TvGrtB
	 96LsiwGGDXKjmgwtahEqkVvyUcfdclx4Dk9LAgic8a2a652NNYcFEqv16Y7ETt8NVuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145803;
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
	bh=KvT8GAZQgC8GvNZCIJuQeMj5mrcD7py3ViQoMMWUeEI=;
	b=brUPXj47ceodZNnr+jLBgONRQIIWZH/jcRBq7fNNgo3RZ4Q2BGbuvGHsvb6SOe32iFX/
	 jGrJLNC4nEPM7sLkkIpcD4AfKnsBlh6S2DXZfI0/dZfubOW7MJZe5/fcAcoiy8HTeenpe
	 DtN8tmDPuCSWWidcristBs+VvAEBvsPVoN9T6tutfBw8Jti0PFJ/FkjuSFv/m3pxqdBsF
	 OuOHDKBFtMeDygQngc2CVH73qKTS8bOieca3T50b/SNwcKHjs5J7d4sdMXi7n9Wk0S5/M
	 E9sUlpOQFQw5GQyKuEkBy1cF75tS8jUVBvCcAihPeTAm77mkiqToLik7dcTMB1cohAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RO5S3l7G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.61
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013061.outbound.protection.outlook.com [40.93.201.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50165606A31A;
	Tue,  1 Dec 2026 17:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50165606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RO5S3l7G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TdPC9MBv9F2DACfhKzuZt0m3P3GZtS29G16G1gSPV/KltCSTf58sIS6YJeVrdt0fpyAg9FdFwyipJHB8YaloPUNy46FK2Z27mGOmOhP8VhIabeUQ3N/cm08Nb9H29CPevhDwJmajl1SGQO4z94at83GgJICEEEhHVZ7uZueJE2UBa24DgKsc9RC/Oe0tE6ATabaEWdQxlWNzsAaKN0vcwi6yFsmlk849ut3efkJZVKyslG5RmWyRWGxYJS5dCtxp7Qm/wTOh7qjbmpfn5W8F+sLBH2XzBjaQJ//N6iXH3t7PIm26XamnnZ9gLetOR6QBz/154BT1ZWBTBs4piRLYfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KvT8GAZQgC8GvNZCIJuQeMj5mrcD7py3ViQoMMWUeEI=;
 b=eipt1PgoboO+7uxe+qSQ1WNdU1t/8er/HSLrV+Xxod+ihgTevuqtVivaUKLAbpO9Nrrpaw431fL6heXsWvt2PAa8YsY8D1oJWuAwqqiFq8Sg1NONFdJu5mEGMkAQIf4IBdfc+AaS+pcUCKwfqMaOU8qWURcCoHMydGUyKVveRrckVXdXOk4MttLCIp8xb9f6C6hbuyZGYiE+VgPw+RBNlWY6nePo6ETxpDqsdBrzjYeN2Z9aPBIMpuEGBBKSi/E63yr69nWem98Rrn+SKGhwMEnohIyNobA7oQU8u28CZCVq/DJeUGyvQVhOn2WqgSR1MDaz+mg/EIWVLQRBb5lD+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KvT8GAZQgC8GvNZCIJuQeMj5mrcD7py3ViQoMMWUeEI=;
 b=RO5S3l7G2uas2j6c/30tPj03MBUXAned4vV9efHkC+qPc0jccf9QQ4lEUSgTvYX4lN0UmdEtIG+TnXjKpYgG1cMNoVrFfosSvLMFcdLwwnh2l3OJVIvjJgPdQXxkRfm1f/ibRyi3525WdDGQrhE1MPZBLfF+Sf7rybh+c476BSWYsTjh871HfjScSmKcEu/9gawQSSMx8WXwytW2gpDNQiPVOJGK4+Q3MX5Jzl5hP0njilDiy5wz9sCon/rX0YsYTYKvoxvP9twIbFn3HltmIIfgozwymA8BFK12gZjD1LS1iyXfkZYFh9JrFG87ol3GRMILQqbOPPyiabvTbhNiSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by SA5PPFAB8DFE4E8.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8db) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.615.8; Tue, 1 Dec 2026
 17:23:17 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:23:17 +0000
Message-ID: <b239b180-8ecd-41a9-802b-075ec69eae38@nvidia.com>
Date: Tue, 1 Dec 2026 19:23:11 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
To: mdshahid03@gmail.com, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, matanb@mellanox.com,
 ogerlitz@mellanox.com, jackm@dev.mellanox.co.il, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261130031453.15554-1-mdshahid03@gmail.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261130031453.15554-1-mdshahid03@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|SA5PPFAB8DFE4E8:EE_
X-MS-Office365-Filtering-Correlation-Id: e1d1dd04-f885-4375-bc8b-08df4fcfc9ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|11063799006|56012099006|18002099003|6133799003|10067099003|261028144727099003|261009223027099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	ADwMOCiagz7YcP0pWKaID8EC8YlYaDalcEM7R2ZhgLBBFdPCpgSijOQWhftwr6lPrnXb/UAjpYt5erZDRPRmbA3ojwhhAn2Ea/tN2ecIrF70i7wgz2T8tvRIF+kBhp2xiMzxjksZWTaE5IevZV71d2SJiWlbqhNKUYokkVviyF09wpvDhoW2JejJqy/w2qxqvj6GyFjWFUaCIQVNGBo/OMPjYlAU9oZgDDUIGJt6yO5/w+v16UXQNTbK9WIT9ZRccHT47S3eCuXL0Gu9kd0ZETTl91+GEaB5ADQJx5jDsFZ9v+izP6uD5V/OPsrAcmKeUNUNqAZjk8sisI5WWnTRlg/mQvFt3g1InuCvN0bZSABWso2VBlhWY7utOui/eyFkVEdvX846Dm8Fveizbj6i5x7XdvVLeBCVElfcfiLk8ZEaUnC3ICa7zDNDTC2UkuW4EO2NdsY3MjyNgj6nEkGE4JmjL7PoEbnycQT++yJVz44KjCguMc8ygTsIIUP7leMAoQAdfpZvNJPaqnpmUKoAcuYACRUlMchO3+hL0dMJ/EJ/bfFO/OC/geWBgaPa3LiL3IdATB+jkRIhXqGcyFYfwVKyJAJdEDAq/itO0BayzCJ//IVWLRl66D/4OrI2qb7H8hmEMXDwuPfmCxuVu1rI9lPb04g3h5mTbggEb6hqGb8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(11063799006)(56012099006)(18002099003)(6133799003)(10067099003)(261028144727099003)(261009223027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eVJwdjlKRk5GYlZGaTY3R3lRTjk4L1V0bk9YS1ZwM2NIb3BUNkZITFdmcHVh?=
 =?utf-8?B?VHRDSGdFYlV5ekI5V2RIRmJ3OHo2aTJNN3VzZUVRSFdWWXN3TDVRcm41aEFV?=
 =?utf-8?B?Wmd0NFdyRlZBMjUwR2YzRzRuNXBTMTBzbTJKNGEzaEdzU2NnMm9rdEF3MklF?=
 =?utf-8?B?Sy95OGlSZHVPRzJEdWsyNzZaYWk3RUtkSnlaMlZxRWNrQU9ENXZrSEhXS0tG?=
 =?utf-8?B?blp3RVhlQlkyYUFQeGM1K09McGpocFRsN0tkeEFNZDVremlOeTVKcmJmTTJ3?=
 =?utf-8?B?bmhLSncweEgrOFVkVDJheVZoeldsWllYTjlPQjQySXByOVZkdzBKS3Z3clNm?=
 =?utf-8?B?d3FpMEtmSE4yQkV3YmRSeTRwSzdDNXBJQjMydEx3cXU2YnhSUEl3TmNaTGQz?=
 =?utf-8?B?Z21weWdnT2pxT204SlIyaG9LWWdEUmRSS1kyMDlzSU41NURlbE92M0hXTEdw?=
 =?utf-8?B?dVpxbVM2TTAyQTFTZXBGWE4zZTgzNENVMkxqRWlkNnYxY2pvMnk4bi9aSlY4?=
 =?utf-8?B?MndlRzdqY1N6V01HOFNQYlRZVjBXUDRIYzNRSmNlMWMreDI0SUsybUpXbFBU?=
 =?utf-8?B?Q2E5SGdkYklSczhJdU9wbWx0YUdzNk1jV0cweGZaeklwelNMMlNaZmpadnN1?=
 =?utf-8?B?L3p4UlhOVjVVb0Nla2o0V3F5Y0RGMS91YjlPZWVkQnBEUnE1Sk8vbjVQY2V4?=
 =?utf-8?B?dXR6SHR3S3VBYkkraHZGVy8yUWoxU2pCc0M3eWNYSWl0WERqN3lOaDE0cmpS?=
 =?utf-8?B?SlRoTW9ROCs3bmtUcGo3Y2dmdXg0bFJZR2MvQjV2RDBWVGtrdnBscTA3c0NL?=
 =?utf-8?B?STJDN3FTSWFaR01mZGpRZ1Z2cjBteXdVeFFxaW5vMGprRzRWWm9hV0hEQWpx?=
 =?utf-8?B?cjA0V2dVSE5IOTUrd0dCaUVUUVIxbEZJWGkwNWdMdXd5NFJvL1R6Y3pPVklM?=
 =?utf-8?B?UnY0ZGR4ZGJ1emEra2Q5YXZPZWo3ZUdYZTFMM3RaaXlZVTZXaVFNcGVVcys2?=
 =?utf-8?B?QzJKMGlpdU5EcEpEb1QxNGN3M0o5aURPeENkTUJXRkFIWkhFTjhFdG9VU3g1?=
 =?utf-8?B?Y3lyQXJzQ3JxUGtGRDF0aWw5bCs5TXBGRlF0YWtMVjVXc29Gd0ExdmZJdVRw?=
 =?utf-8?B?Zm1BUXY2czdTZ0NZOGhhMUd4RjJmWTZlY2Mwb2hwZkdHUFdVRFZzMzZWL3Ix?=
 =?utf-8?B?dGpFL0R0emFYK1RMLzhkb2VKN21sQnUxWWJvUVI4TG5CaXlaR2IxTmw3WklB?=
 =?utf-8?B?ak5SUWdENHJtVWRFTDlkK3JvMXVwMUFJQVA3NkhlaDQ3eFlVcXhKNE5FMlFR?=
 =?utf-8?B?eEZOUDgwa3RPR3pNSXlVQVdtWjBWdlgzaEp2dGozMnZFY1BZbWRBeXZHMXdH?=
 =?utf-8?B?UnRwZ0hROTFVTGQxRGkwc285N0dwNUh5Mmo4cVRaMjIvaCtSN05FVTVtZzI5?=
 =?utf-8?B?dVZKVlF0Z1pJa0psVW9tdG1LUWR1ZGx5NW52dWh0SW1zeVNkYUN1RVZuVTd6?=
 =?utf-8?B?d04weDlYZkRtQmdnYllhbngvckJKTHduQWpnWnZ2UnVyUzlhZHIwQVM0bzJy?=
 =?utf-8?B?OFNpZDkvSERORGw5QjdNNWl6QXhxT1ppcFhXS1A0b1NadjU2ZDBvRnZSaEZB?=
 =?utf-8?B?U0VEbEIrdURZNFdack0rY2swUlBCRHR0K0JBaUFYR0JVQTM2RWpBN3NsRGNq?=
 =?utf-8?B?bDhoRUJNUElyenQ1NFN0NFFxQldHOHhKUHZZT0Q3YWZHWXJtNUFiZXZxTTFO?=
 =?utf-8?B?S0RHVmkzOGtwV21mMFVaemhmQ0Z5RzhaOEhpVXFkUEhoeFhQRjZnem1rcHFk?=
 =?utf-8?B?S1A2bWVSd3pkeUNycEFTdEcvUlIxSDVkTmNIWlJoNFNqeUxrby9tcXd4Y2VV?=
 =?utf-8?B?anVPNko1M1ZjaXJzRjBNMjdrQkl3MVJZNnpRbnFRRWxodndxZU9wRHB5M2Rt?=
 =?utf-8?B?SG5nODJCZTN2QjczYmgyb2oydVJJN3NCcGlMcEJnaVc5eW1USEx1S0VMakFB?=
 =?utf-8?B?Sm93NEs3SUx3Y3BIWjl4VlhqRWZrRDAxUlBhN09VOEYrMzZWdDVCcDF6aFp6?=
 =?utf-8?B?OVdNMjB6TkxBME1qT0NvZ2c3Y1VLRG1mSEdQUTZ4b2l1NVRDdzIxNzMrK0ZZ?=
 =?utf-8?B?M0hqQlF5OGhQdEhXaE1qaHYxd2UyY29uRUc0Z0lWNVpWVFg2YVVsQ3FlbVVI?=
 =?utf-8?B?OE9Kai8rKzZiTmZnTVFzQkQ4NlpJVkhrR3Z1L3FyeXVHTXYvQnI5dTJtdS85?=
 =?utf-8?B?ekdHWkZQS0FmaWVjZmlONktLSkt3bTJPOHA1bDJlS0lDQ0NxMlpuZWpTQmE0?=
 =?utf-8?B?UWovMXkwVkFDY05MWGVaNUQwT0tiR1dBalZjcUhCRWRoV0xkT3dsdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e1d1dd04-f885-4375-bc8b-08df4fcfc9ad
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:23:17.2188
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XvfnTmTX5nYW3tiK1IKg55ZZ2QsZqZa8alRgF3uZruUISJnu6CMNJzAkVvLi3ZAKELrbE3Pb/B+HzrYUkmm/9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFAB8DFE4E8



On 30/11/2026 5:14, mdshahid03@gmail.com wrote:
> From: Mohammad Shahid <mdshahid03@gmail.com>
> 
> Set err to -EINVAL when SRIOV_VALID_STATE() fails in the
> non-SYS_EQS path of mlx4_load_one()
> 
> Otherwise, mlx4_load_one() may return success even though
> SR-IOV initialization failed.
> 
> Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of EQs and MSI-X vectors for PF/VFs")
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> ---
>   drivers/net/ethernet/mellanox/mlx4/main.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx4/main.c b/drivers/net/ethernet/mellanox/mlx4/main.c
> index 036135df23bf..c3661a346c19 100644
> --- a/drivers/net/ethernet/mellanox/mlx4/main.c
> +++ b/drivers/net/ethernet/mellanox/mlx4/main.c
> @@ -3519,6 +3519,7 @@ static int mlx4_load_one(struct pci_dev *pdev, int pci_dev_data,
>   				dev->flags = dev_flags;
>   				if (!SRIOV_VALID_STATE(dev->flags)) {
>   					mlx4_err(dev, "Invalid SRIOV state\n");
> +					err = -EINVAL;
>   					goto err_sriov;
>   				}
>   				err = mlx4_reset(dev);

Thanks for the patch.

Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
