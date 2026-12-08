Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748060;
	b=W/0wjxDMDKZ+avUl7CRA5zSn1yLlyyJSC5UTE8R2MSY3vOrMy3evpIQspTesHQZArcWm
	 PTbIBWjho9mupPlgt77mKmdgyjapjecnnRsB+KIEhlFnjnBQW0Hk9uSR2XQVG/sopAm21
	 61GlgbERuPK5BObOUIDp4nczoS8BsqbgsLv0UC8rDR1dpcBDNvbd1skqVvwnMvLozF4Lt
	 xpdQyIquMESBaJxWT1yhWCGgAQpJyPe0hFA7p8dRUTiStqtUFIY1ogwNEjzj9+B/vn1Yl
	 GmmeSU+diFxYknv3lX81NCfjlKgY49a6qc3Mfvzvr6Xkx+850TEJgtOGIuUKFd3rnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=y3jtQLMXWfuNB65i2GbUJTlgSnwltvY9VDMcUMI58dc=;
	b=yA7fUy2aISSA0fGQkSIO2TUaV5m/KA60nOLacBcsdOeFKVUqCE6IdlPTWbJXLOhmCbyM
	 HcyrBHe6qvgLHaSVTJsBrSeTSHXgKXgfjmFLOuqknEI6XGTfWz/4r37jonxzy0NGuS0hN
	 RSF+ktwgPL+a0K885Tt1+QvHV4lYXHsyiHN0jS0Psf4EGn/pbbSB1TCruLJAXfzSwD7FP
	 +qU/npbn04hRcga/v51yaXLSR03aUctBVJSt9Jz5B/CId2aoO9V/vzibMr79xxxFp7ATb
	 xkoHCx33/h/TsLOXhjsOZNC6J9cpFo955SFtFlPfnfqG0EXXJFyxNnpSXviw5CeV1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Bj2z330p;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9342606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9342606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Bj2z330p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796748059; x=1828284059;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=y3jtQLMXWfuNB65i2GbUJTlgSnwltvY9VDMcUMI58dc=;
  b=Bj2z330pINgIAJQxzqUFEyT3f/FxTV4DoFYDTBJ2yRpu6kWkxBE7vpOy
   TiW/O6F3iWecV5yk+uA+awnjUWH1VVItBnIhpqQe8wZ0eRRUYUse+k7UM
   ufvrhqzeGptRP2/R5IlkxBCbHwdc3m98yB0BAKwC79FbJJmq5QC7bk0tf
   LXB+H87aPYbEZODoBru2UOAxjzraGqksqV9mx5TCRaWKKWO+tmNw08ALA
   yEckowFoMxBlyH+sRQZ/Nu5tzZfLQfOi8QCTusRMDEOaRhbuxNzDqhkYW
   Y7EzN+OSA89InaTVxqrHFxxLn3E56U6BjFtypwM5Tl6leLgD91u2Aj97L
   A==;
X-CSE-ConnectionGUID: 757BAUYSQ0+HcA6OlCkyRw==
X-CSE-MsgGUID: p39cqAXFTsmzJ8FT9GbUMw==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36311853"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:40:54 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3714]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id d7e86de1-aa93-4d99-bd81-4c28bbd7bd97; Tue, 8 Dec 2026 16:40:54 +0000 (UTC)
X-Farcaster-Flow-ID: d7e86de1-aa93-4d99-bd81-4c28bbd7bd97
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 16:40:53 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 16:40:51 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>, "Ilia
 Kolominsky" <ikolomin@amazon.com>, Yonatan Nachum <ynachum@amazon.com>
Subject: [PATCH for-next 7/7] RDMA/efa: Add memory Completion Actions support
Date: Tue, 8 Dec 2026 16:38:18 +0000
Message-ID: <20261208163818.18476-8-mrgolin@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Ilia Kolominsky <ikolomin@amazon.com>

Implement memory completion actions and work request triggering. A
memory completion action pins its target buffer, which must be
physically contiguous. Enabling work request triggering creates the
action on the device within the given protection domain, and the device
returns the trigger id that work requests carry and an action handle,
which the driver keeps for the destroy command. The core allocates every
completion action with a single driver object size, so keep the work
request trigger state common to all action types and the counter and
memory action state in a union, and destroy an action according to its
type.

