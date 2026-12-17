Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518429;
	b=HQ0WFgJ2sT5WpTpIU0qhbnXQpX5Et+KzcnLzAT9Qq7RJt44plbvpkov/pY9WrTy0wFym
	 TEyGL1Df1Grhpyb/4qGsQhi53tz+WvLhxgLobi5Kfep9icQzhy2kifVrPjQ3EE4y5u5XW
	 7nuSMO9rFCtpdU0oqRNlmO9+DPfsaLqdosn+nxCH8CsfmOrtL4NCwz6iGNL5GEKfJb27c
	 XANeFA301j6ktDTVBKiLhpYVAT4zvn/PD1/P92GU+SL3+ACAnUuZg6Dqa7baDjPSQwBg1
	 GwNuXBBdsqhOVwJ2xtdzr0LJ2jImqlgSgnLbg1qYJbvZhHGYP5VdspSGMQu5uWB7n2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518429;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=/LlQI7mHb3YNdW84ZZ+tXelTYRILz3hphjUn/ZEC22c=;
	b=KSHXkKiCBPCTtfwJaUWsZt3LBytGXals9OspDrIP1Fr7Km9+y+fHDd+ggYo4U5JH0CyS
	 vDyPEk6FA+B06HcGH3JHSMKY+GgM9jztTrJ/i98CLgxzBMOw/XIjtLB1ORmwNdbek35Kp
	 1W9Fvl6lnWQwW230Q1hmVSuzGYupWhZNMW+/B+TFfAkkDPI4dKK0L0VclGXw9LQN/fJFc
	 SWs1lxqeZH+P+BB1jEI8/J2xB7fxhlW8R9ZjuX1n+5pEOrc2W57ScMGrBHaTc0LZkiIDQ
	 Eb0RlIDocJVCXnQYjPlkqtE6RzLOOftBnjgUSKTiiCgKPuL7gszLwE/Gxu/hoiyw9fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NH+fPOLG;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E60F606A32C;
	Thu, 17 Dec 2026 14:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E60F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NH+fPOLG
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id D7D1220B7171;
	Thu, 17 Dec 2026 06:40:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D7D1220B7171
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797518426;
	bh=/LlQI7mHb3YNdW84ZZ+tXelTYRILz3hphjUn/ZEC22c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NH+fPOLGm9yLZbetx777TrBoHjn0Jck3AcvTEpRwVSeGZ1uNK9j7+u0kxm0436Q1B
	 t/VLKYj4eDXHxoJ9Elgo8Nl58USHr4SPLbgc7naC98jDH//QXHtCLXBpwRRdyHT+gA
	 yHJQF+wbjCvfjZvB+9g9zO9MKizJAGiV/MN1GItM=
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
Subject: [PATCH net-next v17 2/4] net: mana: give each HWC message slot its own completion state
Date: Thu, 17 Dec 2026 14:40:18 +0000
Message-ID: <hwc-v17.47d894491436d81db492091cf21791e8.2@linux.microsoft.com>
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

In preparation for supporting multiple concurrent HWC requests, track
per-slot completion state and reference counts in struct hwc_caller_ctx,
serialized by inflight_msg_res.lock.

Allocate hwc->caller_ctx together with inflight_msg_res in
mana_hwc_init_inflight_msg() before registering the HWC EQ so any
completion callback observes valid slot storage. In
mana_hwc_handle_resp(), copy the response from the DMA buffer into the
caller buffer under inflight_msg_res.lock before reading status from
the copied buffer, then repost the RX WQE, signal comp_event, and drop
the response reference outside the lock. On post failure or timeout,
withdraw the caller buffer under the lock so a late response cannot
write into freed caller memory; on timeout, still accept a reply that
already won the lock race, while post failure returns the transmit
error.

