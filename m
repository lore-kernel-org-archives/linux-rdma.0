Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541704;
	b=gJOlsrpYhQxv7IghA/hi5GOZWJa6rPK5d7o3gPRoQGL9A7KVduFa+GlEcjAJ13XlCgJa
	 DJJl8IlIw8XpVfLMaPZeGvH2MP7gTvESPqSBw+d5zU0G0nGkyD0k5RV27+AiVvNm3KloD
	 PvgEHO7f+83wwIUhDiaCttVaRceWvHi//72zwQBk2OjEriD0Nij8lcOeW8bFYSiHfGKuH
	 9dQKjzABco9EJ0tvMdNDE1+4cZZRzrwcUB3judohJnD162gd8WXlUoWy6I8sgRt6G3ckk
	 3gQfxU3c9SM2uoh/DaHHP3R+ESYtkMvc+tBVKTm0iHDYiRnwo4R/BOw+Hsck62S1zLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541704;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GxnRCPH+gey1Vx9uof12vDui3IoptWfEVXQsxCtY9ao=;
	b=1ENDAKdf0HxY2pV1+d+HaLCS25eUZcRdTtZEvN0t8VoGErVPyN9DYlhsHTlg1zT/o8L1
	 ElWijZ4IXevU/knRxzY8so8+6Aa67GWxE+ASC+67EXVIW2hpLw2eiPW+srQS8kIdpMxPz
	 FWqLpAwNw9zV827Rjcw7oDzsk4ZQ7OiUgIqCyTIR9Q5X1EZqIVWIVWQ4AZyJ/Ycjfv6ag
	 Gncyw/+CVM9i4df4dQ2KnGL7uSFx4BvcZywmXFLHGQ2ySKxYvhbLoHx6NTJjkO+HFQcrN
	 958ldaifHQhNg6GEBl/WifL0HZMy5M8cLpkV0WvH/aFhOLU19KqJV/aiNax8SgMJScQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gglIOvkw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939F4606A689;
	Sun,  6 Dec 2026 07:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gglIOvkw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541704;
	b=FqFYGS3y26YzXGaVjanjz6odaliuu7nB7+J4kISt8rq2hwlh8C3uwGOjecS2bDf9PI4j
	 bQGew9BwErCh0OrHWktuRIMIqM6EEqP64wbMnwJArJwtJJlBXynTCCdhFjN5LXq9bIjDj
	 gQWRhiR/3K12nyjqLMIzNEawDczAl2lvI5yKRmzI7g3VxB4/UvfDcqFOMoCTQ4toXQerq
	 6SQunokzZPN5ajEhx/S9wrK9TejB4xUkHdLoVzgXPhLzOwnkUq0/3GFEEN67KNS4UYfES
	 hI4n6C2wswq6770dEejhmBKLWAwCINkwjh8wOup4DqEM8iv69K52F1JXj1UbdHajozg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GxnRCPH+gey1Vx9uof12vDui3IoptWfEVXQsxCtY9ao=;
	b=eGTokIlUJozzJG1pejN0BG7MddSwdNA4ULeSpmu5xwKnjgJQO4+BpdZPaDYKd9v9RQln
	 wVOfB7MWjvTZBeosAlr5K5E3a+TIy2SmPvPtquf7L25CSy6Vc5BpHdYR6Hw8H1RHodikw
	 xSnsvQS1pse0R2iH3nptd0hsnfX1iayV7lPPDY3oE33GialJlANQVPWpCMa1POeAJAnIN
	 99YjTVVJXcsFxQaWb5HKwNOqzfnM836MRL0UhU3YSCFZeDYIz9U/sGgfALW0FDvwGYde5
	 bmktan+xjwQ4BeUaLQXIKwoeCwaFqMwr/e4Tc3Qpp5SXWNv2k32OlbBozwYiaQ2J9Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E3DFB1F00A13;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541704;
	bh=GxnRCPH+gey1Vx9uof12vDui3IoptWfEVXQsxCtY9ao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gglIOvkwU3BMBkCTNEn0zvFtrI0kQLRfnkfrsZx9gTg8XpRZtLjvx2EY6Pnjp0Giz
	 ikx6YnSk3LLchG9rGup00gtxiHW+fcUyMvKhgB0GsFFwDbib+mCbSxRv0PpMg/YPig
	 rAeNjuRfSsOApF4B+xkh7qs5cOJc7B/9Qjf53k5JdTxjMMJ5xwA3VdoEVl2PMyFG8z
	 05j7um9Kli0BFaum0wruafgu6rhVLCDN5YvpuFNlhfWAnL2nKp6YR8gMdVZg4GfQR5
	 EtHxvJzKBDLdFuPPGVJFCNxTT2Itb6eDGkag4AsK1krGyOpXJuYWDQWInRTOJzVIKT
	 QPnJH6Cm/FuoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C905506A2;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 02:21:44 -0500
