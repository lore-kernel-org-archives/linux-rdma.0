Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843996;
	b=25+BsbGjML38W8IdBBLuc8HuXNhVJrA9rVI5rmfdGDp/U1QfU7UFI75BzPt8x7Te58oO
	 GxyxERaKN4eUBXGmWGctqQAC7CdGnhgbgXMAZhHS6m1RjA/bzNerkC1UG4xORo8OPuhgB
	 nYFSuPOzzv7y4I1rQ6fSXxh2G8wE8rujCevm6G1VdVRT/OAXwTSdaHcaFD/cIHbTMGZ4z
	 HDMGxwIlyTzBeH1A7GRSsfm2wgKQkseSSP4x1pQ4TqCHvgbodpNHhKRYBtv2dE4X4YyD2
	 U9Cc1Fqc1vjSKg/SpYctVw7yfjygUtw+XK7ZdyJVnlCmItkJS5wV4tTbM0REieBOQUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843996;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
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
	bh=fUAC4JqO/gGAyyj4+D71oaHuFKR7ihi8ccrdLX6ViPg=;
	b=cmYqZ5ttwzyeXLEOlCNole+dBdfNOG6NXTtggczZp/Ob1DR2cYPM7XT6UOgyAYGPlipt
	 BZJOn/yjt2sCuHqViC/wR/FRAyu8sGftNluKSbquurrsE3nTKvUPAXqodWHbRfDHyEWo9
	 7HOa6G9S588kfqqPZV6HK87H9bKJIzJ+YSGrs3uEWcO/cGYWFRby9l1iBQCyk7mdaP3Me
	 exd42fnta+y9548tSME93t8HMpi1uvNKUvIJUCdfnmqWwos9qbgVRN6IlRRaTpz91Ip4S
	 IFUCXj+5ujgCUxG+7a65q3EZfPDYfQJTjadjFbHDsYJVRAAxeliN07pfha2cb2iTWAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cu6irThn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.66
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010066.outbound.protection.outlook.com [52.101.46.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97C2606A31D;
	Wed,  9 Dec 2026 19:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E97C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cu6irThn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d/xwdHgPtAUfeDxEf2vm1U9Xy6dOqgQfBT+tFBYTx2930Fqxcsb473HxT/nQWZXuDiGBkMjTPTkqXViM28IZdJyZwVvi+OSubkqJt0rU5jaY0994vR+zjeQiJr4ZekhMy0bhgYPgP+FIGTQbQBWXxRB0juiMwpZcy6kVmsr8gwO5XOlp2ZSdeDSFxymmbCHH3b1+TEWw6LAud/+rHqM39k51QJijyLyXWVaw6AAAYImdqNfAulUJB4wymzAa53z5QXyc4Y4U4B+K85pN3XNWepnDVEEr9XEx1AuDq4Vs3nfHF+qYWGPq/AqO/CPpNYQZ7tTd7qhhlgw7lHDnUZy1rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fUAC4JqO/gGAyyj4+D71oaHuFKR7ihi8ccrdLX6ViPg=;
 b=rlTSsUYhtvmHK/hcU9GR0eZqqh93zJFmeLMXeqg1M10UPAZ+9iuW7lz7NwyWdj13+8EHrL6ZwPeQDK6gxTBN5GdbJOT5zV/I5UFaSrB8IQPHBFOZLKIy53zsuRTTuA5JVPHMWQTzXXKYs9o5p0wxk5EcaWMgtrEq8Sj/0GPh1RiCHcJA3wscZEkWLyKIPmIt6yF6SdkWV82chQ5N4A+g36xwGY5GRj1gCupYL7Qqyt5tIFfvCIkUVnet+GQdFORF5lwqGzXLEA5quGQuWQAxUKHfW+kEPecWubcIqA/PbgRSz8O5Dy4au/C3RGsgcPJgOTO/p/FK+i9gWy+faL8QFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fUAC4JqO/gGAyyj4+D71oaHuFKR7ihi8ccrdLX6ViPg=;
 b=cu6irThnrqmNP1bM25GU/0vQi2Cs+klatHy8TWOi7qSlqlu/6xiRvQT9XWzRt+1MYXcEJbVlHxp4qsD5al0yBS8fLi5l/6gbcvPa1hNz0L4ps8XZeUJVXrwa11y4RTPbboNaPR+BLPuO+Njg8dNqxXO3r8eZTi6T0IUiJaOA15X8VsPSZtdp9Brr5umqqQ8/GAO+H+fnGAK6ixGlBTEBZnR1jKHu40qMma6mdC2Y85v6Qk/D/llcSFmjWxlEwO2fV2G54f1s3jXTVOAhAhcGznZibeoy9tdtOtxmGmO1acvvFl9edBmUuC3xpLy8Jsa5Wj1PiM9bZwpyNh2TXx332A==
Received: from SJ0PR13CA0010.namprd13.prod.outlook.com (2603:10b6:a03:2c0::15)
 by DS0PR12MB6463.namprd12.prod.outlook.com (2603:10b6:8:c5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 19:19:49 +0000
Received: from SJ5PEPF000001CD.namprd05.prod.outlook.com
 (2603:10b6:a03:2c0:cafe::9b) by SJ0PR13CA0010.outlook.office365.com
 (2603:10b6:a03:2c0::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 19:19:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001CD.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:19:49 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:19:25 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:19:25 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.8)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 9 Dec
 2026 11:19:20 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alice Mikityanska <alice.kernel@fastmail.im>, Cosmin Ratiu
	<cratiu@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman
	<gal@nvidia.com>, Jiabin Deng <dengjiabin2023@gmail.com>, Leon Romanovsky
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@mellanox.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@mellanox.com>, Tariq Toukan
	<tariqt@nvidia.com>
Subject: [PATCH net V2 1/2] net/mlx5e: Fix the UMR padding estimate in the ICOSQ size
Date: Wed, 9 Dec 2026 21:19:07 +0200
Message-ID: <20261209191908.2204440-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261209191908.2204440-1-tariqt@nvidia.com>
References: <20261209191908.2204440-1-tariqt@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CD:EE_|DS0PR12MB6463:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d50750e-df5e-4e50-2650-08df5629648b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|7416014|376014|56012099006|11063799006|6133799003|261009223027099003|18002099003|22082099003|261021123027099003|10067099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	sVIqZnlhnVYhOCmV8WGhcAc10PUqajHxxPb2UVSNbXWMut5EIkGSZgz9m6ZCjbdDAPM2jYz06dq5EfU301a2qx37nraw71DqtIs+QtxuJQPdoXmiya7uSJ7VI+NXeuChy9qX9o/WhojOGiJfeLa2lYqhlY0Fst2gZJBnNVdLEFxZSKLylRMUS2uSVRqLeYTM+H4PoVec58ENtFuYxUUyw1vXir7Hyq/uRomott7OIw9MLRqC7NWrYzT51LaN85A6ClF7ZY8KSAGAmryro64pvdlgoManm+2t8I6PtpZ3UXVYfl5dPSCt7oYXZOsZtQ/8h92h8HZY5IL7LoEEc+7Yccb7QzBb64DzEVONaujBPdZkl7M8mcDc3xUGgygANYPckOfzcSpsFDKlh/OQwEOiQBNJdZcqRxJPQl2D16tTBqdLPe4ED880QL9zD45oewVlAt+MpO3+w7ZUY6IQjxyamrmbLcjnPVEKw/RoHOAuHoYdnxpoDvbzwvmrdTJbTBVgEItr5yLH1y9LUMi52Dk4XTqzwxHHNsKVl4ymtywt5oAUUHIpHWc0B+kiRJT1tSIcSfS4EKjMMKGqkpZujbGYpO+9ymMTODMbA7aNac34fbG81SCLnoBQCjUYcWjbwjbGiSa3nwnf5gk09EiXoOVU0uzImX4w0//sfLcHRB/wDbBGkFB5p2t+s3ctZ/dvYrQ1dVM+TH4GVxrBroctuuUfZA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261021123027099003)(10067099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	x8p/P2H10GbO123b6yN/1p/RjQgTvOe8+TR3VwGDpU0M5lDLOlF7gq+BIci9KgRdvFyQXEbwYonFDxOPEZJ5xC4q79eH6mtwGyFoECfbxXdFh+UcxTTRy71mPXV/JFqVF0X/0xWBKzwj9cYZZqAptYjm+GU46YIQnKwZK/mqXyJUmvQj1KwJVTxU4ndC2xvDtMiGxrwDnqyrcRp39dJvhp0vhGj9+zJ7NzA1KQEP+FuGev4CVpthKIp8dbD5mpIVTxO2CS1vzmiycLN+jPp/S0gkBpe73ef0tnow7CdoYYIwEbOYa3rf5QSnQVF3qu8fkEdfDynJdaVqnbS+/BnFk3lnVfc7m5+2c5jRThg1cSSwB0hZ4i2J/WnV/4d420gf+djLTU2kdyjOsH+vgGqpJTwnTFMBD9Z7mGBumMQDCdgSAErSTDZsZ9txLSKKAiPx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:19:49.0136
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d50750e-df5e-4e50-2650-08df5629648b
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6463

The ICOSQ of a striding RQ must have room for all the UMR WQEs of the
RQ, and of the XSK RQ that can be enabled on the channel while an XDP
program is attached, as UMR posting does not check for room. A UMR WQE
does not cross a page boundary, and the space before the boundary is
padded with NOPs. Commit 0b9c86c78586 ("net/mlx5e: Fix calculations for
ICOSQ size") accounts for the padding by dividing the total size of the
WQEs by the useful space of a page: PAGE_SIZE minus the largest
padding, which is the maximum WQE size minus one WQEBB.

The calculation subtracts the maximum WQE size in WQEBBs instead of in
bytes. With 16-WQEBB WQEs the useful space comes out as 4096 - 16 + 64
= 4144 bytes, more than a page, so the padding is not accounted for at
all. The ICOSQ then has room for all the UMR WQEs and their padding
only when rounding its size up to a power of two happens to leave
enough slack.

Fixing only the units would double the ICOSQ, and its CQ, in many
configurations with an XDP program, because the maximum WQE size of
the device is larger than any UMR WQE the driver posts. Instead, base
the padding on the largest UMR WQE of the RQ and of the possible XSK
RQ. The only other WQEs posted on this SQ are single-WQEBB NOPs. With
this, the ICOSQ grows only where its current size is smaller than the
corrected estimate.

The ICOSQ overflow was reproduced on ConnectX-7 with an XDP program and
the smallest RX ring, in a test build that delays the ICOSQ completions
while both RQs refill, and this patch was verified to fix it.

Fixes: 0b9c86c78586 ("net/mlx5e: Fix calculations for ICOSQ size")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
---
 .../ethernet/mellanox/mlx5/core/en/params.c   | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/params.c b/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
index 159f79302a08..e8cfcab35518 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
@@ -1144,20 +1144,23 @@ u32 mlx5e_choose_lro_timeout(struct mlx5_core_dev *mdev, u32 wanted_timeout)
 
 static u32 mlx5e_mpwrq_total_umr_wqebbs(struct mlx5_core_dev *mdev,
 					struct mlx5e_params *params,
-					struct mlx5e_rq_opt_param *rqo)
+					struct mlx5e_rq_opt_param *rqo,
+					u8 *max_umr_wqebbs)
 {
 	enum mlx5e_mpwrq_umr_mode umr_mode = mlx5e_mpwrq_umr_mode(mdev, rqo);
 	u8 page_shift = mlx5e_mpwrq_page_shift(mdev, rqo);
 	u8 umr_wqebbs;
 
 	umr_wqebbs = mlx5e_mpwrq_umr_wqebbs(mdev, page_shift, umr_mode);
+	*max_umr_wqebbs = max(*max_umr_wqebbs, umr_wqebbs);
 
 	return umr_wqebbs *
 	       (1 << mlx5e_mpwqe_get_log_rq_size(mdev, params, rqo));
 }
 
 static u32 mlx5e_max_xsk_wqebbs(struct mlx5_core_dev *mdev,
-				struct mlx5e_params *params)
+				struct mlx5e_params *params,
+				u8 *max_umr_wqebbs)
 {
 	struct mlx5e_rq_opt_param rqo = {0};
 	struct mlx5e_xsk_param xsk = {0};
@@ -1188,24 +1191,28 @@ static u32 mlx5e_max_xsk_wqebbs(struct mlx5_core_dev *mdev,
 		/* XSK aligned mode. */
 		xsk.chunk_size = 1 << frame_shift;
 		xsk.unaligned = false;
-		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo);
+		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo,
+							    max_umr_wqebbs);
 		max_xsk_wqebbs = max(max_xsk_wqebbs, total_wqebbs);
 
 		/* XSK unaligned mode, frame size is a power of two. */
 		xsk.unaligned = true;
-		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo);
+		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo,
+							    max_umr_wqebbs);
 		max_xsk_wqebbs = max(max_xsk_wqebbs, total_wqebbs);
 
 		/* XSK unaligned mode, frame size is not equal to stride
 		 * size.
 		 */
 		xsk.chunk_size -= 1;
