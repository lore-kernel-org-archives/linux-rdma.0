Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619081;
	b=ujCEcTyxSNXxtC4qliKeK1tstpek/GDz8bP5vXAtZDFDPpebLUCcxLUg8fSf2PZfYEyL
	 tbI4LidCGKjn7j6GM804SLacFKP14KkYCT8/4kQv25QHA5vZb9n+bRYiSV6PmbE8tR3xy
	 bH+6PObu3vnU3e4wELvg0zodTr680+HQ5zOWobKz+IKOm2uAVyohVPAIV+EzDJjETdEVM
	 Z8UW88LeeILkHop0qMuDy1tRO/c6qvxTO093OW6QWK+3BQSDBlcIh6KCBETX6+CogTsob
	 54/jlMDwy+Z7fm/1pGQhRU1mgb1dKwsMILLCvMF16kTvzmO9nVpkbgCEWDVIqd11UGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619081;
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
	bh=dFRyEqupsv/Vz2lhA90jeO6OV/ddBvKejSOPFUlAHOs=;
	b=ZxgLlHw9EepvVSYXyEfrtcdwnZB2b/tOTA/mdG63t/HuGIdEU40zz5yUIOTLSjUf97BK
	 TAH1u/E4ukqv6Y/kb75805RPpv7ZJ0lPr3EnaoQFn5JZraUxAOHraDVRFLsXNmfn/BTNx
	 3Ex66o4Tsh9PofNLxo/0WPPIHyFox2CeJdTpXFhF0o8weeEkaUq4u4En8uAz63QJQehp4
	 jEmxZsEj9nEzPYZBItNKWnmlTxLiv9CjMM3doa9DayD7tx3rFrUfzFZnSCG1oc8omRnSG
	 aKDvfdQiOQNb6azrknRrUqoYCyqcf4VJq4u/PY5FjcaP7Lrf6thrFgKNv4loCThY5Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h+ASA9UN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.12
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010012.outbound.protection.outlook.com [52.101.61.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326BA606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 08:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 326BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h+ASA9UN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X6Msx0lV9xQTsNsWedY0Im2wSJaHbGxDKyCcqBK4LJHD04TUa4PtmETbjT5bLc1h8qXzJO5xXaIdjbg5/0yaMIDMVBzaPBtQCNY5iTiOTfsnUlf8hk30Qzr7Lw046rBkrW5VTiROQBKQKy4X0Ghg7PBmxdEBdgHiwCGtpUnxHjczSp2z0+fgIUEpsJOyPzpROyMyB4IF2BJknz9zST2HWtVIGzimkIAS6bNbz9ni/bMeKAQUqQDXe2Hj+JS8t7ZkzXzZatlv0Tzdyb5pJo2aizvFlhmMjAKfrawIBR4tibrNwdnd61wAflomvi9KlH2XI/mJs7uapvo9lc1Rf2ubzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dFRyEqupsv/Vz2lhA90jeO6OV/ddBvKejSOPFUlAHOs=;
 b=hKEx6Or2XABhMoPCZZyCKgnQbpwzpeNcJf+pB1G4t9Q8l/78YlIWdtcvqVK6RldAAzKh159f2UyPDTJXsOoiPxB9GZ/Dkdgdx+41NX3VTQ7BJPnYuWbGFrIvNSihBesFOEbcuuxsEE6kR5UmvwlKXJpseo7t59zgZ3CYoaqkjYmEn6hkgsM0ss3AcWb+SqT4Av46s761OeVm4ryUVrO0n9jKtVj+ppg9H+RlLMaWlWj6ZxepmMckZCFnmHtTEj2Y1m0NzN8ng18e8B2S1FC1yiXhkKnySlOe5rXDPLaSBmN4uzsLmBnj//1UHsqXsGLd3aWuirFC2JIbdLJ3HU/bSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=jaeyeong.cc smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dFRyEqupsv/Vz2lhA90jeO6OV/ddBvKejSOPFUlAHOs=;
 b=h+ASA9UNjUI40vO9/Cap49YtoFg4RceJVK7weK9B+FeasGLAtI+jSTHOouMZfZmCLS9LYBSDQ99fHu/nKSfbqjKz8giK4OvigfxhIMfZjYzP1HIIyinY8iJ/LZhvMwNm3dLVpA2otDpxIhqRNaws9OJNaZhLj6hQ/6yTHXG3c1H5jdKKV/VUG5HHsU0WnuEhkZwTwsrxYXGeQ5zyGk3li6bYzuf/E/gjCYIJOL2Y25n1qtqoFoUsDSukjbB2Cu5BVqnor7e7Kqx0BFygy2ZSCwCbVmLEIs6g8DExPvarsSyPq13QEa2qScqgPXivuNPxN7OPQD0vJ/SLH2z0ChU6hw==
Received: from CH0PR03CA0379.namprd03.prod.outlook.com (2603:10b6:610:119::6)
 by DS2PR12MB285917.namprd12.prod.outlook.com (2603:10b6:8:401::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 08:24:37 +0000
Received: from CH01EPF000BE944.namprd02.prod.outlook.com
 (2603:10b6:610:119:cafe::80) by CH0PR03CA0379.outlook.office365.com
 (2603:10b6:610:119::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 08:24:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH01EPF000BE944.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 08:24:37 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 00:24:21 -0800
Received: from localhost (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 30 Dec
 2026 00:24:20 -0800
Date: Wed, 30 Dec 2026 10:24:16 +0200
From: Leon Romanovsky <leonro@nvidia.com>
To: Jaeyeong Lee <lee@jaeyeong.cc>
CC: <linux-rdma@vger.kernel.org>, Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>, Jason Gunthorpe
	<jgg@nvidia.com>
Subject: Re: [PATCH] RDMA/bnxt_re: Serialize QP1 DCB updates with QP teardown
Message-ID: <20261230082416.GF20225@unreal>
References: <20261227.bug11.31990825bf4123b3@jaeyeong.cc>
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
In-Reply-To: <20261227.bug11.31990825bf4123b3@jaeyeong.cc>
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE944:EE_|DS2PR12MB285917:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c7edd5d-35b5-4cac-4d70-08df664e5785
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Xe1jN3H7asq3Xr00B31A75sTESAmNL9XPNPnOKLdgophlGiE7UxZj9ZKnnaeI2hi9aBjMqVowGN1s9Y2Eqj5Ks160P9pIQxYHEsxfdmQ7MINFMBt4PoAx1d+PLd5gBF/FMNUQ6zd//Z3svOP/FSJlbTVqsvkXI5+NL9rVM0/6nVJkH55Y+Do3+Dc/SApd3TJBMfOZqcLttLfDHevBdzM0RhiHpPX2+waLzLDNKoug27vhI+F2QtAml1ct+F0kpPRtVwx+GPpnHg5Ge2Q4sSM756+or0Xw3klh8CInY4DR5oXgmJuhwmdwFP/is3SMu1Jvf4QMfv2/j92cqyHhobEmydVdMOSVpabpvW6embCq3OmoT4L7oZi2jmYJFoFo0fVz0BBMruSt8D5ffC9UfHNWAcwmvP7p0lKYGuReNwNqk9AInNBDqZEGo5B8xNn/WHStpdVyX3O8qbXX40y3JVf/sKgKbyK7/Nwk4XQjGCE9A6ROAXY9Vp5wwd1poYMVOwVtaMfuiMbXnxirczKDwY7z4p0InQqkIEZKsv7Gq3bdW2Wk93Drcc0JquoZUg68c9vJLOdaT7kuxR6RFptgxxoQAj3SDOukPTXFFQstZI0zuRsDdu1/XerSmJYe9PWHyC0v+ORKyAnVnGOEjX4VFBpSkl8/CQthOdzhomlRZC50de6w7Bl8Uj6EeIie1iQbwgnTHbhccOpFl6ua9VzjNqsZg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022075727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Wo+QRZ7v6B6Yofs9fcfCXm4ZuYJRv24pmmrYZMul1PTvjuB/UVlejhp2dk4G3keodg9CBe9JIHg703WKIPBYDfn1a32txabqoLk9aLjIImeBRavetodVcoebn1dVzuKXhVfnpqmx5ZkdRV6HvZHwSmSeNpqJ+uHg/F8YUMhT7nrpzBP/iI460CIsrtytEMt+tKDew4+petRctB3IThtEovatKs4aNYutIMMURbxAdUTgNhYYkv2990J2WFjU70UJUfHx9etqp1ON1LOyjVDf7QM+Bh0ul9wwiJfhonUi874TSSW8xA8n/TuSPCRynypYZimQ0Tr0dbz1D0+TizxAIpeVCsbmxqTk/0fuY9pvGOvNS4ES8Zl4tSnNIMByvJhoTsfJhUKaBQDTh+IyVb0b9jrWiboDQX7K5FBY/r+VNGwC+rY5O61gHijLpC4uGTb1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 08:24:37.0315
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c7edd5d-35b5-4cac-4d70-08df664e5785
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE944.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB285917

On Sun, Dec 27, 2026 at 07:33:44AM +0000, Jaeyeong Lee wrote:
> The DCB work finds QP1 under qp_lock but drops the lock before updating
> its DSCP value and issuing the modify command. QP teardown can remove
> and free that QP in the resulting window, leaving the DCB work using a
> freed QP.

How can QP1 (very special QP) be removed during modify?

Thanks
