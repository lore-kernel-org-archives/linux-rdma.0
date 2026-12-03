Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302235;
	b=U+UTB1OK5RnKRnmR+cEq9DkwpTEtJFOZ9yIG9fBo/13DipXCroMOiY9e9BT3I0ne8bVC
	 WkBR2zORpwhHWu9unY5n2YaBCd0ENgYw5gRJyoaYfk2TVYjnaQA30RHZ+QIGjsMQkrjuS
	 sHgJs+oGL+5QW86lvYKj80HlbZlJBrt6UEgO5NcQ3T9k7iL7SipKPyNDjF9Tb3PpIKhcm
	 f/8xgD3AMgGWPQmV+MpbJNs9jRvCfVE+sy2VkDZxwo9lKPVaVGMTQmTzhIAAXkkCD2aFi
	 nmiJidpnbf4wIalesCPA8lJlTxMfvUxTDvhP6Bdk6MBkzAxhsFnN2iZ9RRuvteHgjSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EMbscrZHs9WHbB1SCBYYJT/HjfnOsvXUkZaEnX9vYqg=;
	b=0VhbURk44CRvs2duG8ho/ojzaaMNMq48A0NLk9STXXinIvC2pBvo+jhNwUEob8h4gKB7
	 bwyC/APL1bBSG2F4LC1v4jhZV4W5c5fLURRA/EE4UDm17oFHbfKHNruSKS76aQU2V1g15
	 XYuQOXonzSyHHB2seg2IFLHE6YrLMj5AziP9LOhXBbuxXYXgiILVuFr7uZzo5Bb4KbH7e
	 4RgLsnmkCYPXDDJG0EBJjwAdvbeOhP2rx3B5otr5qCSnrVdI7ow6fDv4iEyjoeFIyn/If
	 zEpADZkdybs5+80OxPvaqofE7tcAXWOEvLUJlRYocIu4lE7oif2JJXGAT8hOZNKLSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="deBbKRE/";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDBD606A32C;
	Thu,  3 Dec 2026 12:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDBD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=deBbKRE/
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AZmf43133385;
	Thu, 3 Dec 2026 12:50:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=EMbscrZHs9WHbB1SCBYYJT/HjfnOsvXUkZaEnX9vY
	qg=; b=deBbKRE/J+UJ6VRuH0SXa6t/UNCh1v0DeWYANNOOrPJ6oNd/hcTuMMqWz
	p/970ZgdHJAlc56vsQAMqFzCSE93/KBYe5et//arSpsdg/poUMAoXxvWDvOHgl3T
	ubmMV2+fFxdXUQuhyEQMx0EsWKcmXnbfM4LkOA8lpJ1N5llVDrEi8ocoAVtGswHk
	5yNaQpdHPeCLdBaSMvR733Aw3LkXq9Fbexj5B0nku5MpjeqlIP3xiljyE/kvZdE6
	E7Mvb1A+Yks7eyJyZncvbqaBRHft0vqgZ70ccPE39lrEuuSxKEX5/odCJ5D3shcn
	je3oWVPFRjklSU0rm7fKoclsu71Gw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7uvwje-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 12:50:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BOvM8477753;
	Thu, 3 Dec 2026 12:50:14 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h988ut-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 12:50:14 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3CoChH17302066
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 12:50:13 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D171E5805D;
	Thu,  3 Dec 2026 12:50:12 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A32CA58052;
	Thu,  3 Dec 2026 12:50:12 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu,  3 Dec 2026 12:50:12 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 56341)
	id 718D7160C04; Thu, 03 Dec 2026 13:50:11 +0100 (CET)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, stable@vger.kernel.org,
        Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: [PATCH net] net/smc: unmap the sg table when a DMA map coalesces entries
Date: Thu,  3 Dec 2026 13:50:08 +0100
Message-ID: <20261203125008.2061833-1-mjambigi@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b116587 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=4qpbT2hl-qq92HjpizcA:9
 a=ZXulRonScM0A:10
X-Proofpoint-GUID: UElgqaXcT3ql6plu80bfcwUPbDQaOhoP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX6k4ViiGEVa07
 jqQqiYIQXw50YlmkDp/vFyluHt8RRNHXubSXNJgyh+3IICPjkvBR29fqLYnxbuM5jarXRYEI+eq
 /8glJTLr1p6MUlPi4sLGn/pOieQggXo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MCBTYWx0ZWRfX3oa12XKXYSwV
 1QmjP6IpEgq1IURkEbmPf78bwc8PlVOYVLN9tLFfQB3muObPr2uhUVn4iiBic2pKy0MHym8tKUd
 Y/GZKk6CKP83h9yLbNRLIkG2W27wCKkeYNbAzuH2t8W34WlfOUOVNgwxhLUTm3xzV3FPa25lf4A
 kWL3vlp7z/YTb0EOfrDJ0EyVf906El0AaHfyZSp/3cdtG5nI3FPyqqvFEWLsKdZiiEdoVk5EbWB
 qRh0uw2WCRU0uBqhwwrrHDCfpnqKxWcEidJyFNdxFmQF7MxMn1WpLlKb8gw/mOeXG+WPu28C6VU
 vHrohAV4tOYRl2Po2AFcXmvfMS5/7ZVHQ2TGwisPXTGkpE2D+gemVDt3kUZV8gRlAotby346YVf
 hufkfsJwWGv7CUJg2IjPJZrEnMMQekYj29Z9k0mdKQ789hZwKi5i8s5qtHOLil4QT6pvwIMmSYt
 39smmp+zVCFvk+pL2xg==
X-Proofpoint-ORIG-GUID: h3u4aZPZ7M0FKGCrIaU3DG9RqxIGkFOy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030050

When a device coalesces the entries of a virtually contiguous buffer,
ib_dma_map_sg() maps fewer entries than requested and
smcr_buf_map_link() gives up with -EAGAIN. The error path frees the sg
table without unmapping it, so the DMA mapping is leaked.

Take the existing buf_unmap path, which unmaps the sg table before
freeing it.

Fixes: b8d199451c99 ("net/smc: Allow virtually contiguous sndbufs or RMBs for SMC-R")
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 net/smc/smc_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..0561ef81102d 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -2226,7 +2226,7 @@ static int smcr_buf_map_link(struct smc_buf_desc *buf_desc, bool is_rmb,
 	/* SMC protocol depends on mapping to one DMA address only */
 	if (rc != nents) {
 		rc = -EAGAIN;
-		goto free_table;
+		goto buf_unmap;
 	}
 
 	buf_desc->is_dma_need_sync |=
-- 
2.50.1 (Apple Git-155)

