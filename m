Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171662;
	b=hkT48LxSsUXsotec18MqfFJsoZ0E+vLjUuRJRdOoeihxEQthsNFJ3yVT9d9j96wfGSaQ
	 x2khl7J+iPciq9CQCSZCsSgNHwZELvOj5iCDZRYjtLQzrMlKAmykGH048sS+InxabMi6S
	 qnT3RTYU3hB2eRfIKINhUKCcBpO7CM9JQWWb452q+oDsSToP2VfbJV7a0TFX5kgc5chMi
	 0tcm/lEmsIyFdwPle7iPpfg1l6xx8k6uyjNI0HTzwHNl3M0K4iXQBoDkcaXXGWBWGOdvV
	 qV8osdS4p86J7NTxZB76Rt9BOctnIRQkC8jGVz+sAnKZl8vm2gFrKyUPiPBn/lNjUsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171662;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=uuAuoF4+igEB4dvWt2Hx49D/m6l2fks94pHcrvtliio=;
	b=rQw932IkSo3iDZXPXNJWPp/nDcotiHD+ebhuQ/4wgRnatkFBGwNZVj+4n93gB8fN+1zy
	 ZmPL1cs4X/S06cey9GH6k/PHDoxSEmi5BBjAQW22dHKZKWQHNLmSWvC7cUHOVQmCcNa3W
	 QdJH8cHH6E0jLW+L4Kcgsh5fQFAA047Ko/FkoqJVkBGTkibqosFYaNY/oHKxAMyOblere
	 GuXtTAKPil8eggsJTOQIiQYcmRojjgR0JNQ0SkaxHELTxWusxIuJqy3KL8kyu7qrl4/VY
	 G2gbKgFSYrmGyLm80lGbtpdifkHJPX3ymBGGBiP/UKbj/DhDqPwELQpY3K/y7taEh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=he2a+gJl;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EAEF606A331;
	Sun, 13 Dec 2026 14:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAEF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=he2a+gJl
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5FE2020B716C;
	Sun, 13 Dec 2026 06:20:54 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5FE2020B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797171655;
	bh=uuAuoF4+igEB4dvWt2Hx49D/m6l2fks94pHcrvtliio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=he2a+gJl908IRGrS1veZMpdgQFsghs9vrNOuuH/cfENhhZFY5JTmO4cH6osl04Mhg
	 wX++Tn+HK0HxYhrPDmg/fHciN1GwDHs1UWSITlMkFPpVCn3nNX7YZiqdfGIADQOYyP
	 M5w9lY5MjF+nDAHJ5mZQ5cXow57ESXu1QCliB6n8=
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
Subject: [PATCH net-next v15 4/4] net: mana: add dynamic HWC queue depth with reinit path
Date: Sun, 13 Dec 2026 14:20:49 +0000
Message-ID: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.4@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
References: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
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
fits within the fixed 4 KiB descriptor rings and matches the bootstrap
message sizes, the driver tears down the bootstrap queues, rebuilds the
HWC at the reported depth, validates the rebuilt init report, and tests
the rebuilt channel before publishing gc->hwc.driver_data. If the
rebuild fails at any step, restore the pre-rebuild timeout and fall back
to a tested depth-1 bootstrap channel unless SMC teardown itself fails.

While adding multi-depth sizing and reinitialization, harden the
protocol boundaries exercised by the new path:

- Validate PF-supplied doorbell IDs with overflow-safe BAR0 bounds
  checks before storing them, fail initialization explicitly when no
  valid doorbell arrives, and guard mana_gd_ring_doorbell() against
  INVALID_DOORBELL so early or failed init cannot write out-of-bounds
  MMIO.
- Preserve the full 24-bit HWC_INIT_DATA_QUEUE_DEPTH value when checking
  whether the reported depth fits in the 4 KiB rings, and round HWC
  message DMA buffers up to a power of two as required by
  mana_gd_alloc_memory().
- Track the PF-reported VF receive (MAX_REQUEST) and send (MAX_RESPONSE)
  message limits, expose the effective TX limit through
  mana_hwc_get_max_req_size(), and reject oversized requests or
  responses with -EMSGSIZE before claiming a slot while preserving
  -ENODEV and -ETIMEDOUT precedence.

