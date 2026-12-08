Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747914;
	b=qWBKvus6tNjIsEdvNs2IhpAS3ccBWyBtqt8dbvnZOOZ18CNzN3WXuWhXKNKL7tqJCt/s
	 jaw4LBPQ1olZMDmBm/vPBYz1n2N6TJuJDIzzaohSWTg7px0Xn1oxuM+xAo+Myd/xJVDfi
	 /+Ie12ceEOCk4A3gIXc/gV+/guINoXJy4H85/tCFtGIF+WodC+DxiRExhLmTnoFB4IrR6
	 PTN/okxHKWHMdyl9RN5XPyLjhm82kEtm94ENcsjDVX2ykGS1OIAdWXUNQii9T7YGYktMq
	 GR5HA0/2Pm1slKcxiY9EsYxccdYI+vt56Y9oCTvqjwaBAYb6+sG/qlBZ1q1fvd8AS1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747914;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=/UEAm3glJJsmQbQaHoeuNsBl8LUWDWYkHQ4DfB1G/Ws=;
	b=uPFu6Zb7RnOhk15aii7GfKZ1lW748K2aJ5wToZ33d1O4gy8n+WQW0korSG0iEbMnM8QN
	 Y2aT/8B/f476pvOmdy4DNOhXHhnOpBbVHv0krig2yEh8lIxWy/HSuPFNoAT0KDNach1a+
	 3FRDKylE8TgkRY3OUinEVHsJi6NZih75XQJEGlghsYO5DEPZ1a+pk4wFVZqnY/HXITtzH
	 KGSW/eFwxg2us0kvVGSHmGFaXjjoFnm3mafCUWAje4jtIe7lomOGyFA89VM+vNrDqNg+T
	 tqi4Z9CRZBM8jAKmXY69Df5qq3AXGyrKaL8+5T4wE+Vvl5r8pLytW0b7tLCjyIm847g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=F5c6iWDV;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02700606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02700606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=F5c6iWDV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796747912; x=1828283912;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/UEAm3glJJsmQbQaHoeuNsBl8LUWDWYkHQ4DfB1G/Ws=;
  b=F5c6iWDVFXLKxxiRMrY51peaJpP4VvFtiyN4Hj+MNbG3YVxW0eQ/up4U
   ooECVxMpNBt5P64XXjmTs5zlOGKJE8mCbKOcKnRqKgak2Fy4cJrGda9RI
   mZx/L0fx1A6X6PJYw0VBe3lpVNNxTlEjKT0A2oSka1btRSVkXc76lp09J
   BD5AzGHxJhXt8/kKGAfgxdLJKx0XYdVsYmd/DCTprX/BS43nOg/mkjTPt
   01PrDEvffz3r16v5PD3m1N4Pieo+42l1DB1ERAjge7IxWiT1MRXjuEpgI
   NDLQ1GbZ96Yhzw8f7bt15bw2LmDtHKHyeC0WRBahmn8v8S0oLhyU4ySaI
   g==;
X-CSE-ConnectionGUID: Z11Un/yIRnW3ph36J8z3ww==
X-CSE-MsgGUID: IZqLqgJcSn+7Go8bHfh+/A==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36286192"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:38:30 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:25542]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 55a18e19-c8ca-4d8e-b2b8-9bedd5f6359f; Tue, 8 Dec 2026 16:38:30 +0000 (UTC)
X-Farcaster-Flow-ID: 55a18e19-c8ca-4d8e-b2b8-9bedd5f6359f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 16:38:29 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 16:38:27 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>,
	"Yonatan Nachum" <ynachum@amazon.com>
Subject: [PATCH for-next 1/7] RDMA/core: Rename Completion Counters object to Completion Actions
Date: Tue, 8 Dec 2026 16:38:12 +0000
Message-ID: <20261208163818.18476-2-mrgolin@amazon.com>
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

Completion counters are one way for the device to report completions
without a CQ, and other ways, such as writing to user memory or
triggering per work request, fit the same object model. Keeping the
counter-specific name on the uverbs object and driver ops would mean
either adding a separate object for every new kind of completion action,
or reusing the counter object and its counter-named methods for actions
that are not counters.

Rename the completion counter uverbs object to completion actions and
treat counters as one action type within it. Destroy, the QP attach
method and the capabilities query become generic, while create, modify
and read stay counter methods and keep their counter names on the
completion action object. This lets each future action type add its own
create method with its own attributes. The counter capabilities carry a
counter prefix so that capabilities of other action types can sit next
to them, and the kernel object records its action type. The object,
method and attribute IDs are unchanged, so existing userspace keeps
working and there is no functional change.

Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/core/Makefile              |   2 +-
 drivers/infiniband/core/device.c              |   8 +-
 drivers/infiniband/core/nldev.c               |   8 +-
 drivers/infiniband/core/rdma_core.h           |   2 +-
 drivers/infiniband/core/restrack.c            |   2 +-
 .../core/uverbs_std_types_comp_action.c       | 179 ++++++++++++++++++
 .../core/uverbs_std_types_comp_cntr.c         | 172 -----------------
 .../infiniband/core/uverbs_std_types_device.c |  32 ++--
 drivers/infiniband/core/uverbs_std_types_qp.c |  52 ++---
 drivers/infiniband/core/uverbs_uapi.c         |   2 +-
 drivers/infiniband/core/verbs.c               |  12 +-
 drivers/infiniband/hw/efa/efa.h               |  20 +-
 drivers/infiniband/hw/efa/efa_main.c          |   8 +-
 drivers/infiniband/hw/efa/efa_verbs.c         | 120 ++++++------
 include/rdma/ib_verbs.h                       |  59 +++---
 include/uapi/rdma/efa-abi.h                   |   4 +-
 include/uapi/rdma/ib_user_ioctl_cmds.h        |  52 ++---
 include/uapi/rdma/ib_user_ioctl_verbs.h       |  14 +-
 18 files changed, 381 insertions(+), 367 deletions(-)
 create mode 100644 drivers/infiniband/core/uverbs_std_types_comp_action.c
 delete mode 100644 drivers/infiniband/core/uverbs_std_types_comp_cntr.c

diff --git a/drivers/infiniband/core/Makefile b/drivers/infiniband/core/Makefile
index 47ef6b0afd29..6204e97706b2 100644
--- a/drivers/infiniband/core/Makefile
+++ b/drivers/infiniband/core/Makefile
@@ -38,7 +38,7 @@ ib_umad-y :=			user_mad.o
 ib_uverbs-y :=			uverbs_main.o uverbs_cmd.o uverbs_marshall.o \
 				uverbs_std_types.o uverbs_ioctl.o \
 				uverbs_std_types_cq.o \
-				uverbs_std_types_comp_cntr.o \
+				uverbs_std_types_comp_action.o \
 				uverbs_std_types_dmabuf.o \
 				uverbs_std_types_dmah.o \
 				uverbs_std_types_flow_action.o uverbs_std_types_dm.o \
diff --git a/drivers/infiniband/core/device.c b/drivers/infiniband/core/device.c
index aa91ce330ce8..e78ed614ca31 100644
--- a/drivers/infiniband/core/device.c
+++ b/drivers/infiniband/core/device.c
@@ -2947,7 +2947,7 @@ void ib_set_device_ops(struct ib_device *dev, const struct ib_device_ops *ops)
 	SET_DEVICE_OP(dev_ops, destroy_ah);
 	SET_DEVICE_OP(dev_ops, destroy_counters);
 	SET_DEVICE_OP(dev_ops, destroy_cq);
-	SET_DEVICE_OP(dev_ops, destroy_comp_cntr);
+	SET_DEVICE_OP(dev_ops, destroy_comp_action);
 	SET_DEVICE_OP(dev_ops, destroy_flow);
 	SET_DEVICE_OP(dev_ops, destroy_flow_action);
 	SET_DEVICE_OP(dev_ops, destroy_qp);
@@ -2999,7 +2999,7 @@ void ib_set_device_ops(struct ib_device *dev, const struct ib_device_ops *ops)
 	SET_DEVICE_OP(dev_ops, modify_hw_stat);
 	SET_DEVICE_OP(dev_ops, modify_port);
 	SET_DEVICE_OP(dev_ops, modify_qp);
-	SET_DEVICE_OP(dev_ops, qp_attach_comp_cntr);
+	SET_DEVICE_OP(dev_ops, qp_attach_comp_action);
 	SET_DEVICE_OP(dev_ops, modify_srq);
 	SET_DEVICE_OP(dev_ops, modify_wq);
 	SET_DEVICE_OP(dev_ops, peek_cq);
@@ -3013,7 +3013,7 @@ void ib_set_device_ops(struct ib_device *dev, const struct ib_device_ops *ops)
 	SET_DEVICE_OP(dev_ops, post_srq_recv);
 	SET_DEVICE_OP(dev_ops, process_mad);
 	SET_DEVICE_OP(dev_ops, query_ah);
-	SET_DEVICE_OP(dev_ops, query_comp_cntr_caps);
+	SET_DEVICE_OP(dev_ops, query_comp_action_caps);
 	SET_DEVICE_OP(dev_ops, query_device);
 	SET_DEVICE_OP(dev_ops, query_gid);
 	SET_DEVICE_OP(dev_ops, query_pkey);
