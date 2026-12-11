Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992333;
	b=dG210wFw6xBL2LQhFZ8Iwrtk90ClYIgLHllb3551jR96r6Zm5xrKGIcVDUnEt7jpcLM0
	 26MZO6p+mrK6f1voSX92gbMs1Ix/gBlTWCFyjwGf001jqMu/uxGqvSC3F1MWsKL82EwxT
	 71ssFD80svJLT650mvFc+uGcFWqiMsY1AJosDSVsDFF9pu34twAtdEqDx5TwolBWfYZGr
	 xNlXfwTkqCT2Zv4o3dUw2fGgVqiyUB6sYEmRSZ20mwfJve+P68OQuXoaofqn2lUxpfIha
	 fz1WpFcnbA2iSnB2E508JPEMIGJWLY94e+G5Ll0iAm96UKCumsa5eBEnZUsK5Ku9Zaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nCj5Vyi1BRHpAc1rQ4YpulaAVXnU3LglCOljaERkQQ0=;
	b=DsK0MQzWShwepGzStyB0fdskeztzdvzJNZAIgGweznw0FLXi8NjvPXZIiijbt6puYu4h
	 ZS6mBl2q/+5Ry6JuBP+r+vhgoFnQ0Myqtyrwz24ZuvIJe4MjglU/pvuP3+w8sYO9RvvKO
	 XAAIwQuOAFX9+v6W36mQK0omMA3ZTQ2f5UKKKYCLpTz8UO/FwN4XUzpXDCKzRCoJOtYvh
	 GsKd9kn2HCL2qm6Eb0AGZCjTWUPeMhcqtPxxX94wb/llL39fMgDDScnHSSyawnH/lXisc
	 0KyKg4oCumyY/eO4VXoOoWQCiSxMGYt06V/uNJEHj1bBo37ua9/Jzs+Mh77rCueX27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HDGIhaUa;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C22F606A31A;
	Fri, 11 Dec 2026 12:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C22F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=HDGIhaUa
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90dgK926164;
	Fri, 11 Dec 2026 12:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=nCj5Vyi1BRHpAc1rQ4YpulaAVXnU3LglCOljaERkQ
	Q0=; b=HDGIhaUa6pdjGEz1pxfKd4d1NaXW1yf6fEEsGzv8up4VzZP3/YLhTEiGQ
	dQnxpzWv1BN6zdyT7qLJqExw5lB9CNegom2HP4IYy/XuoL5sJieynUtFsWWvkqau
	vbiBwdF+/AeKoxFgfM1Fv0JNigawCeY8sn3ig/cqxVrP7p8RYTyMYbtHpPYvQS/M
	DrIpEGEvZRelBYa8tLTZt8lBQqhn1gT2pGsQ7+qF4eZ/XuSOt4C5eyGvVW+85v+W
	Uol8fxU7L6nVrnQhfu/6d3uvhAlyV5tsPXWS2NS6AEPP1sky92U1jGU8ZvmVQNyB
	fjnO6Yc9DitnCNBMnrIsud4XeXwhg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78utvxc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 12:32:07 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nYwx147300;
	Fri, 11 Dec 2026 12:32:06 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxn9tr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 12:32:06 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBCW4uJ17891936
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 12:32:05 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D121A5805A;
	Fri, 11 Dec 2026 12:32:04 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F182358052;
	Fri, 11 Dec 2026 12:31:58 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.108.203])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 12:31:58 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        hidayath@linux.ibm.com, pasic@linux.ibm.com,
        Mahanta Jambigi <mjambigi@linux.ibm.com>, stable@vger.kernel.org
Subject: [PATCH net] net/smc: kill the SMC-D receive tasklet when terminating a link group
Date: Fri, 11 Dec 2026 18:01:57 +0530
Message-ID: <20261211123156.43047-2-mjambigi@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX/h1ymnY6oUER
 xEZuXoikl4eEQJZj8SK3ldEgC374mevfq4tgQ1zBHC5hQJYGodYyRuGe5rVNym8+r5CYDcWJDVS
 aaO4m3Q8kffKcwIW3itDSOOxJN5HZ8BwipBhPrLWOTTK8bGKYKuLskukAUigbX8vCwY13J04yam
 ntWOayP0PJxtUNfLuXbMCZhq2OqhsqJYG1fXNvxzDWlj8dKl6lSCAsrS0WxDsegd4ZROjVFCWG1
 5DPExHMXSbfNaiPTjNB1mFB6if7Bxto+F35Z6BQouelqfjcOeQ3etybiF0SQHYpkgzXVy/Yb34u
 1Fmen7ln5cP1WWdHkY9pHWewmGrVC+tdtRPRizz2VisFRTmMpxCk712sMqmu97SIYRgePQcrrFe
 +BP1PjXdxnXxUwbDgk43gnJVE5gEwZKI4+L86DFvYbKHdgeooEK2UlDO12VbSNceUtVFr4HIbof
 2Qq9Zl3D1/n4q0rzhEQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1bed47 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=4EU2zI419xdqVbnCCxwA:9
X-Proofpoint-GUID: _Xo_dTMWIAVqOc2LifmflUWiCIP50in-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0OSBTYWx0ZWRfX8YMZZHy0i1DH
 hamMdlEpMSkfKgvcRUf05mfjY5GBvUXZFFT6WePsxJ77Gmg/IVtao7lJ1kALjUUO20s1XIMP41a
 Zho+gq/UIhpG/kXyW59QNWTp/IxV9tM=
X-Proofpoint-ORIG-GUID: qeu7LNsZH8eVJ4BtogotVRjgS3ujOY2G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110049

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

Fixes: 61f434b0280e ("net/smc: Resolve the race between link group access and termination")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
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

