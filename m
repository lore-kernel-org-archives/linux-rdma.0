Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762726;
	b=V++H4iMIz+KaPRJvsXKI11DXx1exx1omsOJ9KgKLY1YrrBfJ9iGLLMJw0V8DQVPx4L9J
	 7NXdk60pUMe8K/2DKnOKCxpDfKp58mLN2+0se66dNdnSauSw761E9QS9MuTGoJvuDDptz
	 GpoKhExV2HBbms0wVYP9+EJC9FZiwCtoSBVKUE+uCbpiSi+ZrW/+cmLGv14oxkeprZL0O
	 ZplC5kFzMDQBiY0Z5fWZDP26t1HUxLl3QE2uhrQ96yqdoW/XAf2B8Cp3i1ZUt1tR5zOgj
	 2BVsKOvO6kJSCCpvRBoSv0nA24coLyerVW+l30NQ2qvOD/lgpQ/vufEt9OBtR2J6rbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=RuTmR+eFlJEYiVB1GbEDertRbHRE+a6BCSMZcIAnAiY=;
	b=UAQB1jajLycUoFLyk3WgjNB/YncHyiM6HoshcNPe4SKWKC4OAD3qLAsEkSwwC2FdEJBA
	 tfd2qP/23iJs5Dv7z8mWuOJsv29x6CZrRb9eNFWzxEI92LXYDSv4FBNM5tdqH4HKO4cik
	 gi3pORwnmnkUZ93QRC4POpl1oDL5KB+5sF1rnQSvPhOqNlIvKcZLnfuflXXtNBImjRRRy
	 0Qp91URzG7uaP2gwAAdXNDf8sUW3WNxwtxz/YOyDUKhaUrasxLkAWAhG8lxwOV39jsTUk
	 F+lyzgoa2b3X8I5S9R8vN4YOMCGQz5a7lDNHVAgJU4ZuxAQlwAyIwD96sOTFDP8sHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAY4M+iw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD505606A685
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 00:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD505606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAY4M+iw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so54467735e9.1
        for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 16:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762723; x=1799367523; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RuTmR+eFlJEYiVB1GbEDertRbHRE+a6BCSMZcIAnAiY=;
        b=vAY4M+iw92uNbPC0X1nBpBcnqQBKnxBfaeFr5GdxXvouEcTxLk+uG0inoL6e29TDKf
         oPdydICTtIKjL8ZSwzbqoUIFG3il1hgu40YPJb1XK/OXvoUv0IJJ+Se+w9SgPHwWYyq/
         JVCusd9XQzk5cE9AVJ2p81co6vDMzAOmkXuaAmlHy2VB87bUale/DnTXcauC3wN1tfdF
         pehZkUGG2Zr9Q6aQe7ezR98nrnSHwyR1Iusa2XTFbOhJctRmdr790WvnQ1TA06KQ/5LZ
         96F/YEH8P1+LTH5DGsUEeq5V+dbGeI7rTLlzrzuxzzMM666Y6atWOq7b3pQVtFQVznsr
         obVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762723; x=1799367523;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RuTmR+eFlJEYiVB1GbEDertRbHRE+a6BCSMZcIAnAiY=;
        b=P23XWw6EJvkKMk6fSG3yKxqNvK3P1CICzPJSPscCut9PM4/s77abd0qLjNbOLLmIHS
         pVRiioJVrowihO3SQGc4JCnCruxaS2kf+8AGr1Cy/5lBqO8ohQ1fynh4rLMo78k1jXtv
         gGHXDQuR5G/80qoI/LIO1SdSltLPt5CO8i4fXeMvDOiQCnM5XxCX+Sai17NJq3jczycI
         BAtRGZvIUi/KzSSLh5D8U1Z7mQd6+25FUuJBlEXK9J/UQx6lAoDEoNUR1y0QJemrKjnB
         Bb926hu+vKUrIYPXb1Q8qpAzqbIwlhv9Y115WGw3zJCLM5e2psQQ3gi0pZaPQiz1TQo/
         Gz/Q==
X-Gm-Message-State: AB4q+uH4yQDVHgmLpomvSkt1qERv9+dp0BZBwsTOQqqihPRcEucq+WRa
	lFoN7h4TaGDZzAvh8qB8NBnAiHw4L/B8uGcnle6YiuzDCwkqmq7lybfEB43yQASA
