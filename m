Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796833792;
	b=qDlfzqKWJRYmQehvLEeFzoxKeCxrtSKeh+ZnLZt/uYZbciZuAFeRovi+bjpjC/EtumJB
	 7Tfn6XOo9u7oMS/Znyefmc3ewHJo1XVya+E04pV+7XdSnSv8Tast06SrNZQjk9cf8TnVQ
	 2gxGkPsKTkbkTMdjoKUcYtt+8wEW3ESTFyKv/3VtSzWcur+8dkj68eKjYbt+hUvqit7t1
	 Jn0rePM6zG+9cK8mtZuYcuZrnwhzHsk6cjf0qPsLHGTXSOf9qfnf8zZC4ozHmKdtcWvJ+
	 iPNdxb57c7c+sW4g1F+EaM9nnFdQryWlfgVnKrdjzxi5rfNu/3GmIHdetlEUttilD9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833792;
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
	bh=w/zZoHtW2LQMCwP8X700waY8uXQBnaAzW56L4jomc60=;
	b=s8FbE+d+8tuGayp1iJwiB1PoevGJtweSrzHy+sQlIIWJmldwdL5kQfHgZXf7D2fL0qKi
	 hZCrs89Xe6i0NOHRKADHE9+SXDafDMNJZpmE8DLMnTfRDQ9Zp3BPykMWJtqmlZdvy8au9
	 jA5eCkz7OptaW3gxTxsYwlQgU0OAf/H/3G/zdeH4+e1U0+EOTAcBGGAWGyqGo//elgdTi
	 ogeIwvMXmVFMIEitTHHhA9yKanL11mYFGIu9qdULTHVEjkKV9DFXzE2XH/p762ZrL3F0U
	 PCHIvzueQZ5Mnn5lT0/A0ifSCJxr9lnqnHm6Q604eRRxN11P/7pWKu+EtCAO0yYWBuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OEgXflCw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012060.outbound.protection.outlook.com [40.107.209.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A96F606A31D;
	Wed,  9 Dec 2026 16:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A96F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OEgXflCw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XfxMqSK4n4zCJSJ/39qqDODqqsIXgD+C78pZKNnZWIhAfW1kx0q0oTmfX0lNoA7GyTQKriIY/mEH6tqEMUlOyhoQlwHUcBWgyCd3V/NiiIEBU835HmUip0iD5jZe+J2VbOEYNWjMunSGuICckqODdcfP4oOi6IgARX8Fbjm9zTI0Vz5O1AKWBrSSAlVTnlvnKaKqRcPz6qXawWUHOLGmlf1aBMikJbg4lMxtZAg2ewS5hfXvJiAVptMK+qMUax73MLBMxmRK5eT5sO8ZB5f/0AniCma/hdl9oyWixfahplJvtwHbYCOC7Qz5pO1TKDE1F0IBD1QpqVJaqdGbTuClxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w/zZoHtW2LQMCwP8X700waY8uXQBnaAzW56L4jomc60=;
 b=tiWz88VGUfTCwbKuu+qPPDMrL7maFZR2v/sAU8eXpBvKoA6tFvM2tWOVfJvBCk9qOXu2PINtZYvvk0FbwBmjt9CQVSxpLVqRcOJTz7TzA7aGq1FzdJRMqE+GCcofcvMQL1vLBxLqrmWgrXNL5815yYQV9ONeiGDdUjWiekPiG+NUz6M0QUKB/MQWOelLfe2Eh1CrFiN45HhF1TOONtDpnR992MzqMjmM7WL8xWay/0U6kyfg6DkpQb5T37ujEncdthp7Jhb8IJzywbwR2lk1HJvwJs0RIjnm5nIzRC8hIGQxBl3uA9GH+Ej8M17E+Zmc7EGL/5KiEAq59qPVc72H7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w/zZoHtW2LQMCwP8X700waY8uXQBnaAzW56L4jomc60=;
 b=OEgXflCwiWH5Z1YzHpqViihdTD+8ptAFAUw614JVJHhPDaccB6VhtOzW9Cpp5C6SLfgtD5tFClH4WuPMyP/tJcqDHeWYYhqq5BsP5l+trujo+QeQmmU7GqhUyWVRa67sko7EnCuikbA1/VZPjNlh6pyuEp1+AGzaylNH24wj0DqrXZ+TVhMABw3wL23Ka42b4++7sz52rRpUgokwdLVH8cxKko6Ozyv6b6fRBVthRaqrCLbbri2nqAZaXOBwzZAVqUWhWDnVtpieP2QuMvStnncgpewExoIgzgZSZscu2NxcaUZhNFq4e9YgXEH0wKtcpTV+Rs2nFd0bvvrHRbvXRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by SJ0PR12MB6782.namprd12.prod.outlook.com
 (2603:10b6:a03:44d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:29:46 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:29:44 +0000
Message-ID: <e930eb81-f215-4ab4-ad3e-8ae1c67a66b2@nvidia.com>
Date: Wed, 9 Dec 2026 17:29:30 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2 13/15] net/mlx5e: Test for XDP-only pages per
 RQ
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Nikolay Aleksandrov <razor@blackwall.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
 Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, "Mike Marciniszyn (Meta)"
 <mike.marciniszyn@gmail.com>, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-14-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261204162723.755897-14-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0104.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a1::20) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|SJ0PR12MB6782:EE_
