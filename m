Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837649;
	b=G5WEQmQwH5g45zIY7hWdHbTbLEfaJ37h+5HXUC8Jr6z4H3NSOSfqUv4JNo+crG2PMkBB
	 sqAI5sIQxdIQ9q6XCsGFcJ3GF8YjAclF5ENFqO+CybxF6CKKAOvsWva6TKWArO3QG4Dr9
	 /OhGLZyzAGWJIVEPmBwLsAFkCkjXQCtY2SU2rEGhPGVkA/Gi8Bw+dMXxmOxNhM+KMEKww
	 Tbvm7elD8o/2jvuumKc78rrjOEVWQrxn7T19AYkCwVPffCNYAL3U6cgF2X6pGJQ6i8Oxl
	 09uUazugaYZdQv446J4RYfMp/R9HU9MsQEcBKo/IgF2MCbFiqqm/0u5ZO05adFDSvKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=scty0MiDTSRmJThrBSD8WCsDkMf4nSFuKo6GiACM2lM=;
	b=0L+4WmoBzQmQu43Bi9AyqmCyiGo3BlzdaoU+E8mVeYWyl47fg4BqvTUtrt7FeexIPKrd
	 oWS9AEz4bUj9vbfJi37qIZtiuBxicpBlFiuxKxkt/hrhDVXgVYGiHNW+xaTsuIERi/vO2
	 rxwclNRl0k+/iG3gx9v9tO6xwJb3YAlV8r0XP9d43sm0tszWgRXv/FpZy3svJznASSH+S
	 AcPvbh9RuzH5Zt+0fD+MRko1oxFPE+qi0ocFjaDv6GEzByqG6AD5NkfLv4t/YQH92dgMY
	 GX2jqa+bdb1SZvt929AJn1MTD3L2P7f890OCwkk6m16cXlIOUI21bajBZ8RtXyyNPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fpxz239U;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD862606A31A;
	Mon, 21 Dec 2026 07:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD862606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fpxz239U
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50FbL653832;
	Mon, 21 Dec 2026 07:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=scty0MiDTSRmJThrBSD8WCsDkMf4nSFuKo6GiACM2
	lM=; b=fpxz239UdUfJ+BhuUdJmm3vCltSUAx/43GNRPXH8chnn3VoqPelEDp7wd
	X7/pybSsLXHzgP25aG9KVy9HozLwPw5CqtWq1m4M0wSu/aPz5aC7U2kf26H4eWF5
	VCLMN68yOTYir5APQ2l3weVtNGw1gfiW91rgaEciUfAjXFqTn1nux6LHY5AcFCnS
	S0xEbIcuB06oduwE816rkZupQDkEks9o9Nj6Yu/zSZV9NB5XKX2qeomG6UNBqmYY
	QeMKUSSD/bCXR7A/AwmNXAkbzuB6kfbuehTXXWbS9y+NsyUm6x6fDdQusTQaN5lC
	IGZgSAy/hOA2YE3uD6xkCE3/w3SLw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4yhd5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:20:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aTIQ2769048;
	Mon, 21 Dec 2026 07:20:43 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48puy9q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:20:43 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7KgXb19989244
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:20:43 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 82F545805E;
	Mon, 21 Dec 2026 07:20:42 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 36DBD5805B;
	Mon, 21 Dec 2026 07:20:36 +0000 (GMT)
Received: from mahanta-jambigi.bl1-in.ibm.com (unknown [9.123.8.4])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 07:20:35 +0000 (GMT)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
        Dust Li <dust.li@linux.alibaba.com>,
        Sidraya Jayagond <sidraya@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>,
        Simon Horman <horms@kernel.org>,
        Ursula Braun <ubraun@linux.vnet.ibm.com>, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        hidayath@linux.ibm.com, pasic@linux.ibm.com,
        Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: [PATCH net-next v2] net/smc: validate smc_diag_req length before reading diag_ext
Date: Mon, 21 Dec 2026 12:50:35 +0530
Message-ID: <20261221072034.55411-2-mjambigi@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX+2AznuoEgnu9
 7vigBef8CiWZM4qUfrMmg0kIJFZJUEifYcipuVYugq9AqbjJPh7XL5Nha9EpM7/dnH7TB3wmof1
 hW9rGPcMTg9MxBY6yj8Cad75W/9+t48=