X-Gm-Gg: AZFdTZeJP7tt0imRLGr1UKBmSQ0U9BpMIn9IOuFYvG7EPXcdlDrotRgWpQVS3CfK2db
	Qsuig687dp6JAHrdXMo1CHvNuk+m1l+1pZfSgJ+yxJdbsPUmcI2o4GyxOWaScf8SV/Maxand9c6
	5cj1fs20qSubOHDgX42MTnv6p8PWA85SVKCqLWre9CeAsrXrANp6EVxXUcW0Sw7QvA91DtIYZaC
	Ge2c6epjxaq4gcrx10Jqpfm1XWONN//Do4vzVELE4WrDIYfi3B9UMe0S4mPLFGFPvFzOfcHF+rW
	KNICeaw9Xy17Z/gvJpH00svn60wr1m5mc8saG6b4VGp/+JPLbnLO63FYncj/5i/lvwJtWzhklDr
	JVH5z1z7zUrZD9B9/T+KAQIJR/o/oTQDGodZlXbHDzDrP+ujug6njbsWTflT4qrnYT8py/h+zbM
	Lk+sp1GBXVXlldzQ6e2tX2k7KXx0ygmLotM70sZ0Fhyt5H1OF4EJ4+Qt5Q8Ye5i5Gykm9u9Gs51
	qBLBJ908I8FeTB0ocEW8xnk1my8r6cieX+dhRWSpDQBumMXOq/yxHMcnEKAjGFakO4fF746rPMf
	06LvkBRzC31NfWqnj2G2b0IQOS9HZpqzPOY7ShTuBp/iQUOfCzMQ53ipsw==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdcf8911b6mr487136075e9.10.1798762723112;
        Thu, 31 Dec 2026 16:18:43 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm419587815e9.1.2026.12.31.16.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:18:42 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:37 +0300
Subject: [PATCH] IB/rdmavt: bound num_sge of receive WQEs from user space
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-rdmavt-rwqe-num-sge-v1-1-8b8a9a42e190@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3aKU3MSyEt2i8sJU3bzSXN1ioJIUw0RLS8skY4OkRFMloM6CotS
 0zAqwqdGxEH5xaVJWanIJyCil2loA+BbjGHcAAAA=
X-Change-ID: 20261230-rdmavt-rwqe-num-sge-d1a999b30ba5
To: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762721; l=5481;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=uVpUryVNeAUVc1er0kmHBx8AlRzSD/u0Va3ytG21QTg=;
 b=RuPgc7pAWaC/VQ6bRFSaTAcyHmJZ1h4ysvwb4su04XKQ3yySH/vBfcYxs9wRiOLYAkRGUSerA
 dKESraGPGSpA0yof+bbioZa0BDTXnfh9h1XhhRqp91aNk7ajx/7wVlo
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

For a QP or SRQ created from user space, the receive queue is a
vmalloc_user() ring that rvt_mmap() maps writable, and the provider
library posts receive WQEs straight into it. init_sge() then walks
wqe->num_sge entries of such a WQE and fills qp->r_sg_list, which has
room for max_sge - 1 entries, without checking num_sge. num_sge is a
u8, so a user can make the receive path write up to 254 struct rvt_sge
past r_sg_list. The SGEs are also re-read from the ring after
rvt_lkey_ok() has checked them.

rvt_modify_srq() copies the same num_sge entries from the old ring into
the new one when an SRQ is resized, writing past the slot and up to
several KB past the end of the new ring.

Read num_sge and the SGEs once and reject WQEs with more SGEs than the
queue was created with. rvt_post_recv() already does this for kernel
QPs.

Fixes: 832369fa6410 ("IB/{hfi1, qib, rdmavt}: Move logic to allocate receive WQE into rdmavt")
Fixes: b8f881b913f3 ("IB/rdmavt: Add srq functionality to rdmavt")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Any process that can open the uverbs device of an hfi1 port can reach
this through the receive ring it posts to. Based on current mainline
(f69035c81d). No reproducer was run and I have no OPA hardware.
Build-tested with LLVM=1 W=1 and INFINIBAND_HFI1=m.

The rvt_cast_sge() helper loses its last user and is dropped; the SGE
is now copied field by field into a local struct ib_sge.
---
 drivers/infiniband/sw/rdmavt/qp.c  | 47 +++++++++++++++++++-------------------
 drivers/infiniband/sw/rdmavt/srq.c | 12 +++++++---
 2 files changed, 32 insertions(+), 27 deletions(-)

diff --git a/drivers/infiniband/sw/rdmavt/qp.c b/drivers/infiniband/sw/rdmavt/qp.c
index 3602b9ff21..43e91e4ecb 100644
--- a/drivers/infiniband/sw/rdmavt/qp.c
+++ b/drivers/infiniband/sw/rdmavt/qp.c
@@ -2239,29 +2239,14 @@ int rvt_post_srq_recv(struct ib_srq *ibsrq, const struct ib_recv_wr *wr,
 	return 0;
 }
 
