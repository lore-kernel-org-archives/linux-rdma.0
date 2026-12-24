Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096006;
	b=XA+EOV0SoodZoUUbU8exVTzbfJOaaYsWAH97c15s62DEZ7oxruIrtIU+lnar8uthEPdq
	 I51QEXYUt1YNLjvc0T40zyPqRfU4mx6G4RoD0js5x5nfebqSo9ywBWfzLjXtE/t899uj6
	 CzmZQg/k2v7181KLyj1VvEgk26I6PL9cnqhR5C3SHxVsGItoKb6MPwZglHr6ecwPWYIDS
	 m+cL3SYiNkSkgZUBO0yYpd4WmOaYrrjkkKuudDErbTNLe5Uwk7mPFDFsnvyS+lN5w4hip
	 GqxFmKVZnCsGZL+LJ8aaqmisEso6w5ksr6LTSWJbMmPunlrGzr9NweC4U59iZ1WzUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F97AQMf5DErDdk3Kpvjnvin7J9DaWGD0Xlf2Ugaxmrg=;
	b=REJodEJ/4GqdipRLWOtgxRyVUC/wetzH/xdrcGcVxBgSL9XoOAlWXCeveSuikCUIn/pZ
	 0DoOH3Le9/YWgSqIdpGktDrSKW9sDjgw4yHvUO/zbtINIGH9Wo2HD3hE3g4H8cAe/sm9f
	 h15ITeHPIcizCtRBuKrJenwSo+YKOCIAWjUTIzI7kgvC/aqDEcMpiAEDsfBWBCLA95qRb
	 KvTqzTkjmH2w0bIg/QVUzKsY3Emr0AhnILdirATvUvpEIizP65XdxnMnOBjH7cbeLjXCb
	 sjnoHn0lWnaZ6Y7VbUxZnWZfe3pX/ORbZDNg3yeZrGTXXG7ErH1TDP3xzyNQZFxyYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCtx+OSr;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752B6606A31A;
	Thu, 24 Dec 2026 07:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hCtx+OSr
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5USCp4032315;
	Thu, 24 Dec 2026 07:06:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=F97AQMf5DErDdk3Kpvjnvin7J9DaWGD0Xlf2Ugaxm
	rg=; b=hCtx+OSrbzT5O+J0H/Sb+RA9VACU4dMSSWH6GCIZnQtzbC+XKkhH96LzR
	JiYGFeEUZ7QDszHk/6dEeOdy2hIPI4M8/S5EMjrtepcrcFB5HkErgFqt2huNkGJ0
	zECBhLkeqjKnTj9HwOM6b6d78N79N1tfk44F17zFug9fLr2uLXb75U3SDY6T2cfQ
	yZCGDVUqM1g0mCvd0CNIocAmX5I7NCslyW56GNbrOGIIxsY5x48Bo25O9Ls1j5BQ
	NhHzQHebtC33/mvakec9Z+jSRBgr7M/PtnYRzGQFUMlO0GRGE719e8vNw9bMEW6J
	3w87UyCpFQriSxa+Qwa5T89WHykaw==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpmdhg6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:06:38 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YOax2635449;
	Thu, 24 Dec 2026 07:06:37 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgk4w4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 07:06:37 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO75f3e8323602
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 07:05:41 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 476C458060;
	Thu, 24 Dec 2026 07:06:36 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ADFFA58059;
	Thu, 24 Dec 2026 07:06:29 +0000 (GMT)
Received: from mahanta-jambigi.ibm.com (unknown [9.43.108.104])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 07:06:29 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, mjambigi@linux.ibm.com
Subject: [PATCH net 0/4] net/smc: harden CDC cursor handling and buffer accounting
Date: Thu, 24 Dec 2026 12:36:23 +0530
Message-ID: <20261224070622.31858-6-mjambigi@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXxAWuwUBIPq0E
 3yfYB+81abbd8ziKZ1jS2thmoTcHY+HBEGC+LAtaWJLALgRoNc/bxLz/lN/if/33Q24pjYxKg63
 UE+stXpK7HgNRXrQB3LWK9zA57SSfof3BOCoiX2t7TgIrI9h8kqxxz13wtVuM8cMK09S7CGiv62
 i8SxvdzboOJ7GFMxVUKgtQbqAtxH38ENYboiwoxo2QxtKMpMzDXOVFMViYT7NpSPDyR28v4VU04
 pvGZXkcEtPYndkwUJqKxPDiITfePkT1qa9UB2Z8SCs1J8AhEIK+2++4wO3tBWIeF/73cdw9yP5X
 Zl2PhcAPyvcR2SetDlv3KHt+1zX2DU/ktThmuvxnh5/jmahN6M5KBC/HmmAJmSlxZrI8+4ugO+/
 QcYXOMpbINJfHwqbEOFSDy3UJ71scPH+U7N7eLIbv0r6R7TxBXbRL4xIN49rBLnshbKo6pyZrUv
 tWexqy4DxtLurUZAa0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX+7KAIeSdEcLq
 9zBr/QURoErmNtQWLqbZh3ZO6+CTCHAi3lMJGXw1ShbcdzdioxU4gIHReYDbgkMoxXHEVNLLDRf
 Nlq2F+3OYE2RGrpGLMjfjnwjky3y5yw=
