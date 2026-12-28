Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462094;
	b=cEO1bcxaTmMg052MeJlxCgva7m5ZBTwThq81w/19bsTxhcIm51EU2nmFFSmOZ8Fy9Fo9
	 OwdkaeOE4IqhuOM0EyxiknEDyFhZV65f89ZsVftZc4uF/urG6KAang28VhZKv3td7uU9l
	 LAlB+yRlaXe0O6oTZ2hFkT7bdgtAxg4NnFi1R7bw1n1vtAF9YF+OnT8Oxg0KRzGai024b
	 Dyi4nThrPSg2aFqmr9tT61XlBX3DUzAFQ5P764V7rRh/m5OGs5JWBTBLsH9Y4LqeECt0c
	 wB5AKOgpUg8XlmkBvjzojCS3FqOnyiBATeYF6F0kCh7sl+MojCbpilpEQ2L1LSq4TQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462094;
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
	bh=lirffXVuOUFfG9Ei6Uve7oVZYHUpivbrYx78QYBbV6w=;
	b=a3jtGiglMJUIgghRae7+5w7QUUZ7qW4rtUfTU8+0saHsQkS5XFUNEnpFt9Gp7ospTcs5
	 AVnfqMmSprtA1k9fPta/HFpVt7FuK5X6Z3fZ0wPY1l37nzTu5Pt2FtQGVffso6PPd6WKl
	 UK9U/DIBX7vWenRrWhobcwfM9vEcBpL7UB7nkSmmJe4KOotW3Tt2PzrzRw1fVAm8XUg0c
	 QBDVlB6zTgRmHhL9O3tl1pIPxFnljjbUzu3QNfe7iKJKmUhkgW/Z4FXOhn/aSHNhJnp6z
	 evroKue6dRiMMF+vl0N1iQypdPsnNx79p3spAqk/glptIr/Krk6ntTEGiUs1zM8sEWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nwnjaH60;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.44
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010044.outbound.protection.outlook.com [52.101.201.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCA5606A689;
	Mon, 28 Dec 2026 12:48:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCA5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nwnjaH60
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZaF/cL5uD5ZkIs0PO0aXOHj6Aywrnc9RO0Ju1LMdrBKg/hcoE3wcd9vxUaokVvwMh8qu33vnEiyRHA4e8bv1FAY7LeVeOBZlE/tKn8Mu5X0rJgHtKq19FJPRXRt3vMAuvYJscfHcOwVmNfqo1/cdvGroh2+2gG6Hg11B6pEaibt+XB8XwDeYLjMxHuPfrLuK4MFzN+pWKpbGwn3URzUQwNhVmjX4Mly6ab3YKNUq8PnnvZWdqzXm7G/Awc1iVJjgfIjBs/Yv0qmL/723EWBfW2ksI0t+iEDII57rA3Ee6C313kT+xmR0gYdWMTn/Yn2NJXunFjdEn2W6R57v0u6w/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lirffXVuOUFfG9Ei6Uve7oVZYHUpivbrYx78QYBbV6w=;
 b=WBpWDHo8fUG78okRVmFBrVkFM3nTmDJstiB0ComlJSPHoo46u/jyiwml+vrRVVyOOtCFVO5NJyorbbqmC6S+c6afZ5V8aWd5zRT2NAYfaoXsAXoHVWxZmg4uqcvd8OBzgmIyVZ0VIa/HcMRPGZ/Ox6K88x4KtT5AX9WVEJkQWySw9CgfLp7Rek81EN6fxAmtLr4Xvf9vWaVIzhOkSSpslCH4A9TQnayCkR00GljktP21SKLOniXHnvZzjNK/ocQx0nh0h8QkadtWbpqgo1WY1TWO5hdBDpuaIclCMRMl6TSc5VAMJIjCfQZ3TtIOqkdmuYQCToh6qlVfDVFYd5vSPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lirffXVuOUFfG9Ei6Uve7oVZYHUpivbrYx78QYBbV6w=;
 b=nwnjaH60ooneUVzbRIYaafGUzSX5MnPBplaHb35GqQOsbQFF6oXD5JzK16i7DPDX3leTQGJx6PBUNpWzsL8yK/PgO/a0X15weAroksynFBmMLtm6o2rRS/oa1Kxg6sb9zy7Oj4zitOAQR2CkoHzVVn33jpu+1iYadCH+npZOLrMWaOD85OjrdH4aR469LnYgBEzL0g46UHBynOx3Th/0uMYWhLvpR+/gAuF3mNElcqyIzlnYVPRwwPeqRZa9e1SI607xraEW+XhgZNATh6KbB38q4ZvZd81tmiPckj5dM2CQMzBc7hfHYsfI0fBYsLIpCeOgBymPCGaDtPzANVl3zQ==
Received: from CH3P221CA0011.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1e7::7)
 by DS7PR12MB8202.namprd12.prod.outlook.com (2603:10b6:8:e1::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:48:08 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:1e7:cafe::90) by CH3P221CA0011.outlook.office365.com
 (2603:10b6:610:1e7::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 12:48:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 12:48:08 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:47:55 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 04:47:55 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 28
 Dec 2026 04:47:48 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Alexei Starovoitov <ast@kernel.org>, Aya Levin <ayal@nvidia.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	<bpf@vger.kernel.org>, Carolina Jubran <cjubran@nvidia.com>, Daniel Borkmann
	<daniel@iogearbox.net>, Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman
	<gal@nvidia.com>, Jesper Dangaard Brouer <hawk@kernel.org>, Joe Damato
	<joe@dama.to>, John Fastabend <john.fastabend@gmail.com>, Leon Romanovsky
	<leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, "Nabil S. Alramli" <dev@nalramli.com>, Nimrod Oren
	<noren@nvidia.com>, Rahul Rameshbabu <rrameshbabu@nvidia.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Shahar Shitrit <shshitrit@nvidia.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net 1/2] net/mlx5e: Unregister the XDP RXQ info when the RQ allocation fails
