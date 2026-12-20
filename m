Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797796528;
	b=uarM7salYcHD1fZMUqIfD4Jiep4gbdNWrmTm3D9AWRA9SwYKTwm7/SoWaa0ny6W3Myel
	 Rk8Meoe+00MVKUJfmysBqtBIOBZL2gOs4DzN5pHSoxovNHCOJgeQPtZZ/c36P4YrDA84c
	 cGAHEMbg/bR4Z4dug77sQY4a8L94T6dBFUZR4i93e+RSojKiVfOMnGYDF/GfYoJS4+xZQ
	 dfEpGmmAQzdl53QD95FINwZO3iy6Bz1gV7r/3fMho4p7DPQ1DsOrIOtgt8Bd3+aLW3ue2
	 aoc2JGCzLhY5yhPbdXVaLQpeNPwLW4lpPSY6zL4ePDAWFLIa3KRXfsaiupE4fulIWoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796528;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Wf7/DyxJYgyxfuVakkcl7SavttgJd5LK7e3Nn08t8+o=;
	b=RJg1mw9XGPoiEmNisi1u+IFLAudxbTpxeQue+w12zw9qb+bYB/CP7ZAwss+yxmCHcmue
	 Bxnf47kU3YnlydyJUZqZ5i88rymh9og7vLorjKBx+Po+hGxpuFwgoLC3BblaPMicjGfmH
	 JNfUbMbZyAE8zuDkxKfIlC0nm0ok5VNatc5BJb3YsoVG3qWwz33kxS1en6/4VS1IWj676
	 D63p82NmXGJ4zyscxNH80LZoYOykiD2KSzXfz+cluQ+cp5rIxCJC+FnAmE6gAHZWXYfwd
	 Q9QKTGIfcqs8PkT++UzPHpSw7Ay5+D6x1OdXoMl6Bvf1mapM7R/0jpzsWDW+9kDIxdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eUswljHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.1
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012001.outbound.protection.outlook.com [52.101.48.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A01606A31A;
	Sun, 20 Dec 2026 19:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eUswljHl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a3wqWoReJUgL8kwR0H53w5WT3ztKWkI1pv+nQHk46rK/vyeS4uDxCMBRo2WKfDnJVnNbysCrrs5M0bCK0XVxJpU5cpLi8OyvTsmjwnDgUwgbhbEoEJXC/+0qER/iGqr2YjnZJvcpJMHPC1GVPb1J7PiT3pVLam5yJ2Pws5V5wNLPZZDtAuSe4M7oDUS4AZFsZMt2sKTswbz3fZOpsM6LcBrnrtEI+wGAA40kr2I8CaCBGh1VOM7w6XUIQqbpsKaRV9NArdli4oUrzo2bF+G0OlXfa8Gyoly290bGILvXTsAT9T7h5Zvs3WSmPgPzIoVB42cXzBTxx6ekS/dJAzsljw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wf7/DyxJYgyxfuVakkcl7SavttgJd5LK7e3Nn08t8+o=;
 b=Tm6uc97gcu2N+SUx4AJW8IgtOox40bGoT4LNVttb+Cz2Hl9KtxJL3/vfmttdOdBWkOG2PmltJ9OrXW0NGftz//f7noJ7Qk9Upn5XIlX9KZGKSjoSkWaoN2FhXY8obbcjhO3FynL751m22lHFOkg6P7JO+uqzHbM/r1IcbPTC0iZq++u+wOC2F3Lk+2I0lPbxPyvmh2IMZ/x9GX9lki9STe14mbfdd3KL3yCQjBGiBEfZIjX9eHbVl4zoGOC4AhiLY45wtlve/NIlQQtDYWPuKefCytbBnKbnQYRAfm325MHkAK35enbbFtDraqFEHfxJh2jmgUrQ5jhqz2TwH8wqig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=gmail.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wf7/DyxJYgyxfuVakkcl7SavttgJd5LK7e3Nn08t8+o=;
 b=eUswljHliViVPPSqr+gQGaeXgdUPxr6SRqmUsTZM5ZY2qN+qSS/sCpVOR/GcsyxV4jsDNb5cBGCIznseDcgGzcmf81Xcdlv0j96tdAO3YAZTNA30ss9hoGlwEXEeDe4QOIuVQJcIgwzlfmfqb+B8fpF4qaL1w9vBE7eWeW9dvyJZ5MFvvKa7UJsaSZZ+nfr2/6782h/wcqBwxErwEaRC87vxam7e9GqHipjpdoSVMGLIkg1wTBhJij1QzL+mPkkY0MZn38PFitnVoRWeLP86I2wbj8+ZSmxcidZbSzyojZHzbMy4N34xC6IP+WnxgfUw8WhIOcC3Usa6Vn24vOb8WQ==
Received: from MW4P222CA0002.NAMP222.PROD.OUTLOOK.COM (2603:10b6:303:114::7)
 by MW3PR12MB4394.namprd12.prod.outlook.com (2603:10b6:303:54::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 20 Dec
 2026 19:55:23 +0000
Received: from BY1PEPF00026967.namprd05.prod.outlook.com
 (2603:10b6:303:114:cafe::61) by MW4P222CA0002.outlook.office365.com
 (2603:10b6:303:114::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 20 Dec 2026 19:55:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BY1PEPF00026967.mail.protection.outlook.com (10.167.244.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 20 Dec 2026 19:55:22 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 11:55:11 -0800
Received: from localhost (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 11:55:10 -0800
Date: Sun, 20 Dec 2026 21:55:07 +0200
From: Leon Romanovsky <leonro@nvidia.com>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
CC: <chengyou@linux.alibaba.com>, <kaishen@linux.alibaba.com>,
	<jgg@nvidia.com>, <linux-rdma@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
Message-ID: <20261220195507.GL21659@unreal>
References: <20261220122132.4030-1-davemadmaxxx@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261220122132.4030-1-davemadmaxxx@gmail.com>
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026967:EE_|MW3PR12MB4394:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c2b1403-b510-4563-e02c-08df5ed32f10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NW7wWg+Oq+t5dMQ/36Ts6Nb0k3eiPlY5xeGa7xp8rINWjnIxZJhMDEY9WsQGl2YcgxVIEnseYUIT7lva4G7+dX1Q+TlB4VI7vrp5cH5HUpVDlFFR21we8Sp97LLRiIJhUx83L6rMwWNkLo8UUCo+ReVxoLzoZcof6wszL9Z0KMjBjb9K8gVWF3JOqnUPD53+guK5cXZsAgwcOaxAvtMV/x9B09bfahRgDNDvbjU41pk91l8JMZaLh5X0sETq28V1lZv+JlGXRDpNu5pKTBXxF5ehdTc3abSi/0ZsbsY3YqQWC1BnUmLCH+38EuVqJZNpj3WbbMODaXOH8re2PlZPdRyNb+6c8ucwm/5XZCCNHqnIwz5K+SgOkd9Gnardb5I2s/FxTPP5eaaZjsuLN2GQsJgGav53EXPc+HVQo1CWXzCJHQ4H9mH1jAu341d9g1FHq9VqZtofo+t+4kmqJ8hQnYYY23h54TMHkNd19K3AhhjMvn9HgbDlnQCTXscVMV99zVv1W9SODCJL8eONGw+Mbo1s84/NkyYa7CfAKr5RG1zuzd4df3lNv8s5DpDDF1hmTG3bIh1Qunzb3zb0vASFQLV9N9xNvha4lnLQfoHJ7pTVDfc404gJt0yOyQFTTv3oqXbCYxrOCfmfj69PegqqgDEPKNNLtqhef5yLqbVZ6BiBcfgrEKpRm6UVwUXlsAPhtquxzX1ffBnt0FSAMRew6g==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	IP3b4JtOtFpMe4Oin9ULB/3p1+/Lena91XhJWQmLKVcX+v9+I/OCcqheXsjVejw5eCvVYzCzQ5w2cNh9bTAZ7v/aoI+pjFAKRWyDfFFvnswepcBH/pyP501Fr7/rY96r0BnyaPxvL0mQlSmlfe6wm/7eyovIX4vvTQMfJSf560rVQkEv0uYaoHUEZKhsBK425L9/JNLPkgyg4qatODCSGxfFg5Qw81a0DkHv88vbahqxTD7wOSmJNfs1Ns1TAzwiWwtkIeJ0U0tTMOjc2g0MoquOJU9cMYQ5Lx/FXmoWDrIDNHXd5xqn5lvquQ1T3xDQJsstM0jvb/M5e8sfxj+at9Ew/BWEwTSn0g0e2blnDS3+LXnWUDhVZhSnobtSRPOo4w4TqGL3iHc6qJdz8lnRNHS/WPwK4/+H4zHWZVZXW7YU+yrR0+aI2Ie5ocyR1mLX
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 19:55:22.9939
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c2b1403-b510-4563-e02c-08df5ed32f10
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026967.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4394

On Sun, Dec 20, 2026 at 12:21:32PM +0000, David Maximiliano Hermitte wrote:
> In erdma_probe_dev(), pci_request_selected_regions() is called before
> validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
> succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
> err_ib_device_release, bypassing pci_release_selected_regions() and
> leaking the requested PCI memory regions.
> 
> Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().
> 
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
> Changes in v2:
> - Add Fixes tag (suggested by Sashiko AI review).
> 
> Found by static analysis; compile-tested only.
> 
>  drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
> --- a/drivers/infiniband/hw/erdma/erdma_main.c
> +++ b/drivers/infiniband/hw/erdma/erdma_main.c
> @@ -263,11 +263,14 @@
>  	dev->pdev = pdev;
>  
>  	bars = pci_select_bars(pdev, IORESOURCE_MEM);
> +	if (bars != ERDMA_BAR_MASK) {

I'm curious: what are we checking here? Is it possible to get a BAR that
doesn't exist in the hardware? How can these BARs differ from
ERDMA_BAR_MASK?

Thanks
