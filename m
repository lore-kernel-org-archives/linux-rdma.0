Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797494982;
	b=d9VNyoHw51D3e8Jqk85bhNx0wYwp4LPOSkaE+HsXT4dTmJVhwDcIp2OxwIJGZPNP0/7u
	 m4bSL3ZvA1Z8e9MREs0GoeC61601K//1ysnjnFNsqDb+qTmp9LKjzXfFX9vtAA9i07nGe
	 qEN0ikiPS7FMqBjWOE8qZgo0FFjBoExAD3Ifrkpu9uBWCjbW3nbHfCj9fVcsaqmEoDggM
	 KvoNtcqddjQDt0DOXbp2IQVOKu8osR9QTHTJXCslNtzS4ajAm+YzQ4Ua1HzBdsEYQgU1o
	 huCZvQ6iDzuUNK32IE2Rh9LIJU+dQnHoWCW3ivw3negUjmcZaoUySksxJtzggFEBaXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494982;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=mWDShkd59acv6in/P8n/mrb2uP7fDDT77oMEwm+eWfg=;
	b=xFuRntQ2zdkRkn1JsT0e/2mUUbSUJnbqOAKlcLJnL8xXKyyfiCiR9SKA4wQbeeEYhvML
	 s6qhdaRXpJ8r85uUwUMfPRIX3oRETQUvqSZ98V7j2TbWnINCK202sh87K3oKd7n31KJUc
	 hEuiy5GP44pDmLW3nfh8aXbrP0oDKaeMCXzRepvXwv9ywpV+HEvkxhOzb5q/Aw3f+DjyA
	 0t1iz3Ta8NJz2WIm2Y0lazN3lYDp0k0QQ4XVJntCLxFbkkyO+dK+eNQdmm9EbLETEm0Ir
	 oBmVI7Ja9tUIgKqzpDgBekImquh7RSCWCM1lN4ARQQgooelsY6shyZckW2V7do/4NUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LgTyVwE3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.52
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010052.outbound.protection.outlook.com [52.101.201.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F690606A31D;
	Thu, 17 Dec 2026 08:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F690606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LgTyVwE3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vWEFvX31tf4wtwz5D4HjXtgCGwG0UoQTArzEasTQQZlW7ecoeWIUek3Pn1JHup4lJHBfEKKXuntjwGfPu+ELCrInEpblurTEMeCkJmww5QgBzbTmIZBWrjdsfR6WBn0mlxtbSyk65Bo+cllYLHybkuecvr2ZziEdlGS7s/SWY+t3s21DM0otOCiE2ySj0+nHI5R+xKhhathays5e8E+pWmJLS7vdM3JYLz/G5FdNOuCEWOlJQSYhxZjLVnq0ydpybxjeb7yilbGVAlpdtslR6BiSgrOxvfN8RWmFCA5HC7UriDDAEgr+rjWTq2SgTP3jB4rYr6wHLDZQaIOvpGuKag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mWDShkd59acv6in/P8n/mrb2uP7fDDT77oMEwm+eWfg=;
 b=eTk7R1pSlDt+QuyTKtmgMwiMbwNRB+yEJ2VHYbHZat7BClNNbhLiQ6l5KzY6j67r+4fU77c/5pERfQ53d+kFk9yG4+MJ5RV/4J1zd/H+pwh3ZFQ+HR4pc/pDsDag1bnICjStf3GqZH1zJUrUXWhezvN14LaxGD2kqhK51mwQdLH7K3H7vo8RcoWrJ/snJXGzjqHB4etzra/rM2y/KE+ZP1+wYoRG2O2NicvsRnO8lzsVQXQrNYkndWf52iEMXmTNq8+89POZstcch/rH+vyKJ+8jTWZDS44yJRurUMw9MEAeLTgNcdYNV6HOlW8Kpc9fe2Hf+00u+MdrMGNA3DJ2JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mWDShkd59acv6in/P8n/mrb2uP7fDDT77oMEwm+eWfg=;
 b=LgTyVwE31NbSLIadpJswNH0a+hyG3g5ZqoUDZyzA0ODJA0w8UgiTBximfQPmIbcdHpbdy2lj+kF8ljXTX1h1INGW100UJcAUEps54ytqdSofchf+dUJhM862CqclmrO7H/bIp2rHDHzIiyQ37l1K7ClD6QiDH9kAL9LehAacGHkfAdP7ImJ0c7vMR99BAK2kbk51wEH7+PiY8asFo/S5ZB6eDrcDI94ER7P/xQ04le+mTCUC+bywNn7lOhvRQ2diGs0qCYOLMhrz4J6AvJTbktgJFC0kVjQo+WHpWk9CvJ4/OMMZvJHIx+/M76J7rkp3W5gkZXKEu1gcRqiOQTO/6Q==
Received: from CY5PR15CA0202.namprd15.prod.outlook.com (2603:10b6:930:82::17)
 by MN6PR12MB8489.namprd12.prod.outlook.com (2603:10b6:208:474::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Thu, 17 Dec
 2026 08:09:35 +0000
Received: from CY7PEPF000000F1.namprd05.prod.outlook.com
 (2603:10b6:930:82:cafe::2b) by CY5PR15CA0202.outlook.office365.com
 (2603:10b6:930:82::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 08:09:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CY7PEPF000000F1.mail.protection.outlook.com (10.167.247.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 08:09:35 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 00:09:15 -0800
Received: from [10.221.134.146] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 00:09:09 -0800
Message-ID: <558d5cd1-3bda-4710-bd5f-165ff50fb956@nvidia.com>
Date: Thu, 17 Dec 2026 10:09:01 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 1/4] net/mlx5: SD, track the eth binding and adev
 per device
To: <netdev-bot+sashiko@kernel.org>, <tariqt@nvidia.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <netdev@vger.kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <agoldberger@nvidia.com>, <gal@nvidia.com>,
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>,
	<saeedm@nvidia.com>
References: <20261214185738.523873-2-tariqt@nvidia.com>
 <179744746747.3136.465865396988092727@kernel.org>
Content-Language: en-US
From: Shay Drori <shayd@nvidia.com>
In-Reply-To: <179744746747.3136.465865396988092727@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000F1:EE_|MN6PR12MB8489:EE_
X-MS-Office365-Filtering-Correlation-Id: a8ef9f7f-42c2-436d-c8f9-08df5c1516dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|7416014|22082099003|18002099003|260925022911599003|261021121427099003|10067099003|260925021311599003|261028144727099003|260925021911599003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|261021123027099003|261009223027099003|4143699003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	x9Elus0TwxG7PbYzAuqS4AkuXU6z3itpjl0oU9eoEoNyWFllX/W6nbh1lCZ/+i/ylpLl3kx3MHGjgAc6fnFaPn/dPm6NyoNW+PezIZdzyZSQ3XGYG2As7S/7XDhlI30PLTWDurwGarMakduyJRDz3nYxc+Q/IJZ4bfBY5xzFF9TtB5Jd02XhZikPH+oBLfZ9XbEQ0zNaH+1a/uaen8qhABBYokmihMWD1QSXxKkm+SguLLRYQT5St+dYIQyBXXXFqt0VisxIJSsoupm+ilAwm5bRrrYquZr7846K6hn9gcMq6y8SoS0gQsnc6N/J8KY/Ev5cmqJZZsZF+Lyhh00eNFdwlcRKXfXWmTHFu5rh6ePg9Ebe8Qan1rU70pUhpTTUxPqCDr9SwtSyop1JpBud+yUbnsyppAjX1H4jg92HUqba1WL1L7skOLov+tzgrHho1yGC660owpvLEn4anqnTGU6lDkw3apMVRoPl6KCwEVwHyE0/vW2MdhAjs87bktoI4qqeNgGceZPgRdBRPKK617BEuhBvbooqDXKxcxrjAIKrz/dOlLZwTueE+nzngT+kbF+q5NROdGXXk50/2CRR6xYGcrYT7fd6jticWVnuySR/XKWlnjtm51zR/t5nBMXTskN78FjHf8lMvTq7fRd73Cvep87aMed8eF/7fYJtyEFXToVuBV5ZnLO1PQ/KvIDsUkGDCcOD+Ef5JbbyFJWrAw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(260925022911599003)(261021121427099003)(10067099003)(260925021311599003)(261028144727099003)(260925021911599003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021123027099003)(261009223027099003)(4143699003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kKJYpMC7l/bxMq452Rn01A6pxOADOp7rsYLkXaCCP2vQUBAuztuLbsd57B3+Ssdob+B/+8DQH+hOv4qULcWIUTyfkgm+22MD9L0FZKuVFR3Rt7qkyRc6PLFB+/pIW+HRk8Wd52GYuo0wA1TUwd2wrzK77c6Nl75lZP0ZM98z87YOtoi+QM2cHhcF7ISPJf95Cbqp6VMiVhr9HMgNeUo9wRXgkjMlWSM8a6JvWXdb0UvJBwLdawARJihj1baOJiapdnhaW+wy3772CFyq2ojnHcUpc9vJvCQXgTzFVa6VdfQtKvw6mxGZbEkQlBU3SJTCyVw6LILSLwdAwXs/v2l/0TXfD9le2yZBOHoz3iM6BDo+AzaSoP61jQu+0KVm4O5Vt/D85a4fVeGDM3ffaV3S5qFXZfa89mx2ep9PxytDzKeojgPzZ5IT9aE/UXFRmx/P
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:09:35.6795
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a8ef9f7f-42c2-436d-c8f9-08df5c1516dc
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000F1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8489



On 16/12/2026 20:57, netdev-bot+sashiko@kernel.org wrote:
> External email: Use caution opening links or attachments
> 
> 
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (2) · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] Concurrent eth probes of the SD primary P and secondary S can
>    both run _mlx5e_probe() on P's eth adev.
> - [Low] This patch fixes a real NULL pointer dereference but has no
>    Fixes: tag and never says the old code oopses.
> 
> Pre-existing issues:
> - [High] Readiness means only 'every member eth_bound', not 'the combined
>    netdev exists'.
> - [High] mlx5_sd_get_adev() reads `primary_adev =
>    mlx5_get_sd(primary)->eth_adev` under the SD devcom, takes a…
> 
> --
> 
> net/mlx5: SD, track the eth binding and adev per device
> 
> This patch adds per-device eth_bound and eth_adev tracking to the SD
> state. The mlx5e probe/remove/suspend/resume paths set it through
> mlx5_sd_eth_bind() and mlx5_sd_eth_unbind(). mlx5_sd_get_adev() now
> requires every group member to be bound, and takes the primary's eth adev
> from the SD state instead of from primary->priv.adev[idx].
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> index 8be8810659596..213f15d285327 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> 
> [ ... ]
> 
>> @@ -7081,8 +7083,9 @@ static int mlx5e_probe(struct auxiliary_device *adev,
>>        err = mlx5_sd_init(mdev);
>>        if (err)
>>                return err;
>> +     mlx5_sd_eth_bind(mdev, adev);
>>
>> -     actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
>> +     actual_adev = mlx5_sd_get_adev(mdev, adev);
>>        if (actual_adev) {
>>                err = _mlx5e_probe(actual_adev);
>>                if (err)
> 
> [Severity: High]
> Can concurrent eth probes of the primary P and the secondary S both run
> _mlx5e_probe() on P's eth adev?
> 
> mlx5_sd_eth_bind() and mlx5_sd_get_adev() run in separate SD devcom
> critical sections. The only thing serialising each member's probe is its
> own device_lock. If both members are bound before P calls
> mlx5_sd_get_adev():
> 
> P: mlx5e_probe()  [driver core holds device_lock(P adev)]
>     mlx5_sd_eth_bind(P)
>     mlx5_sd_get_adev(P) -> all bound, dev == primary, returns P adev
>     _mlx5e_probe(P adev)
> 
> S: mlx5e_probe()
>     mlx5_sd_eth_bind(S)
>     mlx5_sd_get_adev(S)
>       primary_adev = mlx5_get_sd(primary)->eth_adev;
>       device_lock(&primary_adev->dev);   <- waits for P's probe
> 
> When P's probe finishes, eth_bound is still true for both members. The
> re-check in mlx5_sd_get_adev(S) therefore passes:
> 
>          ready = mlx5_sd_eth_ready(dev);
> 
> and mlx5e_probe(S) calls _mlx5e_probe(P adev) a second time.
> 
> _mlx5e_resume() checks netif_device_present(), but _mlx5e_probe() has no
> equivalent guard. The second call:
> 
> - creates a new devlink/mlx5e_dev and overwrites drvdata through
>    auxiliary_set_drvdata()
> - re-runs mlx5e_create_mdev_resources() for every SD member, on top of the
>    mdev->mlx5e_res state the first netdev is still using
> - registers a second netdev and overwrites the uplink netdev
> 
> A later _mlx5e_remove() tears down only the instance that drvdata points
> to. The first netdev then stays registered over destroyed mdev resources.
> If the second probe fails partway, its error path frees the new mlx5e_dev
> while drvdata still points to it.
> 
> The commit message describes this exact scenario ("A secondary probing at
> the same time, e.g. with async probe, can find the group ready ..."). The
> NULL dereference is gone, but S now waits on P's device lock and then
> repeats the combined probe. The re-check comment covers only the case where
> the primary has completed remove.
> 
> This can happen with async probe, with concurrent sysfs bind of the two
> eth adevs, or with concurrent devlink reload/rescan of both PFs. The
> follow-up "net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()"
> keeps the same bind/get_adev structure.
> 
> Could the choice of which member creates the combined netdev be made
> atomically, for example by having the bind report that it completed the
> group? Alternatively, could the re-check detect that the combined netdev
> already exists?

This is a pre-existing issue. A fix is in internall review

> 
> [ ... ]
> 
>> @@ -7142,10 +7146,11 @@ static void mlx5e_remove(struct auxiliary_device *adev)
>>        struct mlx5_core_dev *mdev = edev->mdev;
>>        struct auxiliary_device *actual_adev;
>>
>> -     actual_adev = mlx5_sd_get_adev(mdev, adev, edev->idx);
>> +     actual_adev = mlx5_sd_get_adev(mdev, adev);
>>        if (actual_adev)
>>                _mlx5e_remove(actual_adev);
> 
> [Severity: High]
> This isn't a bug introduced by this patch, but can mlx5e_remove() call
> _mlx5e_remove() on a primary adev that was never combined-probed?
> 
> mlx5_sd_eth_ready() checks only that every member is eth_bound. It does
> not check that the combined netdev exists. Consider:
> 
> P: mlx5e_probe() while S is unbound
>     mlx5_sd_get_adev(P) returns NULL, _mlx5e_probe() never runs,
>     drvdata(P adev) stays NULL
> 
> S: mlx5e_probe()
>     mlx5_sd_eth_bind(S)                  <- group is now ready
>     mlx5_sd_get_adev(S)
>       device_lock(&primary_adev->dev)    <- blocks
> 
> P: unbind  [driver core holds device_lock(P adev)]
>     mlx5e_remove(P)
>       mlx5_sd_get_adev(P) -> all bound, dev == primary, returns P adev
>       _mlx5e_remove(P adev)
>         mlx5e_dev = auxiliary_get_drvdata(adev);   <- NULL
>         netdev = mlx5e_dev->netdev;
> 
> mlx5e_suspend() has the same problem through
> _mlx5e_suspend(actual_adev, false), which also dereferences drvdata
> without a check. mlx5_detach_device() does not take P's device_lock, so
> the suspend path does not serialise against S's probe at all.
> 
> The baseline devcom readiness check had the same window, and the code is
> unchanged at the end of the series.
> 
>>
>> +     mlx5_sd_eth_unbind(mdev);
>>        mlx5_sd_cleanup(mdev);
>>        if (actual_adev)
>>                mlx5_sd_put_adev(actual_adev, adev);
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> index f843efbca660c..39cd0777adb1c 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> 
> [ ... ]
> 
>> @@ -919,48 +921,96 @@ void mlx5_sd_cleanup(struct mlx5_core_dev *dev)
> 
> [ ... ]
> 
>>        primary = mlx5_sd_get_primary(dev);
>> -     if (!primary || dev == primary) {
>> +     if (dev == primary) {
>>                mlx5_devcom_comp_unlock(sd->devcom);
>>                return adev;
>>        }
>>
>> -     primary_adev = primary->priv.adev[idx];
>> -     get_device(&primary_adev->adev.dev);
>> +     primary_adev = mlx5_get_sd(primary)->eth_adev;
>> +     get_device(&primary_adev->dev);
> 
> [Severity: Low]
> This change appears to fix a real NULL pointer dereference. The removed
> code did:
> 
>          primary_adev = primary->priv.adev[idx];
>          get_device(&primary_adev->adev.dev);
>          ...
>          device_lock(&primary_adev->adev.dev);
> 
> priv->adev[i] is assigned only after add_adev() returns in
> mlx5_rescan_drivers_locked()/mlx5_attach_device():
> 
>          priv->adev[i] = add_adev(dev, i);
> 
> add_adev() runs the primary's synchronous eth probe inside
> auxiliary_device_add(). A secondary probing concurrently, for example
> during devlink reloads of both PFs, can therefore see a NULL slot. Since
> adev and dev are both at offset 0, device_lock() dereferences NULL->mutex.
> 
> The code came from d466ddda5500 ("net/mlx5e: SD, Fix race condition in
> secondary device probe/remove"), which carries Fixes: 381978d28317.
> 
> Should this have a Fixes tag, such as:
> 
>    Fixes: d466ddda5500 ("net/mlx5e: SD, Fix race condition in secondary device probe/remove")
> 
> Could the fix also be split from the eth_bound readiness change? That
> change exists only to support the follow-up "net/mlx5: SD, set up the
> group from mlx5_load()/mlx5_unload()". The subject reads as preparation
> and does not mention the oops, so stable backporters may not pick it up.
> 
>>        mlx5_devcom_comp_unlock(sd->devcom);
>>
>> -     device_lock(&primary_adev->adev.dev);
>> +     device_lock(&primary_adev->dev);
>>        /* Primary may have completed remove between dropping devcom and
>>         * acquiring device_lock; recheck.
>>         */
>> -     if (!mlx5_devcom_comp_is_ready(sd->devcom)) {
>> -             device_unlock(&primary_adev->adev.dev);
>> -             put_device(&primary_adev->adev.dev);
>> +     mlx5_devcom_comp_lock(sd->devcom);
>> +     ready = mlx5_sd_eth_ready(dev);
>> +     mlx5_devcom_comp_unlock(sd->devcom);
>> +     if (!ready) {
>> +             device_unlock(&primary_adev->dev);
>> +             put_device(&primary_adev->dev);
>>                return NULL;
>>        }
>> -     return &primary_adev->adev;
>> +     return primary_adev;
> 
> [Severity: High]
> This is a pre-existing issue, but can primary_adev be stale by the time
> the re-check passes?
> 
> primary_adev is read under the SD devcom, and the lock is then dropped
> across the sleeping device_lock(). The re-check asks only whether every
> member is still bound. It does not check that
> mlx5_get_sd(primary)->eth_adev is still primary_adev:
> 
> S: mlx5e_remove(S)
>     mlx5_sd_get_adev(S)
>       primary_adev = A (P's eth adev), get_device(A)
>       device_lock(&A->dev)                 <- blocks
> 
> P: devlink reload_down
>     mlx5_detach_device(suspend=false) -> del_adev(A)
>       mlx5e_remove(P) destroys the combined netdev,
>       mlx5_sd_eth_unbind(P)
>       A is deleted, only S's reference keeps it in memory
>     reload_up -> add_adev() -> new adev B
>       mlx5e_probe(B): mlx5_sd_eth_bind(P, B), combined netdev on B
> 
> S: acquires device_lock(&A->dev)
>     mlx5_sd_eth_ready(S) -> true (P and S are both bound)
>     returns A
>     _mlx5e_remove(A) -> NULL drvdata dereference
> 
> If S was probing or resuming instead, it would build a second combined
> netdev on the deleted A, over B's mdevs.
> 
> The re-check already re-takes the devcom. Would comparing
> mlx5_get_sd(mlx5_sd_get_primary(dev))->eth_adev with primary_adev there
> close this window?
> 
> The baseline priv.adev[idx] lookup had the same readiness-only re-check,
> and the code is unchanged at the end of the series.
> 
>>   }
>>
>>   #ifdef CONFIG_MLX5_ESWITCH
> 
> [ ... ]
> 
> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214185738.523873-1-tariqt%40nvidia.com

