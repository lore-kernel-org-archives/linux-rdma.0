Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710337;
	b=ic7Im2xis0DSncB4d3WWzzBakuicvzpZWA1KbE1gHLBC68pfIutstT5yGneYAjJceXVO
	 oW0VgF/4RdHrtIvCnm44mQorC3E7Tc1CMgc4LaH29GwVDUuQYgzxIORrVSlUH3fdefRjG
	 PD8v0/dyyM8sB+cjReqtV03+CY6CN+Jukga6FDvtpGseeSK/MQLld0MYlENRFnTgXrzep
	 BSuxEIrvLhMyaIqfjEKBWcXs61b/uZo17yy47txn9NiszOMpAOv71LEdYMU4b09W/ROs0
	 DMGAF8Z2Jm5b7PhZxspYUpVjuYuVB+QyAsuCBOf8ddL4AyarjJviKY4IQIEkrVy8dLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710337;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=fLMVKXsoUk8myGMnAU3Xk3WE+nuSsFCsGodOrm8owqY=;
	b=yvMcwK0V4bgePOhSQIPzSZ3PlgqOV/fxolgumHTOYFom27fzEfcR3Hgu6CrgxgAZSTzi
	 GjwkTDxvGp7y4yX8vsDLc1fF78pvRghh+eVzVdr0bvM5chmt/QJPIuQZMQYcuPf2QW1H7
	 5/agv9Al/ifFfVOuLHw8Hv9krkTzzFtSY5cHpVZG7WfB67HA+wKTQasIECmbmpJu7BHgY
	 oEbNcURq+Oo88uZcB6Ebchk+c/N8XCF+6wam4H7X4S+raMSMhmEKb1clUPTwHsFOihNyo
	 OFgt949OScRkZvi1EU4wes+aplgDv1xRhDcNGiR9ArBM5T3gr4k2GnBaEqEbL9Z12tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF781606A684
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 09:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF781606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4k0MTD0mFWzLlYX;
	Thu, 31 Dec 2026 17:43:44 +0800 (CST)
Received: from dggpemr200004.china.huawei.com (unknown [7.185.36.180])
	by mail.maildlp.com (Postfix) with ESMTPS id 3CFCE405AB;
	Thu, 31 Dec 2026 17:45:32 +0800 (CST)
