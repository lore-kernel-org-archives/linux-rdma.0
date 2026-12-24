Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096040;
	b=Qx/dZ6LhdAXeaNcISPLEV7+nqYDIuqqHaUox4gO0xL9aeUy4FECW9JG0REOm/4kcB5VF
	 vw8+Yc/NyEobsPpGPnHRGuNQKzKLgIKMNVpdH1frI8ChZTjzg1bRE9tD8fl6nrO45YsJQ
	 /NG/zPj2yQyTMzmi7Oee3CTgt2MkEgv7JQvwFgCj/5BT5n9uFdAYnSED7QvMDdCE2saBt
	 nqwD8MUlLms8PvZsV3PnhMJg9+UzatcD2z9LWP0qJ1u1yN46DprxqQZOcxdOOab9TmJs1
	 Xirg/xTR/zaqH3BLzFKgw6FV610yPf/jL66x8fk9+qhIPwP6lHoUBCOToF0K0fXiQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SFY4OqXFvJ21mAvTubRtrZgbSbhT2N1ogEtcIQmBAls=;
	b=Yo5jm1aeonDZNUMIWkKyPexwMFAqQ7hA9LALD5bSjXEMk0C9ktTJfTP7hgfzdF3Tqp1A
	 Sym92wWxbnAbkjs4FFFIS3e1ZhZ4R9a2+DdfQ0O0AJFSWLziiYDEeBX5Q7QwzQE9Jb/H8
	 QVwd/b5l0bWKZ5P/FQrwSX1dPXHgJAEW31+rM1Zg2hfJFVUH5qeOc2wjP84ABJpv1tnIM
	 r3vjIfrSBQ252JwjH1LzQX19d7Z/nPOFnSJQrFGVb5hBNS9KA0nSxDkGG6M1zepnCALHi
	 mnP1q+hfT66tCQJshwgRCmgYZ2yNZggyH01kQLdZK1d1S7NRv6seg/4L9HAyS1fOMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KGPkzyoc;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E884F606A334;
	Thu, 24 Dec 2026 07:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E884F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KGPkzyoc
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UQpG1442027;
	Thu, 24 Dec 2026 07:07:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=SFY4OqXFvJ21mAvTu
	bRtrZgbSbhT2N1ogEtcIQmBAls=; b=KGPkzyoclLUNBMjI3d2CfDFWm8asfLBY4
	FMPydMMf87TtEclSfVC3KcbX5L4r18qxx6vW/hvXKNqr9mj45ak2AbwkHiUcIzA4
	UQ4J8k5YofmvDIgEC9U0vnrsGbnjJvWCAgusL/GOja/1dZv4qA7I2tBv5U0puIyG
	swZxdVbTqXHHIpDThdCp1DlHzbZ++lCG+Bc+iP6Khx4/W3NWqwkxis3Qtg8USQG6
	kY+P/9IqYaAiuV4eM/+LhT0y9izYYOWUOa7c7a2owUiXBeivSKIL0JiKmcXv9WZr
	oYajObkhf4BV1BHvJiqeNmJvefeuzL4eeSHOIBmenr9SPlXotTe6g==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefsrqr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:07:13 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YQvB3263903;
	Thu, 24 Dec 2026 07:07:12 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtpenw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:07:12 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO77BmM22676140
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 07:07:11 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6FF575805F;
	Thu, 24 Dec 2026 07:07:11 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EF67A5806A;
	Thu, 24 Dec 2026 07:07:04 +0000 (GMT)
Received: from mahanta-jambigi.ibm.com (unknown [9.43.108.104])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 07:07:04 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, mjambigi@linux.ibm.com,
        stable@vger.kernel.org
Subject: [PATCH net 3/4] net/smc: keep RDMA writes inside the send buffer and peer RMBE
Date: Thu, 24 Dec 2026 12:36:26 +0530
Message-ID: <20261224070622.31858-9-mjambigi@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2cc4a2 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=HmDMBYV2M1yRZFAUT6YA:9
X-Proofpoint-ORIG-GUID: DRL7Sf_elCJ_qXS4-oStM2mxZrD1LGO9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX4ZwhztN03aPa
 a1Ra17iPlvcIbpOsZ2xrZSyqYEfiLLp3u7F9bWKt6MwEZThB/y/E78J+rC5VmmiU2k66wnmcIwO
 F/0Bl+ABSNIdHOESHEpw1lbG6Fe67yx93e0RoP8HSLJAt5LZG7GkNNeltYRjXkA10gPmbR1KLWS
 eBGm+Dfjvp3OwObwSJP5EMxUxkg43f5IO4bHeDn3hEy3wwYdcr4WhR1+CK5KU3sb235wso8vo0O
 MP+ZAy12k9t54+zUiVGI8rK13jCocKV+ldZyBjx7e8n7MHToPI4DoB4WYRgid6wpzL5bN1VRtUu
 igkYovTzlsPPP0o3mumdqUQCqAIrgJyc/4YzcSdp+WwG+K9SQQIE2w+ahDqEtEo48qI0o2O5O8J
 omFWi7CuLu5ZqBXOuLqyh7cb2nNYSW6rFigZXZUTZ3o2zKdNHhb4ZPs19jSKXcLQsx4QG9eqslM
 H0YkclLBQwXvid68mFw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX/F4cS3l7C93d
 0G+imwovKsAEjXQ57pez5GQf8LF+FNsNeKiinOZeAeC28kmWV9d5j+WbTa0ZAMXYAm3gPxiuI9z
 ogP59IWMYsGxvwk6pMinZQx+ydUtiWI=
