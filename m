Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093974;
	b=W8xq4Hfi8kxY0+hdT7Sb/GTAreQBZJ+ElDlN7pUDQ7b1d0Gii0H+BVv7kik1hNz6flZx
	 6mTZF/0KXyVa8Bd5OSI3xCEjMskwLQvgeOmekDkjppOVcf21OQV60nBgnKPDAIwAy9jG2
	 qd+lSTvEQrDNk1FPanqSrg6+kSMSBBpE+lfc2tPonHo7hFcDVa52/FHMn5oI08PpTR8XC
	 REM327jFEH7cyz6dprOmdNLwT5jtCP1k4R99K+CRVakB4CUbMBLmMBEfMM0FvfiTxtxta
	 NAUlG9Hez+V6e5K4z9slek8wCwpqul729fo951xsSPp0IwHSJPBtQs9wEwt5ibXnLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
	b=4iLfkN1pi8v3F8l6uQBnbbsMjc/wRHRBLExaabMlAqcobhwq37fNtU1IDKTHVCd6PNY3
	 Obyvt7CO3KpNfSEfndy31L1Kz2qBbsfN2ybiBW5K3BsQsULMTfz8d+DCL5UdICsYEp8z7
	 He+e2kKs4Ueyw5CK9ANWFx1F9hA48AUOi0c9j1AS7SKF6FP2IRQTls1licVTsl/tGfFrD
	 5IW0xnSJB0n1x5nAaEkQ46u1Mqwi9gETUkNUaPG+mVnJPx5BuNM7ioBggdkW97gzL+ONt
	 Hrw51K8Ghga59wGMw8oL6rEfYQ+mkT1ktYSiJKDYAU50Dmqs2NyKDGIyhVyAprKctKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nJFcCA;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E374E606A337
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 06:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E374E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1nJFcCA
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4613593eec.0
        for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 22:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093973; x=1798698773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
        b=Y1nJFcCAtj5X7yoonuKcUhct8wnaERoc2bfl6WwbKMBKThCYn/2IYCb8NAzNzvKDEi
         95Wx28qE5hUyditWOUX9sovoYqgvsDpP3Ha04+Ammw1YSfZQjlcbpyzTTo+DQlbgmesf
         OYxS65DWwi5wmkA0uX/04FbhXgdSxqPj8OUwcdfprSjV68/p4f3esbAVtWWo8i5UhSgm
         6kPrzswtHG0mDdEDKquC3njgH7I2CFZ/hVaZrZP5jJT1BfZo1J1EHrH7FThFibRKLhAj
         cMlmVvNYyhwFiFUkD44jet4azh+1SAHUjK8le+IgeMnN3KHR3ttAPUt/KdvKqCn85QHY
         2jOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093973; x=1798698773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXk+uGIecthJlGtcHGxkFnX9chPcCyOdaqqxM0WlXRA=;
        b=qBjXrIF7k4emNVYcH7Eg2PXee3weuwQaDIG/8MOKvzhyvtAid3Yc18LsO2P5Zufsoy
         yc9GhksJNhoeiXdpWCvN8aQc+RFddSyX/cy1H/I7MzcZUEJAJDHJKy/BXctf5O0ULaLC
         SSRRX0eqzjQEEqii4F8ukL/p8APljwlyVHvkFCWyVJb3UwJdLaMghhdCAXQTv2TFBuPz
         UY9/iC751ZCyxblmaI8MyUTfvRA81xzwWewbh41JSlJNsG/3o2of0dxeOG7QUIOaUMPV
         QoSnMtfz4+GyGfmm+Jo1Q8a0Xym5BtU/jXEi6wG+Yipjq8jT6mophmTUyi+NQfHaG5lI
         ZU3A==
X-Forwarded-Encrypted: i=1; AL+hErH/rzaothgo+Rje28Y8zDPUcF3Kp7JRO62/LuBA/ytbNtNJXu/CweWa8jeHyuBDuvhHYg7a6e6cCUaA@vger.kernel.org
X-Gm-Message-State: AB4q+uFp7V3MvnBs9EwsSL4CL7wi0PGhk8A2BZZdjV/3gX5Vn4earuWo
	6sPT2AZ6RkvsxX8xJStVv1rvzhCBPHY0mKTYPRN1O8FC8d3N5UrlejYB
