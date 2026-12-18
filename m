Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600462;
	b=R77KvicaTqe7iflzZPEhfgcbgWNcKzGxHtmF+hVmMrvTFoZmk1Y2AlMC/7C9bKf58RMO
	 DmCZ3lnmiPxVVOPHlm+bCTucBB3y9eD5MD/VR1RXaxEv8n8koya1qFfA7GbjMc+gb0wGR
	 7lfrwoTwOKkXW8e7pQwaF0PVF7HDuZHRSFe3YwYwBhJ8GCQJO57MUmsJCtzpTPQkRXdOi
	 lI/TKzh1Z241yL5UqMpkADWKfpmjztR6Ml32xuc3HMzyLbzIPNz+BLtuT5qpUMhnBFViy
	 qjArmBbFH4u0lNdKknd8jvTBsxQdhN27iZMdxVACQO8MJ5gy8VI9EVXgqgxhTXowDLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600462;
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
	bh=efrEmvIbYWK5AFx2UR21bzmDe/nOij3XP0GznXex+As=;
	b=y7wpHxI5f6wn+5CLapqP0dTkkZG7h6LZo9NGAoDS1HWy36KhNNoGILTs5KkQ200/xR6G
	 C95QMxr4zHyBgpYpVwvY6bJSsgVgw2qAuazLWspz/9wwdhQcmiUprdMh6GbCUdsAuXEId
	 9RvF88Fil14R9sgdD/XOn8rh5tuk4C/dkbamcuxIfJYLwyKeQreDsBOUwFz8t8QMoWfGm
	 c0k3JJ7sLxm2CpHQGRGB7PSTaN4tHq0A5B3uMPxQw71nU4pu1FiRbtUjeKjvVuncKjOBB
	 ab4AcCLHk4/1mvdvPSsg6Kp2tHMhO66B/ez2ccQzfWMLVX/f6sIvuwHaIGPanakdNVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qjqMW5UM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.9
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010009.outbound.protection.outlook.com [52.101.85.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655AF606A32D;
	Fri, 18 Dec 2026 13:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qjqMW5UM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nQ8LKFvosu++cbfeGuMfOs3KNdiT29EQ4eGbAqRwu9rq6namZBEd4PflqVgdmigr+uJ8PYdYb1mXORngNv+JT324MddsCgoTnfqSpg+yBvLWmas+dD5N9ts+mqffb2eg68C7NlXM2tQDm67LGYCV8++h/iuLgPgsfoV+XjaVZAnWsjOntvvV5uHM+2daIt8hSawVSSj8mUgEBSIS327RIHPe9YuvLRQNSXUFsY4rEPscAhV2dgN0b9OhRJW/8jqZ6hKxlNP+LibkEHkhd3krfQyWH3Qm5AG9A5M1rvY/PqLS3vIo2YftPT117vmHjqOrBsiYTMlSc58kwGkmBXNhPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=efrEmvIbYWK5AFx2UR21bzmDe/nOij3XP0GznXex+As=;
 b=sBd3I6DIRBzzUtDr8f2zTCwdB6+qZdiXwPDtVYIRIS/MSN8QCLUatz2oIOqrDfKZhIZfo3afC8d6dNNo5bHQo13Ydab7QcrKSxai9ppTl4ZQHEmpL7PPS1kfaEzPUvKF7mWiheQhyJ26v8SysXdj7SLalzITGZaMOGbgny9NhG80B7+Kn/pCqC6A8WgLG0Ezlq1q4xXNA83forTMkEMD9u5GcoZBzkKN8yPS0dKbTb2zoe8Iuu0Rd7hqXLG79FpeewnND4++J+zZjypOTJKttqsiyzbLlILCryUhmqH0zw/kETNCHZsnOGXBdshZpHcczvGUM7Tbhc3ZTuIraUbM/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=efrEmvIbYWK5AFx2UR21bzmDe/nOij3XP0GznXex+As=;
 b=qjqMW5UM0e4mT4kwpz8FnSNq6qHEVFw9aOA4i2L0U3PhtKj1/vofZPsjs5Zkqfnq6GP5RKlySBwOlfvF59loeZWqbfTt7ZQSDTwOq6PBhePPxB2rsXrojBY6c8l4M/Gs7lRIBmkj1dDTWd0AHKZkCGT+KThER4RoQ3xHz3rOXQNGe1wsDtPN6W0UArNCG3OZy69sIJE5e/o7DtV87Zi8puElCSlhJ4Xi9SuO4Pi1CpvUiI7NdJc3IgyPte+83tgBxB7hcxGXn0WD90lPFUJyhJb/rDVkwP7ydvfCop0YTKrU2AEfEgIi7CnIu1eRFjdF+2HiuCqc+nYauR+jDMcg8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by IA0PPF44635DB8D.namprd12.prod.outlook.com
 (2603:10b6:20f:fc04::bcc) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 13:27:33 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.018; Fri, 18 Dec 2026
 13:27:33 +0000
Message-ID: <aadc51cf-0d61-4e7e-81f1-377b27e73733@nvidia.com>
Date: Fri, 18 Dec 2026 21:27:21 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 2/7] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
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
References: <20261217100953.1155893-1-acassen@corp.free.fr>
 <20261217100953.1155893-3-acassen@corp.free.fr>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261217100953.1155893-3-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR06CA0007.apcprd06.prod.outlook.com
 (2603:1096:4:186::9) To SAVPR12MB999143.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|IA0PPF44635DB8D:EE_