@@ -3040,7 +3040,7 @@ void ib_set_device_ops(struct ib_device *dev, const struct ib_device_ops *ops)
 	SET_OBJ_SIZE(dev_ops, ib_ah);
 	SET_OBJ_SIZE(dev_ops, ib_counters);
 	SET_OBJ_SIZE(dev_ops, ib_cq);
-	SET_OBJ_SIZE(dev_ops, ib_comp_cntr);
+	SET_OBJ_SIZE(dev_ops, ib_comp_action);
 	SET_OBJ_SIZE(dev_ops, ib_dmah);
 	SET_OBJ_SIZE(dev_ops, ib_mw);
 	SET_OBJ_SIZE(dev_ops, ib_pd);
diff --git a/drivers/infiniband/core/nldev.c b/drivers/infiniband/core/nldev.c
index 849a5db54e1c..5ea2ed95678f 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -454,7 +454,7 @@ static int fill_res_info(struct sk_buff *msg, struct ib_device *device,
 		[RDMA_RESTRACK_COMP_CNTR] = "comp_cntr",
 	};
 
-	struct ib_comp_cntr_caps comp_cntr_caps = {};
+	struct ib_comp_action_caps comp_action_caps = {};
 	struct nlattr *table_attr;
 	u64 curr, max;
 	int ret, i;
