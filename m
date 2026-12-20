Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757978;
	b=ADoSX6gEvBpT3hC54fnGWheqgJZ4Z1HShjLtUgtdLKUcHiWJyagCiJG+KiHvJVki+ETW
	 peV+d6QmCt3dfBunD4MXlF3iuokGk3QThegUhf+EwB2p03GA9mjE5aZh5qXSZQktY/26K
	 UCPB+Bjb9jqPDXYmlOJV9RQ6BkqLHGr0dyM32rMTZdRPwoOVhrCeYuQ8XZofYeuNjtdHF
	 WyyJs7kmvkdDxuMxZ00ALFcj7O8+IMvEXw3xIKKeodZkQ72Z/NFtMod5cH6fXLtxqIvWr
	 gN1gCNVuTBET1N0smfDOtx8xizHd2C2yAO8NCujvYScTDVlxnRMY4chF37Gj/7YCJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VSdFHIW6sH7/BOwhszkq8DiZ2VUS8WdpFcwLYt2OqHQ=;
	b=zn9RevxaYQ4rLjOJn3GLlUN5ZPkMHeEmKJOnzYRSEh/aVkdlT6wmoWTArQhhxm+3vQ5k
	 OCTxB7hRBDYb0scBSOQNwUxOvQrpZE/8p3cDOHrlAV8vIq59u61MPSUE3ojU9lZb00FNV
	 9g6N724eG87PfNIxk5+J7buRUHTcN+6DS34hvfn+uKO/kYhiHPfCUgzE5jq2fu8WLMf+3
	 hooTyfVrAOwwnvdZif9CZRlVhiAa4Al+PRfHOjEx2ihtezA2Cj3f0To8yioxCBu6/c857
	 RDJiYooJ9611Tfc3h0l6XEiTbi+Oi2HeKnseC4tIAXF/ORDFtULEdw/OQNEOBZlgBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=TKvPY+T7;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ADB606A334
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 09:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2ADB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=TKvPY+T7
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so10340307eec.1
        for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 01:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797757977; x=1798362777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSdFHIW6sH7/BOwhszkq8DiZ2VUS8WdpFcwLYt2OqHQ=;
        b=TKvPY+T74VyU/Q0OD+3ApecaRYoVNpS+eNQgf/zG/Yyec/dGEmuNj9wfKOLy2+LNhF
         L8yFgsMX314vUa1sav3YEOwtdJmDfU4vMwFCJVZGdorw8b/2LOAl3hbtPbCZTcX+kWhP
         31iIT3+uDpPLEYKvK7OKOvfH7olihIKJ8mDEyf+Ff9HyBDngFMm3R0fbNPP3EUYnge70
         1jGVD9s0lwKjjDqk7N4Y1ZIXynpOypnn/4V0vAspxHyMSZNWQzsw6TSCqIFifuD7VcNK
         9u2nC3Jhuc2MFYb1dvvh8SpMf1U0Ean9im3TQxvgx0zFFQRZeLdFw8kqg/6RAz3Nr/+H
         zw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757977; x=1798362777;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSdFHIW6sH7/BOwhszkq8DiZ2VUS8WdpFcwLYt2OqHQ=;
        b=BB+nslu7oEnDtuiS4vWuaLH/BCovzW3w13RxuK51dEQPG10IDO3PHhIBMmry6HlwfG
         rUFp4SwOYhInjadBZw95wdHacZLn4adcF0bqmWuLQyDQTKcqU42x9QZgvo23/MVVk6Ne
         vESL0alAL/FeCJOs0p+igQb8pz3exvyE0WkTrSxVdzHsauh8S2iprheBEcWPz+MuOlPy
         jRzXplK5oe5r3fPZ2NQDRCYiOZ+Uwi5QIRftE0UeCMC1Y7lrk/7DqXIqDl4eDgC/2H7W
         F5AF6nn1zVC9sdp4wU8L2ta3VocyXfhiVRAtUflxNVUIiq+jZfZWXvQ+VDDqumrrM2XI
         +iJg==
X-Forwarded-Encrypted: i=1; AL+hErGMYMd5yOagPaY1mrYMRFpeGuDN2XL2pjN1jIwknn49OyEI+pR5fNx8vTgB4mvWilsI5YZR2b014AkS@vger.kernel.org
X-Gm-Message-State: AB4q+uF+RSPPxjLR5ZRJgQFtkY5Uh+KgLE9iV2LqBWhdo4do3lv3vHZ/
	lTCct834SlquOLjABtYaZY40GdQDZLSXrCh5jkPuZx09PobcXJs0CuiOCUXLGgCoEjG/
