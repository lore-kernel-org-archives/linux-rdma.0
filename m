Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680625;
	b=3A9Nhiba0mqTqfEQp6nhoxGaYG/mTfRyBnQRaVQmcGEXBZyFU9N34LWbfoM3LTs+pDAO
	 Fhhagx9Ab2NTvWylnP5yctK+QIQyjRP7qlydOTFduUVa1Xm5dlTmSPhkw97Mj/YX6LF4O
	 vM8cGHmwv1zeU/FspaJzbA4ZoXucL/rU21v/2NAw8WricXfEUV+TGdAurYEwJxdCBx2Vs
	 icD12dRwxGsBUwdGih1kc6Clh9cWGRYal2ckwNacPW83pc54h/GJf16VlnLnLZxWLeMH5
	 mIx8Be5WmtiMkgJI9dDg0FTSgzBOU3KDHXcNI7pMJLmGAtKwjkuhGumqkgqF/rINBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L9hxtQnglI4xI2OZ38Vh5K/PkBmeBxSCg+kRnHYjOyw=;
	b=pvXi0X2iGWJ6Ml9RXH+kZcmj8Yt4PCdfPC9CFsPMcYI6QgOLStYmI5eLfGMKxX3JvarO
	 JiwxalqhTS2QVYn/9LVxjLyHfuk2z6nJEZJjNItNQT/Pxyq62bCDayKhwwx7zyGRiWTG7
	 2jL89RnJvzeRouTqLdJEJcKaiEOXNrc8O2yGG/C53OPpXnHTduLna/5msY3s9PkTE32ek
	 +rdQYLHbaUQVhJuQoeaTQfR4UxvCRCH7nkVFwSTeZ7C0D6Hlpyt7lGZG4U5bovUv+SbCu
	 kngxMRLx66wmWbehjJ0mVRyYX9YM+Kh9Byg6lP47+XNjUrUKKg0quC13H7TycbNACrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8MgkTWQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEA1606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 11:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8MgkTWQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4061F000D9;
	Sat, 19 Dec 2026 11:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680625;
	bh=L9hxtQnglI4xI2OZ38Vh5K/PkBmeBxSCg+kRnHYjOyw=;
	h=From:To:Cc:Subject:Date;
	b=Q8MgkTWQwMI3JTLTiwf56jw3ULfEwncbh1DtIQ8naioodfe3DwnnK5uQOaS+/UT01
	 TXiJJ/w9cu6E1XH7aUF+bIcwr+b3C7C06JwAVsPknLzdz5cNyFGWHYprk/+aNNw/bV
	 rPN/TQ3go3NhmBi+pgOwX5WO+oCX4Zsc+Od+V1/FD5e9okehTHI0ySXEZOdiDEvPCn
	 beWKdRmJmgnGxESA6Ov9E9bXnqFc1EFEj3+NLRg+4VMmlQApskvT8z+3GuNLnlaJgt
	 e7ZPUCiYoAeDJHLN15cqL/IahMA3pCfxEwTXjCA+c0x70hdToC1UtBn8iGGfJc1ARy
	 vlzcPrUuUah+w==
From: Sasha Levin <sashal@kernel.org>
To: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Somnath Kotur <somnath.kotur@broadcom.com>,
	linux-rdma@vger.kernel.org
Subject: [PATCH rdma-next v2] RDMA/bnxt_re: Don't sleep in the UD QP stall workaround
Date: Sat, 19 Dec 2026 06:43:43 -0500
Message-ID: <20261219114343.1551469-1-sashal@kernel.org>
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

Do the RTS to RTS modify from a per-QP work item instead, serialised
with bnxt_re_modify_qp() by a new per-QP mutex and skipped if the QP
has left RTS by then, and cancel the work when the QP is destroyed.
The commit that added the workaround says the hardware stalls after
0x800000 WQEs; the refresh is requested at 0x400000, so the work item
has 0x400000 WQEs of margin.

Found with slockdep.

