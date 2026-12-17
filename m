Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488414;
	b=zIwkvBuryau1MdhK7de2G0rQI/ab1K/KIq67vlRGFl0XzFBJaEKoV/GhV+3Y+d9dU0YF
	 zkeO+OZA6I05WfO+7Akl/BIOMdx8VQcwgTAGHciqNQOUe78W+yDAevOzCvw8rBAQvANcr
	 Rp5Y1BTUqSGkGl4/qcvhyY/bNW0ORSKPuq+m8TrrYTCcsaZJ9RJ+LwT5O1t3qldXAjZ5I
	 hEUV7+5AjEDjDNNvd8iDtB+qzHXkGc9K9K1BZpugr6HIXVAV/nJCAuuwt2hwl51f6JYU+
	 jZGilfZoK64jAUK4oIZCE2gkdquG6IMyTTKfGX7NSZr3vTRxSacORY/lrq6lYJlTroA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488414;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=v+zSScowPUq2PPAzY3aHgyntDbxFAi4zYM68IGe96q8=;
	b=WrDb9/Px5KZJvv0i7VEXKzaH0HDDJD5xROff8j2K9NVOFl4RGDLS0powcydIR/Z6wwPJ
	 YDTSa+52KQGQZqCMfV+8TDaX2ZXn0FabqIMYYJ5AChGnCxkcpE3Fkcj/7TEef0RIYy5pv
	 AP+k7xfKvPL4rLlfway7U6UelNgdspOhPPIlbvQZGODysf5ZozgTU3Ooae4UxfP64Q1pj
	 1GPQeJfx8iWqW7LPxHtkpPkravo0YHKnGrm5xwh/u8dD1NLm/qRQyemBonn45Toz0wM3J
	 eXU2FxxAATUDEIwc2m0gjHTgBImkCI6TX0wZvWyFVrOGiUH23mCAgts426NTeLNA8eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ND6f8fPS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.66
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010066.outbound.protection.outlook.com [52.101.46.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E032F606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 06:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E032F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ND6f8fPS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jOl7sKrMzsbsiTqgzdh12mPUTAE7h3Rj7hDkw5j/vobb3ru9QhLUwGOcHHFkzWiur8S9KTLT3Vy5B+klCVwZswlpga/GvWJPAoioH9kaabEUwPJyh8qBsCmaDXxAoT9d/k6dN/AM8xmSe/D2Ccz29Nljjpf/E7wxFd8TlAfpUcllntrbLxMgNzn2pduxmTOZJpVkmIrEkrmD7+AueM3nq4Xwjc+JAYFwlUNw13+Q2ApNi+bsBzE4pMAV8IndipLTILeLVfBIkoO0jW1fu+ubfM3YpJksU2TDKNKmekDdxh0u3wibmZEqmaxTtPSjesBZsNsPkyxLbw5PaNg+kkK0rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v+zSScowPUq2PPAzY3aHgyntDbxFAi4zYM68IGe96q8=;
 b=U86bBFyIWXjODN1QfceunbwZ4nHs+fB2F46Ko+4CXlnONYZKuzRwjO6z1o/tKo4whf29MP/UtzFqLlTrXwiTnhZBnLsTHhbG8+Cf6LmqJu81AF05GfuDuGdq2fssZafVmyLoakcsUBXrtiuJm3BbDunEZjj5VguC+xlOkv77MhWHyqfAq4HnJITplKqgU1CJ4WWnB7vP0Ax/l07LQukWyp0ofbSdHp0kpHDhIaXbjgstlVNbFcctZi8pOt7gq9AWBWMBBnqeY4pXUaEVnOkco5CRRDCAbprS5n10I05j8fQ50de23jjKFweDzMKCjqRUIypb02RCxV58n+uixSEx/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v+zSScowPUq2PPAzY3aHgyntDbxFAi4zYM68IGe96q8=;
 b=ND6f8fPS9IR5GzJW1k6FMXNvbDGl4wmGlr1T1iF+AO2dhXt0unoW5+cW/MbmRoi/jMnvGm71xLgLEs8dE6uVHoAl7PMQMqV9GNpYFT/1+EJGZrUJ8IZmbNYkx+XOE190cMNFLEEd7NVZ8do/NOf6Vs6pzkuhlA+OIzSVlNMPReU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS2PR12MB285917.namprd12.prod.outlook.com (2603:10b6:8:401::20)
 by MW4PR12MB7191.namprd12.prod.outlook.com (2603:10b6:303:22d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 06:20:11 +0000
Received: from DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9]) by DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:20:11 +0000
Message-ID: <da8ace8a-9b60-50a6-1473-5cbf4c8ca6ed@amd.com>
Date: Thu, 17 Dec 2026 11:50:04 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [PATCH net,v3] RDMA/ionic: sync the page table for the device
 after filling it
