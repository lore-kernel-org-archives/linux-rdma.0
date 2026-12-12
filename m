Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042490;
	b=RII22rGcd4QMR/XyGVs7QN7irV0zmpH3ATGh6OFEq3gEdYiT0TeD0RQJjXBXGFrbNACh
	 dL6ygq1kO+6JnKisW/RJ3IQz7ogi6695AzCxgkepKOwCaDHZ2vWWXmm8IEhSDpEFkfX8G
	 q9hWo1xTVGH7WwCgkux1L3eZ8+XmtN/j21n0QRVO18Z1o7syGiLnAsPHLfl3CoQUZ2O9E
	 yMP0eDB914jKpO2us1Xj33uWm6TSMH0CJX32lZXz8a0PQTDtjxbgym6G8i8jojVFXvXUz
	 CFWCpGOe1mxNh0GR5ly2/vi8hOo7VXdshw219TL7zwoiWD1WC79oKcV36KRdoFqkV2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OthCGEP7ExO7uO0R70Y4qqVUff5cvYXBOLu7kEmWt+U=;
	b=5O0rmTPvkEXVgJLLOYBDdp1hlPy0G7/zoXJrMeP79RqK8ulGaRlF7NAOH9aA5sh9u7/9
	 3fd9ywglyl1wPfLJrsCISHyFBxtlrzHBqTavmjdjNqm3HdafeAs/VP6VXltl/K/iMJcwR
	 qSgyrix55VdkER0YT2NH6JJ8RzZ5mvS7bFdZu9ykCRxOXa1w6wvf9fsL8dcs2KcKtYjLg
	 fKs6eE+VRYSXGU1qEfIvT9hksjCgBmeM1UsIa9avnQ5AsZqiO78LrMRswy2k/qsjJic8q
	 Twp6EOhyiAOZdMlutZcqQ3JfyZV8mqMhKU4FeWvZws7BywcuIeG024LhOW41/Wxhv1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p6681e2m;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1239F606A31D
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 02:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1239F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p6681e2m
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d44e2cebso21229936d6.2
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 18:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797042489; x=1797647289; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OthCGEP7ExO7uO0R70Y4qqVUff5cvYXBOLu7kEmWt+U=;
        b=p6681e2mM9L7b20Qa9NvrdFOMgxmbzX3ziPQ+nSTrPXqqD3ixNMvz0I7anjaoKdaQU
         FGnWEMzm9qJf3KEpvy9OzYWohzwV+uoim8jPwMt23FfpNnM1GajRYauQ4XVoAjab9qV6
         8oaPOIioDiMT+AMni1jKfw/OjiH98Poatt1MGuwNANjHC5QyY8kakYpEHIHp6LR8PJWi
         g/nCsr5PCT1AK4Y9Yrq0Qf8vUZslcxqGTxLNblKbJt2hE71SogvZ56UdSirRGnrKlLwX
         CIfnZLPkH3+ScMHkXamNZAbNJzQrFv9X1sV1Ime6NRrNiAPOoxJe2kbAVS7rdEEDIMbh
         yZ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042489; x=1797647289;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OthCGEP7ExO7uO0R70Y4qqVUff5cvYXBOLu7kEmWt+U=;
        b=hiw+DCxY7vqYY5BG9LgF3cLlhf0yAyH6pTyzudghOZNDVOXKdHZRxF3FcwvpX6LAWl
         k5x/2Bi65h4YaF0+LRF7FhOOwDmk/cfWDRAxvXiDvrlZrkM4RAJkxM16p+1AfGXF9c5i
         YOyb0HKzhta0dsmrxk1aleAY920NgANrU2nTvToDYDYMNd7OQfBr81WnSETuhOtBezqt
         /AlMdX/xly+DBta6apJOlkRTjywgudS6PjW5p+hklk+RIfOLawFzcPVNKhYxHi9Gczr8
         /Fpc+xbJwRFNRRK/318aqQ/Op8ckUQNXS4XYCegb4U00Zd2P2mRw9bx9hZGLjiW5evLf
         sLcg==
X-Forwarded-Encrypted: i=1; AL+hErHfPgBRoDkaJbt/ZMi6qAUgRAnYpT3On1Lbici3qu9AFkkrDe84+TOsJT0N1pjxeZ9qspwToKsyArti@vger.kernel.org
X-Gm-Message-State: AB4q+uFp5jHC89Xd6VWx6rreQPiiNbxms4Pg3vVUpzQg5+lAVqJwLRcc
	mMwhEJ0vw+PVj9DsGSLMEytv+bt5veQYouuHNrH1Zv39k9C05kmfcNeCru0LzHkOCIlrdVnGtB9
	aHmXSeG5PSg==
X-Received: from qvsf9.prod.google.com ([2002:a05:6214:c9:b0:91c:cfa1:ac1b])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:1d2d:b0:922:1670:2f2f
 with SMTP id 6a1803df08f44-923e58c9f2amr64154006d6.55.1797042488720; Fri, 11
 Dec 2026 18:28:08 -0800 (PST)
