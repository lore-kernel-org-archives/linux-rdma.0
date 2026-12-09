Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785885;
	b=CMdJJA1GY+aIjVVwzUg1AlkXjLMrmTB8eQfztdAddfpDipwBrVdzWfA9mLQlCnpNQnu4
	 MhjUcbuAHYd34sJVaChGbs8vM/Amo48Ok/ZShIQywRj94xSX4qhsynH2gVBPXoMDHQApV
	 mHO7tW+QfMWuoEBsvrLUq0AeTMvTXHkGvA1Fi0T16u2U0eLnh9NzC4KByb5sl64P/qpTl
	 nCj0ufzLoQbz3Urp6NudsIYr+u3IGwtT+iQeHxhpVeiitAd2iWn44uV/L2UF9NRPvvK4F
	 Xa2LqdM1ir7/upTqg4tzHBQnmgIlVspJeJ1NXVDt9eGs1AL18gROX3HoqBXZZL0n1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785885;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NAWDtwye+PG2rHrSt4rPl2UC+Ul4/5hzqEKdlw5+EOA=;
	b=frAGYyov+LkJGcVLr3K2Lq/m9sc0ptSWGIvPhBs/N5XeUyvszWs3nzZH95X41VjjJsrM
	 sben68rbtyrWUM6fEKTAdNM/9LsIK/9t1qEhiAL6qaqql8QmjIlISWnUawUz5ApEFp09m
	 PdT4D8Oen7h/N8B3NqSdyv/TmbHonfVnbcfinCV6Hy+Xl50pyqAC9Wy1D7/pdWF6iBQST
	 VWJwchvMNUrprE//8LAvLmy7h2a5HcXhJeXZDRVIReRRLAsJDKpggFJ5hoZ0AEyFfVuUo
	 6NdQyG2dd1vcfqcpzq01gZOGp3sJvhqUbOzrgnjEpvw716uNUFb8CzYgiONZVxjON8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=p3H1JEpM;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DB7606A31D;
	Wed,  9 Dec 2026 03:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0DB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=p3H1JEpM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=NA
	WDtwye+PG2rHrSt4rPl2UC+Ul4/5hzqEKdlw5+EOA=; b=p3H1JEpMNO/r6MH1bO
	wsT46tLVK6yFkP5Fp4ioVK0EhYC2RMMPxaep8KRWUmL2Etx7aiZ6Rpxo6ctJp+Yf
	/CBt9+E9GifnI8hE1wQ1466kHSMAZQG9ZlM7MMTM9IJ1Z5ub2ImR3c2MczeaiWpa
	5VfkE1qHddyWH3Cs94/nRJgjE=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3N+mqxhhrAYG9Ew--.30373S2;
	Wed, 09 Dec 2026 11:10:35 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: "D . Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	Simon Horman <horms@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net] net/smc: validate peer CDC cursors to prevent sndbuf overflow
Date: Wed,  9 Dec 2026 11:10:14 +0800
Message-Id: <20261209031014.909327-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3N+mqxhhrAYG9Ew--.30373S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XF4xXry5CFWrAr1fJF4xWFg_yoW3Xw13pa
	n0qFy3ArWUXFn8ZFsIqwsrXrWFgw1vvF18Gr1UWF1fCa95Krnrtw40kF42vFWqqr429r10
	qrWkJFn5C3W5u37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U5R6wUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqwy9RWsYxqwL7QAA3g

In smc_cdc_msg_recv_action(), incoming peer CDC cursors (cons and prod)
are converted to host format and applied to conn->peer_rmbe_space,
conn->sndbuf_space (in SMC-D dmb_nocopy mode), and conn->bytes_to_rcv
without validating cursor bounds or enforcing the buffer-size invariants.

In SMC-D, smcd_cdc_msg_to_host() copies peer->cons directly without any
monotonicity or range check. Because smc_curs_diff() only checks
`old->wrap != new->wrap`, a malicious peer can toggle cons.wrap or send
out-of-range cons values across repeated CDC messages so that
atomic_add(diff_tx, &conn->sndbuf_space) inflates conn->sndbuf_space far
beyond conn->sndbuf_desc->len.

