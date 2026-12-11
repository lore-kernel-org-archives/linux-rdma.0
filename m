Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989514;
	b=RMxEwDcu/etpgJloL4riYoR4cZKxHavxjyG/PHnKEp8KWhQW067Oq/foORbSgUqxdniZ
	 usCA169mep2YYDL2xkKntJaktSohRVoyGsTw2xWFfpt/mIE/beLSk7vK+4OG73wf82BxQ
	 l49skthOhlDQz1SBqDTdQZsRAPTMa/IYLq3gddJrCw3gCBM9UhplzFCcSUCxvoLLyzFxI
	 jiSMAz7JazWmVt37PrjU7HQlqCV72NlALOmO6gYECtTxG3vIUITVzAdnwub/tOZWAQGoK
	 xabAv6jrTb7c6TID/8oR0UIFZiFVq1aQ4Id/bcZXSEVOEPqC+zRfhzLLVx4ckgMBJ4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989514;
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
	bh=49fdAb7Sq0qgzkJ0uqDNW+EYnF06hEBC/Sr3+sKOmiQ=;
	b=zswaxBODBpfV1MrPX7fxAsnVB3ZfOi9XI0dismJob9rZqiv9Ds1EPMUybD5m31v//3Ej
	 2BrUHd9+VHbl+R48Gss/IWHU3W5RD8JThH48dIGH1VZmax3HRU9G39CUO6eiMh68Iim1E
	 zbWFee5sSAjYeXKBNdjzfZH4cnUx/Kull+5QWVTMVDwPtfCf6mTDFQXuSI3XfRjEUi9yW
	 EKWs1S92p8cqystPJxjjnhnD8MdBIPu9XpOiTZydT28Os+MfiEUodhzJd8b86L1G4AEsr
	 9rVZXRS48U9wU2aAGPfnsziOigtXlr+CvUnmmQjorbY/rQaLxlwSyB8B60ewHcIHwgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vGdAQMMF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.4
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012004.outbound.protection.outlook.com [40.93.195.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04960606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 11:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04960606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vGdAQMMF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K+mfOchi39kVe6hkT/h4JzDWc+AsN4v6QmAnatpYMvqmsu5TvMUwyuDXY5Cyd688oqpwfLVatLhz/dWej/EnBls7Y8wofiw4aoJh/4WgVvpfWTDLddei3xFWpTifAx6jfxKQb5KhaoANHxbmAOZ1N6UJmMJeAdz3V4xyxODExBshfDMb5TUzSajavtSaCxZfZnlMn9Y3/TC8f2a2d+0jFXaLKQfNoxdXZHktt0H+5bznQLL4oTqgjZ3qAM2XMPManxOocpeuCTIKltzCLOe/GnHwvB3aQpArgNVbWprrKMRDgBR1JqsaelwUJAEdI6G8RA2rqstW1uu98IvdyHUxvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=49fdAb7Sq0qgzkJ0uqDNW+EYnF06hEBC/Sr3+sKOmiQ=;
 b=VwLA5QTNjPuTNELRi3VZQxnbX/x5+GaLfIV7xVE4ttldj2HcUI8pZDapkbjEXEwrkQsmr5wi2y3FJv2BFi8ZEbS30R2YPYcvGwPzCAxtiYXHEDN5o2RmsY8r9qwZbuDmQp/tI1Xy5ogGLFibEynxt1ipFCZfPWKwmiiTca04dhyoPoxBj/rLdWDQ4PTRQE3LvUxoSUh1pbKMRqpUQKdnBuC5kNyCGjowftO+co1yOcsZtLOTWCS5CqxcmXeGDEoTQlkMTLllrKqAO/UG+muP/6N8nnDn9UqMvdVqr4GWUl/wG/sEFtO5h5piwnVPQRgD7sCNbhr6lL15Bd7DiLbmSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=49fdAb7Sq0qgzkJ0uqDNW+EYnF06hEBC/Sr3+sKOmiQ=;
 b=vGdAQMMFGzQnbfjjVwmEcLcp0rz+GKJLbSirFEFsSkd7KmlBWECwCLQsD2qzXzliRCgAV7eD1uakF6bXVZ1pyOUhqvJp77CkpovuUbUzU/qWR6zi+6Yx05xmQJNc/JQjcOX2Nmg/sAzs8uKfu0rXHVcn2bE9SIC6uMIMXQ5VGd0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS2PR12MB285917.namprd12.prod.outlook.com (2603:10b6:8:401::20)
 by SN7PR12MB6790.namprd12.prod.outlook.com (2603:10b6:806:269::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 11:45:10 +0000
Received: from DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9]) by DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 11:45:09 +0000
Message-ID: <ec6dbfb6-a36b-f6ca-e80a-a1d3600ef8b3@amd.com>
Date: Fri, 11 Dec 2026 17:15:02 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [PATCH net,v2] RDMA/ionic: sync the query QP buffers before
 reading them
