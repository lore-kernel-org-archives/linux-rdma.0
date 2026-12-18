Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559479;
	b=TtG1IsJrr4oMp5U44TY4XHjNuem+EG4qtx6cpPu6/5cH4toY2u7sId6Op7phs/6KOm8a
	 h0nqFvDDxn5XyqH+c9SDosv9IsDRwsCH9eDw9+s2vBVHzjQzkF+bCqVKV13LuNRl4DXIi
	 hJQOn53CrzuxbAetki7ngJ31WWS/uHUKP5Fs1W/ie5KTYyAULt3oqe68YPoC73JItqXC1
	 oKs884T0jaV8MqorR/w4OxlVFfRwnCYZ9TIuesrMQnrYAFMl5qvbButaNxOQHwtAxqB2A
	 tc6izxqnQ5pmudLZ+1D1XbweEZdfqmgQqrf6Tshbkt9z/mIFnbrcyRmonLzMyHkVjuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=STLbGPIkGQMqqgKEVZuXELyZ636iMG1qiA/VFwgLXrg=;
	b=BIdKTN0GqQASP8rVeK8EypSC02P5ovzDnumyDFAiLKI6lErEMcWeKcOnHs/tpLJrdniw
	 /RX/YVad/Eis1CqlYY3hbSfeIwzueSVqQxYk+ktmZ1EUdHl52oRaiUmULGo/cCxbahHh0
	 +jW8VagpTSp2ErLjXFNQpVhfMYjb0+5BQOSeAtbjL9mihcpxQBr7HWqJdlp0WAfyqUPRq
	 jrpOE7oN4CK62fjbBLmTBbH9RfhHKIV+oCtF7kuM3mBkNPvIDFnrhyTA3t+mFJ0ZQvxaQ
	 mkEZkG73V0snV+5YF3siLebXjSSNk0rbxbni6DEpgNbLpCRZ3Sw2KJXTnVZS27yCtGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=Xx8Mta0U;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E59606A68D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E59606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=Xx8Mta0U
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f052ae3c86so7759195ad.1
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 18:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797559473; x=1798164273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=STLbGPIkGQMqqgKEVZuXELyZ636iMG1qiA/VFwgLXrg=;
        b=Xx8Mta0U0j069lUuMu01apZtpHqd4GWMgYl7WOupmpcKAINmghY6bZfrmK49/e78yw
         ErK1yOOdq4b71KhCTjw1COJV9m/s24/2fFKQCxGmVCxTOa4W3jlvrSD4PgHAO9Ue6Y3o
         RZrV4sIK86/43Cki7rhV+jVXLKf8fpkX1bWClK6QX5mh2X7Lyf3Mz4PsuWKJUb7ybvyB
         uB2Xyhbi9v1C4RQI+gOIdY02nyhhgM2bSAeEq10lQxVMZABTj2QWXnOU188nJwiTPBXW
         ddfPkPLqWAWTcO5NJYwXohAU2w7goAvk0ybLztuvsWNsoY6zClMD1i0zrcRGUEn6PofL
         T76g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559473; x=1798164273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STLbGPIkGQMqqgKEVZuXELyZ636iMG1qiA/VFwgLXrg=;
        b=Dn9lcbEd8O//TENY2becoAmSc+DvCGIJlldNY9cG6ELjWDzD+A/yPwRPaOXmb0fKgW
         FbVvneoqldZ6Knv+4h/zkswIdVIXpGfXT5UK3PIukW8TNMk45I1kF6EUzgUMyEPbenGZ
         eNOSJtR7Y6AabPOL1XCkCPcIvF5ntRIQEET5OBFUgcKf9JqxQYl+1ogUKTOCf1a11dfw
         nrVxNhTdL05T+12npL+a4xPEpmSilalGsGNDEAqbx/bf9dYSNFhbguHBOifVtERPi5Jq
         TlKkcIa5/smg+n85NNbbtwtfnCMwU3s8o9jBIIdmRFczZUNALE2viuBerNV1QwLagS35
         ZCSw==
X-Forwarded-Encrypted: i=1; AL+hErE+NWuTLgAqB4NwAW4aZPvVNcnjsPbMmyTWHpOTcMIjsbWf9WPeQ/ghJNffnS2oYFit2h3+PCNTAHnY@vger.kernel.org
X-Gm-Message-State: AB4q+uHc9c+Tg/c6nGTSisTeOz924bOJ54TsrI1vzS6IIjEDl8yHhwjq
	LZAZlrp1rJwegEbb1QsVyge418qm2iKlb/+3NJot2hYiZo/TrnRctkcv7c/TnrevyHNY
X-Gm-Gg: AZFdTZfEBo9POebdV8pv7FaM19liUlt3YRN6So0WwndZuGkvLZ/0cYsABuWyfH5QWIt
	US8QT5Z+DK6EzaLkJafVV7uyIuQ30/r4UrOjnjpInfdXTfa1pDhRbZ+W4P530h+Vt0kMoYv7ctM
	5ZaLOBrtJt6MwPH8ossBArUgiINNu7K5JRJZOwcKEk3eBfZZq3d5JMRQlbbCKdHcB3vbOEMqd3o
	RcqaQb2z7uiInJqwWV5bdtTNVFO1U7xyyqVFzFdyA1JMvDHH6x7SpWH6304mbCxnqfXtBjaGeDv
	v99UpHVpXfdVzq0B8BX4GpCQOPOhA4osHK/0hNCuILByzHcUbPAr2ERvU8AD8+G+VvZINBkKQzz
	5K6Yras0rUMDZa6Pw0hhkOPZqDtzN7OC1ZijZNbq70Y/o08rrP5HP46jS3qu3snAJJ7J17m8iCm
	qD79pZxbE61FtVrXOeUjcI1fqTT9AJcUdLsTD8f1/PZEz6GJ64ozVB6+x/AWyzKHiQ2C74P/hSB
	OZ0sFyoooZfQ1r6VuZdtsp1xhKJhc7H0HhxU4pityUE5EgOLq3wxLnWyCiURn6Vzm0wlsAc69OT
	UnvNchsQ0QoT6sMsm6z31DfH+j1Z2J2C+gVqpsV7gpeW3g==
