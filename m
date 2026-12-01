Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111932;
	b=GIiu+ELgF5mdAMq6pz95age82gJunNekec7E4XPNXexKLpGfaIWPsLU/Di6Xtd3IgP+i
	 Fo7aOdIZLQv0aU8/GyMbLFqY0en5EeMz9z8Ugc2mSij0YlgSWtlaXN1/7gll5Y+W919XW
	 peZAGwB2Jeio07cie/rlvqAVlvxmVpb6k3Ag/zHZFtsusNBjUSVXHF+tvm4NAeNQovLZv
	 y/FvMbEJGhlDmufVJzfv07IMovqXCyGAuKCsQunJMeP61LFWybkmZp1uv3r/SgEVK6uIV
	 iNW5ZPmEbpkoib7kAKllhH2VnrNu6hHYZmXtGqlEhRKGSgxH3i6J4lyrWmi+xvtgSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IMrFWKlPh9lEa1K6ig4VLtU1y6muyMsi8Rz6eG3GM7E=;
	b=OMGeLH95VhZvx2/SG2ZWWzQ6J/Njx+O2BrwS724yFB+Kc93ancWPltQIsm8U6nHl6Y66
	 /9ATMeDvulQ4Tt+mYb0Xv+iqyl1tR+mNWIBKdwnxW2xkPLVxCFFWYrj7sP/3JnN19XNyP
	 17yCGr5vk0L0Z0JNI3Yij8P7RZ8svjWdnY/73LvPuV0b57+LQE3pZrOjly5r067tiauQ2
	 vuJkKNjC3NOc4dHWu45/Hi+7cQ/CxiApFtHTkQjb+fgaZsBx8GrH4dwZgc+9PyW9g3lY0
	 lqQUIF/10vv26c+/0PS6ptRb7/eUvO+Vy4BGRqA/ebJy6f+lL3wCeAlIEVVP/Tx6LhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gjDLEody;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4A4606A325;
	Tue,  1 Dec 2026 07:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4A4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gjDLEody
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12YvHf3201050;
	Tue, 1 Dec 2026 07:58:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=IMrFWKlPh9lEa1K6i
	g4VLtU1y6muyMsi8Rz6eG3GM7E=; b=gjDLEodylOy4xfG+5NL+zJnXQlNzznPw0
	Sv/+F8x1TzBAaWyFi4nmj5M49fGOUFSp9iZY1pqK2jBVn6bpgZ+9eJqo9E2AoTdK
	NB1J+y66JiDWCL+0zMx6OfDryDX47lpn5Cei/SxNqM72zbsoBqYDFDMmEbZdrP0H
	IxA+uniKH3ln6fdjYg0vH36g7mGz9FJ+oawYA/+0+KYb2Z5122KB6+8Dkd4ETEGA
	LrAfZqF0Gn/gET2BDDASS8RSClJm/Xnf59RiSOJ9W06xJY9G/Q5VzLN2/snTsH/u
	zvwzWiAOvfcI7lhKG+MfM1eweLCytabXXK0UNyf+x70K9Db/5jv4w==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt3nbv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 07:58:37 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17hEYv939185;
	Tue, 1 Dec 2026 07:58:36 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byy01py-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 07:58:36 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B17wUY043254236
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 07:58:30 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 13C1F2004B;
	Tue,  1 Dec 2026 07:58:30 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2D3620040;
	Tue,  1 Dec 2026 07:58:29 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with SMTP;
	Tue,  1 Dec 2026 07:58:29 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 56341)
	id BE1D116086E; Tue, 01 Dec 2026 08:58:29 +0100 (CET)
From: Mahanta Jambigi <mjambigi@linux.ibm.com>
To: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
        kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
        dust.li@linux.alibaba.com, sidraya@linux.ibm.com
Cc: hidayath@linux.ibm.com, pasic@linux.ibm.com, horms@kernel.org,
        tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
        netdev@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>
Subject: [PATCH net-next v3 1/3] net/smc: keep clcsock until socket release
Date: Tue,  1 Dec 2026 08:58:13 +0100
Message-ID: <20261201075815.2159547-2-mjambigi@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: LPp2V_veOwLwgjqMlcCi2WAlLDh3gjqi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzMCBTYWx0ZWRfX8XmmQdgAieVR
 kwpN9Ek8upzaXYiElvYzSGazMEXpY9BaYQGmnW5LRMPLwH/N7yCRp6llcgdfAZL0EQHNSwAnuU0
 LNfgUK/AuxYYjziLMDO/mXsHPVUP5cgv7D3FOIt3hEOfX/tfl+bS7jPk55TCTwt84jRs82KM4Ev
 ZjMoChxQkTf9/y06RufgSqAgJBTJxm1owp8gN3P5sQEQJ8qws9J5EqQbFmWmBLQ2gp311Z2sYJL
 TXPJiv6+gW1cvIqHyfNAnyy5V2dgA4nXcs0Jp3LnSSMp/5XafsWHG3sjiW7Q+UskxXWKGNKob0t
 FxqdUi8vB5XeqjHjSF1bE6P+LCtPTCBNsU6+mhQpILZlDX+Kk6la1rN0O6F5+AIA7zUcKWcna2q
 Rt4RnE3p0hEhuZpZkdMyD9xQ8HnE0l9BQIrt96/VFQo8PNamDWiEcFMyv2uV5rENgPN1O7nmnv2
 qp/QCStP5wqnuYPvV6g==