Signed-off-by: Long Li <longli@microsoft.com>
Signed-off-by: Wei Hu <weh@microsoft.com>
---
 .../net/ethernet/microsoft/mana/hw_channel.c  | 178 ++++++++++++++----
 include/net/mana/hw_channel.h                 |   7 +
 2 files changed, 145 insertions(+), 40 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index dd77773a60d3..aedb1dcba7db 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -9,6 +9,7 @@
 static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
 {
 	struct gdma_resource *r = &hwc->inflight_msg_res;
+	struct hwc_caller_ctx *ctx;
 	unsigned long flags;
 	u32 index;
 
@@ -16,10 +17,18 @@ static int mana_hwc_get_msg_index(struct hw_channel_context *hwc, u16 *msg_id)
 
 	spin_lock_irqsave(&r->lock, flags);
 
-	index = find_first_zero_bit(hwc->inflight_msg_res.map,
-				    hwc->inflight_msg_res.size);
+	index = find_first_zero_bit(r->map, r->size);
+	bitmap_set(r->map, index, 1);
 
-	bitmap_set(hwc->inflight_msg_res.map, index, 1);
+	ctx = hwc->caller_ctx + index;
+	ctx->msg_id = index;
+	ctx->output_buf = NULL;
+	ctx->output_buflen = 0;
+	ctx->error = 0;
+	ctx->status_code = 0;
+	ctx->responded = false;
+	ctx->resp_pending = false;
+	refcount_set(&ctx->refcnt, 1);
 
 	spin_unlock_irqrestore(&r->lock, flags);
 
@@ -34,16 +43,26 @@ static void mana_hwc_put_msg_index(struct hw_channel_context *hwc, u16 msg_id)
 	unsigned long flags;
 
 	spin_lock_irqsave(&r->lock, flags);
-	bitmap_clear(hwc->inflight_msg_res.map, msg_id, 1);
+	bitmap_clear(r->map, msg_id, 1);
 	spin_unlock_irqrestore(&r->lock, flags);
 
 	up(&hwc->sema);
 }
 
