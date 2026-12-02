Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796198098;
	b=T2YknIbP26RH2CT6J1XX66KCbEs6IQHeO6I6jq7KFkHzxnbqKmgVG1ySo3bXUMh6Gz2e
	 xZ9R/bqZwMFJyJlCfQmHhJpt10BOpnjW+vlSTf2on07HJkAxruZpIwGb9S/0OP1kLRu7l
	 UrhvNKDbEcydlYSDzq/0pIWJ7PJ+75RoN0Kof3MedZAEIcqiTH6C3IsqMoK/CcdKF1Ui0
	 dP2Vzg1Pd6PTIX7IOWxkDur9Bc0ZN1s8nrFnONufXzrbvtJxPQIACeELmOGek0lVXc4Fb
	 w3Q61ZU/b1b336a9DmFRt1aYNbxS+GX6wl8rDvfQjkcsgP0vseGjAephmBBpmcDzhIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198098;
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
	bh=gR0i3uf4jNIm1g1AiFzQDHzYxbckOQmcXnYAznDPW6s=;
	b=2lHVe1CVXoTkTw9uhJxWDZ1GWDfPErmhe/+iyGF+bthhpD+/9lPlPvS9V8GWtbXX1q5S
	 ZsZgQiCE3u9tn2W3Z8pvUnh8XI8plGutTvSmSwUxENOu/M1tYmxmb6g1LYyBP1EJRgsZQ
	 2SZEERMLEwcpRtM8fwRyjpxulO8J4CwcMoBt/bxQ+Z7AsRaEfw50ur5ME+/ioXeQaEiOz
	 8bfpNUgnD6FGxRTBI3c3RO6tIHc3SjBc/Gu8qHltbUFLSM9d+elvk5Dy4bFSmCN+1ZnPB
	 wH8zVWe8as148mqm5aYD3aJyTehc42p8QfpIaDdrL4VHgPAB1t6sOb08T+t1OEfyZyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BWVFkv2t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D869606A31A;
	Wed,  2 Dec 2026 07:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D869606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BWVFkv2t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n/aTfbRMlRjTYqSJg++hEogNNBRFxSjePH+0ofycQGawL6IY1LA56+Ba5u9LOzBl6d33ol6a6zNhsFZ2O4kl/atHMy5rHC+S/zVzhoAZNtIAjli0bfCfhtOxaj037CIozLrBd/CKwIiBpBVq2COghFe/IigTXrlFuGcCh/VQecsVWwX7pOU7mUwR6bN8hYrKSdlIUbhywoWXq2AaR1Q7gNHtAXIcbrQgRH4e+QTJ0MaXOjrSM33XmKqM2LvE6yjbJ/WMc7Qrc4aZIN644F+lYwUaF20cpf3CGdBFMPdvWJNEPVRQVUU6xVsGMOnyWdErQiiMJz/N573FEpmDAtBv6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gR0i3uf4jNIm1g1AiFzQDHzYxbckOQmcXnYAznDPW6s=;
 b=D3qjwbb6UUTF7zMdk+6yCe7lUlkI3A0O1KCWVgLtL/A8U4vTtOq0G77VyefoLCIS5N5SLQjoTyKaIEdANYs3fbDP7wINK+gwjBVWjlGuGWokKJII+fOeCJsvpxTrzVBV1cnM8c2AO3SAtZTfxqi7bg+9aom23jDxWieMy6e9LGHsHzkVJsVuol4ko5vwZ0JhCoFi4A9E06995UqMZEAJdMAHWDWYn/3Msp6iqcVgnc5/JmRed768PeWNrrqm9tHj+ZBh7/IRsPfOIEDBBZnWkFxKDJw+8imhy+acWr2O5g6gOIN9xaRl4vW9Sf+GyglzaQtInF82LQL8zekeB7cgsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gR0i3uf4jNIm1g1AiFzQDHzYxbckOQmcXnYAznDPW6s=;
 b=BWVFkv2tPFbzGErR6EDyVzBMl5Ubtu+weYDSJzFBeUeOaag8gvXdvB5o+X8+AdBX06mOB/2zznDsNVvWrv6ud9k9f63KwlISndVvkv+/u8sKG+AVJjF1IlfE9b//TbYQ9W6HHevUjZ1NUlTsg/WDFhIuBy7x+tSVcnnqr3D1jb8/IAYL1GEVnwQMdPr1wzlTggqfsDawrUr25XLQ/GTFiEl9WLfMTE3WOjNR0DRbqGo9g1EzqyR0cICwDOzCoH9LY6ZM7gjfQOJU76lFdVjMRpYf+NGerKIZg60lFimuVXLdXwLS3dzgkCpnx7T1CjOTfq63hxck7QwEQcUFrEz3uQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by SJ1PR12MB6292.namprd12.prod.outlook.com
 (2603:10b6:a03:455::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:54:50 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 07:54:50 +0000
Message-ID: <bb3b3631-dad9-463a-836b-79576479a493@nvidia.com>
Date: Wed, 2 Dec 2026 09:54:45 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 2/2] net/mlx5: Add controller number for SF and
 ECVF phys_port_name
