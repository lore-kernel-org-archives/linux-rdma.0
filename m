Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925322;
	b=XPU/fnTqf+OJrVxPbpnjjuNDmKYCV9v6q/fvmil7r2r4W9p7H2q11zFvRo7dnZqPg5sm
	 /MHPNxVJi+XgriA4GP5v5MwxvXjGwnDo8CyjdfXeI9UXmlsGY8Kzk+XOtHnXDXdAjp8AD
	 Jco2YNzZyucBF2GzemIrBhET/UZis24smxdFAtc96Kae9GMta/yNJr/sKdCU8Ii45Ebnl
	 A7URMVwXS+KxZtb+TPPBtY81s/QSTGXhJGnb592wOK5A1hDw9fHnW+jWTuF7j0c+35jx+
	 TabfSReVbheMOq5Th3yZv3k3V/Gh6WdO05eQIYnbI2JtkvTpXgNU+kbgjebCRd9ok2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925322;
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
	bh=v5+XxblEBy4fK5I2hITGDaW/o/WxKD2NT7PDllNvs90=;
	b=uFvupk9q7IPyPlgX+6tud+4lwC15BOyihBebyLSSOchDmNNkXh927HjDspQywmiz5daQ
	 8qur/KC4nDK00Qa1FYT58whqbLNlWYhHNbchyFO+ND46YoFXnXBXO6OGzcxHNJY3eradQ
	 qeZ1bFleR1y6b8jzNsceIH8f2whG8sLG13xu8GzhsrAlnjHkTB9NhEDE82bnaae/Rr+kE
	 +b50HT57J2v6SyEWwibXoRsi24hXEdTeIxN2mRUDkftH2pkfLuBQxItahN/xE+yvq2cRv
	 KugjzFpz2znTrVTn14AZPg3PbnlKr1mpoxMWvntGWBkVx/GEKk6DANmq6engDypwcSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cnE6h0u0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.14
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013014.outbound.protection.outlook.com [40.93.196.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283B2606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 17:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cnE6h0u0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OQ3YgT5XVCFRXPVXY1uft0zQ+U/3Gty7nflDKDRifuP2gB54MKj49aiIBkVS2kw4Q9slOXJ7OJodW346KoNg4YM/XLmwSr5wYqD+Cfa3RtaxbA+UF9QrUxqYvSys3BCHcPIjYjahpZyl42Uw57A2mBhNCtbrPec0krE+qxAaA10E8AMz6DRFUUky7hzh3KF4xq7sZ7xlZ5itaO4JXm7KZA8q7UwWMycMP5i7Mv2XbvrF0NZ0brihPeMInMqIh6+yJHTghSyGS5N93v3MUzf8+WNK6zkPxJl4ssJn0VrC2MamNipgq8T5sGnkMVWFRRwL0pt/eRczvrTZFDSjnvQBTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v5+XxblEBy4fK5I2hITGDaW/o/WxKD2NT7PDllNvs90=;
 b=ZyAuCJQ9PqXzaH+fvojuTNvhfAUJ9HdPQRn3/9iQXXWhGQI7WEyZK9L1dHH59HLELh6HJxqGGb+Qz74f+XwVhX3H3baD/uG4lCrHHfHcj0S9Kp46W0Ml9rkDk6Q6yKDqmooaF6r341MTD6i5ihL7uphzJ6h+yygvO2P8O1ZTrVO1CNM0Ub7+0m6N+/boeCiF9Cuhi59AXOmNGj5mY3GwUYKPSIVsoofl0rvi8Oe+hJXrOksEyb4ep6eYdaVcNkQrjiEgMgXYWMaAhdY63dkvp5waT2ylOjkVfzYvg+pf5nD4SjbXMJhg9VgpQnNeth7MvQzqnz8dzOS+TG59FAfrLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v5+XxblEBy4fK5I2hITGDaW/o/WxKD2NT7PDllNvs90=;
 b=cnE6h0u0lzIVPwZMVu2h9F3Uz89yrE02Pb37oxBxjNZVsKNKmybZV2x6S5Hf3MbUotJUb5hdXUNFsEhIlssHXlHlseUaoZ7Ua2pexE5tLCuFtUNEVu98aoRROjA1Cm8UkjcEjixPFGN4vUb8+MPiKEr0qFEnu8DCSGBExC4MgbsXBFmrxASzZIRWNXCZyZ00DPb3QadfvSHymWy9ERcnZsXQfHvAcM4j82HOM6FBJmLMD4hPCm2sj9GyEL8ft7HDxaAZpNVsyy14CV6P6FFzTJhB/KUmRRtvSDY8tuv31QOYQuQTQHfkPATimnf2rzcRNbClFuHrPtlS3TGiJSlxQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MN0PR12MB6078.namprd12.prod.outlook.com (2603:10b6:208:3ca::6)
 by MW6PR12MB9019.namprd12.prod.outlook.com (2603:10b6:303:23f::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:54:08 +0000
Received: from MN0PR12MB6078.namprd12.prod.outlook.com
 ([fe80::449c:c7c0:f043:fd52]) by MN0PR12MB6078.namprd12.prod.outlook.com
 ([fe80::449c:c7c0:f043:fd52%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 17:54:08 +0000
Message-ID: <0ed89a86-1fb4-428a-ad19-633e411f43c8@nvidia.com>
Date: Thu, 10 Dec 2026 19:54:05 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-next] RDMA/mlx5: Expose the default Q counter set ID
 in query port
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org
References: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
 <sashiko-outbox-257231@kernel.org>
Content-Language: en-US
From: Edward Srouji <edwards@nvidia.com>
In-Reply-To: <sashiko-outbox-257231@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::6)
 To MN0PR12MB6078.namprd12.prod.outlook.com (2603:10b6:208:3ca::6)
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
X-MS-TrafficTypeDiagnostic: MN0PR12MB6078:EE_|MW6PR12MB9019:EE_
X-MS-Office365-Filtering-Correlation-Id: 03c56cff-45cd-4e23-a5e4-08df56e696b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|4143699003|11063799006|18002099003|22082099003|261022105027099003|10067099003|261026121527099003|56012099006|261026140227099003|261009223027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	gMOIfIHNBcvHF0XuIYEJ9oEXqYAyNxv8unRNpa23pGZk3Cf93R5IkMYQJTZJRDY2fcxOCaWAJbdgPJCOARmaXXx/95BpvtNyqnCOT6vLdi+VniqKZJ3AP8mAjhLOLbnqgHQTxKzVM3iWL2r8kvEHqVYQJHnhWWpNByLxDf9eL8HSucWmQV5b44N5rGEEOmbt81TEIdbc/W05ziIIEzEE/YjcYYTLj+kBSI7Esm5iMQoNnFUEUKTcnv58Uy0Bk1EEhb2OCd4ZKrf//T9gitzLR7xIrzJXVAlErt9IPkKNjPydJgTHfO0uYef7DCxclvKEOe5bc4PBF+LBWqffjQmsoENpGeCvm8fRaUmqcKOwWGg7mayAry7lsBQjBGhOuxM8srpCihnwRaey7sAaTO4/WkXjv2ftNlka9exJy7socXySq0+sEWKxDJoHDuGa7gs+/oTWh1IojT82OGqkzfgfLRSv+u8AHT0ZqBsk9uA2NbLw0NyyHk5NviUzv109EsqQPwaZxoF2Rv3lBi09vHK80df2AW3MQHMOJA9aOFrjBGlrjZ21I/dBVEDjKozM+jICxGhE2gtDKkasu8+JoQsQ54+0WgnQLopJ56+WGU+MkmcOfqYG8UHfNz+qAtm/5SkvzaH+6hcQ5nKp2+NPB8/CkLlagt/bFGRM0eiIt5JeZfc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN0PR12MB6078.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(261022105027099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261009223027099003)(261022075727099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SEhsWk1YZW55dUZuejJoWlZWSTY1TUNMVjNpUEM5S2ZGTklsVndSNmMzRnov?=
 =?utf-8?B?TVM1VVpyd0hhMnRTSVNOc1NmUG9taDY1TFpyUzFmdjl6QXQwbmQyNDVhSkNa?=
 =?utf-8?B?RGpNTS9GRW11NzZxaFNxeUZydk9Oa01DUFViK1JuckM0WURWL09XdWtOem9I?=
 =?utf-8?B?ZEZRSS8vQ25OQ0F2bERKQU1zL1lhRzBCWnRMWmxrYU44T0VsNEI2NENtVGJJ?=
 =?utf-8?B?TU1CVDMrZWJzNHd5cHBpUGFOWGpJYzgyMkxFWnZPYUdmL3REcGZhWnJzTWdW?=
 =?utf-8?B?NllLK21iRGNObmdCaDAwSy80eTVvemNKTGk2VWwvMlpRNlNmNCsrWkJSRzFW?=
 =?utf-8?B?L0ZaYURXdnhPVVFraFNOTTNtczdGWUFtQ3ZGVHhVRlByaGdwUHBCNG95QURI?=
 =?utf-8?B?dWFSUEVTSmViVGdYSTUxYW1teHZvdnNINlpaVVVHU25UaTlndmpWTTYzRlQv?=
 =?utf-8?B?WlBMVHJxYWVQRHU0dTVGUVE4U0wwcGtHZUEwUHpkNGRWZDQvZ0Q4RHRzaW1R?=
 =?utf-8?B?RmRRMnR6OWpWWERNS3R6NHA5NmtUWnBldFdERzM2QzNRRjlxY3NIWFhFQUR4?=
 =?utf-8?B?WUdEK1B6VkkwZWt5UncrRmZ6NWZJczBGZllVdVRQY284eXF3QVVvQUxsa2pz?=
 =?utf-8?B?M1ZzZCtuQmszQ3hTcUlScmZjTFRLbUxpbmFlMkdhMWlKeDNaeThuYkRVZGNI?=
 =?utf-8?B?Ym9SZ0M0SFRVYzNhTlZoS2RQYVRHTE15c2cyNXAzdklHZ3Y2ZEU5Q3Juc0J0?=
 =?utf-8?B?MkZpKzVMZFdkdENIdEtJa2gyb042WmlZMHRZRkIxcTByVG9tbStKY2tkaFU5?=
 =?utf-8?B?NHgyd3UwcmVCVTBKMWRGYmZQU2lBRmJFZ2Zya0I4d0RrNlk2M01BT0xZWnRU?=
 =?utf-8?B?dnNCSkZIRmNyUHppOHVkYWNLRHRGZ252WWNJUFFZTjVRTWJ6eTNvaGc5Q2py?=
 =?utf-8?B?QTRQNk1PakV5ZkxndTYzVlFTYXNWWk5weWhMVjg4R1dwMlRFa3ozTko5bnZj?=
 =?utf-8?B?YU5TZUZsc2szS0VrOGlrTzhpQlNUaEJLS0loWU9VL3pZMFZvRm9kRkRDSjlp?=
 =?utf-8?B?MHcwbGFXSGwwRkdJUU9mVTM1Q2tzczEvK2JSTkhNUytEZzFYazhmdUl3bVhC?=
 =?utf-8?B?dDQyaFZZa1BmRDFXcDVTTDF1akdxaG1zOW03VFBhVHllYnI1UG4vR1dmREVp?=
 =?utf-8?B?OUlZbWtPN0hYMFRXbjlkVGMwaTZKTzNNVGw5TFViS3kzZTZkemRETEUvSity?=
 =?utf-8?B?aXowdVJXT1NuK3J5M1MzbHNkdDcwWGpDdWdPR3NUbFFKeVhicUYxaW9GTEU0?=
 =?utf-8?B?bndEWlYvcjlXUDc4ZEFzU3BleGhvcXlRUVJjNWhNOTlZajFlZW51eW9wVXdw?=
 =?utf-8?B?OVR2OWlYYnZuampxNDdqVERmWm1rRnVFdUZGbi9FbHNoRlpCVnFFZzVpTlN2?=
 =?utf-8?B?ZW9QeXRXRG1WUkNhZk1xNlJBNFFzMDg2bTFsS0RtZCtPSGZVMktseFpKd2Mv?=
 =?utf-8?B?alE3MFpaZVJRc1Y0WHcxRVpBNzVvZFdDc1JrWE9GZ3VXZlUvcUtuUVQzdzZQ?=
 =?utf-8?B?ZDUrSWhLMzNKbTM4dzVPY09raGh0L0hzWlREblhnT2gxM0o2L1BjMDFuSUxV?=
 =?utf-8?B?bXNaZ3ZSUEE5QVZlTXZPYzVPUWF0S00rNG8vOE56dDhmVUp5c2JpYldVcUVj?=
 =?utf-8?B?empjbkJ4d2pWSWRqZVpURnFuV2UyYlRtYnpERlRIeGMwbER4Qnp2akh1azBn?=
 =?utf-8?B?bjU1cXQ5TWxPZ1o0Uk9YQ0QzSkNnaG1KTnlzOFhaQ3FkZ3AvUS9sWktGVXhr?=
 =?utf-8?B?MnlNV21xMnNQazZEMU9lVlBrdC9obFJWVEhyNUtLT3AyWi82SXB2dDlJT3gx?=
 =?utf-8?B?RXY3VFRjRCt1VWF1TGdtRm5MZ2djZEI5Zno3Y1hPZEl5UnYxblRiSWx3cXVu?=
 =?utf-8?B?YWM0aG81NEFGWGxLaVdFZlU1TzlNQm1BenlVUGNuQzNtQ0R6c0NnRTRnbCtO?=
 =?utf-8?B?dm03Nm5QdEk1RytqQm8zVUZCNlRZek9uSzR0d0srMzV0RlVSRzVTR016MmhT?=
 =?utf-8?B?MmZWTkJxTW1XZWk4QUlEaDRMZEJMN1k1eTB4RzZiajJoMm03bnNqWVVLWU1q?=
 =?utf-8?B?TTYzY3E1bGl6R3IvQlNYOWZxeGpqdmFmNkdreGNHNllCWXBndUY4amkrRTQ4?=
 =?utf-8?B?a0ZZbXpFZTluby9WYjZPU2VNK0s1WjducVNMakNHWnV0RFFNdHQyNVpWZUVP?=
 =?utf-8?B?NDRYYll4aW84SEJOczRWb0RMc0pnaysyZVYzeHFHSDJFbFg3OERuVlJxaG41?=
 =?utf-8?B?ZkJBS2ZuUFZNVjBvakdBMHBCQitxL3RQQmJremhxRTZENmVTMlBEdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03c56cff-45cd-4e23-a5e4-08df56e696b8
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB6078.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:54:08.3615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9Bg2Y916emKkKs94cXcP+QLeCSGpxn2ik7Lt20UYA8YOpROuYDW0FsiPLopMeLuEhsG0AfNgpl2M1A8+y4fjiA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB9019

Maher's reply below didn't make it to the list, forwarding it:

On 12/8/2026 8:11 PM, sashiko-bot@kernel.org wrote:
> [ ... ]
> 
>> @@ -109,6 +110,19 @@ static int fill_multiport_info(struct mlx5_ib_dev *dev, u32 port_num,
>>        return 0;
>>   }
>>
>> +static void fill_q_counter_info(struct mlx5_ib_dev *dev, u32 port_num,
>> +                             struct mlx5_ib_uapi_query_port *info)
>> +{
>> +     u16 set_id;
>> +
>> +     set_id = mlx5_ib_get_counters_id(dev, port_num - 1);
>> +     if (!set_id)
>> +             return;
>> +
>> +     info->default_q_counter_set_id = set_id;
>> +     info->flags |= MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID;
>> +}
>> +
>>   static int fill_switchdev_info(struct mlx5_ib_dev *dev, u32 port_num,
>>                               struct mlx5_ib_uapi_query_port *info)
>>   {
> 
> [Severity: Medium]
> Can fill_q_counter_info() return an unqueried default_q_counter_set_id in
> switchdev mode?
> 

Yes, by design. The reported ID is what mlx5_ib_get_counters_id()
returns, the set mlx5_ib already attaches verbs QPs to at RST2INIT, so
a DEVX QP on it is counted exactly like a verbs QP on the same port.

On a representor device with vport Q counter support that is the shared 
set in dev->port[1], and indeed no hw_counters file reads it. But a raw 
packet QP created on a representor port lands in the same set today; 
this patch reports the existing choice, it doesn't change it.

> mlx5_ib_get_counters_id(dev, port_num - 1) passes port_num (always non-zero)
> to get_counters():
> 
> drivers/infiniband/hw/mlx5/counters.c:get_counters() {
>          if ((is_mdev_switchdev_mode(dev->mdev) &&
>               !vport_qcounters_supported(dev)) || !port_num)
>                  return &dev->port[0].cnts;
> 
>          return is_mdev_switchdev_mode(dev->mdev) ?
>                 &dev->port[1].cnts : &dev->port[port_num - 1].cnts;
> }
> 
> When vport_qcounters_supported(dev) is true in switchdev mode, this returns
> dev->port[1].cnts.set_id instead of dev->port[0].cnts.set_id.
> 
> In do_get_hw_stats(), device-level hw_counters only query
> dev->port[0].cnts.set_id, while switchdev representor port stats call
> mlx5_ib_query_q_counters_vport() and never read dev->port[1].cnts.set_id.
> DEVX QPs attached to the reported ID will not show up in hw_counters.
> 
> In addition, on VF/SF representor ports this reports a PF counter set ID even
> though fill_switchdev_info() returns attributes for the remote representor
> vport whose per-port hw_counters aggregate that remote vport.
> 

QPs created on a representor port belong to the eswitch manager, and Q
counter IDs are per function, so the VF's ID would point at an
unrelated set of the manager.

> [ ... ]
> 
>> @@ -183,6 +197,8 @@ static int UVERBS_HANDLER(MLX5_IB_METHOD_QUERY_PORT)(
>>                        return ret;
>>        }
>>
>> +     fill_q_counter_info(dev, port_num, &info);
>> +
>>        return uverbs_copy_to_struct_or_zero(attrs, MLX5_IB_ATTR_QUERY_PORT, &info,
>>                                             sizeof(info));
>>   }
> 
> [Severity: Low]
> Can fill_q_counter_info() return a counter set ID from a different port than
> fill_multiport_info() during an eswitch mode change?
> 
> CPU0                                CPU1
> MLX5_IB_METHOD_QUERY_PORT()
>    mlx5_eswitch_mode(mdev)
>      -> MLX5_ESWITCH_LEGACY
>    fill_multiport_info(dev, port_num, ...)
>                                      mlx5_devlink_eswitch_mode_set()
>                                        ...
>                                        esw_mode_change()
>                                          esw->mode = MLX5_ESWITCH_OFFLOADS
>    fill_q_counter_info(dev, port_num, ...)
>      mlx5_ib_get_counters_id(...)
>        get_counters(dev, port_num)   <-- sees switchdev, returns port[0/1]
> 
> On a multi-port VHCA device (mlx5_core_mp_enabled(mdev) true),
> esw_mode_change() updates esw->mode live without removing the IB auxiliary
> device, and neither mlx5_eswitch_mode() nor get_counters() serializes against
> it.
> 
> Because get_counters() re-reads is_mdev_switchdev_mode(dev->mdev) without
> checking dev->is_rep, it can return dev->port[0].cnts or dev->port[1].cnts
> instead of dev->port[port_num - 1].cnts, producing a reply whose
> vport_vhca_id and default_q_counter_set_id belong to different ports.

Only on a multiport device, where esw_mode_change() updates esw->mode
while the IB device stays registered. The verbs QP path reads the mode
the same unlocked way. The ID is always a set this device allocated,
and any QUERY_PORT reply is stale once the mode changes, so I'd keep
it as is.

> 
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com?part=1

