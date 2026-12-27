Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356830;
	b=2JIqe9mVGjP7dj1/xWEOrTBbkBshN3AHtJO9kmWpzVuJgQI7ll2mvA2Ksyn9jb0bLupB
	 csBEDEHiZ8ZkzhQjrGaL49P6RJOK5Pty+EijlY0TiTrXZ4KThlTN9BFkpDR4J5stYC0GJ
	 Pg9X8MK3opeA+zgqRRCs/J0PwdVQ9ZOyfxyh4bFGgVpRNlcRShgBlyVShLsst3d4HqPg+
	 leALoVTLVTXMDS7eys0DK/XyHgdCGzRDwTFb0KmNjpZZKTIANKNp5anoi/WKUAOEUxI6Z
	 h7ZZEARDxH1cGHaU4pGij5dGooHQak59LRLCnF9Db8vv48+dOdctvM8vjT02XDvW8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356830;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dtAWxgJHgipk46PI6y0L7SXx6vU0T1H/WOgafPIh1RI=;
	b=yhznVXHsO5QGpfzI3xNzw0SuWOrLlRL6ieHLbFfbypSoL/Bg60Dd99WHqB/Z68d90VyX
	 p7f0nRFv/I4jSRlNyVtYX/tmFArtwz+zAR6Ro5x0nwfhIT1QnrN7Hl4gWtEo8BfvpW0Du
	 EETWl3pFrXhbSnbJRKjgwf7uGJb7PNF2QBlu1hl7oeVd/ONKn2Aq+izKRor44cCbGs9NO
	 ++pLEaeeMltybF/HpiaEnI8Sr8MWNHMxKRz2jcaft9b75Xg1EsXSmkBYN2AHnM4ES4q6M
	 I1L5W7r7so0z4c9A4RyLq5u1MN1VhQQ91agDdoijv6B3e3TrE7XX+Q1rXJ0V4mA+XGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=aCEjOn4c;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561A7606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 07:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=aCEjOn4c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1798356828; x=1798616028;
	bh=dtAWxgJHgipk46PI6y0L7SXx6vU0T1H/WOgafPIh1RI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=aCEjOn4cYkQko3MPvMW0Qc0UrGW3GRCk7rw2qZfp6EpkmI8xw/17AOFbHNhZhUqOE
	 QbDwZgbQXiDZp6zMoN8vXJxRdyDNwRaWb3XQC30l2F3sbNAKzEOlB3tWAQ3QDQAGzs
	 Fe0m63eJwsiHmk4YukqHt7Leouxg5OJkk5a/ja3S2ghEGCv+5NV1bIFe1KJ90MhtEu
	 gu7NKhboVKzdnRexBzqhshfxq8w22yG48Eeo7GnCkI9MaYW5uOjeeMi060gAd1CNFj
	 KpMIS8x4BYPwk14XU7QMjqInVj2B1LxdtVu3Ulhu9RSjPNtsaVMcaq5ZXLZnh9stjx
	 VV97AFQDygUGw==
Date: Sun, 27 Dec 2026 07:33:44 +0000
To: linux-rdma@vger.kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>, Kalesh AP <kalesh-anakkur.purayil@broadcom.com>, Jason Gunthorpe <jgg@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>
Subject: [PATCH] RDMA/bnxt_re: Serialize QP1 DCB updates with QP teardown
Message-ID: <20261227.bug11.31990825bf4123b3@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 0588192a3c6700e4c651a829bf15d6cdad35bcd9
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The DCB work finds QP1 under qp_lock but drops the lock before updating
its DSCP value and issuing the modify command. QP teardown can remove
and free that QP in the resulting window, leaving the DCB work using a
freed QP.

Keep qp_lock across the QP1 lookup, field updates and modify command.
Remove a QP from qp_list under the same lock before beginning teardown,
after the initial udata check has succeeded. An update already in
progress then finishes before teardown starts, and subsequent updates
cannot find the QP. Release the mutex before the hardware teardown and
completion-queue cleanup.

This issue was found with static analysis.

