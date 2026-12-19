Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642426;
	b=0/t4h+uUfNJUeBO2plA7RylUR5E/Pknnp3Ig+4E7FvZRECj2BOLW/500Tgr1LfDF7WUB
	 Xp3tYQjJteiJZX+ErbShU+8CPMNY14+sMRHuPVKyUDExWvHoGCWZ7eAf3qUcFw5rBQHMc
	 GG6LJ7qRisZCXM532nbkeEDLjq8Ugro67pfLJgnYqJiEx6xlI2h6kBpOyOhYjTMSgYP3U
	 3R2rGJ2MUIhxombx0bF8IUN3CQzEWpwcK1orWmwGMrvimYvuj+5Nv0FB70It0Syx7HL3T
	 53Qq1OVzQNzXqAVSgtE/Fr6Wo0mvQQTXRWTDfvAeWadaJmdOef1Mgt5Vc+T/QgBxQkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642426;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vP482eMYalJR55b8s7/FJMjbf7jzgU/NTFV+q3EGIwc=;
	b=1Ogt+ni8SfoqBr5/qgF6FG6up2SgSRyvCBwFR2iwR0wuAs5I41/pv0CmtOPI73ZB+V3r
	 1pTLjQQft3/yx3LVPeBriSibDAZfzoCapm7V3VZa0fmNM3QTHU0kI9SkdOm7FwtBgLU44
	 sPGd64zoRuzAsDIkVahOulTSKCbZvM3Js805SVx4LneyxPN6aNWQq73Ra7h3olwjkK1JX
	 IuvR1hWUBGzInyTHtaxnBraZEDaLtIdzvxh6G1csHiIWFvqWN1sJBFDw5zt7Va1P2qmUn
	 P2jXfVQAGbjBg4cQQ+eB15zgFkHEOWhGBKP7w1kcdgqMseQt0b1uH9OC8HvT4dDd96g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqaTF0wT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B95606A32E;
	Sat, 19 Dec 2026 01:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqaTF0wT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797642426;
	b=hYH0OG/qo9V9nqOJnq/VIydDudjJhH2ivp5BZNu8S3g1F2jMWswzUNTI8w6vIAneKc8B
	 2jgGqKmvFGq08LBUwEhMhF8H53c/HcdTTr/u0VCetS4vYpdCyqrRdEWMyQ5eQ48K9+68Z
	 AWuLHVh7gxQvHJ8ORDwUiFHr2PgEJ1uxtOGZGpwnKAsagOcE+XbsB193J5BbtW63ofvPW
	 ZML61ohvvYUf+QfrZwNHnfg8vSpGzXzVTBDhp8jyz2ms9LpO2sNKdXDQnTA1+ea7hIe2o
	 FxHMcc8wu7faRN7nicvtRNbFTK+XqTT2t75svdCBNp2fK62lq/8vP+EMzssjuCo+xvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797642426;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vP482eMYalJR55b8s7/FJMjbf7jzgU/NTFV+q3EGIwc=;
	b=a4D5QkeEO5L1lpTJMRlpjCH++54OB7+KgFCf6sKIa3tlDFmi9FE2rnYwVkpPjeYbTlOY
	 jgBGNs9t7XkWSnpesOWTPVxUlBDOmRvlKUy6e57tYH5j6dKcmmSqVr7DDiiNbB49SuZSP
	 fNSEQFUHTlyvGT4OWUltCX3g1KHAPj0jpIB7ma51srI6+OOADe1uAFr1K5D+4kfvHOIVu
	 ++pLtgiLob9LmcPrYZQ507GfqJ4CBfIyMDYXV9DQwXp4Qe5OrGHKMXi1zE3WB0k5SP7bC
	 rQOgf4HS3732W768EP5eVwefx7i9o1lDL9XXaKqBlCsRViNQlk5PAptgbVzhNL98vww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E9311F000D9;
	Sat, 19 Dec 2026 01:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797642426;
	bh=vP482eMYalJR55b8s7/FJMjbf7jzgU/NTFV+q3EGIwc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BqaTF0wTiToFbNNNK/Ukqt7fPE4Ilm6ZlNqrASbXudNSFmP0R9EZfdviDHhiumO8o
	 +0h5JqgNBn+Vc0tQcRPk8w3PjPv39GZYzzNrxXVlwkobeEjV/ofXZ8cpxlL4zbLzvq
	 aeaVJRWYRFGvIUBKf5djY6f7ZntRCd+J3bV/NhRvlSM1+rWwCoxByQxN8G5ruESycD
	 r0nTThFiahfXy47Bz8VubJAFii0DqN3g/WUz0n5AKG5nbkZ0PP5E3NlxKO/TgyGKQG
	 TRtwghahQYcV/0N61v89xRHJOjsctHaYUSjA98PwxsKyRoUw+W7GCgYPRuhY8Dlrg+
	 Djsff6x94aelw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2DC142243;
	Sat, 19 Dec 2026 01:07:04 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 20:07:04 -0500
