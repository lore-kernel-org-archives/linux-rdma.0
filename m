Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530481;
	b=4jQu6yTzbh7UKOXkEjjMR5ClUN1uMgVsJt+cGYJBg8huUnu4URBi7lyIKVTIP+FUjWbk
	 vxDPpaJKDWLoCMHuK4rccGO5OBUkihqpqLyN/wTdP4HS1x+caxxOtXI+xWi+oD8EvOqyh
	 G6+9iDGtCLOmKIBXRsJWOLndZE5YptrZtqWA5EvNG298tlu1/eZ0n6QFW7WC8Na2Of/Gg
	 RDCZwGFaLzMuv4SVDcWnwcKEEEPzYu4bKyfLAqGQE/xQ/tKJyvgHeX+MNTx1mueDO6obK
	 7xxROqMOpMJusEhRw7jkplRMj6aO1Mtg+AAMcPM041C/xd4XNQOxskw/9KIqgt49FMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530481;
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
	bh=4CG1Z+N8mtjgtyMyduSQ/Wp5NvP33YuQVlkVgj9sjRo=;
	b=2yezhoGghsQVqI92wuginC19bexzEJ9nsGfhsaX76AqVam2GgW7xAQj3y81fOyoSxS2i
	 Seb4YvkX+pFISV61yJ9PGETAAAO/svBHyseoZhPV28XI+U8vL7jMaIimUbI/imnD9/kGM
	 LsQ3YONs1/Cm8mfWLKnOLsIOQowIsGU9SpA/KTEhXcTB8pChiICIIuaneZL5DhjgMX5+L
	 q7d5GVL6SbguOr6uk18aKAdCNbGtrs9FDAriJSjrmefgkS2zvWV7DLA22iElrm/p3P9y+
	 2nnXWFhasE5RK601yUnby5o4AzL+A92JYjGlUCcOSy6my30yKukzybhxjS+lUdfHdWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WYc6RiQl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.2
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011002.outbound.protection.outlook.com [52.101.52.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3E3606A31F;
	Tue, 29 Dec 2026 07:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WYc6RiQl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qus8hqrDhnFN0/yoIqJ9laQAsRPpFOp4f62WkQAY8OG3v1juQA+9mZwO9paZ7ll/K9Qt9NQAE9HHUd+qFzqqxL2y59Haicy2FyntwXHT/HfsbwyKoGlMC6Hp3IQ5h7fSB1zIRwfGeY90R4EmG+GEYX2MAv8+m2j0Ggn7E1LX+d94QgrSWXdb76QKuqLvFoqdj1hVEH4nlaYYeRujBdlHG+uTI9yCkgqfHVHb2IJtNdkOmK57o3e0Bj7h0SZf/eqb/CWGBp3h8tXEHBBEeaXtfbKlhqJlbVeaU3u8AzlsdRRfeBO4jxyVXORom673IPHTeOQuxy8u9vVXlr8wgwqxng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4CG1Z+N8mtjgtyMyduSQ/Wp5NvP33YuQVlkVgj9sjRo=;
 b=rf9aFHD7egdGRGrJxSyurTbjuBXeh48dFO+bO4PVgrsQHoVi2aKNh9iRoDLcFkNFI/yiBVDs/+6mGBOVYPPsoogdpzj8Od485CxkE2XPYtPBwjLx02O/7W9dWFC4+gdZXAcHhw3VkrY14rcZQ8CqNeDYSUscIJwl2bsd3CkSvAGZSo8CrPe/fAbuSkn782ZDHrBP1xeToYnmPeK5ntK7yuEph00pwZDopNSCvc4Klwcy8JeBZC7RZPJe4T/ptIJTcwAe/+uTKNN6uX/Kyxk3ceSPOKrBS8q/n5ydM3sQca0I8uS3ybs8sT/28rVowx8VwsesIm1mCC90fsDhbQFasA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4CG1Z+N8mtjgtyMyduSQ/Wp5NvP33YuQVlkVgj9sjRo=;
 b=WYc6RiQlqfQaUHbGflcDiAIyypdH+QItSvY4uC2p5PCIv2NLSqgpy9qTJFe6TR85JivQDIYR7QZkF3NShmdkJTVSAJYkkSQVtHbqprKCUpwBGzzvkavHVKi61zH6EoHfZkpon3uqYYEwFdhn/NUp47jSaOXKfUsTisfFpYD4AYR3CYG52XkTPhiGnTA6LK89nBis4h1/IYLsDeHR5oYj5BONn1Wsul8oNlBdEneC/o4tqGZBDJmtGbv9s/ZGAfV5SCSWXSxR89V70pfabT3fjxQ5UGuAAo5VP+F14NnKtrikuURWExvJPHEUwAkV6yxid/12F1pxJYCbO5/63guleA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by DS0PR12MB7970.namprd12.prod.outlook.com
 (2603:10b6:8:149::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:47:55 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:47:54 +0000
Message-ID: <a532391e-c7d1-4faa-abc2-92b84e189324@nvidia.com>
Date: Tue, 29 Dec 2026 15:47:45 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 1/2] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Boris Pismenny <borisp@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, Jarod Wilson <jarod@redhat.com>,
 Jay Vosburgh <jv@jvosburgh.net>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261228143421.2496980-1-acassen@corp.free.fr>
 <20261228143421.2496980-2-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261228143421.2496980-2-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0015.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::13) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|DS0PR12MB7970:EE_
