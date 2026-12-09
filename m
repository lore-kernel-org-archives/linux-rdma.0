Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796797703;
	b=wEq933VKF92KWLRNL/tckdc+TiyL1qO8na9RS/g3P7xuSxlOwOZ08GLaIvWo2qTrhIlA
	 +pc7TlzmsxA2pTvbrTWTQnuK56BrqbdZJJVzXa8y43kpym6Glf9sJSwmuN7ez19gZ6vnJ
	 5eoW+NVCBCfrW0E8lbU369uupFrCVeg/YVrJJ1mdr3k5Pd1c1yiBDkTSn3yfDJa7NkFmL
	 qBlzoFCThPiwwiSDJtXMKUpzZm6S3XzNiMqYbBU/UUO2p7pmBsXenZxe8O6f90+OUtNiG
	 osZ5ZHHCJ8+fkfHZ6IE62EQuh0y0oIHfFlSwfuWdtSoxJ6Vo/5tDQT34quiCtVkKYyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797703;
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
	bh=sjemugVS2CD5JiQj2d9mbzEpOTPRWEJxo/R5EI1KV9U=;
	b=jA6dSqx7DApQFV28U6TmaEe2YSF+syVZjFScdbx5VUV/4K2/UbrNRRrcpvQrN4X2daS9
	 Cdmi3EYP1hEFqT9QhGA/RIFj39fehxtJZ9SBmhHd/xZXWIFlatstZ2IgiG0pVGCf9QP2K
	 fOOGn3HLg2Kr4eP3VP2Bdd4BoG3ty+NHkyx6xQogZDt85wbnjlaIaM2cSIs2XTSy56S7z
	 m22ABv7dc3LwjJkXTntmz2gd4WgWDtkpo+KIB9uQIuPSvpm28kMUNXwZ1Zqh3rjAcgMWE
	 006lJGVV1NRuB+BQB48dWK57N5BI533CAf+ReKiOYm79YhEOKCGKvOgz6HbjQlF4VIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TnncKuPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.27
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012027.outbound.protection.outlook.com [52.101.43.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177AA606A31D;
	Wed,  9 Dec 2026 06:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TnncKuPB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K+ogxE0OrRxGoLMMIIZ3qb9cgP5XKrAnCADqb0Id3QiqAFRNV8ezrJgFElB7a1LA/XHwAUFKuYPgHmZCDpywf1QlHEuycv6e2I4Q4WOkrv/egcmzOI1aNHe3F6IrNr95pYOP07yOSKHAK6KTfmdJPyoyFcrXAKwr0/vknJPL8836OQV05lfYpLcuhuD/g/8CmPsL4Yy/vnlnqaYDt9yEXVVg+89bpP3EAA5zxvzqmuTdWn+HcZWadaxHI7atP9mQn5hLDk/Ykl+7Mgi42UL5OVuPQTINDywhcSrJ9+Vyt1jFKLZN64ojZy+RhEsRo4QdwDbWN9+y48SPhWX6IMlCOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sjemugVS2CD5JiQj2d9mbzEpOTPRWEJxo/R5EI1KV9U=;
 b=OJZRy96J1X3mwYbAaB3y95ia9fvgdJ9fr9lFT+SQW6vEfeuNLGuoiT6mMeOG3UUt+2k+V8FbCysL6jG9elkZs7igTHL0DoHXg5J64ND2JEYCnxr8RMgTQEkc2sb2mFzOAE0eIcH5ATCHMG6pcCscqNE0NsFhD9/uKYuguzpfbsuJBvIF+pRY2Cja/2VVw5UgiRm1koqkgyuw/KElJ4txPIDkZ6LsgKYYnqHRNCKysGHdynHClhq8+2wlHqHufc0fl7j6a3KyNWasVZWWW73KudD2iHQVpK8Urw6dvjRNPzJOg51RJFvJDg9W2Pv0jBQ1m255JMynKdJ4BhoCygvIbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sjemugVS2CD5JiQj2d9mbzEpOTPRWEJxo/R5EI1KV9U=;
 b=TnncKuPBYIo9Yry16B7O0xm22ZGU6RnMuCzzau9Rb5E0gvm3MfD/HduAl7qG+6GjiuCaJ8sBYFAkKqekAYjq16YUbjTmF4yMD+/E7T4HFWTYMeIyJ90UuZj/VNdZonK42gNH0EpxBUOthyN1QdpU5w250pB3TbmdODh5nAyg+hk5n1zM70/bZcEH7W+P9CcVeyXMU75nyAfGJUyDGv1W6Roa2mBpWbL6cCzJ070C1f3mz1Un5uP7/tzIab5vBo7CScEl2FWZqYVRjqEgmcIEzzNc8RDesAG0X8ESCDokfi+tepnIUPcP3tAAbPKvtdmA0VmPFQ5nQI9N7/lXjr04cA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by CH3PR12MB449639.namprd12.prod.outlook.com
 (2603:10b6:610:347::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 06:28:19 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 06:28:19 +0000
Message-ID: <46e98c0c-0365-4363-a36e-bd08089731d6@nvidia.com>
Date: Wed, 9 Dec 2026 08:28:14 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] net/mlx5: Use generic power management
To: Vaibhav Gupta <vaibhavgupta40@gmail.com>,
 Bjorn Helgaas <helgaas@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Bjorn Helgaas <bjorn@helgaas.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Carolina Jubran <cjubran@nvidia.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <dbcb3cfa-25e0-40c8-a3fa-e381a8db5445@nvidia.com>
 <20261204185308.6819-1-vaibhavgupta40@gmail.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261204185308.6819-1-vaibhavgupta40@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::14) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|CH3PR12MB449639:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e46c113-9bb2-4518-99e0-08df55bd9dbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|366016|376014|921020|261022105027099003|10067099003|261028144727099003|56012099006|261026140227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Zdt6Wyg7j+NgmT4Ej7bHmcwaMxN1zOaSHya9mksn+pVqWjL4L/ColfeO+lyi3rk+HmQyREooZ0feKQcHl+JAhBPJCf+qtBPMwBWVkhLwPmhmVZ7kIxKn4gt419NIFXPpCAzPTy3oilRYXPwCiFHmZs7JOQAbyZVlYPsP6MKwoXS6114psqlIcnjUv2/C3RCGTMpxYMXMx70A8EHCjm/nE86BO7A5B9/VYJlu1E6P/ezRUp8yKJ3ELM2wUVAjeKlIwJfOLDrNzIswlmBzyRbHBD7A05oNdDwoF4PbySJxF0iAG2uCErNY5Y0V3qVfuAXGcO/eepckDxvLHp5+ID5q+0JWrKEtwdYBbbJgDMewJre6LkP42hwvztOa0Crk+DR+GJyr7sfYGQamzoZhWEDwDuxrOaBBlF4jS95wQQ325I4bEY239urrsk1pJXWx6LjMjqITSCfkOjzwhrT2gyQvkqBegCqymGAGXFcJTodZvkIvtDMKLy/zybjStM3JszT0cqo6AC3ejiLdJ51shXWn2yQXBE6LkwWPpHhtul8SoBuoygxdMpCMZqUGwnOqkbmOmi60o4b0wXUkOLD0xNNXbrl959Ca3LctejJak0704L6gJf7PlxW9ViLM8JfbBa2dWk4q9oq7eu9uQ0Xix4IWOQ9fdweZbIft+VOdThLAD/cATzUx1g1b2ra7s0EeWuyInPHL7eUEu6dUjKEVcSmyKw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(366016)(376014)(921020)(261022105027099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M252anM2emVvMVdkdjgyS3l3TitmL2dZN3RRZkd2Ni83Uzg4S296dnZYN1B3?=
 =?utf-8?B?NEtCUjRYN1dzbUVPYjRYUlFrODhoTjRFN3Uvdkk0YnltTXBJT0lhanV4aHo2?=
 =?utf-8?B?UjlEMVQ2VVMwNTJWbVlNNWVORlk1SmZTdE5VL2RnaUVvNGllc3Mzb0g5R1Na?=
 =?utf-8?B?c0FXamw1NERXZUFMV0VmQVhqNnpaTEdZOWdpOVBsb0JPSEpjREczNmNwN3Nz?=
 =?utf-8?B?OXNDVVEyaXM0MGVjeFk4K0twaUNTTXNtRmJtNm5RdVkwZ1FCZUcwb3E4WWor?=
 =?utf-8?B?bHJIUEhjQ2FxR0JJNGdkVVlsSnlya2pPZm5Rb0xXbXNCa2puR1VJTTdtU0RU?=
 =?utf-8?B?UWRpdmZvRDNrQ2RqS0pLM3NXc3hRTUhJeFNKNHFjRkhSMG9xdGt2VEdXVSt0?=
 =?utf-8?B?RTVsT1NLa0N1SnFYUkZpai80ckhpV1IwZ3hlUE0zZ3ZaY21mcnp0YzVZT0U0?=
 =?utf-8?B?VGQrNXJ2Q0piYi9UUXZTZThVMDErQ0NLdFYwQkVzNjQySUdodU4yd25nQzJs?=
 =?utf-8?B?L3pOU05wTDFVVnA2dy9QTkdNV0t1QVZ6N0I1bFlWOHpNZ203YitFN1FZcUt0?=
 =?utf-8?B?Vk1hbEhMc2VOYVVOeFIxZzFnQWp0d1YwMlYwUzlNa0s3MzBVTmZ5cGdrVU95?=
 =?utf-8?B?Sm10VlY1ejlyMzEyRTQ4N3lkNmIwRDBsdHkwYnEyTnllU3hRekdLUk52M2p5?=
 =?utf-8?B?T0RSTkU1dkNxZUFVWnJzMnVrdFA2ai9jcGl5d294ekdpWWl4dG5aS1hHN2lj?=
 =?utf-8?B?cWlDTGZCTktLcy96QW9xNmhrQkUzaHF5LytKSzNZTnJhUG52bzlXcHNLZDUy?=
 =?utf-8?B?RXlZSXUya2NXWFNxVXN6RlRzZHZYSnF5S1d2aStqT0lkZzNMYzNYSldNaGVM?=
 =?utf-8?B?V1ZWRzVCYlNoK2poSktYUlZEeUwvSGlqOCswdUF3SDBUUkZpWWc4RUlycmhS?=
 =?utf-8?B?ZWoyRGd2ODFSdVliTWVWamJGS01mcVg1djBFT2xxcVJVQ2JsaWZKZHpjR1Qw?=
 =?utf-8?B?NFI4SmRxVk5hU0RxcGg3V3hGOWNmS1ZpWGFOcDk4cE5sZ1JicTcwZWdSaStw?=
 =?utf-8?B?OFV0K0lDYzRnZjVOV0pWdmdXbk1GOXJxWEFzSHR3THpZblpRbU9KUnFVUXEw?=
 =?utf-8?B?R2tLWGdXN01uSGU0a3hjK2JNQTE4U2ZUSXY5dzZaM1R5bGlRR2JDWTRvaFF5?=
 =?utf-8?B?UytQcC9LWVpwWnNlZmFhN3BzVGcwK0JpODUzVHVuOHRMQU01RjRBaStpNVQ2?=
 =?utf-8?B?bkVkTXUrWmdmS24xNDZnczB6c3ZqdkNEVHA3SFVDM24zcnYxcUdzK3VCZHpv?=
 =?utf-8?B?Sk95aUZPYVZTRkpvMzlHeUlzeXA3ZnRnUzJyZnZWU1QwY0w3MzcycTA1b0Uw?=
 =?utf-8?B?bTNXRTREQjJkdkRoVVZBdkVUdzBnNUtnRmdFVFpnOHFQdEZxd1lIOC85NWhw?=
 =?utf-8?B?VkxkZmpyNys3cE5ZWHo2TVI5UFNzbC9vYTJ6TFphZG52NWc5SDFLcGZiQ0k0?=
 =?utf-8?B?bjNodVdNbEErK1JkWFN2T2F2UmNoWmRLVmFteE9ORWp2OGpSYjRKd1BXYUhK?=
 =?utf-8?B?L21DR3J3T3U1UUZEM2RRbExta3drbTN4RmVqZU9reWI2eDg3Q3NQb2d4UDd4?=
 =?utf-8?B?bVpGenhTS01kbE1LY2xocmZHQ1lLamtNaTJNRUpHU2hPWEExQ21mYTc2KzRz?=
 =?utf-8?B?c2s3RUNaRkdqVDlnZHZYcUg2bDU3d1h2WklQRGh1am1uUXhoVkJxTmNjbGdy?=
 =?utf-8?B?aUxKNG5rYVNacmtyVU4xN0JDL2I2NytaeWhjMER4ODY5c0dkblJ3NTNQaDlw?=
 =?utf-8?B?Q2VrWVNaZ0ZRY1hocHVTSHJMdXVROUpZRlRNSFVWT1RSTE5GeVg4SEkzcFV5?=
 =?utf-8?B?U2FWN1JVUkZNMThRdjcyV0tUY3dTWEhINzg4UlZhUTZjZmdaWStzbGhYRHR3?=
 =?utf-8?B?QTA3dkpUWUpvQktscVQvNUlFSlN3MTBQcmtlcGVzYlNoM0ttTGJJc213VFRl?=
 =?utf-8?B?RkRqbUNrNjFDTDdZMVIvRy9nbXZSZTFCUUVWczhMZ0FpRW9RMWRnUkJJWUcz?=
 =?utf-8?B?bmJjbnVQdmRDdHNFdVpmQ0hCbGNLMVo1dU51dkhDV2s1NzMwckUwVUVBTHJo?=
 =?utf-8?B?TkZybzd3MXM0cVhnekdCNGk4QTUva1oxMlN1WHRnYk5POVlIdjhXNElsQ2xT?=
 =?utf-8?B?TFpDQWJBTnRVaklEaDMxRXN5eHBGc2FpVGpIRlppVU1vV0REOXFGZzRGRm41?=
 =?utf-8?B?TG1PQXNSaHV5NDc2aWtXQlM3UE1rcHllL1NQTmV2VzRja2NVUThjWGdJWW5V?=
 =?utf-8?Q?MWbKaYbMHzmdmnIbci?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e46c113-9bb2-4518-99e0-08df55bd9dbf
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 06:28:19.5734
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 56U2ROM+9HkIA1b6U2Hrg3rW9Ub2EIh9UPRPRYtTgOD2b9zy8TlE/jB+FstrG8lgAVp7j41Uwd32PRaW5+m1mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB449639



On 04/12/2026 20:52, Vaibhav Gupta wrote:
 > Switch to the generic power management and remove the usage of legacy
 > (pci_driver) hooks.

This is not a pure refactoring, and the commit message should say
so. Please describe the behavior changes in the commit message, so that
whoever bisects a suspend/resume problem to this commit finds it there.

 > v2: The patch itself is no different than v1. v2 because it has been
 > resigned and compile tested after rebasing it over linux-next-20261204
 > and torvalds-linux at commit 8dac6df92a2e.

For v3, please put the target tree in the subject,
[PATCH net-next v3], and post it as a new thread rather than as a
reply to the previous version.

Thanks,
Tariq


