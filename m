Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234800;
	b=SWtsLOk0ip3IMECN9h0W71DZYVeNYDZv+cxi0KeiODgapFJBGfHpboCCzps/Yw2+PY0V
	 5wh10VMsUgzxc18pp7gvXk5ZY0gZKuRQ2dFEXVOl/d72GYlPCpd+Ud2iT+Me6kloiao5x
	 QahCuOTf53/V2CgK+VRUcuWMKVd1hJ+DLtM9f/QrcCSFEkd1dV8QwdJX+Je+0KxHHTdYO
	 T561gp11lMpCXDKJEgA+L0IOqzc+bv5i7gT2nMRxXCdnFco8PHsjax9ur1LgC5gukw0ev
	 yVDhY30MGdSOwqlR/eLPGXEAzHKXD9eBYWOK5usk74GqMcL/S5tOH1DqCAU9Yl47soA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpWMQZDrEd6XzpRNwpXBUtf5+VJQoIJnz5f0GX6NkRI=;
	b=vFVT37BM9WPbLkbFalyDe3SQRRi9hQUi/M8Mccbkfd1l6Bn9zibAsEmlDXk2ODti/TpC
	 1pukpys6ttEBrqaYhXhqYQ2fcsp3xnlDCXjTCOY2M7lpdzHR+JiSTNVeDtFzcqhrphiDV
	 otvlFB7JZX06ZaLUfJkLf6rX+2oZ5bXBPtkrz1PPu12SW5wiSev0xQEKcHL1MKo+Ulvfm
	 CXl1fHwihEw6uIzpKKaQ7bp51x5kMpla9Yt8tPCk+u4bHsuoqhk2TEsv1WvkoryuoptLs
	 jkgqzipHKzBvhKrXbHIRd/t8b3juL7NRQatvChsTkr/+ErT8yRl170ptYV8nciqQPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EhjhbEm0;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8E8606A329;
	Mon, 14 Dec 2026 07:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8E8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EhjhbEm0
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UReu1042519;
	Mon, 14 Dec 2026 07:53:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=hpWMQZDrEd6XzpRNwpXBUtf5+VJQoIJnz5f0GX6Nk
	RI=; b=EhjhbEm0pirAnGwrWNkRd9Z7tUFFNghdNtQo/KeoXdAQr665C9z5/0dwh
	tiyYtxX0rsCfAQsWYUGzV+edzE09YnLRLayPRlfu44B28T+8ByLBfakD0ZtY5Xr1
	BiVmoxa2lONVacLtpYehk75ogejHsRvZQhIIlOdOboEr2jjQvQL06/XNaJxDQl3z
	eI1sdp7+O61wcCvniCWYzUeir8NTXDZk/VB7xMVqs2Bb/744mV5yZKWQGkPI3k0Q
	O9ixiORA7ScmNfjXc6n6GUuORb5KGQ4lttnrF8lVS+GvnS61ZRTSgFmjmRp813Qn
	bHRHAcBHrE06cJOgXGDhw8Ic1Sd9A==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpcjyr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 07:53:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YGva569211;
	Mon, 14 Dec 2026 07:53:14 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ybsdh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 07:53:14 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE7rBTk3343196
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 07:53:11 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7B03E58051;
	Mon, 14 Dec 2026 07:53:11 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E0CC25805C;
	Mon, 14 Dec 2026 07:53:04 +0000 (GMT)
Received: from dhcp-9-123-8-4.bl1-in.ibm.com (unknown [9.123.8.4])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 07:53:04 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>,
        Karsten Graul <kgraul@linux.ibm.com>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        hidayath@linux.ibm.com, pasic@linux.ibm.com,
        Mahanta Jambigi <mjambigi@linux.ibm.com>, stable@vger.kernel.org
Subject: [PATCH net v2] net/smc: kill the SMC-D receive tasklet when terminating a link group
Date: Mon, 14 Dec 2026 13:23:04 +0530
Message-ID: <20261214075303.39352-2-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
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
X-Proofpoint-GUID: HpwDXRp3DS46DIFTsRexR_Pk2TAu83aP
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fa06b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=4EU2zI419xdqVbnCCxwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOSBTYWx0ZWRfX40+Cvq4IIKDg
 TgWSEOH6KM/wJGoH8bd+19fNre6TQr/mEydPZkE2VoxknWqLj8JCJBK4b5hX8s8PtEzs4R6jm2g
 K+EIsAZDO6neOKemS0eQELGxt4IyWo0=
X-Proofpoint-ORIG-GUID: 0LmoSITbG4RsEAXEtpnUkaUhrtR4ZqN4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOSBTYWx0ZWRfX37lmkSlulFWl
 nUxer/VzUGR/PAdkTwdMW80FRnb0eNKjQjc3x5MN1B7jEnIlmEsqanL7j+UGvCg+JkLN+eCA8J+
 4GEuKQOroLYl+/bbu5zALAk8NCIg1LlbFHXKRCtrNOsI6EwWhvdZevidt8z43eD+m9uFAHBhi/V
 C0aykBTXJtVU6LbPvtiNw7O2zHg3SZuXHkeF1t7PNp370HSkFYARusElAKO9rbXjdM44w3sTj0g
 VL4oVdWkQaK3raFKAwXxoX8RXABdcibAk6ggd2vQGdiyy127DRy6mOdwpxlnFE/iAYTLolVpn1X
 cBspW4Z1d6IIpZltVL5ZsgB2zdaFiRkCzCOi1S0lStP8k0LhnH1GJzCtVPoluCVGrS1pe+btl1e
 Y+3AbEUoT13fGIeO7HgNkt88g017OqvYxmlIiq2azZAi9CQ+s2dIFvYdsQVn0X0it7pla0Q2h+Z
 5FIti6paKN8TvsAaFzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140029

