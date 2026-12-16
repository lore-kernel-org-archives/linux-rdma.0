Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402764;
	b=0LPcCJFT1cns2zbGIIos+H50m5I0d0yCJvmavq7IYu+NKFPDLX3S7srykmdwR/VOcPei
	 xQ+KNiUdBIfopA9rmyo8mZjxcWJLPjnSfuepsyS1iuyvGXLO6VWTs59uQUdzKJylW1gfU
	 hcmNoMuDRIiRWtaAvQKfnuY1KWeJbDNV+8KtklPyzN+zBf8q1u0EV+DjCr8two5kU5Tsw
	 5B+cXLjjNJaHyiKDm0MQv68cnVHdZ4e+rmhij3oToFfwXmcsa/EVNmetqNk6d5FIKINqB
	 QjtyXUp9f8CXB9zM4ZubYFb5sYsUfCy+JYG6GtIi4H9jxoVW4f+pLvxI1u9pR4a2DLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JrUntNEKgbAHzDKFhiUpQz8acx77mWHs+wwSmT6Ie4k=;
	b=DMW4w+hzG6bk/Jyuf0glFT60QyKUaqTuand6mh4twDVq2UERaU3hEy6/r2fAFFRRL+F0
	 uEy8MJ+3DXO3cShk2yDg9Q2jmt51stAyt+gF0jsFp/heL9cBlcxngJBGEORiIUJtt8avi
	 ffXgK3AJtrM3iS+CFMYiazr4KpWMAJRQh1UVKBg81NloYem5ExgbmQM7Rt1ePPPB/Q4O8
	 nTdEzRT9blNR+fhHvUyX5z3xuwFdDyxzEN+y7kEOgu4W2msZrg/ainrJEGspvqokWSUD2
	 j5T0H9fZGBQyjvvZoITsuHtvO8eH0k/Uj0bagLovViYyJ5nYEgAE0vazJRb73JRDqlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZnnCxdqT;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89DB606A31D;
	Wed, 16 Dec 2026 06:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZnnCxdqT
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20HnO2335126;
	Wed, 16 Dec 2026 06:32:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=JrUntNEKgbAHzDKFhiUpQz8acx77mWHs+wwSmT6Ie
	4k=; b=ZnnCxdqTl07mJhna18HWg0HommBbtCloRGFrdQxqnuowB+29Opd7JjEsp
	U5IIeJNBTAVgibqYchPHDqKLetJBlE/0mPJ54By64cIUQlvcazsENyJyTSKYedzE
	swdd+9JgkiseRnJWzp/j9ZudR6TkoIIND7RVYRX6Wwfn1hFpEoSnCC59H8AqVjbB
	alms5GOeG95YkN3a54hf8QW2q6kKIv9vX9lqLr8hXUvnrEu4huO2L/EF7RgLe80Z
	6V6hG2R+/AkD/Zm1b3Gulf0PuEc0rgBxWvVta0qDMzBt0Arsj4hXOOg6AxC7y5rM
	0WVeffBQe4cG1mCqOILnS95qrgFMg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwceyb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:32:41 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1nHXG3384170;
	Wed, 16 Dec 2026 06:32:40 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725ugsu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:32:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG6WeOt1901374
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 06:32:40 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 162CE58062;
	Wed, 16 Dec 2026 06:32:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CAA785805C;
	Wed, 16 Dec 2026 06:32:37 +0000 (GMT)
Received: from mahanta-jambigi.bl1-in.ibm.com (unknown [9.123.8.4])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 06:32:37 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>,
        stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/counter: fix a double unbind of a QP counter
Date: Wed, 16 Dec 2026 12:02:37 +0530
Message-ID: <20261216063236.83899-2-mjambigi@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b223089 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=rIaC9Y5bdmYudQhY2XYA:9
X-Proofpoint-ORIG-GUID: 5OZNZ3ypjm1vwi12sMVemQdcfAyo_lVw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNSBTYWx0ZWRfX5qtRMPRW/PdC
 5vA6RVlOggIMno1LBtfTe84pI2NkTndNaXCuRR/OwyIK0mAJQkxGXE0qezFk3sfQ4vre5fAWMAw
 hhsGNWyC4+wctqh11tk4B6tgxGLBSEs=