X-MS-Office365-Filtering-Correlation-Id: 07bd41df-8300-419f-8d99-08df5611a1cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|921020|261102123227099003|18002099003|261028144727099003|10067099003|261022075727099003|56012099006|261026140227099003|261022105027099003|261009223027099003|261021121427099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	+XFPqAOX8BJu/39Q7UtHlzq8S8nLLkgnURYybqvcR0fIpx0+ayQGDlF9fpWFmxceKOUogoJ9RQGTjdjlcmODXxd6CYWYvkDx+V/lDXBokqbPhlTgZcbv3V2m1i8d7Gu9WlcOgfq2Nsz6ZzraZ3TnK8i5v9hpDRiJBPndRusVs+1lfs3jG/0v33YTg4iCuOWuyumtzXXpnDxLywlmIzKs8xvFloTkzptRhqki/uiuJzc91ZjAN5DoTfeBuUhyIehERkFdSeOBcPblm2nAEXpsVrJPuIYGKtOQ3f20Xy04GzJpLL5HUauMJiBTCuNGFGRr1jXeoxJ1xUMgVlUa+m2a9BlL90qD0+Qs5Z8ScgMjjSTfT/dd6oRe9MI9nSdAD1Trauk9tAMHk2NlamdZjix/c+nOBlB9JcYMcoBbf1w2UmoHRh7xE2/homnjW7bAiwCWEFgvVmMWMvrBwsEEW2tGIQbD37H3NecKrs474VZ0jcry1zwyL18slTXO3WnrDT5BBKdJQ0vYbfnJxSIqceEay0d/mA9hLXM8Mm96GoB4wOo1d+vQ5+YiUt/J0TEn+6eKt9ovm2E90/KgWyk/jH6fz2yZaMirGXKQuhkgcZs9LOrjQhXMDgBD6tvgyYtgrLj4fSLPtZsXIUtxWQ1cAJ5vu16CKzbEW3/FoPSpT71G6U3iLR0KbcHy8sTRUl0uiNPJEKgqMdEuZv9Ir5deg0JWkg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(921020)(261102123227099003)(18002099003)(261028144727099003)(10067099003)(261022075727099003)(56012099006)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bjJVTTBxdThMK2xadFEyQXFMdjhCTHBCVVltcTNtV0pzd25UZVJrcU9rb0NJ?=
 =?utf-8?B?YVc1VXhxdkZ3SWVzS3VseXA4L2VpekpWTVVFRmUvMi8vRUxIYllCTEJNZG9D?=
 =?utf-8?B?b3VlZXk5cVBCaWpLbGhyR2c1aDRhUk9BNXZZbzJFNTEvRXBPVW9kRWlHY0Ew?=
 =?utf-8?B?b0svRXBqNzlTVzhEdHhOaWVUaE1zNkFVQk0yd3p1ZDhLcG1sQldpdkhwdWNx?=
 =?utf-8?B?NGMzLzZwSFNkVTNTMXQ4KzNZd2htQkJyQzdOd1ZnbEdUK1JuUmdrUXFJRVlO?=
 =?utf-8?B?V3NvMkZUK3pVL3hscFI2WWlwUjdMbGkxSytsWTZ1eWhLT0NOVmNYSzdMZ3Bj?=
 =?utf-8?B?SHkxNkkrL1AxWGlqd3pmUUxpdGFyeXFFMlg1SnVlbG92VVJ4SXI3MjQ0Q1pi?=
 =?utf-8?B?NXhSQTN2cmdzamZrZmhBWE9reU1uWkczaWlZRTY4emRLWk9lZTJ4SlM4cGVS?=
 =?utf-8?B?THByWXNEOENEVXpqK0lBNSt3WExMNnR2ZGlYR1JybmRGRW9RazVGbWpiWWhp?=
 =?utf-8?B?OHpIZmVVQW9TdFROUC81SDZBZlNCS2FpSTdlSGovd0FzZ3k4NkZ5VHVhREpO?=
 =?utf-8?B?T2RrZWY2R0hpU1JTaVJDYnFyRXYybDBLT0dBZ1U4SkdoOU1WYjkrVS9JR3BU?=
 =?utf-8?B?b1VUU01xTDM4UTg2aG9Sa3dYekZPbUFaeUtSbXBJbmExTXBIaXlwcVNSS0t2?=
 =?utf-8?B?NWJWSlN1Vkl2Q3YvM3RmSEd4YUowZkoyOTIzWWlsbVIyVzlOZFpJbVo2MFVl?=
 =?utf-8?B?SUxRRU43QW1Ta1BJNWV1Q3ByQlZnVWc2RzlBQ3lwSVlxOXVXSmpvUTU4SDdq?=
 =?utf-8?B?czBTL2srajhoRE4xVkhWRlpUbVY2M29GY3MxMkFxTk1rQTNLL2xHRVo4SStq?=
 =?utf-8?B?MjByZzAyNEQrYm9HTzZPRDByaGJEMklLOTlLMVA1amNnOGwybFdITVRiMnRM?=
 =?utf-8?B?UEplbDQrYytxWDJORkpIWXIwWS8zU0ppUFNvaVBydWhCZ1hKamZMdWRSUDZx?=
 =?utf-8?B?eWNPOVA1czhnc0szeUU4N2VZMWpkTkpTRmRkZXJ5Sk12TVRranJuMldtWWZ3?=
 =?utf-8?B?bkcrc0hTbWNGcTFQWkY5eVFvb2p6NmZ6NE52L2NpdmJjbTA0Mm04RldaOUtE?=
 =?utf-8?B?bG5haW9MN3R6MGxXNHloUFM5V09IcElrZGhmV3M2WVVyNXNJQ3RhZEFGMTNo?=
 =?utf-8?B?SHBKazhLTVJjaUVIL0lEb0h3TEFxNTY1cmhvKzBXSGo3T0xtRjJlaVpOeVJK?=
 =?utf-8?B?WGU1TElXalJEOGdVMWhlV3FJN3RzdVNpMFRYWFBnWDZXVzFxb0hzbGFrVXd4?=
 =?utf-8?B?eW9OSzFVNWJaUXZIOEtVUFI0V1ZiWms5aWpSVmxDMG9HTDZlNVRLUFBWaVk5?=
 =?utf-8?B?Qll3TWsyZWhwYTJXYThVQmNKbmpTeVkrbnJwRVQ5RWJJY0N4U0dDRnFGT3h6?=
 =?utf-8?B?WlFvaGtmRmFDUzJTWUlPS3NXTXNUbERGdDJmaWJpZGh2b2kxUlRTa3hQcnJk?=
 =?utf-8?B?UkRqdWJWaXJpU2M3TDNoS1Y0aVZBK3FoU2tDVkFSSGxNVWZlYU1MRjh4aG9s?=
 =?utf-8?B?YVMyUVhMU201MXVFUWl2ZEtZOEhKNnpNUFhsOUVyUTlmQ1IvMGtFRGR5QXhC?=
 =?utf-8?B?VG96b25TbXdzamU5eTlNL3MrZFBZTnVMQithcEZZaTJPNGRJMHlraXY5dEdR?=
 =?utf-8?B?dVhFNlJ4WTNmZDR4T0oraXJFenFnaUlhNVhSY3htSExwR1l4dEpvT3RmdWZV?=
 =?utf-8?B?dEc4Ny9uamNNU3BkTG1YTlhIMlh6Q2kzUFIyUEZnQ3dNQTczZGNzR3V2TjZI?=
 =?utf-8?B?TG83L0dnV2NjQ3RCcUwycGFwQnJRMWJ4ZktmN2pCV2RCcndhUlRkckxiYmxF?=
 =?utf-8?B?OUUrSFppSGNDL1Ywcy9BOUJFUVN5bUFyMnJPYlNUUGdUaFYvY251bFZoQTdy?=
 =?utf-8?B?c3FIS1NreFluRlJhb20zUGZha2NrYmJvMnFRR3ZFdEpyTGx4TFlJRys1R3Yr?=
 =?utf-8?B?ZTM4eUxnV09EK1NvSTZ2dDVCYXRVWjNhWERuWExZRURLTGxOVVBJY01iL1RM?=
 =?utf-8?B?SU43cTU0eVlhQlBvM2JLWHdmQzIrSkthcGpkanhnT0dwdFJHbE5xUVU3eWhS?=
 =?utf-8?B?K1ZwdDI2YXdxUk4zUmVhWUE5T3hlMXRLSGtvRlFMMGtTaVZrQmNEdWhPYzA4?=
 =?utf-8?B?ZS9RSHo2dE1HdncyR1EvWS81dkZyUkpZRURmMXc1ZWlQZEhZcVhYWk92Qllm?=
 =?utf-8?B?eDQ2bGxJNi9jUXFHQWNtN0hITzlGUENlclhudHUyMU1QbWRVNmp5TEZGWnZ2?=
 =?utf-8?B?OEMwZjNLM0FZdFB2U3Jwb1BoZDJRS3U3QjJsdmQ0Vi9SZi9RT1Nndz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07bd41df-8300-419f-8d99-08df5611a1cb
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:29:44.0822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WIVstkS5+XXE1T2X2LPiHT7zoR27rdJ4jNipz8hHyq7LHmApj9Dz2fV2oOiQffTwz9tAIB7hQ4rDJsbwvKPblw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6782

