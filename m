Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797326923;
	b=nq/hjqRHQu08aBdLH72vxQBIhWh45Oyye0e2NoQoRxibiVJwkWiVYM+jqbIh+oCEKMUT
	 iHwPSIMtN2uXaw2XQ5dquvMCo2YvyrfZYk5zrvSZRmPvcqRPEq9URnkJX2wazs8sxOHJg
	 IIiHCGgvCZDGOQ7r9kHOcNUullGwSYe60SbVKsRpzETneMSJfKBUhCgBET3m1IxUCX0eR
	 zhnKgUjEf07sE4GguVaZEvtqNBZg7SYi9g1gG3A8AOBwR6iyXv/CJlJVAc2kuEz4MZoZs
	 +Bt2AGvSAij6mbm9SnV80cimLZA0+sndZoRacD80FCyLJaNvMx+LISxJybLOsCNiYdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326923;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=v/F+lwHhF5eOlenRw75EDvs97n7T8EXXYG0thD9EmVY=;
	b=1ir5rtwe4Su1evFNlo0W/i3+i7QlS6p4/nSRSyULbpnjylrQtyYyjqjIz+gEq+Sv2df8
	 ttpmocv5vmZWUnWWCgKfdpqdkfEKtIMMXr2vgdrytTAbmPRm9gTlFHy/PU8YCwru8nfTH
	 A/+9bLWDF7k8BoxvZkJak5P2T1dqZP8EHs7jy92HhsNr1jfq+Buf1BKp9k5BQDsxwkYak
	 lutbsJVK7zTDdOU1pIr2eiUAUNb3RwXvZhwMIsYbfPXcFHZg0AiJRYaS9ASEZP8PLMJMV
	 vJ+jQ6SDWWZxYBtHVF3ssONrd2epO/kRb/vSSvqjSM+KyQrND1niEDoijXM9SWgL8Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dU1AeSB3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.36
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010036.outbound.protection.outlook.com [52.101.56.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71C7606A31D;
	Tue, 15 Dec 2026 09:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dU1AeSB3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G+DqayaTz+UJ/Qz2YS2DxWvFsybWB4tHM2GtLV5Jd7BQcKWYJOHQqcCVMKETrZ2UZDJwpFfI+hKGDgFuktOiC2C7FC4JfK2cRRKADmBoif9kIL9qMsDgt1LiP8aHhRuW9AzNCzz8MeUoP2sub+pP7QU3tBe0IKXiUxjAjvo9UIWs161BqdLAf0W/r6V9hKrAmzAFQWaEOyW7gNpV07z03K6ZLECEFGuJZwp1K0HmUETWFEKlTGNvLRXI13Qk6p6iy5sjDpQSIuYSvjRP9Sy/+q39Rw6Zv1xmWqjzbpGV4d1lb/ExsJPWscyUc9yfY1ENeURjWUfFRbRdYU4o17b1tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v/F+lwHhF5eOlenRw75EDvs97n7T8EXXYG0thD9EmVY=;
 b=gRsRw4v3wVF4r2FSixDNhhwlq4jece7FGEDXHsB4hSAcU3SMDYQaoS51Epwrv2yYIEXDmFx/Vgxa99bTlxfF9/tgd9SwNXwZBphe88PQcMUIGQhOPlM5IgddMVfmZmUO5A0qBC/kAE1BGDnOdunBgGX1szCdrXGz8lHcFrKaOzxu+BsrDKF7s6V9/bMqzkIH+t8yHWj6GxSQ5zO6t7NzHGSKi4kcRu3mFICdzbEpew7nBJRKf4mOKrnq5B6aL1tOEBnnVRZgFVl2Dk8ZRd0504Y2LdEVFvvXXDVoClIf6X0IVa8l1EK4+8HtaxT4Bia7TI3FJLGPXmFZ/zwee4kW7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v/F+lwHhF5eOlenRw75EDvs97n7T8EXXYG0thD9EmVY=;
 b=dU1AeSB3QFCvwIeVNsEZnaapHJ4ocyirJJIcD9itpUJ87zt6aq94JzOfA9xi/SDabbDW6XTvnZhh1GoO9otCSU1c1nOYVZuUfrEo6eFORCX9i423VuwS3xjMs8iNdCzAKBHifhmCgNXbZ3tQfAX9dKCNb5cQQeGgtcSDYEwVUTAg+HrXdYXXmyiPzYNxUFY+7S32uN1XZ3VTSqelnzwcW9rJSjBWQ4J56MW9YvYKgEnIdF7G6punnb7Ezwji5JXNd2l5Xf8RGlxTGtBzjVGCtXzxeLYhGHHuT54A0nJcNtcKsdUe6oXCrgMP3Kzav/OJ4PvLX71zGSCTNyAjfSs/pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by DM6PR12MB4297.namprd12.prod.outlook.com
 (2603:10b6:5:211::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 09:28:39 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 09:28:39 +0000
Message-ID: <1cad97a9-3877-45aa-8789-ffc3e117bdd5@nvidia.com>
Date: Tue, 15 Dec 2026 11:28:34 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] mlx5: Propagate data direct notifier
 registration errors
To: lirongqing <lirongqing@baidu.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261212042819.1872-1-lirongqing@baidu.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261212042819.1872-1-lirongqing@baidu.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To IA4PR12MB932075.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|DM6PR12MB4297:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a11678e-a179-4c7a-2a65-08df5a8dcd2e
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|921020|18002099003|22082099003|261028144727099003|56012099006|261102130727099003|261021121427099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gOH3kBeCoIb4oxJHdo0s+bQI/MgVsgK3LK4xcsbzN1IXufa7Y97p9PR8+SZVUENb9LCtQ9Qs/AD0nzFPFXgbTWXe55DCntVQatin95Y6txT2sZ/TSzjZZmobRxSLceYKU6ClUj1K+ViiFgKGGp3nIGFZHTPjwfv+9kczjwSOpeRB976mVjHZnIz80Voxuu3MiRs/jr44wJ0pHuWUlJ0xGxeYlMMv8gs63huAS3pezdpjuh7FqykIuViepS3suLyYk3rsUNqnaQQ7/ZVQ9Ry8A2rNecGkfVHupY40/UiLvc7SM/MWH+KaxH9Cu0mieHEaklT6Ndgdsau/4J2Zjh8vKEraAAYtZZv2yOoZmeS9mD8EWBX5g6JY5dmagbxAK6JWTVWeWnsUc+CDX9mIyQs2lXqdh+oe1TwWRAttlXJoCD0dVYCa1UHLrc7Wsuw0bnLovIR3NebEzYZROBVkrldeY08wa9h0qXipbkIkmy8QJfUXcOXEDn+/VrZu/DkXeCkJkp9nzoSN7CN8sRSijivIUlSrb8JmYTDgmXsGDs0gR3yY53aUosv+4kj6pwltoHmWaRMkgn55B6pbMB3Li3u4YcU37MF+V1hrNei/SJ9FWzKwsK7/DMH8ZXzCFtDHxy9DndnzD9mW1lGPYDwqWb4Bz9wHwdIk2FkZ/Ta+XaJncgaa8QaX1yXPkOuetPZDT4kpTt+IepwjGr7LAFEy6iNDwQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(261028144727099003)(56012099006)(261102130727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Wjc5c05CS001Q2l0bFZzaEF6aVpuem9GSmdCSU16MHdYOGlsR1dQeGpoZFBy?=
 =?utf-8?B?YWJDMHJCMnRSTWlZZHNxK0hGWkJtL3VzY0hSWm54OVdYTjhPM05qZFFhTFRv?=
 =?utf-8?B?bHA5VXRZaVVPWTZuNFhxelhSRnoxeklTeVI1blRsdE9TUERBVzFBaVhNOTZ4?=
 =?utf-8?B?UzBOSXJkclF5cWlCTFNMeUl2K0g3WXQ2Y1dydUdlQXlMWGlIMHhwWDhBcDlY?=
 =?utf-8?B?dW5oaVgvL3dVMkRZQjBVcFlETjJzUzZYY3kxVW9xZzlJa0JDdENQV2VrMUpQ?=
 =?utf-8?B?WFZNaDNaRHAyRTRKQ0FNYXJwMHpqNTMrRGg4Q2VGODRjVGhRa3RNU1F6UnU4?=
 =?utf-8?B?SGZ1bk9ydVVPbkR6SXJnandGamNtRTJoYzdoSlg2Y1lqSmhyYnpxczBXMFFL?=
 =?utf-8?B?UVZ5Z3Uxc0x0REkwL2M4ZUN6c2NLdENkU2E0ZjVpT0t5YkFhanh4ZE15WmVB?=
 =?utf-8?B?UzJhZFl2dHI2L2ZJMk5KaGJTbDZLa2ZNVE5oK0U1enplNCtKNzZIRjFVRjhm?=
 =?utf-8?B?dEJWWTYyTi9KZzUybG1wVjVENjVwOW0xOVFqK09RNDZWdWNpd3lyUG5tUmd3?=
 =?utf-8?B?dWdpdGJzTWxCd1IxMGszM2VuUis5MGVDbjFGanJYUk1XeDVuNlFISURDZnNF?=
 =?utf-8?B?VkxwQmVSc1J3RVkvYTArN2h5S05JZEdKcXZHYzhJZGc4VU9TcEt1Z3VmSktH?=
 =?utf-8?B?Y1VCZGR5ZWQ3RFRKV29mSFVTUmFPNVhTQU5lcnA3UDZDMjhNb2hxTEpKZnlW?=
 =?utf-8?B?U2dZeTQ4K0FnWG5aNndVN1RIcnpWbnJGOEcwNE5xL1kyTXlvSTVrUGI3V0t5?=
 =?utf-8?B?ekorS0dpODZEdndQMkNsMURWekFnVlRJS2t1eXpIc25naWdWb3RKOGdJK3NF?=
 =?utf-8?B?bVVTUk9URm5PVXhHOWZLb3RFdU5HRkZMR2UvNDJVQ0VXWSt4ZnlNWHlCUWs5?=
 =?utf-8?B?RWlmTldUb3NXQzFCczd4dXdkUkxIdEc1SndzcWUxU3BkR0ZTNEx5NmVsT3Nm?=
 =?utf-8?B?SGRWaDZVVU9ZblZIaGtHcUo0cU1VUllmSlhyWEM1Mjd4N1RKUW1CYWpCNlJK?=
 =?utf-8?B?aG9lRFBabGp5cDJRenJsVi9Ta3RCR1dkQkRBaitrVFMvSlhXekFWb0htdmxD?=
 =?utf-8?B?cXBXZ1dselV5SUtrckN0S3F0UWRCVHNGbTIzdXo0N3N6S2k4R25ydVR4WlpI?=
 =?utf-8?B?dXJKNmcvajBjQnNqN3NUbTIrUmJrSVJVZVVHTzQ5Y256Y2lEWWp3RC94K1lK?=
 =?utf-8?B?QVJ1eUF5T0Vhc2dZTFU4VnZNNnpiL3N6bGtQUkg0ZjZJL1hNeUJtc1VFeDVm?=
 =?utf-8?B?MDFQZE1lcWNqeFNQRUVvTC9iSFgrSG1MOVkxeXhsQVZiRWlnR045cXc4ckRv?=
 =?utf-8?B?bWliQyt1bGJMdS9KMlhHc2lmWUVhb25yU0EvbGxFTDFGYUI2czNWSkR5T0F2?=
 =?utf-8?B?eDVudUZLSmIyRVM1ZjNCcVV6OGVmMlFsWWkzWWljVjNrNGQ5TjBGQU1sQjAz?=
 =?utf-8?B?ejFkV0JhZ2h4RVlRL1hkd3pDMWZGWjJrTjBMd1o0SXlTTmIxUlRCQTlwL25B?=
 =?utf-8?B?eVJsMzQyYWlhTWlzbUNlTnlIbDM2L1BRZUtXa2RQNE5kS3BRdHpheWlDMzNO?=
 =?utf-8?B?anYrUzN6Si9KSUN3OWp0dGhIbDBCL3VzMURNUi8rMHFNcmtpN1hVbDkwV1Va?=
 =?utf-8?B?ME54R3RBNjBEZHVnSDBjUGZhbWtxYWdMWk5FRnF6bnlNR2ViVnJTMUpWNnVJ?=
 =?utf-8?B?ejEzaGI3ZVBuU016L1BlN3hiMG9nNm01OGFscTVFdGF0QWlsTjFVZUlEVWQ5?=
 =?utf-8?B?VXA5TFIwNmFrcU50ZFo2MHpQcE9hOVNRbUpnUjJDWnhQV2xSN3VyUUMwQjFJ?=
 =?utf-8?B?NS9zTFVJV0dnSDNRY1Avdk9qOE1BaHZONVoyejl5cnVzM3BMakxmakMwWTZz?=
 =?utf-8?B?WXVzMUJlblJKSk51ODg1VGdsYU9mbEt0NTVVemtYZjBZVDR5SUFnK09Ca3JL?=
 =?utf-8?B?M0NvdVVnSUZQaUo0VVBHcVRlZnNNb0Q2T3R2MFhOK0tsV1pKM1hwejRoVi9M?=
 =?utf-8?B?OVRjbDA5SzZkYUlaQTFTemZVazZQT1dPZFpsa213RlgrUWQ4MWhhWGQ1Nk5B?=
 =?utf-8?B?SE9GbGUxWmwyYU9GK253TnNpNE9IaUI0dThZcnBQK1VoaG14ZXJJQ3V1WWwy?=
 =?utf-8?B?a05KVzJVWU1oSHJwdnBOOXZ5V1Y0aUk2WFFKOXVPZmRwb0d3RlM1Z01DL2xq?=
 =?utf-8?B?QmJmUHRSUjVaQUhDdjZORGx6S1VlZUZId0JIMFMwbkFzT1ZIdXRzR3NCREhZ?=
 =?utf-8?B?bHk1UUc3UkdEK2J0NnBjYTZ0L2pwVktLYjNOU0VETEZGcFkyK3NDQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a11678e-a179-4c7a-2a65-08df5a8dcd2e
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:28:39.0823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0vhR5GLOeebA4NDW9ng/UCHshTjnKVsVfxOfvLgSCgwtvoNnTBzxSQlBo5qJSYrALnBAXFZLZYdvSDoP+bqfiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4297



On 12/12/2026 6:28, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> mlx5_data_direct_register() ignores the return value of
> blocking_notifier_chain_register() and always reports success, hiding a
> failed registration from mlx5_ib_data_direct_init().
> 
> Found by code inspection and only compile-tested.
> 
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> ---
>   drivers/net/ethernet/mellanox/mlx5/core/data_direct.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c b/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c
> index 5afb11a..70e9a42 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/data_direct.c
> @@ -277,9 +277,7 @@ int mlx5_data_direct_register(struct mlx5_core_dev *mdev,
>   
>   	reg = container_of(mdev->data_direct,
>   			   struct mlx5_data_direct_registration, dd);
> -	blocking_notifier_chain_register(&reg->users, nb);
> -
> -	return 0;
> +	return blocking_notifier_chain_register(&reg->users, nb);
>   }
>   EXPORT_SYMBOL_GPL(mlx5_data_direct_register);
>   

Nit: the subject prefix for mlx5 core patches is "net/mlx5: ".

Thanks,
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