X-MS-Office365-Filtering-Correlation-Id: eca54446-b832-4fa8-d6a6-08df65800c0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|7416014|376014|1800799024|11063799006|56012099006|4143699003|3023799007|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021135927099003|261021123027099003|261021121427099003|261009223027099003|10067099003|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	2DT9y53lz3Xq+E1ZJXU+Ern6Rt48vmJG/ytmzUt4P5izH7TJNF2bgSYFt3gj5wIDtazWWNpy3CZ/8sfRMucyrOhaDGntPUXMqdVdqk7zHicLCuhoDOuPQvTzjZwCVXLElxw47554e9It5CevBJ25m86cEYh067nC+7ojVD72F46fP4jugN1OGo93q8sVc9R1J6QPztmLRTX/Qp5Y0MFO96gDYzcbIuUyObbHwBo2Ol2pniUA9rH086pyNhzmUIJK5y3NwvMl4V7diiO8Pu9YXsOqk9/A3XB/N0oITiHlEB+LAdzh2v+5DYW4GFRDszLfZvMOa0wxh7UN90l7Mv9CPZN1Qjo3ilKXbxv+rjspWbIztd9WXaPuU5Yf0S47Rp5dgxFWYd1KpfTXqGgWSrZ/3ZkVMhdsU8+r/aw1B4P7lh5v2oYlYEb5ooFC7ecW68j3aO8pSURqtYh4N80qtBqW8+YnKdcH9p02ChXaNqAsjT7SxzDWUH0FnoopvGBHPgFcjY+emvyVyUkVqbQTKlSCDrAww6rKuJ/8B/fDFkhV0GC2m4jPW+q/WbSdtyK0kBXvrWQyO9EONdwr2Ni59I88uGdf5tddvab2lIaAleqU8ynJJgT/EUbXF8AHB/tWUmJtLH4JOMKOWRCS5R+Cwa7JoJR/XSNWQBbu3CkJJOZTPXxpPnZCvt1nip9T4Nj0IUBtLlFt9Yf1PvVkroZy67nWg5e5ByYXEHT6FHKRrmxknGbq9kGPynUK1kZqgMjmX34Y
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Ukl0V1BNaWlSVGJmdGRVMjM4WnRtYU5FTC9wS1JaOENDb01KUy9HRE4vRlp2?=
 =?utf-8?B?UU5NWEVreG5kYnZIMnBsTmJBT0FNcHR6Q083ZVpWcHQ2MGtrS29nTTk4dndW?=
 =?utf-8?B?ek1qZm15Z0kzdnJVK0QvMEhPUHRoTHlkYUo2MmEvdEFvbFNnNUttV3lycFlv?=
 =?utf-8?B?OE1KWTZUWGs4ZjdhbHhWeEFSVUFpZFBZYnpDSmxsajJTRE1IdE9paFphVnhM?=
 =?utf-8?B?bWJRamVFZjBYKzVkTHBGdDU4SGlubFR3UXJOSmlFVHFsUlpleHFCZGVBNG9G?=
 =?utf-8?B?WmMyYTQzY3o3WXY5Sm1iOGRlbG42Vk1sWWk4bGk5SWhoa0sxN1NSYVUrTkh0?=
 =?utf-8?B?eWRXSXQvQ0ZKV2JHWURUdHF5M2NUcWQ3SENua3VjSmdXMDRWNCtMZ3NyYzZh?=
 =?utf-8?B?Q25JVWpKUWVPSnpYTDZqSE5IV01xMzJqU1RhQ3U1Qk52U3AvQWwzalRKRFFL?=
 =?utf-8?B?YlN4eXNuOWQ3dEx0eUQwMWlyQW9kYkxxcCt6QWtYRXlmelpJd3BmTUkzZ2Fq?=
 =?utf-8?B?ZUhYRWlLMVVXN3VPU3RwSWN2dFNtZzZuNTg0alZOYVlGMmhHZ3krajl1VzVo?=
 =?utf-8?B?cHZ2YnZWdk1KQ285TGR6bVZNVTRxdkt0RUJka0xiNnNHeXAwLzE2YXFxV1RI?=
 =?utf-8?B?YXh1MlhiOVo5RTZ1RkRibVEwbkJmbHh5QTlqalZGZW5Kb25ic2RyYkpsVUFT?=
 =?utf-8?B?RWplUEZFaTUvS3U5U2Y0UHNEb3FpZTNteHhsWkZKRFArcGo2aVVZT09YLzhB?=
 =?utf-8?B?OHJIdmdsNWFXdFBaQ01aUHpXNWxKODM3UUxoWjBHbmkzdkV0MzRsTkRYWG1E?=
 =?utf-8?B?VzRwbE0zY0o2a2dBMWFDem9GSnZmU2dLRUxSK0FjSnFXamxMeTgwTUZ0Nlps?=
 =?utf-8?B?dUVmRFEzTlduSGZSYzVLZ0NnTDkrWGQyb2cyVzJsRjRSSXdEVEJRRDJOOVVO?=
 =?utf-8?B?M01DdEJaN0RRZDk3UFhjL3hTbzNzK1Riem43TmJnSzJoN1BqSUZ5M3R2VG54?=
 =?utf-8?B?K1lIaGVZWk8wMWFqb1FnMHVXS1ZLVGY3cmhNY01FaG5mSUtJQjJZYUxlZ0s4?=
 =?utf-8?B?dEo0cDJ3bU1XcUprTmQwYXBjR3JqekNmUHFteHNNeUxibFlkWEl4MWhxcFFR?=
 =?utf-8?B?TGdJS0RYY05RVUFSRWZ5YTMrZ3hHSS9IeXlaYzNzUVEzemZuamUxMElmaVhG?=
 =?utf-8?B?TTM3MEdjaVRiMVg3RXBmZGtKQ1VCTGo1a2FzNjE1ek5McVliN0NoY0twR0NW?=
 =?utf-8?B?amFkMTdwVndtR2RQMTI4dWh4c2dMRE9BNlFrSFNsYTVnbkRUZFZwSFUrdkd4?=
 =?utf-8?B?NEdjS2gwL2VPMG5ibXVBZlBsWjNpL2EyeU1vc3VkTXgzUjlBdUFVOXJNekI3?=
 =?utf-8?B?RFpNc3dVcU9mc2VIMTJmUlovUnQ2QlQwSkd0OGxsM3JaOVI4a3pVaklxKzIz?=
 =?utf-8?B?M2N4L3RLOHZpYndXc0lVTWhqdi9BSFdOR0RwTFpjTUNJS2NBVE4rSHpaMTJN?=
 =?utf-8?B?UVViRCtla0pPODlwbTJIN1VqMVZ5T2Y1RlFvVzVMRVhEd0FkT2dCbkdOclc1?=
 =?utf-8?B?aEpYNXdpMWJUZk9Xd0JHVWszS1ZPcEM4UlM1a2I4TmsyMC9sS09HQ2xrYUxo?=
 =?utf-8?B?VG95MlFrU1NlQ09IUzZSZjFUN2RZK2Y3NWhmQVJkSmZTeTRaN0VTQm9xSVBs?=
 =?utf-8?B?MWg2UitucUVSK21Pb3grajE1SDVQWGJNSU90OEM3Tk1mYUdGQmdzTzB2Qk93?=
 =?utf-8?B?b1dQRWMxdUllVEJrUDNmU1FocEJKNzBOT3U1d3UzVDVNUTM0RnY4U3hXUDVi?=
 =?utf-8?B?aEF3QnVFV2k5TkZSVEw0S1RFSE9yYUI2RGpVbk14citaWkZrRVZWeXpqUjV2?=
 =?utf-8?B?cWJEVk1VbXd3ZHZDaEVuQi94aFh1OUE4aDVjWC9pd2tzbEN3cXl2Sms2a2d2?=
 =?utf-8?B?djBDTHRPOC9hSFFoL08xMldYVzcwdnJUejhVRVEwRzVrdE1XbHd5UWVmUys5?=
 =?utf-8?B?RzFGMzVHdmRESC9hVU94d3V3NHpoY3BpaXhaMTRic01tUC90dWdoTmgwbWhH?=
 =?utf-8?B?bjhKMnhnQlliWWZUZXZSTHowOFllakpJQ1lodDRZQ0ViWWhhRlRya2haaDZq?=
 =?utf-8?B?akZ1c3kvcXc2NWtDZkozTEx1UjBTbC9xT2tlOHFrSXJXOExEUzBGSENaMVN4?=
 =?utf-8?B?RDErUTdabkNPY0dZRXMwNHNNZ0ptV2ROYjIvN2Z6VVgrNU1ZUkx6VzdOdUNV?=
 =?utf-8?B?NTg4WEFqdGlRVHRDVGVONWozalJobWxCS1NUaUZXUzM3WjFUS2FKZ1FlSmsr?=
 =?utf-8?B?bmRBZ3RiUDl1V1k2cnQxQ3BDOVVEUWtaWUE3U1Y4MTNRTDNxNzZYZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eca54446-b832-4fa8-d6a6-08df65800c0f
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:47:54.5030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dHteBmci4YIQOsIYUFmE94n7iLyg6Gbn7w9Jugs4NmzefxADV2fjA+qqacp6/pLBmV/Fca3dXF0OoH1C3VugLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7970



