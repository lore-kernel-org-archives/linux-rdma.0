Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747914;
	b=Ofk566aMSdE2tMz4xKsffvjxxurEMu/KbRsizRxviek8ZAdZ8OSkwqmOEqAKbMFw12E0
	 mNWR9MrBjvtQbLm43vYsQuTfY/sFx0TY/mZQ/xhy9hzOyPS/Gpog3vN78SBMdchzllCO+
	 K+A+tsZaBISwjFm9O/qrksAzwG12VEr4ymRQdWqHCEktMCKcHgqO5edVflKVIhA5EaQVf
	 mdKxRvqnf9OisPBXQXD1sYz7Bq4tfRqINeRehuNTOYZAR5gPE18MbtfM3gr2775dYMEN8
	 jrTMoYOPSozfYT3yLuHx8U9JUzaxiUw5fGJEXPYXaAkztk8d7vEJ5hdZCT8niI/smvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747914;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9U4yUagKXt4aK1p12VS/DmPG/guSCe5d+t7oFLo/p8I=;
	b=X1oI8/lbIFQxLpoOB1yfJ4TxWsa9jLoM+coePylOhkb7/lYOkh9WhU+vbwwQqFTh25Hl
	 H2q2JGYXXTW9B6Al4AmV6V3b3U48J5bELKXoqKMHiYSOU5pm5rwFH3WIWIMnr4qF7lOiW
	 aDPQuu+JE7ZqGANU05a5Tjf2kStlgYsLQzuFGF1O6daqFId2c9Ctx6a+FCUHybfepjRdW
	 nhbBSXOcq7EihUBwIQRDvcOfkt1NKmCIDqAf8CcgNFQteTV+O9BBkWfQIug1gp4ovLuxd
	 0gGrpCMwySa0dDS9OPAhVeanr3Vv/0jTzvGTlXFBSGP2lsndRMhmHPtKYD+pKbDjXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iisvRykF;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555C2606A33C
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555C2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iisvRykF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796747914; x=1828283914;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9U4yUagKXt4aK1p12VS/DmPG/guSCe5d+t7oFLo/p8I=;
  b=iisvRykF4IK4JdH9npXhGw3Zrmhbwy6LcWUG+Wq3JdT4z6ougNbHNpHh
   nxtsyrT0TjQhd/32xCQVXI62gPYVmFxJGGv3Sowh/XADCtI3FiCv+yUqM
   G7PJOsGdM74drtwebDhYTLh4q3VMd8EJpUUpdb/o0U6LH/4tZ3sUvERkJ
   iKEgsEA5nB4KLKeliIzXWainiB52Df2Q9U/2SM8wW89UTt+xziZLPpaKS
   hd8TIf0t79vaaq3cPiYpHs6kjsxq1oIDG4TtHFyLbHZ/LlJIPrcf5x1/6
   Nq/DBMTEcsUo47/u1gUbwmcnDKdy7xA5wgZqDEYttovW7MvyvfzKetd6c
   g==;
X-CSE-ConnectionGUID: FGEzjTdkTXyaWcDLHVjBEQ==
X-CSE-MsgGUID: gAXR3NdIQaeOi6VBUBCrmQ==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36285940"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:38:31 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:14864]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 8f9d2a44-e9fe-45c8-8297-f6ffb274b100; Tue, 8 Dec 2026 16:38:31 +0000 (UTC)
X-Farcaster-Flow-ID: 8f9d2a44-e9fe-45c8-8297-f6ffb274b100
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 16:38:31 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 16:38:29 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>
Subject: [PATCH for-next 2/7] RDMA/core: Allow work requests to trigger Completion Actions
Date: Tue, 8 Dec 2026 16:38:13 +0000
Message-ID: <20261208163818.18476-3-mrgolin@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208163818.18476-1-mrgolin@amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Completion actions are currently triggered only by being attached to a
QP, where every completion of the selected operation types performs the
action. Transports that complete work requests out of order need the
work request itself to name the action, since a completion count alone
does not tell which requests have completed.

