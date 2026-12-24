Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096017;
	b=AXGj2g9rvjk4MabcG2GjY9mgZ1/TM9e4jnSiBjs8iUtk4kBeclaYwLEMPhVrNmPUa6qr
	 iSw/qbVpZC/+5IRYTBt2EiKHRnOSv8ohHSjVlFY50aMgyE5WP0il6BMj9UVSPlUjt6px2
	 2Xrx3SWQtUukTGULp62ydlYujddmOMDnhH/MxZCAUPEAN5gqyTIrZ2jcT25DdwVCdlZ43
	 aYX/RvKQe+ZsWZQ5Z4GsHqhAii0Jyv76b2PAi48pZolVNeZOd7c3AdkSB0wf31zxG1x6s
	 11vM1uSWRR29RqOavYeirykPCQxlZ+i4oykcuJ+LcGiXYJZ8alcP82s/fAvpSB/gTxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eln8NjcksVTHWh18QskXWmNARZI8tuSf17kEtYJlAxA=;
	b=z4yrmYSNxRNa8hc1vniugXDSl9JTEFNAdMz2fWwBzMNtWlXg1s4liWsVcfYAqGxAadv/
	 JCzKcbkzkug7FA6mfjM5CZkHadXjtzQ2EjYAdjiaqNYUCwUGkgOL4SGOtvBKs4MMTkmeP
	 vFXagpe+/XeiDpWrsi8STjZPC0FcN3UOIy98VurryPgqep5tnAju3QFcr1+B+ud3eEvgv
	 jO440bgjpfpfVFlbfoJ/bJDPfIM2KvAFvsvKKPR/3kvfHAEXMGwICAoSzuN4FNKzUSLGy
	 sID7km5JA4yo09GiCurx25aHdTqEIYuB6+bEF2PmqDRyZnrEpzxP/olEkgWl46b+bIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hN1ExTXK;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB7C606A31A;
	Thu, 24 Dec 2026 07:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hN1ExTXK
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UV3t1504434;
	Thu, 24 Dec 2026 07:06:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=eln8NjcksVTHWh18Q
	skXWmNARZI8tuSf17kEtYJlAxA=; b=hN1ExTXKRMKzGADMbiobNnSK4ucFbZOXi
	lOrpYFCc9iulWrgrBhY/WNV9K25+9Xe+g8eS0ocXTv56hnBVRn0niaWz69ix7KYI
	ENSM6CpvrmjGlob/59uBXlUtdv1CAmUZIK6XgS+FZ82wCF4pb3VJeximoOe+eYa9
	cLbZt6wT4LuFo2p5He9AnqxCF7EC4dnvZ9DOZvBpH13Ij+rMLABM6fW+QU6YJ/sw
	w4LmZQO9aDuhUqbrC2fHCi5SfSLIiTFo773PhwxnPdkf4GmFyBt/cc4XtSbChH39
	Vo7bWdKFj6Qj3wdp5RAGwj3oLB3VMArnUDTfDrp5wHxIbEyanBQkA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf2cy7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:06:48 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YOBB3366441;
	Thu, 24 Dec 2026 07:06:47 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g5tmp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:06:47 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO76ka923003732
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 07:06:46 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EBEE458067;
	Thu, 24 Dec 2026 07:06:45 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8280258061;
	Thu, 24 Dec 2026 07:06:38 +0000 (GMT)
Received: from mahanta-jambigi.ibm.com (unknown [9.43.108.104])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 07:06:38 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, mjambigi@linux.ibm.com,
        stable@vger.kernel.org
