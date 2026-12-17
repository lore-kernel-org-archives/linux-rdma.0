Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797499186;
	b=ob1qJ6F1ZGbr6tGNUBIpvgy87SwaF4o00mjpWZ0L7Z9J8q+XXVZvZYkFvgL1vW+sBuP+
	 oJYmvqPQ4JlhK1NzxFTekF938ZIACEe2bTATX2FpwtmVX7iYTLPnDNglXALR6L97ojshZ
	 Ir0XhgZzmKnE+RCIRATsVb+hFJMzTHOJ/vfzqDlllXKMtC7kjIdKbyo4IYeb6v0X3uibz
	 w4RzX6YP8MdxkgpSFPb6rknd/vDsWaJPteGILc/vQ67dm7k8m/r8Mzuf03xcPN1Cq+OOc
	 paUkGtdhs3gIqy5/LaFJRiDXi9qkE4cNBx4hYpGcS1uzWaHi+G6LHEbElDHDfrBDiJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499186;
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
	bh=1o4gppAzA0/N/0/fs+TkAeVia/TRC2TShCiXBF+Et/A=;
	b=VRv+za3+t7l0CMePNX+WlwLOE6p1+zxFCAAkcG9nlc0cLE0zp1oRnnQxU08+ytCHxBCZ
	 AZ4OywD7S0lq/Q8I2R0VEeY+gB4CReNN6wSad60iKsS6pXZb8GoV6g9E0M1r+iDpPyQrk
	 0XOfFd9vjCMoY9VfCTkJTZ8DQYdbB5EDv9VryoBAD8ALmUOpCZQgpkCKDf6zx/asPFCF0
	 H/GnBEtdQ3o/fJ/OK/2yqsFe8lziGngGNxAa/WmiTuM4/D8iC9yxHX2YBNpANiftqql0u
	 ++xYBk0I6yxzxvb6JpWn8HyWYgwmHYy27hLyosaEwln8VjgNcDcU/z38wpLeMLNkUSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GNeOdExT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013014.outbound.protection.outlook.com [40.93.196.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E70606A31D;
	Thu, 17 Dec 2026 09:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GNeOdExT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wiGmB7oQiJZV92fOerzj6BEitc1NtbHqMLvydZfVmNBDb7mJfMHx6LikWGcV6cRNOa1h8mmf2/rQb27BuJJgi7x95k1TKeLH6LX6UjUQvYTnIjwa1BkUaUW4/ZtpVZcdmpJ3rSBuqH980IBzWXBaai5iMjVVFOAL422uqeS5ECn92+EX5Kbbr/5xaIyB52ZGAfCcq2XiN2wAzU+sov5glif6u/MPpxKmOBF4OY3+kwj/8TfUNGWJn4cHwWbp+qJx088f/lVewzDeUOJzlRbi9bImAZ2MMl8N1YPMll0t7NKf+afov2qLFp/CvvXpBwe0fi6OON65CV0Ch36hVT92cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1o4gppAzA0/N/0/fs+TkAeVia/TRC2TShCiXBF+Et/A=;
 b=vYV+X78vVt+ssZoVk3jpQLjX9FI/JTOu0cpEWzmiyjhaW6kzwwStbzIeWAkHkQoQxId0JU2OzkqdSYRoObQYufxpW13ouNb+leilfxKpJdrydbheQHADPMTCaqx6ZNsfVfXs/MR1scqC/mZ1AK2APUH6P4HyglKE1SZbRryVD4NdEoNVUAqCIv0QiN2/NB+/PAO/w1zDAfxI4dV6FlN03DJIlGbgCOn2raPIzFIr2E26R7oV166n3s0WsNOhDJkB60qXdVJU5aYbswzSPsj9yiXEvb1UdBeUcX0fUtSd0omz4FWPG2a4o/F+IP9wXb35wG2DEJX9X6iJ8HcVIeL+1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1o4gppAzA0/N/0/fs+TkAeVia/TRC2TShCiXBF+Et/A=;
 b=GNeOdExT+bZTxZwNfc23LoJ5IBVhZhSzOJ+hWvYZDn/qKqE8j/uMT7gavwksHMCRHfJzbb2GdJNhFXU6ZsvNh6MaNZoWjyoonPl3UeXUkA0JWhkWZzBLOxuEhEXUIzP/zVGY9F8nHHojzRRE/Arbfu8oV4/pAcODfGyM6cY+Ggb6sRW31BnkXkVvDGeuxolENCDYofjxZR5yIdFIn5Wc5J3KudOwk9yXtMYRS5+LXw7/E4qwUdCm/j+reoJBRlBerNzdgjLmD/Nl7tdJajv4viiQ5//6ig+RDgMud222yADxhbelACY3xYkBaW8AkRGp0k8whXkGqH9TnkBoZaMGJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB999287.namprd12.prod.outlook.com (2603:10b6:8:424::5)
 by IA0PR12MB7676.namprd12.prod.outlook.com (2603:10b6:208:432::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:19:41 +0000
Received: from DS0PR12MB999287.namprd12.prod.outlook.com
 ([fe80::cc87:e071:ef47:66cc]) by DS0PR12MB999287.namprd12.prod.outlook.com
 ([fe80::cc87:e071:ef47:66cc%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:19:40 +0000
Message-ID: <0e57295b-4500-4fc9-9656-f8f0e1224913@nvidia.com>
Date: Thu, 17 Dec 2026 11:19:33 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 4/4] net/mlx5: SD, allow cross-PF flow table
 aliases for RX
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com
References: <20261215084011.817099-5-tariqt@nvidia.com>
 <179746442547.3147.1900288956396368683@kernel.org>
Content-Language: en-US
From: Akiva Goldberger <agoldberger@nvidia.com>
In-Reply-To: <179746442547.3147.1900288956396368683@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To DS0PR12MB999287.namprd12.prod.outlook.com
 (2603:10b6:8:424::5)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB999287:EE_|IA0PR12MB7676:EE_
X-MS-Office365-Filtering-Correlation-Id: ddde158e-c297-405e-9b27-08df5c1ee143
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|5023799004|56012099006|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021135927099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ReahRBl01YqIf38xcL/o/0nCSe9lO2WLZMK+3tCyfcVeW6GgMMZOoukif8fbQF6Do5VbRaw/7YEkAMGPB0o/p+q+mtkdjvsseMEmr8pxNFjikgbAtK7kNv0GRYSFTtl8nLybCU71HZ7LraPmFvIqsqxdiUc4kNgulJRpQbCZ5mWNsl+zDh5Wu2g0W+KD7zfb/zDBSXx77oBbQdD5QLxcgH5+OAcfU8fnLfunZj8abmLfQQq6Aek2jE4h6pyTSWGNUYAtQRSH9DPs7Yp3xQ0shBxBUhveVGc8XyDr5E4z0ku5p70jY9I34aJYCJ1eLvVQ/59L0vCG8j8ZK93WE2ovAFDsnu82Yasjt75F1wLFtLycQ5VPPDLV4dVhxLOoLdzHAu6EZDe5z6H5+UuPw/aWC2j3DZ/DXZBs3HO0XFZ1A+y1NTRtXLgemHaGR2s7tYoIEF7lAlMuxBbkyNr7AfHtkWFXyLC1Z6V+l+SaRcfr1o/isJlDz2EDvDa0rJMD2OSP8un0EWt0MqrQMkVoyUXe3gVJOkCzwlgdMZEXD6KjTZYgLg6JQyB9K9I/qimM2UPmrR85xxBhepHLOOXGLITduFodSjokloaIJltTpujJtdtByfjW0L1f/+9k1zF/pNwhSOGFuMXABo3Q1vd4xDqzw1g2BSQ/ju2gZhhrrkAg5uM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB999287.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aEVvR2hWUVlaaHV2WnlRcWN1MzdjYjIrSkNRVmpyamEva3Y2MFBJMkF6OXBS?=
 =?utf-8?B?MjV2QWYwVkd4VGpqb0xKUHZVTCtZSDN5L1J2TS95UjA3WC9hdTRCUS8xSjFp?=
 =?utf-8?B?LzBveWE3azk0bnhlQ2llUjRSbkliMzdnTlBBaXpuck44SmZ3T1RqUldsVkFZ?=
 =?utf-8?B?MVcvRmtKWDU2cEhvNU40UUVURE9GVWVvRExyMHRyeUxYUkhtbEcvYmJPc3hZ?=
 =?utf-8?B?czczTHB3WHFoYjNBMW5xMFNock1jS0NpYlZIaG1GYjRXTGIwZVQ4QnRrRlYz?=
 =?utf-8?B?NG95NnArUWU3MzJ5MzBIQ0VwMzV1YTBQMUFSUUUrYXFsd3lVRklaWCtnWGpB?=
 =?utf-8?B?OEtnTUFqV1JSamNHV2FldG8yeWh0NGdkMndNcVA2N0M1OGUvOFRZcnFzUUdW?=
 =?utf-8?B?VFVUQW1xRUJrZS83ZE1wenZnMFVWUjlVMFJyVFRRb2VJUmJzQjRwMVpLQW0r?=
 =?utf-8?B?RmV1bVA5YUhFUE1UV25mRmh4dzIvNzU1YjJ0UkI3QVNkQkpyd1FEbld4TWJF?=
 =?utf-8?B?UXlTSCtOL3l6Mm80VURHRlU0cXJQYXJZV25LdzBUWjFaSnBEUG1uTjBHaHZ1?=
 =?utf-8?B?RDdITG5wNVlsZ1dDU0d6bzR3Tk5qVVJjcGtKbllWK2ZTYzBwWE5GVjhEWGh2?=
 =?utf-8?B?UEh2WjlGa3VjemUwSUdtdUFVcHJQMFdvSlBoOHJMejZyekIyKytNbG52RFpE?=
 =?utf-8?B?OU4xU3c2Y3pJcVJBcEZSZTRXb2xUdlg0eVk0VHVDRXQydGttSGpWWmx4MGxx?=
 =?utf-8?B?QXprcVl4TWdhTGJjb3BPbE43bVA2aDRZRkhUYVBxYTR3SzV2b2FxbEVGbk5a?=
 =?utf-8?B?bE1TWFdVZ3JJK1kyVCtzclR0Sm5qWGEveVF0ZXNnVWtHcldFb0hkQ3RsS0ph?=
 =?utf-8?B?RVB6SlFLV2FLMGpMREFKR2JVZ3lmT1dnaC9GRGlSRmZyZEdxQnJzV093am1r?=
 =?utf-8?B?WE84YzlLcE1wb3NuNzNqejZlcGJoVmVGMC9FWldtdmpTOG1BK0lMcVA3SHpm?=
 =?utf-8?B?bHdtTEtEbnF2UEtiN0h4bDEyMU5ZVmJFd0NSei9RY3lWZ3RlQzRlQ2t3QlNB?=
 =?utf-8?B?ZkdYempTZlhDY2ozc3Y2THVhYTRZZ3hhN1pzaHRsRmJiQ200YUxFMVlKeXVU?=
 =?utf-8?B?OWl4aXRQeWRXVnlmSDJpblNySWxzZzB2dHN0VWZOY2RwUWdlY1dtN2dIMm9Z?=
 =?utf-8?B?c2daa05UalNiT2IzK3lhY2twR3lzUVRtKzVJME9zTUFIZ0F3ZzMweDlrUHMr?=
 =?utf-8?B?TXVJcnhMTUZOOHdsZjNrVkNWUktISHRtbE00V3lYcERheXhxdUcwWjZ5Z2JY?=
 =?utf-8?B?TStmZkhPMXhLNlFCZlF0U3QwcmI4MWdleFVnN3o4UWZlT01EcDg5UUhCTlUz?=
 =?utf-8?B?VkJjUFcraVJKa0Y5NlZwem9FVlVOUDJIazZsb1RyQmJOQmVHUGxnSm9CTFZi?=
 =?utf-8?B?WFN3c1llR1l2c1J0MEFGKzZDYnpEd2hmMXE0N3hSZXN6eXFIL2h3UXViWGl4?=
 =?utf-8?B?R2Jrb2N4Qk9xTmlpTGlaN3V0b1lkNXhsekdRWlBhU3ErcUxLT2VxazRuRTFL?=
 =?utf-8?B?SDdINk1pdXM1VDhYZThiSCtWMDM5MUlaSEpiVlNsNlJ0aStjNFRwTmIvOW1o?=
 =?utf-8?B?ZXVyVTVaUFVzY2x1R0Ntc2M2SkxZZ0t4Nlh5Q3FDOFZKMzNZWjV0N3YxMkt6?=
 =?utf-8?B?L3VvODVDckhTQnR6TlplbGpvelV0b3VtZnpUcU5TVDdVbFZXcUVzMkJlYnhH?=
 =?utf-8?B?R0dYUGppUTFoWFdaUXNySGJvRHRHYUZVamlXajZNQVZaN3BqZEY1T2hBd1A1?=
 =?utf-8?B?aHJnNFE4Vm8wVFl0cFFtRmFtUm9qSDV2empVSWRjVlN3T01QSDhRT3AyaW0x?=
 =?utf-8?B?M1dQQloxd0ovSlBGRUF1T3kzeGwydGZHQ0RxV2MycUV4dldGUWI4cFVvN0tt?=
 =?utf-8?B?ekllVisyS2dVQUVLMDloZmZQMmpTWGFFUEdTQ256Z0I2dFJMZWFJd2JlNlBR?=
 =?utf-8?B?R2d0WjRMNWY4V1l4L3lTNmEyREo4N0VFRFVuQ3ljWXVhZWFUUHkweVg5UEIw?=
 =?utf-8?B?eGs3ZU1KdE9RQjRuVEU4cTJ4WEljZGVMdjhPYWlXczZKb3NYMXJraUorbmZW?=
 =?utf-8?B?YkhaMnNXS3AyVVJqdWl2cVlraWtPYjlSeUdzaGIrQWNpcTl2SE9nRTdRQ0Yy?=
 =?utf-8?B?YndtNmhzNEhXZjcwbG9udXpnbHJZUHczREsvM0J0SXhHQzhJYzNlbi8yOWh0?=
 =?utf-8?B?YWJxemJTSzl2VHJDODlaWHV1RVAySVZiNXFJUTYrVUlqY0pIMlA5MmZGNUtz?=
 =?utf-8?B?NzN6Q2x1M0tmRHV5ZTNsbHFsNEh6U043VkdCWkM0blFWcTI2R1JiUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ddde158e-c297-405e-9b27-08df5c1ee143
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB999287.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:19:40.8750
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MWeCEUoCF2WrftTT3G5ydAO5jlpf9sSft7oF0iVbUy3AjySiy9LpIXseWJA2kGwPHubmf/6jrMbqOpQfJGoFpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7676

On 17/12/2026 1:40, netdev-bot+sashiko@kernel.org wrote:
> External email: Use caution opening links or attachments
> 
> 
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 4
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] mlx5_create_dest_alias_ft() connects the alias by building a
>    zeroed stack `struct mlx5_flow_table next_ft = {}` with only `.id =…
> - [Low] mlx5_create_dest_alias_ft() and mlx5_destroy_dest_alias_ft() are
>    exported with EXPORT_SYMBOL from…
> - [Low] mlx5_create_dest_alias_ft() issues ALLOW_OTHER_VHCA_ACCESS on
>    remote_ft with a random access key (sd.c:706-711).
> - [Low] sd_create_alias_ft() (sd.c:642-664), now reached from the
>    exported mlx5_create_dest_alias_ft(), always sets alias_attr.vhca_id =…
> - [Low] mlx5_create_dest_alias_ft() dereferences remote_ft
>    (find_root(&remote_ft->node)->dev, ->uid, ->type, ->id) and sends…
> 
> --
> 
> net/mlx5: SD, allow cross-PF flow table aliases for RX
> 
> This commit adds mlx5_create_dest_alias_ft() and
> mlx5_destroy_dest_alias_ft(). They create a local unmanaged flow table
> whose miss action points to a firmware alias of a flow table on another
> PF. The existing SD TX alias helper is renamed to sd_create_alias_ft()
> and generalized to any pair of PFs so it can be reused here.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> index f843efbca660c..0695bd0c5595f 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> @@ -639,13 +639,13 @@ static void sd_cmd_unset_primary(struct mlx5_core_dev *primary)
>>        mlx5_destroy_flow_table(sd->tx_ft);
>>   }
>>
>> -static int sd_secondary_create_alias_ft(struct mlx5_core_dev *secondary,
>> -                                     struct mlx5_core_dev *primary,
>> -                                     struct mlx5_flow_table *ft,
>> -                                     u32 *obj_id, u8 *alias_key)
>> +static int sd_create_alias_ft(struct mlx5_core_dev *dev,
>> +                           struct mlx5_core_dev *owner,
>> +                           struct mlx5_flow_table *ft,
>> +                           u32 *obj_id, u8 *alias_key)
>>   {
>>        u32 aliased_object_id = (ft->type << FT_ID_FT_TYPE_OFFSET) | ft->id;
>> -     u16 vhca_id_to_be_accessed = MLX5_CAP_GEN(primary, vhca_id);
>> +     u16 vhca_id_to_be_accessed = MLX5_CAP_GEN(owner, vhca_id);
> 
> [Severity: Low]
> This helper now also backs the exported RX alias API. It always uses the
> owner's HW vhca_id and leaves alias_attr.vhca_id_type at its default.
> 
> The other in-tree user of the same FLOW_TABLE_ALIAS object,
> ipsec_fs_create_aliased_ft() in lib/ipsec_fs_roce.c, picks the SW
> vhca_id when firmware supports it:
> 
>          if (MLX5_CAP_GEN_2(ibv_owner, sw_vhca_id_valid) &&
>              MLX5_CAP_GEN(ibv_allowed, ft_alias_sw_vhca_id)) {
>                  vhca_id_to_be_accessed = MLX5_CAP_GEN_2(ibv_owner, sw_vhca_id);
>                  alias_attr.vhca_id_type = VHCA_ID_TYPE_SW;
>          } else {
>                  ...
>                  if (MLX5_CAP_GEN_2(ibv_owner, sw_vhca_id_valid))
>                          mlx5_core_warn(ibv_owner, "IPsec with migration isn't supported, ...");
>          }
> 
> This behaviour comes unchanged from the SD TX alias code, and
> mlx5_sd_is_supported() limits SD to PFs, so it may not matter in
> practice.
> 
> Should the generalized helper use the same SW/HW vhca_id selection? Or
> is the HW vhca_id always correct for the cross-PF RX case?
> 
> [ ... ]

This is unnecessary. The caller will be a legacy only PF in RoCE LAG, so 
only HW vhca_id is needed.

> 
>> @@ -671,6 +671,74 @@ static void sd_secondary_destroy_alias_ft(struct mlx5_core_dev *secondary)
>>                                   MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
>>   }
>>
> 
> [ ... ]
> 
>> +/*
>> + * Firmware lets a table be opened to another vHCA only once, so call this once
>> + * per remote_ft. After a failure, remote_ft can't be aliased until recreated.
>> + */
>> +struct mlx5_flow_table *
>> +mlx5_create_dest_alias_ft(struct mlx5_flow_namespace *ns,
>> +                       struct mlx5_flow_table_attr *ft_attr,
>> +                       struct mlx5_flow_table *remote_ft, u32 *alias_id)
>> +{
>> +     struct mlx5_core_dev *remote = find_root(&remote_ft->node)->dev;
> 
> [Severity: Low]
> What keeps remote_ft and the remote mlx5_core_dev alive while this runs?
> 
> The function reads remote_ft->uid, ->type and ->id and sends two
> sleeping firmware commands to the remote device. It takes no reference
> or lock on the remote flow steering root (chain_lock or fs node
> refcount), and none on the peer device (devcom).
> 
> The returned unmanaged table holds no reference on remote_ft either. A
> concurrent mlx5_destroy_flow_table(remote_ft) or a remote unload would
> leave a dangling alias.
> 
> This matches the usual mlx5 fs rule that callers manage table lifetimes.
> ipsec_fs_roce handles it in its caller with
> mlx5_devcom_for_each_peer_begin().
> 
> There is no in-tree caller yet. Could the serialization requirement for
> remote_ft be documented for users of this exported API?

As every other part of the flow steering API, it is the callers 
responsibility to manage the table lifetimes.

> 
>> +     struct mlx5_cmd_allow_other_vhca_access_attr allow_attr = {};
>> +     struct mlx5_core_dev *dev = find_root(&ns->node)->dev;
>> +     struct mlx5_flow_table_attr attr = *ft_attr;
>> +     struct mlx5_flow_table next_ft = {};
>> +     struct mlx5_flow_table *ft;
>> +     int err;
>> +
>> +     if (!ft_miss_alias_supported(dev) || !ft_miss_alias_supported(remote))
>> +             return ERR_PTR(-EOPNOTSUPP);
>> +
>> +     get_random_bytes(allow_attr.access_key, ACCESS_KEY_LEN);
>> +     allow_attr.uid = remote_ft->uid;
>> +     allow_attr.obj_type = MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS;
>> +     allow_attr.obj_id = (remote_ft->type << FT_ID_FT_TYPE_OFFSET) |
>> +                         remote_ft->id;
>> +     err = mlx5_cmd_allow_other_vhca_access(remote, &allow_attr);
>> +     if (err)
>> +             return ERR_PTR(err);
> 
> [Severity: Low]
> The access key exists only in the stack-local allow_attr and is lost
> when the function returns. The comment above says firmware lets a table
> be opened only once.
> 
> So after a failure here, or after mlx5_destroy_dest_alias_ft(),
> remote_ft can't be aliased again until it is recreated.
> mlx5_destroy_dest_alias_ft() can't undo the grant either, because there
> is no revoke opcode alongside MLX5_CMD_OP_ALLOW_OTHER_VHCA_ACCESS.
> 
> Is this one-shot behaviour needed? Two existing paths keep the key:
> 
> - The SD TX path opens primary_sd->tx_ft once and lets each secondary
>    create its own alias with the retained alias_key.
> - ipsec_fs_create_aliased_ft() keeps alias_key so it can recreate the
>    alias when from_event is set.
> 
> Keeping the key per remote_ft would seem to allow recreating the alias
> here too.
> 
> If the restriction stays, could it be mentioned at the declarations in
> include/linux/mlx5/fs.h and in the commit message? As exported, the
> create/destroy pair looks symmetric to external callers.
> 

That's a firmware rule: ALLOW_OTHER_VHCA_ACCESS is accepted once per 
object, as the comment above the function says. In the upcoming feature, 
each new rule opens a new table and its alias, and anchor tables are 
aliased once when they are created; if the alias fails, the table is 
destroyed with it, so storing the key would add no value.

Driver style is to document on the implementation, which is here.

>> +
>> +     err = sd_create_alias_ft(dev, remote, remote_ft, alias_id,
>> +                              allow_attr.access_key);
>> +     if (err)
>> +             return ERR_PTR(err);
>> +
>> +     next_ft.id = *alias_id;
>> +     attr.next_ft = &next_ft;
>> +     attr.flags |= MLX5_FLOW_TABLE_UNMANAGED;
>> +     ft = mlx5_create_flow_table(ns, &attr);
> 
> [Severity: Medium]
> Does this work when ns belongs to a root that uses SW or HW steering
> instead of firmware commands?
> 
> next_ft here is a zeroed placeholder with only id set. The FW command
> backend uses next_ft->id as table_miss_id. The other backends read their
> own table pointers instead.
> 
> In SMFS, mlx5_cmd_dr_create_flow_table()->set_miss_action():
> 
>          next_tbl = next_ft ? next_ft->fs_dr_table.dr_table : NULL;
>          if (next_tbl) {
>                  action = mlx5dr_action_create_dest_table(next_tbl);
>                  ...
>          }
>          ...
>          err = mlx5dr_table_set_miss_action(ft->fs_dr_table.dr_table, action);
> 
> In HMFS, mlx5_cmd_hws_create_flow_table()->mlx5_fs_set_ft_default_miss():
> 
>          next_tbl = next_ft ? next_ft->fs_hws_table.hws_table : NULL;
>          err = mlx5hws_table_set_default_miss(ft->fs_hws_table.hws_table, next_tbl);
> 
> Both backends get a NULL table, program no miss to the alias, and return
> success. Unmanaged tables are not termination tables, so
> mlx5_fs_cmd_is_fw_term_table() doesn't send them to the FW commands.
> 
> In that case mlx5_create_dest_alias_ft() returns a valid table and
> alias_id, but the miss never reaches the remote PF's table. By then
> ALLOW_OTHER_VHCA_ACCESS has already been used on remote_ft.
> 
> SMFS and HMFS are only installed on FDB roots through
> mlx5_flow_namespace_set_mode(). However, the commit message names
> steering anchors as a user, and mlx5_ib can create anchors as unmanaged
> tables on MLX5_FLOW_NAMESPACE_FDB_BYPASS.
> 
> The same placeholder pattern in ipsec_fs_roce.c is only used on NIC
> namespaces, and those are always FW backed.
> 
> Should mlx5_create_dest_alias_ft() reject namespaces whose root doesn't
> use the FW command backend?
> 

Not reachable. SMFS/HMFS are only set on the FDB root in switchdev mode. 
This is for a legacy-only feature.

>> +     if (IS_ERR(ft))
>> +             mlx5_cmd_alias_obj_destroy(dev, *alias_id,
>> +                                        MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
>> +
>> +     return ft;
>> +}
>> +EXPORT_SYMBOL(mlx5_create_dest_alias_ft);
>> +
>> +void mlx5_destroy_dest_alias_ft(struct mlx5_flow_table *ft, u32 alias_id)
>> +{
>> +     struct mlx5_core_dev *dev = find_root(&ft->node)->dev;
>> +
>> +     mlx5_destroy_flow_table(ft);
>> +     mlx5_cmd_alias_obj_destroy(dev, alias_id,
>> +                                MLX5_GENERAL_OBJECT_TYPES_FLOW_TABLE_ALIAS);
>> +}
>> +EXPORT_SYMBOL(mlx5_destroy_dest_alias_ft);
> 
> [Severity: Low]
> This isn't a bug, but nothing in the tree calls mlx5_create_dest_alias_ft()
> or mlx5_destroy_dest_alias_ft(), and the rest of the series doesn't add a
> caller. The commit message describes the users in the present tense:
> 
>    With SD in RoCE LAG, the rules of a slave that are added on the master
>    use it to reach a table of the slave, and the steering anchors of a
>    slave use it to reach the anchor table on the master.
> 
> Could the callers be posted with this patch? If not, could the commit
> message say where the users will come from, for example the mlx5-next or
> RDMA tree?
> 
> Without the callers it is hard to check how they handle the
> once-per-remote_ft rule, the cleanup ordering, and serialization against
> the remote table.
> 

Expected. As noted in the cover letter, it is a prep series.

> [ ... ]
> 
> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215084011.817099-1-tariqt%40nvidia.com

