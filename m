Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796214484;
	b=hvg+L/R8Bw2AHMepxx+p4vgr2zh6za+nID76CTVVhhSVYmP1bjrkiLjD2/6JE/tvda4G
	 KbB2w7rqLdZGls7mTFXvmbuHPSm0lVlUarpDCYQJ0tD2P9+4Gdyefl5litqUvS2u+/iL4
	 VCPqxoxa65Be+o6WzXbdhsBVPeJetxkGZ8NKbK6Ix5kS/OfOaxK88/nPY2Au0LY8Of5bx
	 uGU/wM+CnXUvMEAfNGcPiKYStbcWnD2qS+r0qZvGgwmiLOWc89XoZ52swIrq8UuY56ndr
	 oqSHK8sNEXzBlo6V7GbbkglwGzda30yPmrYazjeC5MPFlahfkMGvacFQ6/c8H3IVOSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214484;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=IwjyBfBuUB1+8q7gPi/gbk0Ec8dQ4TTU1wAUwLrAtM4=;
	b=oXK6JC1+QtX/dnEMWa8PMhb3oHq6ZC9p+33nE9UQtSKILhIWd0/CA5Qb0fMZq0OVjdDZ
	 nUvWkbmV/5CK74G4xEC8CcM0tHlzseStE5Ict5SEFQMCDQUJCiAEZq3iIcx+B/WZW554Y
	 db1MwLD0xvuOvTAff02OXABJ5HDZ25iJtwV3oESzZcG6x87pd1LxbvbcLwUbE+j1P6Sdv
	 yMmPg3MCPNVSZu2rL+aQwsU+dUBMzJwZtBkMqj/EaOjr4w1o2V5LGFWB+ScQvvbKcZZGH
	 MzzK1rjjUm51AffMuyWsnv0SBgGIiG7Uy76FitauCoCRbt+vOLdOnKWOjzB88xJVaeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ekrxhzJU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BBA606A31A;
	Wed,  2 Dec 2026 12:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42BBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ekrxhzJU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZWjF9CnyhTjASnSCxTJGIjMhr0hfA+0qt+w32GPX5lVFpbLCP9aYiyml2gyuJmscEK0hKsq/oe/erwvuise070RL8fOwyoJ0th0m+E6lzgyPklzSUi1BLkHaBmyAPyAIdQ5S0PCsk47GwsZ6ytB2EozVAo0tBtcC2v48xe1l/PCdZ8bvhfjdRAFhEuG87ah3Q+kBoxVyKT3FOmyDPgjwd7CMp5SoQPZ+cp2CNmMoM2NQ5CQ9/VhJPAy3YK74KATZ8fVmp0j/X8FgrA6L34xbAklZWkT2JtusRCjVstjs0SWzx2t5bfM2LJyKw+f8dAW+j12wEie2cyTv/ZXPKHwpSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IwjyBfBuUB1+8q7gPi/gbk0Ec8dQ4TTU1wAUwLrAtM4=;
 b=N6uArShhEvxvtVqSMxNuV9yin0ZB2JfnXkVuqMBJeLj5Ixs2ckecMGEZxV+SAM4+1en+DXFbt9pz5X9m6mT9fi5SHRbNdL9uALNV60FmPfl/LzoTP8UUKJkXZfyEPwKyOuivrZpwofSDIfYx+vLrgEaOhDTi1nG7P9G2nuW+2t01ymfUT6OsltYK6LJ4DsoZirOu9Hnc+b97aOhIh+AUG47sm+AM/Mk5F3tQZjybmEd85njS3lY3b2Bw1wEcKuwIpf+J0D7f5nRJjwv1/uS2t3Qrw2RxV6S/rJTVhYDgQlRtqthPjtiH7HUc9UyMYpZ1dyGefeG4TpKJKKbYEsVUOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IwjyBfBuUB1+8q7gPi/gbk0Ec8dQ4TTU1wAUwLrAtM4=;
 b=ekrxhzJU2WkR7mRqlebAcQQTZt6XMfRmhKshP9AzV7HqCqFJ2UBRSyIeVcj9yD/ISTornslYMmEjBFXyE4n8UaVgPvWajpJCVBBSWzZdzrUsZA+SXKiejsur08Rs/+YvnWF0NKDKnd2eVfJRzDvKfKBvurXV2/SONMX30CELoQW9dxG6BNMeKXEkBiQ9EoYpz1r7/TaLD9QnThYq46OsnBLXL83Vejh29zupdPl0jSJMSjICgbtN67XzJY712Ege/C3l1rzqZuyfIbLeBhJRvdpQ6FdV5DlByYFlGwaQFI9kU+ChVLGrSL7BQvvtD0pd5udWPr6gY5EUAKZQoxbM8Q==
