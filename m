Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574154;
	b=pGXXkUAE/0fQ+qPa4W9FelyIsIiiUk8+9YUnTxVuSBHk4Qv6hpWIrOhfJGuOQR4ajR9t
	 Sm0I4mprRVaKJlSrBwrGOgINHLFlPIqeDfIUeKRtAJNK6ol+WpnZiAKPbBmdf5ZbICjCl
	 36fKAbdWgo0/KAMycMdl6nYBLA2PSZ8djtOk4AZ42LD6coDYSuklUdIUOmnxrQKikX8ht
	 879sF30HgRdgu9edZWv8FOMfluBZOqTywt7OwzS0thQFskJBw3kPURM241DdHvFOCyhWE
	 5dUsgZ4boZt5yrYRsfj23fzjJf0QmqQ3N1ZxovSqAua/lLlOg4bFRt61PedMis86v3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/8hScRFesYcIrCTbdjWbJxHzaVNOen4SXJedTcvNt94=;
	b=1bW5pDzB6yLrgO3OpCadeZmA1+Jjn5xeP46GZk42sJ6CWBvzC8UDXarfwXgbXIYHaoK+
	 dLmZQTDGY13m7uzssXEZOgU0i+xAx3OubuQ92ylPj0DpzqBJ2Kcnh5CL1RPvQT+CzCkue
	 0uaI/3ss/V2nWNs+t74CoI8Aaqq1+4FwrhNSJhiiJ7ABYH8dkiY8O5K87kV+TUXKu2Z/a
	 Y/UqcxPnoTi+czpqVUvS+tgQU2dXEP4QNC2FHf4rzzpm8Myqj7XgH635pHQVhDCNI95un
	 fetzcMKVYnKxuA/KALXL4r0R1i2nrpl5At7arBf+Mo2RcxIM7EkVqzvmdjEwnVbVuKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zgqg+exV;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D4E606A335
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 19:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D4E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zgqg+exV
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so7022714a91.2
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 11:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798574153; x=1799178953; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8hScRFesYcIrCTbdjWbJxHzaVNOen4SXJedTcvNt94=;
        b=Zgqg+exVSK5TneMJSlAUBPN+dmtZG3UCkFniXwQP8OjSnJf8pO8k3/ikIgnwfEjY9J
         EEW/+t9jqKfIqLRRUQ9lu9yQ+mm6dBAnswR8c0jK3itC+wqYtL4mMXIXcJr0BlrjK42F
         pAqEJksHCIMSViw+8szh9NQmp5HBL8tK2HiDUP1io4H7I2ylD9ZO2b3W/cBX1tIK3rex
         a+vqXxJZia3g2HuiohH6/LsYAQQ3yrizL9nywKZQUNz1aA/f+M2BZjuNQBSbO7KqqC/0
         uPCPJyshymSJtXTsZHD/0rgvPdmzWTa29gXVVWllOYi3X/N4zQhyHOWI997dEtbCg54y
         /nQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574153; x=1799178953;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8hScRFesYcIrCTbdjWbJxHzaVNOen4SXJedTcvNt94=;
        b=qn340tdktDoaJVhRNeOqXKZih6ZIIAyIYDMAB/grjecFryhHJmzuSfghW/n3likyI4
         vw0EN1zGxZh3yV+1ywkj8CNeYeSfUvrw5ZnGlyIR21UyIwMuo2hOn/hxqGSKueKdcrXR
         YcsvQxBN+1etaspTiMatmCpFUpBB7Ty0TqcWOVehub1XvEYKQ+kuprzOENDLmd0x0dyE
         a9Z9s2ZCbP2O1BvFd3MSGgQR+Rtp3qKgGI2c27Tg3+JriDWAjtnwitPEOzs4LDknN/Ph
         Kdu59eYO34T0aFSu7jZq21at2S3UOSVRyRB7LUqyRzjYPRfVlxWr4rxejcatVZXy6V9U
         k2Qg==
X-Forwarded-Encrypted: i=1; AL+hErEYA57P687Fw75eSmLt363brtgWzDhhFjjsX0YTNwjBUsuc3tMKZkTx/fjAoJ8ZQUJe81t9lajSHcQD@vger.kernel.org
X-Gm-Message-State: AB4q+uF3hks3PgCT5vL6jlHbm7TGttOn8pRW0xPBYXmbrVHSc2vYA6Kr
	r0hT4C7tg5NZMNX21ZC3fBsbVHb+4Siojo+AXNwbiNGf+mwxWWd4PPJenfRHS3viz7SF+fKbnGR
	5NLVikkQeqXkYcW5AmXM2SF8XYzS/XzsToQ==
