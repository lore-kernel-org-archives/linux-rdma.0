Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724248;
	b=kZKUPj6k2RIYvVlk3OoprvtTPMYpUdJxZbPTM55YjndNpXHqYiwNXxnKOF6CN052UKlE
	 Xzs6KTUK6gqHuo7m1fdhzPlWfTKImxCEQspef08aa8E7U/QdbistK766dPN2bE9D9dgKF
	 9IjeK6SS7e8timFOjV1rR1YK3QdqqymAlypRiGSs+GuJOAAWYjFa4ru0qvCTy4o5W50G7
	 rWzE4xP9JKzEdJZ8JV9Sx+pct/7gewTn05hdJDxUjLU6uVqXw8c/dPFtb692rfLHL6XR3
	 wxMm8c6OLpBFnPlZBFUVdB0O9M1odjhtNTeKQ9BRR7sr1t9HVXuyut9QUwEyh7a151A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SsSi6i+hZKk0gAgQ2JLNvX429BhR/Du4eqQrlPBYLno=;
	b=yUaVROx9uujKKhI48MQ0V/1vh84hX3bBnMzU8W9rtALt0S6/BIGVoSXGZZHoe5mf4ogu
	 zBAzC7EG/jYm9+YqG+JuM0Sur8V3Qj/glH9kbviWpA+jIh5wINGl2zfP8n6tN1E4HOIZa
	 JgbecthRNjD8vYaTtWW+sMdYCVpf0wBZlZ6iDh7zQn/sBFivb2qZeUZE1ZgIWt59XuDHg
	 0pjrC5X9HrvuETYFp8Q66nEB+nQrKJsjQnKBx9+fvX+acoXMPN50EKv/3beCI6WIzKvfW
	 nyCwnAl1kznNmdMhi4JkAtCqazSpgEAIusZ+/xjAvBUzdJWZSQPQ6bjvE11ikM5FHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBylBMhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B12606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 23:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBylBMhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3311F000D9;
	Sat, 19 Dec 2026 23:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724247;
	bh=SsSi6i+hZKk0gAgQ2JLNvX429BhR/Du4eqQrlPBYLno=;
	h=From:To:Cc:Subject:Date;
	b=RBylBMhK07KH1k1BPg1QWRJttOOv4iWVn4zmc4czNFJjzpIdDyaAmB8l+/R1pNWV+
	 mYKkNprjYnNwsZMR+z8fXtEj3TEy1VheT9tApPRYb8yAfjkz0RyZACGkVKb0Q7/9ZZ
	 we3Cs3zhpc1BI4fMCKQMd4eqtL00r0MKQXciLWVhAvaSfnDJ4fqchUrrb7dyT6pGPs
	 Ojz2A9EIvmHK+oGZe9Fw7IJ+44F7Z+LdOx2wbysFTVG95Gb2sTZhlLrSAvS6hmCrOR
	 RfoxJ2wJ2gNleGgq4wlUM9MEBIOUufO6E8kMlsyxDFtRUsjuy8Wdw8eOQqwFXCcWUD
	 7ltvPaAZqMSQQ==
From: Sasha Levin <sashal@kernel.org>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH] IB/rdmavt: Fix lock order inversion in rvt_ruc_loopback()
Date: Sat, 19 Dec 2026 18:50:46 -0500
Message-ID: <20261219235046.3711200-1-sashal@kernel.org>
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

rvt_ruc_loopback() takes the sending QP's s_lock and then its r_lock
around rvt_send_complete() and rvt_error_qp(). rvt_modify_qp(),
rvt_reset_qp(), rvt_qp_mr_clean() and rvt_rc_timeout() take the same
two locks in the opposite order. A looped send that completes while
another thread modifies or destroys the QP, or deregisters an MR of its
PD, can leave both CPUs spinning with interrupts disabled: a hard
lockup. On hfi1 this path handles every RC and UC QP whose destination
is the local port, unless the loopback module parameter is set.

Take r_lock before s_lock wherever rvt_ruc_loopback() locks the sending
QP, and keep both held while the send queue is walked and completed, so
rvt_send_complete() and rvt_error_qp() still run with both locks held.

Found with slockdep.

Fixes: 22cbc6c2681a ("IB/rdmavt: add missing locks in rvt_ruc_loopback")
Fixes: 4d809f69695d ("IB/rdmavt: add lock to call to rvt_error_qp to prevent a race condition")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on rdma.git for-next; qp.c is the same in mainline.

