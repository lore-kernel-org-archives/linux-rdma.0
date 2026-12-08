Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747913;
	b=IlV/Wkd7KSdV6lWm39x0y9kqG+W+0DAEh5n3SoKbSijg218y8t7hL6vsXwCuz5KHYwk2
	 f3yxzru13d/gqJGag8PYBzK1IXs+eqzHmHlIKTqetEGZiBi3M17ww9LxfmHNnftZFgYMu
	 uLSMwH7irQFdKlp50I4fS6gWmsPWcUEcwpN8IYS89GQJmIDp+qHORqxCBqdHOt5zsEWcc
	 f4vqnGfzodS+wBDnPW6bcu5yHDteaWa4eVH4pplwzFI8l2YG8Q4NByFlfpJ+5ztZpRhDs
	 WN51UA2vcFVysh2o28Rk1jhTfOEkNKGBQLqopQZ3PW+URu0eBgJtrl4UbFUhtoMYSgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747913;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=EpmW4OJZHLogz+NqMkDxQ9y46/B5fBxjQF9TgtwQzyY=;
	b=uzVNlA5tK+keRnPpuyJQy//Xv4aE4u6xhHgtAK3c8LR22yYEtwrUvGgpXUSKJy7zFHS9
	 BnizMZncpwfN6FmW1MuXQwmaGBxF4W4UVCyl6BvQ4OA8uHFTX5W0Oas3zTx5voHkeauqb
	 H0163Q2B2G+Gi1mk8SNitpzrn2RT1rKCgMI+9Y8PeVpav8FZJavm9qJbgxZOgrxJ3slej
	 vHtmZrVkAuK4b2Qm7ki20sLybCEQGRhJXFptSP2zWBqQIM4F9UFjfCFDNiW4HnwBDONeX
	 9wjWaC2Jr2w9Leu7paVxTZMSLGQDJb3BKnPnpWN6rNZw8OzGrdAtEEuyOEkLH1tqzWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DDjsMWa4;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF52606A336
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF52606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DDjsMWa4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796747913; x=1828283913;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EpmW4OJZHLogz+NqMkDxQ9y46/B5fBxjQF9TgtwQzyY=;
  b=DDjsMWa4I1uzUDmzleYen+MDWtc36WgKmu9ZY6mc7r5xqP1gwJu7EBuQ
   LgSKimpEa95osZhB/AoqvcvtVVsGlo4ibSCfAL/ESUHjF3IbvJTXFWixf
   tz3CaEwmWUXQ7HASuDG7t4VNTjrJGJRhgcxAJmKTb2YqEkZ1Uj0D3wdC6
   jsqcSUjf/3CdszZekQWvJZsb1vv4PiuEfGqGFImTxPvB0i3cWtfNV+cHa
   xBRaAte07m2P3GSXNVYj0XFhTF2Moo49cTDgaJT73yA2dIAdcOLMHEANz
   APdLJVY/Xvn0D+KSDUg9/IOZBu4tffkD2Ed8oDFWzi7zWU4Oldncy9RPx
   w==;
X-CSE-ConnectionGUID: rY+mwZuISR2D1cqwS5Nr9g==
X-CSE-MsgGUID: 5EWdAKqaQYKmMOxRi2+Kdg==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36246597"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:38:33 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:6536]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.165:2525] with esmtp (Farcaster)
 id 0e07066a-118a-424f-9641-85edfebe6e27; Tue, 8 Dec 2026 16:38:32 +0000 (UTC)
X-Farcaster-Flow-ID: 0e07066a-118a-424f-9641-85edfebe6e27
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 16:38:32 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 16:38:31 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>, "Ilia
 Kolominsky" <ikolomin@amazon.com>
Subject: [PATCH for-next 3/7] RDMA/core: Add memory Completion Actions
Date: Tue, 8 Dec 2026 16:38:14 +0000
Message-ID: <20261208163818.18476-4-mrgolin@amazon.com>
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

From: Ilia Kolominsky <ikolomin@amazon.com>

Add a completion action method that creates a memory completion
action, the device operation that drivers implement, and the memory
action capabilities (maximum number of memory actions and the work
request types that can trigger them).