Fixes: 3fb755b3d580 ("RDMA/bnxt_re: Add HW workaround for avoiding stall for UD QPs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- Serialise the work with bnxt_re_modify_qp() through a per-QP mutex and check the state under it.
- Send the refresh with bnxt_qplib_modify_qp() so the work never overwrites an error state set on the QP by bnxt_qplib_mark_qp_error().

v1: https://lore.kernel.org/all/20261218164753.3544136-1-sashal@kernel.org/

Not tested on hardware, I have no pre-P5 adapter.

With this change the RTS to RTS refresh can run after more WQEs have
been posted. Is that fine for the stall, or does the refresh have to
complete before the next doorbell?

 drivers/infiniband/hw/bnxt_re/ib_verbs.c | 33 +++++++++++++++++++-----
 drivers/infiniband/hw/bnxt_re/ib_verbs.h |  2 ++
 2 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
index 172a2b20a6465..0e21b68b452d5 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -1018,6 +1018,7 @@ int bnxt_re_destroy_qp(struct ib_qp *ib_qp, struct ib_udata *udata)
 
 	bnxt_re_debug_rem_qpinfo(rdev, qp);
 
+	cancel_work_sync(&qp->hw_stall_work);
 	bnxt_qplib_flush_cqn_wq(&qp->qplib_qp);
 
 	bnxt_qplib_destroy_qp(&rdev->qplib_res, &qp->qplib_qp);
@@ -1930,6 +1931,8 @@ static int bnxt_re_add_unique_gid(struct bnxt_re_dev *rdev)
 	return rc;
 }
 
+static void bnxt_re_ud_qp_hw_stall_work(struct work_struct *work);
+
 int bnxt_re_create_qp(struct ib_qp *ib_qp, struct ib_qp_init_attr *qp_init_attr,
 		      struct ib_udata *udata)
 {
@@ -2026,6 +2029,8 @@ int bnxt_re_create_qp(struct ib_qp *ib_qp, struct ib_qp_init_attr *qp_init_attr,
 		rdev->gsi_ctx.gsi_qp = qp;
 	spin_lock_init(&qp->sq_lock);
 	spin_lock_init(&qp->rq_lock);
+	mutex_init(&qp->modify_lock);
+	INIT_WORK(&qp->hw_stall_work, bnxt_re_ud_qp_hw_stall_work);
 	INIT_LIST_HEAD(&qp->list);
 	mutex_lock(&rdev->qp_lock);
 	list_add_tail(&qp->list, &rdev->qp_list);
@@ -2441,6 +2446,25 @@ static int bnxt_re_modify_shadow_qp(struct bnxt_re_dev *rdev,
 	return rc;
 }
 
+static void bnxt_re_ud_qp_hw_stall_work(struct work_struct *work)
+{
+	struct bnxt_re_qp *qp = container_of(work, struct bnxt_re_qp,
+					     hw_stall_work);
+	struct bnxt_re_dev *rdev = qp->rdev;
+
+	guard(mutex)(&qp->modify_lock);
+	if (qp->qplib_qp.cur_qp_state != CMDQ_MODIFY_QP_NEW_STATE_RTS ||
+	    qp->qplib_qp.state != CMDQ_MODIFY_QP_NEW_STATE_RTS)
+		return;
+
+	qp->qplib_qp.modify_flags = CMDQ_MODIFY_QP_MODIFY_MASK_STATE;
+	qp->qplib_qp.ext_modify_flags = 0;
+	if (bnxt_qplib_modify_qp(&rdev->qplib_res, &qp->qplib_qp))
+		return;
+	if (qp->ib_qp.qp_type == IB_QPT_GSI && rdev->gsi_ctx.gsi_sqp)
+		bnxt_re_modify_shadow_qp(rdev, qp, IB_QP_STATE);
+}
+
 static bool bnxt_re_is_modify_ok(enum ib_qp_attr_mask ext_mask,
 				 enum ib_qp_type type, enum ib_qp_state cur,
 				 enum ib_qp_state next)
@@ -2469,6 +2493,8 @@ int bnxt_re_modify_qp(struct ib_qp *ib_qp, struct ib_qp_attr *qp_attr,
 	unsigned int flags;
 	u8 nw_type;
 
+	guard(mutex)(&qp->modify_lock);
+
 	rc = ib_no_udata_io(udata);
 	if (rc)
 		return rc;
@@ -3215,12 +3241,7 @@ static void bnxt_ud_qp_hw_stall_workaround(struct bnxt_re_qp *qp)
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
index d12cadaef10c5..b610098ef28fb 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.h
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.h
@@ -89,6 +89,7 @@ struct bnxt_re_qp {
 	struct bnxt_re_dev	*rdev;
 	spinlock_t		sq_lock;	/* protect sq */
 	spinlock_t		rq_lock;	/* protect rq */
+	struct mutex		modify_lock;	/* serialise modify_qp */
 	struct bnxt_qplib_qp	qplib_qp;
 	struct ib_umem		*sumem;
 	struct ib_umem		*rumem;
@@ -99,6 +100,7 @@ struct bnxt_re_qp {
 	struct bnxt_re_cq	*rcq;
 	struct dentry		*dentry;
 	struct bnxt_re_dbr_obj *dbr_obj; /* doorbell region */
+	struct work_struct	hw_stall_work;
 };
 
 struct bnxt_re_cq {
-- 
2.53.0