smc_conn_kill() waits for the SMC-D receive tasklet with
tasklet_unlock_wait() when a link group is terminated immediately, for
example when an ISM device is removed. That only waits for a running
tasklet and leaves a scheduled one pending. The connection is then
unregistered, which clears alert_token_local, so the later
smc_conn_free() on socket release skips tasklet_kill(). If the pending
tasklet runs after the socket has been released, it reads conn->killed
from freed memory.

Use tasklet_kill() for the immediate termination as well. It runs in
process context under the socket lock, and a tasklet that has not
started yet returns immediately because conn->killed is already set. The
soft flag selected only between the two tasklet calls, so drop it.

Found by manual code inspection, not from a reported crash. The race was
not reproduced at runtime and no selftest covers it.

Fixes: 5421ec281df9 ("net/smc: abnormal termination of SMCD link groups")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
Changes in v2:
- Point Fixes: at 5421ec281df9, which introduced the
  tasklet_unlock_wait() path, instead of 61f434b0280e.

 net/smc/smc_core.c | 28 +++++++++++-----------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c..9d880c53c 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -51,7 +51,7 @@ static DECLARE_WAIT_QUEUE_HEAD(lgrs_deleted);
 
 static void smc_buf_free(struct smc_link_group *lgr, bool is_rmb,
 			 struct smc_buf_desc *buf_desc);
-static void __smc_lgr_terminate(struct smc_link_group *lgr, bool soft);
+static void __smc_lgr_terminate(struct smc_link_group *lgr);
 
 static void smc_link_down_work(struct work_struct *work);
 
@@ -712,7 +712,7 @@ void smc_lgr_cleanup_early(struct smc_link_group *lgr)
 {
 	if (!smc_lgr_claim(lgr))
 		return;	/* another context owns the termination */
-	__smc_lgr_terminate(lgr, true);
+	__smc_lgr_terminate(lgr);
 }
 
 static void smcr_lgr_link_deactivate_all(struct smc_link_group *lgr)
@@ -772,7 +772,7 @@ static void smc_lgr_terminate_work(struct work_struct *work)
 	struct smc_link_group *lgr = container_of(work, struct smc_link_group,
 						  terminate_work);
 
-	__smc_lgr_terminate(lgr, true);
+	__smc_lgr_terminate(lgr);
 }
 
 /* return next unique link id for the lgr */
@@ -1537,7 +1537,7 @@ static void smc_sk_wake_ups(struct smc_sock *smc)
 }
 
 /* kill a connection */
-static void smc_conn_kill(struct smc_connection *conn, bool soft)
+static void smc_conn_kill(struct smc_connection *conn)
 {
 	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 
@@ -1559,10 +1559,7 @@ static void smc_conn_kill(struct smc_connection *conn, bool soft)
 	smc_sk_wake_ups(smc);
 	if (conn->lgr->is_smcd) {
 		smc_ism_unset_conn(conn);
-		if (soft)
-			tasklet_kill(&conn->rx_tsklet);
-		else
-			tasklet_unlock_wait(&conn->rx_tsklet);
+		tasklet_kill(&conn->rx_tsklet);
 		if (smc_ism_support_dmb_nocopy(conn->lgr->smcd)) {
 			smc->sk.sk_prot->unhash(&smc->sk);
 			smcd_buf_detach(conn);
@@ -1588,11 +1585,8 @@ static void smc_lgr_cleanup(struct smc_link_group *lgr)
 	}
 }
 
-/* terminate link group
- * @soft: true if link group shutdown can take its time
- *	  false if immediate link group shutdown is required
- */
-static void __smc_lgr_terminate(struct smc_link_group *lgr, bool soft)
+/* terminate link group */
+static void __smc_lgr_terminate(struct smc_link_group *lgr)
 {
 	struct smc_connection *conn;
 	struct smc_sock *smc;
@@ -1625,7 +1619,7 @@ static void __smc_lgr_terminate(struct smc_link_group *lgr, bool soft)
 		 * link group by a retried handshake in the meantime.
 		 */
 		if (conn->lgr == lgr)
-			smc_conn_kill(conn, soft);
+			smc_conn_kill(conn);
 		release_sock(&smc->sk);
 		sock_put(&smc->sk); /* sock_hold above */
 		read_lock_bh(&lgr->conns_lock);
@@ -1688,7 +1682,7 @@ void smc_smcd_terminate_all(struct smcd_dev *smcd)
 
 	list_for_each_entry_safe(lgr, lg, &lgr_free_list, list) {
 		list_del_init(&lgr->list);
-		__smc_lgr_terminate(lgr, false);
+		__smc_lgr_terminate(lgr);
 	}
 
 	if (atomic_read(&smcd->lgr_cnt))
@@ -1723,7 +1717,7 @@ void smc_smcr_terminate_all(struct smc_ib_device *smcibdev)
 	list_for_each_entry_safe(lgr, lg, &lgr_free_list, list) {
 		list_del_init(&lgr->list);
 		smc_llc_set_termination_rsn(lgr, SMC_LLC_DEL_OP_INIT_TERM);
-		__smc_lgr_terminate(lgr, false);
+		__smc_lgr_terminate(lgr);
 	}
 
 	if (smcibdev) {
@@ -1788,7 +1782,7 @@ static void smc_conn_abort_work(struct work_struct *work)
 	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 
 	lock_sock(&smc->sk);
-	smc_conn_kill(conn, true);
+	smc_conn_kill(conn);
 	release_sock(&smc->sk);
 	sock_put(&smc->sk); /* sock_hold done by schedulers of abort_work */
 }
-- 
2.50.1 (Apple Git-155)

