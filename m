Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409961;
	b=ffvYFqI1GZP6Z3YwrSjTrgw+KZhFCyQROUBc/l/AeIQ2v8XIV3PvXv3vBfn08kLTBSfO
	 5l1R1+pHvgjjOHBmufNskSk2yTrYMp7lI1nOGREoBp2Zteawk9GjmOPoiHkM8WHkKQZt8
	 rD5OouvU3jbOGOVq4uA3GpuZgI4ZqqN8LdSUQtdrDn6SjWPw5A514/kjcWyzNAaEUByAa
	 3Q28vnOwbZebJ0cc1KY/EMXscZMZq8D/ULtyM1ClpSe6inZV6gKs2ynVEiVKQXAgisox9
	 eT261Ei+t51hTOteuVxz346pc3rk5QtTB3R3uvwwqmMOUZc9Ejl9wgnz1G1V0iE/Mcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409961;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bIuxTJ8uVxgrhXJ33R2lmY8L7MF4oVvoHAgYDBXHmrU=;
	b=vWF0+GPfuG1PZz4fFcfW9vHZ2SG6VVffGsvpZ0qixdgqJnbCMt/5yDsHagnyQk1NuK8O
	 mU7qOZkk3feg2v/kpasCRWtIf+Uqunz5JV0zKImKjkxpG8Ub+yv//ylbOqYUsnnaNuwNY
	 okAs/YRmw2Wbq9APa5vU0IKypycQfQzJe4/WU48s6Bl1WOt6t0fB9v95ncryz1FH5FD1W
	 cOfmA8HFuxF8+k/s+sXi+rcSHPHre32LbB3cEjPSLngcZbWnC/KslF0JFftb60DUuHAns
	 yccOjrrzKAtUWIz1rmj2lgA6m+gDub2PHcqvHW5QHJOpUCfGJP5qtUdFA8yZZ1rCH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qYQZAZGV;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153D6606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qYQZAZGV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797409961; x=1828945961;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bIuxTJ8uVxgrhXJ33R2lmY8L7MF4oVvoHAgYDBXHmrU=;
  b=qYQZAZGVCVq+OVMWw/si0f27G1xSPUqB2clrjkWzU28RaW5kK6Df2zRA
   EjSWv4aoTpfOWmDkeqO5N/jbCUs8B79e8WHqPp1k3YsGRhjIVGvVTz+Rk
   3/0WPyvk3Vfp7C0fPFYnMie9wb9JrZPSBPbyqOM4VXJnWhYNIBPQxcHwh
   WYmN7u2b1y/Y9d57QM/8RbEnuyqqxIPcbJqIDEHB6oA79lG/IoJ/OWrbZ
   JQTnG6gq9TwvhmJmCbRFmOv51FPqA+P4eyI14xTVJOaUacoeSA0vLikwM
   sw4XELgAxQyAWvMR00KKwrjlgJWsaLaEo5VAcNUkyBvkpf3cSa1tL1nU9
   g==;
X-CSE-ConnectionGUID: 6cFpQlRPQSOdVQYs0ykbNw==
X-CSE-MsgGUID: AdxcwIXFSlmaIFYV+YFkNg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37184725"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:32:38 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:26706]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 022c93a9-da71-4b28-b706-4a0e9fa35f79; Wed, 16 Dec 2026 08:32:38 +0000 (UTC)
X-Farcaster-Flow-ID: 022c93a9-da71-4b28-b706-4a0e9fa35f79
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 08:32:37 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 16 Dec 2026
 08:32:36 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>
Subject: [PATCH for-next 1/4] RDMA/core: Use a single operation type enum for Completion Actions
Date: Wed, 16 Dec 2026 08:32:24 +0000
Message-ID: <20261216083227.6286-2-mrgolin@amazon.com>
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

Completion actions currently use one operation type enum for QP attach
and another for work request triggers, which differ only in how remote
RDMA writes are described.

Use a single enum for both. Keep the remote write type, which covers
remote writes with and without immediate data, so QP attach stays
compatible with existing userspace, and add a type for each of the two
cases. A device reports each type it accepts independently. On a QP, an
action attached for remote writes conflicts with one attached for either
of the specific types.