Report work request trigger support, the maximum number of actions and
the work request types that can trigger them through the capabilities
query. QP creation accepts a WQE feature block configuration - an
enablement bitmap and the offset of the action descriptor within the
WQE - determined by the user space provider, which owns the WQE layout,
and passed through to the device.

Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
Signed-off-by: Ilia Kolominsky <ikolomin@amazon.com>
Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/hw/efa/efa.h         |  24 ++-
 drivers/infiniband/hw/efa/efa_com.c     |   8 +
 drivers/infiniband/hw/efa/efa_com_cmd.c |  73 ++++++++
 drivers/infiniband/hw/efa/efa_com_cmd.h |  31 ++++
 drivers/infiniband/hw/efa/efa_main.c    |   2 +
 drivers/infiniband/hw/efa/efa_verbs.c   | 232 ++++++++++++++++++++----
 include/uapi/rdma/efa-abi.h             |  11 +-
 7 files changed, 346 insertions(+), 35 deletions(-)

diff --git a/drivers/infiniband/hw/efa/efa.h b/drivers/infiniband/hw/efa/efa.h
index 808c40dce3d1..aba17d025071 100644
--- a/drivers/infiniband/hw/efa/efa.h
+++ b/drivers/infiniband/hw/efa/efa.h
@@ -110,14 +110,29 @@ struct efa_cq {
 	struct ib_umem *umem;
 };
 
