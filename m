Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796289306;
	b=cLDzS07dqNYrMzdcPBw/YIw+IYg4KsWB/SX5Wi7I6vTBtx5Dp0cJNAkICCM9MD0Vy0dX
	 4SmGx3b0WN4y3t94vhzOOYn4tVWJUG79Nk6Y+tS0OunnvVNbFFDDF3QQKQoz+Jh5aVIIH
	 9+pEM4y8ANNlsoMl9lHZ2Ue2sFXrJSdTWmzkc/j145vVJ2Qmm4jifE0FDJ/3XoS+bNkKF
	 2qiwnste0nE5PbYPgTPNQLJUblOqkOg2mICxce0m+HeYTy0v063YmDh2Lx6Ra5N1a8xVc
	 ZuKq/7HKS2lkNPlaf5myWNhJPJIQJRBcA/buA83HSD7kcdkExR+ky3+8EyJuCEVeoBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289306;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qByUafIOgSdBAiit45uOKICijzwkgBEm95DFlzoW9Cs=;
	b=SnV/HJH8kNjJXfRoxzQ7UzE64P3x97A7qBciyTHzWBmjKAEP+ag+AFyS+jTZHe9TbOxO
	 NVWT0guurcgC2GEyMBaqWsB/IGQmhb+nNzp9P/VuwE15rR7J7HNAtX/cyKy8g1kQII0v1
	 mC6RUPboqas1KnzAUi1Dcm7qnJhPSqd0S70N8beGf9ovyOwChGrP8v7+JJO3yuVhl+Dsg
	 D+MyXmo/OhFPsNC3dn6sbdHU8CM/tLNpNowYVJdN1NYnDDBm+U6/eNBGKBtJ24bkYMwbY
	 SRuRPTHEJMgnopQls11Nrs6PPhMTSTETfeo+VuZQuBJihEKdpnx0OzWDs6D0+VoSNAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OIQ/3Uhu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9D860A2613;
	Thu,  3 Dec 2026 09:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIQ/3Uhu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796289306;
	b=NrZE9qg5MlfGagvTo1K2xl/q4VdvBJ05xaeUE+G73ALwexPsvys6a/s97JlbrVD20muy
	 PwaqXAKVMx6QH/MqeXi9tWBVrhuTbeh4YZdWrpT05+NP3jM4k20mA7aYZampDhNyWFJ6T
	 qywyYM7fhxkA1dGe+bBX6TalvE/Nfd0SPAU3UoUIQMLlap8MduEJCDExKitNef0Y1hval
	 YJ85F00YBftmbVjJAYZEWXpiuD21Z4wxEMRS8osmK8yYepDBSh3tQM5WUakMo5lKf+nFz
	 h6MQpvSvnHq6Gd85Dv4WCWbrcuJMzLJlmzZGCHr8YV6zyld9OU9twvYtwYkL241qO+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796289306;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qByUafIOgSdBAiit45uOKICijzwkgBEm95DFlzoW9Cs=;
	b=WBEl6AnjQhPzpNwIophfAWcgn+7Su7nxkMjPP9TRKuz2GBbIVWANxMwKXQJVeN3nu603
	 X87qJ/yK945lCA0OKR+DkjiFmjpix64DeN8ydwu89FOCtXje4ONoaXrbGp61fqz4NcAZL
	 zLxEb76HJ8cXwOI/seeTlwbvnzSWIhyol42CelndOBX5mwe6NfYXr2WQTEamqpTWpnuZ6
	 HsU1C4HPhl8IJNlXgoAqYa/UqY20EDSHpcLDpNWkdq34oTSBqjLeJoSW/O5a2Dt43r5IN
	 9e0WhtuU254vrVnWvFRvbTp55CS1GgZmGufcgwBsCj59vHEPC/5Rk3CbIlBBHilrY5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34BC51F00924;
	Thu,  3 Dec 2026 09:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796289306;
	bh=qByUafIOgSdBAiit45uOKICijzwkgBEm95DFlzoW9Cs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OIQ/3UhujuS87SZgIbirhN916b7xFwUiHYIbK2s12lmaqIYeHQPdAtAm2OKsNhBS4
	 pwjwPNkieBC6KunL+D86a5Ewcza7kJxJT5N5jFXUuU5pYiHwLuHYSNxf3av7tbVTzY
	 vP+YtIyhYpeCANc6h6KF9fB8BuXNj1w3/6Dddis9VDkwXJEB4r9rCg6k6ocEao+3hj
	 FAtWKKZQh/yqX3KwrUeHNxwCtJMqXvVeyVkXbJ4pckcFJuQPYexjn8rWL5NIR9mdZl
	 hkCD/ahhPxF/8971QJTDJTKoWrh6flNPHP0T8G3oNz2xSvvs9/9B4UjhfikSrERjaJ
	 xWuxRez/6+d2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B50D84F8AF;
	Thu,  3 Dec 2026 09:15:03 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 03 Dec 2026 04:15:04 -0500