X-Proofpoint-GUID: 5OZNZ3ypjm1vwi12sMVemQdcfAyo_lVw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNSBTYWx0ZWRfX64WYNDaE0a8w
 2A3uf8/Zst8hHLCsH5BKOgllHk/q6z2E2xnp+P3ouOsZyBTVYHURErcFTCD2wwqUKYEyEOx2C3s
 yMzxyW9rJZaD8PP7UVciKXOeg0V1K/IBrFoHdSKK5XDchZrSBKtNYf0LOReEUjNeg10RlnhRDph
 VRRpfEGFdkEk7Lw5f+SW/3Ii3QMeZDERatoUeOVXBMoNFAI78+DK/Y6FaaC5H47rNd7UaX7whuf
 jp5NeKay0GUF75QijpLmnryPowDWjD9Zdkj6/ca+eSo/1EYSPI+XKhvzo6K8IlanIZj1XUh2qnl
 StFCTks7jF06L3QggiqcYaBTOTq/wPALF7q4+h4WujFa1ooWCnwBgU64+EC4eeQLJunWCs1wjo0
 INu3uevD4N3cTOOTLJ1nebKlQsWpZjVn3JuUu+l7vm6EcTr4q4QTAXhC9kmBd+qzIcYej9Ev9b8
 cxlepsMpqfwKqKVaJyw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160025

Two STAT_DEL requests for the same QP can both pass the qp->counter
check in rdma_counter_unbind_qpn() before either clears it. Both then
run the driver unbind and drop the binding reference, so the first
request frees the counter and the second put hits the freed memory. The
loser can also re-read qp->counter as NULL in __rdma_counter_unbind_qp()
and dereference it.

Look the counter up by id, compare it to qp->counter instead of
dereferencing qp->counter, and revalidate the binding under
counter->lock before running the driver unbind. Only the request that
still owns the binding drops the reference.

Found by code inspection; confirmed with two concurrent STAT_DEL
requests on mlx5, which trigger a refcount_t underflow in
rdma_counter_unbind_qp(). With the change the losing request gets
-EINVAL and the counter is freed once.

Fixes: 1bd8e0a9d0fd ("RDMA/counter: Allow manual mode configuration support")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 drivers/infiniband/core/counters.c | 34 ++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/core/counters.c b/drivers/infiniband/core/counters.c
index a2c85840c501..aa4a949a5a13 100644
--- a/drivers/infiniband/core/counters.c
+++ b/drivers/infiniband/core/counters.c
@@ -254,16 +254,27 @@ static bool auto_mode_match(struct ib_qp *qp, struct rdma_counter *counter,
 	return match;
 }
 
-static int __rdma_counter_unbind_qp(struct ib_qp *qp, u32 port)
+static int __rdma_counter_unbind_qp(struct ib_qp *qp,
+				    struct rdma_counter *counter, u32 port)
 {
-	struct rdma_counter *counter = qp->counter;
 	int ret;
 
 	if (!qp->device->ops.counter_unbind_qp)
 		return -EOPNOTSUPP;
 
 	mutex_lock(&counter->lock);
+	/*
+	 * Concurrent unbind requests can both observe the binding before
+	 * either clears it. Only the request that still owns it may run
+	 * the driver unbind and drop the reference.
+	 */
+	if (qp->counter != counter) {
+		ret = -EINVAL;
+		goto out;
+	}
+
 	ret = qp->device->ops.counter_unbind_qp(qp, port);
+out:
 	mutex_unlock(&counter->lock);
 
 	return ret;
@@ -384,7 +395,7 @@ int rdma_counter_unbind_qp(struct ib_qp *qp, u32 port, bool force)
 	if (!counter)
 		return -EINVAL;
 
-	ret = __rdma_counter_unbind_qp(qp, port);
+	ret = __rdma_counter_unbind_qp(qp, counter, port);
 	if (ret && !force)
 		return ret;
 
@@ -601,6 +612,7 @@ int rdma_counter_unbind_qpn(struct ib_device *dev, u32 port,
 			    u32 qp_num, u32 counter_id)
 {
 	struct rdma_port_counter *port_counter;
+	struct rdma_counter *counter;
 	struct ib_qp *qp;
 	int ret;
 
@@ -616,15 +628,25 @@ int rdma_counter_unbind_qpn(struct ib_device *dev, u32 port,
 		goto out;
 	}
 
+	counter = rdma_get_counter_by_id(dev, counter_id);
+	if (!counter) {
+		ret = -EINVAL;
+		goto out;
+	}
+
 	port_counter = &dev->port_data[port].port_counter;
-	if (!qp->counter || qp->counter->id != counter_id ||
+	if (qp->counter != counter ||
 	    port_counter->mode.mode != RDMA_COUNTER_MODE_MANUAL) {
 		ret = -EINVAL;
-		goto out;
+		goto out_counter;
 	}
 
-	ret = rdma_counter_unbind_qp(qp, port, false);
+	ret = __rdma_counter_unbind_qp(qp, counter, port);
+	if (!ret)
+		kref_put(&counter->kref, counter_release);
 
+out_counter:
+	kref_put(&counter->kref, counter_release);
 out:
 	rdma_restrack_put(&qp->res);
 	return ret;
-- 
2.50.1 (Apple Git-155)