-struct efa_comp_action {
-	struct ib_comp_action ibca;
+struct efa_comp_cntr {
 	struct ib_umem *comp_umem;
 	struct ib_umem *err_umem;
 	u32 comp_handle;
 	u32 err_handle;
 };
 
+struct efa_comp_mem_action {
+	struct ib_umem *umem;
+	u32 modify_size;
+};
+
+struct efa_comp_action {
+	struct ib_comp_action ibca;
+	/* Valid once work request triggering is enabled */
+	u32 action_handle;
+	bool wr_trigger_enabled;
+	union {
+		struct efa_comp_cntr cntr;
+		struct efa_comp_mem_action mem;
+	};
+};
+
 struct efa_qp {
 	struct ib_qp ibqp;
 	dma_addr_t rq_dma_addr;
@@ -179,6 +194,11 @@ int efa_create_comp_cntr(struct ib_comp_action *ibca,
 			 struct uverbs_attr_bundle *attrs);
 int efa_modify_comp_cntr(struct ib_comp_action *ibca, enum ib_comp_cntr_entry entry,
 			 enum ib_comp_cntr_modify_op op, u64 value);
+int efa_create_comp_mem_action(struct ib_comp_action *ibca,
+			       const struct ib_comp_mem_action_attr *attr,
+			       struct uverbs_attr_bundle *attrs);
+int efa_comp_action_wr_trigger_enable(struct ib_comp_action *ibca, struct ib_pd *ibpd,
+				      struct uverbs_attr_bundle *attrs);
 int efa_destroy_comp_action(struct ib_comp_action *ibca);
 int efa_qp_attach_comp_action(struct ib_qp *ibqp, struct ib_comp_action *ibca,
 			      struct ib_qp_attach_comp_action_attr *attr);
diff --git a/drivers/infiniband/hw/efa/efa_com.c b/drivers/infiniband/hw/efa/efa_com.c
index e8045b43fc1d..6491932e7642 100644
--- a/drivers/infiniband/hw/efa/efa_com.c
+++ b/drivers/infiniband/hw/efa/efa_com.c
@@ -77,6 +77,14 @@ static const char *efa_com_cmd_str(u8 cmd)
 	EFA_CMD_STR_CASE(DEALLOC_UAR);
 	EFA_CMD_STR_CASE(CREATE_EQ);
 	EFA_CMD_STR_CASE(DESTROY_EQ);
+	EFA_CMD_STR_CASE(SERVICE);
+	EFA_CMD_STR_CASE(CREATE_ACTION);
+	EFA_CMD_STR_CASE(DESTROY_ACTION);
+	EFA_CMD_STR_CASE(CREATE_EVENT_COUNTER);
+	EFA_CMD_STR_CASE(DESTROY_EVENT_COUNTER);
+	EFA_CMD_STR_CASE(ATTACH_EVENT_COUNTER);
+	EFA_CMD_STR_CASE(MODIFY_EVENT_COUNTER);
+	EFA_CMD_STR_CASE(DETACH_EVENT_COUNTER);
 	default: return "unknown command opcode";
 	}
 #undef EFA_CMD_STR_CASE
diff --git a/drivers/infiniband/hw/efa/efa_com_cmd.c b/drivers/infiniband/hw/efa/efa_com_cmd.c
index 07bfcb093df8..a613cdc6315c 100644
--- a/drivers/infiniband/hw/efa/efa_com_cmd.c
+++ b/drivers/infiniband/hw/efa/efa_com_cmd.c
@@ -39,6 +39,13 @@ int efa_com_create_qp(struct efa_com_dev *edev,
 	if (params->sq_64_bit_req_id)
 		EFA_SET(&create_qp_cmd.flags, EFA_ADMIN_CREATE_QP_CMD_SQ_64_BIT_REQ_ID, 1);
 
+	if (params->wqe_blocks_en.action_with_data) {
+		EFA_SET(&create_qp_cmd.wqe_blocks_enablement,
+			EFA_ADMIN_CREATE_QP_CMD_ACTION_WITH_DATA, 1);
+		create_qp_cmd.action_with_data_wqe_offset =
+			params->wqe_blocks_offsets.action_with_data;
+	}
+
 	err = efa_com_cmd_exec(aq, EFA_ADMIN_CREATE_QP, 0,
 			       &create_qp_cmd, sizeof(create_qp_cmd),
 			       (struct efa_admin_acq_entry *)&cmd_completion,
@@ -542,6 +549,8 @@ int efa_com_get_device_attr(struct efa_com_dev *edev,
 		result->event_counter_max_val = resp.u.queue_attr_2.event_counter_max_val;
 		result->supported_event_counter_qp_events =
 			resp.u.queue_attr_2.supported_event_counter_qp_events;
+		result->max_actions = resp.u.queue_attr_2.max_actions;
+		result->supported_action_events = resp.u.queue_attr_2.supported_action_events;
 	} else {
 		result->inline_buf_size_ex = result->inline_buf_size;
 	}
@@ -983,3 +992,67 @@ int efa_com_modify_event_counter(struct efa_com_dev *edev,
 
 	return 0;
 }
+
+int efa_com_create_action(struct efa_com_dev *edev,
+			  struct efa_com_create_action_params *params,
+			  struct efa_com_create_action_result *result)
+{
+	struct efa_admin_create_action_cmd cmd = {};
+	struct efa_com_admin_queue *aq = &edev->aq;
+	struct efa_admin_create_action_resp resp;
+	int err;
+
+	/*
+	 * The command carries the length of the target buffer in 32 bits and
+	 * the write size in a byte
+	 */
+	if (params->length > U32_MAX || params->write_size > U8_MAX) {
+		ibdev_dbg(edev->efa_dev,
+			  "Action length[%llu] or write size[%u] out of range\n",
+			  params->length, params->write_size);
+		return -EINVAL;
+	}
+
+	cmd.type = EFA_ADMIN_ACTION_TYPE_MEMSET;
+	cmd.pd = params->pdn;
+	cmd.action_data.memset.paddr = params->dma_addr;
+	cmd.action_data.memset.length = params->length;
+	cmd.action_data.memset.write_size = params->write_size;
+
+	err = efa_com_cmd_exec(aq, EFA_ADMIN_CREATE_ACTION, 0,
+			       &cmd, sizeof(cmd),
+			       (struct efa_admin_acq_entry *)&resp,
+			       sizeof(resp));
+	if (err) {
+		ibdev_err_ratelimited(edev->efa_dev,
+				      "Failed to create action [%d]\n", err);
+		return err;
+	}
+
+	result->action_handle = resp.action_handle;
+	result->action_id = resp.action_id;
+	return 0;
+}
+
+int efa_com_destroy_action(struct efa_com_dev *edev,
+			   struct efa_com_destroy_action_params *params)
+{
+	struct efa_admin_destroy_action_cmd cmd = {};
+	struct efa_com_admin_queue *aq = &edev->aq;
+	struct efa_admin_destroy_action_resp resp;
+	int err;
+
+	cmd.action_handle = params->action_handle;
+
+	err = efa_com_cmd_exec(aq, EFA_ADMIN_DESTROY_ACTION, 0,
+			       &cmd, sizeof(cmd),
+			       (struct efa_admin_acq_entry *)&resp,
+			       sizeof(resp));
+	if (err) {
+		ibdev_err_ratelimited(edev->efa_dev,
+				      "Failed to destroy action [%d]\n", err);
+		return err;
+	}
+
+	return 0;
+}
diff --git a/drivers/infiniband/hw/efa/efa_com_cmd.h b/drivers/infiniband/hw/efa/efa_com_cmd.h
index 524407f36d43..a75ffeb37315 100644
--- a/drivers/infiniband/hw/efa/efa_com_cmd.h
+++ b/drivers/infiniband/hw/efa/efa_com_cmd.h
@@ -30,6 +30,14 @@ struct efa_com_create_qp_params {
 	u8 sl;
 	u8 unsolicited_write_recv : 1;
 	u8 sq_64_bit_req_id : 1;
+	/* Enablement of WQE feature blocks */
+	struct {
+		u8 action_with_data:1;
+	} wqe_blocks_en;
+	/* Offsets in SQ WQE of the enabled WQE feature blocks */
+	struct {
+		u8 action_with_data;
+	} wqe_blocks_offsets;
 };
 
 struct efa_com_create_qp_result {
@@ -151,6 +159,8 @@ struct efa_com_get_device_attr_result {
 	u32 max_event_counters;
 	u64 event_counter_max_val;
 	u32 supported_event_counter_qp_events;
+	u32 max_actions;
+	u32 supported_action_events;
 };
 
 struct efa_com_get_hw_hints_result {
@@ -341,6 +351,22 @@ struct efa_com_modify_event_counter_params {
 	u64 value;
 };
 
+struct efa_com_create_action_params {
+	dma_addr_t dma_addr;
+	u64 length;
+	u32 write_size;
+	u16 pdn;
+};
+
+struct efa_com_create_action_result {
+	u32 action_handle;
+	u32 action_id;
+};
+
+struct efa_com_destroy_action_params {
+	u32 action_handle;
+};
+
 int efa_com_create_qp(struct efa_com_dev *edev,
 		      struct efa_com_create_qp_params *params,
 		      struct efa_com_create_qp_result *res);
@@ -402,5 +428,10 @@ int efa_com_detach_event_counter(struct efa_com_dev *edev,
 				 struct efa_com_detach_event_counter_params *params);
 int efa_com_modify_event_counter(struct efa_com_dev *edev,
 				 struct efa_com_modify_event_counter_params *params);
+int efa_com_create_action(struct efa_com_dev *edev,
+			  struct efa_com_create_action_params *params,
+			  struct efa_com_create_action_result *result);
+int efa_com_destroy_action(struct efa_com_dev *edev,
+			   struct efa_com_destroy_action_params *params);
 
 #endif /* _EFA_COM_CMD_H_ */
diff --git a/drivers/infiniband/hw/efa/efa_main.c b/drivers/infiniband/hw/efa/efa_main.c
index 39078820f91c..f42a7357baf1 100644
--- a/drivers/infiniband/hw/efa/efa_main.c
+++ b/drivers/infiniband/hw/efa/efa_main.c
@@ -375,8 +375,10 @@ static const struct ib_device_ops efa_dev_ops = {
 	.alloc_hw_device_stats = efa_alloc_hw_device_stats,
 	.alloc_pd = efa_alloc_pd,
 	.alloc_ucontext = efa_alloc_ucontext,
+	.comp_action_wr_trigger_enable = efa_comp_action_wr_trigger_enable,
 	.create_user_cq = efa_create_user_cq,
 	.create_comp_cntr = efa_create_comp_cntr,
+	.create_comp_mem_action = efa_create_comp_mem_action,
 	.create_qp = efa_create_qp,
 	.create_user_ah = efa_create_ah,
 	.dealloc_pd = efa_dealloc_pd,
diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index cb05550ddbae..96e492409a35 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -692,6 +692,30 @@ static int efa_qp_validate_attr(struct efa_dev *dev,
 	return 0;
 }
 
+static int efa_qp_validate_wqe_blocks(struct efa_dev *dev,
+				      struct efa_ibv_create_qp *cmd)
+{
+	u32 supported_wqe_blocks = 0;
+
+	if (EFA_DEV_CAP(dev, ACTIONS))
+		supported_wqe_blocks |= EFA_CREATE_QP_WQE_BLOCK_ACTION_WITH_DATA;
+
+	if (cmd->wqe_blocks_enablement & ~supported_wqe_blocks) {
+		ibdev_dbg(&dev->ibdev, "Unsupported WQE blocks[%#x], supported[%#x]\n",
+			  cmd->wqe_blocks_enablement, supported_wqe_blocks);
+		return -EOPNOTSUPP;
+	}
+
+	if ((cmd->wqe_blocks_enablement & EFA_CREATE_QP_WQE_BLOCK_ACTION_WITH_DATA) &&
+	    cmd->action_with_data_wqe_offset > U8_MAX) {
+		ibdev_dbg(&dev->ibdev, "Invalid action with data WQE offset[%u]\n",
+			  cmd->action_with_data_wqe_offset);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 int efa_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *init_attr,
 		  struct ib_udata *udata)
 {
@@ -712,7 +736,8 @@ int efa_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *init_attr,
 	if (err)
 		goto err_out;
 
-	if (!is_reserved_cleared(cmd.reserved_98)) {
+	if (!is_reserved_cleared(cmd.reserved_98) ||
+	    !is_reserved_cleared(cmd.reserved_d0)) {
 		ibdev_dbg(&dev->ibdev,
 			  "Incompatible ABI params, unknown fields in udata\n");
 		err = -EINVAL;
@@ -732,6 +757,10 @@ int efa_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *init_attr,
 		goto err_out;
 	}
 
+	err = efa_qp_validate_wqe_blocks(dev, &cmd);
+	if (err)
+		goto err_out;
+
 	err = efa_qp_validate_cap(dev, init_attr, cmd.sq_ring_size);
 	if (err)
 		goto err_out;
@@ -787,6 +816,12 @@ int efa_create_qp(struct ib_qp *ibqp, struct ib_qp_init_attr *init_attr,
 	if (cmd.flags & EFA_CREATE_QP_WITH_SQ_64_BIT_REQ_ID)
 		create_qp_params.sq_64_bit_req_id = true;
 
+	if (cmd.wqe_blocks_enablement & EFA_CREATE_QP_WQE_BLOCK_ACTION_WITH_DATA) {
+		create_qp_params.wqe_blocks_en.action_with_data = true;
+		create_qp_params.wqe_blocks_offsets.action_with_data =
+			cmd.action_with_data_wqe_offset;
+	}
+
 	err = efa_com_create_qp(&dev->edev, &create_qp_params,
 				&create_qp_resp);
 	if (err)
@@ -2286,33 +2321,73 @@ enum rdma_link_layer efa_port_link_layer(struct ib_device *ibdev,
 	return IB_LINK_LAYER_UNSPECIFIED;
 }
 
-int efa_query_comp_action_caps(struct ib_device *ibdev,
-			       struct ib_comp_action_caps *caps,
-			       struct uverbs_attr_bundle *attrs)
+static u32 efa_comp_cntr_qp_attach_ops(u32 dev_ops)
 {
-	struct efa_dev *dev = to_edev(ibdev);
-	u32 dev_ops = dev->dev_attr.supported_event_counter_qp_events;
-
-	caps->max_cntr_actions = dev->dev_attr.max_event_counters / 2;
-	caps->cntr_max_value = dev->dev_attr.event_counter_max_val;
+	u32 ops = 0;
 
-	caps->cntr_supported_qp_attach_ops = 0;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_SEND_COMP_ERR))
-		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_SEND;
+		ops |= IB_QP_ATTACH_COMP_ACTION_OP_SEND;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_RECV_COMP_ERR))
-		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_RECV;
+		ops |= IB_QP_ATTACH_COMP_ACTION_OP_RECV;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_READ_COMP_ERR))
-		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ;
+		ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_READ;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP) &&
 	    EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_WRITE_COMP_ERR))
-		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE;
+		ops |= IB_QP_ATTACH_COMP_ACTION_OP_RDMA_WRITE;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_READ_COMP))
-		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ;
+		ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_READ;
 	if (EFA_GET(&dev_ops, EFA_ADMIN_EVENT_COUNTER_ATTACH_QP_EVENTS_REMOTE_WRITE_COMP))
