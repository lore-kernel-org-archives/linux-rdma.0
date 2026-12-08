Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724312;
	b=M1GlmFVlYa8gvlXz7Kgj9qiayWPjBwbX/+OmEc2SzxG7+ai4OYhSLJE4riksRz+LGqZg
	 eLdBknirXOPqMyC4dc0zRhpbak/aG9ZL/wt/Mzz7WvtIvcdTO7HC6HGmSyAZYcWp+vSDX
	 eZC0t1P1lTAeQ/chmWyKYQVspC5aMXaf2Vgc6SVmLkJXXdVgnJmT31s12axPh5DNvD2aN
	 gnjM5oojtLihXQoUXhTG9q6YLaCLvg4MI98E9N0x8Kcjxv5FRvGehGU31GgNRkq74qIUq
	 v2WcpmmtFC+CvzgWOt94ZuWTYR61ML+MbNomfcI+WJWBJ8J9NfxTrB54tR2dKaG7uQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zcSfD4sViXNNdBIO5fJfL1X3zQytK7JOek9T63mrEPs=;
	b=yAZW06r2zGQo0iagkeInGhBQ5ha49rSAmPrtvuhj9HbZ9KzyNHQC8JaCCrmzjpVqJX6r
	 amoWEDnbuIOth6xCFDYEOH43+5uhH7O0hCZm5JIi3h0brHuhdEdisjViC1m/Lq6Stz5df
	 GK9CfMtXeNYLHApl4x0BDY1FxK0ZQcIzrO5I04g/x52sFFSYn1taM04cfadbkrhZG6JXI
	 AVTjuF66Pup4IHi1UNl5GpyEh21oeDQogU7ewn3xJLnHgCtLdo6ASTASN1iDb8CJ/vs5F
	 A8FalcflYJLg+YjtvbkghiDRcAvvvNqs0nFG5fGGOUsaPB/26Q0ZT6rbETwG4ogv3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TkDmTEBg;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A77B606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 10:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A77B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TkDmTEBg
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUhAP1380950;
	Tue, 8 Dec 2026 10:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=zcSfD4sViXNNdBIO5fJfL1X3zQytK7JOek9T63mrE
	Ps=; b=TkDmTEBgOBlGfaCftvTSIlVSZBp5UiADZcbs6Iy3EGcXN+q5ttBloT5fz
	W2fxrPT9+IYHgNTSroJmt3Vn/TBEkTdLhdRaymJd9tIBUmAq6zZ0/UyhBg5iZeTU
	p0nCfvUi9x6VnC0B/Mi8jRQXztEZxKSHmqbIHBqLkBIpr5lA9xj9zwopXmosEbGn
	XlnO0ToJ7RSNsEtMpJTGecCu7/4MGBCbWjL5KXw0UW4gOVV0f+92RF1RxVxIOzVA
	b4kSH4aUTOmPr/9yn395nxz0b5W9HnrcVGIjv3pVz7XBh2RFNQY0fJU6kut8d9eB
	sAHJ9RVAww33g0/kRfGVfxZBQsKdA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnk51-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:05:09 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88f3JG3029639;
	Tue, 8 Dec 2026 10:05:09 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxsnsp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 10:05:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8A58nw60883412
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 10:05:08 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E38F358066;
	Tue,  8 Dec 2026 10:05:07 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C1CED58069;
	Tue,  8 Dec 2026 10:05:07 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 10:05:07 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 56341)
	id 8F787161161; Tue, 08 Dec 2026 11:05:06 +0100 (CET)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: linux-rdma@vger.kernel.org
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
        Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: [PATCH rdma-next] RDMA/cma: handle a concurrent device removal in rdma_resolve_addr()