When triggered, a memory completion action modifies modify_size bytes
(1, 2 or 4) of its target memory, as the modify type defines. The
target can be described by an optional UMEM attribute, as a virtual
address or as a dma-buf, from which the driver pins it.

Signed-off-by: Ilia Kolominsky <ikolomin@amazon.com>
Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/core/device.c              |  1 +
 .../core/uverbs_std_types_comp_action.c       | 62 ++++++++++++++++++-
 .../infiniband/core/uverbs_std_types_device.c | 18 ++++++
 include/rdma/ib_verbs.h                       | 21 +++++++
 include/uapi/rdma/ib_user_ioctl_cmds.h        | 10 +++
 include/uapi/rdma/ib_user_ioctl_verbs.h       |  4 ++
 6 files changed, 115 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/device.c b/drivers/infiniband/core/device.c
index 2a12b8edb12a..309ff819673d 100644
--- a/drivers/infiniband/core/device.c
+++ b/drivers/infiniband/core/device.c
@@ -2928,6 +2928,7 @@ void ib_set_device_ops(struct ib_device *dev, const struct ib_device_ops *ops)
 	SET_DEVICE_OP(dev_ops, create_counters);
 	SET_DEVICE_OP(dev_ops, create_cq);
 	SET_DEVICE_OP(dev_ops, create_comp_cntr);
+	SET_DEVICE_OP(dev_ops, create_comp_mem_action);
 	SET_DEVICE_OP(dev_ops, create_user_cq);
 	SET_DEVICE_OP(dev_ops, create_flow);
 	SET_DEVICE_OP(dev_ops, create_qp);
diff --git a/drivers/infiniband/core/uverbs_std_types_comp_action.c b/drivers/infiniband/core/uverbs_std_types_comp_action.c
index 26f73845ed61..fba6b50c3061 100644
--- a/drivers/infiniband/core/uverbs_std_types_comp_action.c
+++ b/drivers/infiniband/core/uverbs_std_types_comp_action.c
@@ -70,6 +70,50 @@ static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_CREATE)(struct uverbs_attr_bun
 	return ret;
 }
 
+static int UVERBS_HANDLER(UVERBS_METHOD_COMP_MEM_ACTION_CREATE)(struct uverbs_attr_bundle *attrs)
+{
+	struct ib_uobject *uobj =
+		uverbs_attr_get_uobject(attrs, UVERBS_ATTR_COMP_MEM_ACTION_CREATE_HANDLE);
+	struct ib_device *ib_dev = attrs->context->device;
+	struct ib_comp_mem_action_attr attr = {};
+	struct ib_comp_action *ca;
+	int ret;
+
+	if (!ib_dev->ops.create_comp_mem_action)
+		return -EOPNOTSUPP;
+
+	ret = uverbs_get_const(&attr.modify_type, attrs,
+			       UVERBS_ATTR_COMP_MEM_ACTION_CREATE_MODIFY_TYPE);
+	if (ret)
+		return ret;
+
+	ret = uverbs_copy_from(&attr.modify_size, attrs,
+			       UVERBS_ATTR_COMP_MEM_ACTION_CREATE_MODIFY_SIZE);
+	if (ret)
+		return ret;
+
+	if (attr.modify_size != 1 && attr.modify_size != 2 && attr.modify_size != 4)
+		return -EINVAL;
+
+	ca = rdma_zalloc_drv_obj(ib_dev, ib_comp_action);
+	if (!ca)
+		return -ENOMEM;
+
+	ca->device = ib_dev;
+	ca->uobject = uobj;
+	ca->type = IB_COMP_ACTION_TYPE_MEM;
+
+	ret = ib_dev->ops.create_comp_mem_action(ca, &attr, attrs);
+	if (ret) {
+		kfree(ca);
+		return ret;
+	}
+
+	uobj->object = ca;
+	uverbs_finalize_uobj_create(attrs, UVERBS_ATTR_COMP_MEM_ACTION_CREATE_HANDLE);
+	return 0;
+}
+
 static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_MODIFY)(struct uverbs_attr_bundle *attrs)
 {
 	struct ib_comp_action *ca = uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_CNTR_MODIFY_HANDLE);
