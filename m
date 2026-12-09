Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805018;
	b=CCnfIlVl42UvE1rxiHJ96SAekyNzXcJTdd1IyVvPwPvYAs+epC4Vibe1m06XHmil3qxa
	 lQ/LJqZ0hw/Do/d/Z/kQtAbGUAJPSc6p04a26M+V8yeCff7qrBRPIrknL3u2VO03UT2WN
	 9iRKK2wm85pa0N9kbysO+FCy5sV2/V6Kq2QLcJwM6dq+Su7BAYa1N0TMoUaG7mZxEfrdN
	 Ia55ZZJi4ljRQtw0l5OqLJfFZWhabjo5ccAGR6f7avt9I15G9u5Db0ysCt0PtupfZDVlu
	 qFtvbYrBqxVloGmOOG6KmHAy8u0SrGrKibWWcp7Ap4NyGcKSkN9Egofj0mjnKm52c7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GR8OtcnfYtSp5JSvUyM13EiHjRmE/uqU5ngttqxE/6M=;
	b=WsMILHGzDr5oZbcTHIDcX3xexGvQ3/vzPUwgl8m3QmKdK9oiEZitggoSpYgWGRSdt+xd
	 oGOGBeybQWmV9P+CwnSRvOKw62g1NMutZK3akGqDa6kSiuhb1JUQdy07ueOoJpGxLf2x0
	 rLbL5rvNLPahho0lHgmbrvSe18MorCm/cCiBdXxEhkU4b9uk1RPRGkb3JpyKE0q+BxN0H
	 FCIdmMcO498Da9gXaS2iMf+WcdDaJ8PFQg86bzQgmnW3Le9YjHgQG8CUSLB99ocV33U3V
	 nqTej1L4KgRG6GtVrP6AHtgvYSwA9H2V5R0/i4T/1vxLMw5K+Q3truXpUy/IZCd2n+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iYDvNaEJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B38606A336
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 08:30:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B38606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iYDvNaEJ
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980FF33334517;
	Wed, 9 Dec 2026 08:30:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=GR8OtcnfYtSp5JSvUyM13EiHjRmE/uqU5ngttqxE/
	6M=; b=iYDvNaEJC6BA/qUdm4NDgqYPAo82Vs32Pa+8fbwcTj01K6ESrA2XIpTuS
	UzcyGjcc4KSQF/dLh04mN3FjQATLjdinGLx3JbMn5WUIDIDNHnM9ajEmDl14ddIk
	ZPis8MKBDw2isjsRlbjc0qZBFho3aj+93CdFk6/AjlIvcy3H9PYERRlF/s88KGGr
	xs7QUyXc8CaayFQIeqP+PYQHLCzLILouPYB1TjOtDgQv3Lq8Z/cRURv+N7LPIPlU
	/mZGs/D4HTxXe4tYEIoBmdbV2FtGqSKhjja62uNJLS3vdGx4bI7qpbuQEvtdnjlb
	BoOa2iR5P7sG3kiLW8DmHjq2S2pGw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43apx9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:30:14 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Yr2q1214785;
	Wed, 9 Dec 2026 08:30:13 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6m0qf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:30:13 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B98UD2S3801612
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 08:30:13 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 15B345805C;
	Wed,  9 Dec 2026 08:30:13 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D71405805D;
	Wed,  9 Dec 2026 08:30:12 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  9 Dec 2026 08:30:12 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 56341)
	id 690DA161387; Wed, 09 Dec 2026 09:30:11 +0100 (CET)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: linux-rdma@vger.kernel.org
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
        Leon Romanovsky <leon@kernel.org>,
        Mahanta Jambigi <mjambigi@linux.ibm.com>,
        syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