X-Gm-Gg: AZFdTZcM6AyxNin2fotM4UGF30144TqnfgtUjT4pi8NAEroOelsI0ksfs0wxf64TqSe
	XJjyZeYzArlPORYtb9CFBfu5dpPYA9G875Ha7wO9AmGRMLDlOd8nfh4hkGTToiSZvZt4gDndmVo
	XO0eXjJMZ96ssNIRc/w2ROOekbvfcO/WL69St6akkWbJ+H41pJdPNbzQwjT53sYmtTuY7kixwBl
	nQQcNZzywD2NeDGin1oS5c/4cdfZHBYNV0S2++J/u//1tSoooTaandLWWVBxq8hMHZjgjDUy8lT
	MJ4qTfpujywedkmkwSLSwl8oM297DigYC5cBt+PjkjSabX90hZ4tl4LwH/IC7w/anPVgdXtLYNV
	JddYURN/U2K2ISux10B0cJDZD9NAzNsN/OsBg5OTqwA89i7CbvKZg7bPR605x1R+btZO6ReT2FH
	1jDYTA9FXIXsLPVq4sM3Dd1bx/XGSXtc3v1c6qd/ZQeyYw6iYxgeqt5KHhcjzrosAdJyM8i4Gym
	Hmckyvv5iky9YLWHCckG9WXZT4TE93Y68EM5DQYdKJhTxT3hpglBMoItI7DaXjqdLpOmI1uvxar
	UuDeFE/I4Boy1Dnf9rgHJAHSz1XNwM1BPHL4LOQzjn1uwQ==
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr4018093c88.7.1797757976873;
        Sun, 20 Dec 2026 01:12:56 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm14208936eec.26.2026.12.20.01.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:12:56 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Allison Henderson <achender@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Sun, 20 Dec 2026 09:12:49 +0000
Message-ID: <20261220091249.1574794-1-piyus@presceralabs.ai>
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

The FRMR code uses the connection's QP and cm_id with nothing that makes
the connection teardown wait for it, so rds_ib_conn_path_shutdown() can
free them while they are in use.  Mapping memory with RDS_CMSG_RDMA_MAP
while the connection drops posts the registration to a freed QP:

  BUG: KASAN: slab-use-after-free in rxe_post_send.cold+0x2bd/0x385
   rds_ib_post_reg_frmr+0x401/0x600
   rds_ib_get_mr+0x189/0x3d0
   __rds_rdma_map+0x5a0/0xc30
  Freed by task 13:
   rdma_destroy_qp+0x97/0x1f0
   rds_ib_conn_path_shutdown+0x19c/0xaa0

and closing a socket at that time makes the MR pool flush read the freed
cm_id in rds_ib_post_inv() (KASAN in rds_ib_unreg_frmr()).  A local user
with an RDS socket on an RDMA device can trigger both.  Here rxe read the
freed QP; in other runs it unlocked a spinlock inside it, which writes
to freed memory.

Registration: add the gate the UEK tree uses (Link below).
__rds_rdma_map() counts the request in cp_rdma_map_pending and then
checks that the path is up; the shutdown marks the path down and waits
for the count to reach zero after rdma_disconnect() has put the QP in
the error state, so that a registration stuck behind other work requests
is flushed.  A full barrier between the two steps makes sure that either
the shutdown waits for the request or the request sees the path down.
Then it fails with -ENODEV as with no QP, which starts the connection and
makes sendmsg() return -EAGAIN.  setsockopt(RDS_GET_MR) passes no
connection and an ODP mapping does not use the QP, so neither is gated.

Invalidation: the teardown already waits for every MR in use, and only
an MR in use needs invalidating, so rds_ib_post_inv() checks the state
before it reads the cm_id.  The completion can release the MR before
ib_post_send() returns, so it counts the MR in use once more until then.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 1659185fb4d0 ("RDS: IB: Support Fastreg MR (FRMR) memory registration mode")
Cc: stable@vger.kernel.org
Link: https://github.com/oracle/linux-uek/commit/81b038b57dee
Suggested-by: Allison Henderson <achender@kernel.org>
Co-developed-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
v6, for Sashiko's review of v5: wait for the map requests after
rdma_disconnect(), since a REG_MR stuck behind other work requests
completes only once the QP is in the error state (v5 could hang; a
forced test did); do not gate ODP mappings; wake only if someone waits.
Tested on rxe with KASAN and lockdep: the hang and the ODP failure show
on v5 and not here; forced delays in each race window and 24 four-minute
stress runs give no report.
v5: https://lore.kernel.org/r/20261218020425.3353819-1-piyus@presceralabs.ai/

 net/rds/connection.c |  1 +
 net/rds/ib_cm.c      |  9 +++++++++
 net/rds/ib_frmr.c    | 21 ++++++++++++++++++---
 net/rds/rdma.c       | 26 ++++++++++++++++++++++++++
 net/rds/rds.h        |  1 +
 5 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index c752a8623cfc..6df97d07e682 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -152,6 +152,7 @@ static void __rds_conn_path_init(struct rds_connection *conn,
 	atomic_set(&cp->cp_state, RDS_CONN_DOWN);
 	cp->cp_send_gen = 0;
 	cp->cp_reconnect_jiffies = 0;
+	atomic_set(&cp->cp_rdma_map_pending, 0);
 	cp->cp_conn->c_proposed_version = RDS_PROTOCOL_VERSION;
 	INIT_DELAYED_WORK(&cp->cp_send_w, rds_send_worker);
 	INIT_DELAYED_WORK(&cp->cp_recv_w, rds_recv_worker);
diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
index 16bfeaaf3b97..ae7846910664 100644
--- a/net/rds/ib_cm.c
+++ b/net/rds/ib_cm.c
@@ -1094,6 +1094,15 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 				ic->i_cm_id, err);
 		}
 
