Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171661;
	b=iXmz4HMaA/uftsRhJ1+Czwlqg4rxOkHmBq7gRVfnPzR0C5nhV1IRVZcqdO9LQ7kW7DMx
	 gpVGPzF2x0shsC7D2yj3tzysSB4mbpPx4KanW5rol0tDytuTtpp73zGY9FYmT1J6prexP
	 BUF1iIpSTh7GN09g9LX7USVachpiKffWs+XPHREw6lLUNEaBX0sbNJ4bqlSCkbnZaEnek
	 O64T1Ec3NFr49tiw0YZmBv8Ru6NzdWOsVdF8xDoP9ClkcPewmvwC5QNTj/obxmopCZ7pW
	 UB8yqugKWEtERv6qV60UgkVXDlmFAqlDk0+ur4zO5xHOUH1VoG8wl/Jh/4P/iV8Mw+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171661;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=DCziUIxuOWb8B9LAd4tyxTjiMDaRfiI5is17DOGLZl0=;
	b=2y3NUhY+WEhCtTgo3sW7bn77m4xnMAQ2W127MMy+3SgUYnLqlZMcnUdT0O5nq4XlKfCS
	 KrILmf++zSkFNBtaTZkShSfTlrnfEF4W2rFhXm2jOIb8iD+JEHq6od8g3eear76acTEii
	 /uo4PB0KCe0QaIJIehzFBrgFoQLCr+i3PNGQe9KWSV5BYqoDbX0RKOfO0HejqB7XVmY2W
	 MzqP3srjzxLk74G5NV2XzPnCEn9I/7Ffdx4ZA8lCrK6wWsDEjxCiuLqzhrPfQ3a6FWyCr
	 5mr0N/wEO5mjrpZJjwwcu4YxG+ZiVZH+gjyGfVVGpj77V+byzt5qqdoDWz8me7nrkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=GjNM9zAP;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39973606A327;
	Sun, 13 Dec 2026 14:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39973606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=GjNM9zAP
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id E5A3320B7168;
	Sun, 13 Dec 2026 06:20:48 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E5A3320B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797171649;
	bh=DCziUIxuOWb8B9LAd4tyxTjiMDaRfiI5is17DOGLZl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GjNM9zAP84HqeqeUx4CuyXwirSguqGqnW9uchmp1/xzx/Pc18gpPyxU8eELJ7sHT8
	 YwKG3zUuikSaUI3d77sEzU2UuslcPcF0QCnw7uIvqwrzDTk3F6wphqUNM2TCzHwfFZ
	 Ykvb1wOBGe9zRGuLFHgMo83g1ZGRMgK71fG6adjw=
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
Subject: [PATCH net-next v15 1/4] net: mana: track when the HWC has been handed to the PF
Date: Sun, 13 Dec 2026 14:20:46 +0000
Message-ID: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.1@linux.microsoft.com>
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

mana_hwc_destroy_channel() currently uses gc->max_num_cqs > 0 to decide
whether to send SMC_MSG_TYPE_DESTROY_HWC. That conflates PF ownership of
the HWC with whether the VF happened to receive the
HWC_INIT_DATA_MAX_NUM_CQS event: if establishing the HWC times out or
fails before that event arrives, the PF already owns the HWC buffers and
doorbells, yet teardown skips SMC_MSG_TYPE_DESTROY_HWC. Conversely, the
device-reported max_num_cqs and cq_id are written directly to live GDMA
state during IRQ handling before gc->cq_table is allocated.

Report from mana_smc_setup_hwc() whether the setup request was written
to the SMC aperture, store that in hwc->setup_active, and tear down the
PF HWC whenever setup_active is set. Stage hwc_init_max_num_cqs and
hwc_init_cq_id in hw_channel_context, validate them before allocating
gc->cq_table, and publish gc->max_num_cqs and gc->cq_table with
smp_store_release() paired with smp_load_acquire() in the EQ completion
and throttle readers.

During teardown, unpublish gc->cq_table and detach the HWC CQ from its
parent EQ before destroying the EQ so a single RCU grace period drains
all IRQ readers before freeing gc->cq_table, the HWC CQ/comp_buf, or
any HWC structures. Clear queue->cq.parent on detach so destroying the
CQ after its parent EQ does not dereference the freed EQ.

Signed-off-by: Long Li <longli@microsoft.com>
Signed-off-by: Wei Hu <weh@microsoft.com>
---
 .../net/ethernet/microsoft/mana/gdma_main.c   |  34 ++++--
 .../net/ethernet/microsoft/mana/hw_channel.c  | 105 ++++++++++++------
 .../net/ethernet/microsoft/mana/shm_channel.c |   7 +-
 include/net/mana/hw_channel.h                 |   4 +
 include/net/mana/shm_channel.h                |   2 +-
 5 files changed, 110 insertions(+), 42 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index a2e167ef1b5a..e221dbe8f5b1 100644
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
 