@@ -206,6 +250,21 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(u32),
 			    UA_MANDATORY));
 
+DECLARE_UVERBS_NAMED_METHOD(
+	UVERBS_METHOD_COMP_MEM_ACTION_CREATE,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_MEM_ACTION_CREATE_HANDLE,
+			UVERBS_OBJECT_COMP_ACTION,
+			UVERBS_ACCESS_NEW,
+			UA_MANDATORY),
+	UVERBS_ATTR_UMEM(UVERBS_ATTR_COMP_MEM_ACTION_CREATE_BUF_UMEM,
+			 UA_OPTIONAL),
+	UVERBS_ATTR_PTR_IN(UVERBS_ATTR_COMP_MEM_ACTION_CREATE_MODIFY_SIZE,
+			   UVERBS_ATTR_TYPE(u32),
+			   UA_MANDATORY),
+	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_COMP_MEM_ACTION_CREATE_MODIFY_TYPE,
+			     enum ib_uverbs_comp_mem_action_modify_type,
+			     UA_MANDATORY));
+
 DECLARE_UVERBS_NAMED_OBJECT(
 	UVERBS_OBJECT_COMP_ACTION,
 	UVERBS_TYPE_ALLOC_IDR(uverbs_free_comp_action),
@@ -213,7 +272,8 @@ DECLARE_UVERBS_NAMED_OBJECT(
 	&UVERBS_METHOD(UVERBS_METHOD_COMP_ACTION_DESTROY),
 	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_MODIFY),
 	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_READ),
-	&UVERBS_METHOD(UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE));
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE),
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_MEM_ACTION_CREATE));
 
 const struct uapi_definition uverbs_def_obj_comp_action[] = {
 	UAPI_DEF_CHAIN_OBJ_TREE_NAMED(UVERBS_OBJECT_COMP_ACTION,
diff --git a/drivers/infiniband/core/uverbs_std_types_device.c b/drivers/infiniband/core/uverbs_std_types_device.c
index e6df939617fb..597213febed8 100644
--- a/drivers/infiniband/core/uverbs_std_types_device.c
+++ b/drivers/infiniband/core/uverbs_std_types_device.c
@@ -537,6 +537,18 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_COMP_ACTION_CAPS)(
 			     UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_WR_TRIGGER_OPS,
 			     &caps.cntr_supported_wr_trigger_ops,
 			     sizeof(caps.cntr_supported_wr_trigger_ops));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_MEM_ACTIONS,
+			     &caps.max_mem_actions, sizeof(caps.max_mem_actions));
+	if (IS_UVERBS_COPY_ERR(ret))
+		return ret;
+
+	ret = uverbs_copy_to(attrs,
+			     UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MEM_SUPPORTED_WR_TRIGGER_OPS,
+			     &caps.mem_supported_wr_trigger_ops,
+			     sizeof(caps.mem_supported_wr_trigger_ops));
 	return IS_UVERBS_COPY_ERR(ret) ? ret : 0;
 }
 
@@ -630,6 +642,12 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(u32),
 			    UA_OPTIONAL),
 	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_WR_TRIGGER_OPS,