@@ -466,8 +466,8 @@ static int fill_res_info(struct sk_buff *msg, struct ib_device *device,
 	if (!table_attr)
 		return -EMSGSIZE;
 
-	if (device->ops.query_comp_cntr_caps)
-		device->ops.query_comp_cntr_caps(device, &comp_cntr_caps, NULL);
+	if (device->ops.query_comp_action_caps)
+		device->ops.query_comp_action_caps(device, &comp_action_caps, NULL);
 
 	for (i = 0; i < RDMA_RESTRACK_MAX; i++) {
 		if (!names[i])
@@ -490,7 +490,7 @@ static int fill_res_info(struct sk_buff *msg, struct ib_device *device,
 			max = device->attrs.max_srq;
 			break;
 		case RDMA_RESTRACK_COMP_CNTR:
-			max = comp_cntr_caps.max_counters;
+			max = comp_action_caps.max_cntr_actions;
 			break;
 		default:
 			max = 0;
diff --git a/drivers/infiniband/core/rdma_core.h b/drivers/infiniband/core/rdma_core.h
index 9de14e625dd3..bc29e4abd8c7 100644
--- a/drivers/infiniband/core/rdma_core.h
+++ b/drivers/infiniband/core/rdma_core.h
@@ -164,7 +164,7 @@ void uverbs_user_mmap_disassociate(struct ib_uverbs_file *ufile);
 
 extern const struct uapi_definition uverbs_def_obj_async_fd[];
 extern const struct uapi_definition uverbs_def_obj_counters[];
-extern const struct uapi_definition uverbs_def_obj_comp_cntr[];
+extern const struct uapi_definition uverbs_def_obj_comp_action[];
 extern const struct uapi_definition uverbs_def_obj_cq[];
 extern const struct uapi_definition uverbs_def_obj_device[];
 extern const struct uapi_definition uverbs_def_obj_dm[];
diff --git a/drivers/infiniband/core/restrack.c b/drivers/infiniband/core/restrack.c
index a8b838fdc7b5..2b1156aadea6 100644
--- a/drivers/infiniband/core/restrack.c
+++ b/drivers/infiniband/core/restrack.c
@@ -105,7 +105,7 @@ static struct ib_device *res_to_dev(struct rdma_restrack_entry *res)
 	case RDMA_RESTRACK_DMAH:
 		return container_of(res, struct ib_dmah, res)->device;
 	case RDMA_RESTRACK_COMP_CNTR:
-		return container_of(res, struct ib_comp_cntr, res)->device;
+		return container_of(res, struct ib_comp_action, res)->device;
 	default:
 		WARN_ONCE(true, "Wrong resource tracking type %u\n", res->type);
 		return NULL;
diff --git a/drivers/infiniband/core/uverbs_std_types_comp_action.c b/drivers/infiniband/core/uverbs_std_types_comp_action.c
new file mode 100644
index 000000000000..1c97e785f533
--- /dev/null
+++ b/drivers/infiniband/core/uverbs_std_types_comp_action.c
@@ -0,0 +1,179 @@
+// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
+/*
+ * Copyright Amazon.com, Inc. or its affiliates. All rights reserved.
+ */
+
+#include <rdma/uverbs_std_types.h>
+#include "rdma_core.h"
+#include "uverbs.h"
+#include "restrack.h"
+
+static int uverbs_free_comp_action(struct ib_uobject *uobject, enum rdma_remove_reason why,
+				   struct uverbs_attr_bundle *attrs)
+{
+	struct ib_comp_action *ca = uobject->object;
+	int ret;
+
+	if (atomic_read(&ca->usecnt))
+		return -EBUSY;
+
+	rdma_restrack_begin_del(&ca->res);
+	ret = ca->device->ops.destroy_comp_action(ca);
+	if (ret) {
+		rdma_restrack_abort_del(&ca->res);
+		return ret;
+	}
+
+	rdma_restrack_commit_del(&ca->res);
+	kfree(ca);
+	return 0;
+}
+
+static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_CREATE)(struct uverbs_attr_bundle *attrs)
+{
+	struct ib_uobject *uobj = uverbs_attr_get_uobject(attrs,
+							  UVERBS_ATTR_COMP_CNTR_CREATE_HANDLE);
+	struct ib_device *ib_dev = attrs->context->device;
+	struct ib_comp_action *ca;
+	int ret;
+
+	if (!ib_dev->ops.create_comp_cntr ||
+	    !ib_dev->ops.destroy_comp_action ||
+	    !ib_dev->ops.qp_attach_comp_action)
+		return -EOPNOTSUPP;
+
+	ca = rdma_zalloc_drv_obj(ib_dev, ib_comp_action);
+	if (!ca)
+		return -ENOMEM;
+
+	ca->device = ib_dev;
+	ca->uobject = uobj;
+	ca->type = IB_COMP_ACTION_TYPE_CNTR;
+
+	rdma_restrack_new(&ca->res, RDMA_RESTRACK_COMP_CNTR);
+	rdma_restrack_set_name(&ca->res, NULL);
+
+	ret = ib_dev->ops.create_comp_cntr(ca, attrs);
+	if (ret)
+		goto err_free;
+
+	uobj->object = ca;
+	rdma_restrack_add(&ca->res);
+	uverbs_finalize_uobj_create(attrs, UVERBS_ATTR_COMP_CNTR_CREATE_HANDLE);
+	return 0;
+
+err_free:
+	rdma_restrack_put(&ca->res);
+	kfree(ca);
+	return ret;
+}
+
+static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_MODIFY)(struct uverbs_attr_bundle *attrs)
+{
+	struct ib_comp_action *ca = uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_CNTR_MODIFY_HANDLE);
+	enum ib_comp_cntr_modify_op op;
+	enum ib_comp_cntr_entry entry;
+	u64 value;
+	int ret;
+
+	if (!ca->device->ops.modify_comp_cntr)
+		return -EOPNOTSUPP;
+
+	if (ca->type != IB_COMP_ACTION_TYPE_CNTR)
+		return -EINVAL;
+
+	ret = uverbs_get_const(&entry, attrs, UVERBS_ATTR_COMP_CNTR_MODIFY_ENTRY);
+	if (ret)
+		return ret;
+
+	ret = uverbs_get_const(&op, attrs, UVERBS_ATTR_COMP_CNTR_MODIFY_OP);
+	if (ret)
+		return ret;
+
+	ret = uverbs_copy_from(&value, attrs, UVERBS_ATTR_COMP_CNTR_MODIFY_VALUE);
+	if (ret)
+		return ret;
+
+	return ca->device->ops.modify_comp_cntr(ca, entry, op, value);
+}
+
+static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_READ)(struct uverbs_attr_bundle *attrs)
+{
+	struct ib_comp_action *ca = uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_CNTR_READ_HANDLE);
+	enum ib_comp_cntr_entry entry;
+	u64 value = 0;
+	int ret;
+
+	if (!ca->device->ops.read_comp_cntr)
+		return -EOPNOTSUPP;
+
+	if (ca->type != IB_COMP_ACTION_TYPE_CNTR)
+		return -EINVAL;
+
+	ret = uverbs_get_const(&entry, attrs, UVERBS_ATTR_COMP_CNTR_READ_ENTRY);
+	if (ret)
+		return ret;
+
+	ret = ca->device->ops.read_comp_cntr(ca, entry, &value);
+	if (ret)
+		return ret;
+
+	return uverbs_copy_to(attrs, UVERBS_ATTR_COMP_CNTR_READ_RESP_VALUE, &value, sizeof(value));
+}
+
+DECLARE_UVERBS_NAMED_METHOD(
+	UVERBS_METHOD_COMP_CNTR_CREATE,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_CNTR_CREATE_HANDLE,
+			UVERBS_OBJECT_COMP_ACTION,
+			UVERBS_ACCESS_NEW,
+			UA_MANDATORY));
+
+DECLARE_UVERBS_NAMED_METHOD_DESTROY(
+	UVERBS_METHOD_COMP_ACTION_DESTROY,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_ACTION_DESTROY_HANDLE,
+			UVERBS_OBJECT_COMP_ACTION,
+			UVERBS_ACCESS_DESTROY,
+			UA_MANDATORY));
+
+DECLARE_UVERBS_NAMED_METHOD(
+	UVERBS_METHOD_COMP_CNTR_MODIFY,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_CNTR_MODIFY_HANDLE,
+			UVERBS_OBJECT_COMP_ACTION,
+			UVERBS_ACCESS_WRITE,
+			UA_MANDATORY),
+	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_COMP_CNTR_MODIFY_ENTRY,
+			     enum ib_uverbs_comp_cntr_entry,
+			     UA_MANDATORY),
+	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_COMP_CNTR_MODIFY_OP,
+			     enum ib_uverbs_comp_cntr_modify_op,
+			     UA_MANDATORY),
+	UVERBS_ATTR_PTR_IN(UVERBS_ATTR_COMP_CNTR_MODIFY_VALUE,
+			   UVERBS_ATTR_TYPE(u64),
+			   UA_MANDATORY));
+
+DECLARE_UVERBS_NAMED_METHOD(
+	UVERBS_METHOD_COMP_CNTR_READ,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_COMP_CNTR_READ_HANDLE,
+			UVERBS_OBJECT_COMP_ACTION,
+			UVERBS_ACCESS_READ,
+			UA_MANDATORY),
+	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_COMP_CNTR_READ_ENTRY,
+			     enum ib_uverbs_comp_cntr_entry,
+			     UA_MANDATORY),
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_COMP_CNTR_READ_RESP_VALUE,
+			    UVERBS_ATTR_TYPE(u64),
+			    UA_MANDATORY));
+
+DECLARE_UVERBS_NAMED_OBJECT(
+	UVERBS_OBJECT_COMP_ACTION,
+	UVERBS_TYPE_ALLOC_IDR(uverbs_free_comp_action),
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_CREATE),
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_ACTION_DESTROY),
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_MODIFY),
+	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_READ));
+
+const struct uapi_definition uverbs_def_obj_comp_action[] = {
+	UAPI_DEF_CHAIN_OBJ_TREE_NAMED(UVERBS_OBJECT_COMP_ACTION,
+				      UAPI_DEF_OBJ_NEEDS_FN(destroy_comp_action)),
+	{}
+};
diff --git a/drivers/infiniband/core/uverbs_std_types_comp_cntr.c b/drivers/infiniband/core/uverbs_std_types_comp_cntr.c
deleted file mode 100644
index 2e7de84d94a6..000000000000
--- a/drivers/infiniband/core/uverbs_std_types_comp_cntr.c
+++ /dev/null
@@ -1,172 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
-/*
- * Copyright Amazon.com, Inc. or its affiliates. All rights reserved.
- */
-
-#include <rdma/uverbs_std_types.h>
-#include "rdma_core.h"
-#include "uverbs.h"
-#include "restrack.h"
-
-static int uverbs_free_comp_cntr(struct ib_uobject *uobject, enum rdma_remove_reason why,
-				 struct uverbs_attr_bundle *attrs)
-{
-	struct ib_comp_cntr *cc = uobject->object;
-	int ret;
-
-	if (atomic_read(&cc->usecnt))
-		return -EBUSY;
-
-	rdma_restrack_begin_del(&cc->res);
-	ret = cc->device->ops.destroy_comp_cntr(cc);
-	if (ret) {
-		rdma_restrack_abort_del(&cc->res);
-		return ret;
-	}
-
-	rdma_restrack_commit_del(&cc->res);
-	kfree(cc);
-	return 0;
-}
-
-static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_CREATE)(struct uverbs_attr_bundle *attrs)
-{
-	struct ib_uobject *uobj = uverbs_attr_get_uobject(attrs,
-							  UVERBS_ATTR_CREATE_COMP_CNTR_HANDLE);
-	struct ib_device *ib_dev = attrs->context->device;
-	struct ib_comp_cntr *cc;
-	int ret;
-
-	if (!ib_dev->ops.create_comp_cntr ||
-	    !ib_dev->ops.destroy_comp_cntr ||
-	    !ib_dev->ops.qp_attach_comp_cntr)
-		return -EOPNOTSUPP;
-
-	cc = rdma_zalloc_drv_obj(ib_dev, ib_comp_cntr);
-	if (!cc)
-		return -ENOMEM;
-
-	cc->device = ib_dev;
-	cc->uobject = uobj;
-
-	rdma_restrack_new(&cc->res, RDMA_RESTRACK_COMP_CNTR);
-	rdma_restrack_set_name(&cc->res, NULL);
-
-	ret = ib_dev->ops.create_comp_cntr(cc, attrs);
-	if (ret)
-		goto err_free;
-
-	uobj->object = cc;
-	rdma_restrack_add(&cc->res);
-	uverbs_finalize_uobj_create(attrs, UVERBS_ATTR_CREATE_COMP_CNTR_HANDLE);
-	return 0;
-
-err_free:
-	rdma_restrack_put(&cc->res);
-	kfree(cc);
-	return ret;
-}
-
-static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_MODIFY)(struct uverbs_attr_bundle *attrs)
-{
-	struct ib_comp_cntr *cc = uverbs_attr_get_obj(attrs, UVERBS_ATTR_MODIFY_COMP_CNTR_HANDLE);
-	enum ib_comp_cntr_modify_op op;
-	enum ib_comp_cntr_entry entry;
-	u64 value;
-	int ret;
-
-	if (!cc->device->ops.modify_comp_cntr)
-		return -EOPNOTSUPP;
-
-	ret = uverbs_get_const(&entry, attrs, UVERBS_ATTR_MODIFY_COMP_CNTR_ENTRY);
-	if (ret)
-		return ret;
-
-	ret = uverbs_get_const(&op, attrs, UVERBS_ATTR_MODIFY_COMP_CNTR_OP);
-	if (ret)
-		return ret;
-
-	ret = uverbs_copy_from(&value, attrs, UVERBS_ATTR_MODIFY_COMP_CNTR_VALUE);
-	if (ret)
-		return ret;
-
-	return cc->device->ops.modify_comp_cntr(cc, entry, op, value);
-}
-
-static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_READ)(struct uverbs_attr_bundle *attrs)
-{
-	struct ib_comp_cntr *cc = uverbs_attr_get_obj(attrs, UVERBS_ATTR_READ_COMP_CNTR_HANDLE);
-	enum ib_comp_cntr_entry entry;
-	u64 value = 0;
-	int ret;
-
-	if (!cc->device->ops.read_comp_cntr)
-		return -EOPNOTSUPP;
-
-	ret = uverbs_get_const(&entry, attrs, UVERBS_ATTR_READ_COMP_CNTR_ENTRY);
-	if (ret)
-		return ret;
-
-	ret = cc->device->ops.read_comp_cntr(cc, entry, &value);
-	if (ret)
-		return ret;
-
-	return uverbs_copy_to(attrs, UVERBS_ATTR_READ_COMP_CNTR_RESP_VALUE, &value, sizeof(value));
-}
-
-DECLARE_UVERBS_NAMED_METHOD(
-	UVERBS_METHOD_COMP_CNTR_CREATE,
-	UVERBS_ATTR_IDR(UVERBS_ATTR_CREATE_COMP_CNTR_HANDLE,
-			UVERBS_OBJECT_COMP_CNTR,
-			UVERBS_ACCESS_NEW,
-			UA_MANDATORY));
-
-DECLARE_UVERBS_NAMED_METHOD_DESTROY(
-	UVERBS_METHOD_COMP_CNTR_DESTROY,
-	UVERBS_ATTR_IDR(UVERBS_ATTR_DESTROY_COMP_CNTR_HANDLE,
-			UVERBS_OBJECT_COMP_CNTR,
-			UVERBS_ACCESS_DESTROY,
-			UA_MANDATORY));
-
-DECLARE_UVERBS_NAMED_METHOD(
-	UVERBS_METHOD_COMP_CNTR_MODIFY,
-	UVERBS_ATTR_IDR(UVERBS_ATTR_MODIFY_COMP_CNTR_HANDLE,
-			UVERBS_OBJECT_COMP_CNTR,
-			UVERBS_ACCESS_WRITE,
-			UA_MANDATORY),
-	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_MODIFY_COMP_CNTR_ENTRY,
-			     enum ib_uverbs_comp_cntr_entry,
-			     UA_MANDATORY),
-	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_MODIFY_COMP_CNTR_OP,
-			     enum ib_uverbs_comp_cntr_modify_op,
-			     UA_MANDATORY),
-	UVERBS_ATTR_PTR_IN(UVERBS_ATTR_MODIFY_COMP_CNTR_VALUE,
-			   UVERBS_ATTR_TYPE(u64),
-			   UA_MANDATORY));
-
-DECLARE_UVERBS_NAMED_METHOD(
-	UVERBS_METHOD_COMP_CNTR_READ,
-	UVERBS_ATTR_IDR(UVERBS_ATTR_READ_COMP_CNTR_HANDLE,
-			UVERBS_OBJECT_COMP_CNTR,
-			UVERBS_ACCESS_READ,
-			UA_MANDATORY),
-	UVERBS_ATTR_CONST_IN(UVERBS_ATTR_READ_COMP_CNTR_ENTRY,
-			     enum ib_uverbs_comp_cntr_entry,
-			     UA_MANDATORY),
-	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_READ_COMP_CNTR_RESP_VALUE,
-			    UVERBS_ATTR_TYPE(u64),
-			    UA_MANDATORY));
-
-DECLARE_UVERBS_NAMED_OBJECT(
-	UVERBS_OBJECT_COMP_CNTR,
-	UVERBS_TYPE_ALLOC_IDR(uverbs_free_comp_cntr),
-	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_CREATE),
-	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_DESTROY),
-	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_MODIFY),
-	&UVERBS_METHOD(UVERBS_METHOD_COMP_CNTR_READ));
-
-const struct uapi_definition uverbs_def_obj_comp_cntr[] = {
-	UAPI_DEF_CHAIN_OBJ_TREE_NAMED(UVERBS_OBJECT_COMP_CNTR,
-				      UAPI_DEF_OBJ_NEEDS_FN(destroy_comp_cntr)),
-	{}
-};
diff --git a/drivers/infiniband/core/uverbs_std_types_device.c b/drivers/infiniband/core/uverbs_std_types_device.c
index 72c67f09533e..31993b97d88d 100644
--- a/drivers/infiniband/core/uverbs_std_types_device.c
+++ b/drivers/infiniband/core/uverbs_std_types_device.c
@@ -487,10 +487,10 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_GID_ENTRY)(
 	return ret;
 }
 