Received: from kwepemq100001.china.huawei.com (7.202.195.43) by
 dggpemr200004.china.huawei.com (7.185.36.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 17:45:32 +0800
Received: from localhost.localdomain (10.50.163.32) by
 kwepemq100001.china.huawei.com (7.202.195.43) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 17:45:31 +0800
From: Junxian Huang <huangjunxian6@hisilicon.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <tangchengchang@huawei.com>, <huangjunxian6@hisilicon.com>,
	<linuxarm@huawei.com>
Subject: [PATCH v3 for-next] RDMA/hns: Fix hung task in drain QP flow
Date: Thu, 31 Dec 2026 17:45:31 +0800
Message-ID: <20261231094531.823268-1-huangjunxian6@hisilicon.com>
X-Mailer: git-send-email 2.33.0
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
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemq100001.china.huawei.com (7.202.195.43)

There are several cases that may lead to an infinite wait in
wait_for_completion() in the drain QP flow:

1. the asynchronous flush CQE fails and the drain QP flow cannot
   detect it.
2. HW stops generating CQEs due to CQ overflow error or other
   unexpected HW bugs.

Replace wait_for_completion() with wait_for_completion_timeout()
so the drain QP flow won't wait forever. There is also an extreme
scenario where HW is not actually hung, but the processing of
poll CQE flow is simply slow, causing drain QP timeout. So also
add a SW flush on timeout to ensure that no late CQEs will be
consumed after drain QP returns to avoid potential UAF. In the SW
flush process, wq->head is not protected by wq.lock because
ib_drain_qp() doesn't guarantee about posting WRs concurrently.
The late HW CQEs are skipped in the poll process after the SW
flush.

The SW flush is also added to all the error branches in the drain
QP flow to ensure the QP is actually drained in all cases.

Fixes: 354e7a6d448b ("RDMA/hns: Support drain SQ and RQ")
Co-developed-by: Chengchang Tang <tangchengchang@huawei.com>
Signed-off-by: Chengchang Tang <tangchengchang@huawei.com>
Signed-off-by: Junxian Huang <huangjunxian6@hisilicon.com>
---
v3:
* Disable BH when delivering SW flush completions on an IB_POLL_SOFTIRQ CQ
* Move the is_drained check after ib_modify_qp() so a failed QP transition does not block a later drain retry
v2: https://lore.kernel.org/linux-rdma/20261226020124.2074876-1-huangjunxian6@hisilicon.com/
* Stop the CQ poller before the SW flush to avoid racing with the poll context
* Do a SW flush directly instead of posting a new drain WR when the WQ has already been drained
v1: https://lore.kernel.org/linux-rdma/20261218022341.2029344-1-huangjunxian6@hisilicon.com/

 drivers/infiniband/hw/hns/hns_roce_device.h |   1 +
 drivers/infiniband/hw/hns/hns_roce_hw_v2.c  | 150 +++++++++++++++++++-
 2 files changed, 144 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/hw/hns/hns_roce_device.h b/drivers/infiniband/hw/hns/hns_roce_device.h
index 5890ee69247c..6f3b3460ae2e 100644
--- a/drivers/infiniband/hw/hns/hns_roce_device.h
+++ b/drivers/infiniband/hw/hns/hns_roce_device.h
@@ -357,6 +357,7 @@ struct hns_roce_wq {
 	u32		tail;
 	void __iomem	*db_reg;
 	u32		ext_sge_cnt;
+	bool is_drained;
 };
 
 struct hns_roce_sge {
diff --git a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
index a8f319a57f25..a3a135af1e94 100644
--- a/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
+++ b/drivers/infiniband/hw/hns/hns_roce_hw_v2.c
@@ -915,18 +915,126 @@ static void hns_roce_drain_qp_done(struct ib_cq *cq, struct ib_wc *wc)
 	complete(&cqe->done);
 }
 
+static void hns_roce_sw_flush_poll_stop(struct ib_cq *ibcq)
+{
+	if (ibcq->poll_ctx == IB_POLL_DIRECT)
+		return;
+
+	switch (ibcq->poll_ctx) {
+	case IB_POLL_SOFTIRQ:
+		irq_poll_disable(&ibcq->iop);
+		break;
+	case IB_POLL_WORKQUEUE:
+	case IB_POLL_UNBOUND_WORKQUEUE:
+		disable_work_sync(&ibcq->work);
+		break;
+	default:
+		WARN_ON_ONCE(1);
+		break;
+	}
+}
+
+static void hns_roce_sw_flush_poll_start(struct ib_cq *ibcq)
+{
+	if (ibcq->poll_ctx == IB_POLL_DIRECT)
+		return;
+
+	switch (ibcq->poll_ctx) {
+	case IB_POLL_SOFTIRQ:
+		irq_poll_enable(&ibcq->iop);
+		break;
+	case IB_POLL_WORKQUEUE:
+	case IB_POLL_UNBOUND_WORKQUEUE:
+		enable_work(&ibcq->work);
+		break;
+	default:
+		WARN_ON_ONCE(1);
+		break;
+	}
+
+	/* Re-poll in case a completion event was dropped while stopped. */
+	if (ibcq->comp_handler)
+		ibcq->comp_handler(ibcq, ibcq->cq_context);
+}
+
+static void hns_roce_flush_drain_wr(struct ib_cq *ibcq,
+				    struct hns_roce_qp *hr_qp,
+				    struct hns_roce_wq *wq)
+{
+	struct hns_roce_cq *hr_cq = to_hr_cq(ibcq);
+	struct ib_wc wc = {};
+	unsigned long flags;
+	u32 head;
+
+	wc.status = IB_WC_WR_FLUSH_ERR;
+	wc.vendor_err = 0;
+	wc.qp = &hr_qp->ibqp;
+
+	/* Completion callbacks are invoked in the CQ poll context, so the
+	 * poller must be stopped before flushing the WRs to avoid racing
+	 * with the poller.
+	 */
+	hns_roce_sw_flush_poll_stop(ibcq);
+
+	/* Softirq CQ completions are normally invoked with BH disabled, so
+	 * keep the same context when delivering the flush completions.
+	 */
+	if (ibcq->poll_ctx == IB_POLL_SOFTIRQ)
+		local_bh_disable();
+
+	spin_lock_irqsave(&hr_cq->lock, flags);
+	wq->is_drained = true;
+	head = wq->head;
+	spin_unlock_irqrestore(&hr_cq->lock, flags);
+
+	while (true) {
+		struct ib_cqe *cqe;
+
+		spin_lock_irqsave(&hr_cq->lock, flags);
+		if (wq->tail == head) {
+			spin_unlock_irqrestore(&hr_cq->lock, flags);
+			break;
+		}
+		cqe = (struct ib_cqe *)wq->wrid[wq->tail & (wq->wqe_cnt - 1)];
+		wq->tail++;
+		spin_unlock_irqrestore(&hr_cq->lock, flags);
+
+		if (cqe) {
+			wc.wr_cqe = cqe;
+			cqe->done(ibcq, &wc);
+		}
+	}
+
+	if (ibcq->poll_ctx == IB_POLL_SOFTIRQ)
+		local_bh_enable();
+
+	hns_roce_sw_flush_poll_start(ibcq);
+}
+
 static void handle_drain_completion(struct ib_cq *ibcq,
 				    struct hns_roce_drain_cqe *drain,
-				    struct hns_roce_dev *hr_dev)
+				    struct hns_roce_dev *hr_dev,
+				    struct hns_roce_qp *hr_qp,
+				    struct hns_roce_wq *wq)
 {
+#define DRAIN_QP_TMO (HZ * 60)
 #define TIMEOUT (HZ / 10)
 	struct hns_roce_cq *hr_cq = to_hr_cq(ibcq);
 	unsigned long flags;
 	bool triggered;
 
 	if (ibcq->poll_ctx == IB_POLL_DIRECT) {
-		while (wait_for_completion_timeout(&drain->done, TIMEOUT) <= 0)
+		unsigned long end = jiffies + DRAIN_QP_TMO;
+
+		while (wait_for_completion_timeout(&drain->done, TIMEOUT) <= 0) {
+			if (time_after(jiffies, end)) {
+				ibdev_err_ratelimited(&hr_dev->ib_dev,
+						      "Drain qp timeout!\n");
+				hns_roce_flush_drain_wr(ibcq, hr_qp, wq);
+				return;
+			}
 			ib_process_cq_direct(ibcq, -1);
+		}
 		return;
 	}
 
@@ -963,8 +1071,12 @@ static void handle_drain_completion(struct ib_cq *ibcq,
 		ibcq->comp_handler(ibcq, ibcq->cq_context);
 
 waiting_done:
-	if (ibcq->comp_handler)
-		wait_for_completion(&drain->done);
+	if (ibcq->comp_handler) {
+		if (!wait_for_completion_timeout(&drain->done, DRAIN_QP_TMO)) {
+			ibdev_err_ratelimited(&hr_dev->ib_dev, "Drain qp timeout!\n");
+			hns_roce_flush_drain_wr(ibcq, hr_qp, wq);
+		}
+	}
 }
 
 static void hns_roce_v2_drain_rq(struct ib_qp *ibqp)
@@ -983,6 +1095,12 @@ static void hns_roce_v2_drain_rq(struct ib_qp *ibqp)
 		ibdev_err_ratelimited(&hr_dev->ib_dev,
 				      "failed to modify qp during drain rq, ret = %d.\n",
 				      ret);
+		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
+		return;
+	}
+
+	if (hr_qp->rq.is_drained) {
+		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
 		return;
 	}
 
