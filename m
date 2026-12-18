Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612476;
	b=y1zdVojL4doBvw9Cl4JkewOPNI60Sv8mBMyDitWQLNcSjCLLm07EA0bXRO7zXZYMzztJ
	 wNw9qzU9EQo4e2cvd1n+yuuOEgyZ4RKBYOqP9vL/pCFUP2/O4rY0CmOnn2KqpKsABhLap
	 wqyRNt/AEJ8WainYzrHbGzOEi70oCrqie/SGuoOxEpwiwBgC2meM8rh2JpQ2/h9pRitu0
	 6qZ+90KVYcZqQvlGE73XJ2d+ZsM7J54M9x/k2yxlR3t6RDKYtA6OYrYSc1HlKRpTWPI7S
	 uuojff2FOMZ4IPYoIcGcY0QzeFObyRcgz/vEf79xBIO2rIGEaO8a7cr9hmG1RPQ9qGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=25s+FvL6ltoRVpCeWTfpJiQsXlqZd9LvqsXHMTKsx50=;
	b=ebbijju1pVsd+YGpmqvglSpB0qjMCnS8JXsNyM3sMxiYFWqFiyD6dklL2hO/G9Ye7wny
	 R5TVB6FYzGKqGfaCcxiGYzTtkI9OgXvGXaqLjl8ZOO+Pd7civaUyvYl1rxE6fAUW88Nh9
	 uHE23tN3yfjqcngTHIBq2qR+W1bodGhLk5F7mXtogA7Y9mLqfILzLvrbmrq/k68tOYKl9
	 SdITs3kVAa6xcucJCTZQHuhjuRIMl9jL9a7KXKDJPTsLlu9bnPNI6t0Lg0BDutDZtjMOC
	 ExZz7lalv29TQxt103YY0LW+eqizniqIha/LTpiPTP11MzCc02D7j7PPq9WfQ9Z8G+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QyF/hGMe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0368C606A332
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 16:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyF/hGMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E8C1F000DB;
	Fri, 18 Dec 2026 16:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612475;
	bh=25s+FvL6ltoRVpCeWTfpJiQsXlqZd9LvqsXHMTKsx50=;
	h=From:To:Cc:Subject:Date;
	b=QyF/hGMehjmVvOfpESBmGKwt3T1+bPgg+C5J8Cwxjz9v4MUITgIIRoyREa63fqf43
	 gZvZZ8QR/n5UqZynV2EUfmkllH4S4kToEJ9YwaOrHKSWgl03SI0A8Bwj6fH5CRX8QH
	 HeKHceN0bHvHPBiJb39mAUnF4Xe0t6xzfSW7VAaswwkEjLurnsOrFLyuhaXjQSejDi
	 2rUXd8UGLaOm6V8Xx9OJvw8/jHf6pPGoDkHT6aQGPKnUQYwkn/L0ra8OJFRmIEUBED
	 o8E6RYUkrjIyEI6DU/b8Z907XId+GzGAbP/tZgNmqW5W1Q+zepLu7iyo6FiXX5fV6R
	 8eAyDd+4VfHvw==
From: Sasha Levin <sashal@kernel.org>
To: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>,
	linux-rdma@vger.kernel.org
Subject: [PATCH] RDMA/bnxt_re: Don't sleep in the UD QP stall workaround
Date: Fri, 18 Dec 2026 11:47:53 -0500
Message-ID: <20261218164753.3544136-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

bnxt_re_post_send() runs bnxt_ud_qp_hw_stall_workaround() with
qp->sq_lock held and IRQs disabled. On pre-P5 chips, when the WQE count
of a UD or GSI QP reaches 0x400000, the workaround calls
bnxt_re_modify_qp(), which can sleep in down() and while waiting for
the firmware response. Callers can be atomic as well: ib_send_mad()
holds its own spinlock around ib_post_send().

Do the RTS to RTS modify from a per-QP work item instead, skip it if
the QP has left RTS by then, and cancel the work when the QP is
destroyed. The hardware stalls after 0x800000 WQEs and the refresh is
requested at 0x400000, so the work item has 0x400000 WQEs of margin.

