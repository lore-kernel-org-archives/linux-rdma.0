Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443913;
	b=OL0jCxTkdTdihA1BYkfU2fYqbVgCqhSjFt9/IiVx56giQee07fOlzxcg6tbB161lbd0N
	 HH3ugQ++VnmTtViwYAzHN/CBE1IJOB5kDRAdG9KFGhCy2zqy5wu+6MYOuXIizFndgqLJk
	 4VLaW3QR5HjN6O1udz2sbYGwQCGj1BEL0pgkNKGvoujX64Mqz1+CGaaSzrHvbwPR95IIh
	 +2OOoDz7KniI5Og1Mtd0hggRpxWSm9s+8hcapLGhXWBzssH922EOmQWfaJkXWINmV/7Uj
	 YHhGTRsY08LxbxymX1tGUmEZYE9V0qofpnu4o0Z0U7GNpXwuUQjoo2Rc0UNl0K+ojrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WnzvF7bNm7Rzpmv3X/6hk0NWaHerRpevJRK07b1MOZQ=;
	b=qJ+wVvI6aQMrZ32ocnj64GmBVrPTnVlMRafsNqMM+lnwV3cozUYnVGxdvc4dX5uuH4aG
	 Y85gEsgerTeD7pxeUIcyefxSpqrXmZQ7p1pKfLUm40Q31qlsjGb0q0lWkln+zEdQp1sSA
	 CufTycc2gBa8FgchHm7HLe2yAcvn+ndFWKrZ/vqSotdqBSu09KiqUj6JYJZ1nSHcMlWWm
	 0rlGMULdg4WlcMZaQs/cxcJ/FDAMuuXSIdM4DoPrA3Bj7O8SsCb8eyli7ugkQsc49vlMn
	 Ohuj2ey+t/2CGBnJymt3XU45zQUKcpQ/ktdfSQVMh61F/LyEWXAjwFsi4BxWBKnrh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=E9Sc7tdr;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CBA606A684
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 07:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CBA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=E9Sc7tdr
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f743644693so28803935ad.3
        for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 23:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798443912; x=1799048712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnzvF7bNm7Rzpmv3X/6hk0NWaHerRpevJRK07b1MOZQ=;
        b=E9Sc7tdrcgJpRo3gwT4YsIwWVIbDkrSY8JXseKqBuLjUmJLnyk27XBjN6K9HLwZCao
         ChZmkY6JsxP5SJMlKYdJ4k2pj4ERQzk6v5uGnjYsReh2WvjhB8iYZq6AePNLloLrXbsv
         ZUJmKfTjom2HK5f+27Pcq6WgK+gx7YWzuSLPIC05ykmeWGDtcWGnq0BkSOuLn3kwhKSv
         v/fvORdX9D+7JerhSGLJ3NDZ9wBfbZHzuaPwHwjE12SHxJ8vr802qngH1vuSUxUZ+5C6
         gGJgkkvEnXyteWDSJa7AMJ8gycQIq+NfgQ9cP1PHm+vkYAmuqA2D1QzW/eXkJVSvYGA4
         y70A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443912; x=1799048712;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnzvF7bNm7Rzpmv3X/6hk0NWaHerRpevJRK07b1MOZQ=;
        b=1N7DhUtEmGOlUtxuUScVGawpRRNq4USvKSkHvdHyoJo1i+F9fyuOk0r41/7doalf/o
         y5vp7wpU5c1biqI9sUgGHbVf+49V8DLY2tPS4EUQc01S/3V5o6uBggxwhvKGAiIKfsls
         uS2TYfuoICY4+qsmEDygeCtrdPmAVrnQjw8xZfFaUd0aC/TqVRBLHZiQ6ImMew0o3G1D
         EgX0QT8346f9ACYLqo5eJXrZAsRX+46WUZ2OlTqJZ1jNr8E1mDJWnC/P9NbucTTpfQ2r
         Uo7rV8SR4+tl7ZqQxnUMeOl9agqWdXt2Ey3Sgr6zUxc667Qc5ZK3N5h14+0RJf7qd27W
         6ugw==
X-Forwarded-Encrypted: i=1; AL+hErHBeNKiPM6E1ZziyVvePWmMNvGgzxnWD9av9tDlPulvIU7nY3xevVXUbWnbI4VrfY8Kcunu6Z2pIjK/@vger.kernel.org
X-Gm-Message-State: AB4q+uGkDPfCBLNVyvsMt8AajJbPgAHPYyrYyTSNNdPX16uDWA2jSEmV
	cXlvU7oBU9zELkW2OAXC5vEZzzlYCwd0/wkVfgoNyyihDuAa6VVMFgd39sq5HFbzEgsT
