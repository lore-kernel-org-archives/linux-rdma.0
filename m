Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096051;
	b=ZtCYj0OXXEb/wgknob6rui4WIqnNN9FimCI5ZwwpQs6ZWlAwP6JYa6nsCfxX5j5TX7cJ
	 3LVCRNAtWyiqO+g4LEK7dQMkFx8WiATiaAXwP655ag5QnBvPQbsQoYl7hpIcLO536fASr
	 a9fcCceUVmdHF38ViG4Rmwpupb3V/b4D1Ge/UepIm9/7NU+B7QFywXpULtdYNXq4eMiNc
	 jXbDISI2uaIjn0RECSqLaViMds7AoYhvrnca7AW096bNR3hnxnp/Dx1WwPefsZ6W6oC5J
	 nZHV2I8u/IIWttOsrq+mRA5SqMBoWRTpRpEkUz7+8P6+hQm8v5QpcOowyDB4OSW7OBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/SubA6Jn1bYKPs4vahtEZaIbKwpnBK+ng45K/qfTbzk=;
	b=g9Uw95MSUQgo67h6S0S4h9mdS+2CWD6OTA+2F/9X0gZKeD1K8aBRn+9ZZs3xI+leZ3R9
	 vitEm19oCAKyh7FyDJ0++WWKKhzhHKrwmBD4GMis0Q/s+L0ccZk8eqraxn2sBiMb2erfK
	 wL2PQjDLf8diZp1Dur1QBVuBjC/uOv1qgh1fPdgi+O/YR+iicRf37Zt7ZgzesWtBQ5tD3
	 U6kZd0B5tf4nKDuXJrexvNRKg4bVX++YsWFkXiNwopYVkYEcr6gj9EK/6b1aRqcA1mjNg
	 pvqRF4hCLDGOd/0KAHk4drgoy5UO82KGihoagTW3EtdNYWYzOJnPUFPr9Tq+zdKmtmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=d8yKrbBx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31040606A31A;
	Thu, 24 Dec 2026 07:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31040606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=d8yKrbBx
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UKWb1461818;
	Thu, 24 Dec 2026 07:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=/SubA6Jn1bYKPs4va
	htEZaIbKwpnBK+ng45K/qfTbzk=; b=d8yKrbBx3K06+cuARSToYX7kFZinzX+JL
	/h1n2Do+Li5NznWjZneOKPeNFiV3y5NtBlfGN6U64819/S92aNl9RKWj3KdmN7v6
	dHnhR83Bzxla11IUX1953XOIWhWkxP69fE21vroXg16avRMxE16W9pfU7WFwFXJq
	GqSCB0TrNfGiqSyitce2Kqgb+z3ivWVmkbRsVNKg/PDiR2SI7BQPjzma0o4lMWb6
	UIheXNqrPDnzG7bsPJAEGBhhTTNs//TuVgK/B1stUvD8VydkFqIxiTys9e39wYNa
	mWStZqrETT9PSES2WaDEQXdr4KtZM+Y85AqO4XrvEBhInp9qGM6Kw==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkn2bm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:07:23 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YNmE298733;
	Thu, 24 Dec 2026 07:07:23 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh76yq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:07:23 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO77LPb32965136
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 07:07:22 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7ED6D58068;
	Thu, 24 Dec 2026 07:07:21 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3C32C5805C;
	Thu, 24 Dec 2026 07:07:15 +0000 (GMT)
Received: from mahanta-jambigi.ibm.com (unknown [9.43.108.104])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 07:07:14 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, mjambigi@linux.ibm.com,
        stable@vger.kernel.org
Subject: [PATCH net 4/4] net/smc: bound the link failover cursor advance
Date: Thu, 24 Dec 2026 12:36:27 +0530
Message-ID: <20261224070622.31858-10-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224070622.31858-6-mjambigi@linux.ibm.com>
References: <20261224070622.31858-6-mjambigi@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: KRsYTEUxt4AT7vmv8BLAZ4W0aJiSXPsi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX1Zp6mxb55ZQW
 VXVPSwzqinvXT6CA5fXcDm1rYoAOc4AliaBmxyz8cLFydYcsYKdYyN3NdRaRt7DnbxysZUwCLUL
 JqmQK+ncThkbjmrcyov3c/F5O2LQwSQ=
