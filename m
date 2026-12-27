Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397446;
	b=Yqhk+RmOCqNbZkWtxBNRv6A6yeXs4EGmkVNCAQ6RvupTGwia3kFZXd5JypFvI2D7zlma
	 TGJLId74ai1BBCwrF0dre6wY+p0nc3uJ7ROVFqnXA0tLW+XswFabXVzntvKXC6GLUqPOQ
	 xQQCsSi4M1CNLCgPghPnTS+f7uNM3yu+wJgNDV9lobrEkgPHNN8OQOoTfDGyrGVtN/LSo
	 iE89zCih/J5/H4ejLdn9BF8jvsvST0qMI2ZOi5UwkFn3ejmv/nW2p/VnDEqdunDvMreNF
	 s6wB30J79lldOIkJXoUMTKCuQH5mf3ogbtCt7e7+3RgoDfyiwT/y/XPchwsqLj4s78g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xsAi/k0AUu8w7sOcn4ZBtylcWUrkZ3gZy5tOv1ifRV8=;
	b=cJ52rshaNPk9TunONKX6kjnCl7kU9T+X0p4fjz+Bxrgr/CIzBO/jaK2+KWHBxkyHUzsh
	 vXWUj2MpGLTPvzKCmxs5d7nFokdRkuGkOAK/sCjyCYviASd1tc13aIZNP1d74ZhKLrk4H
	 qHmUrG3BlC5MCjALMoGg0rqeG6vFosGnERgf5Jwx5wLFTHygrJ30yAEkpMntwIWCYjSO5
	 edZdh0wQac0ZbajABY/hkosrpF4DAIPyhPvqQmNDm/DUXa+9jyDIH33MErhregBNVR8+m
	 UT0Xj41zfBmoLdoYJLEoja9fzYefOS5vvqrK+2rTEsQIB13fadoC10dYzu2tBeP9b+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA+Q23EE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E90606A31A;
	Sun, 27 Dec 2026 18:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eA+Q23EE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B81C1F000D9;
	Sun, 27 Dec 2026 18:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397446;
	bh=xsAi/k0AUu8w7sOcn4ZBtylcWUrkZ3gZy5tOv1ifRV8=;
	h=From:To:Cc:Subject:Date;
	b=eA+Q23EEXLGirbNlrR0cff3NFnnu+RY49qHQUl7hTE6b08ccnmMgliL/l7yJO4kF0
	 YTTQpEZKEAH5cEkiLEPBlXobURa3X/FyPjCxTPJchEnYUAGxot4dAbWJ/z7HFGgEZ9
	 9M1fw08cWyifFIDKa/6l4MWMH2/SI/Cu4SZXvuFMZ5RPlmPOJYHevWwAAWX72JbM1s
	 03i2hqk+nzjvJekPAa9sgNm4g9xIcofbvJS7xFssE75AIfixrDqqyedERaR9GFNYh1
	 wbICtQqkzSIjoN+qYD0LQ4VGK6OJYpPLIFAy6rBLO0VbzqQyEW7W/Xbb0o2mvT8aRQ
	 v7HXlHqXg7w/w==
From: Roman Gushchin <roman@kernel.org>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roman Gushchin <roman@kernel.org>
Subject: [PATCH] IB/rdmavt: fix ABBA spinlock deadlock in rvt_ruc_loopback()
Date: Sun, 27 Dec 2026 10:50:39 -0800
Message-ID: <20261227185040.2868137-1-roman@kernel.org>
X-Mailer: git-send-email 2.98.0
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

Every other multi-lock site in drivers/infiniband/sw/rdmavt/qp.c
(including rvt_qp_mr_clean(), rvt_reset_qp(), rvt_modify_qp(), and
rvt_destroy_qp()) acquires the QP locks in the canonical order:

  r_lock -> s_hlock -> s_lock