-		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo);
+		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo,
+							    max_umr_wqebbs);
 		max_xsk_wqebbs = max(max_xsk_wqebbs, total_wqebbs);
 
 		/* XSK unaligned mode, frame size is a triple power of two. */
 		xsk.chunk_size = (1 << frame_shift) / 4 * 3;
-		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo);
+		total_wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, &rqo,
+							    max_umr_wqebbs);
 		max_xsk_wqebbs = max(max_xsk_wqebbs, total_wqebbs);
 	}
 
@@ -1217,25 +1224,28 @@ static u8 mlx5e_build_icosq_log_wq_sz(struct mlx5_core_dev *mdev,
 				      struct mlx5e_rq_param *rq_param)
 {
 	u32 wqebbs, total_pages, useful_space;
+	u8 max_umr_wqebbs = 0;
 
 	/* MLX5_WQ_TYPE_CYCLIC */
 	if (params->rq_wq_type != MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ)
 		return MLX5E_PARAMS_MINIMUM_LOG_SQ_SIZE;
 
 	/* UMR WQEs for the regular RQ. */
-	wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, NULL);
+	wqebbs = mlx5e_mpwrq_total_umr_wqebbs(mdev, params, NULL,
+					      &max_umr_wqebbs);
 
-	wqebbs += mlx5e_max_xsk_wqebbs(mdev, params);
+	wqebbs += mlx5e_max_xsk_wqebbs(mdev, params, &max_umr_wqebbs);
 
 	/* UMR WQEs don't cross the page boundary, they are padded with NOPs.
-	 * This padding is always smaller than the max WQE size. That gives us
-	 * at least (PAGE_SIZE - (max WQE size - MLX5_SEND_WQE_BB)) useful bytes
+	 * This padding is always smaller than the largest UMR WQE, the largest
+	 * WQE posted on this SQ. That gives us at least
+	 * (PAGE_SIZE - (max UMR WQE size - MLX5_SEND_WQE_BB)) useful bytes
 	 * per page. The number of pages is estimated as the total size of WQEs
 	 * divided by the useful space in page, rounding up. If some WQEs don't
 	 * fully fit into the useful space, they can occupy part of the padding,
 	 * which proves this estimation to be correct (reserve enough space).
 	 */
-	useful_space = PAGE_SIZE - mlx5e_get_max_sq_wqebbs(mdev) + MLX5_SEND_WQE_BB;
+	useful_space = PAGE_SIZE - (max_umr_wqebbs - 1) * MLX5_SEND_WQE_BB;
 	total_pages = DIV_ROUND_UP(wqebbs * MLX5_SEND_WQE_BB, useful_space);
 	wqebbs = total_pages * (PAGE_SIZE / MLX5_SEND_WQE_BB);
 
-- 
2.44.0