Content-Language: en-US
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Allen Hubbe <allen.hubbe@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Andrew Boyer <andrew.boyer@amd.com>,
 "open list:AMD PENSANDO RDMA DRIVER" <linux-rdma@vger.kernel.org>
References: <20261211094810.26587-2-fourier.thomas@gmail.com>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <20261211094810.26587-2-fourier.thomas@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0173.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::9) To DS2PR12MB285917.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS2PR12MB285917:EE_|SN7PR12MB6790:EE_
X-MS-Office365-Filtering-Correlation-Id: 237a7b18-9bff-4d1a-d6c9-08df577c353d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261021121427099003|261021123027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Yy0NDYJZn/fLTiasOK0bbd1PTvlioRcgavB2bmuW1auQVt1+TPwjgdZ1Zc2Jg2XXsoWM4/V71xdKZ9MyZ5qBb0vyxggEgQExI+YMUDy0B/4HPI6oQJffU8BpoZXxam9B6Jcz4AstU2/BvyCGR1qxb5e/cADY3pX1R9uDAjBtpiH6XthsTyXa0wmbmHS9oX6Loa4TxE1THpab/bnZcclMYhMWnF6qGS0ctdrcykI0Bis+5gdOJ74AEIoyNIn6r0LxUGkHQHKFsHyCYmjb/JFGElPkRL9yJDedA2quXMk5OMJUL/HQfof/uZTHMWrOCQ1V2GgrJDrSC2eoXXIZu+Az5Sskph2P1Z9uUimLdTSLO+rvZqjsOf1v86mCa+bF3g+6t8Fde/gdIqNTZdJ8WsHk+/fJ5ZI5iJc7ptTl0p8rbErE0bZfCuaS6ijqEO4RiRMfN4dZTN8Qnw7nWG0byTXjPCjyCH0E6aesIwBHlc/6fV2ZGH5TtyY5ItfkDXzhSEm7LJSQ+FQ8Fi/B4IfvqzPjpvKAXnq3RcrVtGOVK170HQyEmBSz1NcuoNMC89TZgWNiGkKanyZikjMOt/VP2ugsLhqo6MRaR/pHzsWk6P8ZaFpKDGcz94JH8UXSBjBeNhQ8Spbo1aCHBgdg0xgxoRs/AurNWJQM+teU0FaM2E6HzSY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR12MB285917.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N1QvSWl4dkUrWWp3eE5pWDdFSUV0bzVLb09lSHZlVWlsenlnWHJXT0JCTVJ3?=
 =?utf-8?B?bDJkSHJ0N0VLcHpWbnlVNXA0T3NPbkxWdE1ObUc3V3hFWDVGaGxTRFo1SGVB?=
 =?utf-8?B?eFZ1K05Rc2lMQmx6bUhEVDVyTFo2V2JHdnpaWmFiZ3dLZ3JSQmU3SE5ScFNT?=
 =?utf-8?B?S0Y2ckZNRHNSejlxelRsQm5ZSW44M3FlMEJGbWVsZ1M0dEtIZlN2MmJjRDQr?=
 =?utf-8?B?SU5veC9KeU9UaEVVTGpkYzhzZ3hwVnprOFl4dytJTDdyQ2NjUHVhaC9UaG1v?=
 =?utf-8?B?Z0duSk1WbVBzMGVPS3A5Vy9uOVZHdDBEcmFTVU1NeXFaVU9pSWk1NGtua3N3?=
 =?utf-8?B?L0ZVRkIrYkUvWlR3MmRsN0J2YXBxb2lQV2llaktYSzhVN2J0TXlxakpIMGJ3?=
 =?utf-8?B?WDVkL2tVU3AwUFNCYTh5NWsvbEFpbUZtclZ2TTg1UUM0bHkxUzBDMEorM1Fj?=
 =?utf-8?B?eFBFRmdqSFJRUEpRa1ZLejF6UnpqMVZoWDhVYVg1b0Nra1dPZmtlbUxLUTcv?=
 =?utf-8?B?UXR5MGVPZkpMWW5NZjNEc0RlMnlxWTZPU3VYT2FycC9PVFBQL3UwT2RDOStw?=
 =?utf-8?B?d0dZQUJSc3ZKMHZwV2Vmc1BBYWQ1RXU4Vm44MHJVR2p6YUEwaG13K3VsWVdn?=
 =?utf-8?B?Y05OaFI1MDBOYVAwNTVucEgxNnBEcHpuN29SVDAxQzFYSEVwdWhVL0dDb295?=
 =?utf-8?B?UTVxRExNS1RZY09MNFp4U3FnUzh1Y3RTNWdtNWYyUjZYb1FMdExaYVQreWFu?=
 =?utf-8?B?RVc1aTB3V0lxaGhYTngxQ0cxbDlVV2JnY25mNkVsR2Mxc3M3VXNGY3Y1Y0ZO?=
 =?utf-8?B?Z2JGNDVCSUVhNlZCVDQvZ2w3T05LM2JpTjJlcVBHdU5FVjFBVU9Ja003ODBD?=
 =?utf-8?B?Rmw1d0dFWUlQWmY4MC9sdDByTGo5bnlNLzFKV2c5aWRFb1pCbE1DbVEyZDdU?=
 =?utf-8?B?Y2syakxWdEIyem5lc1V3WHIzVnVzR3pFdkdzY1QxYU84OFlmSk5SemZNUUhp?=
 =?utf-8?B?VnJqM2U1TDRZcDZ5aWcwUU9rQnFubVNBaHFiaEJjcExDaFlpTEpPQnQyOWNP?=
 =?utf-8?B?bkszSGJDZm9LSU5oT1o5WnZRNmJLWmYvaERoZm96aGNCR1hVV0lKdFBEN05R?=
 =?utf-8?B?Ylg5U0EzTlJqZ0ZFWERRL2pkRWJDOGFEV29nUmNhVUxkL3FSeDBNdUR0dEYx?=
 =?utf-8?B?b0s5LzAwWGlpWFkycUhDdGpTUjZDbm5nVmp6cE1RQ2tTdVd1TnBtZzdJUmRs?=
 =?utf-8?B?OEtzMU05US9HRDIwclkxUzNaQU84a21PMjZqQUIwVmxZMW9LTEFCaXBQbUlS?=
 =?utf-8?B?VFdZQVVOR3BYN3NzaFQ1Q2VZQ1pNbVYwcXBNbVNyWTBpVmNxeTYvTlN4eGVW?=
 =?utf-8?B?VWgzei83YXJQNVQ2Ung0cGMvbGtkMlFXVzh3c1Rmam4rdzdzbnZ6T1lIS1pi?=
 =?utf-8?B?R3ErdUE4SXloMS8zRW4ybzM1d1JKREd6enZtek9UNmhZRkhCdDJOOC9KVXBl?=
 =?utf-8?B?SisxRG12RUwyOFBBMlRJc0wzVWNrUXIwdDhZazdjeFpzZFV6YzlzMW5DcndM?=
 =?utf-8?B?QjEwZTJnSkVhMkRnUE50bWhqV1dyVUdxZUJEVEpNQ2EwUE9INFZPNkNjNFA5?=
 =?utf-8?B?MGNXQ1BCUkZ4TDBicFNmc1FNano2Wm1nY1hLSDMyeTBGMERtUGZzY3VkT1Ns?=
 =?utf-8?B?WXNhenpkbWZSdzI1SUdEdDhiYjgzRnd2VGJ1ckhQdDJja1ZiUEczY29FWUpE?=
 =?utf-8?B?d1QyTzliTk5SeXQzL0ZkWlNJQWlSSW4vSGN6SVFqSFZZNW1PWHZFV3ltQkVk?=
 =?utf-8?B?UVQ2NGxWR1pnTHpWNXd6TFR6cXpjYlp5bXB2Z0tLakk1S21pRGR5ZmtVNU9h?=
 =?utf-8?B?V1djUkxYYkRIQVp4UFFXVFJNUVpVRUwwRUJkSXpBazhQWkhMWHVSS2tJMVZm?=
 =?utf-8?B?RUN4M1FrQkhIVDF0T3grVjJVeStML3RQUG1wRUpZOFVQK0ZmRUZDanU2Z3VH?=
 =?utf-8?B?QXlsMjBDTnl2Z2w4R201cGJFNUZuTjhYWGN0V0pNV3FGWjYwUEtNN0pJa1Vo?=
 =?utf-8?B?aEZQa3I1eFBqd2JwNHVGNWZnM1pKUGdQdVdVRVB1bjBxL1BGa215RUFhTjJu?=
 =?utf-8?B?aW83WnJVeFZlN01saXNEM0NzckJyNG5kRitSRTFjZGpvYW5TaklqTVZMaTlx?=
 =?utf-8?B?UVBrdXZ4bGluWmpheHZEa21aaFptU1BVTkJxdWM4VHpsaUpuNzYxUm5vRWpO?=
 =?utf-8?B?YmhFVjRHQ1JTV09lNkZBNXRyRzVoaHd5L1lnNllMQ3BvcHNJQVRUUVc1ajVK?=
 =?utf-8?Q?H70jIsmuXukZtg4Ixj?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 237a7b18-9bff-4d1a-d6c9-08df577c353d
