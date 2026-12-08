Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694912;
	b=X7GBUWJCpG3hZbNLlnA2OqC54lmI7d7El8eiN1HWw0e8VeCxwIgF++sfBE+P+HEZEZl7
	 C34xe4HAmmxiEEoeLFoc+8s3HT5gtBf6z8blo0rMnJT0jadEvkDN7BfKjqbOj/JorlFry
	 hW9aPSlNJJKwWldLa1Cyq/UipXSPzdNChQmRKLJ7eUCvPd9HaFHBnLxiT9QyIbo2b9D4D
	 gsfTcoMI5ncXmRkXQdorMWgaz1WAy0KMIm2GFyLG8wun7oKvlGfTTUMGIcU+kOxEKckMx
	 o0cWforSwQYkumz8YN5AZOlPjk9ZKM5Yq0gpKw7C9XGJoE1S8k6EG+s/0RJQLsJAfUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=R3wNEjUOS4IgqL+LMOlPSujmbcjm0PAIX3TyCpJvm+I=;
	b=y45AdTOwghTAedPXC/jxQdQheR+nkLJmTBDrEWtJLSiNQ2FOgKv6DdE4s++zgbr+494o
	 BPFUwtxXRibCWkiZYhWyUZ5l9r43plwSGKNZoArG6FlnM0UfF4FrXQMznEb57mfDxdb3A
	 Og0AKj+4vbwHg6qSJHwAmD9Ms8yzZeFdDNlTwZTP99Qx4ON6u/G7zmDRLp09gb5qluCEY
	 DLCtSRpfrl55LlqZG/GwNf6BSwTpRLicSHnzDjgTuGC6PQsDu6UgXEeKbVnI23/H9b5qs
	 7lUnrtdl3KRTVgRLgAAaMWqshOIjVP7lGGa31AoWCL3OgjKV9kPxDh2fe2LZPQZvVWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGD7B9KE;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025A4606A32D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 01:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGD7B9KE
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2382653b3a.3
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 17:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796694911; x=1797299711; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3wNEjUOS4IgqL+LMOlPSujmbcjm0PAIX3TyCpJvm+I=;
        b=qGD7B9KEG+U+oPq9ZIXNJLtrCkaLWM4xjqu37vcgvUURhKKH+IOgqcCQakmT1fyETV
         NLvcfSPWDYZBA0XTHPR6ESJvtII3wntlpYgNwQKWR7UgOVBtFmTT6s1Q6flfCvwtYBQi
         00sF8MhiW77S/KcLYyxkBLRAd3yOVlvQYdPorKgCOSwEAhYDIReQOOlMh7mYHwyx9vf4
         CvbyfcEf5PwzYtS2yRaGfeX5I41+AIFqL8QF3IoudLskZzqLyJIoRqNRkfgfqVTeRCO6
         Qk1nSNCL8WrWSZIp5ac5+jSEARj9LO5DtqmL+C10aHjTktblt6GxBbzbL3I/1Bbj0SxO
         SCcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694911; x=1797299711;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R3wNEjUOS4IgqL+LMOlPSujmbcjm0PAIX3TyCpJvm+I=;
        b=Yjp1QFsNv+MNlJ/fy9lPTpyWtKke78q4EL4lJiVE6sBFs8gVsxf0semXsjNhHk8fLv
         GEKy7RQGD1eM3OckHe/X5oUy3HSgsIhO4vFWKEKWrDALiuIUpHNpF+/XtGNw3bn1o+Y6
         YXkkjcYbj4jWcnNJtY/gha+ytHFCFBjeran8G2ipFihM4SFm76v68WYlH87kvZonzTZg
         QG08fRC9FZn9CiXXYGtqdlIDATQt2wqEPswdIwKaN3Ass0uMChf3oEilyjyW511eGQlR
         UKum37uKeX9yprbyfFxvLygDe/70UbH3qglGa48BH7eqFRxrdR8OWqQOTcnLAAXwhUvI
         UTsg==
X-Forwarded-Encrypted: i=1; AL+hErH79xLrQTKfYT5eAILuDQl7UvK7EfL9nJvm8h+u8VCdcsBZsya6pEb/QwHP8Wwisxd9CDSKyHhrbHWw@vger.kernel.org
X-Gm-Message-State: AB4q+uHYZ1tz611lnHe9ajoKHjVrdnZ76WxtApvOmxsLOX+dnBKeOZwT
	nOPKgqqgpJSrn2cmnlkXVGwknoQ5hOwwHNKWibv0PbGvuMliRStSj18s