+		/* The path is not up now, so no new RDMA map request will
+		 * use the QP.  Wait for the ones still using it; see
+		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
+		 * moves the QP to the error state, so their work requests
+		 * complete even if the send queue was stuck.
+		 */
+		wait_event(cp->cp_waitq,
+			   !atomic_read(&cp->cp_rdma_map_pending));
+
 		/* kick off "flush_worker" for all pools in order to reap
 		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
 		 */
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index 8397aa4a17ac..71f608bf1676 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -270,13 +270,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 {
 	struct ib_send_wr *s_wr;
 	struct rds_ib_frmr *frmr = &ibmr->u.frmr;
-	struct rdma_cm_id *i_cm_id = ibmr->ic->i_cm_id;
+	struct rdma_cm_id *i_cm_id;
 	int ret = -EINVAL;
 
-	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
+	/* rds_ib_conn_path_shutdown() frees the cm_id and its QP only
+	 * after every MR in use has been released.  So read them only if
+	 * this MR is in use (an MR not in use has nothing to invalidate).
+	 * Acquire: read them only after this check.
+	 */
+	if (smp_load_acquire(&frmr->fr_state) != FRMR_IS_INUSE)
 		goto out;
 
-	if (frmr->fr_state != FRMR_IS_INUSE)
+	i_cm_id = ibmr->ic->i_cm_id;
+	if (!i_cm_id || !i_cm_id->qp || !frmr->mr)
 		goto out;
 
 	while (atomic_dec_return(&ibmr->ic->i_fastreg_wrs) <= 0) {
@@ -293,7 +299,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 	s_wr->ex.invalidate_rkey = frmr->mr->rkey;
 	s_wr->send_flags = IB_SEND_SIGNALED;
 
+	/* The invalidation can complete and release the MR before
+	 * ib_post_send() returns, and the shutdown could then free the QP
+	 * that ib_post_send() is still using.  Count one more MR in use
+	 * until it returns, so the shutdown keeps waiting.
+	 */
+	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
 	ret = ib_post_send(i_cm_id->qp, s_wr, NULL);
+	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count) &&
+	    wq_has_sleeper(&rds_ib_ring_empty_wait))
+		wake_up(&rds_ib_ring_empty_wait);
 	if (unlikely(ret)) {
 		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
 		frmr->fr_inv = false;
diff --git a/net/rds/rdma.c b/net/rds/rdma.c
index 71b57abb96c4..14d2cd6d1e6e 100644
--- a/net/rds/rdma.c
+++ b/net/rds/rdma.c
@@ -288,6 +288,27 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 
 		rdsdebug("RDS: trans_private nents is %u\n", nents);
 	}
+
+	/* get_mr() uses the connection's QP, and the connection shutdown
+	 * frees that QP.  The shutdown first marks the path down and then
+	 * waits until cp_rdma_map_pending is zero; see
+	 * rds_ib_conn_path_shutdown().  We do the reverse: count ourselves
+	 * first, then check that the path is up.  So either the shutdown
+	 * waits for us, or we see the path down and give up without
+	 * touching the QP.  An ODP mapping does not use the QP, so it needs
+	 * neither.
+	 */
+	if (cp && !need_odp) {
+		atomic_inc(&cp->cp_rdma_map_pending);
+		/* The count must be visible before we read the state. */
+		smp_mb__after_atomic();
+		/* Acquire: if the path is up, its QP is fully set up. */
+		if (atomic_read_acquire(&cp->cp_state) != RDS_CONN_UP) {
+			trans_private = ERR_PTR(-ENODEV);
+			goto get_mr_done;
+		}
+	}
+
 	/* Obtain a transport specific MR. If this succeeds, the
 	 * s/g list is now owned by the MR.
 	 * Note that dma_map() implies that pending writes are
@@ -296,6 +317,11 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
 		args->vec.addr, args->vec.bytes,
 		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
+get_mr_done:
+	if (cp && !need_odp &&
+	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
+	    wq_has_sleeper(&cp->cp_waitq))
+		wake_up_all(&cp->cp_waitq);
 
 	if (IS_ERR(trans_private)) {
 		/* In ODP case, we don't GUP pages, so don't need
diff --git a/net/rds/rds.h b/net/rds/rds.h
index e3937c1ff3a1..182c53427df4 100644
--- a/net/rds/rds.h
+++ b/net/rds/rds.h
@@ -120,6 +120,7 @@ struct rds_conn_path {
 
 	struct workqueue_struct	*cp_wq;
 	atomic_t		cp_state;
+	atomic_t		cp_rdma_map_pending;
 	unsigned long		cp_send_gen;
 	unsigned long		cp_flags;
 	unsigned long		cp_reconnect_jiffies;
-- 
2.53.0