Subject: [PATCH net v2] net/smc: keep the read of the urgent byte inside
 the RMB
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
Message-Id: <20261218-b4-disp-04cf85a6-v2-1-95ccd669d291@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBAAv0L27CZlKRX9ivHQlgXWQyVdNCSEv
 1vhOJPMbKCchRXu1QaZv6LyTgXoUkGcfBoZpS8MZMjVVHcYLPaiMxobh671Dq83sq4NjXHsoWR
 z5kHWY/mAxAs8T6mf8OK4/Gew7z8APCrVeQAAAA==
X-Change-ID: 20261218-b4-disp-04cf85a6-792465b306ea
To: "David S. Miller" <davem@davemloft.net>, 
 Sidraya Jayagond <sidraya@linux.ibm.com>, 
 Mahanta Jambigi <mjambigi@linux.ibm.com>, 
 Willem de Bruijn <willemb@google.com>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>, 
 Dust Li <dust.li@linux.alibaba.com>, "D. Wythe" <alibuda@linux.alibaba.com>
Cc: Hidayath Khan <hidayath@linux.ibm.com>, 
 Tony Lu <tonylu@linux.alibaba.com>, linux-kernel@vger.kernel.org, 
 linux-rdma@vger.kernel.org, netdev@vger.kernel.org, 
 Guangguan Wang <guangguan.wang@linux.alibaba.com>, 
 linux-s390@vger.kernel.org, Wenjia Zhang <wenjia@linux.ibm.com>, 
 Ursula Braun <ubraun@linux.ibm.com>, Simon Horman <horms@kernel.org>, 
 Wen Gu <guwen@linux.alibaba.com>, Stefan Raspl <raspl@linux.ibm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797642424; l=6353;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=otB2/SElNU5vvljDMJ3zeqBbDmf1X1RAUlsdxhnyZNU=;
 b=J6wvIfwX5a3R2LN/ilwC1ZhCJDoQdG6ju8rb+4GsjFDBQy7RG8jMsrELqK+J08QWzz7N6YZI2
 h5/jDHSaAGYDQBrcGEHRHaY9ccGtKsQq0UA9k6KJcqlfbmcidaUE30K
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smcr_cdc_msg_to_host() and smcd_cdc_msg_to_host() import the peer's
producer cursor from the wire without bounding its count.
smc_cdc_handle_urg_data_arrival() then uses that count as a raw index
into the RMB, so a count past rmb_desc->len makes the receive tasklet
read past the RMB, and recv(MSG_OOB) hands that byte to the application.

Bound the producer cursor count to rmb_desc->len when it comes off the
wire, for SMC-R and SMC-D. Leave the consumer cursor alone: it indexes
the peer's RMB, which can be larger than ours, so clamping it to our
RMB would under-credit peer_rmbe_space and could stall sending to that
peer. Conforming peers are unaffected.

This does not bound bytes_to_rcv. A peer that moves prod.wrap forward
can still grow bytes_to_rcv to many times the RMB length, and recv()
and splice() then read past the RMB. Those reads are not fixed here.

Fixes: de8474eb9d50 ("net/smc: urgent data support")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
---
v2:
- Subject and commit message narrowed to what the patch fixes, the
  read of the urgent byte, as the AI review of v1 asked [1]. The
  message now also says that recv() and splice() can still read past
  the RMB through bytes_to_rcv. Commit message reworded only: the diff
  is unchanged (same patch-id as v1), so I kept the two Reviewed-by
  tags.
- smc_cdc.h is the same file on net today as on v1's base, so the
  diff applies as is.

v1 ("net/smc: bound the wire-controlled producer cursor to the RMB"):
https://lore.kernel.org/all/20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me/

This is v9 1/6 [2] on its own, as Dust Li asked [3]. It needs none of
the other v9 patches.

Tested with this diff on a v7.4-rc5 KASAN kernel, with smc.ko built
from net/smc at 035e85510185 plus test code, with and without the
patch. net/smc on today's net differs from that only in af_smc.c
(9287b6bb221d, the CLC ACCEPT version check). A test knob in the
sender adds the RMB size + 4096 to the producer count of the CDC
message that carries the urgent byte. The receiver records the count
that smc_cdc_handle_urg_data_arrival() uses as the index:

  SMC-D, loopback, 65504-byte RMB: 69602 unpatched, with a KASAN
  use-after-free read in smc_cdc_msg_recv_action(); 65504 patched (the
  read lands on the last byte of the RMB), no splat.
  SMC-R, rxe, 65536-byte RMB: 69634 unpatched, with a KASAN
  slab-use-after-free read in the same function; 65536 patched, no
  splat.

