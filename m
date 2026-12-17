Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507044;
	b=s9hOXPFkZVYtOe7Q11Rrrg/AUOWZELmUIUYVKx9ZV/2ao2vhC5PUDI6GJbwQ31TUsg7i
	 0R0r14AMumbAi1bqUAVCUHh9w2SeVrg1s1ogQAfu7wEpT9EEksFEvBeb+IEAeCk+iG4tW
	 zqRt562ABZcGaR/NNV4au4GjoNb3b90hCZTVPRY4TEIPAazjMYyfjfbFqRnZygzcT57Ht
	 GlA8E74jODc6b9bpGcDlsQo3Uf0awJdrIHIS91nWle6E8QPIrqzC7FJZF3wFZ2l9yDx5m
	 91ehPsxH5bH+bLefVHCUCHhWQDyDldhHUE4TigkYN+XPxhkb9hl3H40DUOrOMebpZkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507044;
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
	bh=WpIzYXVCkhXJdv3oYbpVtwVAFZIcuIG13lAWP+iIzsk=;
	b=mK77XWsHNZb6GBGzhSHgy3t2bGUr8sy6E8TmV+kihTLUveF78LiCm5rtPUjBfnxX3n/C
	 T6AUbBdqXTAqXsx2Cevfou/Ow1K9DviQ0v9V5DaiGJ7x/5Tqplzr4PdBIS6kuVYsXI9Pb
	 iNivwpZdeUfbIXieUdZjU25Yo8pz7GwhJvPWsBnosKKDrKo2GlNk96PwGP1us50tC/XoX
	 jW+zv8rCpYI37Ye3WksqsB8ZcFLym58je1h0uX9/ZHAeuVF7lpPpIc4WBakINQRK7D6/M
	 PluwJEyFIGHpa++l7yVZSWlCbXGT0DN1cCEtp84YZpO6Kds2XJX+3ESR1HsQZHMgEYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QuUZRxUq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.22
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011022.outbound.protection.outlook.com [40.93.194.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A79606A329;
	Thu, 17 Dec 2026 11:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A79606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QuUZRxUq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FcsuKoyw8bwvLF9fA+v1yhSXAjp97FZk81TB2jgJmKH5eXE7Goh4B+fvRXsLFII9oCYR/uXaIIatX4RI+EyOyyg7N2atK9EqRD19SijUQrIlLODhqY/kSvtuZlVCoX+ShJhFAOMUnNIWTMp7uCHREHy5sg7nU9/crWX2FDxboUPMtHukSZ+kA6l6xsJ6v5OqI1f/9QAYQ8OG3GRpHYgdnpEN7UxIz0ZizG/kLrjnBd/ApQQlz29KNxt2vaSZBx99FmqD1nv/I5dJL9GXnBHsruMjB40xiDMVpTBByQkJjQ7DQd9GPcpfRXHOltK3dvepu+d8LuyuD9wW6zZX4Kys/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WpIzYXVCkhXJdv3oYbpVtwVAFZIcuIG13lAWP+iIzsk=;
 b=FZYpGLu4pBB/3Q5E0JcIOs9pTUInae+aIoGGT6qe/vrjIcnKDUm+JrfNljRCS2HnaI/41bWF63iHkFTSOVKdM6j/bKd3DC40gRpkWy0weZqOWNCsYX6hE4qi9fReizFuf2hi7fN/+eJuAcIdP2FSHnRAOhz4p6SpaIYaOafITZZebot8rxMKIWVyJVYCLqSt19KgVM6mUf8WuyiNtWLH7IQkrbCmqVX1tYuJkFQYfRtaMt7TAEj580tAWcZ7lzU4ofU9y1onw91qQMqJvC7jizaeHH/zi1NE2rUeGLBKSCJBkY2KO3LBxChmGPU7fvwFfTONLQAFCg4F9Fn5+hv+1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WpIzYXVCkhXJdv3oYbpVtwVAFZIcuIG13lAWP+iIzsk=;
 b=QuUZRxUqyMlhYFNrFlAv4I73apwSq1jH7N/VCiJtVNRmyiEli+JDH+/FHzO1wr/aozGKnf8RLQYuUThEmHBptYLCPhRrypyRMTJ6Pf3V7BX8q4QexrxQrvRewdQQ2osjLSA1perpJnmFv+c2ZsLWxUpB0NLiNRiBxqwFWlIp4TVLGUHpeMTaZCbM/vuizg12vNtinY83H4Y/88+YmzJhNxNVkduR7vz52rOEO7vt6H7aBd2JfGqaP0u/s4Uvvpc3z2jIknNtawAXXUq09pBVfcRpZPwXNlTwpwMbiIpnV/HgarghJrTj5dQbheMdGdkeGPf9Ua8KJmwALyPZXzmPTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by SJ1PR12MB6099.namprd12.prod.outlook.com
 (2603:10b6:a03:45e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 11:30:39 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 11:30:39 +0000
Message-ID: <ed9abd4b-d17c-43a3-8d1c-171d4fed4afb@nvidia.com>
Date: Thu, 17 Dec 2026 12:30:34 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net RESEND 2/3] net/mlx5e: IPoIB, compare real rx queues
 when creating a PKEY child
From: Dragos Tatulea <dtatulea@nvidia.com>
To: netdev-bot+sashiko@kernel.org, eaujames@ddn.com
Cc: tariqt@nvidia.com, saeedm@nvidia.com, leon@kernel.org, mbloch@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, feliu@nvidia.com,
 davem@davemloft.net, guillaume.courrier@cea.fr,
 jean-francois.lassignardie@bull.com, kuba@kernel.org
References: <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
 <179743595677.3136.5567375763989414108@kernel.org>
 <b9fdc5b4-1c7a-4ef4-9cfa-e14a12fcd05d@nvidia.com>
Content-Language: en-US
In-Reply-To: <b9fdc5b4-1c7a-4ef4-9cfa-e14a12fcd05d@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM6P191CA0079.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:209:8a::42) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|SJ1PR12MB6099:EE_
X-MS-Office365-Filtering-Correlation-Id: fafe7046-d60c-4081-1a02-08df5c312d4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|261009223027099003|10067099003|261026140227099003|261028144727099003|261021121427099003|261021135927099003|261102123227099003|261026121527099003|261022105027099003|261022075727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	gj/HwayxemWrvwwumqh/GGkU8hXeaUCcr7RS3HUFG9aiYjymGDpZ4Adjv6YAfSTpeHdPhZCSLJ26EPE1mqFdvJZBL80YTl1HtHju64sv5IkWXqyMR99tHXHG89eh3venbRLJZorqOjBZHdxYaWvZjSwRiNF6uvEd3JjqHsYmCSQxAElT3fdniVE8M2BYIGEkArw/KFAYvvODzjp0HOqwFw/BPLeaVUHvXw4wxJw51ifG+/JQ8s4NylWECq05SCsWcwmjiMcmbHncEP2UJP0k0OBEsUOqGoFRb5rDrChxrrNMMtXzqQ9UpgwVp0hSAw0jfTod7iaK3k2Zehh+L5TM2/HwlgfC8amagTLO/d94citHc3WZ3+ozMmCSA/2g7gFBpNreA5egNznB5t6PAVBwbrvCaPBEzVRnIfnk2bTc8sm4ky4hFMjT1oltBGKvy1S3GXdsm+DP0p+yjxg8T95uXoXA4eREFBHCoHqLi5VzRv3TqSbEk7Fg/NnoRRo9jl7lO361SGMazv08qeYRVOOPCSfeRAyjuoVa525lORw+QWxesJnrEEn3F0uUKpS+upRNRa72XFv5i8ytliQWdoaMtcg38tsrDqYVHK0mlMCj/cqJp5RcLhVdInVlE2/g7P0VLs0f+z46aIZlltJiOsZq3hXhrhtvsb788XqdjMcYkZI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(261009223027099003)(10067099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026121527099003)(261022105027099003)(261022075727099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dDd4WHMrRjJjZmlqQW1FcjI0aENDbys4cDcyWjNtN0RVbXdiV00yeTNJdlBp?=
 =?utf-8?B?VmlaQ0h6NGYzb1N1T0RoNjZ5UGNhSHA5WlN1RTZIK0Q5Q0c5R2U5TGtKS0E1?=
 =?utf-8?B?VzdLT24rOVZIc0N5SXBHUGQ3YjAreG5xQThaeEltd1loVTlJR3dhdW45QkVq?=
 =?utf-8?B?ejVXVzBLL2xKcFE2U3RYR01Yc0hRK2s2RTBtOGkrRmd2VXdCcm12dWZjUkRE?=
 =?utf-8?B?NHZJR28vdFRORVRiQUZrMnJGWmhHWVZtWHBkVjdVTzJLRTNjU0krZy9Fdk9Q?=
 =?utf-8?B?bkxFZWR4bFpjc2RFcXl0UEo3cldoa1A5OXMyM2plc3Z1N1YzL3ZaVlQ0TGpy?=
 =?utf-8?B?VjNwVVgvaWFKSm45ZW1hTEdpc1NoWS9uMmI5N2ZXMlh6OVNIMFpUWFlSamx1?=
 =?utf-8?B?c0tFVW1CZDB2SVBpdGQ3WmNHc3ROT3NRZXlxNzdHZHBjLzl3cHowWkVhSDl0?=
 =?utf-8?B?bCtSS013cjdseDJ3Y0RDSDVSb0hlR0JVcENMVEpxM1k0WUE3NDkyMHlDMmRn?=
 =?utf-8?B?L0RabVo1M1hiQ3ppaFlqYmFTVTlGanBLazREU0NDeE13OXByTzg3N3RMU0Za?=
 =?utf-8?B?MlpUSmZGYXExWTV0SHBnakVvNFVCT2xGY2Jac2lwdGlrU3VpU3JWTVdVWU1K?=
 =?utf-8?B?MEVDR2ZRdm9RN0ZJN0VCOGVZTC9YTnp5RzNRUTFFbnowd2hBdDg2TnFXN3U2?=
 =?utf-8?B?cHpwLzFIZG04MGQ3T3N1VDRzVnlaeTVqOUVCa1NDV05wMmd5VDNsRkxBSUNa?=
 =?utf-8?B?UUQ2STJQOWhkb0xuSVlQOGdPZlFjM1VCd2xXdkNSVkRpUjVQZzZWcGNEZW5h?=
 =?utf-8?B?WXRteThVV04wbGt5UU5JSnZhdTQyb2d4SEUyRTlSWWFJMGdOSnNWZXRkalUv?=
 =?utf-8?B?T3dLQ1RaazZOTU95eXlzb3psMnNvd29veDc1VkFtNU1TSkFWTXpqTGFVbURr?=
 =?utf-8?B?OFlDdmh5c3UyaktnK2g3ZDV3YWdsa05jRmQzTTZsUXcyZUp3V2NxTG1JeGtN?=
 =?utf-8?B?RHRiV2dsd3ZJNG1WTHFzbGlSWVNUajZnU0ZqYThWZUhhRjhGem9RUFFPUUxG?=
 =?utf-8?B?OEdiMUFNNDFUU3VxM1c3Sm1naHVqaUE5TGRjQ2NRWWZidzBBQnFpL1Y0cEQx?=
 =?utf-8?B?LzlqdU9vL3BxNDJQL1FRcHQ0WE5IRmFWOVNmMlJSblJqOUxCMlNwaWt2SjBP?=
 =?utf-8?B?VEJWNkRNMHl0V2hiblZyK3FncVdhdHc1RWg2eGtvWGs0a0d4Q3RwaTVRSUFp?=
 =?utf-8?B?YVMrbEF6OXRzQ1FCb3QvNkRjQmdCTnRtRXlmbEdqeHU1M0dELys1azJnR2Ji?=
 =?utf-8?B?RlF4YlRsV1o4bGJEc1pHckg4N1lscGp3ak5MZ1R4ZWN1MUlFcHBGWFBnWkI4?=
 =?utf-8?B?VlpxS3djQ1hOdHZRcXNJTDh1UDRnZzhpR2c0cDE2WnA1c252WGI0LzdFdWZJ?=
 =?utf-8?B?RUhxMjJ2bEgrVHRicDZtT25EOUlrQnRNRHpVSTRlR3VBZGZOVGVtNlVYVkFT?=
 =?utf-8?B?WjV2VXJMelhMN0pEandYK2pmSlhCeWdLWFNabHFkOUQ0NUtFUTgwNzl2V240?=
 =?utf-8?B?cTc3T292RDhBWk1iZy9CS05NOHZlK2k0a2EzK3NMSkQ0WjJ1QUZWZUtpNTl4?=
 =?utf-8?B?REdBbUthSjdjU3FITXZTTTc0VmRMYm1kNWdjY0RENTJsZVZFelZwaTBuMVF5?=
 =?utf-8?B?OVU4WHdzYWNnSHNXMmpEdmlRUXlxdDcyL0JvekkzYThFeEZ1RlBudk5xSDdj?=
 =?utf-8?B?cFlUaEppMVVRUnVUUkpHUzhqQ0VnK2M4Uk1iYk5CTWdyVy96akM4RyszTnhw?=
 =?utf-8?B?a3lzUDFWTVRzQXRrSnpNdXI4TmIxZG1qT1pWVldIYTJ1NWZLOUUxY0hZTlRr?=
 =?utf-8?B?M0NpZ050b21wTlZvZEV2cmsyY1M5ajE4V3ZtbDdLSFphU1pvUE94WG1QZ3RI?=
 =?utf-8?B?bzNXVmI4RmZNR2tFQjVYM2piUkEzWVVGZGlKRS91M2lKKytOdjRYZFo4Wldi?=
 =?utf-8?B?bmJoem1yU0xlamozQ0NHaVVMN3hqdlFac3BtZXJyK2FHaTdSc3hoZ0pyeVdH?=
 =?utf-8?B?b1hQR045UlBXSW8yQlh4T0F3bkxDanp4Mmd3VVFHb256QnNpcW9hNEo3Ujln?=
 =?utf-8?B?Uk1QdW1ybitYZEZsalp0YkY5Nys4NDF1VjR5bVEwa1pOMGJ6UWxKRkg4djla?=
 =?utf-8?B?dG1tenBVOU9lajhWaHV6QUxVOUgzZXFZMmRlTmhDb04vWFRDc3FURXF5U2VX?=
 =?utf-8?B?M24rU1VZdnIxblNobytyK1VhNHo4RVpYRjVucXBDTkI0eGRDZkxFSTZDbzJk?=
 =?utf-8?B?Tm4wbmVrY1BWQ3hib2Zna0ljZktiMWtxd1BmVDJhcHU2ZmpTMzlZdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fafe7046-d60c-4081-1a02-08df5c312d4a
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:30:39.4799
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3TttDMN9OMrjbMnP7VKm4KlLIhI9pkD6pXnPKQiQ7Z+AGvqhtd140Uyf7vJumKSATH7fOQ8el+Js7CPsGn0tRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6099

On 17.12.26 12:28, Dragos Tatulea wrote:
> On 16.12.26 16:45, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 1 · Medium: 0 · Low: 1
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [High] net/mlx5e: default netlink IPoIB PKEY child creation fails with
>>   -EINVAL
>> - [Low] The code change in mlx5i_pkey_dev_init() (ipoib_vlan.c) is
>>   correct: it now compares dev->real_num_rx_queues with…
>>
>> --
>>
>> net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child
>>
>> This commit changes the check in mlx5i_pkey_dev_init(). The child's
>> real_num_rx_queues is now compared against the parent's real_num_rx_queues,
>> in place of the child's num_rx_queues. The goal is to reject PKEY children
>> that open fewer channels than the parent has rx queues.
>>
>>> mlx5i_pkey_dev_init() checks this against the child's num_rx_queues,
>>> which is only the number of queues allocated for the netdev. The
>>> channels the child opens are capped by max_nch, and mlx5e_calc_max_nch()
>>> also bounds max_nch by the TX queue count, so the child can open fewer
>>> channels than num_rx_queues. The check then passes, and the parent's
>>> rq->ix overflows the child's channel_stats[].
>>
>> [Severity: Low]
>>
>> The code change looks right. Does the commit message describe the trigger
>> and the failure accurately, though?
>>
>> The TX queue bound in mlx5e_calc_max_nch() gives the same result for the
>> parent and the child. Both netdevs get their queue geometry from
>> mlx5_rdma_rn_get_params(). Both profiles use max_tc = MLX5I_MAX_NUM_TC, and
>> neither one sets max_nch_limit. So both end up with the same max_nch:
>>
>> drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_calc_max_nch() {
>>     ...
>> 	tmp = netdev->num_tx_queues;
>> 	if (mlx5_qos_is_supported(mdev))
>> 		tmp -= mlx5e_qos_max_leaf_nodes(mdev);
>> 	if (MLX5_CAP_GEN(mdev, ts_cqe_to_dest_cqn))
>> 		tmp -= profile->max_tc;
>> 	tmp = tmp / profile->max_tc;
>> 	max_nch = min_t(unsigned int, max_nch, tmp);
>>     ...
>> }
>>
>> The mismatch seems to come from the default set in
>> mlx5e_build_nic_params() instead:
>>
>> 	params->num_channels = min_t(unsigned int, MLX5E_MAX_NUM_CHANNELS / 2,
>> 				     priv->max_nch);
>>
>> By default the child opens at most 128 channels. The parent can be raised
>> past that with ethtool -L, through mlx5i_set_channels(), up to max_nch. The
>> mismatch only shows up when max_nch is larger than 128.
>>
>> About "overflows the child's channel_stats[]": mlx5e_priv_init() sizes the
>> pointer array by max_nch. That value is the same for parent and child, so
>> the parent's rq->ix stays within the array:
>>
>> 	priv->channel_stats =
>> 		kcalloc_node(nch, sizeof(*priv->channel_stats), GFP_KERNEL, node);
>>
>> The entries themselves are allocated lazily by mlx5e_channel_stats_alloc(),
>> and only for the channels the child actually opens. Wouldn't the failure
>> then be a NULL pointer dereference in mlx5i_complete_rx_cqe(), rather than
>> an out-of-bounds access?
>>
>> 	stats = &priv->channel_stats[rq->ix]->rq;
>>
>> The message also doesn't mention that the old check could never fire. The
>> child's num_rx_queues is mlx5e_get_max_num_channels(mdev), and that is
>> never below the parent's real_num_rx_queues. The check added by
>> 31c70bfe58ef was effectively dead code.
>>
>> A later patch in this series, "net/mlx5e: IPoIB, open PKEY child with
>> max_nch channels", does describe the case of more than 128 channels. This
>> patch carries its own Fixes: tag, though, and may be backported on its own.
>>
>> Could the message describe the ethtool -L trigger and the NULL dereference,
>> instead of the TX queue limit and an array overflow?
>>
>> [ ... ]
>>
>>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
>>> --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
>>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
>>> @@ -172,10 +172,10 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
>>>  		return -EINVAL;
>>>  	}
>>>  
>>> -	if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
>>> +	if (dev->real_num_rx_queues < parent_dev->real_num_rx_queues) {
>>>  		mlx5_core_warn(priv->mdev,
>>>  			       "failed to create child device with rx queues [%d] less than parent's [%d]\n",
>>> -			       dev->num_rx_queues,
>>> +			       dev->real_num_rx_queues,
>>>  			       parent_dev->real_num_rx_queues);
>>>  		mlx5i_parent_put(dev);
>>>  		return -EINVAL;
>>
>> [Severity: High]
>> Does this break the default netlink path for creating a PKEY child?
>>
>> Take a plain "ip link add link ib0 name ib0.8001 type ipoib pkey
>> 0x8001". rtnl_create_link() sizes the new netdev through
>> ipoib_link_ops. Both get_num_tx_queues and get_num_rx_queues point at
>> ipoib_get_max_num_queues():
>>
>> 	return min_t(unsigned int, num_possible_cpus(), 128);
>>
>> The child therefore gets N rx queues and only N tx queues. The parent
>> is allocated through mlx5_rdma_rn_get_params() and gets
>> nch * MLX5_MAX_NUM_TC tx queues.
>>
>> mlx5e_priv_init() then runs mlx5e_calc_max_nch() for the child. That
>> function takes the tx bound from netdev->num_tx_queues. It subtracts
>> mlx5e_qos_max_leaf_nodes() when mlx5_qos_is_supported() is true, and
>> it subtracts profile->max_tc when ts_cqe_to_dest_cqn is set.
>>
>> Unlike mlx5e_get_max_num_txqs(), it does not check
>> mlx5e_profile_feature_cap() for QOS_HTB or PTP_TX. mlx5i_pkey_nic_profile
>> sets neither feature, so the deductions apply anyway. The parent has
>> enough spare tx queues to absorb them. The child has none.
>>
>> On an HCA with ts_cqe_to_dest_cqn, the child's max_nch drops to N - 1,
>> or lower when QoS is supported and the leaf count is below N.
>> mlx5e_attach_netdev() then sets the child's real_num_rx_queues to
>> N - 1.
>>
>> With all CPUs online and enough MSI-X vectors, the parent's
>> real_num_rx_queues is N. The old check compared the child's
>> num_rx_queues, which is N, so it passed. The new check compares N - 1
>> against N and returns -EINVAL.
>>
>> The default ip link add then fails on such hardware. So does an
>> explicit request with equal numrxqueues and numtxqueues. Patch 3/3
>> sets num_channels to priv->max_nch, which is still N - 1, so the
>> series does not recover from this.
>>
>> Should mlx5e_calc_max_nch() gate those deductions on the profile
>> feature caps, as mlx5e_get_max_num_txqs() does, before this check is
>> tightened? Or should the IPoIB netlink path give the child more tx
>> queues?
>>
> This can't happen because on a IB port the firmware reports neither
> ts_cqe_to_dest_cqn nor.
> 
... nor nic_sq_scheduling.

Thanks,
Dragos