-static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_COMP_CNTR_CAPS)(
+static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_COMP_ACTION_CAPS)(
 	struct uverbs_attr_bundle *attrs)
 {
-	struct ib_comp_cntr_caps caps = {};
+	struct ib_comp_action_caps caps = {};
 	struct ib_ucontext *ucontext;
 	struct ib_device *ib_dev;
 	int ret;
@@ -500,26 +500,26 @@ static int UVERBS_HANDLER(UVERBS_METHOD_QUERY_COMP_CNTR_CAPS)(
 		return PTR_ERR(ucontext);
 	ib_dev = ucontext->device;
 
-	if (!ib_dev->ops.query_comp_cntr_caps)
+	if (!ib_dev->ops.query_comp_action_caps)
 		return -EOPNOTSUPP;
 
-	ret = ib_dev->ops.query_comp_cntr_caps(ib_dev, &caps, attrs);
+	ret = ib_dev->ops.query_comp_action_caps(ib_dev, &caps, attrs);
 	if (ret)
 		return ret;
 
-	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_MAX_COUNTERS,
-			     &caps.max_counters, sizeof(caps.max_counters));
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_CNTR_ACTIONS,
+			     &caps.max_cntr_actions, sizeof(caps.max_cntr_actions));
 	if (IS_UVERBS_COPY_ERR(ret))
 		return ret;
 
-	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_MAX_VALUE,
-			     &caps.max_value, sizeof(caps.max_value));
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_MAX_VALUE,
+			     &caps.cntr_max_value, sizeof(caps.cntr_max_value));
 	if (IS_UVERBS_COPY_ERR(ret))
 		return ret;
 
-	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_SUPPORTED_QP_ATTACH_OPS,
-			     &caps.supported_qp_attach_ops,
-			     sizeof(caps.supported_qp_attach_ops));
+	ret = uverbs_copy_to(attrs, UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_QP_ATTACH_OPS,
+			     &caps.cntr_supported_qp_attach_ops,
+			     sizeof(caps.cntr_supported_qp_attach_ops));
 	return IS_UVERBS_COPY_ERR(ret) ? ret : 0;
 }
 
@@ -596,14 +596,14 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UA_MANDATORY));
 
 DECLARE_UVERBS_NAMED_METHOD(
-	UVERBS_METHOD_QUERY_COMP_CNTR_CAPS,
-	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_MAX_COUNTERS,
+	UVERBS_METHOD_QUERY_COMP_ACTION_CAPS,
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_CNTR_ACTIONS,
 			    UVERBS_ATTR_TYPE(u32),
 			    UA_OPTIONAL),
-	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_MAX_VALUE,
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_MAX_VALUE,
 			    UVERBS_ATTR_TYPE(u64),
 			    UA_OPTIONAL),
-	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_SUPPORTED_QP_ATTACH_OPS,
+	UVERBS_ATTR_PTR_OUT(UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_QP_ATTACH_OPS,
 			    UVERBS_ATTR_TYPE(u32),
 			    UA_OPTIONAL));
 
@@ -616,7 +616,7 @@ DECLARE_UVERBS_GLOBAL_METHODS(UVERBS_OBJECT_DEVICE,
 			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_CONTEXT),
 			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_GID_TABLE),
 			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_GID_ENTRY),
-			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_COMP_CNTR_CAPS));
+			      &UVERBS_METHOD(UVERBS_METHOD_QUERY_COMP_ACTION_CAPS));
 
 const struct uapi_definition uverbs_def_obj_device[] = {
 	UAPI_DEF_CHAIN_OBJ_TREE_NAMED(UVERBS_OBJECT_DEVICE),
diff --git a/drivers/infiniband/core/uverbs_std_types_qp.c b/drivers/infiniband/core/uverbs_std_types_qp.c
index 30fc20fb251f..4a7b052bc254 100644
--- a/drivers/infiniband/core/uverbs_std_types_qp.c
+++ b/drivers/infiniband/core/uverbs_std_types_qp.c
@@ -372,68 +372,68 @@ DECLARE_UVERBS_NAMED_METHOD(
 			    UVERBS_ATTR_TYPE(struct ib_uverbs_destroy_qp_resp),
 			    UA_MANDATORY));
 
-static int UVERBS_HANDLER(UVERBS_METHOD_QP_ATTACH_COMP_CNTR)(
+static int UVERBS_HANDLER(UVERBS_METHOD_QP_ATTACH_COMP_ACTION)(
 	struct uverbs_attr_bundle *attrs)
 {
 	struct ib_uobject *qp_uobj = uverbs_attr_get_uobject(
-		attrs, UVERBS_ATTR_QP_ATTACH_COMP_CNTR_HANDLE);
-	struct ib_comp_cntr *cc = uverbs_attr_get_obj(
-		attrs, UVERBS_ATTR_QP_ATTACH_COMP_CNTR_CNTR_HANDLE);
-	struct ib_qp_attach_comp_cntr_attr attr = {};
+		attrs, UVERBS_ATTR_QP_ATTACH_COMP_ACTION_HANDLE);
+	struct ib_comp_action *ca = uverbs_attr_get_obj(
+		attrs, UVERBS_ATTR_QP_ATTACH_COMP_ACTION_ACTION_HANDLE);
+	struct ib_qp_attach_comp_action_attr attr = {};
 	struct ib_qp *qp = qp_uobj->object;
 	int ret;
 
-	if (!cc->device->ops.qp_attach_comp_cntr)
+	if (!ca->device->ops.qp_attach_comp_action)
 		return -EOPNOTSUPP;
 
 	if (qp->real_qp != qp)
 		return -EINVAL;
 
 	ret = uverbs_get_flags32(&attr.op_mask, attrs,
-				 UVERBS_ATTR_QP_ATTACH_COMP_CNTR_OP_MASK,
-				 IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_SEND |
-				 IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RECV |
-				 IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_READ |
-				 IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ |
-				 IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE |
-				 IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE);
+				 UVERBS_ATTR_QP_ATTACH_COMP_ACTION_OP_MASK,
+				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND |
+				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV |
+				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ |
+				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ |
+				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE |
+				 IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE);
 	if (ret)
 		return ret;
 
 	if (!attr.op_mask)
 		return -EINVAL;
 
-	if (attr.op_mask & qp->comp_cntr_op_mask)
+	if (attr.op_mask & qp->comp_action_op_mask)
 		return -EBUSY;
 
-	ret = xa_err(xa_store(&qp->comp_cntrs, attr.op_mask, cc, GFP_KERNEL));
+	ret = xa_err(xa_store(&qp->comp_actions, attr.op_mask, ca, GFP_KERNEL));
 	if (ret)
 		return ret;
 
-	ret = qp->device->ops.qp_attach_comp_cntr(qp, cc, &attr);
+	ret = qp->device->ops.qp_attach_comp_action(qp, ca, &attr);
 	if (ret) {
-		xa_erase(&qp->comp_cntrs, attr.op_mask);
+		xa_erase(&qp->comp_actions, attr.op_mask);
 		return ret;
 	}
 