Received: from MN2PR15CA0097.namprd15.prod.outlook.com (2603:10b6:208:1b4::32)
 by DS4PR12MB9706.namprd12.prod.outlook.com (2603:10b6:8:277::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:27:52 +0000
Received: from BN7PEPF0000009E.namprd04.prod.outlook.com
 (2603:10b6:208:1b4:cafe::74) by MN2PR15CA0097.outlook.office365.com
 (2603:10b6:208:1b4::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 12:27:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN7PEPF0000009E.mail.protection.outlook.com (10.167.248.150) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 12:27:50 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:27:30 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 04:27:29 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.10)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Wed, 2 Dec
 2026 04:27:25 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Leon
 Romanovsky" <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Maor Gottlieb
	<maorg@mellanox.com>, Mark Bloch <markb@mellanox.com>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@mellanox.com>, Saeed Mahameed
	<saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net] net/mlx5: Fix RoCE steering use-after-free on eswitch mode change
Date: Wed, 2 Dec 2026 14:26:56 +0200
Message-ID: <20261202122656.3434304-1-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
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
X-MS-TrafficTypeDiagnostic: BN7PEPF0000009E:EE_|DS4PR12MB9706:EE_
X-MS-Office365-Filtering-Correlation-Id: 5092d4a4-5f9e-4403-b3bc-08df506fae12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|261009223027099003|261021121427099003|261026121527099003|261021123027099003|56012099006|5023799004|11063799006|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	BEOJgSL5FhDxo2MhfK6Rg3IjMB8whWMqr+Ld1PasgnE3ynL490AncvEZAhMupDqwfUcMfwcsXGQq8fctANqdVtv0+pp3PyeghG3K28AP6XmdqBOmnNdPSav7IIv3+Btwd9FV/zdMmLLZamJoVUDK1MPvUJRNwPUBHhQjPKjBF/17wzYzYW0nIFFzKWW3lhwcphrLHo7aAi+53PWtl443TjxZXD1QoFrNXr3Tq8wSnpR+/qfnTvvTpKy2VcnYlN5/+DzcWp/+66+rfpNO6nqJjEX0r4SrFAAC2u/SwkU9O3CLGoW7IC9B+CGsPxUuRXaXZ5iHevsc8fgpXqzWTFGhqadlWGwU2EKN3hEoKmrv6Y9Q6vVXgoQgI4kFL9aWMhbLeyqkmtiibGflIjv6ZIsIDosz0wbf+UAAMeOilZgBQwGa6cOoklkAo+2sUSd8UEERv6DqUhUCjTORBs7QQsYg7RxCVZncUOw9BtDp/rna/HzGxs6llhRNQpjzKEtldoKCLuseGRAZMAs+loPAzq8Rm4haW1enljTgK8O5WxOfaPuGJG8B+PbNMyhGl9n17HRGVYfl493SKwQ9cbSI8mkWJsKt1+MoPBlDlevhTz2hnE34kPTFM0X/RexCABIvKnZn1kwdnJXH5FvzUhGFFoKHCkI7DSNLv3rO6SydCeU0WjUPcu3vimrzqXANndRhGs+gnPgfDZZe+LHRJmFSh8iZhg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(261009223027099003)(261021121427099003)(261026121527099003)(261021123027099003)(56012099006)(5023799004)(11063799006)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uBgnxQ0b1kwL/OQM31Yop56WXQA4I8zaTN9Y8YmE294vRllytNEJ+J/SD1m1PKVX+i5OSkB/+GYmVGl49OtyMdlhK7HvP/Pi7hYcKF8IsQ28nrsIX5nuhBE+Am1mvcSR2agUt/wd4FSX8GoVDw0sRfibWdYB/t+WixXiu9d38Jl/oHi6yi/DSHAMSTIOGDcpKT650tGnxRaTxgf2N0IEClfOaGM9Z0qkl/Cu8p/+wVc1tpJbBZ0UuZP5P1VK9+74BLRBaY6bGcrVjWjpBAH0TU5E9NAmhGftSeqtsPNJ/GThz3jPt/rTkkFGR0bm1pZufBOX3NfqKhJpU8+TG2kalWyA10dthpztzrk007WaWRRpus6nFAGo8j2/rT8AjpYCyqgJ+eD30dmvW8fodRMnuLpNhUzA/cflQCR3wacH0bVnA+gz/wqWlq8IZQDxlkY6
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:27:50.0149
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5092d4a4-5f9e-4403-b3bc-08df506fae12
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN7PEPF0000009E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9706