Convert the EFA driver to the single enum.

Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/core/uverbs_std_types_qp.c | 30 ++++++++----
 drivers/infiniband/hw/efa/efa_verbs.c         | 49 ++++++++++---------
 include/rdma/ib_verbs.h                       | 41 ++++++----------
 include/uapi/rdma/ib_user_ioctl_verbs.h       | 26 ++++------
 4 files changed, 71 insertions(+), 75 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_std_types_qp.c b/drivers/infiniband/core/uverbs_std_types_qp.c
index 4a7b052bc254..568fef45f51a 100644
--- a/drivers/infiniband/core/uverbs_std_types_qp.c
+++ b/drivers/infiniband/core/uverbs_std_types_qp.c
@@ -372,6 +372,16 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(struct ib_uverbs_destroy_qp_resp),
 			    UA_MANDATORY));
 
+/* Remote writes cover remote writes both without and with immediate data */
+static u32 comp_action_ops_covered(u32 op_mask)
+{
+	if (op_mask & IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE)
+		op_mask |= IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITHOUT_IMM |
+			   IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITH_IMM;
+
+	return op_mask;
+}
+
 static int UVERBS_HANDLER(UVERBS_METHOD_QP_ATTACH_COMP_ACTION)(
 	struct uverbs_attr_bundle *attrs)
 {
@@ -391,19 +401,21 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QP_ATTACH_COMP_ACTION)(
 
 	ret = uverbs_get_flags32(&attr.op_mask, attrs,
 				 UVERBS_ATTR_QP_ATTACH_COMP_ACTION_OP_MASK,
-				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND |
-				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV |
-				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ |
-				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ |
-				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE |
-				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE);
+				 IB_UVERBS_COMP_ACTION_OP_SEND |
+				 IB_UVERBS_COMP_ACTION_OP_RECV |
+				 IB_UVERBS_COMP_ACTION_OP_RDMA_READ |
+				 IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_READ |
+				 IB_UVERBS_COMP_ACTION_OP_RDMA_WRITE |
+				 IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE |
+				 IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITHOUT_IMM |
+				 IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITH_IMM);
 	if (ret)
 		return ret;
 
 	if (!attr.op_mask)
 		return -EINVAL;
 
-	if (attr.op_mask & qp->comp_action_op_mask)
+	if (comp_action_ops_covered(attr.op_mask) & qp->comp_action_op_mask)
 		return -EBUSY;
 
 	ret = xa_err(xa_store(&qp->comp_actions, attr.op_mask, ca, GFP_KERNEL));
@@ -417,7 +429,7 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QP_ATTACH_COMP_ACTION)(
 	}
 
 	atomic_inc(&ca->usecnt);
-	qp->comp_action_op_mask |= attr.op_mask;
+	qp->comp_action_op_mask |= comp_action_ops_covered(attr.op_mask);
 
 	return 0;
 }
@@ -433,7 +445,7 @@ DECLARE_UVERBS_NAMED_METHOD(
 			UVERBS_ACCESS_READ,
 			UA_MANDATORY),
 	UVERBS_ATTR_FLAGS_IN(UVERBS_ATTR_QP_ATTACH_COMP_ACTION_OP_MASK,
-			     enum ib_uverbs_qp_attach_comp_action_op,
+			     enum ib_uverbs_comp_action_op,
 			     UA_MANDATORY));
 
 DECLARE_UVERBS_NAMED_OBJECT(
diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index 8c4741becd86..4483633d0432 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -2330,20 +2330,20 @@ static u32 efa_comp_cntr_qp_attach_ops(u32 dev_ops)
 
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP_ERR))
-		ops |= IB_QP_ATTACH_COMP_ACTION_OP_SEND;
+		ops |= IB_COMP_ACTION_OP_SEND;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP_ERR))
-		ops |= IB_QP_ATTACH_COMP_ACTION_OP_RECV;
+		ops |= IB_COMP_ACTION_OP_RECV;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP_ERR))
-		ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ;
+		ops |= IB_COMP_ACTION_OP_RDMA_READ;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP_ERR))
-		ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE;
+		ops |= IB_COMP_ACTION_OP_RDMA_WRITE;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_READ_COMP))
-		ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ;
+		ops |= IB_COMP_ACTION_OP_REMOTE_RDMA_READ;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_WRITE_COMP))
-		ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE;
+		ops |= IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE;
 
 	return ops;
 }
