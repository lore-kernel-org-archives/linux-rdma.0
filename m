Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229743;
	b=Th1aLZfIIxc1vvvWJpT8jYPKOTgYQKXUZJV6InR1ZN7+odKU8e4CZjyct6ripYe8z2ts
	 zYODoUXiz2ItdzIfKjny5xbxkPZdZ7GPJ3Ak6BCizq+mwyVnBXQlbJv8/VHZrp6W3/txG
	 SYRvb7wPN9icclIFPnqO3jtrE9NDrA+YnXvjyB1RcGblcFY/qA3k7IOm0eZ9KOv5MkWVD
	 h0pH9E0ajjWgbC4MbiVESoGQi7JRZ6q6Q1icfL6PociMj0D4jVgYCCTXwA30NDcR8haW5
	 qUpCdn41mgK0Zd6ZDaNUrAXqZelGH6mHvCC0A6REXRgUVpJa5drvY2MkbtEF4EqUhVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229743;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=OCP3e57VJLumvf6c3DBXoKbWjjd3RgvTQikDfwNN0ks=;
	b=I3m0MlkdGD9dR151bqWnsKXbIUq2Vh084MfLCZ55ei5R29f02rZwfyyEx5OwhwibhtWv
	 1is/SsqXkpaM6ZwZmEl8GUQhfFwL1HKOdxoR5xs2gR4uLW5I3x+1/o5Y5fC++ScPFc3vE
	 iF/8EHQqmkfA0SXPbqrgmXS9hIOi6PrL1WN7V4Vl1dV9unnyI/LGh5Fag0LHhvLnyjc4J
	 W7mauMn3QfdZ1E2mfBmrulArHa7OC8FKnynYZhU5BOyw3qB+4IWorLHNUCRounSM9/86v
	 VdyfiAFZ1LuzWU/pTahvvuD++hZGs1yd2KiyPBJTP2F6u9ymQNm89WCSU1wn+hjZ3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QraIf3Of;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A63606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 16:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QraIf3Of
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796229743; x=1827765743;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=OCP3e57VJLumvf6c3DBXoKbWjjd3RgvTQikDfwNN0ks=;
  b=QraIf3OfZNxu8cUh4BnrksbWM5zbRryrgPNzwa064sm//O3tsDJSDb6v
   dzWMBKxbDmaeM/SxIBsZlK/0AR3w92gk+kfNewxGuIssudTk/l88Xw0o5
   SN4tZITsGPD/JbpOjx3eBr9vcDCHyEnag4h4GLIT9PJwDUOWsgoeTDnnJ
   7ohtjk+IaxWdAvLAQFTsA6ebxSnqSUx0o8zSECO7rAVnUnfh8UX8gCnD9
   W2TTevBH8rJ+HPO8Ojs8G2fdvYny5XHa3BqB+VpZVVnTkNgh6QxkQxjkM
   VQSuIgYZ5xm16YkWmjaHxza5cqCC+FLsQ7CdeTfveTW2JL16Jv+V1mmU8
   Q==;
X-CSE-ConnectionGUID: vRqlZIF3RO+l5Q3tIuZxYw==
X-CSE-MsgGUID: gjD+OriRTbGcd0tBnmD1cg==
X-IronPort-AV: E=Sophos;i="6.27,247,1787011200"; 
   d="scan'208";a="35715293"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:42:20 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.111:24651]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.37.107:2525] with esmtp (Farcaster)
 id 85742ad8-11ac-4f3a-b000-7134f7bd7ff5; Wed, 2 Dec 2026 16:42:20 +0000 (UTC)
X-Farcaster-Flow-ID: 85742ad8-11ac-4f3a-b000-7134f7bd7ff5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 2 Dec 2026 16:42:20 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 2 Dec 2026
 16:42:18 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>,
	"Yonatan Nachum" <ynachum@amazon.com>
Subject: [PATCH for-next] RDMA/efa: Report device node description
Date: Wed, 2 Dec 2026 16:42:10 +0000
Message-ID: <20261202164210.4904-1-mrgolin@amazon.com>
X-Mailer: git-send-email 2.47.3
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Query the node description from the device when supported and expose it
through the node_desc sysfs attribute.

Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 .../infiniband/hw/efa/efa_admin_cmds_defs.h   |  7 +++++
 drivers/infiniband/hw/efa/efa_com_cmd.c       | 31 +++++++++++++++++++
 drivers/infiniband/hw/efa/efa_com_cmd.h       |  6 ++++
 drivers/infiniband/hw/efa/efa_main.c          | 17 ++++++++++
 4 files changed, 61 insertions(+)

diff --git a/drivers/infiniband/hw/efa/efa_admin_cmds_defs.h b/drivers/infiniband/hw/efa/efa_admin_cmds_defs.h
index 30a38e633bfd..d52417dd9554 100644
--- a/drivers/infiniband/hw/efa/efa_admin_cmds_defs.h
+++ b/drivers/infiniband/hw/efa/efa_admin_cmds_defs.h
@@ -46,6 +46,7 @@ enum efa_admin_aq_feature_id {
 	EFA_ADMIN_HOST_INFO                         = 6,
 	EFA_ADMIN_EVENT_QUEUE_ATTR                  = 7,
 	EFA_ADMIN_QUEUE_ATTR_2                      = 9,
+	EFA_ADMIN_NODE_DESC                         = 10,
 };
 
 /* QP transport type */