X-MS-Exchange-CrossTenant-AuthSource: DS2PR12MB285917.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:45:09.1881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mJ+rrsKSgHIxIXIpAI+n1uGRip6d4BiUZAyk4kaJ52IdL7oRUuT7iHUWk+1bBsnd4MZIecVpp7HwuQCwFPu1xQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6790


On 12/11/26 15:18, Thomas Fourier wrote:
> ionic_query_qp_cmd() reads the query_sqbuf and query_rqbuf answers
> written by the device right after ionic_admin_wait(), while both
> buffers are still DMA mapped (DMA_FROM_DEVICE); they are only unmapped
> at the end of the function. The driver may read stale QP attributes
> returned by ionic_query_qp_cmd().
>
> If dma_map_single() fails to map hdr_buf, it jumps to err_hdrdma which
> unmaps hdr_buf which is not mapped.
>
> Unmap the buffers in the normal path to synchronyze before reading the
> buffers and separate the error path.
>
> Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
> v1->v2:
>    - Remove use of DMA_MAPPIN_ERROR.
>    - Separate error return and normal return path.
>
>   .../infiniband/hw/ionic/ionic_controlpath.c   | 24 ++++++++++++++-----
>   1 file changed, 18 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
> index a6f8699f8d2c..a7dc5bc689bb 100644
> --- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
> +++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
> @@ -1753,8 +1753,19 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
>   
>   	rc = ionic_admin_wait(dev, &wr, 0);
>   
> +	/* Unmap before the CPU reads the device-written buffers */
> +	if (mask & IB_QP_AV) {
> +		dma_unmap_single(dev->lif_cfg.hwdev, hdr_dma,
> +				 PAGE_SIZE, DMA_FROM_DEVICE);
> +		kfree(hdr_buf);
> +	}
> +	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
> +			 DMA_FROM_DEVICE);
> +	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
> +			 DMA_FROM_DEVICE);
> +
>   	if (rc)
> -		goto err_hdrdma;
> +		goto err_sqdma;
>   
>   	flags = be16_to_cpu(query_sqbuf->access_perms_flags |
>   			    query_rqbuf->access_perms_flags);
> @@ -1794,12 +1805,13 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
>   		ionic_set_ah_attr(dev, &attr->ah_attr,
>   				  qp->hdr, qp->sgid_index);
>   
> +	kfree(query_rqbuf);
> +	kfree(query_sqbuf);
> +
> +	return 0;
> +
>   err_hdrdma:
> -	if (mask & IB_QP_AV) {
> -		dma_unmap_single(dev->lif_cfg.hwdev, hdr_dma,
> -				 PAGE_SIZE, DMA_FROM_DEVICE);
> -		kfree(hdr_buf);
> -	}
> +	kfree(hdr_buf);
>   err_hdrbuf:
>   	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
>   			 DMA_FROM_DEVICE);
Acked-by: Abhijit Gangurde <abhijit.gangurde@amd.com>

