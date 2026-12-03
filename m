Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308704;
	b=D67AO1eBXQEJNDwf+Oq+2hoQ8909ERJRhE/x3qJ7m3c3klZY5+ltNO7LzL4Qynn/Smoc
	 qjEp0llhmZvTwUsql/9/4GONZnhrebW8K37Anl8Om2dW9UIvTdXqT3OMamg4j2CUi71F0
	 Ldiyj3a1Smfbm/kHutH2TtBwfa2b5szdhI0wZ34+QhWs2L65q8/JW3GkglHg2/wzEJ6pB
	 Mjx1HdF8xvpPRc9PBgxlU49fE02Lfp+RnDoVuMyto+z5c7ESIpejjr3C9INS1x/znrxsV
	 wE48xG9dpx0YEDbnCyR0TtnCKRzGB2Ni9cSTaxKslSLMWbD42KVHafW0Y5qi8ngT1wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308704;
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
	bh=EEdrvaNgz9ox5Xo/biDrFnixaPQCqxw82lDpAvzZgws=;
	b=P6EKP+jo5yc2e64umJ75s0fb6EfA/V7p+oVfHGiILU/ZieNuT/6JpQFrEzmW04X0H3kE
	 JOOxzv76NEew8E8BWkJBVnYGrGSQLcelSVB+SQ60zFPMZ+PXViqzGWQAyzj+5aL/d4hBI
	 BxF3hLTrNH4UQLDEwTYy3DNKO7lJCROhrQ0DJ8JjHWEqsUav+lK7zHn1oXKzgZGB/x1se
	 dvuI8t6GMr2hR5clqkfLRYcRvSjdwZCfWJp9ylIva6+CopfuuRap29MUkCgvcmn93F0Zp
	 lUZiVPdPWujZDVktT0ZXc4+UVtSy0O97CQu855PuaE45kBudtcMU7C6FJzNs0hVH6OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rEmzcJ7X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.48
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011048.outbound.protection.outlook.com [52.101.52.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCFA606A332;
	Thu,  3 Dec 2026 14:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCFA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rEmzcJ7X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wsuG1O6ADzkDRC1nyuthNaA4qrz3W/FSgWUcKdDhur/pUW1Z/f8aGjKBTiNCnRPi0WZxc/PSdk6SBKIng2TRT9dNuALZKokrimHqHyvFb6o3KhsgSNDpVSsop0pLQP+I5bDYaW6Zge+2vOcQfMFW+26+hV5XGDuM4u8hW5OM/YmtBK8kab8A8hkOY3xoBZAJc6RSqstVpYE1uGB9gp5p32Uxse7EQ/2qGtdHgoyZi2cDoWYYqAhrgDomqWoCgiQGk2O9EMVNFaTi8DBDhIrFcTBynywM8VK5tO+Nrj6IEUOYE6cTimGqv4wtll2xYLVhSQ8pms2vJtRNxszbQou44Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EEdrvaNgz9ox5Xo/biDrFnixaPQCqxw82lDpAvzZgws=;
 b=KmpyHdNmDHzJWDjcKBhBVrl6hK4UAGVttWobUSaqqskLKLRgcrtFcs4v3jOdaaqGshNk9d9bQCMfFBIwiwFP/jIHSp1njUyq7qdJ3pB/Oz2wF1uDyl2XWzXE9RBPh+hAu+kIn+YSaV+QxbqbAqjGfvELkXK2nfkzoPowwOZ1Oka0WZ6AL++54WeWma9UVuDevkhmzi9hi/1Aqkr2voY6gUDCrfnhm5hJMwoujNDw2sAYdHy1gJUxpwbOS6I5gxpzu/Pzuqtx4WF2Pol7zEmgP0skqP+VxP5pnwuUagmyZf7pQpUxcMF4v5vkqG+TBvpKn36FYwbTsQlOURG2Z5bfSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=samba.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EEdrvaNgz9ox5Xo/biDrFnixaPQCqxw82lDpAvzZgws=;
 b=rEmzcJ7XrG6nx/DOrekoeRh1KjhTWdF01Dp1PsqdgaaHL7RlsAnpt0KtBQSrWqUQWxPjGrUdL27i1RUhJ+BbrbSXHvTrem6hXX1OByl3up5SIcW8WaeJlmmBweCyz/1DDPw5LpgYVbWTB3AFQ+ESgMqGtxbDOeFLwIzCbS7Yg2LmGDfL6PjHriRXJsY4JyQNQB8S2jLQuMxHfY2dJjLNZefuiluLj0ql4v+Jcu6cWi+FQGqAj/QrAYnWkX0ssEbqP5W09mBjow1BPWZmX//VkJNyGjkrYAj8sIuTz3glHl1WNF4vxjdvDYziZ/WnpJlW4ZKqOVDF2iWtGJw9BGue+A==
Received: from PH7P222CA0011.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::6)
 by CH2PR12MB9543.namprd12.prod.outlook.com (2603:10b6:610:27f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:38:11 +0000
Received: from MW2PEPF00014678.namprd04.prod.outlook.com
 (2603:10b6:510:33a:cafe::8a) by PH7P222CA0011.outlook.office365.com
 (2603:10b6:510:33a::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:38:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MW2PEPF00014678.mail.protection.outlook.com (10.167.249.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 14:38:09 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 06:37:38 -0800
Received: from [10.221.192.74] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 06:37:31 -0800
Message-ID: <313d066f-b375-4b21-ac30-bfd26bf602d8@nvidia.com>
Date: Thu, 3 Dec 2026 16:37:29 +0200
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
Subject: Re: [PATCH net-next 2/3] net/mlx5: support the enable_rdma devlink
 param in runtime cmode
To: Stefan Metzmacher <metze@samba.org>, <netdev@vger.kernel.org>
CC: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
	<linux-rdma@vger.kernel.org>, Jiri Pirko <jiri@resnulli.us>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jonathan Corbet
	<corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	<linux-doc@vger.kernel.org>
References: <cover.1796076486.git.metze@samba.org>
 <1541f82d368a2a364c6acf1fc1334c2a5307d8a3.1796076486.git.metze@samba.org>
Content-Language: en-US
From: Shay Drori <shayd@nvidia.com>
In-Reply-To: <1541f82d368a2a364c6acf1fc1334c2a5307d8a3.1796076486.git.metze@samba.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014678:EE_|CH2PR12MB9543:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b5324ac-4d48-4550-761c-08df514b0d82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|82310400026|36860700016|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	WXTeByJYP1iUPfBubLKQ+pgtVmTZ0sm6UWR2I8C+4gpyvDcSRWyKm/UofteDtDa4g3+GCToDo8nYTds1d0TPWkUmoiiC96W3oTlhtsgB3KkR7se2MNqjKuXCkyiNz2U1WtzahZo5pmuqSlkOQJaMty6hOt36r8+nBtljhdtEuH4oNv/5bc8pbY9hH8N+MRKyqAc58pMxphJYSkG2wJA996yJ0lb5pFcDUseUv47f4y8r8vQbKs1IoSa/oOreyEc/fjTzMa/l9V4lRTzNIEg8z0NuOt6pRPxaOnTTlTF7msSJYlHFEnJJPo6fFMYSePAr8WUyfy97kYaWyN6TuNyAmkoP5zzuB4ir8bMUfFv1G/uOONGh9LQ25W8AKeUrTcIDm/L2oZT8/hyICFt03E5zLMLRtdiJNIP9vxj8vKj03a5m+qMjvAnRtV9ZALb9YNsANWcF959DYAomVltFGXS7E3Xr8Tmdtqk43HWbC9QYvXOP3LeG9OUsMapwNvEV8Nmu/Zeiq4z5yrDTxIxozobegw6SwrIaIUEnGHaoZABCh6D1dkAoUm9bIPLC+R7eAB0diTISs6HneLvFvAhd97C6Ye9gHoyEUHxajDRffYfblLoA04NFTneXxAwjOoMiIj1Sv9djL12SxU/wGegKR0AFhdn9bdGKJHm5OZPPjaJcn8hZjVAy9DraZsyisu3/rtkySmxxZP4zHk8vbXNGe9B1iA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(82310400026)(36860700016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	e058p9kx0VAmCRgzu6NlTk9rGVLJclkyHexlG9pgfsZGHu5NNDuCZMcEXf7kzXFj7yvKQ0XvK8LFHJCSeVuCyuNfAZPvKEbSAhVJQHOqrmJNSxMRR2NwN4FLNPCOwOCC1nCda/tR0CZH85sH63mXXtn5I2r+0FsenAW/NyXlg0LydTUdBAw2XyS560MAr0QAweBqq07OejKr9xgqVpQomnmw1LdkCbVZY5BmLaaNvGsAKasLa0IkR7farXza4iXrKCoYcxKjkTZScz5VJB9x6xK3cedEgMeNEiTnqYpc4dank0SDjwxFCTL8QyhKUYDzqA4pxd673QbhFjpOrjbQE7XAkVI5PFj90b3W+zB4SOUmjyEAtDBHBcqZkShfvnNAa0MeEFuFflRg7O7krg0zUQUtyvj5sjAWm/oHDwx+FuJtJY6oFSgf9zt6PwaHetNn
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:38:09.9988
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b5324ac-4d48-4550-761c-08df514b0d82
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014678.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB9543


On 01/12/2026 0:09, Stefan Metzmacher wrote:
> External email: Use caution opening links or attachments
> 
> 
> The enable_rdma devlink param controls whether the RDMA auxiliary
> device (mlx5_ib) is instantiated for a function, but only in
> driverinit cmode. Changing it requires a devlink reload, which also
> unregisters the netdev, so its addresses, routes and other
> configuration are lost.
> 
> Add the runtime cmode, which unplugs or plugs only the RDMA auxiliary
> device of the function and leaves the netdev alone:
> 
>    devlink dev param set pci/0000:03:00.0 name enable_rdma \
>            value false cmode runtime
> 
> This has the same effect as unloading mlx5_ib, but only for this
> function, i.e. port. For an Ethernet port the RoCE state of the NIC
> vport is disabled again, so RoCEv2 packets reach the netdev and e.g.
> rxe can be used on it. It also works for a port in InfiniBand mode.


This isn't the case here. The RDMA function is an auxiliary device,
and its driver can already be unbound per function via sysfs, leaving
the netdev alone:

   echo mlx5_core.rdma.0 > /sys/bus/auxiliary/drivers/mlx5_ib.rdma/unbind

is there some special reason to add a devlink runtime knob that
duplicates auxiliary driver core bind/unbind?

Thanks
Shay

> 
> Enabling it at runtime requires it to be enabled in driverinit cmode,
> and a reload resets it to the driverinit value. The state is kept in
> the new dev->priv.rdma_runtime_disabled, which mlx5_devlink_reload_up()
> resets. The runtime cmode is refused in switchdev or multiport mode,
> where the RDMA device isn't the plain one of this function, and while
> LAG is active. A RoCE LAG activated later isn't affected by it.
> 
> Cc: Saeed Mahameed <saeedm@nvidia.com>
> Cc: Leon Romanovsky <leon@kernel.org>
> Cc: Tariq Toukan <tariqt@nvidia.com>
> Cc: Mark Bloch <mbloch@nvidia.com>
> Cc: netdev@vger.kernel.org
> Cc: linux-rdma@vger.kernel.org
> Cc: Jiri Pirko <jiri@resnulli.us>
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: Eric Dumazet <edumazet@kernel.org>
> Cc: Jakub Kicinski <kuba@kernel.org>
> Cc: Paolo Abeni <pabeni@redhat.com>
> Cc: Simon Horman <horms@kernel.org>
> Cc: Willem de Bruijn <willemb@google.com>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Randy Dunlap <rdunlap@infradead.org>
> Cc: Andrew Lunn <andrew+netdev@lunn.ch>
> Cc: linux-doc@vger.kernel.org
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> ---
>   Documentation/networking/devlink/mlx5.rst     | 11 +++
>   drivers/net/ethernet/mellanox/mlx5/core/dev.c | 10 ++-
>   .../net/ethernet/mellanox/mlx5/core/devlink.c | 70 ++++++++++++++++++-
>   .../ethernet/mellanox/mlx5/core/mlx5_core.h   |  1 +
>   include/linux/mlx5/driver.h                   |  2 +
>   5 files changed, 91 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/networking/devlink/mlx5.rst b/Documentation/networking/devlink/mlx5.rst
> index 9421c89951a0..382383d05b64 100644
> --- a/Documentation/networking/devlink/mlx5.rst
> +++ b/Documentation/networking/devlink/mlx5.rst
> @@ -23,6 +23,17 @@ Parameters
>          device support for RoCE capability. Otherwise, the control occurs in the
>          driver stack. When RoCE is disabled at the driver level, only raw
>          ethernet QPs are supported.
> +   * - ``enable_rdma``
> +     - driverinit, runtime
> +     - Boolean
> +     - Controls whether the RDMA auxiliary device (mlx5_ib) is instantiated
> +       for the function. In runtime mode it is unplugged or plugged again
> +       without reloading the function, so the netdev and its configuration
> +       stay. Enabling it in runtime mode requires it to be enabled in
> +       driverinit mode, and a reload resets the runtime mode to the
> +       driverinit value. Not supported in switchdev or multiport mode or
> +       while LAG is active. A RoCE LAG activated later is not affected by
> +       the runtime value of its functions.
>      * - ``io_eq_size``
>        - driverinit
>        - The range is between 64 and 4096.
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/dev.c b/drivers/net/ethernet/mellanox/mlx5/core/dev.c
> index df2e3ad01819..a9aa12dabb70 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/dev.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/dev.c
> @@ -193,7 +193,7 @@ bool mlx5_rdma_supported(struct mlx5_core_dev *dev)
>          return true;
>   }
> 
> -static bool is_ib_enabled(struct mlx5_core_dev *dev)
> +bool mlx5_rdma_driverinit_enabled(struct mlx5_core_dev *dev)
>   {
>          union devlink_param_value val;
>          int err;
> @@ -204,6 +204,14 @@ static bool is_ib_enabled(struct mlx5_core_dev *dev)
>          return err ? false : val.vbool;
>   }
> 
> +static bool is_ib_enabled(struct mlx5_core_dev *dev)
> +{
> +       if (dev->priv.rdma_runtime_disabled)
> +               return false;
> +
> +       return mlx5_rdma_driverinit_enabled(dev);
> +}
> +
>   static bool is_dpll_supported(struct mlx5_core_dev *dev)
>   {
>          if (!IS_ENABLED(CONFIG_MLX5_DPLL))
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c b/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
> index 30a97e48dda7..94bab50cf22c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
> @@ -250,6 +250,8 @@ static int mlx5_devlink_reload_up(struct devlink *devlink, enum devlink_reload_a
>          *actions_performed = BIT(action);
>          switch (action) {
>          case DEVLINK_RELOAD_ACTION_DRIVER_REINIT:
> +               /* a reload resets enable_rdma to its driverinit value */
> +               dev->priv.rdma_runtime_disabled = false;
>                  if (mlx5_dev_is_lightweight(dev)) {
>                          mlx5_fw_reporters_create(dev);
>                          return mlx5_init_one_devl_locked(dev);
> @@ -261,6 +263,7 @@ static int mlx5_devlink_reload_up(struct devlink *devlink, enum devlink_reload_a
>                          break;
>                  /* On fw_activate action, also driver is reloaded and reinit performed */
>                  *actions_performed |= BIT(DEVLINK_RELOAD_ACTION_DRIVER_REINIT);
> +               dev->priv.rdma_runtime_disabled = false;
>                  ret = mlx5_load_one_devl_locked(dev, true);
>                  if (ret)
>                          return ret;
> @@ -793,9 +796,72 @@ static int mlx5_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
>          return 0;
>   }
> 
> +static int mlx5_devlink_enable_rdma_get(struct devlink *devlink, u32 id,
> +                                       struct devlink_param_gset_ctx *ctx,
> +                                       struct netlink_ext_ack *extack)
> +{
> +       struct mlx5_core_dev *dev = devlink_priv(devlink);
> +
> +       ctx->val.vbool = mlx5_rdma_driverinit_enabled(dev) &&
> +                        !dev->priv.rdma_runtime_disabled;
> +
> +       return 0;
> +}
> +
> +/*
> + * In runtime cmode the RDMA auxiliary device of this function is
> + * unplugged or plugged again, without reloading the function, so the
> + * netdev and its configuration stay. Unplugging it has the same effect
> + * as unloading mlx5_ib for this function only, e.g. the RoCE state of
> + * the NIC vport is disabled, so RoCEv2 packets reach the netdev.
> + *
> + * A reload resets it to the value of the driverinit cmode, see
> + * mlx5_devlink_reload_up().
> + */
> +static int mlx5_devlink_enable_rdma_set(struct devlink *devlink, u32 id,
> +                                       struct devlink_param_gset_ctx *ctx,
> +                                       struct netlink_ext_ack *extack)
> +{
> +       struct mlx5_core_dev *dev = devlink_priv(devlink);
> +       bool disable = !ctx->val.vbool;
> +       int err;
> +
> +       if (!disable && !mlx5_rdma_driverinit_enabled(dev)) {
> +               NL_SET_ERR_MSG_MOD(extack,
> +                                  "RDMA is disabled in driverinit cmode, enable it there and reload");
> +               return -EOPNOTSUPP;
> +       }
> +
> +       if (dev->priv.rdma_runtime_disabled == disable)
> +               return 0;
> +       if (!mlx5_rdma_supported(dev)) {
> +               NL_SET_ERR_MSG_MOD(extack,
> +                                  "RDMA can't be changed at runtime in switchdev or multiport mode");
> +               return -EOPNOTSUPP;
> +       }
> +       if (mlx5_lag_is_active(dev)) {
> +               NL_SET_ERR_MSG_MOD(extack, "RDMA can't be changed at runtime while LAG is active");
> +               return -EBUSY;
> +       }
> +
> +       mlx5_devcom_comp_lock(dev->priv.hca_devcom_comp);
> +       dev->priv.rdma_runtime_disabled = disable;
> +       err = mlx5_rescan_drivers_locked(dev);
> +       if (err && !disable) {
> +               dev->priv.rdma_runtime_disabled = true;
> +               mlx5_rescan_drivers_locked(dev);
> +       }
> +       mlx5_devcom_comp_unlock(dev->priv.hca_devcom_comp);
> +
> +       return err;
> +}
> +
>   static const struct devlink_param mlx5_devlink_rdma_params[] = {
> -       DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT),
> -                             NULL, NULL, mlx5_devlink_enable_rdma_validate),
> +       DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT) |
> +                             BIT(DEVLINK_PARAM_CMODE_RUNTIME),
> +                             mlx5_devlink_enable_rdma_get,
> +                             mlx5_devlink_enable_rdma_set,
> +                             mlx5_devlink_enable_rdma_validate),
>   };
> 
>   static int mlx5_devlink_rdma_params_register(struct devlink *devlink)
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
> index d84d0424d04e..08bb86d649a9 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
> @@ -473,6 +473,7 @@ static inline u32 mlx5_sriov_get_vf_total_msix(struct pci_dev *pdev)
> 
>   bool mlx5_eth_supported(struct mlx5_core_dev *dev);
>   bool mlx5_rdma_supported(struct mlx5_core_dev *dev);
> +bool mlx5_rdma_driverinit_enabled(struct mlx5_core_dev *dev);
>   bool mlx5_vnet_supported(struct mlx5_core_dev *dev);
>   bool mlx5_same_hw_devs(struct mlx5_core_dev *dev, struct mlx5_core_dev *peer_dev);
>   int mlx5_cmd_allow_other_vhca_access(struct mlx5_core_dev *dev,
> diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
> index b6efc01a8e36..b62d519eba8c 100644
> --- a/include/linux/mlx5/driver.h
> +++ b/include/linux/mlx5/driver.h
> @@ -615,6 +615,8 @@ struct mlx5_priv {
>          struct mlx5_core_sriov  sriov;
>          struct mlx5_lag         *lag;
>          u32                     flags;
> +       /* RDMA disabled via devlink enable_rdma in runtime cmode */
> +       bool                    rdma_runtime_disabled;
>          struct mlx5_devcom_dev  *devc;
>          struct mlx5_devcom_comp_dev *hca_devcom_comp;
>          struct mlx5_fw_reset    *fw_reset;
> --
> 2.43.0
> 
> 

