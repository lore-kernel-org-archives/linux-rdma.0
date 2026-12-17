Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518436;
	b=tzmMa99d1qBXTYNKU0JvVHRL6+Pxa9wSe3zgkGqzZGeYZy8qRRhbPHu0gH1CkStkgJXl
	 GZeDI9DGd5Ncn5x2Q4uTW53Y1egJWeQZ2AASi5iKm4cSbLRXRBdRLaIyEyxwJJ+h0Ivms
	 Uxi7X84PHos1OkGoFWaQxvkeXBKMchNJ2JHvwvA+QBRoyHlsKDC4E8cf6iMB3YbWfOCLq
	 CX9VEConEr87PTt/xfUPCjZcp4Dp+WMxdt5aHRb6lP2v+K9F9AlYlQAJPnf9/9Do3SebU
	 ZHPgvAIRV3DXmH+9Ka5wcKaLBYfhL9WqVOyJ/R1HTbaQYUHX/9Vnsjfc1fmWEzVtRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518436;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=GgsZEcXgyoWUFE0CrIGbTqxBB4lsY4VU6i38VK7zcVo=;
	b=ZvTx+EAblv+mfNdE8dpEK9gkIEr58aGNT5ucAEm12lHYiKkDEqBXNVG0wew1B3Cjr0gF
	 8LrabADsgYAxJlENJbYmMwegjJCiG+ugjMD0WZtLnOAYyNJzHInVByXnhAIcm4sjn+JFI
	 ExtGQM6zxJTMooxBJKSqhgdCRow9L+bkq2NpxuNcfyzXkPu3YY/EZ9hBgoYZ3OmYPDMsA
	 XfASITByCTfD7/tcOJdgQ/aWSjCXNo44q3dTvYRoA4YZjxtRPXzQbqXcUBR4COu1d0kN4
	 m95N5L9pw+VlXPJHZPKys+jzufnpSQDdoa6me891UK+Z/HnKqcK710cUAclQJlO1VLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=HibTnV1B;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81696606A68C;
	Thu, 17 Dec 2026 14:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81696606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=HibTnV1B
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8305F20B716D;
	Thu, 17 Dec 2026 06:40:31 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8305F20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797518432;
	bh=GgsZEcXgyoWUFE0CrIGbTqxBB4lsY4VU6i38VK7zcVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HibTnV1B7fTL/2RUr3bKQdWNaa7auA1Cfny2sf2qEy3rj+u3JdrLZBKYXZkWmXy5s
	 +Y5bUWfE6DIs5MD6H6xavgDosGX1/F+YIEs5DafeVrdDmcvd4rc3EjxDISKjoV//uB
	 weugtggCbE15j0xH3jIU6bgSwtIB/qo7dBGPVMZE=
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
Subject: [PATCH net-next v17 4/4] net: mana: add dynamic HWC queue depth with reinit path
Date: Thu, 17 Dec 2026 14:40:20 +0000
Message-ID: <hwc-v17.47d894491436d81db492091cf21791e8.4@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <hwc-v17.47d894491436d81db492091cf21791e8.0@linux.microsoft.com>
References: <hwc-v17.47d894491436d81db492091cf21791e8.0@linux.microsoft.com>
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

Currently the HWC always runs with a queue depth of 1 even when the PF
reports a larger queue depth during initialization.

Add a reinitialization path in mana_hwc_create_channel() so that after
bootstrapping at depth 1, if the PF reports a larger queue depth that
fits within the fixed 4 KiB descriptor rings (sized for worst-case
WQE/CQE/EQE slots) and matches the bootstrap message sizes, the driver
tears down the bootstrap queues, rebuilds the HWC at the reported depth,
validates the rebuilt init report, and tests the rebuilt channel before
publishing gc->hwc.driver_data. If the rebuild fails at any step,
restore the post-teardown bootstrap timeout and fall back to a tested
depth-1 bootstrap channel unless SMC teardown itself fails.

While adding multi-depth sizing and reinitialization, harden the
protocol and initialization boundaries exercised by the new path:

- Initialize EQ state before IRQ registration and defer HWC EQ IRQ
  registration until all HWC queues, buffers, and message limits are
  initialized, relying on mana_gd_deregister_eq_irq() to skip
  unregistering an unregistered EQ. Initialize hwc_init_eqe_comp once
  per context, rearm it with reinit_completion() before registering the
  EQ IRQ, and gate GDMA_EQE_HWC_INIT_* handling on hwc_init_in_progress
  so early or late init events cannot observe partial state or corrupt
  a live channel.
- Validate PF-supplied doorbell IDs with overflow-safe BAR0 bounds
  checks before storing them, read gdma_dev->doorbell with READ_ONCE()
  when ringing doorbells, fail initialization explicitly when no valid
  doorbell arrives, and guard mana_gd_ring_doorbell() against
  INVALID_DOORBELL so early or failed init cannot write out-of-bounds
  MMIO.
- Preserve the full 24-bit HWC_INIT_DATA_QUEUE_DEPTH value when checking
  whether the reported depth fits in the 4 KiB rings, and round HWC
  message DMA buffers up to a power of two as required by
  mana_gd_alloc_memory().
- Normalize omitted (zero) PF-reported message limits to the bootstrap
  sizes in mana_hwc_establish_channel() so bootstrap comparison, rebuild
  validation, and runtime enforcement use the same values. Track the VF
  receive (HWC_INIT_DATA_MAX_REQUEST) and send
  (HWC_INIT_DATA_MAX_RESPONSE) limits per the MANA HWC firmware init
  contract (matching mana_hwc_init_queues()), expose the effective TX
  limit through mana_hwc_get_max_req_size(), guard
  mana_ib_gd_create_dma_region() against PF-reported TX limits smaller
  than a single-page DMA region request, and reject oversized requests
  or responses with -EMSGSIZE before claiming a slot while preserving
  -ENODEV and -ETIMEDOUT precedence.