X-Gm-Gg: AZFdTZdb4jFp3asvAZOTy+JKcjGvNH1XFT0OO5b3i7+QpbD4jQuuVXJE1qEmwLEWP/n
	aYHH2jVOMiVfksNjw4m1rI+8AV8Q1oW3Wfoch3dgrV35T86GTv4w1WiTjejl4jJ2EGhumK50V8J
	tOM+dTLSiuq/bR1JTWC3p6Oi15a39BO3l7su5GPxPW5OYbg9lqH4RFbiMgjhpGR47J2s4264a8g
	7q3hYgsIZAyJcQNYHKGtQAX8GH3VG0hy6LaSQrRu71HPtDXIxmxjemUaw3jCRzfeuZoVcVL+WHh
	umErXWrBWWrRKJUD6IArTjGDK8SpHUyT7AeprIeagNYW1mY+vXXesi3E6R+eG2rjhg85PLn4cCF
	l2Hd7chfwLT6FD41EJv4an69mxhKxqJmDx7uBZTmZLKZiGUDMcNl9VmMpMNnjKsZgtgODLfrltP
	GxGtsayxsvwQVaaTGByVcQYeka6qXk7M50I1GnyfJmjN0Injfu67JeWAWUKxQARwxQ8Ggym9Nnb
	sadWGxukSOTfULC5g+L2syJ0u9YPaD0E77z3vyzjZ1rCny6/NYQOfOW/2ktK6RuLMvR0aGXlvKj
	wD6GnBw96pU2r5cMsGlytLw=
X-Received: by 2002:a17:90b:3a10:b0:3ac:7c52:fae5 with SMTP id 98e67ed59e1d1-3b5e06a258amr11353589a91.50.1796694911203;
        Mon, 07 Dec 2026 17:55:11 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2001:df6:11c0:e720::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm1544440a91.12.2026.12.07.17.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:55:10 -0800 (PST)
From: Qican Ma <goonsomeway@gmail.com>
To: alibuda@linux.alibaba.com, dust.li@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com, guwen@linux.alibaba.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v6] net/smc: serialize clcsock release against CDC receive path
Date: Tue, 08 Dec 2026 09:55:00 +0800
Message-ID: <179669490097.11644.9133115418925062106@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

In smc_cdc_msg_recv_action(), receiving a close or senddone flag writes
RCV_SHUTDOWN to smc->clcsock->sk->sk_shutdown while holding only
bh_lock_sock(&smc->sk). Meanwhile __smc_release() drops the socket lock
and calls smc_clcsock_release() (which clears smc->clcsock and calls
sock_release() under clcsock_release_lock) before calling
smc_conn_free(&smc->conn). Even on paths that call smc_conn_free() first,
an in-flight SMC-R softirq that already looked up the connection in
smc_cdc_rx_handler() can still enter smc_cdc_msg_recv() concurrently with
smc_clcsock_release() and dereference or write through a freed clcsock.

Free the SMC connection before releasing clcsock in __smc_release(),
matching smc_close_active_abort() and smc_close_passive_work(). Because
smc_conn_free() sets conn->freed while lock_sock(sk) is held and
release_sock(sk) synchronizes on sk->sk_lock.slock before
smc_clcsock_release() runs, checking !smc->conn.freed under
bh_lock_sock(&smc->sk) in smc_cdc_msg_recv() guarantees that no CDC
handler accesses smc->clcsock once smc_clcsock_release() can start.

Moving smc_conn_free() ahead of the clcsock release also moves its
cancel_work_sync(&conn->abort_work) ahead of the lock-drop window that
previously gave a lock-starved abort_work a chance to complete. Since
smc_conn_abort_work() itself takes lock_sock(), a work already blocked
on the lock would deadlock against the cancel_wait. Cancel abort_work
with the lock dropped first, mirroring smc_close_cancel_work(), and
compensate the scheduler's sock_hold() when the work is dequeued before
running, both here and inside smc_conn_free() where the same leak exists.
The pre-existing deadlock pattern in the remaining smc_conn_free()
callers is unchanged by this patch and deserves its own fix.