Add a completion action method that enables triggering by work
requests. The driver allocates a trigger ID within the given PD, which
work requests on QPs of that PD use to name the action at the initiator
or at the target. The action holds a reference on the PD until it is
destroyed, and the ID is released with the action. Report through the
capabilities query whether work request triggers are supported, with or
without data, how many trigger IDs the device provides and which
operation types can trigger a counter.

Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/core/device.c              |  1 +
 .../core/uverbs_std_types_comp_action.c       | 45 ++++++++++++++++++-
 .../infiniband/core/uverbs_std_types_device.c | 26 +++++++++++
 include/rdma/ib_verbs.h                       | 32 +++++++++++++
 include/uapi/rdma/ib_user_ioctl_cmds.h        | 10 +++++
 include/uapi/rdma/ib_user_ioctl_verbs.h       | 15 +++++++
 6 files changed, 128 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/device.c b/drivers/infiniband/core/device.c
index e78ed614ca31..2a12b8edb12a 100644
--- a/drivers/infiniband/core/device.c
+++ b/drivers/infiniband/core/device.c
@@ -2917,6 +2917,7 @@ void ib_set_device_ops(struct ib_device *dev, const struct ib_device_ops *ops)
 	SET_DEVICE_OP(dev_ops, alloc_xrcd);
 	SET_DEVICE_OP(dev_ops, attach_mcast);
 	SET_DEVICE_OP(dev_ops, check_mr_status);
+	SET_DEVICE_OP(dev_ops, comp_action_wr_trigger_enable);
 	SET_DEVICE_OP(dev_ops, counter_alloc_stats);
 	SET_DEVICE_OP(dev_ops, counter_bind_qp);
 	SET_DEVICE_OP(dev_ops, counter_dealloc);
diff --git a/drivers/infiniband/core/uverbs_std_types_comp_action.c b/drivers/infiniband/core/uverbs_std_types_comp_action.c
index 1c97e785f533..26f73845ed61 100644
--- a/drivers/infiniband/core/uverbs_std_types_comp_action.c
+++ b/drivers/infiniband/core/uverbs_std_types_comp_action.c
@@ -25,6 +25,8 @@ static int uverbs_free_comp_action(struct ib_uobject *uobject, enum rdma_remove_
 	}
 
 	rdma_restrack_commit_del(&ca->res);
+	if (ca->pd)
+		atomic_dec(&ca->pd->usecnt);
 	kfree(ca);
 	return 0;
 }
@@ -121,6 +123,32 @@ static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_READ)(struct uverbs_attr_bundl
 	return uverbs_copy_to(attrs, UVERBS_ATTR_COMP_CNTR_READ_RESP_VALUE, &value, sizeof(value));
 }
 
+static int UVERBS_HANDLER(UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE)(
+	struct uverbs_attr_bundle *attrs)
+{
+	struct ib_comp_action *ca =
+		uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_HANDLE);
+	struct ib_pd *pd =
+		uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_PD_HANDLE);
+	int ret;
+
+	if (!ca->device->ops.comp_action_wr_trigger_enable)
+		return -EOPNOTSUPP;
+
+	if (ca->pd)
+		return -EBUSY;
+
+	ret = ca->device->ops.comp_action_wr_trigger_enable(ca, pd, attrs);
+	if (ret)
+		return ret;
+
+	ca->pd = pd;
+	atomic_inc(&pd->usecnt);
+
+	return uverbs_copy_to(attrs, UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_RESP_TRIGGER_ID,
+			      &ca->trigger_id, sizeof(ca->trigger_id));
+}
+
 DECLARE_UVERBS_NAMED_METHOD(
 	UVERBS_METHOD_COMP_CNTR_CREATE,
 	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_CNTR_CREATE_HANDLE,
@@ -164,13 +192,28 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(u64),
 			    UA_MANDATORY));
 