X-Received: by 2002:a17:903:37ce:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f548eb9b18mr31833365ad.41.1797559472979;
        Thu, 17 Dec 2026 18:04:32 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9d8a8sm83882455ad.51.2026.12.17.18.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:04:32 -0800 (PST)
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
Subject: [PATCH net v5] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Fri, 18 Dec 2026 02:04:24 +0000
Message-ID: <20261218020425.3353819-1-piyus@presceralabs.ai>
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
checks that the path is up; rds_conn_shutdown() marks the path down and
then waits for the count to reach zero.  A full barrier between the two
steps makes sure that either the shutdown waits for the request or the
request sees the path down.  Then it fails with -ENODEV as with no QP,
which starts the connection and makes sendmsg() return -EAGAIN.  Only
sendmsg() passes a connection here; setsockopt(RDS_GET_MR) has no QP.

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
v5, as Allison suggested on v4: the UEK gate for registration, and the
state test first in rds_ib_post_inv().  v4's rdma_cm helper and RDS-local
changes are dropped (with these rules no reader can see a cm_id being set
up or torn down); I can send the latter on their own.  Sashiko's info
visitor point is pre-existing and not changed here.  Tested on rxe with
KASAN: unpatched fails 3 runs of 3; patched passes 21 four-minute runs
and forced delays in each window.  v4 was sent from my old address:
https://lore.kernel.org/r/20261208162436.291968-1-piyus@iiitd.ac.in/

 net/rds/connection.c |  7 +++++++
 net/rds/ib_frmr.c    | 20 +++++++++++++++++---
 net/rds/rdma.c       | 22 ++++++++++++++++++++++
 net/rds/rds.h        |  1 +
 4 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/net/rds/connection.c b/net/rds/connection.c
index c752a8623cfc..95be2d2c8bd7 100644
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
@@ -436,6 +437,12 @@ void rds_conn_shutdown(struct rds_conn_path *cp)
 			   !test_and_set_bit_lock(RDS_IN_XMIT, &cp->cp_flags));
 		wait_event(cp->cp_waitq,
 			   !test_and_set_bit(RDS_RECV_REFILL, &cp->cp_flags));
+		/* The path is not up now, so no new RDMA map request will
+		 * use the QP.  Wait for the ones still using it before the
+		 * transport frees it; see __rds_rdma_map().
+		 */
+		wait_event(cp->cp_waitq,
+			   !atomic_read(&cp->cp_rdma_map_pending));
 
 		conn->c_trans->conn_path_shutdown(cp);
 		rds_conn_path_reset(cp);
diff --git a/net/rds/ib_frmr.c b/net/rds/ib_frmr.c
index 8397aa4a17ac..c909bbdc11a1 100644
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
@@ -293,7 +299,15 @@ static int rds_ib_post_inv(struct rds_ib_mr *ibmr)
 	s_wr->ex.invalidate_rkey = frmr->mr->rkey;
 	s_wr->send_flags = IB_SEND_SIGNALED;
 
+	/* The invalidation can complete and release the MR before
+	 * ib_post_send() returns, and the shutdown could then free the QP
+	 * that ib_post_send() is still using.  Count one more MR in use
+	 * until it returns, so the shutdown keeps waiting.
+	 */
+	atomic_inc(&ibmr->ic->i_fastreg_inuse_count);
 	ret = ib_post_send(i_cm_id->qp, s_wr, NULL);
+	if (atomic_dec_and_test(&ibmr->ic->i_fastreg_inuse_count))
+		wake_up(&rds_ib_ring_empty_wait);
 	if (unlikely(ret)) {
 		rds_transition_frwr_state(ibmr, FRMR_IS_INUSE, FRMR_IS_STALE);
 		frmr->fr_inv = false;
diff --git a/net/rds/rdma.c b/net/rds/rdma.c
index 71b57abb96c4..58f75d1799a7 100644
--- a/net/rds/rdma.c
+++ b/net/rds/rdma.c
@@ -288,6 +288,25 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 
 		rdsdebug("RDS: trans_private nents is %u\n", nents);
 	}
+
+	/* get_mr() uses the connection's QP, and the connection shutdown
+	 * frees that QP.  rds_conn_shutdown() first marks the path down and
+	 * then waits until cp_rdma_map_pending is zero.  We do the reverse:
+	 * count ourselves first, then check that the path is up.  So either
+	 * the shutdown waits for us, or we see the path down and give up
+	 * without touching the QP.
+	 */
+	if (cp) {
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
@@ -296,6 +315,9 @@ static int __rds_rdma_map(struct rds_sock *rs, struct rds_get_mr_args *args,
 		sg, nents, rs, &mr->r_key, cp ? cp->cp_conn : NULL,
 		args->vec.addr, args->vec.bytes,
 		need_odp ? ODP_ZEROBASED : ODP_NOT_NEEDED);
+get_mr_done:
+	if (cp && atomic_dec_and_test(&cp->cp_rdma_map_pending))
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

