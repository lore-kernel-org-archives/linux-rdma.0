Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333028;
	b=kxnO2dwOmn3aa0LzEWvZbiNhbOt9ALC61Q2DyrCsWHp9rqEVuQ5zmQykrN0rJ3lHZ2V9
	 0eW6hrGLQanP65jVVpf0bi46eU4VS+dDhVKLBWvtm6wQVxW0FXsiqDsSU6iFTCC16DxNH
	 IcLoUTXlqFDFQxbH0d/y1sUhcWO9xj8kKLFcE80QC9tWJZY+sDVKJICHi0GCN0qJb3NWn
	 y+o0ztTb2bnhUWJKafHNQa+KSTsjWzwd9ccJJZziuEdp8wwTpLbahvxjJv4OUd7/4+UaD
	 11Fb6tANdPvRs5WkmlpWfniRYCQEvl82fZwNNLCEtrkvGsLzJVOd46TlWsfwLgpmh2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=44yYlK9dbHqZgRDOWxUchZoWq9Iu9rKwH91pDaQAC0M=;
	b=wE7rfmjaijlSAvI81BSuF+1h3Jwpnm7t64gjU3KhCa5notqZEHfwcivOSw3HhNjQ7VgP
	 QSCL5lgQ4HPjO02eLfU6dlxd0HEDGaJQ6UtGfi3Wl1+hcAAw/S3rYy4khJ3lswb8F9/MC
	 sKVr9FSufw+XRDU+7xum2maER7R8AFmqM8L2Xu0T8oVcrdomjXUmZCZaly7hdd1HUMqKr
	 qNU6TYPd0/EfiEDKwof0DhE9ern3kvaNYi3GbZ7j95ydEtjUJHPqycUcCW42stGKvnJbN
	 24SZ4AqeQHD4ge7dETu7LnXQXU+LsLMd+60SkQvwInmF0dpDWQZKc6Ck64c/ZiL14kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XVjPrVP6;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79904606A31D;
	Tue, 15 Dec 2026 11:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79904606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XVjPrVP6
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3UJAk1815974;
	Tue, 15 Dec 2026 11:10:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=44yYlK9dbHqZgRDOWxUchZoWq9Iu9rKwH91pDaQAC
	0M=; b=XVjPrVP63s6bHygB+hCc0vLmVqOJEZn71whGTYzIu7p2hdfVRkX1EbYXV
	VpH+RPlh7ri6KZgL9dsQSHAZ0yAF++RytH8FEV+Hk5chwD53aQW7tIt6jlA+NfjW
	R7NptyZP31nOLX+FM3vU0jf4FQRMb3wzJ/a1UNwNCZK5Kxeusw66WvkpL8EU8mT0
	tN8Hp6+malu++VnEQeQrw/aTyHNaq2/SnqGXLu8n44ejORARFZPGtc4cUpf4Ekvy
	LJcDJ8gyPwAbj94SOFwoB90kbBDBsitRVnzAglPVDDPfOhp0f1WUeBwh5wFpTtrw
	bKSsyf7jxKJR1G3IRXTzZcVtrYuvQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemeuuf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:10:25 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8LJ6A1140821;
	Tue, 15 Dec 2026 11:10:24 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvh4dh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 11:10:24 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFBAN4u30016196
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 11:10:23 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 81D0158059;
	Tue, 15 Dec 2026 11:10:23 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8698658065;
	Tue, 15 Dec 2026 11:10:21 +0000 (GMT)
Received: from mahanta-jambigi.bl1-in.ibm.com (unknown [9.123.8.4])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 11:10:21 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>,
        stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/uverbs: fix WQ lookup leak in modify_wq error paths
Date: Tue, 15 Dec 2026 16:40:20 +0530
Message-ID: <20261215111019.27806-2-mjambigi@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX4pzcQFe6KAwP
 MzDvo+icA/hBoCe4lxQBCC+FfKbwmmM7uSpkrUyIhxZL9OxZcgCmGmFxKVYiPKPFkb7gl4MJP4m
 ZwLyxAz0c5zHWJBvTnmISTdvAalNn5U=
