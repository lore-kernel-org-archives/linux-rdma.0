Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111932;
	b=aGPm6qlCzJaej7dRtrhkffhT9pQJTHGuE/gcD2gXsMKVn8gCpa49rlW57NUu7ZsqTRkz
	 MFzlmazh9AlCNEOy85afDYFcff71PmzJ9AgAfWTknoxM3PeoAqI9E8LXhLopPNa1zD/Rk
	 Yq82mqzgwzeMjqhRBAFAO9E4whEu0PxTswYlqKmuz87tzfQAIsZ76L17XRahtfQ+ucvgD
	 y4AsdvLTJQTQgoTNji2YKhVH+8TKIdCpsHGgmkHg8VsOeTd9qQcy4tO1exy7u+hgUczMS
	 ferIbreEsn17cM9nlnRWZtcfBo6RQBreVZ3jKPJRkwmuBAD6ROjmo8IysC2zr60f4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3bsvWpBUpRBK+mS17Sjk5u/JuUSXJYX6vEVuRTO72yQ=;
	b=LeZb8u4xe4XhW2ZE7XqqW8qx9wg5kpcRfBBazeZWf3Y6rL8TNIsGA+pkwJPFCd+betdr
	 jeHE2F8WgzM3CjG8gTOKtPq0HBkio00j8hLQtXhaV3yjEj9IAnWxlSv1WbNUi6uy8ZFMo
	 qQm9V9Gcs5Yh0QiwpkqewmOLC1SCwur2beF5XhqqioW5ecAroX14wFOeBc2+Lo5Z0TFOF
	 BjMnDTyXxRw0AiEWObJI7UH/1304TH2CGJHCBkITLOJdJ31xeZzIhwDRjK6CzuRP6kR1G
	 FUPAv0bYoEERzB3abrNy9bdsxy7+jDp8j6ZqnF3n4kyEBKsCxj4trcBWVgPjWAKCldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OXYnJX1b;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0518606A31A;
	Tue,  1 Dec 2026 07:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0518606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OXYnJX1b
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Z2r0599208;
	Tue, 1 Dec 2026 07:58:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=3bsvWpBUpRBK+mS17
	Sjk5u/JuUSXJYX6vEVuRTO72yQ=; b=OXYnJX1bpK6ae8FtgJW9Uby2ty4WR9Nv+
	HltP9cME1QvKn3N+ZKnWVE6daCvpcrgiLCrd3IgIahW89VhJ9EhFaCCDZJedCUEn
	ObPZjRwwClkaa4U/aU2HY9cdDIe6K9IdJkkuUYE7EbOO9YF21t/DetnSUxmmbwMD
	XX7LdGfYjS+ddql7wEM/Vnqku4Y2td0TC1UTooqpUc6EK00yeHRMox83Xpf5+7Z6
	/5VfoaDQBDt0uR/JAYsYvhZQL7MRrvi84koeXpywsR+ZaiJbgP2UXCPkYnEf0UOt
	RCl+/xV9FpwPERnIfbh/8XqzFrYB1rORWMz8ycS/DtNiMcknjLk0Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckbdcv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 07:58:36 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17li6W3950068;
	Tue, 1 Dec 2026 07:58:36 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggg3pt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 07:58:36 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com [10.20.54.100])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B17wWF843385240
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 07:58:32 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7C2822004D;
	Tue,  1 Dec 2026 07:58:32 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 39B342004B;
	Tue,  1 Dec 2026 07:58:32 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav01.fra02v.mail.ibm.com (Postfix) with SMTP;
	Tue,  1 Dec 2026 07:58:32 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 56341)
	id 20C9B16086E; Tue, 01 Dec 2026 08:58:32 +0100 (CET)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: [PATCH net-next v3 3/3] net/smc: document the clcsock lifetime
Date: Tue,  1 Dec 2026 08:58:15 +0100
Message-ID: <20261201075815.2159547-4-mjambigi@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
References: <20261201075815.2159547-1-mjambigi@linux.ibm.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzMCBTYWx0ZWRfX+WRJIjJaA1V2
 DsGPG5cx3s8HvzsQWtn3QMmek6CCLOhE4V+t+npmoGZ7piPtPbnQazxYiyQQzdIMiH9cXB8dGr/
 Vpgn2edd6nBnaHpzE/24Sd5meQ9ZMuQ=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0e7e2d cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=yV60tvTADACx1VT-17AA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzMCBTYWx0ZWRfXx1+0P7ZrMnCa
 ln9LVygZT7NgEePSXzX5+CROd7Vrn8A+xhvo98FgDHsCNk+qmW/ucoDYxhMAT9WopVpMe7V2+Yl
 hYYCAWwZeJxo5MKXs0/YreHBsNOa8TRabBq3uOfXOTSr4FU8dF7/dYS5+TW4sl+i2AEcSjyUORd
 LgMcqqTfy8+HTK8lEuyPV5t74LZeWhuGsOkLdfd0enehJbU4XHgMQVQOK15Z2q2130H5B3+/3su
 H4ibLiVsxzA6SkhIzcbGd8U6NUVP3oQ7UErJyq47+eiXqjv7RirDt2LWP/iv83Y5k1CLitfB4KW
 PE1xkigzYV+gz1KjyelMFXVsM9EngZBeOBqXf3/mKq8jLxCVjdO8xwE0E8NMShP6lLCZn//lZds
 i0Hsy3mSjJGiOrtUgWJO+LeWyOnSuSbHKS3jRLXHGd6606YSA/LN/Z1Ifro1whHcr4F1KyvTMHJ
 iaZwy+ulD+WoIOGYQ1g==
