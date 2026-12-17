Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495935;
	b=VR8Y74nKj1a2Ne8LTobzp0tmKfsGCQIynFer9wcP17M0Mdf717wVdTnu4m+I9+Mheo9D
	 eNZ/B2/9BqUqxPIoZuZgJYzqr8X+yJ+XdvXBPJ7xDgJQu+JvYIjM4qeNmiAj0qGhf0yyg
	 3blBFJY15BWrwLFpbHEPMLP31Xs2hzk3aHnmvaY24e6raekCWQWDFpXS6K8mfuIWtbivd
	 jnrLzYKn25ZDvszxGZW7X3hf3XhLOLBONl4BkTewA3Zm/ef++AwLudmPkZIZsKm35GUc8
	 iZv8CzVFdnMKLz15zXFg/REKGmCtFkn0fFMod4lfTejs/Xhbwfm5QWlOf9dTGka6hZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495935;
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
	bh=8wbyqd21l/LT14Pc7w4+HoldTUZUUi6d2X8jqqO2dQI=;
	b=EicdgSIEmyeaeV6SV/BgB9kbylF8R5f+50UZ/BH41MbPuLo4nm649wlY9WVaoD3sbuUU
	 J2dCS7rRm+BDsWD6i7hAJqCXHD1RLjDut5c+IIIq5CRazzTJGLHUsV6DNQCloKqCHuuT8
	 zacqTvbPP7HRj5klEKWvPKVbBtBDXBsnvaFmXhb6efkKXRumCAsLtOKCi3KRzgHilGnvr
	 qPevlf24+UIpUFtFLyAxIJFGGWHyPLPa7ynXYxVQwU2jBnp/nJb/ZzKCVEtTwLEjxrc6c
	 v6f4cxreM/xS0bS2vX+b9Htq6UQi1v59fMbLyCAUoUHCavzQJaT0gxFzl3vGsnFXBMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iX357GJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012041.outbound.protection.outlook.com [40.107.209.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024F8606A31D;
	Thu, 17 Dec 2026 08:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iX357GJz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RzZkHdrpMaZrYaHtlW+E8GppqLOT84uN6R6kbv/kQ84OigFfYrMbgtV64YhfpsJU6OriByEwUCfFBWqwITVjYdU+98drKYuzsb3IeUgB3a/EFv6wpD+DK/mGBuex3dCIGBZajn3LQO6c+tUodnNBfvlLx11Hs2zFMrrbMhNch13hF6jEOhbtkPDY6ISy5dMtBYW6EztESIdl5pnfope4e3WO3K5V2dzRBRAvOkPvTjicUhULIyZ9VKDhSMehXQd/BGjNHnIDKtXP0eQSCkFMpzBSohxahtbvL7NKA9q2/EUaVEus60Ae2i9gKG7zq8qbcnA+y6rVvDBsb/f8c7E7oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8wbyqd21l/LT14Pc7w4+HoldTUZUUi6d2X8jqqO2dQI=;
 b=dhX+Q+MK80cEEft+rkQ1cXi7+LOtUd5YgxLC37wBpXh3eB2hot+HcqSgvcyY3f3oaAPtOBR+/bEgN/fNm1FlT6S5YGENVFRO8fKmLts1pCZm/AeTuHhHHsSX3gofTx9AvV5GvTx+fbgmxNhoy1L1DSTT3XPJTLj4tQ8LcCdrmkvEbgnLYMJgOzj+dJ5Ait9wvqw/Z54tP2RQXPpAMtbYXC7X4OYqCPw5eYQYaoVLOXOuO96YQDbsi1U8nnbEWH5wazVP3LsnzgTbdXIyaD5S86xpfplA1JjcDXa/4/T015HFgLnyfr7Btc63+IQZqpMh6657vrFB8GsuR8iFVSoFYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8wbyqd21l/LT14Pc7w4+HoldTUZUUi6d2X8jqqO2dQI=;
 b=iX357GJzWrPKOX8s8eu/W3qtMTiAwE4bAdZzXr7TBQwAAXt2J91NehaKkjqo0y/V3/qBP7cnfRvh0IzwLsQHJgGrBDNH/NMUEIMRldu8/UnYY3mOcEU64hCPLKSel7HDTcBVpsYnMca7QQScvMamx1FC3JvDSiUvNHzWeri6iIPJifMn5aKy4PZCJrRaKJ3DhdhsAhX8DBbRIS5Of9EWeOhoCwYE//d0EEzA/hnmJxOrsfNMFBTprxBDtNFP1LDdqGCLlMvfZo198CqsoX/j4DVbjLeg1oAko08D6flAYuUJKdBMSYdKzGKXzZxKH9j/TqbcQZWtyM7n7J6+B+6InQ==
Received: from CH5P222CA0017.NAMP222.PROD.OUTLOOK.COM (2603:10b6:610:1ee::21)
 by SN7PR12MB7321.namprd12.prod.outlook.com (2603:10b6:806:298::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 08:25:27 +0000
Received: from LV8PEPF00000060.namprd02.prod.outlook.com
 (2603:10b6:610:1ee:cafe::1a) by CH5P222CA0017.outlook.office365.com
 (2603:10b6:610:1ee::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 08:25:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 LV8PEPF00000060.mail.protection.outlook.com (10.167.245.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 08:25:26 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 00:25:05 -0800
Received: from [10.221.134.146] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 00:24:59 -0800
Message-ID: <9c251e7d-116b-4a13-bed5-10f68683ef86@nvidia.com>
Date: Thu, 17 Dec 2026 10:24:54 +0200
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
Subject: Re: [PATCH net-next 2/4] net/mlx5: SD, set up the group from
 mlx5_load()/mlx5_unload()
To: <netdev-bot+sashiko@kernel.org>, <tariqt@nvidia.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <netdev@vger.kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <agoldberger@nvidia.com>, <gal@nvidia.com>,
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>,
	<saeedm@nvidia.com>
References: <20261214185738.523873-3-tariqt@nvidia.com>
 <179744746892.3136.16289035603757198573@kernel.org>
Content-Language: en-US
From: Shay Drori <shayd@nvidia.com>
In-Reply-To: <179744746892.3136.16289035603757198573@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000060:EE_|SN7PR12MB7321:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d1f7be0-3229-4d12-9505-08df5c174d86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|18002099003|22082099003|10067099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|6133799003|56012099006|5023799004|11063799006|4143699003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	1PrOLUXwp1KCWZHCBYa8UF5pmyRBPLAco30zb87MIZpgosq35HvdEZRn383Ly0U0g45g8ir5L/Wh52sXUJxNxo/z5Z9dk4I+Na2m9DAfOXLI3Wzfd20xd7dElPrzCLia3KWQyuudQQNYrd1euFCXM/vdHBbTem9ynO8Umg5ay4sFoXR4Qj9rn2t25ksE00gORbvqbGIXRkM6NyAcGfOAYmLbxe8xI6FFDYF5HlhJnOH1h5X+X+RAzVLYmQ8LWUe+TGCDVpDGJwXk+0aK77qE6gCE8YIoM8HZ3QYXxzoftC1GDJCLBP4IaBvxNwJRHV7eumTRD4pZyVMWeAmz3PRK8fIgVbBcrsNrbeEBYCcRWH+b+VbX3XwVsGJoxcyjvzGaQEHPNPw9T7JPs0lGWyktFL6JS5gpR+x1BLgvrht0s1J1UGi/SJk2ucPVdofLPHbBmtzO77J05KrjJHdV/pkysbMaBmvZCUdsqciBbYzEF3C/8zDMdIrwzyE3wfC3DCOsLkLWkl3LZXzBMq7gAoZQbtPPc1McJ5/u3xvuGnDiBrlW0zG6/8iUI8SajcUGCc1ImsklmtcGatEwAmAD9bXRFATV03Mgly4G5vDb6z4pnh6pLb1LO7qFPNX+ae24b101aBJaZhHFYEtCsvuSVMG3gDvrai5B6y9lNHc1O0FgFyuMmhhudErUloEImxkkI//kTTN9kuzXBp+7XOBicd0e/A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7jgukBlHzKgQQ6Np8YHzikCqXWS9dWvmT4+Uq0hyFVlT4XAifY1pPDKTVeYPy/zJ4iJSMtAgjEFtSARR20QviXpkYV4VxCX3XvLFEHQeYJzw1BRTL/3B4LCyFqADj3GO5M9U+JuV/xGTGSb9kD9z7xHo+e44XYFJ857vn2Yd0Mq7iN3GBgWeO91QZbtc2V1s1giTXlU6vO82+ulwTg8uesmPFZNvHo7Ba4Ho0WvSKP90lxfv7e12RmeIgi/KVGH4pp7qeZNEfRPRJLy6s5WkK++ZgjkXdPTjqEr91ILHwRW05y+ksfg0XlRf2Vhv9vdOmp3wSGjh9ms+6pk37eGICndvWj/xIJtZPuPGS3IkksoPTwYKQeqnLxooa6MGw7ClFr20Rlfy5BCAM/Ajk8P8+KJ4431vjGf5pyWyldVXpOAl5UPNet8MUuvT+cdp3HyP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:25:26.2691
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d1f7be0-3229-4d12-9505-08df5c174d86
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	LV8PEPF00000060.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7321



On 16/12/2026 20:57, netdev-bot+sashiko@kernel.org wrote:
> External email: Use caution opening links or attachments
> 
> 
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (1) · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] Moving mlx5_sd_init()/mlx5_sd_cleanup() into
>    mlx5_load()/mlx5_unload() drops the serialization that the LAG MPESW…
> - [Medium] In mlx5_load()
>    (drivers/net/ethernet/mellanox/mlx5/core/main.c:1335-1339), any…
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch
>    keeps the same assumption in mlx5e_remove(): a NULL actual_adev is…
> 
> --
> 
> net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()
> 
> This patch moves SD group setup and teardown out of the mlx5e
> probe/resume/suspend/remove callbacks and into mlx5_load()/mlx5_unload().
> The group now follows the core device lifetime, and mlx5e only tracks its
> own eth binding. An SD init error now fails mlx5_load() instead of only the
> eth auxiliary device probe.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> index 213f15d285327..9cb108abffeba 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> 
> [ ... ]
> 
>> @@ -7151,7 +7143,6 @@ static void mlx5e_remove(struct auxiliary_device *adev)
>>                _mlx5e_remove(actual_adev);
>>
>>        mlx5_sd_eth_unbind(mdev);
>> -     mlx5_sd_cleanup(mdev);
>>        if (actual_adev)
>>                mlx5_sd_put_adev(actual_adev, adev);
>>   }
> 
> [Severity: High]
> This isn't a bug introduced by this patch, but mlx5e_remove() still treats
> a NULL return from mlx5_sd_get_adev() as "nothing to tear down". Can this
> leak the primary's registered netdev?
> 
> Take a combined group with primary P and secondary S. S goes through PCI PM
> suspend, which is the only caller that passes suspend=true:
> 
> mlx5_suspend(S)
>    mlx5_unload_one(S, true)
>      mlx5_detach_device(S)
>        mlx5e_suspend(S adev)
>          mlx5_sd_get_adev() redirects to P's adev
>          _mlx5e_suspend(P adev, false)
>            mlx5e_detach_netdev(priv)   <- P's netdev stays registered
>      mlx5_unload(S)
>        mlx5_sd_cleanup(S)              <- SD devcom marked not ready
> 
> Suppose S's resume in mlx5_load_one() then fails. With this patch, that
> failure can also come from mlx5_sd_init(). The group stays not ready, and a
> later removal of P goes:
> 
> mlx5_uninit_one(P)
>    mlx5_unregister_device(P)
>      mlx5e_remove(P adev)
>        mlx5_sd_get_adev(P)
>          mlx5_sd_eth_ready(P)
>            mlx5_sd_get_primary(P) returns NULL
>          returns NULL
> 
> In that case _mlx5e_remove() is skipped. For P, unregister_netdev(),
> profile->cleanup(), mlx5e_destroy_netdev(), mlx5e_devlink_port_unregister()
> and mlx5e_destroy_devlink() never run.
> 
> Would P's netdev then stay registered after P's mlx5_core_dev is freed?
> After rmmod, its netdev_ops would also point into unloaded module text.
> 
> Before this patch, mlx5e_suspend() called mlx5_sd_cleanup() itself, and
> mlx5e_remove() had the same NULL handling.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
>> index 6e9c4fb2f85d9..cc334dba4d6dc 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
> 
> [ ... ]
> 
>> @@ -1331,6 +1332,12 @@ static int mlx5_load(struct mlx5_core_dev *dev)
>>                goto err_sriov;
>>        }
>>
>> +     err = mlx5_sd_init(dev);
>> +     if (err) {
>> +             mlx5_core_err(dev, "SD init failed %d\n", err);
>> +             goto err_sd;
>> +     }
>> +
> 
> [Severity: Medium]
> The commit message says:
> 
>      SD init fails only on a FW command or a memory allocation error, which
>      the other mlx5_load() steps treat as fatal as well.
> 
> Is that accurate? Some of the failure sources here don't fit that
> description.
> 
> mlx5_init_once() treats a devcom registration failure as non-fatal:
> 
>      dev->priv.devc = mlx5_devcom_register_device(dev);
>      if (!dev->priv.devc)
>          mlx5_core_warn(dev, "failed to register devcom device\n");
> 
> With devc left NULL, sd_register() returns:
> 
>      if (!devcom)
>          return -EINVAL;
> 
> On an SD-capable PF, wouldn't a single tolerated allocation failure at init
> then make every later mlx5_load() fail?
> 
> mlx5_sd_init() also sends FW commands to peer functions:
> 
> - When the loading PF is the last to register, it calls
>    sd_cmd_set_primary(primary, ...) and sd_cmd_set_secondary(pos, ...) on
>    other PFs.
> - During sd_register(), the devcom handlers sd_handle_fw_silent_check() and
>    sd_handle_primary_set() call mlx5_fs_cmd_query_l2table_silent() on peers.
> - sd_cmd_set_primary() returns -EOPNOTSUPP if the primary has no egress
>    namespace.
> 
> Suppose a peer is in internal error state and has not been unloaded yet.
> Could mlx5_internal_err_ret_value() return -ENOLINK for the peer's command
> and fail mlx5_load() on a healthy PF? A FW fatal error is usually seen by
> all PFs of the NIC, and each one recovers independently.
> 
> This error path runs at probe and also in devlink reload, FW reset and
> health recovery through mlx5_load_one_devl_locked(). There, a load failure
> leaves the device in internal error state and takes down RDMA, the SFs and
> the other auxiliary devices. Before this patch, in the suspend=false paths,
> only the eth aux bind failed, because add_adev() doesn't propagate probe
> errors.
> 
> Several other mlx5_load() steps are not fatal on FW or allocation errors:
> mlx5_fw_tracer_init(), mlx5_rsc_dump_init(), mlx5_sf_dev_table_create()
> and mlx5_lag_add_mdev(). The comment above sd_lag_init() also describes SD
> LAG integration as optional.
> 
> Should an SD init failure be non-fatal for mlx5_load()? If not, could the
> commit message describe these cases?

In next version, SD init failure won't fail mlx5_load().
it's only logged and the PF loads without SD

> 
> [ ... ]
> 
>> @@ -1379,6 +1388,7 @@ static void mlx5_unload(struct mlx5_core_dev *dev)
>>        mlx5_devlink_traps_unregister(priv_to_devlink(dev));
>>        mlx5_vhca_event_stop(dev);
>>        mlx5_sf_dev_table_destroy(dev);
>> +     mlx5_sd_cleanup(dev);
>>        mlx5_sriov_detach(dev);
>>        mlx5_lag_remove_mdev(dev);
>>        mlx5_ec_cleanup(dev);
> 
> [Severity: High]
> Does moving mlx5_sd_init()/mlx5_sd_cleanup() here drop the serialization
> the LAG MPESW code relied on?
> 
> Before this patch, the core-driven calls came from mlx5e
> probe/resume/suspend/remove. Those run inside mlx5_register_device(),
> mlx5_attach_device(), mlx5_detach_device() and mlx5_unregister_device(),
> and all four hold dev->priv.hca_devcom_comp. mlx5_mpesw_work() takes that
> same component:
> 
>      mlx5_devcom_comp_lock(devcom);
>      mlx5_mpesw_sd_devcoms_lock(ldev);
>      mutex_lock(&ldev->lock);
> 
> mlx5_mpesw_sd_devcoms_lock() and mlx5_mpesw_sd_devcoms_unlock() walk the
> ldev port fns without ldev->lock. Each loop calls mlx5_sd_get_devcom()
> again:
> 
>      mlx5_ldev_for_each(i, 0, ldev) {
>          sd_devcom = mlx5_sd_get_devcom(mlx5_lag_fn(ldev, i)->dev);
>          if (sd_devcom)
>              mlx5_devcom_comp_lock(sd_devcom);
>      }
> 
> With this patch, mlx5_load() calls mlx5_lag_add_mdev() before
> mlx5_sd_init(), and mlx5_unload() calls mlx5_sd_cleanup() before
> mlx5_lag_remove_mdev(). Neither path holds hca_devcom_comp.
> 
> During setup, the lock loop can see PF_A's sd as NULL, and PF_A's
> mlx5_sd_init() can then set sd->devcom. Would the unlock loop then release
> a devcom rwsem the worker never took? It could even be one PF_A holds
> inside sd_register().
> 
> During teardown, the worker can read PF_A's sd->devcom just before PF_A's
> mlx5_sd_cleanup() frees it in sd_unregister()/sd_cleanup(). Could the
> worker's lock call then touch freed memory? And if the unlock loop sees sd
> as NULL, would the SD group rwsem stay held and hang the other members?
> 
> This looks reachable from the devlink esw_multiport param or an eswitch
> mode change on PF_B. Either one runs mlx5_devlink_esw_multiport_set() ->
> mlx5_lag_mpesw_enable()/disable() -> mpesw work. That can race with a
> devlink reload, PCI probe/remove or health recovery of PF_A, which hold a
> different devlink lock.

This race isn't new. mlx5e probe and remove also run from a sysfs bind
and unbind of the eth auxiliary device, which doesn't hold the HCA
devcom component, so mlx5_sd_init() and mlx5_sd_cleanup() could already
race with the MPESW work. A follow-up series will fix it: the MPESW lock
loops will check the fn's SD group membership, which will change only
under the HCA devcom component, instead of mlx5_sd_get_devcom().

> 
> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214185738.523873-1-tariqt%40nvidia.com

pw-bot: cr

