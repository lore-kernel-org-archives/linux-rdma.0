Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797115897;
	b=JtbbojpiIX4Tev14T2OIVzO3QpKoac8b8zThGOlyRWSH9kf5g334BbJ6Fn1gj+6TU07q
	 duSymP/eZsqscaWYcZWQZQXTUS6pXzbPZ6fMFdP85BBiyisvR7ztMESvTBOYCqKY3N/2l
	 3j9njEpsUnmBnykcxeyO/RU+WvFokH3ewaLiszCEq1CbHgBQtzr2ZyOyQscdzau5338K+
	 uWmVdbsr0zTddwdBQN5eMeeKcFpM1SfFFU9k3XFUK2KsaqoSxcEPOkwaY+VMP9y2yEGao
	 /OZOE1FLWiFokI5hL366XyP6lWkpEFq1N7ucLDg2t3BO+dcmb+kqMjhp8SU1Vj+9zmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lU+/hHzX2Iq4+zICspdElYAWpD5ZlpX3pz8Us+j+S4Y=;
	b=bv1cd/to1Ao/3PRgCF8o2W0Tvoxh7nBynBMLUtqx3laZJWIKRQDXkVpQlHDEaI54Lsae
	 NtV5g+BT9U+BV0IpZXZh459g1XXh+oo3iJsoLLIQWx2DWUwxq1RxYYfpvFvbgy6jzUPYW
	 6YuEOyRDVQNCspY51enTgmsORHpudIw5o1l3S1NKfUQEkn+qBZZCUty01ILGIUJHrCyxw
	 dmKr2wvtSx8JhDASqHA4/RcuJ6mkryRy6R9Gwo6ya1x7j2r28+Q1R9CynqfHV3r8jPoy5
	 MmdPmdrbxKIL5HTtlOfeE2K3IRNjNH78Nuw/+XjxPkKpTd5Pbpjv73tHIXRxJSedbAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtQKhE3t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABD5606A31A;
	Sat, 12 Dec 2026 22:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtQKhE3t
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797115897;
	b=gFcRbC/33a+kWDVdK5kTxyD4Ir1kOqSfvEYzwzgDLEb6ldZRqLPPsL1fo8RApYi0KHIl
	 riHomy3lzMqRpRO4DZv2tscSt7n2B6Ov4uJoM72sZMGU+VH97OhuMd3lBvhTLRZ972TAQ
	 2Z9mcDvvqKv7v+Lhg56JprFx3RYd/DWLWInYo22vPkzEeawV8hS8nhVrHOsJdcgQgnnM3
	 6E1qmUIaEZtb/jGOosQSOQrHmrevEi+IptQl9w1Rqs074QQcTGQ9CHGc2TvQCqrAjpXw8
	 dKM69L17EzcX43PR2fC7ygAtZrHhsoCwP+XEuKNr3djalqLLdu5h4PfpYnGkKfZxTyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797115897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lU+/hHzX2Iq4+zICspdElYAWpD5ZlpX3pz8Us+j+S4Y=;
	b=tPQ1VmWxPXTviN75+v5aXO4yC6fkZzigreLpkySFyBdlWG8/CI6UXBO8/jGpnkz+g9kH
	 I49nDYGlT0W9hmTq6A/stnQ/T+zNBjFZS8jRvqeg1ZRbrHFb3EPpBbdzhuroDbvLAHE9v
	 5vCqsYaBUdWp82E3Ac+vLGJRxD8QnXI6m6Q+penVCWgmBSbY0Qbz1HY75eqt2giiTayb8
	 h4q0CzDhToY5KxQtiV49K9YbeUm9lQSzUCHgUfN/LR+VSV+ZTYdiQvOYX+TxkKt5nKP5c
	 STIwiKkyjoSYiynQvwdJha7qKm6w+aC8WEPTsrxTkwLaV4UUA9/omDmwP6yQJ7e4HAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D0161F00936;
	Sat, 12 Dec 2026 22:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797115897;
	bh=lU+/hHzX2Iq4+zICspdElYAWpD5ZlpX3pz8Us+j+S4Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BtQKhE3tn8PxyiqqNTOJCMz1CI4wX/PGotVBJuK7y35PW072uGiuoFt8q7sxvzgnB
	 OAnlCyLcd0I4+BXcYeqkJw++ZDEu3nWDm6+M3YFV8Krigo4JeTNiMVlf4JnGp5LhFl
	 BeT/bq5WZ4s1WfBhipm+ofUNPOGYz8PJj0EMxMvldTzH32lWlMQZX/cniPevHXs61D
	 2WspRdchp4dzpwptYsvZVYsQg/MY5+2gXf6jCMkF5cQbkh1K45CFO3ilXqyreFP7+m
	 yGbSStgfV8i98OfEn12uOKSIGvwxtoWgfp4eBonZll/OxbLJ40TAq55g6U7y8+JCip
	 pyfaY4rTozxaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDD35530F8;
	Sat, 12 Dec 2026 22:51:35 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 17:51:36 -0500