On 12/28/2026 10:34 PM, Alexandre Cassen wrote:
> found while running non-regression tests for TC offload with IPsec
> packet offload. A TC ingress filter that redirects an IPsec decrypted
> packet in software passes it to xmit with the secpath of its RX SA.
> The TX data-path takes any secpath for a crypto offload request. It
> calls sa_entry->set_iv_op, which only a TX crypto offload SA has.
> 
> validate_xmit_xfrm() returns a packet that carries an RX SA or
> XFRM_GRO as it is. Skip the IPsec TX handlers for such a packet in the
> same way. The driver then sends the redirected packet without IPsec
> offload.
> 
> Reproduce with a 2 nodes setup:
> [node1]
>    ip xfrm state add src 192.0.2.2 dst 192.0.2.1 proto esp spi 0x1002 \
>        reqid 2 mode tunnel aead 'rfc4106(gcm(aes))' \
>        0x000102030405060708090a0b0c0d0e0f10111213 128 \
>        offload packet dev p0 dir in
>    ip xfrm policy add src 203.0.113.0/24 dst 198.51.100.0/24 dir in \
>        tmpl src 192.0.2.2 dst 192.0.2.1 proto esp reqid 2 mode tunnel \
>        offload packet dev p0
>    tc qdisc add dev p0 ingress
>    tc filter add dev p0 ingress protocol ip flower skip_hw \
>        dst_ip 198.51.100.50 action mirred egress redirect dev p1
> 
> [node2]
>    ip xfrm state add src 192.0.2.2 dst 192.0.2.1 proto esp spi 0x1002 \
>        reqid 2 mode tunnel aead 'rfc4106(gcm(aes))' \
>        0x000102030405060708090a0b0c0d0e0f10111213 128
>    ip xfrm policy add src 203.0.113.0/24 dst 198.51.100.0/24 dir out \
>        tmpl src 192.0.2.2 dst 192.0.2.1 proto esp reqid 2 mode tunnel
>    ping -c1 -I 203.0.113.1 198.51.100.50
> 
> On node1, following kernel panic is observed (same result with crypto
> offload with GRO off and a filter that matches the outer ESP packet):
>    BUG: kernel NULL pointer dereference, address: 0000000000000000
>    #PF: supervisor instruction fetch in kernel mode
>    #PF: error_code(0x0010) - not-present page
>    PGD 0
>    Oops: Oops: 0010 [#1] SMP
>    CPU: 9 UID: 0 PID: 0 Comm: swapper/9 Tainted: G        W           7.4.0-rc6+ #1 PREEMPT(full)
>    Tainted: [W]=WARN
>    Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
>    RIP: 0010:0x0
>    Code: Unable to access opcode bytes at 0xffffffffffffffd6.
>    RSP: 0018:ff50426100348460 EFLAGS: 00010206
>    RAX: ff3950b6c9aacc00 RBX: ff3950b6c28c1300 RCX: 00000000ffff74c0
>    RDX: ff3950b71522a038 RSI: ff3950b6c7b8a300 RDI: ff3950b6c28c1300
>    RBP: ff504261003484b0 R08: ff3950b71449d04e R09: 0000000000000010
>    R10: 0000000000000000 R11: ff3950b6c53e7e28 R12: ff3950b6c7b8a300
>    R13: ff50426100348500 R14: ff3950b71522a038 R15: ff3950b6e7288000
>    FS:  0000000000000000(0000) GS:ff3950be618a4000(0000) knlGS:0000000000000000
>    CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
>    CR2: ffffffffffffffd6 CR3: 00000002e723b005 CR4: 0000000000771ef0
>    PKRU: 55555554
>    Call Trace:
>     <IRQ>
>     mlx5e_ipsec_handle_tx_skb+0xe9/0x2e0 [mlx5_core]
>     mlx5e_xmit+0x6d0/0xd80 [mlx5_core]
>     ? mlx5e_tx_skb_update_ts_flags+0x2b/0x60 [mlx5_core]
>     ? validate_xmit_skb+0x284/0x680
>     ? netdev_pick_tx+0x101/0x2e0
>     dev_hard_start_xmit+0x5e/0x1c0
>     sch_direct_xmit+0x157/0x400
>     __dev_queue_xmit+0xf7f/0x1100
>     ? fl_mask_lookup+0x8b/0x1d0
>     ? fib_table_lookup+0x283/0x720
>     dev_queue_xmit+0xb/0x10
>     tcf_dev_queue_xmit+0xd/0x20
>     tcf_mirred_to_dev+0x29b/0x540
>     tcf_mirred_act+0x150/0x740
>     ? __xfrm4_dst_lookup+0x73/0xb0
>     tcf_action_exec+0x7f/0x160
>     fl_classify+0x1e8/0x1f0
>     ? rcu_do_enqueue+0xbe/0x760
>     ? kfree_skbmem+0x69/0x80
>     ? kmem_cache_free+0x2fe/0x3a0
>     ? skb_free_head+0x4d/0x80
>     ? kfree_skbmem+0x69/0x80
>     ? sk_skb_reason_drop+0x59/0x130
>     ? xfrm_output+0x537/0x5a0
>     ? nf_hook_slow+0x40/0xe0
>     ? xfrm4_output+0x52/0x110
>     ? xfrm4_rcv_encap_finish+0x44/0x70
>     tcf_classify+0x161/0x440
>     tc_run+0x95/0xf0
> 
> Fixes: cb01008390bb ("net/mlx5: IPSec, Add support for ESN")
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
>   .../net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h  | 5 +++--
>   .../ethernet/mellanox/mlx5/core/en_accel/ipsec_rxtx.h    | 9 +++++++++
>   2 files changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> index 799e67d746a3..19f3304f5611 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
> @@ -133,7 +133,8 @@ static inline bool mlx5e_accel_tx_begin(struct net_device *dev,
>   #endif
>   
>   #ifdef CONFIG_MLX5_EN_IPSEC
> -	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) && xfrm_offload(skb)) {
> +	if (test_bit(MLX5E_SQ_STATE_IPSEC, &sq->state) &&
> +	    mlx5e_ipsec_skb_is_offload(skb)) {
>   		if (unlikely(!mlx5e_ipsec_handle_tx_skb(dev, skb, &state->ipsec)))
>   			return false;
>   	}
> @@ -182,7 +183,7 @@ static inline void mlx5e_accel_tx_eseg(struct mlx5e_priv *priv,
>   #endif
>   
>   #ifdef CONFIG_MLX5_EN_IPSEC
> -	if (xfrm_offload(skb))
> +	if (mlx5e_ipsec_skb_is_offload(skb))

If MLX5E_SQ_STATE_IPSEC is clear, mlx5e_accel_tx_begin() skips IPsec 
processing and no inline trailer space is reserved. But a redirected skb 
carrying another device's TX SA could still pass 
mlx5e_ipsec_skb_is_offload() and request trailer insertion. So I think 
we should check accel->ipsec.xo here.

Thanks!
Jianbo




