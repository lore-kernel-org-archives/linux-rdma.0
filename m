Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281367;
	b=e4LDDxIwpayH59e0VlN4Hcyuc7Cbfq2c66Y+eC6SkhvKLJOayox10JCOL/9/pRXSmrHX
	 1I4bejkRViZFdYrR20RAk8No/cuEcqjTVxrLBOlZtG2bMx9vO+3ozJcXTjvES1iNhY/Bo
	 TqWUFBrWgCO5S1kYo+nYsbumrvA+CPfyL1+Em60y5fl8CywkvMs9Hx1b77wwF3HNCLnlO
	 uitO4C9QyUAm3BBNmgQ9oclvvdhbR9w9GQkR8Fwg3JPaxN6T+BQIiwc7km5rPP5aa21cF
	 CFoN/Gd18anjBWSkdMzRSHkbyPBZTocI6TZDxONj3qZoS7EqrLQu+CNWJHz6kP6UWvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281367;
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
	bh=HIobLGCed/Re4v4srGxSsYd6RF6tK0dVqMG+9EhLve0=;
	b=ac+j28iuoyAritBUU2blo41ru6WcibwAXV01X9Yz/cjFSKY90ZrorYFKwGxw8t58xboF
	 OURRjOmkrhZN2cIQrpcPsMnH5ANS4xIUwC5gNctlWDXgJoqyaU6MD2EMD60qxrBpVWsNl
	 rb4+u/EVBZSm59Ttok9/rSexPhkthP5Cx+aBvBx2gcX4R3Vxf4KEsrQma9ojw1E9KKwFd
	 VpBHtLpfaSPHnbWtjwi2xE6ZGsGs3Mvy8IrCfIMKxbjlI1J6itQYTU2yEX5RfXXx/8Rkg
	 tKXURJzXC65AermHsaGWcwzsjajGwcR9nPvcxROZXvN5TMF9WXMsy0JWzqzw/rtmRmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mk6f83QA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.64
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010064.outbound.protection.outlook.com [52.101.193.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FB6606A32F;
	Thu,  3 Dec 2026 07:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mk6f83QA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N0uCXM3Befa9JKGkRRUGbHeEVkVCX3RI3lzZ4R0vXhKEmj/Ko5ojLiyf0EIAyNt00wpI7muYKgFmKNT8CnVx3sZrTo6hrxR6hQn4RYzLKwFtelwJOdXiOky85dpm3VVlD0wXnGoTKgrus9QY4ba0HJx3TIz+11WjZi4tXPTqrsFyVknJIPpjL+40GRyg9YuaGhDxuNgNCtGKsNhI9T/v9e1zTyfX24JahXT3y9EjSc+9dWsGIkjMtOyJYEU8b1Y0/lHQZcA/HomgKCKjNPtQ7MqtDFGFQpG/p4+nBDyzxppzuOwdAaKOyaHS2+WwZaJ8hdMmLYoA9Jb/02OVa9Dlwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HIobLGCed/Re4v4srGxSsYd6RF6tK0dVqMG+9EhLve0=;
 b=W+Bn+sUm7wKsHDBOEgwnTGeqs1bCJhDZd+xvgMpTp7NfMKJE24oGU2BACtsuw7XE3l8vsidH/sb7PRtMx7mRXngF+mjL2jx1foyhjiVS3h181RRZpnE4dRxT8wevejIkjEposxACVB0V3YQmRT8W/VYZl7PwSZbYAWg4LRenetE0YCEtQJ6Ju3CnoLi0h44dxuDy+awiHAW66IXMVqnSfSVat8V0OMnHcvQ1etgM5DPhSP7pXVK/RB26pB5W+GS37yRtyJHKGnO6ClXBjoEm4LsgrvXyBKZwtuk5eRMKH/JT4U8iuXUSyCxjLtgTv+e7/4q12msacWhQp0CidUED1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HIobLGCed/Re4v4srGxSsYd6RF6tK0dVqMG+9EhLve0=;
 b=mk6f83QAEEYrHqV3xpRxGZSw8XpChMTmqrzG1nnNlbnQpkDvHn6Vy1L5DJnNarHP5oLOOdgGg0TJ2ixsWO+aA1o+xR2HbFObjrpEiZkoSfT4/CYvjXcStIiZ4zh6dVCITUJOvuDtNsRIB9/567lrd+YBKzV24Vcx9pYaX+BChEY5+27WIRAUf8uHy//HD7hGTOpUfUDanBZd3OZ9/v2u/legv7nEBpHxNIZZu5baNI93cnFTNhL4Bi/4U/Dmy//JgCe8cArRR1+Flh05MkE5sDlVgdH836/YTMNHzwOOTcAj5b7khSEuf+VJXi0cNr2ttUvtvoLPLap/v2jbuwVeig==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by SN7PR12MB8147.namprd12.prod.outlook.com
 (2603:10b6:806:32e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:02:31 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 07:02:31 +0000
Message-ID: <04a22d8c-3410-4108-81e1-5edf381767ba@nvidia.com>
Date: Thu, 3 Dec 2026 09:02:27 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5: SF, remove probed SF devices when arming
 vhca events fails
To: Shay Drori <shayd@nvidia.com>, Changyul Lee <lcy8047@gmail.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Parav Pandit <parav@nvidia.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117031141.1720619-1-lcy8047@gmail.com>
 <63027688-545c-4f89-80db-268b763e77ce@nvidia.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <63027688-545c-4f89-80db-268b763e77ce@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0010.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::8)
 To IA4PR12MB932075.namprd12.prod.outlook.com (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|SN7PR12MB8147:EE_
X-MS-Office365-Filtering-Correlation-Id: 69ca0228-c968-4340-5d0e-08df510b6634
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|5023799004|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	MmhK631o9bSdUOXEOTXYhCfbXu8t3o6lOQjQRv92vD6byB8Ge4VLUfBaj1A6FwuocnttqoPxkFMTUIC19Ojs55bHAw32r9TlRu1QSuwWnrowbco3h0xPU7UHc3ZTnfaE38WaKksg2Hkg9UbDK+WVDd02UgL9QWJ2eIaeWiEuSaHBfE3FkedGDSvCzA3wr5hf+XNZuJJsxhfH2xF20FxULkIkoD9PF7CkzaXIBUv/eWCqcu8Xc/ibmv9KaLdZvl2WQdeVI3PdbeIMtIW+P6ZAm9jhjOaomcTJAClS14nFdKbDMK+Igvp6Yoagk9QDSJSn7o/HsUV6dbCFFNyf8zn4HlFS38g33BBsyp+kKuIagxpUiGmMWtMIU+76VMfNcCDSBYa9uo17rIiVlv2Phk7ispdn2Qq6EGJpiLvtDtBUkK9icuuhvI85ZyBcJMe0OJ1Dfqxr/LOI42cdlc+hbgyrmgViK203T3kGwMyEIBPvhP4WTvmtDcK37oG7BmKEihpUwRW5ymXNdqay3hFvuZfQAFqlFOrq81PJ2tfAZZkgPgb00zi3hrZb+B691BQGadmnb9W5IH99DQCS278qTS+DVJRqOeOTf3G7TUK4Cnl/peQcG4DgBaXVkC4WseYFkOrOhMEYjhbww01+IRIv3JECxXlarWonHYAlLxHud0ohukc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(5023799004)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z2R3VDFxYjNnWkViQUVwdjlKRGhVVE04TCtPT2RBalcwckdTankydFhnWUJ6?=
 =?utf-8?B?TndJUXYwWHI4b3R6Kzh1b3dVbVhFaWFLdVh5VTFMemFBOGJqMGNsVVY5Q0Jz?=
 =?utf-8?B?SWdJUGF4WnhJbW8rMkF0SWoxcDlkQzEyeG9kUWpNS3BoNmRDaWZWRkQ2Nmgx?=
 =?utf-8?B?ZlJac3hWUUxPMk5zN0Jab3Ercm9TOURiWm5qSU9qenV3eEpubHM3amd3Y0RH?=
 =?utf-8?B?cXdtN1VvNFZxTkZOdmdrMlA2UzJCZWJUaHgwZzljUm03YU9VNytHdHplNEd0?=
 =?utf-8?B?Nm4zWjMrTFRFc25VV1pQT092RUlqd3U5a2ZZQnlneitocFR6VG9vU2Nmd1I4?=
 =?utf-8?B?RkR1M3lkd2lWL2QraDliMXYyN3d6Tmw5UVE4YjZNUGc5RzBrdFgvazU1cGdQ?=
 =?utf-8?B?bVh3YkhPYWh1N1R5YlphZ3I0QlZXdStGdnVTL1BZVXFCbnNDZUc4QWtJZmdS?=
 =?utf-8?B?VEoyNFhnRldVejNRbG9ZYzMzRzVtdSs3N3h2bkZ5b0FVVG1qSFpjUVVGMWx2?=
 =?utf-8?B?a2hEZkhsS0g4ZkdqTFVwYlBkZU0xd3RMOVZEYUw5Q205VkQwTEo3T1NFSjhW?=
 =?utf-8?B?RFc1QytUV0xFbXZKcHZjZEsvZHkvMUlaVmx5WVFSN21ueG1Sei96QndzcVVs?=
 =?utf-8?B?cHFxRFVURkhkNDhGVnhuQ1NWQTg5NitLKy9EZkJWdkxnYldJTTJydXRQOGxj?=
 =?utf-8?B?RkxLQSt0OUhLcW5BdnNVZ3ZCNG5FYXExV3Z6ZFhBSnBqTklYcWNSbHprZ3lz?=
 =?utf-8?B?TnRNL1NBZlh0ZXlUYVQwek9lTGo3Rm9qYThkUDhuZ1ZvaFBaT2xJMms5TDJl?=
 =?utf-8?B?UEZ0UmN5Y2xwT2JjZ09zemdBd3VnSGlkT3lLcHBDMmNDaFhZWkpqVkNsaW5J?=
 =?utf-8?B?SUVkUkIvY1l4UVZIYTFlQmhLZ2NnNXk3ZjBBbGViTC95OGt5Y095cExYR1Jo?=
 =?utf-8?B?S3lkc3FqeDVYUGVBci8xQVdUY0RML1RnUU9WOU5sdnNJQzAzN21LbGxVUjdv?=
 =?utf-8?B?V0wxM0hXa25JS29OdE81b2hJUXdlUEZYbFpoT1lzNXZESlgyRTZjdWcwN2d2?=
 =?utf-8?B?N2ljRTVuTytQQ0ZIRXVtNSs0UnAwcWw3azhTTGdKS0k4Vk9uUWh2MkhDUERh?=
 =?utf-8?B?cnpRanpnNzltV09vKzBUbkNkY2pTWUl5eHVLbXYvWXB0N2N6dnl1WmpzanBP?=
 =?utf-8?B?aldwd0xrYjZ2eEVZdnJ4Vnl2QnVhczNqOUR5NFpaZnlXTGJvbmdmaUdQNzZi?=
 =?utf-8?B?cE1ZVS9wcXlZU1c2anptbENBaTErRkUrcVBTZEs0TExCRWdaZVg5L2tOMUtB?=
 =?utf-8?B?dU5PQXh3TEQrMkt3TzBsTDRNL212R25sa3RnTXN3b1krMkxxMnVDMVRyTHla?=
 =?utf-8?B?bHRBdnhzZnVPZWtwcngwb1pER1JqTGhueG1jYlNkUnFtamxVUWVWVzhTakND?=
 =?utf-8?B?ZDFveEtJOHBDL3g2SUgrRHd6Ukkxb05WWjVDQ0hHcysxaWg3a3oza08yS3VD?=
 =?utf-8?B?NDE1dXNTdkZHNXFHaVRndjFzVDh0RlZuMnlxNXFOZkJYbVR3RElsdndWTnpx?=
 =?utf-8?B?azFGTDBxbWo1WitUbVZiYlluaGpDeFplUnhWeVF3cGFZZTR3VXpyWkRJY21m?=
 =?utf-8?B?MzZ1eXN1ZnlFSTBxcWFEUlpWMmpuRENBWlhYcTR0bzhUZlZvZ1Baa09vekN2?=
 =?utf-8?B?VjUvZkovRnVBRHZSNnRFcVltMVJ5ZXN3VmVaZFg5aUdDVjByOFpUSWRLSytz?=
 =?utf-8?B?cjJiNSs3aUhQVnYyUldrZnJNODVQWkZFdHdLRUpCSlJHYlYrQmRXTDJXOTVq?=
 =?utf-8?B?RWhTcXhhaVdtNyswL0ZsQ0lXUmFLTzh0U3lSditUY0I3WlhSK09PUmdFL29S?=
 =?utf-8?B?OXMySnZ0M1VwUStuOU51WmpIMy83UjBYYzRUVVgvMXBnSkIxR0lmK0pKWXJl?=
 =?utf-8?B?dkhxVm9MSG9WT1ZTb3JzbEgxcVdqYm1CWExRelFXL1dGUVhYSFordTZxMzhY?=
 =?utf-8?B?dkVmSnYwYW5Nbk5VM3Q4U3dOYWJxZytGTkZ1KzlCd29JcUN5VStuaUJYQytY?=
 =?utf-8?B?TXAyOE9xbkxlS2xlUEVrL09Fc1pjdUhnVHRGMDcrVU5yczgzU2FmclhyMm1m?=
 =?utf-8?B?c1Fud1h5clZwNUN5dEtBRklWdmtmRGltU1FSUW9ZQ0x5RkJrTjIxZG5wcnNX?=
 =?utf-8?B?V011dEcxT3B3U2R6TmpscjVXbTlXOUZxU0FybFA2OU92UTVGV2ROanViYkxq?=
 =?utf-8?B?VUdTM0MvYUFnWEJpYTNxVjVvVHk1aTg1YytZd0F3Nld5c0Fubmc2TmdvMFVO?=
 =?utf-8?B?OG5KNEN5WFpIblF5Q2ZiVXBUZlhWeEQ2S1ZrSDNLQm9JaHFvM2JNdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69ca0228-c968-4340-5d0e-08df510b6634
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:02:31.3168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EiCzskyc/0re8qT5JrzWarbHkmMICGiHkxXaMlBIIDFZ1sgnpNJvgUJD5KXRS83YUvBVHDBm1F6610qAR+//iA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8147



On 25/11/2026 10:10, Shay Drori wrote:
> 
> 
> On 17/11/2026 5:11, Changyul Lee wrote:
>> External email: Use caution opening links or attachments
>>
>>
>> mlx5_sf_dev_table_create() queues work that probes the SFs which are
>> already active, and then arms the vhca state events. If arming fails,
>> the arm_err path stops and flushes that work and frees the table, but
>> the SF devices that the work already added stay on the auxiliary bus
>> and in table->devices. dev->priv.sf_dev_table is set to NULL, so
>> mlx5_sf_dev_table_destroy() returns early later and nothing removes
>> them, while they keep pointing at the parent mlx5_core_dev.
> 
> Hi, sorry for the late response...
> 
> once an SF is armed, the DPU can activate it and the event handler
> probes it, so arm_err has needed this since SF aux devices were added.
> Please re-spin with:
> 
>    Fixes: 90d010b8634b ("net/mlx5: SF, Add auxiliary device support")
> 
> and adjust the commit message accordingly. With that:
> Reviewed-by: Shay Drory <shayd@nvidia.com>
> 
> P.S.: the race pointed by sashiko is pre-existing and should be handle
> in different fix
> 
pw-bot: cr

