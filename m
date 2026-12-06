Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541704;
	b=kXTVH5jo27i9fuXxUWyCkqHfRN1AflktlSAvnL7+7Ar4xT6oK6wFnNOxBn/b+G0oEiGg
	 Oad36EiO/k9hl7wmkVxXWEZrYoZfCFfK+qCGo6W1AGPyqxR2hraQKuEw8Tb1oYa1uXqJZ
	 inDdrVJeQravMFboj+khM/J6IWS0MOhFUXtsjAk8vSNZlr4dxFj4LY1nLtO74thMcix35
	 XouSWAwFS3oC+MxjvLs+GXa59FXSCBsHTO4SdpDYWItge9vWnxiLwhnlVtdTx1ZtIFBVm
	 1englftmYzCenO5y0dhz7bKt4FqLealFeyFQ3w5+EPtyP1QoZEJq/4C0TJHVKkEv+1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541704;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CMxpn1E0NKEq+2+GZ7U6XR5IcYV6kSaYgrmALHv7c14=;
	b=tv4efRPVYlJhvqwDv/rukSkXO3+0GbpY+SFBi7Tf/jYy6Rc/Nm7yfNCgxP8Hef/q1Bur
	 T9Vc6vPaW+eLvUKnswbt8jcyfXXhdBaoAHYfuu9yfCp//MRn2kt9FvWmQNYhlw7zqaLsD
	 n7f+jl/INF08d7k+sArpvPLwTBlbhfz0LE5ZcpX9BZZbGzCYVXXUetufc0sz/7cKAH8Q3
	 pvx2Opmote9ZmxMuS5iX9PeNL0EgteS574/vbG97lMr2uDY0rR3vmtAHy9jrEoSvJKBt6
	 bPiVWSCkDNEnC+mTzYhVaEFbxnxwwwuwR04P1amChbIfTBJ0iLeM6xwx87tB2pOYXiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx6w8ZDR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11F2606A6B0;
	Sun,  6 Dec 2026 07:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx6w8ZDR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541703;
	b=fjy6jik1J0vpdVXtCjqZo0EBklC5Nsj6r5htf0DH7AUIHRfIxvCqXVJF5ZhRo/cgV5Vo
	 QvTBrksccYhBeNkeu6mxZXEnRHdLODA8UOxLFarjJJxjIW6p6WSPpDoiZLsXc7lGxrFfT
	 +HLCJqrz6h0URLTdFYEFRfEKbzm5siYQC19lMEC342r3mGeB3Zdq/lin8jvvJr/lVzza/
	 IIsBKSLykLs2jpW4/7ibOz9rBMLPpPyisU9eb25e2SNpgt9B6Jx+Hx2SI9SLDYrM+AU3p
	 W+LZ7+3pP7AucdzlXDg6Udm1JWu5vAGAjXo6AAZTcPzvDAedUIB2oIfQY/oPJ5zUm4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CMxpn1E0NKEq+2+GZ7U6XR5IcYV6kSaYgrmALHv7c14=;
	b=QqJ/x57Y4682gR6LbPr74wKOxdMJO39UHzuee8ny1TmXdF6vLcYZ/INc/mg6uh7IH3IG
	 I9voGRvAEQk4cFPl/BLEfpBOIos03w1Fw03Hh4ipz8zYxC58L/rUHSzW0AMWux3YTWPey
	 xBroyegBmkkmROUW6ptha/K/bSB9+5/DMP6ingscTh9fLk2PB96nuFh4DXwA45083jyaK
	 6P0XWUvS08h9Txv/d8TGztnMfEZrv57O9Wenx2ya7+XDlikwSFt9xd8h1VX6xuD8oxY1I
	 7i6tkn6eqF1XqEn/0SyKmqmCQwUgqH+nNcimOVmZU1sGVEHjhKHEkgaHvrW2WWLURgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9F6F1F00A17;
	Sun,  6 Dec 2026 07:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541703;
	bh=CMxpn1E0NKEq+2+GZ7U6XR5IcYV6kSaYgrmALHv7c14=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hx6w8ZDR9stgwPQkKsHk308g7oeavSgF4trwbVTf8ugpRCYwtkqPay9G20gIwiKF8
	 RYHdWTcTjsRp1oe4Gk69sKuc6k9VUGE2k8ckxH3KmxLs4mkjxbtBoejg3Cu7+XYI8u
	 N5sIDrkWmmnAdbIt+Gpca3AAcV26HJh/XYwOif2rgPj4C23U/ZRwA8kyH3jU5OCmCM
	 T6PSsnfcI+g4qrFUa7s99fPWPb7vrZk1+WDnXLummRFHX+BaIEKmvxrrTrWr3iPqOs
	 1jrUpkWq8xoltHN3b5JNHTaw27A5HfARtIgUhEMG3kKz+ejtU3qJ80N2laLY3BFOPR
	 GcaBKETC+jUrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47A27506A6;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 02:21:45 -0500