Signed-off-by: Long Li <longli@microsoft.com>
Signed-off-by: Wei Hu <weh@microsoft.com>
---
 drivers/infiniband/hw/mana/main.c             |   4 +
 .../net/ethernet/microsoft/mana/gdma_main.c   |  77 ++--
 .../net/ethernet/microsoft/mana/hw_channel.c  | 401 ++++++++++++++----
 include/net/mana/gdma.h                       |   2 +
 include/net/mana/hw_channel.h                 |   8 +-
 5 files changed, 387 insertions(+), 105 deletions(-)

diff --git a/drivers/infiniband/hw/mana/main.c b/drivers/infiniband/hw/mana/main.c
index 0a96458afce9..ce3c56fe513a 100644
--- a/drivers/infiniband/hw/mana/main.c
+++ b/drivers/infiniband/hw/mana/main.c
@@ -428,6 +428,10 @@ static int mana_ib_gd_create_dma_region(struct mana_ib_dev *dev, struct ib_umem
 	if (!max_req_msg_size)
 		return -ENODEV;
 
+	if (max_req_msg_size < struct_size(create_req, page_addr_list, 1) ||
+	    max_req_msg_size < struct_size(add_req, page_addr_list, 1))
+		return -EINVAL;
+
 	num_pages_total = ib_umem_num_dma_blocks(umem, page_sz);
 
 	max_pgs_create_cmd =
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index dac1ded811d1..396099d550c9 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
@@ -4,6 +4,7 @@
 #include <linux/bitfield.h>
 #include <linux/debugfs.h>
 #include <linux/module.h>
+#include <linux/overflow.h>
 #include <linux/sizes.h>
 #include <linux/utsname.h>
 #include <linux/version.h>
@@ -569,13 +570,31 @@ static int mana_gd_disable_queue(struct gdma_queue *queue)
 #define DOORBELL_OFFSET_EQ	0xFF8
 #define DOORBELL_OFFSET_DIM	0x820
 
+bool mana_gd_is_valid_doorbell(struct gdma_context *gc, u32 db_id)
+{
+	u64 db_end;
+
+	if (db_id == INVALID_DOORBELL || !gc->db_page_size ||
+	    gc->db_page_off >= gc->bar0_size)
+		return false;
+
+	if (check_mul_overflow(gc->db_page_size, (u64)db_id + 1, &db_end))
+		return false;
+
+	return db_end <= gc->bar0_size - gc->db_page_off;
+}
+
 static void mana_gd_ring_doorbell(struct gdma_context *gc, u32 db_index,
 				  enum gdma_queue_type q_type, u32 qid,
 				  u32 tail_ptr, u8 num_req, u8 client_offset)
 {
-	void __iomem *addr = gc->db_page_base + gc->db_page_size * db_index;
 	union gdma_doorbell_entry e = {};
+	void __iomem *addr;
 
+	if (unlikely(db_index == INVALID_DOORBELL))
+		return;
+
+	addr = gc->db_page_base + gc->db_page_size * db_index;
 	addr += client_offset;
 
 	switch (q_type) {
@@ -636,16 +655,18 @@ void mana_gd_wq_ring_doorbell(struct gdma_context *gc, struct gdma_queue *queue)
 	/* Hardware Spec specifies that software client should set 0 for
 	 * wqe_cnt for Receive Queues. This value is not used in Send Queues.
 	 */
-	mana_gd_ring_doorbell(gc, queue->gdma_dev->doorbell, queue->type,
-			      queue->id, queue->head * GDMA_WQE_BU_SIZE, 0, 0);
+	mana_gd_ring_doorbell(gc, READ_ONCE(queue->gdma_dev->doorbell),
+			      queue->type, queue->id,
+			      queue->head * GDMA_WQE_BU_SIZE, 0, 0);
 }
 EXPORT_SYMBOL_NS(mana_gd_wq_ring_doorbell, "NET_MANA");
 
 void mana_gd_wq_ring_doorbell_ext(struct gdma_context *gc, struct gdma_queue *queue,
 				  u32 tail_ptr, u8 wqe_cnt, u8 client_offset)
 {
-	mana_gd_ring_doorbell(gc, queue->gdma_dev->doorbell, queue->type,
-			      queue->id, tail_ptr, wqe_cnt, client_offset);
+	mana_gd_ring_doorbell(gc, READ_ONCE(queue->gdma_dev->doorbell),
+			      queue->type, queue->id, tail_ptr, wqe_cnt,
+			      client_offset);
 }
 EXPORT_SYMBOL_NS(mana_gd_wq_ring_doorbell_ext, "NET_MANA");
 
@@ -657,8 +678,8 @@ void mana_gd_ring_cq(struct gdma_queue *cq, u8 arm_bit)
 
 	u32 head = cq->head % (num_cqe << GDMA_CQE_OWNER_BITS);
 
-	mana_gd_ring_doorbell(gc, cq->gdma_dev->doorbell, cq->type, cq->id,
-			      head, arm_bit, 0);
+	mana_gd_ring_doorbell(gc, READ_ONCE(cq->gdma_dev->doorbell), cq->type,
+			      cq->id, head, arm_bit, 0);
 }
 EXPORT_SYMBOL_NS(mana_gd_ring_cq, "NET_MANA");
 
@@ -679,8 +700,8 @@ void mana_gd_ring_dim(struct gdma_queue *cq, u32 mod_usec, bool mod_usec_vld,
 	if (mod_usec_vld)
 		dim_val |= MANA_INTR_MODR_USEC_VLD;
 
-	mana_gd_ring_doorbell(gc, cq->gdma_dev->doorbell, GDMA_DIM, cq->id,
-			      dim_val, mod_comps_vld, 0);
+	mana_gd_ring_doorbell(gc, READ_ONCE(cq->gdma_dev->doorbell), GDMA_DIM,
+			      cq->id, dim_val, mod_comps_vld, 0);
 }
 EXPORT_SYMBOL_NS(mana_gd_ring_dim, "NET_MANA");
 
@@ -947,24 +968,21 @@ void mana_gd_process_eq_events(void *arg)
 
 	head = eq->head % (num_eqe << GDMA_EQE_OWNER_BITS);
 
-	mana_gd_ring_doorbell(gc, eq->gdma_dev->doorbell, eq->type, eq->id,
-			      head, SET_ARM_BIT, 0);
+	mana_gd_ring_doorbell(gc, READ_ONCE(eq->gdma_dev->doorbell), eq->type,
+			      eq->id, head, SET_ARM_BIT, 0);
 }
 
