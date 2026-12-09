Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803736;
	b=cUMynBAOk+cUmmhaH6TQtAEO6OkbJWa2IZpeizb/X4SCnGMA0ldiF0nXzkGOSMi+0mpC
	 irou9GtIoj8U4J43UpjvgiNkYHb8NNXQFNGmFyywJ27pvtPS47kmiViwVprpQP4LrdYzK
	 6lvkzh2MbMvIBYOiF7XNCB/gE0bruqUsZV0LXhbTIw/+vp3+gCDcBwCNy+AcAIF0t7qoj
	 UXJX8OTIoIBKtSYv93CREV+RLRBSkt2vebfXTAZmakaFWTx+pGDSzxb88AP5aiL2mDUaq
	 ns6miEfZaLmZMdXKXLMPS6GcYJPcgTgiMZq6mZKCCX7Q3BK27S3yRQjn9gLVANBg7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7F6Spd+kOahSU2pOmE+MExsgEItrlUsVIaD5YUR4ALU=;
	b=WJQLQoqH0aVcvgZVK3YITaUleuzTc18x+ajdbQYfokMfM6b2iuz3hA1838geXtX3Uz0L
	 8bBEgRo86M47B3pm2tI4PXoC6msu0eyj4b3CPKOJ/bK/BAb7xEpDJE4UIZNOk5Su0/w6J
	 C7QVpPFrTyheEqCc8m2Nx5BggI1GqcS1xh4g0KyhDexV1NR6ut58c5z10LQx0uDfpLvnL
	 ViOBaggFKc1qV1s7dYsrXUcyJgulXcRDdJm4fMzzdlaoFep3xIFWDOS0B+zz5cAn+JFgB
	 ghSAxeLwHQlIrmV5qabebew4OB2oa0xSbMx8tKnqeBu8k2U/4kRywpxXWUh5Z8reWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AGAQREk4;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C970606A31D;
	Wed,  9 Dec 2026 08:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C970606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AGAQREk4
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9809cm1532639;
	Wed, 9 Dec 2026 08:08:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=7F6Spd+kOahSU2pOmE+MExsgEItrlUsVIaD5YUR4A
	LU=; b=AGAQREk4qMC68hPRmbylOeaLnei9Gq4FaclkZuXs+6wx57d9f0M6hKICl
	TDCwvI8p9BJEq/fPuTdGtynH1ZXJ6NEjPFi4hie2y1pvEkOfC08oMZbw4R9HlKUc
	DQmy5xLbAXy4cTC21CbwnyR1V9DUKejcRf5kWLHyqd1fp7FeCu1wdl67jVHv8ZyB
	Gj1BnZmy6pnMiDP8lPmd8NwPqxJuTmQIFsa3spP9mJ389Uq+szAFh5+ykuaCSu3r
	h6K+DBKLYPWDVlj71HeH8ksL9z+redLWMn6L3wVJ5voAzXsN+4bgFufcs8aw9A7J
	XHe3Twe/Ey0cbferr1204JyYcsSuw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qtj7g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:08:53 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YpRH456086;
	Wed, 9 Dec 2026 08:08:52 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j68gkf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:08:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B988pBQ11469628
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:08:52 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A7FAD58061;
	Wed,  9 Dec 2026 08:08:51 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7BF9E58063;
	Wed,  9 Dec 2026 08:08:51 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 08:08:51 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 56341)
	id 4A80C160BCF; Wed, 09 Dec 2026 09:08:50 +0100 (CET)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: linux-rdma@vger.kernel.org
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
        linux-kernel@vger.kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>,
        syzbot+6699995b421c8ec7d2fe@syzkaller.appspotmail.com
Subject: [PATCH rdma-next v2] RDMA/cma: handle a concurrent device removal in rdma_resolve_addr()
Date: Wed,  9 Dec 2026 09:08:48 +0100
Message-ID: <20261209080848.3230692-1-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-GUID: cS4bnWd254iKD_t1-mWaIPBTBZd_aius
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfXzCFhJsxAfyke
 f1VyXKCxit3oAQDKM5dJxJ4EetFqRLXChcT5iyPxHLAoFsrPjRixITm4OO8ctDIqwEcuQL0SuOb
 rLqYmsoY3xLkOLuFGTZQfEWpZ7+4n0HLR/hhoIWbJXN9tg4KREm0hyLDKEL7Vr3xL+qG5th0ajx
 oSQEcaLJWfeynBtIa5I6r9fI0+xuJswuboktte6PzEjgc80Bz6luqsy5xlXLFOc5LOTGHr/ZJRp
 ggI/rNDzeAtKBXwliEc0fpYK0Kvf6+9dX7G43lCNcuzRphuqsJfC50dSU8fqOgkynmC+/22q+fD
 hvQ3vOvXScRYOFSk/7Kjwfq1zFczME14e7eYDgmqVEyiYzMbyziFQDo9pc3NHPZ0TSnVSArH+5b
 MgrPj2K0m3sRUAwAG5wBz+pz5jIHtfJNkuB+2Vzuh6KR9XHSdXHa7vsYQGtL89qIvj8xjdDYFl4
 JFaPy5uzwrQMtEmFQnw==