abort_work was only initialized in smc_conn_create(), so a socket that
is closed without ever connecting would cancel an uninitialized work.
Move the initialization to smc_sk_init() next to the other conn work
items, which initializes it for every socket regardless of whether a
connection is ever created.

The send path can observe the same detached or freed clcsock:
smc_tx_is_corked() dereferences smc->clcsock under lock_sock(). Guard it
on the same conn->freed check (plus a NULL check); the access itself is
race-free because both the writer and this reader run under lock_sock().
This only avoids the clcsock dereference on a dying connection; it does
not otherwise prevent transmit activity, which the existing EPIPE and
conn->killed checks in smc_tx_sendmsg() continue to govern.

The freed flag is written under lock_sock() but read under bh_lock_sock()
in softirq context, so the writer side and the smc_conn_create()
initializer use WRITE_ONCE() and the CDC reader uses READ_ONCE() to avoid
a KCSAN data race, as pointed out by Willem de Bruijn.

Found with an LLM-assisted code review tool and verified by inspection on
v7.4-rc4 (b6a9fa34ce4). Build-tested only; not runtime-tested due to lack
of an SMC-R/SMC-D setup.

Fixes: 46c28dbd4c23 ("net/smc: no socket state changes in tasklet context")
Cc: stable@vger.kernel.org
Signed-off-by: Qican Ma <goonsomeway@gmail.com>
---
v6: initialize abort_work in smc_sk_init() instead of smc_conn_create()
    so that cancel_work_sync() in __smc_release() never runs on an
    uninitialized work when a socket is closed without connecting, per
    the sashiko review.
v5: cancel abort_work with the lock dropped before smc_conn_free() in
    __smc_release() so the reorder cannot tighten the pre-existing
    lock_sock()/cancel_work_sync() deadlock, and compensate the
    scheduler's sock_hold() when abort_work is canceled before running,
    per the sashiko review. Reword the tx corking paragraph: the guard
    only avoids the clcsock dereference, per Mahanta Jambigi's review.
v4: correct the Fixes: tag to 46c28dbd4c23, which introduced the
    tasklet-context clcsock write, and extend the conn->freed guard to
    the tx corking path, per Mahanta Jambigi's review.
v3: use WRITE_ONCE() for conn->freed in smc_conn_free() and
    smc_conn_create(), READ_ONCE() for the CDC-side read, per Willem de
    Bruijn's KCSAN data race review.
v2: resend via direct SMTP to fix line-wrapping corruption in v1;
    verified clean git am on net/main both standalone and on top of
    Bryam Vargas's v9 CDC cursor bounds series.

 net/smc/af_smc.c   | 16 ++++++++++++++--
 net/smc/smc_cdc.c  |  3 ++-
 net/smc/smc_core.c | 13 +++++++------
 net/smc/smc_core.h |  1 +
 net/smc/smc_tx.c   |  6 +++++-
 5 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a1..050add3ef1f 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -313,13 +313,24 @@ static int __smc_release(struct smc_sock *smc)
 	sk->sk_prot->unhash(sk);
 
 	if (sk->sk_state == SMC_CLOSED) {
+		if (!smc->use_fallback) {
+			/* abort_work takes lock_sock() itself; cancel it with
+			 * the lock dropped so that the cancel_work_sync() in
+			 * smc_conn_free() cannot deadlock against it. The
+			 * sock_put() compensates the sock_hold() of the
+			 * scheduler when the work never ran.
+			 */
+			release_sock(sk);
+			if (cancel_work_sync(&smc->conn.abort_work))
+				sock_put(sk);
+			lock_sock(sk);
+			smc_conn_free(&smc->conn);
+		}
 		if (smc->clcsock) {
 			release_sock(sk);
 			smc_clcsock_release(smc);
 			lock_sock(sk);
 		}
-		if (!smc->use_fallback)
-			smc_conn_free(&smc->conn);
 	}
 
 	return rc;
@@ -404,6 +415,7 @@ void smc_sk_init(struct net *net, struct sock *sk, int protocol)
 	INIT_WORK(&smc->tcp_listen_work, smc_tcp_listen_work);
 	INIT_WORK(&smc->connect_work, smc_connect_work);
 	INIT_DELAYED_WORK(&smc->conn.tx_work, smc_tx_work);
