Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274749;
	b=sIhN5DQC3YRZQ60hU0XcjCy3ywqIQ8vYyGax2OUSGf7G9Sg7HEFlBREXxqcHsBs298Ds
	 jmzAM4mR2qRM1qQiM90O/iCAUOkXjDawSxVlGdzAyJbapCjzM8uG1O3A9xMx6EYv3c0Uu
	 ID3+FfYiY2wTKTq0w3BEun0dVF75UG3iaJD+uBQ481Qtk7R7AQZ+g8xRhwLYlXl5EzOmp
	 Ef2vqDZ5y1aIcTFX9bP8DRltGXOyPbxbTy0KPCAKx7Nv3lJ1i3WPml4Sk8uReaTP4fG3W
	 pEKMNVtoS9cJBInYK/YjZcmgLb36Vqt1RZEOsTmhTs9G2Yh2cjvga4BpnZ3rqNxs9QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274749;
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
	bh=KuraETfUwHnSM7YiLMuie0FnP8Tcfo+vgwyVWfVv8jE=;
	b=x/Zo5K3YYRtwhq2imBHeoJnXgI1Zig8X8HiGgDGMhp9kA3WLapaStIrvtWz5FnDmPNCB
	 9AIcQliv48mVanMjPuPo7U5GJQGx8GZbE/721nwLli+un4lI8H6uPpg8tzM37yWDvjaGE
	 U+4TaHKgDrD8+K61leTo0/pFoKRYW0m+4X5HLeJYQ1CxL5OfIFSX3RgGgDJSytapJJzH1
	 0DZoemekQdF1zNDJYJDmRTDeoKx5UEr1decItYkbFA/kp1MdVHgtItIzMuMzWzVZcG+lO
	 Wo93zOmbIKUyPn5ctbS49UwsDQhv/aobMvYw4+yAio+XnruRzqkc7AfgYUPVZCsP3hQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q658h5hD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.54
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012054.outbound.protection.outlook.com [52.101.43.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E9B606A338;
	Mon, 14 Dec 2026 18:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E9B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q658h5hD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HIu8kz+wzggDeEQ9ya1ukrIvzun5CrsmIipBQtpiZag4uFdHRGKud+YbgUZT7lEsaxDaBqFUhtGl6vEfmuo+F7JRQg0CcDasMY+uAmOzEjRJgx4ebWKWz1e29Z28q1r0g9FJSR1/oCDdzpPydwOwb57veaODqWN21AZek6InxS83dcpNLaIiz2nPcy5sIU3AjlCqZ2FI/5CVBTtpSMkkggAA57URM+8Ula2OesBauCoS126dpEHbpn5BtWWkgT3Nw6jpEtS1Tg/hWeXdCYYFTBKCbO4Syw+qaW68vzAxb568v+LJH5rlrOBQ0fjXc+ZveHwQEcn625+dsZca3wwa2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KuraETfUwHnSM7YiLMuie0FnP8Tcfo+vgwyVWfVv8jE=;
 b=ZwLpo23TiYAJrhVA9a6FJOeJDzEjTiy5Xa1uTo1Iq6n4ine4P+ONscAKusa1R3GKXxKMjbKyzluz6fHupf3KFsOtXyUHk6w5gxBkutPJItBdhFDgiACEISzlhBAePG2ydR5As/nZSzJ1n6VspzVxUP1tsEzVFnCc7cUhd3Zwe616mHQ4yUlDUShu1x4xN6zMQQYQDYJHwWw2zQqipsVdOn7ZJBTDMG8X6WuLbPl2fNNuRujNAhHtGcdKSGjSDPamqD/aEVtmKwQCHrR6nQKQKoKCKNKBUI2Cbrg6KWeCskQkpOpINOaRwgyuJ6oEkx8oiZJTQ7yx2O8rmMg08QyMSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KuraETfUwHnSM7YiLMuie0FnP8Tcfo+vgwyVWfVv8jE=;
 b=q658h5hDnXd683YAlzz1eSBvXPSCKa8pIA+yKOGNNFJgQWeCaTrKF4YauQraGBYmx+byIb1XBg/RGRx+ktenxZ5DwKQfw43IH6A6rhHkoPr+Ukj4JZRpsnUEn000tNZsBiBkqUEwv9ZFuu4xTRge5oIrn8EpYMflogvyIugUftp9p7NGH29QBU2b921LkmN8jnPFQJd09rWw7In6FV69Vtm3Wu3Q8p2dt8ATNP/jkriluuqVbTxg9RAY2DabrVAky4rvM+/D79igFSmFq3VPpsIGb4Q/IvzgGApdb+TwjcjNLJHFL6M+JXjlH6bZ5yk39sX+BEsuS4jCkSHiZZLZjA==
Received: from BN9PR03CA0805.namprd03.prod.outlook.com (2603:10b6:408:13f::30)
 by CH3PR12MB8903.namprd12.prod.outlook.com (2603:10b6:610:17a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 18:58:57 +0000
Received: from BN1PEPF0001854B.namprd05.prod.outlook.com
 (2603:10b6:408:13f:cafe::6e) by BN9PR03CA0805.outlook.office365.com
 (2603:10b6:408:13f::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 18:58:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 BN1PEPF0001854B.mail.protection.outlook.com (10.167.248.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 18:58:57 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:27 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 10:58:26 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.6)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 10:58:22 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, <linux-rdma@vger.kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Shay Drory
	<shayd@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next 3/4] net/mlx5: SD, derive pf_num from the SD devcom index
Date: Mon, 14 Dec 2026 20:57:37 +0200
Message-ID: <20261214185738.523873-4-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261214185738.523873-1-tariqt@nvidia.com>
References: <20261214185738.523873-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: BN1PEPF0001854B:EE_|CH3PR12MB8903:EE_
X-MS-Office365-Filtering-Correlation-Id: 456a52a9-aefe-42a2-d6b3-08df5a144e92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|56012099006|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	aRq/1lRtqzuNPlKLMUdH9l2d6xZalRuhwAEIai7yCUpx9ek1koBXjSuYQCv4lPaSZhpKMLpjP6pfa3J73P6LAX2JlAGkXV7Co+9tJ/nAJOO6wEjO062JkGjS/8aSZhsCeKl9x2iDwi9s6vlKffW7VgpAgRlKfeYz/1sZEu85Ex/2yKpB11SYUkeHTzLz377oK8+WE/XND+X1hGMgW46ItHmuCew77ApN4lAFEIGXZFe8uurqhgcHcGn26U8HbFmU5t800nlpz6omUB1WQiO2Lj5W0j7sCwLdOUuttsG0Rl568DZE2vkpS1P59E2s/RbU0w79eidyDkIzkZkyWm2LGscy3UFxVJweUqaHMp5I44tgsq/0oD+67zzhrTCDDNFkKmlOrv17B3l/Lr3UeUUQJHdu7e1XkJgSooTu9Z1xSBNFEz08SXKgHDRZ33IxssE0h8a/EXcc0tTyzoC4PZ2KxXgFF7izm89pLLpaOplstraJcSg8AHtEQWWdduQ1spZYitzVOLiYmlO3dgA9n01jMojrc7vb50zuQQMklpNQRCClUShF0yqUyxsfjksViqxJZ54ZZPRgSiu7uwViABsrCDZ+CSC/GG5lsAqeB0xl7aeiIgZZ5hBpffD3qnasG1wFonf9ex97w0pmbzlt48BArUJ1bQemGJIuSFik0WNUgmnaI9TVd3y/jG9RA+qU3RFu/Jg199q9xSBcp3sVOVISOw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wCtQO024IQGFRjUxbdISW7xwDThZ+4zBAtFL/Cp3WBXaOp6YBH3MTLL2hOO+OnBNtWKPnTDgUKGsU4WAbEWMvlKFzEuOZtrC9NXCY1bTFG6x14OGpRuneCXGjbkfOAOwSHTs1RalM6RRDYLx4w1ZOjRkubxmjxqU+/OeS4CLr/+BvI8YL1Cb0ytA0FMo/LyH7wDxvueQB5ILaBIre0OQGM3oHtNxhjK5Eai7Si2YjN0zs8lPHohISMpLPSGiWdJFYDlPLpYffXYGETZn6daP7S8vh0HJ0/DvMv3vlE/3TNoAuwX78w3CVKeTnHqL7GYn8vYap7wl+wB6DMz0P0Bxw5hOBqcrQAtc3GbIeWeCYo0ZM+BhQQz8V1nP35qRWE/Z/ZcE9K35KMZd7XbD10pTcrLzyVgZ2VyzjdViAcOUu/4HWkWyb5mRA0ctyp0ooMvO
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:58:57.2252
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 456a52a9-aefe-42a2-d6b3-08df5a144e92
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN1PEPF0001854B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8903

From: Shay Drory <shayd@nvidia.com>

mlx5_sd_pf_num_get() gives an SD device the pf_num
dev_index * group_size + position in the group. The position is known
only once the SD group is ready, and reading it requires holding the SD
devcom for write.

The strides also mix. Non-SD devices use dev_index as is. On BlueField-4
Socket-Direct with HIDE_SECOND_PORT, port 1 has a two-PF SD group and
port 2 a single PF. The SD secondary gets pf_num 0 * 2 + 1 = 1, and so
does the single PF. Once MPESW shares one FDB, vports of both devices
get identical metadata.

Have devcom give every member of a component the lowest free index when
it registers, and keep it until the member unregisters. SD uses it as
the position in the group, so pf_num is valid from SD registration on,
and reading it needs no lock.

FW reports a PF like the one on port 2 as part of an SD group of size 1.
Record it from the SD group query in SD init, and give it the SD stride
too, so its pf_num doesn't collide with the SD devices' pf_nums. PFs
which are not configured in an SD group keep their pf_num unchanged.

Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../ethernet/mellanox/mlx5/core/lib/devcom.c  | 19 +++++++++++++++++++
 .../ethernet/mellanox/mlx5/core/lib/devcom.h  |  1 +
 .../net/ethernet/mellanox/mlx5/core/lib/sd.c  | 19 ++++++++-----------
 include/linux/mlx5/driver.h                   |  1 +
 4 files changed, 29 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
index aed9e2a74162..8a51fb76ab16 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.c
@@ -41,6 +41,7 @@ struct mlx5_devcom_comp {
 	bool ready;
 	struct rw_semaphore sem;
 	struct lock_class_key lock_key;
+	struct ida index_ida;
 };
 
 struct mlx5_devcom_comp_dev {
@@ -48,6 +49,7 @@ struct mlx5_devcom_comp_dev {
 	struct mlx5_devcom_comp *comp;
 	struct mlx5_devcom_dev *devc;
 	void __rcu *data;
+	int index;
 };
 
 static bool devcom_dev_exists(struct mlx5_core_dev *dev)
@@ -137,6 +139,7 @@ mlx5_devcom_comp_alloc(u64 id, const struct mlx5_devcom_match_attr *attr,
 	lockdep_set_class(&comp->sem, &comp->lock_key);
 	kref_init(&comp->ref);
 	INIT_LIST_HEAD(&comp->comp_dev_list_head);
+	ida_init(&comp->index_ida);
 
 	return comp;
 }
@@ -150,6 +153,7 @@ mlx5_devcom_comp_release(struct kref *ref)
 	list_del(&comp->comp_list);
 	mutex_unlock(&comp_list_lock);
 	lockdep_unregister_key(&comp->lock_key);
+	ida_destroy(&comp->index_ida);
 	kfree(comp);
 }
 
@@ -164,6 +168,12 @@ devcom_alloc_comp_dev(struct mlx5_devcom_dev *devc,
 	if (!devcom)
 		return NULL;
 
+	devcom->index = ida_alloc(&comp->index_ida, GFP_KERNEL);
+	if (devcom->index < 0) {
+		kfree(devcom);
+		return NULL;
+	}
+
 	kref_get(&devc->ref);
 	devcom->devc = devc;
 	devcom->comp = comp;
@@ -187,6 +197,7 @@ devcom_free_comp_dev(struct mlx5_devcom_comp_dev *devcom)
 	WRITE_ONCE(comp->nr_devs, comp->nr_devs - 1);
 	up_write(&comp->sem);
 
+	ida_free(&comp->index_ida, devcom->index);
 	kref_put(&devcom->devc->ref, mlx5_devcom_dev_release);
 	kfree(devcom);
 	kref_put(&comp->ref, mlx5_devcom_comp_release);
@@ -290,6 +301,14 @@ int mlx5_devcom_comp_get_size(struct mlx5_devcom_comp_dev *devcom)
 	return READ_ONCE(comp->nr_devs);
 }
 
+int mlx5_devcom_comp_get_index(struct mlx5_devcom_comp_dev *devcom)
+{
+	if (!devcom)
+		return -ENODEV;
+
+	return devcom->index;
+}
+
 int mlx5_devcom_locked_send_event(struct mlx5_devcom_comp_dev *devcom,
 				  int event, int rollback_event,
 				  void *event_data)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h
index 94b0fe20cc26..a40220306774 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/devcom.h
@@ -55,6 +55,7 @@ int mlx5_devcom_send_event(struct mlx5_devcom_comp_dev *devcom,
 			   int event, int rollback_event,
 			   void *event_data);
 int mlx5_devcom_comp_get_size(struct mlx5_devcom_comp_dev *devcom);
+int mlx5_devcom_comp_get_index(struct mlx5_devcom_comp_dev *devcom);
 
 void mlx5_devcom_comp_set_ready(struct mlx5_devcom_comp_dev *devcom, bool ready);
 bool mlx5_devcom_comp_is_ready(struct mlx5_devcom_comp_dev *devcom);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
index 37e2a05fac23..76424cb767d1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
@@ -95,21 +95,16 @@ int mlx5_sd_pf_num_get(struct mlx5_core_dev *dev)
 {
 	struct mlx5_sd *sd = mlx5_get_sd(dev);
 	int pf_num = mlx5_get_dev_index(dev);
-	struct mlx5_core_dev *pos;
-	int i;
+	int idx;
 
 	if (!sd)
-		return pf_num;
+		return dev->sd_single ? pf_num * MLX5_SD_MAX_GROUP_SZ : pf_num;
 
-	mlx5_devcom_comp_assert_locked(sd->devcom);
-	if (!mlx5_devcom_comp_is_ready(sd->devcom))
-		return -ENODEV;
-
-	mlx5_sd_for_each_dev(i, mlx5_sd_get_primary(dev), pos)
-		if (pos == dev)
-			break;
+	idx = mlx5_devcom_comp_get_index(sd->devcom);
+	if (idx < 0 || idx >= sd->group_size)
+		return -EINVAL;
 
-	return pf_num * sd->group_size + i;
+	return pf_num * MLX5_SD_MAX_GROUP_SZ + idx;
 }
 
 struct mlx5_core_dev *
@@ -259,6 +254,7 @@ static int sd_init(struct mlx5_core_dev *dev)
 	if (err)
 		return err;
 
+	dev->sd_single = sd_group && group_size == 1;
 	if (!sd_group || group_size < MLX5_SD_MIN_GROUP_SZ)
 		return 0;
 
@@ -883,6 +879,7 @@ void mlx5_sd_cleanup(struct mlx5_core_dev *dev)
 	struct mlx5_sd *primary_sd;
 	int i;
 
+	dev->sd_single = false;
 	if (!sd)
 		return;
 
diff --git a/include/linux/mlx5/driver.h b/include/linux/mlx5/driver.h
index 5e934ac18cc0..6810bdbc85b5 100644
--- a/include/linux/mlx5/driver.h
+++ b/include/linux/mlx5/driver.h
@@ -802,6 +802,7 @@ struct mlx5_core_dev {
 #endif
 	u64 num_ipsec_offloads;
 	struct mlx5_sd          *sd;
+	u8			sd_single:1;
 	enum mlx5_wc_state wc_state;
 	/* sync write combining state */
 	struct mutex wc_state_lock;
-- 
2.44.0