Signed-off-by: Long Li <longli@microsoft.com>
Signed-off-by: Wei Hu <weh@microsoft.com>
---
 .../net/ethernet/microsoft/mana/gdma_main.c   |  33 +-
 .../net/ethernet/microsoft/mana/hw_channel.c  | 351 ++++++++++++++----
 include/net/mana/gdma.h                       |   1 +
 include/net/mana/hw_channel.h                 |   7 +-
 4 files changed, 314 insertions(+), 78 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index 9e6c8b41ebb7..ffb7549249e5 100644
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
@@ -947,8 +966,8 @@ void mana_gd_process_eq_events(void *arg)
 
 	head = eq->head % (num_eqe << GDMA_EQE_OWNER_BITS);
 
-	mana_gd_ring_doorbell(gc, eq->gdma_dev->doorbell, eq->type, eq->id,
-			      head, SET_ARM_BIT, 0);
+	mana_gd_ring_doorbell(gc, READ_ONCE(eq->gdma_dev->doorbell), eq->type,
+			      eq->id, head, SET_ARM_BIT, 0);
 }
 
 static int mana_gd_register_irq(struct gdma_queue *queue,
@@ -1602,13 +1621,7 @@ int mana_gd_register_device(struct gdma_dev *gd)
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
index b37164a3a436..3d02213425cd 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -1,14 +1,30 @@
 // SPDX-License-Identifier: GPL-2.0 OR BSD-3-Clause
 /* Copyright (c) 2021, Microsoft Corporation. */
 
+#include <linux/minmax.h>
+#include <linux/sizes.h>
+#include <linux/vmalloc.h>
+
 #include <net/mana/gdma.h>
 #include <net/mana/mana.h>
 #include <net/mana/hw_channel.h>
-#include <linux/vmalloc.h>
 
-static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
+static u32 mana_hwc_tx_msg_limit(const struct hw_channel_context *hwc)
+{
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
+	u32 tx_limit = mana_hwc_tx_msg_limit(hwc);
+	u32 rx_limit = mana_hwc_rx_msg_limit(hwc);
 	struct hwc_caller_ctx *ctx;
 	unsigned long rem, flags;
 	DEFINE_WAIT(wait);
@@ -18,17 +34,25 @@ static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
 	spin_lock_irqsave(&r->lock, flags);
 	rem = msecs_to_jiffies(hwc->hwc_timeout);
 
-	for (;;) {
-		if (!hwc->channel_up) {
-			err = -ENODEV;
-			goto unlock;
-		}
+	if (!hwc->channel_up) {
+		err = -ENODEV;
+		goto unlock;
+	}
 
-		if (hwc->hwc_timeout == 0) {
-			err = -ETIMEDOUT;
-			goto unlock;
-		}
+	if (hwc->hwc_timeout == 0) {
+		err = -ETIMEDOUT;
+		goto unlock;
+	}
 
+	if (req_len > tx_limit || resp_len > rx_limit) {
+		spin_unlock_irqrestore(&r->lock, flags);
+		dev_err(hwc->dev,
+			"HWC: message sizes req=%u/%u resp=%u/%u exceed limits\n",
+			req_len, tx_limit, resp_len, rx_limit);
+		return -EMSGSIZE;
+	}
+
+	for (;;) {
 		index = find_first_zero_bit(r->map, r->size);
 		if (index < r->size) {
 			bitmap_set(r->map, index, 1);
@@ -60,6 +84,15 @@ static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
 		finish_wait(&hwc->slot_waitq, &wait);
 
 		spin_lock_irqsave(&r->lock, flags);
+		if (!hwc->channel_up) {
+			err = -ENODEV;
+			goto unlock;
+		}
+
+		if (hwc->hwc_timeout == 0) {
+			err = -ETIMEDOUT;
+			goto unlock;
+		}
 	}
 
 unlock:
@@ -206,8 +239,17 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 	switch (event->type) {
 	case GDMA_EQE_HWC_INIT_EQ_ID_DB:
 		eq_db.as_uint32 = event->details[0];
+		if (!mana_gd_is_valid_doorbell(gd->gdma_context,
+					       eq_db.doorbell)) {
+			dev_err(hwc->dev, "HWC: invalid doorbell ID %u\n",
+				eq_db.doorbell);
+			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
+			complete(&hwc->hwc_init_eqe_comp);
+			break;
+		}
+
 		hwc->cq->gdma_eq->id = eq_db.eq_id;
-		gd->doorbell = eq_db.doorbell;
+		WRITE_ONCE(gd->doorbell, eq_db.doorbell);
 		break;
 
 	case GDMA_EQE_HWC_INIT_DATA:
@@ -229,7 +271,8 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 			break;
 
 		case HWC_INIT_DATA_QUEUE_DEPTH:
-			WRITE_ONCE(hwc->hwc_init_q_depth_max, (u16)val);
+			/* Keep the 24-bit value for ring-capacity checks. */
+			WRITE_ONCE(hwc->hwc_init_q_depth_max, val);
 			break;
 
 		case HWC_INIT_DATA_MAX_REQUEST:
@@ -265,6 +308,11 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 		break;
 
 	case GDMA_EQE_HWC_INIT_DONE:
+		if (READ_ONCE(gd->doorbell) == INVALID_DOORBELL) {
+			dev_err(hwc->dev,
+				"HWC: init completed without a valid doorbell\n");
+			WRITE_ONCE(hwc->hwc_init_error, -EPROTO);
+		}
 		complete(&hwc->hwc_init_eqe_comp);
 		break;
 
@@ -562,19 +610,25 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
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
@@ -587,10 +641,12 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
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
@@ -754,17 +810,22 @@ static int mana_hwc_init_inflight_msg(struct hw_channel_context *hwc,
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
@@ -776,8 +837,7 @@ static int mana_hwc_test_channel(struct hw_channel_context *hwc, u16 q_depth,
 
 static int mana_hwc_establish_channel(struct gdma_context *gc,
 				      struct hw_channel_context *hwc,
-				      u16 *q_depth, u32 *max_req_msg_size,
-				      u32 *max_resp_msg_size)
+				      struct mana_hwc_init_report *report)
 {
 	struct gdma_queue *rq = hwc->rxq->gdma_wq;
 	struct gdma_queue *sq = hwc->txq->gdma_wq;
@@ -792,6 +852,11 @@ static int mana_hwc_establish_channel(struct gdma_context *gc,
 	WRITE_ONCE(hwc->hwc_init_max_resp_msg_size, 0);
 	WRITE_ONCE(hwc->hwc_init_max_num_cqs, 0);
 	WRITE_ONCE(hwc->hwc_init_cq_id, 0);
+	WRITE_ONCE(hwc->hwc_init_error, 0);
+	WRITE_ONCE(hwc->gdma_dev->doorbell, INVALID_DOORBELL);
+	hwc->gdma_dev->pdid = INVALID_PDID;
+	hwc->dest_vrq_id = 0;
+	hwc->dest_vrcq_id = 0;
 	init_completion(&hwc->hwc_init_eqe_comp);
 
 	err = mana_smc_setup_hwc(&gc->shm_channel, false,
@@ -806,9 +871,13 @@ static int mana_hwc_establish_channel(struct gdma_context *gc,
 	if (!wait_for_completion_timeout(&hwc->hwc_init_eqe_comp, 60 * HZ))
 		return -ETIMEDOUT;
 
-	*q_depth = READ_ONCE(hwc->hwc_init_q_depth_max);
-	*max_req_msg_size = READ_ONCE(hwc->hwc_init_max_req_msg_size);
-	*max_resp_msg_size = READ_ONCE(hwc->hwc_init_max_resp_msg_size);
+	err = READ_ONCE(hwc->hwc_init_error);
+	if (err)
+		return err;
+
+	report->queue_depth = READ_ONCE(hwc->hwc_init_q_depth_max);
+	report->max_req_msg_size = READ_ONCE(hwc->hwc_init_max_req_msg_size);
+	report->max_resp_msg_size = READ_ONCE(hwc->hwc_init_max_resp_msg_size);
 
 	/* Snapshot the device-reported values once so cq_table allocation,
 	 * bounds checks, and publication stay consistent.
@@ -839,6 +908,9 @@ static int mana_hwc_init_queues(struct hw_channel_context *hwc, u16 q_depth,
 {
 	int err;
 
+	if (!q_depth || q_depth > U16_MAX / 2)
+		return -EINVAL;
+
 	err = mana_hwc_init_inflight_msg(hwc, q_depth);
 	if (err)
 		return err;
@@ -870,10 +942,11 @@ static int mana_hwc_init_queues(struct hw_channel_context *hwc, u16 q_depth,
 	}
 
 	hwc->max_req_msg_size = max_req_msg_size;
+	hwc->max_resp_msg_size = max_resp_msg_size;
 
 	return 0;
 out:
-	/* mana_hwc_create_channel() will do the cleanup.*/
+	/* The setup path tears down any partially initialized queues. */
 	return err;
 }
 
@@ -907,12 +980,12 @@ static void mana_hwc_stop_channel(struct hw_channel_context *hwc)
 	wake_up_all(&hwc->slot_waitq);
 }
 
-static void mana_hwc_teardown_channel(struct gdma_context *gc,
-				      struct hw_channel_context *hwc)
+static int mana_hwc_teardown_queues(struct gdma_context *gc,
+				    struct hw_channel_context *hwc)
 {
 	struct gdma_queue **cq_table;
 	bool eq_fenced;
-	int err;
+	int err = 0;
 
 	if (hwc->setup_active) {
 		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
@@ -958,23 +1031,195 @@ static void mana_hwc_teardown_channel(struct gdma_context *gc,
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
+	 * descriptor ring must remain within its fixed 4 KiB wrap point.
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
+	/* Queue creation exposes the EQ to IRQs before ESTABLISH_HWC. */
+	WRITE_ONCE(hwc->gdma_dev->doorbell, INVALID_DOORBELL);
+	err = mana_hwc_init_queues(hwc, q_depth, HW_CHANNEL_MAX_REQUEST_SIZE,
+				   HW_CHANNEL_MAX_RESPONSE_SIZE);
+	if (err) {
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
+	/* The VF receives up to MAX_REQUEST and sends up to MAX_RESPONSE.
+	 * If an init report omits a limit, keep the bootstrap buffer size.
+	 */
+	hwc->rx_msg_size_limit = report->max_req_msg_size ?:
+				 HW_CHANNEL_MAX_REQUEST_SIZE;
+	hwc->tx_msg_size_limit = report->max_resp_msg_size ?:
+				 HW_CHANNEL_MAX_RESPONSE_SIZE;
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
+	u32 saved_timeout = READ_ONCE(hwc->hwc_timeout);
+	int cleanup_err;
+	int err;
+
+	err = mana_hwc_teardown_queues(gc, hwc);
+	if (err)
+		return err;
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
@@ -992,32 +1237,11 @@ int mana_hwc_create_channel(struct gdma_context *gc)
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
@@ -1125,7 +1349,7 @@ u32 mana_hwc_get_max_req_size(struct gdma_context *gc)
 	spin_lock_irqsave(&gc->hwc_lock, flags);
 	hwc = gc->hwc.driver_data;
 	if (hwc)
-		max_req_size = hwc->max_req_msg_size;
+		max_req_size = mana_hwc_tx_msg_limit(hwc);
 	spin_unlock_irqrestore(&gc->hwc_lock, flags);
 
 	return max_req_size;
@@ -1149,20 +1373,13 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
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
index c9f92ab2e352..dc91b8ab93be 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -1191,6 +1191,7 @@ int mana_gd_post_and_ring(struct gdma_queue *queue,
 int mana_gd_alloc_res_map(u32 res_avail, struct gdma_resource *r);
 void mana_gd_free_res_map(struct gdma_resource *r);
 
+bool mana_gd_is_valid_doorbell(struct gdma_context *gc, u32 db_id);
 void mana_gd_wq_ring_doorbell(struct gdma_context *gc,
 			      struct gdma_queue *queue);
 void mana_gd_wq_ring_doorbell_ext(struct gdma_context *gc, struct gdma_queue *queue,
diff --git a/include/net/mana/hw_channel.h b/include/net/mana/hw_channel.h
index 31bbec94f583..42300a3426a0 100644
--- a/include/net/mana/hw_channel.h
+++ b/include/net/mana/hw_channel.h
@@ -193,13 +193,18 @@ struct hw_channel_context {
 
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
 	struct completion hwc_init_eqe_comp;
 
 	struct hwc_wq *rxq;
-- 
2.43.0

