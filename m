Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953875;
	b=kz+yg6QjIyS8wg9E0ssNvatqypjO/fqf9p8YXvfomBjhV8fS0xmOw9uhwGjKCZKcfehd
	 X5SmVZVn0hjjCbXWXMNVEYHaH528C1QUXaWGbi5S2elDZBisiVv4satUozlQ1ZEF9jbgG
	 k7MV3Yzzzmb/UNh1bHqRSFFr39wItunZNYyQAZHSBX55O+UJbIws/kU5pZBzIyt19/YkK
	 Et012xjwBhKSEB/9itgs1IRtTLk544LkQBtA9Hxw4RINhu6Xf5vaSEgrVc0zlQ7v7E47G
	 iZZuiskZZ1NtmuFAEG1UoqgYkfSG1w8UQUYMfWM7wFU3I6wIa8IWnuuIZ4z9XbWWCGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953875;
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
	bh=eM9iLLIzY/N1obreS9ZL+GgHK/dL9JhOBASyykdQHcg=;
	b=g5RXsM7TAdpYlG51/3T3ILdZsd7OaCJ1NtAkmIJzILoaJUpKe18JxTI6W2j6fYjtsGBo
	 q3WHlShmlG/5u+enpSqaRLtH7O5fK8dkBKv06V83Vo+6DaEWiazFZRyKToV6B7gVK75bb
	 vqC5LcXwDykDGOnNNMz/dQj2mFVivpvkXXdOjwFGQqTUMkkmW4FZdvWzn+c6KXHXToX0F
	 DTe6nbRWgwpJDSrPnND2zqoRMmDy/qH3JxxzCMqcDH05LvEk55C+Ehp2PNFXF/SHr3+AO
	 ceC8Lo3ztFcwWh5sipA78vaQrI5UHxiZPzQrIRSQtqSLYKDLeT5ia91OEAjQuHCrdtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gcq+FhMC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012013.outbound.protection.outlook.com [40.93.195.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21992606A333;
	Sun, 29 Nov 2026 12:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21992606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gcq+FhMC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PGbwXjO8v9EVUL4FBYar9qJ0LKjVIH15LDr2kgZ1YvcJu82G1IYlgtNK8+rK/TpPzi+fLRhcvv8cEe46/CTho6e5sSHdqa/9DlCUJb0VCwTjgyKu2XcpglMyiUh7MFBNdInH8fdbQd33qJpXg3gjjyaUCzk4Eosn73MsfsTwIBmuaqU74Y60oF3/WJpBLRan8/hvn60EkH4pVTW1zqkZUm8pEEfFF7Lt0FEtdYfBoLaZ3qsMMyC6UIdbYaxCVch42AcjS5jUB66HroObS0r2DOaSmzNhsJGqOsLKvcnF869dG4g1JtF2C97DjnsAGNS/ZUcnLxVt5cxvQYd9nvWcsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eM9iLLIzY/N1obreS9ZL+GgHK/dL9JhOBASyykdQHcg=;
 b=Tpb2F98uIYjY01jdOxr0w1tmY0Xx0d41mqOFqubnZVBvD6CSn6U8sVSSd09lKXuzUXr+SrXoR/0EELWdVYtnrS8VH03ILlEPe0ZKgY0ZMUW9V6WC8aYbbPQ+UQZHcx4kkbWrvUvKOJfJqnuXn3YXsOAXWKV73cfhbxlqA+HlQBQy7c1QxTh0LYLFrQR+k1/s1sDzh6BWZHFeVd4mYWTLk8RObbch67FjRhBMqZC6RQYLvnk3pktpsWS4qvZe0zskG5E0Loa6ZugLBsTQ4coWClbMTtrtqFYUeFjod1SYxIa/SmFrX/GMhyY1U0Avw9NvYV/FOkMpC0GCOxL9fZmOtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eM9iLLIzY/N1obreS9ZL+GgHK/dL9JhOBASyykdQHcg=;
 b=Gcq+FhMCY84juZzd7zrCpgVvCqYsg+iVVbO7VhC7mDMkh/WRSjVPzWcVdn18K6ZXOBZh60lSJyDzd4Q0kjh0C3qhwLXE4z5nEpHz5bl9k5peB73STOyVKtnKb6OWHv5dBy78VwVP05vZgCWye4inF6rHjoaRPyx+mSD+WCLBUOpG+WNMP19+9I3C3OLMb4m7A5ME9e88SV6bh+FedFLz7rDRt7wdj7AR5QiRon8ylEqDJjTPPyKop0B6KtwbH/p7bHkaPvw1jEFBbKyJTTh6Tr35rRYo8iFRqjjRFhiEDyoaoMkQKxNnIo/Vm2JeRTf0Tu5ym7ttEaFWo7t3VnUbzA==
Received: from SJ0PR03CA0297.namprd03.prod.outlook.com (2603:10b6:a03:39e::32)
 by CH2PR12MB4248.namprd12.prod.outlook.com (2603:10b6:610:7a::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 12:04:28 +0000
Received: from SJ1PEPF000037A7.namprd04.prod.outlook.com
 (2603:10b6:a03:39e:cafe::a1) by SJ0PR03CA0297.outlook.office365.com
 (2603:10b6:a03:39e::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 12:04:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 SJ1PEPF000037A7.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 12:04:28 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 04:04:18 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 04:04:17 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com
 (10.126.190.182) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 04:04:11 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>, Willem de Bruijn <willemb@google.com>
CC: Aleksandr Loktionov <aleksandr.loktionov@intel.com>, Andrea Parri
	<parri.andrea@gmail.com>, Boris Pismenny <borisp@nvidia.com>, Carolina Jubran
	<cjubran@nvidia.com>, Changyul Lee <lcy8047@gmail.com>, Cosmin Ratiu
	<cratiu@nvidia.com>, Daniel Zahka <daniel.zahka@gmail.com>, Dave Miller
	<davem@davem-thinkpadp1gen8.ibmlond.csb>, Doruk Tan Ozturk <doruk@0sec.ai>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>, "Jianbo
 Liu" <jianbol@nvidia.com>, Joas Antonio dos Santos
	<joasantonio108@gmail.com>, Leon Romanovsky <leon@kernel.org>, open list
	<linux-kernel@vger.kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, "Patrisious Haddad" <phaddad@nvidia.com>, Ralf Lici
	<ralf@mandelbit.com>, Saeed Mahameed <saeedm@nvidia.com>, Simon Horman
	<horms@kernel.org>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V5 1/7] net/mlx5e: Generalize TC <-> IPsec mutual exclusion
Date: Sun, 29 Nov 2026 14:03:25 +0200
Message-ID: <20261129120331.1910180-2-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261129120331.1910180-1-tariqt@nvidia.com>
References: <20261129120331.1910180-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037A7:EE_|CH2PR12MB4248:EE_
X-MS-Office365-Filtering-Correlation-Id: 46e7094a-f556-4463-45ba-08df4e10eb15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|23010399003|1800799024|6133799003|22082099003|18002099003|3023799007|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261021135927099003|261009223027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	wo3xO1by/B2GCNQnwxyrm5CYWOwqdtl6H95WxrGesvnNyGzlE7A3SnHL32XRFj2ndCRgR8FdDGXKBM/LbvPCszl3X4daFi2y7ed/0VIjPQJ0nbwj2mxBthxwD0JnGRKbm4KREdDcAujStq3wEHCyiYlTME/tbV7GIznQqA69gG47KPTyynVGT2H87AeN7bEXlkGeN09bqzswOS6lHPROrNYhPxMplvXVvaQCLUpTcP8Ua3NjpI5pcSGD/8a0Kicsl25IStC4k+WwP09U2nsGy88p/mzXuuMzDf9cmvgsQLGffFO4n3Vy3Udenkq334kJGY1Y2P4N6CWfMO7rl95/59l+57U9H7i8H49fX6nFjDfN4joMzWx7ID3+ovGxJ1hjQ+f208JYJywiWfe+xulVoDSkhNXIuku+Q7vf2eE7wz3Lwux7UnwnGl2UQedeey44XM+06kSELaAbzoPwSHTi9qCSMkPzrjAoE8tc3ISY+1Dg4jlIilZNFyfulTywyubR3SDThYvLHIv19AEPYhO7N3CgPXa8T/pldXQtLZNBNvapWBVS5smCiuNqTldbpMT7IoLRggyYpmEAaUVJ8X0dv4DApVL8yFjWJ0JEktoDShV85fZ1wDfwbZS0nzpA+abV3Mh2ayLdmG6+TwZ35rcXl+DYE7UA8pJ+rrxd4YQ51vIgbkQHcKPwLQQvWxUVJQ/upQQoLehRUBNDm7IbxUev/A==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(23010399003)(1800799024)(6133799003)(22082099003)(18002099003)(3023799007)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261021135927099003)(261009223027099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lZABrG28zyQFoPDFjjXL1z/aynRZpD8IjKL/76sq4Qr+t1hzc7XWm1mSD+PpB3bIoM3+V0vf8DN7FNqF7BN+g2btlFST4iOSARaKbpie6ozpsRWroDzHjTyEMOMjy7/hZsOqYK8Nlvh2m9GjwDFGkU+atNxmqsNioPESXkME8nORLbHroDQE9X9Sbsgr1PV1r5v4vgn7Zv+WoP/0866KiUooWbv8XyJMli1sFYu89/22YmJtzqjaIX8rTWnTkWxBnrzmKYrWzKaEPOK5cBNyTIc648KLCtC3GxfFuwq4bW0L6s/KdsJiZRuT237fYuSzFs9ST2oDcWJ/LXMQr6G35GxCRfGfCV6Qy2cCBo+/pQKZ/bx9zPpygq1MApYh9Jv43x8ul3WkCSo9iIMzcpIi9C0BJ2uG57l6EE8PkQDY81wEh+oENMzBDfv2Egp5K+9V
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 12:04:28.0114
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 46e7094a-f556-4463-45ba-08df4e10eb15
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037A7.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4248

From: Cosmin Ratiu <cratiu@nvidia.com>

There is a mechanism to mutually exclude TC offload and IPsec offload
from the same interface (commit [1]) due to ordering issues between SW
and HW paths.

TC offload makes use of flow_tag to carry the tc mark (even when 0).
Upcoming changes to accel protocols will make use of flow_tag to carry
the protocol marker. As the flow_tag cannot be partially modified by a
steering rule, the last rule setting the flow_tag will overwrite any
previous ones.

This means that TC offload will not be able to coexist with any of
the currently implemented accel protocols (IPsec, MACsec, PSP).

Generalize the TC <-> IPsec mutual exclusion mechanism to be usable by
more accel protocols:
- move the existing mlx5e_ipsec_{,un}block_tc_offload functions to
  en_accel.h, rename them to mlx5e_accel_{,un}block_tc_offload.
- rename the mdev counter from num_block_ipsec to num_block_accel.
- rename is_tc_ipsec_order_check_needed -> is_tc_accel_check_needed
  and make it not bail out when IPsec isn't configured.

Follow-up patches will wire PSP and MACsec with this mutual exclusion.

[1] commit c8e350e62fc5 ("net/mlx5e: Make TC and IPsec offloads mutually
exclusive on a netdev")

Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../mellanox/mlx5/core/en_accel/en_accel.h    | 22 ++++++++++++
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 35 ++++---------------
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 35 ++++++++++---------
 include/linux/mlx5/driver.h                   |  4 ++-
 4 files changed, 51 insertions(+), 45 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
index 554c225f7376..799e67d746a3 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/en_accel.h
@@ -225,6 +225,28 @@ mlx5e_accel_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
 	       mlx5e_ktls_shampo_can_merge(skb, cqe);
 }
 
+static inline int mlx5e_accel_block_tc_offload(struct mlx5_core_dev *mdev)
+{
+	int ret = 0;
+
+	spin_lock_bh(&mdev->offload_block.lock);
+	if (mdev->offload_block.num_block_accel)
+		ret = -EBUSY;
+	else
+		mdev->offload_block.num_block_tc++;
+	spin_unlock_bh(&mdev->offload_block.lock);
+
+	return ret;
+}
+
+static inline void mlx5e_accel_unblock_tc_offload(struct mlx5_core_dev *mdev)
+{
+	spin_lock_bh(&mdev->offload_block.lock);
+	if (!WARN_ON_ONCE(!mdev->offload_block.num_block_tc))
+		mdev->offload_block.num_block_tc--;
+	spin_unlock_bh(&mdev->offload_block.lock);
+}
+
 static inline int mlx5e_accel_init_rx(struct mlx5e_priv *priv)
 {
 	return mlx5e_ktls_init_rx(priv);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 1f0ed8ab75d5..468ea6f8ed5e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -4,6 +4,7 @@
 #include <linux/netdevice.h>
 #include "en.h"
 #include "en/fs.h"
+#include "en_accel/en_accel.h"
 #include "eswitch.h"
 #include "ipsec.h"
 #include "fs_core.h"
@@ -2587,34 +2588,12 @@ void mlx5e_accel_ipsec_fs_read_stats(struct mlx5e_priv *priv, void *ipsec_stats)
 	}
 }
 
-static int mlx5e_ipsec_block_tc_offload(struct mlx5_core_dev *mdev)
-{
-	int ret = 0;
-
-	spin_lock_bh(&mdev->offload_block.lock);
-	if (mdev->offload_block.num_block_ipsec)
-		ret = -EBUSY;
-	else
-		mdev->offload_block.num_block_tc++;
-	spin_unlock_bh(&mdev->offload_block.lock);
-
-	return ret;
-}
-
-static void mlx5e_ipsec_unblock_tc_offload(struct mlx5_core_dev *mdev)
-{
-	spin_lock_bh(&mdev->offload_block.lock);
-	if (!WARN_ON_ONCE(!mdev->offload_block.num_block_tc))
-		mdev->offload_block.num_block_tc--;
-	spin_unlock_bh(&mdev->offload_block.lock);
-}
-
 int mlx5e_accel_ipsec_fs_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 {
 	int err;
 
 	if (sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET) {
-		err = mlx5e_ipsec_block_tc_offload(sa_entry->ipsec->mdev);
+		err = mlx5e_accel_block_tc_offload(sa_entry->ipsec->mdev);
 		if (err)
 			return err;
 	}
@@ -2631,7 +2610,7 @@ int mlx5e_accel_ipsec_fs_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 
 err_out:
 	if (sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET)
-		mlx5e_ipsec_unblock_tc_offload(sa_entry->ipsec->mdev);
+		mlx5e_accel_unblock_tc_offload(sa_entry->ipsec->mdev);
 	return err;
 }
 
@@ -2646,7 +2625,7 @@ void mlx5e_accel_ipsec_fs_del_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 		mlx5_packet_reformat_dealloc(mdev, ipsec_rule->pkt_reformat);
 
 	if (sa_entry->attrs.type == XFRM_DEV_OFFLOAD_PACKET)
-		mlx5e_ipsec_unblock_tc_offload(mdev);
+		mlx5e_accel_unblock_tc_offload(mdev);
 
 	if (sa_entry->attrs.dir == XFRM_DEV_OFFLOAD_OUT) {
 		tx_ft_put(sa_entry->ipsec, sa_entry->attrs.type);
@@ -2680,7 +2659,7 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 {
 	int err;
 
-	err = mlx5e_ipsec_block_tc_offload(pol_entry->ipsec->mdev);
+	err = mlx5e_accel_block_tc_offload(pol_entry->ipsec->mdev);
 	if (err)
 		return err;
 
@@ -2695,7 +2674,7 @@ int mlx5e_accel_ipsec_fs_add_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 	return 0;
 
 err_out:
-	mlx5e_ipsec_unblock_tc_offload(pol_entry->ipsec->mdev);
+	mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev);
 	return err;
 }
 
@@ -2706,7 +2685,7 @@ void mlx5e_accel_ipsec_fs_del_pol(struct mlx5e_ipsec_pol_entry *pol_entry)
 
 	mlx5_del_flow_rules(ipsec_rule->rule);
 
-	mlx5e_ipsec_unblock_tc_offload(pol_entry->ipsec->mdev);
+	mlx5e_accel_unblock_tc_offload(pol_entry->ipsec->mdev);
 
 	if (pol_entry->attrs.dir == XFRM_DEV_OFFLOAD_IN) {
 		rx_ft_put_policy(pol_entry->ipsec,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 615af3acdb9e..03bade86c38c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -4821,14 +4821,15 @@ static bool is_flow_rule_duplicate_allowed(struct net_device *dev,
 	return netif_is_lag_port(dev) && rpriv && rpriv->rep->vport != MLX5_VPORT_UPLINK;
 }
 
-/* As IPsec and TC order is not aligned between software and hardware-offload,
- * either IPsec offload or TC offload, not both, is allowed for a specific interface.
+/* TC offload and accel protocols can overwrite each other's flow_tag with
+ * steering rules in NIC steering and they cannot simultaneously operate on the
+ * same interface.
+ * Additionally, as IPsec and TC order is not aligned between software and
+ * hardware-offload, only one is allowed for a specific interface.
  */
-static bool is_tc_ipsec_order_check_needed(struct net_device *filter, struct mlx5e_priv *priv)
+static bool is_tc_accel_check_needed(struct net_device *filter,
+				     struct mlx5e_priv *priv)
 {
-	if (!IS_ENABLED(CONFIG_MLX5_EN_IPSEC))
-		return false;
-
 	if (filter != priv->netdev)
 		return false;
 
@@ -4838,32 +4839,34 @@ static bool is_tc_ipsec_order_check_needed(struct net_device *filter, struct mlx
 	return true;
 }
 
-static int mlx5e_tc_block_ipsec_offload(struct net_device *filter, struct mlx5e_priv *priv)
+static int mlx5e_tc_block_accel_offload(struct net_device *filter,
+					struct mlx5e_priv *priv)
 {
 	struct mlx5_core_dev *mdev = priv->mdev;
 	int ret = 0;
 
-	if (!is_tc_ipsec_order_check_needed(filter, priv))
+	if (!is_tc_accel_check_needed(filter, priv))
 		return 0;
 
 	spin_lock_bh(&mdev->offload_block.lock);
 	if (mdev->offload_block.num_block_tc)
 		ret = -EBUSY;
 	else
-		mdev->offload_block.num_block_ipsec++;
+		mdev->offload_block.num_block_accel++;
 	spin_unlock_bh(&mdev->offload_block.lock);
 
 	return ret;
 }
 
-static void mlx5e_tc_unblock_ipsec_offload(struct net_device *filter, struct mlx5e_priv *priv)
+static void mlx5e_tc_unblock_accel_offload(struct net_device *filter,
+					   struct mlx5e_priv *priv)
 {
-	if (!is_tc_ipsec_order_check_needed(filter, priv))
+	if (!is_tc_accel_check_needed(filter, priv))
 		return;
 
 	spin_lock_bh(&priv->mdev->offload_block.lock);
-	if (!WARN_ON_ONCE(!priv->mdev->offload_block.num_block_ipsec))
-		priv->mdev->offload_block.num_block_ipsec--;
+	if (!WARN_ON_ONCE(!priv->mdev->offload_block.num_block_accel))
+		priv->mdev->offload_block.num_block_accel--;
 	spin_unlock_bh(&priv->mdev->offload_block.lock);
 }
 
@@ -4879,7 +4882,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	if (!mlx5_esw_hold(priv->mdev))
 		return -EBUSY;
 
-	err = mlx5e_tc_block_ipsec_offload(dev, priv);
+	err = mlx5e_tc_block_accel_offload(dev, priv);
 	if (err)
 		goto esw_release;
 
@@ -4928,7 +4931,7 @@ int mlx5e_configure_flower(struct net_device *dev, struct mlx5e_priv *priv,
 err_free:
 	mlx5e_flow_put(priv, flow);
 out:
-	mlx5e_tc_unblock_ipsec_offload(dev, priv);
+	mlx5e_tc_unblock_accel_offload(dev, priv);
 	mlx5_esw_put(priv->mdev);
 esw_release:
 	mlx5_esw_release(priv->mdev);
@@ -4971,7 +4974,7 @@ int mlx5e_delete_flower(struct net_device *dev, struct mlx5e_priv *priv,
 	trace_mlx5e_delete_flower(f);
 	mlx5e_flow_put(priv, flow);
 
-	mlx5e_tc_unblock_ipsec_offload(dev, priv);
+	mlx5e_tc_unblock_accel_offload(dev, priv);
 	mlx5_esw_put(priv->mdev);
 	return 0;
 
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index b6efc01a8e36..5e934ac18cc0 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -790,8 +790,10 @@ struct mlx5_core_dev {
 	struct {
 		/* Protects the fields below. */
 		spinlock_t lock;
+		/* Counts accel users/rules which block TC. */
 		u64 num_block_tc;
-		u64 num_block_ipsec;
+		/* Counts TC flows which block accel protocols. */
+		u64 num_block_accel;
 	} offload_block;
 #ifdef CONFIG_MLX5_MACSEC
 	struct mlx5_macsec_fs *macsec_fs;
-- 
2.44.0

