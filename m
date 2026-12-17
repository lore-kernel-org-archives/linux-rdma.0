Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518427;
	b=BIcRcsWhyzxWssLQlPn7csKM75iE7qlabG+bok2D2zQsVEdh/bJagh1bQH/sngNk8TGw
	 lgcBUg7adI8k0VH/yvbL8sOa2JSZRVURovPQrXuh6Ka2YomhbEzSn8upAcF+8a4vRAC1e
	 jNnL9jeqht6amYVjjJjgw8aYPWEK9BneegKXRgjJ+j+SxssENXatXEgZMT4/vOSD1GuoT
	 0SZl33xCpWRs+hDR4S5ovsUdEsXW38k0kfgLfIb7zx5W03vEDYIR6vC6Pe2zFS3G8RSgd
	 oKZbCp8IFALub1lyj6s8raNsB5ib271x/anhjpBzk9IQaCk5IAArOoIpgSmyiVPJQVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518427;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=6KtGLVk2iHLAu1sdCaT56X7MPjfF2xcT9dbW7IXJGl4=;
	b=zePySKf22zzE3eBO0JDptGucWHPysDZm8vZps54QjJQzAHNkO8baA3KuuY4j2t9kQVsG
	 nmLvr0Q8QVF5RPulD0TxP+cUrIf54ioWsY/j62YOcWoQ6je4QIJS/Xp1RROMY2ncTnHu9
	 012eQgWJsQPvKJz+XwTg9QkxVfrpAqu4iAw5MFWL6Iq3miYtXvUwMIIkRWuchFytKrbg0
	 7nmir9J4wFRiRVWiybtAHanG7pfEI5gibhEqZrRTgIkhh5M0kh6xuBHSKr4S/eWgHkV5u
	 oIRR7KEpxgqI+DnZAHGKz8TxsqxQqfqc1He4POlbK54gLqubgop5nK2PjuxqmGrC3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BY9SvRTs;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E19B7606A31D;
	Thu, 17 Dec 2026 14:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BY9SvRTs
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id B86CF20B716D;
	Thu, 17 Dec 2026 06:40:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B86CF20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797518424;
	bh=6KtGLVk2iHLAu1sdCaT56X7MPjfF2xcT9dbW7IXJGl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BY9SvRTsCCLPh2tZv2HDjm5z6vZYpqxfRlcv/YHSi2xl+SFnfzEoM8CDCjVAT7c6V
	 TTwqNxgu6Ugv1XH7us39NjoR03Kpuc5lDB17/Dx21Re4irhSbdwEHQgdrMtp8f+qgY
	 XcWpSZfAqZdL5Oh/TxWcIyTuuDYdtKQMkR1z9LYo=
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
Subject: [PATCH net-next v17 1/4] net: mana: track when the HWC has been handed to the PF
Date: Thu, 17 Dec 2026 14:40:17 +0000
Message-ID: <hwc-v17.47d894491436d81db492091cf21791e8.1@linux.microsoft.com>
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

mana_hwc_destroy_channel() currently uses gc->max_num_cqs > 0 to decide
whether to send SMC_MSG_TYPE_DESTROY_HWC. That conflates PF ownership of
the HWC with whether the VF happened to receive the
HWC_INIT_DATA_MAX_NUM_CQS event: if establishing the HWC times out or
fails before that event arrives, the PF already owns the HWC buffers and
doorbells, yet teardown skips SMC_MSG_TYPE_DESTROY_HWC. Conversely, the
device-reported max_num_cqs and cq_id are written directly to live GDMA
state during IRQ handling before gc->cq_table is allocated.

Report from mana_smc_setup_hwc() whether the PF may own the HWC (set
once the setup request is written to the SMC aperture and cleared only
on a validated synchronous non-zero status rejection from the PF), store
that in hwc->setup_active, and tear down the PF HWC whenever
setup_active is set. Keeping setup_active set on an SMC setup timeout is
deliberate: if the PF remains wedged this adds one extra SMC poll wait
during teardown, whereas if the PF merely finished setup slowly teardown
still sends SMC_MSG_TYPE_DESTROY_HWC to reclaim PF ownership. Stage
hwc_init_max_num_cqs and hwc_init_cq_id in hw_channel_context, validate
them before allocating gc->cq_table, and publish gc->max_num_cqs and
gc->cq_table with smp_store_release() paired with smp_load_acquire() in
the EQ completion and throttle readers.

