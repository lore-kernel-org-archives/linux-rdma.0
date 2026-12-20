Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773323;
	b=rxKxib+woOtl9TZWjHpx6kTfRBSzgQqPHufAj+OSDn8bCBNQv0DSJhX/Mjh6p7Cz8GOo
	 raID7rK4PJksISfvUnTkQ4rZwLgON6Q7KIe5LFdZBDKh7Yar6WME3vHgCk/xKaCAs4bvr
	 b6KudS4T8w+1b1PtX+Mb8cn4YWMmPzFOCcOF/8x3geUAFpxiacEZLPkslJFjHOKmluFMa
	 iO1kiCu/CvCrQQ5PBi/Xev9Z08G21vI+LyNqXCQUihd6RnIhKr2BxIdELRDfrjLGrpGA6
	 OFDkpRwNWjhDvKS3Z0BDqmFzrBObZmqy0mDmiYFZ2gXe3/2aFWyftJnt2G7Ov6ZypEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4TYzXOY1IWLLnb1Fcs0UL1CSlRWFh9dCSvj4Ndn7jkk=;
	b=hRcqMGzRscckOuan+g8C3s+WLZA8sK1xU/Q7oWPxPcaT4T3V98dfMHok7vBtv93NsdGP
	 f+/oTtm1NkeWFOeBQgOFq/4hjhMlkS9qIDVawkgUx6zasEAm9tlCCqa0NB/O9d+LXFNRu
	 R/f9rA2hpAzHN/49sFQnsWwYktEhTsVxlUhxFs8Oxft4uKwnF3DRursnGfTn1Ndu4jLI6
	 UqSr4NKZM+u2i7kdscP7rWzBYfuzs6mEmKNG1+In0ztvy/7bLOYgJ/Csu384Kbwu5vAwu
	 rpdRd4ljbCXmesRrERSQzWgZgT9U4hQ197Ki9uJE+Xv7mDvC80qT3YGrCkHPhc6R3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BunyUWVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D909606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 13:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BunyUWVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E081F000DA;
	Sun, 20 Dec 2026 13:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773322;
	bh=4TYzXOY1IWLLnb1Fcs0UL1CSlRWFh9dCSvj4Ndn7jkk=;
	h=From:To:Cc:Subject:Date;
	b=BunyUWVcXGSs5CJ4/eMYQ29FU0azTTF+KnVO3QgAjWddR2UdcT5tlzjV0JIk2WRYZ
	 bjCO56/4Q3bynp94kTW9+nqy4ltbyPlG6xA/p68sOZessivcyV/7quGsEAaODW5M9w
	 k7BNIhlw/HCnFy4nlQVLZFvyGBI8b8WBHrXIhvfwWb2k+Euv0QosX4Tu04nwTS/N+m
	 9lo+h6nv3OobzLFdrqwDgCZR4RF6a/xpy2EeyJ51WdszAQcBJP+DoMg9S9QKSxQhnH
	 Y4Q6dF5J3ORr3LkvYqPCvI3a/68nFN+QQP2fy5ZkHgAO3Ty567rj53AQbhm3ATpBAv
	 edHoFMjz/T/Dw==
From: Sasha Levin <sashal@kernel.org>
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH v2] IB/rdmavt: Fix lock order inversion in rvt_ruc_loopback()
Date: Sun, 20 Dec 2026 08:28:40 -0500
Message-ID: <20261220132840.1715711-1-sashal@kernel.org>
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

Take r_lock before s_lock where a looped send is completed or fails.
In the error state, drop s_lock, take r_lock and then s_lock, and
recheck the send queue and the QP state before flushing each work
request. The send queue scan and the RNR retry still take only s_lock.

Found with slockdep.

Fixes: 22cbc6c2681a ("IB/rdmavt: add missing locks in rvt_ruc_loopback")
Fixes: 4d809f69695d ("IB/rdmavt: add lock to call to rvt_error_qp to prevent a race condition")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Changes since v1:
- Take only s_lock at entry, in the send queue scan and on the RNR retry,
  as before. v1 took r_lock there too, so two local QPs sending to each
  other waited for each other's copies instead of copying in parallel.
- In the error state, take r_lock per flushed work request after dropping
  s_lock, and recheck, instead of holding it across the whole flush.

v1: https://lore.kernel.org/all/20261219235046.3711200-1-sashal@kernel.org/

Based on rdma.git for-next; qp.c is the same in mainline.

 drivers/infiniband/sw/rdmavt/qp.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
index 3602b9ff2196a..e3bddd69c1321 100644
--- a/drivers/infiniband/sw/rdmavt/qp.c
+++ b/drivers/infiniband/sw/rdmavt/qp.c
@@ -2942,6 +2942,15 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 			goto clr_busy;
 		/* We are in the error state, flush the work request. */
 		send_status = IB_WC_WR_FLUSH_ERR;
+		spin_unlock(&sqp->s_lock);
+		spin_lock(&sqp->r_lock);
+		spin_lock(&sqp->s_lock);
+		if (sqp->s_last == READ_ONCE(sqp->s_head) ||
+		    !(ib_rvt_state_ops[sqp->state] & RVT_FLUSH_SEND)) {
+			spin_unlock(&sqp->r_lock);
+			goto again;
+		}
+		wqe = rvt_get_swqe_ptr(sqp, sqp->s_last);
 		goto flush_send;
 	}
 
@@ -3123,11 +3132,11 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 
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
 	spin_unlock(&sqp->r_lock);
 	if (local_ops) {
@@ -3182,14 +3191,12 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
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
 		spin_unlock(&sqp->r_lock);
 
@@ -3205,6 +3212,7 @@ void rvt_ruc_loopback(struct rvt_qp *sqp)
 		}
 		goto done;
 	}
+	spin_unlock(&sqp->r_lock);
 clr_busy:
 	sqp->s_flags &= ~RVT_S_BUSY;
 unlock:
-- 
2.53.0