X-Proofpoint-ORIG-GUID: G6e-YBENKvIRqICpaMZn30oZYO5M1MOq
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2cc4ac cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=2oaR5VGgVHoiW1kxu4wA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX2F1ZBQLPc9kp
 Dl0gejWLVMrD1JizMIGl5l5x9aAw16JzW6bApz2pHX9YXMZqhY1uLRe4dDT67a4TnI694K5OMwu
 NePST+r4itFfr4WTvGT2f19W5UAnKgHzi3Ju+Z/c5N5h3/b7v8JNlEJ73n0t2GdVpzE189R801+
 SaSSwLi26edgq6owJoMMuODtBW0UgsS1Judett28R1ddkpedASE0uNy42HBZCZl51CoCIly1tsY
 60nwJv8ecFkS0vKAWAaM8yVBbJPZQVD3OQj9SKWxLXqEoTlbSVSRyIqgf7EP77A8qSKGCFV643U
 uN0mF2HPScmFoMKwKv8Aa9wyDQFaNq/PhJWLE5Q+cGhONTTC867sZR9g2yqb7QerRIES5bDN5Oe
 KIMuJ74mZok9CQX4dSMvTxEvmr4hrngXf2b5HjLAIExlZUdUjFGCIZIVePNVnLQW2j1WZhg75Fo
 GwGWXQc7x/Z2H8rEDkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Link failover can rewind the send cursors while completions from the old
link are still arriving. smc_switch_cursor() compares the peer consumer
cursor with local_tx_ctrl_fin using smc_curs_comp(), which misorders
them across the wrap rollover, and advances the send cursors by a
peer-supplied distance. A forged or stale cursor can move tx_curs_sent
and tx_curs_fin past tx_curs_prep and inflate sndbuf_space. A completion
left over from the old link can also move a fin cursor backward and
credit the same bytes twice.

Use a signed wrap-safe distance, cap the catch-up by tx_curs_prep, and
bound the credit. Compute peer_rmbe_space with the same distance, and
serialize completion accounting with the link switch so a completion
cannot move a fin cursor backward or past the data actually sent.

Found by manual code audit and validated with cursor and RDMA arithmetic
models; no kernel selftest exercises this path. The series builds with
W=1. Runtime testing covered SMC-D and SMC-R network transfers, SMC-D
loopback, and SMC-R loopback, all with zero retransmits. SMC-D DMB
no-copy and SMC-R link failover were not exercised.

Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 net/smc/smc_cdc.c  | 18 ++++++++++--
 net/smc/smc_core.c | 68 ++++++++++++++++++++++++++++------------------
 2 files changed, 56 insertions(+), 30 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index e7c32ce..458d8bc 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -36,13 +36,24 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_priv *pnd_snd,
 	sndbuf_desc = conn->sndbuf_desc;
 	smc = container_of(conn, struct smc_sock, conn);
 	bh_lock_sock(&smc->sk);
