Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541703;
	b=xXNYyso5qi/G6A8JIg9upczAHQK6Sr7/a5XgVmHzkpuWO4JHBfL52vAlKmQ03hkIoA/o
	 miR8oGDqZxWggheXimEWU0MSobT8Zp6WI1Fg6skBdE6hOAe0xZiN0CicHZTtJYgM3qc8g
	 4CdcmOjqPjBxSOCD7EL4S/TOhCaq7+QQqWiBEr1yUDAwWcgzFteGC9Qx2X4e/63hFk5S5
	 ZInCKjNa2gDItwsr064jNMbD9uBjOKQgRaoNd3hE96joq6+AGenzTV8+AtSK43aeXb5Pb
	 w4Ng/B8NFPwepwC2nWbhA7Nzzq99PQ2mPc7Thy7wx9B+3MT1uGiTxnQW35NtDsrUGyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OxM0LM8n32eZTZddNUcU3Wrrl+1eJtk6NTdjHwaaPUs=;
	b=Ul3ldJL9P9aSQvvrBGhducIGiYRX9/GcQSdbYVjVqtpY7uOPirZ5EVeonhtcLRNMgeZR
	 i+jvG6XYK7Nliu2UR4mrw9VHrKLbytlr+pMwkDLPE6n645WE2FXP0iY+NBjjJEDdzDviF
	 lLsm2OqpssFqXhRVh0ynrcij1dJbdI2O+AjN3EdCYlwPiTkUccOKMNA0HUU/pNcidXJ0t
	 5gvVIVwvnd/U4XP8+RKQ3Jkv72oJySFnSnRTjpOXY6lAhzICPuy1HYcApeU4JoP+Mho76
	 qYbDOYxalcjbHZJftdvg25qjqafoDuNzLh6fNCTq67E7tVapdZimJYZQOVXxKgL9BCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGDBbVqq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A829E606A6A2;
	Sun,  6 Dec 2026 07:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QGDBbVqq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541703;
	b=xI6T/eQHTa7IMfhDRvseACOnhXK7qyKoxzfflG/xcECDKoQnHTc7oOjEB3GwoZwuA9Ki
	 Y3Xc1LW7lzVebZ0kqYyDUBo1gbyluGpxWLgrlu81pKH+fxqyjuePXg2TIey5qLSeMyfKC
	 QyVC+Dzl9mP5m2jhm5pztaViJ+pTeg3txuPsZBNMyZIbjHBprbaZhFBokM2SnxaUP5e2F
	 296ZCWgSszzuDtIQAYVHbBHpqvpNtEf2cxgA/FslEjNmDKyJajhhhqreVo++R4V003rJk
	 TLjodyf08JWmjMguy7DANtRuaTzI0dHhqUPbMsA9OhKeRFpWZaKMgYtkNPU6s0PG+DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OxM0LM8n32eZTZddNUcU3Wrrl+1eJtk6NTdjHwaaPUs=;
	b=sziQSP1yj7sQKYIkIXJIWwsPCn9qD1OuCO2VpmulGy/EFV1UH0CV2M9jR+zZ9GA40UBn
	 pV4wayt/6nSY+Mwmm3HPoYfAt+qUbIfFlXYYplQNW/V0k9GmZceRa1nwsowL+weideH6Z
	 Q60hS8oAQFWP5y9dFZ6jpBoHRj3EdFMxCJ4HbQ5C2UsvENfdJRdAm9KsQa9D00CE81qHQ
	 19DRBwNYZWwZaDo4kw4AvrFbIkTs0ZQjmwbXPRf+q23DF02tv1ruQFaLKwk3cSdh5GK9s
	 dj2C+WcThC3ea+C2qmN60lvslg3S4yoyoWsCFWHEF/sm2m59Ylg3lJfpvGU53PJuIEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 149591F00A07;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541703;
	bh=OxM0LM8n32eZTZddNUcU3Wrrl+1eJtk6NTdjHwaaPUs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QGDBbVqqmSKNtyVB1l1+iNJhChch9TDZSqJoMJOZq7MuxF/fm83Y1cPf2Dazaloe2
	 THx12wM53s1Tky6J803a3wbT6mKESPPZOlE35720tmX3yB3/vXzIz7SJzJqcBYZhil
	 rNCzFCIOCUSFIVa0Yp/JjtCa6ZQZnF3I9Pn7SNYejzmWktu7jIpIvOjtgE6IMHtpLi
	 VcXJs7EwMSXW42wDGbVBRTMmMMtao29rm8/xWFFTDGo+70xMzMsY/0unesxXx3Vtvm
	 2Jvu44W3OOqpkOmFkhuOOXlC/wn9IeXdZR8L4UJQ8FiKgSLhJuJy2HYSqmYoL6F+4R
	 al9YDem1mKOzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9170050696;
	Sun,  6 Dec 2026 07:21:40 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 02:21:41 -0500
