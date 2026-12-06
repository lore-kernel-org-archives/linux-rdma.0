Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541703;
	b=ol9pk9QpuR/xpEy02DTH/T56JhnB6kNerNh+7BPRUW/vzJxB3K9hrQtyosqc+gZ7uPyA
	 jwIZqqBEIxGCF4+HHjIjDI8yHk8Yhc72NiqLZpEfupmiJY5mkvT6TFkiqjYckdbUBAbNX
	 +Yg6byUshY9YjmE5jq/Or47DjRNpID32wrTCf+8h5l5lnFq3X670+b5qLNr/qLY/L1h4c
	 3mLvfQTZuxHZ8fHNHq71MDNSNijSbTChyOhfYQJhMtS+WxWiOny5CyEtaW05ItqBZiuEN
	 A7t1ilfpg+LI+4cYgPrlmA8CDMTUpvtl8g9IS4VmYHF6ki5qLVAxcv87n8g23i9Y7Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CAcP8+CW1xP6GPlSUeMkTE74GO/kBw569SZ1NmR2rvY=;
	b=rrSQuYkWihpMbJdXZeo2aWPwh7EiICPXzXYWsoTi0adtN46XdgEcfLrDdsPbhxQCuPJd
	 4H5g+zzJq+/qiIHbC+d0rz/fkmhx7rHuzoT+IqZCtqBTAqRAY+ITJAutOs2+ckJrq7fe9
	 YSsdckR61/l3aezjfbNiA/ZzZl6J1FzS+d/zqOGFvuwYXBweNfNLDA3Y+IGJzMhOVL02j
	 f1jKNAhZHAp0kAO1oTA6maezOY547BcxmXtUe9zGxoa7e6tgVAzspEE25fiSJ+q/mACzv
	 0Ct0i+NCmIhBkxLCWpF4xZ3pS5rfNFC55LJZesHWEegcEjsKFYX0NcxxQhPLiZcPjBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P28Y38FQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2296B606A686;
	Sun,  6 Dec 2026 07:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P28Y38FQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541703;
	b=HGRAGzXMQBwQllEG+67xk01LFkWkriiEm8pCusDNc4Gn54RgXm6n/bu8s1JPeYIJFUH+
	 +feXHDVxh7UDVTwgVlgKntQJRP3XukzWEr6oTUKUkeVZe8jk9H3AGSylQWlSsckmplEch
	 gfwxTqHB8M3X7guTu5N4KLdm9pvVom2AB/Sek+/HXQHdplzu8KSGiIFc/8sZcJIqY7oM+
	 njYgx0w+kUtST1tV09aPbEVjgSPCoeIrQaXs+9FmALVI455pRwDQW/u3wvXSw1nn0SH/Z
	 5cQJQsM2I6hSdv/NPCq0/jwFmyjGMlTB6mxq/2aHRnsLEpE49RIyZlxcwzWdqhB/XwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CAcP8+CW1xP6GPlSUeMkTE74GO/kBw569SZ1NmR2rvY=;
	b=cwiX3IPinUBC5P89k8ayO77crRAJyb+bb0bZ407fzLZ4E2WY6WyOvEesl0gRHmtCZ1JC
	 n3ajqN5ekRawWdu222taoBugFvXOboKSW61illWaTuHv+z/Qo6SkIv8aSaYObGwcWxb5b
	 JnAt2jyJ6bcDUByqqduFJLSt+0osTRhsEJrEa/vCHjBXthVY5MqAaO0zO+YOFak7Rv2VE
	 8CL8FV5SOZulSqkRVCFxMapXPMTJ1UDKICKiWADcmuV/DKpr2UKg63eN+ph8PZk1nLEVY
	 1P+IZcGKrNnmpihGWah8mBaaR5gOGIEjUtf59JfWqF+pWYRaAk9WxeOz1g4XgCL8cjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E03931F0093B;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541702;
	bh=CAcP8+CW1xP6GPlSUeMkTE74GO/kBw569SZ1NmR2rvY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P28Y38FQJvi/LIWalmb77a/nHhBSpqTKcMbu4g5xHdlhRkBiWG+897LBrcn85F7+z
	 SP0b1WInFD2TMbv279bORDn9CzHZd+LM3ABmSHIsdBV9bhb7bH0ASliAJGIrhvuxqN
	 hF6pkzSdxRqpqDdjf7Yzkv6XVGaij+GzZ6lvFUum2pr8XBf04WNMJd8xIdX5pCddmM
	 AqHdte5f0uSU2PTUcHBoyezGWwzyZ9c672joAd4alVkadoXya+/njbx9aqNbB+8iLs
	 2slTRNHdXqY915OWdNeVY9qJNAIW6K2PK/cOkMohVUFhyxMYKaLYUU1maXgiwHH53O
	 d8EVsfB8WL3kQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5EE05069E;
	Sun,  6 Dec 2026 07:21:40 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 02:21:43 -0500
