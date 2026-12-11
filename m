Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796967036;
	b=H4Ipdp+RKBgOgbkebkt833OFOybi2MxfHzTbWVF6RE7fWZ5JOb1W9m25sZ6EjFimQosY
	 zcRoH+/RE+/6UN/4pIO25SDMFBLmfOMpuHUlIg8TdcP7CvszVy3vcOnASQyawhL7eMTg8
	 x+IqQZq/BjM36s3I7CJuyWIdKkj99a3pnoOY6ccvbJMGYP1zpy1a58GMMX4R4qyPVrDAt
	 fsqJYsLmaGtAZM3hRBzkrwFzU5kVmyRjSnZB7nFhqqog5+4Qr3ZYmxB4IStTq+LZGp8qf
	 nA31dHmT3qJ84nYfQr5BdaNZuVfpN2CLJZHWbE+/piYKvrQH2X+Ccygp+4AbbWEJsRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967036;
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
	bh=2qiWUXKWXm7I5WSZdxyQZtSF+UBub72Ic5+ZH2f78v8=;
	b=mytvmDNQJ4IsEKW9HvBRMAduRzuBa/6hxD/BFlkcBLdxNZdiAaoTBB26AglEUjjar9/5
	 5iL4Y3aoL4AadR9Q9NYHJsuUisSFUXiM+Ov0GD8N1uJLNRaUZaNsPeqCR/YT5CLiKmILc
	 DKpxReS8HoAMIh0YeR1b7J1cM0+lDfhSmkP4u9W11p5lRBPQ53jG4lcP3i1lj1+hCkn7+
	 ffdfEdGjIQ4jSsPiqjqDYrZ+mY4fE3SDs3z0pb/qcmsn/NVz5wzLnGO51pclAXvJcrmwy
	 mFIxdmDPQYF7yn+F9GQ558s3FxvC3az0ndwMDla491E6nWHdLp3E38B4H+FF8+HfG1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BDAge5As;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.51
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011051.outbound.protection.outlook.com [52.101.52.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67C6606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 05:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E67C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BDAge5As
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x1xDx966XRp6qBPj6dBMQO+lext5ugMdIiHo13UaBGYLDpp0u/KqQ9L8BUfA4kCRtHxsAjZ02eEojqL/BBI6Cn9qCwGrPWlPqPOpWzwkueL11A9sb38uYYBjmqpovTBzpC+Fp9yZpkYeHzOGM5iFIIhunC78TGQuMJ6aVFn7liHI1XUtZI0CngYisHqSaxk6Hz8r2K2QORcQ0v+uRjJ5tAlfHlLmiAkaM4r00NXVcfwyhZEvYS4XTU/vIQfLCUREorg5LhTAhZ/a6HVj2g+84PiZopNlmfuvceALJTOqAhggrTZxTvCgmwI4eO07bVwyWz1uZQkbK2xj3XfA+lw4Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2qiWUXKWXm7I5WSZdxyQZtSF+UBub72Ic5+ZH2f78v8=;
 b=OS+nZGrVh6garwJy+Tj6Vz8pUfUgdNCiRJVHSnQQK0pjQhKwBqDTurRuOS4Cnc8DncGNmtQNx9JTqjJ6nCr+JcMtF9l7CnoMtwduNRpzKh86CsVyKvfftVU5czUbHvI4aZJGdSI3G0v8xidOSMuGxmIxug0NWB7Lu2G+PfRqbUJYv530rA9JC/19Y46Xnyi3U0RmGEm1zsp90P6FzhpGQFMD8y2bDxCWhnTFhXeRcu/3bOA9YaGUEFCxSnypgkRcKaUnQGrygkum75uFAKXJfXn7Ebg/1GUvhGXwZnVEX+R7iLv9Ndk0MASEiC+dddydJipp2jGYZ09ooiIAgYCFqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2qiWUXKWXm7I5WSZdxyQZtSF+UBub72Ic5+ZH2f78v8=;
 b=BDAge5As69XbvtuQQGVTXBHIzRn1KGhi39hkLXrUr5aR2hyPiv9CB6fRQElpVUF52X8kSXimtMDybl4gq/Xn9nG2bwfr69DIqV6fCX1nOAtf3MQJRRAFYjUJji2sZ3xyo0D1d4fKsESUxzNMfeFMpYbYLgJBoTu15zu28yFV7cE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB999102.namprd12.prod.outlook.com (2603:10b6:8:2fc::9)
 by LV3PR12MB9403.namprd12.prod.outlook.com (2603:10b6:408:217::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 05:30:32 +0000
Received: from DS4PR12MB999102.namprd12.prod.outlook.com
 ([fe80::dd7a:c52c:c74c:2a25]) by DS4PR12MB999102.namprd12.prod.outlook.com
 ([fe80::dd7a:c52c:c74c:2a25%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 05:30:32 +0000
Message-ID: <6e97fb86-0619-e7e7-c5e4-1db12420fdec@amd.com>
Date: Fri, 11 Dec 2026 11:00:25 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [PATCH net] RDMA/ionic: sync the query QP buffers before reading
 them
Content-Language: en-US
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Allen Hubbe <allen.hubbe@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Andrew Boyer <andrew.boyer@amd.com>,
 "open list:AMD PENSANDO RDMA DRIVER" <linux-rdma@vger.kernel.org>
References: <20261210102906.119398-2-fourier.thomas@gmail.com>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <20261210102906.119398-2-fourier.thomas@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0324.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::19) To DS4PR12MB999102.namprd12.prod.outlook.com
 (2603:10b6:8:2fc::9)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB999102:EE_|LV3PR12MB9403:EE_
X-MS-Office365-Filtering-Correlation-Id: ed3ea5ec-323b-4bb4-4af9-08df5747e015
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261021135927099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	G/6wNezdW1DfhML6N+1i8owiexsZGUAXzWwRgRanGJETON6z1o+J0no/c8gq1vnzTQej7C3orMXrViJjE99Jxs3rfVEtyDT1T2ZxqZes2MR6uwtDSiRZl9m+SEJAbGGFdRCzuBuRY8eG5hpqGg062OCke8CFV0xFOdavKpzwigm+pkRZll5KcXH8rBns2YELrvSIzYviSuT86mHgpyEru/NSnQNRffVugaqYtKnyhLV6bHjwQTHayzIJiM07ke7e3aq2Nw2HGdaL23+AXG4VlWxzgQ9euTsyNcE2xWOeVZGtbt1TcqGWBBX+dpy0X2QLyACEmCQRFzfhR7NcgEL8VRTtBb2d1IyepMkDP/0TWSNPvGLX0GwWtehDPTs+4zEgE3AZE/VoR+yk8Olj3ABwl/2gYxdbnyIAoqgx4MI2KzgIChY760jTIPoQFZE+oG766Eqe+t9+7AjF3rslLUyC4FWufboXb8ZZF1XJYfShu2qVBvWUpVGw0z71fWGvpvcfZP6voKn/iC12yI67L7IrXv71Vp2xWwxbptmJhafFcXVo8GwwraCcK/HbF+MrzdlDb0ufQGy5Yx71UocnY++w1DKMrcecE3/DwJpoXxGCUimINaDwLay7cLFLiNB1hbQ1yJtKNYeAw3MOG8or96ui3Shl6QOQaBgi9U2G+mXAy7A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB999102.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021135927099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UWJMeTY4UTRvazZpeUo0Vm9VQ2hVb1hTdE01TjRRcHIxWU1TSStrbUNTemQv?=
 =?utf-8?B?QVhQSXltdFNkOTduWEswY1RlUkN6K043NHVtQ1RaRDFhY3BsRGJTNWlUSmQ0?=
 =?utf-8?B?SkNEb0wxaThKN09IazJBb1lheVRyVXBsUFgrTDlCaWtqZXRlVXBhZzVROS9k?=
 =?utf-8?B?WitlWituWERia0EyRUdHTTVsOWZ1SDlPQk9ZMlhuM2xPcnJoMStzZWN6R2tQ?=
 =?utf-8?B?V1p1UEZ1b25iaVlDbTNPUzFPYzF6Y0x5bmhzb1o1c2krVzl4TUdwMHVxQXEz?=
 =?utf-8?B?R1JWa1NlcHBWV0hUallMTFFFWWUvcnNaY04remJTMnVodVUyTytkN2ZNMTJ4?=
 =?utf-8?B?dk9FdFBVM1YrRWdheDY3S2pKN1k5Vld4bDdOQWdKeU9mUUNQV0VKeHNhVGlh?=
 =?utf-8?B?ZksreUVWRi80cGxGVjhqMWNwWHFoQTNQcTAzM0VxN0VzMGI2Q1dYeE5IQjNm?=
 =?utf-8?B?LzV3V3ZhR2FaTTBESTlCRWRBNGhuWm1LTDBYV3BFYXJ1eTVWM0xKR3JCamcv?=
 =?utf-8?B?UjZhUXhUN1hJWWZ3VWRBc3lRbXRTd0RGNVNZYTlFanI0UTBRbjF3dVYvRjdy?=
 =?utf-8?B?cVowZGJ3YS94cHI1dFlxemlBNlZ5VS9OQTQwcVBCbE01eHc2ZW1jaW5EQXZH?=
 =?utf-8?B?U1NvRWZmNjhUdzRac2VXU2VKMHRzbE1tMlZNWTlYald2ZGNnc1BQTjZxWFl4?=
 =?utf-8?B?dll2TExYSkxmenhqRm52am9RUHZjNzV3S2dtckl5dGF2UHhUSmFETUZIWmxM?=
 =?utf-8?B?bFVaNXZSaitoSWNJcXBmR3FjOUthOFVYaTFDQUVkaEJHWFZBa3VNRXd1MXM1?=
 =?utf-8?B?RmMwaFNWSDFCNzQ0V2ZnYmppanF1a3VOWHNrZlRzQkl4NjN4V1NkUGQ2N2Fs?=
 =?utf-8?B?OHdRdG1JUW5GdE94ZFN6cFBxSnVSOHcxYXc0N2hnMlhVQ0ZhY1JKdkFHdDB5?=
 =?utf-8?B?Q3BLKzBKcFIrMWlpQXN6WGk3OVJtN2dsSTFDTkVtbjB6b1VoUXc2dGNwMzBy?=
 =?utf-8?B?UDJIMEIzZWZETGhYR1hTcngxRHhXQkZlbHBucUpqSUYwSWRTNDBSbC9nTk0w?=
 =?utf-8?B?OGtTUDNxTy84V2w2Tyt6Vis0REt1andWYlZyZXlOUEgvcjhOdjZuV2o5Nm1o?=
 =?utf-8?B?RmJ4SGtMWTBKT0JsdG9FU0YycVc1a2FObWVrcE94cnM2Mk9KSlh2bzJzSjRt?=
 =?utf-8?B?NGlZSFBraU9OTE1GUG9hWVZVZU1SUS80b1VEMmdXWUhrTTVVTDNVMGRoQ1kr?=
 =?utf-8?B?ZFFOb0JFM2tnUTdaMW9KdlUxT3paMytwV0RVSGF2amVrSnJlZzFpTFBSQ2da?=
 =?utf-8?B?V01tQUh4QnRTeHdvYkMwMEtiRkg5dlhFdzhLREd1cE9TUjVCVW5CVHpzdDYz?=
 =?utf-8?B?QzFJekRUUVBDS3grN0lVVE5vYmoyV2tsL0gyb0lGZDhQMXdmR2F1WTRSelZB?=
 =?utf-8?B?VkVLcHhwL20vb2RJL0hHNW1DYXJLZ0VWdXZnOVlWVHdxVjBBblZmNmRSdjRz?=
 =?utf-8?B?QUwyakJDQTF1UmlxcVg0TjJxQ1hrV3RNeFN4bWZiWHE0a2NTdDIzSmRtK1BO?=
 =?utf-8?B?Y0hZU0NGR0g4bG5PeW4vQUZYbmxodHJxUkxuN2kyS3phVXFkT1RwQmptNnJp?=
 =?utf-8?B?ZVM2ZFVUNmNEdnNwT3JyNnh0WHVLazdIWFpKWWNXWGFFM0FXR1d1M2xBU1Ir?=
 =?utf-8?B?V2FnT0dWd0tta1R1akNkWmVUc2FVcGE4NXhoVDNxZnVNWkpETy9xYzlBNUlu?=
 =?utf-8?B?K3NCSDRDc2NUQjlPUXFMZEpWaVBGS3o4bDRqeXBVRlIvbm9qM2FjZXRvb2F1?=
 =?utf-8?B?VjBWWUVwRXc1U29GRlJJU0F3RWVWa2tqL0RCWUlUbk1yWVA1NjVUd3hWeUV6?=
 =?utf-8?B?T0owdUZ5dXFLRXg4aU8rSHJWUW1TS2FORG9CVUxoc2RBaUYrUVR6VU90b2Nn?=
 =?utf-8?B?emwzRjlmL1lEMzVCQUpyRnlrUU9JWWdzTTBkSVBOd0ZocFhXdENSeUdRZUFI?=
 =?utf-8?B?Y2lONmFGRVoxYTZuYk1pZllkWEticXlFb1BSZ1EyL2VlYTNpb2pxVS9YUFpS?=
 =?utf-8?B?d1A2NVUxRnBFNlJubFJqQUdsUTRWdVZyb3A3cE0yZTdhQkxYbGhwNGNDZitx?=
 =?utf-8?B?bU9vbVMvTEdtbWFUN3pXUmwxUC9LeElZa0sra2d3OWdSbFF4WGRaMVpHOFpW?=
 =?utf-8?B?SVoyUDkwK0h2bEl2dGxPS1Rsa1lEUU1LWlIxV2tadWllSW9ZNkNBK3BWVnhu?=
 =?utf-8?B?TTlmRmN4Z3RXM1l5dlVTLzlidnNXT2xnRDgrQ2pycXlaZUs1WFZ3dkxia0NB?=
 =?utf-8?B?Q1MwSFBXaVFPOWVyUzF6aXVDVmwxTDBkWjBKaWVhMTlZT3ZOWGc2Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed3ea5ec-323b-4bb4-4af9-08df5747e015
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB999102.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 05:30:32.7319
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hBcP5yhm5vWSK12EIMJdK26u6NprsfGICN5N5Y/ysvoqwP/7+70ggbblEg0YXrSuDImxLy++cXh5CL2CRVXS+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9403


On 12/10/26 15:59, Thomas Fourier wrote:
> ionic_query_qp_cmd() reads the query_sqbuf and query_rqbuf answers
> written by the device right after ionic_admin_wait(), while both
> buffers are still DMA mapped (DMA_FROM_DEVICE); they are only unmapped
> at the end of the function. The driver may read stale QP attributes
> returned by ionic_query_qp_cmd().
>
> Sync both by unmapping them before reading them.
>
> Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
> ---
>   drivers/infiniband/hw/ionic/ionic_controlpath.c | 17 +++++++++++++----
>   1 file changed, 13 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
> index a6f8699f8d2c..b29e7f0be65d 100644
> --- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
> +++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
> @@ -1756,6 +1756,13 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
>   	if (rc)
>   		goto err_hdrdma;
>   
> +	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
> +			 DMA_FROM_DEVICE);
> +	query_rqdma = DMA_MAPPING_ERROR;
> +	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
> +			 DMA_FROM_DEVICE);
> +	query_sqdma = DMA_MAPPING_ERROR;
> +
>   	flags = be16_to_cpu(query_sqbuf->access_perms_flags |
>   			    query_rqbuf->access_perms_flags);
>   
> @@ -1801,11 +1808,13 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
>   		kfree(hdr_buf);
>   	}
>   err_hdrbuf:
> -	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
> -			 DMA_FROM_DEVICE);
> +	if (query_rqdma != DMA_MAPPING_ERROR)
> +		dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
> +				 DMA_FROM_DEVICE);
>   err_rqdma:
> -	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
> -			 DMA_FROM_DEVICE);
> +	if (query_sqdma != DMA_MAPPING_ERROR)
> +		dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
> +				 DMA_FROM_DEVICE);
>   err_sqdma:
>   	kfree(query_rqbuf);
>   err_rqbuf:
>
This works, but I don't want a DMA_MAPPING_ERROR sentinel and 
conditional unmaps in the unwind path. Each buffer ends up with two 
unmap sites and the labels no longer mirror the setup order.