Subject: [PATCH net v4 3/8] net/smc: store each cursor once in
 smc_switch_cursor()
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-b4-disp-7aa83bc6-v4-3-90de285008a0@proton.me>
References: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
To: "D. Wythe" <alibuda@linux.alibaba.com>, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, 
 Dust Li <dust.li@linux.alibaba.com>, Jakub Kicinski <kuba@kernel.org>, 
 Sidraya Jayagond <sidraya@linux.ibm.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Mahanta Jambigi <mjambigi@linux.ibm.com>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>, 
 netdev@vger.kernel.org, Stefan Raspl <raspl@linux.ibm.com>, 
 Wen Gu <guwen@linux.alibaba.com>, 
 Guangguan Wang <guangguan.wang@linux.alibaba.com>, 
 Tony Lu <tonylu@linux.alibaba.com>, linux-rdma@vger.kernel.org, 
 Wenjia Zhang <wenjia@linux.ibm.com>, Hidayath Khan <hidayath@linux.ibm.com>, 
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541699; l=3974;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=syayVtB8XmNA5+AiD+aM0CVuHJrxhFoLvmCPO04yuIE=;
 b=73Z6m3Z9a+4a3Ad0Nt6wRne8EFbnUwb985PmJAFjYXRgHaBNfuD4cIbv9nKsaHPwAfIJqal+6
 7GwaoeXqNibDCsm3KAAJnndo6x2cG3QQazkGV/sjbAP9tfnCgCmlMNO
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smc_switch_cursor() rewinds tx_curs_sent and local_tx_ctrl.prod, then
advances them and the two fin cursors in place with smc_curs_add(),
which updates count and wrap in separate steps. smc_tx_prepared_sends()
reads tx_curs_sent without send_lock or the socket spinlock, e.g. from
smc_close_stream_wait(): a cursor caught between the wrap increment and
the reduction of the count reads as nothing left to send, and close()
stops waiting while data is still queued.

Compute the cursors on local copies and store each of them once with
smc_curs_copy(), as smc_tx_rdma_writes() does.

Keep the store of tx_curs_sent before the credit to sndbuf_space, as it
is now: smc_tx_sendmsg() can take that space while the switch runs, and
smc_tx_prepared_sends() needs tx_curs_prep within one send buffer of
tx_curs_sent.

Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
Closes: https://lore.kernel.org/all/sashiko-outbox-215218@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/smc_core.c | 46 ++++++++++++++++++++++++++--------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index fb9f6a4eb683..303c31db3529 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1054,35 +1054,41 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
 			     struct smc_wr_buf *wr_buf)
 {
 	struct smc_connection *conn = &smc->conn;
-	union smc_host_cursor cons, fin;
+	union smc_host_cursor cons, prod, sent;
 	int rc = 0;
-	int diff;
+	int diff = 0;
 
 	conn->tx_switch_gen++;	/* completions of earlier sends: no credit */
-	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);
-	smc_curs_copy(&fin, &conn->local_tx_ctrl_fin, conn);
-	/* set prod cursor to old state, enforce tx_rdma_writes() */
-	smc_curs_copy(&conn->local_tx_ctrl.prod, &fin, conn);
+	/* The cursors of the connection have readers outside send_lock and
+	 * the socket spinlock: work on copies and store each cursor once.
+	 */
+	smc_curs_copy(&sent, &conn->tx_curs_fin, conn);
+	smc_curs_copy(&prod, &conn->local_tx_ctrl_fin, conn);
 	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
 
-	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &fin) < 0) {
-		/* cons cursor advanced more than fin, and prod was set
-		 * fin above, so now prod is smaller than cons. Fix that.
+	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &prod) < 0) {
+		/* cons cursor advanced more than fin: the peer has read
+		 * that far, so resend from there and count it as confirmed.
+		 */
+		diff = smc_curs_diff(conn->peer_rmbe_size, &prod, &cons);
+		smc_curs_add(conn->sndbuf_desc->len, &sent, diff);
+		smc_curs_add(conn->peer_rmbe_size, &prod, diff);
+		smc_curs_copy(&conn->tx_curs_fin, &sent, conn);
+		smc_curs_copy(&conn->local_tx_ctrl_fin, &prod, conn);
+	}
+	/* set the sent and prod cursors to the resend's start, enforce
+	 * tx_rdma_writes()
+	 */
+	smc_curs_copy(&conn->tx_curs_sent, &sent, conn);
+	smc_curs_copy(&conn->local_tx_ctrl.prod, &prod, conn);
+	if (diff > 0) {
+		/* after tx_curs_sent is stored: a sender that takes this
+		 * space moves tx_curs_prep, which has to stay within one
+		 * send buffer of tx_curs_sent
 		 */
-		diff = smc_curs_diff(conn->peer_rmbe_size, &fin, &cons);
-		smc_curs_add(conn->sndbuf_desc->len,
-			     &conn->tx_curs_sent, diff);
-		smc_curs_add(conn->sndbuf_desc->len,
-			     &conn->tx_curs_fin, diff);
-
 		smp_mb__before_atomic();
 		atomic_add(diff, &conn->sndbuf_space);
 		smp_mb__after_atomic();
-
-		smc_curs_add(conn->peer_rmbe_size,
-			     &conn->local_tx_ctrl.prod, diff);
-		smc_curs_add(conn->peer_rmbe_size,
-			     &conn->local_tx_ctrl_fin, diff);
 	}
 	/* recalculate, value is used by tx_rdma_writes() */
 	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));

-- 
2.56.1


