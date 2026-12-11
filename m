Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980971;
	b=gG7Lh88Gy5BleZdYraU9ClFYF6Yeba8jOr/Z8R3EBng0FWvCAywM0W/B5NzDJvGFjpFq
	 XdTvQxYjEiLfJANEk3TCCM/QJv2It03gtIKeJP6po8yeeE2EV6m81fy3Iu7W/8v21LsFb
	 5oJoSMQAWbovERxq8GSQwEqh/EUPB1tgBPn2rHfRIL0u7uaXmPdzHWDUXQwZKBm72GN4Z
	 YiW2JmQz4pB1oQXQeJVKSRaezP+w5UmY2az1rtPuW6VhyrYcjssdIJRagTowkF04qKqjD
	 nhQTzzgR1n24qIu1qfK99974xj80klbmENRLSI5x35WQa31hu7SZXCWIjpsNPiuLgxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980971;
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
	bh=UOb705qu9CV8ib0lSgPSRx7uUFTTz/tZKZD9n7i+mdE=;
	b=p3sMCp/d2iNhlS9g+Z8AOt0q68clJ/koyWl9mByQf+5ogT5/Iducu6wZlAWaw8ysswpB
	 T4Lpi93bNGDQCnCKGRz4uQZetjiqhgSJrPwnb9nl/npgPCzKWKg5WMh+KJlVFI7G4+Yd2
	 OzVg055YCNkyBLAhmQF6LvwipCrs5EdVnyI68vrox+SXS5JjDZs2ZoydT4UmPPE2wbir8
	 jxdYQAYfFqHmS3RzAZjD+CiAag5XYG6hgNujnqByWc/OrguBgb6MKDYJO99AVGEN2rfU6
	 gO36+bqkBW7PBosy+hxTX0XzrhXcuVts1cZOlDH4P8Y+00ONWMTGIbZFNLesvPxGY7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Dv/TNjQ6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.59
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012059.outbound.protection.outlook.com [40.107.200.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270E3606A325;
	Fri, 11 Dec 2026 09:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270E3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Dv/TNjQ6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ScOymInfN6LcIowM26Zd0CO5N5658k+WvQH52xcr6y/E2aHrS+jJjcOpB0vZD52uHVpXlJ7WwPYs2UjRk3MIaxoQEIPr8SggTI/F5LIi34KrehR0H8QmTXx7p19KiDGaawAtPLEmrxrO343WonASezpFg1Sc3508iB8ROXBsbjU5rmhcxP0z6LB1C1Qo0UNDzuefFYnAedAC43p1Lqzwk7RHJouwXWwCbIhLuArBT55adlDpVHqn4ZcBq66AW+wI0PTWHcyKGtuP+vUskvZPLNXLsV6GTC+KjlFbMO5RYderKwDkQxU6gJKxnzocV1QAyAViJ6e2VbHaODaSMbLTMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UOb705qu9CV8ib0lSgPSRx7uUFTTz/tZKZD9n7i+mdE=;
 b=nbukJFWokv/rzp6+2EMDLGIhZvK4cu9xxl5ghPrEQMB2on32HgD+9Pe+XXm6q6MNS2BsW6AIt+G97FfQ3di0f5EBaLZLKsew3PfAIfF2m+VPL6wD2ttnEg/xbLHNOYR3Sspqqy7oUjwdaTxGrb0q05VWxpqlswrIXRNt1AGIEGMjfFh6OyBanT+Rj7G9X6KDUWdsMeS5C+6jHJA1vueHXo95qSvJPfMWLsVDMSjfkDZcg/WSJ6TKyrCWin1TNhZJkA6WQaC7NyWaYvBPMaX2UkwJb/5sYlkE3TbLWulPHJotDvCJKLPMv80dsNW0BGnC6pq7v9k3LFodBJEYHzrovg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=ziepe.ca smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UOb705qu9CV8ib0lSgPSRx7uUFTTz/tZKZD9n7i+mdE=;
 b=Dv/TNjQ6HH2vvZmWLgEQ7ezGI6SZdm/WaBXFGYlJFox4AdALyvXRrcrtzCxTbBQbScFde/CqUabkYItZk4BGtwoY9hnruvgwL6qbsUfMGmkSOE5mqgd9IJIg3EWOdLXQaHJ0vK8TDAjuZaNPlTiaw4lNX9cwgInRFWq7DzYVKZY=
Received: from BN8PR04CA0039.namprd04.prod.outlook.com (2603:10b6:408:d4::13)
 by DS0PR12MB7946.namprd12.prod.outlook.com (2603:10b6:8:151::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 09:22:47 +0000
Received: from BN3PEPF00022BBB.namprd04.prod.outlook.com
 (2603:10b6:408:d4:cafe::37) by BN8PR04CA0039.outlook.office365.com
 (2603:10b6:408:d4::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 09:22:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN3PEPF00022BBB.mail.protection.outlook.com (10.167.248.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 09:22:47 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:46 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 03:22:46 -0600
Received: from xhdipdslab46.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 03:22:44 -0600
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>
CC: <allen.hubbe@amd.com>, <nikhil.agarwal@amd.com>,
	<linux-rdma@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Abhijit
 Gangurde" <abhijit.gangurde@amd.com>
Subject: [for-next v6 0/5] RDMA/ionic: Accept CQ, SQ, and RQ rings as umem attributes
Date: Fri, 11 Dec 2026 14:52:29 +0530
Message-ID: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBB:EE_|DS0PR12MB7946:EE_
X-MS-Office365-Filtering-Correlation-Id: cd66afdd-d09a-4e9c-79a5-08df57685239
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|10067099003|261026140227099003|261021121427099003|261026121527099003|56012099006|261022105027099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261021135927099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	dB/NNVZi4VhBSOSoP4BFY/bsbmZUbkrSC75ks03cyu0q+61LY1/rXkJfzYH5+lOWGnpPIwjznzh6dn3IRx9uraV6R0Zr6XDLtYsJJXOw75LzPhPSjI+7RCbNRwVFxjqEtBBR10JG7o4rH8bzYmF3XtgMPcNtd2nLTAhEXpSxWWrTnhIgYqP4ziGo5+Cgp7oc0nLXoyD8hZ4hwGVNfWr71ToaZ0uGnCzFvg1mRvt5pX6cd5EL788fHxL91mGQQf9qgaHFNyhcUaSaVpJNhd0hvb5qr09iGYOpFkzdSWDNdf3ShM4MSb21b0nw3bSWniVAUJlLNLBlzSdHNIPYn85SL6vfPt6R8/evpa2KWG2nfLKJjyIMi84Rs4j5BL+wIk0YDkTAGYYeaQj/+UC6gwvoIU/d9gtbiv87oRz77Smy5GzcUdRhUIUpaOJb9jTtfiCTEY3qNrh2Cy2spXc2PYwvtL0VoZjXHPI4+YWEywLkGFEfETRs9HeAFl9ummuLBoyVye0nU0Dc7f6WuSQDIFstWY77183BdQhvEPOnXvmrHov0NHLrrbzceA+TP7DTndSq9V/308PzhnjA7E20dPUgD4OfH+vX0x+yIWl8ie15iRNp5qzUdxffwbqVxT2Jv1Y3ztZAnkWVokOE0+qY++LGMA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(10067099003)(261026140227099003)(261021121427099003)(261026121527099003)(56012099006)(261022105027099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261021135927099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b/LP0vdv1Ns7aoP5dNAOUIOgcfITwReA0caLFN1EzX4nTyEoI9LMDWALQbOdqyb1xx+zvOtOXjD5KQYZL0lDerVujjLGk40wiQ/a35IOvoAeTr9r3DugYeyssVbYnLNnaYXWefPm8H630zlYtLywKLkcw3v8elEZC+GBVZesafadxdf4TX5jbtEySf2zqVhe5HzGABd7UchARfxIwrkbPP2SdANUrJ4u3mIpzeNZa+sLoXcb46327lXR1nSwe5rLT+di4MnJyjGfoLRUXmoZTkNu4jwOUgAL98+rlobT1V7SAc5d+4M5v+HPpEpj4awb2ILFKLpa/4P7yKQkqvFeBdzXmWpc6qpZ6yKpDFAzxkcetUjXNqpdI+H7bISBo1o4n4RoDmvJZOEfHXFFglHlHqfTCpucyd2JrMjpMXXxKmWbnS+HqoDaI1ryVKktWX/B
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:22:47.7168
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cd66afdd-d09a-4e9c-79a5-08df57685239
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BBB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7946

Let userspace hand ionic queue rings to create_cq and create_qp as
struct ib_uverbs_buffer_desc, instead of only as a raw address in the
driver request. A ring may be a virtual address or a page-aligned
slice of a dma-buf, so several rings can share one dma-buf.

The get_context bit IONIC_CTX_CMASK_CQ_QP_BUF_UMEM tells userspace it
may send the descriptors. ionic_cq_req and ionic_qp_req are unchanged,
so a provider that does not send them still uses the existing write
path and ib_umem_get_va.

Userspace: https://github.com/linux-rdma/rdma-core/pull/1862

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
  RDMA/ionic: Add helpers to validate and pin user rings
  RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes
  RDMA/ionic: Accept QP SQ and RQ rings as ioctl umem attributes

 MAINTAINERS                                   |   1 +
 drivers/infiniband/hw/ionic/ionic_admin.c     |   2 +-
 .../infiniband/hw/ionic/ionic_controlpath.c   | 187 ++++++++++++++----
 drivers/infiniband/hw/ionic/ionic_ibdev.c     |  17 ++
 drivers/infiniband/hw/ionic/ionic_ibdev.h     |   2 +
 include/uapi/rdma/ionic-abi.h                 |   2 +
 include/uapi/rdma/ionic_user_ioctl_cmds.h     |  15 ++
 7 files changed, 185 insertions(+), 41 deletions(-)
 create mode 100644 include/uapi/rdma/ionic_user_ioctl_cmds.h

-- 
2.43.0