@@ -865,6 +866,12 @@ struct efa_admin_hw_hints {
 	u16 poll_interval;
 };
 
+/* Returned in the get feature control buffer */
+struct efa_admin_feature_node_desc {
+	/* UTF-8, NULL padded, not necessarily NULL terminated */
+	u8 node_desc[64];
+};
+
 struct efa_admin_get_feature_cmd {
 	struct efa_admin_ctrl_buff_info control_buffer;
 
diff --git a/drivers/infiniband/hw/efa/efa_com_cmd.c b/drivers/infiniband/hw/efa/efa_com_cmd.c
index 07bfcb093df8..171727c81cdf 100644
--- a/drivers/infiniband/hw/efa/efa_com_cmd.c
+++ b/drivers/infiniband/hw/efa/efa_com_cmd.c
@@ -599,6 +599,37 @@ int efa_com_get_hw_hints(struct efa_com_dev *edev,
 	return 0;
 }
 
+int efa_com_get_node_desc(struct efa_com_dev *edev,
+			  struct efa_com_get_node_desc_result *result)
+{
+	struct efa_admin_get_feature_resp resp;
+	struct efa_admin_feature_node_desc *nd;
+	u32 buf_size = sizeof(*nd);
+	dma_addr_t nd_dma;
+	int err;
+
+	BUILD_BUG_ON(sizeof(nd->node_desc) > sizeof(result->node_desc));
+
+	nd = dma_alloc_coherent(edev->dmadev, buf_size, &nd_dma, GFP_KERNEL);
+	if (!nd)
+		return -ENOMEM;
+
+	err = efa_com_get_feature_ex(edev, &resp, EFA_ADMIN_NODE_DESC, nd_dma,
+				     buf_size);
+	if (err) {
+		ibdev_err_ratelimited(edev->efa_dev,
+				      "Failed to get node description %d\n",
+				      err);
+		goto out;
+	}
+
+	memcpy(result->node_desc, nd->node_desc, sizeof(nd->node_desc));
+
+out:
+	dma_free_coherent(edev->dmadev, buf_size, nd, nd_dma);
+	return err;
+}
+
 int efa_com_set_feature_ex(struct efa_com_dev *edev,
 			   struct efa_admin_set_feature_resp *set_resp,
 			   struct efa_admin_set_feature_cmd *set_cmd,
diff --git a/drivers/infiniband/hw/efa/efa_com_cmd.h b/drivers/infiniband/hw/efa/efa_com_cmd.h
index 524407f36d43..8933ed274139 100644
--- a/drivers/infiniband/hw/efa/efa_com_cmd.h
+++ b/drivers/infiniband/hw/efa/efa_com_cmd.h
@@ -161,6 +161,10 @@ struct efa_com_get_hw_hints_result {
 	u32 reserved[4];
 };
 
+struct efa_com_get_node_desc_result {
+	u8 node_desc[64];
+};
+
 struct efa_com_mem_addr {
 	u32 mem_addr_low;
 	u32 mem_addr_high;
@@ -370,6 +374,8 @@ int efa_com_get_device_attr(struct efa_com_dev *edev,
 			    struct efa_com_get_device_attr_result *result);
 int efa_com_get_hw_hints(struct efa_com_dev *edev,
 			 struct efa_com_get_hw_hints_result *result);
+int efa_com_get_node_desc(struct efa_com_dev *edev,
+			  struct efa_com_get_node_desc_result *result);
 bool
 efa_com_check_supported_feature_id(struct efa_com_dev *edev,
 				   enum efa_admin_aq_feature_id feature_id);
diff --git a/drivers/infiniband/hw/efa/efa_main.c b/drivers/infiniband/hw/efa/efa_main.c
index 753ed8430b69..efdff18d7523 100644
--- a/drivers/infiniband/hw/efa/efa_main.c
+++ b/drivers/infiniband/hw/efa/efa_main.c
@@ -300,6 +300,22 @@ static void efa_set_host_info(struct efa_dev *dev)
 	dma_free_coherent(&dev->pdev->dev, bufsz, hinf, hinf_dma);
 }
 
+static void efa_get_node_desc(struct efa_dev *dev)
+{
+	struct efa_com_get_node_desc_result result;
+
+	BUILD_BUG_ON(sizeof(result.node_desc) > sizeof(dev->ibdev.node_desc));
+
+	if (!efa_com_check_supported_feature_id(&dev->edev, EFA_ADMIN_NODE_DESC))
+		return;
+
+	/* Failures in node description get shall not disturb probe */
+	if (efa_com_get_node_desc(&dev->edev, &result))
+		return;
+
+	memcpy(dev->ibdev.node_desc, result.node_desc, sizeof(result.node_desc));
+}
+
 static void efa_destroy_eq(struct efa_dev *dev, struct efa_eq *eq)
 {
 	efa_free_irq(dev, &eq->irq);
@@ -445,6 +461,7 @@ static int efa_ib_device_add(struct efa_dev *dev)
 		goto err_release_doorbell_bar;
 
 	efa_set_host_info(dev);
+	efa_get_node_desc(dev);
 
 	dev->ibdev.node_type = RDMA_NODE_UNSPECIFIED;
 	dev->ibdev.node_guid = dev->dev_attr.guid;
-- 
2.47.3