Date: Mon, 28 Dec 2026 14:47:30 +0200
Message-ID: <20261228124731.1138185-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261228124731.1138185-1-tariqt@nvidia.com>
References: <20261228124731.1138185-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|DS7PR12MB8202:EE_
X-MS-Office365-Filtering-Correlation-Id: 51e3bcf8-a7d6-4e4f-8ab1-08df64e0d2d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|7416014|18002099003|22082099003|10067099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	b3qTRguekDXQQA1rLR4/feVD2L6n68bbxwF0gt8GyIL6R501KrYSmmTBtTDyrlWgRzccoHr0SqasscXWBZpoOamA6C/hifNIXXVMiYb84nARi5vEXnHLpNHIy1JyleY4phAS4zRsQ8rYyXP+pWU+6X/+Q2M5pPsFRUMb728II3wo3DkcI5sLyQ8q4q6VXZi9jsj6f4dg3MesxD+WaQlqi7Vw7A+pD+JQFY0wPBksY6wIHGJ71gCwPikQKhQ1o2CoOaozspvCmkDyj8jBA8GgHpXNUyMpIf4reol/824xlhXXTeH8J9Fph8lmmArUdLoJhBkiqhdOpIXP3Z5YzNO+GmizXFdyszkjsNtI67TDpbSjz/b+POfniyrIY3hl/G4VIzjBQaiQQrldjmFEL6JTPu+7XaqS6SWW8jjiLeROqZ+qRUoeEFLBQBvTV5Rxg11GaKSqD7wJf3q2/7oqcz9oQCjtfwgJSURs/AB0GWxi30/NbnCgDJ/nUhrAekZRcY0LqdHnWcYPxczTcwDlqjDDOESHYiRJo9SoKL9eTavNBxhWhQoO9bMTwE19LYRaHvFEQUxZLtIMVOAVVnx3jENvRA+gVVu/VyoWGvrAbNzVaAN9czUdukCLbfZflayKrbeNxUvO6WaPOIeVzbyBSB8urL6xWc9fiXh0z3ZM2OhbnL0aM+z1XuwBruNBdfEuTyjFoj25B3B8OLu8k0VPd8FRLw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(7416014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ahMBGEP1dNpf9aceCYJ0UqOBkJpOg6zsxy5VGslAD3DcpOwz3NdPSjCk3zeFsR33GirhXZ/cX763UCS1umoGm4AjBJSY/9aQyJng02r+PqvygKC+OUxYz4KjdLi4WVMkgHHOrHNu3Usszt580M+U7oKNakDZZltwoBBlSiumKlDKrTvvUZF/6QX7Vi0ywlfXNjnyMhZj5IBU7V9KIUYhF4nVVMhhgRQ54vbya5/apIrN/ujwUWM6En69/Us4hZMbCJlIH/AMfU9AgAuWhFtLrUOxu7Pbeqhuse3ygcOr6FLe9OZ3r0sdlFd/irn2GX1STlBgg6f3CDPh2CsqMTDUK8Z4xL5ABy9yOJUzpLPPyt5ItoeLytUO3vlqjtYZVypL+VETArIvNjdNDxHUca0oFXQPi4OHzXY/HwRWZWk4/en4BBs8Ztjux7Zbb+Sk2C2r
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 12:48:08.0940
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 51e3bcf8-a7d6-4e4f-8ab1-08df64e0d2d2
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8202

The regular, XSK and PTP RQs register their xdp_rxq_info before they
call mlx5e_open_rq(). When mlx5e_alloc_rq() fails, nothing unregisters
it: only mlx5e_free_rq() does, and this path does not reach it.

An XSK pool can be enabled on an open channel. If the RQ allocation
fails there, the channel stays open with a registered xdp_rxq_info on
its XSK RQ, and the next enable on the same queue triggers the warning
"Missing unregister, handled but fix driver".

Unregister it in the error path of mlx5e_alloc_rq(). The cited commit
moved the registration out of mlx5e_alloc_rq() and dropped the
unregister from its error path. The trap RQ marks its xdp_rxq_info as
unused, and xdp_rxq_info_unreg() skips such an entry.

Found by an AI code review (Sashiko). Reproduced on ConnectX-7 by
injecting allocation failures (fail-nth) into the bind() of an AF_XDP
zero-copy socket, with adaptive RX coalescing off: without this patch
each of the 16 binds that failed in mlx5e_alloc_rq() was followed by
the warning on the next bind. With it, none of 12 was.

Fixes: 869c5f926247 ("net/mlx5e: Generalize open RQ")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Shahar Shitrit <shshitrit@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 8eeb7331ac7c..9c63d847a648 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -1105,6 +1105,7 @@ static int mlx5e_alloc_rq(struct mlx5e_params *params,
 err_rq_xdp_prog:
 	if (params->xdp_prog)
 		bpf_prog_put(params->xdp_prog);
+	xdp_rxq_info_unreg(&rq->xdp_rxq);
 
 	return err;
 }
-- 
2.44.0

