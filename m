Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841591;
	b=FqqHpmXXqHB5bIwpy14LHN1IaadDd6wu2+deCof6/AmBG9a7AAJIqv9LJdfIS7MxsV1v
	 FvfPv7elGrEk20pT20G3qwL74mJ8GMXu3YRtzoLT5U/1sL548apI12VFtAK6QkKaecvdE
	 HsNUSXxQBafVehxwrG83W8FXgMERJBzifxRZEaZ1QW+SxmdkiKJ5fahcxVdmH7/A5rMwj
	 TeZlcv/pm2QHuo1N4oCIkZAjWVZo9iCRjq3ISdQRLFNH3MFx85arHFetDeL7hwPgI5R2e
	 muhsEPxYVG/ELU+htXEEnMLqvnavz3VpwCaXssPCFrYIU9ko++B1wsW2iUMeUZH7lrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841591;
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
	bh=3rxTVq/H0+GWbty7UP8TPTTIq3IwYryRTkANg0jiu34=;
	b=I+LyGN64cCooXbUOy9QASrngANjxa2IIyz8XfRiPEpWCtgATqIzr+XmhArQlCaO9CL3U
	 C1XIgXmDFsRO2iTXEBe9HSGU+QfF9bTZgFIEJHDoZlSR3FyNtO/zPXNYIW5Oh7UQcd/Oo
	 w9u0bW2YgQHvUjSBcJdCKNutElbOPZeDFhRkBFuuEPn0N5b26G20CuPzoS4jHD/h2b3dA
	 hnPZalw3AvBOQER2sDjmJHnmBeZ3V3OGPbUXb8EgONAjM6rAQO47/vskV4LuVgnV6L2Yo
	 ScXllpzPN0clTPcgPN5cOQdle+Tpum3Xeson6oulNKmYPQlOkQtYhX5r6Nlye4nPsPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="LmIh5/N8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.49
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011049.outbound.protection.outlook.com [52.101.57.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACB4606A31D;
	Wed,  9 Dec 2026 18:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LmIh5/N8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DzPemAptPsPJ2rc2s6avw6wIBu55Qq8cUtTUySvMHJFuqETOtGqcUuwPnoNw0PWMxcHyAqLBInnnw4i4o8Mz3nLhqRLIz4oG7tefQbVLyRCI2WeFF5eQHlEELW1kTlczkZN8I3K4J32dwp9gGBumBEKe26F3Llos0HYWJKo9Wx8xFPJ6Xg/iMrSiE/hksJZpdd74o4FWIwvxN3O7A0kGaApCLjE6wKa7nD9NYu30l+gThN5PaUCmlucBcm1M24qJbz91D4jzqJZ+2MxEJfjWRaEjmR+fwmjDb90Y7O/xl3fv6tqIl73y180jJZXFY6QABD39GwAalcMrf8JkO4B56A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3rxTVq/H0+GWbty7UP8TPTTIq3IwYryRTkANg0jiu34=;
 b=A5wfF0YdZHbkqNWIX6VWzSEtaD08yK4Zcs6mtsyfYoBC02B/ddZsst+ZPc8A3xz6G1uFFWGY37eVpF7UZZgsOX8UYW2yCN7PZUcp6V6C29xBGNK4PWOFFJYAdro5kNMa4yUwew5PR7Vr9dIw7TirywfNuDx0uGv5tX+9IFEmF79lKdMlbcd/FXNsbg2gqbzaIHHGX+cmGkQbpXHWyu2+bUm2b/CAkbN4HoP7IJD8DUJcvyU6/uuzwkXzHBs+2aROx+6WCEidf3f0mEpZzmNwlsDayN1mImNghuiWS9kuff9wxqaJd9wGqPtBNMZ+nwWrwqP8EXuauqWczr12bJzuPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3rxTVq/H0+GWbty7UP8TPTTIq3IwYryRTkANg0jiu34=;
 b=LmIh5/N81k89MWVTVpxmwR5yj6qz/g8vwLeVUo7gU9W03DQfWdc5fGmsB9ZB6U5Tsup8YJvgW4md1yeykWg+IKPkU5A9Luul/FG+ReQ5FZQxzwP7PBiDFVgePlaOzuhJJ/d2ZIIoOKOHxG4Lt/7dt4WMlUxDOiqb86fiasLr89c/+5jLfAIrT2jWoHbqI0T7s8VttMyHRkEivOCTjNOTIvYj5c6kgWTwRJzA6XUFixxdJ2l1BfvkIUfFy3RzChfGloK8OGLm6DiLCJL4RcPjs9Qn8Ho2TYoKRQtMdTLkuLSRlHOUn4pv6r3B/Dus3TyseZM+2kxdaLfWICrAv3yjQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by DS2PR12MB9751.namprd12.prod.outlook.com
 (2603:10b6:8:2ad::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:39:46 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 18:39:46 +0000
Message-ID: <5ba974ea-ed45-4df2-837d-d54000305e5e@nvidia.com>
Date: Wed, 9 Dec 2026 20:39:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net/mlx5e: Wait for flow setup outside
 encap_tbl_lock
To: Ziyu Zhang <ziyuzhang201@gmail.com>, saeedm@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, roid@nvidia.com,
 baijiaju1990@gmail.com
References: <20261130140215.66953-1-ziyuzhang201@gmail.com>
 <740d9273-5005-4562-9a84-7d56aeac7fe9@nvidia.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <740d9273-5005-4562-9a84-7d56aeac7fe9@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0026.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::13) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|DS2PR12MB9751:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bf0155b-d476-4df9-c8fe-08df5623cc65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261102123227099003|261028144727099003|261026140227099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	H22gl6pZ5PjXp5ttV+NB94Nt41nrnbb87Wjvw0avJUGIENI2oU5FVBZl1rU9yZyYiNLqIQCuMGT2BqT/eyvr+EgjZzV5H6DULIZgF0HYijEH+yKkwzn+zA1BoGwAE/AeCcBT2r6E4naXQ9ZI2Oa2fKRtu+DY+SIMjIzcuxLZQxSC1MiDOySUNEWtYj7/+P24SekqquShSDD8ZzqrMYybK7EViOybOAGTyHrpipBGDugWQIzRDaWFcTEzXlIPJci9fJfAwUjSP7P5UgWsq39Y/pXRheGyESGAvEHGrt6Zc8HgyBDFIoZuhewAJDqxUQD36s32iFKlEYQH/ZsbEXymdEr78zGdhRiosdHFTRWDZu8gsUgMu/Acfnmsx1fwMItrLizEKj0SL8CHXP2xE6u4zenzxfGzJl5y33leqhl8aO4uU6sOnsJuYzy+dM5vHlMSpeZDfHvAC1UfcyhAzW2be2kPjsKDe4DmvJb65Mo4HEQb3O0iF3q2pYdyl70u+O/FxmKjM7r4Be51j+gjFl5gsv8Fkm9b/V+4/OzzLEzrzKSzVwab/Q+eOagJqsASp6T/2tIQrCAwv1n2XIL0/i/7zExUBWK2vtc1MDsSnckpR8AnSopotm+54yOyOs3OQ5Ov8TjnTKWw30qkHv46WJYiih/vuHuBElT9rS6GXEs1O1Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVlYZDNIdlpBL1NKR29SZGx6KzY1OFBYb1dDRDlwekJickhqU2tRQlZoQk13?=
 =?utf-8?B?STl6VXhJejRvc0hpQjhMTlhTb0w2ck5TNWl1VHpjSElSd3NXV2xJK1I4ejd6?=
 =?utf-8?B?cnhlcFNHSWxCY2xWVXU5ZUNJQTROVWp2dk9UUVlqL1hibWtnS2RTNG1FTXVO?=
 =?utf-8?B?VlZqdTdqMDhLSzdSSzR1eEtsUFVSMjdEbDZFRnVDOTNycklWaTYwUFVMUmRm?=
 =?utf-8?B?a3RSQkJraXlmUmhNMDZwSVFhYjJZcEcxOWJGMUcrUW11ckdwOVkzcEtidi9R?=
 =?utf-8?B?UjZHY1Y2Z0tyN1QwRWg5cTBwVnUzQ21TOXhPVUhoc24xa0FNZFhIL0ExbE1N?=
 =?utf-8?B?R3ZtQzRjNUJQQlp0RmN3NXN5S3NlY281d3hzbHRGNVFvZGRJT0tNeU5OOXJL?=
 =?utf-8?B?N2dSR1JvZlhveDVGWmU1cHdIaE8vZWQ4WVhaUHVsRzZYbTVlcGVRdHZhOENG?=
 =?utf-8?B?eUIxcFpOS01VNTZGKzQ4Uzg0OElXY2owZm5wck1TRkErcWFWK1ZMdG1HWjdN?=
 =?utf-8?B?b3pWV0dGb1hWdWd5a1AzMlBaZHF3VFNqUDBKN08yTnBNcmMvRm9DeUdnaGxt?=
 =?utf-8?B?QXB3QW04bHNheU9uMUN6Wll4VU42cCtlNGdOa1J5bURzaE1mczhLOTZoc1Nq?=
 =?utf-8?B?MkxjN2k2SGhUY242R3JabWR6WW5pWlNkbTdjamtJaFNTajVKWFlOcUIxTVpO?=
 =?utf-8?B?VkVaS2xFVnlhTURNRk1hLzVaQyt4aExMNkhMckdGdWdYNk1TTUc2YkVWTitM?=
 =?utf-8?B?a0pGcFpkaUFhSTZwa2YvMEtzckx4Unc1QTlOYWhEZVhneS9NZWk2TEVoWUFq?=
 =?utf-8?B?ZDcvamJaVWhpWjF4elRtRkRLVzB4L0VVWHJacEt1akVHUm9oTDJUTTFBNDht?=
 =?utf-8?B?MVZjYnUwUjhlVWxENVAyVXd2SUZlR3c4SXV2NlpzOVVReEk3OVY1T0NuVjRs?=
 =?utf-8?B?ckVod3d1TkxGaEtqbnVUam9FNldKZ0gxOHBFRVoyMGFiVW1OQk5tN0FkT1Ez?=
 =?utf-8?B?WEsxYUZoRHc1RDF5R3ZjYVcyblBtbk1Gck8zWDdIZlZTNmY5SWVMWjlMdlNr?=
 =?utf-8?B?bzRURDNrazlldjc2YktFYkVFeUhSZTU5V3o4K3JGcXQ2WldJcmhGZUNYcmtO?=
 =?utf-8?B?M2RzYlJlZ25IVVlFTzIxRFowMzh5eWR2QTJTZVFPMlZYYVF1Z2pyYkdqZnA0?=
 =?utf-8?B?QXFJMEMrVVk5eHNTaWlCaUF1QkN5NWtveFJrNHBQeW5hSlpxWUp5ZEE3eVNa?=
 =?utf-8?B?TTJlSkRUZzRJYmV2SW9mN1hONUxZRUpiMm5HZ3d5enJPMkkwSVdlL3BTc3l5?=
 =?utf-8?B?aFFRVEw3cUpzWEVxdkk2eVlHdXlISVcrQ3lYM3g0QWQxajF1VUtPME5zc1Z3?=
 =?utf-8?B?ODUxWjBoWWJ0Ym5GQmcrNG5TTkcyaEdYdjh3aWJOdlkwNm5GMHJHbktrNHhn?=
 =?utf-8?B?Sk15MklPTlk3OEZRd0JLSUFvWGNwcEhHakZFaEF3VzdwZDhhRUVJRWJNTTdO?=
 =?utf-8?B?RkNvbVpsL2JhRk9mOWJINWFlQUNjVFpKOWt2Q1VFb3g3ckl4OXQxRmNXOU1k?=
 =?utf-8?B?ck9wcnpQbHNUU1JlZXRFT3gyU1VJOEJoZEUxZzR6eHhEaWwreE0rNTZGWkNG?=
 =?utf-8?B?cXZwODVJNW5pVDlJbHI3TFVUNGtHYlR0Tjd4SnkxV21NNVVvS292cVRnMHBT?=
 =?utf-8?B?WVJ0em83T0R3OGR5Wmpjb29DUCtLQURXcVowT2xyZlNSSGNKWFNObkQ3a3px?=
 =?utf-8?B?WmlRbVJMbHlIUG1zRDZUcnhpMkpKRkNVMjUvY2FPeUVHQWtMNitUaCtuMFpY?=
 =?utf-8?B?ejYwc0lzeitqMWFVd2FTVE9BREt6U3FKTGZrdHpmTWkvK1VRZjZ0MEdBNWkw?=
 =?utf-8?B?QyswV1c2M2xXb1d0UXVLOVQ2S3Vjb2tTMkU3TXMvTWNsVlF4TTNBbFE5NUky?=
 =?utf-8?B?TS9xK2dISzVkNGIrRkZNR203a0VLZ1FPN3ZJSUtWbG50N0pjbXo4dGdLMnFS?=
 =?utf-8?B?YVhVcXRFSUh0dSt2UWtoVjlxaVhmRUlQRVA2T1RtUExCMWdncTY2RlVqY3Nv?=
 =?utf-8?B?TTV0K1JEWXFZbDFDdDVudWpMODJNMzIzUmFIQjR5YzgxWlpSUk50WFlodlVz?=
 =?utf-8?B?cHlDbURHL3MxcVBZTENBNTRaYkdnOThGa3g0MHB3c3VheFAyK3NOY1R6MVZK?=
 =?utf-8?B?dFJFU1MzckdiZ3ltcWg1U3hPQ21jUkhyUkl6Q09ueDE2UVl6cnRMMm9ld0k3?=
 =?utf-8?B?bmVDYjVTWjNmN0xIcXJuS1FkWW1lT1RFTzFMVExLdmJ2T0NBaTlHa0FCZ2pN?=
 =?utf-8?B?bUdBdG1BOVBQa09XUTFQWlRJNi9VNXE4Y0tFS2xSYzJGcStGZDJOdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bf0155b-d476-4df9-c8fe-08df5623cc65
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:39:46.5443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fja4x84sQ1xGOfC7gOKCCe5uUPCMeOUl7TRhPTqofIDqSUnSKlLu6861YIXjdjph/yp/eNqXxw/xIhfYCgtmUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9751



On 01/12/2026 19:14, Tariq Toukan wrote:
> 
> 
> On 30/11/2026 16:02, Ziyu Zhang wrote:
>> A post action can attach an FDB flow to an encap entry before flow
>> setup finishes. A neighbour or FIB update can then take encap_tbl_lock
>> and wait for init_done. For a TUN_RX flow the add path still needs the
>> same mutex in mlx5e_attach_decap_route(), so even a successful add can
>> block indefinitely. Parse error cleanup also needs the mutex to detach
>> the flow.
>>
>> Wait on the eswitch until all flows attached to the affected entry or
>> route are ready. Drop encap_tbl_lock while sleeping and rescan the lists
>> under the mutex before applying the update. A waiter holds no reference
>> to a partially initialized flow. Failed adds can therefore tear it down
>> and wake the waiter after detach. Successful adds publish their state
>> before waking waiters, as do flows retained for multipath retry.
>>
>> Process the encap entry even if no flow reference could be taken. A new
>> flow can reuse that entry before the deleting flow detaches, so the FIB
>> event must invalidate or rebuild its cached header.
> 
> unrelated change?
> 
>> Remove post-action
>> rules, including an extra split rule, before signalling del_hw_done so
>> the update can release the reformat object safely.
>>
> 
> unrelated change?
> 
>> This possible bug was found by our experimental static analysis tool,
>> which analyzes lock usage and completion-based synchronization to detect
>> potential deadlock patterns.
>>
>> Fixes: 8300f225268b ("net/mlx5e: Create new flow attr for multi table 
>> actions")
>> Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>> ---
>> Changes in v3:
>> - Drop encap_tbl_lock while waiting for flow setup in both the neighbour
>>    and FIB update paths. Rescan after wakeup so failed adds can detach.
>> - Update the encap entry even with an empty flow list and retire
>>    post-action rules before signalling del_hw_done.
>>
>> v2: https://lore.kernel.org/r/20261126084216.26436-1- 
>> ziyuzhang201@gmail.com
>>
>>   .../ethernet/mellanox/mlx5/core/en/rep/tc.c   |  3 ++
>>   .../ethernet/mellanox/mlx5/core/en/tc_priv.h  |  2 +-
>>   .../mellanox/mlx5/core/en/tc_tun_encap.c      | 43 +++++++++++++++++--
>>   .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 27 ++++++++++--
>>   .../net/ethernet/mellanox/mlx5/core/en_tc.h   |  1 +
>>   .../net/ethernet/mellanox/mlx5/core/eswitch.c |  1 +
>>   .../net/ethernet/mellanox/mlx5/core/eswitch.h |  1 +
>>   7 files changed, 70 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c b/ 
>> drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
>> index e1ebc9b2d061..1522458213bf 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
>> @@ -103,6 +103,9 @@ void mlx5e_rep_update_flows(struct mlx5e_priv *priv,
>>       if (encap_connected == neigh_connected && ether_addr_equal(e- 
>> >h_dest, ha))
>>           goto unlock;
>> +    wait_event_cmd(esw->offloads.encap_flow_wait, 
>> mlx5e_encap_flows_ready(e),
>> +               mutex_unlock(&esw->offloads.encap_tbl_lock),
>> +               mutex_lock(&esw->offloads.encap_tbl_lock));
> 
> How do you bound this wait?
> 
> Today the update keeps encap_tbl_lock while it waits, so no new flow
> can attach, and it only waits for the flows that are already in setup.
> 
> Thanks,
> Tariq

pw-bot: cr