@@ -1141,6 +1157,7 @@ static void mana_gd_create_cq(const struct gdma_queue_spec *spec,
 bool mana_gd_detach_cq(struct gdma_context *gc, struct gdma_queue *queue)
 {
 	struct gdma_queue *eq = queue->cq.parent;
+	struct gdma_queue **cq_table;
 	bool attached = false;
 	u32 id = queue->id;
 	u8 i;
@@ -1152,13 +1169,16 @@ bool mana_gd_detach_cq(struct gdma_context *gc, struct gdma_queue *queue)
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
index fb9f38f65911..1803870c1cf7 100644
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
 
+	/* Deregistering the EQ waits for an RCU grace period so no IRQ handler
+	 * can still access gdma_cq, comp_buf, or the withdrawn cq_table.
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
@@ -811,31 +834,50 @@ int mana_hwc_create_channel(struct gdma_context *gc)
 void mana_hwc_destroy_channel(struct gdma_context *gc)
 {
 	struct hw_channel_context *hwc = gc->hwc.driver_data;
+	struct gdma_queue **cq_table;
+	bool eq_fenced;
+	int err;
 
 	if (!hwc)
 		return;
 
-	/* gc->max_num_cqs is set in mana_hwc_init_event_handler(). If it's
-	 * non-zero, the HWC worked and we should tear down the HWC here.
+	if (hwc->setup_active) {
+		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
+		hwc->setup_active = false;
+		if (err)
+			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
+	}
+
+	/* Unpublish cq_table before fencing the EQ so a single RCU grace
+	 * period drains all IRQ/completion readers before any HWC or table
+	 * memory is freed.
 	 */
-	if (gc->max_num_cqs > 0) {
-		mana_smc_teardown_hwc(&gc->shm_channel, false);
-		WRITE_ONCE(gc->max_num_cqs, 0);
+	cq_table = gc->cq_table;
+	WRITE_ONCE(gc->cq_table, NULL);
+
+	eq_fenced = hwc->cq && hwc->cq->gdma_eq &&
+		    hwc->cq->gdma_eq->eq.msix_index != INVALID_PCI_MSIX_INDEX;
+
+	if (hwc->cq) {
+		mana_hwc_destroy_cq(gc, hwc->cq);
+		hwc->cq = NULL;
 	}
 
-	if (hwc->cq)
-		mana_gd_detach_cq(gc, hwc->cq->gdma_cq);
+	if (cq_table && !eq_fenced)
+		synchronize_rcu();
 
-	synchronize_rcu();
+	WRITE_ONCE(gc->max_num_cqs, 0);
+	vfree(cq_table);
 
-	if (hwc->txq)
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
@@ -852,9 +894,6 @@ void mana_hwc_destroy_channel(struct gdma_context *gc)
 	kfree(hwc);
 	gc->hwc.driver_data = NULL;
 	gc->hwc.gdma_context = NULL;
-
-	vfree(gc->cq_table);
-	gc->cq_table = NULL;
 }
 
 int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
diff --git a/drivers/net/ethernet/microsoft/mana/shm_channel.c b/drivers/net/ethernet/microsoft/mana/shm_channel.c
index d21b5db06e50..d58507d92c90 100644
--- a/drivers/net/ethernet/microsoft/mana/shm_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/shm_channel.c
@@ -131,7 +131,7 @@ void mana_smc_init(struct shm_channel *sc, struct device *dev,
 
 int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 		       u64 cq_addr, u64 rq_addr, u64 sq_addr,
-		       u32 eq_msix_index)
+		       u32 eq_msix_index, bool *submitted)
 {
 	union smc_proto_hdr *hdr;
 	u16 all_addr_h4bits = 0;
@@ -144,6 +144,9 @@ int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 	int err;
 	int i;
 
+	if (submitted)
+		*submitted = false;
+
 	/* Ensure VF already has possession of shared memory */
 	err = mana_smc_poll_register(sc->base, false);
 	if (err) {
@@ -229,6 +232,8 @@ int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
 	/* Write 256-message buffer to shared memory (final 32-bit write
 	 * triggers HW to set possession bit to PF).
 	 */
+	if (submitted)
+		*submitted = true;
 	dword = (u32 *)shm_buf;
 	for (i = 0; i < SMC_APERTURE_DWORDS; i++)
 		writel(*dword++, sc->base + i * SMC_BASIC_UNIT);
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