@@ -2353,20 +2353,23 @@ static u32 efa_comp_action_wr_trigger_ops(u32 action_events)
 	u32 ops = 0;
 
 	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_SEND_COMP))
-		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_SEND;
+		ops |= IB_COMP_ACTION_OP_SEND;
 	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_RECV_COMP))
-		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_RECV;
+		ops |= IB_COMP_ACTION_OP_RECV;
 	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_READ_COMP))
-		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ;
+		ops |= IB_COMP_ACTION_OP_RDMA_READ;
 	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_REMOTE_READ_COMP))
-		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ;
+		ops |= IB_COMP_ACTION_OP_REMOTE_RDMA_READ;
 	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_WRITE_COMP))
-		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE;
+		ops |= IB_COMP_ACTION_OP_RDMA_WRITE;
 	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_REMOTE_WRITE_COMP))
-		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE;
+		ops |= IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITHOUT_IMM;
 	if (EFA_GET(&action_events,
 		    EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_REMOTE_WRITE_IMM_COMP))
-		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM;
+		ops |= IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITH_IMM;
+	if ((ops & IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITHOUT_IMM) &&
+	    (ops & IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITH_IMM))
+		ops |= IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE;
 
 	return ops;
 }
@@ -2603,17 +2606,17 @@ static u32 efa_comp_action_op_to_comp_events(u32 op_mask)
 {
 	u32 events = 0;
 
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_SEND)
+	if (op_mask & IB_COMP_ACTION_OP_SEND)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RECV)
+	if (op_mask & IB_COMP_ACTION_OP_RECV)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ)
+	if (op_mask & IB_COMP_ACTION_OP_RDMA_READ)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ)
+	if (op_mask & IB_COMP_ACTION_OP_REMOTE_RDMA_READ)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_READ_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE)
+	if (op_mask & IB_COMP_ACTION_OP_RDMA_WRITE)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE)
+	if (op_mask & IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_WRITE_COMP, 1);
 
 	return events;
@@ -2623,13 +2626,13 @@ static u32 efa_comp_action_op_to_err_events(u32 op_mask)
 {
 	u32 events = 0;
 
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_SEND)
+	if (op_mask & IB_COMP_ACTION_OP_SEND)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP_ERR, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RECV)
+	if (op_mask & IB_COMP_ACTION_OP_RECV)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP_ERR, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ)
+	if (op_mask & IB_COMP_ACTION_OP_RDMA_READ)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP_ERR, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE)
+	if (op_mask & IB_COMP_ACTION_OP_RDMA_WRITE)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP_ERR, 1);
 
 	return events;
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index c091f8f79481..09328ef65245 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -1747,15 +1747,17 @@ struct ib_cq {
 	struct rdma_restrack_entry res;
 };
 