X-Gm-Gg: AZFdTZdv+epxbUZRQjgSGEmb1NGuosEM2i4amhK5Y2HRkwIv2Zlx+vu2byDboq5pMvU
	lBI6BnRiiXNh4EEMQsxJRstLbWckaQZVNeU/sWTRbMm/UqbUPvvIHXMmLl7sHJaEpf10Fw90MFb
	CMrKUVs9kTazhWAWDDPwIWFh0Bg5xW48XWBlVP+vM/JZr9SFGyz6DHfnm916/C29IFGrxLAVgix
	T2J/dIHvkux118uJJfH01QXPX1V+qjimSQ50Uw+IUBK0UFbn3pMyan0iAjsLIp7grk9qI0+10/e
	VwAth0ahkilYsYds8fIY4OI/g/MZp5/gzgdWIIIbmr73SOaMNjEo0/bHkmSffJACQW6KDvsGbjo
	0UBvpaB2Bp6lO9kDWlrSUX4t3Yy2yBNzGjdPKV+37uw2TBfrPmtcp3fGBvdrqb3Zt2m8SZtyVeA
	C8O9emLbr2pqQENs0T/IxPkkFIzPU0fmkSe7ly2Pj1qyTT0mzZiH/8K3xTS9tY142rYCKl4gFR4
	2YwhGE2OzZJVPvB9zcni4VtE/cWUv1+V/+4RPkKsZPAupf3YyGtyoPxsmR8z312q5fyXQUjBB/g
	Q4r6T8o2APvSIMvf7ouAQE6TViOCKMhgExv94XAdtIIyfN+9yYAH/M3OYDGZy2H47uhR
X-Received: by 2002:a17:903:986:b0:2f7:649d:2aab with SMTP id d9443c01a7336-2f7722e8938mr162263585ad.12.1798443911990;
        Sun, 27 Dec 2026 23:45:11 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm123106915ad.44.2026.12.27.23.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:45:11 -0800 (PST)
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
Subject: [PATCH net v8] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Mon, 28 Dec 2026 07:45:04 +0000
Message-ID: <20261228074504.3189928-1-piyus@presceralabs.ai>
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
with an RDS socket on an RDMA device can trigger both.  In other runs rxe
unlocked a spinlock in the freed QP, which writes to freed memory.

Registration: add the gate the UEK tree uses (Link below).
__rds_rdma_map() counts the request in cp_rdma_map_pending and then
checks that the path is up; the shutdown marks the path down and waits
for the count to reach zero after rdma_disconnect() has put the QP in
the error state, so that a registration stuck behind other work requests
is flushed.  A full barrier between the two steps makes sure that either
the shutdown waits for the request or the request sees the path down.
Then it fails with -ENODEV as with no QP, so sendmsg() returns -EAGAIN.
RDS_GET_MR has no connection and ODP does not use the QP: neither is gated.

Invalidation: the teardown already waits for every MR in use, and only
an MR in use needs invalidating, so rds_ib_post_inv() checks the state
before it reads the cm_id.  The completion can release the MR before
ib_post_send() returns, so it counts the MR in use once more until then.
After the state change another connection can reuse the MR, so read the
MR's connection before it; else the wrong connection's count is lowered.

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
v8, for Sashiko's review of v7: kick the send CQ work only if there is a
send CQ, check that the path is up before counting a map request too, and
read the MR's connection before its state change.  Also read the count of
map requests with acquire in the shutdown.
Tested on rxe with KASAN, lockdep and debug delays: v7 crashes on the NULL
CQ, waits 21 s for retrying tasks and can leave both connections down; v8
does not.  12 four-minute stress runs show no KASAN or lockdep report.
v7: https://lore.kernel.org/r/20261223152349.2630576-1-piyus@presceralabs.ai/

 net/rds/connection.c |  1 +
 net/rds/ib_cm.c      | 17 +++++++++++++++++
 net/rds/ib_frmr.c    | 28 ++++++++++++++++++++++++----
 net/rds/rdma.c       | 35 +++++++++++++++++++++++++++++++++++
 net/rds/rds.h        |  1 +
 5 files changed, 78 insertions(+), 4 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index 8c4df7d6b294..f4ad3b09f4a4 100644
