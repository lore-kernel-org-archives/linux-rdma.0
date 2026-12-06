Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541703;
	b=Z61ccb2NGWhXegKV1uPtSdKQN0BEjJQtSbqWb638NFyIrTig/Bnn6HW+X8IcTjs6/IkH
	 bAKmF1mFkelQhqrtCvIbZuar/O+j+ewMpk8RW6rDcr4hmX0uvGg5h+kBAGiBGp7xq03Bo
	 dNRsYqpXcx7Oq98F+x0se1c3GGT0Z6e110T5EQ6+6CxwJ5+Wdf7ySseYDh1/yavOqqNTM
	 /fbkBMGkXcgpgr+x+ysxp1RfV8laEy+u7ZZY8SknYl2MXwIqg5OwbY2hIODPOPTnkiQel
	 Tbroq6P2KXT5MCPHQkjPKieRNIA7svXD5vqtGpvL9BLoOugECkNeWeGdkJ/MJKQ1NiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KOvIBHGgW0Wgy+xxthnFSpEjz42tCd703/egXWyFMEw=;
	b=5Y5ylUlPV8Fcn2Lp2Daw5/AjAJVoVJPW1+BretsqCCyxYtCdPp4eUnCEKhXarunH4FSK
	 yh+EoAcAwM8TLyACsDM6pvJgcyv49nafXKSGh0Q3ZOzD5uPTl47HgnKO0eS3fgDQ/uIgs
	 fC5X6BY8g99iakPreOKBn3wLtthKAEetheeuNZxwUEngGgvwC4AZMPsE/jk5m3cu1dQOu
	 I0bH+ZmOveCpWKTaBs9ewVxalUH3N+gcsLVW5pHTtCDCDuLjhUYMzFF72vtLlYsyfubFZ
	 Ek5wLuFOVU/UgJ6493MUetL+n+++mgbbMOdjbnoZwwpueIYJiWXtJy9yfy1lIJmoYLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcEfWCM0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1182B606A32F;
	Sun,  6 Dec 2026 07:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcEfWCM0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541702;
	b=Dc0djrjQXmG1/SB60Fz+euiFG10iVju5Q3RWRbP38Slk/u2K1czmxo1wMBIRp41gSTbn
	 CQvb2jlKhyGZ+hwwWYt0jSTLp+COkF4O65HcOPsSS6EdnW6pKCmk49qc3CI55Kr6Cymf4
	 KANjfNhVMs499HBeEZf0Irim0f/3nCwSQFxmIEdWkjA561ZY4i0muqfadG33bN1ta9bII
	 k0UY0dQA4yUZO8JYROZARCQkz+32FqQwma82hDOdikLkXtkBbnnZQyGzErh7R4JAM9Kyh
	 3q+za5BzuX7NlcEHWN31TVL1afRQuPiyL6pOgMXPDiJPtzgcfM/6DXWkkGUR8ybqCNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541702;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KOvIBHGgW0Wgy+xxthnFSpEjz42tCd703/egXWyFMEw=;
	b=VxfFjyXwCoYcms30ZddFjrpPifNaifw665KxOaN2DSN+p1Uf8oFueRACx5AaqKqXyhcl
	 Prf6O1kb3dep+it2dpgQMJ5+B7RdKJWBNwpOfgLXFvgdoX0nDifxOCQGVrHKdjOd5se3o
	 ZAYCHMagksSQThnFBJ7e7+8uRzLQ6U+g0qvy5VferXaY8QZdHIUh68hPNe7M7Smee8ndf
	 YcnrSuvbCdpwBaaftW++bcN4pIv6A24/FtQ+OiAxods8+E2rCXvhMMiP22U9KyB1gZ+/F
	 xJBZvroTDmlLQgu2IegU3CKJpn8mQpAC+l8aO8qR7qgsQYwSQT3r6MDfijho/5VFMaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F0621F00A11;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541702;
	bh=KOvIBHGgW0Wgy+xxthnFSpEjz42tCd703/egXWyFMEw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JcEfWCM0GptS+09sp5OQGJs69bMkZaUCtEgG+ZIFI24pcy8cy9loAvJ6F3hHYMmcW
	 mdCAUmqOud7oReJvNcx6yYtQP/m+O0E6RtvBpzy+/RGmXF/a3WHuM+G7owOKFOS3W5
	 6y8LDfMwcQkVd8h7V5Qp34kkPf+KMakOsArhhpuc/tuJkZRvRzhkfHftbCmR/ZnxrP
	 33RP5T24/9R53/iXyvS0Y/KMitlnDtRMQFRKCtddxX5M0L3/B+2hg4F858kcDrlct0
	 OiUSYKGbJPUpnWcMI5qNW7GG0JywCyGBbOvI207X0vJs1E3BSi9FSqzsCmqaJckwOx
	 2lqHyY7666Btg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBBFC5069A;
	Sun,  6 Dec 2026 07:21:40 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 02:21:42 -0500
