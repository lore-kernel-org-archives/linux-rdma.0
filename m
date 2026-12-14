Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291735;
	b=fx1/caZMQBpA8UgGCHixNrEaAkjdZApDLUWBAU7jyYc1nRN1dihA5W8fe9X7JC0sn+pb
	 A165hJtc6U1eL/ap9LI1MQYoztgF1Z3ombOsxbwrrXkmwADrdGQXIXJoLQGFXdb95p8Z4
	 J3Y4qOcElCxIyqZGtjTQR6+h2Y2EIINjMYivO8Ww58aAhhUEwfRd1GwizN4u55gmN/P36
	 KttlwMz2vciT+owtV6g0sInx6c2e6wNBNh2638NhaoeedQbk0INhYkhktfWTdczlQbZrV
	 3ZkqOGGDsIoVS9S1ORvFpiQfIKJeD0Gp4PnxHCXyFADnm/JH3NFFrzFLzywVW21ekfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pSde7PVKZ8Z8nd5V99L/JUkRN/mAq7iKlGkmHy3JLwk=;
	b=KAn5gtXqQro+baUeUH5FmaJvO5Qlr+7rwQvLQg0PDDmoUw8Hk930bdUzkwBqYju3Usnz
	 +fFSrNXMGPp/bHMR+Emg8LJk/qDVo2z6sJ2LoyFJZM0JcHjO3IPGULZx8uL13sgWtGXkL
	 5gJIdGThoJpJNFMr+c06qNONEeT0sBDXBWPTklffUYZsvehYPRfWD/iGQNfaW67/LTQi2
	 g+mj4m12cmaQsfupjMx4ksAwec7cfvCEr1bCCzOJGThlqW3k9jMjkOg4yVHT+7FQwz/Se
	 T0bfVErwymrJB1sTSriVLyno95VGJsx0FV/GJdtsGxo9t7bD9S4YWxxnhvg1S96AycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=omwOzbBB;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3093D606A31D
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 23:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3093D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=omwOzbBB
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so40868585a.2
        for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 15:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291734; x=1797896534; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pSde7PVKZ8Z8nd5V99L/JUkRN/mAq7iKlGkmHy3JLwk=;
        b=omwOzbBB7k1S53XBkbDPir+aCFvT56BWHB3YWimCv4b+69eO1CeRPqrU7fJn0Lt24Y
         GhJwCgP/A53ILuhP0pl1fnUx/DXNSsfjWy7I2eRJY7jUA7NL/k3rbPkasfEoX0OYe/il
         oLW0RwniNm1whhWmpN+hs8EQvBG8KCxt3LV3NGGUeCiC8FcnIqGYWAddxefwZsVVSudq
         pREM8AqDx4+E2tADkKsklDsM8nTqN+Q6Yh1kVSMVMiNwefc/cEBuV3NZ4iFBxIOg+oZp
         LvQq37vQE8O5ux3OYz47TIe9jxvp2hCCkRCv5136gUAfJcI1dQzO6w1aowNs8lj/rMWJ
         sQkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291734; x=1797896534;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSde7PVKZ8Z8nd5V99L/JUkRN/mAq7iKlGkmHy3JLwk=;
        b=KD8mNX+2pQHzaLKbQBnOj+Knz5d1iiaKEMAuYUUn82hHMmqRUNBjHcY7nZcjk7OQvX
         5l5fem4bSqH5657kpfTP7IjsANzMTkmc9iNlwK2s8+IxgzVXOEmcCH34vnDmCnpMb7bE
         ersIe0wpk/beUvTo3d38mLJ8/8FQj7HC214lc0QXGhP3e47rahJHiHMokWQCCHDvqhLL
         AES9Qk3YUJ4BMFXfGjc3EsqZMN7XEqoJ595x86Dq9+CbmNKhxCdlz6B+fpZNgi05dDUo
         VqtlEecLDthplGDvlND6ECU6cDRmeF2pQUWw2yc3r55ojxjhcG6/e4MjcRuBEV2MWqXo
         4mPw==
X-Forwarded-Encrypted: i=1; AL+hErHGBqEad4GDJqSf41lP67L2SKmvtwoxVoxrShlf4p7Z+Uuz1PrgJi7yfd2V8uRMJCcDJ+sAO2CTwBGG@vger.kernel.org
X-Gm-Message-State: APuU4Z/jqH1P3MlcF0gC24g/1QgZSSzQC31xegwmblrHw+VAuaMc+uo3
	t0CiB2JmGIYU75fZ5m4qesRS+aA1RecrwCxkBi74+GqBNZAJoaSK2fFCIlav/V5N9LahsX1xuFj
	bNHbQJ9VJyQ==
X-Received: from qknuw18.prod.google.com ([2002:a05:620a:4d92:b0:94c:7fed:cc2b])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:31a6:b0:94b:37b:1b63
 with SMTP id af79cd13be357-94caea90bb9mr82734685a.15.1797291733912; Mon, 14
 Dec 2026 15:42:13 -0800 (PST)
Date: Mon, 14 Dec 2026 23:42:03 +0000
In-Reply-To: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234204.3449583-1-jmoroni@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234204.3449583-3-jmoroni@google.com>
Subject: [PATCH iwl-net v3 2/3] RDMA/irdma: Wait for reset completion before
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

During idpf removal/shutdown, the reset task cannot run, so a reset
done event will never arrive. The WARN_REMOVE event is used to avoid
an unnecessary wait in that case.

If irdma is manually unbound or unloaded after idpf has started a
reset, AFTER_RESET is blocked behind device_lock(). The destroys then
wait for the timeout and fail as before. This is intentional, since
ending the wait early could release memory while the reset is still
in flight. An unbind before idpf starts the reset, or with no vport
device bound, still releases memory without waiting, as before.

The wait only applies for idpf. ice and i40e do not send the event
and are unchanged, and will be addressed separately.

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