X-Gm-Gg: AZFdTZdQg+SkPfRRylpXfMl4O+7S7xRsOHOSzjrSw+u478hz/7EcUihSDnhpTIj6Q60
	dqvGMFn8/06OjJYrrfn/AIu9PCMDxy/9Ea+H8esJ6b4pL+oVcK0Kz8SoR2rZxz5YQEW+IxYsmaJ
	YjmWHc3DQWZfg2jxw1Dcgemma3Ar6mqFyAD60hrVHc5SR1bZioCoQxK5k127kwQegTj9J08mT0e
	817Lv+kuLzK17KN/mxv6clLKdU1XLMAIGEWfhuN0N++LKDyjhEmQiXVY1LTuADENYPgYnMsnXgs
	uVkLxw7DJf0qiHihRkpG5l1IisnjwGmi7hUrBVlCg/qRtImziiLw5yBWW0DLAnPEhrbvaNitKeH
	AuOGn3YPmoniBPPwhUpXz8cJrNp3oK2iH18s6NHdYkRMz+MNHSDKY03dtSauLjf5Obg0L97iQAi
	SMHHlZPn7yA0ydrlpWP2b66pbhyTX1PhC0+zUvGwBIciam/mqDx7CwgGEW2w7AEqXpLq16qZohw
	0IgMAxhaUhwWvfseyWClgbgBG+f3fm8CTkR7E7Lt+hqW/Jpn3Y2grleXTTdusHQdj7iSZ7IErof
	ObLgk40cbYFiCY2aIQCERX+T/QMPNVy8Khhk8y2Xi2EpYJPnA6IZ9U9rcuwhwUztnWtb/d97e2q
	5MwCA6HRpo6auHyw=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr11390254eec.1.1798093972717;
        Wed, 23 Dec 2026 22:32:52 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm48641854eec.14.2026.12.23.22.32.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 22:32:52 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: "D . Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 14:32:48 +0800
Message-ID: <20261224063248.21666-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

smc_cdc_msg_validate() overwrites conn->lnk directly when a
failover-validation CDC arrives with diff < 0 (meaning the peer's
sequence number is ahead of conn->local_rx_ctrl.seqno, i.e., we missed
CDC messages). This bypasses the per-link connection count and link
reference held by the connection, leaving the old link with a leaked
reference/count and the new link missing both, so the new link can be
freed while conn->lnk still points to it and later QP completions
dereference the freed link.

Use smc_switch_link_and_count() under conn->send_lock when switching
conn->lnk to a different usable link, and serialize all link-reference
ownership hazards around smc_cdc_msg_validate():

- Guard against SMC_INIT (and SMC_CLOSED) via
  smp_load_acquire(&smc->sk.sk_state), pairing with the
  smp_store_release() transitions to SMC_ACTIVE in smc_connect_rdma()
  and smc_listen_out_connected(). This ensures smc_conn_create() has
  taken the connection's link reference and initialized abort_work, and
  client handshake's unlocked smc_switch_link_and_count() has completed,
  before smc_cdc_msg_validate() can switch conn->lnk or queue
  abort_work.
- Keep read_lock_bh(&lgr->conns_lock) held in smc_cdc_rx_handler()
  across smc_cdc_msg_validate() (queuing abort_work only after unlock,
  with sock_hold() taken beforehand). Since smc_conn_free() cannot put
  conn->lnk until smc_lgr_unregister_conn() has acquired
  write_lock_bh(&lgr->conns_lock), erased conn from lgr->conns_all, and
  decremented conn->lnk->conn_cnt, this prevents concurrent
  smc_conn_free() or smc_conn_kill() from double-putting conn->lnk or
  miscounting conn_cnt. Nesting conn->send_lock under lgr->conns_lock
  matches the existing lock order in smc_switch_conns().
- Check and set conn->out_of_sync under conn->send_lock to serialize
  concurrent failover-validation RX tasklets across links, and verify
  smc_link_usable(link) before switching conn->lnk.