Subject: [PATCH net v4 4/8] net/smc: fix the failover catch-up across the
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
Message-Id: <20261206-b4-disp-7aa83bc6-v4-4-90de285008a0@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541699; l=4132;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=q1Qhx2hTkrLgDubhkYU16cHh+jffEfHWFZNu5W/XvU4=;
 b=LnjXMRTtzYTzXvuFcrFGhjPZPltyUzacOzDo+OGX5V++/qjVSiMDl7A/DNkWR2p/SRXTVuRjP
 9iNv3m4lmqjBSvKlP33B8hmZmOKN4BZD9E/f6FP49DubCoktwuAHb1E
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smc_switch_cursor() orders the peer's consumer cursor against
local_tx_ctrl_fin with smc_curs_comp(), which misorders them across the
65535 -> 0 rollover of the u16 wrap. A consumer cursor that is behind
reads as ahead: the catch-up can credit sndbuf_space for bytes never
sent and tell the peer they are in its RMB, so the next send() can copy
past the end of the send buffer. One that is ahead reads as behind and
the catch-up is skipped. With a send buffer larger than the peer's RMB,
the catch-up can also be short once the peer is more than one RMB past
local_tx_ctrl_fin, and the connection then stalls.

Use the signed cursor distance, advance the RMB cursors across any
number of wraps, and bound the catch-up by tx_curs_prep: a conforming
peer has read no further, and, unlike tx_curs_sent, no failover
rewinds it. A forged consumer cursor is taken off the wire with no
check against what was sent; the bound also caps what it can add to
sndbuf_space.

Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261029-b4-disp-33001ace-v8-0-f9bb96e17827%40proton.me?part=4
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/smc_cdc.h  | 12 ++++++++++++
 net/smc/smc_core.c | 16 +++++++++++-----
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
index 74e675407410..27d24a893e87 100644
--- a/net/smc/smc_cdc.h
+++ b/net/smc/smc_cdc.h
@@ -13,6 +13,7 @@
 #define SMC_CDC_H
 
 #include <linux/kernel.h> /* max_t */
+#include <linux/math64.h>
 #include <linux/atomic.h>
 #include <linux/in.h>
 #include <linux/compiler.h>
@@ -97,6 +98,17 @@ static inline void smc_curs_add(int size, union smc_host_cursor *curs,
 	}
 }
 
+/* smc_curs_add() for a value that may exceed size */
+static inline void smc_curs_advance(unsigned int size,
+				    union smc_host_cursor *curs, u32 value)
+{
+	u64 count = (u64)curs->count + value;
+	u32 rem;
+
+	curs->wrap += div_u64_rem(count, size, &rem);
+	curs->count = rem;
+}
+
 /* Copy cursor src into tgt */
 static inline void smc_curs_copy(union smc_host_cursor *tgt,
 				 union smc_host_cursor *src,
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index 303c31db3529..a32f676b19f8 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1054,9 +1054,9 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
 			     struct smc_wr_buf *wr_buf)
 {
 	struct smc_connection *conn = &smc->conn;
-	union smc_host_cursor cons, prod, sent;
+	union smc_host_cursor cons, prep, prod, sent;
 	int rc = 0;
-	int diff = 0;
+	s64 diff;
 
 	conn->tx_switch_gen++;	/* completions of earlier sends: no credit */
 	/* The cursors of the connection have readers outside send_lock and
@@ -1065,14 +1065,20 @@ static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
 	smc_curs_copy(&sent, &conn->tx_curs_fin, conn);
 	smc_curs_copy(&prod, &conn->local_tx_ctrl_fin, conn);
 	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
+	smc_curs_copy(&prep, &conn->tx_curs_prep, conn);
 
-	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &prod) < 0) {
+	/* cons comes off the wire: go no further than tx_curs_prep, which
+	 * a conforming peer has not read past and no failover rewinds. That
+	 * also keeps diff within one send buffer for smc_curs_add().
+	 */
+	diff = min(smc_curs_sdiff(conn->peer_rmbe_size, &prod, &cons),
+		   smc_curs_sdiff(conn->sndbuf_desc->len, &sent, &prep));
+	if (diff > 0) {
 		/* cons cursor advanced more than fin: the peer has read
 		 * that far, so resend from there and count it as confirmed.
 		 */
-		diff = smc_curs_diff(conn->peer_rmbe_size, &prod, &cons);
 		smc_curs_add(conn->sndbuf_desc->len, &sent, diff);
-		smc_curs_add(conn->peer_rmbe_size, &prod, diff);
+		smc_curs_advance(conn->peer_rmbe_size, &prod, diff);
 		smc_curs_copy(&conn->tx_curs_fin, &sent, conn);
 		smc_curs_copy(&conn->local_tx_ctrl_fin, &prod, conn);
 	}

-- 
2.56.1


