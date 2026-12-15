Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330173;
	b=Z8Qli/cfoJopVt1NgU2HhEGsh3Eyl0Zh/g1QFco56XiPZuPVDiZSL8iX7PjGlKje2mmC
	 bfqVGskRxvhq6YxlstF+zC352gKkHrR4UbyLA987SrP4NqiT0B/8XSAOa7WrXWrGkPE29
	 /mnACPHDv41/Ua6RHT0zPOOUCboqQQYzgSxYPSrq0f7KSQ52HsQl2xdnoGaIoyEPd0AlQ
	 WJ/1mLU6h78gTSR3lxKKLh+HVJpPdtpzmWjAA/KaE4cbAzNMkKkI/bec1tBqmb9eZDKNy
	 MLCpuYIWQCcpzhva7a9apARYDCmpW7dbbzaY4nM2AOwmo3jbYGpBKf8pVVmcUjIRF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330173;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=jjhqRaJ88YOYKU3+t0y3+qsundPoj43VHdUOSyYVp24=;
	b=PCOQ1EDryXkE1p6wa2jce5gkvpr/HCeAvE7U1QDRiAKsK7zYTb0KVpHqeIT46M/3RXCs
	 RpFvEb8RVebeIrSndhPPG0J/R6KogE5StjA1UFexLadhfWYDVMUwGuYL3BDR1c/ZxKmOa
	 m7sT698I1Wz40AIq1o0keW7OMNpuPbxhMIyFGuVhukiOtzNRjrrxiJrWRJo6b99cPmgLF
	 sjxcY3f/qtdKd+TOCz0tV+YzBEbnf6x+w6oPNv8o5ffBYcuEPC/eRB0mIrYi0JV7S0Voy
	 e0jPy960FeVS3bxRnSUs0m0OaGtYeeO1uUyVvzNEjJ+yj1GGIzDDZLi7QKCP1wQnAEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=CeZtNYR1;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED911606A6AD;
	Tue, 15 Dec 2026 10:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED911606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=CeZtNYR1
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 355B420B716E;
	Tue, 15 Dec 2026 02:22:44 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 355B420B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797330165;
	bh=jjhqRaJ88YOYKU3+t0y3+qsundPoj43VHdUOSyYVp24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CeZtNYR1rtPedch3CvuC3SA8w14G4BEww9hwMdZwWZat8Y3+XUD3TpLOOAzpGnQqW
	 KRM2jPr95AAFJVxwZr6PcReZJbTPuAOk46HktxSiWHyr88Pob15cUvcAQfcqTN1oUR
	 D/0XdOLlDFOT27Mc4mw4tt26yg6cWm0H9yB2TSH0=
From: Wei Hu <weh@linux.microsoft.com>
To: longli@kernel.org,
	kotaranov@microsoft.com,
	kuba@kernel.org,
	davem@davemloft.net,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	jgg@ziepe.ca,
	leon@kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	ernis@linux.microsoft.com
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	weh@microsoft.com
Subject: [PATCH net-next v16 3/4] net: mana: support concurrent HWC requests
Date: Tue, 15 Dec 2026 10:22:41 +0000
Message-ID: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.3@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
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

From: Long Li <longli@microsoft.com>

Allow multiple callers to submit HWC requests concurrently and drain
active senders cleanly during channel teardown.

Serialize HWC publication, active sender tracking, timeout cancellation
and reconfiguration, and max request size queries under gc->hwc_lock
(placed at the end of struct gdma_context), keeping a newly created HWC
private until mana_gd_test_eq_hwc() succeeds. Export
mana_hwc_cancel_timeout() and mana_hwc_get_max_req_size() in the
NET_MANA namespace for callers in mana and mana_ib. Serialize TX WQE
posting and RX WQE setup and posting on hwc_wq->lock outside
inflight_msg_res.lock.

Replace the single semaphore with a FIFO waiter list on
inflight_msg_res.lock that hands freed message slots directly to the
oldest queued waiter, preventing newly arriving callers from barging
ahead of sleeping waiters or starving them under contention. Channel
stop returns -ENODEV, reset-cancelled timeouts return -ETIMEDOUT,
timeout reductions wake queued waiters so their remaining wait is
clamped promptly, and healthy full-pool contention returns -EBUSY while
abandoned timed-out slots keep their message IDs quarantined until a
late response arrives or the channel is torn down.

Signed-off-by: Long Li <longli@microsoft.com>
Signed-off-by: Wei Hu <weh@microsoft.com>
---
 drivers/infiniband/hw/mana/main.c             |  12 +-
 .../net/ethernet/microsoft/mana/gdma_cdx.c    |   2 +
 .../net/ethernet/microsoft/mana/gdma_main.c   |  76 ++-
 .../net/ethernet/microsoft/mana/gdma_pci.c    |  10 +-
 .../net/ethernet/microsoft/mana/hw_channel.c  | 459 ++++++++++++++----
 include/net/mana/gdma.h                       |   8 +
 include/net/mana/hw_channel.h                 |  16 +-
 7 files changed, 463 insertions(+), 120 deletions(-)