-static int mana_gd_register_irq(struct gdma_queue *queue,
-				const struct gdma_queue_spec *spec)
+int mana_gd_register_eq_irq(struct gdma_queue *queue, unsigned int msi_index)
 {
 	struct gdma_dev *gd = queue->gdma_dev;
 	struct gdma_irq_context *gic;
 	struct gdma_context *gc;
-	unsigned int msi_index;
 	unsigned long flags;
 	struct device *dev;
-	int err = 0;
+	int err;
 
 	gc = gd->gdma_context;
 	dev = gc->dev;
-	msi_index = spec->eq.msix_index;
 
 	if (msi_index >= gc->num_msix_usable) {
 		err = -ENOSPC;
@@ -974,15 +992,14 @@ static int mana_gd_register_irq(struct gdma_queue *queue,
 		return err;
 	}
 
-	queue->eq.msix_index = msi_index;
-	/* The caller acquired a GIC reference via mana_gd_get_gic().
-	 * That refcount prevents mana_gd_put_gic() from erasing this
-	 * irq_contexts entry concurrently.
+	/* MSI-X 0 is held for the device lifetime; other callers hold a GIC
+	 * reference via mana_gd_get_gic() preventing concurrent erasure.
 	 */
 	gic = xa_load(&gc->irq_contexts, msi_index);
 	if (WARN_ON(!gic))
 		return -EINVAL;
 
+	queue->eq.msix_index = msi_index;
 	spin_lock_irqsave(&gic->lock, flags);
 	list_add_rcu(&queue->entry, &gic->eq_list);
 	spin_unlock_irqrestore(&gic->lock, flags);
@@ -1137,18 +1154,18 @@ static int mana_gd_create_eq(struct gdma_dev *gd,
 		return -EINVAL;
 	}
 
-	err = mana_gd_register_irq(queue, spec);
-	if (err) {
-		dev_err(dev, "Failed to register irq: %d\n", err);
-		return err;
-	}
-
 	queue->eq.callback = spec->eq.callback;
 	queue->eq.context = spec->eq.context;
 	queue->head |= INITIALIZED_OWNER_BIT(log2_num_entries);
 	queue->eq.log2_throttle_limit = spec->eq.log2_throttle_limit ?: 1;
 
 	if (create_hwq) {
+		err = mana_gd_register_eq_irq(queue, spec->eq.msix_index);
+		if (err) {
+			dev_err(dev, "Failed to register irq: %d\n", err);
+			return err;
+		}
+
 		err = mana_gd_create_hw_eq(gc, queue);
 		if (err)
 			goto out;
@@ -1607,13 +1624,7 @@ int mana_gd_register_device(struct gdma_dev *gd)
 		return err ? err : -EPROTO;
 	}
 
-	/* Validate that doorbell page for db_id is within the BAR0 region.
-	 * In mana_gd_ring_doorbell(), the address is calculated as:
-	 *   addr = db_page_base + db_page_size * db_id
-	 *        = (bar0_va + db_page_off) + (db_page_size * db_id)
-	 * So we need: db_page_off + db_page_size * (db_id + 1) <= bar0_size
-	 */
-	if (gc->db_page_off + gc->db_page_size * ((u64)resp.db_id + 1) > gc->bar0_size) {
+	if (!mana_gd_is_valid_doorbell(gc, resp.db_id)) {
 		dev_err(gc->dev, "Doorbell ID %u out of range\n", resp.db_id);
 		return -EPROTO;
 	}
diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index f4ef75a1eb37..16927aa978bb 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -1,13 +1,16 @@
 // SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
 /* Copyright (c) 2021, Microsoft Corporation. */
 
-#include <net/mana/gdma.h>
-#include <net/mana/mana.h>
-#include <net/mana/hw_channel.h>
 #include <linux/export.h>
+#include <linux/minmax.h>
 #include <linux/sched.h>
+#include <linux/sizes.h>
 #include <linux/vmalloc.h>
 
+#include <net/mana/gdma.h>
+#include <net/mana/mana.h>
+#include <net/mana/hw_channel.h>
+
 struct hwc_slot_waiter {
 	struct list_head list;
 	struct task_struct *task;
@@ -73,12 +76,29 @@ static void mana_hwc_release_slot_locked(struct hw_channel_context *hwc,
 	bitmap_clear(r->map, msg_id, 1);
 }
 
-static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
+static u32 mana_hwc_tx_msg_limit(const struct hw_channel_context *hwc)
+{
+	/* Per the MANA HWC firmware init contract (matching
+	 * mana_hwc_init_queues()), HWC_INIT_DATA_MAX_RESPONSE reports the VF
+	 * send (SQ) buffer limit and HWC_INIT_DATA_MAX_REQUEST reports the VF
+	 * receive (RQ) buffer limit.
+	 */
+	return min(hwc->tx_msg_size_limit, hwc->max_resp_msg_size);
+}
+
+static u32 mana_hwc_rx_msg_limit(const struct hw_channel_context *hwc)
+{
+	return min(hwc->rx_msg_size_limit, hwc->max_req_msg_size);
+}
+
+static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u32 req_len,
+				  u32 resp_len, u16 *msg_id)
 {
 	struct gdma_resource *r = &hwc->inflight_msg_res;
 	struct hwc_slot_waiter waiter;
 	unsigned long rem = 0, flags;
 	bool timed_wait = false;
+	u32 tx_limit, rx_limit;
 	u32 index;
 	int err;
 
@@ -94,6 +114,16 @@ static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
 		goto unlock;
 	}
 
+	tx_limit = mana_hwc_tx_msg_limit(hwc);
+	rx_limit = mana_hwc_rx_msg_limit(hwc);
+	if (req_len > tx_limit || resp_len > rx_limit) {
+		spin_unlock_irqrestore(&r->lock, flags);
+		dev_err(hwc->dev,
+			"HWC: message sizes req=%u/%u resp=%u/%u exceed limits\n",
+			req_len, tx_limit, resp_len, rx_limit);
+		return -EMSGSIZE;
+	}
+
 	if (list_empty(&hwc->slot_waiters)) {
 		index = find_first_zero_bit(r->map, r->size);
 		if (index < r->size) {
@@ -304,12 +334,28 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 
 	switch (event->type) {
 	case GDMA_EQE_HWC_INIT_EQ_ID_DB:
+		if (!READ_ONCE(hwc->hwc_init_in_progress))
+			break;
+
 		eq_db.as_uint32 = event->details[0];
+		if (!mana_gd_is_valid_doorbell(gd->gdma_context,
+					       eq_db.doorbell)) {
+			dev_err(hwc->dev, "HWC: invalid doorbell ID %u\n",
+				eq_db.doorbell);
+			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
+			WRITE_ONCE(hwc->hwc_init_in_progress, false);
+			complete(&hwc->hwc_init_eqe_comp);
+			break;
+		}
+
 		hwc->cq->gdma_eq->id = eq_db.eq_id;
-		gd->doorbell = eq_db.doorbell;
+		WRITE_ONCE(gd->doorbell, eq_db.doorbell);
 		break;
 
 	case GDMA_EQE_HWC_INIT_DATA:
+		if (!READ_ONCE(hwc->hwc_init_in_progress))
+			break;
+
 		type_data.as_uint32 = event->details[0];
 		type = type_data.type;
 		val = type_data.value;
@@ -328,7 +374,8 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 			break;
 
 		case HWC_INIT_DATA_QUEUE_DEPTH:
-			WRITE_ONCE(hwc->hwc_init_q_depth_max, (u16)val);
+			/* Keep the 24-bit value for ring-capacity checks. */
+			WRITE_ONCE(hwc->hwc_init_q_depth_max, val);
 			break;
 
 		case HWC_INIT_DATA_MAX_REQUEST:
@@ -364,6 +411,15 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 		break;
 
 	case GDMA_EQE_HWC_INIT_DONE:
+		if (!READ_ONCE(hwc->hwc_init_in_progress))
+			break;
+
+		if (READ_ONCE(gd->doorbell) == INVALID_DOORBELL) {
+			dev_err(hwc->dev,
+				"HWC: init completed without a valid doorbell\n");
+			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
+		}
+		WRITE_ONCE(hwc->hwc_init_in_progress, false);
 		complete(&hwc->hwc_init_eqe_comp);
 		break;
 
@@ -538,7 +594,6 @@ static int mana_hwc_create_gdma_eq(struct hw_channel_context *hwc,
 	spec.eq.context = ctx;
 	spec.eq.callback = cb;
 	spec.eq.log2_throttle_limit = DEFAULT_LOG2_THROTTLING_FOR_ERROR_EQ;
-	spec.eq.msix_index = 0;
 
 	return mana_gd_create_hwc_queue(hwc->gdma_dev, &spec, queue);
 }
@@ -660,23 +715,30 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
 	struct hwc_dma_buf *dma_buf;
 	struct gdma_mem_info *gmi;
 	void *virt_addr;
+	u64 raw_size;
 	u32 buf_size;
 	u8 *base_pa;
 	int err;
 	u16 i;
 
+	raw_size = MANA_PAGE_ALIGN((u64)q_depth * max_msg_size);
+	if (!raw_size || raw_size > BIT_ULL(31))
+		return -EINVAL;
+
+	/* mana_gd_alloc_memory() requires a power-of-two length. */
+	buf_size = roundup_pow_of_two((u32)raw_size);
+
 	dma_buf = kzalloc_flex(*dma_buf, reqs, q_depth);
 	if (!dma_buf)
 		return -ENOMEM;
 
 	dma_buf->num_reqs = q_depth;
 
-	buf_size = MANA_PAGE_ALIGN(q_depth * max_msg_size);
-
 	gmi = &dma_buf->mem_info;
 	err = mana_gd_alloc_memory(gc, buf_size, gmi, false);
 	if (err) {
-		dev_err(hwc->dev, "Failed to allocate DMA buffer size: %u, err %d\n",
+		dev_err(hwc->dev,
+			"Failed to allocate DMA buffer size: %u, err %d\n",
 			buf_size, err);
 		goto out;
 	}
@@ -685,10 +747,12 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
 	base_pa = (u8 *)dma_buf->mem_info.dma_handle;
 
 	for (i = 0; i < q_depth; i++) {
+		size_t off = (size_t)i * max_msg_size;
+
 		hwc_wr = &dma_buf->reqs[i];
 
-		hwc_wr->buf_va = virt_addr + i * max_msg_size;
-		hwc_wr->buf_sge_addr = base_pa + i * max_msg_size;
+		hwc_wr->buf_va = virt_addr + off;
+		hwc_wr->buf_sge_addr = base_pa + off;
 
 		hwc_wr->buf_len = max_msg_size;
 	}
@@ -852,17 +916,35 @@ static int mana_hwc_init_inflight_msg(struct hw_channel_context *hwc,
 	return 0;
 }
 
-static int mana_hwc_test_channel(struct hw_channel_context *hwc, u16 q_depth,
-				 u32 max_req_msg_size, u32 max_resp_msg_size)
+struct mana_hwc_init_report {
+	u32 queue_depth;
+	u32 max_req_msg_size;
+	u32 max_resp_msg_size;
+};
+
+static void mana_hwc_normalize_report(struct mana_hwc_init_report *report)
+{
+	/* Per the MANA HWC firmware init contract (matching
+	 * mana_hwc_init_queues()), HWC_INIT_DATA_MAX_REQUEST carries the VF
+	 * receive (RQ) limit and HWC_INIT_DATA_MAX_RESPONSE carries the VF
+	 * send (SQ) limit. Default omitted (zero) limits to bootstrap sizes.
+	 */
+	if (!report->max_req_msg_size)
+		report->max_req_msg_size = HW_CHANNEL_MAX_REQUEST_SIZE;
+	if (!report->max_resp_msg_size)
+		report->max_resp_msg_size = HW_CHANNEL_MAX_RESPONSE_SIZE;
+}
+
+static int mana_hwc_test_channel(struct hw_channel_context *hwc)
 {
 	struct gdma_context *gc = hwc->gdma_dev->gdma_context;
 	struct hwc_wq *hwc_rxq = hwc->rxq;
 	struct hwc_work_request *req;
 	int err;
-	int i;
+	u16 i;
 
 	/* Post all WQEs on the RQ */
-	for (i = 0; i < q_depth; i++) {
+	for (i = 0; i < hwc->num_inflight_msg; i++) {
 		req = &hwc_rxq->msg_buf->reqs[i];
 		err = mana_hwc_post_rx_wqe(hwc_rxq, req);
 		if (err)
@@ -874,8 +956,7 @@ static int mana_hwc_test_channel(struct hw_channel_context *hwc, u16 q_depth,
 
 static int mana_hwc_establish_channel(struct gdma_context *gc,
 				      struct hw_channel_context *hwc,
-				      u16 *q_depth, u32 *max_req_msg_size,
-				      u32 *max_resp_msg_size)
+				      struct mana_hwc_init_report *report)
 {
 	struct gdma_queue *rq = hwc->rxq->gdma_wq;
 	struct gdma_queue *sq = hwc->txq->gdma_wq;
@@ -885,28 +966,32 @@ static int mana_hwc_establish_channel(struct gdma_context *gc,
 	u32 max_num_cqs, cq_id;
 	int err;
 
-	WRITE_ONCE(hwc->hwc_init_q_depth_max, 0);
-	WRITE_ONCE(hwc->hwc_init_max_req_msg_size, 0);
-	WRITE_ONCE(hwc->hwc_init_max_resp_msg_size, 0);
-	WRITE_ONCE(hwc->hwc_init_max_num_cqs, 0);
-	WRITE_ONCE(hwc->hwc_init_cq_id, 0);
-	init_completion(&hwc->hwc_init_eqe_comp);
-
 	err = mana_smc_setup_hwc(&gc->shm_channel, false,
 				 eq->mem_info.dma_handle,
 				 cq->mem_info.dma_handle,
 				 rq->mem_info.dma_handle,
 				 sq->mem_info.dma_handle,
 				 eq->eq.msix_index, &hwc->setup_active);
-	if (err)
+	if (err) {
+		WRITE_ONCE(hwc->hwc_init_in_progress, false);
 		return err;
+	}
 
-	if (!wait_for_completion_timeout(&hwc->hwc_init_eqe_comp, 60 * HZ))
+	if (!wait_for_completion_timeout(&hwc->hwc_init_eqe_comp, 60 * HZ)) {
+		WRITE_ONCE(hwc->hwc_init_in_progress, false);
 		return -ETIMEDOUT;
+	}
 
-	*q_depth = READ_ONCE(hwc->hwc_init_q_depth_max);
-	*max_req_msg_size = READ_ONCE(hwc->hwc_init_max_req_msg_size);
-	*max_resp_msg_size = READ_ONCE(hwc->hwc_init_max_resp_msg_size);
+	WRITE_ONCE(hwc->hwc_init_in_progress, false);
+
+	err = READ_ONCE(hwc->hwc_init_error);
+	if (err)
+		return err;
+
+	report->queue_depth = READ_ONCE(hwc->hwc_init_q_depth_max);
+	report->max_req_msg_size = READ_ONCE(hwc->hwc_init_max_req_msg_size);
+	report->max_resp_msg_size = READ_ONCE(hwc->hwc_init_max_resp_msg_size);
+	mana_hwc_normalize_report(report);
 
 	/* Snapshot the device-reported values once so cq_table allocation,
 	 * bounds checks, and publication stay consistent.
@@ -937,6 +1022,9 @@ static int mana_hwc_init_queues(struct hw_channel_context *hwc, u16 q_depth,
 {
 	int err;
 
+	if (!q_depth || q_depth > U16_MAX / 2)
+		return -EINVAL;
+
 	err = mana_hwc_init_inflight_msg(hwc, q_depth);
 	if (err)
 		return err;
@@ -968,10 +1056,20 @@ static int mana_hwc_init_queues(struct hw_channel_context *hwc, u16 q_depth,
 	}
 
 	hwc->max_req_msg_size = max_req_msg_size;
+	hwc->max_resp_msg_size = max_resp_msg_size;
+
+	/* Register the HWC EQ IRQ only after all HWC queues and limits are
+	 * initialized so early interrupts cannot observe partial state.
+	 */
+	err = mana_gd_register_eq_irq(hwc->cq->gdma_eq, 0);
+	if (err) {
+		dev_err(hwc->dev, "Failed to register HWC EQ irq: %d\n", err);
+		goto out;
+	}
 
 	return 0;
 out:
-	/* mana_hwc_create_channel() will do the cleanup.*/
+	/* The setup path tears down any partially initialized queues. */
 	return err;
 }
 
@@ -1004,12 +1102,14 @@ static void mana_hwc_stop_channel(struct hw_channel_context *hwc)
 	spin_unlock_irqrestore(&r->lock, flags);
 }
 
-static void mana_hwc_teardown_channel(struct gdma_context *gc,
-				      struct hw_channel_context *hwc)
+static int mana_hwc_teardown_queues(struct gdma_context *gc,
+				    struct hw_channel_context *hwc)
 {
 	struct gdma_queue **cq_table;
 	bool synced = false;
-	int err;
+	int err = 0;
+
+	WRITE_ONCE(hwc->hwc_init_in_progress, false);
 
 	if (hwc->setup_active) {
 		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
@@ -1060,23 +1160,209 @@ static void mana_hwc_teardown_channel(struct gdma_context *gc,
 	mana_gd_free_res_map(&hwc->inflight_msg_res);
 
 	hwc->num_inflight_msg = 0;
+	hwc->abandoned_msgs = 0;
+	hwc->channel_up = false;
+	hwc->max_req_msg_size = 0;
+	hwc->max_resp_msg_size = 0;
+	hwc->rx_msg_size_limit = 0;
+	hwc->tx_msg_size_limit = 0;
 
-	hwc->gdma_dev->doorbell = INVALID_DOORBELL;
+	WRITE_ONCE(hwc->gdma_dev->doorbell, INVALID_DOORBELL);
 	hwc->gdma_dev->pdid = INVALID_PDID;
+	hwc->dest_vrq_id = 0;
+	hwc->dest_vrcq_id = 0;
 
-	hwc->hwc_timeout = 0;
+	return err;
+}
 
+static void mana_hwc_teardown_channel(struct gdma_context *gc,
+				      struct hw_channel_context *hwc)
+{
+	mana_hwc_teardown_queues(gc, hwc);
+	hwc->hwc_timeout = 0;
 	kfree(hwc);
 	gc->hwc.gdma_context = NULL;
 }
 
+static bool mana_hwc_depth_fits(u32 depth)
+{
+	/* ESTABLISH_HWC passes ring base addresses without sizes, so every HWC
+	 * descriptor ring must remain within its fixed 4 KiB wrap point when
+	 * sized with worst-case WQE/CQE/EQE slots.
+	 */
+	return depth > 0 &&
+	       depth <= SZ_4K / GDMA_MAX_SQE_SIZE &&
+	       depth <= SZ_4K / GDMA_MAX_RQE_SIZE &&
+	       depth <= SZ_4K / (2 * GDMA_CQE_SIZE) &&
+	       depth <= SZ_4K / (2 * GDMA_EQE_SIZE);
+}
+
+static int mana_hwc_build_channel(struct gdma_context *gc,
+				  struct hw_channel_context *hwc, u16 q_depth,
+				  struct mana_hwc_init_report *report)
+{
+	int err;
+
+	/* Reset init state and rearm completion before registering EQ IRQ. */
+	WRITE_ONCE(hwc->hwc_init_q_depth_max, 0);
+	WRITE_ONCE(hwc->hwc_init_max_req_msg_size, 0);
+	WRITE_ONCE(hwc->hwc_init_max_resp_msg_size, 0);
+	WRITE_ONCE(hwc->hwc_init_max_num_cqs, 0);
+	WRITE_ONCE(hwc->hwc_init_cq_id, 0);
+	WRITE_ONCE(hwc->hwc_init_error, 0);
+	WRITE_ONCE(hwc->gdma_dev->doorbell, INVALID_DOORBELL);
+	hwc->gdma_dev->pdid = INVALID_PDID;
+	hwc->dest_vrq_id = 0;
+	hwc->dest_vrcq_id = 0;
+	reinit_completion(&hwc->hwc_init_eqe_comp);
+	WRITE_ONCE(hwc->hwc_init_in_progress, true);
+
+	err = mana_hwc_init_queues(hwc, q_depth, HW_CHANNEL_MAX_REQUEST_SIZE,
+				   HW_CHANNEL_MAX_RESPONSE_SIZE);
+	if (err) {
+		WRITE_ONCE(hwc->hwc_init_in_progress, false);
+		dev_err(hwc->dev, "Failed to initialize HWC depth %u: %d\n",
+			q_depth, err);
+		return err;
+	}
+
+	err = mana_hwc_establish_channel(gc, hwc, report);
+	if (err)
+		dev_err(hwc->dev, "Failed to establish HWC depth %u: %d\n",
+			q_depth, err);
+
+	return err;
+}
+
+static int mana_hwc_finish_channel(struct hw_channel_context *hwc,
+				   const struct mana_hwc_init_report *report)
+{
+	int err;
+
+	hwc->rx_msg_size_limit = report->max_req_msg_size;
+	hwc->tx_msg_size_limit = report->max_resp_msg_size;
+
+	err = mana_hwc_test_channel(hwc);
+	if (err)
+		dev_err(hwc->dev, "Failed to test HWC: %d\n", err);
+
+	return err;
+}
+
+static int
+mana_hwc_validate_rebuild_report(struct hw_channel_context *hwc,
+				 const struct mana_hwc_init_report *report,
+				 u16 expected_depth)
+{
+	if (report->queue_depth != expected_depth) {
+		dev_err(hwc->dev, "HWC: rebuilt depth %u, expected %u\n",
+			report->queue_depth, expected_depth);
+		return -EPROTO;
+	}
+
+	if (report->max_req_msg_size != HW_CHANNEL_MAX_REQUEST_SIZE ||
+	    report->max_resp_msg_size != HW_CHANNEL_MAX_RESPONSE_SIZE) {
+		dev_err(hwc->dev,
+			"HWC: rebuilt maxima req=%u resp=%u, expected %u/%u\n",
+			report->max_req_msg_size, report->max_resp_msg_size,
+			HW_CHANNEL_MAX_REQUEST_SIZE,
+			HW_CHANNEL_MAX_RESPONSE_SIZE);
+		return -EPROTO;
+	}
+
+	return 0;
+}
+
+static int mana_hwc_rebuild_channel(struct gdma_context *gc,
+				    struct hw_channel_context *hwc,
+				    u16 q_depth,
+				    struct mana_hwc_init_report *report)
+{
+	u32 saved_timeout;
+	int cleanup_err;
+	int err;
+
+	err = mana_hwc_teardown_queues(gc, hwc);
+	if (err)
+		return err;
+
+	/* Snapshot the bootstrap timeout after fencing the bootstrap EQ so a
+	 * late HWC_DATA_CFG_HWC_TIMEOUT update is not lost on fallback.
+	 */
+	saved_timeout = READ_ONCE(hwc->hwc_timeout);
+
+	err = mana_hwc_build_channel(gc, hwc, q_depth, report);
+	if (!err)
+		err = mana_hwc_validate_rebuild_report(hwc, report, q_depth);
+	if (!err)
+		err = mana_hwc_finish_channel(hwc, report);
+	if (!err)
+		return 0;
+
+	dev_warn(hwc->dev,
+		 "HWC depth %u rebuild failed (%d), restoring bootstrap\n",
+		 q_depth, err);
+
+	cleanup_err = mana_hwc_teardown_queues(gc, hwc);
+	if (cleanup_err)
+		return cleanup_err;
+
+	/* Restore the pre-rebuild timeout after fencing the failed EQ so a
+	 * timed-out rebuild test cannot leave the bootstrap fallback at 1 ms.
+	 */
+	WRITE_ONCE(hwc->hwc_timeout, saved_timeout);
+
+	err = mana_hwc_build_channel(gc, hwc,
+				     HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
+				     report);
+	if (err)
+		return err;
+
+	return mana_hwc_finish_channel(hwc, report);
+}
+
+static int mana_hwc_prepare_channel(struct gdma_context *gc,
+				    struct hw_channel_context *hwc)
+{
+	struct mana_hwc_init_report report = {};
+	int err;
+
+	err = mana_hwc_build_channel(gc, hwc,
+				     HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
+				     &report);
+	if (err)
+		return err;
+
+	if (report.queue_depth > HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH) {
+		if (!mana_hwc_depth_fits(report.queue_depth)) {
+			dev_warn(hwc->dev,
+				 "HWC depth %u exceeds ring capacity, keeping bootstrap\n",
+				 report.queue_depth);
+		} else if (report.max_req_msg_size !=
+			   HW_CHANNEL_MAX_REQUEST_SIZE ||
+			   report.max_resp_msg_size !=
+			   HW_CHANNEL_MAX_RESPONSE_SIZE) {
+			dev_warn(hwc->dev,
+				 "HWC maxima req=%u resp=%u differ from bootstrap %u/%u, keeping bootstrap\n",
+				 report.max_req_msg_size,
+				 report.max_resp_msg_size,
+				 HW_CHANNEL_MAX_REQUEST_SIZE,
+				 HW_CHANNEL_MAX_RESPONSE_SIZE);
+		} else {
+			return mana_hwc_rebuild_channel(gc, hwc,
+							report.queue_depth,
+							&report);
+		}
+	}
+
+	return mana_hwc_finish_channel(hwc, &report);
+}
+
 int mana_hwc_create_channel(struct gdma_context *gc)
 {
-	u32 max_req_msg_size, max_resp_msg_size;
 	struct gdma_dev *gd = &gc->hwc;
 	struct hw_channel_context *hwc;
 	unsigned long flags;
-	u16 q_depth_max;
 	int err;
 
 	hwc = kzalloc_obj(*hwc);
@@ -1084,6 +1370,7 @@ int mana_hwc_create_channel(struct gdma_context *gc)
 		return -ENOMEM;
 
 	INIT_LIST_HEAD(&hwc->slot_waiters);
+	init_completion(&hwc->hwc_init_eqe_comp);
 	gd->gdma_context = gc;
 	hwc->gdma_dev = gd;
 	hwc->dev = gc->dev;
@@ -1094,32 +1381,11 @@ int mana_hwc_create_channel(struct gdma_context *gc)
 	gd->dev_id.type = GDMA_DEVICE_HWC;
 
 	gd->pdid = INVALID_PDID;
-	gd->doorbell = INVALID_DOORBELL;
-
-	/* mana_hwc_init_queues() only creates the required data structures,
-	 * and doesn't touch the HWC device.
-	 */
-	err = mana_hwc_init_queues(hwc, HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
-				   HW_CHANNEL_MAX_REQUEST_SIZE,
-				   HW_CHANNEL_MAX_RESPONSE_SIZE);
-	if (err) {
-		dev_err(hwc->dev, "Failed to initialize HWC: %d\n", err);
-		goto out;
-	}
-
-	err = mana_hwc_establish_channel(gc, hwc, &q_depth_max,
-					 &max_req_msg_size, &max_resp_msg_size);
-	if (err) {
-		dev_err(hwc->dev, "Failed to establish HWC: %d\n", err);
-		goto out;
-	}
+	WRITE_ONCE(gd->doorbell, INVALID_DOORBELL);
 
-	err = mana_hwc_test_channel(hwc, HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
-				    max_req_msg_size, max_resp_msg_size);
-	if (err) {
-		dev_err(hwc->dev, "Failed to test HWC: %d\n", err);
+	err = mana_hwc_prepare_channel(gc, hwc);
+	if (err)
 		goto out;
-	}
 
 	spin_lock_irqsave(&gc->hwc_lock, flags);
 	gd->driver_data = hwc;
@@ -1229,7 +1495,7 @@ u32 mana_hwc_get_max_req_size(struct gdma_context *gc)
 	spin_lock_irqsave(&gc->hwc_lock, flags);
 	hwc = gc->hwc.driver_data;
 	if (hwc)
-		max_req_size = hwc->max_req_msg_size;
+		max_req_size = mana_hwc_tx_msg_limit(hwc);
 	spin_unlock_irqrestore(&gc->hwc_lock, flags);
 
 	return max_req_size;
@@ -1253,20 +1519,13 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 	u16 msg_id;
 	int err;
 
-	err = mana_hwc_get_msg_index(hwc, &msg_id);
+	err = mana_hwc_get_msg_index(hwc, req_len, resp_len, &msg_id);
 	if (err)
 		return err;
 
 	ctx = hwc->caller_ctx + msg_id;
 	tx_wr = &txq->msg_buf->reqs[msg_id];
 
-	if (req_len > tx_wr->buf_len) {
-		dev_err(hwc->dev, "HWC: req msg size: %d > %d\n", req_len,
-			tx_wr->buf_len);
-		err = -EINVAL;
-		goto out;
-	}
-
 	req_msg = (struct gdma_req_hdr *)tx_wr->buf_va;
 	if (req)
 		memcpy(req_msg, req, req_len);
diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
index e644e3d5134f..c21b51c2c1f4 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -597,6 +597,7 @@ int mana_gd_test_eq_hwc(struct gdma_context *gc, struct gdma_queue *eq,
 int mana_gd_create_hwc_queue(struct gdma_dev *gd,
 			     const struct gdma_queue_spec *spec,
 			     struct gdma_queue **queue_ptr);
+int mana_gd_register_eq_irq(struct gdma_queue *queue, unsigned int msi_index);
 
 int mana_gd_create_mana_eq(struct gdma_dev *gd,
 			   const struct gdma_queue_spec *spec,
@@ -1192,6 +1193,7 @@ int mana_gd_post_and_ring(struct gdma_queue *queue,
 int mana_gd_alloc_res_map(u32 res_avail, struct gdma_resource *r);
 void mana_gd_free_res_map(struct gdma_resource *r);
 
+bool mana_gd_is_valid_doorbell(struct gdma_context *gc, u32 db_id);
 void mana_gd_wq_ring_doorbell(struct gdma_context *gc,
 			      struct gdma_queue *queue);
 void mana_gd_wq_ring_doorbell_ext(struct gdma_context *gc, struct gdma_queue *queue,
diff --git a/include/net/mana/hw_channel.h b/include/net/mana/hw_channel.h
index 791832c190b3..2b07d9497e71 100644
--- a/include/net/mana/hw_channel.h
+++ b/include/net/mana/hw_channel.h
@@ -193,13 +193,19 @@ struct hw_channel_context {
 
 	u16 num_inflight_msg;
 	u32 max_req_msg_size;
+	u32 max_resp_msg_size;
+	/* Reported limits for VF receive (RQ) and send (SQ) directions. */
+	u32 rx_msg_size_limit;
+	u32 tx_msg_size_limit;
 
-	u16 hwc_init_q_depth_max;
+	u32 hwc_init_q_depth_max;
 	u32 hwc_init_max_req_msg_size;
 	u32 hwc_init_max_resp_msg_size;
 	u32 hwc_init_max_num_cqs;
 	u32 hwc_init_cq_id;
 
+	int hwc_init_error;
+	bool hwc_init_in_progress;
 	struct completion hwc_init_eqe_comp;
 
 	struct hwc_wq *rxq;
-- 
2.43.0