Subject: [PATCH net 1/4] net/smc: validate the peer consumer cursor in CDC messages
Date: Thu, 24 Dec 2026 12:36:24 +0530
Message-ID: <20261224070622.31858-7-mjambigi@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX4PNyb7m/yWeG
 04QpRNZIj2nkOpK1u3/qQmze6U7dZBrUaav+40TO552QOi8F6gXGaZYMaSuROZziBjssoT5yHcr
 zxdI6uKJN2p2ATjQjktfWaLtd1BDJkQX7pYrrsRWNyhlWacc9mewU1yI/CdObiX+5kue4nYcPRa
 RzBg6mFlQeO3gSudXiAB2OvsafjmtoiK4pLZDGf6S4QtNCZtIJ4vDUKVcF16nWxrQAcC+Mg79ul
 FdBxY3BISehPoyK1QhC9+UGIQjowfaXOxFeQxp6IUTHDjCfcxe+Bwq5cgNgZWqrQH0C5l4XKFkB
 Xmm7f/9hB3BhtNiySD+sTF0QFRZkNrjIl5Ho8AeOOszuYuKiHAPOWsRmeFM90QuaCA1vaLg0vVZ
 3g/zU6AZnHzgsXH7BuBhiIdKhlcMoeq/kmdUxr7FiDHvalaIvSCUoJGCk3lssDHwtfLOlVWpQr9
 7f7TdQMlvfTlog3eCgA==
X-Proofpoint-ORIG-GUID: CRkfrxxzJo9eD-xViw4SYIZYKQRw8vFj
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2cc488 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=sibSdbmogfnNJSl9ms8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX60lr2Ezl2R0G
 MqRQqvVgbmlHCJWReVuax9LOt33uZ3cbIauJ7D4OJmau+JoxxLM0LG8E8f7VCe4EsaBnjUdSx2s
 Y+Wss6FFTmHefGXuP9d1raA7dAx4Us8=
X-Proofpoint-GUID: bx9j-G1LUVU2Teqo3zFom146hy0RWHfN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

The peer consumer cursor acknowledges data we sent. It is applied to
peer_rmbe_space and, for SMC-D DMB no-copy, to sndbuf_space without
checking its range, wrap, or direction. A peer can therefore acknowledge
data we never sent, move the cursor backward, or corrupt the send-side
accounting.

Decode the CDC into a temporary message and validate the consumer cursor
before committing it. The new cursor must advance from the previous one
by no more than the peer's remote memory buffer (RMB) size and must not
pass the highest producer cursor sent. Skip the check until the peer
buffer size is known so an early CDC is not rejected. If failover leaves
the producer cursor behind the peer's consumer cursor, catch the send
cursors up to the acknowledged position under send_lock rather than
crediting past the RMB. On SMC-D DMB no-copy, never move tx_curs_fin
backward or credit beyond tx_curs_sent. Tear down the connection through
the existing out_of_sync/abort_work path on a violation, and bound
writespace in smc_tx_sendmsg().

Found by manual code audit and validated with cursor and RDMA arithmetic
models; no kernel selftest exercises this path. The series builds with
W=1. Runtime testing covered SMC-D and SMC-R network transfers, SMC-D
loopback, and SMC-R loopback, all with zero retransmits. SMC-D DMB
no-copy and SMC-R link failover were not exercised.

Fixes: cc0ab806fc52 ("net/smc: adapt cursor update when sndbuf and peer DMB are merged")
Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
Fixes: 5f08318f617b ("smc: connection data control (CDC)")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 net/smc/smc.h      |   3 +
 net/smc/smc_cdc.c  | 221 +++++++++++++++++++++++++++++++++++++--------
 net/smc/smc_cdc.h  |  67 ++++++++++++++
 net/smc/smc_core.c |   2 +
 net/smc/smc_tx.c   |   8 ++
 5 files changed, 262 insertions(+), 39 deletions(-)

