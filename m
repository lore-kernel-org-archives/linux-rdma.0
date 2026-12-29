Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798547766;
	b=2iDllKHfNZCqA2MijsjNf4CoVOXBIZflMKQkVceI+aiay3/ERyKvJIqb3CHNE/ZZK9ub
	 dGu1Ud5lrrPIY0jCV0YSuO57kP/I6rYMbbHgPJfcMEuG6vxanh78aUnJ4okI2kngGxFt2
	 ueXy6UDlJEN3vMm9361V52xLJhV1w+gFUoGyRe9zyIPjydFZPC7TS5GtP3pVYVy9Unnk9
	 7njJFBq73gmeoUSkTe3TjMjyorsZCFGzT9QRoxooZD8XTvvzP6bHZy96hlmYeiFGuVINM
	 zD73rv1elXlj+3h2ekOqEfGpupNcrn9PZSzLVI25IoxiU6f1TaXPcGm2imY67MlIHWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547766;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=24FV6hhSR3pi//a8xJpkDnEOeF37kr8r7SHCw/UEe/Q=;
	b=xgG6abUvb34QoA/2Wep8oS9ukM7+FAbbNHN1NvrWorcvVGVFplmc6WvPrBGC4ieNjigC
	 Nf/TtsdqJ5dIbtYeo0FlWUEOjHZAcxcKwT3LpMwekCig9DNmvLmn6zSPJEzELkUIiufAo
	 xNqamLSsyMqfphQ2pKuGQo3fO29tJqQhejTGKQS/u9CItoJRn4sF06C1VR0KLHNOT9Y6w
	 RSj8BMHpLFZnrsC8VZv+mmeV0zfrE97ospZ3hGnFtSn8uXICWO+ukeby1K2gOI1HJMONn
	 EubLW1QkBJ/MEo8K5AcZMN9QONoTAgV0L0+XSaKsAmbCL3tKIpjyA9ZSNcnYttuI56g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmgUTXSp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AC8606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 12:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmgUTXSp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798547766;
	b=x3TwwZ0z49r/PpSWF+pHrEA6EpWdC9GSMFxBOM1Q6VilBRnN/rS5MmntQQNRKk4DmJn0
	 qqmZEkaAiW8Iq+yNHrIUH+odIXzg/qsMk/C7orFn02SF7ezs1+tLrJ5A5uFTaDx7doNPW
	 Alujp6F7L6YFyqNf+V5CKYqqvg/TBym+Ka6xyYc1Doaci+MoBTHBLTWHLggJCOmWmgjtD
	 Md3aj/SNk9yHu7zBrAoXX9rCR+NQucZBA8v3rHjQPC1LWKxKTydG34bcRVxUz87dJNjuQ
	 +QblTzmEHm9O7KCrFwglndhU5Sx35nfqVHaU9ZaJ+12govs1VFy33ghgXkQJGNxAoLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798547766;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=24FV6hhSR3pi//a8xJpkDnEOeF37kr8r7SHCw/UEe/Q=;
	b=DwaTz4v9GPGD2q9NgW6gJ4x8sh9t/4KrBncG+qxQjipGMXxTyddSz2Eal2EdcJTVft4X
	 7JN0zGECwFDtMqLU45cEFk7GCi7taB4/K+Wnm+KZ8qs2dTWdAoEQoYQjI37rVLWqf1oyd
	 yP7MuwHAz0b/8OdGKZyIZqfEm8pexBAW8Q4qG+Rxh5P/m24nBiylCjCZ/B4+PdfR4E6ru
	 2UbpaLQFSZxquEDkiPQ9lpVdm6wZrh47elIkPI4yOCAD75q81FXUiVAEThGEnQMYqXUIL
	 rp4SCMCx9XQJqCOilabnPhqSOva23N3lTyB3ugyOvBtsc745IHmyMdH35MjJK2Tv+FQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 08DD71F000DA;
	Tue, 29 Dec 2026 12:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547766;
	bh=24FV6hhSR3pi//a8xJpkDnEOeF37kr8r7SHCw/UEe/Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MmgUTXSp5CR1pmGAyUn7EZLrycjh1O8fQSsLG3GB5154BazFmaRWcvaaPWyoLpe4N
	 lbccDq4SZHR5tsNxRZznndhg6qa/5V9KwVAw5lLAZ5LQAX7f7/MG/YWe3U0QSIbZg4
	 v9qDj0t32MoAJ6adhAsXqGqfptpIOdlP7KvCAKaDOX40Tvx+SMWGlqJyiqT+uZVvPk
	 bYEWMVedahQ8Fyd4SQrJrzY1U6yl4qOMhcnN2xRpHUFzKi1Xf/cg5wlx+7hvgfOX+h
	 p2Hdejsr0HmpHWMa4+LbgEf4iJvb5PuS1g02onwGCDIk5k8ITmJZ0vQEfFvEhG+uGU
	 cvZDMq46Q9vWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DAB25865C;
	Tue, 29 Dec 2026 12:36:05 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:36:03 +0200
