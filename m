Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849585;
	b=UyRRKOgFqI0U+f7CmWKlk9t6667ep5VTLyQLpv/fh0hW3fh1fTL+p8xQpV2msrOVGj3O
	 qexHRTdTsepM9FS+GtGOHgjQBDahx7VcrUJ9cgDF8FIvc+B+PV4XszhGFFWb8XPqHYbNy
	 x/Xk7LaLhU+x0sHAKVaLDM7ljjGQKtwg93KQiaPlSyJ1UVEyP5ZLDDujMMzfI/8FLhXrx
	 C16R3xjD/78FuDg0Rd6sAf+7ABjGyiIDCNj6UnsJwu4oLmsn6n017hUe+zO7s1pr8YoCb
	 oII3ru4PIeoBF2z+rjYNgGOkqtFI9vWD99vMAP0UztWBrsCu3M2tk/ZBHjEiJ3EUA9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849585;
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
	bh=9+UxkILS5hD6020UehAa+zNRywqrSWhHyR1mBpK3jVA=;
	b=p1XeIjKzAq0i+jaAi9uYFAficR8grtYP2k96RiAWk7rYFZQOqZQymW2D8wGxIOOzWKox
	 XaCPejxt26HsDuLiymHCxubfqEGNCh/yMa4krd5Cv+c2tQTbCuack4h6A/NSl00QI20r/
	 N0lDyTNzOIJs4MR+estjNEIliohRZWlNfkvbwo6cYFS0oRzAG/PNOsZLst9kLNp9WTPEn
	 t/UOORH844wGuLriQug+SlhoMATc2Z+7oq2nt6ompmzyaHrp6C4t/Y6fERUr4roatwzeg
	 UkOelCtdORVt2txUgk772/k/3F09R7fYY3Ub1h5L9zR310zsKITHKLmKRrnYkLmi0ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nH1isC3O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.4
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012004.outbound.protection.outlook.com [40.93.195.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE9E606A31A;
	Mon, 21 Dec 2026 10:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nH1isC3O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tybI1rvea57aR47vPhSt7quK9+gywT+9nDLs8wsX4c7krPWI/0nqVLrjYJqRChgpAWuEuWtoATC8k8y9o/qQqmd89FCbKuM+BAI8J1dBC4Hi+x/5GjRFwSXXSCen/cNj+1uiOcARartqREvwvm4P9L9u5Xy/OPcyx/RJUQz4PEMuMQlYiqm/3/8lW71bKzQWRYJ5q3VIas9FEZ2ZIIGuw961fBJaY0xF91shEXAfhpzw6pf9HHd4uE2IUVy0e2ANBQiQuK2Ub9+RNVKXF3X/1t12RxbAtaVN6fVga7bSfLKETG4VeLXloI9acOWtK9Z648ri8nFkkqHfCqkcbRXqHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9+UxkILS5hD6020UehAa+zNRywqrSWhHyR1mBpK3jVA=;
 b=bXEFgdUqQEklob0r0GaGQpUIQodUg8Q6OoQfBEuyjUpdpaZhmZLr0MvPnUAic2iBHMUF9DQAze+oevqChRjv5Re1YZy27A5bDDbZ/Oo6L+5uvO5ldwrXCK26xQPSKn/TcJc8hbF35DXUMFDvPQKE5SPRKN0IO00Q74TzoFTxFq5/3oCbqgCkQemcQjh/5robYoO3HmO+tTsp9kFVkdxn0T0/DlTD2XZBfCccGPaBsbrdQv6SWkSWbK4ULnAXZt12jrthu+f7tOKuYHXV5V/yWUKmucM9hejzO33G9/diZLai/UmfUGR+yrg+PRmVG6NtgCQSQQSB5bq4w5kT+lbpLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=gmail.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+UxkILS5hD6020UehAa+zNRywqrSWhHyR1mBpK3jVA=;
 b=nH1isC3OzzYii/YNvfeFCKr1Yc458qGd+Y5dW+TkP8F3P7xKI/E7pX5V8+vY/vODZMoosko3sScJYRh6fqTndZUcjdgS5F7e0ZPTcrc9igQztuaSu45MlFUC0rot6EoL3EPriWdL+85p0GGS2ZMh41Tt0VBU7MnHStbGD+BrWIYDIVQiZy7N4McKHGAueBEjjK6txnW/97Zt0mmiwPpdCVJYSmTmmE7bWGF82uAMy8/8ixLpmv1NtiqRtZlx8c+mDn3KoumNBCMkJiWOPpQd1UEOgvVwSaaXrnfgnrJPqTHYJsngvzdzrDwFfItGiEGP/DzaHze0iZA+WbnaVa2Bwg==
Received: from BYAPR07CA0099.namprd07.prod.outlook.com (2603:10b6:a03:60::33)
 by SA5PPF9D25F0C6D.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8d9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:39:41 +0000
Received: from BY1PEPF0001AE16.namprd04.prod.outlook.com
 (2603:10b6:a03:60:cafe::11) by BYAPR07CA0099.outlook.office365.com
 (2603:10b6:a03:60::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 10:39:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BY1PEPF0001AE16.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 10:39:41 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:39:27 -0800
Received: from localhost (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 02:39:27 -0800
Date: Mon, 21 Dec 2026 12:39:22 +0200
From: Leon Romanovsky <leonro@nvidia.com>
To: dave mad maxXx <davemadmaxxx@gmail.com>
CC: <chengyou@linux.alibaba.com>, <kaishen@linux.alibaba.com>,
	<jgg@nvidia.com>, <linux-rdma@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] RDMA/erdma: fix PCI region leak on BAR mask mismatch
 in erdma_probe_dev()
Message-ID: <20261221103922.GH15982@unreal>
References: <20261220122132.4030-1-davemadmaxxx@gmail.com>
 <20261220195507.GL21659@unreal>
 <0f950fcb-8b1c-416e-8e63-d50b3c066e39@linux.alibaba.com>
 <20261221074926.GC15982@unreal>
 <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com>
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
In-Reply-To: <CADy8qZiPqjAnUUPfCRU7ApV_rAf7Lmze_BEOtgBbvRHwdXk6bA@mail.gmail.com>
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE16:EE_|SA5PPF9D25F0C6D:EE_
X-MS-Office365-Filtering-Correlation-Id: 58b0b3f7-e4fa-4f4a-417d-08df5f4eb823
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|4143699003|11063799006|56012099006|18002099003|22082099003|6133799003|10067099003|261022075727099003|261021135927099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	mUB2CQaWcWMXgPKpafOGjpxmjBx0GggaQGgzRCkccwT7BNt5AgdypVlf8cVwq8WYzCmS92QHMQLsvjHZjj9vT0ZABONyJvsqCVV5Khn+zLB5MzZ7RuI9ofHq+eUhYu43gf8bupoZBFYp7d7/HN6BkZx6lyZbX5Sx7dNAtm9H1yaW2JFYvh/pjaY0XKHKHxQItiZfhNejO9f7Ye0+4OQpOwnyw0AFLN0iaNqo19I646FRpBKwsy7jgPffn3BVsTixc6zf72+BwzljNJBAyB9mJhHvmtujhLQj/nd/3RXjaVs0l9Uier6rHMRLzImlYTwLPia5AmlsNibWB48WizAUmGg3iGc+zvS4z5H3gSZ5/k0CfOpjBATkUbbvuRDqYKA2+qKxQh40n47yuePrunBi7zKArS9m2gbBiKUmtmp7zkEhMjAA4i7NbJzsXahZYn9dAHyBR/N+M3s5EHAHwc9/VolGqdPW5jJU7c1o7qI4mf8BO39L0A2zFcvq8TfDVQVgtJ8bwd/RL1AID/CMRr+aGYEP/vfrwZOan6YJWrCEqjSBGUBhSrdhgoYlIDVOS6RUYy2T7SeJwxrrMao3RRmFgTmcXEdeUwrRnxRBvnNdlItc5S6jFJAvmB7VNx5+nv7YdRuQ8RkeIt2lnkJ9atS6c+HYMJcfzWGYWcEHD32mh6Fp9mPgSB9QPgxhmNnKekjt+XcCAQOuHOj1qVh688YtBw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003)(6133799003)(10067099003)(261022075727099003)(261021135927099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	eZWFTnQiFpsmRV/lHOBqjwIL6zIcY19r6j6Uh5HllQwB+zCp+REI+vIQdwtTiHH32riZzHq035StCZZavUyngg+1LNjsFhzGdsiHy/wm3LdvADMamEmpaU1sRw7Q5R7FYlF3/mtTxgD0k/+1EeoJwAifmzPh5ElFyN5bPETOvJyY7z84RQURif6WmnuCVhSktCStPsravh2xan3Pwkj82RZX/RasEVbnyDAScaFUBEiyNudYepqdRrxeMo8xI/hQ4vpGtOQpfZnl1EewUYAgQmGe5W3+5LE1jX/IAOFIRNOms4SVGalKN9qjIp8cGYq1sigsu/uvGgleVYIDsytcqJE6dzxOXO78g2FbKRk0uEP7WTmFnowvld9QiFz/Hbm2GZHcs0kLLYA0+aC3mu5XXsD5+KfgT54Wxn8VrZ2spgBNuFndXXME1FbO7T4iCChz
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:39:41.0997
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 58b0b3f7-e4fa-4f4a-417d-08df5f4eb823
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE16.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF9D25F0C6D

On Mon, Dec 21, 2026 at 07:18:30AM -0300, dave mad maxXx wrote:
> > The Linux kernel does not follow a defensive programming model. If a condition
> > should never occur, add a WARN_ON() check or delete it.
> 
> One concern about using WARN_ON() here is that, with panic_on_warn
> enabled, a potentially recoverable backend configuration error could
> trigger a kernel panic.

This is not a recoverable error. It is a symptom of a completely broken system.

> 
> Would it be preferable to retain the existing validation and simply
> move it before the PCI resource reservation, as proposed in the patch?

No, you should delete this check.

Thanks