-	atomic_inc(&cc->usecnt);
-	qp->comp_cntr_op_mask |= attr.op_mask;
+	atomic_inc(&ca->usecnt);
+	qp->comp_action_op_mask |= attr.op_mask;
 
 	return 0;
 }
 
 DECLARE_UVERBS_NAMED_METHOD(
-	UVERBS_METHOD_QP_ATTACH_COMP_CNTR,
-	UVERBS_ATTR_IDR(UVERBS_ATTR_QP_ATTACH_COMP_CNTR_HANDLE,
+	UVERBS_METHOD_QP_ATTACH_COMP_ACTION,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_QP_ATTACH_COMP_ACTION_HANDLE,
 			UVERBS_OBJECT_QP,
 			UVERBS_ACCESS_WRITE,
 			UA_MANDATORY),
-	UVERBS_ATTR_IDR(UVERBS_ATTR_QP_ATTACH_COMP_CNTR_CNTR_HANDLE,
-			UVERBS_OBJECT_COMP_CNTR,
+	UVERBS_ATTR_IDR(UVERBS_ATTR_QP_ATTACH_COMP_ACTION_ACTION_HANDLE,
+			UVERBS_OBJECT_COMP_ACTION,
 			UVERBS_ACCESS_READ,
 			UA_MANDATORY),
-	UVERBS_ATTR_FLAGS_IN(UVERBS_ATTR_QP_ATTACH_COMP_CNTR_OP_MASK,
-			     enum ib_uverbs_qp_attach_comp_cntr_op,
+	UVERBS_ATTR_FLAGS_IN(UVERBS_ATTR_QP_ATTACH_COMP_ACTION_OP_MASK,
+			     enum ib_uverbs_qp_attach_comp_action_op,
 			     UA_MANDATORY));
 
 DECLARE_UVERBS_NAMED_OBJECT(
@@ -441,7 +441,7 @@ DECLARE_UVERBS_NAMED_OBJECT(
 	UVERBS_TYPE_ALLOC_IDR_SZ(sizeof(struct ib_uqp_object), uverbs_free_qp),
 	&UVERBS_METHOD(UVERBS_METHOD_QP_CREATE),
 	&UVERBS_METHOD(UVERBS_METHOD_QP_DESTROY),
-	&UVERBS_METHOD(UVERBS_METHOD_QP_ATTACH_COMP_CNTR));
+	&UVERBS_METHOD(UVERBS_METHOD_QP_ATTACH_COMP_ACTION));
 
 const struct uapi_definition uverbs_def_obj_qp[] = {
 	UAPI_DEF_CHAIN_OBJ_TREE_NAMED(UVERBS_OBJECT_QP,
diff --git a/drivers/infiniband/core/uverbs_uapi.c b/drivers/infiniband/core/uverbs_uapi.c
index b67db3790f03..f11b106fdd0a 100644
--- a/drivers/infiniband/core/uverbs_uapi.c
+++ b/drivers/infiniband/core/uverbs_uapi.c
@@ -628,7 +628,7 @@ void uverbs_destroy_api(struct uverbs_api *uapi)
 static const struct uapi_definition uverbs_core_api[] = {
 	UAPI_DEF_CHAIN(uverbs_def_obj_async_fd),
 	UAPI_DEF_CHAIN(uverbs_def_obj_counters),
-	UAPI_DEF_CHAIN(uverbs_def_obj_comp_cntr),
+	UAPI_DEF_CHAIN(uverbs_def_obj_comp_action),
 	UAPI_DEF_CHAIN(uverbs_def_obj_cq),
 	UAPI_DEF_CHAIN(uverbs_def_obj_device),
 	UAPI_DEF_CHAIN(uverbs_def_obj_dm),
diff --git a/drivers/infiniband/core/verbs.c b/drivers/infiniband/core/verbs.c
index c4eb1de44155..82c84a828f15 100644
--- a/drivers/infiniband/core/verbs.c
+++ b/drivers/infiniband/core/verbs.c
@@ -1301,7 +1301,7 @@ static struct ib_qp *create_qp(struct ib_device *dev, struct ib_pd *pd,
 	qp->qp_context = attr->qp_context;
 
 	spin_lock_init(&qp->mr_lock);
-	xa_init(&qp->comp_cntrs);
+	xa_init(&qp->comp_actions);
 	INIT_LIST_HEAD(&qp->rdma_mrs);
 	INIT_LIST_HEAD(&qp->sig_mrs);
 	init_completion(&qp->srq_completion);
@@ -1335,7 +1335,7 @@ static struct ib_qp *create_qp(struct ib_device *dev, struct ib_pd *pd,
 	qp->device->ops.destroy_qp(qp, uverbs_get_cleared_udata(uattrs));
 err_create:
 	rdma_restrack_put(&qp->res);
-	xa_destroy(&qp->comp_cntrs);
+	xa_destroy(&qp->comp_actions);
 	kfree(qp);
 	return ERR_PTR(ret);
 
@@ -2157,7 +2157,7 @@ int ib_destroy_qp_user(struct ib_qp *qp, struct ib_udata *udata)
 	const struct ib_gid_attr *alt_path_sgid_attr = qp->alt_path_sgid_attr;
 	const struct ib_gid_attr *av_sgid_attr = qp->av_sgid_attr;
 	struct ib_qp_security *sec;
-	struct ib_comp_cntr *cc;
+	struct ib_comp_action *ca;
 	unsigned long index;
 	int ret;
 
@@ -2192,9 +2192,9 @@ int ib_destroy_qp_user(struct ib_qp *qp, struct ib_udata *udata)
 	if (av_sgid_attr)
 		rdma_put_gid_attr(av_sgid_attr);
 
-	xa_for_each(&qp->comp_cntrs, index, cc)
-		atomic_dec(&cc->usecnt);
-	xa_destroy(&qp->comp_cntrs);
+	xa_for_each(&qp->comp_actions, index, ca)
+		atomic_dec(&ca->usecnt);
+	xa_destroy(&qp->comp_actions);
 
 	ib_qp_usecnt_dec(qp);
 	if (sec)
diff --git a/drivers/infiniband/hw/efa/efa.h b/drivers/infiniband/hw/efa/efa.h
index 6f6686eefb1a..808c40dce3d1 100644
--- a/drivers/infiniband/hw/efa/efa.h
+++ b/drivers/infiniband/hw/efa/efa.h
@@ -110,8 +110,8 @@ struct efa_cq {
 	struct ib_umem *umem;
 };
 
-struct efa_comp_cntr {
-	struct ib_comp_cntr ibcc;
+struct efa_comp_action {
+	struct ib_comp_action ibca;
 	struct ib_umem *comp_umem;
 	struct ib_umem *err_umem;
 	u32 comp_handle;
@@ -172,16 +172,16 @@ int efa_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *init_attr,
 int efa_destroy_cq(struct ib_cq *ibcq, struct ib_udata *udata);
 int efa_create_user_cq(struct ib_cq *ibcq, const struct ib_cq_init_attr *attr,
 		       struct uverbs_attr_bundle *attrs);
-int efa_query_comp_cntr_caps(struct ib_device *ibdev,
-			     struct ib_comp_cntr_caps *caps,
-			     struct uverbs_attr_bundle *attrs);
-int efa_create_comp_cntr(struct ib_comp_cntr *ibcc,
+int efa_query_comp_action_caps(struct ib_device *ibdev,
+			       struct ib_comp_action_caps *caps,
+			       struct uverbs_attr_bundle *attrs);
+int efa_create_comp_cntr(struct ib_comp_action *ibca,
 			 struct uverbs_attr_bundle *attrs);
-int efa_destroy_comp_cntr(struct ib_comp_cntr *ibcc);
-int efa_modify_comp_cntr(struct ib_comp_cntr *ibcc, enum ib_comp_cntr_entry entry,
+int efa_modify_comp_cntr(struct ib_comp_action *ibca, enum ib_comp_cntr_entry entry,
 			 enum ib_comp_cntr_modify_op op, u64 value);
-int efa_qp_attach_comp_cntr(struct ib_qp *ibqp, struct ib_comp_cntr *ibcc,
-			    struct ib_qp_attach_comp_cntr_attr *attr);
+int efa_destroy_comp_action(struct ib_comp_action *ibca);
+int efa_qp_attach_comp_action(struct ib_qp *ibqp, struct ib_comp_action *ibca,
+			      struct ib_qp_attach_comp_action_attr *attr);
 struct ib_mr *efa_reg_mr(struct ib_pd *ibpd, u64 start, u64 length,
 			 u64 virt_addr, int access_flags,
 			 struct ib_dmah *dmah,
diff --git a/drivers/infiniband/hw/efa/efa_main.c b/drivers/infiniband/hw/efa/efa_main.c
index 753ed8430b69..39078820f91c 100644
--- a/drivers/infiniband/hw/efa/efa_main.c
+++ b/drivers/infiniband/hw/efa/efa_main.c
@@ -383,7 +383,7 @@ static const struct ib_device_ops efa_dev_ops = {
 	.dealloc_ucontext = efa_dealloc_ucontext,
 	.dereg_mr = efa_dereg_mr,
 	.destroy_ah = efa_destroy_ah,
-	.destroy_comp_cntr = efa_destroy_comp_cntr,
+	.destroy_comp_action = efa_destroy_comp_action,
 	.destroy_cq = efa_destroy_cq,
 	.destroy_qp = efa_destroy_qp,
 	.get_hw_stats = efa_get_hw_stats,
@@ -393,8 +393,8 @@ static const struct ib_device_ops efa_dev_ops = {
 	.mmap = efa_mmap,
 	.mmap_free = efa_mmap_free,
 	.modify_qp = efa_modify_qp,
-	.qp_attach_comp_cntr = efa_qp_attach_comp_cntr,
-	.query_comp_cntr_caps = efa_query_comp_cntr_caps,
+	.qp_attach_comp_action = efa_qp_attach_comp_action,
+	.query_comp_action_caps = efa_query_comp_action_caps,
 	.query_device = efa_query_device,
 	.query_gid = efa_query_gid,
 	.query_pkey = efa_query_pkey,
@@ -406,7 +406,7 @@ static const struct ib_device_ops efa_dev_ops = {
 
 	INIT_RDMA_OBJ_SIZE(ib_ah, efa_ah, ibah),
 	INIT_RDMA_OBJ_SIZE(ib_cq, efa_cq, ibcq),
-	INIT_RDMA_OBJ_SIZE(ib_comp_cntr, efa_comp_cntr, ibcc),
+	INIT_RDMA_OBJ_SIZE(ib_comp_action, efa_comp_action, ibca),
 	INIT_RDMA_OBJ_SIZE(ib_pd, efa_pd, ibpd),
 	INIT_RDMA_OBJ_SIZE(ib_qp, efa_qp, ibqp),
 	INIT_RDMA_OBJ_SIZE(ib_ucontext, efa_ucontext, ibucontext),
diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index d56eb132545b..cb05550ddbae 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -167,9 +167,9 @@ static inline struct efa_ah *to_eah(struct ib_ah *ibah)
 	return container_of(ibah, struct efa_ah, ibah);
 }
 
-static inline struct efa_comp_cntr *to_ecc(struct ib_comp_cntr *ibcc)
+static inline struct efa_comp_action *to_eca(struct ib_comp_action *ibca)
 {
-	return container_of(ibcc, struct efa_comp_cntr, ibcc);
+	return container_of(ibca, struct efa_comp_action, ibca);
 }
 
 static inline struct efa_user_mmap_entry *
@@ -2286,33 +2286,33 @@ enum rdma_link_layer efa_port_link_layer(struct ib_device *ibdev,
 	return IB_LINK_LAYER_UNSPECIFIED;
 }
 
-int efa_query_comp_cntr_caps(struct ib_device *ibdev,
-			     struct ib_comp_cntr_caps *caps,
-			     struct uverbs_attr_bundle *attrs)
+int efa_query_comp_action_caps(struct ib_device *ibdev,
+			       struct ib_comp_action_caps *caps,
+			       struct uverbs_attr_bundle *attrs)
 {
 	struct efa_dev *dev = to_edev(ibdev);
 	u32 dev_ops = dev->dev_attr.supported_event_counter_qp_events;
 
-	caps->max_counters = dev->dev_attr.max_event_counters / 2;
-	caps->max_value = dev->dev_attr.event_counter_max_val;
+	caps->max_cntr_actions = dev->dev_attr.max_event_counters / 2;
+	caps->cntr_max_value = dev->dev_attr.event_counter_max_val;
 
-	caps->supported_qp_attach_ops = 0;
+	caps->cntr_supported_qp_attach_ops = 0;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP_ERR))
-		caps->supported_qp_attach_ops |= IB_QP_ATTACH_COMP_CNTR_OP_SEND;
+		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_SEND;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP_ERR))
-		caps->supported_qp_attach_ops |= IB_QP_ATTACH_COMP_CNTR_OP_RECV;
+		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_RECV;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP_ERR))
-		caps->supported_qp_attach_ops |= IB_QP_ATTACH_COMP_CNTR_OP_RDMA_READ;
+		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP_ERR))
-		caps->supported_qp_attach_ops |= IB_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE;
+		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_READ_COMP))
-		caps->supported_qp_attach_ops |= IB_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ;
+		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_WRITE_COMP))
-		caps->supported_qp_attach_ops |= IB_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE;
+		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE;
 
 	return 0;
 }
@@ -2343,10 +2343,10 @@ static int efa_destroy_event_counter(struct efa_dev *dev, u32 handle)
 	return efa_com_destroy_event_counter(&dev->edev, &params);
 }
 
-int efa_create_comp_cntr(struct ib_comp_cntr *ibcc, struct uverbs_attr_bundle *attrs)
+int efa_create_comp_cntr(struct ib_comp_action *ibca, struct uverbs_attr_bundle *attrs)
 {
-	struct efa_dev *dev = to_edev(ibcc->device);
-	struct efa_comp_cntr *cc = to_ecc(ibcc);
+	struct efa_dev *dev = to_edev(ibca->device);
+	struct efa_comp_action *ca = to_eca(ibca);
 	struct efa_ucontext *ucontext;
 	struct ib_umem *comp_umem;
 	struct ib_umem *err_umem;
@@ -2357,12 +2357,12 @@ int efa_create_comp_cntr(struct ib_comp_cntr *ibcc, struct uverbs_attr_bundle *a
 	ucontext = rdma_udata_to_drv_context(&attrs->driver_udata, struct efa_ucontext,
 					     ibucontext);
 
-	comp_umem = ib_umem_get_attr(ibcc->device, attrs, EFA_IB_ATTR_CREATE_COMP_CNTR_COMP_BUFFER,
+	comp_umem = ib_umem_get_attr(ibca->device, attrs, EFA_IB_ATTR_COMP_CNTR_CREATE_COMP_BUFFER,
 				     sizeof(u64), IB_ACCESS_LOCAL_WRITE);
 	if (IS_ERR(comp_umem))
 		return PTR_ERR(comp_umem);
 
-	err_umem = ib_umem_get_attr(ibcc->device, attrs, EFA_IB_ATTR_CREATE_COMP_CNTR_ERR_BUFFER,
+	err_umem = ib_umem_get_attr(ibca->device, attrs, EFA_IB_ATTR_COMP_CNTR_CREATE_ERR_BUFFER,
 				    sizeof(u64), IB_ACCESS_LOCAL_WRITE);
 	if (IS_ERR(err_umem)) {
 		err = PTR_ERR(err_umem);
@@ -2378,25 +2378,25 @@ int efa_create_comp_cntr(struct ib_comp_cntr *ibcc, struct uverbs_attr_bundle *a
 		goto err_err_umem;
 	}
 
-	err = efa_create_event_counter(dev, ucontext->uarn, comp_addr, &cc->comp_handle);
+	err = efa_create_event_counter(dev, ucontext->uarn, comp_addr, &ca->comp_handle);
 	if (err) {
 		ibdev_dbg(&dev->ibdev, "Failed to create comp event counter [%d]\n", err);
 		goto err_err_umem;
 	}
 
-	err = efa_create_event_counter(dev, ucontext->uarn, err_addr, &cc->err_handle);
+	err = efa_create_event_counter(dev, ucontext->uarn, err_addr, &ca->err_handle);
 	if (err) {
 		ibdev_dbg(&dev->ibdev, "Failed to create err event counter [%d]\n", err);
 		goto err_destroy_comp_event_cntr;
 	}
 
-	cc->comp_umem = comp_umem;
-	cc->err_umem = err_umem;
+	ca->comp_umem = comp_umem;
+	ca->err_umem = err_umem;
 
 	return 0;
 
 err_destroy_comp_event_cntr:
-	efa_destroy_event_counter(dev, cc->comp_handle);
+	efa_destroy_event_counter(dev, ca->comp_handle);
 err_err_umem:
 	ib_umem_release(err_umem);
 err_comp_umem:
@@ -2404,95 +2404,95 @@ int efa_create_comp_cntr(struct ib_comp_cntr *ibcc, struct uverbs_attr_bundle *a
 	return err;
 }
 
-int efa_destroy_comp_cntr(struct ib_comp_cntr *ibcc)
+int efa_destroy_comp_action(struct ib_comp_action *ibca)
 {
-	struct efa_dev *dev = to_edev(ibcc->device);
-	struct efa_comp_cntr *cc = to_ecc(ibcc);
+	struct efa_dev *dev = to_edev(ibca->device);
+	struct efa_comp_action *ca = to_eca(ibca);
 
-	efa_destroy_event_counter(dev, cc->comp_handle);
-	efa_destroy_event_counter(dev, cc->err_handle);
+	efa_destroy_event_counter(dev, ca->comp_handle);
+	efa_destroy_event_counter(dev, ca->err_handle);
 
-	ib_umem_release(cc->comp_umem);
-	ib_umem_release(cc->err_umem);
+	ib_umem_release(ca->comp_umem);
+	ib_umem_release(ca->err_umem);
 	return 0;
 }
 
-int efa_modify_comp_cntr(struct ib_comp_cntr *ibcc, enum ib_comp_cntr_entry entry,
+int efa_modify_comp_cntr(struct ib_comp_action *ibca, enum ib_comp_cntr_entry entry,
 			 enum ib_comp_cntr_modify_op op, u64 value)
 {
 	struct efa_com_modify_event_counter_params params = {};
-	struct efa_comp_cntr *cc = to_ecc(ibcc);
+	struct efa_comp_action *ca = to_eca(ibca);
 
-	params.cntr_handle = entry == IB_COMP_CNTR_ENTRY_ERR ? cc->err_handle : cc->comp_handle;
+	params.cntr_handle = entry == IB_COMP_CNTR_ENTRY_ERR ? ca->err_handle : ca->comp_handle;
 	params.operation = op == IB_COMP_CNTR_MODIFY_OP_SET ?
 			   EFA_ADMIN_EVENT_COUNTER_MODIFY_SET : EFA_ADMIN_EVENT_COUNTER_MODIFY_ADD;
 	params.value = value;
 
-	return efa_com_modify_event_counter(&to_edev(ibcc->device)->edev, &params);
+	return efa_com_modify_event_counter(&to_edev(ibca->device)->edev, &params);
 }
 
-static u32 efa_comp_cntr_op_to_comp_events(u32 op_mask)
+static u32 efa_comp_action_op_to_comp_events(u32 op_mask)
 {
 	u32 events = 0;
 
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_SEND)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_SEND)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_RECV)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RECV)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_RDMA_READ)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_READ_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_WRITE_COMP, 1);
 
 	return events;
 }
 
-static u32 efa_comp_cntr_op_to_err_events(u32 op_mask)
+static u32 efa_comp_action_op_to_err_events(u32 op_mask)
 {
 	u32 events = 0;
 
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_SEND)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_SEND)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP_ERR, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_RECV)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RECV)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP_ERR, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_RDMA_READ)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP_ERR, 1);
-	if (op_mask & IB_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE)
+	if (op_mask & IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE)
 		EFA_SET(&events, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP_ERR, 1);
 
 	return events;
 }
 