From: Dragos Tatulea <dtatulea@nvidia.com>

mlx5_rdma_disable_roce() uses roce->ft to tell whether RoCE steering was
set up, but mlx5_rdma_disable_roce_steering() frees the table, group and
rule without clearing the pointers. The pointers in dev->priv.roce
survive a devlink reload.

If the next mlx5_rdma_enable_roce() returns early because the roce cap
is now off, the next mlx5_rdma_disable_roce() passes the !roce->ft check
and frees the stale objects a second time.

Caught on a CX-7 with KASAN when running the following sequence:

  devlink dev eswitch set pci/$PF mode switchdev
  devlink dev eswitch set pci/$PF mode legacy
  devlink dev param set pci/$PF name enable_roce value false cmode driverinit
  devlink dev reload pci/$PF
  devlink dev eswitch set pci/$PF mode switchdev
  devlink dev eswitch set pci/$PF mode legacy

The first legacy transition frees the RoCE steering objects. After the
reload, the roce cap is 0, so the switchdev transition creates nothing.
The second legacy transition then hits:

  BUG: KASAN: slab-use-after-free in mlx5_del_flow_rules+0x634/0x7c0 [mlx5_core]
  Read of size 4 at addr ff11000109bd4200 by task devlink/7695
  Call Trace:
   mlx5_del_flow_rules+0x634/0x7c0 [mlx5_core]
   mlx5_rdma_disable_roce+0x68/0x110 [mlx5_core]
   esw_offloads_disable+0xe4/0x180 [mlx5_core]
   mlx5_eswitch_disable_locked.cold+0x104/0x1dd [mlx5_core]
   mlx5_devlink_eswitch_mode_set+0x418/0xfb0 [mlx5_core]
   devlink_nl_eswitch_set_doit+0x1e5/0x4f0
  ...
  Freed by task 7581:
   kfree+0x16c/0x5c0
   mlx5_rdma_disable_roce+0x68/0x110 [mlx5_core]
   esw_offloads_disable+0xe4/0x180 [mlx5_core]
   mlx5_eswitch_disable_locked.cold+0x104/0x1dd [mlx5_core]
   mlx5_devlink_eswitch_mode_set+0x418/0xfb0 [mlx5_core]

The fix is simple: clear the pointers after freeing the objects so
that mlx5_rdma_disable_roce() can return early.

Fixes: 80f09dfc237f ("net/mlx5: Eswitch, enable RoCE loopback traffic")
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/rdma.c b/drivers/net/ethernet/mellanox/mlx5/core/rdma.c
index e372484960ca..a5f07ac28eb0 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/rdma.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/rdma.c
@@ -15,8 +15,11 @@ static void mlx5_rdma_disable_roce_steering(struct mlx5_core_dev *dev)
 	struct mlx5_core_roce *roce = &dev->priv.roce;
 
 	mlx5_del_flow_rules(roce->allow_rule);
+	roce->allow_rule = NULL;
 	mlx5_destroy_flow_group(roce->fg);
+	roce->fg = NULL;
 	mlx5_destroy_flow_table(roce->ft);
+	roce->ft = NULL;
 }
 
 static int mlx5_rdma_enable_roce_steering(struct mlx5_core_dev *dev)
-- 
2.44.0

