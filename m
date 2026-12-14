Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797237588;
	b=0ZkR1VOaFK2Y9NODl5qT9sXk2d6/8yUBvK8I6pQZ8Jhaw6jJYYzxSiN+TXXPnzeCi162
	 3C6sTMk5TK2ha0Xl/aaye1Rr4fotSyUIr/jOz7jWK3pURs9IBApV0udq8zjpU8/rK9il8
	 iwY8KCv6nmf3aaiCjsZaJAGc96bZK4wV6QRhBiEx8dXeghzIVo5/JPNpnc7DnYg9ePCqt
	 3IEQ3+0DwaxrLQfS5jiRFLS6ZRUuHzXT9YRExuxhL0mhK7BTUPKgmL+nM7qD3wfFv6JLY
	 SoZmmY4dnWuxAZUXZuuaYAAD97+UN55HFdefXR9u8w9TufxZN1EbQRSpsd2Ua4dblbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237588;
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
	bh=bDzxnCFvGkZvtqE7mFogE6RK7jc2TOPfoox3E7K6vVs=;
	b=Qi/inqiSSq/Am2CwOsob6/khQW1GrMeCtajLLOGrLu+aPmqdWGzWHYAHd6DKFb3MeXkr
	 tidPVW+GaOZU59R8gKFyR62SvtOnmsHnBHR+4bN3PYKOer+TFmWOc/DZrRCCBh4zIHLIW
	 wC9irHmHsum1S88O4vPRzb+PwmOSiseX5dCG9P5quyviVJ74BVtJZ9ycufEzqxRtFxtc9
	 29Hp+t+JCxl3kqMwsCCMKEa/q7VRHBhAO0xQORPaoQ6Rim+Ai02LIyKrOAD0d//5wwICi
	 jLOIoi9Ya17sCS3fJ+kvLu7REIif3eAtakln8Lsw8VrB8MdXN83u4ZyTYCBtGPkdI5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a0DAmCwZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.41
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013041.outbound.protection.outlook.com [40.93.196.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF39606A31D;
	Mon, 14 Dec 2026 08:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a0DAmCwZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BQqqV4PT0GNnua6TkoR9nRkcQGdPJdossAh0A1bSMFn8QEDp0ohV74+rekHeOONEttpFSz/5GFVjdsPwjF3XvEn65Y60rFna8v2XhnESulKsKASxe3hc19Zwr3a56TfGif9nSxSuClAMpLEHf++d7+su9IdqX+yTrNikRJ/+XrMmsfAgbmm5aZ4xA8G9xFqTXGB/WR5P3AQaWMSnMelHYENvLLF2hrxoBgqNc0LZsGhjF/hcT/dkyYlbunhOJ/DKMxN5P6mia1HM9SbIOrjpyE5pZErdMAfNqzEwM2414wrF5qQfgUlal5t3KdHBbH1KbuhB6zWKoEf342ni+HTVHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bDzxnCFvGkZvtqE7mFogE6RK7jc2TOPfoox3E7K6vVs=;
 b=iuhyL4KUhtNcXFVD2X2Yz+DmGmKkpH/UJQZuy4V+nRPAZJ5voXXnHcgzTMmFbOo5wK6HaS8a0ErHRHyaTGTOfidV3qrNebGXsGapeOy6V759vnrWdkSEddEKVJDwY3R1omFy42fIcfXsbGRgKCpbQpeK7Z0z6reowO+dSA9QSYFJvtT42ueIFURzXj5anBqStgvDIUIVGyOynpMNo4f/ckaG5kXB0HoMeF1C8Ib/Ypgw0RvVrWLOamJ8UgLm1a5tmhIwFmuVjFNAIBUX+regiCS+qNahDLh8Gn11RioSBlDR9d6vi9rnaVWKNT14S2PX1zGOHbVIdlWOOqZMHjzHNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=163.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bDzxnCFvGkZvtqE7mFogE6RK7jc2TOPfoox3E7K6vVs=;
 b=a0DAmCwZoxscnTqbsjvGi8BedyS0nCHvXfQQnh1rvsamxqJH+1WXwjy5AHDMRmFCMzKUbmWHCLZS8ECf+1TPJdthSxSrmpI0MW+YDpKUhOY4tu7d0VkJQ7yNIxqxwlRTiSW/XwFzbGJJYyLmpshamohsbyZ72TkX4NCmnYeGcns66S7JIyJFyubWElsOWGxdHtrLfMZqalzc4HNS6aGBGr2h7+yetao6a9ijN77GzIUm0S+DpgBp2c807oxcRQkiI8s1CJQ/47RXb0U42JlVvJaUQ91UHgzEMHQEqODUJx8QsK1VKoAVTfShNnOSkbexfPh9bpzWlZ6wzItE/EU4Kg==
Received: from PH7P220CA0044.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32b::22)
 by SJ0PR12MB8114.namprd12.prod.outlook.com (2603:10b6:a03:4e8::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 08:39:42 +0000
Received: from PH1PEPF00062F28.namprd02.prod.outlook.com
 (2603:10b6:510:32b:cafe::80) by PH7P220CA0044.outlook.office365.com
 (2603:10b6:510:32b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 08:39:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 PH1PEPF00062F28.mail.protection.outlook.com (10.167.243.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 08:39:41 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 00:39:23 -0800
Received: from [10.125.200.41] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 00:39:18 -0800
Message-ID: <03739af6-7d49-4b33-a1b8-eec2aec8ab98@nvidia.com>
Date: Mon, 14 Dec 2026 10:39:14 +0200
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
Subject: Re: [PATCH net-next] net/mlx5: Destroy the completion EQ if
 xa_store() fails
To: Wanhui Fu <fuwh1120@163.com>, <saeedm@nvidia.com>, <leon@kernel.org>,
	<tariqt@nvidia.com>, <mbloch@nvidia.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-rdma@vger.kernel.org>
References: <20261213052802.918043-1-fuwh1120@163.com>
Content-Language: en-US
From: Shay Drori <shayd@nvidia.com>
In-Reply-To: <20261213052802.918043-1-fuwh1120@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F28:EE_|SJ0PR12MB8114:EE_
X-MS-Office365-Filtering-Correlation-Id: ef6d8759-3afe-4dc7-c8d5-08df59bdcc2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261026140227099003|921020|22082099003|18002099003|56012099006|261102124527099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Mka6xCmQHAX5xhsuOzXIN9DVdOwKNkxHNAMG53WlV3Yw7hEXVZoEsr1C+l6qRAPqy77irogGMdEJ/dm8z2qi5aQ2ZfdkFsF8ZASBo91l2pAj6/o1bkevIqMFJB1743avvS6cPHW8CbTksBn67JhgJLp8Ro/pDc5MdVYSdysPD0MVLdSVlbhK69VxQBnTj074UGXoYMQktiAVW2Bvk6JZ0mUyPI4+zFF6Z+PxnI7ZCBQ+qxmMWiv3Wi3SO/op48e9LpoPv24cb6mmljumG3vC2UUIm10wTbCQUFPsDU4YCkTE0NKJxnkyKGHDi+lsYiX0hIQyK1q1vdcKs8wpe+CzQwIw6t6F77Zveuku1NCQAvx6gAsmlMSu+wQt81evUQ/Y3sDHzkCQ8fF4uED1i4WD+lrBwMzqFVdBsidvz6cthCM0Tyt+fJOa8zbUShVFJ4dKPme6zDqLXMqovpmZCeJtDsMBmcbdHGdkS1OYLihYnbIE7yWETZFx4+EBojS9pInvpTv5MF3M1Sqg3E905MThvLiIO5Y0v3OS0TiDQN9hwhXHZs51bteLtoKqNbXrTTLjtY0JsMuZ0ncHw0rj1N/pvmNwCMaAtT3WqCu4do930dEi0Jf2JNup0ovRc59XBe3thsfxTmcZODdyz9XuxF7qh5d+telQKB6yL8EsHx7cMrdb6+s9HBter8k9HeuQz+QSu6BEYSTwALiRYbHUgewDUZw5p0W6zbWl73ucoBBc64KW/0F7rglKf/wcWw3pHQuI
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261026140227099003)(921020)(22082099003)(18002099003)(56012099006)(261102124527099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3Odwq3Ji3FKT+Ee0jbrSjGf6WU6TK2RWyoLL76+RzCIJA0KE8nLtk9hcJRuZOh1mu6Bu65qPW1WZQO0gltgRy8V5MuD0vTQXJrAjAkYy9tEiznvUr/LAJtX0czkJdVhPEsbBjjvnN/EbONfHpOfkPMn3OjeVG+6M+Ml1CEDsK8XVKJ07vwuKDYTeBvWsQ5Y6p3jcMF9RtiwRmA1OuCsXyBUhBO4VOxkxyn5/GjEYGbTy8ERWex1CAuVyCQKaKRJ8KuYNgWTmjEV03FV3hRilfZWv9gogi+J7nT2MOAMnJDOsIaLWndug+VildBkzKaYx7h8DMY/6byuB83G+0k3h+TmYvLjmiFj7TekA0ssDtaugChcz4gjrpy3mRBN1FuGYzedHS0tHbr1bgZ7MCx/zykJAMoKw4G91MrF5hdu8dJyABPWsJ4X4l/BXm5w4S2dA
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:39:41.8339
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef6d8759-3afe-4dc7-c8d5-08df59bdcc2f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F28.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8114



On 13/12/2026 7:28, Wanhui Fu wrote:
> External email: Use caution opening links or attachments
> 
> 
> If xa_store() fails, the completion EQ is not added to table->comp_eqs.
> Therefore mlx5_eq_table_destroy() cannot find it, leaving the EQ in
> firmware and leaking its buffer.
> 
> Call destroy_unmap_eq() under a common destroy_eq label if either
> mlx5_eq_enable() or xa_store() fails.
> 
> Found it by a self-developed static analysis tool and compile-test passed.
> 
> Fixes: 273c697fdedc ("net/mlx5: Use xarray to store and manage completion EQs")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

AFAIU, the correct fixes line is:
Fixes: e3e56775e913 ("net/mlx5: Implement single completion EQ 
create/destroy methods")

After fixing that:
Reviewed-by: Shay Drori <shayd@nvidia.com>

> ---
>   drivers/net/ethernet/mellanox/mlx5/core/eq.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> index d11ec263d53c..9a4cf27e3024 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> @@ -1025,10 +1025,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
>          if (err)
>                  goto clean_eq;
>          err = mlx5_eq_enable(dev, &eq->core, &eq->irq_nb);
> -       if (err) {
> -               destroy_unmap_eq(dev, &eq->core);
> -               goto clean_eq;
> -       }
> +       if (err)
> +               goto destroy_eq;
> 
>          mlx5_core_dbg(dev, "allocated completion EQN %d\n", eq->core.eqn);
>          err = xa_err(xa_store(&table->comp_eqs, vecidx, eq, GFP_KERNEL));
> @@ -1040,6 +1038,8 @@ static int create_comp_eq(struct mlx5_core_dev *dev, u16 vecidx)
> 
>   disable_eq:
>          mlx5_eq_disable(dev, &eq->core, &eq->irq_nb);
> +destroy_eq:
> +       destroy_unmap_eq(dev, &eq->core);
>   clean_eq:
>          kfree(eq);
>   clean_irq:
> --
> 2.25.1
> 
> 

