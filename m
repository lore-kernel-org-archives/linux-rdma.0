Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409962;
	b=3kIsWTc5lTgF9G4EBiVUsajuDTNGHj155x/+ZJZsVWZvbwdoh12D++7SdiOiCYCab0vy
	 pVWf7P0Z4YB+LXcVo/VRaWUW2VZGAs3osew81oWUOewrO8oFzFRHDNzo5lDE7A4Nr9iNN
	 ARqeJEujsOYX0E4K25GwFal3ZUIRPddkfYsBzRnexIeG29KREvUY8Iqc9wfaNrLOnuYwr
	 PGxlG9D6yNiqoPskT64IZDKXDjhqw+0XuD+GPe9sW9u+l/pc340YGb5Qgxzrmaa6XwbKP
	 p+VdIzOeyMPwjBymJNbxYLyKTBAodGn5xBxGZ18y2EAHKSiJTvD4UDUdXV1cka/Dnpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409962;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=a43qBc3lOiqREvz+wx7EjfeXIqCRZ5XYRj2Cdj+7wFA=;
	b=Zc+MOVs1jK7DueBVNx2pTHH85CKzIJOXUmHzPny+Gf0mHRlglFNHeSY01q6z0yWiL1W3
	 rgt5GmlKlREKSWB4evZbOj5XgMHDa4Bw/eDjth20pQOf6ixgfkCqKiXyAkhpHJsSBZDXj
	 nudcYiwmxYGK+iKp4Fdl2thfC0GEUjRlb1uuDzHXCz5G0QPrPYJkL6YnBAO+yHI8j0chG
	 fosqGHCkIE3e4eA3Boyqawk+Zzz/RRfCRcB/fNzdxnqa5VU1NHoHegu6IYzsSPejg+9Jm
	 +O9qO7qI7LzflO+h4J1t/6RJ9zeaUGeg03Y060EAz4wTma/lbVGg2VssYicq4rXsSjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=KLFshpya;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9E7606A332
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9E7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=KLFshpya
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797409962; x=1828945962;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a43qBc3lOiqREvz+wx7EjfeXIqCRZ5XYRj2Cdj+7wFA=;
  b=KLFshpyaV1j4n3aeSX1zqXF1BnZynSAwMPLK2uSFB2mb2hyCs4tfnK19
   gHHtQB/KOkCeAggOMVGW6Rt3iDUzq7XJRe7yzXIOVSs1YuiRvAdGzKSsh
   9g5hMzyqRYSfRq0gYGnWjmNiFWJKhyKTgVzF+2yqGXy4JTJOQIESQBv3A
   3z4eZdNTBtgTLT7bu+PNSnwqogYSxsE0g+zg4Bbz/MZueG/hHCYe79kX3
   dwOwP1zA0T11sAS0ZwhVUvN04EYJmvuTit6+KGo+6R/pi6rd4ndN4diO/
   VNFl87ldyLOFXmjKyIlE6R3eaXCAE649G09b1LUg6h5PwlcKv0FdAGnPy
   A==;
X-CSE-ConnectionGUID: e5XQyrXdTMqnTfThbSiUHA==
X-CSE-MsgGUID: +Hc9BsABQt+aV2bu6mrtgQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37086299"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:32:42 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:6916]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id 1feb4ea6-1ef1-4329-8eec-4cb497f999c8; Wed, 16 Dec 2026 08:32:41 +0000 (UTC)
X-Farcaster-Flow-ID: 1feb4ea6-1ef1-4329-8eec-4cb497f999c8
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 08:32:41 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 16 Dec 2026
 08:32:40 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>
Subject: [PATCH for-next 4/4] RDMA/efa: Validate the memory action length on creation
Date: Wed, 16 Dec 2026 08:32:27 +0000
Message-ID: <20261216083227.6286-5-mrgolin@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216083227.6286-1-mrgolin@amazon.com>
References: <20261216083227.6286-1-mrgolin@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

efa_com_create_action() checks that the target memory length and the
write size fit the admin command, although as an internal function it
should get valid parameters.

Check the length when the memory action is created and its target memory
is pinned, and drop the checks from efa_com_create_action(). The core
already limits the write size to 1, 2 or 4 bytes.

Suggested-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/hw/efa/efa_com_cmd.c | 11 -----------
 drivers/infiniband/hw/efa/efa_verbs.c   |  8 ++++++++
 2 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/hw/efa/efa_com_cmd.c b/drivers/infiniband/hw/efa/efa_com_cmd.c
index 739f67f41165..1c73faab9efe 100644
--- a/drivers/infiniband/hw/efa/efa_com_cmd.c
+++ b/drivers/infiniband/hw/efa/efa_com_cmd.c
@@ -1033,17 +1033,6 @@ int efa_com_create_action(struct efa_com_dev *edev,
 	struct efa_admin_create_action_resp resp;
 	int err;
 
-	/*
-	 * The command carries the length of the target buffer in 32 bits and
-	 * the write size in a byte
-	 */
-	if (params->length > U32_MAX || params->write_size > U8_MAX) {
-		ibdev_dbg(edev->efa_dev,
-			  "Action length[%llu] or write size[%u] out of range\n",
-			  params->length, params->write_size);
-		return -EINVAL;
-	}
-
 	cmd.type = EFA_ADMIN_ACTION_TYPE_MEMSET;
 	cmd.pd = params->pdn;
 	cmd.action_data.memset.paddr = params->dma_addr;
diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index 91908410f2b7..94eb5be2cb13 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -2553,6 +2553,14 @@ int efa_create_comp_mem_action(struct ib_comp_action *ibca,
 		return -EINVAL;
 	}
 
+	/* The device takes the length of the target memory in 32 bits */
+	if (umem->length > U32_MAX) {
+		ibdev_dbg(&dev->ibdev, "Action memory length[%zu] out of range\n",
+			  umem->length);
+		ib_umem_release(umem);
+		return -EINVAL;
+	}
+
 	ma->umem = umem;
 	ma->modify_size = attr->modify_size;
 	return 0;
-- 
2.47.3

