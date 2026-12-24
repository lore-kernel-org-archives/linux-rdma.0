Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096033;
	b=p3zxkoKcqFsHzBqCEcX2KusNv3oXe067EvLmtR+02/nErtrIPuNyrV8dH/Bdl3ToSHKN
	 eJLGX8ZxpJSAME+BafWcbaIqiculT+ZW+SaDCUoSDOAfz6VdncwUIO+N8zBE9sIa2oE+v
	 SuPZEOapRxb9HaKMi1T/4Q9O6jGaFErWBpMEJTYMj/clE69FTmq+MjidnMlrttHkd44AX
	 MTgJXgeMr17Ubj8KVfBjd1tte1yNE/qo7WgOakXx1vLjVC2DgidtJZ/pdDdvEnuZ0IrwW
	 1s7HyAZlx228EO4a6DV0wk8Xxvte8n7GI4XUZTFcdQcRJXfVxW9wpqFpxFAZ5DJEafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096033;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RlSnW+vqDYIf/JWd3JvyoY0W/tgfEgL4bDSwFEkfAig=;
	b=lZyO+qJ4w+sUY9PPU3kgrcsc6aEiStZ+h3oSK2xq0gxS84xDQ9HNCq7qB7hlspWSa5kC
	 kDog6RN8+NTR3ZYbYTRXuk11Wd1n4VaWDsC1RfkYKj82/MmKJ+QKlq0g4S8O7T2laPSE2
	 39pJ0sIGOIU55C7QQikmGXOT/kUpGeGaLGdH89GfuUU469Msp2SmiX4kZDjfPPgL3dHx/
	 x5NzlLgpr1D0lfGytwXwZx3GladVW1nvdgcfUl+AAZ8ivl8VATHU0Jf4sychCivL4slNL
	 iNDbLLG6K3+t92Wk3f1mlQ1wOQnh62Pw6eGc73FKWDbrkTkTHatbjy0yD2vNsxMsqxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aeTQs3DZ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BCC606A31A;
	Thu, 24 Dec 2026 07:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06BCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aeTQs3DZ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UOFS1504379;
	Thu, 24 Dec 2026 07:07:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=RlSnW+vqDYIf/JWd3
	JvyoY0W/tgfEgL4bDSwFEkfAig=; b=aeTQs3DZKca+YHRI66pPCxdNOBJW4inmu
	G30oqPo6d/6d8E26C8scjfFooNuWK1B9TV7zh0BoW5rirsiHBPYCvJ+Nfr2eWY5U
	bgvYvM+yiTgshFy5vgdFWlxk5/nrErTeccTPoCg/r28uf/Ugx3EPInMLoA1ynjMF
	GmIhMZHXYpcXsjSRc8+TahkBz/ph1g64EfHqd3iYbhAER2ESNL6FCrK4B1SRGPKF
	21qwOzcizEtS/mi3i9Yze0C1BVBrWQpS0HPPZae+un8rrGNnxh8hJulMwMSPVZbf
	CXxmalfzu2PIQadMXw3OYJCGf0UI2suCMTfiFQQioEIQJTMmDawpg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf2d01-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:07:05 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YSvs2264522;
	Thu, 24 Dec 2026 07:07:05 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vmkeg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:07:05 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO773o959113782
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 07:07:03 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4208958059;
	Thu, 24 Dec 2026 07:07:03 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 93E445805E;
	Thu, 24 Dec 2026 07:06:56 +0000 (GMT)
Received: from mahanta-jambigi.ibm.com (unknown [9.43.108.104])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 07:06:56 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, mjambigi@linux.ibm.com,
        stable@vger.kernel.org
Subject: [PATCH net 2/4] net/smc: validate the peer producer cursor and receive length
Date: Thu, 24 Dec 2026 12:36:25 +0530
Message-ID: <20261224070622.31858-8-mjambigi@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXyvOWqySLDZbv
 LsG9HUioYx/0zqyVsvl8QeV1ktDyf7SskVINb6QjOSsxWsO0GNOQATWqHkNmQwnPTkpBNEh5YgB
 2O6J/bR4DPDoTOA5R8DS1XLgQN8jMzmH+B9Wf4bwDvSj8jxHKEqUP1V0IyjhsrYZt5Ajha2f/JA
 8yipHpC3ckIqPeCcY9KYQPMa69LOLAajM0YrkT2X8ELbaIXta5c2WjizqIGjJPHLe0fhhKJlUBD
 yWx3DoPC0W6XOpj8FPq7CAe8KaZmwG8bgHpYehPkPDXsEFJagfp8aJXnn6KwzmmdlnR83xzIZR2
 FxVqB7ktT/tzvwklSzQtHOg6MY0AGvMn8+V16RIz3lJ/j5RMYBHUglrk1Sr9N37thjhrM2aSLGP
 +xDlD/aJIiO4hX165qvqNuSI89ao1Wmve0eIa1TDaWeYLcw9vns9KyzFSH/ysvbW/i753mtfJua
 Av25YLPuufhvwXbJ1Ww==
