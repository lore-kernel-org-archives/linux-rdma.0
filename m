Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015548;
	b=2y2Z8KwYc9wxC+6GcPgkmkfglf0/GLzkTcGpUCA4p1MrDRSBnu0aKc3h7pmyj/4gGcN1
	 KUx2SnSY3l20eUYNUY3KvC9h0HqnhuP/0UQJBrDNvj8bT8PcXKh1jAZWjtxKrAXDKWkPs
	 Wzs08BU2Jbs+wxoyJ49czd9Cs/9jPuykVKb6GIakOXVlVJ5VxfXmbaNoSXV4sByvAZSMT
	 PupY53GZGBPpDG6Ecyoke9uHqWxaoISDXN4/yPBtXNAyenF7ocKllz5d4d6fBD7q/611Q
	 jM7vgqqe3cmsJ9R9q+2GfX9a80DFb3cGcwn0mbUcujqpImEC2EqB4sYwQZIMcmphIyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015548;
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
	bh=ZDKNwLIdONKf9ho0V/Qt4UEkf8icubAKrYervk1iLvY=;
	b=Cb4pYR0Ia4AtztbG+0jbOBT20tsybxN/ntyWvZU5xaKw2drwFDMzboJRHvvZtqaiJPpD
	 t5aOVMQRLdwAxEOfXkQyxM8WXBc8AX+l3OPtBcwJAWmHUMzxUMrjwgfJfS3CPYHyemeDg
	 nHNRRUK4z2V7+xN6PUbC0IXcsIpB0ZcEyz4wh7vKXR7Vx8WnFTX4B3KhopjOBhBzp4XHW
	 FA5kfngIJt02RIlCkFumcYdLjXTJBX90qt2PuRwzVcnGiy+ymKJT+gfSRWq0HpNw5SDsJ
	 5mj9JQ+O7phjS7HqIJrAI3+zPqIlIL3SqzP7l6RJNs92AKMd9bBN9GChBlbSJCZ1obg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z2tUOESQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.24
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011024.outbound.protection.outlook.com [52.101.57.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AD7606A31A;
	Wed, 23 Dec 2026 08:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Z2tUOESQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wseK4OGIh+mGtqhdNIhOVQ3FR07vsYeT7LyBdwaqdbbD/XWmWBnMagfDR2Tiui9Ozpu7xsorjdjZTns6pCMb/eeO+ZfSKkY9/iLhrkBEpcR4wOR8xcXuMLr8RDcIugoQqNIbv0lRuiOKh71RjDt1+pN8K9UJ1sOgP91ROzdPsukezvkeggWV7SaZLZtPsAZUBh2dW/PAhALveYUwOHPNhtehQg935nTVQ0V818e7WAYeZ6atd6ZSVjksFRTd0YVAnL6/gAePEBDUDhSUb8Nzubum/3iywE9TAuYLkU6SM+SF++5Ux1u7fmUTWZVbpUZnuuTkjzhWahfAW8OaIu+ZvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZDKNwLIdONKf9ho0V/Qt4UEkf8icubAKrYervk1iLvY=;
 b=m52ioWjg+Qy1qpF8StuFRKRfqo8dh6WMa5s+kK9YE2e3t0E6XfApJxunMH6oIzFt4mat0vnv9qwXpZSW2rD4I+2yyarT8g5YPdPMHCg+ALPHwysKsH4SI+p4Mfqk3B/qro3b3XhKSboafx2ZlBBeMXSfmnkMH7Efib4mR4fV7S68JLeWNtQG9vZMaSP2ef6WHMoehIt2F0WID+6NLhCZMM1UeAWy4xI4asMA4atYc5cCIA1Tsp1pg4q+SJaBjQJ77oSGuq79FpABVJg2D8FuQLFWVvQ4fOrhX09OTdlOcx9MmFqMy0Bxfet1b2B8hvuQ9Xu5kvqyuK3agttV40u1KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=whu.edu.cn smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZDKNwLIdONKf9ho0V/Qt4UEkf8icubAKrYervk1iLvY=;
 b=Z2tUOESQ0FnVNtUuAnJKc0RgOJ7l2Ui4O7ejzd1P+z28WoUx3oOnSoxgeRhNw+aDmnzK9w5B/erdxBaWY+V0TyoRK/gswrqN8icLQEsoXlIF4VOd1SaUUHzpPVt1Jo5OZgIHCLkO+DfVjb/23dgPW3rcXOppEJww5ytkYBHGsL8PR/f4iMI5kC/5oq6wCKfbtmfZljOnlG3uFIJYOKOCNakTNmR4dFKA9cUzWVdGQ/BsRn7usZvrLvNve9i/2WqZE7qIRodVr1vPwNRLO7kBKYSUFlAvcxOe9RM0k9PGJto0jAd4e74fav6GbnOIgScm7NGMq2bZa7oWkQeA/uHPhA==
Received: from CYZPR20CA0008.namprd20.prod.outlook.com (2603:10b6:930:a2::14)
 by LV2PR12MB5896.namprd12.prod.outlook.com (2603:10b6:408:172::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 08:45:42 +0000
Received: from CY7PEPF000000EE.namprd04.prod.outlook.com
 (2603:10b6:930:a2:cafe::6a) by CYZPR20CA0008.outlook.office365.com
 (2603:10b6:930:a2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 08:45:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY7PEPF000000EE.mail.protection.outlook.com (10.167.247.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 08:45:39 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 23 Dec
 2026 00:45:28 -0800
Received: from [10.125.204.176] (10.126.231.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 23 Dec
 2026 00:45:24 -0800
Message-ID: <2ff542f9-5485-467d-8335-2aa6bd735f9c@nvidia.com>
Date: Wed, 23 Dec 2026 10:45:21 +0200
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
Subject: Re: [PATCH] net/mlx5: SF, drain fw_reset before teardown
To: Keqin Zhang <2024302183046@whu.edu.cn>, Saeed Mahameed
	<saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Tariq Toukan
	<tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
CC: <netdev@vger.kernel.org>, <linux-rdma@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <179792445089.243262.111644908968744070@whu.edu.cn>
Content-Language: en-US
From: Moshe Shemesh <moshe@nvidia.com>
In-Reply-To: <179792445089.243262.111644908968744070@whu.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000EE:EE_|LV2PR12MB5896:EE_
X-MS-Office365-Filtering-Correlation-Id: 79bfe6c4-7105-4b29-a884-08df60d11ef3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|7416014|376014|23010399003|11063799006|56012099006|5023799004|6133799003|22082099003|921020|18002099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261009223027099003|261022075727099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	aC+zv5pv69SGmAGRaXkTPrmWCHjAM03gYTBxAwP5YdXQQF5Q0xHx3f1yhA1o7pNXNpHp0IfDXlDHG0LEgDM34NvmU9xQV7NQaN0Rx7wVX2HgPkkiIjb7I+bOTfZj3XV4jFN5jLdHDUpOM7PRNnN/Hkc/ITZwNp4zN0jWs6Q4bdGAG9eR3an0MnyhUz132Z05EO5xXk8KAqADFzb62K+lOPW9qg+jDZ9oanB9fYjIPY590JMgL6BAy8uHPDse7iG88L7q5KlxJSjEJTvX5Q0pG7eqOwxjEYhxACUbCS8vZejrdLVvj0S2doWm+9lOFLZ9Z4PeNej2ns6E9upnuLdi5ExhGLktMtpFD2YIB+0ybkLUw42hHN1VicP0KM4Q9UnsTomzwVNmCvrxIlnIYW9AcmyjakIDKY3Kb4bypkZ5NqWnYUxqnYc3S7hdUYhXoI5HEFIMSl3Fzj/3Nfnq9Yip3b/VDao4zuvWcWFr+jdZIslIRHUri1FNA85E5HruGZuWV/GHaQM9pCUDNZqrhnrb5j/w8wZOrzg063Z9Yscws4F28vGtwzukOeRkeif6ku7UgT+nK0cIB4xKzWWWAYTSqDnihi002rztXJ4AZipqVEnAR7wpxT1kio5zPzcO5uuQ4m+7/8LoWQkobHfVhQL3j6gwvmR9aQDS5oSwbbgDiYRg1K3Xzj4HujagDo8IFoqO2hRCuztrEdGxuQz58rqsJBRVhxvt4qoTUk8xxI/X8ZivBdx/CiGtUAkEOD8OexeS
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(7416014)(376014)(23010399003)(11063799006)(56012099006)(5023799004)(6133799003)(22082099003)(921020)(18002099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PtC9uGvYsXcR8l3pnr3/blMcoDS9lQchjOpoR0s44vuhnaf/vI52R1nILRNjR0sxiMJqTlcaAGKaYTVJrufcsCCWZrhbxZsZ4z2Zw4Ov3SLw2KGYv0TftPqmeiARXKRy80jSuSOcZ8K4qPPJWjYZxHHFQRpwEqM2i2ExkSHP97+ItnEJyK9HvS1mdAT0b8LTD1PX8zZSboeTeba1W/U86fXjbW322SJspL10rCtUwiepf9nwxo/oUyL+bQmIUylP8nYaTJvu8iGy07zW5OwCIUlhOkZ0P6hWyja/0b9uxeTJLtHP9gAGVFBt5RDFXPLdgfQRHoBbosaJJZa2enIOP6U0SuqepVX3FoWX+R7n+J6inMfcOy6C7mjghFkWSeJNp+o6xLafteZQS5lbDsUf2w473iQkSEsgppD6RBe1TS3gR3hWlZQECAXbeHtZy3H6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:45:39.2677
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 79bfe6c4-7105-4b29-a884-08df60d11ef3
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5896



On 12/22/2026 9:27 AM, Keqin Zhang wrote:
> mlx5_sf_dev_remove() invokes mlx5_uninit_one(), which acquires
> devl_lock() and mdev->intf_state_mutex and then calls
> mlx5_cleanup_once() -> mlx5_fw_reset_cleanup() ->
> destroy_workqueue(fw_reset->wq). Unlike PCI remove_one() and shutdown(),
> mlx5_sf_dev_remove() and mlx5_sf_dev_shutdown() do not drain fw_reset
> work first. If a firmware reset work item such as
> mlx5_sync_reset_reload_work() is running or queued on fw_reset->wq, it
> attempts to acquire mdev->intf_state_mutex (via mlx5_enter_error_state())
> and devl_lock(), deadlocking with destroy_workqueue(fw_reset->wq).
> 
> Call mlx5_drain_fw_reset(mdev) before mlx5_drain_health_wq(mdev) in both
> mlx5_sf_dev_remove() and mlx5_sf_dev_shutdown(), matching remove_one()
> and shutdown().
> 
> Fixes: 1958fc2f0712 ("net/mlx5: SF, Add auxiliary device driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.
> 
> Thank you very much for your time and review.

Thanks for the patch, but the fix isn't needed. SFs aren't part of the 
firmware reset flow and don't get these events.

> 
> Best regards,
> Keqin Zhang
> 
>   drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
> index 4391ef0bab5d..59bb04f62739 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
> @@ -5,6 +5,7 @@
>   #include <linux/mlx5/device.h>
>   #include <linux/mlx5/eswitch.h>
>   #include "mlx5_core.h"
> +#include "fw_reset.h"
>   #include "dev.h"
>   #include "devlink.h"
>   
> @@ -96,6 +97,7 @@ static void mlx5_sf_dev_remove(struct auxiliary_device *adev)
>   
>   	devlink = priv_to_devlink(mdev);
>   	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
> +	mlx5_drain_fw_reset(mdev);
>   	mlx5_drain_health_wq(mdev);
>   	if (mlx5_dev_is_lightweight(mdev))
>   		mlx5_uninit_one_light(mdev);
> @@ -112,6 +114,7 @@ static void mlx5_sf_dev_shutdown(struct auxiliary_device *adev)
>   	struct mlx5_core_dev *mdev = sf_dev->mdev;
>   
>   	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
> +	mlx5_drain_fw_reset(mdev);
>   	mlx5_drain_health_wq(mdev);
>   	mlx5_unload_one(mdev, false);
>   }
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046