Subject: [PATCH net v3 2/7] net/smc: do not credit stale CDC completions
 after a link switch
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
Message-Id: <20261203-b4-disp-ba1ad55e-v3-2-6834ff90c5d0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796289302; l=4521;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=zzOvqduRiIo0CNAjRfKew9eNo+7gHqCtG9mU3EVCFjI=;
 b=K4OyKfIZcFoJenDrsu6qllOdK76XhLyK4kNJwJYMcVwrq7TJ4TJJoWro48gRaorElrrsmosU3
 fBs87LRNO1CAUxDud0pfoSaQOgG8tHohHfAGeobM07eqODZMwr+6ci2
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

A successful completion on the old link handled after
smc_switch_cursor() credits bytes that were rewound for resend, so the
application can overwrite send buffer data before it is resent. A
connection in a closing state is moved to the new link without a rewind;
when completions on the two links are then handled out of order, one
whose cursor is behind tx_curs_fin moves tx_curs_fin back and the same
bytes are credited again, which can take sndbuf_space past the send
buffer size.

Tag each CDC pend with a switch generation that smc_switch_cursor()
bumps, and credit a completion only if it is of the current generation
and its cursor is not behind tx_curs_fin.

Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/smc.h      |  3 +++
 net/smc/smc_cdc.c  | 11 ++++++++++-
 net/smc/smc_cdc.h  | 13 +++++++++++++
 net/smc/smc_core.c |  1 +
 4 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc.h b/net/smc/smc.h
index 36b243b34a9a..96f017938b9c 100644
--- a/net/smc/smc.h
+++ b/net/smc/smc.h
@@ -233,6 +233,9 @@ struct smc_connection {
 	atomic_t		sndbuf_space;	/* remaining space in sndbuf */
 	u16			tx_cdc_seq;	/* sequence # for CDC send */
 	u16			tx_cdc_seq_fin;	/* sequence # - tx completed */
+	u16			tx_switch_gen;	/* bumped when a link switch
+						 * rewinds the tx cursors
+						 */
 	spinlock_t		send_lock;	/* protect wr_sends */
 	atomic_t		cdc_pend_tx_wr; /* number of pending tx CDC wqe
 						 * - inc when post wqe,
diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..d1f346376c08 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -36,7 +36,15 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_priv *pnd_snd,
 	sndbuf_desc = conn->sndbuf_desc;
 	smc = container_of(conn, struct smc_sock, conn);
 	bh_lock_sock(&smc->sk);
-	if (!wc_status && sndbuf_desc) {
+	/* A CDC posted before a link switch rewound the cursors: its bytes
+	 * are resent on the new link or credited by the switch's catch-up.
+	 * A cursor behind tx_curs_fin (completions on two links in any
+	 * order) was credited already.
+	 */
+	if (!wc_status && sndbuf_desc &&
+	    cdcpend->switch_gen == conn->tx_switch_gen &&
+	    smc_curs_sdiff(sndbuf_desc->len, &conn->tx_curs_fin,
+			   &cdcpend->cursor) >= 0) {
 		diff = smc_curs_diff(sndbuf_desc->len,
 				     &cdcpend->conn->tx_curs_fin,
 				     &cdcpend->cursor);
@@ -107,6 +115,7 @@ static inline void smc_cdc_add_pending_send(struct smc_connection *conn,
 	pend->cursor = conn->tx_curs_sent;
 	pend->p_cursor = conn->local_tx_ctrl.prod;
 	pend->ctrl_seq = conn->tx_cdc_seq;
+	pend->switch_gen = conn->tx_switch_gen;
 }
 
 int smc_cdc_msg_send(struct smc_connection *conn,
diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
index 696cc11f2303..597acb2e123f 100644
--- a/net/smc/smc_cdc.h
+++ b/net/smc/smc_cdc.h
@@ -170,6 +170,18 @@ static inline int smc_curs_comp(unsigned int size,
 	return smc_curs_diff(size, old, new);
 }
 
+/* signed distance from old to new; the wrap difference is taken as s16,
+ * so it holds across the u16 wrap rollover, for cursors less than 32768
+ * rings apart
+ */
+static inline s64 smc_curs_sdiff(unsigned int size,
+				 union smc_host_cursor *old,
+				 union smc_host_cursor *new)
+{
+	return (s64)(s16)(new->wrap - old->wrap) * size +
+	       (s64)new->count - old->count;
+}
+
 /* calculate cursor difference between old and new, where old <= new and
  * difference may exceed size
  */
@@ -284,6 +296,7 @@ struct smc_cdc_tx_pend {
 	union smc_host_cursor	cursor;		/* tx sndbuf cursor sent */
 	union smc_host_cursor	p_cursor;	/* rx RMBE cursor produced */
 	u16			ctrl_seq;	/* conn. tx sequence # */
+	u16			switch_gen;	/* tx_switch_gen at send */
 };
 
 int smc_cdc_get_free_slot(struct smc_connection *conn,
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index 73e86100e6db..fb9f6a4eb683 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1058,6 +1058,7 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
 	int rc = 0;
 	int diff;
 
+	conn->tx_switch_gen++;	/* completions of earlier sends: no credit */
 	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);
 	smc_curs_copy(&fin, &conn->local_tx_ctrl_fin, conn);
 	/* set prod cursor to old state, enforce tx_rdma_writes() */

-- 
2.56.1