-enum ib_qp_attach_comp_action_op {
-	IB_QP_ATTACH_COMP_ACTION_OP_SEND = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND,
-	IB_QP_ATTACH_COMP_ACTION_OP_RECV = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV,
-	IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ,
-	IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ =
-		IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ,
-	IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE,
-	IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE =
-		IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE,
+enum ib_comp_action_op {
+	IB_COMP_ACTION_OP_SEND = IB_UVERBS_COMP_ACTION_OP_SEND,
+	IB_COMP_ACTION_OP_RECV = IB_UVERBS_COMP_ACTION_OP_RECV,
+	IB_COMP_ACTION_OP_RDMA_READ = IB_UVERBS_COMP_ACTION_OP_RDMA_READ,
+	IB_COMP_ACTION_OP_REMOTE_RDMA_READ = IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_READ,
+	IB_COMP_ACTION_OP_RDMA_WRITE = IB_UVERBS_COMP_ACTION_OP_RDMA_WRITE,
+	IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE = IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE,
+	IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITHOUT_IMM =
+		IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITHOUT_IMM,
+	IB_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITH_IMM =
+		IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITH_IMM,
 };
 
 enum ib_comp_action_cap_flags {
@@ -1763,19 +1765,6 @@ enum ib_comp_action_cap_flags {
 	IB_COMP_ACTION_CAP_WR_TRIGGER_WITH_DATA = IB_UVERBS_COMP_ACTION_CAP_WR_TRIGGER_WITH_DATA,
 };
 
-enum ib_comp_action_wr_trigger_op {
-	IB_COMP_ACTION_WR_TRIGGER_OP_SEND = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_SEND,
-	IB_COMP_ACTION_WR_TRIGGER_OP_RECV = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RECV,
-	IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ,
-	IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ =
-		IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ,
-	IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE,
-	IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE =
-		IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE,
-	IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM =
-		IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM,
-};
-
 enum ib_comp_action_type {
 	IB_COMP_ACTION_TYPE_CNTR,
 	IB_COMP_ACTION_TYPE_MEM,
@@ -1794,12 +1783,12 @@ struct ib_comp_mem_action_attr {
 struct ib_comp_action_caps {
 	u64 cntr_max_value;
 	u32 max_cntr_actions;
-	u32 cntr_supported_qp_attach_ops; /* Bitmask of enum ib_qp_attach_comp_action_op */
+	u32 cntr_supported_qp_attach_ops; /* Bitmask of enum ib_comp_action_op */
 	u32 cap_flags; /* Bitmask of enum ib_comp_action_cap_flags */
 	u32 max_trigger_ids;
-	u32 cntr_supported_wr_trigger_ops; /* Bitmask of enum ib_comp_action_wr_trigger_op */
+	u32 cntr_supported_wr_trigger_ops; /* Bitmask of enum ib_comp_action_op */
 	u32 max_mem_actions;
-	u32 mem_supported_wr_trigger_ops; /* Bitmask of enum ib_comp_action_wr_trigger_op */
+	u32 mem_supported_wr_trigger_ops; /* Bitmask of enum ib_comp_action_op */
 };
 
 struct ib_comp_action {
@@ -1824,7 +1813,7 @@ enum ib_comp_cntr_modify_op {
 };
 
 struct ib_qp_attach_comp_action_attr {
-	u32 op_mask; /* Bitmask of enum ib_qp_attach_comp_action_op */
+	u32 op_mask; /* Bitmask of enum ib_comp_action_op */
 };
 
 struct ib_srq {
diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
index 77294918c5ac..e3473a471a70 100644
--- a/include/uapi/rdma/ib_user_ioctl_verbs.h
+++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
@@ -312,13 +312,15 @@ enum ib_uverbs_comp_cntr_modify_op {
 	IB_UVERBS_COMP_CNTR_MODIFY_OP_INC,
 };
 
-enum ib_uverbs_qp_attach_comp_action_op {
-	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND = 1 << 0,
-	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV = 1 << 1,
-	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ = 1 << 2,
-	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ = 1 << 3,
-	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE = 1 << 4,
-	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE = 1 << 5,
+enum ib_uverbs_comp_action_op {
+	IB_UVERBS_COMP_ACTION_OP_SEND = 1 << 0,
+	IB_UVERBS_COMP_ACTION_OP_RECV = 1 << 1,
+	IB_UVERBS_COMP_ACTION_OP_RDMA_READ = 1 << 2,
+	IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_READ = 1 << 3,
+	IB_UVERBS_COMP_ACTION_OP_RDMA_WRITE = 1 << 4,
+	IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE = 1 << 5,
+	IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITHOUT_IMM = 1 << 6,
+	IB_UVERBS_COMP_ACTION_OP_REMOTE_RDMA_WRITE_WITH_IMM = 1 << 7,
 };
 
 enum ib_uverbs_comp_action_cap_flags {
@@ -326,16 +328,6 @@ enum ib_uverbs_comp_action_cap_flags {
 	IB_UVERBS_COMP_ACTION_CAP_WR_TRIGGER_WITH_DATA = 1 << 1,
 };
 
-enum ib_uverbs_comp_action_wr_trigger_op {
-	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_SEND = 1 << 0,
-	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RECV = 1 << 1,
-	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ = 1 << 2,
-	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ = 1 << 3,
-	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE = 1 << 4,
-	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE = 1 << 5,
-	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM = 1 << 6,
-};
-
 enum ib_uverbs_comp_mem_action_modify_type {
 	IB_UVERBS_COMP_MEM_ACTION_MODIFY_SET_INITIATOR_OFF_VAL,
 };
-- 
2.47.3

