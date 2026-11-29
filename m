Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795965948;
	b=jT64Yp7VbQs/0Ss91pI7JplHY3AlVJa8Xa4CL8nEeD4F4SxfZs/KODsnL5WFUPBLuk52
	 UeS15zNnRH/YgXv4CfY3iCA2KwdgA8VPRvEjIKSvGm71Fz4e0dGL55QR11+qMbLPBoNQ5
	 Me+Yo01acH+QZByoF6Xusn8B28FxprTcBlJEJM1KYP+1HYh5VyOBfNnniJ3vwS+PvsenU
	 1DojEXxL7R3UWWCXArp8HMVwHzawvP1Z9qWAsUAnhrySZcGcO7B+Q8ZfRbxz5z187ubYk
	 MwE6S0dIRiLZFOrvoFgXjtZMw/LlGliOuATGuc0KDUAKG0fZWCY5rA0VW0SzX+oM0WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965948;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-NV-OnPremToCloud:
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
	bh=ONmucdfjBjLmengY2Oiz22ocYRAdgsxnY/oDNeSNZQM=;
	b=2lwtc59Em++Vokiy0vBrHCIO7ZUf5C/oJ/jGjPS3uJWRSDg/rlPc8/j5Xw++d8yCHF6J
	 tOWmVfhQT2Y4pTdeRaHFBFyGVwbnm/fa4UHGKc14VSio0y/5472Y69VxfVLPXUgGWFdmm
	 8EbJ6RdyosttV0IW7ZYBV61eUBWk/2Po9qIgQ0D9BiZzPnQ5Vl8VJXUn+F+qGDAqc6Bb7
	 /HEOtAtip/rS8asdb2UF0ubTVaHV0ZXT8rWq/vPHMH3L4HNzJtvLKgI1SfTqikX5Tc/KO
	 oOvCV6Qcwai3O0KsYZV5czgdxxSv33bN4FWmPU4vkE/F803EyJQXAM3JK/Z+vbmXzWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uhlF7oA8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.5
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012005.outbound.protection.outlook.com [40.107.209.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A46606A31C;
	Sun, 29 Nov 2026 15:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A46606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uhlF7oA8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fYQuWmkSvr07Eug+0NFkHa7nRun6O3kwWqBvAo/pvnnzkiVPkne8mkJB38+2IuwR4Vc1JqzyoUKT8/WmHW9k1s1AmZ2y2omLqtjf3cMzf8QlzvNYE8Ss1Dj2EgjRKWvc4vmY/wSdOdU+rBCq8g/jCgwLTw2JOLc3TIBbPxvK5UUI0Xq7g/tshu/xp+mKbsF8slEuJlv3Y7dSrpVZ1rzyVyNLxnuMTDeieaQuEVtj/MMrdix6rxE4mgwvMNo0ZX3MxV4jXectag+VtDdV3d5/DkArlFD5zvl54LxuzjVbZbPzhmqL+mepRPujxGuOnSlDVh+6djtjlAIdE49ZgS+ppw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ONmucdfjBjLmengY2Oiz22ocYRAdgsxnY/oDNeSNZQM=;
 b=w+FPR16DJ5CwZFojHLDAbHk8sTi8MBiiAasMii645rm2Cpqsxi1dOeBCcQxeypocEYCU9TRXIU7Ayd13/Z/X9bpgfhudnNUx8Vdsaq+9lO+Zxe9rnxtclKknT8ivNYZk6IiwwEowfnkqLQJ63oZ4TkWtrJvCtl1qqGZJFK6w2s1JDxUkn5ewDY1xWVcYb5XQYlcVVwvQhSgMheiRn5xepvlS3y0nZ7rPLtkUxfnt9pqG/6xpbadprzEDtm3l44zmDMi+yEyPcoMyQYWiiM+AWbgdxYQI7VcfwBHAmPX8phv94HbBRAgO+UuPHI4UGD2AW4YdywMtLWcoHW8KNvt9Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ONmucdfjBjLmengY2Oiz22ocYRAdgsxnY/oDNeSNZQM=;
 b=uhlF7oA80g9UNx4rRbLzLa2mXzuZekeFgxJKPk0Ik/BwE6UU4dOLCXn2oqzaGGa8DdxLSxwnDfxdyGCXhoZ2wqD/nFOtIv5Ey5romGkS41ywFNeYueP9BdkZeA7JJdhAGLssJZbC6gFbKzhQO/tJxwpZcSb1ddnrgh332AaXZq0uGge+VCxjMcvahhv++JIxkVu6PHMn0jUQXAqxdq1YQGOWZUUicqe7/yL7pLtACg+vzWRotZF6fCmYzGzmHbtWjRVHXP4b7Q74WI0TUxL26Jp2HUl8R7lngjfsjSqABZBEvk0AI9j5+UIOsBg/fdt4D1zQOyv3GDSi2tJGyBaT+A==
Received: from BYAPR07CA0090.namprd07.prod.outlook.com (2603:10b6:a03:60::18)
 by CH3PR12MB9394.namprd12.prod.outlook.com (2603:10b6:610:1cf::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 15:25:40 +0000
Received: from SJ5PEPF000001E8.namprd05.prod.outlook.com
 (2603:10b6:a03:60:cafe::af) by BYAPR07CA0090.outlook.office365.com
 (2603:10b6:a03:60::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 15:25:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ5PEPF000001E8.mail.protection.outlook.com (10.167.242.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 15:25:39 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:25 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 07:25:25 -0800
Received: from [192.168.122.1] (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Sun, 29
 Nov 2026 07:25:22 -0800
From: Edward Srouji <edwards@nvidia.com>
Subject: [PATCH rdma-next v2 0/3] RDMA/mlx5: Support pinned revocable
 dma-buf import
Date: Sun, 29 Nov 2026 17:25:07 +0200
Message-ID: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANNDDGsC/42NQQqDMBBFryKz7pQkatGuvEdxEZOxDmgiiQ0W8
 e4NnqDLz3///QMiBaYIz+KAQIkje5eDuhVgJu3ehGxzBiXUQ0rV4DLvNa7sHFnMA2/0MBPaRQ+
 fEUtJrRCq1WNLkBVroJH3S/+CkCF0tG/Q52riuPnwvY6TvID/PpJEgboylmRV6rqhziW2rO/GL
 9Cf5/kD6qObZNQAAAA=
X-Change-ID: 20261128-mlx5-pinned-revocable-dmabuf-31e90029af9e
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, "Sumit
 Semwal" <sumit.semwal@linaro.org>, =?utf-8?q?Christian_K=C3=B6nig?=
	<christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
CC: <linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, Edward Srouji <edwards@nvidia.com>, "Chiara
 Meiohas" <cmeiohas@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795965921; l=2772;
 i=edwards@nvidia.com; s=20251029; h=from:subject:message-id;
 bh=3fJkBx3jC6Ym2MEcrqwea69gZvl+FJM9R6IUpX5m4BI=;
 b=alFJHoMVJ3TbaMsKC1dLIbo0NJ+KdSLEs5Cq5ksIVo8LgrvoXLrbEBQMzmk1N/2KMOX0VyseI
 Wh0Zzm+ClaBChdlcxWCMoe2hSSk7o89CFZgFIMPSHhmayuPvgeyXaQF
X-Developer-Key: i=edwards@nvidia.com; a=ed25519;
 pk=VME+d2WbMZT5AY+AolKh2XIdrnXWUwwzz/XLQ3jXgDM=
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001E8:EE_|CH3PR12MB9394:EE_
X-MS-Office365-Filtering-Correlation-Id: aa70c667-5bf3-4c3a-e2c6-08df4e2d0684
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261102130727099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	Lm4MfO+91dziE0FA3PKO0etqq7cAeqF9ht4Re/zuf9JYhvkO020fCgnrH6Rw42+P6CPhbhbObm9lWzn3vciJ7mxkluq4MwC3xhBQprieybQeTlE3MruJYuKRNBwn0u6b7sgvAUkwNftqQS4UFQr7rp+116mLfSRAJOtukPwFsHFBgw/lmaRDEM+fJ6yMm+NvVU8b4djr233HrEQdNqM/lZ8cJCfW2LAjEmrCkP5hi6fgwk7N/L6A2yLrQgtpT6bgP7DMgmTPpnlrwrH5CwFcnxx9zMgj9eu41DHnoqAdFmHbXdIPFNOGweN/xWisl7wS/n4jJxDBu3kdCXPJCp3DgLs6UoaXBQmeWF2ineB+MgEIMGS0oxZqDYueaNVT2iEvlkbsMXAUnxWPG6yX36bAsEBnGyYiXrQPKMQsWH7/SMiQwbj59sSTZrLjb2ZI/gEleRfNpy1CSQ3qdWQPPMPLPUTtVE5hbn18xGQ6+FgWUkJ4bIhQdAC06UvvCoxOeggiM6krYbFvYLfV0jVOMIU4ee0vHZUlUOdcd6BqRMArvnA76Cu3e7uwuZOgz82U5AJpekcvXXZZH5Kz99tMSBtC94PD9hwZmDSi0US6l8HiA86TEDxQbnTSiRCQ86unN8ZqgvoKSgOsUgN+xLowZjLTGwTxoo2GVga0bkfswR2Jo39uU9EUEEVSMdB8lkXuB7Vb+v65TnWksfPSmv6HxI/h7Q==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261102130727099003)(261009223027099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4cRgOGSi2mQLis4DXxd2srKSHvmfOK8yHftQcz6foZNlC451xiKTKxEYRhZY1R9e83nDcmmAv4Jeu3fH4LRMAhKXLxVYp9pumLItUyVPMYgPbfeOznfJ2nDxsI33Y3DCqzWOpgtXZivB296aGpc6zu5yaeR1nqYbCYgXA97/LExLc41R2Wn+ggnRIRAnrLwUaoQIC8hNK8uD3IJh06aWRK+QVsj4RZN43HTw3yDCTy9cmr7cR/AUAiALjm+wYjaLcSO23cYSWOoMm6qrbVHbTmIGQcTjOdeO0iO+MCS+FpVCJ4JAP74j86BaLenr84DzsBUJBK7xtca2vwKz54sxz9Ary+8oWaDoCNKDYyAa434x4rrcJbq+/lqfiLTRhrOECHHowaU+JEbV3eP/hsnCKHmGcPPWdFq4oJPQVkx3TRyGH7NW0k6wopG/enSLEyey
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 15:25:39.9367
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa70c667-5bf3-4c3a-e2c6-08df4e2d0684
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001E8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9394

Today mlx5 imports every dma-buf as movable. The mkey is sized for the
worst case, one entry per PAGE_SIZE of the dma-buf, and an invalidation
zaps the mkey and relies on ODP page faults to map it again. This makes
dma-buf MRs depend on CONFIG_INFINIBAND_ON_DEMAND_PAGING, and wastes
translation entries for exporters that never move their memory, such as
when GPU or device memory is registered for peer-to-peer DMA.

Exporters of PCI BAR memory, VFIO and the uverbs dma-buf export, do not
move the memory, but they must be able to take it away on a reset or a
memory-disable. The dma-buf core supports this with pinned revocable
attachments (dma_buf_attach_revocable()), and irdma already imports
dma-bufs this way, see commit 4707bf5f6c86 ("RDMA/irdma: Add support for
revocable pinned dmabuf import").

This series adds the same support to mlx5:

- Patch 1 lets the uverbs dma-buf export accept pinned importers that
  can handle a revoke.

- Patch 2 moves the dma-buf MR init out of the ODP-only odp.c into mr.c,
  with no functional change.

- Patch 3 makes mlx5 try a pinned revocable import first. When the
  exporter grants it, the buffer cannot move, so the mkey is sized
  exactly to its mapping. Otherwise mlx5 falls back to the existing
  movable import, which is the only case that still requires ODP. On a
  revoke the mkey is disabled with a UMR, so the device stops accessing
  the buffer before the exporter takes the memory away.

Signed-off-by: Edward Srouji <edwards@nvidia.com>
---
Changes in v2:
- Rebase on top of wip/leon-for-next, adapting to the mlx5 device
  helper renames (mr_to_dev(), mr_to_mdev() returning the core device).
- The WARN_ON(!page_size) in alloc_cacheable_mr() that Sashiko reported
  on v1 is fixed separately for rdma-rc:
  https://lore.kernel.org/linux-rdma/20261129-mlx5-no-warn-page-size-v1-1-02b15ebaea8c@nvidia.com/
- Link to v1: https://lore.kernel.org/r/20261128-mlx5-pinned-revocable-dmabuf-v1-0-a4cde143a58e@nvidia.com

---
Chiara Meiohas (2):
      RDMA/uverbs: Permit dma-buf export to work with pinned importers
      RDMA/mlx5: Move dma-buf MR init out of ODP-only compilation

Yishai Hadas (1):
      RDMA/mlx5: Try pinned revocable dmabuf import by default

 drivers/infiniband/core/uverbs_std_types_dmabuf.c |  14 +-
 drivers/infiniband/hw/mlx5/mlx5_ib.h              |   7 +-
 drivers/infiniband/hw/mlx5/mr.c                   | 188 ++++++++++++++++++++--
 drivers/infiniband/hw/mlx5/odp.c                  |  59 +------
 4 files changed, 186 insertions(+), 82 deletions(-)
---
base-commit: a8671ee9bde18105775c2307bc71b0933bd24ed4
change-id: 20261128-mlx5-pinned-revocable-dmabuf-31e90029af9e

Best regards,
-- 
Edward Srouji <edwards@nvidia.com>