Subject: [PATCH net v4 7/8] net/smc: skip the urgent byte when it is the
 next unread byte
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
Message-Id: <20261206-b4-disp-7aa83bc6-v4-7-90de285008a0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541699; l=2690;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=Goyd3Hg07345Un8EdHJNFvuhbYQZNh1N6oNHPiTfKIY=;
 b=tvLvtQhXDYt2DtN+AcLxZAIs8PlAdL9lqi2RviqFD9lrtqt7alY8CygAX6ytO5ralJdkGkUAR
 lRcYkWFuc/dA9hMksvKi4SKXQoMw96zxH9O7ZrSmoNux2Jrbk3sEhYT
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

recv(MSG_OOB) returns the urgent byte and relies on
smc_rx_update_consumer() to skip the byte's place in the RMB.
recv(MSG_OOB) asks for that skip by setting urg_rx_skip_pend, but only
when there is unread data in front of the byte. When the urgent byte is
the next unread byte, e.g. after a one-byte send(MSG_OOB) to a reader
that has read everything else, no skip is pending and urg_state is
SMC_URG_READ: the byte is never skipped, and the sender, which waits
for its urgent data to be consumed, stalls on its next send(). A
zero-length recv(MSG_OOB) consumes the byte as well, but neither sets
urg_rx_skip_pend nor calls smc_rx_update_consumer().

Set urg_rx_skip_pend whenever the reader has not passed the urgent
byte, and call smc_rx_update_consumer() for any length.

Fixes: de8474eb9d50 ("net/smc: urgent data support")
Suggested-by: Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/smc_rx.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index fd58d4cb6594..0b68f1031ac2 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -345,12 +345,14 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
 	valid = conn->urg_state == SMC_URG_VALID;
 	if (valid) {
 		byte = conn->urg_rx_byte;
-		if (len > 0) {
-			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
-			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
-					   &conn->urg_curs) > 1)
-				conn->urg_rx_skip_pend = true;
-		}
+		/* The reader has not passed the urgent byte: have
+		 * smc_rx_update_consumer() skip it once it is the next
+		 * unread byte.
+		 */
+		smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
+		if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
+				   &conn->urg_curs) > 0)
+			conn->urg_rx_skip_pend = true;
 		if (!(flags & MSG_PEEK))
 			WRITE_ONCE(conn->urg_state, SMC_URG_READ);
 	}
@@ -365,14 +367,14 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
 		if (!(flags & MSG_TRUNC))
 			rc = memcpy_to_msg(msg, &byte, 1);
 		len = 1;
-		/* Urgent Byte was already accounted for, but trigger
-		 * skipping the urgent byte in non-inline case
-		 */
-		if (!(flags & MSG_PEEK))
-			smc_rx_update_consumer(smc, cons, 0);
 	} else {
 		msg->msg_flags |= MSG_TRUNC;
 	}
+	/* Urgent Byte was already accounted for, but trigger
+	 * skipping the urgent byte in non-inline case
+	 */
+	if (!(flags & MSG_PEEK))
+		smc_rx_update_consumer(smc, cons, 0);
 
 	return rc ? -EFAULT : len;
 }

-- 
2.56.1