X-Received: from pjni8.prod.google.com ([2002:a17:90a:8388:b0:3b8:4be7:3b2d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:c097:b0:3bb:b5bc:ef80 with SMTP id 98e67ed59e1d1-3bbbb450b1bmr13038252a91.14.1798574153084;
 Tue, 29 Dec 2026 11:55:53 -0800 (PST)
Date: Tue, 29 Dec 2026 19:55:52 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229195551.248504-2-rathodpriyank@google.com>
Subject: [PATCH rdma-next] RDMA/irdma: Complete atomic AH creation on the CQP request
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: Jacob Moroni <jmoroni@google.com>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	Mustafa Ismail <mustafa.ismail@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Non-sleeping AH creation polls ah_valid, which irdma_gsi_ud_qp_ah_cb()
sets from the CQP completion callback. If the poll times out, the caller
frees the AH while the request is still pending, and the late callback
writes into freed memory.

Complete the refcounted cqp_request->comp from the callback instead,
poll completion_done(), fail with -EIO on completion error, and set
ah_valid in the caller only after a successful completion. The sleeping
path already sets ah_valid in irdma_ah_cqp_op(), so drop the now-unused
irdma_gsi_ud_qp_ah_cb().

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Split out from the earlier irdma unreachable-PCI series per Jacob
Moroni's review feedback [1].

Verified with an out-of-tree KUnit reproducer in QEMU x86_64
(CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y, CONFIG_PROVE_RAW_LOCK_NESTING=y,
CONFIG_DEBUG_ATOMIC_SLEEP=y; not tested on bare-metal hardware):
- Before: timeout followed by freeing the AH and delivering the late CQP
  completion triggers KASAN slab-use-after-free in
  irdma_gsi_ud_qp_ah_cb(); op_ret_val != 0 spins until -ETIMEDOUT;
  compl_info.error with op_ret_val == 0 succeeds silently.
- After: 7/7 subtests pass with 0 KASAN/lockdep warnings (dynamic and
  pooled cqp_request reuse, hard-IRQ CCQ CQE delivery under
  spin_lock_bh(), prompt -EIO on op_ret_val/error, rf->reset unwind,
  sleeping create_hw_ah, and timeout + kfree(ah) + late completion).

Build-tested with W=1 C=2 KCFLAGS="-Werror" across x86_64 (m/y) and
i386.

[1] https://lore.kernel.org/linux-rdma/CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com/

 drivers/infiniband/hw/irdma/main.h  |  1 -
 drivers/infiniband/hw/irdma/utils.c | 14 -----
 drivers/infiniband/hw/irdma/verbs.c | 83 ++++++++++++++++++++++-------
 3 files changed, 65 insertions(+), 33 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 813d0eb33ec8..e7e9c13d82cb 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -566,7 +566,6 @@ int irdma_ah_cqp_op(struct irdma_pci_f *rf, struct irdma_sc_ah *sc_ah, u8 cmd,
 		    bool wait,
 		    void (*callback_fcn)(struct irdma_cqp_request *cqp_request),
 		    void *cb_param);
-void irdma_gsi_ud_qp_ah_cb(struct irdma_cqp_request *cqp_request);
 int irdma_inetaddr_event(struct notifier_block *notifier, unsigned long event,
 			 void *ptr);
 int irdma_inet6addr_event(struct notifier_block *notifier, unsigned long event,
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 89c83c36f29b..c27a0261ef97 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -2104,20 +2104,6 @@ void irdma_puda_free_ah(struct irdma_sc_dev *dev, struct irdma_sc_ah *ah)
 	kfree(ah);
 }
 
-/**
- * irdma_gsi_ud_qp_ah_cb - callback after creation of AH for GSI/ID QP
- * @cqp_request: pointer to cqp_request of create AH
- */
-void irdma_gsi_ud_qp_ah_cb(struct irdma_cqp_request *cqp_request)
-{
-	struct irdma_sc_ah *sc_ah = cqp_request->param;
-
-	if (!cqp_request->compl_info.op_ret_val)
-		sc_ah->ah_info.ah_valid = true;
-	else
-		sc_ah->ah_info.ah_valid = false;
-}
-
 /**
  * irdma_prm_add_pble_mem - add moemory to pble resources
  * @pprm: pble resource manager
diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index a306d178866c..ee8223e19d1b 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -5584,38 +5584,85 @@ static int irdma_detach_mcast(struct ib_qp *ibqp, union ib_gid *ibgid, u16 lid)
 	return 0;
 }
 
-static int irdma_create_hw_ah(struct irdma_device *iwdev, struct irdma_ah *ah, bool sleep)
+static void irdma_ah_create_atomic_cb(struct irdma_cqp_request *cqp_request)
+{
+	complete(&cqp_request->comp);
+}
+
+static int irdma_create_hw_ah_atomic(struct irdma_device *iwdev,
+				     struct irdma_ah *ah)
 {
 	struct irdma_pci_f *rf = iwdev->rf;
+	const u64 tmout_ms = irdma_get_timeout_threshold(&rf->sc_dev) *
+		CQP_COMPL_WAIT_TIME_MS;
+	struct irdma_cqp_request *cqp_request;
+	struct cqp_cmds_info *cqp_info;
 	int err;
 
-	err = irdma_alloc_rsrc(rf, rf->allocated_ahs, rf->max_ah, &ah->sc_ah.ah_info.ah_idx,
-			       &rf->next_ah);
-	if (err)
-		return err;
+	cqp_request = irdma_alloc_and_get_cqp_request(&rf->cqp, false);
+	if (!cqp_request)
+		return -ENOMEM;
+
+	if (cqp_request->dynamic)
+		init_completion(&cqp_request->comp);
 
-	err = irdma_ah_cqp_op(rf, &ah->sc_ah, IRDMA_OP_AH_CREATE, sleep,
-			      irdma_gsi_ud_qp_ah_cb, &ah->sc_ah);
+	cqp_info = &cqp_request->info;
+	cqp_info->cqp_cmd = IRDMA_OP_AH_CREATE;
+	cqp_info->post_sq = 1;
+	cqp_info->in.u.ah_create.info = ah->sc_ah.ah_info;
+	cqp_info->in.u.ah_create.scratch = (uintptr_t)cqp_request;
+	cqp_info->in.u.ah_create.cqp = &rf->cqp.sc_cqp;
+	cqp_request->callback_fcn = irdma_ah_create_atomic_cb;
 
+	err = irdma_handle_cqp_op(rf, cqp_request);
 	if (err) {
 		ibdev_dbg(&iwdev->ibdev, "VERBS: CQP-OP Create AH fail");
-		goto err_ah_create;
+		goto out_put;
 	}
 
-	if (!sleep) {
-		const u64 tmout_ms = irdma_get_timeout_threshold(&rf->sc_dev) *
-			CQP_COMPL_WAIT_TIME_MS;
+	if (poll_timeout_us_atomic(irdma_cqp_ce_handler(rf, &rf->ccq.sc_cq),
+				   completion_done(&cqp_request->comp),
+				   1, tmout_ms * USEC_PER_MSEC, false)) {
+		ibdev_dbg(&iwdev->ibdev, "VERBS: CQP create AH timed out");
+		err = -ETIMEDOUT;
+		goto out_put;
+	}
 
-		if (poll_timeout_us_atomic(irdma_cqp_ce_handler(rf,
-								&rf->ccq.sc_cq),
-					   ah->sc_ah.ah_info.ah_valid, 1,
-					   tmout_ms * USEC_PER_MSEC, false)) {
-			ibdev_dbg(&iwdev->ibdev,
-				  "VERBS: CQP create AH timed out");
-			err = -ETIMEDOUT;
+	if (cqp_request->compl_info.error || cqp_request->compl_info.op_ret_val) {
+		err = -EIO;
+		goto out_put;
+	}
+
+	ah->sc_ah.ah_info.ah_valid = true;
+
+out_put:
+	irdma_put_cqp_request(&rf->cqp, cqp_request);
+	return err;
+}
+
+static int irdma_create_hw_ah(struct irdma_device *iwdev, struct irdma_ah *ah, bool sleep)
+{
+	struct irdma_pci_f *rf = iwdev->rf;
+	int err;
+
+	err = irdma_alloc_rsrc(rf, rf->allocated_ahs, rf->max_ah, &ah->sc_ah.ah_info.ah_idx,
+			       &rf->next_ah);
+	if (err)
+		return err;
+
+	if (sleep) {
+		err = irdma_ah_cqp_op(rf, &ah->sc_ah, IRDMA_OP_AH_CREATE, true,
+				      NULL, NULL);
+		if (err) {
+			ibdev_dbg(&iwdev->ibdev, "VERBS: CQP-OP Create AH fail");
 			goto err_ah_create;
 		}
+	} else {
+		err = irdma_create_hw_ah_atomic(iwdev, ah);
+		if (err)
+			goto err_ah_create;
 	}
+
 	return 0;
 
 err_ah_create:

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.98.0.rc2.307.g244b56dba8-goog