-		caps->cntr_supported_qp_attach_ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE;
+		ops |= IB_QP_ATTACH_COMP_ACTION_OP_REMOTE_RDMA_WRITE;
+
+	return ops;
+}
+
+static u32 efa_comp_action_wr_trigger_ops(u32 action_events)
+{
+	u32 ops = 0;
+
+	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_SEND_COMP))
+		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_SEND;
+	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_RECV_COMP))
+		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_RECV;
+	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_READ_COMP))
+		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_READ;
+	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_REMOTE_READ_COMP))
+		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_READ;
+	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_WRITE_COMP))
+		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_RDMA_WRITE;
+	if (EFA_GET(&action_events, EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_REMOTE_WRITE_COMP))
+		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE;
+	if (EFA_GET(&action_events,
+		    EFA_ADMIN_FEATURE_QUEUE_ATTR_DESC_2_ACTION_REMOTE_WRITE_IMM_COMP))
+		ops |= IB_COMP_ACTION_WR_TRIGGER_OP_REMOTE_RDMA_WRITE_IMM;
+
+	return ops;
+}
+
+int efa_query_comp_action_caps(struct ib_device *ibdev,
+			       struct ib_comp_action_caps *caps,
+			       struct uverbs_attr_bundle *attrs)
+{
+	struct efa_dev *dev = to_edev(ibdev);
+	u32 dev_ops = dev->dev_attr.supported_event_counter_qp_events;
+
+	caps->max_cntr_actions = dev->dev_attr.max_event_counters / 2;
+	caps->cntr_max_value = dev->dev_attr.event_counter_max_val;
+
+	caps->cntr_supported_qp_attach_ops = efa_comp_cntr_qp_attach_ops(dev_ops);
+
+	if (EFA_DEV_CAP(dev, ACTIONS)) {
+		caps->cap_flags = IB_COMP_ACTION_CAP_WR_TRIGGER |
+				  IB_COMP_ACTION_CAP_WR_TRIGGER_WITH_DATA;
+		caps->max_trigger_ids = dev->dev_attr.max_actions;
+		caps->max_mem_actions = dev->dev_attr.max_actions;
+		caps->mem_supported_wr_trigger_ops =
+			efa_comp_action_wr_trigger_ops(dev->dev_attr.supported_action_events);
+	}
 
 	return 0;
 }