Date: Sat, 12 Dec 2026 02:27:54 +0000
In-Reply-To: <20261212022755.747945-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212022755.747945-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212022755.747945-3-jmoroni@google.com>
Subject: [PATCH iwl-net v2 2/3] RDMA/irdma: Wait for reset completion before
 releasing memory
From: Jacob Moroni <jmoroni@google.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jgg@ziepe.ca, leon@kernel.org, 
	tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com, jay.bhat@intel.com, 
	joshua.a.hay@intel.com, madhu.chittim@intel.com, brianvv@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

Once a reset is pending, irdma rejects every CQP command, but the
hardware keeps running until the reset actually happens. Destroy
verbs issued in that window are problematic because:

- irdma_dereg_mr() fails with an error code. If this occurs during
  process exit or device removal, it results in an IB core warning
  and any pinned pages are leaked.
- QP, CQ and SRQ destroy ignore the failure and free queue memory
  that the hardware may still be using.

Fix this by waiting for the AFTER_RESET event from idpf whenever a
destroy related CQP command fails due to a reset, and then return
success.

If the reset done event does not arrive within 30 seconds, the
command fails as before.

For idpf, a reset cannot occur during removal/shutdown, so the
WARN_REMOVE event is used to avoid an unnecessary wait for a reset
done event that will never come.

The wait only applies for idpf. ice and i40e do not send the event
and are unchanged but will be fixed in a subsequent commit.

Tested on an idpf VF (GEN3 HW), with resets requested through a debug
hook that simulates a CQP timeout. Destroys returned 0, and five
resets with 8 GiB of registered memory left nothing pinned. With a
peer writing into an MR across the reset, nothing was written after
ibv_dereg_mr() returned in 10/10 runs. Without this change, writes
continued for ~23 ms in 3/3 runs. A dma-buf MR gave the same result
for deregistration and for a revoke by a test exporter (5/5 each).

Removing idpf while a reset is pending was tested with the same hook
armed during an unbind of idpf. Without the WARN_REMOVE handling the
unbind took 31 seconds. With it the unbind does not wait, and the
destroys failed as before in both cases.

Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/hw.c         |  2 +
 drivers/infiniband/hw/irdma/ig3rdma_if.c | 20 +++++++
 drivers/infiniband/hw/irdma/main.h       |  6 ++
 drivers/infiniband/hw/irdma/utils.c      | 73 +++++++++++++++++++++++-
 4 files changed, 99 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/irdma/hw.c