-/*
- * rvt used the internal kernel struct as part of its ABI, for now make sure
- * the kernel struct does not change layout. FIXME: rvt should never cast the
- * user struct to a kernel struct.
- */
-static struct ib_sge *rvt_cast_sge(struct rvt_wqe_sge *sge)
-{
-	BUILD_BUG_ON(offsetof(struct ib_sge, addr) !=
-		     offsetof(struct rvt_wqe_sge, addr));
-	BUILD_BUG_ON(offsetof(struct ib_sge, length) !=
-		     offsetof(struct rvt_wqe_sge, length));
-	BUILD_BUG_ON(offsetof(struct ib_sge, lkey) !=
-		     offsetof(struct rvt_wqe_sge, lkey));
-	return (struct ib_sge *)sge;
-}
-
 /*
  * Validate a RWQE and fill in the SGE state.
  * Return 1 if OK.
  */
-static int init_sge(struct rvt_qp *qp, struct rvt_rwqe *wqe)
+static int init_sge(struct rvt_qp *qp, struct rvt_rwqe *wqe, u32 max_sge)
 {
-	int i, j, ret;
+	u32 i, num_sge;
+	int j, ret;
 	struct ib_wc wc;
 	struct rvt_lkey_table *rkt;
 	struct rvt_pd *pd;
@@ -2273,16 +2258,30 @@ static int init_sge(struct rvt_qp *qp, struct rvt_rwqe *wqe)
 	ss = &qp->r_sge;
 	ss->sg_list = qp->r_sg_list;
 	qp->r_len = 0;
-	for (i = j = 0; i < wqe->num_sge; i++) {
-		if (wqe->sg_list[i].length == 0)
+	j = 0;
+	/*
+	 * The WQE of a user QP or SRQ is in a ring that user space maps
+	 * writable, so read each field once and bound num_sge by the size
+	 * of r_sg_list.
+	 */
+	num_sge = READ_ONCE(wqe->num_sge);
+	if (unlikely(num_sge > max_sge))
+		goto bad_lkey;
+	for (i = 0; i < num_sge; i++) {
+		struct ib_sge sge = {
+			.addr = READ_ONCE(wqe->sg_list[i].addr),
+			.length = READ_ONCE(wqe->sg_list[i].length),
+			.lkey = READ_ONCE(wqe->sg_list[i].lkey),
+		};
+
+		if (sge.length == 0)
 			continue;
 		/* Check LKEY */
 		ret = rvt_lkey_ok(rkt, pd, j ? &ss->sg_list[j - 1] : &ss->sge,
-				  NULL, rvt_cast_sge(&wqe->sg_list[i]),
-				  IB_ACCESS_LOCAL_WRITE);
+				  NULL, &sge, IB_ACCESS_LOCAL_WRITE);
 		if (unlikely(ret <= 0))
 			goto bad_lkey;
-		qp->r_len += wqe->sg_list[i].length;
+		qp->r_len += sge.length;
 		j++;
 	}
 	ss->num_sge = j;
@@ -2400,7 +2399,7 @@ int rvt_get_rwqe(struct rvt_qp *qp, bool wr_id_only)
 		RDMA_WRITE_UAPI_ATOMIC(wq->tail, tail);
 	else
 		kwq->tail = tail;
-	if (!wr_id_only && !init_sge(qp, wqe)) {
+	if (!wr_id_only && !init_sge(qp, wqe, rq->max_sge)) {
 		ret = -1;
 		goto unlock;
 	}
diff --git a/drivers/infiniband/sw/rdmavt/srq.c b/drivers/infiniband/sw/rdmavt/srq.c
index 8122b46ed4..83003da374 100644
--- a/drivers/infiniband/sw/rdmavt/srq.c
+++ b/drivers/infiniband/sw/rdmavt/srq.c
@@ -194,12 +194,18 @@ int rvt_modify_srq(struct ib_srq *ibsrq, struct ib_srq_attr *attr,
 		p = tmp_rq.kwq->curr_wq;
 		while (tail != head) {
 			struct rvt_rwqe *wqe;
-			int i;
+			u32 i, num_sge;
 
 			wqe = rvt_get_rwqe_ptr(&srq->rq, tail);
+			/* the old ring is user writable */
+			num_sge = READ_ONCE(wqe->num_sge);
+			if (num_sge > srq->rq.max_sge) {
+				ret = -EINVAL;
+				goto bail_unlock;
+			}
 			p->wr_id = wqe->wr_id;
-			p->num_sge = wqe->num_sge;
-			for (i = 0; i < wqe->num_sge; i++)
+			p->num_sge = num_sge;
+			for (i = 0; i < num_sge; i++)
 				p->sg_list[i] = wqe->sg_list[i];
 			n++;
 			p = (struct rvt_rwqe *)((char *)p + sz);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-rdmavt-rwqe-num-sge-d1a999b30ba5

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

