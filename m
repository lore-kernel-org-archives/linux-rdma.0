Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839390;
	b=xAcXerue3a4mGwdO1kB1uK0AXEE46Xuh7raOWV5JjZRWUft1MJPIAA7bi7Nxnvvv6aVZ
	 jCI6gEyiRQ1Jb97G1YXR21ODvO8N7BEcAcRwPo7vFbKxZK7pM+2AIWgRxSB+HcuwluZ+E
	 Fe3x84e2rYwDP7018f6BCAFSCPqVr10Ht8uduPIExgmU/uQ4TOcN1HTFeKTBrcMoHNJc2
	 6HO7lR3eIlLnA/qpxZmw6nYOD0V3CoDpZEfm7bNrs/e9XMBk3tTlhNFOoaoGFkcv27lpY
	 mNZm1O74chF3u0l7EAS/jiaPqo+mmHu/nTE3jJ8KmX0A4gzrWiCzdmgs5plnFu+LBTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839390;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BUPiBAhoz+K+knUbICGIlCsrq7MN1udw2uTg6gjlybU=;
	b=FRp1CwEW0cep3zfbDSdVbU/qVJ4j2sTwYFOL7h1wocBMoYf4wRLrssA+svAbkpIcJEx7
	 CqUBZ4heQ7KZtKmZzlC+90EPncNkgYQottRI+5as2y+UTh28fb65drHhhikcKivHANMNU
	 s5fwDj7ocEq6sAbR0pB5CAvF8pLSgp7uxV8lbK8+xpveUG1THHwPiovGl+UegmNaEsxsh
	 1YwwSbnXej2Wn3+FMbDuhkf3X/xLYzpTVINaUp8oTeBYJFLJb9HwtWQY98metzWMJ+diO
	 tkqUCtHuqHWKWFLlhBBSI7dx7M3WQEgPwIqMGNgsSONo9CIQvFrARftnWufGGVf3cYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y8RKy06e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.27
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011027.outbound.protection.outlook.com [52.101.62.27])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930FF606A31A;
	Mon, 21 Dec 2026 07:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y8RKy06e
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SDfZ79CppaeCnsqe1qD911lUMY4xZUSt73wnQLKj2/aohsN51kv2X0wAe2lvfwbZLJacPa6eOotya80zerQw8Ts3Ck3W+2QGsPG4TbflvnFEfvQoyzu5OjxhlI+sTDcfA+yzrbOqtSKQ0th+vD8EUAeX1v2ACGzlQ4Wm3PZcmSkT4LxoLaqvNXXXoDKu29bcDSMBA4dkTM67eS/PtcRspe1PnwmekMMEah4FF7pNHcDwDOw/cMefOAiOVR9tduYMAvDKTbuB+zCQzuyL2uXQ0kgMKp0KVW18xGJIJubKsrSiPBs/2D7EmcEtCkzw8tunfImXr5EM4dSq4rp9CIJLFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BUPiBAhoz+K+knUbICGIlCsrq7MN1udw2uTg6gjlybU=;
 b=fQhXHD4UqWIptMq7AVJelBmqo7p0qDKiJQEGH9tjWqvSksehDXWoEAdWTJsk0sKp6NW+l8ATp8c70QXPrJ29anNGKCKXuoyEE7o1aP/G6NJGdFhSn8GMd0CW4O31dX8tQgoeROw7G5CFBA2iV+7It80TnXqEEQBDlLjUgr14sJIrmZDjtomrSMpJ4Nv3ZsNRLKAKHAgUZDuvQXDtHltPfq2xptEmJBLOpd91AUIy74XNZ3c9qaxrLI0DDKFbW9jq0UYWhPaZyy4Mmtlq9kl9WzXqVF5aUfW2xMIsmLFeo+YW9yX0QlDIDCXW9dDO212u+HSEBo/rUNzq9iqcJKK2Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=linux.alibaba.com
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BUPiBAhoz+K+knUbICGIlCsrq7MN1udw2uTg6gjlybU=;
 b=Y8RKy06e+UD0opmXGP2roYl0dvC0ETKnBsF1pldPvaPETwH+tZfB4KG6op8iByT4fljzyl5nvJOixYHxOlam6VuzV8nFTdmsSgfJ/9uOdp+f8tETNX3CWP0S6QgSeRPz9nTJ1Jg19KrzLAc1SK95JIikQkUfJ9thmqYsEb+AbTUL7Mq0/KCZTmSp0UbZ8qa2VWYKHHMle/xVUJ5Kwfrj10kfQpRPLi0AKiiy0jfQ2XeDuzONwGw8pNY2PmWp8xWSnsIZM56qH6/0J6vqZpZYvPBRrqmtBxJAFzwzVXyqg/pwh8Z2wGLF7+lQsbohhqaBr9UJ2T5lAd88lYiorjUYiw==