X-Proofpoint-GUID: aqPHCCU8YC_mbFOCOhGyMlwAE-JNc7hy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

The RDMA write path must not rely on cursor wraps alone to keep writes
inside the negotiated buffers. In smcr_tx_rdma_writes(), the first
source SGE of the second destination chunk is sized from the send cursor
as it was before the first chunk, so that SGE can run past the send
buffer. smc_tx_rdma_writes() also takes the write length from
peer_rmbe_space and uses the cursor wraps to decide chunking; a forged
or post-failover consumer cursor can make a single chunk extend past the
peer's remote memory buffer element (RMBE).

Size the second chunk's source from the running offset, write at most
one RMBE per call, and end the first destination chunk at the RMBE
boundary regardless of the wraps.

Found by manual code audit and validated with cursor and RDMA arithmetic
models; no kernel selftest exercises this path. The series builds with
W=1. Runtime testing covered SMC-D and SMC-R network transfers, SMC-D
loopback, and SMC-R loopback, all with zero retransmits. SMC-D DMB
no-copy and SMC-R link failover were not exercised.

Fixes: e6727f39004b ("smc: send data (through RDMA)")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 net/smc/smc_tx.c | 35 +++++++++++++----------------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/net/smc/smc_tx.c b/net/smc/smc_tx.c
index 403d633..9e1ef71 100644
--- a/net/smc/smc_tx.c
+++ b/net/smc/smc_tx.c
@@ -379,7 +379,6 @@ static int smcr_tx_rdma_writes(struct smc_connection *conn, size_t len,
 		sg_dma_address(conn->sndbuf_desc->sgt[link->link_idx].sgl);
 	u64 virt_addr = (uintptr_t)conn->sndbuf_desc->cpu_addr;
 	int src_len_sum = src_len, dst_len_sum = dst_len;
-	int sent_count = src_off;
 	int srcchunk, dstchunk;
 	int num_sges;
 	int rc;
@@ -425,8 +424,7 @@ static int smcr_tx_rdma_writes(struct smc_connection *conn, size_t len,
 		dst_off = 0; /* modulo offset in RMBE ring buffer */
 		dst_len = len - dst_len; /* remainder */
 		dst_len_sum += dst_len;
-		src_len = min_t(int, dst_len, conn->sndbuf_desc->len -
-				sent_count);
+		src_len = min_t(int, dst_len, conn->sndbuf_desc->len - src_off);
 		src_len_sum = src_len;
 	}
 	return 0;
@@ -482,7 +480,7 @@ static int smc_tx_rdma_writes(struct smc_connection *conn,
 			      struct smc_rdma_wr *wr_rdma_buf)
 {
 	size_t len, src_len, dst_off, dst_len; /* current chunk values */
-	union smc_host_cursor sent, prep, prod, cons;
+	union smc_host_cursor sent, prep, prod;
 	struct smc_cdc_producer_flags *pflags;
 	int to_send, rmbespace;
 	int rc;
@@ -505,31 +503,24 @@ static int smc_tx_rdma_writes(struct smc_connection *conn,
 		return 0;
 	}
 	smc_curs_copy(&prod, &conn->local_tx_ctrl.prod, conn);
-	smc_curs_copy(&cons, &conn->local_rx_ctrl.cons, conn);
 
 	/* if usable snd_wnd closes ask peer to advertise once it opens again */
 	pflags = &conn->local_tx_ctrl.prod_flags;
 	pflags->write_blocked = (to_send >= rmbespace);
-	/* cf. usable snd_wnd */
-	len = min(to_send, rmbespace);
+	/* cf. usable snd_wnd. The window follows the peer's consumer cursor,
+	 * which comes off the wire: write at most one RMBE per call.
+	 */
+	len = min_t(size_t, to_send, rmbespace);
+	len = min_t(size_t, len, conn->peer_rmbe_size);
 
 	/* initialize variables for first iteration of subsequent nested loop */
 	dst_off = prod.count;
-	if (prod.wrap == cons.wrap) {
-		/* the filled destination area is unwrapped,
-		 * hence the available free destination space is wrapped
-		 * and we need 2 destination chunks of sum len; start with 1st
-		 * which is limited by what's available in sndbuf
-		 */
-		dst_len = min_t(size_t,
-				conn->peer_rmbe_size - prod.count, len);
-	} else {
-		/* the filled destination area is wrapped,
-		 * hence the available free destination space is unwrapped
-		 * and we need a single destination chunk of entire len
-		 */
-		dst_len = len;
-	}
+	/* at most 2 destination chunks of sum len; the 1st ends no later than
+	 * the peer's RMBE. The cursor wraps do not decide that: the peer's
+	 * cursor comes off the wire, and after a link failover prod can be
+	 * behind it.
+	 */
+	dst_len = min_t(size_t, conn->peer_rmbe_size - prod.count, len);
 	/* dst_len determines the maximum src_len */
 	if (sent.count + dst_len <= conn->sndbuf_desc->len) {
 		/* unwrapped src case: single chunk of entire dst_len */
-- 
2.50.1 (Apple Git-155)