On 04.12.26 17:27, Björn Töpel wrote:
> Before this patch, the linear striding RQ handler tested every page
> for a net_iov, to skip the prefetches of XDP-only pages and to release
> them after their last stride. RQs of system pages never get a net_iov,
> yet the test, and the values it keeps live across the program call,
> cost native XDP 7 instructions per packet on every RQ.
> 
> An RQ gets an XDP-only provider only through a queue restart, which
> allocates new RQs, so whether an RQ receives into net_iovs is fixed
> when its page pool is created. Make the choice once per RQ. Build the
> linear handler in two variants and give an RQ the XDP-only one when
> its pool has such a provider. RQs of system pages then run the code
> they ran before XDP-only providers existed, and provider RQs skip the
> test as well.
> 
> Binding or unbinding a provider restarts the queue and so picks the
> handler again. Swapping the program keeps the RQs, and a provider
> needs a program throughout.
> 
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
> [...]
>  static struct sk_buff *
>  mlx5e_skb_from_cqe_shampo(struct mlx5e_rq *rq, struct mlx5e_mpw_info *wi,
>  			  struct mlx5_cqe64 *cqe, u16 header_index)
> @@ -2398,10 +2437,11 @@ static void mlx5e_handle_rx_cqe_mpwrq(struct mlx5e_rq *rq, struct mlx5_cqe64 *cq
>  
>  	cqe_bcnt = mpwrq_get_cqe_byte_cnt(cqe);
>  
> -	skb = INDIRECT_CALL_3(rq->mpwqe.skb_from_cqe_mpwrq,
> +	skb = INDIRECT_CALL_4(rq->mpwqe.skb_from_cqe_mpwrq,
>  			      mlx5e_skb_from_cqe_mpwrq_linear,
>  			      mlx5e_skb_from_cqe_mpwrq_nonlinear,
>  			      mlx5e_xsk_skb_from_cqe_mpwrq_linear,
> +			      mlx5e_skb_from_cqe_mpwrq_linear_xo,
>  			      rq, wi, cqe, cqe_bcnt, head_offset,
>  			      page_idx);
>  	if (!skb)
Is this really worth it? You are trading code size + retpoline overhead
for normal code paths for a small optimization.

If you really want the optimization, a helper with static_unlikely
would seem better...


Thanks,
Dragos