+DECLARE_UVERBS_NAMED_METHOD(
+	UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_HANDLE,
+			UVERBS_OBJECT_COMP_ACTION,
+			UVERBS_ACCESS_WRITE,
+			UA_MANDATORY),
+	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_PD_HANDLE,
+			UVERBS_OBJECT_PD,
+			UVERBS_ACCESS_READ,
+			UA_MANDATORY),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_RESP_TRIGGER_ID,
+			    UVERBS_ATTR_TYPE(u32),
+			    UA_MANDATORY));
+
 DECLARE_UVERBS_NAMED_OBJECT(
 	UVERBS_OBJECT_COMP_ACTION,
 	UVERBS_TYPE_ALLOC_IDR(uverbs_free_comp_action),
 	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_CREATE),
 	&UVERBS_METHOD(UVERBS_METHOD_COMP_ACTION_DESTROY),
 	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_MODIFY),
-	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_READ));
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_READ),
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE));
 
 const struct uapi_definition uverbs_def_obj_comp_action[] = {
 	UAPI_DEF_CHAIN_OBJ_TREE_NAMED(UVERBS_OBJECT_COMP_ACTION,
diff --git a/drivers/infiniband/core/uverbs_std_types_device.c b/drivers/infiniband/core/uverbs_std_types_device.c
index 31993b97d88d..e6df939617fb 100644
--- a/drivers/infiniband/core/uverbs_std_types_device.c
+++ b/drivers/infiniband/core/uverbs_std_types_device.c
@@ -520,6 +520,23 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_COMP_ACTION_CAPS)(
 	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_QP_ATTACH_OPS,
 			     &caps.cntr_supported_qp_attach_ops,
 			     sizeof(caps.cntr_supported_qp_attach_ops));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CAP_FLAGS,
+			     &caps.cap_flags, sizeof(caps.cap_flags));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_TRIGGER_IDS,
+			     &caps.max_trigger_ids, sizeof(caps.max_trigger_ids));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs,
+			     UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_WR_TRIGGER_OPS,
+			     &caps.cntr_supported_wr_trigger_ops,
+			     sizeof(caps.cntr_supported_wr_trigger_ops));
 	return IS_UVERBS_COPY_ERR(ret) ? ret : 0;
 }
 
@@ -604,6 +621,15 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(u64),
 			    UA_OPTIONAL),
 	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_QP_ATTACH_OPS,
+			    UVERBS_ATTR_TYPE(u32),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CAP_FLAGS,
+			    UVERBS_ATTR_TYPE(u32),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_TRIGGER_IDS,
+			    UVERBS_ATTR_TYPE(u32),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_WR_TRIGGER_OPS,
 			    UVERBS_ATTR_TYPE(u32),
 			    UA_OPTIONAL));
 
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index d56bfb3b51fd..8c63809f3547 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -1758,6 +1758,24 @@ enum ib_qp_attach_comp_action_op {
 		IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE,
 };
 
+enum ib_comp_action_cap_flags {
+	IB_COMP_ACTION_CAP_WR_TRIGGER = IB_UVERBS_COMP_ACTION_CAP_WR_TRIGGER,
+	IB_COMP_ACTION_CAP_WR_TRIGGER_WITH_DATA = IB_UVERBS_COMP_ACTION_CAP_WR_TRIGGER_WITH_DATA,
+};
+
+enum ib_comp_action_wr_trigger_op {
+	IB_COMP_ACTION_WR_TRIGGER_OP_SEND = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_SEND,
+	IB_COMP_ACTION_WR_TRIGGER_OP_RECV = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RECV,
+	IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ,
+	IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ =
+		IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ,
+	IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE = IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE,
+	IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE =
+		IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE,
+	IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM =
+		IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM,
+};
+
 enum ib_comp_action_type {
 	IB_COMP_ACTION_TYPE_CNTR,
 };