X-Proofpoint-GUID: uJLhmVj1hHrZAdiU911Hh2Q3Uldyz420
X-Proofpoint-ORIG-GUID: wjXvUT4vBoSz3ingwFfgUampvPf-EjPd
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28d34d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=mYcfmNLZwVy_5FB6YusA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX8PqZ1DX6uvF7
 I8N/XGfQXlE72S8xNWKtZQ7HolS7Br02HWKfIK10j2joaSld+gNTPAuGru0M006U1vQWFgZA5Q3
 aaDa/AxfZx/k1uF3Iv7kv5g5s8KZVKoa2yHnVD2ktDWlk9wzp0CtGZQF/1XXWj5tPHsYJzmMBHh
 Tb+XLY19eSr5s2KgLO8V7cFAE2zE+ifRGDCZFdHaGFORj4wVZ7sHdiAtBlt+VIlgPVAV2bhsfz3
 oR18hjJenUB8ykvpksXD/h0LDGoVoO5O+KAkaiExhu2+2KZ5HPmgHGiFiIXXR3GLK36M0bLAwb+
 fGR0ikaC0HCMnCoLlT3QVJcLlR3zlyHy64YkVdjEwVjSQPqufCeDSSIxWJUu8hIhVTeOVDCmLxD
 16xQjwUyYahXGqNDMTZG0PVxuc1VVNaKdW0pj7+/pYf1Q/jA8IUkQDPWnzYJNxp7Qnt+pG/+YYE
 i1PP+hnRvZutIBMyCNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

__sock_diag_cmd() only validates nlmsg_len against sizeof(struct
sock_diag_req), so smc_diag_handler_dump() starts a dump for a request
that does not carry diag_ext. The dump path then reads req->diag_ext
from uninitialised skb tailroom.

Take the request with nlmsg_payload() in smc_diag_dump(), which returns
NULL when the message is too short, and pass the checked pointer down to
__smc_diag_dump() instead of re-deriving it with nlmsg_data().

Fixes: f16a7dd5cf27 ("smc: netlink interface for SMC sockets")
Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
Changes in v2:
- Take the request with nlmsg_payload() in the dump path instead of a
  separate nlmsg_len() check in smc_diag_handler_dump(), as Jakub
  suggested.

 net/smc/smc_diag.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
index 15485a08d9a0..eb2074ea0abc 100644
--- a/net/smc/smc_diag.c
+++ b/net/smc/smc_diag.c
@@ -198,7 +198,8 @@ static int __smc_diag_dump(struct sock *sk, struct sk_buff *skb,
 }
 
 static int smc_diag_dump_proto(struct proto *prot, struct sk_buff *skb,
-			       struct netlink_callback *cb, int p_type)
+			       struct netlink_callback *cb, int p_type,
+			       const struct smc_diag_req *req)
 {
 	struct smc_diag_dump_ctx *cb_ctx = smc_dump_context(cb);
 	struct net *net = sock_net(skb->sk);
@@ -218,7 +219,7 @@ static int smc_diag_dump_proto(struct proto *prot, struct sk_buff *skb,
 			continue;
 		if (num < snum)
 			goto next;
-		rc = __smc_diag_dump(sk, skb, cb, nlmsg_data(cb->nlh), bc);
+		rc = __smc_diag_dump(sk, skb, cb, req, bc);
 		if (rc < 0)
 			goto out;
 next:
@@ -233,11 +234,16 @@ static int smc_diag_dump_proto(struct proto *prot, struct sk_buff *skb,
 
 static int smc_diag_dump(struct sk_buff *skb, struct netlink_callback *cb)
 {
+	const struct smc_diag_req *req;
 	int rc = 0;
 
-	rc = smc_diag_dump_proto(&smc_proto, skb, cb, SMCPROTO_SMC);
+	req = nlmsg_payload(cb->nlh, sizeof(*req));
+	if (!req)
+		return -EINVAL;
+
+	rc = smc_diag_dump_proto(&smc_proto, skb, cb, SMCPROTO_SMC, req);
 	if (!rc)
-		smc_diag_dump_proto(&smc_proto6, skb, cb, SMCPROTO_SMC6);
+		smc_diag_dump_proto(&smc_proto6, skb, cb, SMCPROTO_SMC6, req);
 	return skb->len;
 }
 
-- 
2.50.1 (Apple Git-155)