Subject: [PATCH net v4 6/8] net/smc: update the urgent state under the
 socket spinlock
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
Message-Id: <20261206-b4-disp-7aa83bc6-v4-6-90de285008a0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541699; l=9042;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=fC/iOk1qMDTH27S1zhpfaJ/vP1UjjYoLJ9yj4Hr2UbA=;
 b=RtWm5ookHBG1B2cbBXvjoUHyn33MQa/tm4OaXVMoKRf3h6/NvPlUVC1o9H0Q1tzzI33efuaex
 ZYRarXCe8ItDNVWyY5BhMTmYVOdo93H4ujMQ7edT6VobyXyy1vl8Ne+
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smc_cdc_msg_recv_action() sets a new urgent mark, byte and state under
the socket spinlock, even while a reader owns the socket. The reader
tests and changes urg_state under the socket lock only. In
smc_rx_recv_urg(), a second urgent byte that arrives after the state was
set to SMC_URG_READ is returned in place of the first, and the next
recv(MSG_OOB) returns it again. In smc_rx_update_consumer(), a mark set
after the test is overwritten with SMC_URG_READ: its byte is neither
returned nor skipped, and the sender, which waits for its urgent data
to be consumed, stalls.

Take the socket spinlock around both test-and-set sequences.
smc_rx_update_consumer() takes it only after a test without the lock
finds a mark or a pending skip, so a read with no urgent data is
unchanged. The lines in smc_rx_recv_urg() after its SMC_URG_VALID block
could only be reached through this race; drop them.

SIOCATMARK copies urg_curs and then tests urg_state: take the spinlock
there as well, so that a mark set between the two is not paired with
the old cursor.

The first test in smc_rx_update_consumer() stays without the lock.
Mark it, and the other reads of urg_state outside the spinlock, with
READ_ONCE(); the writes that can race with them use WRITE_ONCE().

Fixes: de8474eb9d50 ("net/smc: urgent data support")
Closes: https://lore.kernel.org/all/sashiko-outbox-215220@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/af_smc.c  |  10 ++++-
 net/smc/smc_cdc.c |   4 +-
 net/smc/smc_rx.c  | 111 +++++++++++++++++++++++++++++++++---------------------
 3 files changed, 79 insertions(+), 46 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index 3877a3a4cbae..2c4824c6f245 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -2946,7 +2946,7 @@ __poll_t smc_poll(struct file *file, struct socket *sock,
 				mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP;
 			if (sk->sk_state == SMC_APPCLOSEWAIT1)
 				mask |= EPOLLIN;
-			if (smc->conn.urg_state == SMC_URG_VALID)
+			if (READ_ONCE(smc->conn.urg_state) == SMC_URG_VALID)
 				mask |= EPOLLPRI;
 		}
 	}