Content-Language: en-US
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Allen Hubbe <allen.hubbe@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Andrew Boyer <andrew.boyer@amd.com>,
 "open list:AMD PENSANDO RDMA DRIVER" <linux-rdma@vger.kernel.org>
References: <20261216103529.208499-2-fourier.thomas@gmail.com>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <20261216103529.208499-2-fourier.thomas@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0315.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::16) To DS2PR12MB285917.namprd12.prod.outlook.com
 (2603:10b6:8:401::20)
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
X-MS-TrafficTypeDiagnostic: DS2PR12MB285917:EE_|MW4PR12MB7191:EE_
X-MS-Office365-Filtering-Correlation-Id: f4199d10-449b-4b7e-a1ee-08df5c05ce0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|10067099003|11063799006|18002099003|22082099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021135927099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	nnPYSDEa+sSmLVXePyZyPU3z13kx3HJL7NU4S7xa3f+rXKN8Rt6ib7o3gjpma/aXD0atfXv7sWJ04FGtHbJx0ms3a4T375Zsm4XGax2Epx4vsVeau4IRI7eC9Koi+COl1sqyfqnB1CzhHk9FZpwFC1KnKpKs5VKiT0TzrmCHaY0/LsIJDqixLhddp2MkHVv2rh461OQY3ijiHBRVjEXz/uHPJ0L/umPy4xflkd46/iGjsTjb2q2UAQCjWyvR9gZjKvUHaL7Pi3MYtlpdVAcj+wi2Xu9hgCvMGX3p6i8joUo4HBeljd6j0y8g0VrSfmLg26Y/Q6HjYAxN0O+/aCZfdtZwNCqAm5JGr4rQ61LS0iJjW1ArK4EVB/cJWCUlZyF2jOEE003nFY9+fUgFMGtYI9qgwJep5yuPkXcAQyAjSy+DErYYRSxjPoYA19VYUbluiU+Ni3TS9UgP7S5/ow1RToY5IYXTT1HGFbFRje5YfDrBU4E17W26bIui09wm7AdbShN0TqoKjbKGWVehBzlSBIA8NOoXKoriMoZnUO889BX9S1Si+ibSK6nfLk+ijzImQycXoqU2hp5FEbZEJKtTWJWscDPVIiELqYFZlHNoktpo4G4FMCfa+1l4e21E/qHF0gM1nnuV/SUbWFA20VbyMwG0vj1ZFuUQOBMBCHmlikM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR12MB285917.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(10067099003)(11063799006)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021135927099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b2VFR0VOQk9QWld5aU1LaCtSa2tPdXZ5NXVCMzM0ckRGV3puRE1ET2JITnox?=
 =?utf-8?B?NjFDNFlxQU5WN00zZFJBVWVkRnF5NGZOd2dubU1mdWN3bDZ4d2o3ZlN0RnF1?=
 =?utf-8?B?MERQZVU1WkFpTVZXYkdCMldJamlVTWxGdVplTXhJUStiekYrQjBKaUVCNUl3?=
 =?utf-8?B?WWJyMkFaZTR0dFMvVm93T2NuL2dlWmMxMWJkQmpVTVp0Ti9RcEpuQ1pvS0U0?=
 =?utf-8?B?c1lKUzhzUC8xTEQyUXc3RzRPTWhLZWhMeEhCQjRhYkhsMmhpN0h5bkJ2UllY?=
 =?utf-8?B?aWpzTWo5Y1ROTXZoeVUyVG9hbkVrbkU5QkJZZ3pPeFhXUkYrRnhKcVJUMC9Y?=
 =?utf-8?B?VzhFOE9jSXJIYWN5YW80VjBWeHk4VmJzbktrRGRzaTRDTWIrTmxDUDlxdFZI?=
 =?utf-8?B?Tmx5NU56R2J3eVJtS25va2xmUlUxY1RpSmtRa1dxYkc2c0V1NUZNUk5wUW1Y?=
 =?utf-8?B?OURBQ3lUMUp5YjdWRzRWYzF5ME9nUUV5aU5hVXZTRGhoVVZnOVR3ckRQQkpj?=
 =?utf-8?B?Q0xHNlFoQU5YckRQcnd2NlZiT3B3TjBDU1doQXM2N3FjcWtXL1RZTm5iRFpI?=
 =?utf-8?B?MURkM1FkeFRoNThKWEEzRWZzY0NGK2tibSt3dzNyOHNOT3dLa0I0SVVINXMv?=
 =?utf-8?B?L1VrMjd1VHhLdHRRUjlBUGJWazFuMElncmxCVk9qemtvYVlrMEJBZkk4QTh3?=
 =?utf-8?B?OFJ1MW1VWEg4R014WlpsbDgrYmNDWGN2ZHNhY0t0NDhTZlZyd0tvN3lISm8w?=
 =?utf-8?B?OUdsSkFQa1VHcWhteTlIMkdaYUVkczhLUXhiZFp3YTVzN25tMUVqMXBrTXJi?=
 =?utf-8?B?c3ZwcVVuMkpmNFZzazd4SHMrT2FKMHoxKzhEN21vNUZzMEQrL3BGZ1dCdlNZ?=
 =?utf-8?B?ZVpCalZZREZPdGlPdEtCb0JxY3kxSWJ1eFVLUEdFUXpPd1NjSTE2ei82MkZV?=
 =?utf-8?B?SEdySFZ6T3BmMzk5c3dGQnZDKzdFRjVnUDF3L3pHZ2xOQmtSdkliaE9kbHVi?=
 =?utf-8?B?aEZKd3ZUeW1YblR5b2VycGhnZ2c3MDFoQ2cxZnlyY1FhSkp4U2dsRjFPdDRG?=
 =?utf-8?B?MlpkWEgrTHg3WmFSS2F5OThKNktjZmlRay9LcjJoOHdBQzRmYW15aFhpRmFL?=
 =?utf-8?B?akNzRUpBNDVHZjZXdGVRR2pwL0dGaFpSaUpIM3hYOFF1a3FVRUFMbHFYNkJu?=
 =?utf-8?B?QnJVRC9RV09OVTBaWHhWUnYyWjVhTVdmNW9jTjhpZ0MxNTh2WGg1cTk3VjNZ?=
 =?utf-8?B?OTVXaWRNQWMyblFCYnBXVHF5RHJrQTdQRGJxa2RTM1J0OHdCa2RUUkI3T0hZ?=
 =?utf-8?B?R2I1MlMyL0xnRTd1MzZHNWRML0pQWFJvVHU1c3dVWGpGbFk5dlZMenJRMnIr?=
 =?utf-8?B?Nkd1aHZYNkg4bmxmR2xFZy8zQktIdk5WV0RJdUlYcDhUcmdsdkw2VVZmTlJw?=
 =?utf-8?B?K1hPa0o1RDBlNlduc0JzZlN5N0NLazhIeHFjVG5sSm9QY09HdVc4Q0FwQVZx?=
 =?utf-8?B?UzJ3VU15c0hrdk0wRE9lMzFMV1dYZFYwYVdSUzNlbldBN1k2M0tucDNTY3cy?=
 =?utf-8?B?TjZ3cnZtYlh4M0lCMUR3OElyM0FTNjRSNUViM1Q2bjk2MHhvQk9RazRJdGVV?=
 =?utf-8?B?cjVxNDZjbFFSSDlVZys1SnJlNDE5MzFVYzRkK0JhQlg2STlpTUVZdmVPZm95?=
 =?utf-8?B?QkZEUWxsdERWMlMyV3hSaTdLRHVsWUxneVVtbHNFV3NOUnZGRUtVRjk3Z3E4?=
 =?utf-8?B?UVRaZUY3VDdCa1ZKY0FJZ2JJcm1JOEw3RTNLbjh0VmZBaHh2MVRENXhUeExN?=
 =?utf-8?B?MHVyRTJtOXBrKy8zWC9GTlRiV01iME1FOUkweGZzMkh3RmFlRzNvYXgxS0M3?=
 =?utf-8?B?R3E1dlU0Q2pKMnR2VEVRVm9ueDdUNG1oYWxzVnorRWNLWStsQ2RpclpLNFJn?=
 =?utf-8?B?c2x5aUlDaGgzemJRM0tGdFY2WWk3eWVNQXVVMWZKVXVDYkVuQnVVaXhRK1B6?=
 =?utf-8?B?MUE4c2VhZ3B3NzNBWE0xVUtYTXl2NEdDZmhidmVnb2JINDJZY1N5Z25vbU1H?=
 =?utf-8?B?dkk1MkFaSFEvaHlObEcrQXVBOHQ3L0ZMYnRvbXpzd0xpTHB6a20vL1BmNUEr?=
 =?utf-8?B?U3dDS2kyejExdmN1Qjd6NTQ4ei9sMXZDdHY2SUJiVW1HWThIWDFRdzBReWR4?=
 =?utf-8?B?SCs0SENMVUtBdU41andFN3VVTWtTWUhWeEhwR3k0cWxBOG9ZT3lXWll3d29I?=
 =?utf-8?B?cGdGck1TNVgzSWZGQ1ZuY3ozUjUyWmEyRjZjRE9qWUdycXhOQVgyMm5lQ1Fw?=
 =?utf-8?B?bytjVUhEUjI5OWFQMmxoR2hzWlF6QkJVK0pDelJqMkNDT0RESTlyUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4199d10-449b-4b7e-a1ee-08df5c05ce0a
