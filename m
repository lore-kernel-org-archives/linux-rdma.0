Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541701;
	b=pF68uU9s/0vQjPGeb3ObCVf+r3DdhgCVX7W+KUBveeQFR5bsAOJ+NF8MG+ANIdHToUDj
	 Lc9A6m0LypooI9jy/nMA8u2bvuyMNKELasx+/r3dpePypwVM7j27YeJ/BSfHwsp4yxHYV
	 hr5+YzfP1Wo+tVaV4+M4kwlfOyvoBNjnEjhPfE3uZ9pbYqtkqshQtd8+xqAOQrYrZXMpH
	 ajBqpYJhzxPdaoBrytY4MeCVIDip3Mi1y+5QweT8ETr5hZB07qBJQ3b27ImRXZgh3rpnh
	 b8QSq0RpWiC8V24ktTiYjSv/T97CeRbILhOkMeQY2rLNkupktBnt9VNBQXo3cvmXNsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GUnxNJrZRxIqDu5+C6Edc02iTBGvYxWsV2+YnnI/NJU=;
	b=ouz8uQsUeKkVm7DvwvYoGtIg5iZ1laSH5uGvxkKPyY9xreF0LaailCDlIrYTQVc1/MHe
	 jU0IAkfpK0kqtzdnmxxnkIIixtLoerMimaA8t4YXT0Euy7nTA2vjgxLugmBl5GqvwQIp/
	 m+gDgKUnsRE6pG9aD3ujXupj7H25mYFbrUkX/mVJaBE8e6I4V/rlJmqM40Y90qveqxVI6
	 YHjFuEyUk5vkniTzlAsXq3do2B7S2D9jZQpznilUsXMGPLOq6cJJmulzzM+MOuwiyygkd
	 uOkJ0/cn//9X0DnGk2AUCmxaDYfG3UC+alBTF/bWTPP/ldETtdYYuQJSUKLPJMcOjuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlBX2dGt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E12606A31F;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlBX2dGt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541701;
	b=Hjl12KT93R+VrgqtKtVuKb834OCHyypHRvkiTHyqDo3SWj3l7jDrB9/EJKP+hEfeeb4U
	 q8HTkWgp242fkngoNMgKeWLPN5RvTMQeqgFsFsrU2dhCFWSGDD1IGNYrPzjG23T0hfbjv
	 CjFkEwkEvHAUX1/qEI5JNpZGSx5/8s8bjG9mqCzNyRSUf6wq6LQ9WxgEfJBvfNM/wGjP+
	 Eor0fLBMTIQeVZ2sDUjdzyw2Xyx+5OeT7w4DU+72hbEq9/Q0eGEzkg5eFA6kGD7MGRa5z
	 VjqnBaRxGwaqxSib9GLAo/FQNrxx9PEf8taufJhWtk1QIuzjSYMx3oKmQ90CgZwglzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541701;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GUnxNJrZRxIqDu5+C6Edc02iTBGvYxWsV2+YnnI/NJU=;
	b=W4hM/Zh4SQEyOJp7m0SIZmG7BcdKrRiEoEm/Qj2z8ILiC2R89AF9WeUkhHqpB+yXGQ/U
	 xpa0QJ1qd9J7dDVCOj4A8lCJNS4pjiTA4CK/S92lcfIxXzHjDcg3uw6WTfBqcjoLDfZZ+
	 gzm460liiGp/GQ4ru3OVf0jFQb5cV6Jhnn639Y1EQEy3Qey4utj73Z3O4l9Ryoydbr4Vv
	 GaHyqPFtmB3f8JSdDZZrxZzBsUnyb4q62kNmWcbwqwKOsFArdTlC0le6UncOf4wUIHR7Y
	 17Qsg3gHkAok3T2GDoNrFg+2iQLfQEi/eQ5YFi18HD9AKWvCDsEIhqONebW4J/wDXrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B25461F0093B;
	Sun,  6 Dec 2026 07:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541701;
	bh=GUnxNJrZRxIqDu5+C6Edc02iTBGvYxWsV2+YnnI/NJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PlBX2dGtsZmKhJy4R9xxfX+ZvtsWtF1Og4XbwbctnbUGRbc/BHEbCDH+0FxjHy7nw
	 F1qOS1h6wq7TuW7c9U4gPcOHMt5In8qxKOIUz06uqU8YyLzt+HUswieDgvDTvusrDM
	 HCUwLO/H/4PeS5OPRSrV/YdD5O9A4No3lDTamc2gdWfxvx9yKcyeJ5oePck+dxIzNP
	 gx8l7ZZTPULE8spIz1KVL+GxrFG7Rkojm3+FFZpByDHlYQzkcQWf198S1F9ERQRlsb
	 u6U3sJoNLrhcNC8LHSpIjVFv+SJjjnStPDmy6NZl9Nt+detdTgUdiSTHZqBQWYjZZX
	 mcPjgD9Seg/YA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B3E75068D;
	Sun,  6 Dec 2026 07:21:40 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 02:21:39 -0500
