Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796289306;
	b=fykXD9OKPQbu3przjdHL72vw/Gm9WcoxdUsrXuF28E9t04m9safGn+ghhA75aCPUYl2u
	 omr5mcLZf933lkabCzKVq/ZSKbaAA9g8ROSFa3Ec3yXY4wF26lvF7JFB2ZoeA/Ks4LFbt
	 Zpg4gYczjBHYmnpRXpFZM4AdHf4HpcHp7OlYxD79HcRI0GCv0t6C7s3m9t3j1+lk24bU1
	 oJQlwxp3l4w35GGUvotJiYwxA5/EQCp51CmIL0RxmgPf0Pou7hSjuxws0gUEi8MDo7OpX
	 qsp26OWfMeFi0aVFk9otrgat2ot1DcZt4ac+s1KZHFlyovvioY6XdDqAbd42WLBBvzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289306;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0WvBVLPIRQ2FBrz2ViKQ7fTVHsz+EAx29jVgUcDHar0=;
	b=cW9NFK4d5okKHV6KPIWdSh4FovjkZajne6XQc5SHjNhnhMTeeO12AYdP9TkjNlNp8xSv
	 x8INwd4+NV6eaG9JDV+9rMAH85lQuAP0bY6s0Es9WICo+sZeFaLdkMqzSxAyWJumkdDBH
	 5cwAQdOUQyq3zJ/5PddqwKGdypCvuYPowmlJET8+/Y7wll4QB0RG+6hnOfgEDzOMLhpmB
	 bz6sXVhxOmDlhLnHo5ZEoii6Fo3ZXDSpno97VLHmejAe9W6nuCxog0j1SAM2fRW+XBB+g
	 NkMvY58J/2TbEhxyfJCcQ87XkYITU2BmQf7tYtdpJDgv7Ap+kSIpoOU4VWkHXcDq8jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6Yt86me;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11C160A2628;
	Thu,  3 Dec 2026 09:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6Yt86me
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796289306;
	b=Y3gQ/hrxwpq37QL9JNCbcRXSdyUUN33Yp4hg0nvnEMnrOUVuSuKWQCcznV0bXIYXXgTD
	 gb/g7P99GsSP7oJOe8qJWqbPre9+x/AXeZOBUp3y7UYzTDylt+Wcb75TZxSmn5Mdt3o7H
	 vqIy9OwZP2ABsA09ZU6IRjblMEiH3d8xBXGuo2qXWlcnMkJu8a/myPEcJcA4A2BK+Gk3O
	 WcgQmV+82o4HYruY/sZ9ndiyAW8DU4nVrB8P0dA4FthIRU3zuiTl8iCkp+jYJI+gbfmaL
	 nNl4cxUoqvEZ2Ger3TM2LDky/6O+ObOqqyq2JxiBOF4BiY1ZhVpCZfUHeWT/sDwdHOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796289306;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0WvBVLPIRQ2FBrz2ViKQ7fTVHsz+EAx29jVgUcDHar0=;
	b=u07Yb6KwloZJY4l8M+kZDz6lSrusRqx4CCwh9MPLrGzfP4GVY0Q9EKpE5rAWRPMGK3zH
	 myASif6nm/f9xL2HH4TVDEWWhAxa6vGA4a1PtddYc3TM6VXpXr3ER6z+wC6EJhWWH7YUS
	 uC1/ufS1u3awjozEMj06HTBvEKWH8j9+A4JL7gjzAhkmV5OEivpVsJ9k18Y3nm8aZNu2V
	 vr5pJ5CeIV0doS8bDGjoltA8MbuxBsg/pGW0chmdEuv7YpbsF1d/HgKUWcrDN3kams/kT
	 YuNJUxfg97Iz2+Qy4FJTJMrrhtOpR/eciz0E4z5a2tWLVKBaHyexq6JB/N10yozendg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CC4B1F00925;
	Thu,  3 Dec 2026 09:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796289306;
	bh=0WvBVLPIRQ2FBrz2ViKQ7fTVHsz+EAx29jVgUcDHar0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g6Yt86mezFD81xuuO+O1d9Xc8n5FluE1tlBSu7atmTnlZSq4Yf/rvSuMnjBWbp21j
	 7K91PB8k7djPnEbzZTQez7IRwgd8NTEtK9MG87VRYjxMSd1E6Kwo0SjC3oZ0QqT2DQ
	 zT/bMGzVBCvMOZmhWPsXWATY/MJ0J8UxZlcfwDrhRU1GDLTfg9PIRDI9sZ7sN88xAP
	 p8tLpLeSld9Y67Nr5HOUzxESsDmcF1JFvYk/bYKiA/W9s/5DRxHC6zJW1+3pewcjmL
	 kgrCGxvCil5ziQNKaKOgtIsLooc1JkHqLJBq4KOpNpgv4qnX13uEpDoKPXN4TaZfGO
	 ZDOAmQ99xkznQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 567E14F8BF;
	Thu,  3 Dec 2026 09:15:04 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 04:15:08 -0500