X-Proofpoint-GUID: KSPdae_ItXuZ2JwB1puHeU5NL_tCEoVo
X-Proofpoint-ORIG-GUID: NQFh4x1bEINX_6vDHG_EW0KSQbFzsJdb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010030

The clcsock is freed only when no socket file can reference it. Record
that invariant where it is relied upon: at the clcsock field, at the
release helper, at the diag dump, which can find a socket before its
clcsock has been created, at the accept cleanup, which must not wait for
the listen work with the child and listener locks held, and in the
destructor, which warns if a clcsock is left.

Freeing the clcsock from the destructor is not possible: it can run from
an RCU callback or a softirq.

Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 net/smc/af_smc.c    | 13 +++++++++++++
 net/smc/smc.h       |  4 +++-
 net/smc/smc_close.c |  7 ++++++-
 net/smc/smc_diag.c  |  3 +++
 4 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index 7fd79bbba..912da20f5 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -373,6 +373,14 @@ int smc_release(struct socket *sock)
=20
 static void smc_destruct(struct sock *sk)
 {
+	struct smc_sock *smc =3D smc_sk(sk);
+
+	/* The destructor can run from an RCU callback or a softirq, where
+	 * sock_release() must not be called. Every path that drops an SMC
+	 * socket therefore releases its clcsock before the final
+	 * sock_put().
+	 */
+	WARN_ON_ONCE(smc->clcsock);
 	if (sk->sk_state !=3D SMC_CLOSED)
 		return;
 	if (!sock_flag(sk, SOCK_DEAD))
@@ -1825,6 +1833,11 @@ struct sock *smc_accept_dequeue(struct sock *paren=
t,
 		lock_sock(new_sk);
 		if (new_sk->sk_state =3D=3D SMC_CLOSED) {
 			new_sk->sk_prot->unhash(new_sk);
+			/* The child is on the accept queue, so its
+			 * smc_listen_work() no longer uses the clcsock. Do not
+			 * wait for that work here, the child and listener locks
+			 * are held.
+			 */
 			tcp =3D xchg(&isk->clcsock, NULL);
 			release_sock(new_sk);
 			if (tcp)
diff --git a/net/smc/smc.h b/net/smc/smc.h
index 616bb3245..c6bfe63a9 100644
--- a/net/smc/smc.h
+++ b/net/smc/smc.h
@@ -288,7 +288,9 @@ struct smc_sock {				/* smc sock container */
 		struct sock		sk;
 		struct inet_sock	icsk_inet;
 	};
-	struct socket		*clcsock;	/* internal tcp socket */
+	struct socket		*clcsock;	/* internal tcp socket, freed
+						 * when no file can use it
+						 */
 	void			(*clcsk_state_change)(struct sock *sk);
 						/* original stat_change fct. */
 	void			(*clcsk_data_ready)(struct sock *sk);
diff --git a/net/smc/smc_close.c b/net/smc/smc_close.c
index e71245dbb..d359436e5 100644
--- a/net/smc/smc_close.c
+++ b/net/smc/smc_close.c
@@ -20,7 +20,12 @@
 #include "smc_cdc.h"
 #include "smc_close.h"
=20
-/* release the clcsock that is assigned to the smc_sock */
+/* Release the clcsock.  Call this only after the socket has been
+ * unhashed, and only when no socket file can reach the clcsock: from
+ * smc_release(), from the listener cleanup, and from the abnormal
+ * close paths once the socket has no file left. While a file is open,
+ * the clcsock stays in place until smc_release() runs.
+ */
 void smc_clcsock_release(struct smc_sock *smc)
 {
 	struct socket *tcp;
diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
index 15485a08d..42828ffe9 100644
--- a/net/smc/smc_diag.c
+++ b/net/smc/smc_diag.c
@@ -39,6 +39,9 @@ static void smc_diag_msg_common_fill(struct smc_diag_ms=
g *r, struct sock *sk)
 	memset(r, 0, sizeof(*r));
 	r->diag_family =3D sk->sk_family;
 	sock_diag_save_cookie(sk, r->id.idiag_cookie);
+	/* The socket is hashed in smc_sk_init(), before its clcsock is
+	 * created, so a dump can find it without one.
+	 */
 	if (!smc->clcsock)
 		return;
 	r->id.idiag_sport =3D htons(smc->clcsock->sk->sk_num);
--=20
2.50.1 (Apple Git-155)