However, rvt_ruc_loopback() acquires sqp->s_lock before sqp->r_lock in
both its normal completion/flush path (flush_send:) and its error path
(serr_no_r_lock:).  This creates an ABBA spinlock deadlock when RDMA
loopback traffic on a QP runs concurrently with MR deregistration
(rvt_qp_mr_clean()) or QP state transitions (rvt_modify_qp()), as
confirmed by Lockdep on v7.4-rc5:

  ======================================================
  WARNING: possible circular locking dependency detected
  7.4.0-rc5 #1 Not tainted
  ------------------------------------------------------
  swapper/0/1 is trying to acquire lock:
  (&sqp->r_lock){....}-{3:3}, at: rvt_ruc_loopback+0x740/0x920

  but task is already holding lock:
  (&sqp->s_lock){....}-{3:3}, at: rvt_ruc_loopback+0x180/0x920

  which lock already depends on the new lock.

  the existing dependency chain (in reverse order) is:

  -> #2 (&sqp->s_lock){....}-{3:3}:
         _raw_spin_lock+0x2b/0x40
         rvt_qp_mr_clean+0x49/0x1f0

  -> #1 (&sqp->s_hlock){....}-{3:3}:
         _raw_spin_lock+0x2b/0x40
         rvt_qp_mr_clean+0x3d/0x1f0

  -> #0 (&sqp->r_lock){....}-{3:3}:
         check_noncircular+0xb1/0xd0
         __lock_acquire+0xb95/0xfd0
         lock_acquire+0xe9/0x200
         _raw_spin_lock+0x2b/0x40
         rvt_ruc_loopback+0x740/0x920

  Chain exists of:
    &sqp->r_lock --> &sqp->s_hlock --> &sqp->s_lock

   Possible unsafe locking scenario:

         CPU0                    CPU1
         ----                    ----
    lock(&sqp->s_lock);
                                 lock(&sqp->s_hlock);
                                 lock(&sqp->s_lock);
    lock(&sqp->r_lock);

   *** DEADLOCK ***

Fix both flush_send: and serr_no_r_lock: to acquire sqp->r_lock before
sqp->s_lock without adding any extra spinlock acquisitions on the
loopback hot path:
- At flush_send:, acquire sqp->r_lock then sqp->s_lock, call
  rvt_send_complete(), and drop sqp->r_lock while keeping sqp->s_lock
  held for the jump back to again: (on the error-flush entry jump to
  flush_send:, drop sqp->s_lock first; RVT_S_BUSY keeps the send loop
  single-threaded).
- At serr_no_r_lock:, hold sqp->r_lock and sqp->s_lock across both
  rvt_send_complete() and rvt_error_qp(), dropping the redundant second
  sqp->r_lock acquire.

Verified under Lockdep on v7.4-rc5 across normal multi-WQE loopback,
error-state flush, and serr_no_r_lock paths with zero warnings.

Fixes: 15703461533a ("IB/{hfi1, qib, rdmavt}: Move ruc_loopback to rdmavt")
Fixes: 22cbc6c2681a ("IB/rdmavt: add missing locks in rvt_ruc_loopback")
Signed-off-by: Roman Gushchin <roman@kernel.org>
---
 drivers/infiniband/sw/rdmavt/qp.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
index 3602b9ff2196..b5cee66ff596 100644
--- a/drivers/infiniband/sw/rdmavt/qp.c
+++ b/drivers/infiniband/sw/rdmavt/qp.c
@@ -2942,6 +2942,7 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 			goto clr_busy;
 		/* We are in the error state, flush the work request. */
 		send_status = IB_WC_WR_FLUSH_ERR;
+		spin_unlock_irqrestore(&sqp->s_lock, flags);
 		goto flush_send;
 	}
 
@@ -3123,11 +3124,11 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 
 send_comp:
 	spin_unlock_irqrestore(&qp->r_lock, flags);
-	spin_lock_irqsave(&sqp->s_lock, flags);
 	rvp->n_loop_pkts++;
 flush_send:
+	spin_lock_irqsave(&sqp->r_lock, flags);
+	spin_lock(&sqp->s_lock);
 	sqp->s_rnr_retry = sqp->s_rnr_retry_cnt;
-	spin_lock(&sqp->r_lock);
 	rvt_send_complete(sqp, wqe, send_status);
 	spin_unlock(&sqp->r_lock);
 	if (local_ops) {
@@ -3182,19 +3183,15 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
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
-		int lastwqe;
-
-		spin_lock(&sqp->r_lock);
-		lastwqe = rvt_error_qp(sqp, IB_WC_WR_FLUSH_ERR);
-		spin_unlock(&sqp->r_lock);
+		int lastwqe = rvt_error_qp(sqp, IB_WC_WR_FLUSH_ERR);
 
 		sqp->s_flags &= ~RVT_S_BUSY;
-		spin_unlock_irqrestore(&sqp->s_lock, flags);
+		spin_unlock(&sqp->s_lock);
+		spin_unlock_irqrestore(&sqp->r_lock, flags);
 		if (lastwqe) {
 			struct ib_event ev;
 
@@ -3205,6 +3202,7 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 		}
 		goto done;
 	}
+	spin_unlock(&sqp->r_lock);
 clr_busy:
 	sqp->s_flags &= ~RVT_S_BUSY;
 unlock:
-- 
2.98.0

