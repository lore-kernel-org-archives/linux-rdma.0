Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583988;
	b=IpIcmXgCyV2wJu8Ntpm+/ulTFJQcFnb0sVtpFJ7ENNLQmUpIKdqaHhvsYgoUFu18Y3wb
	 trjXb1z6guotXKLewwxwrbD614rWhAmLsXG/v+0pHjW6j102zU+a2QyW5K8YkMygaD0Cr
	 MljF8ifaQxy2eKDTH/KvN78srgUlh4vt+fms4v8uTYTmqi59CsHof5RuIu0H4lB/IeF5I
	 f8ocGkJ2zU19DeQ/2enHyi+n3pQtum+Bppjny+omeIwETS4jIv9WhOT1D07w2nKqJxhYJ
	 1dLIqJBdU7sL+EYyAPDPEM0gOp0iQRGNsI43baERw6zRvFO5zvqVjpQSUoSdeKw7cHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583988;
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
	bh=5e6mJDpAMYsud8cQvZUCjH9wgPk0qKu9kYd0qVWDXiA=;
	b=urydMWhnHULimwenxO/rK6hnkFyRBioH3Ekg1xGjbaBqa9Lua3SFNDyQZLJjEVCZafnD
	 ELVXKjq5ZLviub8sdMlLMxtYw2p4EsZR9YizCMzrwrB7JGkSeROwMKSmYidnRVdszsnOJ
	 IHpikjbzlIU4U0YDjBvglaiL9cAJIOW7rgbiS3dKFkwF7dTX2hL6JR5ag0/Ou7zNglyb4
	 vAh0i+tK6F5n2NXt6ER5USrZ78lsSqWdfC4xwq13TUc0fO51g7DCs+irN9h504IqVL+vV
	 YR8mGG7u/x/1RDwr124BjRS3UEMFk+qUYKUNov1cr5HMaKPR0m79aX+S4Gk18xyNc7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ghbvEoBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.23
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012023.outbound.protection.outlook.com [52.101.48.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51843606A32D;
	Fri, 18 Dec 2026 08:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51843606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ghbvEoBV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TOkvMJSDu8IyNwxRpP3ZF6KzgV7AQBo1RhPzpjwA6FsGfxB12wqT2sDL4XPemrttbQSbVkFfBV1yw8RsuCO2CDs4xBWkMr9or/37ykrpx7/YNj5Nlnj+5nOtH5LRCaFBnaNBbopq10RxsMr41JY75GxGqIDHUMs0uZyw5+apvp4TcAmVZeGINuslHeEJcAqClWSYbKv4rO2yVHRybZoOp24zmIaSmwTq5lxYN+C+2H1ffJ3vx0YdLrXKbZUTsiNPHw/qGNYxS6gZ7kUkvaU69h+08KXmzjHJTxBJSOkuqnsdwuWew8/V2CcQauFM1l/TXqlVweSUY0okrHg+AlBIVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5e6mJDpAMYsud8cQvZUCjH9wgPk0qKu9kYd0qVWDXiA=;
 b=q9fmk8LC4w/WpwKBYqA88QjkdYxXiXkQKo5Vg7BGUAbwU6MJ6lqEjgJVnOaAfIvPMWpx8+kAknjBKC79oVjJyygzsGE9srd7I2GdW7AuhxWJDhTcKP3T7ugk7EbHFzIByS5n5qruMUCL0qXra5cjKqWBNZ4orOJqNvMYZDDbIW2hboB5IBSG4yB1Q1R5yLjKG0wCD7KLKBKAz4hLOF/7ShMNDvvGYdY4i1LdSxIcoGszCD6C7GorStS764XbdBIJ8oVkOhSYwMdUVEznH4PEwXc5Uo8TaRs7jJKnPupOFiBaKExjOtmalhJVlugEQNYIBU57lTkJCMIP04hiepXTKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5e6mJDpAMYsud8cQvZUCjH9wgPk0qKu9kYd0qVWDXiA=;
 b=ghbvEoBVJ/w7UX7SbJdjiDTkQyAkVzNYMLShbpJklMLKgN2t6ktXW89X6g8vWUUJVnbef71sQoEagnyKsjJeprFzkaww87CXMXx5kwfkjoW2KRZZh+q+YDQpEvNh/mCUhr6NDP64zNiEIwXK9QE2bD74lqvwYmLj5DYnHfZ6LRKeHgGL21BzFqXFOrt6dl/SI1CouZqrmXYIEgAEshw7+y2d7eA70aWn+3GmzyU3aXbAKrBBVAvrsvTmemBA984BFFlxuhLj9nPoNV7xW8Pub54z6sB5YTDZe3tcVmw3Bta/Xzdn1e9ok4BoCY6+vVHFznsE1swg2PVDknMejSHC/w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by CH0PR12MB8508.namprd12.prod.outlook.com
 (2603:10b6:610:18c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:53:03 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 08:53:02 +0000
Message-ID: <f10fd65f-198f-4044-96d3-ca534472f35b@nvidia.com>
Date: Fri, 18 Dec 2026 16:52:54 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/2] net/mlx5e: TC, Fix CT label mapping leak in
 NIC flows
To: Wanhui Fu <fuwh1120@163.com>, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261217105932.3833168-1-fuwh1120@163.com>
 <20261217105932.3833168-2-fuwh1120@163.com>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261217105932.3833168-2-fuwh1120@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0012.apcprd02.prod.outlook.com
 (2603:1096:4:194::7) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|CH0PR12MB8508:EE_
X-MS-Office365-Filtering-Correlation-Id: 5aeb6fdf-d4d1-4e51-c5f5-08df5ce45305
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|4143699003|11063799006|56012099006|921020|18002099003|22082099003|261022105027099003|261021135927099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	l/3K6nNuZWssel6Ee6szthWVAA7oHRvPp9vgyl9zANjg13YDlul6/P/YcGGBTtDkuoYE/Bn162zQJlwW4dv9RET2/ielqLZEMfTOg2zeDJDgInwYNR5WBU4ZNN7n9Oqqx5k9U3NLRQKkkz1X7DnuCFJGq4gpjO0t9beSk5Ppqy/WX9bVtblcpDCOQiNWbzZsjWG+z3n2f/h0GsRW1+D6KCfF27sWTw0ifVDgUYFeH66KRL7D2h3WqhM1yy2qSAEeY3etHSMO7DdLs38KE2jsPwzaEeXkYw7WfnFuQveN2sp3LGSdBaDN0Nu9X+y1m4eirCsSY3suOU0QW67F2kQhFojhfYko71+o3F0Rpl4AJhZ8g26LHUe3IVIwiVh8TIgjkzcpscU8SaoSxycMlhId8xtrpuOTKwxEy3k7obe3XbS5opJGppsZYXS0PAVeVv1fWKx9BJn66TDOjNr7lj+n04XcMJY+kezDt8mlqI8nB0LL8txhpri3IZk8l5ogbQ69vYAj2/Ctio5xlyKh+rIKpCiWr0xGpKr0wJ/oeuzHW4xGSZgV9+rkkozhwbxX8cClpj/KaDoH2lsr1DWwUgTZtP57e/ejLtef4EHWSd2WjYhRpG9KZGcoh1ir04POmMXjQDLvcd7uOR7CuDxmHX7cirky+Vo82jea0/gVtiQpl0KB1d5DynY1m/hHAA7U3p9GatmvRE/jNGAHrKud4J/YOQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(4143699003)(11063799006)(56012099006)(921020)(18002099003)(22082099003)(261022105027099003)(261021135927099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MVhnSnVvcUlvdElSc2szTTB4NlJPclU2QWVXRnBVUGlMK1crUEtIZUh1NkJn?=
 =?utf-8?B?TVFaUmU2aXExR1FlMmpmUTRkbS80KzNteUdzR0VaWWF1Z2hDYkIzTTZMblJD?=
 =?utf-8?B?Mmp3Z1VNUHQ1d0c4VzdpMmRWRVBiYjBrejBKa3pVSVVxMXR1ZG1nTXhRL25o?=
 =?utf-8?B?bS9ZSnJhZGNnUTVSenRkM1loM3VzK0w4QUhtcXZIN1Y2aFdHaTJlSThIUmhk?=
 =?utf-8?B?SW5kS3pPa0Q0eVRoZFoxTlZTRFJxVVlWSU80cnhzbFFEbTZBVU1QODJTSnRK?=
 =?utf-8?B?c2lqN0wzbm1xN20wbi8rbjZNQ01maTdBeWJaQ2o3YjZwdEZiaEVjak90RjZN?=
 =?utf-8?B?ZDM0Ym9XMTdaOUdwTnJyS1R1ZnJYTkdqQnNUeGpuV3VSYWZiRUpad2pJZmk5?=
 =?utf-8?B?S2dVOFZOd3RBdm1QZVptWWt5SmtKOTh3SDY2OEhNdmVBS1FEQ3htSTlxa29K?=
 =?utf-8?B?clVaVThPYlBscFpiOS9TdEFVT05jbElxRGZDbExLMGNHSmRrTEtRdEh5QkFi?=
 =?utf-8?B?UUFQejYxTExvSm1LcDJIOUlycmpmSllkT0tXK0EyWG5DUktQYldFSS9hSzJY?=
 =?utf-8?B?cWRWTmVycGtkd1VLLzc1YU5BT05CdEFiOUUzMGkwL21EbGhqeFFqM1dabDhn?=
 =?utf-8?B?aU5hV1RLZmhOUUNMNnNqdnc2VGdNQ2FDejVUaVVvUVl5czdwZjJ5VGZ6STh0?=
 =?utf-8?B?Ymo3VUZzajNGVklTbFZwem5ScDBPRDJHYVpucFR1N3gwNVo2WU9uaHluQ1FH?=
 =?utf-8?B?N0lCQjk2Z0ZuQWthRUY0cFdnbmFXbitPSnNZQ2hLNFVIeVU5L2g3V0EzVEhW?=
 =?utf-8?B?bEJpU2JralhwOFdyWlB5c2tUTWxYRXg5Q2p0VUYydE1XeTYvdGc5V2cxSGxP?=
 =?utf-8?B?bVZxOGFWMFAvcVF4YnBoTUg2cUFNT0ZRZXkzRUg0dTEyc1hucnJDakI2V1FQ?=
 =?utf-8?B?UjRtbmxIVUllNXJwRkxrNEM5dDZhWjRQY2lSYi8ybmJjcXNvSkIwbGdSQ1Bk?=
 =?utf-8?B?NG96UmhtWC9qem83UzRGL1hPS1ZkaFBsaE5vOHZJU1dFZmJRUldEZVEyQ3RQ?=
 =?utf-8?B?Q05ON2Mweml0TkZvZkdEYVk5WDRDTzd0VElFQ25qdSs1UWJvdlZ0UzNrRzY1?=
 =?utf-8?B?bFhsamw5VmExMTE5aUlEODFEVHlMK1pTMG1BVVFBTlg0azB1TzhhWWJldlFT?=
 =?utf-8?B?RDlFT2lYdW1rbHlqcHArQ2QxVU5TbFRZc3NQamJMOVpheGdXOUtLVVJwSWpE?=
 =?utf-8?B?NldmS2JTTTU1NmoxZHhzN2lmZHFkUUhESXNHSFBhUmVyVXRTd283TWFmdkU2?=
 =?utf-8?B?bzI1Y2xzLzEwSUhNQ3lTcUM5SzlJaDFyMVBkcHkzWU5VeEJOM2kvd3dZdjNP?=
 =?utf-8?B?M3FuWmlNM1E4K1A1YUNISUliQW1zOFpwTDhhZlpkbGxUR2JDVnlmY25tMWFB?=
 =?utf-8?B?eGpSYVRzbnBmYURzVUZ6a0NRUlZFTVhCVkFOZjRWUmg0cE9EbGw4ZG1wV0RK?=
 =?utf-8?B?SERLb0J2ZmlHcHR3MU0rdm5RT1o0YUF3VGlOM3A2TVRMLzkxcGZDNzBRK3Fu?=
 =?utf-8?B?Qlc2bW85WUU4OE94aU1JdUFiVWwxcVhzSjRkeTRaNlk3UnE3VzlyOWVialg0?=
 =?utf-8?B?VUZTRzh4ejdYMjc3a0J4a1dabHJZZWxOWUJ6OTRlK0FsR1JpUjY3SGFBOVlW?=
 =?utf-8?B?RE8xdC85TE5hMTBwQzhZd0hhdzRoZFI1RmNtMGYvV2pDK3pNeVFwTWh2Ynh3?=
 =?utf-8?B?ZHpoWnRyWVgzb1J2Vit0bThaSGFlYkovbFhIZk9MdTFFOWx0U3hLTEZXUzk5?=
 =?utf-8?B?WU50WlhnUDJucjRjRUd3cnd3a2MyN2QwcUxNNjZFT2VuRUhNQjhlSW5ZcExz?=
 =?utf-8?B?c0Jkak1UUTJjVzJ6VkN4LzNubGtzWTdHWHljM0NEbHJKRzVoZFFKOTZrRG5h?=
 =?utf-8?B?Y2NuOWdlRmpDMmY3M1FoY3I2ZFBJZi9RZXFSdkE0R2tDRXpZSXZJMG9xQVpI?=
 =?utf-8?B?SHh2djlGMUNpcjc3MWhncnFScjhkQzBTVWhUckJSbXZxR0prb3FqZ2M5MXVU?=
 =?utf-8?B?N3U1VjNsc1FwcU9BSThzRDVwbmRxNk9WZk9hUDdoZXNDYUpVcHFxNjQvMDNK?=
 =?utf-8?B?V3J0NWUrU0pxeTN1eHpGNWx2N0Q2QTVNOHpFZlErV1NoUStMWkRqdDRSUnZx?=
 =?utf-8?B?RHJ4WjBPOEU3cTV6NFQ5Wmh0NTdWNXNuTHM0R2l4OU16Qk9iYkNYcGIxSHYx?=
 =?utf-8?B?d2FtWEJ2bURZaDk4ajlBd3V1L2F1Nk44M2tnQWpzbW1SZU5uUGIwZXpONEhM?=
 =?utf-8?B?SU5iOGQ4K0xnb3BZYkliNSs1dWtxYWxDU1hhbjdzNXpWMGZIVzdOUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aeb6fdf-d4d1-4e51-c5f5-08df5ce45305
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 08:53:02.6952
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FaCPXYPve5iCx3EmM4BPiOD8gxxD04qL6C0J7o7E+Dl3Ul9QpLDhd6HIel+CKAkhCSbDa1fyYFsoTd7lD6oyJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8508



On 12/17/2026 6:59 PM, Wanhui Fu wrote:
> mlx5_tc_ct_match_add() takes a reference to the label mapping if the
> masked CT label is nonzero. mlx5e_tc_del_nic_flow() does not drop this
> reference when the flow is deleted or when flow setup fails.
> 
> Call mlx5_tc_ct_match_del() in mlx5e_tc_del_nic_flow() as done in
> mlx5e_tc_del_fdb_flow().
> 
> Found it by a self-developed static analysis tool and compile-test passed.
> 
> Fixes: aedd133d17bc ("net/mlx5e: Support CT offload for tc nic flows")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> ---
>   drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 142cccba907e..7810de566564 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1456,6 +1456,7 @@ static void mlx5e_tc_del_nic_flow(struct mlx5e_priv *priv,
>   		mlx5e_hairpin_flow_del(priv, flow);
>   
>   	free_flow_post_acts(flow);
> +	mlx5_tc_ct_match_del(tc->ct, &attr->ct_attr);
>   	mlx5_tc_ct_delete_flow(get_ct_priv(flow->priv), attr);
>   
>   	mlx5e_tc_free_parse_attr(attr);

Reviewed-by: Jianbo Liu <jianbol@nvidia.com>