diff --git a/net/smc/smc.h b/net/smc/smc.h
index 36b243b..d6cdf77 100644
--- a/net/smc/smc.h
+++ b/net/smc/smc.h
@@ -221,6 +221,9 @@ struct smc_connection {
 	union smc_host_cursor	local_tx_ctrl_fin;
 						/* prod crsr - confirmed by peer
 						 */
+	union smc_host_cursor	tx_prod_max;	/* highest prod cursor sent in
+						 * peer RMB space
+						 */
 	union smc_host_cursor	tx_curs_prep;	/* tx - prepared data
 						 * snd_max..wmem_alloc
 						 */
diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03..69900ea 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -305,6 +305,23 @@ static void smc_cdc_handle_urg_data_arrival(struct smc_sock *smc,
 	sk_send_sigurg(&smc->sk);
 }
 
+static void smc_cdc_protocol_violation(struct smc_sock *smc,
+				       struct smc_link *link)
+{
+	struct smc_connection *conn = &smc->conn;
+
+	/* Prevent any further receives and tear the connection down. */
+	conn->out_of_sync = 1;
+	spin_lock_bh(&conn->send_lock);
+	conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
+	if (link)
+		conn->lnk = link;
+	spin_unlock_bh(&conn->send_lock);
+	sock_hold(&smc->sk); /* sock_put in abort_work */
+	if (!queue_work(smc_close_wq, &conn->abort_work))
+		sock_put(&smc->sk);
+}
+
 static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 				 struct smc_link *link)
 {
@@ -314,67 +331,189 @@ static void smc_cdc_msg_validate(struct smc_sock *smc, struct smc_cdc_msg *cdc,
 
 	/* check that seqnum was seen before */
 	diff = conn->local_rx_ctrl.seqno - recv_seq;
-	if (diff < 0) { /* diff larger than 0x7fff */
-		/* drop connection */
-		conn->out_of_sync = 1;	/* prevent any further receives */
-		spin_lock_bh(&conn->send_lock);
-		conn->local_tx_ctrl.conn_state_flags.peer_conn_abort = 1;
-		conn->lnk = link;
-		spin_unlock_bh(&conn->send_lock);
-		sock_hold(&smc->sk); /* sock_put in abort_work */
-		if (!queue_work(smc_close_wq, &conn->abort_work))
-			sock_put(&smc->sk);
-	}
+	if (diff < 0) /* diff larger than 0x7fff */
+		smc_cdc_protocol_violation(smc, link);
 }
 
 static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 				    struct smc_cdc_msg *cdc)
 {
-	union smc_host_cursor cons_old, prod_old;
+	union smc_host_cursor cons_old, prod_old, prod_max;
 	struct smc_connection *conn = &smc->conn;
-	int diff_cons, diff_prod, diff_tx;
+	struct smc_host_cdc_msg rx_ctrl;
+	int diff_cons = 0, diff_prod, diff_tx = 0;
+	bool caught_up = false;
 
 	smc_curs_copy(&prod_old, &conn->local_rx_ctrl.prod, conn);
 	smc_curs_copy(&cons_old, &conn->local_rx_ctrl.cons, conn);
-	smc_cdc_msg_to_host(&conn->local_rx_ctrl, cdc, conn);
 
-	diff_cons = smc_curs_diff(conn->peer_rmbe_size, &cons_old,
-				  &conn->local_rx_ctrl.cons);
+	/* Decode into a temporary message and validate the consumer cursor
+	 * before committing anything to the connection.
+	 */
+	rx_ctrl = conn->local_rx_ctrl;
+	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
+	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
+	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);
+
+	/* The consumer cursor indexes the peer's RMB. peer_rmbe_size is
+	 * zero until the handshake has saved the peer information.
+	 */
+	if (conn->peer_rmbe_size) {
+		smc_curs_copy(&prod_max, &conn->tx_prod_max, conn);
+		if (!smc_curs_valid_advance(conn->peer_rmbe_size, &cons_old,
+					    &rx_ctrl.cons) ||
+		    !smc_curs_valid_advance(conn->peer_rmbe_size,
+					    &rx_ctrl.cons, &prod_max))
+			goto out_abort;
+		diff_cons = smc_curs_diff(conn->peer_rmbe_size, &cons_old,
+					  &rx_ctrl.cons);
+	}
+
+	smc_curs_copy(&conn->local_rx_ctrl.prod, &rx_ctrl.prod, conn);
+	if (conn->peer_rmbe_size)
+		smc_curs_copy(&conn->local_rx_ctrl.cons, &rx_ctrl.cons, conn);
+	conn->local_rx_ctrl.common = rx_ctrl.common;
+	conn->local_rx_ctrl.len = rx_ctrl.len;
+	conn->local_rx_ctrl.seqno = rx_ctrl.seqno;
+	conn->local_rx_ctrl.token = rx_ctrl.token;
+	conn->local_rx_ctrl.prod_flags = rx_ctrl.prod_flags;
+	conn->local_rx_ctrl.conn_state_flags = rx_ctrl.conn_state_flags;
+
 	if (diff_cons) {
-		/* peer_rmbe_space is decreased during data transfer with RDMA
-		 * write
+		/* After a failover prod can be rewound below the peer's
+		 * consumer cursor. Catch the send cursors up to cons instead
+		 * of crediting peer_rmbe_space past its size.
 		 */
-		smp_mb__before_atomic();
-		atomic_add(diff_cons, &conn->peer_rmbe_space);
-		/* guarantee 0 <= peer_rmbe_space <= peer_rmbe_size */
-		smp_mb__after_atomic();
+		if (conn->sndbuf_desc) {
+			union smc_host_cursor prod_now;
+
+			smc_curs_copy(&prod_now, &conn->local_tx_ctrl.prod, conn);
+			if (smc_curs_valid_advance(conn->peer_rmbe_size,
+						   &prod_now, &rx_ctrl.cons) &&
+			    smc_curs_diff(conn->peer_rmbe_size, &prod_now,
+					  &rx_ctrl.cons)) {
+				spin_lock_bh(&conn->send_lock);
+				smc_curs_copy(&prod_now,
+					      &conn->local_tx_ctrl.prod, conn);
+				if (smc_curs_valid_advance(conn->peer_rmbe_size,
+							   &prod_now,
+							   &rx_ctrl.cons)) {
+					union smc_host_cursor fin, local_fin;
+					union smc_host_cursor sent, prep;
+					int catch_up, cons_diff, credit;
+					bool can_catch_up;
+
+					smc_curs_copy(&sent,
+						      &conn->tx_curs_sent, conn);
+					smc_curs_copy(&prep,
+						      &conn->tx_curs_prep, conn);
+					smc_curs_copy(&fin,
+						      &conn->tx_curs_fin, conn);
+					smc_curs_copy(&local_fin,
+						      &conn->local_tx_ctrl_fin, conn);
+					/* A late completion can leave a fin cursor
+					 * ahead of its data cursor. Do not move it
+					 * backward or credit the same bytes twice.
+					 */
+					can_catch_up =
+						smc_curs_valid_advance(conn->sndbuf_desc->len,
+								       &fin, &sent) &&
+						smc_curs_valid_advance(conn->peer_rmbe_size,
+								       &local_fin, &prod_now);
+					if (can_catch_up) {
+							cons_diff = smc_curs_diff(conn->peer_rmbe_size,
+									 &prod_now,
+									 &rx_ctrl.cons);
+						catch_up = min(cons_diff,
+							smc_curs_diff(conn->sndbuf_desc->len,
+								      &sent, &prep));
+						catch_up = min(catch_up,
+							       conn->sndbuf_desc->len);
+						catch_up = min(catch_up,
+							       conn->peer_rmbe_size);
+						if (catch_up > 0 &&
+						    catch_up == cons_diff) {
+							credit = smc_curs_diff(conn->sndbuf_desc->len,
+								&fin, &sent) + catch_up;
+							smc_curs_add(conn->sndbuf_desc->len,
+								     &sent, catch_up);
+							smc_curs_copy(&conn->tx_curs_sent,
+								      &sent, conn);
+							smc_curs_copy(&conn->tx_curs_fin,
+								      &sent, conn);
+							smc_curs_add(conn->peer_rmbe_size,
+								     &prod_now,
+								     catch_up);
+							smc_curs_copy(&conn->local_tx_ctrl.prod,
+								      &prod_now, conn);
+							smc_curs_copy(&conn->local_tx_ctrl_fin,
+								      &prod_now, conn);
+							smp_mb__before_atomic();
+							smc_atomic_add_bounded(&conn->sndbuf_space,
+									       credit,
+									       conn->sndbuf_desc->len);
+							atomic_set(&conn->peer_rmbe_space,
+								   conn->peer_rmbe_size);
+							smp_mb__after_atomic();
+							caught_up = true;
+							smc_tx_sndbuf_nonfull(smc);
+						}
+					}
+				}
+				spin_unlock_bh(&conn->send_lock);
+			}
+		}
+
+		if (!caught_up) {
+			/* peer_rmbe_space is decreased during data transfer
+			 * with RDMA write
+			 */
+			smp_mb__before_atomic();
+			smc_atomic_add_bounded(&conn->peer_rmbe_space,
+					       diff_cons,
+					       conn->peer_rmbe_size);
+			smp_mb__after_atomic();
+		}
 
 		/* if local sndbuf shares the same memory region with
 		 * peer RMB, then update tx_curs_fin and sndbuf_space
 		 * here since peer has already consumed the data.
 		 */
-		if (conn->lgr->is_smcd &&
+		if (conn->lgr->is_smcd && conn->sndbuf_desc &&
 		    smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
-			/* Calculate consumed data and
-			 * increment free send buffer space.
-			 */
-			diff_tx = smc_curs_diff(conn->sndbuf_desc->len,
-						&conn->tx_curs_fin,
-						&conn->local_rx_ctrl.cons);
-			/* increase local sndbuf space and fin_curs */
-			smp_mb__before_atomic();
-			atomic_add(diff_tx, &conn->sndbuf_space);
-			/* guarantee 0 <= sndbuf_space <= sndbuf_desc->len */
-			smp_mb__after_atomic();
-			smc_curs_copy(&conn->tx_curs_fin,
-				      &conn->local_rx_ctrl.cons, conn);
+			union smc_host_cursor fin, sent, target;
 
-			smc_tx_sndbuf_nonfull(smc);
+			smc_curs_copy(&fin, &conn->tx_curs_fin, conn);
+			smc_curs_copy(&sent, &conn->tx_curs_sent, conn);
+			/* never move tx_curs_fin backward and never credit
+			 * beyond what was sent
+			 */
+			if (smc_curs_valid_advance(conn->sndbuf_desc->len,
+						   &fin, &rx_ctrl.cons)) {
+				if (smc_curs_valid_advance(conn->sndbuf_desc->len,
+							   &sent, &rx_ctrl.cons))
+					smc_curs_copy(&target, &sent, conn);
+				else
+					smc_curs_copy(&target, &rx_ctrl.cons,
+						      conn);
+				diff_tx = smc_curs_diff(conn->sndbuf_desc->len,
+							&fin, &target);
+				if (diff_tx) {
+					smp_mb__before_atomic();
+					smc_atomic_add_bounded(&conn->sndbuf_space,
+							       diff_tx,
+							       conn->sndbuf_desc->len);
+					smp_mb__after_atomic();
+					smc_curs_copy(&conn->tx_curs_fin,
+						      &target, conn);
+					smc_tx_sndbuf_nonfull(smc);
+				}
+			}
 		}
 	}
 
 	diff_prod = smc_curs_diff(conn->rmb_desc->len, &prod_old,
-				  &conn->local_rx_ctrl.prod);
+				  &rx_ctrl.prod);
 	if (diff_prod) {
 		if (conn->local_rx_ctrl.prod_flags.urg_data_present)
 			smc_cdc_handle_urg_data_arrival(smc, &diff_prod);
@@ -421,6 +560,10 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 		if (!queue_work(smc_close_wq, &conn->close_work))
 			sock_put(&smc->sk);
 	}