Subject: [PATCH rdma-next] RDMA/siw: Associate QP and CEP under the QP
 state lock in siw_connect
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-siw-cep-v1-1-262b4b17ced0@akamai.com>
X-B4-Tracking: v=1; b=H4sIADKpM2sC/yWMwQ6CMBAFf4Xs2U1kNQX9FcMB2ocsiZV0UUkI/
 26V42Qms5IhKYyuxUoJbzV9xgzloSA/tPEO1pCZ5CiuFKnZ9MMeE1dVdwk13PnkhHI9JfS6/E8
 3SuHRcsQyU7Mre3Uj/Pw70bZ9AaITq4N2AAAA
X-Change-ID: 20261228-siw-cep-77b9d8e64362
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798547765; l=3506;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=zoG5yE/TkSkKwaVPve2uaxiEzYtmS6s7jxHl70rHtiQ=;
 b=LzsunHwnRGwKQxuqbI/yLGvJ3e69J//dV7ltot8zuyrf7Inge7Ffp/EH9pV7K9VB4h1N7b6Eb
 w4gWXeClT8VBOflL1CDg89+RxKSFy4ygJ+aMaewetDNdv9ZICawuDM3
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com

From: Arad Cohen <arcohen@akamai.com>

siw_connect() sets qp->cep and drops it on its error path without
qp->state_lock, racing with modify_qp() to ERROR, so the cep reference
can be put twice.

An unprivileged user who controls the TCP peer can hit this by resetting
the connection while another thread moves the QP to ERROR:

  BUG: KASAN: slab-use-after-free in siw_cep_set_inuse+0x2a4/0x310
  Read of size 4 at addr ffff8880027c6028 by task kworker/u16:0/13
  Workqueue: siw_cm_wq siw_cm_work_handler
  Call Trace:
   siw_cep_set_inuse+0x2a4/0x310
   siw_cm_work_handler+0xa3/0x2490
   process_one_work+0x6b2/0x1120
   worker_thread+0x4c7/0xd30
  Freed by task 113:
   kfree+0x1c4/0x390
   siw_connect+0xccc/0x1730
   iw_cm_connect+0x360/0x780
   rdma_connect_locked+0xb92/0x1950
   rdma_connect_ece+0xe7/0x130
   ucma_connect+0x24a/0x310
   ucma_write+0x199/0x2c0

Associate and disassociate the cep under qp->state_lock, and only drop
the reference if qp->cep still points to this cep.

Found with an AI-assisted code review.

Fixes: 6c52fdc244b5 ("rdma/siw: connection management")
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Co-developed-by: Shahak Morag <smorag@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM) as uid 1000:
without the patch KASAN reported within the first 1000 attempts in 2 of 2
runs; with it there was no report in 2 runs of 40000 attempts each.
A reproducer is available to the maintainers on request.
---
 drivers/infiniband/sw/siw/siw_cm.c | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/sw/siw/siw_cm.c b/drivers/infiniband/sw/siw/siw_cm.c
index 0fe1d16f291c..f99bc7c33caa 100644
--- a/drivers/infiniband/sw/siw/siw_cm.c
+++ b/drivers/infiniband/sw/siw/siw_cm.c
@@ -1483,16 +1483,23 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 	}
 	siw_cep_set_inuse(cep);
 
-	/* Associate QP with CEP */
-	siw_cep_get(cep);
-	qp->cep = cep;
-
 	/* siw_qp_get(qp) already done by QP lookup */
 	cep->qp = qp;
 
 	id->add_ref(id);
 	cep->cm_id = id;
 
+	/* Associate QP with CEP */
+	down_write(&qp->state_lock);
+	if (qp->attrs.state > SIW_QP_STATE_RTR) {
+		up_write(&qp->state_lock);
+		rv = -EINVAL;
+		goto error;
+	}
+	siw_cep_get(cep);
+	qp->cep = cep;
+	up_write(&qp->state_lock);
+
 	/*
 	 * 4: Allocate a sufficient number of work elements
 	 * to allow concurrent handling of local + peer close
@@ -1578,7 +1585,9 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 	siw_dbg(id->device, "failed: %d\n", rv);
 
 	if (cep) {
-		siw_socket_disassoc(s);
+		/* Not yet associated if we failed before siw_cep_socket_assoc(). */
+		if (cep->sock)
+			siw_socket_disassoc(s);
 		sock_release(s);
 
 		cep->qp = NULL;
@@ -1586,8 +1595,16 @@ int siw_connect(struct iw_cm_id *id, struct iw_cm_conn_param *params)
 		cep->cm_id = NULL;
 		id->rem_ref(id);
 
-		qp->cep = NULL;
-		siw_cep_put(cep);
+		/*
+		 * A concurrent QP state change may already have dropped
+		 * the association.
+		 */
+		down_write(&qp->state_lock);
+		if (qp->cep == cep) {
+			qp->cep = NULL;
+			siw_cep_put(cep);
+		}
+		up_write(&qp->state_lock);
 
 		cep->state = SIW_EPSTATE_CLOSED;
 

---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261228-siw-cep-77b9d8e64362

Best regards,
--  
Shahak Morag <smorag@akamai.com>