The mappings are torn down on every path once ionic_admin_wait() has 
returned, so do it right there, before looking at rc, the same way 
ionic_create_cq_cmd() and ionic_create_srq_cmd() already do.

Doing the same for hdr_buf fixes a second problem. Today a failed 
dma_map_single() of hdr_buf jumps to err_hdrdma, which unmaps a handle 
that was never mapped. Please mention that in the changelog too.

Something like this (compile tested only):

--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -1787,8 +1787,18 @@

      rc = ionic_admin_wait(dev, &wr, 0);

+    /* Unmap before the CPU reads the device-written buffers */
+    if (mask & IB_QP_AV) {
+        dma_unmap_single(dev->lif_cfg.hwdev, hdr_dma,
+                 PAGE_SIZE, DMA_FROM_DEVICE);
+        kfree(hdr_buf);
+    }
+    dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
+             DMA_FROM_DEVICE);
+    dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
+             DMA_FROM_DEVICE);
      if (rc)
-        goto err_hdrdma;
+        goto err_sqdma;

      flags = be16_to_cpu(query_sqbuf->access_perms_flags |
                  query_rqbuf->access_perms_flags);
@@ -1828,12 +1838,13 @@
          ionic_set_ah_attr(dev, &attr->ah_attr,
                    qp->hdr, qp->sgid_index);

+    kfree(query_rqbuf);
+    kfree(query_sqbuf);
+
+    return 0;
+
  err_hdrdma:
-    if (mask & IB_QP_AV) {
-        dma_unmap_single(dev->lif_cfg.hwdev, hdr_dma,
-                 PAGE_SIZE, DMA_FROM_DEVICE);
-        kfree(hdr_buf);
-    }
+    kfree(hdr_buf);
  err_hdrbuf:
      dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
               DMA_FROM_DEVICE);

Abhijit