-	if (!wc_status && sndbuf_desc) {
+	spin_lock_bh(&conn->send_lock);
+	if (!wc_status && sndbuf_desc &&
+	    smc_curs_valid_advance(sndbuf_desc->len, &conn->tx_curs_fin,
+				   &cdcpend->cursor) &&
+	    smc_curs_valid_advance(sndbuf_desc->len, &cdcpend->cursor,
+				   &conn->tx_curs_sent) &&
+	    smc_curs_valid_advance(conn->peer_rmbe_size,
+				   &conn->local_tx_ctrl_fin,
+				   &cdcpend->p_cursor) &&
+	    smc_curs_valid_advance(conn->peer_rmbe_size, &cdcpend->p_cursor,
+				   &conn->local_tx_ctrl.prod)) {
 		diff = smc_curs_diff(sndbuf_desc->len,
 				     &cdcpend->conn->tx_curs_fin,
 				     &cdcpend->cursor);
 		/* sndbuf_space is decreased in smc_sendmsg */
 		smp_mb__before_atomic();
-		atomic_add(diff, &cdcpend->conn->sndbuf_space);
+		smc_atomic_add_bounded(&cdcpend->conn->sndbuf_space, diff,
+				       sndbuf_desc->len);
 		/* guarantee 0 <= sndbuf_space <= sndbuf_desc->len */
 		smp_mb__after_atomic();
 		smc_curs_copy(&conn->tx_curs_fin, &cdcpend->cursor, conn);
@@ -50,6 +61,7 @@ static void smc_cdc_tx_handler(struct smc_wr_tx_pend_priv *pnd_snd,
 			      conn);
 		conn->tx_cdc_seq_fin = cdcpend->ctrl_seq;
 	}
+	spin_unlock_bh(&conn->send_lock);
 
 	if (atomic_dec_and_test(&conn->cdc_pend_tx_wr)) {
 		/* If user owns the sock_lock, mark the connection need sending.
@@ -438,7 +450,7 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 						smc_curs_valid_advance(conn->peer_rmbe_size,
 								       &local_fin, &prod_now);
 					if (can_catch_up) {
-							cons_diff = smc_curs_diff(conn->peer_rmbe_size,
+						cons_diff = smc_curs_diff(conn->peer_rmbe_size,
 									 &prod_now,
 									 &rx_ctrl.cons);
 						catch_up = min(cons_diff,
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index 2cf0491..f1ec228 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1041,47 +1041,61 @@ static int smc_write_space(struct smc_connection *conn)
 	int buffer_len = conn->peer_rmbe_size;
 	union smc_host_cursor prod;
 	union smc_host_cursor cons;
-	int space;
+	s64 used;
 
 	smc_curs_copy(&prod, &conn->local_tx_ctrl.prod, conn);
 	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
-	/* determine rx_buf space */
-	space = buffer_len - smc_curs_diff(buffer_len, &cons, &prod);
-	return space;
+	/* determine rx_buf space; the signed distance handles the
+	 * 0xffff -> 0x0000 wrap rollover
+	 */
+	used = smc_curs_signed_diff(buffer_len, &cons, &prod);
+	if (used < 0)
+		used = 0;
+	else if (used > buffer_len)
+		used = buffer_len;
+	return (int)(buffer_len - used);
 }
 
 static int smc_switch_cursor(struct smc_sock *smc, struct smc_cdc_tx_pend *pend,
 			     struct smc_wr_buf *wr_buf)
 {
 	struct smc_connection *conn = &smc->conn;
-	union smc_host_cursor cons, fin;
+	union smc_host_cursor cons, fin, prep, prod, sent;
+	s64 diff;
 	int rc = 0;
-	int diff;
 
-	smc_curs_copy(&conn->tx_curs_sent, &conn->tx_curs_fin, conn);
+	smc_curs_copy(&sent, &conn->tx_curs_fin, conn);
 	smc_curs_copy(&fin, &conn->local_tx_ctrl_fin, conn);
-	/* set prod cursor to old state, enforce tx_rdma_writes() */
-	smc_curs_copy(&conn->local_tx_ctrl.prod, &fin, conn);
+	smc_curs_copy(&prod, &fin, conn);
 	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
+	smc_curs_copy(&prep, &conn->tx_curs_prep, conn);
 
-	if (smc_curs_comp(conn->peer_rmbe_size, &cons, &fin) < 0) {
-		/* cons cursor advanced more than fin, and prod was set
-		 * fin above, so now prod is smaller than cons. Fix that.
-		 */
-		diff = smc_curs_diff(conn->peer_rmbe_size, &fin, &cons);
-		smc_curs_add(conn->sndbuf_desc->len,
-			     &conn->tx_curs_sent, diff);
-		smc_curs_add(conn->sndbuf_desc->len,
-			     &conn->tx_curs_fin, diff);
-
-		smp_mb__before_atomic();
-		atomic_add(diff, &conn->sndbuf_space);
-		smp_mb__after_atomic();
-
-		smc_curs_add(conn->peer_rmbe_size,
-			     &conn->local_tx_ctrl.prod, diff);
-		smc_curs_add(conn->peer_rmbe_size,
-			     &conn->local_tx_ctrl_fin, diff);
+	/* cons comes off the wire. Catch up no further than tx_curs_prep,
+	 * which a conforming peer has not read past and no failover
+	 * rewinds. The signed distance handles the wrap rollover.
+	 */
+	diff = smc_curs_signed_diff(conn->peer_rmbe_size, &fin, &cons);
+	if (diff > 0) {
+		diff = min(diff,
+			   smc_curs_signed_diff(conn->sndbuf_desc->len,
+						&sent, &prep));
+		if (diff > 0) {
+			smc_curs_advance(conn->sndbuf_desc->len, &sent, (u32)diff);
+			smc_curs_advance(conn->peer_rmbe_size, &prod, (u32)diff);
+			smc_curs_copy(&conn->tx_curs_sent, &sent, conn);
+			smc_curs_copy(&conn->tx_curs_fin, &sent, conn);
+			smc_curs_copy(&conn->local_tx_ctrl.prod, &prod, conn);
+			smc_curs_copy(&conn->local_tx_ctrl_fin, &prod, conn);
+			smp_mb__before_atomic();
+			smc_atomic_add_bounded(&conn->sndbuf_space, (int)diff,
+					       conn->sndbuf_desc->len);
+			smp_mb__after_atomic();
+		}
+	}
+	if (diff <= 0) {
+		/* set prod cursor to old state, enforce tx_rdma_writes() */
+		smc_curs_copy(&conn->tx_curs_sent, &sent, conn);
+		smc_curs_copy(&conn->local_tx_ctrl.prod, &prod, conn);
 	}
 	/* recalculate, value is used by tx_rdma_writes() */
 	atomic_set(&smc->conn.peer_rmbe_space, smc_write_space(conn));
-- 
2.50.1 (Apple Git-155)