Found with slockdep.

Fixes: 3fb755b3d580 ("RDMA/bnxt_re: Add HW workaround for avoiding stall for UD QPs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
With this change the RTS to RTS refresh can run after more WQEs have
been posted. Is that fine for the stall, or does the refresh have to
complete before the next doorbell?

 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 24 ++++++++++++++++++------
 drivers/infiniband/hw/bnxt_re/ib_verbs.h |  1 +
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 172a2b20a6465..20134868c12cb 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -1018,6 +1018,7 @@ int bnxt_re_destroy_qp(struct ib_qp *ib_qp, struct ib_udata *udata)
 
 	bnxt_re_debug_rem_qpinfo(rdev, qp);
 
+	cancel_work_sync(&qp->hw_stall_work);
 	bnxt_qplib_flush_cqn_wq(&qp->qplib_qp);
 
 	bnxt_qplib_destroy_qp(&rdev->qplib_res, &qp->qplib_qp);
@@ -1930,6 +1931,21 @@ static int bnxt_re_add_unique_gid(struct bnxt_re_dev *rdev)
 	return rc;
 }
 
+static void bnxt_re_ud_qp_hw_stall_work(struct work_struct *work)
+{
+	struct bnxt_re_qp *qp = container_of(work, struct bnxt_re_qp,
+					     hw_stall_work);
+	int qp_attr_mask;
+	struct ib_qp_attr qp_attr;
+
+	if (qp->qplib_qp.state != CMDQ_MODIFY_QP_NEW_STATE_RTS)
+		return;
+
+	qp_attr_mask = IB_QP_STATE;
+	qp_attr.qp_state = IB_QPS_RTS;
+	bnxt_re_modify_qp(&qp->ib_qp, &qp_attr, qp_attr_mask, NULL);
+}
+
 int bnxt_re_create_qp(struct ib_qp *ib_qp, struct ib_qp_init_attr *qp_init_attr,
 		      struct ib_udata *udata)
 {
@@ -2026,6 +2042,7 @@ int bnxt_re_create_qp(struct ib_qp *ib_qp, struct ib_qp_init_attr *qp_init_attr,
 		rdev->gsi_ctx.gsi_qp = qp;
 	spin_lock_init(&qp->sq_lock);
 	spin_lock_init(&qp->rq_lock);
+	INIT_WORK(&qp->hw_stall_work, bnxt_re_ud_qp_hw_stall_work);
 	INIT_LIST_HEAD(&qp->list);
 	mutex_lock(&rdev->qp_lock);
 	list_add_tail(&qp->list, &rdev->qp_list);
@@ -3215,12 +3232,7 @@ static void bnxt_ud_qp_hw_stall_workaround(struct bnxt_re_qp *qp)
 	     qp->ib_qp.qp_type == IB_QPT_GSI ||
 	     qp->ib_qp.qp_type == IB_QPT_RAW_ETHERTYPE) &&
 	     qp->qplib_qp.wqe_cnt == BNXT_RE_UD_QP_HW_STALL) {
-		int qp_attr_mask;
-		struct ib_qp_attr qp_attr;
-
-		qp_attr_mask = IB_QP_STATE;
-		qp_attr.qp_state = IB_QPS_RTS;
-		bnxt_re_modify_qp(&qp->ib_qp, &qp_attr, qp_attr_mask, NULL);
+		schedule_work(&qp->hw_stall_work);
 		qp->qplib_qp.wqe_cnt = 0;
 	}
 }
diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.h b/drivers/infiniband/hw/bnxt_re/ib_verbs.h
index d12cadaef10c5..7fe86e11060f7 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.h
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.h
@@ -99,6 +99,7 @@ struct bnxt_re_qp {
 	struct bnxt_re_cq	*rcq;
 	struct dentry		*dentry;
 	struct bnxt_re_dbr_obj *dbr_obj; /* doorbell region */
+	struct work_struct	hw_stall_work;
 };
 
 struct bnxt_re_cq {
-- 
2.53.0