Fixes: 51dc5312dcd9 ("RDMA/bnxt_re: Add support to handle DCB_CONFIG_CHANGE=
 event")
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
LLM assistance was used for the patch and commit message.

 drivers/infiniband/hw/bnxt_re/ib_verbs.c |  8 +++---
 drivers/infiniband/hw/bnxt_re/main.c     | 33 +++++++++---------------
 2 files changed, 17 insertions(+), 24 deletions(-)

diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniband/=
hw/bnxt_re/ib_verbs.c
index 811f59f..1f0d572 100644
--- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
+++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
@@ -1019,6 +1019,11 @@ int bnxt_re_destroy_qp(struct ib_qp *ib_qp, struct i=
b_udata *udata)
 =09if (rc)
 =09=09return rc;
=20
+=09/* Stop asynchronous users from finding the QP before tearing it down. =
*/
+=09mutex_lock(&rdev->qp_lock);
+=09list_del(&qp->list);
+=09mutex_unlock(&rdev->qp_lock);
+
 =09bnxt_re_debug_rem_qpinfo(rdev, qp);
=20
 =09bnxt_qplib_flush_cqn_wq(&qp->qplib_qp);
@@ -1041,9 +1046,6 @@ int bnxt_re_destroy_qp(struct ib_qp *ib_qp, struct ib=
_udata *udata)
 =09if (ib_qp->qp_type =3D=3D IB_QPT_GSI && rdev->gsi_ctx.gsi_sqp)
 =09=09bnxt_re_destroy_gsi_sqp(qp);
=20
-=09mutex_lock(&rdev->qp_lock);
-=09list_del(&qp->list);
-=09mutex_unlock(&rdev->qp_lock);
 =09atomic_dec(&rdev->stats.res.qp_count);
 =09if (qp->qplib_qp.type =3D=3D CMDQ_CREATE_QP_TYPE_RC)
 =09=09atomic_dec(&rdev->stats.res.rc_qp_count);
diff --git a/drivers/infiniband/hw/bnxt_re/main.c b/drivers/infiniband/hw/b=
nxt_re/main.c
index fa0e132..d69fe99 100644
--- a/drivers/infiniband/hw/bnxt_re/main.c
+++ b/drivers/infiniband/hw/bnxt_re/main.c
@@ -324,36 +324,27 @@ static bool bnxt_re_is_qp1_qp(struct bnxt_re_qp *qp)
 =09return qp->ib_qp.qp_type =3D=3D IB_QPT_GSI;
 }
=20
-static struct bnxt_re_qp *bnxt_re_get_qp1_qp(struct bnxt_re_dev *rdev)
-{
-=09struct bnxt_re_qp *qp;
-
-=09mutex_lock(&rdev->qp_lock);
-=09list_for_each_entry(qp, &rdev->qp_list, list) {
-=09=09if (bnxt_re_is_qp1_qp(qp)) {
-=09=09=09mutex_unlock(&rdev->qp_lock);
-=09=09=09return qp;
-=09=09}
-=09}
-=09mutex_unlock(&rdev->qp_lock);
-=09return NULL;
-}
-
 static int bnxt_re_update_qp1_tos_dscp(struct bnxt_re_dev *rdev)
 {
 =09struct bnxt_re_qp *qp;
+=09int rc =3D 0;
=20
 =09if (!bnxt_qplib_is_chip_gen_p5_p7(rdev->chip_ctx))
 =09=09return 0;
=20
-=09qp =3D bnxt_re_get_qp1_qp(rdev);
-=09if (!qp)
-=09=09return 0;
+=09mutex_lock(&rdev->qp_lock);
+=09list_for_each_entry(qp, &rdev->qp_list, list) {
+=09=09if (!bnxt_re_is_qp1_qp(qp))
+=09=09=09continue;
=20
-=09qp->qplib_qp.modify_flags =3D CMDQ_MODIFY_QP_MODIFY_MASK_TOS_DSCP;
-=09qp->qplib_qp.tos_dscp =3D rdev->cc_param.qp1_tos_dscp;
+=09=09qp->qplib_qp.modify_flags =3D CMDQ_MODIFY_QP_MODIFY_MASK_TOS_DSCP;
+=09=09qp->qplib_qp.tos_dscp =3D rdev->cc_param.qp1_tos_dscp;
+=09=09rc =3D bnxt_qplib_modify_qp(&rdev->qplib_res, &qp->qplib_qp);
+=09=09break;
+=09}
+=09mutex_unlock(&rdev->qp_lock);
=20
-=09return bnxt_qplib_modify_qp(&rdev->qplib_res, &qp->qplib_qp);
+=09return rc;
 }
=20
 static int bnxt_re_init_dcb_wq(struct bnxt_re_dev *rdev)