index 1d57b3c9f490..bc829ee716bb 100644
--- a/drivers/infiniband/hw/irdma/hw.c
+++ b/drivers/infiniband/hw/irdma/hw.c
@@ -2022,6 +2022,8 @@ int irdma_ctrl_init_hw(struct irdma_pci_f *rf)
 {
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 	int status;
+
+	init_completion(&rf->reset_comp);
 	do {
 		status = irdma_setup_init_state(rf);
 		if (status)
diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniband/hw/irdma/ig3rdma_if.c
index b3e49e5bef10..e7a88e0c135b 100644
--- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
+++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c
@@ -12,7 +12,15 @@ static void ig3rdma_idc_core_event_handler(struct iidc_rdma_core_dev_info *cdev_
 
 	if (*event->type & BIT(IIDC_RDMA_EVENT_WARN_RESET)) {
 		rf->reset = true;
+		rf->hw_reset_started = true;
 		rf->sc_dev.vchnl_up = false;
+	} else if (*event->type & BIT(IIDC_RDMA_EVENT_AFTER_RESET)) {
+		irdma_hw_reset_done(rf);
+	} else if (*event->type & BIT(IIDC_RDMA_EVENT_WARN_REMOVE)) {
+		/* idpf is being removed and will not report a reset. Stop
+		 * waiting.
+		 */
+		complete_all(&rf->reset_comp);
 	}
 }
 
@@ -182,6 +190,12 @@ static int ig3rdma_core_probe(struct auxiliary_device *aux_dev,
 	if (err)
 		goto err_cfg_rf;
 
+	/* idpf supports "reset done" notification. Set the flag before device
+	 * registration to ensure there is no window for a destroy and reset to
+	 * occur without waiting.
+	 */
+	rf->hw_reset_wait = true;
+
 	err = irdma_ctrl_init_hw(rf);
 	if (err)
 		goto err_ctrl_init;
@@ -211,6 +225,12 @@ static void ig3rdma_core_remove(struct auxiliary_device *aux_dev)
 	struct iidc_rdma_core_dev_info *cdev_info = idc_adev->cdev_info;
 	struct irdma_pci_f *rf = auxiliary_get_drvdata(aux_dev);
 
+	/* Reset events cannot be delivered during core removal. If idpf has
+	 * not started a reset, it cannot start one until removal is done, so
+	 * stop waiting. Otherwise, let the destroys wait for the timeout.
+	 */
+	if (!rf->hw_reset_started)
+		complete_all(&rf->reset_comp);
 	idpf_idc_vport_dev_ctrl(cdev_info, false);
 	irdma_ctrl_deinit_hw(rf);
 	ig3rdma_decfg_rf(rf);
diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 8c17a201c1fd..18e6bdfae0a2 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -84,6 +84,7 @@ extern struct iidc_rdma_core_auxiliary_drv ig3rdma_core_auxiliary_drv;
 #define IRDMA_EVENT_TIMEOUT_MS		5000
 #define IRDMA_VCHNL_EVENT_TIMEOUT	100000
 #define IRDMA_RST_TIMEOUT_HZ		4
+#define IRDMA_HW_RESET_WAIT_MS		30000
 
 #define	IRDMA_NO_QSET	0xffff
 
@@ -343,6 +344,10 @@ struct irdma_pci_f {
 	struct irdma_device *iwdev;
 	DECLARE_HASHTABLE(ah_hash_tbl, 8);
 	struct mutex ah_tbl_lock; /* protect AH hash table access */
+	struct completion reset_comp;
+	bool hw_reset_started;
+	bool hw_reset_done;
+	bool hw_reset_wait;
 };
 
 struct irdma_device {
@@ -517,6 +522,7 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 			u16 maj_err_code, u16 min_err_code);
 int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 			struct irdma_cqp_request *cqp_request);
+void irdma_hw_reset_done(struct irdma_pci_f *rf);
 
 int irdma_modify_qp(struct ib_qp *ibqp, struct ib_qp_attr *attr, int attr_mask,
 		    struct ib_udata *udata);
diff --git a/drivers/infiniband/hw/irdma/utils.c b/drivers/infiniband/hw/irdma/utils.c
index 3efc4125bb59..1017d5b2010f 100644
--- a/drivers/infiniband/hw/irdma/utils.c
+++ b/drivers/infiniband/hw/irdma/utils.c
@@ -736,6 +736,64 @@ bool irdma_cqp_crit_err(struct irdma_sc_dev *dev, u8 cqp_cmd,
 	return true;
 }
 
+/**
+ * irdma_hw_reset_done - Signal that the hardware has been reset
+ * @rf: RDMA PCI function
+ *
+ * Called once the LAN driver reports that the reset took effect. Hardware DMA
+ * is guaranteed to be stopped at this point, so it is safe to release objects
+ * without issuing any CQP command.
+ */
+void irdma_hw_reset_done(struct irdma_pci_f *rf)
+{
+	WRITE_ONCE(rf->hw_reset_done, true);
+	complete_all(&rf->reset_comp);
+}
+
+/**
+ * irdma_wait_hw_reset - wait for a pending reset to stop the hardware
+ * @rf: RDMA PCI function
+ *
+ * rf->reset only means that a reset was requested or announced (the hardware
+ * may still be running). Wait for the LAN driver to report that the reset took
+ * effect, but only if the LAN driver supports the notification.
+ *
+ * Return: true if the hardware was reset, false if it is not known.
+ */
+static bool irdma_wait_hw_reset(struct irdma_pci_f *rf)
+{
+	unsigned long timeout = msecs_to_jiffies(IRDMA_HW_RESET_WAIT_MS);
+
+	if (rf->hw_reset_wait &&
+	    !wait_for_completion_timeout(&rf->reset_comp, timeout)) {
+		dev_warn(&rf->pcidev->dev,
+			 "timed out waiting for device reset\n");
+		/* Do not make every later destroy wait this long again */
+		complete_all(&rf->reset_comp);
+	}
+
+	return READ_ONCE(rf->hw_reset_done);
+}
+
+/**
+ * irdma_cqp_op_is_destroy - check whether a command destroys an object
+ * @cqp_cmd: CQP command
+ *
+ * Return: true if the command frees an object with memory subject to HW DMA.
+ */
+static bool irdma_cqp_op_is_destroy(u8 cqp_cmd)
+{
+	switch (cqp_cmd) {
+	case IRDMA_OP_QP_DESTROY:
+	case IRDMA_OP_CQ_DESTROY:
+	case IRDMA_OP_SRQ_DESTROY:
+	case IRDMA_OP_DEALLOC_STAG:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /**
  * irdma_handle_cqp_op - process cqp command
  * @rf: RDMA PCI function
@@ -746,11 +804,15 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 {
 	struct irdma_sc_dev *dev = &rf->sc_dev;
 	struct cqp_cmds_info *info = &cqp_request->info;
+	bool wait_reset = cqp_request->waiting &&
+			  irdma_cqp_op_is_destroy(info->cqp_cmd);
 	int status;
 	bool put_cqp_request = true;
 
-	if (rf->reset)
-		return -EBUSY;
+	if (rf->reset) {
+		status = -EBUSY;
+		goto reset;
+	}
 
 	irdma_get_cqp_request(cqp_request);
 	status = irdma_process_cqp_cmd(dev, info);
@@ -779,6 +841,13 @@ int irdma_handle_cqp_op(struct irdma_pci_f *rf,
 	if (put_cqp_request)
 		irdma_put_cqp_request(&rf->cqp, cqp_request);
 
+reset:
+	/* A destroy that fails because of a reset must wait for the reset to
+	 * actually complete, but after that, is considered a success.
+	 */
+	if (wait_reset && rf->reset && irdma_wait_hw_reset(rf))
+		return 0;
+
 	return status;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