-int efa_qp_attach_comp_cntr(struct ib_qp *ibqp, struct ib_comp_cntr *ibcc,
-			    struct ib_qp_attach_comp_cntr_attr *attr)
+int efa_qp_attach_comp_action(struct ib_qp *ibqp, struct ib_comp_action *ibca,
+			      struct ib_qp_attach_comp_action_attr *attr)
 {
 	struct efa_com_detach_event_counter_params detach_params = {};
 	struct efa_com_attach_event_counter_params params = {};
 	struct efa_dev *dev = to_edev(ibqp->device);
-	struct efa_comp_cntr *cc = to_ecc(ibcc);
+	struct efa_comp_action *ca = to_eca(ibca);
 	struct efa_qp *qp = to_eqp(ibqp);
 	int err;
 
-	params.cntr_handle = cc->comp_handle;
+	params.cntr_handle = ca->comp_handle;
 	params.qp_handle = qp->qp_handle;
-	params.events = efa_comp_cntr_op_to_comp_events(attr->op_mask);
+	params.events = efa_comp_action_op_to_comp_events(attr->op_mask);
 
 	err = efa_com_attach_event_counter(&dev->edev, &params);
 	if (err)
 		return err;
 
-	params.cntr_handle = cc->err_handle;
-	params.events = efa_comp_cntr_op_to_err_events(attr->op_mask);
+	params.cntr_handle = ca->err_handle;
+	params.events = efa_comp_action_op_to_err_events(attr->op_mask);
 
 	err = efa_com_attach_event_counter(&dev->edev, &params);
 	if (err) {
-		detach_params.cntr_handle = cc->comp_handle;
+		detach_params.cntr_handle = ca->comp_handle;
 		detach_params.qp_handle = qp->qp_handle;
-		detach_params.events = efa_comp_cntr_op_to_comp_events(attr->op_mask);
+		detach_params.events = efa_comp_action_op_to_comp_events(attr->op_mask);
 		efa_com_detach_event_counter(&dev->edev, &detach_params);
 		return err;
 	}
@@ -2524,21 +2524,21 @@ ADD_UVERBS_METHODS(efa_mr,
 
 ADD_UVERBS_ATTRIBUTES_SIMPLE(
 	efa_comp_cntr_create,
-	UVERBS_OBJECT_COMP_CNTR,
+	UVERBS_OBJECT_COMP_ACTION,
 	UVERBS_METHOD_COMP_CNTR_CREATE,
 	UVERBS_ATTR_PTR_IN(
-		EFA_IB_ATTR_CREATE_COMP_CNTR_COMP_BUFFER,
+		EFA_IB_ATTR_COMP_CNTR_CREATE_COMP_BUFFER,
 		UVERBS_ATTR_STRUCT(struct ib_uverbs_buffer_desc, length),
 		UA_MANDATORY),
 	UVERBS_ATTR_PTR_IN(
-		EFA_IB_ATTR_CREATE_COMP_CNTR_ERR_BUFFER,
+		EFA_IB_ATTR_COMP_CNTR_CREATE_ERR_BUFFER,
 		UVERBS_ATTR_STRUCT(struct ib_uverbs_buffer_desc, length),
 		UA_MANDATORY));
 
 const struct uapi_definition efa_uapi_defs[] = {
 	UAPI_DEF_CHAIN_OBJ_TREE(UVERBS_OBJECT_MR,
 				&efa_mr),
-	UAPI_DEF_CHAIN_OBJ_TREE(UVERBS_OBJECT_COMP_CNTR,
+	UAPI_DEF_CHAIN_OBJ_TREE(UVERBS_OBJECT_COMP_ACTION,
 				&efa_comp_cntr_create),
 	{},
 };
diff --git a/include/rdma/ib_verbs.h b/include/rdma/ib_verbs.h
index 1a27d7e515b1..d56bfb3b51fd 100644
--- a/include/rdma/ib_verbs.h
+++ b/include/rdma/ib_verbs.h
@@ -1747,24 +1747,31 @@ struct ib_cq {
 	struct rdma_restrack_entry res;
 };
 
-enum ib_qp_attach_comp_cntr_op {
-	IB_QP_ATTACH_COMP_CNTR_OP_SEND = IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_SEND,
-	IB_QP_ATTACH_COMP_CNTR_OP_RECV = IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RECV,
-	IB_QP_ATTACH_COMP_CNTR_OP_RDMA_READ = IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_READ,
-	IB_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ = IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ,
-	IB_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE = IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE,
-	IB_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE = IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE,
+enum ib_qp_attach_comp_action_op {
+	IB_QP_ATTACH_COMP_ACTION_OP_SEND = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND,
+	IB_QP_ATTACH_COMP_ACTION_OP_RECV = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV,
+	IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ,
+	IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ =
+		IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ,
+	IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE = IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE,
+	IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE =
+		IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE,
 };
 
-struct ib_comp_cntr_caps {
-	u64 max_value;
-	u32 max_counters;
-	u32 supported_qp_attach_ops; /* Bitmask of enum ib_qp_attach_comp_cntr_op */
+enum ib_comp_action_type {
+	IB_COMP_ACTION_TYPE_CNTR,
 };
 
-struct ib_comp_cntr {
+struct ib_comp_action_caps {
+	u64 cntr_max_value;
+	u32 max_cntr_actions;
+	u32 cntr_supported_qp_attach_ops; /* Bitmask of enum ib_qp_attach_comp_action_op */
+};
+
+struct ib_comp_action {
 	struct ib_device *device;
 	struct ib_uobject *uobject;
+	enum ib_comp_action_type type;
 	atomic_t usecnt;
 	struct rdma_restrack_entry res;
 };
@@ -1779,8 +1786,8 @@ enum ib_comp_cntr_modify_op {
 	IB_COMP_CNTR_MODIFY_OP_INC = IB_UVERBS_COMP_CNTR_MODIFY_OP_INC,
 };
 
-struct ib_qp_attach_comp_cntr_attr {
-	u32 op_mask; /* Bitmask of enum ib_qp_attach_comp_cntr_op */
+struct ib_qp_attach_comp_action_attr {
+	u32 op_mask; /* Bitmask of enum ib_qp_attach_comp_action_op */
 };
 
 struct ib_srq {
@@ -1953,8 +1960,8 @@ struct ib_qp {
 	struct completion	srq_completion;
 	struct ib_xrcd	       *xrcd; /* XRC TGT QPs only */
 	struct list_head	xrcd_list;
-	struct xarray		comp_cntrs; /* op_mask -> comp_cntr */
-	u32			comp_cntr_op_mask;
+	struct xarray		comp_actions; /* op_mask -> comp_action */
+	u32			comp_action_op_mask;
 
 	/* count times opened, mcast attaches, flow attaches */
 	atomic_t		usecnt;
@@ -2668,8 +2675,8 @@ struct ib_device_ops {
 			 struct ib_udata *udata);
 	int (*modify_qp)(struct ib_qp *qp, struct ib_qp_attr *qp_attr,
 			 int qp_attr_mask, struct ib_udata *udata);
-	int (*qp_attach_comp_cntr)(struct ib_qp *qp, struct ib_comp_cntr *cc,
-				   struct ib_qp_attach_comp_cntr_attr *attr);
+	int (*qp_attach_comp_action)(struct ib_qp *qp, struct ib_comp_action *ca,
+				     struct ib_qp_attach_comp_action_attr *attr);
 	int (*query_qp)(struct ib_qp *qp, struct ib_qp_attr *qp_attr,
 			int qp_attr_mask, struct ib_qp_init_attr *qp_init_attr);
 	int (*destroy_qp)(struct ib_qp *qp, struct ib_udata *udata);
@@ -2691,15 +2698,15 @@ struct ib_device_ops {
 	 * post_destroy_cq - Free all kernel resources
 	 */
 	void (*post_destroy_cq)(struct ib_cq *cq);
-	int (*create_comp_cntr)(struct ib_comp_cntr *cc,
+	int (*create_comp_cntr)(struct ib_comp_action *ca,
 				struct uverbs_attr_bundle *attrs);
-	int (*destroy_comp_cntr)(struct ib_comp_cntr *cc);
-	int (*modify_comp_cntr)(struct ib_comp_cntr *cc, enum ib_comp_cntr_entry entry,
+	int (*destroy_comp_action)(struct ib_comp_action *ca);
+	int (*modify_comp_cntr)(struct ib_comp_action *ca, enum ib_comp_cntr_entry entry,
 				enum ib_comp_cntr_modify_op op, u64 value);
-	int (*read_comp_cntr)(struct ib_comp_cntr *cc, enum ib_comp_cntr_entry entry, u64 *value);
-	int (*query_comp_cntr_caps)(struct ib_device *dev,
-				    struct ib_comp_cntr_caps *caps,
-				    struct uverbs_attr_bundle *attrs);
+	int (*read_comp_cntr)(struct ib_comp_action *ca, enum ib_comp_cntr_entry entry, u64 *value);
+	int (*query_comp_action_caps)(struct ib_device *dev,
+				      struct ib_comp_action_caps *caps,
+				      struct uverbs_attr_bundle *attrs);
 	struct ib_mr *(*get_dma_mr)(struct ib_pd *pd, int mr_access_flags);
 	struct ib_mr *(*reg_user_mr)(struct ib_pd *pd, u64 start, u64 length,
 				     u64 virt_addr, int mr_access_flags,
@@ -2933,7 +2940,7 @@ struct ib_device_ops {
 	DECLARE_RDMA_OBJ_SIZE(ib_ah);
 	DECLARE_RDMA_OBJ_SIZE(ib_counters);
 	DECLARE_RDMA_OBJ_SIZE(ib_cq);
-	DECLARE_RDMA_OBJ_SIZE(ib_comp_cntr);
+	DECLARE_RDMA_OBJ_SIZE(ib_comp_action);
 	DECLARE_RDMA_OBJ_SIZE(ib_dmah);
 	DECLARE_RDMA_OBJ_SIZE(ib_mw);
 	DECLARE_RDMA_OBJ_SIZE(ib_pd);
diff --git a/include/uapi/rdma/efa-abi.h b/include/uapi/rdma/efa-abi.h
index 2094b4bcc5cf..ff927e1945f2 100644
--- a/include/uapi/rdma/efa-abi.h
+++ b/include/uapi/rdma/efa-abi.h
@@ -168,8 +168,8 @@ enum efa_mr_methods {
 };
 
 enum efa_comp_cntr_create_attrs {
-	EFA_IB_ATTR_CREATE_COMP_CNTR_COMP_BUFFER = (1U << UVERBS_ID_NS_SHIFT),
-	EFA_IB_ATTR_CREATE_COMP_CNTR_ERR_BUFFER,
+	EFA_IB_ATTR_COMP_CNTR_CREATE_COMP_BUFFER = (1U << UVERBS_ID_NS_SHIFT),
+	EFA_IB_ATTR_COMP_CNTR_CREATE_ERR_BUFFER,
 };
 
 #endif /* EFA_ABI_USER_H */
diff --git a/include/uapi/rdma/ib_user_ioctl_cmds.h b/include/uapi/rdma/ib_user_ioctl_cmds.h
index 3e482a4338f9..b8bd331e8ef9 100644
--- a/include/uapi/rdma/ib_user_ioctl_cmds.h
+++ b/include/uapi/rdma/ib_user_ioctl_cmds.h
@@ -57,7 +57,7 @@ enum uverbs_default_objects {
 	UVERBS_OBJECT_ASYNC_EVENT,
 	UVERBS_OBJECT_DMAH,
 	UVERBS_OBJECT_DMABUF,
-	UVERBS_OBJECT_COMP_CNTR,
+	UVERBS_OBJECT_COMP_ACTION,
 };
 
 enum {
@@ -76,7 +76,7 @@ enum uverbs_methods_device {
 	UVERBS_METHOD_QUERY_GID_TABLE,
 	UVERBS_METHOD_QUERY_GID_ENTRY,
 	UVERBS_METHOD_QUERY_PORT_SPEED,
-	UVERBS_METHOD_QUERY_COMP_CNTR_CAPS,
+	UVERBS_METHOD_QUERY_COMP_ACTION_CAPS,
 };
 
 enum uverbs_attrs_invoke_write_cmd_attr_ids {
@@ -95,10 +95,10 @@ enum uverbs_attrs_query_port_speed_cmd_attr_ids {
 	UVERBS_ATTR_QUERY_PORT_SPEED_RESP,
 };
 
-enum uverbs_attrs_query_comp_cntr_caps_attr_ids {
-	UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_MAX_COUNTERS,
-	UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_MAX_VALUE,
-	UVERBS_ATTR_QUERY_COMP_CNTR_CAPS_SUPPORTED_QP_ATTACH_OPS,
+enum uverbs_attrs_query_comp_action_caps_attr_ids {
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_MAX_CNTR_ACTIONS,
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_MAX_VALUE,
+	UVERBS_ATTR_QUERY_COMP_ACTION_CAPS_CNTR_SUPPORTED_QP_ATTACH_OPS,
 };
 
 enum uverbs_attrs_get_context_flags {
@@ -182,16 +182,16 @@ enum uverbs_attrs_destroy_qp_cmd_attr_ids {
 	UVERBS_ATTR_DESTROY_QP_RESP,
 };
 
-enum uverbs_attrs_qp_attach_comp_cntr_cmd_attr_ids {
-	UVERBS_ATTR_QP_ATTACH_COMP_CNTR_HANDLE,
-	UVERBS_ATTR_QP_ATTACH_COMP_CNTR_CNTR_HANDLE,
-	UVERBS_ATTR_QP_ATTACH_COMP_CNTR_OP_MASK,
+enum uverbs_attrs_qp_attach_comp_action_cmd_attr_ids {
+	UVERBS_ATTR_QP_ATTACH_COMP_ACTION_HANDLE,
+	UVERBS_ATTR_QP_ATTACH_COMP_ACTION_ACTION_HANDLE,
+	UVERBS_ATTR_QP_ATTACH_COMP_ACTION_OP_MASK,
 };
 
 enum uverbs_methods_qp {
 	UVERBS_METHOD_QP_CREATE,
 	UVERBS_METHOD_QP_DESTROY,
-	UVERBS_METHOD_QP_ATTACH_COMP_CNTR,
+	UVERBS_METHOD_QP_ATTACH_COMP_ACTION,
 };
 
 enum uverbs_attrs_create_srq_cmd_attr_ids {
@@ -459,32 +459,32 @@ enum uverbs_attrs_query_gid_entry_cmd_attr_ids {
 	UVERBS_ATTR_QUERY_GID_ENTRY_RESP_ENTRY,
 };
 
-enum uverbs_methods_comp_cntr {
+enum uverbs_methods_comp_action {
 	UVERBS_METHOD_COMP_CNTR_CREATE,
-	UVERBS_METHOD_COMP_CNTR_DESTROY,
+	UVERBS_METHOD_COMP_ACTION_DESTROY,
 	UVERBS_METHOD_COMP_CNTR_MODIFY,
 	UVERBS_METHOD_COMP_CNTR_READ,
 };
 
-enum uverbs_attrs_create_comp_cntr_cmd_attr_ids {
-	UVERBS_ATTR_CREATE_COMP_CNTR_HANDLE,
+enum uverbs_attrs_comp_cntr_create_cmd_attr_ids {
+	UVERBS_ATTR_COMP_CNTR_CREATE_HANDLE,
 };
 
-enum uverbs_attrs_destroy_comp_cntr_cmd_attr_ids {
-	UVERBS_ATTR_DESTROY_COMP_CNTR_HANDLE,
+enum uverbs_attrs_comp_action_destroy_cmd_attr_ids {
+	UVERBS_ATTR_COMP_ACTION_DESTROY_HANDLE,
 };
 
-enum uverbs_attrs_modify_comp_cntr_cmd_attr_ids {
-	UVERBS_ATTR_MODIFY_COMP_CNTR_HANDLE,
-	UVERBS_ATTR_MODIFY_COMP_CNTR_ENTRY,
-	UVERBS_ATTR_MODIFY_COMP_CNTR_OP,
-	UVERBS_ATTR_MODIFY_COMP_CNTR_VALUE,
+enum uverbs_attrs_comp_cntr_modify_cmd_attr_ids {
+	UVERBS_ATTR_COMP_CNTR_MODIFY_HANDLE,
+	UVERBS_ATTR_COMP_CNTR_MODIFY_ENTRY,
+	UVERBS_ATTR_COMP_CNTR_MODIFY_OP,
+	UVERBS_ATTR_COMP_CNTR_MODIFY_VALUE,
 };
 
-enum uverbs_attrs_read_comp_cntr_cmd_attr_ids {
-	UVERBS_ATTR_READ_COMP_CNTR_HANDLE,
-	UVERBS_ATTR_READ_COMP_CNTR_ENTRY,
-	UVERBS_ATTR_READ_COMP_CNTR_RESP_VALUE,
+enum uverbs_attrs_comp_cntr_read_cmd_attr_ids {
+	UVERBS_ATTR_COMP_CNTR_READ_HANDLE,
+	UVERBS_ATTR_COMP_CNTR_READ_ENTRY,
+	UVERBS_ATTR_COMP_CNTR_READ_RESP_VALUE,
 };
 
 #endif
diff --git a/include/uapi/rdma/ib_user_ioctl_verbs.h b/include/uapi/rdma/ib_user_ioctl_verbs.h
index 0abcbf1c3973..63734ca15518 100644
--- a/include/uapi/rdma/ib_user_ioctl_verbs.h
+++ b/include/uapi/rdma/ib_user_ioctl_verbs.h
@@ -312,13 +312,13 @@ enum ib_uverbs_comp_cntr_modify_op {
 	IB_UVERBS_COMP_CNTR_MODIFY_OP_INC,
 };
 
-enum ib_uverbs_qp_attach_comp_cntr_op {
-	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_SEND = 1 << 0,
-	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RECV = 1 << 1,
-	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_READ = 1 << 2,
-	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_READ = 1 << 3,
-	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_RDMA_WRITE = 1 << 4,
-	IB_UVERBS_QP_ATTACH_COMP_CNTR_OP_REMOTE_RDMA_WRITE = 1 << 5,
+enum ib_uverbs_qp_attach_comp_action_op {
+	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_SEND = 1 << 0,
+	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RECV = 1 << 1,
+	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_READ = 1 << 2,
+	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ = 1 << 3,
+	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE = 1 << 4,
+	IB_UVERBS_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE = 1 << 5,
 };
 
 #endif
-- 
2.47.3

