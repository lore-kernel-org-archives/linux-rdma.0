Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302186;
	b=1OZGlhG1UoZT8x8BV20fePigwsUGGXZl5S+xdo17yz6YudQ56bPJlUFdw80hOFzByDWN
	 mPzdRCog3ZIIg+aL6Gxv02QMXhvulvP6OuetcNV9/L06qqVAT1dm5jOFXobOMNKK6jV9I
	 izYPw+KCtke7wJHfp6vPBUJdFw3i/wx7xPq7pKocb7fbYQsnOyraSkr/XWElZN9abeOog
	 LblK9Cz8oSI/x69UauYMNoJiATptNlI3SMLb2TGODv3tQFW0eAn3fmFtXiqN7fEtcDFov
	 6vxcmiOHq5lbWly3veQ3pMWulGt5hj1YSY1XoKZ20s5G4mtG9/RHWT2jzHGP37i08rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302186;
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
	bh=Q+VFFFvM09ZMj6rFIZ71AJ5HJQ0npjPBOQemLD29DTU=;
	b=kQs5do+NK1XSP0hXhIEmBQXsWc7dtIt2ZT4KKUxr48S46PzScWxaE2DTvdGu7lcXDP1f
	 JHWLB+74a0aiFVll5Nexs8RaG+2VRVqRAGRpWcrFLLcBSOnO3t87vR1OC3LJv0uODIATH
	 4mCuG7rDT+pypsM8egCEuaxBdrcy0Tc4FPJX8e1vWjOGhrP8PYoRb46cVrWfdM1BxbHo+
	 q9wen0PRUnseq69e4bE4480eI9smD0Whxj8ulWhTbfMbOdeREaPKYyoT7gL8Y/BXr+GsD
	 DA/Y1EO5aQbMDcJ5q/IJur6qD66n2zEBcal44FkKP2WCEu4Ns7/UrDCALoBTDn0a/2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XbXVFC2s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.0
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012000.outbound.protection.outlook.com [52.101.53.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC147606A32C
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 12:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC147606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XbXVFC2s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aEpkH0UaFPk94adk7koaRrMfUqm4V/bvGvqEKnV2LZ3DBP6Sq7Kfv28v9FI0xrfEQj7YezaIZZ+2jLMpNkKVoHxWj5ibw5mvgGq0cYnr7SDY/7FpmSz66OCYKloOkNdFiRXg4Dyh7kuW2X2ZXKVN+shycWaw0zxm9IQp88P6qLYaUazlGRA8NJBlRh83Oa9a+AvFWCtDAZce3GIOtgarEr5wrD1hC8rGgUd9T204MRZofSK2hyZYnQG0Oyq6CXf2npR3H7y4VHO1+dxGJKaFeFbFJ9JsIW1fMPjuEISvmoiuz4Vgik08WR4Lx0WuNiJmlo4BVMmqO8tfYmqlzDW6MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q+VFFFvM09ZMj6rFIZ71AJ5HJQ0npjPBOQemLD29DTU=;
 b=pTBMvA5XIydSDeIv0EQKecXHhk5Ad+pvZxNktrenpRT+mDdsp7lVtTl8FYKMRC0ZXVJiAzjM9mDuVBWISDDdKMoWnDmxw+TE5pPw4JHrD74ocR34a/9XV0xu65bQEAsn8yYkfIqXZF8kJyqll2EkKhEy3fbvUIdUUANjMgklF0y/TYrMc7q7T80ljIZaYgSmWtdYwkZDWm8KgpfpKugFh12RInQ7fK7Y2QO7eyc1+Vrjgen19+zcJeWTk0trf4JMdxpetMiIOHqmuUmibBTLChHLYIvKrO04/qSHf3K9CHWARrQXxDFQX0MTogpwapPK7tUxw/qPf8KLHL9ctxHxiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q+VFFFvM09ZMj6rFIZ71AJ5HJQ0npjPBOQemLD29DTU=;
 b=XbXVFC2swipzbPawBylCX/nsA0aXIHoMIJbHSBdNpSVqgUXngnG2yfklM4I0hyNnG29HrSWlgGY9BM+9DiKww5NHMgwlzcUYJ7RlAVHBIhA2vo39/60IaAyzZfiDQ0oQLEPSOMFoGB+vfXBTQxN8ifLbAg706l8R5c+fjMfWuusEA2yEYX6ewgvr5rrzkmZ5dDdzmTPnnmgb16rWkLOepGtoWKrB+RRemQSCEyWLX9QE0zW2hxkzlmTOgFWtmAsCS9MkUu7V+QXX6EV4M1q7iW3lkRCJbzk3B/EZmVrBTCK1fNwbLs96U1i5pIluX99sMEFQFk8ywXo5lLKXqGgBDQ==
Received: from PH7P222CA0005.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:33a::25)
 by CY3PR12MB9555.namprd12.prod.outlook.com (2603:10b6:930:10a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 12:49:37 +0000
Received: from MW3PEPF00001656.namprd21.prod.outlook.com
 (2603:10b6:510:33a:cafe::21) by PH7P222CA0005.outlook.office365.com
 (2603:10b6:510:33a::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 12:49:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MW3PEPF00001656.mail.protection.outlook.com (10.167.249.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 3 Dec 2026 12:49:34 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 04:49:11 -0800
Received: from [10.125.202.138] (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 04:49:08 -0800
Message-ID: <f391c822-49e0-4e6e-8d04-734ee4d94b33@nvidia.com>
Date: Thu, 3 Dec 2026 14:49:05 +0200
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
Subject: Re: [rdma:wip/leon-for-next 115/135] include/linux/stddef.h:16:33:
 error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named
 'order_write_after_write_umr'
To: kernel test robot <lkp@intel.com>, Dragos Tatulea <dtatulea@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>
CC: <oe-kbuild-all@lists.linux.dev>, Doug Ledford <dledford@redhat.com>,
	"Jason Gunthorpe" <jgg+lists@ziepe.ca>, <linux-rdma@vger.kernel.org>, Tariq
 Toukan <tariqt@nvidia.com>
References: <20261202180517.K0eg7jvn-lkp@intel.com>
Content-Language: en-US
From: Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <20261202180517.K0eg7jvn-lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001656:EE_|CY3PR12MB9555:EE_
X-MS-Office365-Filtering-Correlation-Id: a7ce0310-a3e7-400e-455c-08df513be1f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009221227099003|261009223027099003|18002099003|22082099003|13003099007|10067099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	v9gK0ayDfNbtvsrZ50vT2a65Ym//7wzXFzn4v4JWOwxW0pdnA4kVi1Lz0ne0K5CzPO18gk6K6m4uXRILY2cnuMnP5xTodd2pkeMYg5lgeFbC62odhIYqUh33YHVVywYOrbQ5SiF8om/8MJoOtcF4wSLKck4srl3a8LaYJeGp7YJXOGZKzg0loxDlvWl1xR750DR6bJDgf1Pnvsc11JZcB3ECy09uAHVC/i66PXJI/lyO/tt5S2AgDEQKGp5nEYdQc8t0jCT6q+pcBdx+uxjiskRfPqP6rOltSs1Rk4FbIFaizT1bQGF22b1oci/HD+aZV0wDFpnMxUYH1P/D4sejcYyMY7tnmjQQdS9tTFu8EkVRXUvaczAJh8hdgk18bJdTTwJ6IKn2vPGACuyxeI0AxPfn9IYHX7YjrucFJgRuq3MGXc4MmJBkgEHM+yY8vPlU2jTk+1OcL+Ztv0nETq2D7b5XCYEZjIpsRrShaN/FJkvaGSB2DM2ZPbZR01dN/aMbxI49nwUDjxJ2158k2zKP3pW1jKD63+NOibej1QgNsoKdq1/iS85J1HTlZp9h7s1ZUMm/q0Ed9HVKC7sdpmBXglyv7P7FFIOan0ANB/AOsbBsF+ZZr8D0ByLSaD2AfnGLZEdyS/YB3YQT0IjjpSvR6jU6qLrqGnFuphiYC9EiIbkKhxuiQey6r3Uq4RGw366lcyLLBc/Q6f8fn+NtKnYnbA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(13003099007)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3XCuaY+fV0TpQjutPpTE2PJGoTwx0caqOprpqVOoIMMm+gRGRmy5yrPFNOEvFoGYnjkMsXABnPY2prSy+TDcJpl8bYD8DTOg4659zINpwKmxtgjw6Y9v/kPkOEkjH9vTOaSYZcUoAVXUtv+7Dk5zS+eK/PHyi34ayc18Z3LEq8lCwZJdhQ7JyIkcxW0KzOctWyTHgZmLiANo4j8R3tK4HfPBvbbH2ZTLqjqubdKLBL318XbeqeRhf7fjQZVEB09aKYRxA++9AvH/Ab3jW1cgAnmvM90Asuqh2gUFqWP9TjToOZnfcpfXZjra6tDDJ6+QiLzL3suiHHaeOGQsp7irGkMgpWO5juE0kuvUagA6ysfXnsOriWyF5RFwWDXlW2Iq+j+pIc5sJZ/ugZL9HSvk2ReqJwKiAgLXZnCyRlBvqENS3PBX6X7W6CDnUyHbpubW
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:49:34.4964
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7ce0310-a3e7-400e-455c-08df513be1f8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW3PEPF00001656.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9555

On 02/12/2026 19:07, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git wip/leon-for-next
> head:   dbdfbc3279f441150311e80fe5fd1ddf175c4835
> commit: ff25d5711f4d3bc1cb7af7b19c5ca2d224f8c2f8 [115/135] net/mlx5: Add capability filtering in adversarial mode
> config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261202/20261202180517.K0eg7jvn-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202180517.K0eg7jvn-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261202180517.K0eg7jvn-lkp@intel.com/
> 
> Note: the rdma/wip/leon-for-next HEAD dbdfbc3279f441150311e80fe5fd1ddf175c4835 builds fine.
>        It only hurts bisectability.
> 
> All errors (new ones prefixed by >>):
> 
>     In file included from include/linux/mlx5/device.h:39,
>                      from drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:4:
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c: In function 'mlx5_adversarial_filter_general':
>>> include/linux/stddef.h:16:33: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
>           |                                 ^~~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/uapi/linux/byteorder/little_endian.h:41:26: note: in expansion of macro '__swab32'
>        41 | #define __be32_to_cpu(x) __swab32((__force __u32)(__be32)(x))
>           |                          ^~~~~~~~
>     include/linux/byteorder/generic.h:95:21: note: in expansion of macro '__be32_to_cpu'
>        95 | #define be32_to_cpu __be32_to_cpu
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: in expansion of macro '__mlx5_bit_off'
>        19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
>           |                                  ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:63:1: note: in expansion of macro '__mlx5_dw_off'
>        63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
>           | ^~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/mlx5/mlx5_ifc_macros.h:16:57: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
>           |                                                         ^~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/linux/mlx5/mlx5_ifc_macros.h:22:43: note: in expansion of macro '__mlx5_bit_sz'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                           ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:63:30: note: in expansion of macro '__mlx5_dw_bit_off'
>        63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
>           |                              ^~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/stddef.h:16:33: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
>           |                                 ^~~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: in expansion of macro '__mlx5_bit_off'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                                                      ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:63:30: note: in expansion of macro '__mlx5_dw_bit_off'
>        63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
>           |                              ^~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/mlx5/mlx5_ifc_macros.h:16:57: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
>           |                                                         ^~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/linux/mlx5/mlx5_ifc_macros.h:23:47: note: in expansion of macro '__mlx5_bit_sz'
>        23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
>           |                                               ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:64:1: note: in expansion of macro '__mlx5_mask'
>        64 | __mlx5_mask(typ, fld))
>           | ^~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>     In file included from include/uapi/linux/posix_types.h:5,
>                      from include/uapi/linux/types.h:14,
>                      from include/linux/types.h:5,
>                      from include/linux/mlx5/device.h:36:
>>> include/linux/stddef.h:16:33: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
>           |                                 ^~~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: in expansion of macro '__mlx5_bit_off'
>        19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
>           |                                  ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:43:27: note: in expansion of macro '__mlx5_dw_off'
>        43 |         *((__be32 *)(p) + __mlx5_dw_off(typ, fld)) = \
>           |                           ^~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>     In file included from include/linux/swab.h:5,
>                      from include/uapi/linux/byteorder/little_endian.h:14,
>                      from include/linux/byteorder/little_endian.h:5,
>                      from arch/x86/include/uapi/asm/byteorder.h:5,
>                      from include/asm-generic/qrwlock_types.h:6,
>                      from arch/x86/include/asm/spinlock_types.h:7,
>                      from include/linux/spinlock_types_raw.h:7,
>                      from include/linux/ratelimit_types.h:7,
>                      from include/linux/printk.h:9,
>                      from include/asm-generic/bug.h:31,
>                      from arch/x86/include/asm/bug.h:195,
>                      from arch/x86/include/asm/alternative.h:9,
>                      from arch/x86/include/asm/barrier.h:5,
>                      from include/asm-generic/bitops/generic-non-atomic.h:7,
>                      from include/linux/bitops.h:28,
>                      from include/linux/bitmap.h:8,
>                      from include/linux/ethtool.h:16,
>                      from include/rdma/ib_verbs.h:15,
>                      from include/linux/mlx5/device.h:37:
>>> include/linux/stddef.h:16:33: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
>           |                                 ^~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/uapi/linux/byteorder/little_endian.h:41:26: note: in expansion of macro '__swab32'
>        41 | #define __be32_to_cpu(x) __swab32((__force __u32)(__be32)(x))
>           |                          ^~~~~~~~
>     include/linux/byteorder/generic.h:95:21: note: in expansion of macro '__be32_to_cpu'
>        95 | #define be32_to_cpu __be32_to_cpu
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: in expansion of macro '__mlx5_bit_off'
>        19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
>           |                                  ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:44:52: note: in expansion of macro '__mlx5_dw_off'
>        44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
>           |                                                    ^~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/mlx5/mlx5_ifc_macros.h:16:57: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
>           |                                                         ^~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:23:47: note: in expansion of macro '__mlx5_bit_sz'
>        23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
>           |                                               ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:24:35: note: in expansion of macro '__mlx5_mask'
>        24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
>           |                                   ^~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:24: note: in expansion of macro '__mlx5_dw_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                        ^~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/mlx5/mlx5_ifc_macros.h:16:57: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
>           |                                                         ^~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:43: note: in expansion of macro '__mlx5_bit_sz'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                           ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:24:60: note: in expansion of macro '__mlx5_dw_bit_off'
>        24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
>           |                                                            ^~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:24: note: in expansion of macro '__mlx5_dw_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                        ^~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/stddef.h:16:33: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
>           |                                 ^~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: in expansion of macro '__mlx5_bit_off'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                                                      ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:24:60: note: in expansion of macro '__mlx5_dw_bit_off'
>        24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
>           |                                                            ^~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:24: note: in expansion of macro '__mlx5_dw_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                        ^~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/mlx5/mlx5_ifc_macros.h:16:57: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
>           |                                                         ^~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:23:47: note: in expansion of macro '__mlx5_bit_sz'
>        23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
>           |                                               ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:62: note: in expansion of macro '__mlx5_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                                                              ^~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/mlx5/mlx5_ifc_macros.h:16:57: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define __mlx5_bit_sz(typ, fld) sizeof(__mlx5_nullp(typ)->fld)
>           |                                                         ^~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:43: note: in expansion of macro '__mlx5_bit_sz'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                           ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:46:25: note: in expansion of macro '__mlx5_dw_bit_off'
>        46 |                      << __mlx5_dw_bit_off(typ, fld))); \
>           |                         ^~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> include/linux/stddef.h:16:33: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'order_write_after_write_umr'
>        16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
>           |                                 ^~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: in expansion of macro '__mlx5_bit_off'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                                                      ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:46:25: note: in expansion of macro '__mlx5_dw_bit_off'
>        46 |                      << __mlx5_dw_bit_off(typ, fld))); \
>           |                         ^~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        78 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, order_write_after_write_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/uapi/linux/byteorder/little_endian.h:41:26: note: in expansion of macro '__swab32'
>        41 | #define __be32_to_cpu(x) __swab32((__force __u32)(__be32)(x))
>           |                          ^~~~~~~~
>     include/linux/byteorder/generic.h:95:21: note: in expansion of macro '__be32_to_cpu'
>        95 | #define be32_to_cpu __be32_to_cpu
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: in expansion of macro '__mlx5_bit_off'
>        19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
>           |                                  ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:63:1: note: in expansion of macro '__mlx5_dw_off'
>        63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
>           | ^~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/linux/mlx5/mlx5_ifc_macros.h:22:43: note: in expansion of macro '__mlx5_bit_sz'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                           ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:63:30: note: in expansion of macro '__mlx5_dw_bit_off'
>        63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
>           |                              ^~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: in expansion of macro '__mlx5_bit_off'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                                                      ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:63:30: note: in expansion of macro '__mlx5_dw_bit_off'
>        63 | __mlx5_dw_off(typ, fld))) >> __mlx5_dw_bit_off(typ, fld)) & \
>           |                              ^~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:41:18: note: in definition of macro 'MLX5_SET'
>        41 |         u32 _v = v; \
>           |                  ^
>     include/linux/mlx5/mlx5_ifc_macros.h:23:47: note: in expansion of macro '__mlx5_bit_sz'
>        23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
>           |                                               ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:64:1: note: in expansion of macro '__mlx5_mask'
>        64 | __mlx5_mask(typ, fld))
>           | ^~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:33: note: in expansion of macro 'MLX5_GET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |                                 ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/linux/stddef.h:16:58: note: in definition of macro 'offsetof'
>        16 | #define offsetof(TYPE, MEMBER)  __builtin_offsetof(TYPE, MEMBER)
>           |                                                          ^~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: in expansion of macro '__mlx5_bit_off'
>        19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
>           |                                  ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:43:27: note: in expansion of macro '__mlx5_dw_off'
>        43 |         *((__be32 *)(p) + __mlx5_dw_off(typ, fld)) = \
>           |                           ^~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/uapi/linux/byteorder/little_endian.h:41:26: note: in expansion of macro '__swab32'
>        41 | #define __be32_to_cpu(x) __swab32((__force __u32)(__be32)(x))
>           |                          ^~~~~~~~
>     include/linux/byteorder/generic.h:95:21: note: in expansion of macro '__be32_to_cpu'
>        95 | #define be32_to_cpu __be32_to_cpu
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:19:34: note: in expansion of macro '__mlx5_bit_off'
>        19 | #define __mlx5_dw_off(typ, fld) (__mlx5_bit_off(typ, fld) / 32)
>           |                                  ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:44:52: note: in expansion of macro '__mlx5_dw_off'
>        44 |         cpu_to_be32((be32_to_cpu(*((__be32 *)(p) + __mlx5_dw_off(typ, fld))) & \
>           |                                                    ^~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:23:47: note: in expansion of macro '__mlx5_bit_sz'
>        23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
>           |                                               ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:24:35: note: in expansion of macro '__mlx5_mask'
>        24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
>           |                                   ^~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:24: note: in expansion of macro '__mlx5_dw_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                        ^~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>>> drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:43: note: in expansion of macro '__mlx5_bit_sz'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                           ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:24:60: note: in expansion of macro '__mlx5_dw_bit_off'
>        24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
>           |                                                            ^~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:24: note: in expansion of macro '__mlx5_dw_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                        ^~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:17:35: note: in expansion of macro 'offsetof'
>        17 | #define __mlx5_bit_off(typ, fld) (offsetof(struct mlx5_ifc_##typ##_bits, fld))
>           |                                   ^~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:70: note: in expansion of macro '__mlx5_bit_off'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                                                      ^~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:24:60: note: in expansion of macro '__mlx5_dw_bit_off'
>        24 | #define __mlx5_dw_mask(typ, fld) (__mlx5_mask(typ, fld) << __mlx5_dw_bit_off(typ, fld))
>           |                                                            ^~~~~~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:24: note: in expansion of macro '__mlx5_dw_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                        ^~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:23:47: note: in expansion of macro '__mlx5_bit_sz'
>        23 | #define __mlx5_mask(typ, fld) ((u32)((1ull << __mlx5_bit_sz(typ, fld)) - 1))
>           |                                               ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:45:62: note: in expansion of macro '__mlx5_mask'
>        45 |                      (~__mlx5_dw_mask(typ, fld))) | (((_v) & __mlx5_mask(typ, fld)) \
>           |                                                              ^~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
>           |                     ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:22:43: note: in expansion of macro '__mlx5_bit_sz'
>        22 | #define __mlx5_dw_bit_off(typ, fld) (32 - __mlx5_bit_sz(typ, fld) - (__mlx5_bit_off(typ, fld) & 0x1f))
>           |                                           ^~~~~~~~~~~~~
>     include/linux/mlx5/mlx5_ifc_macros.h:46:25: note: in expansion of macro '__mlx5_dw_bit_off'
>        46 |                      << __mlx5_dw_bit_off(typ, fld))); \
>           |                         ^~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:10:9: note: in expansion of macro 'MLX5_SET'
>        10 |         MLX5_SET(cap, dst, fld, MLX5_GET(cap, src, fld))
>           |         ^~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:9: note: in expansion of macro 'MLX5_HCA_CAP_ALLOW'
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |         ^~~~~~~~~~~~~~~~~~
>     drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:79:41: error: 'struct mlx5_ifc_cmd_hca_cap_bits' has no member named 'pci_relaxed_ordered_read_umr'; did you mean 'relaxed_ordering_read_umr'?
>        79 |         MLX5_HCA_CAP_ALLOW(cmd_hca_cap, pci_relaxed_ordered_read_umr);
>           |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>     include/uapi/linux/swab.h:115:54: note: in definition of macro '__swab32'
>       115 | #define __swab32(x) (__u32)__builtin_bswap32((__u32)(x))
>           |                                                      ^
>     include/linux/byteorder/generic.h:94:21: note: in expansion of macro '__cpu_to_be32'
>        94 | #define cpu_to_be32 __cpu_to_be32
> ..
> 
> 
> vim +16 include/linux/stddef.h
> 
> 6e2182874324727 Richard Knutsson 2006-09-30  14
> ^1da177e4c3f415 Linus Torvalds   2005-04-16  15  #undef offsetof
> 14e83077d55ff4b Rasmus Villemoes 2022-03-23 @16  #define offsetof(TYPE, MEMBER)	__builtin_offsetof(TYPE, MEMBER)
> 3876488444e7123 Denys Vlasenko   2015-03-09  17
> 
> :::::: The code at line 16 was first introduced by commit
> :::::: 14e83077d55ff4b88fe39f5e98fb8230c2ccb4fb include: drop pointless __compiler_offsetof indirection
> 
> :::::: TO: Rasmus Villemoes <linux@rasmusvillemoes.dk>
> :::::: CC: Linus Torvalds <torvalds@linux-foundation.org>
> 


Hi Leon,

The series was sent on top of rdma-next, which includes 82bf8589c13b
("mlx5: Rename IFC bits of relaxed ordering fields"), and builds fine
there. In wip/leon-for-next the net/mlx5 topic is based before the
rename, so ff25d5711f4d onward don't build on their own (bisect only).

You can consider rebasing the topic on top of the rename.

Thanks,
Yishai