@@ -998,10 +1116,11 @@ static void hns_roce_v2_drain_rq(struct ib_qp *ibqp)
 		ibdev_err_ratelimited(&hr_dev->ib_dev,
 				      "failed to post recv for drain rq, ret = %d.\n",
 				      ret);
+		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->rq);
 		return;
 	}
 
-	handle_drain_completion(cq, &rdrain, hr_dev);
+	handle_drain_completion(cq, &rdrain, hr_dev, hr_qp, &hr_qp->rq);
 }
 
 static void hns_roce_v2_drain_sq(struct ib_qp *ibqp)
@@ -1026,6 +1145,12 @@ static void hns_roce_v2_drain_sq(struct ib_qp *ibqp)
 		ibdev_err_ratelimited(&hr_dev->ib_dev,
 				      "failed to modify qp during drain sq, ret = %d.\n",
 				      ret);
+		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->sq);
+		return;
+	}
+
+	if (hr_qp->sq.is_drained) {
+		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->sq);
 		return;
 	}
 
@@ -1040,10 +1165,11 @@ static void hns_roce_v2_drain_sq(struct ib_qp *ibqp)
 		ibdev_err_ratelimited(&hr_dev->ib_dev,
 				      "failed to post send for drain sq, ret = %d.\n",
 				      ret);