This was reported in 2022 ("[BUG] infiniband: sw: rdmavt: possible ABBA
deadlocks in rvt_ruc_loopback()") and in 2025 ("[BUG] IB/rdmavt: Potential
deadlocks in function rvt_ruc_loopback()"). The 2025 fix "IB/rdmavt: Fix
lock dependency in rvt_send/recv_cq" called a plain swap overkill; it was
not taken and has not been reposted. The current code already takes
r_lock around every looped completion, so this adds one r_lock
acquisition per call and one on the RNR retry path. This change adds no
helper that drops a lock its caller holds. r_lock is now also held while
the send queue is scanned and while an error-state batch is flushed, so a
sender in a pair of loopback QPs sending to each other can now also wait
for the peer's copy at entry, not only at completion.

The hfi2 series posted for for-next (v5) also sends RC and UC traffic to
the local port through rvt_ruc_loopback(), and its TODO folds rdmavt into
hfi2 only after hfi2 is accepted, so hfi1 and hfi2 both need this until
then.

 drivers/infiniband/sw/rdmavt/qp.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
index 3602b9ff2196a..ba2c496db7bf6 100644
--- a/drivers/infiniband/sw/rdmavt/qp.c
+++ b/drivers/infiniband/sw/rdmavt/qp.c
@@ -2922,7 +2922,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 	qp = rvt_lookup_qpn(ib_to_rvt(sqp->ibqp.device), rvp,
 			    sqp->remote_qpn);
 
-	spin_lock_irqsave(&sqp->s_lock, flags);
+	spin_lock_irqsave(&sqp->r_lock, flags);
+	spin_lock(&sqp->s_lock);
 
 	/* Return if we are already busy processing a work request. */
 	if ((sqp->s_flags & (RVT_S_BUSY | RVT_S_ANY_WAIT)) ||
@@ -2954,7 +2955,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 		if (++sqp->s_cur >= sqp->s_size)
 			sqp->s_cur = 0;
 	}
-	spin_unlock_irqrestore(&sqp->s_lock, flags);
+	spin_unlock(&sqp->s_lock);
+	spin_unlock_irqrestore(&sqp->r_lock, flags);
 
 	if (!qp) {
 		send_status = loopback_qp_drop(rvp, sqp);
@@ -3123,13 +3125,12 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 
 send_comp:
 	spin_unlock_irqrestore(&qp->r_lock, flags);
-	spin_lock_irqsave(&sqp->s_lock, flags);
+	spin_lock_irqsave(&sqp->r_lock, flags);
+	spin_lock(&sqp->s_lock);
 	rvp->n_loop_pkts++;
 flush_send:
 	sqp->s_rnr_retry = sqp->s_rnr_retry_cnt;
-	spin_lock(&sqp->r_lock);
 	rvt_send_complete(sqp, wqe, send_status);
-	spin_unlock(&sqp->r_lock);
 	if (local_ops) {
 		atomic_dec(&sqp->local_ops_pending);
 		local_ops = 0;
@@ -3152,7 +3153,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 	if (sqp->s_rnr_retry_cnt < 7)
 		sqp->s_rnr_retry--;
 	spin_unlock_irqrestore(&qp->r_lock, flags);
-	spin_lock_irqsave(&sqp->s_lock, flags);
+	spin_lock_irqsave(&sqp->r_lock, flags);
+	spin_lock(&sqp->s_lock);
 	if (!(ib_rvt_state_ops[sqp->state] & RVT_PROCESS_RECV_OK))
 		goto clr_busy;
 	rvt_add_rnr_timer(sqp, qp->r_min_rnr_timer <<
@@ -3182,19 +3184,17 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 serr:
 	spin_unlock_irqrestore(&qp->r_lock, flags);
 serr_no_r_lock:
-	spin_lock_irqsave(&sqp->s_lock, flags);
-	spin_lock(&sqp->r_lock);
+	spin_lock_irqsave(&sqp->r_lock, flags);
+	spin_lock(&sqp->s_lock);
 	rvt_send_complete(sqp, wqe, send_status);
-	spin_unlock(&sqp->r_lock);
 	if (sqp->ibqp.qp_type == IB_QPT_RC) {
 		int lastwqe;
 
-		spin_lock(&sqp->r_lock);
 		lastwqe = rvt_error_qp(sqp, IB_WC_WR_FLUSH_ERR);
-		spin_unlock(&sqp->r_lock);
 
 		sqp->s_flags &= ~RVT_S_BUSY;
-		spin_unlock_irqrestore(&sqp->s_lock, flags);
+		spin_unlock(&sqp->s_lock);
+		spin_unlock_irqrestore(&sqp->r_lock, flags);
 		if (lastwqe) {
 			struct ib_event ev;
 
@@ -3208,7 +3208,8 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 clr_busy:
 	sqp->s_flags &= ~RVT_S_BUSY;
 unlock:
-	spin_unlock_irqrestore(&sqp->s_lock, flags);
+	spin_unlock(&sqp->s_lock);
+	spin_unlock_irqrestore(&sqp->r_lock, flags);
 done:
 	rcu_read_unlock();
 }
-- 
2.53.0