X-Proofpoint-GUID: oeDJnAM_4kINuHS34lRzKe9QgWwr5fP_
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b212021 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=h_IE0j9g879I_ZA-sl8A:9
X-Proofpoint-ORIG-GUID: oeDJnAM_4kINuHS34lRzKe9QgWwr5fP_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfXz37cldtUOC1V
 W4xJ2EUPl2TKELvqr+omB2UEyNn01wgiH9Dxx2nlL9hIaBxael7gUrvjzEddkrYT5EaJpyqYf1A
 AXqWjgqiro0LqlLkDgQ0Jkv6gcfQnYiXhz6fY3Cg0/OCUqVxjwCCdvedgidC0x5aK0wRzQzq1D0
 /VRiUWZIFVoM4zQf7LkbnrD6oRBUVvmF1K85Zb5IwZo/gy6cuqel0E0iVnLxAAkS/dtVx7+BLVy
 sAsmVp4RVqKw6L3mTxKEk2qIgqFJ97zgN+54KmhGmn+yVvkmPKt2qmtdHwVRg4KRwM7nuvFx/xT
 Y6rELtva4ZEXBSxec7lcJvAc9Q+azOLRvL+PSa+7joPIVmCkvojOtziduxO7GVGqABfYOrK3u7l
 Alv41lawMsGpY+g5gBgEIWdYpReeGCfOh7QMiqZderjRiXaInlZ2fjB4ZAPJeZUWpj1xMGZPxqz
 9Rg8AR+n5Xy3d6RQk0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150043

ib_uverbs_ex_modify_wq() takes a reference on the WQ with
uobj_get_obj_read(), but an out-of-range curr_wq_state or wq_state
returns -EINVAL without dropping it. The leaked reference keeps the WQ
use count elevated, so a later destroy_wq fails with -EBUSY, and at file
close WARN_ON(uverbs_try_lock_object()) in the ufile cleanup path trips.

The bug is reachable only on mlx4, mlx5 and mana, the drivers that
implement modify_wq. This was found by code inspection, not from a
reported crash; reproduced on mlx5, where destroy_wq returns -EBUSY
before the change and succeeds after it.

Validate both states before the lookup so the reference is only taken
for a valid request.

Fixes: f97442887275 ("RDMA/core: Sanitize WQ state received from the userspace")
Cc: stable@vger.kernel.org
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 drivers/infiniband/core/uverbs_cmd.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_cmd.c b/drivers/infiniband/core/uverbs_cmd.c
index 65af0aabb1fe..eaed295428b6 100644
--- a/drivers/infiniband/core/uverbs_cmd.c
+++ b/drivers/infiniband/core/uverbs_cmd.c
@@ -2961,6 +2961,11 @@ static int ib_uverbs_ex_modify_wq(struct uverbs_attr_bundle *attrs)
 	if (cmd.attr_mask > (IB_WQ_STATE | IB_WQ_CUR_STATE | IB_WQ_FLAGS))
 		return -EINVAL;
 
+	if ((cmd.attr_mask & IB_WQ_CUR_STATE &&
+	     cmd.curr_wq_state > IB_WQS_ERR) ||
+	    (cmd.attr_mask & IB_WQ_STATE && cmd.wq_state > IB_WQS_ERR))
+		return -EINVAL;
+
 	wq = uobj_get_obj_read(wq, UVERBS_OBJECT_WQ, cmd.wq_handle, attrs);
 	if (IS_ERR(wq))
 		return PTR_ERR(wq);
@@ -2971,18 +2976,12 @@ static int ib_uverbs_ex_modify_wq(struct uverbs_attr_bundle *attrs)
 	}
 
 	if (cmd.attr_mask & IB_WQ_CUR_STATE) {
-		if (cmd.curr_wq_state > IB_WQS_ERR)
-			return -EINVAL;
-
 		wq_attr.curr_wq_state = cmd.curr_wq_state;
 	} else {
 		wq_attr.curr_wq_state = wq->state;
 	}
 
 	if (cmd.attr_mask & IB_WQ_STATE) {
-		if (cmd.wq_state > IB_WQS_ERR)
-			return -EINVAL;
-
 		wq_attr.wq_state = cmd.wq_state;
 	} else {
 		wq_attr.wq_state = wq_attr.curr_wq_state;
-- 
2.50.1 (Apple Git-155)