+		hns_roce_flush_drain_wr(cq, hr_qp, &hr_qp->sq);
 		return;
 	}
 
-	handle_drain_completion(cq, &sdrain, hr_dev);
+	handle_drain_completion(cq, &sdrain, hr_dev, hr_qp, &hr_qp->sq);
 }
 
 static void *get_srq_wqe_buf(struct hns_roce_srq *srq, u32 n)
@@ -4228,6 +4354,7 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq *hr_cq,
 	u16 wqe_idx;
 	int ret;
 
+retry:
 	cqe = get_sw_cqe_v2(hr_cq, hr_cq->cons_index);
 	if (!cqe)
 		return -EAGAIN;
@@ -4247,6 +4374,9 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq *hr_cq,
 
 	is_send = !hr_reg_read(cqe, CQE_S_R);
 	if (is_send) {
+		if (unlikely(qp->sq.is_drained))
+			goto retry;
+
 		wq = &qp->sq;
 
 		/* If sg_signal_bit is set, tail pointer will be updated to
@@ -4266,6 +4396,9 @@ static int hns_roce_v2_poll_one(struct hns_roce_cq *hr_cq,
 			wc->wr_id = srq->wrid[wqe_idx];
 			hns_roce_free_srq_wqe(srq, wqe_idx);
 		} else {
+			if (unlikely(qp->rq.is_drained))
+				goto retry;
+
 			wq = &qp->rq;
 			wc->wr_id = wq->wrid[wq->tail & (wq->wqe_cnt - 1)];
 			++wq->tail;
@@ -4288,6 +4421,7 @@ static int hns_roce_v2_poll_cq(struct ib_cq *ibcq, int num_entries,
 	struct hns_roce_cq *hr_cq = to_hr_cq(ibcq);
 	struct hns_roce_qp *cur_qp = NULL;
 	unsigned long flags;
+	u32 cons_index;
 	int npolled;
 
 	spin_lock_irqsave(&hr_cq->lock, flags);
@@ -4304,12 +4438,14 @@ static int hns_roce_v2_poll_cq(struct ib_cq *ibcq, int num_entries,
 		goto out;
 	}
 
+	cons_index = hr_cq->cons_index;
+
 	for (npolled = 0; npolled < num_entries; ++npolled) {
 		if (hns_roce_v2_poll_one(hr_cq, &cur_qp, wc + npolled))
 			break;
 	}
 
-	if (npolled)
+	if (hr_cq->cons_index != cons_index)
 		update_cq_db(hr_dev, hr_cq);
 
 out:
-- 
2.33.0