To: willemb@google.com, netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 cjubran@nvidia.com, cmi@nvidia.com, gal@nvidia.com,
 kees+treewide@kernel.org, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, moshe@nvidia.com, ohartoov@nvidia.com, parav@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com
References: <20261125212032.243064-3-tariqt@nvidia.com>
 <179573101472.3135.6016882066220406695@kernel.org>
 <willemb.265fe9434d38f@google.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <willemb.265fe9434d38f@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0021.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::15) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|SJ1PR12MB6292:EE_
X-MS-Office365-Filtering-Correlation-Id: 3398ea48-aa7a-4ad5-787a-08df50498ad0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|4143699003|18002099003|22082099003|10067099003|56012099006|5023799004|11063799006|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	6OAcuJJB9dAjSAzezM1g4BeHFyvW7AUn/cC2MCIBA8W9iQ5kiEc9InPxKpgdoa+dfqDjYBcP7xQ3foBmY+RCfAlnizZthKQnSXDbjUge2w+k5AcRX3HUGSQiafKlKG4KLDvWq9HeMLeA3HpW3GeCqCXAB7j6n7LKRxiHv6qaB+7jeoIy8423x1AlTSz+h9eqVXpTu+KgnEBHvD8P2s7wwNe0j4LAf7wxqM54XCePrwecQ0fyAOcW17sE8zlA4ZKD09KLaFSwQEpEi6eDbJBccPNuWh4uk9Wb1YLQWC2qXr5or6A2veLy4g9XrqUAqcRhqvc7io4/7M+KOZgqB7x6ngHEneD3ZWFqF1UBK/5DKaT0EWCKnZOiaJ74Mk1v9shJc1J04zYSGLQPPGJ4Qv3iDMtv+LHe9v1qy8vq7qi8oF0iq1tIbtVmlUNQCGxqHR96FCb+Hn2Q3v5q8WP00TlWzRCG4oJMJlldUIZy9UfUk0qPnJf7+3MHVJ23zKcIEs5uckj6RT9wiJYVamK1Ti8RjiPFUSLbXih9g/PQg6rc3T/d/+3Ob9xlVFYQWtpQDiLcMdFHq/uNC2EVdh7wIV8LxUL6YUvurBwPsCO/OowtlpayNILd8oZPkKK4BI6mOvaSh7SKyP7AqThHuwmNW2qLPj83WVzQ1IvZvAmMUDmdblk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(5023799004)(11063799006)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b1BrdFZNWkNIVm1VVVFoYVRlVmt0QzBvSkVlWGYrbjdJSzlZK1VXZHQ1U09l?=
 =?utf-8?B?VHRSRkF4NFVjWWVucnZEbEJFSUo4ZDhteEJGRGVtaXZidkxCWFVqdXhvRGtw?=
 =?utf-8?B?UUNwalFEUVo4bmJDdDBYUGFRR3l4ZDBkMXdpb2VvU0hMQ1VSS3A5all3NGlu?=
 =?utf-8?B?MG1oRVowL1BqakVBbFlPTXFtZm5ubXp6TTI0WW9hdkJEK1JzM2RpajJFWnNa?=
 =?utf-8?B?OFNjeDA0ZzhQVHM5T3hFZXYxVjJrNzk1Uk1Uall1ZEU5bFAyYmlYODhpWEZj?=
 =?utf-8?B?TTlnc21ZOHR2a0lHVVRzYzJMYjEvVExKbjhwQ2cvajRPNVBpZVpmOThBdnBn?=
 =?utf-8?B?ZlMxaU9DY0w3ZWNYNHUwSU1jYkNUYzh6Qy9lWGVjdy8wVnRmWm50UlQ3Y0RH?=
 =?utf-8?B?Z3Z2emwzWGF1aU9Dbll1YnBLNWIvZmdtdHBqM1JKVHdrdTdOWFZjSVVwc0NV?=
 =?utf-8?B?YzZnRDhUdnNTd25zK0RMQ1A4cENMU0hlNmwrN2duRk9RYWNteVVpb2l1czJa?=
 =?utf-8?B?QVEreSttWlI5K09xZ3lsd3d1Z0lsUnV6Mml0YjMrd1RzNGdnczk5SGl5ekoy?=
 =?utf-8?B?THU5N2pJM2hJbmdyeUM2S3RQcGJNbURTek5kNVJyMEptMStkL2NQTEpWek0r?=
 =?utf-8?B?c3IvdFBMSDJIZmgzZHB1U0c3VG0zR25vemR2ZC9XZGRsWVA2dkNxbUhqZ3ds?=
 =?utf-8?B?cU1lZkM2N0VRcW5jR09XdE0zUWs0RWVtL2VDVHN0Vko2RW1QVzlzakdlQkR6?=
 =?utf-8?B?MkhwSGNOQTdHdnNHTFdFdDFjaEpQMGhoWjVoLzF6ZnRvYTB2RkpGUnBZSWpm?=
 =?utf-8?B?ODVpakJrcVpVVFJSU1J5R2QwS29sK0hvZmRJSDFwWll1aFBPQk9VVUQ2SVRY?=
 =?utf-8?B?d2VyZTdaRzNzMThYS0VKRXBJT2RCb0xZaVRrZmR4OTNtY2h5b2xFcTBYeVNx?=
 =?utf-8?B?aUhHOVhKZDNOVlFySzcxdlNRc0Vjb09WVFhxMCsweE82V2p0MlloZkdYdkJs?=
 =?utf-8?B?d3Awbk9ocWJYVWVxSWF3amkzZnJhWUsyM3dzdXhlcjRVUDlycXd1MUZ5VHpD?=
 =?utf-8?B?SXp1blQvZk9hVzI5cVdNdk1wQlIvbVJObGRibVp3R3h3eG5yVjhiT3FXdUZ2?=
 =?utf-8?B?NE5rc1FPNk9wbERXbmtTblZjYlB4VDJnSmJRdWhMbXFrY2l5THNDUU0wUGpK?=
 =?utf-8?B?U3V6Y1l5SjRzTC9YNmYrRWhNd3NyVDBOYkRuV1U1bzlEQ0x5WlhuWkl3Q1JJ?=
 =?utf-8?B?dmk5QTFDMi9YR1Z6bExoaHZtN2k5SDYyY05oSXlxVEF4WTFLaXpnSlRoektY?=
 =?utf-8?B?eHlxb3Z0cHp4M3UrNEwwRkRtVUdRUWlvaXBtV2tnYmd3dkx4ME1mQVM3TUZM?=
 =?utf-8?B?LzkzZnlPSE15QzliQ2dHa0FJNm9pQUlwZHFnNlAzWU9VcTJpK01wM00xTXJH?=
 =?utf-8?B?Um5sNEtyYnB1RCt1WlREVG1kSnNjK1QzbFZYcUlCUStsb2NqUENuS3pCVXRQ?=
 =?utf-8?B?bjhNT3lCZWdxVmhNYmw3a0dMeVR1V2xMNzhMMk0wV1VqNVFCTjBpTTFTbWJu?=
 =?utf-8?B?ZmhtZ0w3V2w2QUVSOGJXZkpkUUR1Y0xZb2ljL3ZIQlpmeGhNQm9VUE1teG1U?=
 =?utf-8?B?N0RqVklkZTVKeFFPSDh1NThzbEtQRElBYkhkSUJDd04yVnMra2luZjZkYVBu?=
 =?utf-8?B?M1QxRUFldFdlQlM4OXhWcjBMNlRvS054UnQ0ZkJKY2xJc2k3K2ZNN2JBNXdr?=
 =?utf-8?B?UjJsUDJVY3gyeE9laWJOSTZHMzJuRWVnbjVTTEFsdGJYZVFGUFZuMTZNLy84?=
 =?utf-8?B?d0RteEVGSGRjTHVMTVRsZ3RpUEFXQjN6ZitWNmNkMDB2VkxuMTV1SWY1d0dx?=
 =?utf-8?B?OTJHbFp6UktKMlN0SDZEZEdOMTAwWjd1V1BXY0xxMHRhNlZnZjBlRXR4clU3?=
 =?utf-8?B?a2QwZStNbWxISFRLaVczbDA2OTcrTFVxTkY2MU0vakJkNzdCdFFGVEVQYmpB?=
 =?utf-8?B?YXhZVkNLYThkbmk0ekxUQitKdzdKeTJzK2pCUi9CcXA1bTRyMTZPcDVKUlY0?=
 =?utf-8?B?SkcrQmVkVDY1ODZrQnNrSGN4QmNRY1FoVkNHMUhkUEd6WEVyNzByNjMxT3VU?=
 =?utf-8?B?Y2k3WVl4SEI4NHZjWndYS2J5b1A5RXJ5bWpZL2NnUTMyVnFWT29SbW1MNGNv?=
 =?utf-8?B?VGhtSDRWWm1Cb1JHcVRQbVo3TVR1ZW9NejFnbklqVVcwRXBBSUwzYWFoS3lR?=
 =?utf-8?B?aVQ1d21pMk8zUXoxMG5lWHA0Sk1iWXE5aUFXZVV3TE1SVDVGbEhCelJTUTY4?=
 =?utf-8?B?d2dmK29aeXBVeG54R3Z2OCtxSmFoRVF4cU1pbjBYRkhPRlRjdytpdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3398ea48-aa7a-4ad5-787a-08df50498ad0
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:54:50.3547
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ppyx+3Ou0+5wBwHhCD8M7wITy+RGJQoJQLLhfp3eHH7gIeqqGfqvqfv1ThNbm1SJlDTIp81xyqN5yCzBZlXxuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6292



On 02/12/2026 5:51, willemb@google.com wrote:
> netdev-bot+sashiko@ wrote:
>> Thank you for your contribution! Sashiko AI review found 6 potential
>> issue(s) to consider.
> 
>> Critical: 0 · High: 1 · Medium: 5 · Low: 0
> 
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let 
>> patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your 
>> reply
>> (one such reply per series is enough).
> 
>> - [High] The controller prefix only reaches devlink ports created while
>>    the shared FDB is active, so phys_port_names can still collide.
>> - [Medium] The SF-add validators disagree on what the 'self controller'
>>    is.
>> - [Medium] Local SFs on the non-master link now carry a non-zero
>>    sf->controller (phys_port_cnum, via mlx5_sf_get_self_controller() ->…
>> - [Medium] Nothing serialises esw_funcs->phys_port_cnum between its
>>    writers and the devlink SF port_new readers.
>> - [Medium] mlx5_esw_sf_controller_to_pfnum_valid() now accepts any
>>    satellite PF whose (host_number+1, pf_num) matches the request.
>> - [Medium] The patch gives the self PF controller_num = QUERY_PF
>>    host_number + 1.
> 
> Please respond to these findings.

pw-bot: cr