With one transport's bound taken out, the run over that transport
gives the unpatched count again. Over SMC-R, with and without the
patch, 32 MiB streams between equal (64 KiB) and unequal (16 KiB and
1 MiB) RMBs arrive intact, and so do 8 messages of 600 KiB. Bounding
the consumer cursor too (a test variant, not this patch) stalls the
600 KiB transfer after 1 of the 8 messages.

Not fixed by this patch, over SMC-D (unpatched gives the same numbers):
six CDC messages that move only prod.wrap, with count 0, take
bytes_to_rcv to 393024. recv() then copies a 327520-byte second chunk
from the start of the RMB (with the patch: KASAN slab-use-after-free
in _copy_to_iter()). splice() queues pipe buffers that reach up to
212992 bytes from the start of the RMB, and reading the pipe gives two
WARNs in copy_page_to_iter() and EFAULT. 2/6 of v9 [4] bounds what the
reader takes from bytes_to_rcv, in smc_rx_data_available(); it is not
part of this patch.

Not tested: the reads through bytes_to_rcv over SMC-R (the SMC-R run
forged only the urgent count), real ISM or RoCE hardware, and a kernel
built from today's net.

[1] https://lore.kernel.org/all/179729606110.3136.639712466620901973@kernel.org/
[2] https://lore.kernel.org/all/20261112-b4-disp-0287c16e-v9-1-e5e8fa688177@proton.me/
[3] https://lore.kernel.org/all/axjXfPBLPy2U_grG@linux.alibaba.com/
[4] https://lore.kernel.org/all/20261112-b4-disp-0287c16e-v9-2-e5e8fa688177@proton.me/
---
 net/smc/smc_cdc.h | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
index 696cc11f2303..4d630a305118 100644
--- a/net/smc/smc_cdc.h
+++ b/net/smc/smc_cdc.h
@@ -221,7 +221,8 @@ static inline void smc_host_msg_to_cdc(struct smc_cdc_msg *peer,
 
 static inline void smc_cdc_cursor_to_host(union smc_host_cursor *local,
 					  union smc_cdc_cursor *peer,
-					  struct smc_connection *conn)
+					  struct smc_connection *conn,
+					  int max_count)
 {
 	union smc_host_cursor temp, old;
 	union smc_cdc_cursor net;
@@ -235,6 +236,12 @@ static inline void smc_cdc_cursor_to_host(union smc_host_cursor *local,
 	if ((old.wrap == temp.wrap) &&
 	    (old.count > temp.count))
 		return;
+	/* The urgent path uses the producer count as a raw index into our
+	 * RMB, so bound it. max_count == 0 leaves the consumer cursor alone:
+	 * it indexes the peer's RMB, which can be larger than ours.
+	 */
+	if (max_count && temp.count > max_count)
+		temp.count = max_count;
 	smc_curs_copy(local, &temp, conn);
 }
 
@@ -246,8 +253,9 @@ static inline void smcr_cdc_msg_to_host(struct smc_host_cdc_msg *local,
 	local->len = peer->len;
 	local->seqno = ntohs(peer->seqno);
 	local->token = ntohl(peer->token);
-	smc_cdc_cursor_to_host(&local->prod, &peer->prod, conn);
-	smc_cdc_cursor_to_host(&local->cons, &peer->cons, conn);
+	smc_cdc_cursor_to_host(&local->prod, &peer->prod, conn,
+			       conn->rmb_desc->len);
+	smc_cdc_cursor_to_host(&local->cons, &peer->cons, conn, 0);
 	local->prod_flags = peer->prod_flags;
 	local->conn_state_flags = peer->conn_state_flags;
 }
@@ -260,6 +268,9 @@ static inline void smcd_cdc_msg_to_host(struct smc_host_cdc_msg *local,
 
 	temp.wrap = peer->prod.wrap;
 	temp.count = peer->prod.count;
+	/* as in smc_cdc_cursor_to_host(): bound prod, not cons */
+	if (temp.count > conn->rmb_desc->len)
+		temp.count = conn->rmb_desc->len;
 	smc_curs_copy(&local->prod, &temp, conn);
 
 	temp.wrap = peer->cons.wrap;

---
base-commit: 9287b6bb221d039c444faf4176187fcbf09e8bf8
change-id: 20261218-b4-disp-04cf85a6-792465b306ea

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