+	return;
+
+out_abort:
+	smc_cdc_protocol_violation(smc, NULL);
 }
 
 /* called under tasklet context */
@@ -446,7 +589,7 @@ static void smcd_cdc_rx_tsklet(struct tasklet_struct *t)
 	struct smcd_cdc_msg cdc;
 	struct smc_sock *smc;
 
-	if (!conn || conn->killed)
+	if (!conn || conn->killed || conn->out_of_sync)
 		return;
 
 	data_cdc = (struct smcd_cdc_msg *)conn->rmb_desc->cpu_addr;
diff --git a/net/smc/smc_cdc.h b/net/smc/smc_cdc.h
index 696cc11..6dcd403 100644
--- a/net/smc/smc_cdc.h
+++ b/net/smc/smc_cdc.h
@@ -16,6 +16,7 @@
 #include <linux/atomic.h>
 #include <linux/in.h>
 #include <linux/compiler.h>
+#include <linux/math64.h>
 
 #include "smc.h"
 #include "smc_core.h"
@@ -97,6 +98,32 @@ static inline void smc_curs_add(int size, union smc_host_cursor *curs,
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
+/* add delta to an atomic counter and clamp the result to [0, max] */
+static inline void smc_atomic_add_bounded(atomic_t *val, int delta, int max)
+{
+	int old, new;
+
+	old = atomic_read(val);
+	do {
+		new = old + delta;
+		if (new > max)
+			new = max;
+		else if (new < 0)
+			new = 0;
+	} while (!atomic_try_cmpxchg(val, &old, new));
+}
+
 /* Copy cursor src into tgt */
 static inline void smc_curs_copy(union smc_host_cursor *tgt,
 				 union smc_host_cursor *src,
@@ -192,6 +219,46 @@ static inline int smc_curs_diff_large(unsigned int size,
 	return max_t(int, 0, (new->count - old->count));
 }
 
+/* Return true if @new is in [@old, @old + size]. The wrap delta is
+ * evaluated modulo 2^16, so the 0xffff -> 0x0000 rollover is handled.
+ */
+static inline bool smc_curs_valid_advance(unsigned int size,
+					  const union smc_host_cursor *old,
+					  const union smc_host_cursor *new)
+{
+	u16 wrap_delta = new->wrap - old->wrap;
+
+	if (!size || old->count >= size || new->count >= size)
+		return false;
+	if (!wrap_delta)
+		return old->count <= new->count;
+	if (wrap_delta == 1)
+		return new->count <= old->count;
+	return false;
+}
+
+/* signed distance from @old to @new; valid while the wraps are less than
+ * 32768 apart
+ */
+static inline s64 smc_curs_signed_diff(unsigned int size,
+				       const union smc_host_cursor *old,
+				       const union smc_host_cursor *new)
+{
+	return (s64)(s16)(new->wrap - old->wrap) * size +
+	       (s64)new->count - old->count;
+}
+
+/* remember the furthest producer cursor sent in the peer's RMB */
+static inline void smc_tx_prod_max_advance(struct smc_connection *conn,
+					   union smc_host_cursor *prod)
+{
+	union smc_host_cursor max;
+
+	smc_curs_copy(&max, &conn->tx_prod_max, conn);
+	if (smc_curs_valid_advance(conn->peer_rmbe_size, &max, prod))
+		smc_curs_copy(&conn->tx_prod_max, prod, conn);
+}
+
 static inline void smc_host_cursor_to_cdc(union smc_cdc_cursor *peer,
 					  union smc_host_cursor *local,
 					  union smc_host_cursor *save,
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a316420..2cf0491 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -2111,6 +2111,8 @@ create:
 #ifndef KERNEL_HAS_ATOMIC64
 	spin_lock_init(&conn->acurs_lock);
 #endif
+	conn->tx_prod_max.wrap = 0;
+	conn->tx_prod_max.count = 0;
 
 out:
 	return rc;
diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
index 0f0c6df..403d633 100644
--- a/net/smc/smc_tx.c
+++ b/net/smc/smc_tx.c
@@ -233,6 +233,13 @@ int smc_tx_sendmsg(struct smc_sock *smc, struct msghdr *msg, size_t len)
 		/* initialize variables for 1st iteration of subsequent loop */
 		/* could be just 1 byte, even after smc_tx_wait above */
 		writespace = atomic_read(&conn->sndbuf_space);
+		/* sndbuf_space can be out of range after a failover or with
+		 * SMC-D DMB merge. Bound writespace, which sizes the copy; a
+		 * negative value would become huge in the size_t min_t()
+		 * below.
+		 */
+		if (writespace < 0 || writespace > conn->sndbuf_desc->len)
+			writespace = conn->sndbuf_desc->len;
 		/* not more than what user space asked for */
 		copylen = min_t(size_t, send_remaining, writespace);
 		/* determine start of sndbuf */
@@ -350,6 +357,7 @@ static inline void smc_tx_advance_cursors(struct smc_connection *conn,
 					  size_t len)
 {
 	smc_curs_add(conn->peer_rmbe_size, prod, len);
+	smc_tx_prod_max_advance(conn, prod);
 	/* increased in recv tasklet smc_cdc_msg_rcv() */
 	smp_mb__before_atomic();
 	/* data in flight reduces usable snd_wnd */
-- 
2.50.1 (Apple Git-155)