@@ -1766,12 +1784,18 @@ struct ib_comp_action_caps {
 	u64 cntr_max_value;
 	u32 max_cntr_actions;
 	u32 cntr_supported_qp_attach_ops; /* Bitmask of enum ib_qp_attach_comp_action_op */
+	u32 cap_flags; /* Bitmask of enum ib_comp_action_cap_flags */
+	u32 max_trigger_ids;
+	u32 cntr_supported_wr_trigger_ops; /* Bitmask of enum ib_comp_action_wr_trigger_op */
 };
 
 struct ib_comp_action {
 	struct ib_device *device;
 	struct ib_uobject *uobject;
 	enum ib_comp_action_type type;
+	/* Set when work requests are allowed to trigger the action */
+	struct ib_pd *pd;
+	u32 trigger_id;
 	atomic_t usecnt;
 	struct rdma_restrack_entry res;
 };
@@ -2704,6 +2728,14 @@ struct ib_device_ops {
 	int (*modify_comp_cntr)(struct ib_comp_action *ca, enum ib_comp_cntr_entry entry,
 				enum ib_comp_cntr_modify_op op, u64 value);
 	int (*read_comp_cntr)(struct ib_comp_action *ca, enum ib_comp_cntr_entry entry, u64 *value);
+	/*
+	 * comp_action_wr_trigger_enable - Allocate a trigger ID that work
+	 * requests on QPs of @pd use to trigger the action, and set it in
+	 * ca->trigger_id. The ID is released by destroy_comp_action.
+	 */
+	int (*comp_action_wr_trigger_enable)(struct ib_comp_action *ca,
+					     struct ib_pd *pd,
+					     struct uverbs_attr_bundle *attrs);
 	int (*query_comp_action_caps)(struct ib_device *dev,
 				      struct ib_comp_action_caps *caps,
 				      struct uverbs_attr_bundle *attrs);
diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
index b8bd331e8ef9..32951be152e2 100644
--- a/include/uapi/rdma/ib_user_ioctl_cmds.h
+++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
@@ -99,6 +99,9 @@ enum uverbs_attrs_query_comp_action_caps_attr_ids {
 	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_CNTR_ACTIONS,
 	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_MAX_VALUE,
 	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_QP_ATTACH_OPS,
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CAP_FLAGS,
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_TRIGGER_IDS,
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_WR_TRIGGER_OPS,
 };
 
 enum uverbs_attrs_get_context_flags {
@@ -464,6 +467,7 @@ enum uverbs_methods_comp_action {
 	UVERBS_METHOD_COMP_ACTION_DESTROY,
 	UVERBS_METHOD_COMP_CNTR_MODIFY,
 	UVERBS_METHOD_COMP_CNTR_READ,
+	UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE,
 };
 
 enum uverbs_attrs_comp_cntr_create_cmd_attr_ids {
@@ -487,4 +491,10 @@ enum uverbs_attrs_comp_cntr_read_cmd_attr_ids {
 	UVERBS_ATTR_COMP_CNTR_READ_RESP_VALUE,
 };
 
+enum uverbs_attrs_comp_action_wr_trigger_enable_cmd_attr_ids {
+	UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_HANDLE,
+	UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_PD_HANDLE,
+	UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_RESP_TRIGGER_ID,
+};
+
 #endif
diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
index 63734ca15518..be6325773f99 100644
--- a/include/uapi/rdma/ib_user_ioctl_verbs.h
+++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
@@ -321,4 +321,19 @@ enum ib_uverbs_qp_attach_comp_action_op {
 	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE = 1 << 5,
 };
 
+enum ib_uverbs_comp_action_cap_flags {
+	IB_UVERBS_COMP_ACTION_CAP_WR_TRIGGER = 1 << 0,
+	IB_UVERBS_COMP_ACTION_CAP_WR_TRIGGER_WITH_DATA = 1 << 1,
+};
+
+enum ib_uverbs_comp_action_wr_trigger_op {
+	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_SEND = 1 << 0,
+	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RECV = 1 << 1,
+	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ = 1 << 2,
+	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ = 1 << 3,
+	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE = 1 << 4,
+	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE = 1 << 5,
+	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM = 1 << 6,
+};
+
 #endif
-- 
2.47.3