Subject: [PATCH net v3 6/7] net/smc: update the urgent state under the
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
Message-Id: <20261203-b4-disp-ba1ad55e-v3-6-6834ff90c5d0@proton.me>
References: <20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0@proton.me>
In-Reply-To: <20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0@proton.me>
To: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Mahanta Jambigi <mjambigi@linux.ibm.com>, 
 Sidraya Jayagond <sidraya@linux.ibm.com>, 
 "D. Wythe" <alibuda@linux.alibaba.com>, 
 Willem de Bruijn <willemb@google.com>, Dust Li <dust.li@linux.alibaba.com>
Cc: Wen Gu <guwen@linux.alibaba.com>, 
 Guangguan Wang <guangguan.wang@linux.alibaba.com>, 
 Tony Lu <tonylu@linux.alibaba.com>, Ursula Braun <ubraun@linux.ibm.com>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 Hidayath Khan <hidayath@linux.ibm.com>, Simon Horman <horms@kernel.org>, 
 Wenjia Zhang <wenjia@linux.ibm.com>, linux-kernel@vger.kernel.org, 
 Stefan Raspl <raspl@linux.ibm.com>, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796289302; l=5607;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=Fy0dIhaL7VK7j7kQ/CsLxmjr79frEYSGUfZNpefcGG4=;
 b=li5iM2qvihywQVjsKScBkdDITZGf8R7DXGEgknUvFjiW26iy7UDQUhOP0dPaUxLsZVVevM9i9
 xRGpYmBJAu1BGywFrf3MO+7rYKwlV35O2mAbySTL2EvmYZQgcbb3tqq
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smc_cdc_msg_recv_action() sets a new urgent mark, byte and state under
the socket spinlock, even while a reader owns the socket, and the
reader tests and changes urg_state under the socket lock only. In
smc_rx_recv_urg() a second urgent byte that arrives after the state was
set to SMC_URG_READ is returned in place of the first, and the next
recv(MSG_OOB) returns it again. In smc_rx_update_consumer() a mark set
after the test is overwritten with SMC_URG_READ: its byte is neither
returned nor skipped, and the sender, which waits for its urgent data
to be consumed, stalls.

Take the socket spinlock around both test-and-set sequences.
smc_rx_update_consumer() takes it only after a test without the lock
finds a mark or a pending skip, so a read with no urgent data is
unchanged. The lines of smc_rx_recv_urg() after its SMC_URG_VALID block
could only be reached through this race; drop them.

Fixes: de8474eb9d50 ("net/smc: urgent data support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-215220@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/smc_rx.c | 102 +++++++++++++++++++++++++++++++++----------------------
 1 file changed, 62 insertions(+), 40 deletions(-)

diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 564b976426ca..2680b91e882b 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -67,26 +67,38 @@ static int smc_rx_update_consumer(struct smc_sock *smc,
 
 	smc_curs_add(conn->rmb_desc->len, &cons, len);
 
-	/* did we process urgent data? */
+	/* did we process urgent data? smc_cdc_msg_recv_action() sets a new
+	 * mark under the socket spinlock, even while we own the socket:
+	 * test again under it. A mark set after the first test is left to
+	 * the next call, like one set after the unlock.
+	 */
 	if (conn->urg_state == SMC_URG_VALID || conn->urg_rx_skip_pend) {
-		diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
-				      &conn->urg_curs);
-		if (sock_flag(sk, SOCK_URGINLINE)) {
-			if (diff == 0) {
-				force = true;
-				rc = 1;
-				conn->urg_state = SMC_URG_READ;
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
+					conn->urg_state = SMC_URG_READ;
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
+					conn->urg_state = SMC_URG_READ;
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
@@ -314,42 +326,52 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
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
+			conn->urg_state = SMC_URG_READ;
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

-- 
2.56.1