Subject: [PATCH rdma-next] RDMA/rxe: serialize the request queue peek in get_req()
Date: Wed,  9 Dec 2026 09:30:10 +0100
Message-ID: <20261209083010.315263-1-mjambigi@linux.ibm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX9ZLFmTrgV2kd
 TGhMFXWdd27dpgxqxM8LuIXq0JYWpSGmxUT7cA9iHkPif9VW4Ka5fNQ3aqNWnjFgl+SfPXT+oOz
 GVT7n1QL/5RnII1FYcnqxARjXjaczFWsySpekWyfJ/MOV997KrhDZl9EYqDqPgnu+RLHaM43xBq
 QpZxbBi+K4VxUJy/FGJ5B/JN3b+bv9SnQl5oIbKFsFL2+pf3eh9EytJYZqD8xvlwTfahYN8hoRl
 UXXrp/F0wIa3ofrzALNywFkhu15oG83h0/mMlTycF161G0mhHx8cbOWg7vC+Q2noIV2QTmuMbx1
 MFw5h+zqflrNoe8UAfnfb8W6DPWTDDxSdrqduQqqBh2IroYsnUqeHbSIUAhvswoSkXNC8Cq6NSo
 JdxJfu3X3dHllvjmVDZuM+8RMKgXbnq8EdZbgEAFi0zXoz6puy6eUyecQMvP6jb3wdOI4SDGQqh
 QDbFTf4K9dtrQrJVwMA==
X-Proofpoint-GUID: eIuaN0JTo3aTb0rGhUlLNcmL3DJsP5CB
X-Proofpoint-ORIG-GUID: 8M6rVg5NH2WmlIqh0LrjED1ZQhKKbGNn
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b191196 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=edf1wS77AAAA:8 a=hSkVLCK3AAAA:8 a=VnNF1IyMAAAA:8
 a=f0V2R-2W9ibVWf20sJQA:9 a=DcSpbTIhAlouE1Uv7lRv:22 a=cQPPKAXgyycSBL8etih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX1I9fC6HoRviV
 8RvbiU8LgrjMrO3E4/DVJorGWrVPminhhVnjEN4+a2HdOp7mhW7fzNGxXsXG3F3LP43SCmKOEkt
 5wYR/c6MrhnEcDf+l53cMI213+lIbjQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030

rxe_resp_queue_pkt() links request packets with skb_queue_tail() under
qp->req_pkts.lock, while get_req() peeks the same queue with skb_peek()
without the lock. syzbot reported a KCSAN data race on qp->req_pkts.next
between the producer and the consumer:

    KCSAN: data-race in rxe_receiver / skb_queue_tail

    write: skb_queue_tail <- rxe_resp_queue_pkt <- rxe_rcv
    read:  skb_peek <- get_req <- rxe_receiver

Take qp->req_pkts.lock around the peek. The lock serializes the access
and also publishes the skb and its rxe_pkt_info, which are initialized
before the packet is queued.

The queue lock is the one skb_queue_tail() and skb_dequeue() already
take, so get_req() adds one lock/unlock per request on the receive path.
A lockless load of qp->req_pkts.next would still race with the locked
insert and would need producer-side release publication.

I reproduced it with a KCSAN kernel on rdma/for-next (based on v7.4-rc2)
and rxe SEND traffic: the unfixed kernel reports the race across roughly
2.9M messages, while the fixed kernel reports none and unrelated KCSAN
reports still fire.

Reported-by: syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6399057c18cbdc3e3605
Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 drivers/infiniband/sw/rxe/rxe_resp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
index b456bfbd53e7..775f852be840 100644
--- a/drivers/infiniband/sw/rxe/rxe_resp.c
+++ b/drivers/infiniband/sw/rxe/rxe_resp.c
@@ -58,8 +58,11 @@ static inline enum resp_states get_req(struct rxe_qp *qp,
 				       struct rxe_pkt_info **pkt_p)
 {
 	struct sk_buff *skb;
+	unsigned long flags;
 
+	spin_lock_irqsave(&qp->req_pkts.lock, flags);
 	skb = skb_peek(&qp->req_pkts);
+	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
 	if (!skb)
 		return RESPST_EXIT;
 
-- 
2.54.0

