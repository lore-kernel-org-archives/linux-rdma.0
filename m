Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312899;
	b=Jm8fko1g28CMQVLnb0Z8liB3kXijx4rdX4646rn8FE+xjz6uZHzR8fjsQJbPquW8+/Sk
	 VCAsuufFX0IbHSuNZvtQP6g2nasj2G8iPb/9Yjkm/cK3Q9adB+HguVXrAm4LkZWKKB6gr
	 QdzpRFjCnM1p4RhkzeVCDalThlFF44Bi4ASDvlLX/cFMfhNn5Rmm6R6PJSTZ8BoVp12Sj
	 w1EQ7zrq+k1DcUwMjHxAV2xzVCh7WxzkLYYChzt+seL0efSjOq4jkaNUsTpxngCyrxlJi
	 TUPeE5XbX7qUBf9bWlJfmiB9qCBdebLB0ri7w8cKt/xcDI9k7pR/BTX7gmT96x0CFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2XZREHuM6iqKUaw7jt0P3BZiAFmxFQOhlpC/4DCdW4U=;
	b=DW3YGbj0ZdIQHN3SEc2q/TbDAZRELMC/STz0Q+ZTW8E/RBGznnR5Kbr6nXseoQ017rb8
	 NpfZU48nYgOrFK048UxcfDc0WAZDWsVdKsskuqw0E400Fj+NGLGc0SILWgxGRizvw3Csm
	 /9JZD3NQ/viYsUCDjUBSNfqnUkP5R+Af2mhggc0bRCCUprBtoaIaqqol2ulwWdWQj+GfR
	 ZbVIuwJBfHQtxISuEy21EBytAedDPJ7KY04CIN4oXL32W0f9aBOUkhPObqvdTIt1L53Av
	 jAaJ6z8rd9gr0CHY/9dGh4eCXYIXBlHhTSDPyy/qkLjea+Tz+hruG6MXFp+iPXfycjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qBPsDD6a;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7284606A31D;
	Tue, 15 Dec 2026 05:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7284606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qBPsDD6a
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UBgR3482961;
	Tue, 15 Dec 2026 05:34:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=2XZREHuM6iqKUaw7jt0P3BZiAFmxFQOhlpC/4DCdW
	4U=; b=qBPsDD6aTQAaOT6tkVJnWc7afJbAOnuVmsyt0m/mK5qRYo3V8gKHY3hku
	UqB/1BOQgZRxEVzjEgaP5ZutbdOF1o2ittfIx2ht/6VDO2U/sjkRvqytQffI8L5e
	1Dyd3aYzgIUpPqH8J2R2rAhTL85BkL7q+hBmb8Ep/lYDY4j7w48JLfu+hmoWvNd/
	3QMXPRnM1NT9AVYU8Rsz7T5VGQHvc7pJy2lUTF6AenjmcspTrzBoJGMKFWNZErdE
	6l5xYIrLQ1dY+Z2nqQj+z+HQn6jOGywAp/FJerx4nQ16nUndKb8BCONhIHH1dYgq
	jhqOFf+emi+H5ycWRBsfgWYinCK/Q==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw5psf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 05:34:41 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3JFVD1867299;
	Tue, 15 Dec 2026 05:34:40 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9yfvdx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 05:34:40 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF5Yd4V46858586
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 05:34:39 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B11C45805F;
	Tue, 15 Dec 2026 05:34:38 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E3B1B5805B;
	Tue, 15 Dec 2026 05:34:30 +0000 (GMT)
Received: from mahanta-jambigi.bl1-in.ibm.com (unknown [9.123.8.4])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 05:34:30 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Jonathan Corbet <corbet@lwn.net>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Simon Horman <horms@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        netdev@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org,
        hidayath@linux.ibm.com, pasic@linux.ibm.com,
        Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: [PATCH net-next] net/smc: make the SMC-R LLC wait timeouts configurable
Date: Tue, 15 Dec 2026 11:04:30 +0530
Message-ID: <20261215053429.28527-2-mjambigi@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b20d171 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=HUcxSkcjV_gq-zzkZAkA:9
 a=Mit8HHCnItHTwvQl:21
X-Proofpoint-ORIG-GUID: UrpfAO0DoACrqBc1lFjmm_lIzC4syZRd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMSBTYWx0ZWRfX78NLdrD8ZvM6
 Q+NyMpURVQdOW3RIDoOi/tHWC4/+Yv87YxqlPk5p1h4qS8TTRlKlfDmvYFmAumIgWO0ibwcAUjq
 GirdNavaPzcUYTRmEcBvd+3n9YWF+OQ=