@@ -3275,12 +3275,20 @@ int smc_ioctl(struct socket *sock, unsigned int cmd,
 		    smc->sk.sk_state == SMC_CLOSED) {
 			answ = 0;
 		} else {
+			/* smc_cdc_msg_recv_action() sets a new mark under
+			 * the socket spinlock, even while we own the socket:
+			 * read the mark together with its state.
+			 */
+			local_bh_disable();
+			bh_lock_sock(&smc->sk);
 			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
 			smc_curs_copy(&urg, &conn->urg_curs, conn);
 			answ = (conn->urg_state == SMC_URG_VALID ||
 				conn->urg_rx_skip_pend) &&
 			       smc_curs_sdiff(conn->rmb_desc->len,
 					      &cons, &urg) == 1;
+			bh_unlock_sock(&smc->sk);
+			local_bh_enable();
 		}
 		break;
 	default:
diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 91e1636021b7..6eccb5c879c3 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -302,7 +302,7 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,
 
 	/* new data included urgent business */
 	smc_curs_copy(&conn->urg_curs, &conn->local_rx_ctrl.prod, conn);
-	conn->urg_state = SMC_URG_VALID;
+	WRITE_ONCE(conn->urg_state, SMC_URG_VALID);
 	if (!sock_flag(&smc->sk, SOCK_URGINLINE))
 		/* we'll skip the urgent byte, so don't account for it */
 		(*diff_prod)--;
@@ -397,7 +397,7 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 		if (conn->local_rx_ctrl.prod_flags.write_blocked)
 			smc->sk.sk_data_ready(&smc->sk);
 		if (conn->local_rx_ctrl.prod_flags.urg_data_pending)
-			conn->urg_state = SMC_URG_NOTYET;
+			WRITE_ONCE(conn->urg_state, SMC_URG_NOTYET);
 	}
 
 	/* trigger sndbuf consumer: RDMA write into peer RMBE and CDC */
diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 564b976426ca..fd58d4cb6594 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -67,26 +67,41 @@ static int smc_rx_update_consumer(struct smc_sock *smc,
 
 	smc_curs_add(conn->rmb_desc->len, &cons, len);
 
-	/* did we process urgent data? */
-	if (conn->urg_state == SMC_URG_VALID || conn->urg_rx_skip_pend) {
-		diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
-				      &conn->urg_curs);
-		if (sock_flag(sk, SOCK_URGINLINE)) {
-			if (diff == 0) {
-				force = true;
-				rc = 1;
-				conn->urg_state = SMC_URG_READ;
+	/* did we process urgent data? smc_cdc_msg_recv_action() sets a new
+	 * mark under the socket spinlock, even while we own the socket:
+	 * test again under the spinlock. A mark set after the first test is
+	 * left to the next call, like one set after the unlock.
+	 */
+	if (READ_ONCE(conn->urg_state) == SMC_URG_VALID ||
+	    conn->urg_rx_skip_pend) {
+		local_bh_disable();
+		bh_lock_sock(sk);
+		if (conn->urg_state == SMC_URG_VALID ||
+		    conn->urg_rx_skip_pend) {
+			diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
+					      &conn->urg_curs);
+			if (sock_flag(sk, SOCK_URGINLINE)) {
+				if (diff == 0) {
+					force = true;
+					rc = 1;
+					WRITE_ONCE(conn->urg_state,
+						   SMC_URG_READ);
+				}
+			} else {
+				if (diff == 1) {
+					/* skip urgent byte */
+					force = true;
+					smc_curs_add(conn->rmb_desc->len,
+						     &cons, 1);
+					conn->urg_rx_skip_pend = false;
+				} else if (diff < -1)
+					/* we read past urgent byte */
+					WRITE_ONCE(conn->urg_state,
+						   SMC_URG_READ);
 			}
-		} else {
-			if (diff == 1) {
-				/* skip urgent byte */
-				force = true;
-				smc_curs_add(conn->rmb_desc->len, &cons, 1);
-				conn->urg_rx_skip_pend = false;
-			} else if (diff < -1)
-				/* we read past urgent byte */
-				conn->urg_state = SMC_URG_READ;
 		}
+		bh_unlock_sock(sk);
+		local_bh_enable();
 	}
 
 	smc_curs_copy(&conn->local_tx_ctrl.cons, &cons, conn);
@@ -314,42 +329,52 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
 	struct smc_connection *conn = &smc->conn;
 	union smc_host_cursor cons;
 	struct sock *sk = &smc->sk;
+	bool valid;
+	char byte;
 	int rc = 0;
 
-	if (sock_flag(sk, SOCK_URGINLINE) ||
-	    !(conn->urg_state == SMC_URG_VALID) ||
-	    conn->urg_state == SMC_URG_READ)
+	if (sock_flag(sk, SOCK_URGINLINE))
 		return -EINVAL;
 
-	SMC_STAT_INC(smc, urg_data_cnt);
-	if (conn->urg_state == SMC_URG_VALID) {
-		if (!(flags & MSG_PEEK))
-			smc->conn.urg_state = SMC_URG_READ;
-		msg->msg_flags |= MSG_OOB;
+	/* smc_cdc_msg_recv_action() sets a new mark and byte under the
+	 * socket spinlock, even while we own the socket: take the byte
+	 * together with the state it belongs to.
+	 */
+	local_bh_disable();
+	bh_lock_sock(sk);
+	valid = conn->urg_state == SMC_URG_VALID;
+	if (valid) {
+		byte = conn->urg_rx_byte;
 		if (len > 0) {
-			if (!(flags & MSG_TRUNC))
-				rc = memcpy_to_msg(msg, &conn->urg_rx_byte, 1);
-			len = 1;
 			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
 			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
 					   &conn->urg_curs) > 1)
 				conn->urg_rx_skip_pend = true;
-			/* Urgent Byte was already accounted for, but trigger
-			 * skipping the urgent byte in non-inline case
-			 */
-			if (!(flags & MSG_PEEK))
-				smc_rx_update_consumer(smc, cons, 0);
-		} else {
-			msg->msg_flags |= MSG_TRUNC;
 		}
-
-		return rc ? -EFAULT : len;
+		if (!(flags & MSG_PEEK))
+			WRITE_ONCE(conn->urg_state, SMC_URG_READ);
 	}
+	bh_unlock_sock(sk);
+	local_bh_enable();
+	if (!valid)
+		return -EINVAL;
 
-	if (sk->sk_state == SMC_CLOSED || sk->sk_shutdown & RCV_SHUTDOWN)
-		return 0;
+	SMC_STAT_INC(smc, urg_data_cnt);
+	msg->msg_flags |= MSG_OOB;
+	if (len > 0) {
+		if (!(flags & MSG_TRUNC))
+			rc = memcpy_to_msg(msg, &byte, 1);
+		len = 1;
+		/* Urgent Byte was already accounted for, but trigger
+		 * skipping the urgent byte in non-inline case
+		 */
+		if (!(flags & MSG_PEEK))
+			smc_rx_update_consumer(smc, cons, 0);
+	} else {
+		msg->msg_flags |= MSG_TRUNC;
+	}
 
-	return -EAGAIN;
+	return rc ? -EFAULT : len;
 }
 
 static bool smc_rx_recvmsg_data_available(struct smc_sock *smc, size_t peeked)
@@ -358,7 +383,7 @@ static bool smc_rx_recvmsg_data_available(struct smc_sock *smc, size_t peeked)
 
 	if (smc_rx_data_available(conn, peeked))
 		return true;
-	else if (conn->urg_state == SMC_URG_VALID)
+	else if (READ_ONCE(conn->urg_state) == SMC_URG_VALID)
 		/* we received a single urgent Byte - skip */
 		smc_rx_update_cons(smc, 0);
 	return false;
@@ -496,7 +521,7 @@ int smc_rx_recvmsg(struct smc_sock *smc, struct msghdr *msg,
 		/* subsequent splice() calls pick up where previous left */
 		if (splbytes)
 			smc_curs_add(conn->rmb_desc->len, &cons, splbytes);
-		if (conn->urg_state == SMC_URG_VALID &&
+		if (READ_ONCE(conn->urg_state) == SMC_URG_VALID &&
 		    sock_flag(&smc->sk, SOCK_URGINLINE) &&
 		    readable > 1)
 			readable--;	/* always stop at urgent Byte */

-- 
2.56.1