--- a/net/rds/connection.c
+++ b/net/rds/connection.c
@@ -167,6 +167,7 @@ static void __rds_conn_path_init(struct rds_connection *conn,
 	atomic_set(&cp->cp_state, RDS_CONN_DOWN);
 	cp->cp_send_gen = 0;
 	cp->cp_reconnect_jiffies = 0;
+	atomic_set(&cp->cp_rdma_map_pending, 0);
 	cp->cp_conn->c_proposed_version = RDS_PROTOCOL_VERSION;
 	INIT_DELAYED_WORK(&cp->cp_send_w, rds_send_worker);
 	INIT_DELAYED_WORK(&cp->cp_recv_w, rds_recv_worker);
diff --git a/net/rds/ib_cm.c b/net/rds/ib_cm.c
index a580a8c667ca..b1fe463c5f76 100644
--- a/net/rds/ib_cm.c
+++ b/net/rds/ib_cm.c
@@ -1132,6 +1132,23 @@ void rds_ib_conn_path_shutdown(struct rds_conn_path *cp)
 				ic->i_cm_id, err);
 		}
 
+		/* The path is not up now, so no new RDMA map request will
+		 * use the QP.  Wait for the ones still using it; see
+		 * __rds_rdma_map().  Wait only after rdma_disconnect(): it
+		 * moves the QP to the error state, so their work requests
+		 * complete even if the send queue was stuck.  They complete
+		 * on the send CQ; kick its handler as the wait below does,
+		 * in case an event was missed.  There is no send CQ if the
+		 * connection attempt failed before creating it.  Acquire:
+		 * read i_fastreg_inuse_count below only after this count.
+		 */
+		while (!wait_event_timeout(cp->cp_waitq,
+					   !atomic_read_acquire(&cp->cp_rdma_map_pending),
+					   msecs_to_jiffies(1000))) {
+			if (ic->i_send_cq)
+				queue_work(system_bh_wq, &ic->i_send_work);
+		}
+
 		/* kick off "flush_worker" for all pools in order to reap
 		 * all FRMR registrations that are still marked "FRMR_IS_INUSE"
 		 */
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index b6172d8ca43d..4559ca260e57 100644
--- a/net/rds/ib_frmr.c
+++ b/net/rds/ib_frmr.c
@@ -37,6 +37,11 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
 			  enum rds_ib_fr_state old_state,
 			  enum rds_ib_fr_state new_state)
 {
+	/* Once the state has changed, the MR can be reused on another
+	 * connection.  So read the connection to uncount it from first.
+	 */
+	struct rds_ib_connection *ic = ibmr->ic;
+
 	if (cmpxchg(&ibmr->u.frmr.fr_state,
 		    old_state, new_state) == old_state &&
 	    old_state == FRMR_IS_INUSE) {
@@ -44,7 +49,7 @@ rds_transition_frwr_state(struct rds_ib_mr *ibmr,
 		 * before decrementing i_fastreg_inuse_count
 		 */
 		smp_mb__before_atomic();
-		atomic_dec(&ibmr->ic->i_fastreg_inuse_count);
+		atomic_dec(&ic->i_fastreg_inuse_count);
 	}
 }
 
@@ -278,13 +283,19 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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
@@ -301,7 +312,16 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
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
index 71b57abb96c4..b4bab00f6ae2 100644
--- a/net/rds/rdma.c
+++ b/net/rds/rdma.c
@@ -288,6 +288,35 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 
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
+	 *
+	 * Check the state before counting as well: otherwise callers that
+	 * keep retrying while the path is down could keep the count above
+	 * zero and hold up the shutdown.
+	 */
+	if (cp && !need_odp) {
+		if (!rds_conn_path_up(cp)) {
+			trans_private = ERR_PTR(-ENODEV);
+			goto get_mr_failed;
+		}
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
@@ -296,7 +325,13 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
 		args->vec.addr, args->vec.bytes,
 		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
+get_mr_done:
+	if (cp && !need_odp &&
+	    atomic_dec_and_test(&cp->cp_rdma_map_pending) &&
+	    wq_has_sleeper(&cp->cp_waitq))
+		wake_up_all(&cp->cp_waitq);
 
+get_mr_failed:
 	if (IS_ERR(trans_private)) {
 		/* In ODP case, we don't GUP pages, so don't need
 		 * to release anything.
diff --git a/net/rds/rds.h b/net/rds/rds.h
index f476168c904c..35cce56d88a3 100644
--- a/net/rds/rds.h
+++ b/net/rds/rds.h
@@ -119,6 +119,7 @@ struct rds_conn_path {
 
 	struct workqueue_struct	*cp_wq;
 	atomic_t		cp_state;
+	atomic_t		cp_rdma_map_pending;
 	unsigned long		cp_send_gen;
 	unsigned long		cp_flags;
 	unsigned long		cp_reconnect_jiffies;
-- 
2.53.0