X-Proofpoint-GUID: bSQpvaEXOqRRmT9XVCdmtcaqtLNnbc1b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMSBTYWx0ZWRfX2OcATdK6O1km
 9ABz5CGT4vfVnSaBi4kweMyt06drk/aF0JqCRragShKyLkZdUTnvHQIO1cjkBLIUD7TBUjbGmxx
 eMSHVO5g6fBvMCe0P5kPeQy2zk7g/sgrJN6N1/32DGSa/eHsPQtG66v6qEon38+pnXM2D48fcYi
 /6JZC838D5/Yo4BGIlT8GEt75sXdaHmZClGvZxvE1Uop2fHRu8YqCZ+jinj4Kr8Hk2n8qSegMJX
 roQ4UUOP6x9M7NZknPWffq2NKp4vDN4BJTWQus+FQGKTJwzxrn1jRgp/DHnJjDJsky/2PDJMGb3
 Q+Vok0aCi6mULV51Vhnh9bMJ2B4II8sp5Z8iXRyjlP0breMNyvVb0h+kdyhqqF333NWUC/jJohT
 DHBIaE0imPWhex4oi/WmYXGtZV6KLpj6Iq2YSx0uGRUyfkSXMmOJGKBzY0r3xuwjMBoIoUp1V1r
 CnJeox0NqHMBA3tDALw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150021

The SMC-R LLC waits are hardcoded: the CONFIRM_LINK exchange that
confirms an additional link waits 5 seconds and all other LLC exchanges
2 seconds. On a busy fabric, or when the response is delayed beyond 2
seconds (for example, by an intermediate virtualized environment), the
wait expires before the response arrives, and the caller then deletes
the link, or declines the connection and falls back to TCP.

Expose both as per-netns sysctls, keeping the current values as defaults
and allowing them to be raised to 30 seconds. The flow wait, which uses
ten times the steady-state value, is capped at 90 seconds to stay below
the default hung-task threshold; the client's first CONFIRM_LINK wait
uses twice the steady-state value. A link group samples the values when
it is created, so a change applies to link groups created afterwards;
the values are used only on SMC-R link groups. The CLC handshake runs
before the LLC exchanges, and after a failed LLC wait the server's
DECLINE is already queued when both peers use the same value, because
the client waits twice as long as the server. Log a rate-limited warning
when a wait expires, naming the link group, the expired timeout and,
when waiting for a message, the caller.

Tested on SMC-R links with the default values and with
smcr_llc_wait_time=10: a 5 second delay on the RoCE path made the SMC
connect fail at the default value, and the application fell back to TCP;
at 10 the connection was established as SMC-R. The timeout warnings were
exercised by delaying and dropping the RoCE path.

Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 Documentation/networking/smc-sysctl.rst | 21 +++++++
 include/net/netns/smc.h                 |  2 +
 net/smc/af_smc.c                        |  6 +-
 net/smc/smc_core.c                      |  2 +-
 net/smc/smc_core.h                      |  4 ++
 net/smc/smc_llc.c                       | 77 +++++++++++++++++++------
 net/smc/smc_llc.h                       |  9 ++-
 net/smc/smc_sysctl.c                    | 24 ++++++++
 net/smc/smc_sysctl.h                    |  2 +
 9 files changed, 123 insertions(+), 24 deletions(-)

diff --git a/Documentation/networking/smc-sysctl.rst b/Documentation/networking/smc-sysctl.rst
index 93cc6244f6c8..479aa7c5c60a 100644
--- a/Documentation/networking/smc-sysctl.rst
+++ b/Documentation/networking/smc-sysctl.rst
@@ -42,6 +42,27 @@ smcr_testlink_time - INTEGER
 
 	Default: 30 seconds.
 