Subject: [PATCH net] net/smc: bound the wire-controlled producer cursor to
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
Message-Id: <20261212-b4-disp-a52c9954-v1-1-b71830deda05@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywqDMBAAf0X23AWzPiD9ldLDmqx1PUTJ2lIQ/
 73RHmdgZgeTrGJwr3bI8lHTJRVwtwrCxOklqLEwUE29I0c4tBjVVuSOgvddiyOz66WJjbCHkq1
 ZRv1eywck2eD5l/YeZgnbOYPj+AEHaXzjeQAAAA==
X-Change-ID: 20261212-b4-disp-a52c9954-faa16e3d3ea9
To: Eric Dumazet <edumazet@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, 
 Dust Li <dust.li@linux.alibaba.com>, Willem de Bruijn <willemb@google.com>, 
 Paolo Abeni <pabeni@redhat.com>, "D. Wythe" <alibuda@linux.alibaba.com>, 
 Mahanta Jambigi <mjambigi@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, 
 Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Ursula Braun <ubraun@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>, 
 Hidayath Khan <hidayath@linux.ibm.com>, 
 Guangguan Wang <guangguan.wang@linux.alibaba.com>, 
 Stefan Raspl <raspl@linux.ibm.com>, netdev@vger.kernel.org, 
 Wen Gu <guwen@linux.alibaba.com>, Simon Horman <horms@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Wenjia Zhang <wenjia@linux.ibm.com>, linux-s390@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797115895; l=5018;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=E9bdWMGY/rQpc+l9pEcKCU/gxJygsbMnvWCXZYac47Q=;
 b=jomZ81Rs+wqAz+GZ7uXYCqjm4Q7gJExrV901YTM6O2fou3yyaXE8Xicye328bv1pssmy+sdwX
 a5C+V5R3pSTCHmP8Zv3NrrykS/RTLx14XFCiPlzS+S8YJ+ngpRSEVXq
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smcr_cdc_msg_to_host() and smcd_cdc_msg_to_host() import the peer's
producer cursor from the wire into conn->local_rx_ctrl.prod without
bounding it to the RMB. smc_cdc_handle_urg_data_arrival() then uses its
count as a raw index into the RMB, so a producer cursor past
rmb_desc->len makes the receive tasklet read past the RMB, and
recv(MSG_OOB) hands that byte to the application.

Bound the producer cursor count to rmb_desc->len when it comes off the
wire, for SMC-R and SMC-D. Leave the consumer cursor alone: it indexes
the peer's RMB, which can be larger than ours, so clamping it to our
RMB would under-credit peer_rmbe_space and could stall sending to that
peer. Conforming peers are unaffected.

Fixes: de8474eb9d50 ("net/smc: urgent data support")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
Reviewed-by: Sidraya Jayagond <sidraya@linux.ibm.com>
---
This is v9 1/6 [1] on its own, as Dust Li asked [2]: same diff (same
patch-id) and same commit message, rebased on the current net, so I
kept the two Reviewed-by tags. It needs none of the other five
patches.

Retested alone on the base-commit below (v7.4-rc5 KASAN kernel, smc.ko
from that commit's net/smc plus test code, with and without the
patch). A test knob in the sender adds the RMB size + 4096 to the
producer count of the CDC message that carries the urgent byte. The
receiver records the count that smc_cdc_handle_urg_data_arrival()
uses as the index:

  SMC-D, loopback, 65504-byte RMB: 69602 unpatched, with a KASAN
  use-after-free read in smc_cdc_msg_recv_action(); 65504 patched (the
  read lands on the last byte of the RMB), no splat.
  SMC-R, rxe, 65536-byte RMB: 69634 unpatched, with a KASAN
  slab-use-after-free read in the same function; 65536 patched, no
  splat.

With one transport's bound taken out of the patch, the run over that
transport gives the unpatched count again. Conforming peers over SMC-R
see no change. With and without the patch, 32 MiB streams between
equal (64 KiB) and unequal (16 KiB and 1 MiB) RMBs arrive intact, and
so do 8 messages of 600 KiB. Bounding the consumer cursor too (a test
variant, not this patch) stalls the 600 KiB transfer after 1 of the 8
messages.

The other 23 arms of the SMC-D run give the same result with and
without the patch. That includes the arms where producer cursors
forged one wrap ahead push bytes_to_rcv past the RMB and recv() or
splice() reads past it. This patch alone does not close those reads;
v9 2/6 is the patch for them.

[1] https://lore.kernel.org/all/20261112-b4-disp-0287c16e-v9-1-e5e8fa688177@proton.me/
[2] https://lore.kernel.org/all/axjXfPBLPy2U_grG@linux.alibaba.com/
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
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261212-b4-disp-a52c9954-faa16e3d3ea9

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>