X-Proofpoint-GUID: 3gUNkrejNxgEQTvvrTpgeFMJvKPKb8h1
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2cc47f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=81J3Q4jCiHNRLsnhsy0A:9
X-Proofpoint-ORIG-GUID: O1tCMahwa0QOpzaN_6MJWKuRerC04zZG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240027

This series hardens the CDC receive path against a peer that sends
cursors outside the negotiated buffers or moves them backward. It
validates both cursors before committing them, keeps the send and
receive accounting bounded, and limits RDMA writes to the buffers that
were negotiated.

A CDC cursor is a (wrap, count) position on a ring. count is the byte
position in the ring and wrap is the lap counter. A valid update moves
forward by at most one ring. For a 100-byte ring:

    (7, 90) -> (7, 95)   valid, 5 bytes forward
    (7, 90) -> (8, 10)   valid, 20 bytes forward
    (7, 90) -> (7, 80)   invalid, moves backward
    (7, 90) -> (8, 95)   invalid, 105 bytes forward

The wrap counter is 16 bits, so a wrap change from 0xffff to 0x0000 is
handled as one forward wrap. The receive path validates both cursors
before committing them:

CDC message from peer
        |
        v
Decode into a temporary structure
        |
        v
Validate consumer and producer cursors
        |
        +---- invalid ----> Tear down the connection
        |
      valid
        |
        v
Commit the cursors
        |
        v
Update bounded buffer accounting

Validation failures tear down the connection through the existing
out_of_sync/abort_work path.

Patch 1 checks the peer consumer cursor, which acknowledges data we
sent. It rejects backward movement and acknowledgements beyond the
highest producer cursor sent. It also handles the post-failover
catch-up, SMC-D DMB no-copy accounting, and bounds writespace.

Patch 2 checks the peer producer cursor, which describes data written
into our receive buffer. It keeps that cursor within the buffer, bounds
bytes_to_rcv, and permits the legitimate SMC-R producer rewind during
link failover.

Patch 3 independently bounds RDMA writes to the send buffer and the
peer's advertised receive buffer, so a cursor value cannot make a write
cross either boundary.

Patch 4 handles link failover:

Link failure
    |
    v
SMC-R rewinds the producer cursor to the confirmed position
    |
    v
Catch up using wrap-safe arithmetic, capped at tx_curs_prep
    |
    v
Serialize catch-up and completion accounting with send_lock
    |
    +---- stale completion ----> Ignore
    |
    v
Resume sending on the new link

The catch-up uses a signed wrap-safe distance and is limited to data
actually prepared. Completion accounting is serialized with the link
switch so a stale completion from the old link cannot move a confirmed
cursor backward or credit data twice.

The series was found by manual code audit and validated with cursor and
RDMA arithmetic models. It applies cleanly and builds with W=1. Runtime
testing covered SMC-D and SMC-R network transfers, SMC-D loopback, and
SMC-R loopback, all with zero retransmits. SMC-D DMB no-copy and SMC-R
link failover were not exercised.

Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
Mahanta Jambigi (4):
  net/smc: validate the peer consumer cursor in CDC messages
  net/smc: validate the peer producer cursor and receive length
  net/smc: keep RDMA writes inside the send buffer and peer RMBE
  net/smc: bound the link failover cursor advance

 net/smc/smc.h      |   3 +
 net/smc/smc_cdc.c  | 258 +++++++++++++++++++++++++++++++++++++++++++----------
 net/smc/smc_cdc.h  |  67 ++++++++++++++++++
 net/smc/smc_core.c |  70 +++++++++++-------
 net/smc/smc_tx.c   |  43 +++++------
 5 files changed, 349 insertions(+), 92 deletions(-)

--
2.50.1 (Apple Git-155)