During teardown, unpublish gc->cq_table, detach the HWC CQ from its
parent EQ, and deregister the HWC EQ IRQ via mana_gd_deregister_eq_irq()
so a single RCU grace period drains EQ completion and throttle readers
before freeing gc->cq_table or destroying the HWC queues (falling back
to an explicit synchronize_rcu() when EQ IRQ deregistration did not run
one). Destroy the EQ before freeing the HWC CQ, comp_buf, and remaining
HWC queues, and clear queue->cq.parent on detach so destroying the CQ
after its parent EQ does not dereference the freed EQ.

Signed-off-by: Long Li <longli@microsoft.com>
Signed-off-by: Wei Hu <weh@microsoft.com>
---
 .../net/ethernet/microsoft/mana/gdma_main.c   |  50 +++++---
 .../net/ethernet/microsoft/mana/hw_channel.c  | 110 ++++++++++++------
 .../net/ethernet/microsoft/mana/shm_channel.c |  25 +++-
 include/net/mana/gdma.h                       |   1 +
 include/net/mana/hw_channel.h                 |   4 +
 include/net/mana/shm_channel.h                |   2 +-
 6 files changed, 141 insertions(+), 51 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index a2e167ef1b5a..98a7511e5fac 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
@@ -765,17 +765,25 @@ void mana_gd_free_service_wq(struct gdma_context *gc)
 static void mana_gd_schedule_eq_cqs(struct gdma_queue *eq)
 {
 	struct gdma_context *gc = eq->gdma_dev->gdma_context;
+	struct gdma_queue **cq_table;
 	struct gdma_queue *cq;
+	u32 max_num_cqs;
 	u8 i;
 
+	/* Pairs with smp_store_release() in mana_hwc_establish_channel(). */
+	cq_table = smp_load_acquire(&gc->cq_table);
+	if (!cq_table)
+		return;
+
+	max_num_cqs = READ_ONCE(gc->max_num_cqs);
+
 	for (i = 0; i < GDMA_EQ_MAX_CHILD_CQ; i++) {
 		cq = rcu_dereference(eq->eq.child_cq[i]);
 
 		if (!cq)
 			continue;
 
-		if (cq->id >= READ_ONCE(gc->max_num_cqs) ||
-		    !gc->cq_table || gc->cq_table[cq->id] != cq)
+		if (cq->id >= max_num_cqs || READ_ONCE(cq_table[cq->id]) != cq)
 			continue;
 
 		if (cq->cq.callback)
@@ -788,6 +796,7 @@ static void mana_gd_process_eqe(struct gdma_queue *eq)
 	u32 head = eq->head % (eq->queue_size / GDMA_EQE_SIZE);
 	struct gdma_context *gc = eq->gdma_dev->gdma_context;
 	union gdma_eqe_info eqe_info;
+	struct gdma_queue **cq_table;
 	enum gdma_eqe_type type;
 	struct gdma_event event;
 	struct gdma_queue *cq;
@@ -800,11 +809,18 @@ static void mana_gd_process_eqe(struct gdma_queue *eq)
 
 	switch (type) {
 	case GDMA_EQE_COMPLETION:
+		/* Pairs with smp_store_release() in
+		 * mana_hwc_establish_channel().
+		 */
+		cq_table = smp_load_acquire(&gc->cq_table);
+		if (!cq_table)
+			break;
+
 		cq_id = eqe->details[0] & 0xFFFFFF;
-		if (WARN_ON_ONCE(cq_id >= gc->max_num_cqs))
+		if (WARN_ON_ONCE(cq_id >= READ_ONCE(gc->max_num_cqs)))
 			break;
 
-		cq = gc->cq_table[cq_id];
+		cq = READ_ONCE(cq_table[cq_id]);
 		if (WARN_ON_ONCE(!cq || cq->type != GDMA_CQ || cq->id != cq_id))
 			break;
 
@@ -952,7 +968,7 @@ static int mana_gd_register_irq(struct gdma_queue *queue,
 	return 0;
 }
 
-static void mana_gd_deregister_irq(struct gdma_queue *queue)
+bool mana_gd_deregister_eq_irq(struct gdma_queue *queue)
 {
 	struct gdma_dev *gd = queue->gdma_dev;
 	struct gdma_irq_context *gic;
@@ -961,12 +977,16 @@ static void mana_gd_deregister_irq(struct gdma_queue *queue)
 	unsigned long flags;
 	struct gdma_queue *eq;
 
+	msix_index = queue->eq.msix_index;
+	if (msix_index == INVALID_PCI_MSIX_INDEX)
+		return false;
+
+	queue->eq.msix_index = INVALID_PCI_MSIX_INDEX;
 	gc = gd->gdma_context;
 
 	/* At most num_online_cpus() + 1 interrupts are used. */
-	msix_index = queue->eq.msix_index;
 	if (WARN_ON(msix_index >= gc->num_msix_usable))
-		return;
+		return false;
 
 	/* The caller releases the GIC reference via mana_gd_put_gic()
 	 * after this function returns. The refcount guarantees this
@@ -974,7 +994,7 @@ static void mana_gd_deregister_irq(struct gdma_queue *queue)
 	 */
 	gic = xa_load(&gc->irq_contexts, msix_index);
 	if (WARN_ON(!gic))
-		return;
+		return false;
 
 	spin_lock_irqsave(&gic->lock, flags);
 	list_for_each_entry_rcu(eq, &gic->eq_list, entry) {
@@ -986,6 +1006,7 @@ static void mana_gd_deregister_irq(struct gdma_queue *queue)
 	spin_unlock_irqrestore(&gic->lock, flags);
 
 	synchronize_rcu();
+	return true;
 }
 
 int mana_gd_test_eq(struct gdma_context *gc, struct gdma_queue *eq)
@@ -1048,7 +1069,7 @@ static void mana_gd_destroy_eq(struct gdma_context *gc, bool flush_evenets,
 			dev_warn(gc->dev, "Failed to flush EQ: %d\n", err);
 	}
 
-	mana_gd_deregister_irq(queue);
+	mana_gd_deregister_eq_irq(queue);
 
 	if (queue->eq.disable_needed)
 		mana_gd_disable_queue(queue);
@@ -1101,7 +1122,6 @@ static int mana_gd_create_eq(struct gdma_dev *gd,
 out:
 	dev_err(dev, "Failed to create EQ: %d\n", err);
 	mana_gd_destroy_eq(gc, false, queue);
-	queue->eq.msix_index = INVALID_PCI_MSIX_INDEX;
 	return err;
 }
 
@@ -1141,6 +1161,7 @@ static void mana_gd_create_cq(const struct gdma_queue_spec *spec,
 bool mana_gd_detach_cq(struct gdma_context *gc, struct gdma_queue *queue)
 {
 	struct gdma_queue *eq = queue->cq.parent;
+	struct gdma_queue **cq_table;
 	bool attached = false;
 	u32 id = queue->id;
 	u8 i;
@@ -1152,13 +1173,16 @@ bool mana_gd_detach_cq(struct gdma_context *gc, struct gdma_queue *queue)
 				attached = true;
 			}
 		}
+		queue->cq.parent = NULL;
 	}
 
 	/* Check if CQ might have been detached already, only clear if
-	 * it still points to same queue .
+	 * it still points to same queue.
 	 */
-	if (id < gc->max_num_cqs && READ_ONCE(gc->cq_table[id]) == queue)
-		WRITE_ONCE(gc->cq_table[id], NULL);
+	cq_table = READ_ONCE(gc->cq_table);
+	if (cq_table && id < READ_ONCE(gc->max_num_cqs) &&
+	    READ_ONCE(cq_table[id]) == queue)
+		WRITE_ONCE(cq_table[id], NULL);
 
 	return attached;
 }
diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index fb9f38f65911..dd77773a60d3 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -134,7 +134,7 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 
 		switch (type) {
 		case HWC_INIT_DATA_CQID:
-			hwc->cq->gdma_cq->id = val;
+			WRITE_ONCE(hwc->hwc_init_cq_id, val);
 			break;
 
 		case HWC_INIT_DATA_RQID:
@@ -146,19 +146,19 @@ static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
 			break;
 
 		case HWC_INIT_DATA_QUEUE_DEPTH:
-			hwc->hwc_init_q_depth_max = (u16)val;
+			WRITE_ONCE(hwc->hwc_init_q_depth_max, (u16)val);
 			break;
 
 		case HWC_INIT_DATA_MAX_REQUEST:
-			hwc->hwc_init_max_req_msg_size = val;
+			WRITE_ONCE(hwc->hwc_init_max_req_msg_size, val);
 			break;
 
 		case HWC_INIT_DATA_MAX_RESPONSE:
-			hwc->hwc_init_max_resp_msg_size = val;
+			WRITE_ONCE(hwc->hwc_init_max_resp_msg_size, val);
 			break;
 
 		case HWC_INIT_DATA_MAX_NUM_CQS:
-			gd->gdma_context->max_num_cqs = val;
+			WRITE_ONCE(hwc->hwc_init_max_num_cqs, val);
 			break;
 
 		case HWC_INIT_DATA_PDID:
@@ -384,14 +384,19 @@ static void mana_hwc_comp_event(void *ctx, struct gdma_queue *q_self)
 
 static void mana_hwc_destroy_cq(struct gdma_context *gc, struct hwc_cq *hwc_cq)
 {
-	kfree(hwc_cq->comp_buf);
-
 	if (hwc_cq->gdma_cq)
-		mana_gd_destroy_queue(gc, hwc_cq->gdma_cq);
+		mana_gd_detach_cq(gc, hwc_cq->gdma_cq);
 
+	/* Destroy the EQ before freeing the CQ and comp_buf so EQ IRQ
+	 * deregistration drains handlers referencing hwc_cq.
+	 */
 	if (hwc_cq->gdma_eq)
 		mana_gd_destroy_queue(gc, hwc_cq->gdma_eq);
 
+	if (hwc_cq->gdma_cq)
+		mana_gd_destroy_queue(gc, hwc_cq->gdma_cq);
+
+	kfree(hwc_cq->comp_buf);
 	kfree(hwc_cq);
 }
 
@@ -674,8 +679,15 @@ static int mana_hwc_establish_channel(struct gdma_context *gc, u16 *q_depth,
 	struct gdma_queue *sq = hwc->txq->gdma_wq;
 	struct gdma_queue *eq = hwc->cq->gdma_eq;
 	struct gdma_queue *cq = hwc->cq->gdma_cq;
+	struct gdma_queue **cq_table;
+	u32 max_num_cqs, cq_id;
 	int err;
 
+	WRITE_ONCE(hwc->hwc_init_q_depth_max, 0);
+	WRITE_ONCE(hwc->hwc_init_max_req_msg_size, 0);
+	WRITE_ONCE(hwc->hwc_init_max_resp_msg_size, 0);
+	WRITE_ONCE(hwc->hwc_init_max_num_cqs, 0);
+	WRITE_ONCE(hwc->hwc_init_cq_id, 0);
 	init_completion(&hwc->hwc_init_eqe_comp);
 
 	err = mana_smc_setup_hwc(&gc->shm_channel, false,
@@ -683,26 +695,37 @@ static int mana_hwc_establish_channel(struct gdma_context *gc, u16 *q_depth,
 				 cq->mem_info.dma_handle,
 				 rq->mem_info.dma_handle,
 				 sq->mem_info.dma_handle,
-				 eq->eq.msix_index);
+				 eq->eq.msix_index, &hwc->setup_active);
 	if (err)
 		return err;
 
 	if (!wait_for_completion_timeout(&hwc->hwc_init_eqe_comp, 60 * HZ))
 		return -ETIMEDOUT;
 
-	*q_depth = hwc->hwc_init_q_depth_max;
-	*max_req_msg_size = hwc->hwc_init_max_req_msg_size;
-	*max_resp_msg_size = hwc->hwc_init_max_resp_msg_size;
+	*q_depth = READ_ONCE(hwc->hwc_init_q_depth_max);
+	*max_req_msg_size = READ_ONCE(hwc->hwc_init_max_req_msg_size);
+	*max_resp_msg_size = READ_ONCE(hwc->hwc_init_max_resp_msg_size);
 
-	/* Both were set in mana_hwc_init_event_handler(). */
-	if (WARN_ON(cq->id >= gc->max_num_cqs))
+	/* Snapshot the device-reported values once so cq_table allocation,
+	 * bounds checks, and publication stay consistent.
+	 */
+	max_num_cqs = READ_ONCE(hwc->hwc_init_max_num_cqs);
+	cq_id = READ_ONCE(hwc->hwc_init_cq_id);
+	if (!max_num_cqs || cq_id >= max_num_cqs) {
+		dev_err(hwc->dev, "HWC: invalid cq_id %u (max_num_cqs %u)\n",
+			cq_id, max_num_cqs);
 		return -EPROTO;
+	}
 
-	gc->cq_table = vcalloc(gc->max_num_cqs, sizeof(struct gdma_queue *));
-	if (!gc->cq_table)
+	cq_table = vcalloc(max_num_cqs, sizeof(struct gdma_queue *));
+	if (!cq_table)
 		return -ENOMEM;
 
-	gc->cq_table[cq->id] = cq;
+	cq->id = cq_id;
+	cq_table[cq_id] = cq;
+	WRITE_ONCE(gc->max_num_cqs, max_num_cqs);
+	/* Publish max_num_cqs and cq_table[] before readers see cq_table. */
+	smp_store_release(&gc->cq_table, cq_table);
 
 	return 0;
 }
@@ -811,31 +834,55 @@ int mana_hwc_create_channel(struct gdma_context *gc)
 void mana_hwc_destroy_channel(struct gdma_context *gc)
 {
 	struct hw_channel_context *hwc = gc->hwc.driver_data;
+	struct gdma_queue **cq_table;
+	bool synced = false;
+	int err;
 
 	if (!hwc)
 		return;
 
-	/* gc->max_num_cqs is set in mana_hwc_init_event_handler(). If it's
-	 * non-zero, the HWC worked and we should tear down the HWC here.
-	 */
-	if (gc->max_num_cqs > 0) {
-		mana_smc_teardown_hwc(&gc->shm_channel, false);
-		WRITE_ONCE(gc->max_num_cqs, 0);
+	if (hwc->setup_active) {
+		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
+		hwc->setup_active = false;
+		if (err)
+			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
 	}
 
-	if (hwc->cq)
+	/* Unpublish cq_table, detach the HWC CQ, and deregister the HWC EQ
+	 * IRQ so a single RCU grace period drains EQ completion and throttle
+	 * readers before freeing cq_table or HWC queues. If EQ IRQ
+	 * deregistration did not run an RCU grace period, wait explicitly
+	 * before freeing cq_table.
+	 */
+	cq_table = gc->cq_table;
+	WRITE_ONCE(gc->cq_table, NULL);
+
+	if (hwc->cq && hwc->cq->gdma_cq)
 		mana_gd_detach_cq(gc, hwc->cq->gdma_cq);
 
-	synchronize_rcu();
+	if (hwc->cq && hwc->cq->gdma_eq)
+		synced = mana_gd_deregister_eq_irq(hwc->cq->gdma_eq);
 
-	if (hwc->txq)
+	if (!synced && (cq_table || (hwc->cq && hwc->cq->gdma_cq)))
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
 		mana_hwc_destroy_wq(hwc, hwc->txq);
+		hwc->txq = NULL;
+	}
 
-	if (hwc->rxq)
+	if (hwc->rxq) {
 		mana_hwc_destroy_wq(hwc, hwc->rxq);
-
-	if (hwc->cq)
-		mana_hwc_destroy_cq(hwc->gdma_dev->gdma_context, hwc->cq);
+		hwc->rxq = NULL;
+	}
 
 	kfree(hwc->caller_ctx);
 	hwc->caller_ctx = NULL;
@@ -852,9 +899,6 @@ void mana_hwc_destroy_channel(struct gdma_context *gc)
 	kfree(hwc);
 	gc->hwc.driver_data = NULL;
 	gc->hwc.gdma_context = NULL;
-
-	vfree(gc->cq_table);
-	gc->cq_table = NULL;
 }
 
 int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
diff --git a/drivers/net/ethernet/microsoft/mana/shm_channel.c b/drivers/net/ethernet/microsoft/mana/shm_channel.c
index d21b5db06e50..c8b03c4ac3b2 100644
--- a/drivers/net/ethernet/microsoft/mana/shm_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/shm_channel.c
@@ -89,12 +89,16 @@ static int mana_smc_poll_register(void __iomem *base, bool reset)
 }
 
 static int mana_smc_read_response(struct shm_channel *sc, u32 msg_type,
-				  u32 msg_version, bool reset_vf)
+				  u32 msg_version, bool reset_vf,
+				  bool *rejected)
 {
 	void __iomem *base = sc->base;
 	union smc_proto_hdr hdr;
 	int err;
 
+	if (rejected)
+		*rejected = false;
+
 	/* Wait for PF to respond. */
 	err = mana_smc_poll_register(base, reset_vf);
 	if (err)
@@ -116,6 +120,8 @@ static int mana_smc_read_response(struct shm_channel *sc, u32 msg_type,
 	/* Validate the operation result */
 	if (hdr.status != 0) {
 		dev_err(sc->dev, "SMC operation failed: 0x%x\n", hdr.status);
+		if (rejected)
+			*rejected = true;
 		return -EPROTO;
 	}
 
@@ -131,11 +137,12 @@ void mana_smc_init(struct shm_channel *sc, struct device *dev,
 
 int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 		       u64 cq_addr, u64 rq_addr, u64 sq_addr,
-		       u32 eq_msix_index)
+		       u32 eq_msix_index, bool *submitted)
 {
 	union smc_proto_hdr *hdr;
 	u16 all_addr_h4bits = 0;
 	u16 frame_addr_seq = 0;
+	bool rejected = false;
 	u64 frame_addr = 0;
 	u8 shm_buf[32];
 	u64 *shmem;
@@ -144,6 +151,9 @@ int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 	int err;
 	int i;
 
+	if (submitted)
+		*submitted = false;
+
 	/* Ensure VF already has possession of shared memory */
 	err = mana_smc_poll_register(sc->base, false);
 	if (err) {
@@ -229,6 +239,8 @@ int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 	/* Write 256-message buffer to shared memory (final 32-bit write
 	 * triggers HW to set possession bit to PF).
 	 */
+	if (submitted)
+		*submitted = true;
 	dword = (u32 *)shm_buf;
 	for (i = 0; i < SMC_APERTURE_DWORDS; i++)
 		writel(*dword++, sc->base + i * SMC_BASIC_UNIT);
@@ -239,8 +251,13 @@ int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 	 */
 	err = mana_smc_read_response(sc, SMC_MSG_TYPE_ESTABLISH_HWC,
 				     SMC_MSG_TYPE_ESTABLISH_HWC_VERSION,
-				     reset_vf);
+				     reset_vf, &rejected);
 	if (err) {
+		/* Clear ownership only when the PF explicitly rejected setup;
+		 * keep it set on timeout or invalid header so teardown runs.
+		 */
+		if (rejected && submitted)
+			*submitted = false;
 		dev_err(sc->dev, "Error when setting up HWC: %d\n", err);
 		return err;
 	}
@@ -277,7 +294,7 @@ int mana_smc_teardown_hwc(struct shm_channel *sc, bool reset_vf)
 	 */
 	err = mana_smc_read_response(sc, SMC_MSG_TYPE_DESTROY_HWC,
 				     SMC_MSG_TYPE_DESTROY_HWC_VERSION,
-				     reset_vf);
+				     reset_vf, NULL);
 	if (err) {
 		dev_err(sc->dev, "Error when tearing down HWC: %d\n", err);
 		return err;
diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
index e17219a29fa5..ea5045451eb5 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -616,6 +616,7 @@ void mana_gd_free_service_wq(struct gdma_context *gc);
 void mana_gd_ring_dim(struct gdma_queue *cq, u32 mod_usec, bool mod_usec_vld,
 		      u32 mod_comps, bool mod_comps_vld);
 
+bool mana_gd_deregister_eq_irq(struct gdma_queue *queue);
 bool mana_gd_detach_cq(struct gdma_context *gc, struct gdma_queue *queue);
 
 struct gdma_wqe {
diff --git a/include/net/mana/hw_channel.h b/include/net/mana/hw_channel.h
index 1ab2d66c891e..1738219d8108 100644
--- a/include/net/mana/hw_channel.h
+++ b/include/net/mana/hw_channel.h
@@ -185,6 +185,8 @@ struct hw_channel_context {
 	u16 hwc_init_q_depth_max;
 	u32 hwc_init_max_req_msg_size;
 	u32 hwc_init_max_resp_msg_size;
+	u32 hwc_init_max_num_cqs;
+	u32 hwc_init_cq_id;
 
 	struct completion hwc_init_eqe_comp;
 
@@ -199,6 +201,8 @@ struct hw_channel_context {
 	u32 dest_vrcq_id;
 	u32 hwc_timeout;
 
+	bool setup_active;
+
 	struct hwc_caller_ctx *caller_ctx;
 };
 
diff --git a/include/net/mana/shm_channel.h b/include/net/mana/shm_channel.h
index dbabcfb95daf..e96387d79525 100644
--- a/include/net/mana/shm_channel.h
+++ b/include/net/mana/shm_channel.h
@@ -20,7 +20,7 @@ void mana_smc_init(struct shm_channel *sc, struct device *dev,
 
 int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 		       u64 cq_addr, u64 rq_addr, u64 sq_addr,
-		       u32 eq_msix_index);
+		       u32 eq_msix_index, bool *submitted);
 
 int mana_smc_teardown_hwc(struct shm_channel *sc, bool reset_vf);
 
-- 
2.43.0

