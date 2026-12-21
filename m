Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797856095;
	b=OtVrGaRIkIjmL8GFKg2XXNlzAzoAOEQhhhLB5/nyXgG2ZJTYj1eKZe2UVsbUJpHiCmuq
	 1i10TA4Rmq8XhxoCz2R8392TVF78O0K/+NwZ5JjPwpJkLsvWqo+1FgiE1QAScYCiGn1VN
	 KP3RvG5RSBZeL7NfxaCkOGNFjW//QDEAlL20dCWB345HmF20BjcHUrQ7+gcyz6ODWCdEd
	 UdpzVgyc/s/LDgibFyPUlv+7bTcsG8F4VAAQgjQqmuGRgeTfLwT/ghEu6QFV79YuJpkJq
	 mCoSIcTo4y3Mt5mnyuVaFMy+w9/7P8kwWE3VnBFuiX4heKa5Ws5jEZ/yTLWeRnmf47A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856095;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=Sg1EhFP6JEwPiCLRrsgH+skl1/F/PEGgs7VCfZ1SB74=;
	b=Dcoh7x2Zqqz/P+vOeg1OEGKJT8htlfcM5j0Mb6pYcMNxvQRyyTqbmgpc17p83XDDfJus
	 RUZCqJKogwxRYotyM87a67VZeuf2PlsXUYtmFRkgum2RDwYKyCMkVELpAH1No9TlGCyqR
	 mTpLNTF2IMcAOnrLwe+KmlmW1X1Ou9Bl5THHcwyjQGlXzeS1AeoJqe96U58JrFXy/L7TK
	 RdFujPEaFUY7mUwxtZtf2PK0GXyNIAKBl5n5ibiQdXh2UeekErbrYfv8cofj7G2e0/h8r
	 Rd0ziBw1OfNP7m3GMTGP4UluORdVpeh3650NbUt1Yx51vK176WBHayNXhpPjgi6r2Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B04olphg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.53
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010053.outbound.protection.outlook.com [52.101.201.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F30606A31A;
	Mon, 21 Dec 2026 12:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B04olphg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTurmTs8xPKR1uvoNKX1ryEZ6zhAzk49BzgLcU+2+0ujz8etToFnaVPyiI4E5B8DBu0BVZugO0JFQzsdskV0gFgqfTBE9nYCLBly4yPH5kgM68mc0TRth97N4q26qt4TOR83AXBLjCfML9MewA2o6JgKK3RTx0A9VgzT+Jvtzc6Ru+QF+PM9rOegj28x6rIXMbohuAYghnvKqxNekWQBc8ZLicr6nFQ4DXiRAXdMJT6LtLTHfgU/Zlg3DBJ+wHYHd4/cXfDbeOrtwHyp/OWfBUi5QdfkBqdsZWE1QSpqjWOY/Jw6nmed+NFGrLO/POKZ7Y6nlCGd3e/sbIh1M9Lmyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sg1EhFP6JEwPiCLRrsgH+skl1/F/PEGgs7VCfZ1SB74=;
 b=CpbQ/UQvTUgq2sJCxtRRNSnBRzFWUJzU98GvQG1EbyYZVZ+802o0wPF40PI6qKjBivIxor/IQyvnHtFWNX8Kqz6NSA2ePRK2NQhLmFxGipEPUb4wwIi/9QtPARMIguDJ5gmu11xMTXHhHDC/tHY3fdGWX0STUa0Hgks6TamCAYDTnTofbJPmnM5BhCZwzvhZASGipCU7AGzkP/esA4v7hjZXNYx3H+OW0H1IVvzI12pNisdjrHcW2wF6lp42h9jFEitqUCYm6a+nemhFPu6Y2Vir/+gROJhwztjuRgY9QLK2TBtwkgFro0lAMUjFm3lbjMkZlFLI3vb9S/QAeUoEog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sg1EhFP6JEwPiCLRrsgH+skl1/F/PEGgs7VCfZ1SB74=;
 b=B04olphgUxXG5FnKYsV/fRaSAO/2FtlBLwvnyn9KkBXilLruy6Y4zbgP+uE7epEdrE81+GfmvTUFFFWyt3pmJtc+L6b4p72keWDeQxpdpBaTr9avyJ6mrXJPxu8jOSN0ez+4DA3oIQ7xXj/X/H5mBSgwO02X3yeRL3XeZAAAo4c=
Received: from DSSP221CA0008.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:3d5::14) by
 IA1PR12MB7616.namprd12.prod.outlook.com (2603:10b6:208:427::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:28:05 +0000
Received: from DS1PEPF00053453.namprd04.prod.outlook.com
 (2603:10b6:8:3d5:cafe::30) by DSSP221CA0008.outlook.office365.com
 (2603:10b6:8:3d5::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 12:28:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 DS1PEPF00053453.mail.protection.outlook.com (10.167.23.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 12:28:05 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 06:28:04 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 04:28:04 -0800
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 06:28:02 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>
Subject: [for-next v7 0/5] RDMA/ionic: Accept CQ, SQ, and RQ rings as umem attributes
Date: Mon, 21 Dec 2026 17:57:45 +0530
Message-ID: <20261221122750.2050493-1-abhijit.gangurde@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF00053453:EE_|IA1PR12MB7616:EE_
X-MS-Office365-Filtering-Correlation-Id: b9071dc1-43f2-4405-506c-08df5f5ddce8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|56012099006|11063799006|13003099007|18002099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hZaFhzxzvibT1GAlrGRHVZ6soaEBvZKSmUfXYspwfrqK3kz7hQAOdBbdxBVsUbmRj4n3XuosUFPtYXr77uT3QbxeSGIFu3KyExgteo+RGkH9eRY0tSuEFostJFvAT8UmTEgXMD9IHSIAT4uzXV2WhQ1ZYhSC2je2tN5FzDs77kV1i+F4tCy9GiCNmtpTF/9dtX3mWwttynMfyQ+JZFCVb4iprCb7TlxMJiT7TK0gRDILqSIcDkBiuoYg8+hF4+BgO8JHlm7qNgUWYdARELs0ef9sNb1EKzhq5Hu/nLfD2G2P84suFdylPAkyeFkipi9AeDchMID2dosJs3fdVrlKjHuM1e8oUQXhxrmUWkOT8bWtO6kUqTDz+EGaa92RwpeZbq/ysPNgAm9cYITrWailk/AaxEljoyCdRRLOAjizywRtP5iuRwKkIAonSTLv7/H3EY2KbaYRYdQTgYyvVSQeX8zp1cGmHZE8IZ98i3FRbrMZUHe4ze9tZPpSOGgocjrSqNACtGSvnHSh2kqA+iIqf1n4qyVER3/3b7r7OSH1aLTYqlO0Q6VY/nm1F1JfyJiPwNDWvRRndMPpIzwMc/V+tA9FoSj8W8xR1BnZ+x5SziIGotJZBiUs+s25CtvDgu660MoXvAmZhbj6Z9YfJFAXow==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(56012099006)(11063799006)(13003099007)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hRi13ck2H1OT0YegIITeWJNehAcL+oKXN/SHQiIE8rFmSGX7Tnbn4G9fSfufezM301I5B4W/duws/CkGaaERSvgDbPRLK+JbS199Dn4X0D/Se2vvRw36DyBRPXft9J7tWZBdFOk9iCXL5H/B8UUbF0a2R9MB2EfgmaeDiSfXsrbX8s4XMWruoC3C0wOhGpiV8W2k/x1A9pN2gRSqWYlWjt9i7M84YFJLh/CnhaX3uMHingMQZPfnr0hvZI3cnLRkHTcnDD3AKQh8nvc15VWLxJ1MogsyWtkTeDUqF0UchZdlPekc/eR8q0/6yuXLxP907TBzlWsETT8OEzj6XSe4Ebg6VZ3GHVt2dL696MAutiWvbmClDRp5ek53nJkAwCto+PnXvQb7id5e1gS1yWzY4DhiK0COlxdKk0CuXeGT0JrjwNPiyapMRCpW0uHTPZCR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:28:05.1968
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b9071dc1-43f2-4405-506c-08df5f5ddce8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS1PEPF00053453.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7616

Let userspace hand ionic queue rings to create_cq and create_qp as
struct ib_uverbs_buffer_desc, instead of only as a raw address in the
driver request. A ring may be a virtual address or a page-aligned
slice of a dma-buf, so several rings can share one dma-buf.

The get_context bit IONIC_CTX_CMASK_CQ_QP_BUF_UMEM tells userspace it
may send the descriptors. ionic_cq_req and ionic_qp_req are unchanged,
so a provider that does not send them still uses the existing write
path and ib_umem_get_va.

Userspace: https://github.com/linux-rdma/rdma-core/pull/1862

v7:
  - Use one helper, ionic_get_user_q_umem(), for CQ, SQ and RQ rings,
    with a single ib_umem_get_attr_or_va() call
  - CQ rings pinned from the request address are now mapped
    DMA_BIDIRECTIONAL instead of DMA_FROM_DEVICE
  - Patch 3 renamed to "Add a helper to validate and pin user rings"
  - pinned_vm accounting issue reported on patch 2 is fixed in the umem
    core, sent separately: https://lore.kernel.org/linux-rdma/20261216082453.1212095-1-abhijit.gangurde@amd.com/
  - https://lore.kernel.org/linux-rdma/20261211092234.1169845-1-abhijit.gangurde@amd.com/
v6:
  - New patch 2: pick ring page size with ib_umem_find_best_pgoff()
  - Drop ib_umem_offset() checks from ring helpers
v5:
  - Reject rings not mappable as PAGE_SIZE blocks
  - Advertise the capability bit in the QP patch
  - Reserve comp_mask bits 1-2, drop unused names
  - Reject RQ attribute on SRQ QPs
  - https://lore.kernel.org/linux-rdma/20261204114943.3530599-1-abhijit.gangurde@amd.com/
v4:
  - New patch 2 moves the alignment check for all user rings
  - Discarded lookup inside the buffer descriptor
  - https://lore.kernel.org/linux-rdma/20261203110805.2577721-2-abhijit.gangurde@amd.com/
v3:
  - Move IONIC_CTX_CMASK_CQ_QP_BUF_UMEM from bit 1 to bit 3.
  - Rebased on for-next.
  - https://lore.kernel.org/linux-rdma/20261127040832.16908-1-abhijit.gangurde@amd.com/
v2:
  - Fix sashiko reported comments
    - New patch 1: bound depth/stride shift counts
    - Reject non-zero qdesc addr for dma-buf
    - QP: pin validated descriptor copy
  - https://lore.kernel.org/linux-rdma/20261126044811.3458258-1-abhijit.gangurde@amd.com/
v1:
  - https://lore.kernel.org/linux-rdma/20261118152313.113714-1-abhijit.gangurde@amd.com/

Abhijit Gangurde (5):
  RDMA/ionic: Bound user queue depth and stride before shifting
  RDMA/ionic: Use ib_umem_find_best_pgoff() for user ring page tables
  RDMA/ionic: Add a helper to validate and pin user rings
  RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes
  RDMA/ionic: Accept QP SQ and RQ rings as ioctl umem attributes

 MAINTAINERS                                   |   1 +
 drivers/infiniband/hw/ionic/ionic_admin.c     |   2 +-
 .../infiniband/hw/ionic/ionic_controlpath.c   | 155 +++++++++++++-----
 drivers/infiniband/hw/ionic/ionic_ibdev.c     |  17 ++
 drivers/infiniband/hw/ionic/ionic_ibdev.h     |   2 +
 include/uapi/rdma/ionic-abi.h                 |   2 +
 include/uapi/rdma/ionic_user_ioctl_cmds.h     |  15 ++
 7 files changed, 153 insertions(+), 41 deletions(-)
 create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h

-- 
2.43.0