X-Proofpoint-ORIG-GUID: yrJ4ABPm7v_SbWyvZ1UbIkelNKfSdnde
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2cc49a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=WaCHwfkOcYxAGZcmG9QA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX29L2eejbTmOy
 DPNrXVuJbmVXn0AhprshMadkEs8ASJtelFC4Uu/7pLO9CthPOhUgaWs0gt3wvG9x9sEyePQ8U3m
 6DhZmkmyowusXbd3w9ck0RYVi4nSQ38=
X-Proofpoint-GUID: tg5NmvPqZiFqr2-kCC3V6NJlQ2g5_uf-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

The peer producer cursor describes data written into our receive buffer.
It is committed to local_rx_ctrl.prod without a range or wrap check on
SMC-D, and SMC-R only rejects some backward values. It is then used as
an index into the remote memory buffer (RMB) for urgent data and to
derive bytes_to_rcv, so a forged cursor can read past the RMB and make
recv() or splice() copy data from outside it.

Validate the producer cursor before committing it. The new cursor must
be a valid forward advance from the previous one and must not be more
than one RMB ahead of our consumer cursor. Bound bytes_to_rcv by the RMB
length. Ignore an SMC-R producer rewind within one RMB, but reject other
backward or out-of-range producer cursors; this also keeps the
urgent-byte index inside the RMB.

Found by manual code audit and validated with cursor and RDMA arithmetic
models; no kernel selftest exercises this path. The series builds with
W=1. Runtime testing covered SMC-D and SMC-R network transfers, SMC-D
loopback, and SMC-R loopback, all with zero retransmits. SMC-D DMB
no-copy and SMC-R link failover were not exercised.

Fixes: de8474eb9d50 ("net/smc: urgent data support")
Fixes: 952310ccf2d8 ("smc: receive data from RMBE")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 net/smc/smc_cdc.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 69900ea..e7c32ce 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -347,14 +347,31 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 	smc_curs_copy(&prod_old, &conn->local_rx_ctrl.prod, conn);
 	smc_curs_copy(&cons_old, &conn->local_rx_ctrl.cons, conn);
 
-	/* Decode into a temporary message and validate the consumer cursor
-	 * before committing anything to the connection.
+	/* Decode into a temporary message and validate both cursors before
+	 * committing anything to the connection.
 	 */
 	rx_ctrl = conn->local_rx_ctrl;
 	smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
 	smc_curs_copy(&rx_ctrl.cons, &cons_old, conn);
 	smc_cdc_msg_to_host(&rx_ctrl, cdc, conn);
 
+	/* The producer cursor indexes our RMB.  On SMC-R a peer may
+	 * rewind its producer cursor to the confirmed cursor when it
+	 * switches links. Such a rewind is not new data: keep the current
+	 * cursor and wait for the retransmission to catch up.
+	 */
+	if (!smc_curs_valid_advance(conn->rmb_desc->len, &prod_old,
+				    &rx_ctrl.prod)) {
+		if (conn->lgr->is_smcd ||
+		    !smc_curs_valid_advance(conn->rmb_desc->len,
+					    &rx_ctrl.prod, &prod_old))
+			goto out_abort;
+		smc_curs_copy(&rx_ctrl.prod, &prod_old, conn);
+	}
+	if (!smc_curs_valid_advance(conn->rmb_desc->len,
+				    &conn->local_tx_ctrl.cons, &rx_ctrl.prod))
+		goto out_abort;
+
 	/* The consumer cursor indexes the peer's RMB. peer_rmbe_size is
 	 * zero until the handshake has saved the peer information.
 	 */
@@ -519,8 +536,8 @@ static void smc_cdc_msg_recv_action(struct smc_sock *smc,
 			smc_cdc_handle_urg_data_arrival(smc, &diff_prod);
 		/* bytes_to_rcv is decreased in smc_recvmsg */
 		smp_mb__before_atomic();
-		atomic_add(diff_prod, &conn->bytes_to_rcv);
-		/* guarantee 0 <= bytes_to_rcv <= rmb_desc->len */
+		smc_atomic_add_bounded(&conn->bytes_to_rcv, diff_prod,
+				       conn->rmb_desc->len);
 		smp_mb__after_atomic();
 		smc->sk.sk_data_ready(&smc->sk);
 	} else {
-- 
2.50.1 (Apple Git-155)