Subject: [PATCH net v4 1/8] net/smc: take the socket spinlock across the
 failover cursor switch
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
Message-Id: <20261206-b4-disp-7aa83bc6-v4-1-90de285008a0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541699; l=2193;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=2GsQlubpUH2z2k9Hnfm/p8rLO7kale53QtmeGCx3tfA=;
 b=9cEC6a/Aox0WyVUjT7cbKEvIMYRhIf/V524wd6KJgK7+L0NeOduGYRjH5qTlTIRLbEGvPKKKa
 uhrqUCJrQQ8AUgJ7LZumKPBBKcgA86rIFecykKMuC/M700O4dDCqHnO
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smc_switch_cursor() rewrites the send cursors, sndbuf_space and
peer_rmbe_space under send_lock only. smc_cdc_tx_handler() updates
tx_curs_fin, local_tx_ctrl_fin and sndbuf_space, and
smc_cdc_msg_recv_action() updates the peer's consumer cursor and
peer_rmbe_space, under bh_lock_sock(). A CDC completion handled during a
link switch can credit its bytes twice and leave tx_curs_fin ahead of
tx_curs_sent, or leave tx_curs_sent and the producer cursor out of step,
so the resend writes at the wrong RMB offset. A CDC received at the same
time can be counted twice in peer_rmbe_space.

Take bh_lock_sock() around the link change and the cursor switch, in
the order the receive path already uses (the socket spinlock, then
send_lock).

Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261029-b4-disp-33001ace-v8-0-f9bb96e17827%40proton.me?part=4
Cc: stable@vger.kernel.org
Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/smc_core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..73e86100e6db 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1171,11 +1171,18 @@ struct smc_link *smc_switch_conns(struct smc_link_group *lgr,
 		/* pre-fetch buffer outside of send_lock, might sleep */
 		rc = smc_cdc_get_free_slot(conn, to_lnk, &wr_buf, NULL, &pend);
 		if (!rc) {
-			/* avoid race with smcr_tx_sndbuf_nonempty() */
-			spin_lock_bh(&conn->send_lock);
+			/* the CDC completion handler and the receive path
+			 * update the same cursors under the socket's spinlock,
+			 * smcr_tx_sndbuf_nonempty() under send_lock
+			 */
+			local_bh_disable();
+			bh_lock_sock(&smc->sk);
+			spin_lock(&conn->send_lock);
 			smc_switch_link_and_count(conn, to_lnk);
 			rc = smc_switch_cursor(smc, pend, wr_buf);
-			spin_unlock_bh(&conn->send_lock);
+			spin_unlock(&conn->send_lock);
+			bh_unlock_sock(&smc->sk);
+			local_bh_enable();
 		}
 		sock_put(&smc->sk);
 		if (rc)

-- 
2.56.1