Received: from MN2PR22CA0019.namprd22.prod.outlook.com (2603:10b6:208:238::24)
 by LV0PR12MB162361.namprd12.prod.outlook.com (2603:10b6:408:3ef::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 07:49:45 +0000
Received: from BN2PEPF0000A890.namprd04.prod.outlook.com
 (2603:10b6:208:238:cafe::49) by MN2PR22CA0019.outlook.office365.com
 (2603:10b6:208:238::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 07:49:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN2PEPF0000A890.mail.protection.outlook.com (10.167.248.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 07:49:45 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 23:49:30 -0800
Received: from localhost (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 23:49:29 -0800
Date: Mon, 21 Dec 2026 09:49:26 +0200
From: Leon Romanovsky <leonro@nvidia.com>
To: Cheng Xu <chengyou@linux.alibaba.com>
CC: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	<kaishen@linux.alibaba.com>, <jgg@nvidia.com>, <linux-rdma@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
Message-ID: <20261221074926.GC15982@unreal>
References: <20261220122132.4030-1-davemadmaxxx@gmail.com>
 <20261220195507.GL21659@unreal>
 <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com>
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A890:EE_|LV0PR12MB162361:EE_
X-MS-Office365-Filtering-Correlation-Id: 28c12bc5-a138-4d0f-a2ae-08df5f36fb2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yNIS2/wYaKY9XJ8w2eynjx/x1lb5iYeST4lG8UzbSg/xFyD1BFiDxkLJxeVEBQxtsd/kGI11Wp5gRnfqihxGunUgf33+lvbM19Of/1jswXfS4JKzTo9zvUb8pioB15Kot1mMWpPg+safyFGgjlospwD/L2h72oZOKjooqjr/Nu83ywV/cGv+fTGeCFNonSjArvJ2zhDXBlsK9veqCtB3aizDtfgrARxowFxQFsXExMluTA4+oElXUajJOfGViAwdt5/TpGgoIWkr3/iMHs+6BXFt9ihn2fkIRloSx7h3TYL1GHTvJWRnWfmIzLb5X38LKznEKV6zGGKMTCcLcZG7Y4MsqqvdRbf8xIDw8ggnplV4FmxJxuYbIM66jVHctxUDWsdywpdfgNvBITEBE2xZjJRVVUbML194EiC4pz9+7C4znYwud9iuRqcri8gt5a6WBHF6f4iBX2GPrT6mKcj4hs1GaEfwd+YTN2sdJS07tQs4IZcodf5Od6h8zk24sijMCun4HGo3xjVWUDyFj1RNzZ+cHwWW9XOcBBuF/hIPPXJsb7ZEjuy3kH/uHm6rerXNO+GXpIm/GFZpb6akOvDXWJBDHmVs9+aclbjIdhnHSVSidb7NVEwPmK+cobBxGsGjkn4RLxixOJggx5o/38ejJA8GtTQRZ+Vohd35m3UKjcpz6P16rHLbJRT1sg3rez5FdxUIIEIvbYaBDGj2oJlakg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Fbv3J+XSCYo2hZl9JfzJyrmDNjxSHi40Fvck7ySIxGEm4jBP3lvPw2/xOqeQoej0TPqDHYJIHp6t7h6wlsP52L8Ch6biQXNQvVzK3CsFB5S1MEc+5OUsFpVIazynncOxfTuWjGjhzgzUUwwA41V2N7FcOPnKqXbSCa1xaObTO30E5RehllIVwao4lrJ+4cvtez1seIplDZZDV8zDR7NQ+F7SFn5elBZHLtEtMwb9MNp1yMobLAuX1qujSynTlopGMYVmurPbV90vd1QHNxxWFKESknEahir6GWIQUhhxNVgj0MCZGDfPEGqztETmtbqzYVAaQds+Bj3HUA16Y/rpB//Ss8u0RRa+ldCIs6uJOWGffjp56uLhzMltTFB0HGRgWFWKdKXE/PTvS0BuORt1aY/HZZI711TAcqDUlTn/GNKZObeTX2vIeXm+G8GTxK7d
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:49:45.5123
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 28c12bc5-a138-4d0f-a2ae-08df5f36fb2d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A890.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB162361

On Mon, Dec 21, 2026 at 10:37:16AM +0800, Cheng Xu wrote:
> 
> 
> 在 12/21/26 3:55 AM, Leon Romanovsky 写道:
> > On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte wrote:
> >> In erdma_probe_dev(), pci_request_selected_regions() is called before
> >> validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
> >> succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
> >> err_ib_device_release, bypassing pci_release_selected_regions() and
> >> leaking the requested PCI memory regions.
> >>
> >> Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().
> >>
> >> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> >> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> >> ---
> >> Changes in v2:
> >> - Add Fixes tag (suggested by Sashiko AI review).
> >>
> >> Found by static analysis; compile-tested only.
> >>
> >>  drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
> >>  1 file changed, 6 insertions(+), 3 deletions(-)
> >>
> >> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
> >> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> >> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> >> @@ -263,11 +263,14 @@
> >>  	dev->pdev = pdev;
> >>  
> >>  	bars = pci_select_bars(pdev, IORESOURCE_MEM);
> >> +	if (bars != ERDMA_BAR_MASK) {
> > 
> > I'm curious: what are we checking here? Is it possible to get a BAR that
> > doesn't exist in the hardware? How can these BARs differ from
> > ERDMA_BAR_MASK?
> > 
> 
> Hi Leon,
> 
> The erdma PCI function is implemented by software in our backend.
> The check is defensive: it verifies that the exposed memory BAR layout
> matches what the driver expects, in case the backend gets it wrong.

The Linux kernel does not follow a defensive programming model. If a condition
should never occur, add a WARN_ON() check or delete it.

Thanks

> 
> Thanks,
> Cheng Xu
> 
> > Thanks
> 
> 