X-Proofpoint-ORIG-GUID: cS4bnWd254iKD_t1-mWaIPBTBZd_aius
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOCBTYWx0ZWRfX+gpSiEiskApB
 xFshiNq3XDFcOCmfIKf6mV4z6P+upjvlkmT0xULjRDViEWOi0yVAoHpZgaI500GZvbK1e2GfHKM
 g3LeDI0QFbf0z1AdfysBI3oIWr1ssH8=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b190c95 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=edf1wS77AAAA:8 a=hSkVLCK3AAAA:8 a=VnNF1IyMAAAA:8
 a=gqscZ0vThqq9QF7FMLgA:9 a=DcSpbTIhAlouE1Uv7lRv:22 a=cQPPKAXgyycSBL8etih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1011 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090028

resolve_prepare_src() calls cma_bind_addr(), which attaches the ID to
the device's id_list when a non-wildcard source address is given. A
concurrent device removal can move the state from RDMA_CM_ADDR_BOUND to
RDMA_CM_DEVICE_REMOVAL before the second cma_comp_exch() runs, so the
WARN_ON() fires and rdma_resolve_addr() returns -EINVAL.

The removal path sets RDMA_CM_DEVICE_REMOVAL before it delivers
RDMA_CM_EVENT_DEVICE_REMOVAL, and cma_cancel_operation() is a no-op for
the captured ADDR_BOUND state. Recognize the removal and return -ENODEV
without warning. Keep the warning, now once, for any other state. A
concurrent destroy is not handled: it means the ID is being freed and
the ULP has raced rdma_destroy_id() against the call.

The warning fires in rdma_resolve_addr() through
rds_ib_conn_path_connect() when RDS resolves an address while the device
is removed; the stack below is from the syzbot report (sample crash
36aad21d50d1):

    resolve_prepare_src [drivers/infiniband/core/cma.c:4120] [inline]
    rdma_resolve_addr+0x3f1/0x20e0 [drivers/infiniband/core/cma.c:4146]
    rds_ib_conn_path_connect+0x415/0x5d0 [net/rds/ib_cm.c:1044]
    rds_connect_worker+0x1b4/0x2d0 [net/rds/threads.c:176]
    process_one_work+0xac7/0x1b10 [kernel/workqueue.c:3495]
    worker_thread+0x5ef/0xe50 [kernel/workqueue.c:3659]

A removal that already happened before the call still fails with -EINVAL
from cma_bind_addr()'s state check; the -ENODEV above covers a removal
that starts after the bind succeeded.

The syzbot C reproducer, which reaches the RDS path above, does not hit
the race reliably on its own. With a temporary msleep(200) after
cma_bind_addr() it triggers on rdma/for-next 6e7e8305f4d2; on that tree
with this change it completes without a warning, and a kretprobe on
rdma_resolve_addr() shows -ENODEV.

Reported-by: syzbot+6699995b421c8ec7d2fe@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6699995b421c8ec7d2fe
Fixes: 732d41c545bb ("RDMA/cma: Make the locking for automatic state transition more clear")
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
Changes in v2:
- Handle only RDMA_CM_DEVICE_REMOVAL.  Observing RDMA_CM_DESTROYING means
  the ID is being freed and the resolver holds no reference, so keep the
  warning for it instead of returning -ENODEV.
- Read the state with READ_ONCE() instead of cma_comp_exch() with equal
  arguments.
- Add Reported-by and Closes tags for the syzbot report.
- Record the WARN_ON_ONCE change, the errno split when the removal
  predates the call, the attach precondition, the report's stack and the
  test environment.
- Re-ran the syzbot C reproducer on the exact v2 code with the temporary
  msleep window: the run completes without a warning and
  rdma_resolve_addr() returns -ENODEV.

 drivers/infiniband/core/cma.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d1acf7..fac5f782c419 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -4117,9 +4117,23 @@ static int resolve_prepare_src(struct rdma_id_private *id_priv,
 		ret = cma_bind_addr(&id_priv->id, src_addr, dst_addr);
 		if (ret)
 			return ret;
-		if (WARN_ON(!cma_comp_exch(id_priv, RDMA_CM_ADDR_BOUND,
-					   RDMA_CM_ADDR_QUERY)))
+		if (!cma_comp_exch(id_priv, RDMA_CM_ADDR_BOUND,
+				   RDMA_CM_ADDR_QUERY)) {
+			/*
+			 * A concurrent device removal can move the state away from
+			 * RDMA_CM_ADDR_BOUND while cma_bind_addr() attaches this
+			 * ID to the device (with a non-wildcard source address).
+			 * cma_send_device_removal_put() sets
+			 * RDMA_CM_DEVICE_REMOVAL before it delivers the event, so
+			 * report the removal instead of warning. Any other state,
+			 * including a concurrent destroy, is unexpected.
+			 */
+			if (READ_ONCE(id_priv->state) ==
+			    RDMA_CM_DEVICE_REMOVAL)
+				return -ENODEV;
+			WARN_ON_ONCE(1);
 			return -EINVAL;
+		}
 
 	} else {
 		memcpy(cma_dst_addr(id_priv), dst_addr, rdma_addr_size(dst_addr));
-- 
2.54.0

