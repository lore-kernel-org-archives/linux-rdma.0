Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608224;
	b=NlgcOpH4UEcXUkC9oPOODDapf+/WFIIC6sOplZ+SFFaY5eezxhdiktdqEsOVbLBRMrVC
	 UU7mZMlHyP6zHKT5VyATuXkDuFBoEG4u2XrfScuUsRF8AE21tL7XaXRsaiJ1A9pHdemrq
	 /WdeKB0vfZwIcSzrvE6NWF+5QVFV+F0GB4UeXd4NK7DAN8Ruy0N9v37PWpOUWa5Rm9nTK
	 WeTPE5BzlmEKkzN5pbBqglKFngMGVwzwafPOSq2a9Xi+1AQv5HtOdD3cixUB4y9SwFs13
	 MRuH37Iw6CgFzZxMCw3lIchOdk49IXZSwuQ1e1XS68SscdT/3aOxfZflcRKl2DABPFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608224;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=F7Io7xC9slvJohMvPw76Nd0L+tC6O1V1eXZDF9sXwEY=;
	b=4wtOkSzh48jeCKY2AOyZ0uHIGtiZkgkSoJADNfd146QbYFONZKksZbKPKOGflVL/YpcF
	 ANWnIDk/tZMl9IvuaJusjlWKvviqR9MdrUtwkREJLmU0tQ9OYfWp7ngWsCGLBMKMYoRrZ
	 ih2M9BOFAiPFRKGW3/u4cCwJ6aaghEunsJu1wm9ze0lacMs910+nhd2gVr6JUis+xp94V
	 QaiZSYkpQ37QkdnHrXIZJdjvNvMd5+Q8ieU+vZGDJ3d5k14polXY5UXEFy85DakvbdztY
	 rf3tjFD9F0yIFZR9KjEVeeRMCnxjB65gxdwKLH4q3RrECKqkQjzLEqfPIv7iMPI67JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tIoxKaNS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.21
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011021.outbound.protection.outlook.com [40.93.194.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCFC606A336;
	Fri, 18 Dec 2026 15:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DCFC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tIoxKaNS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TM7oRChYWmKkUHr/0RAWd5WLcZnkSeVrYahyuG4QQulOg0ARvdlxdaQLvpKwKRjLCam4xyGhKtlJLhklbNfPesp9TlbMlBe83LM1FKqMs7z0Yq6+YhlRiLtZnnZ676Z7HrKTKxH/ZMhReBjSID4W4EBkua5EH2FFTSKmuhY/XH+M+HhMDiF4AWxNg4eO8e6YsGotjq+hp6ILQ82j1xMcpyqyMGQJk/YC+rCEptDCpnDBEysmVK3+wa+xn7hRCQH4yLPyn40quRmD3tMdQvkp4CRnpCn393o1PLIF6OZy/6lEx4CWGNSaTZ5WTY/dqEc3Kj5A9m/oIhLqHC8yhpl2sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F7Io7xC9slvJohMvPw76Nd0L+tC6O1V1eXZDF9sXwEY=;
 b=g/jqQbfvrEtqvCycBgV5IyTcaJZQCs1u7+AfdYlMjiEEmh0FIF9X2J4Ee6+7/M6n1rZ89HZRD9ZbAlBtOa+RgcEjeKBYaaCrBVXlx8+zGFgNIm5NC2liUD2uMB3fxFtgR9rj98bpF3s6bFuNXdMIpLmQl6ueYN9klkYo3akgyUl1pc8Uuhk4rTJMNP4qV7u8vhBuwlY2HFTHLNSYiQX3zQdcFuVgNAGotY/CGLyKTRRNVe0kpNe7RFqiv9tdUGSE2HitP/P5ha9qtiW/igwzN0+EtNYCG2+pO4b4jawnR2RW8SSC/IKDVvFNBJ1+lwM80l8WvbB3hx8P4rx2XRN76w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F7Io7xC9slvJohMvPw76Nd0L+tC6O1V1eXZDF9sXwEY=;
 b=tIoxKaNSXzWr1bkrTWKHhIiNTv+pW9bPNbZB6v3zrR/C1REqy4KcAy7iJjEdT2LHlE9CsFc645k6dgM17odO4uyVjfFZDGDnvMLTK7qqDadvKZZZF8L8y0w8ZY/qeo97SNaDbDjLwmuaViva1GahaLeGRViAfgHVh34j74HGwa/V+wfJym7NfdMsqjq6Y+k4ZoIZ7vFKR7NjPgV2E9XFIoGQScWVbhshwt2+4MBEslE0IAgz9+1X3vcjE5KX0I9mAEw650pPupInrAKOlEpA45j4lPn3+MIS8nOkdgJoTbHAuIbRFO7aADDljTNS7m1mBDU70kKRjt4sS9hK3vXCSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by DS0PR12MB7748.namprd12.prod.outlook.com
 (2603:10b6:8:130::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 15:36:55 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:36:55 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 17:36:51 +0200
Message-Id: <DNNYXG1ZLEGE.2WSXUCBN7YG4D@nvidia.com>
From: "Dragos Tatulea" <dtatulea@nvidia.com>
To: "Etienne AUJAMES" <eaujames@ddn.com>, "Tariq Toukan"
 <tariqt@nvidia.com>, "Saeed Mahameed" <saeedm@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, "Dragos Tatulea" <dtatulea@nvidia.com>,
 "Mark Bloch" <mbloch@nvidia.com>
Cc: <netdev@vger.kernel.org>, <linux-rdma@vger.kernel.org>, "Feng Liu"
 <feliu@nvidia.com>, "David S. Miller" <davem@davemloft.net>, "COURRIER
 Guillaume" <guillaume.courrier@cea.fr>, "Jean-Francois LASSIGNARDIE"
 <jean-francois.lassignardie@bull.com>
Subject: Re: [PATCH net RESEND 0/3] net/mlx5e: IPoIB, fix PKEY child
 channel_stats handling on rx
X-Mailer: aerc 0.21.0
References: <cover.1797345886.git.eaujames@ddn.com>
In-Reply-To: <cover.1797345886.git.eaujames@ddn.com>
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To CHAPR12MB999248.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|DS0PR12MB7748:EE_
X-MS-Office365-Filtering-Correlation-Id: 58dd2ff6-b818-4728-4838-08df5d1cbea9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	YruRZJEobL9XTDXXfGkNRQ011hgWyPb1jbaq3Qf5hkyOO/ChcbvzGHU3HivBd3J+gQxmorIlOuRUBSMhvipn7xqmBm7QcTdXW9whwBRHoeNSw4WY7M0fXdnPAOA01EHevT/rfJbatiTB3YzbQygBI8o7t5tHOU29Cpb585yHc3gEGAAhrP1xutMGs/p88l4aUDPdPJSO2l6T99Z0CG81jhqHVu7nD1vAgO3L8oIdKBxtXWFquUYQAnlIAbH/7KWAT9mfc546srqUl0JiFGIiRS8JR1J3+T3rA5USQrPjhGAck+eXxHoKgxkK+oGHkM6gvPfRyx95nB0FViAJ3Kcoh5jO49OeZJSfmhtRYgh5LpG0V6aHtcSNA9bjYD6wXLk3S52Nr+5UnFg+X4bTCbcazwSo6UoJXOncS5XrKspagBsU/TcPzpMWu00hJN7riWWflU2R1+lePgpmXOzbFucOdqy9dxchNK8FnW1rJDqV3OMAWXr37Utv/OirnCZ60zRRMsqxX67fe8x7e0k/JIDrtD3y1r+bCEmRcVSKJTvY8FvhA6C+GBs5YIxSJ7y5mYgEtb+cCEueFR7mi79GOw+3fal/kPq39TXzLAqOnAkQ0kvMOVZdBL8VGlvaigPjyxiog0Wr88JO1Q4gCoywvx/V/J8AtFmr+Nt8nakPMfPzxHM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b2dwaGN5bktjTW1wc3R4aUJyak1GRmc5d04yL3p6d1hCc01vRjFZYnNzUHl3?=
 =?utf-8?B?K2xyNkY0UXlYbW1KaVp1eXNZRXZTZWd6M0phUG9kZFQ5MTBqQ3FjbXZoN0pY?=
 =?utf-8?B?WUJTR0F6a3JRVktyMWRubTRSMHdxS08vVHZ3SElxSXlMcWV4OTZDTjNyeUsw?=
 =?utf-8?B?NGlyTnc3b20vWkN6Vmh0U0xtcFl5T25ENzQ4Unc2TklnRHF2VDA4NkM1YUZn?=
 =?utf-8?B?QjJONERDZVJhRkQ5MWZsU3RxQjRtYVJ4WGRFdGhXV3RJdXM1c0VMcERicjJ4?=
 =?utf-8?B?Vmk3bm5qNW1ZZXNTR2V0a2hCUWRpQ2dZcVVERHRFU25HMjBrUncrS2FCTXBI?=
 =?utf-8?B?SzdOOVN4cDhzWEY4S0tDRVU3QytRZ1B0czNTYXNsVERJT3A4bFkvY3J2U2hH?=
 =?utf-8?B?V3F4c1UxRzREMHlYODlmSGs2ZGg0NVBhekYxSGZpajllWVRJUTVsNkRSc3Ay?=
 =?utf-8?B?RmlJNWhRMHM0a29WaTc3cmY2TWF3Ni8vY3JIQmxtSG5FcnBibEE4UE1qbS8r?=
 =?utf-8?B?THhCdVI1VHR2SklMZkpQVVJOSkNOczhMK1dHTmtUb09yNlc2TVMxOUZtV3d3?=
 =?utf-8?B?UFJiWU1mYlg4UWJKR3NHR1UvdnhkVTFKTUVVZW1jUVpDWElYQ05kVTZBVGxt?=
 =?utf-8?B?YUpEZ1VtVUMzcUx5NzB6VndHTFQ0RVYra1RCK3lTOUlUVzhrN2dwTXpYOUxV?=
 =?utf-8?B?SmdWNjVIREJRaGpBbkNzcnVQaDYrcWcyYjFBdlJxYzJrcFd0cDRKd044V3hY?=
 =?utf-8?B?RCtWS0RxRXNqL1EzbWxnanh0MjBxVmxLbTA3MEJ4djBZZXlPSlVDMktRYmE0?=
 =?utf-8?B?VHdpT1lpTHZhSThjM2RURVVXMDlRVGtxaU42d0N3YkxoUEpuRXV5OXJDUEtr?=
 =?utf-8?B?S21PWitTaVZMaDA3VkIxbWJyT2xjbzU5OVoycVVMNjZ2bUttbFBpUjY4ZTFa?=
 =?utf-8?B?ekFMVHJNbmxMdUw5WWxJck13dUNrQW5VTk1Iczhia09sMDM1MFdsTkV3djQ1?=
 =?utf-8?B?ZG1OUWoweG4rRnIxMWpsSzBPVERyd3k4enpyZzM1RUtHbW4rR0Y0UjFkcU1i?=
 =?utf-8?B?dEk5OEViMklJM1JmVlhnaXpvWXlZd0FlR0VCbmNYRUhIamxSYUdjNDluRlMz?=
 =?utf-8?B?cjFRWU5reWorUU5TWnp5VmQ1eDYzdlhtL2FuRmlHcW51SkRnVElwMGhOdmJO?=
 =?utf-8?B?ckUxbTZJN1ZKSWFzdm5raUtLWVloU3FKcFdrRkJKTUJtNERzTmZ3eUV5K2Y1?=
 =?utf-8?B?L0toUjRkbnpHendrZkZDNlB2ZkExYTZrSkJTZWRtaFkwU29UelpQc3FvWHFh?=
 =?utf-8?B?R1plaEt4eExhbHJwRU1ScHhqeWU1Zytnek9JdmNyZGV5KzF0aGR2SVV5SXQz?=
 =?utf-8?B?UHVpbGdXOExWZkRSTCtKd2dlTDFMY21jOXYxQ3VGcUlDVlRKQ2hjQktWSXpi?=
 =?utf-8?B?UW8vY0ErSnJ4OG9aVUJSWlBjQmRSYjZnN1NyWk9SRFZwblRpbmpEelV3bEJB?=
 =?utf-8?B?Q25vZFdURUI2UDVGL3JKVTkvazI2MzhscVVGNjJpT1VUTmV0OUhBcFFkWTM1?=
 =?utf-8?B?YVNwNUl3RTZuTmNLYWYrN0VRWXdQNkliNC9XOWpmRXVwYmVHRkRJM3EvdnRw?=
 =?utf-8?B?MFlsUUdFcXR6cjN2SWxGcDZZdk1nMGxUOUpzMkQ3YnNrazVBUmFhaXdzVW1a?=
 =?utf-8?B?SlF1emhRdEk1akpTVnpxNmNWTUExak5FTm5HSFpncHAwbzFsVW1DakJpWk5E?=
 =?utf-8?B?NDZtbE84eUlzYVJxSStFWm4rUVk4QktZWnBJMzUxUFFlekM3ZGtFYWY2U01M?=
 =?utf-8?B?bGJjckZhY3J0OWptOHlGaTAxQzYybHhQNUdtZUxKOUtDRlM0UWc0d3ZYT0hM?=
 =?utf-8?B?TUNZRFY4cEJoSUFydGIrWXpTT1NydnVSK1NXbEo5aVhEQnJjbjNNOVNoOUJr?=
 =?utf-8?B?V2E3czA4SWpZMHp5QmR6SC9ncjkxcUpWenJtMW9IYUxEWWcwSkJxYWYwZ1Bq?=
 =?utf-8?B?L1F4d3hTeElhMkF2REltL3EvSkJoeXhpUVpIU0RrOUJVM2hsdWJ2cDg3WVI2?=
 =?utf-8?B?NkxxNFV4MGNhWUtiMjA5dmhFbGVyb0pLQVUxbUdJclFERkxZdElWR2lGU3ZF?=
 =?utf-8?B?VG95R25kYWpDTGNjVGpoUDNRSHMrQVBwQjNabjRuZ2F5TXFoa3prWDJ1ZzlS?=
 =?utf-8?B?ZWZTL01PTGtCYnpiL1EreVRCV3VqWEdpV01NRytXd1dXekN5MkZ0S1NvaE5v?=
 =?utf-8?B?VmlqdHEzM3RlOU9ackpOdVpZLzlXa2NsSE5TVnE1WTVlTjFicGpPTmhGYkli?=
 =?utf-8?B?ckxkYnRJTXRiRGF2WDBlM0tKQnp1NzhCM29yeGRMWFk5Vkx5ZTFKUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58dd2ff6-b818-4728-4838-08df5d1cbea9
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:36:55.0294
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iKMHLwRjvigS10dHHJAlzD1hQq+OtEKuN7GMY8nGy/II3AQUkbjau33TvI9FxfcENkaGhp/ZeouDR8i2LDcL8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7748

On Tue Dec 15, 2026 at 5:16 PM IST, Etienne AUJAMES wrote:
> A PKEY child receives on the parent's channels. mlx5i_complete_rx_cqe()
> accounts child packets in the child's channel_stats[], indexed by the
> parent's rq->ix. Those entries are allocated by mlx5e_open_channels(), bu=
t
> mlx5i_pkey_open() adds the underlay QPN steering rule before calling it, =
so
> the parent's NAPI can hit a NULL channel_stats[] on the child.
>
> Hit in production with MOFED 24.10:
>
>  crash> bt -s
>  PID: 0  CPU: 42   COMMAND: "swapper/42"
>  ...
>   #7 page_fault+30
>      [exception RIP: mlx5i_handle_rx_cqe+308]
>   #8 mlx5e_poll_rx_cq+154  [mlx5_core]
>   #9 mlx5e_napi_poll+240  [mlx5_core]
>  #10 __napi_poll+45
>  #11 net_rx_action+594
>  #12 __softirqentry_text_start+220
>  #13 irq_exit_rcu+198
>  #14 irq_exit+10
>  #15 do_IRQ+127
>
>  crash> bt -s 4970
>  PID: 4970 CPU: 49   COMMAND: "ip"
>  ...
>   #3 wait_for_completion_timeout+141
>   #4 cmd_exec+2460  [mlx5_core]
>   #5 mlx5_cmd_do+30  [mlx5_core]
>   #6 mlx5_cmd_exec+23  [mlx5_core]
>   #7 mlx5_core_modify_cq+99  [mlx5_core]
>   #8 mlx5_core_modify_cq_moderation+107  [mlx5_core]
>   #9 mlx5e_open_cq+249  [mlx5_core]
>  #10 mlx5e_open_channels+1437  [mlx5_core]
>  #11 mlx5i_pkey_open+157  [mlx5_core]
>  #12 ipoib_ib_dev_open+102  [ib_ipoib]
>  #13 ipoib_open+61  [ib_ipoib]
>  #14 __dev_open+209
>  #15 __dev_change_flags+437
>  #16 dev_change_flags+33
>  #17 do_setlink+2008
>  #18 __rtnl_newlink+1285
>  #19 rtnl_newlink+67
>  #20 rtnetlink_rcv_msg+693
>  #21 netlink_rcv_skb+84
>  #22 netlink_unicast+410
>  #23 netlink_sendmsg+516
>
> Patch 1 adds the child underlay QPN rule only once the channels are
> open and activated.
>
> Patches 2 and 3 fix two related overflows of the child's channel_stats[]
> found while auditing this path:
>
> - Patch 2: the child/parent rx queue check used num_rx_queues instead of
>   real_num_rx_queues, so a child opening fewer channels could pass it.
> - Patch 3: the child opened min(MLX5E_MAX_NUM_CHANNELS / 2, max_nch)
>   channels, fewer than a parent raised with ethtool -L on hosts with more
>   than 128 CPUs. Not reproduced: on ConnectX-6, PF_NUM_PF_MSIX defaults t=
o
>   63 and cannot exceed 127.
>
> Etienne AUJAMES (3):
>   net/mlx5e: IPoIB, add the PKEY child underlay QPN rule after opening
>     channels
>   net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child
>   net/mlx5e: IPoIB, open PKEY child with max_nch channels
>
>  .../mellanox/mlx5/core/ipoib/ipoib_vlan.c     | 27 +++++++++++--------
>  1 file changed, 16 insertions(+), 11 deletions(-)
Thanks for the fixes. They look good to me now.

Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks,
Dragos
