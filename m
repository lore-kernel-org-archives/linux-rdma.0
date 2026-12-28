Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443496;
	b=fQ9IFPCxN8hyWeTqjYRcBoqgqMEj9HWEiCc0DK2k4IRuUYKByqil9mkf1OkKUp+810jK
	 R3tSPln8DRDLdzJngFb2uZWMpb9zlm8k2JyZ6yOrvROC45PDQosQAcMRDFiyOCdezoJYx
	 X6kmkzdhlED3YzNk4tCjB/ZSQlU6FNdwiumtmQCABuJYd+tYnB1YnWGSUQgmfkmd2lmuk
	 ovSEBgXua/iHe54WT+WwYkeGwE0MUEEGuX8Dw2hiZQ8ZO0Sb6oKrtOMhIt/QzdLW5qKMx
	 meEnImBk5UaI/8MaFFLtkYNesAgIKfWVHOvWknCk6Vu/fveaeN4l8Uh9f+8KChtvvvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443496;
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
	bh=zIjcp6T2vRF++oSbAMhj4r5pBgMRr7+o3Z43uwWe8cA=;
	b=wW+XHSbFZlD/SKvMtpFeMlIzwjXvhd4Lpxcd5JusTESBb8lm5Yr9SRW5qNhgFPM+U57D
	 nA/qXTKyS+6Caz8D5k+hGRyT0TLHS9m36hXN3HIStpAY/TmhwoGmyBMtUMygFISGQckvX
	 pc8veF5o67YpY7vUwiDcFe675DvLe9fcrnHuaqe4vxXMFlP2X2lH4LGPkryhV8z49UWTt
	 SpH1NxDh6YAXs4chjGhOEr8gVHxZCDM0spmJpzUI5Ign/AEdIOJifhkiMUfT2/Q6FOARp
	 3hUOAtf2slrGJhCUF0PLwt6OR7D4ZN8Doh22l42por2gKzx8q5MZ8URndBZGOqVH2YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UYmfkHL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.24
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012024.outbound.protection.outlook.com [40.93.195.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E212E606A31F;
	Mon, 28 Dec 2026 07:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E212E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UYmfkHL0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KTI6LXe3I4Woyv0FHpN+cxkxJp+kET9ECVkHFmfZnlHUqqxnpjmkgqw/c/FlFcuQqKyQFAbvevTpeTIszdWIIp+D1v0Iy0kaJ/VT+Ggc8ASK2jEkz9lFVRE2uoKtj5Ue97ernTrBm/b3GWrzAwLc4hkXPwiqOsmpahw1KfbfW70hZZPK3cO+Wx8L5MWKSE09qvUlulV2zyh1l10el1tM2itsrgxVVE8X4JWeg/KBEroxsBkw0vFgngPJexaaRXi3MVc1q2MUmXdMevySC5tzcZIoEhu7rKWQKk2RY7cqwnR/diNGWK+tiDPEy/3vSpD3p2sSW0wdyy9hwX0LtWghsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zIjcp6T2vRF++oSbAMhj4r5pBgMRr7+o3Z43uwWe8cA=;
 b=NrMhuIsy26APo1dwY8DnFuQBNray/F0DF7rlw84e4+N4c0yuLbvdEFa8z2tpqytriTsmXn4WpXzboC5lsJeKFpi/WHeNKWXWH6A50LnrJr2Zds5CrZ7+2h3NTg1a0LUIMl86NTWkFaJp3/pPjzqGPUqQQpDd8Ez1kc/IgcY8kJueXfC9yaUMAKxV2g9hxJTnuMVfHMpE4fl6dT4VbHfbQnY+N0+LactByrykKGUKAfQ90goLtYYoP7zV+6+AXCm9VeKo1z9LebRcE4Eg6BFDfUILkVDEOn0RCtRoht+ejkvrCk4mV4OfDumQihiznuAzrnH8wrAndJMmidS/aOokrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zIjcp6T2vRF++oSbAMhj4r5pBgMRr7+o3Z43uwWe8cA=;
 b=UYmfkHL0O5fwFBV2FQ8Spy3zO8t59VxyGUJrK6JqyyhSP8J8FmUZ2dpTHZReCMcRGr7HSM0WuyAp+7KcxvDj3xZSiWNIht6kmT7wEdnULFpg6I5+tpOg75ID1zg8CbCGgdDn83ZaOs3MaDE4w3K+Ve28WBjaef0VHj48V2v4zuRTjnT49VXjER4OskfJhoDB7woGWeycqedlG0L/YF5FhITyO91bcEEsogYRYSPRed7u5LBrov/RNqw0VA61rpeL90KNyJId9qUt8t6G0PIp10umg100yR+Kfps3F8Ff+oRhufvzdlzz1lyVkYnuh2hz0bkcBjehBflbWo81nX7OBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5962.namprd12.prod.outlook.com (2603:10b6:8:69::7) by
 LV2PR12MB6016.namprd12.prod.outlook.com (2603:10b6:408:14e::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 07:38:13 +0000
Received: from DM4PR12MB5962.namprd12.prod.outlook.com
 ([fe80::4de8:7f1b:dcac:1e46]) by DM4PR12MB5962.namprd12.prod.outlook.com
 ([fe80::4de8:7f1b:dcac:1e46%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:38:12 +0000
Message-ID: <26587e06-8baf-462c-bc52-a254e284b249@nvidia.com>
Date: Mon, 28 Dec 2026 09:38:01 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5: Serialize final devcom component put with
 lookup
To: Jaeyeong Lee <lee@jaeyeong.cc>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
Content-Language: en-US
From: Shay Drori <shayd@nvidia.com>
In-Reply-To: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To DM4PR12MB5962.namprd12.prod.outlook.com
 (2603:10b6:8:69::7)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5962:EE_|LV2PR12MB6016:EE_
X-MS-Office365-Filtering-Correlation-Id: 1104968c-3df4-4c49-3692-08df64b586e2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|261223233116899003|376014|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	EDOEd9lBkipRP/Ki1sWyj/OulrlzNkYdwEdV3swsYoIUAnaXDrzwIhlcvclfFi4Ox0b6UuPZtjOm3IDFWjf6t60/J96pNlqBTBppoa6kh6S/m2Kx+93IEWfm5FiDxaChdCLU6DmV29pVjYi/6X0/CuaK+felNaO/yjWuQ8dRKVo4ji/PW9It4Gf3f6tfX5khSkhLlmRACxlJW5Qzi+Hoih+9xQrUYXPUW0AG9zbsWorVe7mTc4LyNPxyfSh6ATMkobS1Oh6skeTplHli1Qz0ZMzk78W0FDgFhhHR9tkGqtMYfk0YJW5XEr5BfRdzPdzI9MIF4k+DzhYNDGafYs7bfmFiUhNZTQj5+cUYE0vlU3Lpy5r4JoWPppWuToBkBb4PFY99SCbISf+l+aBVGA+cX3Z1Mjb33muoSiPz/CkEuFzq+n1ZOa7m3WwEikMl9tBoNYtdJha0FFgd1UsHYALgq8bW2ay83uy4B1d2RMuflNKS8EDyViL3a8M9FEA5jsVAuv6kIzuGDWWQuXTlZzy+WAG9Xq4PgMyddkCaNUIUShGLm2XqWCDroaropysART7JenbbujrU1bAqQWwoNqGM4nqYVHR0Xn8rL59XPx5LusIheA8xG5NUJrondMtiaTdEAP3YAIxQgS6Ul5NnGzU42tDs7+VpMfQe0NVhVjbfuJk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5962.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(261223233116899003)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SklwRG9MZlVyRllaVHpsalBQc1RwdFBmbnpDR2l0MHRqNlA5RmdJNnU2bTVp?=
 =?utf-8?B?TXgvVjdaaWNSbTJjcG5PalFLSXFBamNJV2cvU3EwRlNybEUyMldiTjltZ0wy?=
 =?utf-8?B?a2dMUC9iUU9lcEtXU1RRUmhiWDNJenFMUFUxbTRsNlY2R3JtRUFjWHo4VU1Q?=
 =?utf-8?B?eGxDRWRXeEk5S3NsUmErTnFTUWU0SWdrc3hHZ3ZVdFhudU80OVl5Tk1Ld3dm?=
 =?utf-8?B?c3BRajk0bk4xRjJ0OURMVUEwbFNLM0ZaZjRPS0s3RUJhbmJpUmNyQXJYZ2ZB?=
 =?utf-8?B?UE5kazdhQzd0ejNvOHVNemNuTUJrVlY4WmFVcWJyK0M5L2grWDF3ZGxXOFYw?=
 =?utf-8?B?RHJyQlRIZndkRitaWTRRaTNPM1ovSWdJL3dlcjhxa0UxV243VWlHWXF4SDNL?=
 =?utf-8?B?bWZaeVJOSmhlbThNNUFwMk5ha0NHYU5CMktPRkZuL25ndWh2a25KYVY5Yitz?=
 =?utf-8?B?c1VyYm1PRmhzcjczM0ZrM0xFckM4b1JLZm93WUlFMHJrcHNIdEEzQ0NtM3lH?=
 =?utf-8?B?Q3NaVjR5bHFtUmg2bDRJSFV3K09HemttL3l0L1RBaVg5cjl1RlZRRjRrRjMv?=
 =?utf-8?B?a1FGVjJJWnB5K0pqSUhBWFFLWmZ6dElsMnUvN2pLZkRScE9FWlRvN2Yzc2wy?=
 =?utf-8?B?WE90RXd4NHpkQnVFUjM0S01nNkd6VkpxdG9Dek9pbGtEaTVXQ1lRNTdnVkRq?=
 =?utf-8?B?YlA3TjR0Uk4vQU1DZnR1enp2Ukk1VHRTS1N0eklzbFQzODZqL2NacTZVL2VD?=
 =?utf-8?B?NzFvQVh2Q1BKZm9IVStYYXBzOGxWbEV6S0hqRDlOdjYrNURyM29MeTRqaXlw?=
 =?utf-8?B?bVdPN0VacFhRcG5CaXg0dmhFNUM2Ryt0eWtlcHkxUEl5dTBrSkdUSW15ZWIz?=
 =?utf-8?B?SG1WWFRSUFZkdWJxZlNBTUpReWpRS2E0RkpZNjJXZ3Myb21UWnM5N2JsYk42?=
 =?utf-8?B?NmJHaGFpa2R3RG5lNXlCQm5KbEhXUWQ5ekhOV3hJNjJUVW5kVjRlQTZLQS84?=
 =?utf-8?B?dllXcXZCY3pDT25yajZ3OW1aSjRHMDRZVzByUysydTR1STFMM2Njek5LdkpX?=
 =?utf-8?B?WXRNTEgyTW1DaXpIbWtKTmlFWkFESnlZVUpZdGhvUTNmUVpVVjhMak9BM0Vz?=
 =?utf-8?B?T0Z4OVZsMnVhZTJPbHVvR0JERHNVSTdVMjk5WjQvZXdvVUlGRS9YelR2STVs?=
 =?utf-8?B?S21KUHRPbXVxSVhGZjhGbHJoOVV6dU51K2E5RHpWSU9oYktFY3FQSnBJNkN3?=
 =?utf-8?B?aE81aFlUdEZsQzNaNHl3VTJ4ZXkxdDI0Q1lCek9SSE5MUEVQbzdZbUo5Yk90?=
 =?utf-8?B?WGhnWFFFRHl1bTVzQUVwYW9oVWpzbktFWCtMSVc2WHVEK3NPNFUyanc4Rm5W?=
 =?utf-8?B?MTJqRVBNOUJBNFdHcjFnbVpQeEczRytMYk9yRHZmekZaVnRSTUdkWDZJRE9E?=
 =?utf-8?B?cWpOMjZUSHpwNTRkK2NUbUYzbjhZYm5BSzFDQVRGYVJiY0h2WXFKYVkyNUl0?=
 =?utf-8?B?MzJEYWVtRmNMdVhLMUprRU9NY1AyNHVrR0l5SmtHUTk4ODNyRlpUNHZvNXFT?=
 =?utf-8?B?WDR3S24ydnNuVmxHTlVGZDlVY3FGbVFYZTRSVnlkSXJaSC9SYWJiWmxnaFdt?=
 =?utf-8?B?WmRvQnJIMHF6dlIwZFlJOFcwZllWdk5JdmR1VG0xdWlwa3prenlnZXhxR2Jh?=
 =?utf-8?B?Zy9zRjJSU2dpcXRGVzk5enp0ZHJQRXVYTXRVZGZWdlJuS1E3SFFOb3QzRGxX?=
 =?utf-8?B?MVl5RGlPeExUL0ZxN0xwMXNmVTUzWC9vMkVEbmNDYlo5aWlpeGpxNnFNQXFa?=
 =?utf-8?B?dHYrSVdsaStIR1Zuck1iRnhPcjd1S0g1UXRxYUJoRi9HeXdJa0ZMdXdBK0pM?=
 =?utf-8?B?Q3BKV1oySVFYbGhsdnlNMTdacXczRFpqZnk5anU0VzFyVVIyd0pmL0YxSGtY?=
 =?utf-8?B?N1dhb1hQb1FZMzI2Q2hzM09jVmpzdmtTdGFhZUNxdkJRajJLOW9vTGRvMGMr?=
 =?utf-8?B?bEwyaElYd2VzY1lwckZLUHJ6OFZZd1Y0MVZ1YzMvOEFnZW90RWxQR25BZmJj?=
 =?utf-8?B?YW45Q2VrL0Z2TVRIbU5vZkZlMFp1UFIwbWphcXgzVnBGc2tGR0pZZGxkaU1j?=
 =?utf-8?B?NW9RRlNaRDN4U3pJaXFKVGxmSlNQUDVkdVZPMTVDd1VXQ3lLcnFXd1Q0VW5H?=
 =?utf-8?B?UGdZakFOT0ZmelJjVlZhejhmcWNVdnIwelUzdlVINVNUREFMaHdKUTVmSWtG?=
 =?utf-8?B?VUpTNkpIM3FRMzlmNDE3SmxuSjd5TFFFcUQ3NVp3SktzTzFObGVGcmNtZXhy?=
 =?utf-8?Q?z9ORKT7quSnx1VmYZT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1104968c-3df4-4c49-3692-08df64b586e2
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5962.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:38:12.5927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6CHap5rZEEbz5gCoqGhww9KX87WxmsrwrlFeYFKbdsvvnSQ24/CMKhyGzkZLGbEr9Lis3waTtYhiD5BdGFGqHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB6016


On 27/12/2026 9:32, Jaeyeong Lee wrote:
> External email: Use caution opening links or attachments
>
>
> A devcom component can reach a zero reference count before its release
> callback takes comp_list_lock and removes it from the global list.
> Registration can find that component in the meantime and increment its
> zero reference count. The release callback can subsequently free an
> object that the new registration is using.
>
> Use kref_put_mutex() for both component put sites, including the
> registration allocation-failure path. The final decrement and list
> removal are then serialized with lookup and kref_get() under
> comp_list_lock. The release callback receives the mutex held and
> continues to release it after unlinking the component.
>
> This issue was found with static analysis.

thanks for the patch.
AFAIU, using kref_get_unless_zero() in devcom_component_get()
will have the same affect and is simpler.

Something like:

                           if (handler == comp->handler) {
   -                               kref_get(&comp->ref);
   +                               if (!kref_get_unless_zero(&comp->ref))
   +                                       continue;
                                   return comp;
                           }

can you change it?

>
> Fixes: 88d162b47981 ("net/mlx5: Devcom, Infrastructure changes")
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
> ---
> LLM assistance was used for the patch and commit message.
>
>   drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> index aed9e2a..a70011d 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
> @@ -146,7 +146,6 @@ mlx5_devcom_comp_release(struct kref *ref)
>   {
>          struct mlx5_devcom_comp *comp = container_of(ref, struct mlx5_devcom_comp, ref);
>
> -       mutex_lock(&comp_list_lock);
>          list_del(&comp->comp_list);
>          mutex_unlock(&comp_list_lock);
>          lockdep_unregister_key(&comp->lock_key);
> @@ -189,7 +188,7 @@ devcom_free_comp_dev(struct mlx5_devcom_comp_dev *devcom)
>
>          kref_put(&devcom->devc->ref, mlx5_devcom_dev_release);
>          kfree(devcom);
> -       kref_put(&comp->ref, mlx5_devcom_comp_release);
> +       kref_put_mutex(&comp->ref, mlx5_devcom_comp_release, &comp_list_lock);
>   }
>
>   static bool
> @@ -266,7 +265,8 @@ mlx5_devcom_register_component(struct mlx5_devcom_dev *devc,
>
>          devcom = devcom_alloc_comp_dev(devc, comp, data);
>          if (!devcom)
> -               kref_put(&comp->ref, mlx5_devcom_comp_release);
> +               kref_put_mutex(&comp->ref, mlx5_devcom_comp_release,
> +                              &comp_list_lock);
>
>          return devcom;
>
>
>