Date: Tue,  8 Dec 2026 11:05:05 +0100
Message-ID: <20261208100505.2399032-1-mjambigi@linux.ibm.com>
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
X-Proofpoint-GUID: jVXOV-rAALlB22J-9JCSDkAQoHJjJz2D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX1Aubif1dYlW6
 jq1AdmxBXW2zzNmx3MIMCkUG1nhAZivhWpLAq8aEhjT8SmbWTmConkCYP9vRSxl0VT3OLPhUvwm
 5UEVuUUBZq/xqb350AAbQhFSgMnEOaT3m6Ui9cGi71PCjyVMWNmoVq3eIOFA2469fZwrqajLsvV
 k6UAIcP8NMF2+ju5IBF9Li6bEbDzH0Gau4H7mn3FgmQx4KJ+C039UA9WkLOko7vxiCLbRpFXzh+
 ETm8xHhSSxG5Jq9zQObsohZRdi0vHMJ3WS5WrenHb/8uBlQdNsH0+nsZInTaqBqpWwb1HsiyRgP
 6a3MiVCvgSaF02CtSjyajLqtJJX9HtG3ws9t8nBubP2lgoGs9hKCGd6Zmv+cS/HfbIxaZMywEUG
 b7sZTYRvs49h7M/gVKAvC099rDt7O1Dj7kmHMxbZYcsZRToF7kms66BKTaaikroIdTyA2HWM7g1
 TPbJ5Xuf81d8penVzQA==
X-Proofpoint-ORIG-GUID: jVXOV-rAALlB22J-9JCSDkAQoHJjJz2D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX58FdQRJHTVme
 68tyoVpQ8qr+W3/VwJqU6E+JIetsrpctvpPN0SS8ZS7sYzUjfJr8XSef3i/bBxUKM2nZ/pfxJhY
 wOMLmxg1xJN3sb5jOqNbY3Ih17u5fvI=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17d655 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=edf1wS77AAAA:8 a=VnNF1IyMAAAA:8
 a=s4wpbETerJUt7KKpoTsA:9 a=DcSpbTIhAlouE1Uv7lRv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

resolve_prepare_src() calls cma_bind_addr(), which attaches the ID to
the device's id_list. A concurrent device removal can move the state
from RDMA_CM_ADDR_BOUND to RDMA_CM_DEVICE_REMOVAL before the second
cma_comp_exch() runs, so the WARN_ON() fires and rdma_resolve_addr()
returns -EINVAL.

This is an expected race: cma_send_device_removal_put() has already
delivered RDMA_CM_EVENT_DEVICE_REMOVAL and cancelled the operation.
Recognize the removal, and a concurrent destroy, and return -ENODEV
without warning. Keep the warning for any other unexpected state.

Found by syzbot:
https://syzkaller.appspot.com/bug?extid=6699995b421c8ec7d2fe

The warning fires in rdma_resolve_addr() through
rds_ib_conn_path_connect() when RDS resolves an address while the device
is removed; the syzbot report has the full stack.

The syzbot C reproducer does not hit the race reliably on its own. With
a temporary msleep(200) after cma_bind_addr() it triggers on for-next;
with this change the reproducer completes without a warning and
rdma_resolve_addr() returns -ENODEV.

Fixes: 732d41c545bb ("RDMA/cma: Make the locking for automatic state transition more clear")
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 drivers/infiniband/core/cma.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index 337a49d1acf7..80ef39fae97b 100644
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
+			 * The device may be removed concurrently while
+			 * cma_bind_addr() attaches this ID to it.
+			 * cma_send_device_removal_put() has then moved the state
+			 * away from RDMA_CM_ADDR_BOUND; report the removal instead
+			 * of warning.
+			 */
+			if (cma_comp_exch(id_priv, RDMA_CM_DEVICE_REMOVAL,
+					  RDMA_CM_DEVICE_REMOVAL) ||
+			    cma_comp_exch(id_priv, RDMA_CM_DESTROYING,
+					  RDMA_CM_DESTROYING))
+				return -ENODEV;
+			WARN_ON_ONCE(1);
 			return -EINVAL;
+		}
 
 	} else {
 		memcpy(cma_dst_addr(id_priv), dst_addr, rdma_addr_size(dst_addr));
-- 
2.54.0