Fixes: 20c9398d3309 ("net/smc: Resolve the race between SMC-R link access and clear")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
v1 -> v2:
- Fix commit description (diff < 0 means missed CDC messages, not stale).
- Target net tree and add Fixes: 20c9398d3309.
- Skip SMC_INIT (and SMC_CLOSED) via smp_load_acquire(&smc->sk.sk_state)
  so smc_cdc_msg_validate() never runs before smc_conn_create() takes
  the link reference / initializes abort_work or during client handshake
  link reassignment.
- Hold read_lock_bh(&lgr->conns_lock) across smc_cdc_msg_validate() to
  serialize against concurrent smc_lgr_unregister_conn() / smc_conn_free(),
  queue abort_work after unlock, check conn->out_of_sync under send_lock,
  and verify smc_link_usable(link) before switching.

 net/smc/smc_cdc.c | 51 +++++++++++++++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03..057eb3c 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -305,26 +305,41 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,
 	sk_send_sigurg(&smc->sk);
 }
 
-static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
+/* Caller must hold read_lock_bh(&lgr->conns_lock) */
+static bool smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 				 struct smc_link *link)
 {
 	struct smc_connection *conn = &smc->conn;
 	u16 recv_seq = ntohs(cdc->seqno);
+	u8 state;
 	s16 diff;
 
+	/* Skip connections still in handshake (where link ref, final link
+	 * assignment, and abort_work may not be settled) or already closed.
+	 */
+	state = smp_load_acquire(&smc->sk.sk_state);
+	if (state == SMC_INIT || state == SMC_CLOSED)
+		return false;
+
 	/* check that seqnum was seen before */
 	diff = conn->local_rx_ctrl.seqno - recv_seq;
-	if (diff < 0) { /* diff larger than 0x7fff */
-		/* drop connection */
-		conn->out_of_sync = 1;	/* prevent any further receives */
-		spin_lock_bh(&conn->send_lock);
-		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
-		conn->lnk = link;
+	if (diff >= 0)
+		return false;
+
+	/* drop connection */
+	spin_lock_bh(&conn->send_lock);
+	if (conn->out_of_sync) {
 		spin_unlock_bh(&conn->send_lock);
-		sock_hold(&smc->sk); /* sock_put in abort_work */
-		if (!queue_work(smc_close_wq, &conn->abort_work))
-			sock_put(&smc->sk);
+		return false;
 	}
+	/* prevent any further receives */
+	WRITE_ONCE(conn->out_of_sync, 1);
+	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
+	if (conn->lnk != link && smc_link_usable(link))
+		smc_switch_link_and_count(conn, link);
+	spin_unlock_bh(&conn->send_lock);
+
+	return true;
 }
 
 static void smc_cdc_msg_recv_action(struct smc_sock *smc,
@@ -483,18 +498,24 @@ static void smc_cdc_rx_handler(struct ib_wc *wc, void *buf)
 	lgr = smc_get_lgr(link);
 	read_lock_bh(&lgr->conns_lock);
 	conn = smc_lgr_find_conn(ntohl(cdc->token), lgr);
-	if (!conn || conn->out_of_sync) {
+	if (!conn || READ_ONCE(conn->out_of_sync)) {
 		read_unlock_bh(&lgr->conns_lock);
 		return;
 	}
 	smc = container_of(conn, struct smc_sock, conn);
+	if (cdc->prod_flags.failover_validation) {
+		bool abort = smc_cdc_msg_validate(smc, cdc, link);
+
+		if (abort)
+			sock_hold(&smc->sk); /* sock_put in abort_work */
+		read_unlock_bh(&lgr->conns_lock);
+		if (abort && !queue_work(smc_close_wq, &conn->abort_work))
+			sock_put(&smc->sk);
+		return;
+	}
 	sock_hold(&smc->sk);
 	read_unlock_bh(&lgr->conns_lock);
 
-	if (cdc->prod_flags.failover_validation) {
-		smc_cdc_msg_validate(smc, cdc, link);
-		goto out;
-	}
 	if (smc_cdc_before(ntohs(cdc->seqno),
 			   conn->local_rx_ctrl.seqno))
 		/* received seqno is old */
-- 
2.50.1 (Apple Git-155)