Subject: [PATCH net v4 5/8] net/smc: order the urgent mark across the
 cursor wrap rollover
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
Message-Id: <20261206-b4-disp-7aa83bc6-v4-5-90de285008a0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541699; l=4656;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=bsl2yhy0E2Pxs7MRPK/JcHc7xHI5FymTLM4tOfgKqTQ=;
 b=h4tc3WpMiD9wSkE8j0Ou+vUvx6xlBl9Z749SyOiJw0O7chcs/X419ObBsN0vO/TAGVcE1V0Xx
 qyL5ZsqIRhkBXk4y7+p/BFw6fRv9CuimgC5qJJV2j3eHz53ZBGdLOuT
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smc_rx_update_consumer() orders the consumer cursor against urg_curs
with smc_curs_comp(), which misorders them across the 65535 -> 0
rollover of the RMB wrap. Without SO_OOBINLINE, with the reader on wrap
65535 and the urgent byte on wrap 0, the mark reads as already passed:
urg_state becomes SMC_URG_READ before the byte is reached and
recv(MSG_OOB) fails with -EINVAL. The urgent byte, which bytes_to_rcv
leaves out, is then never skipped. The sender waits for its urgent data
to be consumed before it sends more, so the connection stalls.
smc_rx_recv_urg() compares the same two cursors with smc_curs_diff(). A
consumer cursor that is past the mark on the RMB's next wrap reads as
far behind it, and urg_rx_skip_pend is set with nothing left to skip.
SIOCATMARK uses smc_curs_diff() as well and does not test urg_state:
with urg_curs at the start of the RMB, a reader one byte short of the
RMB's end is at the mark only on the wrap before the mark's, but is
told it is at the mark on every wrap except the mark's own. That
includes a connection that never received urgent data, where urg_curs
is zero.

In all three places, use smc_curs_sdiff(), which orders the two
cursors across the wrap rollover. Let SIOCATMARK report the mark only
while it is valid or a skip of its byte is pending. smc_curs_comp() has
no other user; remove it.

Fixes: de8474eb9d50 ("net/smc: urgent data support")
Cc: stable@vger.kernel.org # depends on "net/smc: do not credit stale CDC completions after a link switch" and "net/smc: fix the failover catch-up across the cursor wrap rollover"
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/af_smc.c  |  6 ++++--
 net/smc/smc_cdc.h | 13 -------------
 net/smc/smc_rx.c  | 11 ++++++-----
 3 files changed, 10 insertions(+), 20 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a12..3877a3a4cbae 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -3277,8 +3277,10 @@ int smc_ioctl(struct socket *sock, unsigned int cmd,
 		} else {
 			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
 			smc_curs_copy(&urg, &conn->urg_curs, conn);
-			answ = smc_curs_diff(conn->rmb_desc->len,
-					     &cons, &urg) == 1;
+			answ = (conn->urg_state == SMC_URG_VALID ||
+				conn->urg_rx_skip_pend) &&
+			       smc_curs_sdiff(conn->rmb_desc->len,
+					      &cons, &urg) == 1;
 		}
 		break;
 	default:
diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
index 27d24a893e87..ae2cf74a0547 100644
--- a/net/smc/smc_cdc.h
+++ b/net/smc/smc_cdc.h
@@ -169,19 +169,6 @@ static inline int smc_curs_diff(unsigned int size,
 	return max_t(int, 0, (new->count - old->count));
 }
 
-/* calculate cursor difference between old and new - returns negative
- * value in case old > new
- */
-static inline int smc_curs_comp(unsigned int size,
-				union smc_host_cursor *old,
-				union smc_host_cursor *new)
-{
-	if (old->wrap > new->wrap ||
-	    (old->wrap == new->wrap && old->count > new->count))
-		return -smc_curs_diff(size, new, old);
-	return smc_curs_diff(size, old, new);
-}
-
 /* signed distance from old to new; the wrap difference is taken as s16,
  * so the result is correct across the u16 wrap rollover as long as the
  * wraps of the two cursors are less than 32768 apart
diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 63c178c10bf1..564b976426ca 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -62,14 +62,15 @@ static int smc_rx_update_consumer(struct smc_sock *smc,
 	struct smc_connection *conn = &smc->conn;
 	struct sock *sk = &smc->sk;
 	bool force = false;
-	int diff, rc = 0;
+	int rc = 0;
+	s64 diff;
 
 	smc_curs_add(conn->rmb_desc->len, &cons, len);
 
 	/* did we process urgent data? */
 	if (conn->urg_state == SMC_URG_VALID || conn->urg_rx_skip_pend) {
-		diff = smc_curs_comp(conn->rmb_desc->len, &cons,
-				     &conn->urg_curs);
+		diff = smc_curs_sdiff(conn->rmb_desc->len, &cons,
+				      &conn->urg_curs);
 		if (sock_flag(sk, SOCK_URGINLINE)) {
 			if (diff == 0) {
 				force = true;
@@ -330,8 +331,8 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
 				rc = memcpy_to_msg(msg, &conn->urg_rx_byte, 1);
 			len = 1;
 			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
-			if (smc_curs_diff(conn->rmb_desc->len, &cons,
-					  &conn->urg_curs) > 1)
+			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
+					   &conn->urg_curs) > 1)
 				conn->urg_rx_skip_pend = true;
 			/* Urgent Byte was already accounted for, but trigger
 			 * skipping the urgent byte in non-inline case

-- 
2.56.1