X-MS-Exchange-CrossTenant-AuthSource: DS2PR12MB285917.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:20:11.4380
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cc4xVHlBWE+DQI0hw5rSzuAtK1yX3eS5LigdpOr4//5NjB1IPDqmUNOLPZUbkf5Grm3Vtfx0O1le9ngRms+iAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7191


On 12/16/26 16:05, Thomas Fourier wrote:
> ionic_tbl_buf_alloc() maps the page table buffer with dma_map_single()
> before it is filled, and ionic_pgtbl_init() then writes the page
> addresses into it with the CPU (ionic_pgtbl_umem()/ionic_pgtbl_page())
> without syncing it for the device. The device may read the
> uninitialized kmalloc() memory.
>
> Split the buf->tbl_buf allocation and DMA mapping to fill buf->tbl_buf
> before DMA-mapping it. Change the err_unbuf error path as it does not
> need to unmap buf->tbl_buf.
>
> Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
> v2->v3:
>    - Change cleanup of ionic_pgtbl_init as it does not need to unmap.
> v1->v2:
>    - Remove explicit synchronization after mapping to map after setting
>      the buffer.
>
>   drivers/infiniband/hw/ionic/ionic_pgtbl.c | 41 +++++++++--------------
>   1 file changed, 16 insertions(+), 25 deletions(-)
>
> diff --git a/drivers/infiniband/hw/ionic/ionic_pgtbl.c b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> index e74db73c9246..13fc925b9b6b 100644
> --- a/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> +++ b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
> @@ -52,27 +52,6 @@ int ionic_pgtbl_page(struct ionic_tbl_buf *buf, u64 dma)
>   	return 0;
>   }
>   
> -static int ionic_tbl_buf_alloc(struct ionic_ibdev *dev,
> -			       struct ionic_tbl_buf *buf)
> -{
> -	int rc;
> -
> -	buf->tbl_size = buf->tbl_limit * sizeof(*buf->tbl_buf);
> -	buf->tbl_buf = kmalloc(buf->tbl_size, GFP_KERNEL);
> -	if (!buf->tbl_buf)
> -		return -ENOMEM;
> -
> -	buf->tbl_dma = dma_map_single(dev->lif_cfg.hwdev, buf->tbl_buf,
> -				      buf->tbl_size, DMA_TO_DEVICE);
> -	rc = dma_mapping_error(dev->lif_cfg.hwdev, buf->tbl_dma);
> -	if (rc) {
> -		kfree(buf->tbl_buf);
> -		return rc;
> -	}
> -
> -	return 0;
> -}
> -
>   static int ionic_pgtbl_umem(struct ionic_tbl_buf *buf, struct ib_umem *umem)
>   {
>   	struct ib_block_iter biter;
> @@ -122,9 +101,12 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
>   
>   	/* skip pgtbl if contiguous / direct translation */
>   	if (limit > 1) {
> -		rc = ionic_tbl_buf_alloc(dev, buf);
> -		if (rc)
> -			return rc;
> +		buf->tbl_size = buf->tbl_limit * sizeof(*buf->tbl_buf);
> +		buf->tbl_buf = kmalloc(buf->tbl_size, GFP_KERNEL);
> +		if (!buf->tbl_buf) {
> +			rc = -ENOMEM;
> +			goto err_unbuf;
> +		}
>   	}
>   
>   	if (umem)
> @@ -135,9 +117,18 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
>   	if (rc)
>   		goto err_unbuf;
>   
> +	if (buf->tbl_buf) {
> +		buf->tbl_dma = dma_map_single(dev->lif_cfg.hwdev, buf->tbl_buf,
> +					      buf->tbl_size, DMA_TO_DEVICE);
> +		rc = dma_mapping_error(dev->lif_cfg.hwdev, buf->tbl_dma);
> +		if (rc)
> +			goto err_unbuf;
> +	}
> +
>   	return 0;
>   
>   err_unbuf:
> -	ionic_pgtbl_unbuf(dev, buf);
> +	kfree(buf->tbl_buf);
> +	memset(buf, 0, sizeof(*buf));
>   	return rc;
>   }

Acked-by: Abhijit Gangurde <abhijit.gangurde@amd.com>