When smc_tx_sendmsg() subsequently copies user data into the ring buffer,
copylen exceeds conn->sndbuf_desc->len, causing the second ring-wrap
chunk `chunk_len = copylen - chunk_len` to exceed conn->sndbuf_desc->len
and overflow past the end of the compound-page sndbuf_desc allocation in
memcpy_from_msg(). On a kernel with CONFIG_HARDENED_USERCOPY=y, an
unprivileged uid=1000 user (with CONFIG_SMC=y and CONFIG_DIBS_LO=y)
deterministically triggers a kernel BUG(); with hardened usercopy
disabled, this results in a linear heap out-of-bounds write:

    usercopy: Kernel memory overwrite attempt detected to page alloc (offset 32, size 40880)!
    kernel BUG at mm/usercopy.c:102!
    RIP: 0010:usercopy_abort+0x6a/0x80
    Call Trace:
     <TASK>
     __check_object_size+0x612/0x650
     smc_tx_sendmsg+0x4a2/0x780
     smc_sendmsg+0xbd/0x180

Validate peer cons and prod cursor bounds and ensure diff_cons, diff_tx,
and diff_prod cannot push peer_rmbe_space, sndbuf_space, or bytes_to_rcv
past their respective buffer lengths before committing rx_ctrl; abort the
connection on invalid cursors. As defense in depth, clamp writespace in
smc_tx_sendmsg() to conn->sndbuf_desc->len.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and reproduced in QEMU on v7.4-rc6
(36727e33dc6a) as an unprivileged uid=1000 user in a user+net namespace
using SMC-Dv2 over dibs_loopback. With this fix applied, the forged CDC
cursor is rejected without advancing tx_curs_fin or triggering
usercopy_abort(), while normal SMC-D traffic continues to pass.

Fixes: cc0ab806fc52 ("net/smc: adapt cursor update when sndbuf and peer DMB are merged")
Cc: stable@vger.kernel.org
Assisted-by: deepseek-v4-flash
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 net/smc/smc_cdc.c |   64 +++++++++++++++++++++++++++++++++++++++++++----------
 net/smc/smc_tx.c  |    6 +++--
 2 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..000000000000 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -332,14 +332,52 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 {
 	union smc_host_cursor cons_old, prod_old;
 	struct smc_connection *conn = &smc->conn;
-	int diff_cons, diff_prod, diff_tx;
+	int diff_cons, diff_prod, diff_tx = 0;
+	struct smc_host_cdc_msg rx_ctrl;
 
 	smc_curs_copy(&prod_old, &conn->local_rx_ctrl.prod, conn);
 	smc_curs_copy(&cons_old, &conn->local_rx_ctrl.cons, conn);
-	smc_cdc_msg_to_host(&conn->local_rx_ctrl, cdc, conn);
+	rx_ctrl = conn->local_rx_ctrl;
+	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
+	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
+	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);
+
+	if (rx_ctrl.cons.count >= conn->peer_rmbe_size ||
+	    rx_ctrl.prod.count >= conn->rmb_desc->len)
+		goto out_abort;
 
 	diff_cons = smc_curs_diff(conn->peer_rmbe_size, &cons_old,
-				  &conn->local_rx_ctrl.cons);
+				  &rx_ctrl.cons);
+	if (diff_cons > conn->peer_rmbe_size -
+			atomic_read(&conn->peer_rmbe_space))
+		goto out_abort;
+
+	if (diff_cons && conn->lgr->is_smcd &&
+	    smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
+		if (rx_ctrl.cons.count >= conn->sndbuf_desc->len)
+			goto out_abort;
+		diff_tx = smc_curs_diff(conn->sndbuf_desc->len,
+					&conn->tx_curs_fin, &rx_ctrl.cons);
+		if (diff_tx > conn->sndbuf_desc->len -
+			      atomic_read(&conn->sndbuf_space))
+			goto out_abort;
+	}
+
+	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
+				  &rx_ctrl.prod);
+	if (diff_prod > conn->rmb_desc->len -
+			atomic_read(&conn->bytes_to_rcv))
+		goto out_abort;
+
+	conn->local_rx_ctrl.common.type = rx_ctrl.common.type;
+	conn->local_rx_ctrl.len = rx_ctrl.len;
+	conn->local_rx_ctrl.seqno = rx_ctrl.seqno;
+	conn->local_rx_ctrl.token = rx_ctrl.token;
+	smc_curs_copy(&conn->local_rx_ctrl.prod, &rx_ctrl.prod, conn);
+	smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);
+	conn->local_rx_ctrl.prod_flags = rx_ctrl.prod_flags;
+	conn->local_rx_ctrl.conn_state_flags = rx_ctrl.conn_state_flags;
+
 	if (diff_cons) {
 		/* peer_rmbe_space is decreased during data transfer with RDMA
 		 * write
@@ -355,12 +393,6 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 		 */
 		if (conn->lgr->is_smcd &&
 		    smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
-			/* Calculate consumed data and
-			 * increment free send buffer space.
-			 */
-			diff_tx = smc_curs_diff(conn->sndbuf_desc->len,
-						&conn->tx_curs_fin,
-						&conn->local_rx_ctrl.cons);
 			/* increase local sndbuf space and fin_curs */
 			smp_mb__before_atomic();
 			atomic_add(diff_tx, &conn->sndbuf_space);
@@ -372,9 +404,6 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 			smc_tx_sndbuf_nonfull(smc);
 		}
 	}