+static void hwc_ctx_put(struct hw_channel_context *hwc,
+			struct hwc_caller_ctx *ctx)
+{
+	if (refcount_dec_and_test(&ctx->refcnt))
+		mana_hwc_put_msg_index(hwc, ctx->msg_id);
+}
+
 static int mana_hwc_verify_resp_msg(const struct hwc_caller_ctx *caller_ctx,
 				    const struct gdma_resp_hdr *resp_msg,
 				    u32 resp_len)
 {
+	if (!caller_ctx->output_buf)
+		return -EPROTO;
+
 	if (resp_len < sizeof(*resp_msg))
 		return -EPROTO;
 
@@ -80,32 +99,59 @@ static void mana_hwc_handle_resp(struct hw_channel_context *hwc, u32 resp_len,
 				 struct hwc_work_request *rx_req, u16 msg_id)
 {
 	const struct gdma_resp_hdr *resp_msg = rx_req->buf_va;
+	struct gdma_resource *r = &hwc->inflight_msg_res;
+	const struct gdma_resp_hdr *out;
 	struct hwc_caller_ctx *ctx;
+	bool do_complete = false;
+	bool do_release = false;
+	unsigned long flags;
 	int err;
 
-	if (!test_bit(msg_id, hwc->inflight_msg_res.map)) {
+	spin_lock_irqsave(&r->lock, flags);
+
+	if (msg_id >= r->size || !test_bit(msg_id, r->map)) {
+		spin_unlock_irqrestore(&r->lock, flags);
 		dev_err(hwc->dev, "hwc_rx: invalid msg_id = %u\n", msg_id);
 		mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
 		return;
 	}
 
 	ctx = hwc->caller_ctx + msg_id;
-	err = mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
-	if (err)
-		goto out;
+	if (!ctx->resp_pending) {
+		spin_unlock_irqrestore(&r->lock, flags);
+		dev_err(hwc->dev, "hwc_rx: unexpected reply for msg_id = %u\n",
+			msg_id);
+		mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
+		return;
+	}
 
-	ctx->status_code = resp_msg->status;
+	ctx->resp_pending = false;
+	do_release = true;
 
-	memcpy(ctx->output_buf, resp_msg, resp_len);
-out:
-	ctx->error = err;
+	if (!ctx->responded) {
+		ctx->responded = true;
+		err = mana_hwc_verify_resp_msg(ctx, resp_msg, resp_len);
+		if (!err) {
+			memcpy(ctx->output_buf, resp_msg, resp_len);
+			out = ctx->output_buf;
+			ctx->status_code = out->status;
+		}
+		ctx->error = err;
+		do_complete = true;
+	}
+
+	spin_unlock_irqrestore(&r->lock, flags);
 
 	/* Must post rx wqe before complete(), otherwise the next rx may
 	 * hit no_wqe error.
 	 */
 	mana_hwc_post_rx_wqe(hwc->rxq, rx_req);
 
-	complete(&ctx->comp_event);
+	if (do_complete)
+		complete(&ctx->comp_event);
+
+	if (do_release)
+		hwc_ctx_put(hwc, ctx);
 }
 
 static void mana_hwc_init_event_handler(void *ctx, struct gdma_queue *q_self,
@@ -630,14 +676,31 @@ static int mana_hwc_post_tx_wqe(const struct hwc_wq *hwc_txq,
 static int mana_hwc_init_inflight_msg(struct hw_channel_context *hwc,
 				      u16 num_msg)
 {
+	struct hwc_caller_ctx *ctx;
 	int err;
+	int i;
 
 	sema_init(&hwc->sema, num_msg);
 
 	err = mana_gd_alloc_res_map(num_msg, &hwc->inflight_msg_res);
-	if (err)
+	if (err) {
 		dev_err(hwc->dev, "Failed to init inflight_msg_res: %d\n", err);
-	return err;
+		return err;
+	}
+
+	ctx = kzalloc_objs(*ctx, num_msg);
+	if (!ctx) {
+		mana_gd_free_res_map(&hwc->inflight_msg_res);
+		return -ENOMEM;
+	}
+
+	for (i = 0; i < num_msg; i++)
+		init_completion(&ctx[i].comp_event);
+
+	hwc->caller_ctx = ctx;
+	hwc->num_inflight_msg = num_msg;
+
+	return 0;
 }
 
 static int mana_hwc_test_channel(struct hw_channel_context *hwc, u16 q_depth,
@@ -646,7 +709,6 @@ static int mana_hwc_test_channel(struct hw_channel_context *hwc, u16 q_depth,
 	struct gdma_context *gc = hwc->gdma_dev->gdma_context;
 	struct hwc_wq *hwc_rxq = hwc->rxq;
 	struct hwc_work_request *req;
-	struct hwc_caller_ctx *ctx;
 	int err;
 	int i;
 
@@ -658,15 +720,6 @@ static int mana_hwc_test_channel(struct hw_channel_context *hwc, u16 q_depth,
 			return err;
 	}
 
-	ctx = kzalloc_objs(*ctx, q_depth);
-	if (!ctx)
-		return -ENOMEM;
-
-	for (i = 0; i < q_depth; ++i)
-		init_completion(&ctx[i].comp_event);
-
-	hwc->caller_ctx = ctx;
-
 	return mana_gd_test_eq(gc, hwc->cq->gdma_eq);
 }
 
@@ -765,7 +818,6 @@ static int mana_hwc_init_queues(struct hw_channel_context *hwc, u16 q_depth,
 		goto out;
 	}
 
-	hwc->num_inflight_msg = q_depth;
 	hwc->max_req_msg_size = max_req_msg_size;
 
 	return 0;
@@ -904,18 +956,23 @@ void mana_hwc_destroy_channel(struct gdma_context *gc)
 int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 			  const void *req, u32 resp_len, void *resp)
 {
+	struct gdma_resource *r = &hwc->inflight_msg_res;
 	struct hwc_work_request *tx_wr;
 	struct hwc_wq *txq = hwc->txq;
 	struct gdma_req_hdr *req_msg;
 	struct hwc_caller_ctx *ctx;
+	bool drop_resp = false;
+	unsigned long flags;
 	u32 dest_vrcq;
 	u32 dest_vrq;
 	u32 command;
+	u32 timeout;
 	u16 msg_id;
 	int err;
 
 	mana_hwc_get_msg_index(hwc, &msg_id);
 
+	ctx = hwc->caller_ctx + msg_id;
 	tx_wr = &txq->msg_buf->reqs[msg_id];
 
 	if (req_len > tx_wr->buf_len) {
@@ -925,10 +982,6 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 		goto out;
 	}
 
-	ctx = hwc->caller_ctx + msg_id;
-	ctx->output_buf = resp;
-	ctx->output_buflen = resp_len;
-
 	req_msg = (struct gdma_req_hdr *)tx_wr->buf_va;
 	if (req)
 		memcpy(req_msg, req, req_len);
@@ -938,6 +991,17 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 	tx_wr->msg_size = req_len;
 	command = req_msg->req.msg_type;
 
+	spin_lock_irqsave(&r->lock, flags);
+	reinit_completion(&ctx->comp_event);
+	ctx->output_buf = resp;
+	ctx->output_buflen = resp_len;
+	ctx->error = 0;
+	ctx->status_code = 0;
+	ctx->responded = false;
+	ctx->resp_pending = true;
+	refcount_inc(&ctx->refcnt);
+	spin_unlock_irqrestore(&r->lock, flags);
+
 	/* The hardware reports the HWC destination queues through
 	 * HWC_INIT_DATA_DEST_RQ_ID and HWC_INIT_DATA_DEST_CQ_ID, and
 	 * always supplies values that are valid for this function, so no
@@ -949,21 +1013,55 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 	err = mana_hwc_post_tx_wqe(txq, tx_wr, dest_vrq, dest_vrcq, false);
 	if (err) {
 		dev_err(hwc->dev, "HWC: Failed to post send WQE: %d\n", err);
+		spin_lock_irqsave(&r->lock, flags);
+		if (!ctx->responded) {
+			ctx->output_buf = NULL;
+			ctx->output_buflen = 0;
+			ctx->responded = true;
+			drop_resp = ctx->resp_pending;
+			ctx->resp_pending = false;
+		}
+		spin_unlock_irqrestore(&r->lock, flags);
+
+		if (drop_resp)
+			hwc_ctx_put(hwc, ctx);
 		goto out;
 	}
 
+	timeout = READ_ONCE(hwc->hwc_timeout);
 	if (!wait_for_completion_timeout(&ctx->comp_event,
-					 (msecs_to_jiffies(hwc->hwc_timeout)))) {
-		if (hwc->hwc_timeout != 0)
-			dev_err(hwc->dev, "Command 0x%x timed out: %u ms\n",
-				command, hwc->hwc_timeout);
+					 msecs_to_jiffies(timeout))) {
+		bool timed_out = false;
+
+		spin_lock_irqsave(&r->lock, flags);
+		if (!ctx->responded) {
+			ctx->output_buf = NULL;
+			ctx->output_buflen = 0;
+			ctx->responded = true;
+			drop_resp = ctx->resp_pending;
+			ctx->resp_pending = false;
+			timed_out = true;
+		}
+		spin_unlock_irqrestore(&r->lock, flags);
 
-		/* Reduce further waiting if HWC no response */
-		if (hwc->hwc_timeout > 1)
-			hwc->hwc_timeout = 1;
+		if (timed_out) {
+			if (timeout != 0)
+				dev_err(hwc->dev,
+					"Command 0x%x timed out: %u ms\n",
+					command, timeout);
 
-		err = -ETIMEDOUT;
-		goto out;
+			/* Reduce further waiting if HWC no response */
+			if (READ_ONCE(hwc->hwc_timeout) > 1)
+				WRITE_ONCE(hwc->hwc_timeout, 1);
+
+			if (drop_resp)
+				hwc_ctx_put(hwc, ctx);
+
+			err = -ETIMEDOUT;
+			goto out;
+		}
+
+		wait_for_completion(&ctx->comp_event);
 	}
 
 	if (ctx->error) {
@@ -983,6 +1081,6 @@ int mana_hwc_send_request(struct hw_channel_context *hwc, u32 req_len,
 		goto out;
 	}
 out:
-	mana_hwc_put_msg_index(hwc, msg_id);
+	hwc_ctx_put(hwc, ctx);
 	return err;
 }
diff --git a/include/net/mana/hw_channel.h b/include/net/mana/hw_channel.h
index 1738219d8108..d152d9a7040c 100644
--- a/include/net/mana/hw_channel.h
+++ b/include/net/mana/hw_channel.h
@@ -4,6 +4,8 @@
 #ifndef _HW_CHANNEL_H
 #define _HW_CHANNEL_H
 
+#include <linux/refcount.h>
+
 #define DEFAULT_LOG2_THROTTLING_FOR_ERROR_EQ  4
 
 #define HW_CHANNEL_MAX_REQUEST_SIZE  0x1000
@@ -173,6 +175,11 @@ struct hwc_caller_ctx {
 
 	u32 error; /* Linux error code */
 	u32 status_code;
+
+	refcount_t refcnt;
+	u16 msg_id;
+	bool responded;
+	bool resp_pending;
 };
 
 struct hw_channel_context {
-- 
2.43.0