diff --git a/drivers/infiniband/hw/mana/main.c b/drivers/infiniband/hw/mana/main.c
index 858bbc325eb2..0a96458afce9 100644
--- a/drivers/infiniband/hw/mana/main.c
+++ b/drivers/infiniband/hw/mana/main.c
@@ -412,30 +412,32 @@ static int mana_ib_gd_create_dma_region(struct mana_ib_dev *dev, struct ib_umem
 	size_t num_pages_processed = 0, num_pages_to_handle;
 	struct gdma_create_dma_region_req *create_req;
 	unsigned int create_req_msg_size;
-	struct hw_channel_context *hwc;
 	struct ib_block_iter biter;
 	size_t max_pgs_add_cmd = 0;
 	size_t max_pgs_create_cmd;
 	struct gdma_context *gc;
 	size_t num_pages_total;
 	unsigned int tail = 0;
+	u32 max_req_msg_size;
 	u64 *page_addr_list;
 	void *request_buf;
 	int err = 0;
 
 	gc = mdev_to_gc(dev);
-	hwc = gc->hwc.driver_data;
+	max_req_msg_size = mana_hwc_get_max_req_size(gc);
+	if (!max_req_msg_size)
+		return -ENODEV;
 
 	num_pages_total = ib_umem_num_dma_blocks(umem, page_sz);
 
 	max_pgs_create_cmd =
-		(hwc->max_req_msg_size - sizeof(*create_req)) / sizeof(u64);
+		(max_req_msg_size - sizeof(*create_req)) / sizeof(u64);
 	num_pages_to_handle =
 		min_t(size_t, num_pages_total, max_pgs_create_cmd);
 	create_req_msg_size =
 		struct_size(create_req, page_addr_list, num_pages_to_handle);
 
-	request_buf = kzalloc(hwc->max_req_msg_size, GFP_KERNEL);
+	request_buf = kzalloc(max_req_msg_size, GFP_KERNEL);
 	if (!request_buf)
 		return -ENOMEM;
 
@@ -478,7 +480,7 @@ static int mana_ib_gd_create_dma_region(struct mana_ib_dev *dev, struct ib_umem
 			if (err)
 				goto out;
 
-			max_pgs_add_cmd = (hwc->max_req_msg_size -
+			max_pgs_add_cmd = (max_req_msg_size -
 				sizeof(*add_req)) / sizeof(u64);
 
 			add_req = request_buf;
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c b/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
index 0d01e3d2f0d9..86e7f62d2061 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
@@ -221,6 +221,8 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_dev)
 
 	mutex_init(&gc->eq_test_event_mutex);
 	mutex_init(&gc->gic_mutex);
+	spin_lock_init(&gc->hwc_lock);
+	init_waitqueue_head(&gc->hwc_drain_waitq);
 	dev_set_drvdata(&cdx_dev->dev, gc);
 	gc->bar0_pa = cdx_resource_start(cdx_dev, 0);
 	gc->bar0_size = cdx_resource_len(cdx_dev, 0);
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index e221dbe8f5b1..9e6c8b41ebb7 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
@@ -145,6 +145,8 @@ int mana_gd_init_registers(struct gdma_context *gc)
 bool mana_need_log(struct gdma_context *gc, int err)
 {
 	struct hw_channel_context *hwc;
+	bool need_log = true;
+	unsigned long flags;
 
 	if (err != -ETIMEDOUT)
 		return true;
@@ -152,11 +154,13 @@ bool mana_need_log(struct gdma_context *gc, int err)
 	if (!gc)
 		return true;
 
+	spin_lock_irqsave(&gc->hwc_lock, flags);
 	hwc = gc->hwc.driver_data;
-	if (hwc && hwc->hwc_timeout == 0)
-		return false;
+	if (hwc && READ_ONCE(hwc->hwc_timeout) == 0)
+		need_log = false;
+	spin_unlock_irqrestore(&gc->hwc_lock, flags);
 
-	return true;
+	return need_log;
 }
 
 int mana_gd_query_max_resources(struct gdma_context *gc)
@@ -377,9 +381,27 @@ int mana_gd_detect_devices(struct gdma_context *gc)
 int mana_gd_send_request(struct gdma_context *gc, u32 req_len, const void *req,
 			 u32 resp_len, void *resp)
 {
-	struct hw_channel_context *hwc = gc->hwc.driver_data;
+	struct hw_channel_context *hwc;
+	unsigned long flags;
+	int err;
+
+	spin_lock_irqsave(&gc->hwc_lock, flags);
+	hwc = gc->hwc.driver_data;
+	if (!hwc) {
+		spin_unlock_irqrestore(&gc->hwc_lock, flags);
+		return -ENODEV;
+	}
+	hwc->active_senders++;
+	spin_unlock_irqrestore(&gc->hwc_lock, flags);
+
+	err = mana_hwc_send_request(hwc, req_len, req, resp_len, resp);
 
-	return mana_hwc_send_request(hwc, req_len, req, resp_len, resp);
+	spin_lock_irqsave(&gc->hwc_lock, flags);
+	if (--hwc->active_senders == 0 && gc->hwc.driver_data != hwc)
+		wake_up_all(&gc->hwc_drain_waitq);
+	spin_unlock_irqrestore(&gc->hwc_lock, flags);
+
+	return err;
 }
 EXPORT_SYMBOL_NS(mana_gd_send_request, "NET_MANA");
 
@@ -1004,7 +1026,9 @@ static void mana_gd_deregister_irq(struct gdma_queue *queue)
 	synchronize_rcu();
 }
 
-int mana_gd_test_eq(struct gdma_context *gc, struct gdma_queue *eq)
+static int mana_gd_test_eq_common(struct gdma_context *gc,
+				  struct gdma_queue *eq,
+				  struct hw_channel_context *hwc)
 {
 	struct gdma_generate_test_event_req req = {};
 	struct gdma_general_resp resp = {};
@@ -1022,7 +1046,12 @@ int mana_gd_test_eq(struct gdma_context *gc, struct gdma_queue *eq)
 	req.hdr.dev_id = eq->gdma_dev->dev_id;
 	req.queue_index = eq->id;
 
-	err = mana_gd_send_request(gc, sizeof(req), &req, sizeof(resp), &resp);
+	if (hwc)
+		err = mana_hwc_send_request(hwc, sizeof(req), &req,
+					    sizeof(resp), &resp);
+	else
+		err = mana_gd_send_request(gc, sizeof(req), &req,
+					   sizeof(resp), &resp);
 	if (err) {
 		if (mana_need_log(gc, err))
 			dev_err(dev, "test_eq failed: %d\n", err);
@@ -1053,6 +1082,17 @@ int mana_gd_test_eq(struct gdma_context *gc, struct gdma_queue *eq)
 	return err;
 }
 
+int mana_gd_test_eq(struct gdma_context *gc, struct gdma_queue *eq)
+{
+	return mana_gd_test_eq_common(gc, eq, NULL);
+}
+
+int mana_gd_test_eq_hwc(struct gdma_context *gc, struct gdma_queue *eq,
+			struct hw_channel_context *hwc)
+{
+	return mana_gd_test_eq_common(gc, eq, hwc);
+}
+
 static void mana_gd_destroy_eq(struct gdma_context *gc, bool flush_evenets,
 			       struct gdma_queue *queue)
 {
@@ -1271,8 +1311,8 @@ static int mana_gd_create_dma_region(struct gdma_dev *gd,
 	struct gdma_create_dma_region_req *req = NULL;
 	struct gdma_create_dma_region_resp resp = {};
 	struct gdma_context *gc = gd->gdma_context;
-	struct hw_channel_context *hwc;
 	u32 length = gmi->length;
+	u32 max_req_msg_size;
 	size_t req_msg_size;
 	int err;
 	int i;
@@ -1283,9 +1323,12 @@ static int mana_gd_create_dma_region(struct gdma_dev *gd,
 	if (gmi->nr_pages == 0 && !MANA_PAGE_ALIGNED(gmi->virt_addr))
 		return -EINVAL;
 
-	hwc = gc->hwc.driver_data;
+	max_req_msg_size = mana_hwc_get_max_req_size(gc);
+	if (!max_req_msg_size)
+		return -ENODEV;
+
 	req_msg_size = struct_size(req, page_addr_list, num_page);
-	if (req_msg_size > hwc->max_req_msg_size)
+	if (req_msg_size > max_req_msg_size)
 		return -EINVAL;
 
 	req = kzalloc(req_msg_size, GFP_KERNEL);
@@ -1484,10 +1527,7 @@ int mana_gd_verify_vf_version(struct gdma_context *gc)
 {
 	struct gdma_verify_ver_resp resp = {};
 	struct gdma_verify_ver_req req = {};
-	struct hw_channel_context *hwc;
 	int err;
-
-	hwc = gc->hwc.driver_data;
 	mana_gd_init_req_hdr(&req.hdr, GDMA_VERIFY_VF_DRIVER_VERSION,
 			     sizeof(req), sizeof(resp));
 
@@ -1525,12 +1565,16 @@ int mana_gd_verify_vf_version(struct gdma_context *gc)
 			   &gc->pf_cap_flags1);
 
 	if (resp.pf_cap_flags1 & GDMA_DRV_CAP_FLAG_1_HWC_TIMEOUT_RECONFIG) {
-		err = mana_gd_query_hwc_timeout(gc, &hwc->hwc_timeout);
+		u32 timeout = mana_hwc_get_timeout(gc);
+
+		err = mana_gd_query_hwc_timeout(gc, &timeout);
 		if (err) {
-			dev_err(gc->dev, "Failed to set the hwc timeout %d\n", err);
+			dev_err(gc->dev, "Failed to set the hwc timeout %d\n",
+				err);
 			return err;
 		}
-		dev_dbg(gc->dev, "set the hwc timeout to %u\n", hwc->hwc_timeout);
+		mana_hwc_set_timeout(gc, timeout);
+		dev_dbg(gc->dev, "set the hwc timeout to %u\n", timeout);
 	}
 	return 0;
 }
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
index d74293e8b7a7..f52823dff945 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
@@ -86,7 +86,6 @@ static void mana_serv_fpga(struct pci_dev *pdev)
 static void mana_serv_reset(struct pci_dev *pdev)
 {
 	struct gdma_context *gc = pci_get_drvdata(pdev);
-	struct hw_channel_context *hwc;
 	int ret;
 
 	if (!gc) {
@@ -96,15 +95,12 @@ static void mana_serv_reset(struct pci_dev *pdev)
 		return;
 	}
 
-	hwc = gc->hwc.driver_data;
-	if (!hwc) {
+	/* HWC is not responding in this case, so don't wait */
+	if (!mana_hwc_cancel_timeout(gc)) {
 		dev_err(&pdev->dev, "MANA service: no HWC\n");
 		goto out;
 	}
 
-	/* HWC is not responding in this case, so don't wait */
-	hwc->hwc_timeout = 0;
-
 	dev_info(&pdev->dev, "MANA reset cycle start\n");
 
 	mana_gd_suspend(pdev, PMSG_SUSPEND);
@@ -589,6 +585,8 @@ static int mana_gd_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	mutex_init(&gc->eq_test_event_mutex);
 	mutex_init(&gc->gic_mutex);
+	spin_lock_init(&gc->hwc_lock);
+	init_waitqueue_head(&gc->hwc_drain_waitq);
 	pci_set_drvdata(pdev, gc);
 	gc->bar0_pa = pci_resource_start(pdev, 0);
 	gc->bar0_size = pci_resource_len(pdev, 0);
diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index 5fe853d04f36..aa1ca5fa278d 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -4,24 +4,22 @@
 #include <net/mana/gdma.h>
 #include <net/mana/mana.h>
 #include <net/mana/hw_channel.h>
+#include <linux/export.h>
+#include <linux/sched.h>
 #include <linux/vmalloc.h>
 
-static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
-{
-	struct gdma_resource *r = &hwc->inflight_msg_res;
-	struct hwc_caller_ctx *ctx;
-	unsigned long flags;
-	u32 index;
-
-	down(&hwc->sema);
-
-	spin_lock_irqsave(&r->lock, flags);
+struct hwc_slot_waiter {
+	struct list_head list;
+	struct task_struct *task;
+	u16 msg_id;
+	bool assigned;
+};
 
-	index = find_first_zero_bit(r->map, r->size);
-	bitmap_set(r->map, index, 1);
+static void mana_hwc_init_slot_ctx(struct hw_channel_context *hwc, u16 msg_id)
+{
+	struct hwc_caller_ctx *ctx = hwc->caller_ctx + msg_id;
 
-	ctx = hwc->caller_ctx + index;
-	ctx->msg_id = index;
+	ctx->msg_id = msg_id;
 	ctx->output_buf = NULL;
 	ctx->output_buflen = 0;
 	ctx->error = 0;
@@ -29,12 +27,130 @@ static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
 	ctx->responded = false;
 	ctx->resp_pending = false;
 	refcount_set(&ctx->refcnt, 1);
+}
 
-	spin_unlock_irqrestore(&r->lock, flags);
+static void mana_hwc_wake_slot_waiters_locked(struct hw_channel_context *hwc)
+{
+	struct hwc_slot_waiter *waiter;
 
-	*msg_id = index;
+	list_for_each_entry(waiter, &hwc->slot_waiters, list)
+		wake_up_process(waiter->task);
+}
 
-	return 0;
+static void mana_hwc_update_timeout_locked(struct hw_channel_context *hwc,
+					   u32 timeout)
+{
+	u32 old_timeout = hwc->hwc_timeout;
+
+	if (!old_timeout)
+		return;
+
+	WRITE_ONCE(hwc->hwc_timeout, timeout);
+	if (timeout < old_timeout)
+		mana_hwc_wake_slot_waiters_locked(hwc);
+}
+
+static void mana_hwc_release_slot_locked(struct hw_channel_context *hwc,
+					 u16 msg_id)
+{
+	struct gdma_resource *r = &hwc->inflight_msg_res;
+	struct hwc_slot_waiter *waiter;
+
+	if (hwc->channel_up && hwc->hwc_timeout &&
+	    !list_empty(&hwc->slot_waiters)) {
+		waiter = list_first_entry(&hwc->slot_waiters,
+					  struct hwc_slot_waiter, list);
+		list_del_init(&waiter->list);
+		mana_hwc_init_slot_ctx(hwc, msg_id);
+		waiter->msg_id = msg_id;
+		waiter->assigned = true;
+		wake_up_process(waiter->task);
+		return;
+	}
+
+	bitmap_clear(r->map, msg_id, 1);
+}
+
+static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
+{
+	struct gdma_resource *r = &hwc->inflight_msg_res;
+	struct hwc_slot_waiter waiter;
+	unsigned long rem, flags;
+	u32 index;
+	int err;
+
+	spin_lock_irqsave(&r->lock, flags);
+
+	if (!hwc->channel_up) {
+		err = -ENODEV;
+		goto unlock;
+	}
+
+	if (hwc->hwc_timeout == 0) {
+		err = -ETIMEDOUT;
+		goto unlock;
+	}
+
+	if (list_empty(&hwc->slot_waiters)) {
+		index = find_first_zero_bit(r->map, r->size);
+		if (index < r->size) {
+			bitmap_set(r->map, index, 1);
+			mana_hwc_init_slot_ctx(hwc, index);
+			*msg_id = index;
+			err = 0;
+			goto unlock;
+		}
+	}
+
+	rem = msecs_to_jiffies(hwc->hwc_timeout);
+	INIT_LIST_HEAD(&waiter.list);
+	waiter.task = current;
+	waiter.msg_id = 0;
+	waiter.assigned = false;
+	list_add_tail(&waiter.list, &hwc->slot_waiters);
+
+	for (;;) {
+		rem = min(rem, msecs_to_jiffies(hwc->hwc_timeout));
+		__set_current_state(TASK_UNINTERRUPTIBLE);
+		spin_unlock_irqrestore(&r->lock, flags);
+
+		rem = schedule_timeout(rem);
+
+		spin_lock_irqsave(&r->lock, flags);
+		if (waiter.assigned) {
+			if (!hwc->channel_up || !hwc->hwc_timeout) {
+				mana_hwc_release_slot_locked(hwc,
+							     waiter.msg_id);
+				err = !hwc->channel_up ? -ENODEV : -ETIMEDOUT;
+			} else {
+				*msg_id = waiter.msg_id;
+				err = 0;
+			}
+			goto unlock;
+		}
+
+		if (!hwc->channel_up) {
+			list_del_init(&waiter.list);
+			err = -ENODEV;
+			goto unlock;
+		}
+
+		if (hwc->hwc_timeout == 0) {
+			list_del_init(&waiter.list);
+			err = -ETIMEDOUT;
+			goto unlock;
+		}
+
+		if (!rem) {
+			list_del_init(&waiter.list);
+			err = hwc->abandoned_msgs ? -ETIMEDOUT : -EBUSY;
+			goto unlock;
+		}
+	}
+
+unlock:
+	spin_unlock_irqrestore(&r->lock, flags);
+	return err;
 }
 
 static void mana_hwc_put_msg_index(struct hw_channel_context *hwc, u16 msg_id)
@@ -43,10 +159,8 @@ static void mana_hwc_put_msg_index(struct hw_channel_context *hwc, u16 msg_id)
 	unsigned long flags;
 
 	spin_lock_irqsave(&r->lock, flags);
-	bitmap_clear(r->map, msg_id, 1);
+	mana_hwc_release_slot_locked(hwc, msg_id);
 	spin_unlock_irqrestore(&r->lock, flags);
-
-	up(&hwc->sema);
 }
 
 static void hwc_ctx_put(struct hw_channel_context *hwc,
@@ -72,13 +186,16 @@ static int mana_hwc_verify_resp_msg(const struct hwc_caller_ctx *caller_ctx,
 	return 0;
 }
 
-static int mana_hwc_post_rx_wqe(const struct hwc_wq *hwc_rxq,
+static int mana_hwc_post_rx_wqe(struct hwc_wq *hwc_rxq,
 				struct hwc_work_request *req)
 {
 	struct device *dev = hwc_rxq->hwc->dev;
 	struct gdma_sge *sge;
+	unsigned long flags;
 	int err;
 
+	spin_lock_irqsave(&hwc_rxq->lock, flags);
+
 	sge = &req->sge;
 	sge->address = (u64)req->buf_sge_addr;
 	sge->mem_key = hwc_rxq->msg_buf->gpa_mkey;
@@ -90,6 +207,7 @@ static int mana_hwc_post_rx_wqe(const struct hwc_wq *hwc_rxq,
 	req->wqe_req.client_data_unit = 0;
 
 	err = mana_gd_post_and_ring(hwc_rxq->gdma_wq, &req->wqe_req, NULL);
+	spin_unlock_irqrestore(&hwc_rxq->lock, flags);
 	if (err)
 		dev_err(dev, "Failed to post WQE on HWC RQ: %d\n", err);
 	return err;
@@ -138,6 +256,10 @@ static void mana_hwc_handle_resp(struct hw_channel_context *hwc, u32 resp_len,
 		}
 		ctx->error = err;
 		do_complete = true;
+	} else if (ctx->error == -ETIMEDOUT) {
+		WARN_ON_ONCE(!hwc->abandoned_msgs);
+		if (hwc->abandoned_msgs)
+			hwc->abandoned_msgs--;
 	}
 
 	spin_unlock_irqrestore(&r->lock, flags);
@@ -238,7 +360,15 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 
 		switch (type) {
 		case HWC_DATA_CFG_HWC_TIMEOUT:
-			hwc->hwc_timeout = val;
+			if (val) {
+				struct gdma_resource *r =
+					&hwc->inflight_msg_res;
+				unsigned long flags;
+
+				spin_lock_irqsave(&r->lock, flags);
+				mana_hwc_update_timeout_locked(hwc, val);
+				spin_unlock_irqrestore(&r->lock, flags);
+			}
 			break;
 
 		case HWC_DATA_HW_LINK_CONNECT:
@@ -603,6 +733,8 @@ static int mana_hwc_create_wq(struct hw_channel_context *hwc,
 	if (!hwc_wq)
 		return -ENOMEM;
 
+	spin_lock_init(&hwc_wq->lock);
+
 	err = mana_hwc_create_gdma_wq(hwc, q_type, queue_size, &queue);
 	if (err)
 		goto out;
@@ -628,7 +760,7 @@ static int mana_hwc_create_wq(struct hw_channel_context *hwc,
 	return err;
 }
 
-static int mana_hwc_post_tx_wqe(const struct hwc_wq *hwc_txq,
+static int mana_hwc_post_tx_wqe(struct hwc_wq *hwc_txq,
 				struct hwc_work_request *req,
 				u32 dest_virt_rq_id, u32 dest_virt_rcq_id,
 				bool dest_pf)
@@ -636,6 +768,7 @@ static int mana_hwc_post_tx_wqe(const struct hwc_wq *hwc_txq,
 	struct device *dev = hwc_txq->hwc->dev;
 	struct hwc_tx_oob *tx_oob;
 	struct gdma_sge *sge;
+	unsigned long flags;
 	int err;
 
 	if (req->msg_size == 0 || req->msg_size > req->buf_len) {
@@ -667,7 +800,9 @@ static int mana_hwc_post_tx_wqe(const struct hwc_wq *hwc_txq,
 	req->wqe_req.inline_oob_data = tx_oob;
 	req->wqe_req.client_data_unit = 0;
 
+	spin_lock_irqsave(&hwc_txq->lock, flags);
 	err = mana_gd_post_and_ring(hwc_txq->gdma_wq, &req->wqe_req, NULL);
+	spin_unlock_irqrestore(&hwc_txq->lock, flags);
 	if (err)
 		dev_err(dev, "Failed to post WQE on HWC SQ: %d\n", err);
 	return err;
@@ -680,8 +815,6 @@ static int mana_hwc_init_inflight_msg(struct hw_channel_context *hwc,
 	int err;
 	int i;
 
-	sema_init(&hwc->sema, num_msg);
-
 	err = mana_gd_alloc_res_map(num_msg, &hwc->inflight_msg_res);
 	if (err) {
 		dev_err(hwc->dev, "Failed to init inflight_msg_res: %d\n", err);
@@ -699,6 +832,8 @@ static int mana_hwc_init_inflight_msg(struct hw_channel_context *hwc,
 
 	hwc->caller_ctx = ctx;
 	hwc->num_inflight_msg = num_msg;
+	hwc->abandoned_msgs = 0;
+	hwc->channel_up = true;
 
 	return 0;
 }
@@ -720,14 +855,14 @@ static int mana_hwc_test_channel(struct hw_channel_context *hwc, u16 q_depth,
 			return err;
 	}
 
-	return mana_gd_test_eq(gc, hwc->cq->gdma_eq);
+	return mana_gd_test_eq_hwc(gc, hwc->cq->gdma_eq, hwc);
 }
 
-static int mana_hwc_establish_channel(struct gdma_context *gc, u16 *q_depth,
-				      u32 *max_req_msg_size,
+static int mana_hwc_establish_channel(struct gdma_context *gc,
+				      struct hw_channel_context *hwc,
+				      u16 *q_depth, u32 *max_req_msg_size,
 				      u32 *max_resp_msg_size)
 {
-	struct hw_channel_context *hwc = gc->hwc.driver_data;
 	struct gdma_queue *rq = hwc->rxq->gdma_wq;
 	struct gdma_queue *sq = hwc->txq->gdma_wq;
 	struct gdma_queue *eq = hwc->cq->gdma_eq;
@@ -826,11 +961,102 @@ static int mana_hwc_init_queues(struct hw_channel_context *hwc, u16 q_depth,
 	return err;
 }
 
+static void mana_hwc_stop_channel(struct hw_channel_context *hwc)
+{
+	struct gdma_resource *r = &hwc->inflight_msg_res;
+	struct hwc_caller_ctx *ctx;
+	unsigned long flags;
+	u32 i;
+
+	if (!r->map)
+		return;
+
+	spin_lock_irqsave(&r->lock, flags);
+	hwc->channel_up = false;
+	for (i = 0; i < r->size; i++) {
+		if (!test_bit(i, r->map))
+			continue;
+
+		ctx = hwc->caller_ctx + i;
+		if (ctx->resp_pending && !ctx->responded) {
+			ctx->output_buf = NULL;
+			ctx->output_buflen = 0;
+			ctx->error = -ENODEV;
+			ctx->responded = true;
+			complete(&ctx->comp_event);
+		}
+	}
+	mana_hwc_wake_slot_waiters_locked(hwc);
+	spin_unlock_irqrestore(&r->lock, flags);
+}
+
+static void mana_hwc_teardown_channel(struct gdma_context *gc,
+				      struct hw_channel_context *hwc)
+{
+	struct gdma_queue **cq_table;
+	int err;
+
+	if (hwc->setup_active) {
+		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
+		hwc->setup_active = false;
+		if (err)
+			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
+	}
+
+	/* Unpublish cq_table and detach the HWC CQ, then wait for an RCU
+	 * grace period so all EQ completion and throttle readers drain before
+	 * freeing cq_table or HWC queues even if EQ IRQ deregistration exits
+	 * early.
+	 */
+	cq_table = gc->cq_table;
+	WRITE_ONCE(gc->cq_table, NULL);
+
+	if (hwc->cq && hwc->cq->gdma_cq)
+		mana_gd_detach_cq(gc, hwc->cq->gdma_cq);
+
+	if (cq_table || (hwc->cq && hwc->cq->gdma_cq))
+		synchronize_rcu();
+
+	WRITE_ONCE(gc->max_num_cqs, 0);
+	vfree(cq_table);
+
+	if (hwc->cq) {
+		mana_hwc_destroy_cq(gc, hwc->cq);
+		hwc->cq = NULL;
+	}
+
+	if (hwc->txq) {
+		mana_hwc_destroy_wq(hwc, hwc->txq);
+		hwc->txq = NULL;
+	}
+
+	if (hwc->rxq) {
+		mana_hwc_destroy_wq(hwc, hwc->rxq);
+		hwc->rxq = NULL;
+	}
+
+	kfree(hwc->caller_ctx);
+	hwc->caller_ctx = NULL;
+
+	mana_gd_free_res_map(&hwc->inflight_msg_res);
+
+	hwc->num_inflight_msg = 0;
+
+	hwc->gdma_dev->doorbell = INVALID_DOORBELL;
+	hwc->gdma_dev->pdid = INVALID_PDID;
+
+	hwc->hwc_timeout = 0;
+
+	kfree(hwc);
+	gc->hwc.gdma_context = NULL;
+}
+
 int mana_hwc_create_channel(struct gdma_context *gc)
 {
 	u32 max_req_msg_size, max_resp_msg_size;
 	struct gdma_dev *gd = &gc->hwc;
 	struct hw_channel_context *hwc;
+	unsigned long flags;
 	u16 q_depth_max;
 	int err;
 
@@ -838,8 +1064,8 @@ int mana_hwc_create_channel(struct gdma_context *gc)
 	if (!hwc)
 		return -ENOMEM;
 
+	INIT_LIST_HEAD(&hwc->slot_waiters);
 	gd->gdma_context = gc;
-	gd->driver_data = hwc;
 	hwc->gdma_dev = gd;
 	hwc->dev = gc->dev;
 	hwc->hwc_timeout = HW_CHANNEL_WAIT_RESOURCE_TIMEOUT_MS;
@@ -862,91 +1088,131 @@ int mana_hwc_create_channel(struct gdma_context *gc)
 		goto out;
 	}
 
-	err = mana_hwc_establish_channel(gc, &q_depth_max, &max_req_msg_size,
-					 &max_resp_msg_size);
+	err = mana_hwc_establish_channel(gc, hwc, &q_depth_max,
+					 &max_req_msg_size, &max_resp_msg_size);
 	if (err) {
 		dev_err(hwc->dev, "Failed to establish HWC: %d\n", err);
 		goto out;
 	}
 
-	err = mana_hwc_test_channel(gc->hwc.driver_data,
-				    HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
+	err = mana_hwc_test_channel(hwc, HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
 				    max_req_msg_size, max_resp_msg_size);
 	if (err) {
 		dev_err(hwc->dev, "Failed to test HWC: %d\n", err);
 		goto out;
 	}
 
+	spin_lock_irqsave(&gc->hwc_lock, flags);
+	gd->driver_data = hwc;
+	spin_unlock_irqrestore(&gc->hwc_lock, flags);
+
 	return 0;
 out:
-	mana_hwc_destroy_channel(gc);
+	mana_hwc_teardown_channel(gc, hwc);
 	return err;
 }
 
 void mana_hwc_destroy_channel(struct gdma_context *gc)
 {
-	struct hw_channel_context *hwc = gc->hwc.driver_data;
-	struct gdma_queue **cq_table;
-	int err;
+	struct hw_channel_context *hwc;
+	unsigned long flags;
+
+	spin_lock_irqsave(&gc->hwc_lock, flags);
+	hwc = gc->hwc.driver_data;
+	gc->hwc.driver_data = NULL;
+	spin_unlock_irqrestore(&gc->hwc_lock, flags);
 
 	if (!hwc)
 		return;
 
-	if (hwc->setup_active) {
-		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
-		hwc->setup_active = false;
-		if (err)
-			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
-	}
-
-	/* Unpublish cq_table and detach the HWC CQ, then wait for an RCU
-	 * grace period so all EQ completion and throttle readers drain before
-	 * freeing cq_table or HWC queues even if EQ IRQ deregistration exits
-	 * early.
-	 */
-	cq_table = gc->cq_table;
-	WRITE_ONCE(gc->cq_table, NULL);
+	mana_hwc_stop_channel(hwc);
 
-	if (hwc->cq && hwc->cq->gdma_cq)
-		mana_gd_detach_cq(gc, hwc->cq->gdma_cq);
+	wait_event(gc->hwc_drain_waitq, ({
+		bool drained;
 
-	if (cq_table || (hwc->cq && hwc->cq->gdma_cq))
-		synchronize_rcu();
+		spin_lock_irqsave(&gc->hwc_lock, flags);
+		drained = hwc->active_senders == 0;
+		spin_unlock_irqrestore(&gc->hwc_lock, flags);
+		drained;
+	}));
 
-	WRITE_ONCE(gc->max_num_cqs, 0);
-	vfree(cq_table);
+	mana_hwc_teardown_channel(gc, hwc);
+}
 
-	if (hwc->cq) {
-		mana_hwc_destroy_cq(gc, hwc->cq);
-		hwc->cq = NULL;
+bool mana_hwc_cancel_timeout(struct gdma_context *gc)
+{
+	struct hw_channel_context *hwc;
+	unsigned long gc_flags, r_flags;
+	struct gdma_resource *r;
+
+	spin_lock_irqsave(&gc->hwc_lock, gc_flags);
+	hwc = gc->hwc.driver_data;
+	if (!hwc) {
+		spin_unlock_irqrestore(&gc->hwc_lock, gc_flags);
+		return false;
 	}
 
-	if (hwc->txq) {
-		mana_hwc_destroy_wq(hwc, hwc->txq);
-		hwc->txq = NULL;
-	}
+	r = &hwc->inflight_msg_res;
+	spin_lock_irqsave(&r->lock, r_flags);
+	WRITE_ONCE(hwc->hwc_timeout, 0);
+	mana_hwc_wake_slot_waiters_locked(hwc);
+	spin_unlock_irqrestore(&r->lock, r_flags);
+	spin_unlock_irqrestore(&gc->hwc_lock, gc_flags);
 
-	if (hwc->rxq) {
-		mana_hwc_destroy_wq(hwc, hwc->rxq);
-		hwc->rxq = NULL;
-	}
+	return true;
+}
+EXPORT_SYMBOL_NS(mana_hwc_cancel_timeout, "NET_MANA");
 
-	kfree(hwc->caller_ctx);
-	hwc->caller_ctx = NULL;
+u32 mana_hwc_get_timeout(struct gdma_context *gc)
+{
+	struct hw_channel_context *hwc;
+	unsigned long flags;
+	u32 timeout = 0;
 
-	mana_gd_free_res_map(&hwc->inflight_msg_res);
+	spin_lock_irqsave(&gc->hwc_lock, flags);
+	hwc = gc->hwc.driver_data;
+	if (hwc)
+		timeout = READ_ONCE(hwc->hwc_timeout);
+	spin_unlock_irqrestore(&gc->hwc_lock, flags);
 
-	hwc->num_inflight_msg = 0;
+	return timeout;
+}
 
-	hwc->gdma_dev->doorbell = INVALID_DOORBELL;
-	hwc->gdma_dev->pdid = INVALID_PDID;
+void mana_hwc_set_timeout(struct gdma_context *gc, u32 timeout)
+{
+	struct hw_channel_context *hwc;
+	unsigned long gc_flags, r_flags;
+	struct gdma_resource *r;
 
-	hwc->hwc_timeout = 0;
+	if (!timeout)
+		return;
 
-	kfree(hwc);
-	gc->hwc.driver_data = NULL;
-	gc->hwc.gdma_context = NULL;
+	spin_lock_irqsave(&gc->hwc_lock, gc_flags);
+	hwc = gc->hwc.driver_data;
+	if (hwc) {
+		r = &hwc->inflight_msg_res;
+		spin_lock_irqsave(&r->lock, r_flags);
+		mana_hwc_update_timeout_locked(hwc, timeout);
+		spin_unlock_irqrestore(&r->lock, r_flags);
+	}
+	spin_unlock_irqrestore(&gc->hwc_lock, gc_flags);
+}
+
+u32 mana_hwc_get_max_req_size(struct gdma_context *gc)
+{
+	struct hw_channel_context *hwc;
+	unsigned long flags;
+	u32 max_req_size = 0;
+
+	spin_lock_irqsave(&gc->hwc_lock, flags);
+	hwc = gc->hwc.driver_data;
+	if (hwc)
+		max_req_size = hwc->max_req_msg_size;
+	spin_unlock_irqrestore(&gc->hwc_lock, flags);
+
+	return max_req_size;
 }
+EXPORT_SYMBOL_NS(mana_hwc_get_max_req_size, "NET_MANA");
 
 int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 			  const void *req, u32 resp_len, void *resp)
@@ -965,7 +1231,9 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 	u16 msg_id;
 	int err;
 
-	mana_hwc_get_msg_index(hwc, &msg_id);
+	err = mana_hwc_get_msg_index(hwc, &msg_id);
+	if (err)
+		return err;
 
 	ctx = hwc->caller_ctx + msg_id;
 	tx_wr = &txq->msg_buf->reqs[msg_id];
@@ -987,6 +1255,16 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 	command = req_msg->req.msg_type;
 
 	spin_lock_irqsave(&r->lock, flags);
+	if (!hwc->channel_up) {
+		spin_unlock_irqrestore(&r->lock, flags);
+		err = -ENODEV;
+		goto out;
+	}
+	if (hwc->hwc_timeout == 0) {
+		spin_unlock_irqrestore(&r->lock, flags);
+		err = -ETIMEDOUT;
+		goto out;
+	}
 	reinit_completion(&ctx->comp_event);
 	ctx->output_buf = resp;
 	ctx->output_buflen = resp_len;
@@ -1013,9 +1291,9 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 			ctx->output_buf = NULL;
 			ctx->output_buflen = 0;
 			ctx->responded = true;
-			drop_resp = ctx->resp_pending;
-			ctx->resp_pending = false;
 		}
+		drop_resp = ctx->resp_pending;
+		ctx->resp_pending = false;
 		spin_unlock_irqrestore(&r->lock, flags);
 
 		if (drop_resp)
@@ -1032,9 +1310,15 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 		if (!ctx->responded) {
 			ctx->output_buf = NULL;
 			ctx->output_buflen = 0;
+			ctx->error = -ETIMEDOUT;
 			ctx->responded = true;
-			drop_resp = ctx->resp_pending;
-			ctx->resp_pending = false;
+			if (ctx->resp_pending)
+				hwc->abandoned_msgs++;
+			/* Reduce further waiting if HWC no response */
+			if (hwc->hwc_timeout > 1) {
+				WRITE_ONCE(hwc->hwc_timeout, 1);
+				mana_hwc_wake_slot_waiters_locked(hwc);
+			}
 			timed_out = true;
 		}
 		spin_unlock_irqrestore(&r->lock, flags);
@@ -1045,13 +1329,6 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 					"Command 0x%x timed out: %u ms\n",
 					command, timeout);
 
-			/* Reduce further waiting if HWC no response */
-			if (READ_ONCE(hwc->hwc_timeout) > 1)
-				WRITE_ONCE(hwc->hwc_timeout, 1);
-
-			if (drop_resp)
-				hwc_ctx_put(hwc, ctx);
-
 			err = -ETIMEDOUT;
 			goto out;
 		}
diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
index e17219a29fa5..c9f92ab2e352 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -569,6 +569,10 @@ struct gdma_context {
 
 	/* Bitmap tracks where MSI is allocated when it is not shared for EQs */
 	unsigned long *msi_bitmap;
+
+	/* Protect gc->hwc.driver_data and active HWC senders */
+	spinlock_t hwc_lock;
+	wait_queue_head_t hwc_drain_waitq;
 };
 
 static inline bool mana_gd_is_mana(struct gdma_dev *gd)
@@ -584,7 +588,11 @@ static inline bool mana_gd_is_hwc(struct gdma_dev *gd)
 u8 *mana_gd_get_wqe_ptr(const struct gdma_queue *wq, u32 wqe_offset);
 u32 mana_gd_wq_avail_space(struct gdma_queue *wq);
 
+struct hw_channel_context;
+
 int mana_gd_test_eq(struct gdma_context *gc, struct gdma_queue *eq);
+int mana_gd_test_eq_hwc(struct gdma_context *gc, struct gdma_queue *eq,
+			struct hw_channel_context *hwc);
 
 int mana_gd_create_hwc_queue(struct gdma_dev *gd,
 			     const struct gdma_queue_spec *spec,
diff --git a/include/net/mana/hw_channel.h b/include/net/mana/hw_channel.h
index d152d9a7040c..3afd742230cc 100644
--- a/include/net/mana/hw_channel.h
+++ b/include/net/mana/hw_channel.h
@@ -4,7 +4,9 @@
 #ifndef _HW_CHANNEL_H
 #define _HW_CHANNEL_H
 
+#include <linux/list.h>
 #include <linux/refcount.h>
+#include <linux/spinlock.h>
 
 #define DEFAULT_LOG2_THROTTLING_FOR_ERROR_EQ  4
 
@@ -165,6 +167,9 @@ struct hwc_wq {
 	struct hwc_dma_buf *msg_buf;
 	u16 queue_depth;
 
+	/* Serialize concurrent WQE posting */
+	spinlock_t lock;
+
 	struct hwc_cq *hwc_cq;
 };
 
@@ -173,7 +178,7 @@ struct hwc_caller_ctx {
 	void *output_buf;
 	u32 output_buflen;
 
-	u32 error; /* Linux error code */
+	int error; /* Linux error code */
 	u32 status_code;
 
 	refcount_t refcnt;
@@ -201,8 +206,11 @@ struct hw_channel_context {
 	struct hwc_wq *txq;
 	struct hwc_cq *cq;
 
-	struct semaphore sema;
 	struct gdma_resource inflight_msg_res;
+	struct list_head slot_waiters;
+	unsigned int active_senders;
+	u16 abandoned_msgs;
+	bool channel_up;
 
 	u32 dest_vrq_id;
 	u32 dest_vrcq_id;
@@ -218,5 +226,9 @@ void mana_hwc_destroy_channel(struct gdma_context *gc);
 
 int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 			  const void *req, u32 resp_len, void *resp);
+bool mana_hwc_cancel_timeout(struct gdma_context *gc);
+u32 mana_hwc_get_timeout(struct gdma_context *gc);
+void mana_hwc_set_timeout(struct gdma_context *gc, u32 timeout);
+u32 mana_hwc_get_max_req_size(struct gdma_context *gc);
 
 #endif /* _HW_CHANNEL_H */
-- 
2.43.0