X-MS-Office365-Filtering-Correlation-Id: b44cb088-55ab-4dda-5c2d-08df5d0aac0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261028144727099003|261021121427099003|261021135927099003|261102123227099003|261022105027099003|261009223027099003|56012099006|4143699003|11063799006|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	91EiJldNh6WyQP4grhh8wkEJJ+GEwoI5RMnNepgyfGkAXXy5TNC3mTfkvHdajfkaWBumf5bLk1NhvgzSHpbnyEt87eHNTjwqD0SLK1VVnhF9DI9LHgnOiR2Dn1AJ3EjV+wl+v+oG4GBBgx7VNtGFcKq+l/W4Y9lJFet9hfSep3i4shv4p9J4wDHccLILBNA1/qglrDCxLv2eZiLJHCRYoo3WxyJHGnRh+q3S9dLfaZG3XTYuJIXQZ1BBxR+yOZsKG0bnEgkANY/UiLosEWtn0155qtA9DtUwimDghEoRDtTnBLJJ1r8KCRsoh3+CwOPXw/k/7OL+SR9dmeoqBfdPtmTXvcEyKoTHNiwTX3KuSmZy4h0yIdJzhY+1cl6xFAMH7j4ibAwgevLCjqiJmknb0iw4hzDNmcrMj6e2q79pkOUmC7eZjao3Rmvv1wEnIRGU+tjMnFqqgRrJ7XdPCdtUJ0plYqHRbWudxtiliqXs47MuORj780UapY+swyXscyP20f2fmCm9Vah5yRlF+8oieTN7rz1Bh1B5Q6J2PqS0ZDNAQOQxJr8lz82rrokuS0AInA9UCTapkEY1BggV58n2bYL0rZpIySFfT6SptQNl23gpNWh7rdD7ngT/IQmofB601S+yNyZ4C0RvLaPWblUHuN/rXg3pFseGnOGYVBPXEF1BwqEmx5/PUru0EOu+SsoDAFUbLRs9XwGpcNxdkbxMdCnQ6c5DvOv2ovtU5zUzrTa8eInlxeGjuBoeihxBHBjE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261028144727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(4143699003)(11063799006)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZTZvenhyUXZMd1JTZ01GekJEazVEOEV2WURMUHBkNlNMb0FvQ2xoU1pnT1Vj?=
 =?utf-8?B?c2JmQXBxdTZiMFhGdXRsakRPTi9rSHIzcDYxdFR4MmNtejhlbnpON3RiVm9r?=
 =?utf-8?B?MFZscFUzdzN3cTloVW9pTmtzNFVyS0piaGRMREExR1cxRDNRbitUWjV3TWtM?=
 =?utf-8?B?emdwWGM5VVRpd3VpWFkvKy9jZ0E0bW90Q3dMV3RqQU5JWmZGVUxXMFo5Q0po?=
 =?utf-8?B?UG9RQlVLNWljalYxZmE3NWZpTE5lemNnVjJQRk9qMjNadDIvZXVnN0FRWHpI?=
 =?utf-8?B?RmhaSm1Db1YzbS8yNSszRjFUTXFsdWpvWmJ2RGI3alFVOG53SHBERW43K1dT?=
 =?utf-8?B?a3lRZXJESkpIK0ZiTHlPVUJNYXRjT0dVNmxtL1VRWDBVSWtXejhIR2tob3BJ?=
 =?utf-8?B?bU1sMTZmMDNJZTZBTkJsSk1pUDUyVXRuSDg5NXd2eHlqb3k3Nk1adVpwdHNM?=
 =?utf-8?B?Q3hSbnVQOXY2VkwzRE5VaE5uMXZ4M0FGVi9MSUNyY3VmUjFMeWFIY21UK25W?=
 =?utf-8?B?WkFXdXlBMUFlQVUyWEttUXVyRisyVXNZNTBXM2JFVzYramNOcWVZMDkvMnIw?=
 =?utf-8?B?cnZBbEFVZHZaZmI3U0UwWTlrV2JUUVRNZmxrUWhyVDEzUlVpMmVDRTR5Y1l0?=
 =?utf-8?B?aUlWZU96TFNBOC9qTXdCM214MVlyOVZERHVxV1RzRWE5dmpTTFR6VDc3dFBS?=
 =?utf-8?B?VldRQUpLY2pRYTl5Q1V1UTAzakM0a2gxVmJoWi90RTJtQ0VjZXdzSWFhK0Z0?=
 =?utf-8?B?NVAzeU9zdm5UM29qc2M0cElmb3ZkdTQxblhRZEdQRjVIaGRHenNBcFkvY3lG?=
 =?utf-8?B?OUl5Y1VNeVl3QU4wVDFqdGtIbGM5QkovVFFDSzY1dUNKamE1eFhXdzFhbXht?=
 =?utf-8?B?NS9SdU8wMjRRUUxjWVU5eXdSYzdiT1k4V21EdjFySW9qWVUrN0d5bzR5VTgv?=
 =?utf-8?B?UENFb3BBeVJGOUxrbkUrYVFKL1IvSUJiZGVPQVpEdVgrdytTZDgzY0QwSXUx?=
 =?utf-8?B?akxudSs3WjNRNlc4Z0NERE5SMTRhT2R4SDQ2YTN1Uzl0TnEyZE9qYjhDL28z?=
 =?utf-8?B?cWc0SThRT0h4RFpYQkp2MHlHdEt2eWtFUVVMZDRlUzZKNTlCcWYyNkpLTlVy?=
 =?utf-8?B?bnl5VTRJb2VaTlIzK3FaZHIveWoyb2Fyeko3Y1RsaGQ2OFhDR3BPdDlOc3Ry?=
 =?utf-8?B?S1Jlb0NncWRuZmgwOXpaWUl6ZENiNU5UdjVsRnA5MzdSZE5xTVhrNHFjakEy?=
 =?utf-8?B?M2xOMzVDNzdIRnlJNFd6MjMrakxWVzg4Q2ZHWUJuR09EcGVTbWQ4MjNDaWN3?=
 =?utf-8?B?YTYrWnZFajZoOHFhNExFYms1Q2tHMEJMaG9GTE9tR0pXSTFac3BNQ1lTT2pE?=
 =?utf-8?B?V2RZQ2loczRMUlRsdTdaVDU4M2lRSDhJdU9GRTdvakxKRTBCU3ZOQjVBVC9w?=
 =?utf-8?B?azBtdnJUUUl2VzJNSTVjcnFMejBXVmRJWlZKZHU0M2lhdEFkZDFicWkwelh0?=
 =?utf-8?B?WGxKQUk1TFFyMXd6ZVZCOE45WVJ4NFdpa3BWdlF3cWx2M1Q1eHEzTDlJdkIy?=
 =?utf-8?B?U3NHM0lOY1UwYzZ6d0Z4YUk0SThvdzFBSklUSnl1Qmtja1Q0MTVRdkM4SVNr?=
 =?utf-8?B?UytpSEZiQXpLMU5IV1MzSk4vZnN2dWxFakN2SDZTMVJmeFlMRjFEWWtWQm9W?=
 =?utf-8?B?YnU3V24vVnNDUWpvdDJkVURuL2ViVnY4ajFPTDgwMEE4WjQ0WE5IYWM5ZjI3?=
 =?utf-8?B?WXJYQ2hpOEFja2czUDlhdUs2WHVoaWJSSjRXdlBYQkdwT2dSc3hydjJhSGVD?=
 =?utf-8?B?R1gzTk9ZbDZSaW1valNxWUlxcjdtYVNKekZ3YjJNd2tZV2JDcWNSd0trZlVj?=
 =?utf-8?B?L0N0dFRSbzg5VFlndmxWUEtSMTV5ZDhjNlRMZ3N2UjdRbUtvcnUwSzZpNXNC?=
 =?utf-8?B?TEdvVTJuQ2tFL2l2YmpLZGxpNUovRmF5aG9yTm1za3lNeHduRGlQQ1g4Y0JI?=
 =?utf-8?B?anIraEZ6UVN3ZHowSlB5RG1FSlRsdUFMSWsrZ3FSaWhhaHZRUVcwTzlQMXhG?=
 =?utf-8?B?ZmNZdWdHUTVuS1hWNytZWXRDYU12M1B2MkRQMG9yeVNUc2w1TlNBVEVqWHNS?=
 =?utf-8?B?cnRYVSt3QzJETVJvaDE5aUlNZDFBL0tKN0taUWNnZytIdk5sWTZrVTZhU3Zj?=
 =?utf-8?B?RThETkdYOERvNEN4Vm9WcnYvRGUrN1dQZDVrMEplU2dpTElUeldGQ0hSVm1V?=
 =?utf-8?B?WlRHWWtPcERIdEZHVkNxclpFWlRHb3g1QUp0SmEvTVVUUm9zUGVNQVVkcmVM?=
 =?utf-8?B?bVBUcC94a1o0T3RRc3pnRjB2OVZkNWtpaGNoQUsySVVJM3NXZ09NUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b44cb088-55ab-4dda-5c2d-08df5d0aac0e
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:27:33.0879
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ayECUCfYnhC4ReYxykyO2qZn32tiHk38uBDaH6ecj67lW9FuINeVBNDYt64kmgfANXeqbYF8RfseT+0EIhsFTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF44635DB8D