X-Proofpoint-GUID: 5thT9ZF0EQ1-tq5ktYZzPprwuC7WAzis
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzMCBTYWx0ZWRfX9x2cUOfweOuM
 2q/pC6npE6vTQRszDkV/kVEWCzAJAzGPyFuzxEzI1v1ouEjaB0ggXDnjFdudCBPJEJJcEbqfLq+
 nxQteWJ1pagarDUDE3AlAbKcz/T9cSs=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0e7e2d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=zmzxMRKWTMvrz3c1K5kA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010030

The clcsock of an SMC socket can be freed from asynchronous contexts:
link group termination reaches smc_close_active_abort() and peer close
reaches smc_close_passive_work(), and both can run while the socket is
referenced by an open file. A task that uses the fd then operates on a
released socket; this was found by code inspection, not from a reported
regression.

Free the clcsock only when no socket file can reference it: from the
release paths, and from the abnormal close paths only once the socket
has no file left. __smc_release() now tears the connection down before
releasing the clcsock, which is safe because smc_conn_kill() and
smc_close_passive_work() return early once conn->freed is set, so a
clcsock can stay allocated until the application closes the socket.

Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
---
 net/smc/af_smc.c    |  4 ++--
 net/smc/smc_close.c | 16 +++++++++++++---
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index c0d905140..7415829da 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -313,13 +313,13 @@ static int __smc_release(struct smc_sock *smc)
 	sk->sk_prot->unhash(sk);
=20
 	if (sk->sk_state =3D=3D SMC_CLOSED) {
+		if (!smc->use_fallback)
+			smc_conn_free(&smc->conn);
 		if (smc->clcsock) {
 			release_sock(sk);
 			smc_clcsock_release(smc);
 			lock_sock(sk);
 		}
-		if (!smc->use_fallback)
-			smc_conn_free(&smc->conn);
 	}
=20
 	return rc;
diff --git a/net/smc/smc_close.c b/net/smc/smc_close.c
index 736abfbd2..cf1add1ff 100644
--- a/net/smc/smc_close.c
+++ b/net/smc/smc_close.c
@@ -36,6 +36,14 @@ void smc_clcsock_release(struct smc_sock *smc)
 	mutex_unlock(&smc->clcsock_release_lock);
 }
=20
+/* The clcsock can be released once no socket file can reach it; while a
+ * file is still open, smc_release() releases it.
+ */
+static bool smc_clcsock_can_release(struct smc_sock *smc)
+{
+	return smc->clcsock && !smc->sk.sk_socket;
+}
+
 static void smc_close_cleanup_listen(struct sock *parent)
 {
 	struct sock *sk;
@@ -157,7 +165,8 @@ void smc_close_active_abort(struct smc_sock *smc)
 		sk->sk_state =3D SMC_CLOSED;
 		sk->sk_prot->unhash(sk);
 		smc_conn_free(&smc->conn);
-		release_clcsock =3D true;
+		if (smc_clcsock_can_release(smc))
+			release_clcsock =3D true;
 		sock_put(sk); /* passive closing */
 		break;
 	case SMC_PROCESSABORT:
@@ -169,7 +178,8 @@ void smc_close_active_abort(struct smc_sock *smc)
 		sk->sk_state =3D SMC_CLOSED;
 		sk->sk_prot->unhash(sk);
 		smc_conn_free(&smc->conn);
-		release_clcsock =3D true;
+		if (smc_clcsock_can_release(smc))
+			release_clcsock =3D true;
 		break;
 	case SMC_INIT:
 	case SMC_PEERABORTWAIT:
@@ -452,7 +462,7 @@ static void smc_close_passive_work(struct work_struct=
 *work)
 		    (sock_flag(sk, SOCK_DEAD) || !sk->sk_socket)) {
 			sk->sk_prot->unhash(sk);
 			smc_conn_free(conn);
-			if (smc->clcsock)
+			if (smc_clcsock_can_release(smc))
 				release_clcsock =3D true;
 		}
 	}
--=20
2.50.1 (Apple Git-155)