+smcr_llc_wait_first_time - INTEGER
+	How long the CONFIRM LINK exchange that confirms an additional SMC-R
+	link waits for the peer's response over the RoCE fabric. If it
+	expires, the additional link is not established and the existing link
+	is kept. The value is in seconds and ranges from 5 to 30. A link
+	group samples the value when it is created, so a change applies to
+	link groups created afterwards. Only for SMC-R.
+
+	Default: 5 seconds.
+
+smcr_llc_wait_time - INTEGER
+	How long all other LLC exchanges on an SMC-R link wait for the peer's
+	response before the exchange is abandoned. The value is in seconds and
+	ranges from 2 to 30. The link-group flow wait uses ten times this
+	value but is capped at 90 seconds, and the client's first CONFIRM_LINK
+	wait uses twice this value. A link group samples the value when it is
+	created, so a change applies to link groups created afterwards.
+	Configure the same value on both peers. Only for SMC-R.
+
+	Default: 2 seconds.
+
 wmem - INTEGER
 	Initial size of send buffer used by SMC sockets.
 
diff --git a/include/net/netns/smc.h b/include/net/netns/smc.h
index ed24c9f638ee..c4f0445ae6ef 100644
--- a/include/net/netns/smc.h
+++ b/include/net/netns/smc.h
@@ -23,6 +23,8 @@ struct netns_smc {
 	unsigned int			sysctl_autocorking_size;
 	unsigned int			sysctl_smcr_buf_type;
 	int				sysctl_smcr_testlink_time;
+	int				sysctl_smcr_llc_wait_first_time; /* seconds */
+	int				sysctl_smcr_llc_wait_time; /* seconds */
 	int				sysctl_wmem;
 	int				sysctl_rmem;
 	int				sysctl_max_links_per_lgr;
diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a12..c25d35477229 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -626,7 +626,7 @@ static int smcr_clnt_conf_first_link(struct smc_sock *smc)
 	 * timeout by default can temporarily avoid decline messages of
 	 * both sides crossing or colliding
 	 */
-	qentry = smc_llc_wait(link->lgr, NULL, 2 * SMC_LLC_WAIT_TIME,
+	qentry = smc_llc_wait(link->lgr, NULL, 2 * link->lgr->llc_wait_time,
 			      SMC_LLC_CONFIRM_LINK);
 	if (!qentry) {
 		struct smc_clc_msg_decline dclc;
@@ -672,7 +672,7 @@ static int smcr_clnt_conf_first_link(struct smc_sock *smc)
 
 	if (link->lgr->max_links > 1) {
 		/* optional 2nd link, receive ADD LINK request from server */
-		qentry = smc_llc_wait(link->lgr, NULL, SMC_LLC_WAIT_TIME,
+		qentry = smc_llc_wait(link->lgr, NULL, link->lgr->llc_wait_time,
 				      SMC_LLC_ADD_LINK);
 		if (!qentry) {
 			struct smc_clc_msg_decline dclc;
@@ -1896,7 +1896,7 @@ static int smcr_serv_conf_first_link(struct smc_sock *smc)
 		return SMC_CLC_DECL_TIMEOUT_CL;
 
 	/* receive CONFIRM LINK response from client over the RoCE fabric */
-	qentry = smc_llc_wait(link->lgr, link, SMC_LLC_WAIT_TIME,
+	qentry = smc_llc_wait(link->lgr, link, link->lgr->llc_wait_time,
 			      SMC_LLC_CONFIRM_LINK);
 	if (!qentry) {
 		struct smc_clc_msg_decline dclc;
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..a1f5e0b5b16d 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1849,7 +1849,7 @@ static void smcr_link_down(struct smc_link *lnk)
 			wait_event_timeout(lgr->llc_flow_waiter,
 				(list_empty(&lgr->list) ||
 				 lgr->llc_flow_lcl.type == SMC_LLC_FLOW_NONE),
-				SMC_LLC_WAIT_TIME);
+				lgr->llc_wait_time);
 			down_write(&lgr->llc_conf_mutex);
 		}
 		if (!list_empty(&lgr->list)) {
diff --git a/net/smc/smc_core.h b/net/smc/smc_core.h
index bff4c9e17792..a1f2e090f7bb 100644
--- a/net/smc/smc_core.h
+++ b/net/smc/smc_core.h
@@ -359,6 +359,10 @@ struct smc_link_group {
 						/* protects llc flow */
 			int			llc_testlink_time;
 						/* link keep alive time */
+			int			llc_wait_first_time;
+						/* first-contact LLC wait, jiffies */
+			int			llc_wait_time;
+						/* steady-state LLC wait, jiffies */
 			u32			llc_termination_rsn;
 						/* rsn code for termination */
 			u8			nexthop_mac[ETH_ALEN];
diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index c9ccd8480369..05b26ef09b37 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -308,6 +308,7 @@ int smc_llc_flow_initiate(struct smc_link_group *lgr,
 			  enum smc_llc_flowtype type)
 {
 	enum smc_llc_flowtype allowed_remote = SMC_LLC_FLOW_NONE;
+	unsigned long timeout;
 	int rc;
 
 	/* all flows except confirm_rkey and delete_rkey are exclusive,
@@ -327,13 +328,22 @@ int smc_llc_flow_initiate(struct smc_link_group *lgr,
 		return 0;
 	}
 	spin_unlock_bh(&lgr->llc_flow_lock);
+	timeout = min_t(unsigned long, lgr->llc_wait_time * 10,
+			SMC_LLC_FLOW_WAIT_MAX);
 	rc = wait_event_timeout(lgr->llc_flow_waiter, (list_empty(&lgr->list) ||
 				(lgr->llc_flow_lcl.type == SMC_LLC_FLOW_NONE &&
 				 (lgr->llc_flow_rmt.type == SMC_LLC_FLOW_NONE ||
 				  lgr->llc_flow_rmt.type == allowed_remote))),
-				SMC_LLC_WAIT_TIME * 10);
-	if (!rc)
+				timeout);
+	if (!rc) {
+		pr_warn_ratelimited("smc: SMC-R lg %*phN net %llu LLC flow wait timeout: %u ms, flow %d, lcl %d, rmt %d\n",
+				    SMC_LGR_ID_SIZE, &lgr->id,
+				    lgr->net->net_cookie,
+				    jiffies_to_msecs(timeout),
+				    type, READ_ONCE(lgr->llc_flow_lcl.type),
+				    READ_ONCE(lgr->llc_flow_rmt.type));
 		return -ETIMEDOUT;
+	}
 	goto again;
 }
 
@@ -361,12 +371,23 @@ struct smc_llc_qentry *smc_llc_wait(struct smc_link_group *lgr,
 {
 	struct smc_llc_flow *flow = &lgr->llc_flow_lcl;
 	u8 rcv_msg;
+	int rc;
 
-	wait_event_timeout(lgr->llc_msg_waiter,
-			   (flow->qentry ||
-			    (lnk && !smc_link_usable(lnk)) ||
-			    list_empty(&lgr->list)),
-			   time_out);
+	rc = wait_event_timeout(lgr->llc_msg_waiter,
+				(flow->qentry ||
+				 (lnk && !smc_link_usable(lnk)) ||
+				 list_empty(&lgr->list)),
+				time_out);
+	/* the client treats a missing ADD LINK as "go with one link" */
+	if (!rc && (lgr->role != SMC_CLNT || exp_msg != SMC_LLC_ADD_LINK)) {
+		pr_warn_ratelimited("smc: SMC-R lg %*phN net %llu LLC wait timeout: %u ms, exp_msg 0x%x, flow %d, role %s, caller %pS\n",
+				    SMC_LGR_ID_SIZE, &lgr->id,
+				    lgr->net->net_cookie,
+				    jiffies_to_msecs(time_out), exp_msg,
+				    READ_ONCE(flow->type),
+				    lgr->role == SMC_CLNT ? "client" : "server",
+				    (void *)_RET_IP_);
+	}
 	if (!flow->qentry ||
 	    (lnk && !smc_link_usable(lnk)) || list_empty(&lgr->list)) {
 		smc_llc_flow_qentry_del(flow);
@@ -810,6 +831,7 @@ static int smc_llc_send_message_wait(struct smc_link *link, void *llcbuf)
 {
 	struct smc_wr_tx_pend_priv *pend;
 	struct smc_wr_buf *wr_buf;
+	u8 llc_type;
 	int rc;
 
 	if (!smc_wr_tx_link_hold(link))
@@ -818,7 +840,16 @@ static int smc_llc_send_message_wait(struct smc_link *link, void *llcbuf)
 	if (rc)
 		goto put_out;
 	memcpy(wr_buf, llcbuf, sizeof(union smc_llc_msg));
-	rc = smc_wr_tx_send_wait(link, pend, SMC_LLC_WAIT_TIME);
+	llc_type = ((union smc_llc_msg *)llcbuf)->raw.hdr.common.llc_type;
+	rc = smc_wr_tx_send_wait(link, pend, link->lgr->llc_wait_time);
+	if (rc == -ENODATA) {
+		pr_warn_ratelimited("smc: SMC-R lg %*phN net %llu LLC send completion timeout or interrupt: %u ms, type 0x%x, link id %*phN\n",
+				    SMC_LGR_ID_SIZE, &link->lgr->id,
+				    link->lgr->net->net_cookie,
+				    jiffies_to_msecs(link->lgr->llc_wait_time),
+				    llc_type,
+				    SMC_LGR_ID_SIZE, link->link_uid);
+	}
 put_out:
 	smc_wr_tx_link_put(link);
 	return rc;
@@ -922,7 +953,7 @@ static int smc_llc_cli_rkey_exchange(struct smc_link *link,
 	num_rkeys_send = lgr->conns_num;
 	buf_pos = smc_llc_get_first_rmb(lgr, &buf_lst);
 	do {
-		qentry = smc_llc_wait(lgr, NULL, SMC_LLC_WAIT_TIME,
+		qentry = smc_llc_wait(lgr, NULL, lgr->llc_wait_time,
 				      SMC_LLC_ADD_LINK_CONT);
 		if (!qentry) {
 			rc = -ETIMEDOUT;
@@ -970,7 +1001,7 @@ static int smc_llc_cli_conf_link(struct smc_link *link,
 	int rc = 0;
 
 	/* receive CONFIRM LINK request over RoCE fabric */
-	qentry = smc_llc_wait(lgr, NULL, SMC_LLC_WAIT_FIRST_TIME, 0);
+	qentry = smc_llc_wait(lgr, NULL, lgr->llc_wait_first_time, 0);
 	if (!qentry) {
 		rc = smc_llc_send_delete_link(link, link_new->link_id,
 					      SMC_LLC_REQ, false,
@@ -1333,7 +1364,7 @@ static void smc_llc_delete_asym_link(struct smc_link_group *lgr)
 		smcr_link_down_cond(lnk_new);
 		goto out_free;
 	}
-	qentry = smc_llc_wait(lgr, lnk_new, SMC_LLC_WAIT_TIME,
+	qentry = smc_llc_wait(lgr, lnk_new, lgr->llc_wait_time,
 			      SMC_LLC_DELETE_LINK);
 	if (!qentry) {
 		smcr_link_down_cond(lnk_new);
@@ -1362,7 +1393,7 @@ static int smc_llc_srv_rkey_exchange(struct smc_link *link,
 	do {
 		smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
 				      &buf_lst, &buf_pos);
-		qentry = smc_llc_wait(lgr, link, SMC_LLC_WAIT_TIME,
+		qentry = smc_llc_wait(lgr, link, lgr->llc_wait_time,
 				      SMC_LLC_ADD_LINK_CONT);
 		if (!qentry) {
 			rc = -ETIMEDOUT;
@@ -1398,7 +1429,7 @@ static int smc_llc_srv_conf_link(struct smc_link *link,
 	if (rc)
 		return -ENOLINK;
 	/* receive CONFIRM LINK response over the RoCE fabric */
-	qentry = smc_llc_wait(lgr, link, SMC_LLC_WAIT_FIRST_TIME, 0);
+	qentry = smc_llc_wait(lgr, link, lgr->llc_wait_first_time, 0);
 	if (!qentry ||
 	    qentry->msg.raw.hdr.common.llc_type != SMC_LLC_CONFIRM_LINK) {
 		/* send DELETE LINK */
@@ -1499,7 +1530,7 @@ int smc_llc_srv_add_link(struct smc_link *link,
 		goto out_err;
 	send_req_add_link_resp = false;
 	/* receive ADD LINK response over the RoCE fabric */
-	qentry = smc_llc_wait(lgr, link, SMC_LLC_WAIT_TIME, SMC_LLC_ADD_LINK);
+	qentry = smc_llc_wait(lgr, link, lgr->llc_wait_time, SMC_LLC_ADD_LINK);
 	if (!qentry) {
 		rc = -ETIMEDOUT;
 		goto out_err;
@@ -1738,7 +1769,7 @@ static void smc_llc_process_srv_delete_link(struct smc_link_group *lgr)
 		if (!smc_llc_send_message(lnk, &qentry->msg)) {
 			struct smc_llc_qentry *qentry2;
 
-			qentry2 = smc_llc_wait(lgr, lnk, SMC_LLC_WAIT_TIME,
+			qentry2 = smc_llc_wait(lgr, lnk, lgr->llc_wait_time,
 					       SMC_LLC_DELETE_LINK);
 			if (qentry2)
 				smc_llc_flow_qentry_del(&lgr->llc_flow_lcl);
@@ -2203,10 +2234,16 @@ static void smc_llc_testlink_work(struct work_struct *work)
 	smc_llc_send_test_link(link, user_data);
 	/* receive TEST LINK response over RoCE fabric */
 	rc = wait_for_completion_interruptible_timeout(&link->llc_testlink_resp,
-						       SMC_LLC_WAIT_TIME);
+						       link->lgr->llc_wait_time);
 	if (!smc_link_active(link))
 		return;		/* link state changed */
 	if (rc <= 0) {
+		pr_warn_ratelimited("smc: SMC-R lg %*phN net %llu TEST LINK %s: %u ms, link id %*phN\n",
+				    SMC_LGR_ID_SIZE, &link->lgr->id,
+				    link->lgr->net->net_cookie,
+				    rc ? "wait interrupted" : "response timeout",
+				    jiffies_to_msecs(link->lgr->llc_wait_time),
+				    SMC_LGR_ID_SIZE, link->link_uid);
 		smcr_link_down_cond_sched(link);
 		return;
 	}
@@ -2229,6 +2266,10 @@ void smc_llc_lgr_init(struct smc_link_group *lgr, struct smc_sock *smc)
 	init_waitqueue_head(&lgr->llc_msg_waiter);
 	init_rwsem(&lgr->llc_conf_mutex);
 	lgr->llc_testlink_time = READ_ONCE(net->smc.sysctl_smcr_testlink_time);
+	/* the sysctls are in seconds, the link group copies in jiffies */
+	lgr->llc_wait_first_time =
+		READ_ONCE(net->smc.sysctl_smcr_llc_wait_first_time) * HZ;
+	lgr->llc_wait_time = READ_ONCE(net->smc.sysctl_smcr_llc_wait_time) * HZ;
 	lgr->max_send_wr = (u16)(READ_ONCE(net->smc.sysctl_smcr_max_send_wr));
 	lgr->max_recv_wr = (u16)(READ_ONCE(net->smc.sysctl_smcr_max_recv_wr));
 }
@@ -2299,7 +2340,7 @@ int smc_llc_do_confirm_rkey(struct smc_link *send_link,
 	if (rc)
 		goto out;
 	/* receive CONFIRM RKEY response from server over RoCE fabric */
-	qentry = smc_llc_wait(lgr, send_link, SMC_LLC_WAIT_TIME,
+	qentry = smc_llc_wait(lgr, send_link, lgr->llc_wait_time,
 			      SMC_LLC_CONFIRM_RKEY);
 	if (!qentry || (qentry->msg.raw.hdr.flags & SMC_LLC_FLAG_RKEY_NEG))
 		rc = -EFAULT;
@@ -2326,7 +2367,7 @@ int smc_llc_do_delete_rkey(struct smc_link_group *lgr,
 	if (rc)
 		goto out;
 	/* receive DELETE RKEY response from server over RoCE fabric */
-	qentry = smc_llc_wait(lgr, send_link, SMC_LLC_WAIT_TIME,
+	qentry = smc_llc_wait(lgr, send_link, lgr->llc_wait_time,
 			      SMC_LLC_DELETE_RKEY);
 	if (!qentry || (qentry->msg.raw.hdr.flags & SMC_LLC_FLAG_RKEY_NEG))
 		rc = -EFAULT;
diff --git a/net/smc/smc_llc.h b/net/smc/smc_llc.h
index 7e7a3162c68b..99b35ea42683 100644
--- a/net/smc/smc_llc.h
+++ b/net/smc/smc_llc.h
@@ -17,8 +17,13 @@
 
 #define SMC_LLC_FLAG_RESP		0x80
 
-#define SMC_LLC_WAIT_FIRST_TIME		(5 * HZ)
-#define SMC_LLC_WAIT_TIME		(2 * HZ)
+/* LLC wait timeouts are configured per netns, in seconds */
+#define SMC_LLC_WAIT_FIRST_TIME_DEF	5
+#define SMC_LLC_WAIT_TIME_DEF		2
+#define SMC_LLC_WAIT_FIRST_TIME_MAX	30
+#define SMC_LLC_WAIT_TIME_MAX		30
+/* keep a stuck flow wait below the default hung-task threshold */
+#define SMC_LLC_FLOW_WAIT_MAX		(90 * HZ)
 #define SMC_LLC_TESTLINK_DEFAULT_TIME	(30 * HZ)
 
 enum smc_llc_reqresp {
diff --git a/net/smc/smc_sysctl.c b/net/smc/smc_sysctl.c
index f58cf256f61a..c63738a50b7d 100644
--- a/net/smc/smc_sysctl.c
+++ b/net/smc/smc_sysctl.c
@@ -33,6 +33,10 @@ static int conns_per_lgr_min = SMC_CONN_PER_LGR_MIN;
 static int conns_per_lgr_max = SMC_CONN_PER_LGR_MAX;
 static unsigned int smcr_max_wr_min = 2;
 static unsigned int smcr_max_wr_max = 2048;
+static int smc_llc_wait_first_time_min = SMC_LLC_WAIT_FIRST_TIME_DEF;
+static int smc_llc_wait_first_time_max = SMC_LLC_WAIT_FIRST_TIME_MAX;
+static int smc_llc_wait_time_min = SMC_LLC_WAIT_TIME_DEF;
+static int smc_llc_wait_time_max = SMC_LLC_WAIT_TIME_MAX;
 
 #if IS_ENABLED(CONFIG_SMC_HS_CTRL_BPF)
 static int smc_net_replace_smc_hs_ctrl(struct net *net, const char *name)
@@ -121,6 +125,24 @@ static const struct ctl_table smc_table[] = {
 		.mode		= 0644,
 		.proc_handler	= proc_dointvec_jiffies,
 	},
+	{
+		.procname	= "smcr_llc_wait_first_time",
+		.data		= &init_net.smc.sysctl_smcr_llc_wait_first_time,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= &smc_llc_wait_first_time_min,
+		.extra2		= &smc_llc_wait_first_time_max,
+	},
+	{
+		.procname	= "smcr_llc_wait_time",
+		.data		= &init_net.smc.sysctl_smcr_llc_wait_time,
+		.maxlen		= sizeof(int),
+		.mode		= 0644,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= &smc_llc_wait_time_min,
+		.extra2		= &smc_llc_wait_time_max,
+	},
 	{
 		.procname	= "wmem",
 		.data		= &init_net.smc.sysctl_wmem,
@@ -240,6 +262,8 @@ int __net_init smc_sysctl_net_init(struct net *net)
 	net->smc.sysctl_autocorking_size = SMC_AUTOCORKING_DEFAULT_SIZE;
 	net->smc.sysctl_smcr_buf_type = SMCR_PHYS_CONT_BUFS;
 	net->smc.sysctl_smcr_testlink_time = SMC_LLC_TESTLINK_DEFAULT_TIME;
+	net->smc.sysctl_smcr_llc_wait_first_time = SMC_LLC_WAIT_FIRST_TIME_DEF;
+	net->smc.sysctl_smcr_llc_wait_time = SMC_LLC_WAIT_TIME_DEF;
 	WRITE_ONCE(net->smc.sysctl_wmem, net_smc_wmem_init);
 	WRITE_ONCE(net->smc.sysctl_rmem, net_smc_rmem_init);
 	net->smc.sysctl_max_links_per_lgr = SMC_LINKS_PER_LGR_MAX_PREFER;
diff --git a/net/smc/smc_sysctl.h b/net/smc/smc_sysctl.h
index 8538915af7af..522557c5375e 100644
--- a/net/smc/smc_sysctl.h
+++ b/net/smc/smc_sysctl.h
@@ -23,6 +23,8 @@ void __net_exit smc_sysctl_net_exit(struct net *net);
 static inline int smc_sysctl_net_init(struct net *net)
 {
 	net->smc.sysctl_autocorking_size = SMC_AUTOCORKING_DEFAULT_SIZE;
+	net->smc.sysctl_smcr_llc_wait_first_time = SMC_LLC_WAIT_FIRST_TIME_DEF;
+	net->smc.sysctl_smcr_llc_wait_time = SMC_LLC_WAIT_TIME_DEF;
 	net->smc.sysctl_max_links_per_lgr = SMC_LINKS_PER_LGR_MAX_PREFER;
 	net->smc.sysctl_max_conns_per_lgr = SMC_CONN_PER_LGR_PREFER;
 	net->smc.sysctl_smcr_max_send_wr = SMCR_MAX_SEND_WR_DEF;
-- 
2.50.1 (Apple Git-155)