On 12/17/2026 6:09 PM, Alexandre Cassen wrote:
> skbedit queue_mapping steers a flow to one RX queue. ice, hns3 and
> octeontx2 already offload it. Add it to mlx5e NIC flows. The rule points
> to the direct TIR of the channel and skips the VLAN and MAC filters, like
> ethtool steering rules.
> 
> The direct TIR takes over the destination of the rule. The action must
> come last and cannot follow a terminating action such as ok, goto or
> mirred. A goto would also unbalance the reference count of its chain
> table.

What if we have "action skbedit mark 1 drop" before "action skbedit 
queue_mapping 1"? And if queue_mapping follows a CT action, how do we 
guarantee the packet is delivered to the requested queue on a CT miss?

So, how about restrict queue_mapping to a single action for now? We can 
relax it later if needed.

> 
> Removing the channel of a rule drops its traffic until the channel
> returns. ethtool refuses such a change for its own rules, not for TC
> rules. A channel change racing with the range check of a new rule has
> the same result. The check reads real_num_rx_queues. A read of
> num_channels can be torn by the struct copy that writes it.
> real_num_rx_queues never exceeds the number of direct TIRs.
> 
> Tested on ConnectX-7 with firmware 28.48.1000.
> 
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
> ---
> A lock would not help the range check. The channel count can still drop
> right after it.
> 
> rx_res cannot change during a rule add. Unload and reload wait for it,
> an eswitch mode change is refused, and suspend freezes the tasks first.
> 
>   .../net/ethernet/mellanox/mlx5/core/Makefile  |  3 +-
>   .../mellanox/mlx5/core/en/tc/act/act.c        |  1 +
>   .../mellanox/mlx5/core/en/tc/act/act.h        |  1 +
>   .../mellanox/mlx5/core/en/tc/act/rx_queue.c   | 68 +++++++++++++++++++
>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   |  4 ++
>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  2 +
>   6 files changed, 78 insertions(+), 1 deletion(-)
>   create mode 100644 drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/Makefile b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> index a1871259210d..f8d1696ab5eb 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/Makefile
> @@ -56,7 +56,8 @@ mlx5_core-$(CONFIG_MLX5_CLS_ACT)     += en/tc/act/act.o en/tc/act/drop.o en/tc/a
>   					en/tc/act/vlan.o en/tc/act/vlan_mangle.o en/tc/act/mpls.o \
>   					en/tc/act/mirred.o en/tc/act/mirred_nic.o \
>   					en/tc/act/ct.o en/tc/act/sample.o en/tc/act/ptype.o \
> -					en/tc/act/redirect_ingress.o en/tc/act/police.o
> +					en/tc/act/redirect_ingress.o en/tc/act/police.o \
> +					en/tc/act/rx_queue.o
>   
>   ifneq ($(CONFIG_MLX5_TC_CT),)
>   	mlx5_core-y			     += en/tc_ct.o en/tc/ct_fs_dmfs.o
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c
> index 0380a04c3691..9b5d7d5ee271 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.c
> @@ -41,6 +41,7 @@ static struct mlx5e_tc_act *tc_acts_nic[NUM_FLOW_ACTIONS] = {
>   	[FLOW_ACTION_ADD] = &mlx5e_tc_act_pedit,
>   	[FLOW_ACTION_CSUM] = &mlx5e_tc_act_csum,
>   	[FLOW_ACTION_MARK] = &mlx5e_tc_act_mark,
> +	[FLOW_ACTION_RX_QUEUE_MAPPING] = &mlx5e_tc_act_rx_queue,
>   	[FLOW_ACTION_CT] = &mlx5e_tc_act_ct,
>   };
>   
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h
> index 2e528b2c34d6..e6df5f0f27a7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/act.h
> @@ -94,6 +94,7 @@ extern struct mlx5e_tc_act mlx5e_tc_act_sample;
>   extern struct mlx5e_tc_act mlx5e_tc_act_ptype;
>   extern struct mlx5e_tc_act mlx5e_tc_act_redirect_ingress;
>   extern struct mlx5e_tc_act mlx5e_tc_act_police;
> +extern struct mlx5e_tc_act mlx5e_tc_act_rx_queue;
>   
>   struct mlx5e_tc_act *
>   mlx5e_tc_act_get(enum flow_action_id act_id,
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> new file mode 100644
> index 000000000000..23b115afe582
> --- /dev/null
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/rx_queue.c
> @@ -0,0 +1,68 @@
> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
> +
> +#include "act.h"
> +#include "en/tc_priv.h"
> +#include "en/rx_res.h"
> +
> +/* No action runs after a terminating one */
> +static bool
> +tc_act_rx_queue_is_reachable(struct flow_action *flow_action, int act_index)
> +{
> +	struct mlx5e_tc_act *tc_act;
> +	int i;
> +
> +	for (i = 0; i < act_index; i++) {
> +		tc_act = mlx5e_tc_act_get(flow_action->entries[i].id,
> +					  MLX5_FLOW_NAMESPACE_KERNEL);
> +		if (tc_act->is_terminating_action)
> +			return false;
> +	}
> +
> +	return true;
> +}
> +
> +static bool
> +tc_act_can_offload_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +			    const struct flow_action_entry *act,
> +			    int act_index,
> +			    struct mlx5_flow_attr *attr)
> +{
> +	struct net_device *netdev = parse_state->flow->priv->netdev;
> +	struct flow_action *flow_action = parse_state->flow_action;
> +	struct netlink_ext_ack *extack = parse_state->extack;
> +
> +	/* The direct TIR takes over the destination of the rule */
> +	if (!flow_action_is_last_entry(flow_action, act) ||
> +	    !tc_act_rx_queue_is_reachable(flow_action, act_index)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "RX queue mapping must be the last action and cannot follow a terminating action");
> +		return false;
> +	}
> +
> +	if (act->rx_queue >= READ_ONCE(netdev->real_num_rx_queues)) {
> +		NL_SET_ERR_MSG_MOD(extack, "RX queue index out of range");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> +static int
> +tc_act_parse_rx_queue(struct mlx5e_tc_act_parse_state *parse_state,
> +		      const struct flow_action_entry *act,
> +		      struct mlx5e_priv *priv,
> +		      struct mlx5_flow_attr *attr)
> +{
> +	attr->nic_attr->rx_tirn = mlx5e_rx_res_get_tirn_direct(priv->rx_res,
> +							       act->rx_queue);
> +	attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
> +	attr->flags |= MLX5_ATTR_FLAG_RX_QUEUE;
> +
> +	return 0;
> +}
> +
> +struct mlx5e_tc_act mlx5e_tc_act_rx_queue = {
> +	.can_offload = tc_act_can_offload_rx_queue,
> +	.parse_action = tc_act_parse_rx_queue,
> +	.is_terminating_action = true,
> +};
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 6fff9a16b28c..a9b0cbf3458f 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1270,6 +1270,10 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
>   		dest[dest_ix].type = MLX5_FLOW_DESTINATION_TYPE_TIR;
>   		dest[dest_ix].tir_num = nic_attr->hairpin_tirn;
>   		dest_ix++;
> +	} else if (attr->flags & MLX5_ATTR_FLAG_RX_QUEUE) {
> +		dest[dest_ix].type = MLX5_FLOW_DESTINATION_TYPE_TIR;
> +		dest[dest_ix].tir_num = nic_attr->rx_tirn;
> +		dest_ix++;
>   	} else if (attr->action & MLX5_FLOW_CONTEXT_ACTION_FWD_DEST) {
>   		dest[dest_ix].type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
>   		if (attr->dest_chain) {
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
> index 53b6043e33d2..f5573a1e857a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.h
> @@ -67,6 +67,7 @@ struct mlx5e_tc_update_priv {
>   struct mlx5_nic_flow_attr {
>   	u32 flow_tag;
>   	u32 hairpin_tirn;
> +	u32 rx_tirn;
>   	struct mlx5_flow_table *hairpin_ft;
>   };
>   
> @@ -117,6 +118,7 @@ enum {
>   	MLX5_ATTR_FLAG_CT            = BIT(6),
>   	MLX5_ATTR_FLAG_TERMINATING   = BIT(7),
>   	MLX5_ATTR_FLAG_MTU           = BIT(8),
> +	MLX5_ATTR_FLAG_RX_QUEUE      = BIT(9),
>   };
>   
>   /* Returns true if any of the flags that require skipping further TC/NF processing are set. */