+			    UVERBS_ATTR_TYPE(u32),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_MEM_ACTIONS,
+			    UVERBS_ATTR_TYPE(u32),
+			    UA_OPTIONAL),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MEM_SUPPORTED_WR_TRIGGER_OPS,
 			    UVERBS_ATTR_TYPE(u32),
 			    UA_OPTIONAL));
 
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index 8c63809f3547..c091f8f79481 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -1778,6 +1778,17 @@ enum ib_comp_action_wr_trigger_op {
 
 enum ib_comp_action_type {
 	IB_COMP_ACTION_TYPE_CNTR,
+	IB_COMP_ACTION_TYPE_MEM,
+};
+
+enum ib_comp_mem_action_modify_type {
+	IB_COMP_MEM_ACTION_MODIFY_SET_INITIATOR_OFF_VAL =
+		IB_UVERBS_COMP_MEM_ACTION_MODIFY_SET_INITIATOR_OFF_VAL,
+};
+
+struct ib_comp_mem_action_attr {
+	u32 modify_size;
+	enum ib_comp_mem_action_modify_type modify_type;
 };
 
 struct ib_comp_action_caps {
@@ -1787,6 +1798,8 @@ struct ib_comp_action_caps {
 	u32 cap_flags; /* Bitmask of enum ib_comp_action_cap_flags */
 	u32 max_trigger_ids;
 	u32 cntr_supported_wr_trigger_ops; /* Bitmask of enum ib_comp_action_wr_trigger_op */
+	u32 max_mem_actions;
+	u32 mem_supported_wr_trigger_ops; /* Bitmask of enum ib_comp_action_wr_trigger_op */
 };
 
 struct ib_comp_action {
@@ -2724,6 +2737,14 @@ struct ib_device_ops {
 	void (*post_destroy_cq)(struct ib_cq *cq);
 	int (*create_comp_cntr)(struct ib_comp_action *ca,
 				struct uverbs_attr_bundle *attrs);
+	/*
+	 * create_comp_mem_action - The driver obtains the target memory, if it
+	 * needs one, from the optional UVERBS_ATTR_COMP_MEM_ACTION_CREATE_BUF_UMEM
+	 * attribute.
+	 */
+	int (*create_comp_mem_action)(struct ib_comp_action *ca,
+				      const struct ib_comp_mem_action_attr *attr,
+				      struct uverbs_attr_bundle *attrs);
 	int (*destroy_comp_action)(struct ib_comp_action *ca);
 	int (*modify_comp_cntr)(struct ib_comp_action *ca, enum ib_comp_cntr_entry entry,
 				enum ib_comp_cntr_modify_op op, u64 value);
diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
index 32951be152e2..f08b35951f3b 100644
--- a/include/uapi/rdma/ib_user_ioctl_cmds.h
+++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
@@ -102,6 +102,8 @@ enum uverbs_attrs_query_comp_action_caps_attr_ids {
 	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CAP_FLAGS,
 	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_TRIGGER_IDS,
 	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_WR_TRIGGER_OPS,
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_MEM_ACTIONS,
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MEM_SUPPORTED_WR_TRIGGER_OPS,
 };
 
 enum uverbs_attrs_get_context_flags {
@@ -468,6 +470,7 @@ enum uverbs_methods_comp_action {
 	UVERBS_METHOD_COMP_CNTR_MODIFY,
 	UVERBS_METHOD_COMP_CNTR_READ,
 	UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE,
+	UVERBS_METHOD_COMP_MEM_ACTION_CREATE,
 };
 
 enum uverbs_attrs_comp_cntr_create_cmd_attr_ids {
@@ -497,4 +500,11 @@ enum uverbs_attrs_comp_action_wr_trigger_enable_cmd_attr_ids {
 	UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_RESP_TRIGGER_ID,
 };
 
+enum uverbs_attrs_comp_mem_action_create_cmd_attr_ids {
+	UVERBS_ATTR_COMP_MEM_ACTION_CREATE_HANDLE,
+	UVERBS_ATTR_COMP_MEM_ACTION_CREATE_BUF_UMEM,
+	UVERBS_ATTR_COMP_MEM_ACTION_CREATE_MODIFY_SIZE,
+	UVERBS_ATTR_COMP_MEM_ACTION_CREATE_MODIFY_TYPE,
+};
+
 #endif
diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
index be6325773f99..77294918c5ac 100644
--- a/include/uapi/rdma/ib_user_ioctl_verbs.h
+++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
@@ -336,4 +336,8 @@ enum ib_uverbs_comp_action_wr_trigger_op {
 	IB_UVERBS_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM = 1 << 6,
 };
 
+enum ib_uverbs_comp_mem_action_modify_type {
+	IB_UVERBS_COMP_MEM_ACTION_MODIFY_SET_INITIATOR_OFF_VAL,
+};
+
 #endif
-- 
2.47.3