+	INIT_WORK(&smc->conn.abort_work, smc_conn_abort_work);
 	INIT_LIST_HEAD(&smc->accept_q);
 	sock_lock_init_class_and_name(sk, "slock-AF_SMC", &smc_slock_key,
 				      "sk_lock-AF_SMC", &smc_key);
diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df32..34c654e6600 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,8 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	if (!READ_ONCE(smc->conn.freed))
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c14..1f0e8bd3264 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1276,6 +1276,7 @@ static void smc_buf_unuse(struct smc_connection *conn,
 /* remove a finished connection from its link group */
 void smc_conn_free(struct smc_connection *conn)
 {
+	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 	struct smc_link_group *lgr = conn->lgr;
 
 	if (!lgr || conn->freed)
@@ -1284,7 +1285,7 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
-	conn->freed = 1;
+	WRITE_ONCE(conn->freed, 1);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
@@ -1298,8 +1299,9 @@ void smc_conn_free(struct smc_connection *conn)
 			smcd_buf_detach(conn);
 	} else {
 		smc_cdc_wait_pend_tx_wr(conn);
-		if (current_work() != &conn->abort_work)
-			cancel_work_sync(&conn->abort_work);
+		if (current_work() != &conn->abort_work &&
+		    cancel_work_sync(&conn->abort_work))
+			sock_put(&smc->sk);
 	}
 	/* The handshake can retry another device or SMC version with this
 	 * connection, so it must never stay registered in an lgr it left.
@@ -1780,7 +1782,7 @@ void smcr_lgr_set_type_asym(struct smc_link_group *lgr,
 }
 
 /* abort connection, abort_work scheduled from tasklet context */
-static void smc_conn_abort_work(struct work_struct *work)
+void smc_conn_abort_work(struct work_struct *work)
 {
 	struct smc_connection *conn = container_of(work,
 						   struct smc_connection,
@@ -2096,12 +2098,11 @@ int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini)
 	smc_lgr_hold(conn->lgr); /* lgr_put in smc_conn_free() */
 	if (!conn->lgr->is_smcd)
 		smcr_link_hold(conn->lnk); /* link_put in smc_conn_free() */
-	conn->freed = 0;
+	WRITE_ONCE(conn->freed, 0);
 	conn->local_tx_ctrl.common.type = SMC_CDC_MSG_TYPE;
 	conn->local_tx_ctrl.len = SMC_WR_TX_SIZE;
 	conn->urg_state = SMC_URG_READ;
 	init_waitqueue_head(&conn->cdc_pend_tx_wq);
-	INIT_WORK(&smc->conn.abort_work, smc_conn_abort_work);
 	if (ini->is_smcd) {
 		conn->rx_off = sizeof(struct smcd_cdc_msg);
 		smcd_cdc_rx_init(conn); /* init tasklet for this conn */
diff --git a/net/smc/smc_core.h b/net/smc/smc_core.h
index bff4c9e1779..c4ca3fba398 100644
--- a/net/smc/smc_core.h
+++ b/net/smc/smc_core.h
@@ -596,6 +596,7 @@ void smc_rmb_sync_sg_for_cpu(struct smc_connection *conn);
 int smc_vlan_by_tcpsk(struct socket *clcsock, struct smc_init_info *ini);
 
 void smc_conn_free(struct smc_connection *conn);
+void smc_conn_abort_work(struct work_struct *work);
 int smc_conn_create(struct smc_sock *smc, struct smc_init_info *ini);
 int smc_core_init(void);
 void smc_core_exit(void);
diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
index 0f0c6df3bf2..a69809474df 100644
--- a/net/smc/smc_tx.c
+++ b/net/smc/smc_tx.c
@@ -126,8 +126,12 @@ static int smc_tx_wait(struct smc_sock *smc, int flags)
 
 static bool smc_tx_is_corked(struct smc_sock *smc)
 {
-	struct tcp_sock *tp = tcp_sk(smc->clcsock->sk);
+	struct tcp_sock *tp;
 
+	if (smc->conn.freed || !smc->clcsock)
+		return true;
+
+	tp = tcp_sk(smc->clcsock->sk);
 	return (tp->nonagle & TCP_NAGLE_CORK) ? true : false;
 }
 
