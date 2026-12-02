Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239904;
	b=dXqCN0NuIhwEUFcARfKvMMyB9IPtvAwrdqbbYrYxYdIGNl9gvWH6SGhDEakPrzHTb5zm
	 V+NiEC7bKhJTde0sHOVVBzgPQpAYbCkQlFSF4MQ/NNdJQ6OQVa0WQc/ELQR+HQE46GaJ9
	 Q39pmtzsHk2B6GrizNiIq8Cio0q1tajcME8sWJFo88UcxXcrPfOo8h/wVGPLCmy0waAib
	 bEGTC1aAEK+NR/7DnmlKfTyKDQJxNY9GmpR5ZYKBHyCnU9sAWv+DNBBV4Fp1KYwd9I7Oq
	 rfqff2Q1xnYWo/JmPv0U9GLwHJO2g2FVzG38WDTQQCZlp5XlYLF0hus81sOHNpSB8kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239904;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=pkPqM9zJVN0SZbu8IrnwTleBr5wDpdCmVAJe8PVH3DQ=;
	b=HJXPWfvy79Wkd8B3N4A1Rfuoaa/fpQhpgjw9gYrLly2Oyoyv+rb7NqHLFkwbm/LQaahG
	 DHl6k6O23FES9RdbBpkTYzINkFWC2eZ3pol31ES4tURUkSzxI+bQeh2E7jT0ViVS6E89V
	 pzHu5LfvFpOAg3evqJDc51NVL7sPrXPvTbhYzmdEACkHqaVUGcMfcoMTfkyMND4gyk8gx
	 uZF70/JXuuEMVgqQaMEVhuC7fIMxGIkoBa0i07df2NzEJZ3D4UVcRvEhuZhCgC0Xu9LbS
	 kPdNdFmDma7kIIQgJ7HA1EIVjLluPg3jyszn+BuGi8C7b3Pl1I0VJT56EVwDtycETLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ko0oKlh9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.42
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012042.outbound.protection.outlook.com [40.93.195.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A0A606A322;
	Wed,  2 Dec 2026 19:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ko0oKlh9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJTc1V+fd3vZIhz7RPXR7jk7707JilgrRkE5J2d8ez1ymQydoDXyv1m99QPx+zSu1SXgzVGpbkH2HQVWPdQDujSDGMvASGZ/vrGwmMxaoeOKLJulFF0M4Q9aPRkvurpXnEj1Q+3LrOulJZAT+S3ezyexMfVSjoUdOJgpaqKeP+35Ob+Q5/FYCfkzF2NtZ/Kn7M48lrHQrK6hTp506ofZSa+ohhRgxScb+PnmeXISzbzpZxNKyUrSyTnYdXNg1TnVVkC8yalaiaoaFqXkOSMZfNlXAqg4OFn0ekqN+TQ0U97XXY1p/yZFEfzhTgAFwtoj6QZ0IZk4Cge7yekivlV+aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pkPqM9zJVN0SZbu8IrnwTleBr5wDpdCmVAJe8PVH3DQ=;
 b=DWyqYfXqeXiZ+gq9YreFKv7oy03bRMzSn+9Axs5iQbtvqWdf/TZRm1low+hIfAAD24WABC/0Pyx1aS9KhNg10Qj0GrIbD42sNcKmfFBN2Ad5bDZZw0PC0n8ljvw9XZ21Hp5FZ1yt3eI0wBFJ4WNtSiDhhnOaX3yMR/Wc/sJR2PsaJyKpOx5jHUhix2hnIyonid/QhFTtUQGjg28QQyyGumKQUDKdfjcHOzGDt04Hvtg03y0xJjCnbsSBotkkZl7/5ukp33Ax4M6DAdV9ZoYB7BKLl0kUJZIGwVX1UGQYWrU76crg9LezmgnhipNTEv5E6+Jo9qrg2k9vApWzDt4Arg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pkPqM9zJVN0SZbu8IrnwTleBr5wDpdCmVAJe8PVH3DQ=;
 b=ko0oKlh9l6vDWRIzcKVwnedWW5ORRK6lvvuskUFdvNta+2L2S2a/skumkA0Uu+3fC6B4291qG2oKvCdtEruwdRQQEJqb6VXMmxAmvZ6qJdlJMLjlWqY/I89LvUwFs0J93y89vSYEZmvxFLSYHEwohraivpYduP4aC7Xj6+tlXADyPGz9UkqyNop6aMmeZsklM58iCy9COvlUsE9DU0x19+B5KLE6llIfBEvkvkvwAcrgt/ytWsC/t482Inz18m1m58jrRTRQZyFuGkLD27OJVfWLBI6OYBoTv6LAL79pzw9tISzYBTJSQUWyxonMIBOncBSJW0EXx5UzIWJ7XZIBww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by CH3PR12MB8753.namprd12.prod.outlook.com
 (2603:10b6:610:178::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 19:31:33 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:31:33 +0000
Message-ID: <a5a8052d-e775-4051-bcd0-d143d1970489@nvidia.com>
Date: Wed, 2 Dec 2026 20:31:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
From: Dragos Tatulea <dtatulea@nvidia.com>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 linux-rdma@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <a31e1e60-7e31-4a14-a087-428d1e3627f2@nvidia.com>
 <674eb8ef-c93f-4926-a760-62df154ed3eb@mandelbit.com>
 <20261125215233.3422038-1-dtatulea@nvidia.com>
 <b201287c-002e-421b-880e-be1da8419e37@mandelbit.com>
 <20261201112031.2657332-1-dtatulea@nvidia.com>
 <20261201141133.1747734-1-antonio@mandelbit.com>
 <42308b93-e0f3-4770-89e8-799e6d8f7901@nvidia.com>
Content-Language: en-US
In-Reply-To: <42308b93-e0f3-4770-89e8-799e6d8f7901@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0344.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::7) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|CH3PR12MB8753:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ccc029f-fc26-4aa0-9690-08df50aadf5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|376014|366016|4143699003|22082099003|18002099003|56012099006|261022075727099003|10067099003|11063799006|261026121527099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	3eh3ow+BHkYE6/VTewQvmk5qsqogvlhMCiWEPoZmWLhhtVNawZcGTasYcNGHQq4Ts2uENUQ6gslpKVFTF5YZ+zlf80q2IgI3dCkcHWDuK99MrDctu4HyLcz05+LFdkGEmICUBrywJVSli8ZcLu+NRl34pC5Uf/JAJgMpp+Qm5McxOwDKHzWmCfsg9qa+PIsThwG06xhnpnFWEDA+n7DalQWSRIQy9eZY1HaFLZb9+ir/vf1jbFVEzvqAZ8cqhJip1ARFz09YMGAT3CUvk3g+TsMpN60djk4keSJ4/GyikLmDySNzb6IQKwen8+tn+26F0AwOaBRZWdQFx2PyaBW24nb9DAKXi799gLNLS+9d3X/q6BPYr7JuVtPhAgOTUHc02jfT5AwX6ZBLJfpf01QE5YFfywcFtuZIEBMPq6GTvntPi0iW1ThwnUuda2KN2kpssJnX8mcJ9pG1hvwyQ96gYrUFy6/BJu6evSuX2CEOD9H0jMpp/DZi03SomYs1TjGNFikr0LIKCDIUiHf4/yFMQoSsSIWkqzz2mYCWTtae/EzhogWwHeaNY5ZOMh/qsZmw4ghkqMN7TlciyVbyCjT48xG0nZufouvdvRoRP7JSBmX4gwMdvFuwDvyfkTDBWUDABDMDo+0MFHyDmmWyuaeHLVnCmLMauJCCj3Abhr3pjBc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(376014)(366016)(4143699003)(22082099003)(18002099003)(56012099006)(261022075727099003)(10067099003)(11063799006)(261026121527099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aERBYmhRQnJwYkFIa3RpQkFpaEdPSDBPYm9oNkFCbnc4bDJXMHgrRWRGMkRT?=
 =?utf-8?B?THBvc09JY21tcHI0bDJiV0E0WUw5dHNBUkxDZ2ovTDNUUE9xODlCTy90K2N2?=
 =?utf-8?B?akhmVU9XRW44SDludWVaWndnNEM0bmltRHF0SEkxb095cHNtRmtNc3FlYVEw?=
 =?utf-8?B?MWxsaXM3c1R0ZUJYdzFYWGpPKzZvekUyNFl1SVNBTEs0Z1IwcmVJWFE0NzJm?=
 =?utf-8?B?Nks4aFZnZXN0OTNJdnI5Q0hDZk5Yb0w5UTRhb1B3MVBTYmlqWHRTZlRqWTQ5?=
 =?utf-8?B?UFZJVEY0ekZ3Z0VTSDRLYzlJVllyWE9qQlNobnZhcHpheGw3NmxEWnZZWk5J?=
 =?utf-8?B?d1pFN3VBbCt6WDJhcjgxMFBCVGxMRUQvLzF3VHNZQmtFcjZ0aEoxTzllRGc2?=
 =?utf-8?B?MEErSUFMN2FYdnlzUFN3MitwZnE0R3NRclllWFo3MWdpT2JjeEZHelpla2R3?=
 =?utf-8?B?VVpDV0dobE8xQ2M3RXhVeDhhNC9TeU9wUERFMmZ1dGlTcDZYMnRoY3RuRXJN?=
 =?utf-8?B?NFpmeTNQd3VqQUdISGFLcmVtWnNjRStXcHFuYVJmNHdjRGFVVlJ5NkhCQ0N1?=
 =?utf-8?B?RWY5Q1NFMHRPSDI2K3NucmVva1lPWGxPY001QVVyL3UrdWdqb2pEWW01bzdQ?=
 =?utf-8?B?aXRkRGE2UWpkVERsNmxLNmoxWHV3alYvZHByU1daKytUTGtzVXV0UFI5UXpr?=
 =?utf-8?B?ejhNNWptL3VuV2hPM2VIdFpRN2pmOGFXTE42UFNoZDM4US9QWm1WYzhRNjRz?=
 =?utf-8?B?VGZVVlhtbTJKZjRMV2FRTHQ0NzR6YXZJcWhscE5kY01vaGlzYzkyOHk4TnpI?=
 =?utf-8?B?am1lM3htb3FjVFBnS2FNd2dqcnVoZUpIQk5hOVlNb1JXL2FNV2xCa0Zkb2Y5?=
 =?utf-8?B?eXBFTTRwV3lNT0RYaXB5cXMxQkl2UGNoeE9zVW1ienZsbzU3Q2lLRmluVW1N?=
 =?utf-8?B?OElKVEdQU205Q3dyZ2VoMEpyRVlYVVV2NWRWL2N6TlFRWXJUVFdFQnFBb0Rh?=
 =?utf-8?B?SjVYWSt0RjJSeFRrOVZEVG1ISzRMZCs1MUcrc2RuR0VtL3A5bFV6THFJTzY4?=
 =?utf-8?B?WDZLVmwrWVZlNXRBZ2hLWWMyaHFVOWRVSWdhVDFrZlVzbzhDa2czeFRDNGtz?=
 =?utf-8?B?TTVkK0ZralFFbDRQa2RCb1o0NWI3cHZFUlprL2QrUVh5YmN6K0dMUG0vVnRh?=
 =?utf-8?B?QTdUQUVwMXp5T215YWJRRXpzdmhiYTlHNkVXUm02Vi9VeHU1aUNMTkV6TDdM?=
 =?utf-8?B?Y1JZVWozMFZWOUl4TytUNkhLQnJBY0ZURU8yL1VZLzVTd2dteldxblh6dzF6?=
 =?utf-8?B?cFA5RG1JT2NtRFRNb2N0dmRFVDVkMTBNTWFUTzhGRjZrVU9vTUtjemtUT3FX?=
 =?utf-8?B?V2NOcXErdDREWGYrcmtLYTAvMGxIQTVpSWMvTE5WTlVtMW5HN0sxMGVHbmpm?=
 =?utf-8?B?RVQ2VzVTenRnWmxxOHVVQ1B5MHV1azkxTitsRDdFbzFZVTNQWnNWMU95SSt0?=
 =?utf-8?B?VSsrbGhPRWJScEh1d05teEMrY2ZCSjE0dGhCamV2ZkVvR0E2bGNSbzJ4UFhX?=
 =?utf-8?B?bUF5YllSbjdxbVZXS012MEdtejR0eGhNM1U3akpzOVRuK3NkREtDVVZFaUxo?=
 =?utf-8?B?UnJxQzB3eDhCTmZuajkxS3dxUzROK1hKTDd2S010MFpqTEw2ZFBQYUg0SkJ0?=
 =?utf-8?B?U0plOFRjeEtpNmtkZDJsYzhKYzNFWjNFRVV5U1FDSWcrZGRaYUxBa1lWeXB5?=
 =?utf-8?B?K3RyTmFQZ2pUK3o0dDNIYzM2TGdYNkZsM2VDVWlRV0RpSC9wT3BUbTBhQzc0?=
 =?utf-8?B?Y04ybVBZOEJPNGtvY3p1eDJzOTlkMFhWaWtUOVdCL3NWY3VvRXhqTGMvN0xO?=
 =?utf-8?B?YmRVMUlFcTcrL3VnTUxQMmlJQit1N2FRNjg5NTl6WFRpK2h1UzB1NzJlSWls?=
 =?utf-8?B?Q2oyZVRySWdIRThLVDc3VkxtT2h1R3ZIY2dmR21Xa0xMM0xUL05BNys5RjRj?=
 =?utf-8?B?WFVMS2dGL2RBdm9Xbno0YUhONFpoNEx2eUxZbnA4eGJEcHpCc2xrRVk4Nk05?=
 =?utf-8?B?TWE0aEREUTRRV3FETkJ0NUx3alhSTWRJL0tyTHhIeU85dUpBTHV0emMxM1lB?=
 =?utf-8?B?ZnQrQ1Y1ajNmSXBpcVRtNnppSEpteFZyUEdYczcvck1NNXFrbE91UWp5RFpD?=
 =?utf-8?B?VExERU1JOHlqZ1NJOFg4SzF0Mm9BN3J5clRRSWgxLzNIMHFEMFVHcGdEVEZh?=
 =?utf-8?B?UnN1ZFRFelpyMnU1M3UrMlZZVmsySW5GMUl2MzZWemNZZkdCSXUydTh4WndO?=
 =?utf-8?B?cktqV01YbTVTTW41S0c2Zml1Q25pbGJKeW1TQ09pMXVVMFlZY2Zzdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ccc029f-fc26-4aa0-9690-08df50aadf5b
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:31:33.4101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SHeRk0r0YrfVOc9czBT9P3OovvGKAyY6fgduyCYtZ8cf+vLCaBdJH25WxV+TZOZ+TOmhbTFnw2a8Jr7t+3aqeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8753

On 02.12.26 15:48, Dragos Tatulea wrote:
> Hi Antonio,
> 
> On 01.12.26 15:11, Antonio Quartulli wrote:
>> Hi Dragos,
>>
>> On 01/12/2026 12:20, Dragos Tatulea wrote:
>>> I was trying to reproduce this and am not able to see such a large diff.
>>> Any steps on how to reproduce this?
>>>
>>> I ran 3 ovpn tunnels over a single queue, one TCP stream per queue and
>>> was a very small diff.
>>
>> Thanks a lot for trying ovpn out :-)
>> I re-measured today and found why: my numbers were taken with the ovpn
>> code we are working on, not with the ovpn in net-next, and the two
>> behave very differently herei (we are testing GRO/GSO and other
>> techniques to squeeze every single Bps out of it!).
>>
>> Same setup as before (Ryzen 9 9950X, ConnectX-5, MTU 1500, stock ring
>> and coalescing, one RX queue with its IRQ on a dedicated CPU, AES-GCM,
>> mean of 3 rounds), Gb/s:
>>
>>                                    off     v2   v2 w/o shinfo
>>   net-next ovpn, 1 tunnel         17.8   17.9      17.9
>>   net-next ovpn, 3 tunnels        18.0   20.5      19.7
>>   ovpn perf branch, 1 tunnel      33.0   44.9      37.5
>>   ovpn perf branch, 3 tunnels     30.8   41.3      38.1
>>
>> ("3 tunnels" is your layout: 3 tunnels over a single queue, one TCP
>> stream each.)
>>
>> With the net-next ovpn the sender is the bottleneck: without GSO, every
>> packet is encrypted in the sending application's context, which caps a
>> tunnel at about 18 Gb/s. The receiver gets cheaper with v2, but that
>> doesn't show as throughput. That's the small difference you saw.
>>
>> Our perf branch adds UDP GSO/GRO batching to ovpn (Ralf Lici's series on
>> openvpn-devel) and other RX/TX work, which makes the receiving CPU the
>> bottleneck. There v2 gives +34-36%, also with your layout. The
>> skb_shared_info line is worth +20% of that with one tunnel and +8% with
>> three; my earlier "+4-5% without it" came from an older version of our
>> GRO code and is outdated.
>>
>> If you want to try it: the branch is antonio/ovpn-perf-next at
>> https://github.com/mandelbitdev/ovpn-net-next (4a8182fa1798). It needs
>> its own kernel (it changes UDP GRO too); the tunnels can be set up with
>> the ovpn-cli of its selftests.
>>
>> The quickest way to see the throughput effect without ovpn is plain TCP
>> with several flows on one RX queue, the application on another CPU:
>>
>>   receiver:  ethtool -L <if> combined 1
>>              echo <cpuA> > /proc/irq/<mlx5_comp0 IRQ>/smp_affinity_list
>>              taskset -c <cpuB> iperf3 -s
>>   sender:    iperf3 -c <receiver> -P 4 -t 20
>>
> Is cpuB on same L3 cache domain with cpuB?
> 
Answering my own question: it's a different one. Now I see the case
where the shinfo prefetch works with your WIP kernel:

┌─────────────────────────────────────┬───────┬───────┬───────┬────────────┬───────────┐
│            iperf3 servers           │ base  │  v2   │  noS  │ v2 vs base │ noS vs v2 │
├─────────────────────────────────────┼───────┼───────┼───────┼────────────┼───────────┤
│ cpuB same L3 as cpuA                │ 25.62 │ 30.88 │ 31.07 │ +20.5%     │ +0.6%     │
├─────────────────────────────────────┼───────┼───────┼───────┼────────────┼───────────┤
│ cpuB other L3 than cpuA (same NUMA) │ 19.48 │ 24.04 │ 19.78 │ +23.4%     │ -17.7% *  │
└─────────────────────────────────────┴───────┴───────┴───────┴────────────┴───────────┘

The noS (no shinfo prefetch) vs v2 (your patch) shows that a lot of perf
is lost in that specific case without the prefetch.

From my end, finally:
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks for this great patch!

Thanks,
Dragos