@@ -2345,8 +2420,8 @@ static int efa_destroy_event_counter(struct efa_dev *dev, u32 handle)
 
 int efa_create_comp_cntr(struct ib_comp_action *ibca, struct uverbs_attr_bundle *attrs)
 {
+	struct efa_comp_cntr *cc = &to_eca(ibca)->cntr;
 	struct efa_dev *dev = to_edev(ibca->device);
-	struct efa_comp_action *ca = to_eca(ibca);
 	struct efa_ucontext *ucontext;
 	struct ib_umem *comp_umem;
 	struct ib_umem *err_umem;
@@ -2378,25 +2453,25 @@ int efa_create_comp_cntr(struct ib_comp_action *ibca, struct uverbs_attr_bundle
 		goto err_err_umem;
 	}
 
-	err = efa_create_event_counter(dev, ucontext->uarn, comp_addr, &ca->comp_handle);
+	err = efa_create_event_counter(dev, ucontext->uarn, comp_addr, &cc->comp_handle);
 	if (err) {
 		ibdev_dbg(&dev->ibdev, "Failed to create comp event counter [%d]\n", err);
 		goto err_err_umem;
 	}
 
-	err = efa_create_event_counter(dev, ucontext->uarn, err_addr, &ca->err_handle);
+	err = efa_create_event_counter(dev, ucontext->uarn, err_addr, &cc->err_handle);
 	if (err) {
 		ibdev_dbg(&dev->ibdev, "Failed to create err event counter [%d]\n", err);
 		goto err_destroy_comp_event_cntr;
 	}
 
-	ca->comp_umem = comp_umem;
-	ca->err_umem = err_umem;
+	cc->comp_umem = comp_umem;
+	cc->err_umem = err_umem;
 
 	return 0;
 
 err_destroy_comp_event_cntr:
-	efa_destroy_event_counter(dev, ca->comp_handle);
+	efa_destroy_event_counter(dev, cc->comp_handle);
 err_err_umem:
 	ib_umem_release(err_umem);
 err_comp_umem:
@@ -2404,16 +2479,106 @@ int efa_create_comp_cntr(struct ib_comp_action *ibca, struct uverbs_attr_bundle
 	return err;
 }
 
+static void efa_destroy_comp_cntr(struct efa_dev *dev, struct efa_comp_cntr *cc)
+{
+	efa_destroy_event_counter(dev, cc->comp_handle);
+	efa_destroy_event_counter(dev, cc->err_handle);
+
+	ib_umem_release(cc->comp_umem);
+	ib_umem_release(cc->err_umem);
+}
+
+static void efa_destroy_comp_mem_action(struct efa_comp_mem_action *ma)
+{
+	ib_umem_release(ma->umem);
+}
+
 int efa_destroy_comp_action(struct ib_comp_action *ibca)
 {
+	struct efa_com_destroy_action_params params = {};
 	struct efa_dev *dev = to_edev(ibca->device);
 	struct efa_comp_action *ca = to_eca(ibca);
+	int err;
 
-	efa_destroy_event_counter(dev, ca->comp_handle);
-	efa_destroy_event_counter(dev, ca->err_handle);
+	if (ca->wr_trigger_enabled) {
+		params.action_handle = ca->action_handle;
+		err = efa_com_destroy_action(&dev->edev, &params);
+		if (err)
+			return err;
+	}
+
+	switch (ibca->type) {
+	case IB_COMP_ACTION_TYPE_CNTR:
+		efa_destroy_comp_cntr(dev, &ca->cntr);
+		break;
+	case IB_COMP_ACTION_TYPE_MEM:
+		efa_destroy_comp_mem_action(&ca->mem);
+		break;
+	}
+
+	return 0;
+}
+
+int efa_create_comp_mem_action(struct ib_comp_action *ibca,
+			       const struct ib_comp_mem_action_attr *attr,
+			       struct uverbs_attr_bundle *attrs)
+{
+	struct efa_comp_mem_action *ma = &to_eca(ibca)->mem;
+	struct efa_dev *dev = to_edev(ibca->device);
+	struct ib_umem *umem;
+
+	if (!EFA_DEV_CAP(dev, ACTIONS))
+		return -EOPNOTSUPP;
+
+	if (attr->modify_type != IB_COMP_MEM_ACTION_MODIFY_SET_INITIATOR_OFF_VAL)
+		return -EOPNOTSUPP;
+
+	if (!uverbs_attr_is_valid(attrs, UVERBS_ATTR_COMP_MEM_ACTION_CREATE_BUF_UMEM))
+		return -EINVAL;
+
+	umem = ib_umem_get_attr(ibca->device, attrs, UVERBS_ATTR_COMP_MEM_ACTION_CREATE_BUF_UMEM,
+				attr->modify_size, IB_ACCESS_LOCAL_WRITE | IB_ACCESS_REMOTE_WRITE);
+	if (IS_ERR(umem))
+		return PTR_ERR(umem);
+
+	if (!ib_umem_is_contiguous(umem)) {
+		ibdev_dbg(&dev->ibdev, "Non contiguous action memory unsupported\n");
+		ib_umem_release(umem);
+		return -EINVAL;
+	}
+
+	ma->umem = umem;
+	ma->modify_size = attr->modify_size;
+	return 0;
+}
+
+int efa_comp_action_wr_trigger_enable(struct ib_comp_action *ibca, struct ib_pd *ibpd,
+				      struct uverbs_attr_bundle *attrs)
+{
+	struct efa_com_create_action_params params = {};
+	struct efa_dev *dev = to_edev(ibca->device);
+	struct efa_com_create_action_result result;
+	struct efa_comp_action *ca = to_eca(ibca);
+	struct efa_comp_mem_action *ma = &ca->mem;
+	int err;
+
+	if (ibca->type != IB_COMP_ACTION_TYPE_MEM)
+		return -EOPNOTSUPP;
+
+	params.pdn = to_epd(ibpd)->pdn;
+	params.dma_addr = ib_umem_start_dma_addr(ma->umem);
+	params.length = ma->umem->length;
+	params.write_size = ma->modify_size;
+
+	err = efa_com_create_action(&dev->edev, &params, &result);
+	if (err)
+		return err;
+
+	/* Work requests carry the trigger id; the handle is kept for the destroy command */
+	ca->action_handle = result.action_handle;
+	ca->wr_trigger_enabled = true;
+	ibca->trigger_id = result.action_id;
 
-	ib_umem_release(ca->comp_umem);
-	ib_umem_release(ca->err_umem);
 	return 0;
 }
 
@@ -2421,9 +2586,9 @@ int efa_modify_comp_cntr(struct ib_comp_action *ibca, enum ib_comp_cntr_entry en
 			 enum ib_comp_cntr_modify_op op, u64 value)
 {
 	struct efa_com_modify_event_counter_params params = {};
-	struct efa_comp_action *ca = to_eca(ibca);
+	struct efa_comp_cntr *cc = &to_eca(ibca)->cntr;
 
-	params.cntr_handle = entry == IB_COMP_CNTR_ENTRY_ERR ? ca->err_handle : ca->comp_handle;
+	params.cntr_handle = entry == IB_COMP_CNTR_ENTRY_ERR ? cc->err_handle : cc->comp_handle;
 	params.operation = op == IB_COMP_CNTR_MODIFY_OP_SET ?
 			   EFA_ADMIN_EVENT_COUNTER_MODIFY_SET : EFA_ADMIN_EVENT_COUNTER_MODIFY_ADD;
 	params.value = value;
@@ -2472,12 +2637,15 @@ int efa_qp_attach_comp_action(struct ib_qp *ibqp, struct ib_comp_action *ibca,
 {
 	struct efa_com_detach_event_counter_params detach_params = {};
 	struct efa_com_attach_event_counter_params params = {};
+	struct efa_comp_cntr *cc = &to_eca(ibca)->cntr;
 	struct efa_dev *dev = to_edev(ibqp->device);
-	struct efa_comp_action *ca = to_eca(ibca);
 	struct efa_qp *qp = to_eqp(ibqp);
 	int err;
 
-	params.cntr_handle = ca->comp_handle;
+	if (ibca->type != IB_COMP_ACTION_TYPE_CNTR)
+		return -EOPNOTSUPP;
+
+	params.cntr_handle = cc->comp_handle;
 	params.qp_handle = qp->qp_handle;
 	params.events = efa_comp_action_op_to_comp_events(attr->op_mask);
 
@@ -2485,12 +2653,12 @@ int efa_qp_attach_comp_action(struct ib_qp *ibqp, struct ib_comp_action *ibca,
 	if (err)
 		return err;
 
-	params.cntr_handle = ca->err_handle;
+	params.cntr_handle = cc->err_handle;
 	params.events = efa_comp_action_op_to_err_events(attr->op_mask);
 
 	err = efa_com_attach_event_counter(&dev->edev, &params);
 	if (err) {
-		detach_params.cntr_handle = ca->comp_handle;
+		detach_params.cntr_handle = cc->comp_handle;
 		detach_params.qp_handle = qp->qp_handle;
 		detach_params.events = efa_comp_action_op_to_comp_events(attr->op_mask);
 		efa_com_detach_event_counter(&dev->edev, &detach_params);
diff --git a/include/uapi/rdma/efa-abi.h b/include/uapi/rdma/efa-abi.h
index ff927e1945f2..758d6dff1fca 100644
--- a/include/uapi/rdma/efa-abi.h
+++ b/include/uapi/rdma/efa-abi.h
@@ -92,6 +92,10 @@ enum {
 	EFA_CREATE_QP_WITH_SQ_64_BIT_REQ_ID = 1 << 1,
 };
 
+enum {
+	EFA_CREATE_QP_WQE_BLOCK_ACTION_WITH_DATA = 1 << 0,
+};
+
 struct efa_ibv_create_qp {
 	__u32 comp_mask;
 	__u32 rq_ring_size; /* bytes */
@@ -99,7 +103,12 @@ struct efa_ibv_create_qp {
 	__u32 driver_qp_type;
 	__u16 flags;
 	__u8 sl;
-	__u8 reserved_98[5];
+	__u8 reserved_98[1];
+	/* enablement bitmap for WQE configurable feature blocks */
+	__u32 wqe_blocks_enablement;
+	/* offset in SQ WQE to the action with data descriptor */
+	__u16 action_with_data_wqe_offset;
+	__u8 reserved_d0[6];
 };
 
 struct efa_ibv_create_qp_resp {
-- 
2.47.3