-
-	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
-				  &conn->local_rx_ctrl.prod);
 	if (diff_prod) {
 		if (conn->local_rx_ctrl.prod_flags.urg_data_present)
 			smc_cdc_handle_urg_data_arrival(smc, &diff_prod);
@@ -421,6 +450,17 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 		if (!queue_work(smc_close_wq, &conn->close_work))
 			sock_put(&smc->sk);
 	}
+	return;
+
+out_abort:
+	conn->local_rx_ctrl.conn_state_flags.peer_conn_abort = 1;
+	smc->sk.sk_err = ECONNRESET;
+	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
+	smc->sk.sk_shutdown |= RCV_SHUTDOWN;
+	smc_sock_set_flag(&smc->sk, SOCK_DONE);
+	sock_hold(&smc->sk); /* sock_put in close_work */
+	if (!queue_work(smc_close_wq, &conn->close_work))
+		sock_put(&smc->sk);
 }
 
 /* called under tasklet context */
diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
index 0f0c6df3bf2c..000000000000 100644
--- a/net/smc/smc_tx.c
+++ b/net/smc/smc_tx.c
@@ -221,7 +221,8 @@ int smc_tx_sendmsg(struct smc_sock *smc, struct msghdr *msg, size_t len)
 		if (msg->msg_flags & MSG_OOB)
 			conn->local_tx_ctrl.prod_flags.urg_data_pending = 1;
 
-		if (!atomic_read(&conn->sndbuf_space) || conn->urg_tx_pend) {
+		if (atomic_read(&conn->sndbuf_space) <= 0 ||
+		    conn->urg_tx_pend) {
 			if (send_done)
 				return send_done;
 			rc = smc_tx_wait(smc, msg->msg_flags);
@@ -232,7 +233,8 @@ int smc_tx_sendmsg(struct smc_sock *smc, struct msghdr *msg, size_t len)
 
 		/* initialize variables for 1st iteration of subsequent loop */
 		/* could be just 1 byte, even after smc_tx_wait above */
-		writespace = atomic_read(&conn->sndbuf_space);
+		writespace = min_t(int, atomic_read(&conn->sndbuf_space),
+				   conn->sndbuf_desc->len);
 		/* not more than what user space asked for */
 		copylen = min_t(size_t, send_remaining, writespace);
 		/* determine start of sndbuf */
-- 
2.43.0

